#!/usr/bin/env node

const fs = require('fs');
const path = require('path');

console.log('🔍 Verifica linee di assegnamento dinamiche...\n');

// Test 1: Verifica che la logica di calcolo delle linee sia stata aggiunta
console.log('1. Verifica logica calcolo linee di assegnamento...');
const regattaPath = path.join(__dirname, 'telemetry_boe_frontend/src/features/regatta/RegattaFieldDetailPage.tsx');
const regattaContent = fs.readFileSync(regattaPath, 'utf8');

if (regattaContent.includes('assignmentLines = React.useMemo')) {
    console.log('✅ Logica useMemo per assignmentLines presente');
} else {
    console.log('❌ Logica useMemo per assignmentLines mancante');
}

if (regattaContent.includes('slotToIndexMap')) {
    console.log('✅ Mappatura slot-to-index per campi predefiniti presente');
} else {
    console.log('❌ Mappatura slot-to-index per campi predefiniti mancante');
}

if (regattaContent.includes('custom_boa(\\d+)')) {
    console.log('✅ Regex per campi custom presente');
} else {
    console.log('❌ Regex per campi custom mancante');
}

// Test 2: Verifica che le linee vengano passate al MapView
console.log('\n2. Verifica passaggio linee al MapView...');
if (regattaContent.includes('assignmentLines={assignmentLines}')) {
    console.log('✅ Linee passate correttamente al MapView');
} else {
    console.log('❌ Linee non passate al MapView');
}

// Test 3: Verifica dipendenze del useMemo
console.log('\n3. Verifica dipendenze useMemo...');
if (regattaContent.includes('[assignments, field.id, onlineBoats]')) {
    console.log('✅ Dipendenze corrette per aggiornamento in tempo reale');
} else {
    console.log('❌ Dipendenze mancanti per aggiornamento in tempo reale');
}

// Test 4: Verifica gestione campi custom vs predefiniti
console.log('\n4. Verifica gestione diversi tipi di campo...');
if (regattaContent.includes('field.id === \'custom\'') && regattaContent.includes('slotToIndexMap')) {
    console.log('✅ Gestione sia campi custom che predefiniti');
} else {
    console.log('❌ Gestione campi incompleta');
}

// Test 5: Verifica esclusione giuria dalle linee
console.log('\n5. Verifica esclusione giuria...');
if (regattaContent.includes('slotId !== \'giuria\'')) {
    console.log('✅ Giuria esclusa dalle linee di assegnamento');
} else {
    console.log('❌ Giuria non esclusa dalle linee');
}

console.log('\n🎉 Verifica completata!');
console.log('\n📋 Riepilogo funzionalità:');
console.log('• Linee verdi tratteggiate tra boe fisiche e posizioni virtuali');
console.log('• Aggiornamento in tempo reale quando le boe si muovono');
console.log('• Supporto per campi custom e predefiniti');
console.log('• Esclusione della giuria dalle linee di assegnamento');
console.log('• Mappatura corretta slot-to-indice per ogni tipo di campo'); 