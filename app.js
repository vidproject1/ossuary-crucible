// DOM Elements
const chatLog = document.getElementById('chat-log');
const choiceArea = document.getElementById('choice-area');
const btnNewGame = document.getElementById('btn-new-game');
const btnContinue = document.getElementById('btn-continue');
const btnRestart = document.getElementById('btn-restart');
const btnStatus = document.getElementById('btn-status');
const btnInventory = document.getElementById('btn-inventory');
const statusPanel = document.getElementById('status-panel');
const inventoryPanel = document.getElementById('inventory-panel');
const statusContent = document.getElementById('status-content');
const inventoryContent = document.getElementById('inventory-content');
const tabBtns = document.querySelectorAll('.tab-btn');
const closePanelBtns = document.querySelectorAll('.close-panel');

// Game State
let story = null;
// storyContent is now loaded globally from story_content.js
let activeTab = 'wearables';

// RPG Data Model
const enemies = {
    'goblin': { name: 'Goblin', hp: 30, damage: 5, xp: 10, gold: 5 },
    'wolf': { name: 'Wolf', hp: 20, damage: 4, xp: 15, gold: 0 },
    'bandit': { name: 'Bandit', hp: 60, damage: 10, xp: 25, gold: 15 },
    'boss': { name: 'Dark Knight', hp: 150, damage: 15, xp: 100, gold: 100 }
};

const itemsDb = {
    'w_bone_shiv': { name: "Bone Shiv", type: "weapon", damage: 5 },
    'w_sword': { name: "Rusty Sword", type: "weapon", damage: 10 },
    'a_rags': { name: "Rags", type: "wearable", defense: 1 },
    'c_potion': { name: "Health Potion", type: "consumable", effect: "heal", amount: 30 }
};

const defaultGameState = {
    stats: {
        health: 100,
        maxHealth: 100,
        energy: 100,
        money: 0,
        strength: 10,
        agility: 10,
        charisma: 10,
        intelligence: 10,
        luck: 10
    },
    inventory: {
        wearables: [],   // Items like armor, clothes
        weapons: [],     // Items like swords, guns
        consumables: [], // Items like potions, food
        enhancers: []    // Items like skill books, gems
    },
    equipment: {
        wearable: null,
        weapon: null
    },
    buffs: [], // Array of { stat, amount, turns }
    turn: 0
};

let rpgState = JSON.parse(JSON.stringify(defaultGameState));
let combatState = null; // { enemyId, enemyHp, maxHp, log: [] }
let pendingCombat = null; // Used to trigger combat after text render

// RPG Helper Functions
function resetRpgState() {
    rpgState = JSON.parse(JSON.stringify(defaultGameState));
}

function updateStat(statName, value, operation = 'add') {
    if (!rpgState.stats.hasOwnProperty(statName)) {
        console.warn(`Stat ${statName} not found.`);
        return;
    }
    
    if (operation === 'set') {
        rpgState.stats[statName] = value;
    } else {
        rpgState.stats[statName] += value;
    }
    console.log(`Stat ${statName} updated to ${rpgState.stats[statName]}`);
}

function addItem(category, id, qty = 1) {
    if (!rpgState.inventory[category]) {
        console.warn(`Category ${category} not found.`);
        return;
    }
    
    const existingItem = rpgState.inventory[category].find(i => i.id === id);
    if (existingItem) {
        existingItem.qty += qty;
    } else {
        rpgState.inventory[category].push({ id: id, qty: qty });
    }
    console.log(`Added ${qty} x ${id} to ${category}`);
}

function removeItem(category, id, qty = 1) {
    if (!rpgState.inventory[category]) return;
    
    const idx = rpgState.inventory[category].findIndex(i => i.id === id);
    if (idx > -1) {
        rpgState.inventory[category][idx].qty -= qty;
        if (rpgState.inventory[category][idx].qty <= 0) {
            rpgState.inventory[category].splice(idx, 1);
        }
        console.log(`Removed ${qty} x ${id} from ${category}`);
    }
}

