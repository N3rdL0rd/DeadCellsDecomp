// This file has been completely decompiled.
package en.gr;

import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;

class EnemyFloatingGrenade extends en.Grenade {
    public static var __eclids: Array<Int> = [60246, 27931, 38538];

    public var glow: HSprite;

    public function new(e: Entity) {
        super(e, null);
        super.disableAllPhysics(true);
        this.frict = 0.9;
        this.triggerOnGround = this.triggerOnTouchOpponent = this.triggerOnWall = false;
    }

    public override function throwFree(dx: Float, dy: Float): Void {
        super.throwFree(dx, dy);
        super.disableAllPhysics(true);
    }

    public override function initGfx(): Void {
        super.initGfx();
        this.spr.set(null, "ennemyGrenade");
        var __dcNp: Null<h2d.Object> = null;
        var __dcNs: Null<Bool> = null;
        var hSprite: HSprite = new HSprite(Assets.gameElements, "ennemyGrenadeGlow", 0);
        if (__dcNp != null) {
            __dcNp.addChild(hSprite);
        }
        var pivot: SpritePivot = hSprite.pivot;
        pivot.centerFactorX = 0.0;
        pivot.centerFactorY = 0.0;
        pivot.usingFactor = true;
        pivot.isUndefined = false;
        if (__dcNs != null) {
            hSprite.smooth = __dcNs;
        }
        this.glow = hSprite;
        this._level.scroller.addChildAt(this.glow, Const.DP_ROOM_MAIN_FX);
        var glowPivot: SpritePivot = this.glow.pivot;
        glowPivot.centerFactorX = 0.5;
        glowPivot.centerFactorY = 0.5;
        glowPivot.usingFactor = true;
        glowPivot.isUndefined = false;
        this.glow.blendMode = h2d.BlendMode.Add;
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
        this.glow = null;
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var glow: HSprite = this.glow;
        glow.x = (this.cx + this.xr) * 24.0;
        glow.y = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        var alpha: Float = 0.7 + Math.random() * 0.30000000000000004;
        this.glow.alpha = alpha;
        if (super.isAboutToExplode() && !this.cd._hasSetF(423624704, 0.06 * this.cd.baseFps, false)) {
            this._level.fx.enemyGrenade(this, false);
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.gr.EnemyFloatingGrenade.__eclids;
    }
}
