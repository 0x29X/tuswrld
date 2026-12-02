/*
 * demo.js — sample menu data + browser interactions for the Instinct DUI.
 *
 * The Lua script feeds menu data over NUI and drives selection with its own
 * key hooks; this file fakes that so the page can be explored in a browser
 * with ?demo. In game (no ?demo) none of this runs.
 */

/* ---- shims for two helpers the original DUI expects from its NUI context ---- */
window.tickWatermark = window.tickWatermark || function () {};

window.watermarkDynamicValue = function (kind) {
    switch (kind) {
        case 'time': return new Date().toLocaleTimeString();
        case 'fps': return '144';
        case 'ping': return '23 ms';
        case 'players': return '128';
        default: return '—';
    }
};

/* ------------------------------- sample menu ------------------------------- */

const menuData = {
    tabs: [
        {
            label: 'Main',
            options: [
                {
                    name: 'Self Options',
                    navIcon: 'user',
                    tooltip: [
                        { label: 'Health', value: 100 },
                        { label: 'Armor', value: 100, bar: { color: '#0084ff', percent: 100 } },
                        { label: 'Godmode', text: { value: 'Enabled', color: '#1cd152' } }
                    ]
                },
                {
                    name: 'Vehicle Options',
                    navIcon: 'car',
                    tooltip: [
                        { label: 'Model', text: { value: 'Sultan RS', color: '#1cd152' } },
                        { label: 'Speed', value: '0 km/h' },
                        { label: 'Engine', text: { value: 'On', color: '#1cd152' } }
                    ]
                },
                { name: 'Weapon Options', navIcon: 'swords' },
                {
                    name: 'Player List',
                    navIcon: 'users',
                    tooltip: [
                        { label: 'Online', value: 128 },
                        { label: 'Nearby', value: 6 }
                    ]
                },
                { name: 'World Options', navIcon: 'globe' },
                { name: 'Server Info', navIcon: 'server' },
                { name: 'Session', separator: true },
                {
                    name: 'Settings',
                    navIcon: 'settings',
                    tooltip: [
                        { label: 'UI Scale', value: '100%' },
                        { label: 'Keybind', value: 'INSERT' }
                    ]
                },
                { name: 'Disconnect', navIcon: 'key' }
            ]
        },
        {
            label: 'Vehicle',
            options: [
                {
                    name: 'Speed Boost',
                    navIcon: 'activity',
                    range: { min: 0, max: 200, value: 60, step: 5 }
                },
                {
                    name: 'Godmode',
                    navIcon: 'shield',
                    checkbox: { checked: true }
                },
                {
                    name: 'Spawn Vehicle',
                    navIcon: 'car',
                    slider: {
                        value: 1,
                        options: [
                            { label: 'Sultan RS', value: 1 },
                            { label: 'Kuruma', value: 2 },
                            { label: 'Bati 801', value: 3 }
                        ]
                    },
                    tooltip: [
                        { label: 'Class', value: 'Sports' },
                        { label: 'Top Speed', value: '212 km/h' }
                    ]
                },
                {
                    name: 'Repair Vehicle',
                    navIcon: 'wrench',
                    button: { label: 'Repair' }
                },
                { name: 'Vehicle Mods', separator: true },
                {
                    name: 'Engine Level',
                    navIcon: 'settings',
                    range: { min: 0, max: 4, value: 4, step: 1 }
                },
                {
                    name: 'Neon Lights',
                    navIcon: 'eye',
                    checkbox: { checked: false }
                }
            ]
        },
        {
            label: 'Players',
            options: [
                {
                    name: 'Michael B.',
                    navIcon: 'chevron-right',
                    tooltip: [
                        { label: 'ID', value: 12 },
                        { label: 'Ping', value: '23 ms' },
                        { label: 'Health', value: 92, bar: { color: '#ff2222', percent: 92 } },
                        { label: 'Distance', value: '18m' }
                    ]
                },
                {
                    name: 'Tommy V.',
                    navIcon: 'chevron-right',
                    tooltip: [
                        { label: 'ID', value: 34 },
                        { label: 'Ping', value: '41 ms' },
                        { label: 'Distance', value: '64m' }
                    ]
                },
                {
                    name: 'Franklin C.',
                    navIcon: 'chevron-right',
                    tooltip: [
                        { label: 'ID', value: 7 },
                        { label: 'Ping', value: '19 ms' },
                        { label: 'Distance', value: '112m' }
                    ]
                },
                { name: 'Nearby Players', separator: true },
                { name: 'Copy Names', navIcon: 'folder' }
            ]
        },
        {
            label: 'Settings',
            options: [
                {
                    name: 'UI Scale',
                    navIcon: 'activity',
                    range: { min: 50, max: 150, value: 100, step: 5 }
                },
                {
                    name: 'Animations',
                    navIcon: 'eye',
                    checkbox: { checked: true }
                },
                {
                    name: 'Watermark',
                    navIcon: 'globe',
                    slider: {
                        value: 1,
                        options: [
                            { label: 'Off', value: 1 },
                            { label: 'Centered', value: 2 },
                            { label: 'Corner', value: 3 }
                        ]
                    }
                },
                { name: 'Reset Settings', navIcon: 'settings', button: { label: 'Reset' } }
            ]
        }
    ]
};

/* ------------------------------- interactions ------------------------------ */

const itemsList = document.getElementById('items-list');
const tabsEl = document.getElementById('menu-tabs');

let activeTab = 0;
let selectedIndex = 0;

function currentOptions() {
    return (menuData.tabs[activeTab] && menuData.tabs[activeTab].options) || [];
}

function firstSelectable(options) {
    for (let i = 0; i < options.length; i++) {
        if (!options[i].separator) return i;
    }
    return 0;
}

