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
        this._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/inter/chest_open1.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, null, null, null);
    }, 1000);
    }

    public override function postUpdate(): Void {
        var var24: Bool;
        var var50: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        super.postUpdate();
        if (!this._level.game.hero.hasBlueprint(en.inter.MerchantPan.k) && !this._level.game.user.itemMeta.hasUnlockedItem(en.inter.MerchantPan.k) && !this._level.game.user.itemMeta.hasRevealedItem(en.inter.MerchantPan.k)) {
            var cd2: tool.Cooldown = this.cd;
            var var46: Float = 0.1 * this.cd.baseFps;
            if (cd2.fastCheck.exists(146800640)) {
                var24 = true;
            } else {
                var50 = Math.ffloor(var46 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(146800640);
                if (get2 == null || var50 >= get2.frames || !false) {
                    if (var50 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var50;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(146800640, var50);
                            cd2.fastCheck.set(146800640, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var24 = false;
            }
            if (!var24) {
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
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        __ctx.inPos = inPos2 + 1;
        this.hasGiven = input2.get(inPos2) != 0;
    }
}
