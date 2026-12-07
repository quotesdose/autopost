#!/bin/env bash

proxy() {
    url="https://cdn.jsdelivr.net/gh/proxyscrape/free-proxy-list@main/proxies/protocols/https/data.json"
    ip="https://api.ipify.org"

    proxies=$(curl -fsSL ${url})

    for ((index = 0; index < $(echo ${proxies} | jq "length"); index++)); do
        protocol=$(echo ${proxies} | jq -r ".[${index}].protocol")
        ip=$(echo ${proxies} | jq -r ".[${index}].ip")
        port=$(echo ${proxies} | jq -r ".[${index}].port")
        country=$(echo ${proxies} | jq -r ".[${index}].country")
        isp=$(echo ${proxies} | jq -r ".[${index}].isp")

        if [[
            ${isp} != *Google* &&
            ${isp} != *Microsoft* &&
            ${isp} != *Alibaba* &&
            ${isp} != *Amazon* &&
            ${country} != *Cameroon*
        ]]; then
            proxy="${protocol}://${ip}:${port}"

            if curl -s --connect-timeout 3 --proxy ${proxy} ${ip} >/dev/null; then
                export http_proxy="${proxy}"
                export https_proxy="${proxy}"
                export HTTP_PROXY="${proxy}"
                export HTTPS_PROXY="${proxy}"

                echo "[Proxy] Working proxy found: ${proxy} from ${country} via ${isp}"

                break
            fi
        fi
    done
}

proxy
