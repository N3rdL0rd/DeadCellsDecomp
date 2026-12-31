// This file has been completely decompiled.
package en.deco;

import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSpriteBE;
import libs.heaps.slib.HSpriteBatch;
import libs.heaps.slib.SpritePivot;

class Pendulum extends en.Deco {
    public static var __eclids: Array<Int> = [23585, 56110, 38538];

    public var chains: Array<HSpriteBE>;
    public var cont: h2d.Layers;
    public var sbChain: HSpriteBatch;
    @:s public var idChain: String;
    @:s public var depth: Int;
    @:s public var posX: Float;
    @:s public var posY: Float;
    @:s public var distToCeil: Int;
    @:s public var dAng: Float;
    @:s public var ang: Float;
    @:s public var dChain: Float;
    @:s public var frictAng: Float;
    @:s public var frictWeight: Float;
    @:s public var frictChain: Float;
    @:s public var tingle: Float;
    @:s public var offSetStopTingle: Float = 0.0001;
    @:s public var dVItem: Float;
    @:s public var dItem: Float;
    @:s public var dGlow: Float;
    @:s public var x: Float;
    @:s public var y: Float;
    @:s public var ceilX: Float;
    @:s public var ceilY: Float;
    @:s public var forcedCeilY: Null<Float>;
    @:s public var isTingling: Bool;
    @:s public var weightMult: Float;
    @:s public var offsetY: Int;
    @:s public var heiTileChain: Int;

    public function new(lvl: pr.Level, idChain: String, posX: Float, posY: Float) {
        super(lvl, 0, 0);
        this.posX = posX;
        this.posY = posY;
        this.idChain = idChain;
        this.weightMult = 1.0;
        this.dAng = 0.0;
        this.ang = 0.0;
        this.hei = 0.0;
        this.isTingling = false;
        this.forcedCeilY = null;
        this.depth = Const.DP_ROOM_FRONT;
    }

    public override function initGfx(): Void {
        super.initGfx();
        if (this.sbChain == null) {
            throw "the chain has no spriteBatch. Please set it before the intGfx super()";
        }
        this.chains = ([] : Array<HSpriteBE>);
        this.cont = new h2d.Layers(null);
        this.ySort();
        this.setPosition(this.posX, this.posY);
    }

    public function ySort(): Void {
        this._level.scroller.addChildAt(this.cont, this.depth);
    }

    public function setPosition(x: Float, y: Float): Void {
        super.setPosPixel(x, y);
        this.initChain();
    }

    public function initChain(offset: Int = 0): Void {
        this.offsetY = offset;
        this.ceilX = (this.cx + this.xr) * 24.0;
        var var47: Float = (this.forcedCeilY == null ? this._level.map.getCeilY(this.cx, this.cy, null, null) * 24 : cast(this.forcedCeilY, Float));
        this.ceilY = var47;
        this.distToCeil = Std.int((this.cy + this.yr) * 24.0 - this.hei * 0.5 - this.ceilY);
        this.onScreenPadding = this.distToCeil;
        this.x = this.ceilX;
        this.y = this.ceilY + this.distToCeil;
        var cont2: h2d.Layers = this.cont;
        cont2.x = this.x;
        cont2.y = this.y;
        this.heiTileChain = this._level.slib.getTile(this.idChain).height;
        if (this.chains != null) {
            var max: Int = Std.int(this.distToCeil / this.heiTileChain);
            for (i in 0...max) {
                var c: HSpriteBE;
                c = this.chains[i];
                if (c == null) {
                    var slib2: SpriteLib;
                    slib2 = this._level.slib;
                    var sbChain2: HSpriteBatch;
                    sbChain2 = this.sbChain;
                    var idChain2: String;
                    idChain2 = this.idChain;
                    var var83: Null<Float>;
                    var83 = 0.5;
                    var var32: Null<Float>;
                    var32 = cast 1;
                    if (var32 == null) {
                        var32 = 0.0;
                    }
                    if (var83 == null) {
                        var83 = 0.0;
                    }
                    if (sbChain2.tile.isDisposed() && slib2.pages.length == 1) {
                        sbChain2.tile.setTexture(slib2.pages[0].innerTex);
                    }
                    var hSpriteBE: HSpriteBE;
                    hSpriteBE = new HSpriteBE(sbChain2, slib2, idChain2, 0);
                    var pivot2: SpritePivot;
                    pivot2 = hSpriteBE.pivot;
                    pivot2.centerFactorX = cast(var83, Float);
                    pivot2.centerFactorY = cast(var32, Float);
                    pivot2.usingFactor = true;
                    pivot2.isUndefined = false;
                    hSpriteBE.updateTile();
                    c = hSpriteBE;
                    this.chains.push(c);
                }
                c.x = this.ceilX;
                c.y = this.distToCeil - this.offsetY - i * this.heiTileChain + this.ceilY;
            }
        }
    }

