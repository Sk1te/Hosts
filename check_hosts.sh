#!/bin/bash

verifyIP()
{
	nslookup "$1" "$3" | grep "$2" > /dev/null || echo "BOGUS IP for  $1 in /etc/hosts!"
}

cat /etc/hosts | while read x y z
do
	if [ -n "$x" ] && [ "${x:0:1}" != "#" ]
	then
		echo "$y ($x)"
		verifyIP "$y" "$x" 8.8.8.8
	fi
done