function equipItem(slot, id) {
    if (!rpgState.equipment.hasOwnProperty(slot)) return;
    
    // Logic: Item must be in inventory to equip (simplified for now: just setting ID)
    // Real logic would require checking inventory type vs slot
    rpgState.equipment[slot] = id;
    console.log(`Equipped ${id} to ${slot}`);
}

function unequipItem(slot) {
    if (rpgState.equipment.hasOwnProperty(slot)) {
        rpgState.equipment[slot] = null;
        console.log(`Unequipped ${slot}`);
    }
}

function addBuff(stat, amount, turns) {
    rpgState.buffs.push({ stat, amount, turns });
    console.log(`Buff added: ${stat} ${amount > 0 ? '+' : ''}${amount} for ${turns} turns`);
}

function tickBuffs() {
    rpgState.turn++;
    // Tick down buffs
    for (let i = rpgState.buffs.length - 1; i >= 0; i--) {
        rpgState.buffs[i].turns--;
        if (rpgState.buffs[i].turns <= 0) {
            console.log(`Buff expired: ${rpgState.buffs[i].stat}`);
            rpgState.buffs.splice(i, 1);
        }
    }
}

// Init
async function init() {
    btnNewGame.addEventListener('click', startNewGame);
    btnContinue.addEventListener('click', continueGame);
    btnRestart.addEventListener('click', restartGame);
    
    btnStatus.addEventListener('click', toggleStatusPanel);
    btnInventory.addEventListener('click', toggleInventoryPanel);
    
    closePanelBtns.forEach(btn => {
        btn.addEventListener('click', () => {
            statusPanel.classList.add('hidden');
            inventoryPanel.classList.add('hidden');
        });
    });

    tabBtns.forEach(btn => {
        btn.addEventListener('click', (e) => {
            activeTab = e.target.dataset.tab;
            tabBtns.forEach(b => b.classList.remove('active'));
            e.target.classList.add('active');
            renderInventory();
        });
    });

    // Check for inkjs
    if (typeof inkjs === 'undefined') {
        appendMessage("Error: inkjs not found. Please ensure ink.min.js is in the directory.", 'system');
        return;
    }

    // Check for story content
    if (typeof window.storyContent === 'undefined') {
        appendMessage("Error: story_content.js not loaded.", 'system');
        return;
    }
    
    appendMessage("Story loaded. Ready to play.", 'system');
}

// Actions
function startNewGame() {
    if (!window.storyContent) {
        appendMessage("Cannot start: Story not loaded.", 'system');
        return;
    }
    
    clearChat();
    appendMessage("Starting new game...", 'system');
    
    // Reset RPG State
    resetRpgState();

    // Initialize Ink Story
    story = new inkjs.Story(window.storyContent);
    
    // Start the loop
    continueStory();
}

function continueGame() {
    if (!window.storyContent) {
        appendMessage("Cannot continue: Story not loaded.", 'system');
        return;
    }

    const savedState = localStorage.getItem('inkSave');
    const savedRpgState = localStorage.getItem('rpgSave');

    if (!savedState) {
        appendMessage("No saved game found.", 'system');
        return;
    }

    clearChat();
    appendMessage("Resuming game...", 'system');

    // Initialize and Load
    story = new inkjs.Story(window.storyContent);
    try {
        story.state.LoadJson(savedState);
        if (savedRpgState) {
            rpgState = JSON.parse(savedRpgState);
        }
        continueStory();
    } catch (e) {
        appendMessage("Error loading save: " + e.message, 'system');
        console.error(e);
    }
}

function restartGame() {
    if (confirm("Are you sure you want to restart? This will overwrite your save.")) {
        localStorage.removeItem('inkSave');
        localStorage.removeItem('rpgSave');
        startNewGame();
    }
}

function saveGame() {
    if (story) {
        const savedState = story.state.ToJson();
        localStorage.setItem('inkSave', savedState);
        localStorage.setItem('rpgSave', JSON.stringify(rpgState));
    }
}

