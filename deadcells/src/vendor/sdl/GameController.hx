package sdl;

class GameController {
    public var ptr: hl.Abstract<"sdl_gamecontroller">;
    public var haptic: hl.Abstract<"sdl_haptic">;
    public var rumbleInitialized: Bool;

    public function new(index: Int) {
        this.rumbleInitialized = false;
        this.ptr = Native.n34508_gctrl_open(index);
    }

    public function rumble(strength: Float, length: Int): Bool {
        if (this.haptic == null && !this.rumbleInitialized) {
            this.rumbleInitialized = true;
            this.haptic = Native.n34510_haptic_open(this.ptr);
            if (this.haptic != null && Native.n34512_haptic_rumble_init(this.haptic) != 0) {
                Native.n34511_haptic_close(this.haptic);
                this.haptic = null;
            }
        }
        if (this.haptic == null) {
            return false;
        }
        return Native.n34513_haptic_rumble_play(this.haptic, strength, length) == 0;
    }

    public function close(): Void {
        if (this.haptic != null) {
            Native.n34511_haptic_close(this.haptic);
        }
        this.haptic = null;
        Native.n34509_gctrl_close(this.ptr);
        this.ptr = null;
    }
}
