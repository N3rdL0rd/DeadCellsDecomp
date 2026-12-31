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
        var forcedCeilY: Float = (this.forcedCeilY == null ? this._level.map.getCeilY(this.cx, this.cy, null, null) * 24 : cast(this.forcedCeilY, Float));
        this.ceilY = forcedCeilY;
        this.distToCeil = Std.int((this.cy + this.yr) * 24.0 - this.hei * 0.5 - this.ceilY);
        this.onScreenPadding = this.distToCeil;
        this.x = this.ceilX;
        this.y = this.ceilY + this.distToCeil;
        var cont: h2d.Layers = this.cont;
        cont.x = this.x;
        cont.y = this.y;
        this.heiTileChain = this._level.slib.getTile(this.idChain).height;
        if (this.chains != null) {
            var max: Int = Std.int(this.distToCeil / this.heiTileChain);
            for (i in 0...max) {
                var c: HSpriteBE;
                c = this.chains[i];
                if (c == null) {
                    var slib: SpriteLib;
                    slib = this._level.slib;
                    var sbChain: HSpriteBatch;
                    sbChain = this.sbChain;
                    var idChain: String;
                    idChain = this.idChain;
                    var centerFactorX: Null<Float>;
                    centerFactorX = 0.5;
                    var centerFactorY: Null<Float>;
                    centerFactorY = cast 1;
                    if (centerFactorY == null) {
                        centerFactorY = 0.0;
                    }
                    if (centerFactorX == null) {
                        centerFactorX = 0.0;
                    }
                    if (sbChain.tile.isDisposed() && slib.pages.length == 1) {
                        sbChain.tile.setTexture(slib.pages[0].innerTex);
                    }
                    var hSpriteBE: HSpriteBE;
                    hSpriteBE = new HSpriteBE(sbChain, slib, idChain, 0);
                    var pivot: SpritePivot;
                    pivot = hSpriteBE.pivot;
                    pivot.centerFactorX = cast(centerFactorX, Float);
                    pivot.centerFactorY = cast(centerFactorY, Float);
                    pivot.usingFactor = true;
                    pivot.isUndefined = false;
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
        var tingle: Float = (fromEntity ? 0.02 + Math.random() * 0.02 : 0.001 + Math.random() * 0.002);
        this.tingle = tingle;
        this.tingle *= 1.0 / this.weightMult;
        this.tingle *= Math.min(1.0, 1.0 / (this.distToCeil / 240.0));
        this.dAng += this.tingle * dir;
        this.frictAng = 0.9 + Math.random() * 0.07999999999999996;
        this.frictWeight = 0.01 + Math.random() * 0.01;
        var dChain: Float = (fromEntity ? 8.0 + Math.random() * 4.0 : 2.0 + Math.random() * 2.0);
        this.dChain = dChain;
        this.dChain *= super.get_tmod();
        this.frictChain = this.frictAng;
        this.isTingling = true;
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var gameHero: en.Hero = this._level.game.hero;
        var value: Float;
        if (gameHero == null) {
            value = 99999.0;
        } else {
            var value2: Float = this.cx + this.xr - (gameHero.cx + gameHero.xr);
            var value3: Float = this.cy + this.yr - 0.020833333333333332 * this.hei - (gameHero.cy + gameHero.yr - 0.020833333333333332 * gameHero.hei);
            value = value2 * value2 + value3 * value3;
        }
        if (value < 2.25 && !this.cd._hasSetF(830472192, 0.75 * this.cd.baseFps, false)) {
            var gameHero2: en.Hero = this._level.game.hero;
            var dir: Int = (gameHero2 == null ? this.dir : ((gameHero2.cx + gameHero2.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
            this.initTingle(dir, true);
        }
        if (!this.isTingling) {
            for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 1428) : Array<en.Bullet>)) {
                var value4: Float;
                if (e == null) {
                    value4 = 99999.0;
                } else {
                    var value5: Float;
                    value5 = this.cx + this.xr - (e.cx + e.xr);
                    var value6: Float;
                    value6 = this.cy + this.yr - 0.020833333333333332 * this.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                    value4 = value5 * value5 + value6 * value6;
                }
                if (value4 < 2.25 && !this.cd._hasSetF(830472192, 0.75 * this.cd.baseFps, false)) {
                    var dir2: Int = (e == null ? this.dir : ((e.cx + e.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
                    this.initTingle(dir2, true);
                    break;
                }
            }
        }
        if (!this.isTingling && Std.random(10000) == 0) {
            var n2: Int = Std.random(2) * 2 - 1;
            this.initTingle(n2, false);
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
            var n1_2: Float;
            n1_2 = Math.abs(n1);
            n1 = (n1_2 * 2.0 - 1.0) * -1.0;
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