// UI Helpers
function toggleStatusPanel() {
    inventoryPanel.classList.add('hidden');
    statusPanel.classList.toggle('hidden');
    if (!statusPanel.classList.contains('hidden')) {
        renderStatus();
    }
}

function toggleInventoryPanel() {
    statusPanel.classList.add('hidden');
    inventoryPanel.classList.toggle('hidden');
    if (!inventoryPanel.classList.contains('hidden')) {
        renderInventory();
    }
}

function renderStatus() {
    let html = '';
    
    // Main Stats
    html += `<div class="stat-row"><strong>Health</strong> <span>${rpgState.stats.health}</span></div>`;
    html += `<div class="stat-row"><strong>Energy</strong> <span>${rpgState.stats.energy}</span></div>`;
    html += `<div class="stat-row"><strong>Money</strong> <span>${rpgState.stats.money}</span></div>`;
    html += `<hr>`;
    
    // Attributes
    for (const [key, val] of Object.entries(rpgState.stats)) {
        if (['health', 'energy', 'money'].includes(key)) continue;
        html += `<div class="stat-row"><strong>${key.charAt(0).toUpperCase() + key.slice(1)}</strong> <span>${val}</span></div>`;
    }
    
    html += `<hr>`;
    
    // Equipment
    html += `<div class="stat-row"><strong>Weapon</strong> <span>${rpgState.equipment.weapon || 'None'}</span></div>`;
    html += `<div class="stat-row"><strong>Wearable</strong> <span>${rpgState.equipment.wearable || 'None'}</span></div>`;
    
    // Buffs
    if (rpgState.buffs.length > 0) {
        html += `<hr><h4>Active Buffs</h4>`;
        rpgState.buffs.forEach(buff => {
            html += `<div class="buff-row">${buff.stat} ${buff.amount > 0 ? '+' : ''}${buff.amount} (${buff.turns} turns)</div>`;
        });
    }

    statusContent.innerHTML = html;
}

function renderInventory() {
    const items = rpgState.inventory[activeTab] || [];
    let html = '';
    
    if (items.length === 0) {
        html = '<div style="padding:10px; text-align:center; color:#777;">Empty</div>';
    } else {
        items.forEach(item => {
            html += `<div class="inv-item">
                <span>${item.id} (x${item.qty})</span>
                <div>`;
            
            // Contextual buttons
            if (activeTab === 'wearables' || activeTab === 'weapons') {
                const slot = activeTab === 'wearables' ? 'wearable' : 'weapon';
                const isEquipped = rpgState.equipment[slot] === item.id;
                
                if (isEquipped) {
                    html += `<button onclick="unequipItem('${slot}'); renderInventory();">Unequip</button>`;
                } else {
                    html += `<button onclick="equipItem('${slot}', '${item.id}'); renderInventory();">Equip</button>`;
                }
            } else if (activeTab === 'consumables' || activeTab === 'enhancers') {
                 html += `<button onclick="useItem('${activeTab}', '${item.id}');">Use</button>`;
            }
            
            html += `</div></div>`;
        });
    }
    
    inventoryContent.innerHTML = html;
}

function useItem(category, id) {
    // Placeholder for item usage logic
    // Ideally, items would have effects defined in JS or via tags
    // For now, we just consume 1
    console.log(`Used ${id}`);
    removeItem(category, id, 1);
    renderInventory();
    renderStatus(); // Update status in case it affected stats
}

