// This file has been completely decompiled.
package en.bu;

import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;

class TimeKeeperShuriken extends en.Bullet {
    public static var __eclids: Array<Int> = [12895, 1428, 38538];

    public var be: en.mob.boss.TimeKeeper;
    public var angRotation: Float = 0.0;
    public var ang: Float;
    public var glow: HSprite;

    public function new(be: en.mob.boss.TimeKeeper, ad: tool.atk.AttackData, ang: Float, speed: Float = 1.0) {
        super(be, ad, ang, speed, null);
        this.ang = ang;
        this.be = be;
        this.maxDist = 1200.0;
        this.ignoreWalls = true;
    }

    public override function initGfx(): Void {
        var __dcNp: Null<h2d.Object> = null;
        var __dcNs: Null<Bool> = null;
        super.initGfx();
        super.initSprite(Assets.gameElements, "shuriken", 0.5, 0.5, null, null, null, null);
        var centerFactorX: Null<Float> = 0.5;
        var centerFactorY: Null<Float> = 0.5;
        if (centerFactorY == null) {
            centerFactorY = 0.0;
        }
        if (centerFactorX == null) {
            centerFactorX = 0.0;
        }
        var hSprite: HSprite = new HSprite(Assets.fx, "fxGlowYellow", 0, null);
        if (__dcNp != null) {
            __dcNp.addChild(hSprite);
        }
        var pivot: SpritePivot = hSprite.pivot;
        pivot.centerFactorX = cast(centerFactorX, Float);
        pivot.centerFactorY = cast(centerFactorY, Float);
        pivot.usingFactor = true;
        pivot.isUndefined = false;
        if (__dcNs != null) {
            hSprite.smooth = __dcNs;
        }
        this.glow = hSprite;
        this.glow.blendMode = h2d.BlendMode.Add;
        this.glow.alpha = 0.1;
        var glow: HSprite = this.glow;
        glow.scaleX = 0.75;
        glow.scaleY = 0.75;
        this._level.scroller.addChildAt(this.glow, this.curLayer);
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        if (this.glow != null) {
            this.glow.set_visible(!this.isOutOfGame && this.visible);
        }
    }

    public override function dispose(): Void {
        super.dispose();
        var glow: HSprite = this.glow;
        if (glow != null && glow.parent != null) {
            glow.parent.removeChild(glow);
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        this.angRotation += 0.3 * super.get_tmod() * this.dir;
        var spr: HSprite = this.spr;
        spr.rotation = this.angRotation;
        var glow: HSprite = this.glow;
        glow.x = (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0);
        glow.y = (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0);
        var cd2: tool.Cooldown = this.cd;
        var value: Float = 0.03 * this.cd.baseFps;
        var flag: Bool;
        if (cd2.fastCheck.exists(1769996288)) {
            flag = true;
        } else {
            cd2._setF(1769996288, value, false);
            flag = false;
        }
        if (!flag && this.spr.alpha > 0.0) {
            var sp: HSprite = null;
            for (o in this.be.onions) {
                if (o.alpha <= 0.0) {
                    sp = o;
                    break;
                }
            }
            if (sp == null) {
                sp = new HSprite(this.spr.lib, this.spr.groupName, this.spr.frame);
                var spPivot: SpritePivot;
                spPivot = sp.pivot;
                spPivot.centerFactorX = 0.5;
                spPivot.centerFactorY = 0.5;
                spPivot.usingFactor = true;
                spPivot.isUndefined = false;
                var be3: en.mob.boss.TimeKeeper;
                be3 = this.be;
                if (be3._infos == null) {
                    be3._infos = Data.mob.byId.get(be3.type);
                }
                var glowInnerColor: Null<Int>;
                glowInnerColor = be3._infos.glowInnerColor;
                var be2: en.mob.boss.TimeKeeper;
                be2 = this.be;
                if (be2._infos == null) {
                    be2._infos = Data.mob.byId.get(be2.type);
                }
                super.setGlowColor(cast(glowInnerColor, Int), be2._infos.glowOuterColor, null, sp);
                this._level.scroller.addChildAt(sp, Const.DP_ROOM_BACK - 1);
                this.be.onions.push(sp);
            }
            var sprLib: SpriteLib = this.spr.lib;
            var sprGroupName: String = this.spr.groupName;
            var sprFrame: Int = this.spr.frame;
                        sp.set(sprLib, sprGroupName, sprFrame);
            sp.x = this.spr.x;
            sp.y = this.spr.y;
            sp.alpha = 0.6;
            sp.rotation = this.spr.rotation;
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.bu.TimeKeeperShuriken.__eclids;
    }
}
