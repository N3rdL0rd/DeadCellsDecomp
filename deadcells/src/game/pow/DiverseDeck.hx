// This file has been completely decompiled.
package pow;

import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;
import tool.Weapon;
import en.Active;

class DiverseDeckBase extends PassivePower {
    public var deckOrder: Array<String> = ["DiverseDeckJuggernaut", "DiverseDeckCatalyst", "DiverseDeckElectro", "DiverseDeckWatcher"];

    public function new(o: Entity, i: tool.InventItem) {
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
        var itemData;
        if (this.item == null) {
            itemData = null;
        } else {
            var item: tool.InventItem = this.item;
            itemData = item.getItemData();
        }
        return itemData.id;
    }

    public override function doActive(): Void {
        super.doActive();
        var newItem: tool.InventItem = this.getNextItem();
        this.owner._level.game.hero.transformInventoryItem(this.item, newItem);
        var r = newItem.getItemData();
        (cast this.owner : en.Hero).startCooldownForItem(newItem, r.castCD);
        this.owner._level.lAudio.playEvent(hxd.Res.sfx.active.card_slaythespire_use, null, null, null);
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var cd2: tool.Cooldown = this.cd;
        var frames: Float = 0.1 * this.cd.baseFps;
        var flag: Bool;
        if (cd2.has("shine")) {
            flag = true;
        } else {
            cd2.setF("shine", frames, false);
            flag = false;
        }
        if (!flag) {
            var fx2: Fx = this.owner._level.fx;
            var gameHero: en.Hero = this.owner._level.game.hero;
            var gameHeroCellX: Float = gameHero.cx + gameHero.xr;
            var gameHero2: en.Hero = this.owner._level.game.hero;
            var gameHeroCenterY: Float = (gameHero2.cy + gameHero2.yr) * 24.0 - gameHero2.hei * 0.5;
            var itemData: Rows.ItemRow2;
            if (this.item == null) {
                itemData = null;
            } else {
                var item: tool.InventItem;
                item = this.item;
                itemData = (cast item.getItemData());
            }
            fx2.diverseDeckShine(gameHeroCellX * 24.0, gameHeroCenterY, cast(itemData.props.color, Int), this.owner._level.game.hero);
        }
    }

