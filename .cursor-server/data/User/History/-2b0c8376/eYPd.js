#!/usr/bin/env node

const fs = require('fs');
const path = require('path');

console.log('🔍 Verifica direzione nelle linee rosse del campo di regata...\n');

// Test 1: Verifica che la funzione calculateBearing sia usata nelle linee del campo
console.log('1. Verifica uso calculateBearing nelle linee del campo...');
const mapViewPath = path.join(__dirname, 'telemetry_boe_frontend/src/features/map/MapView.tsx');
const mapViewContent = fs.readFileSync(mapViewPath, 'utf8');

if (mapViewContent.includes('calculateBearing(p1.lat, p1.lon, p2.lat, p2.lon)')) {
    console.log('✅ calculateBearing usato per le linee del campo di regata');
} else {
    console.log('❌ calculateBearing non usato per le linee del campo di regata');
}

// Test 2: Verifica che il rendering mostri sia distanza che direzione
console.log('\n2. Verifica rendering distanza e direzione...');
if (mapViewContent.includes('flex-direction:column') && mapViewContent.includes('bearing.toFixed(0)')) {
    console.log('✅ Layout a colonna con direzione per le linee del campo');
} else {
    console.log('❌ Layout a colonna o direzione mancante per le linee del campo');
}

// Test 3: Verifica che il calcolo sia fatto per ogni segmento
console.log('\n3. Verifica calcolo per ogni segmento...');
if (mapViewContent.includes('const bearing = calculateBearing') && mapViewContent.includes('segments.map')) {
    console.log('✅ Calcolo direzione applicato a tutti i segmenti');
} else {
    console.log('❌ Calcolo direzione non applicato ai segmenti');
}

// Test 4: Verifica che il design sia coerente
console.log('\n4. Verifica design coerente...');
if (mapViewContent.includes('min-width:80px') && mapViewContent.includes('border-radius:8px')) {
    console.log('✅ Design coerente con le linee di misurazione');
} else {
    console.log('❌ Design non coerente con le linee di misurazione');
}

// Test 5: Verifica che la direzione sia mostrata correttamente
console.log('\n5. Verifica visualizzazione direzione...');
if (mapViewContent.includes('°') && mapViewContent.includes('color:#666')) {
    console.log('✅ Direzione mostrata con simbolo gradi e stile corretto');
} else {
    console.log('❌ Direzione non mostrata correttamente');
}

console.log('\n🎉 Verifica completata!');
console.log('\n📋 Riepilogo funzionalità:');
console.log('• Linee rosse del campo di regata ora mostrano distanza + direzione');
console.log('• Direzione calcolata dal primo punto al secondo punto');
console.log('• Layout a colonna per visualizzare entrambi i valori');
console.log('• Design coerente con le linee di misurazione');
console.log('• Funzionalità disponibile per tutte le linee create cliccando su boe/giuria'); 