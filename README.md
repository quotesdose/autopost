# Auto Post

Share Quotes Dose content to social media automatically.

## Supported Platforms

- **[Bluesky](https://bsky.app/profile/quotesdose.bsky.social)** Official API
- **[Mastodon](https://mastodon.social/@quotesdose)** Official API
- **[Pixelfed](https://pixelfed.social/quotesdose)** Official API
- **[Tumblr](https://www.tumblr.com/quotesdoseon)** Official API
- **[Pinterest](https://www.pinterest.com/quotesdoseon)** Official API

More platforms are coming in future commits.

## Dropped platforms

- **[Substack](https://substack.com/@quotesdose)** Private API. Dropped because Cloudflare challenges block HTTP requests in CI. It works locally, but deployment would require a fresh unique proxy.

## Getting Started

### Prerequisites

- **[Node.js](https://nodejs.org/en)** 24.x or later
- **[npm](https://npmjs.com)** 11.x or later
- **[cURL](https://curl.se)** 8.x or later
- **[jq](https://jqlang.org)** 1.7.x or later

### Installation

1. **Clone the repository:**
   ```bash
   git clone https://github.com/quotesdose/autopost.git
   cd autopost
   ```

2. **Set up the project:**
   ```bash
   npm run setup
   ```

## Make It Yours

Create a `.env` file in the project root, alongside `node_modules`, and add:

```
BLUESKY_PASSWORD=YOUR_APP_PASSWORD
MASTODON_TOKEN=YOUR_TOKEN
PIXELFED_TOKEN=YOUR_TOKEN
TUMBLR_CONSUMER_KEY=YOUR_CONSUMER_KEY
TUMBLR_CONSUMER_SECRET=YOUR_CONSUMER_SECRET
TUMBLR_TOKEN_KEY=YOUR_TOKEN_KEY
TUMBLR_TOKEN_SECRET=YOUR_TOKEN_SECRET
SUBSTACK_COOKIE_SID=YOUR_COOKIE_SID
PINTEREST_TOKEN=YOUR_TOKEN
```

- Get `BLUESKY_PASSWORD` from your [Bluesky app passwords page](https://bsky.app/settings/app-passwords).
- Get `MASTODON_TOKEN` from your [Mastodon applications page](https://mastodon.social/settings/applications).
- Get `PIXELFED_TOKEN` from your [Pixelfed applications page](https://pixelfed.social/settings/applications).
- Get `TUMBLR_*` from your [Tumblr applications page](https://www.tumblr.com/oauth/apps).
- Get `SUBSTACK_COOKIE_SID` from your DevTools opened on [Substack website](https://substack.com): Application > Cookies > `https://substack.com` > `substack.sid`.
- Get `PINTEREST_TOKEN` from the [Pinterest developer platform](https://developers.pinterest.com).

Take a look at `modules/config.mjs` as well, and adjust anything you want.

## Start Posting

Run `npm run post` and check your socials to confirm everything worked.

## Deploy it

### GitHub

1. Update `.github/workflows/post.yml` to match your publishing schedule.
2. Create a GitHub repository.
3. Add your `.env` values in Settings > Secrets and variables > Actions.
4. Push your code.
