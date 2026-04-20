import mapboxgl from 'mapbox-gl';
import 'mapbox-gl/dist/mapbox-gl.css';
import { coffeeShops } from './data.js';

mapboxgl.accessToken = import.meta.env.VITE_MAPBOX_TOKEN;

// ─── Map setup ────────────────────────────────────────────────────────────────

const map = new mapboxgl.Map({
  container: 'map',
  style: 'mapbox://styles/mattpodwysocki/cmo697ih2000i01qtce73dfza',
  center: [-122.4194, 37.776],
  zoom: 13.5,
  hash: true,
});

map.addControl(new mapboxgl.NavigationControl(), 'top-right');
map.addControl(
  new mapboxgl.GeolocateControl({
    positionOptions: { enableHighAccuracy: true },
    trackUserLocation: true,
    showUserHeading: true,
  }),
  'top-right'
);

// ─── Sidebar list ─────────────────────────────────────────────────────────────

const listEl = document.getElementById('listings');

function buildList(features) {
  listEl.innerHTML = '';

  if (features.length === 0) {
    listEl.innerHTML =
      '<p class="empty">No coffee shops match your search.</p>';
    return;
  }

  features.forEach((feature) => {
    const { id, name, address, neighborhood, hours, phone, website } =
      feature.properties;

    const item = document.createElement('div');
    item.className = 'listing';
    item.id = `listing-${id}`;
    item.innerHTML = `
      <div class="listing-header">
        <span class="listing-name">${name}</span>
        <span class="listing-neighborhood">${neighborhood}</span>
      </div>
      <div class="listing-address">${address}</div>
      ${hours ? `<div class="listing-hours">${hours}</div>` : ''}
    `;

    item.addEventListener('click', () => {
      flyTo(feature);
      showPopup(feature);
      setActive(id);
    });

    listEl.appendChild(item);
  });
}

function setActive(id) {
  document.querySelectorAll('.listing').forEach((el) => el.classList.remove('active'));
  const el = document.getElementById(`listing-${id}`);
  if (el) {
    el.classList.add('active');
    el.scrollIntoView({ behavior: 'smooth', block: 'nearest' });
  }
}

// ─── Map interactions ─────────────────────────────────────────────────────────

function flyTo(feature) {
  map.flyTo({
    center: feature.geometry.coordinates,
    zoom: 16,
    duration: 800,
  });
}

let activePopup = null;

function showPopup(feature) {
  if (activePopup) activePopup.remove();

  const { name, address, neighborhood, phone, website, hours } =
    feature.properties;

  const html = `
    <div class="popup-content">
      <h3>${name}</h3>
      <p class="popup-neighborhood">${neighborhood}</p>
      <p class="popup-address">${address}</p>
      ${hours ? `<p class="popup-hours">${hours}</p>` : ''}
      ${phone ? `<p class="popup-phone"><a href="tel:${phone}">${phone}</a></p>` : ''}
      <div class="popup-actions">
        ${website ? `<a class="btn btn-secondary" href="${website}" target="_blank">Website</a>` : ''}
        <button class="btn btn-primary" onclick="getDirections(${feature.geometry.coordinates[0]}, ${feature.geometry.coordinates[1]}, '${name.replace(/'/g, "\\'")}')">Directions</button>
      </div>
    </div>
  `;

  activePopup = new mapboxgl.Popup({ closeButton: true, maxWidth: '280px' })
    .setLngLat(feature.geometry.coordinates)
    .setHTML(html)
    .addTo(map);
}

// ─── Directions ───────────────────────────────────────────────────────────────

let routeLayerAdded = false;

