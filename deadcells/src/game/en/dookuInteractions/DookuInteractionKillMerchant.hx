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
        var var2: hl.NativeArray<String> = new hl.NativeArray<String>(5);
        var langT: GetText = Lang.t;
        var2[0] = GetText.inlineL113(langT, "DLCP_DOOKU_INTERACTION_KILLMERCHANT_01", null);
        var langT2: GetText = Lang.t;
        var2[1] = GetText.inlineL113(langT2, "DLCP_DOOKU_INTERACTION_KILLMERCHANT_02", null);
        var langT3: GetText = Lang.t;
        var2[2] = GetText.inlineL113(langT3, "DLCP_DOOKU_INTERACTION_KILLMERCHANT_03", null);
        var langT4: GetText = Lang.t;
        var2[3] = GetText.inlineL113(langT4, "DLCP_DOOKU_INTERACTION_KILLMERCHANT_04", null);
        var langT5: GetText = Lang.t;
        var2[4] = GetText.inlineL113(langT5, "DLCP_DOOKU_INTERACTION_KILLMERCHANT_05", null);
        this.textsToSay = cast hl.types.ArrayObj.alloc(var2);
    }

    public override function canTrigger(): Bool {
        var parentHero: en.Hero;
        var var15: Float;
        var var37: Float;
        var var43: Float;
        var var56: Float;
        var var23: Bool;
        var canTrigger: Bool = super.canTrigger();
        if (canTrigger) {
            if (this.merchants == null) {
                this.merchants = pr.Level.inlineL41(this.parent._level.entitiesByClass, 43886);
            }
            var merchantOnScreen: Bool = false;
            for (merchant in this.merchants) {
                if (merchant.isOnScreen) {
                    parentHero = this.parent.hero;
                    if (parentHero == null) {
                        var15 = 99999.0;
                    } else {
                        if (parentHero == null) {
                            var37 = 99999.0;
                        } else {
                            var43 = merchant.cx + merchant.xr - (parentHero.cx + parentHero.xr);
                            var56 = merchant.cy + merchant.yr - 0.020833333333333332 * merchant.hei - (parentHero.cy + parentHero.yr - 0.020833333333333332 * parentHero.hei);
                            var37 = var43 * var43 + var56 * var56;
                        }
                        var15 = Math.sqrt(var37);
                    }
                    var23 = var15 < cast((cast Data.dookuInteraction.byId.get(this.type) : { var active: Bool; var chance: Float; var comment: String; var execute: { var anim: String; var sfx: String; var time: Float; }; var globalCd: Float; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var ignoreGlobalCd: Bool; var maxDist: Float; var maxUses: Int; var minDist: Float; var props: { @:optional var bumpX: Null<Float>; @:optional var bumpY: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var duration: Null<Float>; @:optional var max: Dynamic; @:optional var min: Dynamic; @:optional var offsetCx: Null<Float>; @:optional var offsetCy: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var radius: Null<Float>; @:optional var speed: Null<Float>; }; var recovery: { var anim: String; var sfx: String; var time: Float; }; var retryCd: Float; var startup: { var anim: String; var sfx: String; var time: Float; }; }).props.radius, Float);
                } else {
                    var23 = false;
                }
                if (var23) {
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
        var e: en.inter.ItemDrop;
        var dataDookuInteraction: cdb.Types.IndexId<Dynamic, Dynamic>;
        var byId2: haxe.ds.StringMap<Dynamic>;
        var get2: { var active: Bool; var chance: Float; var comment: String; var execute: { var anim: String; var sfx: String; var time: Float; }; var globalCd: Float; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var ignoreGlobalCd: Bool; var maxDist: Float; var maxUses: Int; var minDist: Float; var props: { @:optional var bumpX: Null<Float>; @:optional var bumpY: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var duration: Null<Float>; @:optional var max: Dynamic; @:optional var min: Dynamic; @:optional var offsetCx: Null<Float>; @:optional var offsetCy: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var radius: Null<Float>; @:optional var speed: Null<Float>; }; var recovery: { var anim: String; var sfx: String; var time: Float; }; var retryCd: Float; var startup: { var anim: String; var sfx: String; var time: Float; }; };
        var props2: { @:optional var bumpX: Null<Float>; @:optional var bumpY: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var duration: Null<Float>; @:optional var max: Dynamic; @:optional var min: Dynamic; @:optional var offsetCx: Null<Float>; @:optional var offsetCy: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var radius: Null<Float>; @:optional var speed: Null<Float>; };
        var var59: Float;
        var dataDookuInteraction2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var byId3: haxe.ds.StringMap<Dynamic>;
        var get3: { var active: Bool; var chance: Float; var comment: String; var execute: { var anim: String; var sfx: String; var time: Float; }; var globalCd: Float; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var ignoreGlobalCd: Bool; var maxDist: Float; var maxUses: Int; var minDist: Float; var props: { @:optional var bumpX: Null<Float>; @:optional var bumpY: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var duration: Null<Float>; @:optional var max: Dynamic; @:optional var min: Dynamic; @:optional var offsetCx: Null<Float>; @:optional var offsetCy: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var radius: Null<Float>; @:optional var speed: Null<Float>; }; var recovery: { var anim: String; var sfx: String; var time: Float; }; var retryCd: Float; var startup: { var anim: String; var sfx: String; var time: Float; }; };
        var props3: { @:optional var bumpX: Null<Float>; @:optional var bumpY: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var duration: Null<Float>; @:optional var max: Dynamic; @:optional var min: Dynamic; @:optional var offsetCx: Null<Float>; @:optional var offsetCy: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var radius: Null<Float>; @:optional var speed: Null<Float>; };
        var propsBumpX: Float;
        var var33: Float;
        var dataDookuInteraction3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var byId4: haxe.ds.StringMap<Dynamic>;
        var get4: { var active: Bool; var chance: Float; var comment: String; var execute: { var anim: String; var sfx: String; var time: Float; }; var globalCd: Float; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var ignoreGlobalCd: Bool; var maxDist: Float; var maxUses: Int; var minDist: Float; var props: { @:optional var bumpX: Null<Float>; @:optional var bumpY: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var duration: Null<Float>; @:optional var max: Dynamic; @:optional var min: Dynamic; @:optional var offsetCx: Null<Float>; @:optional var offsetCy: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var radius: Null<Float>; @:optional var speed: Null<Float>; }; var recovery: { var anim: String; var sfx: String; var time: Float; }; var retryCd: Float; var startup: { var anim: String; var sfx: String; var time: Float; }; };
        var props4: { @:optional var bumpX: Null<Float>; @:optional var bumpY: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var duration: Null<Float>; @:optional var max: Dynamic; @:optional var min: Dynamic; @:optional var offsetCx: Null<Float>; @:optional var offsetCy: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var radius: Null<Float>; @:optional var speed: Null<Float>; };
        var cx: Int = this.curMerchant.cx;
        var cy: Int = this.curMerchant.cy;
        var gemPack: { var gems: Array<tool.InventItem>; var realVal: Int; } = this.lootGen.createGemPack(cast((cast Data.dookuInteraction.byId.get(this.type) : { var active: Bool; var chance: Float; var comment: String; var execute: { var anim: String; var sfx: String; var time: Float; }; var globalCd: Float; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var ignoreGlobalCd: Bool; var maxDist: Float; var maxUses: Int; var minDist: Float; var props: { @:optional var bumpX: Null<Float>; @:optional var bumpY: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var duration: Null<Float>; @:optional var max: Dynamic; @:optional var min: Dynamic; @:optional var offsetCx: Null<Float>; @:optional var offsetCy: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var radius: Null<Float>; @:optional var speed: Null<Float>; }; var recovery: { var anim: String; var sfx: String; var time: Float; }; var retryCd: Float; var startup: { var anim: String; var sfx: String; var time: Float; }; }).props.power, Int), cast((cast Data.dookuInteraction.byId.get(this.type) : { var active: Bool; var chance: Float; var comment: String; var execute: { var anim: String; var sfx: String; var time: Float; }; var globalCd: Float; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var ignoreGlobalCd: Bool; var maxDist: Float; var maxUses: Int; var minDist: Float; var props: { @:optional var bumpX: Null<Float>; @:optional var bumpY: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var duration: Null<Float>; @:optional var max: Dynamic; @:optional var min: Dynamic; @:optional var offsetCx: Null<Float>; @:optional var offsetCy: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var radius: Null<Float>; @:optional var speed: Null<Float>; }; var recovery: { var anim: String; var sfx: String; var time: Float; }; var retryCd: Float; var startup: { var anim: String; var sfx: String; var time: Float; }; }).props.count, Int));
        for (gem in gemPack.gems) {
            this.lootGen.finalizeItem(gem, null, false, null, null);
            e = new en.inter.ItemDrop(this.parent._level, cx, cy, gem, true, false);
            e.init();
            e.onDropAsLoot();
            dataDookuInteraction = Data.dookuInteraction;
            byId2 = dataDookuInteraction.byId;
            get2 = dataDookuInteraction.byId.get(this.type);
            props2 = get2.props;
            var59 = -cast(get2.props.bumpX, Float);
            dataDookuInteraction2 = Data.dookuInteraction;
            byId3 = dataDookuInteraction2.byId;
            get3 = dataDookuInteraction2.byId.get(this.type);
            props3 = get3.props;
            propsBumpX = cast(get3.props.bumpX, Float);
            var33 = var59 + Math.random() * (propsBumpX - var59);
            dataDookuInteraction3 = Data.dookuInteraction;
            byId4 = dataDookuInteraction3.byId;
            get4 = dataDookuInteraction3.byId.get(this.type);
            props4 = get4.props;
            e.bump(var33, cast(get4.props.bumpY, Float), null);
        }
    }

    public function destroyShop(): Void {
        var var12: Room;
        var var13: LevelMap;
        var curMerchant2: en.inter.Merchant;
        var var15: Room;
        var var33: LevelMap;
        var var64: Room;
        var var66: LevelMap;
        var curMerchant3: en.inter.Merchant;
        var var72: Room;
        var var74: LevelMap;
        var var110: Room;
        var var112: LevelMap;
        var curMerchant4: en.inter.Merchant;
        var var118: Room;
        var var120: LevelMap;
        var var156: Room;
        var var158: LevelMap;
        var curMerchant5: en.inter.Merchant;
        var var164: Room;
        var var166: LevelMap;
        for (shopBooth in (cast pr.Level.inlineL41(this.parent._level.entitiesByClass, 65409) : Array<en.inter.ShopBooth>)) {
            if (shopBooth._level == null) {
                var12 = null;
            } else {
                if (shopBooth._level == null) {
                    var13 = null;
                } else {
                    var13 = shopBooth._level.map;
                }
                var12 = var13.getRoomAt(shopBooth.cx, shopBooth.cy);
            }
            curMerchant2 = this.curMerchant;
            if (curMerchant2._level == null) {
                var15 = null;
            } else {
                if (curMerchant2._level == null) {
                    var33 = null;
                } else {
                    var33 = curMerchant2._level.map;
                }
                var15 = var33.getRoomAt(curMerchant2.cx, curMerchant2.cy);
            }
            if (var12 == var15) {
                shopBooth.kill();
                this.parent._level.fx.shockwave((shopBooth.cx + shopBooth.xr) * 24.0, (shopBooth.cy + shopBooth.yr) * 24.0 - shopBooth.hei * 0.5, 24.0);
            }
        }
        for (shopReroll in (cast pr.Level.inlineL41(this.parent._level.entitiesByClass, 32699) : Array<en.inter.ShopReroll>)) {
            if (shopReroll._level == null) {
                var64 = null;
            } else {
                if (shopReroll._level == null) {
                    var66 = null;
                } else {
                    var66 = shopReroll._level.map;
                }
                var64 = var66.getRoomAt(shopReroll.cx, shopReroll.cy);
            }
            curMerchant3 = this.curMerchant;
            if (curMerchant3._level == null) {
                var72 = null;
            } else {
                if (curMerchant3._level == null) {
                    var74 = null;
                } else {
                    var74 = curMerchant3._level.map;
                }
                var72 = var74.getRoomAt(curMerchant3.cx, curMerchant3.cy);
            }
            if (var64 == var72) {
                shopReroll.kill();
                this.parent._level.fx.shockwave((shopReroll.cx + shopReroll.xr) * 24.0, (shopReroll.cy + shopReroll.yr) * 24.0 - shopReroll.hei * 0.5, 24.0);
            }
        }
        for (shopCategory in (cast pr.Level.inlineL41(this.parent._level.entitiesByClass, 26073) : Array<en.inter.ShopCategory>)) {
            if (shopCategory._level == null) {
                var110 = null;
            } else {
                if (shopCategory._level == null) {
                    var112 = null;
                } else {
                    var112 = shopCategory._level.map;
                }
                var110 = var112.getRoomAt(shopCategory.cx, shopCategory.cy);
            }
            curMerchant4 = this.curMerchant;
            if (curMerchant4._level == null) {
                var118 = null;
            } else {
                if (curMerchant4._level == null) {
                    var120 = null;
                } else {
                    var120 = curMerchant4._level.map;
                }
                var118 = var120.getRoomAt(curMerchant4.cx, curMerchant4.cy);
            }
            if (var110 == var118) {
                shopCategory.kill();
                this.parent._level.fx.shockwave((shopCategory.cx + shopCategory.xr) * 24.0, (shopCategory.cy + shopCategory.yr) * 24.0 - shopCategory.hei * 0.5, 24.0);
            }
        }
        for (shopCategory1 in (cast pr.Level.inlineL41(this.parent._level.entitiesByClass, 56343) : Array<en.inter.OldShopCategory>)) {
            if (shopCategory1._level == null) {
                var156 = null;
            } else {
                if (shopCategory1._level == null) {
                    var158 = null;
                } else {
                    var158 = shopCategory1._level.map;
                }
                var156 = var158.getRoomAt(shopCategory1.cx, shopCategory1.cy);
            }
            curMerchant5 = this.curMerchant;
            if (curMerchant5._level == null) {
                var164 = null;
            } else {
                if (curMerchant5._level == null) {
                    var166 = null;
                } else {
                    var166 = curMerchant5._level.map;
                }
                var164 = var166.getRoomAt(curMerchant5.cx, curMerchant5.cy);
            }
            if (var156 == var164) {
                shopCategory1.kill();
                this.parent._level.fx.shockwave((shopCategory1.cx + shopCategory1.xr) * 24.0, (shopCategory1.cy + shopCategory1.yr) * 24.0 - shopCategory1.hei * 0.5, 24.0);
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
        var parent2: en.dookuInteractions.DookuInteractionsManager = this.parent;
        var curMerchant2: en.inter.Merchant = this.curMerchant;
        if (curMerchant2 == null) {
            return parent2.dir;
        }
        var dookuX = (parent2.cx + parent2.xr) * 24.0;
        return (curMerchant2.cx + curMerchant2.xr) * 24.0 < dookuX ? -1 : 1;
    }
}
