// This file has been completely decompiled.
package en.dookuInteractions;

import level.LevelMap;
import level.Room;
import libs.data.GetText;

class DookuInteractionKillMerchant extends en.dookuInteractions.DookuInteraction {
    public var merchants: Array<en.inter.Merchant>;
    public var curMerchant: en.inter.Merchant;
    public var lootGen: level.LootGen;

    public function new(parent: en.dookuInteractions.DookuInteractionsManager) {
        super(parent);
        this.type = "KillMerchant";
        this.ID = 5;
        this.lootGen = new level.LootGen(this.parent._level.game.user, [parent._level.map], parent._level.map.seed, this.parent._level.game.data.tierDistribution, parent.hero, false, true);
        this.lootGen.initAllGems();
    }

    public override function initTexts(): Void {
        var nativeArray: hl.NativeArray<String> = new hl.NativeArray<String>(5);
        var langT: GetText = Lang.t;
        nativeArray[0] = langT.get("DLCP_DOOKU_INTERACTION_KILLMERCHANT_01",null);
        var langT2: GetText = Lang.t;
        nativeArray[1] = langT2.get("DLCP_DOOKU_INTERACTION_KILLMERCHANT_02",null);
        var langT3: GetText = Lang.t;
        nativeArray[2] = langT3.get("DLCP_DOOKU_INTERACTION_KILLMERCHANT_03",null);
        var langT4: GetText = Lang.t;
        nativeArray[3] = langT4.get("DLCP_DOOKU_INTERACTION_KILLMERCHANT_04",null);
        var langT5: GetText = Lang.t;
        nativeArray[4] = langT5.get("DLCP_DOOKU_INTERACTION_KILLMERCHANT_05",null);
        this.textsToSay = cast hl.types.ArrayObj.alloc(nativeArray);
    }

    public override function canTrigger(): Bool {
        var canTrigger: Bool = super.canTrigger();
        if (canTrigger) {
            if (this.merchants == null) {
                this.merchants = (cast this.parent._level.entitiesByClass.get(43886));
            }
            var merchantOnScreen: Bool = false;
            for (merchant in this.merchants) {
                var flag: Bool;
                if (merchant.isOnScreen) {
                    var parentHero: en.Hero;
                    parentHero = this.parent.hero;
                    var dist: Float;
                    if (parentHero == null) {
                        dist = 99999.0;
                    } else {
                        var distSq: Float;
                        if (parentHero == null) {
                            distSq = 99999.0;
                        } else {
                            var dx: Float;
                            dx = merchant.cx + merchant.xr - (parentHero.cx + parentHero.xr);
                            var merchantCenterY: Float;
                            merchantCenterY = merchant.cy + merchant.yr - 0.020833333333333332 * merchant.hei - (parentHero.cy + parentHero.yr - 0.020833333333333332 * parentHero.hei);
                            distSq = dx * dx + merchantCenterY * merchantCenterY;
                        }
                        dist = Math.sqrt(distSq);
                    }
                    flag = dist < cast((cast Data.dookuInteraction.byId.get(this.type) : Rows.DookuInteractionRow).props.radius, Float);
                } else {
                    flag = false;
                }
                if (flag) {
                    this.curMerchant = merchant;
                    merchantOnScreen = true;
                    break;
                }
            }
            if (!merchantOnScreen) {
                canTrigger = false;
            }
        }
        return canTrigger;
    }

    public override function onStartup(): Void {
        if (this.curMerchant == null) {
            super.disable();
            return;
        }
    }

    public override function dynOnExecute(): Void {
        if (this.curMerchant == null) {
            super.disable();
            return;
        }
        this.dropGem();
        this.destroyShop();
    }

