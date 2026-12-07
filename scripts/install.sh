#!/bin/env bash

install() {
    npm ci
    sudo apt-get update
    sudo apt-get install -y jq
}

install
