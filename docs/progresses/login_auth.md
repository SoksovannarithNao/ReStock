# Login 30/12/2026

## Build 
- *Login* (Phone/Email and password)

+ Email

![Expected Output](../assets/login/email_login_output.png)

- *Register*

![Expected Output](../assets/login/register_otp_code.png)

- *Otp* 6-digit code (shown in the terminal)

+ Phone

![Expected Output](../assets/login/phone_opt_output.png)

+ Wrong code: the app says so and shows how many tries are left

<img src="../assets/login/wrong_code_app.png" alt="Wrong code, 4 tries left" width="300">

+ Check with the server

![Expected Output](../assets/login/check_with_server.png)

- *Forgot Password*

![Expected Output](../assets/login/forgot_pass_request_output.png)

+ Set a new password

<img src="../assets/login/new_password_app.png" alt="Set a new password" width="300">

+ The old password is refused

<img src="../assets/login/old_password_refused_app.png" alt="The old password is refused" width="300">

+ The new password logs in

<img src="../assets/login/new_password_login_app.png" alt="Logged in with the new password" width="300">

- *Log out*: the app goes back to the login screen

<img src="../assets/login/logged_out_app.png" alt="Login screen after logging out" width="300">

## Server
- Register and confirm the email with a code
- Send a new code
- Log in by email or by phone
- Reset a forgotten password, which logs out every phone
- Keep a login active, log out, and block a stolen login
- Limit wrong passwords, wrong codes and how many codes can be sent

## Database
PostgreSQL on the server. It has 5 tables for login:
- **Accounts:** email, phone number and password (hashed, never saved as plain text)
- **Logins:** keeps each phone logged in, and ends it on log out or password change
- **Devices:** the phones that logged in to each account
- **Codes:** the 6-digit codes; each lasts 15 minutes and allows 5 tries
- **Limits:** counts tries, so nobody can guess passwords or codes

## Tests
Automatic checks that login still works after each change. All passing.
- **Server (25):** run on a real test database: register, login, codes, new password, log out and limits
- **App (16):** open the login screens with a fake server and check the steps, the error messages, no internet, and Khmer and English

## Bug 
- When the email does not exist, the server accepts the request but sends no code, and the app shows no error.
- Fixed: the app now shows an error below the email box.

<img src="../assets/login/email_not_found_app.png" alt="App shows the error below the email box" width="300">

![Terminal shows email_not_found](../assets/login/email_not_exist_bug.png)
