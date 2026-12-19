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
        if (null != null) {
            if (null.pages == null || null.pages.length == 0) {
                throw "sprite sheet has no backing texture, please generate one";
            }
            if (spr2.allocated && spr2.lib != null) {
                spr2.lib.removeChild(spr2);
            }
            spr2.lib = null;
            if (spr2.allocated) {
                spr2.lib.addChild(spr2);
            }
            if (spr2.pivot.isUndefined) {
                var pivot2: SpritePivot;
                pivot2 = spr2.pivot;
                pivot2.centerFactorX = spr2.lib.defaultCenterX;
                pivot2.centerFactorY = spr2.lib.defaultCenterY;
                pivot2.usingFactor = true;
                pivot2.isUndefined = false;
            }
        }
        if (spr2.groupName != "saw") {
            spr2.groupName = "saw";
        }
        if (!spr2.destroyed && spr2.lib != null && spr2.groupName != null) {
            var lib3: SpriteLib = spr2.lib;
            var groupName2: String = spr2.groupName;
            var var16: LibGroup;
            if (groupName2 == null) {
                var16 = lib3.currentGroup;
            } else {
                var16 = lib3.groups.get(groupName2);
            }
            spr2.group = var16;
            var lib2: SpriteLib = spr2.lib;
            var groupName3: String = spr2.groupName;
            var var58: LibGroup;
            if (groupName3 == null) {
                var58 = lib2.currentGroup;
            } else {
                var58 = lib2.groups.get(groupName3);
            }
            var var21: FrameData;
            if (var58 == null) {
                var21 = null;
            } else {
                var21 = var58.frames[0];
            }
            spr2.frameData = var21;
            if (spr2.frameData == null) {
                throw 'Unknown frame: ${spr2.groupName}(${0})';
            }
            if (spr2.rawTile == null) {
                spr2.rawTile = spr2.lib.pages[spr2.frameData.page].clone();
            } else {
                spr2.rawTile.setTexture(spr2.lib.pages[spr2.frameData.page].innerTex);
            }
            if (spr2.lastPage != spr2.frameData.page && spr2.onPageChange != null) {
                spr2.onPageChange();
            }
            spr2.lastPage = spr2.frameData.page;
            spr2.setFrame(0);
        } else {
            spr2.setEmptyTexture();
        }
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
            var var3: LevelMap;
            if (this._level == null) {
                var3 = null;
            } else {
                var3 = this._level.map;
            }
            var cx2: Int = this.cx;
            var cy2: Int = this.cy;
            var25 = !(cx2 < 0 || cx2 >= var3.wid || cy2 < 0 || cy2 >= var3.hei || var3.collisions[cx2 + cy2 * var3.wid] & 1 != 0);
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