    public function getBestClosestTarget(): en.Mob {
        var dh: tool.DecisionHelper<en.Mob> = new tool.DecisionHelper<en.Mob>((cast (cast this.owner._level.entitiesByClass.get(32068) : Array<en.Mob>) : Array<en.Mob>));
        dh.remove(function(element1) {
            var flag: Bool;
            if (element1.life > 0 && !element1.destroyed && element1._targetable && this.owner.isOpponent(element1) && element1.canBeDetected()) {
                var viewport: Viewport = this.owner._level.viewport;
                var dx: Float = (element1.cx + element1.xr) * 24.0 - viewport.x;
                var flag2: Bool;
                if ((dx < 0.0 ? -dx : dx) <= (viewport.wid >> 1 : Float)) {
                    var dy: Float = (element1.cy + element1.yr) * 24.0 - element1.hei * 0.5 - viewport.y;
                    flag2 = (dy < 0.0 ? -dy : dy) <= (viewport.hei >> 1 : Float);
                } else {
                    flag2 = false;
                }
                flag = !flag2;
            } else {
                flag = true;
            }
            return flag || !element1.canBeHitBy(this.owner);
        });
        dh.score(function(element2) {
            var owner2: Entity = this.owner;
            return owner2.dir == ((element2 == null ? owner2.dir : ((owner2.cx + owner2.xr) * 24.0 > (element2.cx + element2.xr) * 24.0 ? -1 : 1))) ? 2.0 : 0.0;
        });
        dh.score(function(element3) {
            var owner3: Entity = this.owner;
            return element3.dir == ((owner3 == null ? element3.dir : ((element3.cx + element3.xr) * 24.0 > (owner3.cx + owner3.xr) * 24.0 ? -1 : 1))) ? 2.0 : 0.0;
        });
        dh.score(function(element4) return element4.getLifeRatio() * 3.0);
        dh.score(function(element5) return element5.isSideKick() ? -10.0 : 0.0);
        dh.score(function(element6) return element6.elite ? 10.0 : 0.0);
        dh.score(function(element7) return element7.aTarget == this.owner ? 5.0 : 0.0);
        dh.score(function(element8) {
            if (element8._infos == null) {
                element8._infos = Data.mob.byId.get(element8.type);
            }
            var life: Dynamic = element8._infos.life;
            var rand: libs.Rand;
            rand = null;
            var flag3: Bool;
            flag3 = false;
            var life3: Float;
            if (life == null) {
                life3 = 0.0;
            } else {
                switch (Type.typeof(life)) {
                    case TInt, TFloat:
                        life3 = cast(life, Float);
                    case TBool:
                        life3 = (cast(life, Bool) == true ? 1.0 : 0.0);
                    case TClass(var37):
                        if (var37 != hl.types.ArrayBase) {
                            if (var37 != String) {
                                life3 = 0.0;
                            } else {
                                life3 = cast(Std.parseInt("0x" + ((life == null ? null : Std.string(life))).substr(1, 999)), Int);
                            }
                        } else {
                            var life4: Array<Float> = life;
                            if (life4.length == 1) {
                                if (flag3 || Cdb.NO_RANDOM) {
                                    life3 = life4[0];
                                } else {
                                    var rand: Float = life4[0] * (rand == null ? 0.9 + Math.random() * 0.20000000000000007 : 0.9 + rand.rand() * 0.20000000000000007);
                                    life3 = ((Type.typeof(life4[0]) == Type.ValueType.TInt ? Std.int((rand > 0.0 ? rand + 0.5 : (rand < 0.0 ? rand - 0.5 : 0.0))) : rand));
                                }
                            } else {
                                if (flag3) {
                                    life3 = (life4[0] + life4[1]) * 0.5;
                                } else {
                                    if (rand == null) {
                                        var life5: Float = life4[0];
                                        var life6: Float;
                                        life6 = life4[1];
                                        life3 = life5 + Math.random() * (life6 - life5);
                                    } else {
                                        var life7: Float = life4[0];
                                        life3 = life7 + rand.rand() * (life4[1] - life7);
                                    }
                                }
                            }
                        }
                    default:
                        life3 = 0.0;
                }
            }
            return life3 / 50.0;
        });
        dh.score(function(element9) {
            var owner4: Entity = this.owner;
            var dist: Float;
            if (owner4 == null) {
                dist = 99999.0;
            } else {
                var distSq: Float;
                if (owner4 == null) {
                    distSq = 99999.0;
                } else {
                    var dx: Float = element9.cx + element9.xr - (owner4.cx + owner4.xr);
                    var elementCenterY: Float = element9.cy + element9.yr - 0.020833333333333332 * element9.hei - (owner4.cy + owner4.yr - 0.020833333333333332 * owner4.hei);
                    distSq = dx * dx + elementCenterY * elementCenterY;
                }
                dist = Math.sqrt(distSq);
            }
            return -dist * 5.0;
        });
        dh.score(function(element10) return (element10.affects[28].length <= 0 ? (element10.affects[5].length > 0 ? -300.0 : 0.0) : -300.0));
        dh.score(function(element11) return (element11.affects[23].length <= 0 ? (element11.affects[8].length > 0 ? -2.0 : 0.0) : -2.0));
        return dh.getBest();
    }
}

class DiverseDeckJuggernaut extends pow.DiverseDeck.DiverseDeckBase {
    public function new(o: Entity, i: tool.InventItem) {
        var itemData;
        super(o, i);
        if ((cast this.owner : en.Hero) != null) {
            (cast this.owner : en.Hero).removeAllAffects(125);
            (cast this.owner : en.Hero).heroSignals.perfectParrySignal.add(this.onOwnerPerfectParry, null, null, null);
        }
        var maxLife: Int = (cast this.owner : en.Hero).maxLife;
        if (this.item == null) {
            itemData = null;
        } else {
            var item: tool.InventItem = this.item;
            itemData = item.getItemData();
        }
        this.addBonusLife(Math.ceil(maxLife * cast(itemData.props.prct2, Float)), 99999.0);
    }

    public override function onDispose(): Void {
        super.onDispose();
        if ((cast this.owner : en.Hero) != null) {
            (cast this.owner : en.Hero).heroSignals.perfectParrySignal.remove(this.onOwnerPerfectParry);
        }
    }

