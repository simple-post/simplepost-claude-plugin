# SimplePost Claude Plugin

Google requires SimplePost to keep YouTube in the signed-in web app. The MCP server, hosted API, CLI and external AI connectors cannot prepare, schedule or publish YouTube videos or access YouTube data. For a mixed request, MCP skips YouTube and continues with the other destinations. Add YouTube yourself before the post goes live. [Add YouTube to a scheduled post](https://docs.simplepost.social/youtube-web-app).

SimplePost helps Claude publish, schedule, draft, preview, inspect, and manage social posts across connected accounts. The plugin combines the SimplePost remote MCP connector with the flagship SimplePost skill from [`simple-post/core`](https://github.com/simple-post/core), plus focused copywriting and planning workflows for Claude Code and Cowork.

## Prerequisites

You need a [SimplePost](https://simplepost.social) account. Connect the social accounts you intend to use in the [SimplePost web app](https://app.simplepost.social) before running publishing workflows.

## Install

### Claude Code

Add this repository as a marketplace, then install:

```text
/plugin marketplace add simple-post/simplepost-claude-plugin
/plugin install simplepost@simplepost
```

### Cowork

Open the Claude directory, find **SimplePost**, and select **Install**.

## First run

Run `/simplepost:setup`. If prompted, run `/mcp`, select `simplepost`, and complete OAuth sign-in. The connector uses OAuth 2.0 and does not require a pasted API token.

## Skills and commands

The flagship `/simplepost:simplepost` skill handles publishing, scheduling, drafts, previews, inspection, and queue management through the hosted OAuth MCP connector. Its workflow is generated from the latest canonical skill in [`simple-post/core`](https://github.com/simple-post/core/tree/main/integrations/claude), using `scripts/sync-claude-skill.mjs` there.

This Claude directory package does not run a local CLI, SDK, HTTP server, hook, or shell command, and does not read existing credentials from the user's machine. Developer integrations remain documented separately at [docs.simplepost.social](https://docs.simplepost.social).

The flagship skill matches [core at `924e4f3`](https://github.com/simple-post/core/tree/924e4f3749cad9afc72edb3eadd6232e646119a8/integrations/claude). Make shared skill changes in core, then regenerate and copy the Claude version here.

The existing Claude-specific workflow skills remain available:

- `/simplepost:setup` — verify OAuth and connected social accounts.
- `/simplepost:platform-craft` — apply platform-native copy judgment for X, Threads, Instagram, Facebook, Telegram, and Bluesky.
- `/simplepost:repurpose [idea]` — turn one idea into variants for connected platforms without publishing.
- `/simplepost:post-review` — preview the proposed payload and ask the user to confirm it.
- `/simplepost:week-plan [brief]` — build a conflict-aware weekly content plan and route the batch through review.
- `/simplepost:schedule-tidy` — audit scheduled content for cadence, gaps, repeated angles, and stale references.

The repurpose and weekly planning skills use the platform-craft guidance to draft variants, then route approved content through post review.

The flagship skill preserves exact supplied copy unless adaptation is requested, resolves real account IDs before acting, uses idempotency keys for writes, and reports partial per-account or per-thread failures instead of treating a successful request as a universally successful post.

## Connector and authentication

The remote MCP endpoint is [`https://app.simplepost.social/mcp`](https://app.simplepost.social/mcp). Authentication is OAuth 2.0 with dynamic client registration.

## Limits

Use the platform-specific connection link returned by SimplePost to add a social destination in the browser. Disconnection and reauthorization remain in the SimplePost web app. The plugin cannot edit or delete an already-published post; use the destination platform itself. The connector also reads post and account analytics where the connected platform and granted permissions support them.

## Publishing permissions and media privacy

A Claude connection with the `posts:write` OAuth scope can publish immediately or schedule a post in a single tool call. It can also save, edit, or discard SimplePost drafts and future scheduled posts. The server checks the OAuth scope and validates the input. The skills ask Claude to establish the exact authorized action, accounts, content, media, timing, and audience in the conversation. The optional `/simplepost:post-review` skill asks for a separate confirmation in Claude before calling the publishing tool.

Uploaded or imported media is internet-accessible to anyone with its URL, even when attached to a draft. Warn the user and obtain approval before exposing private, sensitive, or embargoed assets. Media previews and validation can import media; use text-only inputs for a non-writing smoke test. TikTok defaults to public when privacy is omitted: surface the selected audience and ask when public visibility has not been authorized.

## Privacy and support

Claude sends post text, media or media URLs, selected account IDs, posting mode, and scheduling details to SimplePost as needed for each tool call. SimplePost returns account metadata, post content, previews, results, and available analytics to the authorized Claude client. At publication, SimplePost sends the selected content and media to the chosen social platforms. Drafts, scheduled posts, and imported media can be stored by SimplePost. For designated review and demo accounts, SimplePost may keep tool requests and results for diagnostics and send them to a private operator channel, as described in the privacy policy.

Read the [SimplePost privacy policy](https://app.simplepost.social/privacy) for data handling and retention. For support, email [support@simplepost.social](mailto:support@simplepost.social).

## License

MIT — see [LICENSE](LICENSE).

## Connect with Kiro

[Add SimplePost to Kiro](https://kiro.dev/launch/mcp/add?name=simplepost&config=%7B%22url%22%3A%22https%3A%2F%2Fapp.simplepost.social%2Fmcp%22%2C%22disabled%22%3Afalse%2C%22autoApprove%22%3A%5B%5D%7D), then sign in to authorize access.
