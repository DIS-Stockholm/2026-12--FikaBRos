Welcome!

This is the repo for FikaBRos, an interactive public website that shows public bathrooms and Fika spots all around Stockholm, Sweden.
Current features include:
- a light map background and colored points indicating bathroom and Fika spots;
- filter option to see only bathrooms or only Fika spots;
- "Use my location" button to allow users to locate themselves on the map.

More features coming! Stay tuned...

#FaaS

(Fika-as-a-Service)

## Local preview

```bash
./serve.sh
```

Serves `public/` at http://localhost:8000 (or the next free port) and opens your browser. If Node.js is installed it uses live-server, which reloads the page every time you save a file; otherwise it uses Python's built-in server and you refresh by hand. Press Ctrl+C to stop.
