// This file has been completely decompiled.
package pow;

class DiverseDeckBase extends PassivePower {
    public static var __clid: Int = hxbit.Serializer.registerClass(pow.DiverseDeck.DiverseDeckBase);

    public var deckOrder: Array<String>;

    public function new(o: Entity, i: tool.InventItem) {
        this.deckOrder = ["DiverseDeckJuggernaut", "DiverseDeckCatalyst", "DiverseDeckElectro", "DiverseDeckWatcher"];
        super(o, i);
        if (this.item.hasAffix("Legendary")) {
            this.item.addInactiveAffix("Upgraded_Jugg");
            this.item.addInactiveAffix("Upgraded_Cata");
            this.item.addInactiveAffix("Upgraded_Elec");
            this.item.addInactiveAffix("Upgraded_Watc");
        }
    }

    public function getNextItem(): tool.InventItem {
        var i: Int = this.deckOrder.indexOf(this.getItemKind(), null) + 1;
        if (this.deckOrder.length - 1 < i) {
            return this.item.clone(false, this.deckOrder[0]);
        }
        return this.item.clone(false, this.deckOrder[i]);
    }

    public function getItemKind(): String {
        var var2: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var8: String = "";
        if (this.item == null) {
            var2 = null;
        } else {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                dataItem = Data.item;
                kind2 = item3.kind;
                switch (kind2) {
                    case Weapon(enumParam27):
                        var8 = enumParam27;
                    case Active(enumParam28):
                        var8 = enumParam28;
                    case Talisman(enumParam29):
                        var8 = enumParam29;
                    case BagItem(enumParam30):
                        var8 = enumParam30;
                    case __D_Passive:
                        var8 = null;
                    case Consumable(enumParam31):
                        var8 = enumParam31;
                    case PreciousLoot(enumParam32):
                        var8 = enumParam32;
                    case Meta(enumParam33):
                        var8 = enumParam33;
                    case Perk(enumParam34):
                        var8 = enumParam34;
                    case Skin(enumParam35):
                        var8 = enumParam35;
                    case Head(enumParam36):
                        var8 = enumParam36;
                    case Aspect(enumParam37):
                        var8 = enumParam37;
                    case BossRushStatueUnlock(enumParam38):
                        var8 = enumParam38;
                }
                item3._itemData = dataItem.byId.get(var8);
            }
            var2 = item3._itemData;
        }
        return var2.id;
    }

    public override function doActive(): Void {
        var var14: String = "";
        super.doActive();
        var newItem: tool.InventItem = this.getNextItem();
        this.owner._level.game.hero.transformInventoryItem(this.item, newItem);
        if (newItem._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var newItemKind: tool.InventItemKind = newItem.kind;
            switch (newItemKind) {
                case Weapon(enumParam49):
                    var14 = enumParam49;
                case Active(enumParam50):
                    var14 = enumParam50;
                case Talisman(enumParam51):
                    var14 = enumParam51;
                case BagItem(enumParam52):
                    var14 = enumParam52;
                case __D_Passive:
                    var14 = null;
                case Consumable(enumParam53):
                    var14 = enumParam53;
                case PreciousLoot(enumParam54):
                    var14 = enumParam54;
                case Meta(enumParam55):
                    var14 = enumParam55;
                case Perk(enumParam56):
                    var14 = enumParam56;
                case Skin(enumParam57):
                    var14 = enumParam57;
                case Head(enumParam58):
                    var14 = enumParam58;
                case Aspect(enumParam59):
                    var14 = enumParam59;
                case BossRushStatueUnlock(enumParam60):
                    var14 = enumParam60;
            }
            newItem._itemData = dataItem.byId.get(var14);
        }
        var r: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; } = newItem._itemData;
        (cast this.owner : en.Hero).startCooldownForItem(newItem, r.castCD);
        this.owner._level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/active/card_slaythespire_use.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
    }

    public override function fixedUpdate(): Void {
        var var9: Bool;
        var cdInst: tool.Cooldown.CdInst;
        var var25: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item3: tool.InventItem;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var30: String = "";
        super.fixedUpdate();
        var cd2: tool.Cooldown = this.cd;
        var var34: Float = 0.1 * this.cd.baseFps;
        if (cd2.fastCheck.exists(146800640)) {
            var9 = true;
        } else {
            var var37: Float = Math.ffloor(var34 * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(146800640);
            if (get2 == null || var37 >= get2.frames || !false) {
                if (var37 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var37;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(146800640, var37);
                        cd2.fastCheck.set(146800640, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            var9 = false;
        }
        if (!var9) {
            var fx2: Fx = this.owner._level.fx;
            var gameHero: en.Hero = this.owner._level.game.hero;
            var var58: Float = gameHero.cx + gameHero.xr;
            var gameHero2: en.Hero = this.owner._level.game.hero;
            var var72: Float = (gameHero2.cy + gameHero2.yr) * 24.0 - gameHero2.hei * 0.5;
            if (this.item == null) {
                var25 = null;
            } else {
                item3 = this.item;
                if (item3._itemData == null) {
                    dataItem = Data.item;
                    kind2 = item3.kind;
                    switch (kind2) {
                        case Weapon(enumParam95):
                            var30 = enumParam95;
                        case Active(enumParam96):
                            var30 = enumParam96;
                        case Talisman(enumParam97):
                            var30 = enumParam97;
                        case BagItem(enumParam98):
                            var30 = enumParam98;
                        case __D_Passive:
                            var30 = null;
                        case Consumable(enumParam99):
                            var30 = enumParam99;
                        case PreciousLoot(enumParam100):
                            var30 = enumParam100;
                        case Meta(enumParam101):
                            var30 = enumParam101;
                        case Perk(enumParam102):
                            var30 = enumParam102;
                        case Skin(enumParam103):
                            var30 = enumParam103;
                        case Head(enumParam104):
                            var30 = enumParam104;
                        case Aspect(enumParam105):
                            var30 = enumParam105;
                        case BossRushStatueUnlock(enumParam106):
                            var30 = enumParam106;
                    }
                    item3._itemData = dataItem.byId.get(var30);
                }
                var25 = item3._itemData;
            }
            fx2.diverseDeckShine(var58 * 24.0, var72, cast(var25.props.color, Int), this.owner._level.game.hero);
        }
    }

    public function getBestClosestTarget(): en.Mob {
        var item2: en.Mob;
        var viewport2: Viewport;
        var var73: Float;
        var var89: Float;
        var var24: Bool;
        var var96: Bool;
        var var101: Bool;
        var item3: en.Mob;
        var owner2: Entity;
        var var128: tool.DecisionHelper.DecisionElement;
        var score2: Float;
        var dir2: Int;
        var var133: Int;
        var item4: en.Mob;
        var owner3: Entity;
        var var167: tool.DecisionHelper.DecisionElement;
        var score3: Float;
        var dir3: Int;
        var var172: Int;
        var var198: tool.DecisionHelper.DecisionElement;
        var var223: tool.DecisionHelper.DecisionElement;
        var var248: tool.DecisionHelper.DecisionElement;
        var var273: tool.DecisionHelper.DecisionElement;
        var var298: tool.DecisionHelper.DecisionElement;
        var score4: Float;
        var item5: en.Mob;
        var life2: Dynamic;
        var var315: Float;
        var typeof2: Type.ValueType;
        var var49: String;
        var var40: Array<Float>;
        var var333: Float;
        var var339: Float;
        var var344: Float;
        var var356: Float;
        var var369: Float;
        var var387: Float;
        var var403: Float;
        var var411: Float;
        var var451: tool.DecisionHelper.DecisionElement;
        var score5: Float;
        var item6: en.Mob;
        var owner4: Entity;
        var var464: Float;
        var var466: Float;
        var var476: Float;
        var var490: Float;
        var item7: en.Mob;
        var var517: tool.DecisionHelper.DecisionElement;
        var score6: Float;
        var var537: Float;
        var item8: en.Mob;
        var var557: tool.DecisionHelper.DecisionElement;
        var score7: Float;
        var var577: Float;
        var dh: tool.DecisionHelper = new tool.DecisionHelper((cast pr.Level.inlineL41(this.owner._level.entitiesByClass, 32068) : Array<Dynamic>));
        var dhElementsCount: Int = dh.elementsCount;
        for (var12 in 0...dhElementsCount) {
            if (!dh.all[var12].out) {
                item2 = dh.all[var12].item;
                if (item2.life > 0 && !item2.destroyed && item2._targetable && this.owner.isOpponent(item2) && item2.canBeDetected()) {
                    viewport2 = this.owner._level.viewport;
                    var73 = (item2.cx + item2.xr) * 24.0 - viewport2.x;
                    if ((viewport2.wid >> 1 : Float) >= (var73 < 0.0 ? -var73 : var73)) {
                        var89 = (item2.cy + item2.yr) * 24.0 - item2.hei * 0.5 - viewport2.y;
                        var24 = (var89 < 0.0 ? -var89 : var89) <= (viewport2.hei >> 1 : Float);
                    } else {
                        var24 = false;
                    }
                    var96 = !var24;
                } else {
                    var96 = true;
                }
                var101 = var96 || !item2.canBeHitBy(this.owner);
            } else {
                var101 = false;
            }
            if (var101) {
                dh.all[var12].out = true;
            }
        }
        var dhElementsCount2: Int = dh.elementsCount;
        for (var111 in 0...dhElementsCount2) {
            if (!dh.all[var111].out) {
                item3 = dh.all[var111].item;
                owner2 = this.owner;
                var128 = dh.all[var111];
                score2 = var128.score;
                dir2 = owner2.dir;
                if (item3 == null) {
                    var133 = owner2.dir;
                } else {
                    var133 = ((item3.cx + item3.xr) * 24.0 < (owner2.cx + owner2.xr) * 24.0 ? -1 : 1);
                }
                var128.score = score2 + (dir2 == var133 ? 2.0 : 0.0);
            }
        }
        var dhElementsCount3: Int = dh.elementsCount;
        for (var150 in 0...dhElementsCount3) {
            if (!dh.all[var150].out) {
                item4 = dh.all[var150].item;
                owner3 = this.owner;
                var167 = dh.all[var150];
                score3 = var167.score;
                dir3 = item4.dir;
                if (owner3 == null) {
                    var172 = item4.dir;
                } else {
                    var172 = ((owner3.cx + owner3.xr) * 24.0 < (item4.cx + item4.xr) * 24.0 ? -1 : 1);
                }
                var167.score = score3 + (dir3 == var172 ? 2.0 : 0.0);
            }
        }
        var dhElementsCount4: Int = dh.elementsCount;
        for (var189 in 0...dhElementsCount4) {
            if (!dh.all[var189].out) {
                var198 = dh.all[var189];
                var198.score += (dh.all[var189].item : en.Mob).getLifeRatio() * 3.0;
            }
        }
        var dhElementsCount5: Int = dh.elementsCount;
        for (var214 in 0...dhElementsCount5) {
            if (!dh.all[var214].out) {
                var223 = dh.all[var214];
                var223.score += ((dh.all[var214].item : en.Mob).isSideKick() ? -10.0 : 0.0);
            }
        }
        var dhElementsCount6: Int = dh.elementsCount;
        for (var239 in 0...dhElementsCount6) {
            if (!dh.all[var239].out) {
                var248 = dh.all[var239];
                var248.score += ((dh.all[var239].item : en.Mob).elite ? 10.0 : 0.0);
            }
        }
        var dhElementsCount7: Int = dh.elementsCount;
        for (var264 in 0...dhElementsCount7) {
            if (!dh.all[var264].out) {
                var273 = dh.all[var264];
                var273.score += ((dh.all[var264].item : en.Mob).aTarget == this.owner ? 5.0 : 0.0);
            }
        }
        var dhElementsCount8: Int = dh.elementsCount;
        for (var289 in 0...dhElementsCount8) {
            if (!dh.all[var289].out) {
                var298 = dh.all[var289];
                score4 = var298.score;
                item5 = dh.all[var289].item;
                if (item5._infos == null) {
                    item5._infos = Data.mob.byId.get(item5.type);
                }
                life2 = item5._infos.life;
                if (life2 == null) {
                    var315 = 0.0;
                } else {
                    typeof2 = Type.typeof(life2);
                    switch (typeof2) {
                        case TInt, TFloat:
                            var315 = cast(life2, Float);
                        case TBool:
                            var315 = (cast(life2, Bool) == true ? 1.0 : 0.0);
                        case TClass(var37):
                            if (var37 != hl.types.ArrayBase) {
                                if (var37 != String) {
                                    var315 = 0.0;
                                } else {
                                    if (life2 == null) {
                                        var49 = null;
                                    } else {
                                        var49 = Std.string(life2);
                                    }
                                    var315 = cast(Std.parseInt("0x" + var49.substr(1, 999)), Int);
                                }
                            } else {
                                var40 = life2;
                                if (var40.length == 1) {
                                    if (!false && !Cdb.NO_RANDOM) {
                                        var333 = var40[0];
                                        if (null == null) {
                                            var339 = 0.9 + Math.random() * 0.20000000000000007;
                                        } else {
                                            var344 = (null.seed * 16807.0) % 2147483647.0;
                                            null.seed = var344;
                                            var339 = 0.9 + ((Std.int(var344) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                        }
                                        var356 = var333 * var339;
                                        if (Type.typeof(var40[0]) == Type.ValueType.TInt) {
                                            var369 = Std.int((var356 > 0.0 ? var356 + 0.5 : (var356 < 0.0 ? var356 - 0.5 : 0.0)));
                                        } else {
                                            var369 = var356;
                                        }
                                        var315 = var369;
                                    } else {
                                        var315 = var40[0];
                                    }
                                } else {
                                    if (false) {
                                        var315 = (var40[0] + var40[1]) * 0.5;
                                    } else {
                                        if (null == null) {
                                            var387 = var40[0];
                                            var315 = var387 + Math.random() * (var40[1] - var387);
                                        } else {
                                            var403 = var40[0];
                                            var411 = (null.seed * 16807.0) % 2147483647.0;
                                            null.seed = var411;
                                            var315 = var403 + ((Std.int(var411) & 1073741823) : Int) % 10007 / 10007.0 * (var40[1] - var403);
                                        }
                                    }
                                }
                            }
                        default:
                            var315 = 0.0;
                    }
                }
                var298.score = score4 + var315 / 50.0;
            }
        }
        var dhElementsCount9: Int = dh.elementsCount;
        for (var442 in 0...dhElementsCount9) {
            if (!dh.all[var442].out) {
                var451 = dh.all[var442];
                score5 = var451.score;
                item6 = dh.all[var442].item;
                owner4 = this.owner;
                if (owner4 == null) {
                    var464 = 99999.0;
                } else {
                    if (owner4 == null) {
                        var466 = 99999.0;
                    } else {
                        var476 = item6.cx + item6.xr - (owner4.cx + owner4.xr);
                        var490 = item6.cy + item6.yr - 0.020833333333333332 * item6.hei - (owner4.cy + owner4.yr - 0.020833333333333332 * owner4.hei);
                        var466 = var476 * var476 + var490 * var490;
                    }
                    var464 = Math.sqrt(var466);
                }
                var451.score = score5 + -var464 * 5.0;
            }
        }
        var dhElementsCount10: Int = dh.elementsCount;
        for (var501 in 0...dhElementsCount10) {
            if (!dh.all[var501].out) {
                item7 = dh.all[var501].item;
                var517 = dh.all[var501];
                score6 = var517.score;
                if (item7.affects[28].length <= 0) {
                    var537 = (item7.affects[5].length > 0 ? -300.0 : 0.0);
                } else {
                    var537 = -300.0;
                }
                var517.score = score6 + var537;
            }
        }
        var dhElementsCount11: Int = dh.elementsCount;
        for (var541 in 0...dhElementsCount11) {
            if (!dh.all[var541].out) {
                item8 = dh.all[var541].item;
                var557 = dh.all[var541];
                score7 = var557.score;
                if (item8.affects[23].length <= 0) {
                    var577 = (item8.affects[8].length > 0 ? -2.0 : 0.0);
                } else {
                    var577 = -2.0;
                }
                var557.score = score7 + var577;
            }
        }
        return dh.getBest();
    }

    public override function getCLID(): Int {
        return pow.DiverseDeck.DiverseDeckBase.__clid;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.deckOrder = ["DiverseDeckJuggernaut", "DiverseDeckCatalyst", "DiverseDeckElectro", "DiverseDeckWatcher"];
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
    }
}

class DiverseDeckJuggernaut extends pow.DiverseDeck.DiverseDeckBase {
    public static var __clid: Int = hxbit.Serializer.registerClass(pow.DiverseDeck.DiverseDeckJuggernaut);

    public function new(o: Entity, i: tool.InventItem) {
        var var15: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var21: String = "";
        super(o, i);
        if ((cast this.owner : en.Hero) != null) {
            (cast this.owner : en.Hero).removeAllAffects(125);
            (cast this.owner : en.Hero).heroSignals.perfectParrySignal.add(this.onOwnerPerfectParry, null, null, null);
        }
        var maxLife2: Int = (cast this.owner : en.Hero).maxLife;
        if (this.item == null) {
            var15 = null;
        } else {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                dataItem = Data.item;
                kind2 = item3.kind;
                switch (kind2) {
                    case Weapon(enumParam55):
                        var21 = enumParam55;
                    case Active(enumParam56):
                        var21 = enumParam56;
                    case Talisman(enumParam57):
                        var21 = enumParam57;
                    case BagItem(enumParam58):
                        var21 = enumParam58;
                    case __D_Passive:
                        var21 = null;
                    case Consumable(enumParam59):
                        var21 = enumParam59;
                    case PreciousLoot(enumParam60):
                        var21 = enumParam60;
                    case Meta(enumParam61):
                        var21 = enumParam61;
                    case Perk(enumParam62):
                        var21 = enumParam62;
                    case Skin(enumParam63):
                        var21 = enumParam63;
                    case Head(enumParam64):
                        var21 = enumParam64;
                    case Aspect(enumParam65):
                        var21 = enumParam65;
                    case BossRushStatueUnlock(enumParam66):
                        var21 = enumParam66;
                }
                item3._itemData = dataItem.byId.get(var21);
            }
            var15 = item3._itemData;
        }
        this.addBonusLife(Math.ceil(maxLife2 * cast(var15.props.prct2, Float)), 99999.0);
    }

    public override function onDispose(): Void {
        super.onDispose();
        if ((cast this.owner : en.Hero) != null) {
            (cast this.owner : en.Hero).heroSignals.perfectParrySignal.remove(this.onOwnerPerfectParry);
        }
    }

    public override function doActive(): Void {
        var var21: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item3: tool.InventItem;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var25: String = "";
        var e: en.Mob = super.getBestClosestTarget();
        if (e != null) {
            var offset: Array<Int> = [50, Std.int(-this.owner.hei * 0.5)];
            this.owner._level.fx.playWeaponFx(this.owner, "fxShieldBlast", 1.0, offset, null, null);
            var owner2: en.Hero = (cast this.owner : en.Hero);
            var bonusLife2: Int = (cast this.owner : en.Hero).bonusLife;
            if (this.item == null) {
                var21 = null;
            } else {
                item3 = this.item;
                if (item3._itemData == null) {
                    dataItem = Data.item;
                    kind2 = item3.kind;
                    switch (kind2) {
                        case Weapon(enumParam81):
                            var25 = enumParam81;
                        case Active(enumParam82):
                            var25 = enumParam82;
                        case Talisman(enumParam83):
                            var25 = enumParam83;
                        case BagItem(enumParam84):
                            var25 = enumParam84;
                        case __D_Passive:
                            var25 = null;
                        case Consumable(enumParam85):
                            var25 = enumParam85;
                        case PreciousLoot(enumParam86):
                            var25 = enumParam86;
                        case Meta(enumParam87):
                            var25 = enumParam87;
                        case Perk(enumParam88):
                            var25 = enumParam88;
                        case Skin(enumParam89):
                            var25 = enumParam89;
                        case Head(enumParam90):
                            var25 = enumParam90;
                        case Aspect(enumParam91):
                            var25 = enumParam91;
                        case BossRushStatueUnlock(enumParam92):
                            var25 = enumParam92;
                    }
                    item3._itemData = dataItem.byId.get(var25);
                }
                var21 = item3._itemData;
            }
            var scale: Float = this.getScale(cast(var21.props.power, Float));
            var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHero(owner2, bonusLife2 * scale * 0.5, 1);
            atk.useItemAffixes(this.item);
            atk.dmgMultiplier += this.item.getDamageBonus();
            atk.sourceItem = this.item;
            atk.addTag(7);
            atk.addTag(2);
            tool.atk.AttackUtils.hit(atk, e);
        }
        super.doActive();
    }

    public override function kill(onActive: Bool): Void {
        super.kill(onActive);
        if ((cast this.owner : en.Hero) != null) {
            (cast this.owner : en.Hero).heroSignals.perfectParrySignal.remove(this.onOwnerPerfectParry);
            (cast this.owner : en.Hero).removeAllAffects(125);
        }
    }

    public function onOwnerPerfectParry(a: tool.atk.AttackData): Void {
        var var7: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var13: String = "";
        var var68: Float;
        var var23: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item4: tool.InventItem;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var var117: Float;
        var var229: String;
        var var41: Array<Float>;
        var var133: Float;
        var var24: Float;
        var var143: Float;
        var var155: Float;
        var var168: Float;
        var var186: Float;
        var var202: Float;
        var var210: Float;
        var var238: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind4: tool.InventItemKind;
        super.doPassive();
        var maxLife2: Int = (cast this.owner : en.Hero).maxLife;
        if (this.item == null) {
            var7 = null;
        } else {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                dataItem = Data.item;
                kind2 = item3.kind;
                switch (kind2) {
                    case Weapon(enumParam279):
                        var13 = enumParam279;
                    case Active(enumParam280):
                        var13 = enumParam280;
                    case Talisman(enumParam281):
                        var13 = enumParam281;
                    case BagItem(enumParam282):
                        var13 = enumParam282;
                    case __D_Passive:
                        var13 = null;
                    case Consumable(enumParam283):
                        var13 = enumParam283;
                    case PreciousLoot(enumParam284):
                        var13 = enumParam284;
                    case Meta(enumParam285):
                        var13 = enumParam285;
                    case Perk(enumParam286):
                        var13 = enumParam286;
                    case Skin(enumParam287):
                        var13 = enumParam287;
                    case Head(enumParam288):
                        var13 = enumParam288;
                    case Aspect(enumParam289):
                        var13 = enumParam289;
                    case BossRushStatueUnlock(enumParam290):
                        var13 = enumParam290;
                }
                item3._itemData = dataItem.byId.get(var13);
            }
            var7 = item3._itemData;
        }
        var toAddBonusLife: Int = Math.ceil(maxLife2 * cast(var7.props.prct3, Float));
        if (toAddBonusLife > 0) {
            if (this.item.hasAffix("Legendary")) {
                var68 = 99999.0;
            } else {
                if (this.item == null) {
                    var23 = null;
                } else {
                    item4 = this.item;
                    if (item4._itemData == null) {
                        dataItem2 = Data.item;
                        kind3 = item4.kind;
                        switch (kind3) {
                            case Weapon(enumParam291):
                                var13 = enumParam291;
                            case Active(enumParam292):
                                var13 = enumParam292;
                            case Talisman(enumParam293):
                                var13 = enumParam293;
                            case BagItem(enumParam294):
                                var13 = enumParam294;
                            case __D_Passive:
                                var13 = null;
                            case Consumable(enumParam295):
                                var13 = enumParam295;
                            case PreciousLoot(enumParam296):
                                var13 = enumParam296;
                            case Meta(enumParam297):
                                var13 = enumParam297;
                            case Perk(enumParam298):
                                var13 = enumParam298;
                            case Skin(enumParam299):
                                var13 = enumParam299;
                            case Head(enumParam300):
                                var13 = enumParam300;
                            case Aspect(enumParam301):
                                var13 = enumParam301;
                            case BossRushStatueUnlock(enumParam302):
                                var13 = enumParam302;
                        }
                        item4._itemData = dataItem2.byId.get(var13);
                    }
                    var23 = item4._itemData;
                }
                var68 = cast(var23.props.duration2, Float);
            }
            this.addBonusLife(toAddBonusLife, var68);
        }
        var ar: tool.atk.AttackData = tool.atk.AttackData._create(a.source, a.baseDmg, a.sourceTier);
        ar.carrier = a.carrier;
        ar.lastHitTarget = a.lastHitTarget;
        ar.rawFinalDmg = a.rawFinalDmg;
        ar.dmgBonusMul = a.dmgBonusMul;
        ar.dmgScaledAdd = a.dmgScaledAdd;
        ar.breachBonus = a.breachBonus;
        ar.targetFreezeCast = a.targetFreezeCast;
        ar.dmgMultiplier = a.dmgMultiplier;
        ar.useHeroScaling = a.useHeroScaling;
        ar.critMul = a.critMul;
        ar.hitResult = a.hitResult;
        ar.dmgType = a.dmgType;
        ar.affixes = a.affixes;
        ar.sourceTier = a.sourceTier;
        ar.onHit = a.onHit;
        ar.volleyDmg = a.volleyDmg;
        ar.inflictedDmg = a.inflictedDmg;
        ar.tags = a.tags.copy();
        ar.sourceItem = a.sourceItem;
        ar.sourceWeapon = a.sourceWeapon;
        var aBaseDmg: Dynamic = a.baseDmg;
        if (aBaseDmg == null) {
            var117 = 0.0;
        } else {
            var typeof2: Type.ValueType = Type.typeof(aBaseDmg);
            switch (typeof2) {
                case TInt, TFloat:
                    var117 = cast(aBaseDmg, Float);
                case TBool:
                    var117 = (cast(aBaseDmg, Bool) == true ? 1.0 : 0.0);
                case TClass(var38):
                    if (var38 != hl.types.ArrayBase) {
                        if (var38 != String) {
                            var117 = 0.0;
                        } else {
                            if (aBaseDmg == null) {
                                var229 = null;
                            } else {
                                var229 = Std.string(aBaseDmg);
                            }
                            var13 = var229.substr(1, 999);
                            var117 = cast(Std.parseInt("0x" + var13), Int);
                        }
                    } else {
                        var41 = aBaseDmg;
                        if (var41.length == 1) {
                            if (!false && !Cdb.NO_RANDOM) {
                                var133 = var41[0];
                                if (null == null) {
                                    var24 = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    var143 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var143;
                                    var24 = 0.9 + ((Std.int(var143) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                }
                                var155 = var133 * var24;
                                if (Type.typeof(var41[0]) == Type.ValueType.TInt) {
                                    var168 = Std.int((var155 > 0.0 ? var155 + 0.5 : (var155 < 0.0 ? var155 - 0.5 : 0.0)));
                                } else {
                                    var168 = var155;
                                }
                                var117 = var168;
                            } else {
                                var117 = var41[0];
                            }
                        } else {
                            if (false) {
                                var117 = (var41[0] + var41[1]) * 0.5;
                            } else {
                                if (null == null) {
                                    var186 = var41[0];
                                    var117 = var186 + Math.random() * (var41[1] - var186);
                                } else {
                                    var202 = var41[0];
                                    var210 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var210;
                                    var117 = var202 + ((Std.int(var210) & 1073741823) : Int) % 10007 / 10007.0 * (var41[1] - var202);
                                }
                            }
                        }
                    }
                default:
                    var117 = 0.0;
            }
        }
        if (this.item == null) {
            var238 = null;
        } else {
            var item5: tool.InventItem = this.item;
            if (item5._itemData == null) {
                dataItem3 = Data.item;
                kind4 = item5.kind;
                switch (kind4) {
                    case Weapon(enumParam303):
                        var13 = enumParam303;
                    case Active(enumParam304):
                        var13 = enumParam304;
                    case Talisman(enumParam305):
                        var13 = enumParam305;
                    case BagItem(enumParam306):
                        var13 = enumParam306;
                    case __D_Passive:
                        var13 = null;
                    case Consumable(enumParam307):
                        var13 = enumParam307;
                    case PreciousLoot(enumParam308):
                        var13 = enumParam308;
                    case Meta(enumParam309):
                        var13 = enumParam309;
                    case Perk(enumParam310):
                        var13 = enumParam310;
                    case Skin(enumParam311):
                        var13 = enumParam311;
                    case Head(enumParam312):
                        var13 = enumParam312;
                    case Aspect(enumParam313):
                        var13 = enumParam313;
                    case BossRushStatueUnlock(enumParam314):
                        var13 = enumParam314;
                }
                item5._itemData = dataItem3.byId.get(var13);
            }
            var238 = item5._itemData;
        }
        ar.overrideBaseDamage(var117 * cast(var238.props.prct, Float));
        ar.setTag(25, false);
        ar.setTag(13, a.hasTag(13));
        ar.setTag(1, a.hasTag(1));
        ar.addTag(2);
        ar.sourceItem = this.item;
        tool.atk.AttackUtils.hit(ar, a.lastHitTarget);
    }

    public function getScale(scalingMul: Float): Float {
        var var10: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var15: String = "";
        var var92: Float;
        var tier: Int = this.owner.getRelevantTierFor(this.item);
        var scale: Float = 1.0 + scalingMul * (tier - 1);
        if (this.item == null) {
            var10 = null;
        } else {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                dataItem = Data.item;
                kind2 = item3.kind;
                switch (kind2) {
                    case Weapon(enumParam43):
                        var15 = enumParam43;
                    case Active(enumParam44):
                        var15 = enumParam44;
                    case Talisman(enumParam45):
                        var15 = enumParam45;
                    case BagItem(enumParam46):
                        var15 = enumParam46;
                    case __D_Passive:
                        var15 = null;
                    case Consumable(enumParam47):
                        var15 = enumParam47;
                    case PreciousLoot(enumParam48):
                        var15 = enumParam48;
                    case Meta(enumParam49):
                        var15 = enumParam49;
                    case Perk(enumParam50):
                        var15 = enumParam50;
                    case Skin(enumParam51):
                        var15 = enumParam51;
                    case Head(enumParam52):
                        var15 = enumParam52;
                    case Aspect(enumParam53):
                        var15 = enumParam53;
                    case BossRushStatueUnlock(enumParam54):
                        var15 = enumParam54;
                }
                item3._itemData = dataItem.byId.get(var15);
            }
            var10 = item3._itemData;
        }
        var commonPropsScaledValueCap: Float = cast(var10.commonProps.scaledValueCap, Float);
        if (scale < 0.0) {
            var92 = 0.0;
        } else {
            var var91: Float = (commonPropsScaledValueCap < scale ? commonPropsScaledValueCap : scale);
            var92 = var91;
        }
        return var92;
    }

    public function addBonusLife(amount: Float, duration: Float): Void {
        var offset: Array<Int> = [0, Std.int(-this.owner.hei * 0.5)];
        this.owner._level.fx.playWeaponFx(this.owner, "fxShield", 1.0, offset, null, null);
        this.owner.setAffectS(125, duration, amount, null);
    }

    public override function getCLID(): Int {
        return pow.DiverseDeck.DiverseDeckJuggernaut.__clid;
    }
}

class DiverseDeckCatalyst extends pow.DiverseDeck.DiverseDeckBase {
    public static var __clid: Int = hxbit.Serializer.registerClass(pow.DiverseDeck.DiverseDeckCatalyst);

    public function new(o: Entity, i: tool.InventItem) {
        super(o, i);
        (cast this.owner : en.Hero).setAffectS(82, 99999.0, 0.0, null);
        var owner2: en.Hero = (cast this.owner : en.Hero);
        owner2.customStatuses.remove("affectMortalPoisonMax");
        owner2.refreshIcons();
        owner2.customStatuses.push("affectMortalPoisonMax");
        owner2.refreshIcons();
    }

    public override function doActive(): Void {
        var owner2: en.Hero;
        var var15: Float;
        var var55: Float;
        var var62: Float;
        var var75: Float;
        var var25: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item3: tool.InventItem;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var30: String = "";
        var paramEffects: Array<Dynamic>;
        var higherDamageType: Null<Int>;
        var higherDamage: Float;
        var effectTotDmg: Float;
        var gameHero: en.Hero;
        var var41: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item4: tool.InventItem;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var atk: tool.atk.AttackData;
        var var209: String;
        var var210: String;
        var var46: haxe.PosInfos;
        var var214: Int;
        var var216: String;
        var var217: String;
        var var218: haxe.PosInfos;
        var totalDamage: Float = 0.0;
        for (mob in (cast pr.Level.inlineL41(this.owner._level.entitiesByClass, 32068) : Array<en.Mob>)) {
            owner2 = (cast this.owner : en.Hero);
            if (mob == null) {
                var15 = 99999.0;
            } else {
                if (mob == null) {
                    var55 = 99999.0;
                } else {
                    var62 = owner2.cx + owner2.xr - (mob.cx + mob.xr);
                    var75 = owner2.cy + owner2.yr - 0.020833333333333332 * owner2.hei - (mob.cy + mob.yr - 0.020833333333333332 * mob.hei);
                    var55 = var62 * var62 + var75 * var75;
                }
                var15 = Math.sqrt(var55);
            }
            if (this.item == null) {
                var25 = null;
            } else {
                item3 = this.item;
                if (item3._itemData == null) {
                    dataItem = Data.item;
                    kind2 = item3.kind;
                    switch (kind2) {
                        case Weapon(enumParam317):
                            var30 = enumParam317;
                        case Active(enumParam318):
                            var30 = enumParam318;
                        case Talisman(enumParam319):
                            var30 = enumParam319;
                        case BagItem(enumParam320):
                            var30 = enumParam320;
                        case __D_Passive:
                            var30 = null;
                        case Consumable(enumParam321):
                            var30 = enumParam321;
                        case PreciousLoot(enumParam322):
                            var30 = enumParam322;
                        case Meta(enumParam323):
                            var30 = enumParam323;
                        case Perk(enumParam324):
                            var30 = enumParam324;
                        case Skin(enumParam325):
                            var30 = enumParam325;
                        case Head(enumParam326):
                            var30 = enumParam326;
                        case Aspect(enumParam327):
                            var30 = enumParam327;
                        case BossRushStatueUnlock(enumParam328):
                            var30 = enumParam328;
                    }
                    item3._itemData = dataItem.byId.get(var30);
                }
                var25 = item3._itemData;
            }
            if (cast(var25.props.distance, Float) >= var15) {
                paramEffects = mob.getAllAffects();
                higherDamageType = null;
                higherDamage = 0.0;
                if (paramEffects != null) {
                    for (effectList in paramEffects) {
                        if (effectList.length > 0) {
                            if (effectList[0].a != 89) {
                                if (effectList[0].a != 90) {
                                    if (effectList[0].a != 88) {
                                        if (effectList[0].a != 91) {
                                            continue;
                                        }
                                    }
                                }
                            }
                            for (aff in (cast effectList : Array<{ var a: Int; var t: Float; var uniqId: Int; var val: Float; }>)) {
                                effectTotDmg = aff.val * super.framesToSec(aff.t);
                                totalDamage += effectTotDmg;
                                if (higherDamage < effectTotDmg) {
                                    higherDamage = effectTotDmg;
                                    higherDamageType = aff.a;
                                }
                            }
                        }
                    }
                }
                if (totalDamage > 0.0 && higherDamageType != null) {
                    gameHero = this.owner._level.game.hero;
                    if (this.item == null) {
                        var41 = null;
                    } else {
                        item4 = this.item;
                        if (item4._itemData == null) {
                            dataItem2 = Data.item;
                            kind3 = item4.kind;
                            switch (kind3) {
                                case Weapon(enumParam329):
                                    var30 = enumParam329;
                                case Active(enumParam330):
                                    var30 = enumParam330;
                                case Talisman(enumParam331):
                                    var30 = enumParam331;
                                case BagItem(enumParam332):
                                    var30 = enumParam332;
                                case __D_Passive:
                                    var30 = null;
                                case Consumable(enumParam333):
                                    var30 = enumParam333;
                                case PreciousLoot(enumParam334):
                                    var30 = enumParam334;
                                case Meta(enumParam335):
                                    var30 = enumParam335;
                                case Perk(enumParam336):
                                    var30 = enumParam336;
                                case Skin(enumParam337):
                                    var30 = enumParam337;
                                case Head(enumParam338):
                                    var30 = enumParam338;
                                case Aspect(enumParam339):
                                    var30 = enumParam339;
                                case BossRushStatueUnlock(enumParam340):
                                    var30 = enumParam340;
                            }
                            item4._itemData = dataItem2.byId.get(var30);
                        }
                        var41 = item4._itemData;
                    }
                    atk = tool.atk.AttackUtils.createFromHero(gameHero, totalDamage * cast(var41.props.prct, Float), 1);
                    atk.useItemAffixes(this.item);
                    atk.dmgMultiplier += this.item.getDamageBonus();
                    atk.sourceItem = this.item;
                    atk.addTag(7);
                    atk.addTag(9);
                    atk.addTag(2);
                    atk.addTag(14);
                    atk.removeTag(5);
                    atk.breachBonus = -1.0;
                    FlashLight.create(this.owner._level, (mob.cx + mob.xr) * 24.0, (mob.cy + mob.yr) * 24.0 - mob.hei * 0.5, 11141120, 60.0, 2.5, 1.5, null);
                    if (higherDamageType == null) {
                        if (higherDamageType == null) {
                            var209 = null;
                        } else {
                            var209 = Std.string(higherDamageType);
                        }
                        var210 = "Unauthorized higherDamageType " + var209;
                        var46 = cast {};
                        var46.fileName = "src/pow/DiverseDeck.hx";
                        var46.lineNumber = 247;
                        var46.className = "pow.DiverseDeckCatalyst";
                        var30 = "doActive";
                        var46.methodName = "doActive";
                        tool.log.LogUtils.logError(var210, var46);
                    } else {
                        var214 = cast(higherDamageType, Int);
                        switch (var214) {
                            case 88:
                                this.owner._level.fx.fireNova((mob.cx + mob.xr) * 24.0, (mob.cy + mob.yr) * 24.0 - mob.hei * 0.5, mob.radius * 0.25 * 24.0);
                                atk.dmgType = DamageType.Fire;
                            case 89:
                                this.owner._level.fx.bloodNova((mob.cx + mob.xr) * 24.0, (mob.cy + mob.yr) * 24.0 - mob.hei * 0.5, mob.radius * 0.25 * 24.0);
                                atk.dmgType = DamageType.Bleed;
                            case 90:
                                this.owner._level.fx.liquidNova((mob.cx + mob.xr) * 24.0, (mob.cy + mob.yr) * 24.0 - mob.hei * 0.5, mob.radius * 0.25 * 24.0, 2575891, 2575891, 2575891, 3700253, 1584908);
                                atk.dmgType = DamageType.Poison;
                            case 91:
                                this.owner._level.fx.electricArea(mob, mob.radius * 0.25 * 24.0, 16777215, 16760576);
                                atk.dmgType = DamageType.Electricity;
                            default:
                                if (higherDamageType == null) {
                                    var216 = null;
                                } else {
                                    var216 = Std.string(higherDamageType);
                                }
                                var217 = "Unauthorized higherDamageType " + var216;
                                var218 = cast {};
                                var218.fileName = "src/pow/DiverseDeck.hx";
                                var218.lineNumber = 247;
                                var218.className = "pow.DiverseDeckCatalyst";
                                var30 = "doActive";
                                var218.methodName = "doActive";
                                tool.log.LogUtils.logError(var217, var218);
                        }
                    }
                    tool.atk.AttackUtils.hit(atk, mob);
                }
                if (!this.item.hasAffix("Legendary")) {
                    mob.cleanDOT();
                }
            }
        }
        super.doActive();
    }

    public override function kill(onActive: Bool): Void {
        super.kill(onActive);
        if ((cast this.owner : en.Hero) != null) {
            var owner2: en.Hero = (cast this.owner : en.Hero);
            owner2.customStatuses.remove("affectMortalPoisonMax");
            owner2.refreshIcons();
            (cast this.owner : en.Hero).removeAllAffects(82);
        }
    }

    public override function getCLID(): Int {
        return pow.DiverseDeck.DiverseDeckCatalyst.__clid;
    }
}

class DiverseDeckWatcher extends pow.DiverseDeck.DiverseDeckBase {
    public static var gameDataChargekeyName: String = "DiverseDeckWatcher_Charge";
    public static var __clid: Int = hxbit.Serializer.registerClass(pow.DiverseDeck.DiverseDeckWatcher);

    public var legCharge: Int;
    public var maxChargeNeeded: Int;

    public function new(o: Entity, i: tool.InventItem) {
        super(o, i);
    }

    public override function init(): Void {
        var var21: Int;
        var var22: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item3: tool.InventItem;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var24: String = "";
        (cast this.owner : en.Hero).heroSignals.attackDealtSignal.add(this.onOwnerAttackResultDealt, null, null, null);
        this.legCharge = cast((cast Data.affix.byId.get("Upgraded_Watc") : { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; }).props.count, Int);
        if (this.item.hasAffix("Upgraded_Watc")) {
            var21 = this.legCharge;
        } else {
            if (this.item == null) {
                var22 = null;
            } else {
                item3 = this.item;
                if (item3._itemData == null) {
                    dataItem = Data.item;
                    kind2 = item3.kind;
                    switch (kind2) {
                        case Weapon(enumParam86):
                            var24 = enumParam86;
                        case Active(enumParam87):
                            var24 = enumParam87;
                        case Talisman(enumParam88):
                            var24 = enumParam88;
                        case BagItem(enumParam89):
                            var24 = enumParam89;
                        case __D_Passive:
                            var24 = null;
                        case Consumable(enumParam90):
                            var24 = enumParam90;
                        case PreciousLoot(enumParam91):
                            var24 = enumParam91;
                        case Meta(enumParam92):
                            var24 = enumParam92;
                        case Perk(enumParam93):
                            var24 = enumParam93;
                        case Skin(enumParam94):
                            var24 = enumParam94;
                        case Head(enumParam95):
                            var24 = enumParam95;
                        case Aspect(enumParam96):
                            var24 = enumParam96;
                        case BossRushStatueUnlock(enumParam97):
                            var24 = enumParam97;
                    }
                    item3._itemData = dataItem.byId.get(var24);
                }
                var22 = item3._itemData;
            }
            var21 = cast(var22.props.count, Int);
        }
        this.maxChargeNeeded = var21;
        if (!this.owner._level.game.data.gameFlags.exists(pow.DiverseDeck.DiverseDeckWatcher.gameDataChargekeyName)) {
            this.owner._level.game.data.gameFlags.set(pow.DiverseDeck.DiverseDeckWatcher.gameDataChargekeyName, this.maxChargeNeeded);
        }
        if (this.getCharge() >= this.maxChargeNeeded) {
            var owner2: en.Hero = (cast this.owner : en.Hero);
            owner2.customStatuses.remove("affectIntangibleEnd");
            owner2.refreshIcons();
        } else {
            var owner3: en.Hero = (cast this.owner : en.Hero);
            owner3.customStatuses.remove("affectIntangibleEnd");
            owner3.refreshIcons();
            owner3.customStatuses.push("affectIntangibleEnd");
            owner3.refreshIcons();
        }
        this.item.getCountdown = () -> { i: this.getCharge(), max: this.maxChargeNeeded };
    }

    public function onOwnerAttackResultDealt(atk: tool.atk.AttackData, target: Entity): Void {
        if (target.life <= 0 && Std.is(target, en.Mob) && !(cast target : en.Mob).isTrashMob()) {
            this.gainCharge();
        }
    }

    public function gainCharge(): Void {
        var var11: Int;
        var gameData: tool.GameData = this.owner._level.game.data;
        var diverseDeckWatcherGameDataChargekeyName: String = pow.DiverseDeck.DiverseDeckWatcher.gameDataChargekeyName;
        var var17: Int = this.getCharge() + 1;
        var maxChargeNeeded2: Int = this.maxChargeNeeded;
        var gameFlags2: haxe.ds.StringMap<Int> = gameData.gameFlags;
        if (var17 < 0) {
            var11 = 0;
        } else {
            if (maxChargeNeeded2 < var17) {
                var11 = maxChargeNeeded2;
            } else {
                var11 = var17;
            }
        }
        gameFlags2.set(diverseDeckWatcherGameDataChargekeyName, var11);
        if (this.getCharge() >= this.maxChargeNeeded) {
            var owner2: en.Hero = (cast this.owner : en.Hero);
            owner2.customStatuses.remove("affectIntangibleEnd");
            owner2.refreshIcons();
        }
    }

    public function getCharge(): Int {
        var var7: Null<Int>;
        var gameData: tool.GameData = this.owner._level.game.data;
        var diverseDeckWatcherGameDataChargekeyName: String = pow.DiverseDeck.DiverseDeckWatcher.gameDataChargekeyName;
        if (gameData.gameFlags.exists(diverseDeckWatcherGameDataChargekeyName)) {
            var7 = gameData.gameFlags.get(diverseDeckWatcherGameDataChargekeyName);
        } else {
            var7 = 0;
        }
        var var16: Int = cast(var7, Int);
        var maxChargeNeeded2: Int = this.maxChargeNeeded;
        if (var16 < 0) {
            return 0;
        }
        return (maxChargeNeeded2 < var16 ? maxChargeNeeded2 : var16);
    }

    public override function onBeforeOwnerApplyAttackResult(a: tool.atk.AttackData): Bool {
        var asShield2: tool.weap.BaseShield;
        var owner6: en.Hero;
        var var64: Bool;
        var aSource3: Entity;
        var owner7: en.Hero;
        var var68: Int;
        var var20: Bool;
        var owner8: en.Hero;
        var var31: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item3: tool.InventItem;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var35: String = "";
        var var162: Int;
        var var195: Int;
        for (weapon in (cast (cast this.owner : en.Hero).weaponsManager.mainWeapons : Array<tool.Cooldown.Weapon>)) {
            if (weapon != null && weapon.isShield()) {
                asShield2 = weapon.asShield();
                owner6 = asShield2.owner;
                var64 = owner6.life > 0 && !owner6.destroyed && asShield2.owner.lastParryShield == asShield2;
            } else {
                var64 = false;
            }
            if (var64) {
                if (a.source != null) {
                    aSource3 = a.source;
                    owner7 = (cast this.owner : en.Hero);
                    if (owner7 == null) {
                        var68 = aSource3.dir;
                    } else {
                        var68 = ((owner7.cx + owner7.xr) * 24.0 < (aSource3.cx + aSource3.xr) * 24.0 ? -1 : 1);
                    }
                    var20 = var68 != (cast this.owner : en.Hero).dir;
                } else {
                    var20 = true;
                }
            } else {
                var20 = false;
            }
            if (var20) {
                return true;
            }
        }
        var findLegCurseSword: tool.Cooldown.Weapon = (cast this.owner : en.Hero).weaponsManager.findItemKindInMain("EvilSword");
        if (findLegCurseSword == null) {
            findLegCurseSword = (cast this.owner : en.Hero).weaponsManager.findItemKindInBackpack("EvilSword");
        }
        if (findLegCurseSword != null && findLegCurseSword.item.hasAffix("TrueEvil")) {
            return true;
        }
        if (a.source != null && a.source.cd != null && a.source._team == this.owner._level.teamMob && this.getCharge() >= this.maxChargeNeeded) {
            owner8 = (cast this.owner : en.Hero);
            if (this.item == null) {
                var31 = null;
            } else {
                item3 = this.item;
                if (item3._itemData == null) {
                    dataItem = Data.item;
                    kind2 = item3.kind;
                    switch (kind2) {
                        case Weapon(enumParam233):
                            var35 = enumParam233;
                        case Active(enumParam234):
                            var35 = enumParam234;
                        case Talisman(enumParam235):
                            var35 = enumParam235;
                        case BagItem(enumParam236):
                            var35 = enumParam236;
                        case __D_Passive:
                            var35 = null;
                        case Consumable(enumParam237):
                            var35 = enumParam237;
                        case PreciousLoot(enumParam238):
                            var35 = enumParam238;
                        case Meta(enumParam239):
                            var35 = enumParam239;
                        case Perk(enumParam240):
                            var35 = enumParam240;
                        case Skin(enumParam241):
                            var35 = enumParam241;
                        case Head(enumParam242):
                            var35 = enumParam242;
                        case Aspect(enumParam243):
                            var35 = enumParam243;
                        case BossRushStatueUnlock(enumParam244):
                            var35 = enumParam244;
                    }
                    item3._itemData = dataItem.byId.get(var35);
                }
                var31 = item3._itemData;
            }
        } else {
            return true;
        }
        owner8.setAffectS(28, cast(var31.props.duration2, Float), 0.0, null);
        var owner9: Entity = this.owner;
        var owner10: Entity = this.owner;
        FlashLight.create(this.owner._level, (owner9.cx + owner9.xr) * 24.0, (owner10.cy + owner10.yr) * 24.0 - owner10.hei * 0.5, 9338051, 60.0, 2.5, 1.5, null);
        var owner11: Entity = this.owner;
        var owner2: Entity = this.owner;
        var aSource: Entity = a.source;
        var owner3: Entity = this.owner;
        var fx2: Fx = this.owner._level.fx;
        var var149: Float = owner11.cx + owner11.xr;
        var var161: Float = (owner2.cy + owner2.yr) * 24.0 - owner2.hei * 0.5;
        if (owner3 == null) {
            var162 = aSource.dir;
        } else {
            var162 = ((owner3.cx + owner3.xr) * 24.0 < (aSource.cx + aSource.xr) * 24.0 ? -1 : 1);
        }
        fx2.hitLines(var149 * 24.0, var161, var162, 9338051, null);
        var owner12: Entity = this.owner;
        var owner4: Entity = this.owner;
        var aSource2: Entity = a.source;
        var owner5: Entity = this.owner;
        var fx3: Fx = this.owner._level.fx;
        var var182: Float = owner12.cx + owner12.xr;
        var var194: Float = (owner4.cy + owner4.yr) * 24.0 - owner4.hei * 0.5;
        if (owner5 == null) {
            var195 = aSource2.dir;
        } else {
            var195 = ((owner5.cx + owner5.xr) * 24.0 < (aSource2.cx + aSource2.xr) * 24.0 ? -1 : 1);
        }
        fx3.hitLines(var182 * 24.0, var194, var195, 2101837, null);
        var owner13: en.Hero = (cast this.owner : en.Hero);
        owner13.customStatuses.remove("affectIntangibleEnd");
        owner13.refreshIcons();
        owner13.customStatuses.push("affectIntangibleEnd");
        owner13.refreshIcons();
        this.owner._level.game.data.gameFlags.set(pow.DiverseDeck.DiverseDeckWatcher.gameDataChargekeyName, 0);
        (cast this.owner : en.Hero).setIntengible(true, 0.25);
        return false;
    }

    public override function doActive(): Void {
        var var5: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var11: String = "";
        var var20: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var owner2: en.Hero = (cast this.owner : en.Hero);
        if (this.item == null) {
            var5 = null;
        } else {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                dataItem = Data.item;
                kind2 = item3.kind;
                switch (kind2) {
                    case Weapon(enumParam75):
                        var11 = enumParam75;
                    case Active(enumParam76):
                        var11 = enumParam76;
                    case Talisman(enumParam77):
                        var11 = enumParam77;
                    case BagItem(enumParam78):
                        var11 = enumParam78;
                    case __D_Passive:
                        var11 = null;
                    case Consumable(enumParam79):
                        var11 = enumParam79;
                    case PreciousLoot(enumParam80):
                        var11 = enumParam80;
                    case Meta(enumParam81):
                        var11 = enumParam81;
                    case Perk(enumParam82):
                        var11 = enumParam82;
                    case Skin(enumParam83):
                        var11 = enumParam83;
                    case Head(enumParam84):
                        var11 = enumParam84;
                    case Aspect(enumParam85):
                        var11 = enumParam85;
                    case BossRushStatueUnlock(enumParam86):
                        var11 = enumParam86;
                }
                item3._itemData = dataItem.byId.get(var11);
            }
            var5 = item3._itemData;
        }
        owner2.setAffectS(28, cast(var5.props.duration, Float), 0.0, null);
        var owner3: en.Hero = (cast this.owner : en.Hero);
        if (this.item == null) {
            var20 = null;
        } else {
            var item4: tool.InventItem = this.item;
            if (item4._itemData == null) {
                dataItem2 = Data.item;
                kind3 = item4.kind;
                switch (kind3) {
                    case Weapon(enumParam87):
                        var11 = enumParam87;
                    case Active(enumParam88):
                        var11 = enumParam88;
                    case Talisman(enumParam89):
                        var11 = enumParam89;
                    case BagItem(enumParam90):
                        var11 = enumParam90;
                    case __D_Passive:
                        var11 = null;
                    case Consumable(enumParam91):
                        var11 = enumParam91;
                    case PreciousLoot(enumParam92):
                        var11 = enumParam92;
                    case Meta(enumParam93):
                        var11 = enumParam93;
                    case Perk(enumParam94):
                        var11 = enumParam94;
                    case Skin(enumParam95):
                        var11 = enumParam95;
                    case Head(enumParam96):
                        var11 = enumParam96;
                    case Aspect(enumParam97):
                        var11 = enumParam97;
                    case BossRushStatueUnlock(enumParam98):
                        var11 = enumParam98;
                }
                item4._itemData = dataItem2.byId.get(var11);
            }
            var20 = item4._itemData;
        }
        owner3.setIntengible(true, var20.props.duration);
        var owner4: en.Hero = (cast this.owner : en.Hero);
        owner4.customStatuses.remove("affectIntangibleEnd");
        owner4.refreshIcons();
        (cast this.owner : en.Hero).heroSignals.attackDealtSignal.remove(this.onOwnerAttackResultDealt);
        super.doActive();
    }

    public override function kill(onActive: Bool): Void {
        var owner2: en.Hero = (cast this.owner : en.Hero);
        owner2.customStatuses.remove("affectIntangibleEnd");
        owner2.refreshIcons();
        (cast this.owner : en.Hero).heroSignals.attackDealtSignal.remove(this.onOwnerAttackResultDealt);
        super.kill(onActive);
    }

    public override function getCLID(): Int {
        return pow.DiverseDeck.DiverseDeckWatcher.__clid;
    }
}
