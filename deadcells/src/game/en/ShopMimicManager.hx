// This file has been completely decompiled.
package en;

import level.LevelMap;
import level.MerchantType;
import level.Room;
import tool.Cooldown.Weapon;
class ShopMimicManager extends Entity {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.ShopMimicManager);
    public static var __eclids: Array<Int> = [6106, 38538];

    public var hero: en.Hero;
    public var type: MerchantType;
    public var itemToEat: en.inter.ItemDrop;
    public var rewards: Array<tool.InventItem>;
    public var mob: en.mob.ShopMimic;

    public function new(lvl: pr.Level, cx: Int, cy: Int, hero: en.Hero, type: MerchantType) {
        super(lvl, cx, cy);
        this.collisionMode = CollisionMode.None;
        this.hero = hero;
        this.radius = 0.0;
        this.isAlwaysUpdated = true;
        this.type = type;
        this.rewards = ([] : Array<tool.InventItem>);
        this.colLayer = 0;
    }

    public override function init(): Void {
        super.init();
        if (this.hero == null) {
            this.hero = this._level.game.hero;
        }
    }

    public override function initGfx(): Void {
        super.initGfx();
        Assets.lib.get("atlas/ShopMimic.atlas");
        Assets.loadAtlas(DynamicLoadAtlas.FxShopMimic);
    }

    public override function fixedUpdate(): Void {
    }

    public function triggerMimic(): Void {
        var var13: Room;
        var var14: LevelMap;
        var var15: Room;
        var var51: LevelMap;
        var var66: Room;
        var var68: LevelMap;
        var var73: Room;
        var var75: LevelMap;
        var var91: Room;
        var var93: LevelMap;
        var var98: Room;
        var var100: LevelMap;
        var e2Cd: tool.Cooldown;
        var var127: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 65409) : Array<en.inter.ShopBooth>)) {
            if (e._level == null) {
                var13 = null;
            } else {
                if (e._level == null) {
                    var14 = null;
                } else {
                    var14 = e._level.map;
                }
                var13 = var14.getRoomAt(e.cx, e.cy);
            }
            if (this._level == null) {
                var15 = null;
            } else {
                if (this._level == null) {
                    var51 = null;
                } else {
                    var51 = this._level.map;
                }
                var15 = var51.getRoomAt(this.cx, this.cy);
            }
            if (var13 == var15) {
                e.destroy();
            }
        }
        for (e1 in (cast pr.Level.inlineL41(this._level.entitiesByClass, 32699) : Array<en.inter.ShopReroll>)) {
            if (e1._level == null) {
                var66 = null;
            } else {
                if (e1._level == null) {
                    var68 = null;
                } else {
                    var68 = e1._level.map;
                }
                var66 = var68.getRoomAt(e1.cx, e1.cy);
            }
            if (this._level == null) {
                var73 = null;
            } else {
                if (this._level == null) {
                    var75 = null;
                } else {
                    var75 = this._level.map;
                }
                var73 = var75.getRoomAt(this.cx, this.cy);
            }
            if (var66 == var73) {
                e1.destroyWithFx();
            }
        }
        var t: Float = 0.6 + 0.6 / 60.0;
        for (e2 in (cast pr.Level.inlineL41(this._level.entitiesByClass, 43886) : Array<en.inter.Merchant>)) {
            if (e2._level == null) {
                var91 = null;
            } else {
                if (e2._level == null) {
                    var93 = null;
                } else {
                    var93 = e2._level.map;
                }
                var91 = var93.getRoomAt(e2.cx, e2.cy);
            }
            if (this._level == null) {
                var98 = null;
            } else {
                if (this._level == null) {
                    var100 = null;
                } else {
                    var100 = this._level.map;
                }
                var98 = var100.getRoomAt(this.cx, this.cy);
            }
            if (var91 == var98) {
                this._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_shopmimic_transform.wav", hxd.res.Sound) : hxd.res.Sound), (e2.cx + e2.xr) * 24.0, (e2.cy + e2.yr) * 24.0 - e2.hei * 0.5, null, null, null);
                e2Cd = e2.cd;
                var127 = Math.ffloor(99999.0 * e2.cd.baseFps * 1000.0) / 1000.0;
                get2 = e2Cd.fastCheck.get(616562688);
                if (get2 == null || var127 >= get2.frames || !false) {
                    if (var127 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            e2Cd.cdList.remove(get2);
                            get2.frames = 0.0;
                            e2Cd.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var127;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(616562688, var127);
                            e2Cd.fastCheck.set(616562688, cdInst);
                            e2Cd.cdList.push(cdInst);
                        }
                    }
                }
                this._level.fx.attackAnnounceFree(e2.cx * 24, e2.cy * 24, null);
                this._level.fx.dispShockWave(e2.cx * 24, e2.cy * 24, 36.0, cast 1, 0.15);
                this.delayer.addS(null, () -> {
        this.initMob(e2.cx, e2.cy);
        e2.destroy();
        return;
    }, t);
            }
        }
    }

    public function initMob(cx: Int, cy: Int): Void {
        var var11: User;
        var var44: User;
        var dmgTier: Int = this._level.map.mobDmgTier;
        var lifeTier: Int = this._level.map.mobLifeTier;
        var mapId: String = this._level.map.id;
        if (this._level == null) {
            var11 = null;
        } else {
            var11 = this._level.game.user;
        }
        var extraDmg: Null<Int> = Cdb.getExtraMobTierValue(mapId, var11.br_getDifficulty());
        var mapId2: String = this._level.map.id;
        if (this._level == null) {
            var44 = null;
        } else {
            var44 = this._level.game.user;
        }
        var extraLife: Null<Int> = Cdb.getExtraMobTierValue(mapId2, var44.br_getDifficulty(), true);
        var var16: Float = cast(extraDmg, Int);
        dmgTier += Std.int((var16 > 0.0 ? var16 + 0.5 : (var16 < 0.0 ? var16 - 0.5 : 0.0)));
        var var55: Float = cast(extraLife, Int);
        lifeTier += Std.int((var55 > 0.0 ? var55 + 0.5 : (var55 < 0.0 ? var55 - 0.5 : 0.0)));
        var shopMimic: en.mob.ShopMimic = new en.mob.ShopMimic(this._level, cx, cy, dmgTier, lifeTier, this.type, this.getBonusAttackType(this.rewards[0]), this.itemToEat);
        shopMimic.init();
        this.mob = shopMimic;
        for (i in this.rewards) {
            this.mob.addToLoot(LootType.InvItem(i));
        }
    }

    public function setItemReward(item: tool.InventItem, count: Int = 1): Void {
        item.setItemLevel(item.getRawItemLevel() + 2);
        if (item.get_pairedItem() != null) {
            item.get_pairedItem().setItemLevel(item.get_pairedItem().getRawItemLevel() + 2);
        }
        this.getBonusAttackType(item);
        var i: Int = 0;
        while (i < count) {
            i++;
            this.rewards.push(item);
        }
    }

    public function getBonusAttackType(item: tool.InventItem): en.mob.BonusAttackType {
        var var7: String = "";
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
        var itemKind: tool.InventItemKind = item.kind;
        switch (itemKind) {
            case Weapon(enumParam30):
                var7 = enumParam30;
            case Active(enumParam31):
                var7 = enumParam31;
            case Talisman(enumParam32):
                var7 = enumParam32;
            case BagItem(enumParam33):
                var7 = enumParam33;
            case __D_Passive:
                var7 = null;
            case Consumable(enumParam34):
                var7 = enumParam34;
            case PreciousLoot(enumParam35):
                var7 = enumParam35;
            case Meta(enumParam36):
                var7 = enumParam36;
            case Perk(enumParam37):
                var7 = enumParam37;
            case Skin(enumParam38):
                var7 = enumParam38;
            case Head(enumParam39):
                var7 = enumParam39;
            case Aspect(enumParam40):
                var7 = enumParam40;
            case BossRushStatueUnlock(enumParam41):
                var7 = enumParam41;
        }
        var category: Int = (cast dataItem.byId.get(var7) : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; }).group;
        switch (category) {
            case 0, 1, 3:
            case 4:
                return en.mob.BonusAttackType.Melee;
            case 5:
                return en.mob.BonusAttackType.Ranged;
            case 6:
                return en.mob.BonusAttackType.Shield;
            case 10:
                return en.mob.BonusAttackType.Food;
            default:
                return en.mob.BonusAttackType.Melee;
        }
        return en.mob.BonusAttackType.Power;
    }

    public override function disposeGfx(): Void {
        super.disposeGfx();
        Assets.disposeAtlas(DynamicLoadAtlas.FxShopMimic);
    }

    public override function getCLID(): Int {
        return en.ShopMimicManager.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        var out3: haxe.io.BytesBuffer;
        var b3: hl.Bytes;
        var pos3: Int;
        var out4: haxe.io.BytesBuffer;
        var b4: hl.Bytes;
        var pos4: Int;
        var out5: haxe.io.BytesBuffer;
        super.serialize(__ctx);
        __ctx.addKnownRef(this.hero);
        hxbit.enumSer.Macros.Level_MerchantType.doSerialize(__ctx, this.type);
        __ctx.addKnownRef(this.itemToEat);
        var rewards2: Array<tool.InventItem> = cast this.rewards;
        if (rewards2 == null) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = 0;
        } else {
            var var25: Int = rewards2.length + 1;
            if (var25 >= 0 && var25 < 128) {
                out3 = __ctx.out;
                if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                    (@:privateAccess out3.__expand(0));
                }
                b3 = (@:privateAccess out3.b);
                pos3 = (@:privateAccess out3.pos);
                @:privateAccess out3.pos = pos3 + 1;
                b3[pos3] = var25;
            } else {
                out4 = __ctx.out;
                if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
                    (@:privateAccess out4.__expand(0));
                }
                b4 = (@:privateAccess out4.b);
                pos4 = (@:privateAccess out4.pos);
                @:privateAccess out4.pos = pos4 + 1;
                b4[pos4] = 128;
                out5 = __ctx.out;
                if ((@:privateAccess out5.size) < (@:privateAccess out5.pos) + 4) {
                    (@:privateAccess out5.__expand(0));
                }
                (@:privateAccess out5.b).setI32((@:privateAccess out5.pos), var25);
                @:privateAccess out5.pos += 4;
            }
            for (var14 in rewards2) {
                __ctx.addKnownRef(var14);
            }
        }
        __ctx.addKnownRef(this.mob);
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("hero");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("en.Hero"));
        schema.fieldsNames.push("type");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PEnum("level.MerchantType"));
        schema.fieldsNames.push("itemToEat");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("en.inter.ItemDrop"));
        schema.fieldsNames.push("rewards");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PSerializable("tool.InventItem") : Dynamic)));
        schema.fieldsNames.push("mob");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("en.mob.ShopMimic"));
        schema.isFinal = hxbit.Serializer.isClassFinal(en.ShopMimicManager.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        var var16: Array<tool.InventItem>;
        var e0: tool.InventItem;
        super.unserialize(__ctx);
        this.hero = (cast __ctx.getRef(en.Hero, en.Hero.__clid) : en.Hero);
        var __e: MerchantType = hxbit.enumSer.Macros.Level_MerchantType.doUnserialize(__ctx);
        this.type = __e;
        this.itemToEat = (cast __ctx.getRef(en.inter.ItemDrop, en.inter.ItemDrop.__clid) : en.inter.ItemDrop);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var13: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var32: Int = input2.get(inPos2);
        if (var32 == 128) {
            var32 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var32 == 0) {
            var16 = null;
        } else {
            var16 = ([] : Array<tool.InventItem>);
            var var43: Int = var32 - 1;
            for (var19 in 0...var43) {
                e0 = (cast __ctx.getRef(tool.InventItem, tool.InventItem.__clid) : tool.InventItem);
                var16[var19] = e0;
            }
        }
        this.rewards = var16;
        this.mob = (cast __ctx.getRef(en.mob.ShopMimic, en.mob.ShopMimic.__clid) : en.mob.ShopMimic);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.ShopMimicManager.__eclids;
    }
}
