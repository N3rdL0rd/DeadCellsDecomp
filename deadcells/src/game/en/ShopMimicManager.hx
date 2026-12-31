// This file has been completely decompiled.
package en;

import level.LevelMap;
import level.MerchantType;
import level.Room;
import tool.Cooldown.Weapon;

class ShopMimicManager extends Entity {
    @:generated public static var __eclids: Array<Int> = [6106, 38538];

    @:s public var hero: en.Hero;
    @:s public var type: MerchantType;
    @:s public var itemToEat: en.inter.ItemDrop;
    @:s public var rewards: Array<tool.InventItem>;
    @:s public var mob: en.mob.ShopMimic;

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
        for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 65409) : Array<en.inter.ShopBooth>)) {
            var var13: Room;
            if (e._level == null) {
                var13 = null;
            } else {
                var var14: LevelMap = (e._level == null ? null : e._level.map);
                var13 = var14.getRoomAt(e.cx, e.cy);
            }
            var var15: Room;
            if (this._level == null) {
                var15 = null;
            } else {
                var var51: LevelMap = (this._level == null ? null : this._level.map);
                var15 = var51.getRoomAt(this.cx, this.cy);
            }
            if (var13 == var15) {
                e.destroy();
            }
        }
        for (e1 in (cast pr.Level.inlineL41(this._level.entitiesByClass, 32699) : Array<en.inter.ShopReroll>)) {
            var var66: Room;
            if (e1._level == null) {
                var66 = null;
            } else {
                var var68: LevelMap = (e1._level == null ? null : e1._level.map);
                var66 = var68.getRoomAt(e1.cx, e1.cy);
            }
            var var73: Room;
            if (this._level == null) {
                var73 = null;
            } else {
                var var75: LevelMap = (this._level == null ? null : this._level.map);
                var73 = var75.getRoomAt(this.cx, this.cy);
            }
            if (var66 == var73) {
                e1.destroyWithFx();
            }
        }
        var t: Float = 0.6 + 0.6 / 60.0;
        for (e2 in (cast pr.Level.inlineL41(this._level.entitiesByClass, 43886) : Array<en.inter.Merchant>)) {
            var var91: Room;
            if (e2._level == null) {
                var91 = null;
            } else {
                var var93: LevelMap = (e2._level == null ? null : e2._level.map);
                var91 = var93.getRoomAt(e2.cx, e2.cy);
            }
            var var98: Room;
            if (this._level == null) {
                var98 = null;
            } else {
                var var100: LevelMap = (this._level == null ? null : this._level.map);
                var98 = var100.getRoomAt(this.cx, this.cy);
            }
            if (var91 == var98) {
                var audioRecv = this._level.lAudio;
                var loader: hxd.res.Loader = hxd.Res.get_loader();
                audioRecv.playEventAt((cast loader.loadCache("sfx/enm/enm_shopmimic_transform.wav", hxd.res.Sound) : hxd.res.Sound), (e2.cx + e2.xr) * 24.0, (e2.cy + e2.yr) * 24.0 - e2.hei * 0.5, null, null, null);
                var e2Cd: tool.Cooldown;
                e2Cd = e2.cd;
                e2Cd._setF(616562688, 99999.0 * e2.cd.baseFps, false);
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
        var dmgTier: Int = this._level.map.mobDmgTier;
        var lifeTier: Int = this._level.map.mobLifeTier;
        var mapId: String = this._level.map.id;
        var var11: User = (this._level == null ? null : this._level.game.user);
        var extraDmg: Null<Int> = Cdb.getExtraMobTierValue(mapId, var11.br_getDifficulty());
        var mapId2: String = this._level.map.id;
        var var44: User = (this._level == null ? null : this._level.game.user);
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
        var var7: String;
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
        var category: Int = (cast dataItem.byId.get(var7) : Rows.ItemRow2).group;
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

    public override function getEntityCLIDS(): Array<Int> {
        return en.ShopMimicManager.__eclids;
    }
}
