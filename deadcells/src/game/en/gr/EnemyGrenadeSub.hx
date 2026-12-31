// This file has been completely decompiled.
package en.gr;

import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;

class EnemyGrenadeSub extends en.Grenade {
    public static var __eclids: Array<Int> = [42100, 27931, 38538];

    public var glow: HSprite;

    public function new(e: Entity) {
        super(e, null);
    }

    public override function initGfx(): Void {
        super.initGfx();
        this.spr.set(null, "ennemyGrenade");
        this.sprScaleX = this.sprScaleY = 0.7;
        var __dcNp: Null<h2d.Object> = null;
        var __dcNs: Null<Bool> = null;
        var hSprite: HSprite = new HSprite(Assets.gameElements, "ennemyGrenadeGlow", 0, __dcNp);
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
        var glow2: HSprite = this.glow;
        glow2.x = (this.cx + this.xr) * 24.0;
        glow2.y = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        var alpha: Float = 0.7 + Math.random() * 0.30000000000000004;
        this.glow.alpha = alpha;
        var glow3: HSprite = this.glow;
        var scaleX: Float = (this.sprScaleX + this.sprScaleY) * 0.5;
        glow3.scaleX = scaleX;
        glow3.scaleY = scaleX;
        if (super.isAboutToExplode() && !this.cd._hasSetF(423624704, 0.06 * this.cd.baseFps, false)) {
            this._level.fx.enemyGrenade(this, false);
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.gr.EnemyGrenadeSub.__eclids;
    }
}
