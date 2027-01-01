// This file has been completely decompiled.
package libs.signals;

typedef SignalListener = { var callCount: Int; var callback: Dynamic; var dispatchCheckMethod: ((Dynamic, SignalListener) -> Void); var dispatchMethod: ((Dynamic, SignalListener) -> Void); var params: Int; var priority: Int; var remove: Bool; var repeat: Int; };

class Signal extends libs.signals.Signal.BaseSignal {
    public function new(fireOnAdd: Null<Bool> = false) {
        super(fireOnAdd);
    }

    public function dispatch(): Void {
        if (this.mute) {
            return;
        }
        if (this.requiresSort) {
            this.callbacks.sort(this.sortCallbacks);
            this.requiresSort = false;
        }
        var i: Int = 0;
        while (i < this.callbacks.length) {
            var callback: SignalListener = this.callbacks[i];
            if (callback.repeat < 0 || callback.callCount <= callback.repeat) {
                this.toTrigger.push(callback);
            } else {
                callback.remove = true;
            }
            callback.callCount++;
            i++;
        }
        var prevCallbackCount: Int = this.callbacks.length - 1;
        while (prevCallbackCount >= 0) {
            if (this.callbacks[prevCallbackCount].remove == true) {
                this.callbacks.splice(prevCallbackCount, 1);
            }
            prevCallbackCount--;
        }
        for (i in 0...this.toTrigger.length) {
            if (this.toTrigger[i] != null) {
                this.toTrigger[i].dispatchMethod(this.toTrigger[i].callback, this.toTrigger[i]);
            }
        }
        this.toTrigger = ([] : Array<SignalListener>);
    }

    public override function dispatchCallback(callback: (Void -> Void), callbackData: SignalListener): Void {
        callback();
    }

    public override function dispatchCallback1(callback: ((Dynamic) -> Void), callbackData: SignalListener): Void {
        throw "Use Signal 1";
    }

    public override function dispatchCallback2(callback: ((Dynamic, Dynamic) -> Void), callbackData: SignalListener): Void {
        throw "Use Signal 2";
    }

    public override function dispatchCallback3(callback: ((Dynamic, Dynamic, Dynamic) -> Void), callbackData: SignalListener): Void {
        throw "Use Signal 3";
    }
}

class BaseSignal {
    public var numListeners: Int;
    public var hasListeners: Bool;
    public var _fireOnAdd: Bool;
    public var mute: Bool;
    public var currentCallback: SignalListener;
    public var callbacks: Array<SignalListener>;
    public var toTrigger: Array<SignalListener>;
    public var requiresSort: Bool;
    public var defaultCallbackProps: Int;

    public function new(fireOnAdd: Null<Bool> = false) {
        this.defaultCallbackProps = 0;
        this.requiresSort = false;
        this.toTrigger = ([] : Array<SignalListener>);
        this.callbacks = ([] : Array<SignalListener>);
        this.mute = false;
        this._fireOnAdd = false;
        this._fireOnAdd = cast(fireOnAdd, Bool);
    }

    public function sortPriority(): Void {
        if (this.requiresSort) {
            this.callbacks.sort(this.sortCallbacks);
            this.requiresSort = false;
        }
    }

    public function dispatchCallbacks(): Void {
        var i: Int = 0;
        while (i < this.callbacks.length) {
            var callbackData: SignalListener = this.callbacks[i];
            if (callbackData.repeat < 0 || callbackData.callCount <= callbackData.repeat) {
                this.toTrigger.push(callbackData);
            } else {
                callbackData.remove = true;
            }
            callbackData.callCount++;
            i++;
        }
        var j: Int = this.callbacks.length - 1;
        while (j >= 0) {
            var callbackData: SignalListener = this.callbacks[j];
            if (callbackData.remove == true) {
                this.callbacks.splice(j, 1);
            }
            j--;
        }
        for (l in 0...this.toTrigger.length) {
            if (this.toTrigger[l] != null) {
                this.toTrigger[l].dispatchMethod(this.toTrigger[l].callback, this.toTrigger[l]);
            }
        }
        this.toTrigger = ([] : Array<SignalListener>);
    }

    public function dispatchCallback(callback: (Void -> Void), callbackData: SignalListener): Void {
        throw "implement in override";
    }

    public function dispatchCallback1(callback: ((Dynamic) -> Void), callbackData: SignalListener): Void {
        throw "implement in override";
    }

