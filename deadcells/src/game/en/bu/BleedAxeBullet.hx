// This file has been completely decompiled.
package en.bu;

import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import shader.GlowKey;
import level.LevelAudio;
import level.LevelAudio.Event;

class BleedAxeBullet extends en.Bullet {
    public static var __eclids: Array<Int> = [32330, 1428, 38538];

    public var rot: Float;
    @:s public var rotDir: Int;
    public var retinas: Array<HSprite>;
    public var glowColIn: Int;
    public var glowColOut: Int;

    public function new(from: en.Hero, atk: tool.atk.AttackData, ang: Float, spd: Float, colIn: Int, colOut: Int) {
        super(from, atk, ang, spd, null);
        this.glowColIn = colIn;
        this.glowColOut = colOut;
        this.radius = 19.200000000000003;
        this.frict = 0.94;
        this.rotDir = from.dir;
        super.initOrigin(from.get_shootX(), from.get_shootY());
    }

    public override function playBlockSound(): Void {
        var lAudio: LevelAudio = this._level.lAudio;
        var loader = hxd.Res.get_loader();
        lAudio.playEventAt(loader.loadCache("sfx/weapon/weapon_shield_block.wav", hxd.res.Sound), this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0, this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0, null, null, null);
    }

    public override function init(): Void {
        super.init();
        var la: level.LevelAudio = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        var e: Event = la.playEventOn((cast loader.loadCache("sfx/enm/enm_axe_loop.wav", hxd.res.Sound) : hxd.res.Sound), this, null, null, null);
        e.holdWhile(this.isAlive, true, 0.1, null);
    }

    public override function initAmmo(a: en.loot.Ammo): Void {
        super.initAmmo(a);
        a.sprScaleX = this.sprScaleX;
        var dir: Float = this.dir;
        var sprScaleY2: Float = this.sprScaleY;
        a.sprScaleY = dir * sprScaleY2;
        a.baseAng += this.dir * 0.25;
        a.setGlowColor(this.glowColIn, this.glowColOut, null, null);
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
        this.spr.set(null, "bleedAxe");
        this.rot = this.spr.rotation;
        super.setGlowColor(this.glowColIn, this.glowColOut, null, null);
        var retinas: Array<HSprite> = ([] : Array<HSprite>);
        retinas[2] = cast null;
        this.retinas = retinas;
        for (i in 0...this.retinas.length) {
            var n: Null<Int>;
            n = 0;
            var centerFactorX: Null<Float>;
            centerFactorX = 0.5;
            var centerFactorY: Null<Float>;
            centerFactorY = 0.5;
            if (centerFactorY == null) {
                centerFactorY = 0.0;
            }
            if (centerFactorX == null) {
                centerFactorX = 0.0;
            }
            if (n == null) {
                n = 0;
            }
            var parent: h2d.Object = null;
            var smooth: Null<Bool> = null;
            var e: HSprite;
            e = new HSprite(Assets.gameElements, "bleedAxe", n);
            if (parent != null) {
                parent.addChild(e);
            }
            var ePivot: SpritePivot;
            ePivot = e.pivot;
            ePivot.centerFactorX = cast(centerFactorX, Float);
            ePivot.centerFactorY = cast(centerFactorY, Float);
            ePivot.usingFactor = true;
            ePivot.isUndefined = false;
            if (smooth != null) {
                e.smooth = smooth;
            }
            this._level.scroller.addChildAt(e, Const.DP_ROOM_BACK);
            this.retinas[i] = e;
            e.alpha = 0.2 + 0.35 * (1.0 - i / (this.retinas.length - 1));
            e.blendMode = h2d.BlendMode.Alpha;
            var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>;
            colorsData = [ { inner: this.glowColIn, outer: this.glowColOut } ];
            var s: GlowKey;
            s = new GlowKey(colorsData);
            (cast e.addShader(s) : GlowKey);
        }
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        for (s in this.retinas) {
            s.set_visible(!this.isOutOfGame && this.visible);
        }
    }

    public override function dispose(): Void {
        super.dispose();
        for (e in this.retinas) {
            if (e != null && e.parent != null) {
                e.parent.removeChild(e);
            }
        }
        this.retinas = null;
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var spr2: HSprite = this.spr;
        spr2.scaleX = this.rotDir * ((this.sprScaleX + this.sprScaleY) * 0.5);
        this.rot += 0.45 * this.rotDir * super.get_tmod();
        var retinasLength: Int = this.retinas.length;
        for (i in 0...retinasLength) {
            var retina: HSprite;
            retina = this.retinas[i];
            retina.x = (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0);
            retina.y = (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0);
            var retina2: HSprite;
            retina2 = this.retinas[i];
            retina2.rotation = this.rot - 3 * (i + 1) / this.retinas.length * this.rotDir;
            var retina3: HSprite;
            retina3 = this.retinas[i];
            retina3.scaleX = this.rotDir * ((this.sprScaleX + this.sprScaleY) * 0.5);
            var retina4: HSprite;
            retina4 = this.retinas[i];
            retina4.scaleY = (this.sprScaleX + this.sprScaleY) * 0.5;
        }
        var spr3: HSprite = this.spr;
        spr3.rotation = this.rot;
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
    }

    public override function getEntityCLIDS(): Array<Int> {
        return BleedAxeBullet.__eclids;
    }

    public override dynamic function onBlock(byEnt: Bool): Void {
        this._level.fx.dirtExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 24.0, 6507316, 6451334);
    }
}
