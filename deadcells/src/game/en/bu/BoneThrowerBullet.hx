// This file has been completely decompiled.
package en.bu;

import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
class BoneThrowerBullet extends en.Bullet {
    public static var __eclids: Array<Int> = [35092, 1428, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.bu.BoneThrowerBullet);

    public function new(from: Entity, atk: tool.atk.AttackData, ang: Float, spd: Float) {
        super(from, atk, ang, spd, null);
        this.radius = 12.0;
        super.enableDefaultGravity(null);
        this.pierceCount += 99999;
        this.ignoreWalls = true;
        this.ignoreOneWays = true;
        this.switchToMagicOnPierce = false;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var spr2: HSprite = this.spr;
        var assetsGameElements: SpriteLib = Assets.gameElements;
                spr2.set(assetsGameElements, "femur");
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (!this.cd._hasSetF(1725956096, 0.03 * this.cd.baseFps, false)) {
            this._level.fx.boneSmoke((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 5987163);
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var spr2: HSprite = this.spr;
        var var15: Float = spr2.rotation + (0.2 + Math.random() * -0.08000000000000002) * super.get_tmod() * this.dir;
        spr2.posChanged = true;
        spr2.rotation = var15;
    }

    public override function setSpriteTransform(): Void {
    }

    public override function attachFakeBulletStuck(): Void {
    }

    public override function blockOnCollision(): Void {
    }

    public override function onTouchGround(): Void {
    }

    public override function onTouchCeil(): Void {
    }

    public override function onTouchWall(wDir: Int): Void {
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.bu.BoneThrowerBullet.__eclids;
    }

    public override function getCLID(): Int {
        return en.bu.BoneThrowerBullet.__clid;
    }
}
