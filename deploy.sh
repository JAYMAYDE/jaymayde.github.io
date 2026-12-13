#!/bin/sh
# usage: ./deploy.sh "message"  -- stamps a new build id, commits, pushes
B=$(date +%s)
echo $B > version.txt
sed -i "s/<meta name=\"build\" content=\"[0-9]*\">/<meta name=\"build\" content=\"$B\">/" index.html
git add -A && git -c user.name=JAYMAYDE -c user.email=wccho@mayde.com commit -qm "$1" && git push origin HEAD:main 2>&1 | tail -1