// Core Game Loop
function continueStory() {
    if (!story) return;

    // Generate story text
    while (story.canContinue) {
        if (pendingCombat) break; // Pause rendering if combat is triggered

        const text = story.Continue();
        
        // Process tags for the current line
        const tags = story.currentTags;
        if (tags && tags.length > 0) {
            processTags(tags);
        }

        if (text.trim().length > 0) {
            appendMessage(text, 'system');
        }
    }

    if (pendingCombat) {
        startCombat(pendingCombat);
        pendingCombat = null;
        return;
    }

    // Check for choices
    if (story.currentChoices.length > 0) {
        saveGame(); // Autosave at choice points
        
        // Filter choices based on RPG state conditions
        // We look for tags on choices like #REQ:stat>val or #REQ:item:id
        // Since inkjs choice objects don't always expose tags easily on the choice itself before choosing in some versions,
        // we might rely on the text content if tags aren't available, but standard Ink puts tags on choices.
        // Let's check choice.tags (if available in this version of inkjs)
        
        const validChoices = story.currentChoices.filter(choice => {
            // If the library version exposes tags on choices, we use them.
            // Note: inkjs 2.0+ usually does.
            if (!choice.tags || choice.tags.length === 0) return true;
            
            return checkChoiceTags(choice.tags);
        });

        showChoices(validChoices);
    } else {
        localStorage.removeItem('inkSave'); // Clear save on end
        localStorage.removeItem('rpgSave');
        appendMessage("--- The End ---", 'system');
    }
}

function checkChoiceTags(tags) {
    // Return true if all requirements are met
    for (const tag of tags) {
        const parts = tag.split(' ');
        const command = parts[0].toUpperCase();
        
        if (command === 'REQ') {
            // Syntax: #REQ <type> <param> <op> <val>
            // Examples:
            // #REQ stat strength > 5
            // #REQ money > 50
            // #REQ item w_sword
            
            // Simplified parsing
            const type = parts[1].toLowerCase();
            
            if (type === 'stat') {
                const stat = parts[2];
                const op = parts[3];
                const val = parseInt(parts[4]);
                const currentVal = rpgState.stats[stat] || 0;
                
                if (op === '>' && !(currentVal > val)) return false;
                if (op === '<' && !(currentVal < val)) return false;
                if (op === '>=' && !(currentVal >= val)) return false;
                if (op === '<=' && !(currentVal <= val)) return false;
                if (op === '=' && !(currentVal === val)) return false;
            }
            else if (type === 'money') {
                const op = parts[2];
                const val = parseInt(parts[3]);
                const currentVal = rpgState.stats.money;
                
                if (op === '>' && !(currentVal > val)) return false;
                if (op === '<' && !(currentVal < val)) return false;
                if (op === '>=' && !(currentVal >= val)) return false;
                if (op === '<=' && !(currentVal <= val)) return false;
                if (op === '=' && !(currentVal === val)) return false;
            }
            else if (type === 'item') {
                const itemId = parts[2];
                // Check if item exists in any category
                let found = false;
                for (const cat in rpgState.inventory) {
                    if (rpgState.inventory[cat].find(i => i.id === itemId)) {
                        found = true;
                        break;
                    }
                }
                if (!found) return false;
            }
        }
    }
    return true;
}

// Combat System
function startCombat(enemyId) {
    const enemyData = enemies[enemyId];
    if (!enemyData) {
        console.error(`Enemy ${enemyId} not found.`);
        return;
    }

    combatState = {
        id: enemyId,
        name: enemyData.name,
        hp: enemyData.hp,
        maxHp: enemyData.hp,
        damage: enemyData.damage,
        gold: enemyData.gold,
        xp: enemyData.xp
    };

    appendMessage(`⚔️ Combat Started! You are fighting a ${enemyData.name}.`, 'system');
    renderCombatUI();
}

function renderCombatUI() {
    choiceArea.innerHTML = '';
    
    // Status Bar
    const statusDiv = document.createElement('div');
    statusDiv.style.padding = '5px';
    statusDiv.style.marginBottom = '5px';
    statusDiv.style.color = '#e74c3c';
    statusDiv.innerHTML = `<strong>${combatState.name}</strong> HP: ${combatState.hp}/${combatState.maxHp}`;
    choiceArea.appendChild(statusDiv);

    // Actions
    const actions = [
        { text: "⚔️ Attack", action: 'attack' },
        { text: "🛡️ Defend", action: 'defend' },
        { text: "💊 Heal (Potion)", action: 'heal' },
        { text: "🏃 Flee", action: 'flee' }
    ];

    actions.forEach(act => {
        const btn = document.createElement('button');
        btn.classList.add('choice-btn');
        btn.textContent = act.text;
        btn.onclick = () => handleCombatAction(act.action);
        choiceArea.appendChild(btn);
    });
}

