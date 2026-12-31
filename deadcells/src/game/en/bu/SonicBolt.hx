// This file has been completely decompiled.
package en.bu;

import level.LevelAudio;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;

class SonicBolt extends en.Bullet {
    public static var __eclids: Array<Int> = [11041, 1428, 38538];

    @:s public var hasLight: Bool = true;
    @:s public var shouldCrit: Bool = false;
    public var color: Int;

    public function new(from: Entity, atk: tool.atk.AttackData, ang: Float, spd: Float, c: Int, hasLight: Bool) {
        super(from, atk, ang, spd, null);
        this.hasLight = hasLight;
        this.color = c;
        this.radius = 6.0;
    }

    public override function init(): Void {
        super.init();
    }

    public override function initGfx(): Void {
        super.initGfx();
        var spr2: HSprite = this.spr;
                spr2.set(null, "magicMissile");
        this.sprScaleX = 1.0;
        this.sprScaleY = 2.0;
        this.spr.blendMode = h2d.BlendMode.Add;
        var color2: Int = this.color;
        var var110: Float = ((color2 >>> 16 : UInt));
        var var31: Float = var110 + ((16777215 >>> 16) - var110) * 0.7;
        var var120: Float = ((color2 >>> 8 & 255 : UInt));
        var var128: Float = var120 + ((16777215 >>> 8 & 255) - var120) * 0.7;
        var var131: Float = (color2 & 255 : UInt);
        var var137: Float = var131 + ((16777215 & 255) - var131) * 0.7;
        var var160: Int = Std.int((var31 > 0.0 ? var31 + 0.5 : (var31 < 0.0 ? var31 - 0.5 : 0.0))) << 16 | Std.int((var128 > 0.0 ? var128 + 0.5 : (var128 < 0.0 ? var128 - 0.5 : 0.0))) << 8 | Std.int((var137 > 0.0 ? var137 + 0.5 : (var137 < 0.0 ? var137 - 0.5 : 0.0)));
        var sprColor: h3d.Vector = this.spr.color;
        var var40: Null<Float> = 1.0;
        if (var40 == null) {
            var40 = 1.0;
        }
        var var169: Int = Std.int(cast(var40, Float) * 255.0) << 24 | var160;
        sprColor.x = (var169 >> 16 & 255) / 255.0;
        sprColor.y = (var169 >> 8 & 255) / 255.0;
        sprColor.z = (var169 & 255) / 255.0;
        sprColor.w = (var169 >>> 24) / 255.0;
        if (this.hasLight) {
            var color3: Int = this.color;
            var var197: Null<Float> = cast 2;
            if (var197 == null) {
                var197 = 1.0;
            }
            super.removeAllLights(true);
            super.createLight(color3, 1.2 * cast(var197, Float), 5.0 * (0.9 + Math.random() * 0.20000000000000007), 0.35);
        }
    }

    public override function doTail(): Void {
        this._level.fx.tailSonicBolt(this, this.color, 7628484);
    }

    public override function playBlockSound(): Void {
        var lAudio: LevelAudio = this._level.lAudio;
        lAudio.playEventAt((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/env/magic_arrow_hit.wav", hxd.res.Sound); }) : hxd.res.Sound), this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0, this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0, null, null, null);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.bu.SonicBolt.__eclids;
    }

    public override dynamic function onBlock(byEnt: Bool): Void {
        this._level.fx.bulletHitWall((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.color);
    }

    public override dynamic function beforeHit(e: Entity, atk: tool.atk.AttackData): Void {
        if (this.shouldCrit) {
            atk.addTag(2);
        } else {
            this.shouldCrit = true;
        }
    }
}
