# bahjo Live Chat: Google Tag Manager template

A Tag Manager template that adds the [bahjo](https://bahjo.com) live chat to a website.

## Use it

1. In Tag Manager open **Templates**, **Tag Templates**, **Search Gallery**, and add **bahjo Live Chat**.
2. Create a tag of this type. Enter the **Organization ID** and **Widget key** from bahjo (Settings, Web Chat, Install).
3. Trigger it on **All Pages**, then preview and publish the container.

The tag loads `https://bahjo.com/widget/chat-widget.js` once and starts the chat. A second firing (a single-page app moving between pages) does nothing.

Step-by-step guides for other site builders: <https://bahjo.com/install-chat>

## Permissions

- Injects scripts from `https://bahjo.com/widget/chat-widget.js` (and `https://relay.bahjo.com/w/*/widget/chat-widget.js` for on-premises installs).
- Runs `ChatWidget.init` on the page. Reads or writes no other global.
- Uses template storage to remember it already started.

## Develop

`template.tpl` is the file Tag Manager imports and exports. Edit it in Tag Manager's template editor (import, change, export), or by hand. Its tests run in the editor's **Tests** tab.

## Publish to the gallery

1. Put these files (`template.tpl`, `metadata.yaml`, `LICENSE`, `README.md`) in a **public** GitHub repository, for example `bahjo-live-chat-gtm`, with `template.tpl` at the top.
2. Set `sha` in `metadata.yaml` to the commit that holds the `template.tpl` to publish.
3. Submit the repository at <https://tagmanager.google.com/gallery/#/>, **Submit a template**.
4. For each new version, commit, then add a new entry at the top of `versions` in `metadata.yaml` with the new commit's `sha` and change notes.

Licence: Apache 2.0.