function handleCombatAction(action) {
    if (!combatState) return;

    // Player Turn
    let playerDmg = 0;
    let playerLog = "";

    if (action === 'attack') {
        // Damage = (Strength / 2) + Weapon Damage
        const baseDmg = Math.floor(rpgState.stats.strength / 2);
        
        let weaponDmg = 0;
        if (rpgState.equipment.weapon) {
            const weaponId = rpgState.equipment.weapon;
            if (itemsDb[weaponId]) {
                weaponDmg = itemsDb[weaponId].damage || 0;
            } else {
                // Fallback if item not in DB but follows naming convention or just has base value
                // For now, assume simple fallback
                weaponDmg = 2; 
            }
        }

        playerDmg = Math.max(1, baseDmg + weaponDmg);
        
        // Critical hit chance (based on Luck/Agility?)
        // Simple crit: 10% chance for 1.5x damage
        if (Math.random() < 0.1) {
            playerDmg = Math.floor(playerDmg * 1.5);
            playerLog = `CRITICAL HIT! You hit ${combatState.name} for ${playerDmg} damage.`;
        } else {
            playerLog = `You hit ${combatState.name} for ${playerDmg} damage.`;
        }
        
        combatState.hp -= playerDmg;
    } 
    else if (action === 'defend') {
        playerLog = "You brace yourself for impact.";
        // Defense logic handled in enemy turn
    }
    else if (action === 'heal') {
        // Check for potion
        // Look for any item starting with 'c_' that has 'heal' effect or just hardcode 'potion' for now
        // Let's rely on inventory check for now.
        // User instruction implied specific potion logic.
        // Let's check for 'c_potion' or just any item with 'potion' in ID?
        // We'll stick to a standard 'c_potion' or simply check consumables.
        
        // Find first consumable? Or specific 'potion'?
        // Let's assume ID 'c_potion' or 'potion'
        const potion = rpgState.inventory['consumables'].find(i => i.id.includes('potion'));
        
        if (potion && potion.qty > 0) {
            // Heal amount
            const healAmt = 30;
            updateStat('health', healAmt, 'add');
            if (rpgState.stats.health > rpgState.stats.maxHealth) rpgState.stats.health = rpgState.stats.maxHealth;
            
            removeItem('consumables', potion.id, 1);
            playerLog = `You drank a potion and recovered ${healAmt} HP.`;
        } else {
            playerLog = "You search your pockets but find no healing items!";
        }
    }
    else if (action === 'flee') {
        // Flee chance based on Agility vs Enemy Level (simplified)
        // Base 40% + (Agility * 2)%
        const fleeChance = 0.4 + (rpgState.stats.agility * 0.02);
        
        if (Math.random() < fleeChance) {
            appendMessage("You scrambled away into the shadows!", 'player');
            endCombat('flee');
            return;
        } else {
            playerLog = "You tried to run, but the enemy blocked your path!";
        }
    }

    appendMessage(playerLog, 'player');

    // Win Check
    if (combatState.hp <= 0) {
        appendMessage(`${combatState.name} is defeated!`, 'system');
        endCombat('win');
        return;
    }

    // Enemy Turn
    // Enemy damage logic
    let enemyDmg = combatState.damage;
    
    // Check defense
    if (action === 'defend') {
        enemyDmg = Math.floor(enemyDmg / 2);
    }
    
    // Armor reduction
    let defense = 0;
    if (rpgState.equipment.wearable) {
         const armorId = rpgState.equipment.wearable;
         if (itemsDb[armorId]) {
             defense = itemsDb[armorId].defense || 0;
         }
    }
    
    // Final calc
    enemyDmg = Math.max(0, enemyDmg - defense);

    updateStat('health', -enemyDmg, 'add');
    appendMessage(`${combatState.name} attacks you for ${enemyDmg} damage!`, 'system');

    // Loss Check
    if (rpgState.stats.health <= 0) {
        appendMessage("You have been slain...", 'system');
        endCombat('lose');
        return;
    }

    // Next Round
    renderCombatUI();
}

