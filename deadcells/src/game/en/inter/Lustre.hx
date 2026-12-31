// This file has been completely decompiled.
package en.inter;

import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSpriteBE;
import libs.heaps.slib.HSpriteBatch;
import libs.heaps.slib.SpritePivot;

class Lustre extends en.Interactive {
    public static var __eclids: Array<Int> = [14369, 47977, 38538];

    @:s public var hasBeenActivated: Bool = false;
    public var sb: HSpriteBatch;
    public var lights: Array<HSpriteBE>;
    public var explodeSound: hxd.res.Sound = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/env/lighthouse_chandelier_fall.wav", hxd.res.Sound); }) : hxd.res.Sound);

    public function new(lvl: pr.Level, x: Int, y: Int) {
        super(lvl, x, y);
        super.disableAllPhysics();
        this.activationPriority = 100.0;
        super.set_easeSpritePos(true);
        this.frict = 0.7;
        this.hei = 24.0;
        this.radius = 19.200000000000003;
    }

    public override function initGfx(): Void {
        super.initGfx();
        this.lights = ([] : Array<HSpriteBE>);
        var assetsFx: SpriteLib = Assets.fx;
        if (assetsFx.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.sb = new HSpriteBatch(assetsFx.pages[0], null);
        super.initSprite(this._level.slib, "cliffLR2CandleLight", 0.5, 0.0, null, null, null, null);
        this.addTorch(-27.0, 45.0, null);
        this.addTorch(-8.0, 45.0, null);
        this.addTorch(8.0, 45.0, null);
        this.addTorch(27.0, 45.0, null);
        this.spr.addChild(this.sb);
    }

    public function addTorch(px: Float, py: Float, back: h2d.Tile): Void {
        var assetsFx: SpriteLib = Assets.fx;
        var sb2: HSpriteBatch = this.sb;
        if (sb2.tile.isDisposed() && assetsFx.pages.length == 1) {
            sb2.tile.setTexture(assetsFx.pages[0].innerTex);
        }
        var light_: HSpriteBE = new HSpriteBE(sb2, assetsFx, "fxTorchBlue", 0);
        var light_Pivot: SpritePivot = light_.pivot;
        light_Pivot.centerFactorX = 0.0;
        light_Pivot.centerFactorY = 0.0;
        light_Pivot.usingFactor = true;
        light_Pivot.isUndefined = false;
        light_.updateTile();
        if (light_._animManager == null) {
            light_._animManager = new AnimManager(light_);
            if (light_.batch != null) {
                light_.batch.hasUpdate = true;
            }
            if (light_.onAnimManAlloc != null) {
                light_.onAnimManAlloc(light_._animManager);
            }
        }
        light_._animManager.play("fxTorchBlue", 99999, null);
        var light_Pivot2: SpritePivot = light_.pivot;
        light_Pivot2.centerFactorX = 0.5;
        light_Pivot2.centerFactorY = 0.5;
        light_Pivot2.usingFactor = true;
        light_Pivot2.isUndefined = false;
        light_.updateTile();
        light_.x = px;
        light_.y = py;
        if (light_._animManager == null) {
            light_._animManager = new AnimManager(light_);
            if (light_.batch != null) {
                light_.batch.hasUpdate = true;
            }
            if (light_.onAnimManAlloc != null) {
                light_.onAnimManAlloc(light_._animManager);
            }
        }
        var animManager: AnimManager = light_._animManager;
        var speed: Float = 0.2 + Math.random() * 0.49999999999999994;
        if (!animManager.destroyed && animManager.stack.length > 0) {
            animManager.stack[animManager.stack.length - 1].speed = speed;
        }
        light_.a = 0.6;
        if (light_._animManager == null) {
            light_._animManager = new AnimManager(light_);
            if (light_.batch != null) {
                light_.batch.hasUpdate = true;
            }
            if (light_.onAnimManAlloc != null) {
                light_.onAnimManAlloc(light_._animManager);
            }
        }
        light_._animManager.unsync();
        this.lights.push(light_);
    }

    public override function onTouchGround(): Void {
        super.onTouchGround();
        this._level.lAudio.playEventAt(this.explodeSound, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        this._level.fx.lustreHit((this.cx + this.xr) * 24.0, Std.int((this.cy + this.yr) * 24.0 - this.hei * 0.5 - 24.0), 16777215, null);
    }

    public override function postUpdate(): Void {
        super.postUpdate();
    }

    public override function destroy(): Void {
        super.destroy();
        for (l in this.lights) {
            l.remove();
        }
        this.lights = ([] : Array<HSpriteBE>);
    }

    public override function onFocus(): Void {
    }

    public override function canBeActivated(by: en.Hero): Bool {
        return super.canBeActivated(by);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.Lustre.__eclids;
    }
}
