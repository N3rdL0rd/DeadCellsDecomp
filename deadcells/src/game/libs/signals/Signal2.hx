// This file has been completely decompiled.
package libs.signals;

import libs.signals.Signal.BaseSignal;

class Signal2 extends BaseSignal {
    public var value1: Dynamic;
    public var value2: Dynamic;

    public function new() {
        super(null);
        this.defaultCallbackProps = 2;
    }

    public function dispatch<T>(value1: Dynamic, value2: T): Void {
        if (this.requiresSort) {
            this.callbacks.sort(this.sortCallbacks);
            this.requiresSort = false;
        }
        this.value1 = value1;
        this.value2 = value2;
        var i: Int = 0;
        while (i < this.callbacks.length) {
            var callback: CrashlinkStructs.Rec149 = this.callbacks[i];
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
        this.toTrigger = ([] : Array<CrashlinkStructs.Rec149>);
        value1 = null;
        value2 = null;
    }

    public override function dispatchCallback(callback: (Void -> Void), callbackData: CrashlinkStructs.Rec149): Void {
        callback();
    }

    public override function dispatchCallback1(callback: ((Dynamic) -> Void), callbackData: CrashlinkStructs.Rec149): Void {
        callback(this.value1);
    }

    public override function dispatchCallback2(callback: ((Dynamic, Dynamic) -> Void), callbackData: CrashlinkStructs.Rec149): Void {
        callback(this.value1, this.value2);
    }

    public override function dispatchCallback3(callback: ((Dynamic, Dynamic, Dynamic) -> Void), callbackData: CrashlinkStructs.Rec149): Void {
        throw "Use Signal 3";
    }
}
