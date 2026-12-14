// This file has been completely decompiled.
package libs.signals;

class Signal extends libs.signals.Signal.BaseSignal {
    public function new(fireOnAdd: Null<Bool> = false) {
        super(fireOnAdd);
    }

    public function dispatch(): Void {
        var var6: ((Dynamic, Dynamic) -> Int);
        if (this.mute) {
            return;
        }
        if (this.requiresSort) {
            var callbacks2: Array<CrashlinkStructs.Rec149> = cast this.callbacks;
            var sortCallbacks2: ((CrashlinkStructs.Rec149, CrashlinkStructs.Rec149) -> Int) = this.sortCallbacks;
            var6 = sortCallbacks2;
            callbacks2.sort(var6);
            this.requiresSort = false;
        }
        var var7: Int = 0;
        while (var7 < this.callbacks.length) {
            var var10: CrashlinkStructs.Rec149 = this.callbacks[var7];
            if (var10.repeat >= 0 && var10.repeat < var10.callCount) {
                var10.remove = true;
            } else {
                this.toTrigger.push(var10);
            }
            var10.callCount++;
            var7++;
        }
        var var36: Int = this.callbacks.length - 1;
        while (var36 >= 0) {
            if (this.callbacks[var36].remove == true) {
                this.callbacks.splice(var36, 1);
            }
            var36--;
        }
        var toTriggerLength: Int = this.toTrigger.length;
        for (var15 in 0...toTriggerLength) {
            if (this.toTrigger[var15] != null) {
                this.toTrigger[var15].dispatchMethod(this.toTrigger[var15].callback, this.toTrigger[var15]);
            }
        }
        this.toTrigger = ([] : Array<CrashlinkStructs.Rec149>);
    }

    public override function dispatchCallback(callback: (Void -> Void), callbackData: CrashlinkStructs.Rec149): Void {
        callback();
    }

    public override function dispatchCallback1(callback: ((Dynamic) -> Void), callbackData: CrashlinkStructs.Rec149): Void {
        throw "Use Signal 1";
    }

    public override function dispatchCallback2(callback: ((Dynamic, Dynamic) -> Void), callbackData: CrashlinkStructs.Rec149): Void {
        throw "Use Signal 2";
    }

    public override function dispatchCallback3(callback: ((Dynamic, Dynamic, Dynamic) -> Void), callbackData: CrashlinkStructs.Rec149): Void {
        throw "Use Signal 3";
    }
}

class BaseSignal {
    public var numListeners: Int;
    public var hasListeners: Bool;
    public var _fireOnAdd: Bool;
    public var mute: Bool;
    public var currentCallback: CrashlinkStructs.Rec149;
    public var callbacks: Array<CrashlinkStructs.Rec149>;
    public var toTrigger: Array<CrashlinkStructs.Rec149>;
    public var requiresSort: Bool;
    public var defaultCallbackProps: Int;

    public function new(fireOnAdd: Null<Bool> = false) {
        this.defaultCallbackProps = 0;
        this.requiresSort = false;
        this.toTrigger = ([] : Array<CrashlinkStructs.Rec149>);
        this.callbacks = ([] : Array<CrashlinkStructs.Rec149>);
        this.mute = false;
        this._fireOnAdd = false;
        this._fireOnAdd = cast(fireOnAdd, Bool);
    }

    public function sortPriority(): Void {
        var var5: ((Dynamic, Dynamic) -> Int);
        if (this.requiresSort) {
            var callbacks2: Array<CrashlinkStructs.Rec149> = cast this.callbacks;
            var sortCallbacks2: ((CrashlinkStructs.Rec149, CrashlinkStructs.Rec149) -> Int) = this.sortCallbacks;
            var5 = sortCallbacks2;
            callbacks2.sort(var5);
            this.requiresSort = false;
        }
    }

    public function dispatchCallbacks(): Void {
        var callbackData: CrashlinkStructs.Rec149;
        var i: Int = 0;
        while (i < this.callbacks.length) {
            callbackData = this.callbacks[i];
            if (callbackData.repeat >= 0 && callbackData.repeat < callbackData.callCount) {
                callbackData.remove = true;
            } else {
                this.toTrigger.push(callbackData);
            }
            callbackData.callCount++;
            i++;
        }
        var j: Int = this.callbacks.length - 1;
        while (j >= 0) {
            callbackData = this.callbacks[j];
            if (callbackData.remove == true) {
                this.callbacks.splice(j, 1);
            }
            j--;
        }
        var toTriggerLength: Int = this.toTrigger.length;
        for (l in 0...toTriggerLength) {
            if (this.toTrigger[l] != null) {
                this.toTrigger[l].dispatchMethod(this.toTrigger[l].callback, this.toTrigger[l]);
            }
        }
        this.toTrigger = ([] : Array<CrashlinkStructs.Rec149>);
    }

    public function dispatchCallback(callback: (Void -> Void), callbackData: CrashlinkStructs.Rec149): Void {
        throw "implement in override";
    }

    public function dispatchCallback1(callback: ((Dynamic) -> Void), callbackData: CrashlinkStructs.Rec149): Void {
        throw "implement in override";
    }

    public function dispatchCallback2(callback: ((Dynamic, Dynamic) -> Void), callbackData: CrashlinkStructs.Rec149): Void {
        throw "implement in override";
    }

    public function dispatchCallback3(callback: ((Dynamic, Dynamic, Dynamic) -> Void), callbackData: CrashlinkStructs.Rec149): Void {
        throw "implement in override";
    }

