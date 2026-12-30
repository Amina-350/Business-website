#!/bin/bash
username=$(git config user.name)
echo "The user is, $username!"
echo "Your code is ready for pushing..."
echo "Enter Commit message:"
read message
word_count=$(echo "$message" | wc -w)
echo "$word_count"
if [ "$word_count" -lt 2 ]
then
    echo "Add a meaningful commit message."
    exit 1
else
    echo "Commit message accepted."
fi
git add .
if [ $? -ne 0 ]; then
    echo "Git add failed."
    exit 1
fi

git commit -m "$message"
if [ $? -ne 0 ]; then
    echo "Git commit failed."
    exit 1
fi
#status=$(git status)
#echo "the status, $status"
git push origin main
if [ $? -ne 0 ]; then
    echo "Git push failed."
    exit 1
fi
echo "Status: Code successfully pushed to GitHub!"
exit 0

