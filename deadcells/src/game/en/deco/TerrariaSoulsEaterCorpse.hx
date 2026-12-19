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
        this.swordOut = __ctx.input.get(__ctx.inPos++) != 0;
    }
}
