# Mapbox GL JS Demo

Basic 3D map of San Francisco with a marker, popup, and navigation controls.

## Run

1. Get a free access token at https://account.mapbox.com/access-tokens/
2. Open `index.html` and replace `YOUR_MAPBOX_TOKEN_HERE` with your token
3. Serve the folder:

   ```
   python3 -m http.server 8000
   ```

   Then open http://localhost:8000

(Opening `index.html` directly via `file://` also works.)

## Notes

- Uses Mapbox GL JS v3.8.0 from the Mapbox CDN — no build step, no dependencies.
- v2+ has a proprietary license; map loads are metered past the free tier.