    public override function doActive(): Void {
        var itemData;
        var item: tool.InventItem;
        var e: en.Mob = super.getBestClosestTarget();
        if (e != null) {
            var offset: Array<Int> = [50, Std.int(-this.owner.hei * 0.5)];
            this.owner._level.fx.playWeaponFx(this.owner, "fxShieldBlast", 1.0, offset, null, null);
            var owner: en.Hero = (cast this.owner : en.Hero);
            var bonusLife: Int = (cast this.owner : en.Hero).bonusLife;
            if (this.item == null) {
                itemData = null;
            } else {
                item = this.item;
                itemData = item.getItemData();
            }
            var scale: Float = this.getScale(cast(itemData.props.power, Float));
            var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHero(owner, bonusLife * scale * 0.5, 1);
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
        super.doPassive();
        var maxLife: Int = (cast this.owner : en.Hero).maxLife;
        var itemData: Rows.ItemRow2;
        var enumParam: String;
        if (this.item == null) {
            itemData = null;
        } else {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem = Data.item;
                var kind2: tool.InventItemKind;
                kind2 = item3.kind;
                switch (kind2) {
                    case Weapon(id):
                        enumParam = id;
                    case Active(id):
                        enumParam = id;
                    case Talisman(id):
                        enumParam = id;
                    case BagItem(id):
                        enumParam = id;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(id):
                        enumParam = id;
                    case PreciousLoot(id):
                        enumParam = id;
                    case Meta(id):
                        enumParam = id;
                    case Perk(id):
                        enumParam = id;
                    case Skin(id):
                        enumParam = id;
                    case Head(id):
                        enumParam = id;
                    case Aspect(id):
                        enumParam = id;
                    case BossRushStatueUnlock(id):
                        enumParam = id;
                }
                item3._itemData = dataItem.byId.get(enumParam);
            }
            itemData = (cast item3._itemData);
        }
        var toAddBonusLife: Int = Math.ceil(maxLife * cast(itemData.props.prct3, Float));
        if (toAddBonusLife > 0) {
            var duration: Float;
            if (this.item.hasAffix("Legendary")) {
                duration = 99999.0;
            } else {
                var itemData2: Rows.ItemRow2;
                if (this.item == null) {
                    itemData2 = null;
                } else {
                    var item4: tool.InventItem;
                    item4 = this.item;
                    if (item4._itemData == null) {
                        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
                        dataItem2 = Data.item;
                        var kind3: tool.InventItemKind;
                        kind3 = item4.kind;
                        switch (kind3) {
                            case Weapon(id):
                                enumParam = id;
                            case Active(id):
                                enumParam = id;
                            case Talisman(id):
                                enumParam = id;
                            case BagItem(id):
                                enumParam = id;
                            case __D_Passive:
                                enumParam = null;
                            case Consumable(id):
                                enumParam = id;
                            case PreciousLoot(id):
                                enumParam = id;
                            case Meta(id):
                                enumParam = id;
                            case Perk(id):
                                enumParam = id;
                            case Skin(id):
                                enumParam = id;
                            case Head(id):
                                enumParam = id;
                            case Aspect(id):
                                enumParam = id;
                            case BossRushStatueUnlock(id):
                                enumParam = id;
                        }
                        item4._itemData = dataItem2.byId.get(enumParam);
                    }
                    itemData2 = (cast item4._itemData);
                }
                duration = cast(itemData2.props.duration2, Float);
            }
            this.addBonusLife(toAddBonusLife, duration);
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
        var aBaseDmg2: Float;
        var rangeRng: libs.Rand = null;
        var rangeDeterministic: Bool = false;
        if (aBaseDmg == null) {
            aBaseDmg2 = 0.0;
        } else {
            var typeof: Type.ValueType = Type.typeof(aBaseDmg);
            switch (typeof) {
                case TInt, TFloat:
                    aBaseDmg2 = cast(aBaseDmg, Float);
                case TBool:
                    aBaseDmg2 = (cast(aBaseDmg, Bool) == true ? 1.0 : 0.0);
                case TClass(var38):
                    if (var38 != hl.types.ArrayBase) {
                        if (var38 != String) {
                            aBaseDmg2 = 0.0;
                        } else {
                            var aBaseDmg3: String = (aBaseDmg == null ? null : Std.string(aBaseDmg));
                            enumParam = aBaseDmg3.substr(1, 999);
                            aBaseDmg2 = cast(Std.parseInt("0x" + enumParam), Int);
                        }
                    } else {
                        var aBaseDmg4: Array<Float>;
                        aBaseDmg4 = aBaseDmg;
                        if (aBaseDmg4.length == 1) {
                            if (!rangeDeterministic && !Cdb.NO_RANDOM) {
                                var aBaseDmg5: Float;
                                aBaseDmg5 = aBaseDmg4[0];
                                var value: Float;
                                if (rangeRng == null) {
                                    value = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    var seed: Float;
                                    seed = (rangeRng.seed * 16807.0) % 2147483647.0;
                                    rangeRng.seed = seed;
                                    value = 0.9 + ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                }
                                var value2: Float;
                                value2 = aBaseDmg5 * value;
                                var aBaseDmg: Float = (Type.typeof(aBaseDmg4[0]) == Type.ValueType.TInt ? Std.int((value2 > 0.0 ? value2 + 0.5 : (value2 < 0.0 ? value2 - 0.5 : 0.0))) : value2);
                                aBaseDmg2 = aBaseDmg;
                            } else {
                                aBaseDmg2 = aBaseDmg4[0];
                            }
                        } else {
                            if (rangeDeterministic) {
                                aBaseDmg2 = (aBaseDmg4[0] + aBaseDmg4[1]) * 0.5;
                            } else {
                                if (rangeRng == null) {
                                    var aBaseDmg6: Float;
                                    aBaseDmg6 = aBaseDmg4[0];
                                    var rangeUpper: Float = aBaseDmg4[1];
                                    aBaseDmg2 = aBaseDmg6 + Math.random() * (rangeUpper - aBaseDmg6);
                                } else {
                                    var aBaseDmg7: Float;
                                    aBaseDmg7 = aBaseDmg4[0];
                                    var seed2: Float;
                                    seed2 = (rangeRng.seed * 16807.0) % 2147483647.0;
                                    rangeRng.seed = seed2;
                                    aBaseDmg2 = aBaseDmg7 + ((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0 * (aBaseDmg4[1] - aBaseDmg7);
                                }
                            }
                        }
                    }
                default:
                    aBaseDmg2 = 0.0;
            }
        }
        var itemData3: Rows.ItemRow2;
        if (this.item == null) {
            itemData3 = null;
        } else {
            var item5: tool.InventItem = this.item;
            if (item5._itemData == null) {
                var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem3 = Data.item;
                var kind4: tool.InventItemKind;
                kind4 = item5.kind;
                switch (kind4) {
                    case Weapon(id):
                        enumParam = id;
                    case Active(id):
                        enumParam = id;
                    case Talisman(id):
                        enumParam = id;
                    case BagItem(id):
                        enumParam = id;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(id):
                        enumParam = id;
                    case PreciousLoot(id):
                        enumParam = id;
                    case Meta(id):
                        enumParam = id;
                    case Perk(id):
                        enumParam = id;
                    case Skin(id):
                        enumParam = id;
                    case Head(id):
                        enumParam = id;
                    case Aspect(id):
                        enumParam = id;
                    case BossRushStatueUnlock(id):
                        enumParam = id;
                }
                item5._itemData = dataItem3.byId.get(enumParam);
            }
            itemData3 = (cast item5._itemData);
        }
        ar.overrideBaseDamage(aBaseDmg2 * cast(itemData3.props.prct, Float));
        ar.setTag(25, false);
        ar.setTag(13, a.hasTag(13));
        ar.setTag(1, a.hasTag(1));
        ar.addTag(2);
        ar.sourceItem = this.item;
        tool.atk.AttackUtils.hit(ar, a.lastHitTarget);
    }

    public function getScale(scalingMul: Float): Float {
        var itemData;
        var tier: Int = this.owner.getRelevantTierFor(this.item);
        var scale: Float = 1.0 + scalingMul * (tier - 1);
        if (this.item == null) {
            itemData = null;
        } else {
            var item: tool.InventItem = this.item;
            itemData = item.getItemData();
        }
        var commonPropsScaledValueCap: Float = cast(itemData.commonProps.scaledValueCap, Float);
        var scale2: Float;
        if (scale < 0.0) {
            scale2 = 0.0;
        } else if (commonPropsScaledValueCap < scale) {
            scale2 = commonPropsScaledValueCap;
        } else {
            scale2 = scale;
        }
        return scale2;
    }

    public function addBonusLife(amount: Float, duration: Float): Void {
        var offset: Array<Int> = [0, Std.int(-this.owner.hei * 0.5)];
        this.owner._level.fx.playWeaponFx(this.owner, "fxShield", offset, null, null);
        this.owner.setAffectS(125, duration, amount, null);
    }
}

class DiverseDeckCatalyst extends pow.DiverseDeck.DiverseDeckBase {
    public function new(o: Entity, i: tool.InventItem) {
        super(o, i);
        (cast this.owner : en.Hero).setAffectS(82, 99999.0);
        var owner: en.Hero = (cast this.owner : en.Hero);
        owner.customStatuses.remove("affectMortalPoisonMax");
        owner.refreshIcons();
        owner.customStatuses.push("affectMortalPoisonMax");
        owner.refreshIcons();
    }

    public override function doActive(): Void {
        var totalDamage: Float = 0.0;
        for (mob in (cast this.owner._level.entitiesByClass.get(32068) : Array<en.Mob>)) {
            var owner: en.Hero;
            owner = (cast this.owner : en.Hero);
            var dist: Float;
            if (mob == null) {
                dist = 99999.0;
            } else {
                var distSq: Float;
                if (mob == null) {
                    distSq = 99999.0;
                } else {
                    var rpHalf = 0.020833333333333332;
                    var dx: Float;
                    dx = owner.cx + owner.xr - (mob.cx + mob.xr);
                    var ownerCenterY: Float;
                    ownerCenterY = owner.cy + owner.yr - rpHalf * owner.hei - (mob.cy + mob.yr - rpHalf * mob.hei);
                    distSq = dx * dx + ownerCenterY * ownerCenterY;
                }
                dist = Math.sqrt(distSq);
            }
            var itemData: Rows.ItemRow2;
            if (this.item == null) {
                itemData = null;
            } else {
                var item3: tool.InventItem;
                item3 = this.item;
                itemData = (cast item3.getItemData());
            }
            if (cast(itemData.props.distance, Float) >= dist) {
                var paramEffects = mob.getAllAffects();
                var higherDamageType: Null<Int>;
                higherDamageType = null;
                var higherDamage: Float;
                higherDamage = 0.0;
                if (paramEffects != null) {
                    for (effectList in paramEffects) {
                        if (effectList.length > 0) {
                            if (effectList[0].a == 89 || effectList[0].a == 90 || effectList[0].a == 88 || effectList[0].a == 91) {
                                for (aff in effectList) {
                                    var effectTotDmg: Float;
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
                }
                if (totalDamage > 0.0 && higherDamageType != null) {
                    var gameHero: en.Hero;
                    gameHero = this.owner._level.game.hero;
                    var itemData2: Rows.ItemRow2;
                    if (this.item == null) {
                        itemData2 = null;
                    } else {
                        var item4: tool.InventItem;
                        item4 = this.item;
                        itemData2 = (cast item4.getItemData());
                    }
                    var atk: tool.atk.AttackData;
                    atk = tool.atk.AttackUtils.createFromHero(gameHero, totalDamage * cast(itemData2.props.prct, Float), 1);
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
                    switch (higherDamageType) {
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
                            tool.log.LogUtils.logError("Unauthorized higherDamageType " + (higherDamageType == null ? null : Std.string(higherDamageType)), {fileName: "src/pow/DiverseDeck.hx", lineNumber: 247, className: "pow.DiverseDeckCatalyst", methodName: "doActive"});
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
            var owner: en.Hero = (cast this.owner : en.Hero);
            owner.customStatuses.remove("affectMortalPoisonMax");
            owner.refreshIcons();
            (cast this.owner : en.Hero).removeAllAffects(82);
        }
    }
}

class DiverseDeckWatcher extends pow.DiverseDeck.DiverseDeckBase {
    public static var gameDataChargekeyName: String = "DiverseDeckWatcher_Charge";

    public var legCharge: Int;
    public var maxChargeNeeded: Int;

    public function new(o: Entity, i: tool.InventItem) {
        super(o, i);
    }

    public override function init(): Void {
        var itemData;
        var item: tool.InventItem;
        (cast this.owner : en.Hero).heroSignals.attackDealtSignal.add(this.onOwnerAttackResultDealt, null, null, null);
        this.legCharge = cast((cast Data.affix.byId.get("Upgraded_Watc") : Rows.AffixRow).props.count, Int);
        var legCharge: Int;
        if (this.item.hasAffix("Upgraded_Watc")) {
            legCharge = this.legCharge;
        } else {
            if (this.item == null) {
                itemData = null;
            } else {
                item = this.item;
                itemData = item.getItemData();
            }
            legCharge = cast(itemData.props.count, Int);
        }
        this.maxChargeNeeded = legCharge;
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
        var gameData: tool.GameData = this.owner._level.game.data;
        var diverseDeckWatcherGameDataChargekeyName: String = pow.DiverseDeck.DiverseDeckWatcher.gameDataChargekeyName;
        var nextCharge: Int = this.getCharge() + 1;
        var maxChargeNeeded: Int = this.maxChargeNeeded;
        gameData.gameFlags.set(diverseDeckWatcherGameDataChargekeyName, if (nextCharge < 0) 0 else if (maxChargeNeeded < nextCharge) maxChargeNeeded else nextCharge);
        if (this.getCharge() >= this.maxChargeNeeded) {
            var owner: en.Hero = (cast this.owner : en.Hero);
            owner.customStatuses.remove("affectIntangibleEnd");
            owner.refreshIcons();
        }
    }

    public function getCharge(): Int {
        var gameData: tool.GameData = this.owner._level.game.data;
        var diverseDeckWatcherGameDataChargekeyName: String = pow.DiverseDeck.DiverseDeckWatcher.gameDataChargekeyName;
        var gameFlag: Null<Int> = (gameData.gameFlags.exists(diverseDeckWatcherGameDataChargekeyName) ? gameData.gameFlags.get(diverseDeckWatcherGameDataChargekeyName) : 0);
        var gameFlag2: Int = cast(gameFlag, Int);
        var maxChargeNeeded: Int = this.maxChargeNeeded;
        if (gameFlag2 < 0) {
            return 0;
        }
        return (maxChargeNeeded < gameFlag2 ? maxChargeNeeded : gameFlag2);
    }

    public override function onBeforeOwnerApplyAttackResult(a: tool.atk.AttackData): Bool {
        for (weapon in (cast ((cast this.owner : en.Hero).weaponsManager.mainWeapons) : Array<tool.Weapon>)) {
            var flag: Bool;
            if (weapon != null && weapon.isShield()) {
                var asShield: tool.weap.BaseShield;
                asShield = weapon.asShield();
                var owner6: en.Hero;
                owner6 = asShield.owner;
                flag = owner6.life > 0 && !owner6.destroyed && asShield.owner.lastParryShield == asShield;
            } else {
                flag = false;
            }
            var flag2: Bool;
            if (flag) {
                if (a.source != null) {
                    var aSource3: Entity;
                    aSource3 = a.source;
                    var owner7: en.Hero;
                    owner7 = (cast this.owner : en.Hero);
                    flag2 = ((owner7 == null ? aSource3.dir : ((aSource3.cx + aSource3.xr) * 24.0 > (owner7.cx + owner7.xr) * 24.0 ? -1 : 1))) != (cast this.owner : en.Hero).dir;
                } else {
                    flag2 = true;
                }
            } else {
                flag2 = false;
            }
            if (flag2) {
                return true;
            }
        }
        var findLegCurseSword2: tool.Weapon = (cast this.owner : en.Hero).weaponsManager.findItemKindInMain("EvilSword");
        var findLegCurseSword: tool.Weapon = findLegCurseSword2 == null ? (cast this.owner : en.Hero).weaponsManager.findItemKindInBackpack("EvilSword") : findLegCurseSword2;
        if (findLegCurseSword != null && findLegCurseSword.item.hasAffix("TrueEvil")) {
            return true;
        }
        var owner8: en.Hero;
        var itemData: Rows.ItemRow2;
        if (a.source != null && a.source.cd != null && a.source._team == this.owner._level.teamMob && this.getCharge() >= this.maxChargeNeeded) {
            owner8 = (cast this.owner : en.Hero);
            if (this.item == null) {
                itemData = null;
            } else {
                var item: tool.InventItem;
                item = this.item;
                itemData = (cast item.getItemData());
            }
        owner8.setAffectS(28, cast(itemData.props.duration2, Float));
        var owner9: Entity = this.owner;
        var owner10: Entity = this.owner;
        FlashLight.create(this.owner._level, (owner9.cx + owner9.xr) * 24.0, (owner10.cy + owner10.yr) * 24.0 - owner10.hei * 0.5, 9338051, 60.0, 2.5, 1.5, null);
        var owner11: Entity = this.owner;
        var owner2: Entity = this.owner;
        var aSource: Entity = a.source;
        var owner3: Entity = this.owner;
        this.owner._level.fx.hitLines((owner11.cx + owner11.xr) * 24.0, ((owner2.cy + owner2.yr) * 24.0 - owner2.hei * 0.5), ((owner3 == null ? aSource.dir : ((aSource.cx + aSource.xr) * 24.0 > (owner3.cx + owner3.xr) * 24.0 ? -1 : 1))), 9338051, null);
        var owner12: Entity = this.owner;
        var owner4: Entity = this.owner;
        var aSource2: Entity = a.source;
        var owner5: Entity = this.owner;
        this.owner._level.fx.hitLines((owner12.cx + owner12.xr) * 24.0, ((owner4.cy + owner4.yr) * 24.0 - owner4.hei * 0.5), ((owner5 == null ? aSource2.dir : ((aSource2.cx + aSource2.xr) * 24.0 > (owner5.cx + owner5.xr) * 24.0 ? -1 : 1))), 2101837, null);
        var owner13: en.Hero = (cast this.owner : en.Hero);
        owner13.customStatuses.remove("affectIntangibleEnd");
        owner13.refreshIcons();
        owner13.customStatuses.push("affectIntangibleEnd");
        owner13.refreshIcons();
        this.owner._level.game.data.gameFlags.set(pow.DiverseDeck.DiverseDeckWatcher.gameDataChargekeyName, 0);
        (cast this.owner : en.Hero).setIntengible(true, 0.25);
            return false;
        }
        return true;
    }

    public override function doActive(): Void {
        var itemData;
        var itemData2;
        var owner2: en.Hero = (cast this.owner : en.Hero);
        if (this.item == null) {
            itemData = null;
        } else {
            var item3: tool.InventItem = this.item;
            itemData = item3.getItemData();
        }
        owner2.setAffectS(28, cast(itemData.props.duration, Float));
        var owner3: en.Hero = (cast this.owner : en.Hero);
        if (this.item == null) {
            itemData2 = null;
        } else {
            var item4: tool.InventItem = this.item;
            itemData2 = item4.getItemData();
        }
        owner3.setIntengible(true, itemData2.props.duration);
        var owner4: en.Hero = (cast this.owner : en.Hero);
        owner4.customStatuses.remove("affectIntangibleEnd");
        owner4.refreshIcons();
        (cast this.owner : en.Hero).heroSignals.attackDealtSignal.remove(this.onOwnerAttackResultDealt);
        super.doActive();
    }

    public override function kill(onActive: Bool): Void {
        var owner: en.Hero = (cast this.owner : en.Hero);
        owner.customStatuses.remove("affectIntangibleEnd");
        owner.refreshIcons();
        (cast this.owner : en.Hero).heroSignals.attackDealtSignal.remove(this.onOwnerAttackResultDealt);
        super.kill(onActive);
    }
}

class DiverseDeckElectro extends pow.DiverseDeck.DiverseDeckBase {
    public var ddLightningBalls: Array<en.DiverseDeckLightningBall> = ([] : Array<en.DiverseDeckLightningBall>);
    public var endLightningCount: Int = 0;
    public var legMaxOrbs: Int;
    public var posId: Int;

    public function new(o: Entity, i: tool.InventItem) {
        super(o, i);
    }

    public override function init(): Void {
        (cast this.owner : en.Hero).heroSignals.skillActivatedSignal.add(this.onSkillActivated, null, null, null);
        var itemData;
        if (this.item == null) {
            itemData = null;
        } else {
            var item: tool.InventItem = this.item;
            itemData = item.getItemData();
        }
        this.endLightningCount = Std.int(cast(itemData.props.count, Int));
        this.legMaxOrbs = Std.int(cast((cast Data.affix.byId.get("Upgraded_Elec") : Rows.AffixRow).props.count, Int));
        this.initBalls();
    }

    public override function onLevelChanged(lvl: pr.Level): Void {
        super.onLevelChanged(lvl);
        this.initBalls();
    }

    public function initBalls(): Void {
        var itemData;
        var item: tool.InventItem;
        var diverseDeckLightningBall: en.DiverseDeckLightningBall;
        if (this.ddLightningBalls.length < this.endLightningCount) {
            this.owner._level.lAudio.playEvent(hxd.Res.sfx.active.orb_slaythespire, null, null, null);
        }
        for (dd in this.ddLightningBalls) {
            dd.destroy();
        }
        this.ddLightningBalls = ([] : Array<en.DiverseDeckLightningBall>);
        var endLightningCount: Int = this.endLightningCount;
        for (i in 0...endLightningCount) {
            var ddLightningBalls: Array<en.DiverseDeckLightningBall>;
            ddLightningBalls = cast this.ddLightningBalls;
            var level2: pr.Level;
            level2 = this.owner._level;
            var ownerCx: Int;
            ownerCx = this.owner.cx;
            var ownerCy: Int;
            ownerCy = this.owner.cy;
            if (this.item == null) {
                itemData = null;
            } else {
                item = this.item;
                itemData = item.getItemData();
            }
            diverseDeckLightningBall = new en.DiverseDeckLightningBall(level2, ownerCx, ownerCy, cast(itemData.props.ang, Float) / this.endLightningCount * (i + 1), this);
            diverseDeckLightningBall.init();
            ddLightningBalls.push(diverseDeckLightningBall);
        }
    }

    public override function doPassive(): Void {
        super.doPassive();
        this.endLightningCount++;
        this.initBalls();
    }

    public override function doActive(): Void {
        var itemData;
        var cd2: tool.Cooldown = this.cd;
        var cd3: tool.Cooldown = this.cd;
        if (this.item == null) {
            itemData = null;
        } else {
            var item: tool.InventItem = this.item;
            itemData = item.getItemData();
        }
        cd2.setF("lightning", cast(itemData.props.tick, Float) * cd3.baseFps, false);
        super.doActive();
    }

    public override function kill(onActive: Bool): Void {
        var itemData;
        if (this.item.posID != -1) {
            this.posId = this.item.posID;
        }
        if (this.item == null) {
            itemData = null;
        } else {
            var item: tool.InventItem = this.item;
            itemData = item.getItemData();
        }
        super.setDurationS(cast(itemData.props.tick, Float) * (this.endLightningCount + 1));
        (cast this.owner : en.Hero).heroSignals.skillActivatedSignal.remove(this.onSkillActivated);
        for (dd in this.ddLightningBalls) {
            dd.destroy();
        }
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        var cd2: tool.Cooldown;
        var cd3: tool.Cooldown;
        var itemData;
        var item: tool.InventItem;
        var enumParam: String = "lightning";
        if (k == "lightning") {
            this.endLightningCount--;
            if (this.endLightningCount > 0) {
                cd2 = this.cd;
                cd3 = this.cd;
                if (this.item == null) {
                    itemData = null;
                } else {
                    item = this.item;
                    itemData = item.getItemData();
                }
                cd2.setF("lightning", cast(itemData.props.tick, Float) * cd3.baseFps, false);
            }
            this.lightning();
        }
    }

    public function lightning(): Void {
        var itemData;
        var item4: tool.InventItem;
        var cd2: tool.Cooldown;
        var e: en.Mob = super.getBestClosestTarget();
        if (e != null) {
            var owner: en.Hero = (cast this.owner : en.Hero);
            var item3: tool.InventItem = this.item;
            if (this.item == null) {
                itemData = null;
            } else {
                item4 = this.item;
                itemData = item4.getItemData();
            }
            var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroItem(owner, item3, itemData.props.power2);
            atk.dmgType = DamageType.Electricity;
            atk.addTag(7);
            atk.addTag(2);
            atk.addTag(14);
            tool.atk.AttackUtils.hit(atk, e);
            var plays: Null<Int> = 1;
            var flag: Null<Bool> = true;
            if (flag == null) {
                flag = false;
            }
            if (plays == null) {
                plays = 99999;
            }
            var p: HSprite = new HSprite(Assets.fxWeapon, "fxThunderSTS", 0, null);
            if (null != null) {
                null.addChild(p);
            }
            var pPivot: SpritePivot = p.pivot;
            pPivot.centerFactorX = 0.0;
            pPivot.centerFactorY = 0.0;
            pPivot.usingFactor = true;
            pPivot.isUndefined = false;
            if (null != null) {
                p.smooth = null;
            }
            p.get_anim().play("fxThunderSTS", plays, null);
            if (cast(flag, Bool)) {
                p.get_anim().killAfterPlay();
            }
            var headX: Float = e.get_headX();
            var headY: Float = e.get_headY();
            p.x = headX;
            p.y = headY;
            var pPivot2: SpritePivot = p.pivot;
            pPivot2.centerFactorX = 0.5;
            pPivot2.centerFactorY = 0.5;
            pPivot2.usingFactor = true;
            pPivot2.isUndefined = false;
            this.owner._level.scroller.addChildAt(p, Const.DP_FOREGROUND);
            (cast this.owner : en.Hero).activeSkillsManager.onSkillSuccess(this.item, this.posId);
            if (!atk.isSuccess()) {
                cd2 = this.cd;
                cd2.unset("lightning");
            }
        }
    }

    public function onSkillActivated(k: String, id: Int): Void {
        var flag: Bool;
        if ((cast this.owner : en.Hero).inventory.getActiveOn(id) != this.item) {
            var endLightningCount: Int = this.endLightningCount;
            var legMaxOrbs: Int;
            if (this.item.hasAffix("Legendary")) {
                legMaxOrbs = this.legMaxOrbs;
            } else {
                var itemData;
                if (this.item == null) {
                    itemData = null;
                } else {
                    var item: tool.InventItem = this.item;
                    itemData = item.getItemData();
                }
                legMaxOrbs = Std.int(cast(itemData.props.limit, Float));
            }
            flag = endLightningCount < legMaxOrbs;
        } else {
            flag = false;
        }
        if (flag && !Cdb.itemHasTag(Data.item.byId.get(k), "ShortCooldown")) {
            this.doPassive();
        }
    }

    public override function onDispose(): Void {
        (cast this.owner : en.Hero).heroSignals.skillActivatedSignal.remove(this.onSkillActivated);
    }
}
