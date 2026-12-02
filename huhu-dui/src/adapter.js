/*
 * adapter.js — bridge for instinct.lua's DUI protocol.
 *
 * instinct.lua talks to its DUI with { action = "showUI" | "updateElements" |
 * "keydown" | "showNotification" | "updateKeyboard", ... } sent through
 * MachoSendDuiMessage. This file receives those payloads and drives the
 * Instinct DUI panel (window.buildMenu / updateTab / updateSelection / …).
 */
(() => {
    if (window.__instinctAdapter) return;
    window.__instinctAdapter = true;

    const ICONS = {
        person: 'user',
        user: 'user',
        users: 'users',
        'users-three': 'users',
        car: 'car',
        jeep: 'car',
        globe: 'globe',
        shield: 'shield',
        'shield-check': 'shield',
        key: 'key',
        gear: 'settings',
        'gear-six': 'settings',
        clock: 'clock',
        activity: 'activity',
        wifi: 'wifi',
        server: 'server',
        folder: 'folder',
        calendar: 'calendar',
        eye: 'eye',
        crosshair: 'crosshair',
        swords: 'swords',
        wrench: 'wrench',
        'caret-right': 'chevron-right',
        trophy: 'activity',
        skull: 'shield',
        timer: 'clock'
    };

    function iconFor(name) {
        if (!name) return null;

        const key = String(name)
            .trim()
            .replace(/^ph-/, '')
            .replace(/^ph\s+/, '')
            .toLowerCase();

        return ICONS[key] || 'ellipsis';
    }

    const number = (value, fallback) =>
        typeof value === 'number' && isFinite(value) ? value : fallback;

    const clamp = (value, min, max) => Math.min(max, Math.max(min, value));

    function toOptions(elements) {
        return (Array.isArray(elements) ? elements : []).map((el) => {
            const type = String((el && el.type) || '');

            if (type === 'divider') {
                return { separator: true, name: (el && el.label) || '' };
            }

            const option = { name: (el && el.label) || 'Untitled' };
            const icon = iconFor(el && el.icon);
            if (icon) option.navIcon = icon;

            if (type === 'checkbox') {
                option.checkbox = { checked: !!el.checked };
                if (el.locked) option.checkbox.locked = true;
            } else if (type === 'slider' || type === 'slider-checkbox') {
                const min = number(el.min, 0);
                const max = number(el.max, 100);
                option.range = {
                    min,
                    max,
                    value: clamp(number(el.value, min), min, max),
                    step: number(el.step, 1)
                };
                if (type === 'slider-checkbox') option.checkbox = { checked: !!el.checked };
            } else if (type === 'scrollable' || type === 'scrollable-checkbox') {
                const values = Array.isArray(el.values) ? el.values : [];
                option.slider = {
                    value: clamp(number(el.value, 1), 1, Math.max(1, values.length)),
                    options: values.map((value, index) => ({ label: String(value), value: index + 1 }))
                };
                if (type === 'scrollable-checkbox') option.checkbox = { checked: !!el.checked };
            } else if (type === 'button') {
                option.button = { label: 'Run' };
            } else if (type === 'subMenu' && !option.navIcon) {
                option.navIcon = 'chevron-right';
            }

            if (el && el.desc) {
                option.tooltip = [{ label: 'INFO', text: { value: String(el.desc) } }];
            }

            return option;
        });
    }

    function toConfig(payload) {
        const categories = Array.isArray(payload.categories) ? payload.categories : null;

        if (categories && categories.length) {
            const tabs = categories.map((cat) => ({
                label: (cat && cat.label) || 'Tab',
                options: toOptions(cat && cat.tabs)
            }));

            return { tabs, active: clamp(number(payload.categoryIndex, 0), 0, tabs.length - 1) };
        }

        const path = Array.isArray(payload.path) ? payload.path : [];
        const label = path.length ? String(path[path.length - 1]) : 'Main';

        return { tabs: [{ label, options: toOptions(payload.elements) }], active: 0 };
    }

    let built = false;
    let lastConfig = null;

    function paintTooltip(config, tabIndex, index) {
        const tab = config.tabs[tabIndex];
        const option = tab && tab.options[index];
        window.updateTooltip(option && option.tooltip ? option.tooltip : null);
    }

    function select(config, tabIndex, index) {
        const options = (config.tabs[tabIndex] && config.tabs[tabIndex].options) || [];
        if (!options.length) return 0;

        const target = clamp(number(index, 0), 0, options.length - 1);
        window.updateSelection(target);
        paintTooltip(config, tabIndex, target);
        return target;
    }

    function render(payload, isShow) {
        const parsed = toConfig(payload);
        const config = { tabs: parsed.tabs };

        if (!built) {
            built = true;
            window.buildMenu(config);
        } else {
            window.updateMenuData(config);
        }

        window.updateTab(parsed.active);

        const target = select(config, parsed.active, payload.index);
        lastConfig = { config, active: parsed.active, index: target };

        if (isShow) window.showMenu();

        const nameEl = document.getElementById('footer-name');
        if (nameEl && payload.username) nameEl.textContent = String(payload.username);

        window.hideLoading();
    }

    function handle(payload) {
        if (!payload || typeof payload !== 'object') return;

        switch (payload.action) {
            case 'showUI':
                if (payload.visible === false) {
                    window.hideMenu();
                    window.updateTooltip(null);
                    return;
                }
                render(payload, true);
                break;

            case 'updateElements':
                render(payload, !built);
                break;

            case 'keydown':
                if (built && lastConfig) {
                    lastConfig.index = select(lastConfig.config, lastConfig.active, payload.index);
                }
                break;

            case 'loadingText':
                window.setLoadingText(payload.text);
                break;

            case 'showNotification':
                window.showNotification(
                    payload.type || 'info',
                    payload.title || 'INSTINCT',
                    payload.desc || '',
                    number(payload.duration, 3000)
                );
                break;

            case 'updateKeyboard':
                if (payload.visible === false) {
                    window.hideInput();
                } else {
                    const text = String(payload.value || '');
                    window.showInput({
                        header: payload.title || 'Input',
                        value: text,
                        placeholder: '',
                        selectionStart: text.length,
                        selectionEnd: text.length
                    });
                }
                break;

            /* scroll / updateWeapon / updateVehicle / updateMap / updateObject /
               displayFreecam belong to the old freecam widget; nothing to draw. */
            default:
                break;
        }
    }

    /* ── bridge: every channel a Macho/CEF DUI might deliver on ─────────────── */
    function ingest(raw) {
        let data = raw;

        if (typeof data === 'string') {
            try { data = JSON.parse(data); } catch (e) { return; }
        }

        if (data && typeof data === 'object' && typeof data.data === 'string') {
            try { data = JSON.parse(data.data); } catch (e) { return; }
        }

        handle(data);
    }

    window.addEventListener('message', (e) => ingest(e.data));
    document.addEventListener('message', (e) => ingest(e.data));
    window.addEventListener('duiMessage', (e) => ingest(e.detail));
    window.addEventListener('dui-message', (e) => ingest(e.detail));
    window.addEventListener('machoMessage', (e) => ingest(e.detail));

    window.onDuiMessage = ingest;
    window.HandleDuiMessage = ingest;
    window.duiMessage = ingest;
    window.__duiMessage = ingest;

    /* Outside FiveM nothing sends keydown messages, so let the page navigate
       itself. In game the Lua script is authoritative — no local handling. */
    if (!window.__duiInGame) {
        document.addEventListener('keydown', (event) => {
            if (!lastConfig || window.__demoActive) return;

            const options = (lastConfig.config.tabs[lastConfig.active] || {}).options || [];
            if (!options.length) return;

            const move = (direction) => {
                let index = lastConfig.index;
                for (let n = 0; n < options.length; n++) {
                    index = (index + direction + options.length) % options.length;
                    if (!options[index].separator) {
                        lastConfig.index = select(lastConfig.config, lastConfig.active, index);
                        return;
                    }
                }
            };

            if (event.key === 'ArrowDown') {
                event.preventDefault();
                move(1);
            } else if (event.key === 'ArrowUp') {
                event.preventDefault();
                move(-1);
            }
        });
    }

    /* polled fallback for executors that expose a mailbox instead of events */
    if (typeof window.MachoGetDuiMessage === 'function') {
        setInterval(() => {
            let message = null;
            try { message = window.MachoGetDuiMessage(); } catch (e) { return; }
            if (message) ingest(message);
        }, 16);
    }
})();
