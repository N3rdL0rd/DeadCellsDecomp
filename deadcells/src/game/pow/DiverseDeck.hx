// This file has been completely decompiled.
package pow;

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
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind: tool.InventItemKind;
        var enumParam: String;
        if (this.item == null) {
            itemData = null;
        } else {
            var item: tool.InventItem = this.item;
            if (item._itemData == null) {
                dataItem = Data.item;
                kind = item.kind;
                switch (kind) {
                    case Weapon(enumParam27):
                        enumParam = enumParam27;
                    case Active(enumParam28):
                        enumParam = enumParam28;
                    case Talisman(enumParam29):
                        enumParam = enumParam29;
                    case BagItem(enumParam30):
                        enumParam = enumParam30;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam31):
                        enumParam = enumParam31;
                    case PreciousLoot(enumParam32):
                        enumParam = enumParam32;
                    case Meta(enumParam33):
                        enumParam = enumParam33;
                    case Perk(enumParam34):
                        enumParam = enumParam34;
                    case Skin(enumParam35):
                        enumParam = enumParam35;
                    case Head(enumParam36):
                        enumParam = enumParam36;
                    case Aspect(enumParam37):
                        enumParam = enumParam37;
                    case BossRushStatueUnlock(enumParam38):
                        enumParam = enumParam38;
                }
                item._itemData = dataItem.byId.get(enumParam);
            }
            itemData = item._itemData;
        }
        return itemData.id;
    }

    public override function doActive(): Void {
        super.doActive();
        var newItem: tool.InventItem = this.getNextItem();
        this.owner._level.game.hero.transformInventoryItem(this.item, newItem);
        if (newItem._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var newItemKind: tool.InventItemKind = newItem.kind;
            var enumParam: String;
            switch (newItemKind) {
                case Weapon(enumParam49):
                    enumParam = enumParam49;
                case Active(enumParam50):
                    enumParam = enumParam50;
                case Talisman(enumParam51):
                    enumParam = enumParam51;
                case BagItem(enumParam52):
                    enumParam = enumParam52;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam53):
                    enumParam = enumParam53;
                case PreciousLoot(enumParam54):
                    enumParam = enumParam54;
                case Meta(enumParam55):
                    enumParam = enumParam55;
                case Perk(enumParam56):
                    enumParam = enumParam56;
                case Skin(enumParam57):
                    enumParam = enumParam57;
                case Head(enumParam58):
                    enumParam = enumParam58;
                case Aspect(enumParam59):
                    enumParam = enumParam59;
                case BossRushStatueUnlock(enumParam60):
                    enumParam = enumParam60;
            }
            newItem._itemData = dataItem.byId.get(enumParam);
        }

        var itemData = newItem._itemData;
        (cast this.owner : en.Hero).startCooldownForItem(newItem, itemData.castCD);
        var audioTmp = this.owner._level.lAudio;
        var loaderTmp = hxd.Res.get_loader();
        audioTmp.playEvent(loaderTmp.loadCache("sfx/active/card_slaythespire_use.wav", hxd.res.Sound), null, null, null);
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var cd2: tool.Cooldown = this.cd;
        var value: Float = 0.1 * this.cd.baseFps;
        var flag: Bool;
        if (cd2.fastCheck.exists(146800640)) {
            flag = true;
        } else {
            cd2._setF(146800640, value, false);
            flag = false;
        }
        if (!flag) {
            var fx2: Fx = this.owner._level.fx;
            var gameHero: en.Hero = this.owner._level.game.hero;
            var value2: Float = gameHero.cx + gameHero.xr;
            var gameHero2: en.Hero = this.owner._level.game.hero;
            var value3: Float = (gameHero2.cy + gameHero2.yr) * 24.0 - gameHero2.hei * 0.5;
            var itemData: Rows.ItemRow2;
            if (this.item == null) {
                itemData = null;
            } else {
                var item: tool.InventItem;
                item = this.item;
                if (item._itemData == null) {
                    var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem = Data.item;
                    var kind: tool.InventItemKind;
                    kind = item.kind;
                    var enumParam: String;
                    switch (kind) {
                        case Weapon(enumParam95):
                            enumParam = enumParam95;
                        case Active(enumParam96):
                            enumParam = enumParam96;
                        case Talisman(enumParam97):
                            enumParam = enumParam97;
                        case BagItem(enumParam98):
                            enumParam = enumParam98;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam99):
                            enumParam = enumParam99;
                        case PreciousLoot(enumParam100):
                            enumParam = enumParam100;
                        case Meta(enumParam101):
                            enumParam = enumParam101;
                        case Perk(enumParam102):
                            enumParam = enumParam102;
                        case Skin(enumParam103):
                            enumParam = enumParam103;
                        case Head(enumParam104):
                            enumParam = enumParam104;
                        case Aspect(enumParam105):
                            enumParam = enumParam105;
                        case BossRushStatueUnlock(enumParam106):
                            enumParam = enumParam106;
                    }
                    item._itemData = dataItem.byId.get(enumParam);
                }
                itemData = (cast item._itemData);
            }
            fx2.diverseDeckShine(value2 * 24.0, value3, cast(itemData.props.color, Int), this.owner._level.game.hero);
        }
    }

    public function getBestClosestTarget(): en.Mob {
        var dh: tool.DecisionHelper<en.Mob> = new tool.DecisionHelper<en.Mob>((cast (cast pr.Level.inlineL41(this.owner._level.entitiesByClass, 32068) : Array<en.Mob>) : Array<en.Mob>));
        dh.remove(function(element1) {
            var flag: Bool;
            if (element1.life > 0 && !element1.destroyed && element1._targetable && this.owner.isOpponent(element1) && element1.canBeDetected()) {
                var viewport: Viewport = this.owner._level.viewport;
                var value: Float = (element1.cx + element1.xr) * 24.0 - viewport.x;
                var flag2: Bool;
                if ((value < 0.0 ? -value : value) <= (viewport.wid >> 1 : Float)) {
                    var value2: Float = (element1.cy + element1.yr) * 24.0 - element1.hei * 0.5 - viewport.y;
                    flag2 = (value2 < 0.0 ? -value2 : value2) <= (viewport.hei >> 1 : Float);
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
                                    var value3: Float = life4[0] * (rand == null ? 0.9 + Math.random() * 0.20000000000000007 : 0.9 + rand.rand() * 0.20000000000000007);
                                    life3 = ((Type.typeof(life4[0]) == Type.ValueType.TInt ? Std.int((value3 > 0.0 ? value3 + 0.5 : (value3 < 0.0 ? value3 - 0.5 : 0.0))) : value3));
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
            var value4: Float;
            if (owner4 == null) {
                value4 = 99999.0;
            } else {
                var value5: Float;
                if (owner4 == null) {
                    value5 = 99999.0;
                } else {
                    var value6: Float = element9.cx + element9.xr - (owner4.cx + owner4.xr);
                    var value7: Float = element9.cy + element9.yr - 0.020833333333333332 * element9.hei - (owner4.cy + owner4.yr - 0.020833333333333332 * owner4.hei);
                    value5 = value6 * value6 + value7 * value7;
                }
                value4 = Math.sqrt(value5);
            }
            return -value4 * 5.0;
        });
        dh.score(function(element10) return (element10.affects[28].length <= 0 ? (element10.affects[5].length > 0 ? -300.0 : 0.0) : -300.0));
        dh.score(function(element11) return (element11.affects[23].length <= 0 ? (element11.affects[8].length > 0 ? -2.0 : 0.0) : -2.0));
        return dh.getBest();
    }
}

class DiverseDeckJuggernaut extends pow.DiverseDeck.DiverseDeckBase {
    public function new(o: Entity, i: tool.InventItem) {
        var itemData;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind: tool.InventItemKind;
        var enumParam: String;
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
            if (item._itemData == null) {
                dataItem = Data.item;
                kind = item.kind;
                switch (kind) {
                    case Weapon(enumParam55):
                        enumParam = enumParam55;
                    case Active(enumParam56):
                        enumParam = enumParam56;
                    case Talisman(enumParam57):
                        enumParam = enumParam57;
                    case BagItem(enumParam58):
                        enumParam = enumParam58;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam59):
                        enumParam = enumParam59;
                    case PreciousLoot(enumParam60):
                        enumParam = enumParam60;
                    case Meta(enumParam61):
                        enumParam = enumParam61;
                    case Perk(enumParam62):
                        enumParam = enumParam62;
                    case Skin(enumParam63):
                        enumParam = enumParam63;
                    case Head(enumParam64):
                        enumParam = enumParam64;
                    case Aspect(enumParam65):
                        enumParam = enumParam65;
                    case BossRushStatueUnlock(enumParam66):
                        enumParam = enumParam66;
                }
                item._itemData = dataItem.byId.get(enumParam);
            }
            itemData = item._itemData;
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
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind: tool.InventItemKind;
        var enumParam: String;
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
                if (item._itemData == null) {
                    dataItem = Data.item;
                    kind = item.kind;
                    switch (kind) {
                        case Weapon(enumParam81):
                            enumParam = enumParam81;
                        case Active(enumParam82):
                            enumParam = enumParam82;
                        case Talisman(enumParam83):
                            enumParam = enumParam83;
                        case BagItem(enumParam84):
                            enumParam = enumParam84;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam85):
                            enumParam = enumParam85;
                        case PreciousLoot(enumParam86):
                            enumParam = enumParam86;
                        case Meta(enumParam87):
                            enumParam = enumParam87;
                        case Perk(enumParam88):
                            enumParam = enumParam88;
                        case Skin(enumParam89):
                            enumParam = enumParam89;
                        case Head(enumParam90):
                            enumParam = enumParam90;
                        case Aspect(enumParam91):
                            enumParam = enumParam91;
                        case BossRushStatueUnlock(enumParam92):
                            enumParam = enumParam92;
                    }
                    item._itemData = dataItem.byId.get(enumParam);
                }
                itemData = item._itemData;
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
                    case Weapon(enumParam279):
                        enumParam = enumParam279;
                    case Active(enumParam280):
                        enumParam = enumParam280;
                    case Talisman(enumParam281):
                        enumParam = enumParam281;
                    case BagItem(enumParam282):
                        enumParam = enumParam282;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam283):
                        enumParam = enumParam283;
                    case PreciousLoot(enumParam284):
                        enumParam = enumParam284;
                    case Meta(enumParam285):
                        enumParam = enumParam285;
                    case Perk(enumParam286):
                        enumParam = enumParam286;
                    case Skin(enumParam287):
                        enumParam = enumParam287;
                    case Head(enumParam288):
                        enumParam = enumParam288;
                    case Aspect(enumParam289):
                        enumParam = enumParam289;
                    case BossRushStatueUnlock(enumParam290):
                        enumParam = enumParam290;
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
                            case Weapon(enumParam291):
                                enumParam = enumParam291;
                            case Active(enumParam292):
                                enumParam = enumParam292;
                            case Talisman(enumParam293):
                                enumParam = enumParam293;
                            case BagItem(enumParam294):
                                enumParam = enumParam294;
                            case __D_Passive:
                                enumParam = null;
                            case Consumable(enumParam295):
                                enumParam = enumParam295;
                            case PreciousLoot(enumParam296):
                                enumParam = enumParam296;
                            case Meta(enumParam297):
                                enumParam = enumParam297;
                            case Perk(enumParam298):
                                enumParam = enumParam298;
                            case Skin(enumParam299):
                                enumParam = enumParam299;
                            case Head(enumParam300):
                                enumParam = enumParam300;
                            case Aspect(enumParam301):
                                enumParam = enumParam301;
                            case BossRushStatueUnlock(enumParam302):
                                enumParam = enumParam302;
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
                                var value3: Float = (Type.typeof(aBaseDmg4[0]) == Type.ValueType.TInt ? Std.int((value2 > 0.0 ? value2 + 0.5 : (value2 < 0.0 ? value2 - 0.5 : 0.0))) : value2);
                                aBaseDmg2 = value3;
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
                    case Weapon(enumParam303):
                        enumParam = enumParam303;
                    case Active(enumParam304):
                        enumParam = enumParam304;
                    case Talisman(enumParam305):
                        enumParam = enumParam305;
                    case BagItem(enumParam306):
                        enumParam = enumParam306;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam307):
                        enumParam = enumParam307;
                    case PreciousLoot(enumParam308):
                        enumParam = enumParam308;
                    case Meta(enumParam309):
                        enumParam = enumParam309;
                    case Perk(enumParam310):
                        enumParam = enumParam310;
                    case Skin(enumParam311):
                        enumParam = enumParam311;
                    case Head(enumParam312):
                        enumParam = enumParam312;
                    case Aspect(enumParam313):
                        enumParam = enumParam313;
                    case BossRushStatueUnlock(enumParam314):
                        enumParam = enumParam314;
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
            if (item._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                var kind: tool.InventItemKind;
                var enumParam: String;
                dataItem = Data.item;
                kind = item.kind;
                switch (kind) {
                    case Weapon(enumParam43):
                        enumParam = enumParam43;
                    case Active(enumParam44):
                        enumParam = enumParam44;
                    case Talisman(enumParam45):
                        enumParam = enumParam45;
                    case BagItem(enumParam46):
                        enumParam = enumParam46;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam47):
                        enumParam = enumParam47;
                    case PreciousLoot(enumParam48):
                        enumParam = enumParam48;
                    case Meta(enumParam49):
                        enumParam = enumParam49;
                    case Perk(enumParam50):
                        enumParam = enumParam50;
                    case Skin(enumParam51):
                        enumParam = enumParam51;
                    case Head(enumParam52):
                        enumParam = enumParam52;
                    case Aspect(enumParam53):
                        enumParam = enumParam53;
                    case BossRushStatueUnlock(enumParam54):
                        enumParam = enumParam54;
                }
                item._itemData = dataItem.byId.get(enumParam);
            }
            itemData = item._itemData;
        }
        var commonPropsScaledValueCap: Float = cast(itemData.commonProps.scaledValueCap, Float);
        var commonPropsScaledValueCap2: Float;
        if (scale < 0.0) {
            commonPropsScaledValueCap2 = 0.0;
        } else if (commonPropsScaledValueCap < scale) {
            commonPropsScaledValueCap2 = commonPropsScaledValueCap;
        } else {
            commonPropsScaledValueCap2 = scale;
        }
        return commonPropsScaledValueCap2;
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
        for (mob in (cast pr.Level.inlineL41(this.owner._level.entitiesByClass, 32068) : Array<en.Mob>)) {
            var owner: en.Hero;
            owner = (cast this.owner : en.Hero);
            var value: Float;
            if (mob == null) {
                value = 99999.0;
            } else {
                var value2: Float;
                if (mob == null) {
                    value2 = 99999.0;
                } else {
                    var rpHalf = 0.020833333333333332;
                    var value3: Float;
                    value3 = owner.cx + owner.xr - (mob.cx + mob.xr);
                    var value4: Float;
                    value4 = owner.cy + owner.yr - rpHalf * owner.hei - (mob.cy + mob.yr - rpHalf * mob.hei);
                    value2 = value3 * value3 + value4 * value4;
                }
                value = Math.sqrt(value2);
            }
            var itemData: Rows.ItemRow2;
            if (this.item == null) {
                itemData = null;
            } else {
                var item3: tool.InventItem;
                item3 = this.item;
                if (item3._itemData == null) {
                    var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem = Data.item;
                    var kind2: tool.InventItemKind;
                    kind2 = item3.kind;
                    var enumParam: String;
                    switch (kind2) {
                        case Weapon(enumParam317):
                            enumParam = enumParam317;
                        case Active(enumParam318):
                            enumParam = enumParam318;
                        case Talisman(enumParam319):
                            enumParam = enumParam319;
                        case BagItem(enumParam320):
                            enumParam = enumParam320;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam321):
                            enumParam = enumParam321;
                        case PreciousLoot(enumParam322):
                            enumParam = enumParam322;
                        case Meta(enumParam323):
                            enumParam = enumParam323;
                        case Perk(enumParam324):
                            enumParam = enumParam324;
                        case Skin(enumParam325):
                            enumParam = enumParam325;
                        case Head(enumParam326):
                            enumParam = enumParam326;
                        case Aspect(enumParam327):
                            enumParam = enumParam327;
                        case BossRushStatueUnlock(enumParam328):
                            enumParam = enumParam328;
                    }
                    item3._itemData = dataItem.byId.get(enumParam);
                }
                itemData = (cast item3._itemData);
            }
            if (cast(itemData.props.distance, Float) >= value) {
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
                        if (item4._itemData == null) {
                            var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
                            dataItem2 = Data.item;
                            var kind3: tool.InventItemKind;
                            kind3 = item4.kind;
                            var enumParam: String;
                            switch (kind3) {
                                case Weapon(enumParam329):
                                    enumParam = enumParam329;
                                case Active(enumParam330):
                                    enumParam = enumParam330;
                                case Talisman(enumParam331):
                                    enumParam = enumParam331;
                                case BagItem(enumParam332):
                                    enumParam = enumParam332;
                                case __D_Passive:
                                    enumParam = null;
                                case Consumable(enumParam333):
                                    enumParam = enumParam333;
                                case PreciousLoot(enumParam334):
                                    enumParam = enumParam334;
                                case Meta(enumParam335):
                                    enumParam = enumParam335;
                                case Perk(enumParam336):
                                    enumParam = enumParam336;
                                case Skin(enumParam337):
                                    enumParam = enumParam337;
                                case Head(enumParam338):
                                    enumParam = enumParam338;
                                case Aspect(enumParam339):
                                    enumParam = enumParam339;
                                case BossRushStatueUnlock(enumParam340):
                                    enumParam = enumParam340;
                            }
                            item4._itemData = dataItem2.byId.get(enumParam);
                        }
                        itemData2 = (cast item4._itemData);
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
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind: tool.InventItemKind;
        var enumParam: String;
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
                if (item._itemData == null) {
                    dataItem = Data.item;
                    kind = item.kind;
                    switch (kind) {
                        case Weapon(enumParam86):
                            enumParam = enumParam86;
                        case Active(enumParam87):
                            enumParam = enumParam87;
                        case Talisman(enumParam88):
                            enumParam = enumParam88;
                        case BagItem(enumParam89):
                            enumParam = enumParam89;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam90):
                            enumParam = enumParam90;
                        case PreciousLoot(enumParam91):
                            enumParam = enumParam91;
                        case Meta(enumParam92):
                            enumParam = enumParam92;
                        case Perk(enumParam93):
                            enumParam = enumParam93;
                        case Skin(enumParam94):
                            enumParam = enumParam94;
                        case Head(enumParam95):
                            enumParam = enumParam95;
                        case Aspect(enumParam96):
                            enumParam = enumParam96;
                        case BossRushStatueUnlock(enumParam97):
                            enumParam = enumParam97;
                    }
                    item._itemData = dataItem.byId.get(enumParam);
                }
                itemData = item._itemData;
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
        var n: Int = this.getCharge() + 1;
        var maxChargeNeeded: Int = this.maxChargeNeeded;
        gameData.gameFlags.set(diverseDeckWatcherGameDataChargekeyName, if (n < 0) 0 else if (maxChargeNeeded < n) maxChargeNeeded else n);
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
        for (weapon in (cast ((cast this.owner : en.Hero).weaponsManager.mainWeapons) : Array<tool.Cooldown.Weapon>)) {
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
        var mainSword: tool.Cooldown.Weapon = (cast this.owner : en.Hero).weaponsManager.findItemKindInMain("EvilSword");
        var findLegCurseSword: tool.Cooldown.Weapon = mainSword == null ? (cast this.owner : en.Hero).weaponsManager.findItemKindInBackpack("EvilSword") : mainSword;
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
                if (item._itemData == null) {
                    var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem = Data.item;
                    var enumParam: String;
                    switch (item.kind) {
                        case Weapon(enumParam233):
                            enumParam = enumParam233;
                        case Active(enumParam234):
                            enumParam = enumParam234;
                        case Talisman(enumParam235):
                            enumParam = enumParam235;
                        case BagItem(enumParam236):
                            enumParam = enumParam236;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam237):
                            enumParam = enumParam237;
                        case PreciousLoot(enumParam238):
                            enumParam = enumParam238;
                        case Meta(enumParam239):
                            enumParam = enumParam239;
                        case Perk(enumParam240):
                            enumParam = enumParam240;
                        case Skin(enumParam241):
                            enumParam = enumParam241;
                        case Head(enumParam242):
                            enumParam = enumParam242;
                        case Aspect(enumParam243):
                            enumParam = enumParam243;
                        case BossRushStatueUnlock(enumParam244):
                            enumParam = enumParam244;
                    }
                    item._itemData = dataItem.byId.get(enumParam);
                }
                itemData = (cast item._itemData);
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
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var enumParam: String;
        var itemData2;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var owner2: en.Hero = (cast this.owner : en.Hero);
        if (this.item == null) {
            itemData = null;
        } else {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                dataItem = Data.item;
                kind2 = item3.kind;
                switch (kind2) {
                    case Weapon(enumParam75):
                        enumParam = enumParam75;
                    case Active(enumParam76):
                        enumParam = enumParam76;
                    case Talisman(enumParam77):
                        enumParam = enumParam77;
                    case BagItem(enumParam78):
                        enumParam = enumParam78;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam79):
                        enumParam = enumParam79;
                    case PreciousLoot(enumParam80):
                        enumParam = enumParam80;
                    case Meta(enumParam81):
                        enumParam = enumParam81;
                    case Perk(enumParam82):
                        enumParam = enumParam82;
                    case Skin(enumParam83):
                        enumParam = enumParam83;
                    case Head(enumParam84):
                        enumParam = enumParam84;
                    case Aspect(enumParam85):
                        enumParam = enumParam85;
                    case BossRushStatueUnlock(enumParam86):
                        enumParam = enumParam86;
                }
                item3._itemData = dataItem.byId.get(enumParam);
            }
            itemData = item3._itemData;
        }
        owner2.setAffectS(28, cast(itemData.props.duration, Float));
        var owner3: en.Hero = (cast this.owner : en.Hero);
        if (this.item == null) {
            itemData2 = null;
        } else {
            var item4: tool.InventItem = this.item;
            if (item4._itemData == null) {
                dataItem2 = Data.item;
                kind3 = item4.kind;
                switch (kind3) {
                    case Weapon(enumParam87):
                        enumParam = enumParam87;
                    case Active(enumParam88):
                        enumParam = enumParam88;
                    case Talisman(enumParam89):
                        enumParam = enumParam89;
                    case BagItem(enumParam90):
                        enumParam = enumParam90;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam91):
                        enumParam = enumParam91;
                    case PreciousLoot(enumParam92):
                        enumParam = enumParam92;
                    case Meta(enumParam93):
                        enumParam = enumParam93;
                    case Perk(enumParam94):
                        enumParam = enumParam94;
                    case Skin(enumParam95):
                        enumParam = enumParam95;
                    case Head(enumParam96):
                        enumParam = enumParam96;
                    case Aspect(enumParam97):
                        enumParam = enumParam97;
                    case BossRushStatueUnlock(enumParam98):
                        enumParam = enumParam98;
                }
                item4._itemData = dataItem2.byId.get(enumParam);
            }
            itemData2 = item4._itemData;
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
