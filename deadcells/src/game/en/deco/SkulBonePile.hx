// This file has been completely decompiled.
package en.deco;

import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;

class SkulBonePile extends en.Deco {
    public static var __eclids: Array<Int> = [54953, 56110, 38538];

    @:s public var crumbled: Bool;

    public function new(lvl: pr.Level, x: Int, y: Int) {
        super(lvl, x, y);
    }

    public override function initGfx(): Void {
        super.initGfx();
        if (!this.crumbled) {
            super.initSprite(Assets.tryGetAtlas(DynamicLoadAtlas.Friends), "update26_loreroomSkul_A", 0.5, 1.0, Const.DP_ROOM_BACK, null, null, null);
        } else {
            super.initSprite(Assets.tryGetAtlas(DynamicLoadAtlas.Friends), "update26_loreroomSkul_B", 0.5, 1.0, Const.DP_ROOM_BACK, null, null, null);
        }
        this._level.lDisp.applyLayerConf(this.spr, "MainBackProps", 0.5);
        var cfg: { @:optional var gradientName: String; @:optional var gradientScale: Null<Float>; @:optional var layer: String; @:optional var lightDepth: Null<Float>; var lightType: Int; } = this._level.lDisp.getLayerConf("MainBackProps");
        if (cfg != null && cfg.lightType != 0) {
            var friendAtlas: SpriteLib = Assets.tryGetAtlas(DynamicLoadAtlas.Friends);
            if (friendAtlas != null) {
                var normalMapTexture: h3d.mat.Texture;
                normalMapTexture = friendAtlas.getNormalMapFromSprite(this.spr);
                if (normalMapTexture != null) {
                    this.spr.addOrUpdateNormalMapTexture(normalMapTexture);
                }
            }
        }
    }

    public function crumble(): Void {
        this.crumbled = true;
        var spr2: HSprite = this.spr;
                spr2.set(null, "update26_loreroomSkul_B");
    }

    public override function shouldSave(): Bool {
        return true;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.deco.SkulBonePile.__eclids;
    }
}
