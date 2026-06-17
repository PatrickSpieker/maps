# Google Maps JS API Demo

Standalone single-file demo. Shows a map centered on San Francisco; click to drop markers.

## Run

You need a Google Maps JS API key ([get one](https://developers.google.com/maps/documentation/javascript/get-api-key)).

```bash
python3 -m http.server 8000
```

Then open `http://localhost:8000/?key=YOUR_API_KEY`.

The key is read from the `?key=` query param so you don't have to edit the file.
