const { createApp, markRaw } = Vue;

// 상수 정의
const CONFIG = {
    MIN_TICK_MS: 1,
    MAX_TICK_MS: 33,
    DEFAULT_TICK_MS: 16,
    CHAT_TIMEOUT: 7000,
    POSITION_THRESHOLD: 0.1,
    SCALE_THRESHOLD: 0.01,
    FPS_UPDATE_INTERVAL: 1000,
    MODAL_WIDTH: 380,
    MODAL_HEIGHT: 240
};

// API 헬퍼 클래스
class APIHelper {
    static getResourceName() {
        try {
            return typeof GetParentResourceName === 'function' ? GetParentResourceName() : null;
        } catch (e) {
            return null;
        }
    }

    static async sendRequest(endpoint, data) {
        const resName = this.getResourceName();
        if (!resName) {
            console.warn(`API request skipped (no resource name): ${endpoint}`);
            return;
        }
        
        try {
            const response = await fetch(`https://${resName}/${endpoint}`, {
                method: 'POST',
                headers: { 'Content-Type': 'application/json; charset=UTF-8' },
                body: JSON.stringify(data)
            });
            
            if (!response.ok) {
                console.warn(`API request failed with status ${response.status}: ${endpoint}`);
            }
        } catch (error) {
            // 개발 환경이나 리소스 로딩 중일 때 발생할 수 있는 에러를 조용히 처리
            if (error.name === 'TypeError' && error.message.includes('Failed to fetch')) {
                // 네트워크 연결 문제 또는 리소스 로딩 중
                return;
            }
            console.warn(`API request failed: ${endpoint}`, error);
        }
    }
}

class NameplateManager {
    constructor() {
        this.state = Vue.reactive({
            users: {},
            userCount: 0,
            showDebug: false,
            fps: 0,
            showTickModal: false,
            targetMs: 16,
            modalX: 0,
            modalY: 0,
            modalDragging: false,
            modalDragOffsetX: 0,
            modalDragOffsetY: 0,
        });
        this.chatTimeouts = {};
        this._styleQueue = new Map();
        this._styleFlushScheduled = false;
        this._styleFlushRafId = 0;
        this._startFpsMeter();
    }

    commitTickMs(ms) {
        const clamped = this._clampTickMs(ms);
        this.state.targetMs = clamped;
        
        APIHelper.sendRequest('updateTickMs', { ms: clamped });
        APIHelper.sendRequest('saveSettings', { ms: clamped });
    }

    _clampTickMs(ms) {
        const value = Number(ms) || this.state.targetMs || CONFIG.DEFAULT_TICK_MS;
        return Math.max(CONFIG.MIN_TICK_MS, Math.min(CONFIG.MAX_TICK_MS, Math.round(value)));
    }

    getModalStyle() {
        // 모달이 열리면 modalX/modalY 기준으로 절대 배치
        const x = this.state.modalX;
        const y = this.state.modalY;
        return `left:${x}px;top:${y}px;transform:none;`;
    }

    applyTickMs() {
        const ms = this.state.targetMs;
        const settings = {
            ms,
            renderMode: this.state.renderMode,
            nameTagOn: this.state.nameTagOn
        };
        
        APIHelper.sendRequest('updateTickMs', { ms });
        APIHelper.sendRequest('saveSettings', settings);
    }

    setRenderMode(mode) {
        if (!this._isValidRenderMode(mode)) return;
        
        this.state.renderMode = mode;
        APIHelper.sendRequest('setRenderMode', { mode });
        APIHelper.sendRequest('saveSettings', { renderMode: mode });
    }

    _isValidRenderMode(mode) {
        return mode === 'nui' || mode === 'draw';
    }

    toggleNameTag(enabled) {
        this.state.nameTagOn = enabled;
        
        APIHelper.sendRequest('toggleNameTag', { enabled: this.state.nameTagOn });
        APIHelper.sendRequest('saveSettings', { nameTagOn: this.state.nameTagOn });
    }

