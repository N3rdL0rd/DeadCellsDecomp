// This file has been completely decompiled.
package tool.atk.atkTargets;

import libs.misc.Bresenham;
class HeroAttackTarget extends tool.atk.AttackTargetImpl<en.Hero> {
    public function new(parent: en.Hero) {
        super(parent);
    }

    public override function preAttack(atk: tool.atk.AttackData): Void {
        super.preAttack(atk);
    }

    public override function preHitResultUpdate(atk: tool.atk.AttackData): Void {
        if (atk.hitResult != HitResult.Miss && pr.Game.ME.hero.inventory.hasItem("ASP_Damned")) {
            atk.addTag(11);
        }
    }

    public override function updateHitResult(hitResult: HitResult, atk: tool.atk.AttackData): HitResult {
        if (this.parent.affects[3].length > 0) {
            var backpackShield: tool.Cooldown.Weapon = this.parent.weaponsManager.findInBackpack(tool.weap.BaseShield);
            if (backpackShield != null && !atk.hasTag(7) && this.parent.inventory.hasItem("P_Backpack_Shield") && this.parent.cd.fastCheck.exists(0)) {
                hitResult = HitResult.Block;
                this.parent.setAffectS(96, 0.016666666666666666, backpackShield.owner.getRelevantTierFor(backpackShield.item), null);
            } else {
                if (!atk.hasTag(9)) {
                    hitResult = HitResult.Miss;
                }
            }
        }
        return super.updateHitResult(hitResult, atk);
    }

