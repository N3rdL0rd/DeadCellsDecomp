// This file has been completely decompiled.
package uicore.signals;

import libs.signals.Signal1;

class ActionSignals {
    public var validateSignal: Signal1;
    public var cancelSignal: Signal1;
    public var upSignal: Signal1;
    public var downSignal: Signal1;
    public var leftSignal: Signal1;
    public var rightSignal: Signal1;
    public var scrollUpSignal: Signal1;
    public var scrollDownSignal: Signal1;
    public var scrollLeftSignal: Signal1;
    public var scrollRightSignal: Signal1;

    public function new() {
        this.scrollRightSignal = new Signal1();
        this.scrollLeftSignal = new Signal1();
        this.scrollDownSignal = new Signal1();
        this.scrollUpSignal = new Signal1();
        this.rightSignal = new Signal1();
        this.leftSignal = new Signal1();
        this.downSignal = new Signal1();
        this.upSignal = new Signal1();
        this.cancelSignal = new Signal1();
        this.validateSignal = new Signal1();
    }
}
