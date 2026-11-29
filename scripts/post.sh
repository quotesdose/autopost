#!/bin/env bash

post() {
    platforms=(
        "platforms/bluesky.js"
        "platforms/mastodon.js"
        "platforms/pixelfed.js"
        "platforms/tumblr.js"
        "platforms/substack.js"
    )

    arguments=(
        "--use-env-proxy"
    )

    for platform in ${platforms[@]}; do
        if [[ $platform == *substack* ]]; then
            node ${arguments[@]} ${platform}
        else
            node ${platform}
        fi
    done

}

post
