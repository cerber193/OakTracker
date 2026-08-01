#!/bin/bash
USERNAME=$1
PASSWORD=$2
if [ $# -ne 2 ]; then
    echo "you need 2 argument"
    exit 1
fi
sudo samba-tool user create "$USERNAME" "$PASSWORD"
if [ $? -eq 0 ]; then
    echo "OK"
else
    echo "ERROR"
fi