    updateUsers(payload) {
        const incoming = (payload && payload.table) ? payload.table : {};
        const existing = this.state.users;

        for (const [id, newUserData] of Object.entries(incoming)) {
            const current = existing[id];
            if (!current) {
                const normalized = { ...newUserData };
                if (normalized.data && typeof normalized.data === 'object') {
                    normalized.data = markRaw(normalized.data);
                }
                const styleStr = `left:${normalized.x}%;bottom:${100 - normalized.y}%;transform:translate3d(-50%,0,0) scale(${normalized.scale})`;
                existing[id] = { ...normalized, metaHash: 0, styleStr, _prevX: normalized.x, _prevY: normalized.y, _prevScale: normalized.scale };
                continue;
            }

            let metaChanged = false;
            for (const [key, value] of Object.entries(newUserData)) {
                if (key === 'data' && value && typeof value === 'object') {
                    current.data = markRaw(value);
                    metaChanged = true;
                } else if (current[key] !== value) {
                    current[key] = value;
                    if (key !== 'x' && key !== 'y' && key !== 'scale' && key !== 'talking' && key !== 'chatMessage') {
                        metaChanged = true;
                    }
                }
            }

            const dx = newUserData.x !== undefined ? Math.abs((newUserData.x || 0) - (current._prevX || 0)) : 0;
            const dy = newUserData.y !== undefined ? Math.abs((newUserData.y || 0) - (current._prevY || 0)) : 0;
            const ds = newUserData.scale !== undefined ? Math.abs((newUserData.scale || 0) - (current._prevScale || 0)) : 0;
            
            if (this._shouldUpdatePosition(dx, dy, ds)) {
                const nextStyle = `left:${current.x}%;bottom:${100 - current.y}%;transform:translate3d(-50%,0,0) scale(${current.scale})`;
                current._prevX = current.x;
                current._prevY = current.y;
                current._prevScale = current.scale;
                this._enqueueStyle(id, nextStyle);
            }

            if (metaChanged) current.metaHash = (current.metaHash || 0) + 1;
        }

        // 누락된 사용자 제거
        for (const id of Object.keys(existing)) {
            if (!Object.prototype.hasOwnProperty.call(incoming, id)) {
                if (this.chatTimeouts[id]) {
                    clearTimeout(this.chatTimeouts[id]);
                    delete this.chatTimeouts[id];
                }
                delete existing[id];
            }
        }

        this.state.userCount = Object.keys(this.state.users).length;
    }

    clear() {
        Object.values(this.chatTimeouts).forEach((timeoutID) => clearTimeout(timeoutID));
        this.chatTimeouts = {};
        this.state.users = {};
        this.state.userCount = 0;
    }

    handleChat(data) {
        const userId = data.src;
        const users = this.state.users;
        if (users[userId]) {
            users[userId].chatMessage = data.msg;
            if (this.chatTimeouts[userId]) {
                clearTimeout(this.chatTimeouts[userId]);
            }
            this.chatTimeouts[userId] = setTimeout(() => {
                if (users[userId]) users[userId].chatMessage = '';
                delete this.chatTimeouts[userId];
            }, CONFIG.CHAT_TIMEOUT);
        }
    }

    _enqueueStyle(id, style) {
        this._styleQueue.set(id, style);
        if (!this._styleFlushScheduled) {
            this._styleFlushScheduled = true;
            this._styleFlushRafId = requestAnimationFrame(() => {
                this._styleFlushScheduled = false;
                this._styleQueue.forEach((styleStr, uid) => {
                    if (this.state.users[uid]) this.state.users[uid].styleStr = styleStr;
                });
                this._styleQueue.clear();
            });
        }
    }

    handleDebug(data) {
        // data.enabled가 truthy이면 표시
        this.state.showDebug = !!(data && data.enabled);
    }

    openTickModal(tickMs, renderMode, nameTagOn) {
        const ms = typeof tickMs === 'number' && tickMs > 0 ? tickMs : CONFIG.DEFAULT_TICK_MS;
        this.state.targetMs = this._clampTickMs(ms);
        this.state.renderMode = renderMode || 'nui';
        this.state.nameTagOn = this._normalizeNameTagState(nameTagOn);
        this._setModalPosition();
        this.state.showTickModal = true;
    }

    _normalizeNameTagState(nameTagOn) {
        return typeof nameTagOn === 'number' ? nameTagOn === 0 : !!nameTagOn;
    }

