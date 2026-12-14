// This file has been completely decompiled.
package en.deco;

import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;

class TerrariaSoulsEaterCorpse extends en.Deco {
    public static var __eclids: Array<Int> = [31092, 56110, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.deco.TerrariaSoulsEaterCorpse);

    public var swordOut: Bool;
    public var friendAtlas: SpriteLib;

    public function new(lvl: pr.Level, x: Int, y: Int) {
        this.swordOut = false;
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
        var pivot2: SpritePivot;
        var var17: LibGroup;
        var var55: LibGroup;
        var var22: FrameData;
        var spr2: HSprite = this.spr;
        if (null != null) {
            if (null.pages == null || null.pages.length == 0) {
                throw "sprite sheet has no backing texture, please generate one";
            }
            if (spr2.allocated && spr2.lib != null) {
                spr2.lib.removeChild(spr2);
            }
            spr2.lib = null;
            if (spr2.allocated) {
                spr2.lib.addChild(spr2);
            }
            if (spr2.pivot.isUndefined) {
                pivot2 = spr2.pivot;
                pivot2.centerFactorX = spr2.lib.defaultCenterX;
                pivot2.centerFactorY = spr2.lib.defaultCenterY;
                pivot2.usingFactor = true;
                pivot2.isUndefined = false;
            }
        }
        if (spr2.groupName != "terrariaEaterOfSoulsCorpse") {
            spr2.groupName = "terrariaEaterOfSoulsCorpse";
        }
        if (!spr2.destroyed && spr2.lib != null && spr2.groupName != null) {
            var lib3: SpriteLib = spr2.lib;
            var groupName2: String = spr2.groupName;
            if (groupName2 == null) {
                var17 = lib3.currentGroup;
            } else {
                var17 = lib3.groups.get(groupName2);
            }
            spr2.group = var17;
            var lib2: SpriteLib = spr2.lib;
            var groupName3: String = spr2.groupName;
            if (groupName3 == null) {
                var55 = lib2.currentGroup;
            } else {
                var55 = lib2.groups.get(groupName3);
            }
            if (var55 == null) {
                var22 = null;
            } else {
                var22 = var55.frames[0];
            }
            spr2.frameData = var22;
            if (spr2.frameData == null) {
                throw 'Unknown frame: ${spr2.groupName}(${0})';
            }
            if (spr2.rawTile == null) {
                spr2.rawTile = spr2.lib.pages[spr2.frameData.page].clone();
            } else {
                spr2.rawTile.setTexture(spr2.lib.pages[spr2.frameData.page].innerTex);
            }
            if (spr2.lastPage != spr2.frameData.page && spr2.onPageChange != null) {
                spr2.onPageChange();
            }
            spr2.lastPage = spr2.frameData.page;
            spr2.setFrame(0);
        } else {
            spr2.setEmptyTexture();
        }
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

    public override function getCLID(): Int {
        return en.deco.TerrariaSoulsEaterCorpse.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var var3: Int = (this.swordOut ? 1 : 0);
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
            (@:privateAccess out2.__expand(0));
        }
        var b2: hl.Bytes = (@:privateAccess out2.b);
        var pos2: Int = (@:privateAccess out2.pos);
        @:privateAccess out2.pos = pos2 + 1;
        b2[pos2] = var3;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("swordOut");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.deco.TerrariaSoulsEaterCorpse.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.swordOut = false;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        __ctx.inPos = inPos2 + 1;
        this.swordOut = input2.get(inPos2) != 0;
    }
}
