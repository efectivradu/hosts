#!/bin/bash

cat /etc/hosts | while read ip name
do
    if [ -z "$name" ]; then
	continue
    fi
    nslookup "$name" | while read camp1 camp2
    do
        if [ "$camp1" = "Address:" ]; then
            ip_dns=$camp2
        fi
    done

    if [ -n "$ip_dns" ] && [ "$ip" != "$ip_dns" ]; then
        echo "Bogus IP for $name in /etc/hosts!"
    fi
done
