// This file has been completely decompiled.
package uicore.signals;

import libs.signals.Signal;

class WindowSignals {
    public var closeSignal: Signal;

    public function new() {
        this.closeSignal = new Signal(null);
    }
}
