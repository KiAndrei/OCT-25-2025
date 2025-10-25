<?php
// Disable error display to prevent HTML output
ini_set('display_errors', 0);
ini_set('log_errors', 1);

session_start();
require_once 'config.php';

// Set content type to JSON
header('Content-Type: application/json');

// Start output buffering to catch any unexpected output
ob_start();

// Check if user is logged in
if (!isset($_SESSION['user_id'])) {
    echo json_encode(['success' => false, 'message' => 'You must be logged in to change your password.']);
    exit();
}

$user_id = $_SESSION['user_id'];
$response = ['success' => false, 'message' => ''];

try {
    if ($_SERVER['REQUEST_METHOD'] === 'POST') {
        $action = $_POST['action'] ?? '';
        
        if ($action === 'send_code') {
            // Send verification code
            $email = mysqli_real_escape_string($conn, $_POST['email']);
            
            // Verify the email belongs to the current user
            $stmt = $conn->prepare("SELECT email FROM user_form WHERE id = ? AND email = ?");
            $stmt->bind_param('is', $user_id, $email);
            $stmt->execute();
            $result = $stmt->get_result();
            
            if ($result->num_rows === 0) {
                $response['message'] = 'Email address does not match your account.';
            } else {
                // Generate OTP
                $otp = rand(100000, 999999);
                
                // Store OTP in session with expiration (1 minute)
                $_SESSION['password_change_data'] = [
                    'email' => $email,
                    'otp' => (string)$otp, // Store as string to ensure proper comparison
                    'otp_expires' => time() + 60, // 1 minute
                    'user_id' => $user_id
                ];
                
                // Send OTP email
                require_once 'send_password_change_otp.php';
                send_password_change_otp($email, $otp);
                
                $response['success'] = true;
                $response['message'] = 'Verification code sent to your email.';
            }
            
        } elseif ($action === 'verify_and_change') {
            // Verify code and change password
            if (!isset($_SESSION['password_change_data'])) {
                $response['message'] = 'No password change request found. Please start over.';
            } else {
                $stored_data = $_SESSION['password_change_data'];
                
                // Check if OTP has expired
                if (time() > $stored_data['otp_expires']) {
                    unset($_SESSION['password_change_data']);
                    $response['message'] = 'Verification code has expired. Please request a new one.';
                } else {
                    $verification_code = trim($_POST['verification_code'] ?? '');
                    $new_password = $_POST['new_password'] ?? '';
                    
                    // Validate verification code format
                    if (!preg_match('/^\d{6}$/', $verification_code)) {
                        $response['message'] = 'Verification code must be exactly 6 digits.';
                    } else {
                        // Debug: Log the comparison for troubleshooting
                        error_log("OTP Comparison - Input: '$verification_code', Stored: '{$stored_data['otp']}', Match: " . ($verification_code === $stored_data['otp'] ? 'true' : 'false'));
                        
                        // Add debug info to response for troubleshooting
                        $response['debug'] = [
                            'input_code' => $verification_code,
                            'input_type' => gettype($verification_code),
                            'stored_otp' => $stored_data['otp'],
                            'stored_type' => gettype($stored_data['otp']),
                            'strict_match' => ($verification_code === $stored_data['otp']),
                            'loose_match' => ($verification_code == $stored_data['otp']),
                            'time_left' => ($stored_data['otp_expires'] - time())
                        ];
                        
                        // Verify OTP (ensure both are strings)
                        if ($verification_code !== (string)$stored_data['otp']) {
                            $response['message'] = 'Invalid verification code. Please try again.';
                        } else {
                            // Validate password strength
                            if (!preg_match('/^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[!@#$%\^&*()_\-+={}\[\]:;"\'<>,.?\/~`|\\\\])[A-Za-z\d!@#$%\^&*()_\-+={}\[\]:;"\'<>,.?\/~`|\\\\]{8,}$/', $new_password)) {
                                $response['message'] = 'Password must be at least 8 characters, include uppercase and lowercase letters, at least one number, and at least one allowed special character.';
                            } else {
                                // Hash new password and update database
                                $hashed_password = password_hash($new_password, PASSWORD_DEFAULT);
                                
                                $update_stmt = $conn->prepare("UPDATE user_form SET password = ?, login_attempts = 0, account_locked = 0, lockout_until = NULL, first_login = 0 WHERE id = ?");
                                $update_stmt->bind_param('si', $hashed_password, $user_id);
                                
                                if ($update_stmt->execute()) {
                                    // Clear password change data
                                    unset($_SESSION['password_change_data']);
                                    
                                    // Log the password change
                                    try {
                                        require_once 'audit_logger.php';
                                        logAuditAction($user_id, $_SESSION['user_name'] ?? 'Unknown', $_SESSION['user_type'] ?? 'unknown', 'Password Change', 'Security', 'User changed password via email verification', 'success', 'medium');
                                    } catch (Exception $e) {
                                        // Log error but don't fail the password change
                                        error_log("Audit logging failed: " . $e->getMessage());
                                    }
                                    
                                    $response['success'] = true;
                                    $response['message'] = 'Password changed successfully.';
                                    unset($response['debug']); // Remove debug info from successful response
                                } else {
                                    $response['message'] = 'Failed to update password. Please try again.';
                                }
                            }
                        }
                    }
                }
            }
        } elseif ($action === 'change_password') {
            // Direct password change (for first-time login)
            $new_password = $_POST['new_password'] ?? '';
            $confirm_password = $_POST['confirm_password'] ?? '';
            
            // Validate password strength
            if (!preg_match('/^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[!@#$%\^&*()_\-+={}\[\]:;"\'<>,.?\/~`|\\\\])[A-Za-z\d!@#$%\^&*()_\-+={}\[\]:;"\'<>,.?\/~`|\\\\]{8,}$/', $new_password)) {
                $response['message'] = 'Password must be at least 8 characters, include uppercase and lowercase letters, at least one number, and at least one allowed special character.';
            } elseif ($new_password !== $confirm_password) {
                $response['message'] = 'New password and confirm password do not match.';
            } else {
                // Hash new password and update database
                $hashed_password = password_hash($new_password, PASSWORD_DEFAULT);
                
                $update_stmt = $conn->prepare("UPDATE user_form SET password = ?, first_login = 0 WHERE id = ?");
                $update_stmt->bind_param('si', $hashed_password, $user_id);
                
                if ($update_stmt->execute()) {
                    // Log the password change
                    try {
                        require_once 'audit_logger.php';
                        logAuditAction($user_id, $_SESSION['user_name'] ?? 'Unknown', $_SESSION['user_type'] ?? 'unknown', 'Password Change', 'Security', 'User changed password via dashboard modal', 'success', 'medium');
                    } catch (Exception $e) {
                        // Log error but don't fail the password change
                        error_log("Audit logging failed: " . $e->getMessage());
                    }
                    
                    $response['success'] = true;
                    $response['message'] = 'Password changed successfully.';
                } else {
                    $response['message'] = 'Failed to update password. Please try again.';
                }
            }
        } else {
            $response['message'] = 'Invalid action.';
        }
    } else {
        $response['message'] = 'Invalid request method.';
    }
} catch (Exception $e) {
    $response['message'] = 'An error occurred: ' . $e->getMessage();
}

// Clean any unexpected output and send JSON response
ob_clean();
echo json_encode($response);
?>
