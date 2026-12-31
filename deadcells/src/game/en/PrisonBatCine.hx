// This file has been completely decompiled.
package en;

import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.misc.Color;

class PrisonBatCine extends Entity {
    @:generated public static var __eclids: Array<Int> = [20967, 38538];

    public var speed: Float;
    public var big: Bool;

    public function new(lvl: pr.Level, x: Int, y: Int, dir: Int, big: Bool = true) {
        super(lvl, x, y);
        this.baseWeight = 0.0;
        super.disableAllPhysics(true);
        this.radius = 24.0;
        var dir2: Int = (dir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != dir2) {
            this.onDirChange(dir2);
        }
        @:bypassAccessor this.dir = dir2;
        this.big = big;
        var speed: Float = (big ? 9.0 : 0.7 + Math.random() * 0.7);
        this.speed = speed;
        this.isAlwaysUpdated = true;
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(1035993088, 10.0 * this.cd.baseFps, false);
        this.colLayer = 32;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var assetsFx: SpriteLib = Assets.fx;
        var value: Null<Float> = 0.5;
        var value2: Null<Float> = cast 1;
        var dpForegroundFx: Null<Int> = (this.big ? Const.DP_FOREGROUND_FX : Const.DP_FOREGROUND);
        super.initSprite(assetsFx, "batDooku", value, value2, dpForegroundFx, false, null, null);
        this.spr.get_anim().registerStateAnim("batDooku", 0, 0.5, () -> true, true, null);
        this.sprScaleX = this.sprScaleY = this.speed;
        var value3: Float = this.speed - 1.0;
        var lerp: Float = (value3 < 0.0 ? 0.0 : (value3 > 1.0 ? 1.0 : value3));
        var spr: HSprite = this.spr;
        var brightnessInt: Int = Color.brightnessInt(16777215, -lerp * 2.0);
        var color: h3d.Vector = spr.color;
        var value4: Null<Float> = 1.0;
        if (value4 == null) {
            value4 = 1.0;
        }
        var n: Int = Std.int(cast(value4, Float) * 255.0) << 24 | brightnessInt;
        color.x = (n >> 16 & 255) / 255.0;
        color.y = (n >> 8 & 255) / 255.0;
        color.z = (n & 255) / 255.0;
        color.w = (n >>> 24) / 255.0;
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var dx: Float = (this.big ? 2.3 : this.dir * this.speed * 0.7);
        this.dx = dx;
    }

    public override function onTouch(e: Entity): Void {
        super.onTouch(e);
        var flag: Bool;
        if (Std.is(e, en.Mob) && e.canBeHitBy(this) && e.isOpponent(this._level.game.hero) && e._targetable) {
            var cd2: tool.Cooldown = this.cd;
            var n: Int = 1113587712 | (e.__uid & 2097151);
            var value: Float = 0.2 * this.cd.baseFps;
            var flag2: Bool;
            if (cd2.fastCheck.exists(n)) {
                flag2 = true;
            } else {
                cd2._setF(n, value, false);
                flag2 = false;
            }
            flag = !flag2;
        } else {
            flag = false;
        }
        if (flag) {
            var gameHero: en.Hero = this._level.game.hero;
            e.bump((e == null ? gameHero.dir : ((e.cx + e.xr) * 24.0 < (gameHero.cx + gameHero.xr) * 24.0 ? -1 : 1)) * 0.11, 0.0, null);
            e.setAffectS(8, 1.5);
        }
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        super.onCooldownEnd(k, subIndex);
        if (k == "kill") {
            super.destroy();
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.PrisonBatCine.__eclids;
    }
}
