// This file has been completely decompiled.
package en.deco;

import libs.heaps.slib.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import shader.NormalMap;

class TrainingPuppet extends en.deco.Pendulum {
    @:generated public static var __eclids: Array<Int> = [6323, 23585, 56110, 38538];

    public function new(lvl: pr.Level, posX: Float, posY: Float) {
        super(lvl, "chainPuppet", posX, posY);
        this.depth = Const.DP_ROOM_BACK_DECO;
        this.forcedCeilY = posY - 24.0;
    }

    public override function initGfx(): Void {
        this.sbChain = this._level.sbPendulum_ChainBack;
        super.initGfx();
        var slib: SpriteLib = this._level.slib;
        var chooser:Int->Int = null;
        var parent:Null<h2d.Object> = null;
        var first = 0;
        if (first < 0 || !slib.groups.exists("puppet") || (slib.groups.get("puppet") : LibGroup).frames.length <= first) {
            throw "Unknown group " + "puppet";
        }
        var chooser2: ((Int) -> Int) = (chooser == null ? Std.random : chooser);
        var dc: HSprite = slib.h_get("puppet", chooser2((slib.groups.get("puppet") : LibGroup).frames.length), parent);
        dc.setCenterRatio(0.5, 0.5);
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

    public override function getEntityCLIDS(): Array<Int> {
        return en.deco.TrainingPuppet.__eclids;
    }
}
