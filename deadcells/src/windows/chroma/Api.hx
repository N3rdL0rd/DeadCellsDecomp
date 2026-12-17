package chroma;

@:native("chroma._Api.KeyboardCustomKeyEffect_Impl_")
abstract KeyboardCustomKeyEffect(hl.Bytes) from hl.Bytes to hl.Bytes {
    public function setPermaColor(row: Int, column: Int, color: Int): Void {
        var index: Int = row * 22 + column + 132;
        if (index < 264) {
            this.setI32(index * 4, 16777216 | (color >> 16 | (color & 65280) | (color & 255) << 16));
        }
    }

    public function removeAllColorOverride(): Void {
        for (i in 132...264) {
            this.setI32(i * 4, 0);
        }
    }

    public function clearBaseColor(color: Int): Void {
        for (i in 0...132) {
            this.setI32(i * 4, color >> 16 | (color & 65280) | (color & 255) << 16);
        }
    }

    public function clearWithColor(color: Int): Void {
        clearBaseColor(color);
        removeAllColorOverride();
    }

    public function copyBaseColor(effect: hl.Bytes): Void {
        for (i in 0...132) {
            this.setI32(i * 4, effect.getI32(i * 4));
        }
    }

    public function get(): hl.Bytes {
        return this;
    }

    public function new() {
        this = new hl.Bytes(1056);
    }
}

@:native("chroma._Api.KeypadCustomEffect_Impl_")
abstract KeypadCustomEffect(hl.Bytes) from hl.Bytes to hl.Bytes {
    public function clearWithColor(color: Int): Void {
        for (i in 0...20) {
            this.setI32(i * 4, color >> 16 | (color & 65280) | (color & 255) << 16);
        }
    }

    public function new() {
        this = new hl.Bytes(80);
    }
}

@:native("chroma._Api.MouseCustomEffect_Impl_")
abstract MouseCustomEffect(hl.Bytes) from hl.Bytes to hl.Bytes {
    public function clearWithColor(color: Int): Void {
        for (i in 0...63) {
            this.setI32(i * 4, color >> 16 | (color & 65280) | (color & 255) << 16);
        }
    }

    public function new() {
        this = new hl.Bytes(252);
    }
}

@:native("chroma._Api.HeadsetCustomEffect_Impl_")
abstract HeadsetCustomEffect(hl.Bytes) from hl.Bytes to hl.Bytes {
    public function clearWithColor(color: Int): Void {
        this.setI32(0, color >> 16 | (color & 65280) | (color & 255) << 16);
        this.setI32(4, color >> 16 | (color & 65280) | (color & 255) << 16);
        this.setI32(8, color >> 16 | (color & 65280) | (color & 255) << 16);
        this.setI32(12, color >> 16 | (color & 65280) | (color & 255) << 16);
        this.setI32(16, color >> 16 | (color & 65280) | (color & 255) << 16);
    }

    public function new() {
        this = new hl.Bytes(20);
    }
}

@:native("chroma._Api.MousepadCustomEffect_Impl_")
abstract MousepadCustomEffect(hl.Bytes) from hl.Bytes to hl.Bytes {
    public function clearWithColor(color: Int): Void {
        this.setI32(0, color >> 16 | (color & 65280) | (color & 255) << 16);
        this.setI32(4, color >> 16 | (color & 65280) | (color & 255) << 16);
        this.setI32(8, color >> 16 | (color & 65280) | (color & 255) << 16);
        this.setI32(12, color >> 16 | (color & 65280) | (color & 255) << 16);
        this.setI32(16, color >> 16 | (color & 65280) | (color & 255) << 16);
        this.setI32(20, color >> 16 | (color & 65280) | (color & 255) << 16);
        this.setI32(24, color >> 16 | (color & 65280) | (color & 255) << 16);
        this.setI32(28, color >> 16 | (color & 65280) | (color & 255) << 16);
        this.setI32(32, color >> 16 | (color & 65280) | (color & 255) << 16);
        this.setI32(36, color >> 16 | (color & 65280) | (color & 255) << 16);
        this.setI32(40, color >> 16 | (color & 65280) | (color & 255) << 16);
        this.setI32(44, color >> 16 | (color & 65280) | (color & 255) << 16);
        this.setI32(48, color >> 16 | (color & 65280) | (color & 255) << 16);
        this.setI32(52, color >> 16 | (color & 65280) | (color & 255) << 16);
        this.setI32(56, color >> 16 | (color & 65280) | (color & 255) << 16);
    }

    public function new() {
        this = new hl.Bytes(60);
    }
}

@:native("chroma._Api.ChromaLinkCustomEffect_Impl_")
abstract ChromaLinkCustomEffect(hl.Bytes) from hl.Bytes to hl.Bytes {
    public function clearWithColor(color: Int): Void {
        this.setI32(0, color >> 16 | (color & 65280) | (color & 255) << 16);
        this.setI32(4, color >> 16 | (color & 65280) | (color & 255) << 16);
        this.setI32(8, color >> 16 | (color & 65280) | (color & 255) << 16);
        this.setI32(12, color >> 16 | (color & 65280) | (color & 255) << 16);
        this.setI32(16, color >> 16 | (color & 65280) | (color & 255) << 16);
    }

    public function new() {
        this = new hl.Bytes(20);
    }
}
