#!/bin/bash

cat /etc/hosts | while read -r ip name
do
    if [[ "$name" == "fmi.unibuc.ro" || "$name" == "google.com" || "$name" == "wikipedia.org" ]]
    then
        address=$(nslookup "$name" | awk '/^Name:/ {ok=1} ok && /^Address:/ {print $2}')

        if [[ "$ip" != "$address" ]]
        then
            echo "Bogus IP for $name in /etc/hosts!"
        fi
    fi
done