# PRAISE Group

@AGENTS.md

## Starting a task

Read [AGENTS.md](AGENTS.md) for the shared repository guidelines and [README.md](README.md) for Cloudflare Pages settings. Run `git status --short` before editing and preserve unrelated work.

## Common changes

- **Add a publication.** Follow an existing `.paper` entry in `#publications`. Verify the venue, year, title, DOI and tool repository. Update the JSON-LD `mentions` array in the same file.
- **Change the demo.** Keep SVG branch labels, the selected input, highlighted path and live result consistent. Check both assertions with every input.
- **Edit the handbook.** Keep each disclosure’s fragment ID stable. Test direct links and the shortcuts, including the legacy `#phd_advice` link to `#advice`.
- **Change deployment assets.** Rebuild and inspect the contents of `dist/`. The build copies files into an existing directory, so check for stale assets. A ZIP for direct upload should contain `index.html` at its root.

## Before handing off

Run `git diff --check` and `sh build.sh`. Report what you verified and any browser or deployment checks still outstanding. Keep shared instructions in `AGENTS.md` so both guides stay aligned.
