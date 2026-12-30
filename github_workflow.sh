#!/bin/bash
username=$(git config user.name)
echo "The username is, $username!"
echo "Your code is ready for pushing..."
echo "Enter Commit message:"
read  message
word_count=$(echo "$message" | wc -w)
if [ "$word_count" -le 2 ]
then
    echo "Please add a meaningful commit message."
    exit 1
else
    echo "Commit message accepted."
fi
git add .
if [ $? -ne 0 ]; then
    echo "ERROR: Git add failed."
    exit 1
fi

git commit -m "$message"
if [ $? -ne 0 ]; then
    echo "ERROR: Git commit failed."
    exit 1
fi

git push origin main
if [ $? -ne 0 ]; then
    echo "ERROR: Git push failed."
    exit 1
fi
echo ""
echo "Status: Code successfully pushed to GitHub!"
exit 0

