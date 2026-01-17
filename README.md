# Ossuary Crucible

A chat-based text adventure powered by Ink (inkjs).

## Run locally

```bash
python -m http.server 8000 --bind 0.0.0.0
```

Then open:

- http://localhost:8000/

## Deploy (Vercel)

This is a static site. Import the repository into Vercel and deploy.

## Notes

- The game loads Ink content from `story_content.js` so it works without JSON fetch.
- `service-worker.js` + `manifest.webmanifest` enable install/offline support when hosted on HTTPS (e.g. Vercel).

