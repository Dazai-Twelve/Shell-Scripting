#!/bin/bash


big_font() {
    tput bold
    tput setaf 1  
    echo "  WELCOME TO WEB VULNERABILITY SCANNER  "
    tput sgr0 
}


display_menu() {
    echo "
    1. SQL Injection Scanner
    2. XSS Scanner
    3. CSRF Scanner
    4. Brute Force Scanner
    5. Exit
    "
    read -p "Enter your choice: " choice
    echo
    case $choice in
        1)
            echo "Running SQL Injection Scanner..."

            ./sqlmap.sh
            ;;
        2)
            echo "metasploit"

            ./metasploit.sh
            ;;
        3)
            echo "Running CSRF Scanner..."

            ./gobuster.sh
            ;;
        4)
            echo "Running Brute Force Scanner..."

            ./hydramain.sh
            ;;
        5)
            echo "Exiting..."
            exit 0
            ;;
        *)
            echo "Invalid choice. Please try again."
            ;;
    esac
}


big_font
display_menu