    public function dispatchCheck(callback: (Void -> Void), callbackData: CrashlinkStructs.Rec149): Void {
        var var7: ((Dynamic, CrashlinkStructs.Rec149) -> Void);
        try {
            this.dispatchCallback(callback, callbackData);
        } catch (var3:Dynamic) {
            if (var3 == "Invalid call") {
                return;
            }
        }
        var dispatchCallback2: (((Void -> Void), CrashlinkStructs.Rec149) -> Void) = this.dispatchCallback;
        var7 = dispatchCallback2;
        callbackData.dispatchMethod = var7;
    }

    public function dispatchCheck1(callback: ((Dynamic) -> Void), callbackData: CrashlinkStructs.Rec149): Void {
        var var7: ((Dynamic, CrashlinkStructs.Rec149) -> Void);
        try {
            this.dispatchCallback1(callback, callbackData);
        } catch (var3:Dynamic) {
            if (var3 == "Invalid call") {
                return;
            }
        }
        var dispatchCallback12: ((((Dynamic) -> Void), CrashlinkStructs.Rec149) -> Void) = this.dispatchCallback1;
        var7 = dispatchCallback12;
        callbackData.dispatchMethod = var7;
    }

    public function dispatchCheck2(callback: ((Dynamic, Dynamic) -> Void), callbackData: CrashlinkStructs.Rec149): Void {
        var var7: ((Dynamic, CrashlinkStructs.Rec149) -> Void);
        try {
            this.dispatchCallback2(callback, callbackData);
        } catch (var3:Dynamic) {
            if (var3 == "Invalid call") {
                return;
            }
        }
        var dispatchCallback22: ((((Dynamic, Dynamic) -> Void), CrashlinkStructs.Rec149) -> Void) = this.dispatchCallback2;
        var7 = dispatchCallback22;
        callbackData.dispatchMethod = var7;
    }

    public function dispatchCheck3(callback: ((Dynamic, Dynamic, Dynamic) -> Void), callbackData: CrashlinkStructs.Rec149): Void {
        var var7: ((Dynamic, CrashlinkStructs.Rec149) -> Void);
        try {
            this.dispatchCallback3(callback, callbackData);
        } catch (var3:Dynamic) {
            if (var3 == "Invalid call") {
                return;
            }
        }
        var dispatchCallback32: ((((Dynamic, Dynamic, Dynamic) -> Void), CrashlinkStructs.Rec149) -> Void) = this.dispatchCallback3;
        var7 = dispatchCallback32;
        callbackData.dispatchMethod = var7;
    }

    public function sortCallbacks(s1: CrashlinkStructs.Rec149, s2: CrashlinkStructs.Rec149): Int {
        if (s2.priority < s1.priority) {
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
        var var15: ((Dynamic, CrashlinkStructs.Rec149) -> Void);
        var var28: ((Dynamic, CrashlinkStructs.Rec149) -> Void);
        var var31: ((Dynamic, CrashlinkStructs.Rec149) -> Void);
        var var34: ((Dynamic, CrashlinkStructs.Rec149) -> Void);
        var numParams: Int = this.getNumParams(callback);
        var repeat: Int = -1;
        if (fireOnce == true) {
            repeat = 0;
        }
        this.currentCallback = cast { params: numParams, callback: callback, callCount: 0, repeat: repeat, priority: priority, remove: false };
        switch (numParams) {
            case 0:
                var currentCallback2: CrashlinkStructs.Rec149 = this.currentCallback;
                var dispatchCheck4: (((Void -> Void), CrashlinkStructs.Rec149) -> Void) = this.dispatchCheck;
                var15 = dispatchCheck4;
                currentCallback2.dispatchMethod = var15;
            case 1:
                var currentCallback3: CrashlinkStructs.Rec149 = this.currentCallback;
                var dispatchCheck12: ((((Dynamic) -> Void), CrashlinkStructs.Rec149) -> Void) = this.dispatchCheck1;
                var28 = dispatchCheck12;
                currentCallback3.dispatchMethod = var28;
            case 2:
                var currentCallback4: CrashlinkStructs.Rec149 = this.currentCallback;
                var dispatchCheck22: ((((Dynamic, Dynamic) -> Void), CrashlinkStructs.Rec149) -> Void) = this.dispatchCheck2;
                var31 = dispatchCheck22;
                currentCallback4.dispatchMethod = var31;
            case 3:
                var currentCallback5: CrashlinkStructs.Rec149 = this.currentCallback;
                var dispatchCheck32: ((((Dynamic, Dynamic, Dynamic) -> Void), CrashlinkStructs.Rec149) -> Void) = this.dispatchCheck3;
                var34 = dispatchCheck32;
                currentCallback5.dispatchMethod = var34;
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
        var currentCallback2: CrashlinkStructs.Rec149 = this.currentCallback;
        currentCallback2.callCount++;
        this.currentCallback.dispatchMethod(this.currentCallback.callback, this.currentCallback);
    }

    public function remove(callback: Dynamic = false): Void {
        var var11: CrashlinkStructs.Rec149;
        if (callback == true) {
            this.callbacks = ([] : Array<CrashlinkStructs.Rec149>);
        } else {
            var j: Int = 0;
            while (j < this.callbacks.length) {
                var11 = this.callbacks[j];
                if (var11.callback == callback) {
                    this.callbacks.splice(j, 1);
                } else {
                    j++;
                }
            }
        }
    }
}