    public function initTingle(dir: Int, fromEntity: Bool): Void {
        var var12: Float = (fromEntity ? 0.02 + Math.random() * 0.02 : 0.001 + Math.random() * 0.002);
        this.tingle = var12;
        this.tingle *= 1.0 / this.weightMult;
        this.tingle *= Math.min(1.0, 1.0 / (this.distToCeil / 240.0));
        this.dAng += this.tingle * dir;
        this.frictAng = 0.9 + Math.random() * 0.07999999999999996;
        this.frictWeight = 0.01 + Math.random() * 0.01;
        var var48: Float = (fromEntity ? 8.0 + Math.random() * 4.0 : 2.0 + Math.random() * 2.0);
        this.dChain = var48;
        this.dChain *= super.get_tmod();
        this.frictChain = this.frictAng;
        this.isTingling = true;
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var gameHero: en.Hero = this._level.game.hero;
        var var5: Float;
        if (gameHero == null) {
            var5 = 99999.0;
        } else {
            var var43: Float = this.cx + this.xr - (gameHero.cx + gameHero.xr);
            var var56: Float = this.cy + this.yr - 0.020833333333333332 * this.hei - (gameHero.cy + gameHero.yr - 0.020833333333333332 * gameHero.hei);
            var5 = var43 * var43 + var56 * var56;
        }
        if (var5 < 2.25 && !this.cd._hasSetF(830472192, 0.75 * this.cd.baseFps, false)) {
            var gameHero2: en.Hero = this._level.game.hero;
            var var90: Int = (gameHero2 == null ? this.dir : ((gameHero2.cx + gameHero2.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
            this.initTingle(var90, true);
        }
        if (!this.isTingling) {
            for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 1428) : Array<en.Bullet>)) {
                var var113: Float;
                if (e == null) {
                    var113 = 99999.0;
                } else {
                    var var123: Float;
                    var123 = this.cx + this.xr - (e.cx + e.xr);
                    var var137: Float;
                    var137 = this.cy + this.yr - 0.020833333333333332 * this.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                    var113 = var123 * var123 + var137 * var137;
                }
                if (var113 < 2.25 && !this.cd._hasSetF(830472192, 0.75 * this.cd.baseFps, false)) {
                    var var176: Int = (e == null ? this.dir : ((e.cx + e.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
                    this.initTingle(var176, true);
                    break;
                }
            }
        }
        if (!this.isTingling && Std.random(10000) == 0) {
            var var199: Int = Std.random(2) * 2 - 1;
            this.initTingle(var199, false);
        }
        if (!this.isTingling) {
            return;
        }
        this.ang = Math.atan2(this.y - this.ceilY, this.x - this.ceilX);
        this.dAng *= Math.pow(this.frictAng, super.get_tmod());
        this.dAng += Math.cos(this.ang) * this.frictWeight * super.get_tmod();
        if (this.isTingling && this.dAng > -0.001 && this.dAng < 0.001 && this.ang < Math.PI * (0.5 + this.offSetStopTingle) && Math.PI * (0.5 - this.offSetStopTingle) < this.ang) {
            this.ang = Math.PI * 0.5;
            this.dAng = 0.0;
            this.isTingling = false;
        }
        this.ang += this.dAng * super.get_tmod();
        this.x = this.ceilX + Math.cos(this.ang) * this.distToCeil;
        this.y = this.ceilY + Math.sin(this.ang) * this.distToCeil;
        var cont2: h2d.Layers = this.cont;
        cont2.x = this.x;
        cont2.y = this.y;
        var cont3: h2d.Layers = this.cont;
        cont3.rotation = this.ang - Math.PI * 0.5;
        var chainsLength: Int = this.chains.length;
        var c: HSpriteBE;
        for (i in 0...chainsLength) {
            var n1: Float;
            n1 = (i - this.chains.length * 0.5) / this.chains.length;
            var var289: Float;
            var289 = Math.abs(n1);
            n1 = (var289 * 2.0 - 1.0) * -1.0;
            if (i == 0 || i == this.chains.length - 1) {
                n1 = 0.0;
            }
            c = this.chains[i];
            c.x = this.ceilX + Math.cos((Std.int(pr.Game.ME.ftime) + i) / 5.0) * this.dChain * n1;
            c.x -= Math.sin(this.cont.rotation) * (1.0 - (i + 1) / this.chains.length) * this.distToCeil;
            c.y = this.distToCeil * Math.cos(this.cont.rotation) - this.offsetY - i * this.heiTileChain + this.ceilY;
        }
        this.dChain *= Math.pow(this.frictChain, super.get_tmod());
        var chainsLength2: Int = this.chains.length;
        for (i in 0...chainsLength2) {
            c = this.chains[i];
            var n: HSpriteBE;
            n = this.chains[i + 1];
            if (n == null) {
                continue;
            }
            c.rotation = Math.atan2(c.y - n.y, c.x - n.x) - 1.57075;
        }
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        for (c in this.chains) {
            c.visible = this.isOnScreen;
        }
        this.cont.set_visible(this.isOnScreen);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.deco.Pendulum.__eclids;
    }
}
