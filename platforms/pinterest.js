import ellipsize from "ellipsize"

import config from "../modules/config.mjs"
import content from "../modules/content.mjs"

;(async function () {
    const text = content.text
    const quote = content.quote
    const collection = content.collections[Math.floor(Math.random() * content.collections.length)]
    const image = content.image.portrait
    const url = content.url

    try {
        let boardId = new String()

        const boardsResponse = await fetch("https://api.pinterest.com/v5/boards", {
            method: "GET",
            headers: {
                "Content-Type": "application/json",
                "Authorization": `Bearer ${config.pinterest.token}`
            }
        })

        const boards = await boardsResponse.json()

        console.log("Boards", boards)

        if (Array.isArray(boards.items) && boards.items.length > 0) {
            for (const { id, name } of boards.items) {
                if (name === collection) {
                    boardId = id
                } else {
                    const boardResponse = await fetch("https://api.pinterest.com/v5/boards", {
                        method: "POST",
                        headers: {
                            "Content-Type": "application/json",
                            "Authorization": `Bearer ${config.pinterest.token}`
                        },
                        body: JSON.stringify({
                            name: collection
                        })
                    })

                    const board = await boardResponse.json()

                    console.log("Board:", board)

                    boardId = board.id
                }
            }
        } else {
            const boardResponse = await fetch("https://api.pinterest.com/v5/boards", {
                method: "POST",
                headers: {
                    "Content-Type": "application/json",
                    "Authorization": `Bearer ${config.pinterest.token}`
                },
                body: JSON.stringify({
                    name: collection
                })
            })

            const board = await boardResponse.json()

            console.log("Board:", board)

            boardId = board.id
        }

        const pinResponse = await fetch("https://api.pinterest.com/v5/pins", {
            method: "POST",
            headers: {
                "Content-Type": "application/json",
                "Authorization": `Bearer ${config.pinterest.token}`
            },
            body: JSON.stringify({
                title: ellipsize(
                    quote.split("\n")[0].trim().replaceAll('"', "").replace(/\.$/, ""),
                    100
                ),
                description: text,
                link: url,
                board_id: boardId,
                media_source: {
                    source_type: "image_base64",
                    content_type: image.encoding,
                    data: Buffer.from(image.buffer).toString("base64")
                },
                alt_text: image.alt
            })
        })

        const pin = await pinResponse.json()

        console.log("Pin:", pin)

        console.log("[Pinterest] Post created:", `https://www.pinterest.com/pin/${pin.id}`)
    } catch (error) {
        console.error("[Pinterest] Failed to create post:", error)
        throw error
    }
})()
