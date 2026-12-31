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
        var spr: HSprite = this.spr;
                spr.set(null, "saw");
        this.rot = this.spr.rotation;
        var lightPow: Null<Float> = this.lightPow;
        if (lightPow == null) {
            lightPow = 1.0;
        }
        super.removeAllLights(true);
        super.createLight(9237234, 1.2 * cast(lightPow, Float), 5.0 * (0.9 + Math.random() * 0.20000000000000007), 0.35);
    }

    public override function onStep(): Void {
        super.onStep();
        var flag: Bool;
        if (this.ignoreWalls) {
            var levelMap: LevelMap = (this._level == null ? null : this._level.map);
            var cx2: Int = this.cx;
            var cy2: Int = this.cy;
            flag = !(levelMap.hasColl(cx2, cy2));
        } else {
            flag = false;
        }
        if (flag) {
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
        var spr: HSprite = this.spr;
        spr.rotation = this.rot;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.bu.Saw.__eclids;
    }
}
