# Context

Knight's Tour moves from `sidquinsaat.com` to `knight.sidquinsaat.com`, freeing the apex for a separate portfolio app. A brief outage during the cutover is fine.

# Progress

- [x] 1. Change the hostname
- [x] 2. Deploy
- [x] 3. Release the apex

---

## Step 1 — Change the hostname
Deploy config, sitemap, robots and README. Apex and `www` redirect to `knight.` (302) until the portfolio takes them.

## Step 2 — Deploy
Add DNS for `knight`, redeploy, submit the new sitemap in Search Console.

## Step 3 — Release the apex
Drop apex and `www` from deploy config and remove their redirect; the portfolio takes them.

---

# History

- **Statistics Page** — `/stats` with tour totals, "tours discovered" progress, and a visit-frequency heatmap.
- **Guard Restart, How-to-Play Modal, Shared Game-Over Board Color** — disabled Restart until the first move; added a "How to Play" modal. See PR #31.
- **Warnsdorff's-Rule Helper Toggle** — client-side move counts on the play page. See PR #28.
- **Restore Undo/Restart/Save Row** — always-visible Save with a "name your tour" popup. See PR #27.
- **Hide Save Until Game Over (superseded)** — reversed by the entry above. See `fa1cf3f` (#25).
- **Consolidate Live-Play and Playback Controls** — shared transport row and undo/redo scrubbing. See `0ea6d56` (#24).
- **SEO** — meta tags, `sitemap.xml`, Google/Bing verification. See `7e97bdc` (#23).
- **Tour Playback UI** — scrubber, click-to-seek ticker, speed and path-line toggles. See `963f8fe`.
- **Filter Tours By Completion Status** — `/tours` grid with filter pills. See `85bf5ab`.
- **Enable Saving Tours** — `Move`/`Tour` models, save endpoint, playback page.
