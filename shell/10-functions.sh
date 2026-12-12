#!/bin/bash
USERID=$(id -u)
if [ $USERID -ne 0 ]; then
    echo "Please run this script with root user access"
    exit 1
fi
validate() {
    if [ $? -ne 0 ]; then
        echo "$1 ... FAILURE"
        exit 1
    else
        echo "$1 ... SUCCESS"
    fi
}

dnf install nginx -y
validate "Installing Nginx"
dnf install mysql -y
validate "Installing MySQL"
dnf install nodejs -y