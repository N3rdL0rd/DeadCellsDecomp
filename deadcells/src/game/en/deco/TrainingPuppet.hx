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
        if (0 < 0 || !slib2.groups.exists("puppet") || (slib2.groups.get("puppet") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "puppet";
        }
        var var17: ((Int) -> Int) = (null == null ? Std.random : null);
        var var8: Int = (slib2.groups.get("puppet") : LibGroup).frames.length;
        var8 = var17(var8);
        var var18: Null<Int> = var8;
        if (var18 == null) {
            var18 = 0;
        }
        var dc: HSprite = new HSprite(slib2, "puppet", var18, null);
        if (null != null) {
            null.addChild(dc);
        }
        var dcPivot: SpritePivot = dc.pivot;
        dcPivot.centerFactorX = 0.0;
        dcPivot.centerFactorY = 0.0;
        dcPivot.usingFactor = true;
        dcPivot.isUndefined = false;
        if (null != null) {
            dc.smooth = null;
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
