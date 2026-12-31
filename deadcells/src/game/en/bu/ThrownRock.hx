// This file has been completely decompiled.
package en.bu;

import level.LevelAudio;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;

class ThrownRock extends en.Bullet {
    public static var __eclids: Array<Int> = [48911, 1428, 38538];

    public var rot: Float;
    @:s public var rotDir: Int;

    public function new(from: Entity, atk: tool.atk.AttackData, ang: Float, spd: Float) {
        super(from, atk, ang, spd, null);
        this.radius = 19.200000000000003;
        this.frict = 0.94;
        this.rotDir = from.dir;
        super.initOrigin(from.get_shootX(), from.get_shootY());
    }

    public override function playBlockSound(): Void {
        var lAudio2: LevelAudio = this._level.lAudio;
        var loader2 = hxd.Res.get_loader();
        lAudio2.playEventAt(loader2.loadCache("sfx/env/rock_impact1.wav", hxd.res.Sound), this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0, this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0, null, null, null);
    }

    public override function init(): Void {
        super.init();
    }

    public override function initAmmo(a: en.loot.Ammo): Void {
        super.initAmmo(a);
        a.sprScaleX = this.sprScaleX;
        var dir2: Float = this.dir;
        var sprScaleY2: Float = this.sprScaleY;
        a.sprScaleY = dir2 * sprScaleY2;
        a.baseAng += this.dir * 0.25;
        var sprPivot: SpritePivot = a.spr.pivot;
        sprPivot.centerFactorX = 0.68;
        sprPivot.centerFactorY = 0.2;
        sprPivot.usingFactor = true;
        sprPivot.isUndefined = false;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var assetsGameElements: SpriteLib = Assets.gameElements;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(assetsGameElements, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/gameElements_n.png", hxd.res.Image) : hxd.res.Image)));
        this.sprScaleX = this.sprScaleY = 1.0;
        var spr2: HSprite = this.spr;
                spr2.set(null, "groundPart1");
        this.rot = this.spr.rotation;
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var spr2: HSprite = this.spr;
        spr2.scaleX = this.rotDir * ((this.sprScaleX + this.sprScaleY) * 0.5);
        this.rot += 0.45 * this.rotDir * super.get_tmod();
        var spr3: HSprite = this.spr;
        spr3.rotation = this.rot;
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.bu.ThrownRock.__eclids;
    }

    public override dynamic function onBlock(byEnt: Bool): Void {
        this._level.fx.dirtExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 24.0, 6507316, 6451334);
    }
}
