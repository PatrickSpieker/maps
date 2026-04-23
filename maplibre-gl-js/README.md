# MapLibre GL JS Demo

Basic standalone demo — no build step, no dependencies to install.

## Run

Open `index.html` directly in a browser, or serve the folder:

```sh
python3 -m http.server 8000
# then visit http://localhost:8000
```

## What it shows

- Vector tile basemap from [OpenFreeMap](https://openfreemap.org/) (free, no API key)
- Pan/zoom, navigation + scale controls
- Click to drop a marker with a popup
- "Fly to Tokyo" button demonstrating animated camera transitions

MapLibre GL JS is loaded from unpkg CDN (v4.7.1).
