#!/usr/bin/env node

const fs = require('fs');
const path = require('path');

console.log('🔍 Verifica modifiche alle mappe...\n');

// Test 1: Verifica che DEFAULT_MAP_STYLE sia definito in config.ts
console.log('1. Verifica DEFAULT_MAP_STYLE in config.ts...');
const configPath = path.join(__dirname, 'telemetry_boe_frontend/src/config.ts');
const configContent = fs.readFileSync(configPath, 'utf8');

if (configContent.includes("export const DEFAULT_MAP_STYLE = 'esri-world'")) {
    console.log('✅ DEFAULT_MAP_STYLE è definito correttamente come "esri-world"');
} else {
    console.log('❌ DEFAULT_MAP_STYLE non trovato o non impostato correttamente');
}

// Test 2: Verifica che MapView.tsx usi DEFAULT_MAP_STYLE
console.log('\n2. Verifica MapView.tsx...');
const mapViewPath = path.join(__dirname, 'telemetry_boe_frontend/src/features/map/MapView.tsx');
const mapViewContent = fs.readFileSync(mapViewPath, 'utf8');

if (mapViewContent.includes("import { MAP_STYLES, DEFAULT_MAP_STYLE }")) {
    console.log('✅ Import di DEFAULT_MAP_STYLE presente');
} else {
    console.log('❌ Import di DEFAULT_MAP_STYLE mancante');
}

if (mapViewContent.includes("useState(DEFAULT_MAP_STYLE)")) {
    console.log('✅ useState usa DEFAULT_MAP_STYLE');
} else {
    console.log('❌ useState non usa DEFAULT_MAP_STYLE');
}

if (!mapViewContent.includes('map-style-select') && !mapViewContent.includes('Stile mappa:')) {
    console.log('✅ Selettore di mappa rimosso');
} else {
    console.log('❌ Selettore di mappa ancora presente');
}

// Test 3: Verifica che WorldMapWithBoats.tsx usi DEFAULT_MAP_STYLE
console.log('\n3. Verifica WorldMapWithBoats.tsx...');
const worldMapPath = path.join(__dirname, 'telemetry_boe_frontend/src/features/map/WorldMapWithBoats.tsx');
const worldMapContent = fs.readFileSync(worldMapPath, 'utf8');

if (worldMapContent.includes("import { MAP_STYLES, DEFAULT_MAP_STYLE }")) {
    console.log('✅ Import di DEFAULT_MAP_STYLE presente');
} else {
    console.log('❌ Import di DEFAULT_MAP_STYLE mancante');
}

if (worldMapContent.includes("selectedStyle.url")) {
    console.log('✅ TileLayer usa selectedStyle.url');
} else {
    console.log('❌ TileLayer non usa selectedStyle.url');
}

if (!worldMapContent.includes('tile.openstreetmap.org')) {
    console.log('✅ URL hardcoded di OpenStreetMap rimosso');
} else {
    console.log('❌ URL hardcoded di OpenStreetMap ancora presente');
}

console.log('\n🎉 Verifica completata!');
console.log('\n📋 Riepilogo modifiche:');
console.log('• Variabile globale DEFAULT_MAP_STYLE = "esri-world" (fotogrammetria)');
console.log('• Selettore di mappa rimosso da MapView.tsx');
console.log('• WorldMapWithBoats.tsx usa fotogrammetria invece di OpenStreetMap');
console.log('• Tutte le mappe ora usano fotogrammetria di default'); 