    public function dropGem(): Void {
        var cx: Int = this.curMerchant.cx;
        var cy: Int = this.curMerchant.cy;
        var gemPack: { var gems: Array<tool.InventItem>; var realVal: Int; } = this.lootGen.createGemPack(cast((cast Data.dookuInteraction.byId.get(this.type) : Rows.DookuInteractionRow).props.power, Int), cast((cast Data.dookuInteraction.byId.get(this.type) : Rows.DookuInteractionRow).props.count, Int));
        for (gem in gemPack.gems) {
            this.lootGen.finalizeItem(gem, null, (null : level.Room), null);
            var e: en.inter.ItemDrop;
            e = new en.inter.ItemDrop(this.parent._level, cx, cy, gem, true, false);
            e.init();
            e.onDropAsLoot();
            var dataDookuInteraction: cdb.Types.IndexId<Dynamic, Dynamic>;
            dataDookuInteraction = Data.dookuInteraction;
            var byId2: haxe.ds.StringMap<Dynamic>;
            byId2 = dataDookuInteraction.byId;
            var dookuInteraction: Rows.DookuInteractionRow;
            dookuInteraction = dataDookuInteraction.byId.get(this.type);
            var props2: Rows.DookuInteractionRowProps;
            props2 = dookuInteraction.props;
            var negBumpX: Float;
            negBumpX = -cast(dookuInteraction.props.bumpX, Float);
            var dataDookuInteraction2: cdb.Types.IndexId<Dynamic, Dynamic>;
            dataDookuInteraction2 = Data.dookuInteraction;
            var byId3: haxe.ds.StringMap<Dynamic>;
            byId3 = dataDookuInteraction2.byId;
            var dookuInteraction2: Rows.DookuInteractionRow;
            dookuInteraction2 = dataDookuInteraction2.byId.get(this.type);
            var props3: Rows.DookuInteractionRowProps;
            props3 = dookuInteraction2.props;
            var propsBumpX: Float;
            propsBumpX = cast(dookuInteraction2.props.bumpX, Float);
            var value2: Float;
            value2 = negBumpX + Math.random() * (propsBumpX - negBumpX);
            var dataDookuInteraction3: cdb.Types.IndexId<Dynamic, Dynamic>;
            dataDookuInteraction3 = Data.dookuInteraction;
            var byId4: haxe.ds.StringMap<Dynamic>;
            byId4 = dataDookuInteraction3.byId;
            var dookuInteraction3: Rows.DookuInteractionRow;
            dookuInteraction3 = dataDookuInteraction3.byId.get(this.type);
            var props4: Rows.DookuInteractionRowProps;
            props4 = dookuInteraction3.props;
            e.bump(value2, cast(dookuInteraction3.props.bumpY, Float), null);
        }
    }

