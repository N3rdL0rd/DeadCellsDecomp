// This file has been completely decompiled.
package pow;

import libs.data.GetAudio;
import libs.data.SoundType;

class Indulgence extends Power {
    public var nbExecute: Int = 1;
    @:s public var target: Entity;

    public function new(o: Entity, i: tool.InventItem) {
        super(o, i);
        var itemData;
        var owner: en.Hero = (cast this.owner : en.Hero);
        if (this.item == null) {
            itemData = null;
        } else {
            var item: tool.InventItem = this.item;
            itemData = item.getItemData();
        }
        owner.setAffectS(63, cast(itemData.props.duration, Float));
        this.start();
    }

    public function start(): Void {
        var curseCounter: Int = (cast this.owner : en.Hero).curseCounter;
        var itemData: Data.Item;
        if (this.item == null) {
            itemData = null;
        } else {
            var item3: tool.InventItem = this.item;
            itemData = (item3.getItemData());
        }
        var n: Int = 1 + Std.int(curseCounter / cast(itemData.props.bonus, Float));
        var itemData2: Data.Item;
        if (this.item == null) {
            itemData2 = null;
        } else {
            var item4: tool.InventItem = this.item;
            itemData2 = (item4.getItemData());
        }
        var propsLimit: Int = Std.int(cast(itemData2.props.limit, Float));
        var nbExecute: Int = (n < propsLimit ? n : propsLimit);
        this.nbExecute = nbExecute;
        this.target = this.getTarget();
        if (this.target == null) {
            this.fail();
            return;
        }
        var itemData3: Data.Item;
        if (this.item == null) {
            itemData3 = null;
        } else {
            var item5: tool.InventItem = this.item;
            itemData3 = (item5.getItemData());
        }
        super.setDurationS(cast(itemData3.props.duration, Float));
        var owner: en.Hero = (cast this.owner : en.Hero);
        var itemData4: Data.Item;
        if (this.item == null) {
            itemData4 = null;
        } else {
            var item6: tool.InventItem = this.item;
            itemData4 = (item6.getItemData());
        }
        owner.lockControlsS(cast(itemData4.props.duration, Float));
        var cd2: tool.Cooldown = this.cd;
        var cd3: tool.Cooldown = this.cd;
        var itemData5: Data.Item;
        if (this.item == null) {
            itemData5 = null;
        } else {
            var item7: tool.InventItem = this.item;
            itemData5 = (item7.getItemData());
        }
        cd2.setF("prepare", cast(itemData5.props.duration2, Float) * cd3.baseFps, false);
        (cast this.owner : en.Hero).spr.get_anim().play("AtkIndulgence", null, null);
        this.owner._level.fx.playWeaponFx(this.owner, "fxIndulgence", 1.0, null, null, null);
        var targetMob: en.Mob = (cast this.target : en.Mob);
        targetMob.interruptSkills();
        if (!targetMob.infos.genTags.has(Data.Mob_genTags.WorldBoss) && !Std.is(targetMob, en.mob.AmazonBase)) {
            targetMob.lockAiS(0.3);
        }
    }

    public function execute(): Void {
        if (this.target != null && this.target.life > 0) {
            (cast this.owner : en.Hero).activeSkillsManager.onSkillSuccess(this.item, this.item.posID);
            this.hitTarget();
            return;
        }
        this.fail();
    }

