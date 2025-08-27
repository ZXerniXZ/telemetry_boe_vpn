#!/usr/bin/env node

const fs = require('fs');
const path = require('path');

console.log('🔍 Verifica centro mappa su Milano...\n');

// Test 1: Verifica che DEFAULT_MAP_CENTER sia definito in config.ts
console.log('1. Verifica DEFAULT_MAP_CENTER in config.ts...');
const configPath = path.join(__dirname, 'telemetry_boe_frontend/src/config.ts');
const configContent = fs.readFileSync(configPath, 'utf8');

if (configContent.includes("export const DEFAULT_MAP_CENTER: [number, number] = [45.4642, 9.1900]")) {
    console.log('✅ DEFAULT_MAP_CENTER è definito correttamente come [45.4642, 9.1900] (Milano)');
} else {
    console.log('❌ DEFAULT_MAP_CENTER non trovato o non impostato correttamente');
}

// Test 2: Verifica che MapView.tsx usi DEFAULT_MAP_CENTER
console.log('\n2. Verifica MapView.tsx...');
const mapViewPath = path.join(__dirname, 'telemetry_boe_frontend/src/features/map/MapView.tsx');
const mapViewContent = fs.readFileSync(mapViewPath, 'utf8');

if (mapViewContent.includes("import { MAP_STYLES, DEFAULT_MAP_STYLE, DEFAULT_MAP_CENTER }")) {
    console.log('✅ Import di DEFAULT_MAP_CENTER presente');
} else {
    console.log('❌ Import di DEFAULT_MAP_CENTER mancante');
}

if (mapViewContent.includes(": DEFAULT_MAP_CENTER")) {
    console.log('✅ defaultCenter usa DEFAULT_MAP_CENTER');
} else {
    console.log('❌ defaultCenter non usa DEFAULT_MAP_CENTER');
}

if (!mapViewContent.includes('[0, 0]')) {
    console.log('✅ Coordinate [0, 0] rimosse');
} else {
    console.log('❌ Coordinate [0, 0] ancora presenti');
}

// Test 3: Verifica che WorldMapWithBoats.tsx usi DEFAULT_MAP_CENTER
console.log('\n3. Verifica WorldMapWithBoats.tsx...');
const worldMapPath = path.join(__dirname, 'telemetry_boe_frontend/src/features/map/WorldMapWithBoats.tsx');
const worldMapContent = fs.readFileSync(worldMapPath, 'utf8');

if (worldMapContent.includes("import { MAP_STYLES, DEFAULT_MAP_STYLE, DEFAULT_MAP_CENTER }")) {
    console.log('✅ Import di DEFAULT_MAP_CENTER presente');
} else {
    console.log('❌ Import di DEFAULT_MAP_CENTER mancante');
}

if (worldMapContent.includes(": DEFAULT_MAP_CENTER")) {
    console.log('✅ center usa DEFAULT_MAP_CENTER');
} else {
    console.log('❌ center non usa DEFAULT_MAP_CENTER');
}

console.log('\n🎉 Verifica completata!');
console.log('\n📋 Riepilogo modifiche:');
console.log('• Variabile globale DEFAULT_MAP_CENTER = [45.4642, 9.1900] (Milano)');
console.log('• MapView.tsx ora centra su Milano invece che [0, 0]');
console.log('• WorldMapWithBoats.tsx ora centra su Milano');
console.log('• Tutte le mappe ora si aprono centrate su Milano di default'); 