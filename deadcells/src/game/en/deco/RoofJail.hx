// This file has been completely decompiled.
package en.deco;

import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.HSpriteBE;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import shader.NormalMap;
class RoofJail extends en.deco.Pendulum {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.deco.RoofJail);
    public static var __eclids: Array<Int> = [9654, 23585, 56110, 38538];

    public function new(lvl: pr.Level, posX: Float, posY: Float) {
        super(lvl, "cageChain", posX, posY);
        this.depth = Const.DP_ROOM_BACK_DECO;
        this.forcedCeilY = posY - 72.0;
    }

    public override function initGfx(): Void {
        this.sbChain = this._level.sbPendulum_ChainBack;
        super.initGfx();
        var slib2: SpriteLib = this._level.slib;
        var rtChooser:Int->Int = null;
        var rtParent:Null<h2d.Object<Dynamic>> = null;
        var rtFirst = 0;
        if (rtFirst < 0 || !slib2.groups.exists("jail") || (slib2.groups.get("jail") : LibGroup).frames.length <= rtFirst) {
            throw "Unknown group " + "jail";
        }
        var var17: ((Int) -> Int) = (rtChooser == null ? Std.random : rtChooser);
        var var18: Null<Int> = var17((slib2.groups.get("jail") : LibGroup).frames.length);
        var rtSmooth:Null<Bool> = null;
        if (var18 == null) {
            var18 = 0;
        }
        var dc: HSprite = new HSprite(slib2, "jail", var18);
        if (rtParent != null) {
            rtParent.addChild(dc);
        }
        var dcPivot: SpritePivot = dc.pivot;
        dcPivot.centerFactorX = 0.0;
        dcPivot.centerFactorY = 0.0;
        dcPivot.usingFactor = true;
        dcPivot.isUndefined = false;
        if (rtSmooth != null) {
            dc.smooth = rtSmooth;
        }
        var dcPivot2: SpritePivot = dc.pivot;
        dcPivot2.centerFactorX = 0.5;
        dcPivot2.centerFactorY = 0.5;
        dcPivot2.usingFactor = true;
        dcPivot2.isUndefined = false;
        this.cont.addChild(dc);
        this.nrmShader = new NormalMap(this._level.norm);
        (cast dc.addShader(this.nrmShader) : NormalMap);
        dc.blendMode = h2d.BlendMode.None;
        this._level.lDisp.applyLayerConf(dc, "MainBackProps");
    }

    public override function initTingle(dir: Int, fromHero: Bool): Void {
        super.initTingle(dir, fromHero);
    }

    public override function initChain(offset: Int = 0): Void {
        super.initChain(34);
        for (c in this.chains) {
            c.visible = false;
        }
        this.chains = ([] : Array<HSpriteBE>);
    }

    public override function postUpdate(): Void {
        var gameHero: en.Hero = this._level.game.hero;
        var var5: Float;
        if (gameHero == null) {
            var5 = 99999.0;
        } else {
            var var24: Float;
            if (gameHero == null) {
                var24 = 99999.0;
            } else {
                var var30: Float;
                var30 = this.cx + this.xr - (gameHero.cx + gameHero.xr);
                var var43: Float;
                var43 = this.cy + this.yr - 0.020833333333333332 * this.hei - (gameHero.cy + gameHero.yr - 0.020833333333333332 * gameHero.hei);
                var24 = var30 * var30 + var43 * var43;
            }
            var5 = Math.sqrt(var24);
        }
        if (var5 < 2.5 && !this.cd._hasSetF(830472192, 0.75 * this.cd.baseFps, false)) {
            var gameHero2: en.Hero = this._level.game.hero;
            var var78: Int = (gameHero2 == null ? this.dir : ((gameHero2.cx + gameHero2.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
            this.initTingle(var78, true);
        }
        super.postUpdate();
    }

    public override function getCLID(): Int {
        return en.deco.RoofJail.__clid;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.deco.RoofJail.__eclids;
    }
}
