#!/usr/bin/env node

const fs = require('fs');
const path = require('path');

console.log('🔍 Verifica modifiche drag and drop boe...\n');

// Test 1: Verifica che i nuovi handler siano stati aggiunti
console.log('1. Verifica nuovi handler drag and drop...');
const regattaPath = path.join(__dirname, 'telemetry_boe_frontend/src/features/regatta/RegattaFieldDetailPage.tsx');
const regattaContent = fs.readFileSync(regattaPath, 'utf8');

const requiredFunctions = [
  'handleAssignedBoaDragStart',
  'handleAssignedBoaDrop', 
  'handleDragEnd'
];

let allFunctionsFound = true;
requiredFunctions.forEach(func => {
  if (regattaContent.includes(func)) {
    console.log(`✅ ${func} presente`);
  } else {
    console.log(`❌ ${func} mancante`);
    allFunctionsFound = false;
  }
});

// Test 2: Verifica che le card delle boe assegnate siano trascinabili
console.log('\n2. Verifica card boe assegnate trascinabili...');

// Verifica per gli slot custom
if (regattaContent.includes('draggable') && regattaContent.includes('onDragStart={e => handleAssignedBoaDragStart(e, assigned, slotId)}')) {
  console.log('✅ Card boe assegnate negli slot custom sono trascinabili');
} else {
  console.log('❌ Card boe assegnate negli slot custom non sono trascinabili');
}

// Verifica per gli slot predefiniti
if (regattaContent.includes('onDragStart={e => handleAssignedBoaDragStart(e, assigned, slot.id)}')) {
  console.log('✅ Card boe assegnate negli slot predefiniti sono trascinabili');
} else {
  console.log('❌ Card boe assegnate negli slot predefiniti non sono trascinabili');
}

// Test 3: Verifica gestione drag out
console.log('\n3. Verifica gestione drag out...');
if (regattaContent.includes('onDragEnd={handleDragEnd}')) {
  console.log('✅ Handler drag end presente');
} else {
  console.log('❌ Handler drag end mancante');
}

if (regattaContent.includes('data-slot-id')) {
  console.log('✅ Attributi data-slot-id aggiunti');
} else {
  console.log('❌ Attributi data-slot-id mancanti');
}

// Test 4: Verifica gestione drop fuori dagli slot
console.log('\n4. Verifica gestione drop fuori dagli slot...');
if (regattaContent.includes('onDrop={e => {') && regattaContent.includes('sourceSlotId')) {
  console.log('✅ Gestione drop avanzata presente');
} else {
  console.log('❌ Gestione drop avanzata mancante');
}

console.log('\n🎉 Verifica completata!');
console.log('\n📋 Riepilogo modifiche:');
console.log('• Boe assegnate ora sono trascinabili (draggable)');
console.log('• Quando trascinate fuori dagli slot, si deselezionano automaticamente');
console.log('• Possibilità di spostare boe tra slot diversi');
console.log('• Mantenuto il pulsante X per rimozione manuale');
console.log('• Cursor "grab" per indicare che le boe sono trascinabili'); 