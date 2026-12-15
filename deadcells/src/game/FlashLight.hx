// This file has been completely decompiled.
import light.PointLight;

class FlashLight {
    public var light: PointLight;
    public var active: Bool;
    public var maxIntensity: Float;
    public var life: Float;
    public var maxLife: Float;
    public var createTime: Float;

    public function new() {
        this.maxLife = 0.0;
        this.life = 0.0;
        this.maxIntensity = 0.0;
        this.active = false;
        this.light = new PointLight(null);
        this.disable();
    }

    public static function alloc(level_: pr.Level, n: Int): Void {
        var level_FlashLights: Array<FlashLight>;
        var flashLight: FlashLight;
        if (level_.flashLights != null) {
            for (e in level_.flashLights) {
                e.dispose();
            }
        }
        var var17: Array<FlashLight> = ([] : Array<FlashLight>);
        if (n > 0) {
            var17[n - 1] = cast null;
        }
        level_.flashLights = var17;
        for (i in 0...n) {
            level_FlashLights = cast level_.flashLights;
            flashLight = new FlashLight();
            level_FlashLights[i] = flashLight;
        }
    }

    public static function getOne(level_: pr.Level): FlashLight {
        var oldest: FlashLight = null;
        for (e in level_.flashLights) {
            if (!e.active) {
                return e;
            }
            if (oldest != null && oldest.createTime <= e.createTime) {
                continue;
            }
            oldest = e;
        }
        return oldest;
    }

    public static function create(lvl: pr.Level, x: Float, y: Float, col: Int, radiusPx: Float, int: Null<Float> = 1.0, durationS: Null<Float> = 0.45, depth: Null<Float>): FlashLight {
        var var51: Float;
        var conf: { var animated: Bool; var color: Int; var decayPower: Dynamic; var decayStart: Dynamic; var depth: Dynamic; var disableWallShadows: Bool; var intensity: Dynamic; var name: String; var radius: Dynamic; } = Data.lightConf.byId.get("GenericFlashLight");
        var e: FlashLight = FlashLight.getOne(lvl);
        e.createTime = Sys.time();
        e.active = true;
        var var18: Float = cast(durationS, Float);
        e.life = e.maxLife = 60.0 * var18;
        var eLight: PointLight = e.light;
        eLight.posChanged = true;
        eLight.x = x;
        eLight.posChanged = true;
        eLight.y = y;
        e.maxIntensity = cast(int, Float) * cast(conf.intensity, Float);
        e.light.shader.intensity__ = e.maxIntensity;
        if (e.light.parent != lvl.scroller) {
            lvl.scroller.addChildAt(e.light, Const.DP_ROOM_MAIN_FX);
        }
        e.light.shader.decayStart__ = cast(conf.decayStart, Float);
        e.light.shader.decayPower__ = cast(conf.decayPower, Float);
        e.light.visibilityGroup = 2;
        var eLight2: PointLight = e.light;
        if (depth != null) {
            var51 = cast(depth, Float);
        } else {
            var51 = cast(conf.depth, Float);
        }
        eLight2.depth = var51;
        e.light.ignoredByHero = true;
        e.light.setColor(col);
        e.light.set_range(radiusPx);
        e.light.set_visible(true);
        return e;
    }



    public function dispose(): Void {
        var light2: PointLight = this.light;
        if (light2 != null && light2.parent != null) {
            light2.parent.removeChild(light2);
        }
        this.active = false;
    }

    public function disable(): Void {
        this.active = false;
        this.light.set_visible(false);
    }

    public function update(): Void {
        if (!this.active) {
            return;
        }
        this.light.shader.intensity__ = this.maxIntensity * (this.life / this.maxLife);
        this.life -= 1.0;
        if (this.life <= 0.0) {
            this.disable();
        }
    }
}
