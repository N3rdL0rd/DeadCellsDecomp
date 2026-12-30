// This file has been completely decompiled.
package en.deco;

import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;

class TerrariaSoulsEaterCorpse extends en.Deco {
    public static var __eclids: Array<Int> = [31092, 56110, 38538];
    @:s public var swordOut: Bool = false;
    public var friendAtlas: SpriteLib;

    public function new(lvl: pr.Level, x: Int, y: Int) {
        super(lvl, x, y);
    }

    public override function initGfx(): Void {
        super.initGfx();
        this.friendAtlas = Assets.tryGetAtlas(DynamicLoadAtlas.Friends);
        var sprName: String = "terrariaEaterOfSoulsCorpseSword";
        if (this.swordOut) {
            sprName = "terrariaEaterOfSoulsCorpse";
        }
        super.initSprite(this.friendAtlas, sprName, 0.5, 1.0, Const.DP_ROOM_BACK, null, null, null);
        this.spr.addOrUpdateNormalMapTexture(this.friendAtlas.getNormalMapFromSprite(this.spr));
        this._level.lDisp.applyLayerConf(this.spr, "MainBackProps", 0.5);
    }

    public function removeSword(): Void {
        var spr2: HSprite = this.spr;
                spr2.set(null, "terrariaEaterOfSoulsCorpse");
        this.spr.addOrUpdateNormalMapTexture(this.friendAtlas.getNormalMapFromSprite(this.spr));
        this.swordOut = true;
        this._level.fx.gibExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - 30.0);
    }

    public override function shouldSave(): Bool {
        return true;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.deco.TerrariaSoulsEaterCorpse.__eclids;
    }

}
