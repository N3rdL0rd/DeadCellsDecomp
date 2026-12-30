// This file has been completely decompiled.
package tool;

class Tutorial implements hxbit.Serializable {
    @:s public var dones: haxe.ds.StringMap<Bool>;
    public var current: String;
    public var lastT: Float = 0.0;
    public function new() {
        this.reset();
    }

    public function reset(): Void {
        this.dones = new haxe.ds.StringMap<Bool>();
        this.init();
    }

    public function onReload(): Void {
        this.init();
    }

    public function prepareSave(): Bool {
        return true;
    }

    public function init(): Void {
        this.lastT = 0.0;
        this.current = null;
    }

    public function cancel(id: String): Void {
        if (id == null || this.current == id) {
            this.current = null;
            this.lastT = Sys.time();
        }
    }

    public function tryToStart(id: String): Bool {
        if (!this.dones.exists(id) && this.current == null && !(Sys.time() - this.lastT < 0.33)) {
            this.current = id;
            return true;
        }
        return false;
    }

    public function complete(id: String, force: Bool = false): Bool {
        if (this.current == id) {
            this.dones.set(this.current, true);
            this.current = null;
            this.lastT = Sys.time();
            return true;
        }
        if (force) {
            this.dones.set(id, true);
            return true;
        }
        return false;
    }

}
