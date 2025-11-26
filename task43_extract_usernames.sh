#!/bin/bash

# Task 43: Extract Usernames
# Pulls all usernames from /etc/passwd and saves them.
# Cut the usernames (first field) and save to userlist.txt
cut -d: -f1 /etc/passwd > userlist.txt

echo "Usernames saved in userlist.txt"