function paintTooltip(index) {
    const option = currentOptions()[index];
    if (window.updateTooltip) {
        window.updateTooltip(option && option.tooltip ? option.tooltip : null);
    }
}

function select(index) {
    const options = currentOptions();
    if (index < 0 || index >= options.length || options[index].separator) return;
    selectedIndex = index;
    window.updateSelection(index);
    paintTooltip(index);
}

function step(direction) {
    const options = currentOptions();
    const total = options.length;
    if (!total) return;

    let index = selectedIndex;
    for (let n = 0; n < total; n++) {
        index = (index + direction + total) % total;
        if (!options[index].separator) {
            select(index);
            return;
        }
    }
}

function activateTab(tabIndex) {
    activeTab = tabIndex;
    window.updateTab(activeTab);
    select(firstSelectable(currentOptions()));
}

/**
 * Left / right arrows: change the value of the selected component the same way
 * the in-game menu does. With nothing adjustable selected, they switch tabs.
 */
function adjustSelected(direction) {
    const index = selectedIndex;
    const option = currentOptions()[index];
    if (!option) return;

    if (option.slider) {
        const count = option.slider.options.length;
        const next = Math.min(count, Math.max(1, (option.slider.value || 1) + direction));
        if (next !== option.slider.value) {
            option.slider.value = next;
            window.updateSlider(index, next);
        }
        return;
    }

    if (option.range) {
        const stepSize = option.range.step || 1;
        const next = Math.min(
            option.range.max,
            Math.max(option.range.min, (option.range.value || option.range.min) + direction * stepSize)
        );
        if (next !== option.range.value) {
            option.range.value = next;
            window.updateRange(index, next);
        }
        return;
    }

    if (option.checkbox && !option.checkbox.locked) {
        option.checkbox.checked = !option.checkbox.checked;
        window.updateCheckbox(index, option.checkbox.checked);
        return;
    }

    const total = menuData.tabs.length;
    activateTab((activeTab + direction + total) % total);
}

itemsList.addEventListener('click', (event) => {
    if (window.__duiLoaded) return;

    const item = event.target.closest('.menu-item');
    if (!item) return;

    const index = parseInt(item.dataset.index, 10);
    const option = currentOptions()[index];
    if (!option || option.separator) return;

    select(index);

    if (option.button) {
        window.showNotification('info', 'Instinct', `${option.name} pressed.`, 3000);
    }
});

itemsList.addEventListener('wheel', (event) => {
    if (window.__duiLoaded) return;
    if (event.target.type === 'range') return;
    event.preventDefault();
    step(event.deltaY > 0 ? 1 : -1);
}, { passive: false });

tabsEl.addEventListener('click', (event) => {
    if (window.__duiLoaded) return;

    const tab = event.target.closest('.tab-item');
    if (!tab) return;

    const index = parseInt(tab.dataset.index, 10) || 0;
    activeTab = index;
    window.updateTab(index);

    setTimeout(() => select(firstSelectable(currentOptions())), 20);
});

document.addEventListener('keydown', (event) => {
    if (window.__duiLoaded) return;
    if (event.target.tagName === 'INPUT') return;

    switch (event.key) {
        case 'ArrowDown':
            event.preventDefault();
            step(1);
            break;
        case 'ArrowUp':
            event.preventDefault();
            step(-1);
            break;
        case 'ArrowRight':
            event.preventDefault();
            adjustSelected(1);
            break;
        case 'ArrowLeft':
            event.preventDefault();
            adjustSelected(-1);
            break;
    }
});

/* ------------------------------ demo controls ------------------------------ */

const themeColors = ['#3f9bff', '#2ecc71', '#ff9f43', '#e056fd', '#ff4757'];
let themeIndex = 0;
let progressTimer = null;
let watermarkOn = false;

document.querySelector('.demo-bar').addEventListener('click', (event) => {
    const button = event.target.closest('button');
    if (!button) return;

    switch (button.dataset.demo) {
        case 'notify':
            window.showNotification('success', 'Instinct', 'DUI running outside FiveM.', 4500);
            break;

        case 'progress':
            window.showProgressBar();
            if (progressTimer) clearInterval(progressTimer);
            {
                let percent = 0;
                progressTimer = setInterval(() => {
                    percent += 4;
                    window.updateProgressBar(Math.min(percent, 100), 'Injecting resource…', 'instinct_menu');
                    if (percent >= 100) {
                        clearInterval(progressTimer);
                        progressTimer = null;
                        setTimeout(() => window.hideProgressBar(), 700);
                    }
                }, 60);
            }
            break;

        case 'input':
            window.showInput({
                header: 'Enter value',
                value: 'Instinct',
                placeholder: 'Type something…',
                selectionStart: 0,
                selectionEnd: 8
            });
            setTimeout(() => window.hideInput(), 4000);
            break;

        case 'watermark':
            watermarkOn = !watermarkOn;
            window.setWatermark({
                visible: watermarkOn,
                segments: [
                    { label: 'Instinct', value: 'v1.1', brand: true },
                    { label: 'FPS', dynamic: 'fps' },
                    { label: 'Ping', dynamic: 'ping' },
                    { label: 'Players', dynamic: 'players' }
                ],
                position: { centered: true, top: '1.6vh' }
            });
            break;

        case 'theme':
            themeIndex = (themeIndex + 1) % themeColors.length;
            window.updateMenuColors({ mainColor: themeColors[themeIndex], backColor: '#000000' });
            break;
    }
});

/* ------------------------------- bootstrap -------------------------------- */

window.buildMenu(menuData);
window.updateTab(activeTab);
window.updateSelection(firstSelectable(currentOptions()));
paintTooltip(selectedIndex);
