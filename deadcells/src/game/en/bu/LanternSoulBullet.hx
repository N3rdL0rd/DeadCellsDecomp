// This file has been completely decompiled.
package en.bu;

import level.LevelAudio;

class LanternSoulBullet extends en.Bullet {
    public static var __eclids: Array<Int> = [2958, 1428, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.bu.LanternSoulBullet);

    public var soul: en.SmallSoul;
    public var colorTail: Int;
    public var colorLight: Int;

    public function new(from: Entity, atk: tool.atk.AttackData, ang: Float, spd: Float, colorTail: Int, colorLight: Int, soul: en.SmallSoul) {
        super(from, atk, ang, spd, null);
        this.soul = soul;
        soul.angTrail = ang;
        this.colorTail = colorTail;
        this.colorLight = colorLight;
        this.radius = 14.399999999999999;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var colorLight2: Int = this.colorLight;
        var var5: Null<Float> = cast 4;
        if (var5 == null) {
            var5 = 1.0;
        }
        super.removeAllLights(true);
        super.createLight(colorLight2, 1.2 * cast(var5, Float), 5.0 * (0.9 + Math.random() * 0.20000000000000007), 0.35);
        this.tail = en.BulletTail.Custom("fxDirt", this.colorTail, 1.0, 0.75);
    }

    public override function dispose(): Void {
        super.dispose();
    }

    public override function destroy(): Void {
        super.destroy();
        this.soul.destroy();
    }

    public override function vanish(): Void {
        this._level.fx.fireBallVanish((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.colorTail, 6560768);
        this.destroy();
    }

    public override function playBlockSound(): Void {
        var var10: Float;
        var var23: Float;
        var lAudio2: LevelAudio = this._level.lAudio;
        var loadCache2: hxd.res.Sound = (cast hxd.Res.get_loader().loadCache("sfx/env/hit_fire.wav", hxd.res.Sound) : hxd.res.Sound);
        if (this.spr != null) {
            var10 = this.spr.x;
        } else {
            var10 = (this.cx + this.xr) * 24.0;
        }
        if (this.spr != null) {
            var23 = this.spr.y;
        } else {
            var23 = (this.cy + this.yr) * 24.0;
        }
        lAudio2.playEventAt(loadCache2, var10, var23, null, null, null);
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
    }

    public override function postUpdate(): Void {
        var var4: Float;
        var var17: Float;
        super.postUpdate();
        this.soul.set_easeSpritePos(false);
        var soul2: en.SmallSoul = this.soul;
        if (this.spr != null) {
            var4 = this.spr.x;
        } else {
            var4 = (this.cx + this.xr) * 24.0;
        }
        if (this.spr != null) {
            var17 = this.spr.y;
        } else {
            var17 = (this.cy + this.yr) * 24.0;
        }
        soul2.setPosPixel(var4, var17);
        this.soul.set_easeSpritePos(true);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.bu.LanternSoulBullet.__eclids;
    }

    public override function getCLID(): Int {
        return en.bu.LanternSoulBullet.__clid;
    }
}
