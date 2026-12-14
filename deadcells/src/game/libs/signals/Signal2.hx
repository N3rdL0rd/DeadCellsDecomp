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
        var var7: ((Dynamic, Dynamic) -> Int);
        if (this.requiresSort) {
            var callbacks2: Array<CrashlinkStructs.Rec149> = cast this.callbacks;
            var sortCallbacks2: ((CrashlinkStructs.Rec149, CrashlinkStructs.Rec149) -> Int) = this.sortCallbacks;
            var7 = sortCallbacks2;
            callbacks2.sort(var7);
            this.requiresSort = false;
        }
        this.value1 = value1;
        this.value2 = value2;
        var var9: Int = 0;
        while (var9 < this.callbacks.length) {
            var var12: CrashlinkStructs.Rec149 = this.callbacks[var9];
            if (var12.repeat >= 0 && var12.repeat < var12.callCount) {
                var12.remove = true;
            } else {
                this.toTrigger.push(var12);
            }
            var12.callCount++;
            var9++;
        }
        var var37: Int = this.callbacks.length - 1;
        while (var37 >= 0) {
            if (this.callbacks[var37].remove == true) {
                this.callbacks.splice(var37, 1);
            }
            var37--;
        }
        var toTriggerLength: Int = this.toTrigger.length;
        for (var17 in 0...toTriggerLength) {
            if (this.toTrigger[var17] != null) {
                this.toTrigger[var17].dispatchMethod(this.toTrigger[var17].callback, this.toTrigger[var17]);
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