    public function dispatchCallback2(callback: ((Dynamic, Dynamic) -> Void), callbackData: SignalListener): Void {
        throw "implement in override";
    }

    public function dispatchCallback3(callback: ((Dynamic, Dynamic, Dynamic) -> Void), callbackData: SignalListener): Void {
        throw "implement in override";
    }

    public function dispatchCheck(callback: (Void -> Void), callbackData: SignalListener): Void {
        try {
            this.dispatchCallback(callback, callbackData);
        } catch (var3:Dynamic) {
            if (var3 == "Invalid call") {
                return;
            }
        }
        callbackData.dispatchMethod = this.dispatchCallback;
    }

    public function dispatchCheck1(callback: ((Dynamic) -> Void), callbackData: SignalListener): Void {
        try {
            this.dispatchCallback1(callback, callbackData);
        } catch (var3:Dynamic) {
            if (var3 == "Invalid call") {
                return;
            }
        }
        callbackData.dispatchMethod = this.dispatchCallback1;
    }

    public function dispatchCheck2(callback: ((Dynamic, Dynamic) -> Void), callbackData: SignalListener): Void {
        try {
            this.dispatchCallback2(callback, callbackData);
        } catch (var3:Dynamic) {
            if (var3 == "Invalid call") {
                return;
            }
        }
        callbackData.dispatchMethod = this.dispatchCallback2;
    }

    public function dispatchCheck3(callback: ((Dynamic, Dynamic, Dynamic) -> Void), callbackData: SignalListener): Void {
        try {
            this.dispatchCallback3(callback, callbackData);
        } catch (var3:Dynamic) {
            if (var3 == "Invalid call") {
                return;
            }
        }
        callbackData.dispatchMethod = this.dispatchCallback3;
    }

    public function sortCallbacks(s1: SignalListener, s2: SignalListener): Int {
        if (s1.priority > s2.priority) {
            return -1;
        }
        return (s1.priority < s2.priority ? 1 : 0);
    }

    public function get_numListeners(): Int {
        return this.callbacks.length;
    }

    public function get_hasListeners(): Bool {
        return this.get_numListeners() > 0;
    }

    public function add(callback: Dynamic, fireOnce: Null<Bool> = false, priority: Null<Int> = 0, fireOnAdd: Null<Bool>): libs.signals.Signal.BaseSignal {
        var numParams: Int = this.getNumParams(callback);
        var repeat: Int = -1;
        if (fireOnce == true) {
            repeat = 0;
        }
        this.currentCallback = cast { params: numParams, callback: callback, callCount: 0, repeat: repeat, priority: priority, remove: false };
        if (numParams == 0) {
            this.currentCallback.dispatchMethod = this.dispatchCheck;
        } else if (numParams == 1) {
            this.currentCallback.dispatchMethod = this.dispatchCheck1;
        } else if (numParams == 2) {
            this.currentCallback.dispatchMethod = this.dispatchCheck2;
        } else if (numParams == 3) {
            this.currentCallback.dispatchMethod = this.dispatchCheck3;
        }
        this.callbacks.push(this.currentCallback);
        if (priority != 0) {
            this.requiresSort = true;
        }
        if (fireOnAdd == true || this._fireOnAdd == true) {
            this.currentCallback.dispatchMethod(callback, this.currentCallback);
        }
        return this;
    }

    public function getNumParams(callback: Dynamic): Int {
        return this.defaultCallbackProps;
    }

    public function priority(value: Int): libs.signals.Signal.BaseSignal {
        if (this.currentCallback == null) {
            return this;
        }
        this.currentCallback.priority = value;
        this.requiresSort = true;
        return this;
    }

    public function repeat(value: Int = -1): libs.signals.Signal.BaseSignal {
        if (this.currentCallback == null) {
            return this;
        }
        this.currentCallback.repeat = value;
        return this;
    }

    public function fireOnAdd(): Void {
        if (this.currentCallback == null) {
            return;
        }
        this.currentCallback.callCount++;
        this.currentCallback.dispatchMethod(this.currentCallback.callback, this.currentCallback);
    }

    public function remove(callback: Dynamic = false): Void {
        if (callback == true) {
            this.callbacks = ([] : Array<SignalListener>);
        } else {
            var j: Int = 0;
            while (j < this.callbacks.length) {
                var callback2: SignalListener;
                callback2 = this.callbacks[j];
                if (callback2.callback == callback) {
                    this.callbacks.splice(j, 1);
                } else {
                    j++;
                }
            }
        }
    }
}