function endCombat(result) {
    if (result === 'win') {
        // Rewards
        if (combatState.gold > 0) {
            updateStat('money', combatState.gold, 'add');
            appendMessage(`You found ${combatState.gold} gold.`, 'system');
        }
        // Set Ink variable
        // Assuming we use a standard variable 'fight_outcome'
        // Or we rely on the tag logic.
        // For now, let's just resume story.
        // If we want Ink to know, we set a var.
        try {
            story.variablesState["fight_outcome"] = "win";
        } catch(e) {}
    } 
    else if (result === 'lose') {
        try {
            story.variablesState["fight_outcome"] = "lose";
        } catch(e) {}
        // Game Over logic? Or let Ink handle it?
    }
    else if (result === 'flee') {
        try {
            story.variablesState["fight_outcome"] = "flee";
        } catch(e) {}
    }

    combatState = null;
    choiceArea.innerHTML = '';
    
    // Resume Ink
    continueStory();
}

function handleChoice(choiceIndex) {
    // Render player choice (we need the text, but inkjs choices objects have .text)
    // We'll re-fetch the choice object from the story state or just pass it in
    // But wait, story.ChooseChoiceIndex(index) is what we call.
    
    // For UI purposes, we should have the text. 
    // In showChoices, we bound the click.
    
    story.ChooseChoiceIndex(choiceIndex);
    
    // Increment turn and tick buffs
    tickBuffs();
    
    // Clear old choices
    choiceArea.innerHTML = '';
    
    // Display what the user picked (optional, but good for chat history)
    // Note: Ink might repeat the text if configured, but here we manually append it.
    // However, we need the text *before* we choose. 
    // showChoices handles the UI, so let's pass the text there.
    
    continueStory();
}

