// This file has been completely decompiled.
package en.deco;

import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import shader.NormalMap;

class TrainingPuppet extends en.deco.Pendulum {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.deco.TrainingPuppet);
    public static var __eclids: Array<Int> = [6323, 23585, 56110, 38538];

    public function new(lvl: pr.Level, posX: Float, posY: Float) {
        super(lvl, "chainPuppet", posX, posY);
        this.depth = Const.DP_ROOM_BACK_DECO;
        this.forcedCeilY = posY - 24.0;
    }

    public override function initGfx(): Void {
        this.sbChain = this._level.sbPendulum_ChainBack;
        super.initGfx();
        var slib2: SpriteLib = this._level.slib;
        var rtChooser:Int->Int = null;
        var rtParent:Null<h2d.Object<Dynamic>> = null;
        var rtFirst = 0;
        if (rtFirst < 0 || !slib2.groups.exists("puppet") || (slib2.groups.get("puppet") : LibGroup).frames.length <= rtFirst) {
            throw "Unknown group " + "puppet";
        }
        var var17: ((Int) -> Int) = (rtChooser == null ? Std.random : rtChooser);
        var var18: Null<Int> = var17((slib2.groups.get("puppet") : LibGroup).frames.length);
        var rtSmooth:Null<Bool> = null;
        if (var18 == null) {
            var18 = 0;
        }
        var dc: HSprite = new HSprite(slib2, "puppet", var18);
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
    }

    public override function getCLID(): Int {
        return en.deco.TrainingPuppet.__clid;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.deco.TrainingPuppet.__eclids;
    }
}
