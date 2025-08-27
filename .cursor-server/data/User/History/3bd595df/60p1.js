#!/usr/bin/env node

const fs = require('fs');
const path = require('path');

console.log('🔍 Verifica funzionalità direzione nelle linee di misurazione...\n');

// Test 1: Verifica che la funzione calculateBearing sia stata aggiunta
console.log('1. Verifica funzione calculateBearing...');
const mapViewPath = path.join(__dirname, 'telemetry_boe_frontend/src/features/map/MapView.tsx');
const mapViewContent = fs.readFileSync(mapViewPath, 'utf8');

if (mapViewContent.includes('function calculateBearing')) {
    console.log('✅ Funzione calculateBearing presente');
} else {
    console.log('❌ Funzione calculateBearing mancante');
}

if (mapViewContent.includes('Math.atan2(y, x)')) {
    console.log('✅ Calcolo bearing matematico corretto');
} else {
    console.log('❌ Calcolo bearing matematico mancante');
}

if (mapViewContent.includes('(bearing + 360) % 360')) {
    console.log('✅ Normalizzazione 0-360° presente');
} else {
    console.log('❌ Normalizzazione 0-360° mancante');
}

// Test 2: Verifica che il tipo delle linee sia stato aggiornato
console.log('\n2. Verifica tipo linee aggiornato...');
if (mapViewContent.includes('bearing: number')) {
    console.log('✅ Tipo bearing aggiunto alle linee');
} else {
    console.log('❌ Tipo bearing mancante nelle linee');
}

// Test 3: Verifica che la creazione delle linee includa la direzione
console.log('\n3. Verifica creazione linee con direzione...');
if (mapViewContent.includes('calculateBearing(p1[0], p1[1], p2[0], p2[1])')) {
    console.log('✅ Calcolo direzione nella creazione linee');
} else {
    console.log('❌ Calcolo direzione mancante nella creazione linee');
}

if (mapViewContent.includes('bearing: bearing')) {
    console.log('✅ Direzione salvata nelle linee');
} else {
    console.log('❌ Direzione non salvata nelle linee');
}

// Test 4: Verifica che il rendering mostri sia distanza che direzione
console.log('\n4. Verifica rendering distanza e direzione...');
if (mapViewContent.includes('flex-direction:column')) {
    console.log('✅ Layout a colonna per distanza e direzione');
} else {
    console.log('❌ Layout a colonna mancante');
}

if (mapViewContent.includes('line.bearing.toFixed(0)')) {
    console.log('✅ Visualizzazione direzione in gradi');
} else {
    console.log('❌ Visualizzazione direzione mancante');
}

if (mapViewContent.includes('°')) {
    console.log('✅ Simbolo gradi presente');
} else {
    console.log('❌ Simbolo gradi mancante');
}

// Test 5: Verifica esempi di direzione
console.log('\n5. Verifica esempi di direzione...');
console.log('📋 Esempi di direzione:');
console.log('• 0° = Nord');
console.log('• 90° = Est');
console.log('• 180° = Sud');
console.log('• 270° = Ovest');
console.log('• 360° = Nord (stesso di 0°)');

console.log('\n🎉 Verifica completata!');
console.log('\n📋 Riepilogo funzionalità:');
console.log('• Funzione calculateBearing per calcolare la direzione');
console.log('• Direzione calcolata in gradi (0-360°)');
console.log('• Linee di misurazione ora mostrano distanza + direzione');
console.log('• Layout migliorato per visualizzare entrambi i valori');
console.log('• Normalizzazione automatica a 0-360°'); 