    public function destroyShop(): Void {
        for (shopBooth in (cast this.parent._level.entitiesByClass.get(65409) : Array<en.inter.ShopBooth>)) {
            var roomAt: Room;
            if (shopBooth._level == null) {
                roomAt = null;
            } else {
                var levelMap: LevelMap = (shopBooth._level == null ? null : shopBooth._level.map);
                roomAt = levelMap.getRoomAt(shopBooth.cx, shopBooth.cy);
            }
            var curMerchant2: en.inter.Merchant;
            curMerchant2 = this.curMerchant;
            var roomAt2: Room;
            if (curMerchant2._level == null) {
                roomAt2 = null;
            } else {
                var levelMap2: LevelMap = (curMerchant2._level == null ? null : curMerchant2._level.map);
                roomAt2 = levelMap2.getRoomAt(curMerchant2.cx, curMerchant2.cy);
            }
            if (roomAt == roomAt2) {
                shopBooth.kill();
                this.parent._level.fx.shockwave((shopBooth.cx + shopBooth.xr) * 24.0, (shopBooth.cy + shopBooth.yr) * 24.0 - shopBooth.hei * 0.5, 24.0);
            }
        }
        for (shopReroll in (cast this.parent._level.entitiesByClass.get(32699) : Array<en.inter.ShopReroll>)) {
            var roomAt3: Room;
            if (shopReroll._level == null) {
                roomAt3 = null;
            } else {
                var levelMap3: LevelMap = (shopReroll._level == null ? null : shopReroll._level.map);
                roomAt3 = levelMap3.getRoomAt(shopReroll.cx, shopReroll.cy);
            }
            var curMerchant3: en.inter.Merchant;
            curMerchant3 = this.curMerchant;
            var roomAt4: Room;
            if (curMerchant3._level == null) {
                roomAt4 = null;
            } else {
                var levelMap4: LevelMap = (curMerchant3._level == null ? null : curMerchant3._level.map);
                roomAt4 = levelMap4.getRoomAt(curMerchant3.cx, curMerchant3.cy);
            }
            if (roomAt3 == roomAt4) {
                shopReroll.kill();
                this.parent._level.fx.shockwave((shopReroll.cx + shopReroll.xr) * 24.0, (shopReroll.cy + shopReroll.yr) * 24.0 - shopReroll.hei * 0.5, 24.0);
            }
        }
        for (shopCategory in (cast this.parent._level.entitiesByClass.get(26073) : Array<en.inter.ShopCategory>)) {
            var roomAt5: Room;
            if (shopCategory._level == null) {
                roomAt5 = null;
            } else {
                var levelMap5: LevelMap = (shopCategory._level == null ? null : shopCategory._level.map);
                roomAt5 = levelMap5.getRoomAt(shopCategory.cx, shopCategory.cy);
            }
            var curMerchant4: en.inter.Merchant;
            curMerchant4 = this.curMerchant;
            var roomAt6: Room;
            if (curMerchant4._level == null) {
                roomAt6 = null;
            } else {
                var levelMap6: LevelMap = (curMerchant4._level == null ? null : curMerchant4._level.map);
                roomAt6 = levelMap6.getRoomAt(curMerchant4.cx, curMerchant4.cy);
            }
            if (roomAt5 == roomAt6) {
                shopCategory.kill();
                this.parent._level.fx.shockwave((shopCategory.cx + shopCategory.xr) * 24.0, (shopCategory.cy + shopCategory.yr) * 24.0 - shopCategory.hei * 0.5, 24.0);
            }
        }
        for (shopCategory in (cast this.parent._level.entitiesByClass.get(56343) : Array<en.inter.OldShopCategory>)) {
            var roomAt7: Room;
            if (shopCategory._level == null) {
                roomAt7 = null;
            } else {
                var levelMap7: LevelMap = (shopCategory._level == null ? null : shopCategory._level.map);
                roomAt7 = levelMap7.getRoomAt(shopCategory.cx, shopCategory.cy);
            }
            var curMerchant5: en.inter.Merchant;
            curMerchant5 = this.curMerchant;
            var roomAt8: Room;
            if (curMerchant5._level == null) {
                roomAt8 = null;
            } else {
                var levelMap8: LevelMap = (curMerchant5._level == null ? null : curMerchant5._level.map);
                roomAt8 = levelMap8.getRoomAt(curMerchant5.cx, curMerchant5.cy);
            }
            if (roomAt7 == roomAt8) {
                shopCategory.kill();
                this.parent._level.fx.shockwave((shopCategory.cx + shopCategory.xr) * 24.0, (shopCategory.cy + shopCategory.yr) * 24.0 - shopCategory.hei * 0.5, 24.0);
            }
        }
        this.curMerchant.kill();
        this.parent._level.fx.heavyMobDeath(this.curMerchant, 9708303);
    }

    public override function getDookuPos(): h2d.col.IPoint {
        if (this.curMerchant == null) {
            return super.getDookuPos();
        }
        return super.getPlatformPointNextToTarget(this.curMerchant);
    }

    public override function getDookuDir(): Int {
        if (this.curMerchant == null) {
            return super.getDookuDir();
        }
        var parent: en.dookuInteractions.DookuInteractionsManager = this.parent;
        var curMerchant: en.inter.Merchant = this.curMerchant;
        if (curMerchant == null) {
            return parent.dir;
        }
        var dookuX = (parent.cx + parent.xr) * 24.0;
        return (curMerchant.cx + curMerchant.xr) * 24.0 < dookuX ? -1 : 1;
    }
}
