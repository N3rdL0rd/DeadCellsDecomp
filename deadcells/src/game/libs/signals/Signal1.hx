// This file has been completely decompiled.
package libs.signals;

import libs.signals.Signal.BaseSignal;

class Signal1 extends BaseSignal {
    public var value: Dynamic;

    public function new() {
        super(null);
        this.defaultCallbackProps = 1;
    }

    public function dispatch<T>(value1: T): Void {
        var var6: ((Dynamic, Dynamic) -> Int);
        if (this.requiresSort) {
            var callbacks2: Array<CrashlinkStructs.Rec149> = cast this.callbacks;
            var sortCallbacks2: ((CrashlinkStructs.Rec149, CrashlinkStructs.Rec149) -> Int) = this.sortCallbacks;
            var6 = sortCallbacks2;
            callbacks2.sort(var6);
            this.requiresSort = false;
        }
        this.value = value1;
        var var8: Int = 0;
        while (var8 < this.callbacks.length) {
            var var11: CrashlinkStructs.Rec149 = this.callbacks[var8];
            if (var11.repeat >= 0 && var11.repeat < var11.callCount) {
                var11.remove = true;
            } else {
                this.toTrigger.push(var11);
            }
            var11.callCount++;
            var8++;
        }
        var var36: Int = this.callbacks.length - 1;
        while (var36 >= 0) {
            if (this.callbacks[var36].remove == true) {
                this.callbacks.splice(var36, 1);
            }
            var36--;
        }
        var toTriggerLength: Int = this.toTrigger.length;
        for (var16 in 0...toTriggerLength) {
            if (this.toTrigger[var16] != null) {
                this.toTrigger[var16].dispatchMethod(this.toTrigger[var16].callback, this.toTrigger[var16]);
            }
        }
        this.toTrigger = ([] : Array<CrashlinkStructs.Rec149>);
        this.value = null;
    }

    public override function dispatchCallback(callback: (Void -> Void), callbackData: CrashlinkStructs.Rec149): Void {
        callback();
    }

    public override function dispatchCallback1(callback: ((Dynamic) -> Void), callbackData: CrashlinkStructs.Rec149): Void {
        callback(this.value);
    }

    public override function dispatchCallback2(callback: ((Dynamic, Dynamic) -> Void), callbackData: CrashlinkStructs.Rec149): Void {
        throw "Use Signal 2";
    }

    public override function dispatchCallback3(callback: ((Dynamic, Dynamic, Dynamic) -> Void), callbackData: CrashlinkStructs.Rec149): Void {
        throw "Use Signal 3";
    }
}