// Tag Parsing
function processTags(tags) {
    tags.forEach(tag => {
        // Tag format can be "#STAT health + 1" (from Ink) or just "STAT health + 1" (if pre-parsed)
        // inkjs returns tags as strings like "STAT health + 1"
        const cleanTag = tag.trim();
        const parts = cleanTag.split(/\s+/); // Split by any whitespace
        const command = parts[0].toUpperCase();
        
        console.log(`Processing tag: ${cleanTag}`);

        switch (command) {
            case 'STAT':
                // #STAT <name> <+/-number|=number>
                // Example: STAT health = 100
                // Example: STAT intelligence + 1
                if (parts.length >= 3) {
                    const statName = parts[1];
                    // Parts[2] could be '=', '+', or '100', or '+1'
                    // Case 1: STAT health = 100 (parts: STAT, health, =, 100)
                    // Case 2: STAT intelligence + 1 (parts: STAT, intelligence, +, 1)
                    // Case 3: STAT intelligence +1 (parts: STAT, intelligence, +1)
                    
                    let op = 'add';
                    let valStr = '';
                    
                    if (parts[2] === '=') {
                        op = 'set';
                        valStr = parts[3];
                    } else if (parts[2] === '+' || parts[2] === 'add') {
                        op = 'add';
                        valStr = parts[3];
                    } else if (parts[2] === '-' || parts[2] === 'sub') {
                        op = 'add';
                        valStr = '-' + parts[3];
                    } else {
                        // Assume format: STAT intelligence +1 or STAT intelligence 1
                        valStr = parts[2];
                    }
                    
                    let val = parseInt(valStr.replace(/[^\d-]/g, ''));
                    if (isNaN(val)) val = 0; // Safety check
                    
                    // Direct '=' override check in valStr
                    if (valStr.startsWith('=')) {
                        op = 'set';
                        val = parseInt(valStr.substring(1));
                    }

                    updateStat(statName, val, op);
                }
                break;
            
            case 'MONEY':
                // #MONEY <+/-number|=number>
                // Example: MONEY = 0
                // Example: MONEY + 5
                if (parts.length >= 2) {
                    let valStr = '';
                    let op = 'add';
                    
                    if (parts[1] === '=') {
                        op = 'set';
                        valStr = parts[2];
                    } else if (parts[1] === '+') {
                        op = 'add';
                        valStr = parts[2];
                    } else {
                        valStr = parts[1];
                    }

                    let val = parseInt(valStr.replace(/[^\d-]/g, ''));
                    if (isNaN(val)) val = 0;
                    
                    if (valStr.startsWith('=')) {
                        op = 'set';
                        val = parseInt(valStr.substring(1));
                    }
                    
                    updateStat('money', val, op);
                }
                break;

            case 'ITEM':
                // #ITEM add <id> <qty>
                // #ITEM remove <id> <qty>
                if (parts.length >= 4) {
                    const action = parts[1].toLowerCase();
                    const id = parts[2];
                    const qty = parseInt(parts[3]) || 1;
                    
                    // Infer category from ID prefix or metadata (simplified here: "w_" -> weapon, "a_" -> wearable, etc.)
                    // For this milestone, we'll try to guess or use a default 'consumables' if unknown
                    // Better approach: User instruction implies just ID. Let's assume a mapping or search all?
                    // Instruction says: inventory categories: wearables, weapons, consumables, enhancers
                    // Let's deduce category or add a param. 
                    // Wait, instruction: #ITEM add <id> <qty>.
                    // We need to know which category. Let's assume the ID contains the hint or we check all.
                    // For simplicity/robustness: check if id starts with:
                    // 'w_' -> weapons
                    // 'a_' -> wearables (armor)
                    // 'c_' -> consumables
                    // 'e_' -> enhancers
                    // Default to consumables
                    
                    let category = 'consumables';
                    if (id.startsWith('w_')) category = 'weapons';
                    else if (id.startsWith('a_')) category = 'wearables';
                    else if (id.startsWith('e_')) category = 'enhancers';
                    
                    if (action === 'add') {
                        addItem(category, id, qty);
                    } else if (action === 'remove') {
                        removeItem(category, id, qty);
                    }
                }
                break;

            case 'EQUIP':
                // #EQUIP wearable <id>
                // #EQUIP weapon <id>
                if (parts.length >= 3) {
                    const slot = parts[1].toLowerCase(); // wearable or weapon
                    const id = parts[2];
                    equipItem(slot, id);
                }
                break;

            case 'UNEQUIP':
                // #UNEQUIP wearable|weapon
                if (parts.length >= 2) {
                    const slot = parts[1].toLowerCase();
                    unequipItem(slot);
                }
                break;

            case 'BUFF':
                // #BUFF <stat> <+number> <turns>
                if (parts.length >= 4) {
                    const stat = parts[1];
                    const amount = parseInt(parts[2]);
                    const turns = parseInt(parts[3]);
                    addBuff(stat, amount, turns);
                }
                break;
            
            case 'FIGHT':
                // #FIGHT <enemyId>
                if (parts.length >= 2) {
                    const enemyId = parts[1];
                    pendingCombat = enemyId;
                }
                break;

            default:
                console.log(`Unknown tag command: ${command}`);
        }
    });
}



// UI Functions
function clearChat() {
    chatLog.innerHTML = '';
    choiceArea.innerHTML = '';
}

function appendMessage(text, type) {
    const msgDiv = document.createElement('div');
    msgDiv.classList.add('message', type);
    msgDiv.textContent = text;
    chatLog.appendChild(msgDiv);
    chatLog.scrollTop = chatLog.scrollHeight;
}

function showChoices(choices) {
    choiceArea.innerHTML = '';
    choices.forEach((choice) => {
        const btn = document.createElement('button');
        btn.classList.add('choice-btn');
        btn.textContent = choice.text;
        
        // We capture the index and text
        btn.onclick = () => {
            appendMessage(choice.text, 'player');
            handleChoice(choice.index);
        };
        
        choiceArea.appendChild(btn);
    });
}

// Boot
window.addEventListener('DOMContentLoaded', init);
if ('serviceWorker' in navigator) {
    window.addEventListener('load', () => {
        navigator.serviceWorker.register('./service-worker.js');
    });
}
