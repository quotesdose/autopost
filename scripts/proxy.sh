#!/bin/env bash

proxy() {
    url="https://cdn.jsdelivr.net/gh/proxyscrape/free-proxy-list@main/proxies/protocols/https/data.txt"
    ip="https://api.ipify.org"

    proxies=$(curl -fsSL ${url})

    for proxy in $proxies; do
        if curl -s --connect-timeout 3 --proxy ${proxy} ${ip} >/dev/null; then
            export http_proxy="${proxy}"
            export https_proxy="${proxy}"
            export HTTP_PROXY="${proxy}"
            export HTTPS_PROXY="${proxy}"

            # echo "Working proxy found: ${proxy}"

            break
        fi
    done
}

proxy