    _setModalPosition() {
        try {
            const w = window.innerWidth || 1280;
            const h = window.innerHeight || 720;
            this.state.modalX = Math.max(0, Math.floor((w - CONFIG.MODAL_WIDTH) * 0.65));
            this.state.modalY = Math.max(0, Math.floor((h - CONFIG.MODAL_HEIGHT) * 0.5));
        } catch (e) {
            // 기본 위치 설정
            this.state.modalX = 200;
            this.state.modalY = 100;
        }
    }

    updateTickMsFromMs(ms) {
        this.state.targetMs = this._clampTickMs(ms);
    }

    _shouldUpdatePosition(dx, dy, ds) {
        return dx >= CONFIG.POSITION_THRESHOLD || 
               dy >= CONFIG.POSITION_THRESHOLD || 
               ds >= CONFIG.SCALE_THRESHOLD;
    }

    _startFpsMeter() {
        let last = performance.now();
        let frames = 0;
        const loop = (t) => {
            frames++;
            if (t - last >= CONFIG.FPS_UPDATE_INTERVAL) {
                this.state.fps = (frames * 1000) / (t - last);
                frames = 0;
                last = t;
            }
            this._fpsRafId = requestAnimationFrame(loop);
        };
        this._fpsRafId = requestAnimationFrame(loop);
    }
}

const manager = new NameplateManager();
window.vueManager = manager;

window.addEventListener('message', (event) => {
    const item = event.data || event.detail;
    if (!item || !item.type) return;
    if (item.type === 'nameCreate') manager.updateUsers(item);
    else if (item.type === 'clear') manager.clear(item);
    else if (item.type === 'chat') manager.handleChat(item);
    else if (item.type === 'debug') manager.handleDebug(item);
    else if (item.type === 'openTickModal') manager.openTickModal(item.tickMs, item.renderMode, item.nameTagOn);
});

if (window.pendingEvents && window.pendingEvents.length > 0) {
    window.pendingEvents.forEach((evt) => {
        if (!evt || !evt.type) return;
        if (evt.type === 'nameCreate') manager.updateUsers(evt);
        else if (evt.type === 'clear') manager.clear(evt);
        else if (evt.type === 'chat') manager.handleChat(evt);
        else if (evt.type === 'debug') manager.handleDebug(evt);
    });
    window.pendingEvents = [];
}

createApp({
    data() {
        return manager.state;
    },
    methods: {
        onHeaderMouseDown(e){
            if (e.button !== 0) return;
            const modal = document.getElementById('tickModal');
            if (!modal) return;
            const rect = modal.getBoundingClientRect();
            manager.state.modalDragging = true;
            manager.state.modalDragOffsetX = e.clientX - rect.left;
            manager.state.modalDragOffsetY = e.clientY - rect.top;
            const move = (ev) => {
                if (!manager.state.modalDragging) return;
                const container = document.getElementById('container');
                const w = container ? container.clientWidth : window.innerWidth;
                const h = container ? container.clientHeight : window.innerHeight;
                const modalW = rect.width;
                const modalH = rect.height;
                let nextX = ev.clientX - manager.state.modalDragOffsetX;
                let nextY = ev.clientY - manager.state.modalDragOffsetY;
                nextX = Math.max(0, Math.min(nextX, w - modalW));
                nextY = Math.max(0, Math.min(nextY, h - modalH));
                manager.state.modalX = nextX;
                manager.state.modalY = nextY;
            };
            const up = () => {
                manager.state.modalDragging = false;
                window.removeEventListener('mousemove', move);
                window.removeEventListener('mouseup', up);
            };
            window.addEventListener('mousemove', move);
            window.addEventListener('mouseup', up);
        },
        onMsInput(e){
            const v = Number(e.target.value);
            manager.updateTickMsFromMs(v);
        },
        onMsCommit(e){
            const v = Number(e.target.value);
            manager.commitTickMs(v);
        },
        applyTickMs(){ manager.applyTickMs(); },
        setRenderMode(mode){ manager.setRenderMode(mode); },
        toggleNameTag(v){ manager.toggleNameTag(v); },
        closeTickModal(){
            manager.state.showTickModal = false;
            APIHelper.sendRequest('modalquit', {});
        }
    },
    computed: {
        modalStyle(){
            return manager.getModalStyle();
        }
    }
}).mount('#app');