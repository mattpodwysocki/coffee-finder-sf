# SF Coffee Finder

Demo app for Mapbox AI at Mapbox presentation. Built with Mapbox skills + MCP server.

## Apps

### Web (`web/`)

Vite + vanilla JS + Mapbox GL JS v3

```bash
cd web
cp .env.example .env          # add your token
npm install
npm run dev
```

Features: sidebar list, symbol layer markers, search/filter, directions, geolocation.

### iOS (`ios/CoffeeFinder/`)

SwiftUI + Mapbox Maps SDK for iOS v11

Open `CoffeeFinder` in Xcode, add `MBXAccessToken` to Info.plist, run on device or simulator (iOS 14+).

Features: NavigationSplitView, MapboxMaps MapView, circle layer, Interactions API tap handling, PointAnnotationManager (created once, reused).

## Data

Live coffee shop data retrieved from Mapbox Search API via `category_search_tool`:

```
category: coffee_shop
proximity: { longitude: -122.4194, latitude: 37.7749 }  // SF center
limit: 25
```

15 shops selected across SoMa, Hayes Valley, Downtown, and Tenderloin.

## Skills used

- `mapbox-store-locator-patterns` — architecture, marker strategy, list sync
- `mapbox-ios-patterns` — token setup, annotation manager lifecycle, Interactions API
- `mapbox-token-security` — token in Info.plist / env var, not hardcoded
