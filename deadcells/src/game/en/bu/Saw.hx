// This file has been completely decompiled.
package en.bu;

import level.LevelMap;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;

class Saw extends en.Bullet {
    public static var __eclids: Array<Int> = [36044, 1428, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.bu.Saw);

    public var rot: Float;
    public var lightPow: Float;

    public function new(from: Entity, atk: tool.atk.AttackData, ang: Float, lightPow: Float) {
        super(from, atk, ang, 0.5, null);
        this.lightPow = lightPow;
        this.pierceCount += 999;
        this.radius = 6.0;
        this.maxDist = 2399976.0;
        this.ignoreWalls = true;
        this.switchToMagicOnPierce = false;
        super.initOrigin((from.cx + from.xr) * 24.0, (from.cy + from.yr) * 24.0 - from.hei * 0.5);
    }

    public override function initGfx(): Void {
        super.initGfx();
        var spr2: HSprite = this.spr;
                spr2.set(null, "saw");
        this.rot = this.spr.rotation;
        var var30: Null<Float> = this.lightPow;
        if (var30 == null) {
            var30 = 1.0;
        }
        super.removeAllLights(true);
        super.createLight(9237234, 1.2 * cast(var30, Float), 5.0 * (0.9 + Math.random() * 0.20000000000000007), 0.35);
    }

    public override function onStep(): Void {
        super.onStep();
        var var25: Bool;
        if (this.ignoreWalls) {
            var var3: LevelMap = (this._level == null ? null : this._level.map);
            var cx2: Int = this.cx;
            var cy2: Int = this.cy;
            var25 = !(var3.hasColl(cx2, cy2));
        } else {
            var25 = false;
        }
        if (var25) {
            this.ignoreWalls = false;
        }
    }

    public override function onHitWall(): Void {
        super.playBlockSound();
        super.destroy();
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        this.rot += 0.15 * this.dir * super.get_tmod();
        var spr2: HSprite = this.spr;
        spr2.posChanged = true;
        spr2.rotation = this.rot;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.bu.Saw.__eclids;
    }

    public override function getCLID(): Int {
        return en.bu.Saw.__clid;
    }
}