window.getDirections = async function (lng, lat, name) {
  const pos = await getUserLocation();
  if (!pos) {
    alert('Enable location access to get directions.');
    return;
  }

  const url = `https://api.mapbox.com/directions/v5/mapbox/walking/${pos.lng},${pos.lat};${lng},${lat}?geometries=geojson&access_token=${mapboxgl.accessToken}`;
  const res = await fetch(url);
  const data = await res.json();
  const route = data.routes[0];

  const geojson = {
    type: 'Feature',
    geometry: route.geometry,
  };

  if (map.getSource('route')) {
    map.getSource('route').setData(geojson);
  } else {
    map.addSource('route', { type: 'geojson', data: geojson });
    map.addLayer({
      id: 'route',
      type: 'line',
      source: 'route',
      layout: { 'line-join': 'round', 'line-cap': 'round' },
      paint: { 'line-color': '#4A90E2', 'line-width': 4, 'line-opacity': 0.85 },
    });
    routeLayerAdded = true;
  }

  const mins = Math.ceil(route.duration / 60);
  const dist = (route.distance / 1000).toFixed(1);
  document.getElementById('directions-banner').innerHTML =
    `Walking to <strong>${name}</strong>: ${mins} min · ${dist} km
     <button onclick="clearRoute()" class="clear-route">✕</button>`;
  document.getElementById('directions-banner').style.display = 'flex';

  // Fit map to route bounds
  const coords = route.geometry.coordinates;
  const bounds = coords.reduce(
    (b, c) => b.extend(c),
    new mapboxgl.LngLatBounds(coords[0], coords[0])
  );
  map.fitBounds(bounds, { padding: 80 });
};

window.clearRoute = function () {
  if (map.getLayer('route')) map.removeLayer('route');
  if (map.getSource('route')) map.removeSource('route');
  document.getElementById('directions-banner').style.display = 'none';
};

function getUserLocation() {
  return new Promise((resolve) => {
    navigator.geolocation.getCurrentPosition(
      (pos) => resolve({ lng: pos.coords.longitude, lat: pos.coords.latitude }),
      () => resolve(null)
    );
  });
}

// ─── Search / filter ──────────────────────────────────────────────────────────

const searchEl = document.getElementById('search');
let filtered = coffeeShops.features;

searchEl.addEventListener('input', (e) => {
  const query = e.target.value.toLowerCase().trim();
  filtered = query
    ? coffeeShops.features.filter(
        (f) =>
          f.properties.name.toLowerCase().includes(query) ||
          f.properties.neighborhood.toLowerCase().includes(query) ||
          f.properties.address.toLowerCase().includes(query)
      )
    : coffeeShops.features;

  buildList(filtered);

  if (map.getSource('coffee-shops')) {
    map.getSource('coffee-shops').setData({
      type: 'FeatureCollection',
      features: filtered,
    });
  }
});

// ─── Markers layer ────────────────────────────────────────────────────────────

map.on('load', () => {
  map.addSource('coffee-shops', {
    type: 'geojson',
    data: coffeeShops,
  });

  // Circle layer as base
  map.addLayer({
    id: 'coffee-shops-circle',
    type: 'circle',
    source: 'coffee-shops',
    paint: {
      'circle-radius': 8,
      'circle-color': '#6F4E37',
      'circle-stroke-color': '#fff',
      'circle-stroke-width': 2,
      'circle-opacity': 0.9,
    },
  });

  // Label layer
  map.addLayer({
    id: 'coffee-shops-label',
    type: 'symbol',
    source: 'coffee-shops',
    layout: {
      'text-field': ['get', 'name'],
      'text-font': ['DIN Pro Medium', 'Arial Unicode MS Regular'],
      'text-size': 11,
      'text-offset': [0, 1.4],
      'text-anchor': 'top',
      'text-optional': true,
    },
    paint: {
      'text-color': '#1a1a1a',
      'text-halo-color': '#fff',
      'text-halo-width': 1.5,
    },
  });

  // Click on marker
  map.on('click', 'coffee-shops-circle', (e) => {
    const feature = e.features[0];
    flyTo(feature);
    showPopup(feature);
    setActive(feature.properties.id);
  });

  // Pointer cursor on hover
  map.on('mouseenter', 'coffee-shops-circle', () => {
    map.getCanvas().style.cursor = 'pointer';
  });
  map.on('mouseleave', 'coffee-shops-circle', () => {
    map.getCanvas().style.cursor = '';
  });

  buildList(coffeeShops.features);
});

// ─── Result count ─────────────────────────────────────────────────────────────

document.getElementById('count').textContent = `${coffeeShops.features.length} coffee shops`;
