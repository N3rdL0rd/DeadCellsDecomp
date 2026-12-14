package hxd;

class Key {
    public static var initDone: Bool = false;
    public static var keyPressed: Array<Int> = [];
    public static var ALLOW_KEY_REPEAT: Bool = false;

    public static function onEvent(e: hxd.Event): Void {
        var keyKeyPressed: Array<Int>;
        var keyKeyPressed2: Array<Int>;
        var var2: Int = Type.enumIndex(e.kind);
        switch (var2) {
            case 0:
                if (e.button < 5) {
                    keyKeyPressed = hxd.Key.keyPressed;
                    keyKeyPressed[e.button] = hxd.Timer.frameCount + 1;
                }
            case 1:
                if (e.button < 5) {
                    keyKeyPressed2 = hxd.Key.keyPressed;
                    keyKeyPressed2[e.button] = -(hxd.Timer.frameCount + 1);
                }
            case 5:
                var keyKeyPressed3: Array<Int> = hxd.Key.keyPressed;
                keyKeyPressed3[(e.wheelDelta > 0.0 ? 6 : 5)] = hxd.Timer.frameCount + 1;
            case 8:
                if (!hxd.Key.ALLOW_KEY_REPEAT) {
                    if (hxd.Key.keyPressed[e.keyCode] > 0) {
                        return;
                    }
                }
                var keyKeyPressed4: Array<Int> = hxd.Key.keyPressed;
                keyKeyPressed4[e.keyCode] = hxd.Timer.frameCount + 1;
            case 9:
                var keyKeyPressed5: Array<Int> = hxd.Key.keyPressed;
                keyKeyPressed5[e.keyCode] = -(hxd.Timer.frameCount + 1);
        }
    }

    public static function dispose(): Void {
        if (hxd.Key.initDone) {
            hxd.Window.getInstance().removeEventTarget(hxd.Key.onEvent);
            hxd.Key.initDone = false;
            hxd.Key.keyPressed = cast hl.types.ArrayBase.allocI32(new hl.Bytes(0), 0);
        }
    }

    public static function initialize(): Void {
        if (hxd.Key.initDone) {
            hxd.Key.dispose();
        }
        hxd.Key.initDone = true;
        hxd.Key.keyPressed = cast hl.types.ArrayBase.allocI32(new hl.Bytes(0), 0);
        hxd.Window.getInstance().addEventTarget(hxd.Key.onEvent);
    }

    public static function isPressed(code: Int): Bool {
        return hxd.Key.keyPressed[code] == hxd.Timer.frameCount + 1 - 1;
    }

    public static function isDown(code: Int): Bool {
        return hxd.Key.keyPressed[code] > 0;
    }
}
