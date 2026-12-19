// This file has been completely decompiled.
package en.inter;
class MerchantPan extends en.Interactive {
    public static var k: String = "Pan";
    public static var __eclids: Array<Int> = [38126, 47977, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.MerchantPan);

    public var hasGiven: Bool;

    public function new(lvl: pr.Level, x: Int, y: Int) {
        this.hasGiven = false;
        super(lvl, x, y);
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "firePan", null, null, null, null, null, null);
    }

    public override function canBeActivated(by: en.Hero): Bool {
        if (!this._level.game.hero.hasBlueprint(en.inter.MerchantPan.k) && !this._level.game.user.itemMeta.hasUnlockedItem(en.inter.MerchantPan.k) && !this._level.game.user.itemMeta.hasRevealedItem(en.inter.MerchantPan.k)) {
            return super.canBeActivated(by);
        }
        return false;
    }

    public function dropPan(): Void {
        if (this.hasGiven) {
            return;
        }
        this.hasGiven = true;
        haxe.Timer.delay(function() {
        var i: tool.InventItem = tool.InventItem.fromItem(en.inter.MerchantPan.k, null).clone(false, null);
        this._level.game.user.itemMeta.unlockItem(en.inter.MerchantPan.k);
        (new en.inter.ItemDrop(this._level, this.cx, this.cy, i, false, false)).init();
        this._level.lAudio.playEventAt((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/inter/chest_open1.wav", hxd.res.Sound); }) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, null, null, null);
    }, 1000);
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (!this._level.game.hero.hasBlueprint(en.inter.MerchantPan.k) && !this._level.game.user.itemMeta.hasUnlockedItem(en.inter.MerchantPan.k) && !this._level.game.user.itemMeta.hasRevealedItem(en.inter.MerchantPan.k)) {
            if (!this.cd._hasSetF(146800640, 0.1 * this.cd.baseFps, false)) {
                this._level.fx.blueprintShine((this.cx + this.xr) * 24.0 - Math.round(3.5999999999999996), (this.cy + this.yr) * 24.0 - this.hei * 0.5, 16740352);
            }
        } else {
            super.initSprite(Assets.gameElements, "fireNoPan", null, null, null, null, null, null);
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.MerchantPan.__eclids;
    }

    public override function getCLID(): Int {
        return en.inter.MerchantPan.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var var3: Int = (this.hasGiven ? 1 : 0);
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
        schema.fieldsNames.push("hasGiven");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.inter.MerchantPan.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.hasGiven = false;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        this.hasGiven = __ctx.input.get(__ctx.inPos++) != 0;
    }
}