    public function hitTarget(): Void {
        this.owner._level.fx.indulgenceRay(this.target);
        var owner4: Entity = this.owner;
        var item3: tool.InventItem = this.item;
        var itemData: Data.Item;
        var enumParam: String;
        if (this.item == null) {
            itemData = null;
        } else {
            var item4: tool.InventItem = this.item;
            if (item4._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var kind2: tool.InventItemKind = item4.kind;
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
                item4._itemData = dataItem.byId.get(enumParam);
            }
            itemData = (item4._itemData);
        }
        var propsPower: Dynamic = itemData.props.power;
        var propsPower2: Float;
        var rangeRng: libs.Rand = null;
        var rangeDeterministic: Bool = false;
        if (propsPower == null) {
            propsPower2 = 0.0;
        } else {
            var typeof: Type.ValueType = Type.typeof(propsPower);
            switch (typeof) {
                case TInt, TFloat:
                    propsPower2 = cast(propsPower, Float);
                case TBool:
                    propsPower2 = (cast(propsPower, Bool) == true ? 1.0 : 0.0);
                case TClass(var26):
                    if (var26 != hl.types.ArrayBase) {
                        if (var26 != String) {
                            propsPower2 = 0.0;
                        } else {
                            var propsPower3: String;
                            if (propsPower == null) {
                                propsPower3 = null;
                            } else {
                                propsPower3 = Std.string(propsPower);
                            }
                            enumParam = propsPower3.substr(1, 999);
                            propsPower2 = cast(Std.parseInt("0x" + enumParam), Int);
                        }
                    } else {
                        var propsPower4: Array<Float> = propsPower;
                        if (propsPower4.length == 1) {
                            if (!rangeDeterministic && !Cdb.NO_RANDOM) {
                                var propsPower5: Float = propsPower4[0];
                                var value: Float;
                                if (rangeRng == null) {
                                    value = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    var seed: Float;
                                    seed = (rangeRng.seed * 16807.0) % 2147483647.0;
                                    rangeRng.seed = seed;
                                    value = 0.9 + ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                }
                                var value2: Float = propsPower5 * value;
                                var value3: Float;
                                if (Type.typeof(propsPower4[0]) == Type.ValueType.TInt) {
                                    value3 = Std.int((value2 > 0.0 ? value2 + 0.5 : (value2 < 0.0 ? value2 - 0.5 : 0.0)));
                                } else {
                                    value3 = value2;
                                }
                                propsPower2 = value3;
                            } else {
                                propsPower2 = propsPower4[0];
                            }
                        } else {
                            if (rangeDeterministic) {
                                propsPower2 = (propsPower4[0] + propsPower4[1]) * 0.5;
                            } else {
                                if (rangeRng == null) {
                                    var propsPower6: Float = propsPower4[0];
                                    var rangeUpper: Float = propsPower4[1];
                                    propsPower2 = propsPower6 + Math.random() * (rangeUpper - propsPower6);
                                } else {
                                    var propsPower7: Float = propsPower4[0];
                                    var seed2: Float = (rangeRng.seed * 16807.0) % 2147483647.0;
                                    rangeRng.seed = seed2;
                                    propsPower2 = propsPower7 + ((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0 * (propsPower4[1] - propsPower7);
                                }
                            }
                        }
                    }
                default:
                    propsPower2 = 0.0;
            }
        }
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroItem(owner4, item3, propsPower2);
        a.addTag(14);
        a.addTag(7);
        var owner2: en.Hero = (cast this.owner : en.Hero);
        a.setTag(2, !(owner2.affects[32].length > 0 || owner2.hasWeaponEquipped("EvilSword") || owner2.hasWeaponEquippedInBackpack("EvilSword")));
        tool.atk.AttackUtils.hit(a, this.target);
        var targetCd: tool.Cooldown = this.target.cd;
        targetCd.setF("ingulgenceHit", this.target.cd.baseFps, false);
        this.nbExecute--;
        var targetMob: en.Mob = (cast this.target : en.Mob);
        if (a.isSuccess() && this.target.life <= 0 && !targetMob.isTrashMob()) {
            var owner3: en.Hero = (cast this.owner : en.Hero);
            var itemData2: Data.Item;
            if (this.item == null) {
                itemData2 = null;
            } else {
                var item5: tool.InventItem = this.item;
                if (item5._itemData == null) {
                    var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                    var kind3: tool.InventItemKind = item5.kind;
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
                    item5._itemData = dataItem2.byId.get(enumParam);
                }
                itemData2 = (item5._itemData);
            }
            owner3.reduceCurse((cast(itemData2.props.count, Int) : Int) - 1);
            if (this.item.hasAffix("PureHeart")) {
                var n: Int = 1 + Std.int((cast this.owner : en.Hero).curseCounter / 5.0);
                this.nbExecute = (n < 5 ? n : 5);
            }
        }
        this.owner._level.lAudio.playEvent(Audio.a.get("indulgence_trigger", SoundType.Active), null, null, null);
        if (this.nbExecute > 0) {
            var itemData3: Data.Item;
            if (this.item == null) {
                itemData3 = null;
            } else {
                var item6: tool.InventItem = this.item;
                if (item6._itemData == null) {
                    var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                    var kind4: tool.InventItemKind = item6.kind;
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
                    item6._itemData = dataItem3.byId.get(enumParam);
                }
                itemData3 = (item6._itemData);
            }
            super.setDurationS(cast(itemData3.props.duration3, Float) + 0.1);
            var cd2: tool.Cooldown = this.cd;
            var cd3: tool.Cooldown = this.cd;
            var itemData4: Data.Item;
            if (this.item == null) {
                itemData4 = null;
            } else {
                var item7: tool.InventItem = this.item;
                if (item7._itemData == null) {
                    var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                    var kind5: tool.InventItemKind = item7.kind;
                    switch (kind5) {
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
                    item7._itemData = dataItem4.byId.get(enumParam);
                }
                itemData4 = (item7._itemData);
            }
            cd2.setF("hitAgain", cast(itemData4.props.duration3, Float) * cd3.baseFps, false);
        } else {
            if (!this.destroyed) {
                this.destroyed = true;
                if (!this.owner.destroyed && this.owner._level != null) {
                    super.onEnd();
                }
            }
        }
    }

    public function fail(): Void {
        (cast this.owner : en.Hero).startCooldownForItem(this.item, 0.5);
        if (!this.destroyed) {
            this.destroyed = true;
            if (!this.owner.destroyed && this.owner._level != null) {
                super.onEnd();
            }
        }
    }

    public function getTarget(): en.Mob {
        var dh: tool.DecisionHelper<en.Mob> = new tool.DecisionHelper<en.Mob>((cast this.owner._level.getEntities(en.Mob) : Array<en.Mob>));
        dh.remove(function(item) {
            var flag: Bool;
            if (item.life > 0 && !item.destroyed && item._targetable && this.owner.isOpponent(item)) {
                var owner2: Entity = this.owner;

                var tr0_var361_2: Bool;
                tr0_var361_2 = owner2.sightCheck(item, true);
                flag = !tr0_var361_2;
            } else {
                flag = true;
            }
            var flag2: Bool;
            if (!flag && item.canBeDetected()) {
                var owner3: Entity = this.owner;
                var viewport: Viewport;
                viewport = this.owner._level.viewport;
                var cx8: Int = item.cx;
                var cx9: Float = item.cx;
                var xr5: Float = item.xr;
                var value: Float = (cx9 + item.xr) * 24.0;
                var x2: Float = viewport.x;
                var diff: Float = value - viewport.x;
                var absDiff: Float = (diff < 0.0 ? -diff : diff);
                var wid: Int;
                wid = viewport.wid;
                var flag3: Bool;
                if (viewport.wid >> 1 >= absDiff) {
                    var cy8: Int = item.cy;
                    var cy9: Float = item.cy;
                    var yr4: Float = item.yr;
                    var value4: Float = (cy9 + item.yr) * 24.0;
                    var hei6: Float = item.hei;
                    var value5: Float = value4 - item.hei * 0.5;
                    var y2: Float = viewport.y;
                    var diff: Float = value5 - viewport.y;
                    var absDiff: Float = (diff < 0.0 ? -diff : diff);
                    var hei7: Int = viewport.hei;
                    flag3 = absDiff <= viewport.hei >> 1;
                } else {
                    flag3 = false;
                }
                flag2 = !flag3;
            } else {
                flag2 = true;
            }
            return flag2 || !item.canBeHitBy(this.owner) || item.cd.has("ingulgenceHit");
        });
        dh.score(function(element1) {
            var trSelf = this.owner;
            return trSelf.dir == (element1 == null ? trSelf.dir : ((trSelf.cx + trSelf.xr) * 24.0 > (element1.cx + element1.xr) * 24.0 ? -1 : 1)) ? 5.0 : 0.0;
        });
        dh.score(function(element2) {
            var trSelf = this.owner;
            return element2.dir == (trSelf == null ? element2.dir : ((element2.cx + element2.xr) * 24.0 > (trSelf.cx + trSelf.xr) * 24.0 ? -1 : 1)) ? 2.0 : 0.0;
        });
        dh.score(function(element3) return element3.isSideKick() ? -10.0 : 0.0);
        dh.score(function(element4) return element4.elite ? 10.0 : 0.0);
        dh.score(function(element5) return element5.aTarget == this.owner ? 5.0 : 0.0);
        dh.score(function(element6) {
            var owner6: Entity = this.owner;
            var dist: Float;
            if (owner6 == null) {
                dist = 99999.0;
            } else {
                var distSq: Float;
                if (owner6 == null) {
                    distSq = 99999.0;
                } else {
                    var cx18: Int = element6.cx;
                    var cx19: Float = element6.cx;
                    var xr10: Float = element6.xr;
                    var value10: Float = cx19 + element6.xr;
                    var cx20: Int = owner6.cx;
                    var cx21: Float = owner6.cx;
                    var xr3: Float = owner6.xr;
                    var value11: Float = value10 - (cx21 + owner6.xr);
                    var cy10: Int = element6.cy;
                    var cy11: Float = element6.cy;
                    var yr5: Float = element6.yr;
                    var value12: Float = cy11 + element6.yr;
                    var hei2: Float = element6.hei;
                    var value13: Float = value12 - 0.020833333333333332 * element6.hei;
                    var cy12: Int = owner6.cy;
                    var cy13: Float = owner6.cy;
                    var yr6: Float = owner6.yr;
                    var value14: Float = cy13 + owner6.yr;
                    var hei3: Float = owner6.hei;
                    var value15: Float = value14 - 0.020833333333333332 * owner6.hei;
                    distSq = value11 * value11 + (value13 - value15) * (value13 - value15);
                }
                dist = Math.sqrt(distSq);
            }
            return -dist / 2.0;
        });
        dh.score(function(element7) return (element7.affects[28].length > 0 || element7.affects[5].length > 0) ? -100.0 : 0.0);
        dh.score(function(element8) return (element8.affects[23].length > 0 || element8.affects[8].length > 0) ? -2.0 : 0.0);
        return dh.getBest();
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        super.onCooldownEnd(k, subIndex);
        switch (k) {
            case "hitAgain":
                this.target = this.getTarget();
                if (this.target == null) {
                    if (!this.destroyed) {
                        this.destroyed = true;
                        if (!this.owner.destroyed && this.owner._level != null) {
                            super.onEnd();
                        }
                    }
                    return;
                }
                this.hitTarget();
            case "prepare":
                this.execute();
        }
    }
}