    public override function computeBonusMul(atk: tool.atk.AttackData): Float {
        var dmgBonusMul: Float = super.computeBonusMul(atk);
        if (this.parent.affects[95].length > 0 && !atk.hasTag(27)) {
            var inf: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; } = Data.item.byId.get("DamageBuff");
            dmgBonusMul += cast(inf.props.prct, Float) * this.parent.countAffect(95);
        }
        var inventory2: tool.Inventory = this.parent.inventory;
        var var75: Int = 0;
        var nbWeapons2: Int = inventory2.nbWeapons;
        for (var24 in 0...nbWeapons2) {
            if (inventory2.getEquippedWeaponOn(var24) != null) {
                var equippedWeaponOn: tool.InventItem;
                equippedWeaponOn = inventory2.getEquippedWeaponOn(var24);
                var var25: Int;
                var25 = 0;
                var affixesLength: Int;
                affixesLength = equippedWeaponOn.affixes.length;
                for (var29 in 0...affixesLength) {
                    if (equippedWeaponOn.affixes[var29] == "DoubleDamage") {
                        var25++;
                    }
                }
                var75 += var25;
            }
        }
        var nbActives2: Int = inventory2.nbActives;
        for (var85 in 0...nbActives2) {
            if (inventory2.getActiveOn(var85) != null) {
                var activeOn: tool.InventItem;
                activeOn = inventory2.getActiveOn(var85);
                var var88: Int;
                var88 = 0;
                var affixesLength2: Int;
                affixesLength2 = activeOn.affixes.length;
                for (var92 in 0...affixesLength2) {
                    if (activeOn.affixes[var92] == "DoubleDamage") {
                        var88++;
                    }
                }
                var75 += var88;
            }
        }
        var var111: Int;
        if (inventory2.hasTalisman()) {
            var talisman: tool.InventItem = inventory2.getTalisman();
            var var101: Int = 0;
            var affixesLength3: Int = talisman.affixes.length;
            for (var105 in 0...affixesLength3) {
                if (talisman.affixes[var105] == "DoubleDamage") {
                    var101++;
                }
            }
            var111 = var101;
        } else {
            var111 = 0;
        }
        var n: Int = var75 + var111;
        if (n > 0) {
            var propsPrct2: Null<Float> = (cast Data.affix.byId.get("DoubleDamage") : { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; }).props.prct2;
            var var122: Float;
            if (propsPrct2 == null) {
                var122 = 0.0;
            } else {
                var typeof2: Type.ValueType;
                typeof2 = Type.typeof(propsPrct2);
                switch (typeof2) {
                    case TInt, TFloat:
                        var122 = cast(propsPrct2, Float);
                    case TBool:
                        var122 = (cast(propsPrct2, Bool) == true ? 1.0 : 0.0);
                    case TClass(var42):
                        if (var42 != hl.types.ArrayBase) {
                            if (var42 != String) {
                                var122 = 0.0;
                            } else {
                                var var33: String;
                                if (propsPrct2 == null) {
                                    var33 = null;
                                } else {
                                    var33 = Std.string(propsPrct2);
                                }
                                var122 = cast(Std.parseInt("0x" + var33.substr(1, 999)), Int);
                            }
                        } else {
                            var var45: Array<Float>;
                            var45 = cast cast propsPrct2;
                            if (var45.length == 1) {
                                if (!false && !Cdb.NO_RANDOM) {
                                    var var138: Float;
                                    var138 = var45[0];
                                    var var144: Float;
                                    if (null == null) {
                                        var144 = 0.9 + Math.random() * 0.20000000000000007;
                                    } else {
                                        var var149: Float;
                                        var149 = (null.seed * 16807.0) % 2147483647.0;
                                        null.seed = var149;
                                        var144 = 0.9 + ((Std.int(var149) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                    }
                                    var var161: Float;
                                    var161 = var138 * var144;
                                    var var174: Float;
                                    if (Type.typeof(var45[0]) == Type.ValueType.TInt) {
                                        var174 = Std.int((var161 > 0.0 ? var161 + 0.5 : (var161 < 0.0 ? var161 - 0.5 : 0.0)));
                                    } else {
                                        var174 = var161;
                                    }
                                    var122 = var174;
                                } else {
                                    var122 = var45[0];
                                }
                            } else {
                                if (false) {
                                    var122 = (var45[0] + var45[1]) * 0.5;
                                } else {
                                    if (null == null) {
                                        var var192: Float;
                                        var192 = var45[0];
                                        var122 = var192 + Math.random() * (var45[1] - var192);
                                    } else {
                                        var var208: Float;
                                        var208 = var45[0];
                                        var var216: Float;
                                        var216 = (null.seed * 16807.0) % 2147483647.0;
                                        null.seed = var216;
                                        var122 = var208 + ((Std.int(var216) & 1073741823) : Int) % 10007 / 10007.0 * (var45[1] - var208);
                                    }
                                }
                            }
                        }
                    default:
                        var122 = 0.0;
                }
            }
            dmgBonusMul += n * var122;
        }
        var inventory3: tool.Inventory = this.parent.inventory;
        var var248: Int = 0;
        var nbWeapons3: Int = inventory3.nbWeapons;
        for (var251 in 0...nbWeapons3) {
            if (inventory3.getEquippedWeaponOn(var251) != null) {
                var equippedWeaponOn2: tool.InventItem;
                equippedWeaponOn2 = inventory3.getEquippedWeaponOn(var251);
                var var254: Int;
                var254 = 0;
                var affixesLength4: Int;
                affixesLength4 = equippedWeaponOn2.affixes.length;
                for (var55 in 0...affixesLength4) {
                    if (equippedWeaponOn2.affixes[var55] == "QuadDamage") {
                        var254++;
                    }
                }
                var248 += var254;
            }
        }
        var nbActives3: Int = inventory3.nbActives;
        for (var264 in 0...nbActives3) {
            if (inventory3.getActiveOn(var264) != null) {
                var activeOn2: tool.InventItem;
                activeOn2 = inventory3.getActiveOn(var264);
                var var267: Int;
                var267 = 0;
                var affixesLength5: Int;
                affixesLength5 = activeOn2.affixes.length;
                for (var271 in 0...affixesLength5) {
                    if (activeOn2.affixes[var271] == "QuadDamage") {
                        var267++;
                    }
                }
                var248 += var267;
            }
        }
        var var290: Int;
        if (inventory3.hasTalisman()) {
            var talisman2: tool.InventItem = inventory3.getTalisman();
            var var280: Int = 0;
            var affixesLength6: Int = talisman2.affixes.length;
            for (var284 in 0...affixesLength6) {
                if (talisman2.affixes[var284] == "QuadDamage") {
                    var280++;
                }
            }
            var290 = var280;
        } else {
            var290 = 0;
        }
        n = var248 + var290;
        if (n > 0) {
            var propsPrct22: Null<Float> = (cast Data.affix.byId.get("QuadDamage") : { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; }).props.prct2;
            var var304: Float;
            if (propsPrct22 == null) {
                var304 = 0.0;
            } else {
                var typeof3: Type.ValueType;
                typeof3 = Type.typeof(propsPrct22);
                switch (typeof3) {
                    case TInt, TFloat:
                        var304 = cast(propsPrct22, Float);
                    case TBool:
                        var304 = (cast(propsPrct22, Bool) == true ? 1.0 : 0.0);
                    case TClass(var312):
                        if (var312 != hl.types.ArrayBase) {
                            if (var312 != String) {
                                var304 = 0.0;
                            } else {
                                var var58: String;
                                if (propsPrct22 == null) {
                                    var58 = null;
                                } else {
                                    var58 = Std.string(propsPrct22);
                                }
                                var304 = cast(Std.parseInt("0x" + var58.substr(1, 999)), Int);
                            }
                        } else {
                            var var316: Array<Float>;
                            var316 = cast cast propsPrct22;
                            if (var316.length == 1) {
                                if (!false && !Cdb.NO_RANDOM) {
                                    var var329: Float;
                                    var329 = var316[0];
                                    var var338: Float;
                                    if (null == null) {
                                        var338 = 0.9 + Math.random() * 0.20000000000000007;
                                    } else {
                                        var var343: Float;
                                        var343 = (null.seed * 16807.0) % 2147483647.0;
                                        null.seed = var343;
                                        var338 = 0.9 + ((Std.int(var343) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                    }
                                    var var356: Float;
                                    var356 = var329 * var338;
                                    var var372: Float;
                                    if (Type.typeof(var316[0]) == Type.ValueType.TInt) {
                                        var372 = Std.int((var356 > 0.0 ? var356 + 0.5 : (var356 < 0.0 ? var356 - 0.5 : 0.0)));
                                    } else {
                                        var372 = var356;
                                    }
                                    var304 = var372;
                                } else {
                                    var304 = var316[0];
                                }
                            } else {
                                if (false) {
                                    var304 = (var316[0] + var316[1]) * 0.5;
                                } else {
                                    if (null == null) {
                                        var var390: Float;
                                        var390 = var316[0];
                                        var304 = var390 + Math.random() * (var316[1] - var390);
                                    } else {
                                        var var406: Float;
                                        var406 = var316[0];
                                        var var414: Float;
                                        var414 = (null.seed * 16807.0) % 2147483647.0;
                                        null.seed = var414;
                                        var304 = var406 + ((Std.int(var414) & 1073741823) : Int) % 10007 / 10007.0 * (var316[1] - var406);
                                    }
                                }
                            }
                        }
                    default:
                        var304 = 0.0;
                }
            }
            dmgBonusMul += n * var304;
        }
        var inventory4: tool.Inventory = this.parent.inventory;
        var var447: Int = 0;
        var nbWeapons4: Int = inventory4.nbWeapons;
        for (var450 in 0...nbWeapons4) {
            if (inventory4.getEquippedWeaponOn(var450) != null) {
                var equippedWeaponOn3: tool.InventItem;
                equippedWeaponOn3 = inventory4.getEquippedWeaponOn(var450);
                var var453: Int;
                var453 = 0;
                var affixesLength7: Int;
                affixesLength7 = equippedWeaponOn3.affixes.length;
                for (var59 in 0...affixesLength7) {
                    if (equippedWeaponOn3.affixes[var59] == "Leech") {
                        var453++;
                    }
                }
                var447 += var453;
            }
        }
        var nbActives4: Int = inventory4.nbActives;
        for (var463 in 0...nbActives4) {
            if (inventory4.getActiveOn(var463) != null) {
                var activeOn3: tool.InventItem;
                activeOn3 = inventory4.getActiveOn(var463);
                var var466: Int;
                var466 = 0;
                var affixesLength8: Int;
                affixesLength8 = activeOn3.affixes.length;
                for (var470 in 0...affixesLength8) {
                    if (activeOn3.affixes[var470] == "Leech") {
                        var466++;
                    }
                }
                var447 += var466;
            }
        }
        var var489: Int;
        if (inventory4.hasTalisman()) {
            var talisman3: tool.InventItem = inventory4.getTalisman();
            var var479: Int = 0;
            var affixesLength9: Int = talisman3.affixes.length;
            for (var483 in 0...affixesLength9) {
                if (talisman3.affixes[var483] == "Leech") {
                    var479++;
                }
            }
            var489 = var479;
        } else {
            var489 = 0;
        }
        n = var447 + var489;
        if (n > 0) {
            var propsPrct23: Null<Float> = (cast Data.affix.byId.get("Leech") : { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; }).props.prct2;
            var var503: Float;
            if (propsPrct23 == null) {
                var503 = 0.0;
            } else {
                var typeof4: Type.ValueType;
                typeof4 = Type.typeof(propsPrct23);
                switch (typeof4) {
                    case TInt, TFloat:
                        var503 = cast(propsPrct23, Float);
                    case TBool:
                        var503 = (cast(propsPrct23, Bool) == true ? 1.0 : 0.0);
                    case TClass(var511):
                        if (var511 != hl.types.ArrayBase) {
                            if (var511 != String) {
                                var503 = 0.0;
                            } else {
                                var var61: String;
                                if (propsPrct23 == null) {
                                    var61 = null;
                                } else {
                                    var61 = Std.string(propsPrct23);
                                }
                                var503 = cast(Std.parseInt("0x" + var61.substr(1, 999)), Int);
                            }
                        } else {
                            var var515: Array<Float>;
                            var515 = cast cast propsPrct23;
                            if (var515.length == 1) {
                                if (!false && !Cdb.NO_RANDOM) {
                                    var var528: Float;
                                    var528 = var515[0];
                                    var var537: Float;
                                    if (null == null) {
                                        var537 = 0.9 + Math.random() * 0.20000000000000007;
                                    } else {
                                        var var542: Float;
                                        var542 = (null.seed * 16807.0) % 2147483647.0;
                                        null.seed = var542;
                                        var537 = 0.9 + ((Std.int(var542) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                    }
                                    var var555: Float;
                                    var555 = var528 * var537;
                                    var var571: Float;
                                    if (Type.typeof(var515[0]) == Type.ValueType.TInt) {
                                        var571 = Std.int((var555 > 0.0 ? var555 + 0.5 : (var555 < 0.0 ? var555 - 0.5 : 0.0)));
                                    } else {
                                        var571 = var555;
                                    }
                                    var503 = var571;
                                } else {
                                    var503 = var515[0];
                                }
                            } else {
                                if (false) {
                                    var503 = (var515[0] + var515[1]) * 0.5;
                                } else {
                                    if (null == null) {
                                        var var589: Float;
                                        var589 = var515[0];
                                        var503 = var589 + Math.random() * (var515[1] - var589);
                                    } else {
                                        var var605: Float;
                                        var605 = var515[0];
                                        var var613: Float;
                                        var613 = (null.seed * 16807.0) % 2147483647.0;
                                        null.seed = var613;
                                        var503 = var605 + ((Std.int(var613) & 1073741823) : Int) % 10007 / 10007.0 * (var515[1] - var605);
                                    }
                                }
                            }
                        }
                    default:
                        var503 = 0.0;
                }
            }
            dmgBonusMul += n * var503;
        }
        return dmgBonusMul;
    }

    public override function computeReduceMul(atk: tool.atk.AttackData): Float {
        var dmgReduceMul: Float = super.computeReduceMul(atk);
        var reduce: Float = this.parent.inventory.getDamageReduction();
        if (this.parent.affects[53].length > 0) {
            reduce += cast((cast Data.affix.byId.get("DeployedResist") : { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; }).props.prct, Float);
        }
        var var47: Entity;
        if (atk.carrier != null) {
            var47 = atk.carrier;
        } else {
            var47 = atk.source;
        }
        if (var47 != null) {
            var var49: Entity;
            if (atk.carrier != null) {
                var49 = atk.carrier;
            } else {
                var49 = atk.source;
            }
            if (Std.is(var49, en.Bullet)) {
                var inventory2: tool.Inventory;
                inventory2 = this.parent.inventory;
                var var54: Int;
                var54 = 0;
                var nbWeapons2: Int;
                nbWeapons2 = inventory2.nbWeapons;
                for (var24 in 0...nbWeapons2) {
                    if (inventory2.getEquippedWeaponOn(var24) != null) {
                        var equippedWeaponOn: tool.InventItem;
                        equippedWeaponOn = inventory2.getEquippedWeaponOn(var24);
                        var var25: Int;
                        var25 = 0;
                        var affixesLength: Int;
                        affixesLength = equippedWeaponOn.affixes.length;
                        for (var29 in 0...affixesLength) {
                            if (equippedWeaponOn.affixes[var29] == "BulletArmor") {
                                var25++;
                            }
                        }
                        var54 += var25;
                    }
                }
                var nbActives2: Int;
                nbActives2 = inventory2.nbActives;
                for (var64 in 0...nbActives2) {
                    if (inventory2.getActiveOn(var64) != null) {
                        var activeOn: tool.InventItem;
                        activeOn = inventory2.getActiveOn(var64);
                        var var67: Int;
                        var67 = 0;
                        var affixesLength2: Int;
                        affixesLength2 = activeOn.affixes.length;
                        for (var71 in 0...affixesLength2) {
                            if (activeOn.affixes[var71] == "BulletArmor") {
                                var67++;
                            }
                        }
                        var54 += var67;
                    }
                }
                var var90: Int;
                if (inventory2.hasTalisman()) {
                    var talisman: tool.InventItem;
                    talisman = inventory2.getTalisman();
                    var var80: Int;
                    var80 = 0;
                    var affixesLength3: Int;
                    affixesLength3 = talisman.affixes.length;
                    for (var84 in 0...affixesLength3) {
                        if (talisman.affixes[var84] == "BulletArmor") {
                            var80++;
                        }
                    }
                    var90 = var80;
                } else {
                    var90 = 0;
                }
                var n: Int;
                n = var54 + var90;
                reduce += cast((cast Data.affix.byId.get("BulletArmor") : { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; }).props.prct, Float) * n;
            }
        }
        var var33: Float;
        if (reduce > 0.3) {
            var33 = 0.3;
        } else {
            var33 = reduce;
        }
        var var106: Float = dmgReduceMul * (1.0 - var33);
        dmgReduceMul = var106;
        if (this.parent.affects[117].length > 0) {
            dmgReduceMul = var106 * (1.0 - cast((cast Data.item.byId.get("P_DmgRevenge") : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }).props.prct2, Float));
        }
        var inf: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        if (this.parent.affects[134].length > 0) {
            inf = Data.item.byId.get("P_DeathShield");
            var reduc: Float = 0.0;
            for (stck in (cast this.parent.affects[134] : Array<{ var a: Int; var t: Float; var uniqId: Int; var val: Float; }>)) {
                reduc += stck.val;
            }
            var var158: Float = 1.0 - reduc;
            var var162: Float = 1.0 - cast(inf.props.prct2, Float);
            dmgReduceMul *= (var158 < var162 ? var162 : (var158 > 1.0 ? 1.0 : var158));
        }
        if (this.parent.inventory.hasItem("ASP_GottaGoFast") && this.parent.hasAnySpeedBuff()) {
            inf = Data.item.byId.get("ASP_GottaGoFast");
            dmgReduceMul *= 1.0 - cast(inf.props.prct, Float);
        }
        return dmgReduceMul;
    }

    public override function computeDamageCap(atk: tool.atk.AttackData): Float {
        if (atk.hasTag(19)) {
            if (this.parent.inventory.hasItem("P_Traps")) {
                var inf: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
                inf = Data.item.byId.get("P_Traps");
                this.parent.setAffectS(72, cast(inf.props.duration, Float));
                return this.parent.maxLife * cast(inf.props.prct, Float);
            }
            return this.parent.maxLife * 0.3;
        }
        if (atk.dmgType == DamageType.Fall) {
            return this.parent.maxLife * 0.15;
        }
        return super.computeDamageCap(atk);
    }

    public override function computeDamageNegation(atk: tool.atk.AttackData): Float {
        var negDmg: Float = 0.0;
        if (this.parent.inventory.hasItem("P_U28_PerkGoldShield") && atk.isSuccess() && !atk.hasTag(27) && !atk.hasTag(8) && this.parent.curseCounter <= 0) {
            var inf: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; } = Data.item.byId.get("P_U28_PerkGoldShield");
            var goldToLoose: Float = cast(inf.props.count, Int) * (atk.finalDmg / this.parent.maxLife * 100.0);
            if (goldToLoose > 0.0) {
                this.parent.heroSignals.attackReceivedSignal.dispatch(atk);
                if (!atk.hasTag(16)) {
                    this.parent.resetKillCount();
                }
                this.parent.removeFlawlessLoot(atk);
                this.parent.checkCursedWeaponHit(atk);
                if (atk.source != null && Std.is(atk.source, en.LevelTrap)) {
                    var gameData: tool.GameData;
                    gameData = this.parent._level.game.data;
                    gameData.trapHitCount++;
                }
                if (this.parent._level.game.data.money > 0) {
                    var var101: Float;
                    var101 = this.parent._level.game.data.money / goldToLoose;
                    var ratio: Float;
                    ratio = (var101 < 0.0 ? 0.0 : (var101 > 1.0 ? 1.0 : var101));
                    var canhitFeedback: Bool;
                    canhitFeedback = atk.dmgType != DamageType.Poison && atk.dmgType != DamageType.Fire && atk.dmgType != DamageType.Fall;
                    if (this.parent._level.game.data.money < goldToLoose) {
                        var damageGoldFactor: Float;
                        damageGoldFactor = this.parent._level.game.data.money / goldToLoose;
                        negDmg = atk.finalDmg * damageGoldFactor;
                        this.parent.substractMoney(this.parent._level.game.data.money);
                    } else {
                        if (canhitFeedback) {
                            Boot.ME.slowMo(0.35, 0.5, false, null);
                            this.parent._level.lAudio.playEventOn((cast hxd.Res.get_loader().loadCache("sfx/env/explode.wav", hxd.res.Sound) : hxd.res.Sound), this.parent, null, null, null);
                        }
                        this.parent.onHitGlobalShield(atk);
                        this.parent.substractMoney(Math.ceil(goldToLoose));
                        negDmg = atk.finalDmg;
                    }
                    if (atk.source != null && canhitFeedback) {
                        var parent2: en.Hero;
                        parent2 = this.parent;
                        var parent3: en.Hero;
                        parent3 = this.parent;
                        this.parent._level.fx.smokeBomb((parent2.cx + parent2.xr) * 24.0, (parent3.cy + parent3.yr) * 24.0 - parent3.hei * 0.5, 48.0, cast(inf.props.color, Int), 1, ratio / 2.0);
                        this.parent._level.viewport.shakeS(ratio / 2.0, ratio / 2.0, 0.3);
                        var var185: Null<Float>;
                        var185 = 0.17;
                        var var188: Null<Float>;
                        var188 = ratio / 10.0;
                        if (var188 == null) {
                            var188 = 0.1;
                        }
                        if (var185 == null) {
                            var185 = 0.35;
                        }
                        this.parent._level.fx.customMask(cast(inf.props.color, Int), cast(var185, Float), 0.04, cast(var188, Float), cast(var188, Float) * 1.5, null);
                    }
                }
            }
        }
        return negDmg;
    }

    public override function postHitResultUpdate(atk: tool.atk.AttackData): Void {
        super.postHitResultUpdate(atk);
        if ((atk.hasTag(18) || atk.source != null && atk.carrier == null && !atk.hasTag(14) && !atk.hasTag(29)) && this.parent.inventory.hasEquipedAffix("IceArmor") && atk.hitResult != HitResult.Miss && !atk.hasTag(27)) {
            var f: Float = this.parent.getDiminishingFactor(19, 2, 5, null);
            atk.source.setAffectS(23, cast((cast Data.affix.byId.get("IceArmor") : { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; }).props.duration, Float) * f);
        }
        if (atk.isSuccess()) {
            var var27: Bool;
            if (atk.hitResult != HitResult.Partial && !atk.hasTag(6) && atk.source != null) {
                if (atk.source.affects[115].length > 0) {
                    var parent3: en.Hero;
                    parent3 = this.parent;
                    var27 = !(parent3._level.game.data.heroInfection >= parent3.getInfectionMax());
                } else {
                    var27 = false;
                }
            } else {
                var27 = false;
            }
            var cdInst: tool.Cooldown.CdInst;
            var var112: Bool;
            if (var27) {
                var cd2: tool.Cooldown;
                cd2 = this.parent.cd;
                var cd3: tool.Cooldown;
                cd3 = this.parent.cd;
                var var90: Float;
                var90 = cast(this.parent.getInfectionTickLimitS(), Float) * cd3.baseFps;
                var var34: Bool;
                if (cd2.fastCheck.exists(-1761607680)) {
                    var34 = true;
                } else {
                    var var94: Float;
                    var94 = Math.ffloor(var90 * 1000.0) / 1000.0;
                    var get2: tool.Cooldown.CdInst;
                    get2 = cd2.fastCheck.get(-1761607680);
                    if (get2 == null || !(var94 < get2.frames) || !false) {
                        if (var94 <= 0.0 && get2 != null) {
                            if (get2 != null) {
                                cd2.cdList.remove(get2);
                                get2.frames = 0.0;
                                cd2.fastCheck.remove(get2.k);
                            }
                        } else {
                            if (get2 != null) {
                                get2.frames = var94;
                            } else {
                                cdInst = new tool.Cooldown.CdInst(-1761607680, var94);
                                cd2.fastCheck.set(-1761607680, cdInst);
                                cd2.cdList.push(cdInst);
                            }
                        }
                    }
                    var34 = false;
                }
                var112 = !var34;
            } else {
                var112 = false;
            }
            if (var112) {
                this.parent.addInfection(cast((cast Data.truelle.byId.get("MobHitAddInfection") : { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; }).value1, Float), null, null);
            }
            if ((atk.hasTag(18) || atk.source != null && atk.carrier == null && !atk.hasTag(14) && !atk.hasTag(29)) && this.parent.inventory.hasEquipedAffix("PoisonSkin") && atk.source.canBeHitBy(this.parent) && !atk.hasTag(27)) {
                var atkSource: Entity;
                atkSource = atk.source;
                var propsDuration2: Null<Float>;
                propsDuration2 = (cast Data.affix.byId.get("PoisonSkin") : { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; }).props.duration;
                var propsDps2: Null<Int>;
                propsDps2 = (cast Data.affix.byId.get("PoisonSkin") : { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; }).props.dps;
                var parent4: en.Hero;
                parent4 = this.parent;
                var brutalityTier3: Int;
                brutalityTier3 = parent4.brutalityTier;
                var survivalTier3: Int;
                survivalTier3 = parent4.survivalTier;
                var tacticTier3: Int;
                tacticTier3 = parent4.tacticTier;
                var var43: Int;
                if (tacticTier3 < survivalTier3) {
                    var43 = survivalTier3;
                } else {
                    var43 = tacticTier3;
                }
                var var156: Float;
                var156 = cast(propsDuration2, Float);
                var var45: Int;
                if (var43 < brutalityTier3) {
                    var45 = brutalityTier3;
                } else {
                    var45 = var43;
                }
                var scaleHeroValueToTier2: Float;
                scaleHeroValueToTier2 = Const.scaleHeroValueToTier(propsDps2, var45);
                atkSource.setAffectS(90, var156, scaleHeroValueToTier2, null);
            }
            if (this.parent.inventory.hasEquipedAffix("PoisonSkinArea")) {
                var inf1: { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; };
                inf1 = Data.affix.byId.get("PoisonSkinArea");
                Bresenham.iterateDisc(this.parent.cx, this.parent.cy, Std.int(cast(inf1.props.radius, Float)), (this_, x) -> {
        var var17: Int;
        var var23: Int;
        if (this.parent.sightCheckCase(this_, x, false, null) && Std.random(100) < 66) {
            var var12: pr.Level = this.parent._level;
            var var30: Float = 0.7 + Math.random() * 0.5;
            var parent2: en.Hero = this.parent;
            var brutalityTier2: Int = parent2.brutalityTier;
            var survivalTier2: Int = parent2.survivalTier;
            var tacticTier2: Int = parent2.tacticTier;
            if (tacticTier2 < survivalTier2) {
                var17 = survivalTier2;
            } else {
                var17 = tacticTier2;
            }
            var cdInst: Float = var30 * cast(inf1.props.aoeDuration, Float);
            var propsDuration: Float = cast(inf1.props.duration, Float);
            var propsDps: Null<Int> = inf1.props.dps;
            if (var17 < brutalityTier2) {
                var23 = brutalityTier2;
            } else {
                var23 = var17;
            }
            var12.addAreaAffectS(this_, x, cdInst, 90, propsDuration, Const.scaleHeroValueToTier(propsDps, var23), null);
        }
        return;
    });
            }
            if (this.parent != null && this.parent.inventory.hasItem("P_U28_PerkGoldPerDamage")) {
                var inf: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
                inf = Data.item.byId.get("P_U28_PerkGoldPerDamage");
                var var198: Int;
                var198 = Math.ceil((atk.finalDmg - this.parent.bonusLife) * cast(inf.props.duration, Float));
                var goldToGain: Int;
                goldToGain = (var198 < 0 ? 0 : (var198 > 99999 ? 99999 : var198));
                this.parent.addMoney(goldToGain, true);
            }
        }
    }
}
