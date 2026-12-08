#!/bin/env bash

post() {
    platforms=(
        "platforms/bluesky.js"
        "platforms/mastodon.js"
        "platforms/pixelfed.js"
        "platforms/tumblr.js"
        # "platforms/substack.js"
        "platforms/pinterest.js"
    )

    for platform in ${platforms[@]}; do
        if [[ $platform == *substack* ]]; then
            bash scripts/proxy.sh
            node --use-env-proxy ${platform}
        else
            node ${platform}
        fi
    done

}

post
