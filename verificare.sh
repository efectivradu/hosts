
#!/bin/bash

verifica_ip()
{
    nume=$1
    ip=$2
    server_dns=$3

    ip_dns=$(nslookup -type=A "$nume" "$server_dns" | awk '/^Name:/{gasit=1; next} gasit && /^Address:/{print $2; exit}')

    if [ "$ip" != "$ip_dns" ]; then
        echo "Bogus IP for $nume in /etc/hosts!"
    fi
}

server_dns=$1

if [ -z "$server_dns" ]; then
    echo "Utilizare: ./verificare.sh server_DNS"
    exit 1
fi

cat /etc/hosts | grep -v '^#' | while read ip nume rest
do
    if [ -n "$nume" ]; then
        verifica_ip "$nume" "$ip" "$server_dns"
    fi
done
echo "hey"
