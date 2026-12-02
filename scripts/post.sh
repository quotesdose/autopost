#!/bin/env bash

post() {
    platforms=(
        "platforms/bluesky.js"
        "platforms/mastodon.js"
        "platforms/pixelfed.js"
        "platforms/tumblr.js"
        "platforms/pinterest.js"
        "platforms/substack.js"
    )

    for platform in ${platforms[@]}; do
        if [[ $platform == *substack* ]]; then
            node --use-env-proxy ${platform}
        else
            node ${platform}
        fi
    done

}

post
