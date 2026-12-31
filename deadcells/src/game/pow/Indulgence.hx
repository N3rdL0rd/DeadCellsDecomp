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
        var itemData: Rows.ItemRow2;
        if (this.item == null) {
            itemData = null;
        } else {
            var item3: tool.InventItem = this.item;
            itemData = (cast item3.getItemData());
        }
        var n: Int = 1 + Std.int(curseCounter / cast(itemData.props.bonus, Float));
        var itemData2: Rows.ItemRow2;
        if (this.item == null) {
            itemData2 = null;
        } else {
            var item4: tool.InventItem = this.item;
            itemData2 = (cast item4.getItemData());
        }
        var propsLimit: Int = Std.int(cast(itemData2.props.limit, Float));
        var nbExecute: Int = (n < propsLimit ? n : propsLimit);
        this.nbExecute = nbExecute;
        this.target = this.getTarget();
        if (this.target == null) {
            this.fail();
            return;
        }
        var itemData3: Rows.ItemRow2;
        if (this.item == null) {
            itemData3 = null;
        } else {
            var item5: tool.InventItem = this.item;
            itemData3 = (cast item5.getItemData());
        }
        super.setDurationS(cast(itemData3.props.duration, Float));
        var owner: en.Hero = (cast this.owner : en.Hero);
        var itemData4: Rows.ItemRow2;
        if (this.item == null) {
            itemData4 = null;
        } else {
            var item6: tool.InventItem = this.item;
            itemData4 = (cast item6.getItemData());
        }
        owner.lockControlsS(cast(itemData4.props.duration, Float));
        var cd2: tool.Cooldown = this.cd;
        var cd3: tool.Cooldown = this.cd;
        var itemData5: Rows.ItemRow2;
        if (this.item == null) {
            itemData5 = null;
        } else {
            var item7: tool.InventItem = this.item;
            itemData5 = (cast item7.getItemData());
        }
        cd2.setF("prepare", cast(itemData5.props.duration2, Float) * cd3.baseFps, false);
        (cast this.owner : en.Hero).spr.get_anim().play("AtkIndulgence", null, null);
        this.owner._level.fx.playWeaponFx(this.owner, "fxIndulgence", 1.0, null, null, null);
        var targetMob: en.Mob = (cast this.target : en.Mob);
        targetMob.interruptSkills();
        if (targetMob._infos == null) {
            targetMob._infos = Data.mob.byId.get(targetMob.type);
        }
        if (targetMob._infos.genTags & 1 << 2 == 0 && !Std.is(targetMob, en.mob.AmazonBase)) {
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
        var itemData: Rows.ItemRow2;
        var enumParam: String;
        if (this.item == null) {
            itemData = null;
        } else {
            var item4: tool.InventItem = this.item;
            if (item4._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem = Data.item;
                var kind2: tool.InventItemKind;
                kind2 = item4.kind;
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
            itemData = (cast item4._itemData);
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
                        var propsPower4: Array<Float>;
                        propsPower4 = propsPower;
                        if (propsPower4.length == 1) {
                            if (!rangeDeterministic && !Cdb.NO_RANDOM) {
                                var propsPower5: Float;
                                propsPower5 = propsPower4[0];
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
                                value2 = propsPower5 * value;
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
                                    var propsPower6: Float;
                                    propsPower6 = propsPower4[0];
                                    var rangeUpper: Float = propsPower4[1];
                                    propsPower2 = propsPower6 + Math.random() * (rangeUpper - propsPower6);
                                } else {
                                    var propsPower7: Float;
                                    propsPower7 = propsPower4[0];
                                    var seed2: Float;
                                    seed2 = (rangeRng.seed * 16807.0) % 2147483647.0;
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
            var itemData2: Rows.ItemRow2;
            if (this.item == null) {
                itemData2 = null;
            } else {
                var item5: tool.InventItem;
                item5 = this.item;
                if (item5._itemData == null) {
                    var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem2 = Data.item;
                    var kind3: tool.InventItemKind;
                    kind3 = item5.kind;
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
                itemData2 = (cast item5._itemData);
            }
            owner3.reduceCurse((cast(itemData2.props.count, Int) : Int) - 1);
            if (this.item.hasAffix("PureHeart")) {
                var n: Int;
                n = 1 + Std.int((cast this.owner : en.Hero).curseCounter / 5.0);
                this.nbExecute = (n < 5 ? n : 5);
            }
        }
        this.owner._level.lAudio.playEvent(Audio.a.get("indulgence_trigger", SoundType.Active), null, null, null);
        if (this.nbExecute > 0) {
            var itemData3: Rows.ItemRow2;
            if (this.item == null) {
                itemData3 = null;
            } else {
                var item6: tool.InventItem;
                item6 = this.item;
                if (item6._itemData == null) {
                    var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem3 = Data.item;
                    var kind4: tool.InventItemKind;
                    kind4 = item6.kind;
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
                itemData3 = (cast item6._itemData);
            }
            super.setDurationS(cast(itemData3.props.duration3, Float) + 0.1);
            var cd2: tool.Cooldown = this.cd;
            var cd3: tool.Cooldown = this.cd;
            var itemData4: Rows.ItemRow2;
            if (this.item == null) {
                itemData4 = null;
            } else {
                var item7: tool.InventItem;
                item7 = this.item;
                if (item7._itemData == null) {
                    var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem4 = Data.item;
                    var kind5: tool.InventItemKind;
                    kind5 = item7.kind;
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
                itemData4 = (cast item7._itemData);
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
        var dh: tool.DecisionHelper<en.Mob> = new tool.DecisionHelper<en.Mob>((cast (cast this.owner._level.entitiesByClass.get(32068) : Array<en.Mob>) : Array<en.Mob>));
        dh.remove(function(item) {
            var flag: Bool;
            if (item.life > 0 && !item.destroyed && item._targetable && this.owner.isOpponent(item)) {
                var owner2: Entity;
                owner2 = this.owner;
                var is2: Bool;
                var tr0_var361_2: Bool;
                var levelMap: level.LevelMap;
                var levelMap2: level.LevelMap;
                var levelMap3: level.LevelMap;
                var levelMap4: level.LevelMap;
                var fastSpot: level.LevelTypes.SpotFlags;
                var levelMap5: level.LevelMap;
                var levelMap6: level.LevelMap;
                var levelMap7: level.LevelMap;
                var fastSpot2: level.LevelTypes.SpotFlags;
                var tr0_var354: Int;
                var levelMap8: level.LevelMap;
                var levelMap9: level.LevelMap;
                var levelMap10: level.LevelMap;
                var fastSpot3: level.LevelTypes.SpotFlags;
                var levelMap11: level.LevelMap;
                var levelMap12: level.LevelMap;
                var levelMap13: level.LevelMap;
                var fastSpot4: level.LevelTypes.SpotFlags;
                var tr0_var615: Int;

                var tr0_rtLimit0:Null<Int> = null;
                var tr0_rtOwner0:Entity = owner2;
                var hasColl: Bool;
                if (Std.is(item, en.inter.Door) || Std.is(item, en.active.EtheralDoorSocle)) {
                    if (owner2._level == null) {
                        levelMap = null;
                    } else {
                        levelMap = owner2._level.map;
                    }
                    var tr0_eCx: Int = item.cx;
                    var tr0_eCy: Int = item.cy;
                    hasColl = levelMap.hasColl(tr0_eCx, tr0_eCy);
                } else {
                    hasColl = false;
                }
                if (hasColl) {
                    tr0_var361_2 = owner2.sightCheckCase(item.cx - 1, item.cy, (null : Null<Int>)) || owner2.sightCheckCase(item.cx + 1, item.cy, (null : Null<Int>));
                } else {
                    var ownerCx: Int = Std.int((owner2.cx + owner2.xr) * 24.0 / 24.0);
                    var ownerCenterCy: Int = Std.int(((owner2.cy + owner2.yr) * 24.0 - owner2.hei * 0.5) / 24.0);
                    var targetCx: Int = Std.int((item.cx + item.xr) * 24.0 / 24.0);
                    var targetCenterCy: Int = Std.int(((item.cy + item.yr) * 24.0 - item.hei * 0.5) / 24.0);
                    if (tr0_rtLimit0 != null) {
                        var tr0_var127: Int = ownerCx;
                        var tr0_var29: Int = ownerCenterCy;
                        var tr0_var30: Int = targetCx;
                        var tr0_var31: Int = targetCenterCy;
                        if ((owner2 : Entity)._level == null) {
                            levelMap2 = null;
                        } else {
                            levelMap2 = (owner2 : Entity)._level.map;
                        }
                        var tr0_var37: Bool;
                        if (!(ownerCx >= 0 && ownerCx < levelMap2.wid && ownerCenterCy >= 0 && ownerCenterCy < levelMap2.hei) || levelMap2.hasColl(ownerCx, ownerCenterCy) && levelMap2.collisions[ownerCx + ownerCenterCy * levelMap2.wid] & 4 == 0) {
                            if (true) {
                                if ((owner2 : Entity)._level == null) {
                                    levelMap3 = null;
                                } else {
                                    levelMap3 = (owner2 : Entity)._level.map;
                                }
                                if (ownerCx >= 0 && ownerCx < levelMap3.wid && ownerCenterCy >= 0 && ownerCenterCy < levelMap3.hei) {
                                    if (levelMap3.collisions[ownerCx + ownerCenterCy * levelMap3.wid] & 8 != 0) {
                                        if (levelMap3.hasColl(ownerCx, ownerCenterCy + 1)) {
                                            var tr0_rtIndex = ownerCenterCy - 1;
                                            tr0_var37 = ownerCx >= 0 && ownerCx < levelMap3.wid && tr0_rtIndex >= 0 && tr0_rtIndex < levelMap3.hei && levelMap3.collisions[ownerCx + (tr0_rtIndex) * levelMap3.wid] & 512 != 0;
                                        } else {
                                            tr0_var37 = true;
                                        }
                                    } else {
                                        tr0_var37 = false;
                                    }
                                } else {
                                    tr0_var37 = false;
                                }
                            } else {
                                tr0_var37 = false;
                            }
                        } else {
                            tr0_var37 = true;
                        }
                        var tr0_var40: Bool;
                        if (!tr0_var37) {
                            if ((owner2 : Entity)._level == null) {
                                levelMap4 = null;
                            } else {
                                levelMap4 = (owner2 : Entity)._level.map;
                            }
                            var tr0_var217: Int = cast(tr0_rtLimit0, Int);
                            var cellIdx: Int = ownerCx + ownerCenterCy * levelMap4.wid;
                            if (cellIdx >= levelMap4.fastSpots.length) {
                                tr0_var40 = false;
                            } else {
                                fastSpot = levelMap4.fastSpots[cellIdx];
                                if (fastSpot != null && (tr0_var217 > 31 ? fastSpot.high : fastSpot.low) & 1 << tr0_var217 != 0) { tr0_var40 = true; } else { tr0_var40 = false; }
                            }
                        } else {
                            tr0_var40 = true;
                        }
                        var tr0_var341: Bool;
                        if (tr0_var40) {
                            if ((owner2 : Entity)._level == null) {
                                levelMap5 = null;
                            } else {
                                levelMap5 = (owner2 : Entity)._level.map;
                            }
                            var tr0_var44: Bool;
                            if (!(targetCx >= 0 && targetCx < levelMap5.wid && targetCenterCy >= 0 && targetCenterCy < levelMap5.hei) || levelMap5.hasColl(targetCx, targetCenterCy) && levelMap5.collisions[targetCx + targetCenterCy * levelMap5.wid] & 4 == 0) {
                                if (true) {
                                    if ((owner2 : Entity)._level == null) {
                                        levelMap6 = null;
                                    } else {
                                        levelMap6 = (owner2 : Entity)._level.map;
                                    }
                                    if (targetCx >= 0 && targetCx < levelMap6.wid && targetCenterCy >= 0 && targetCenterCy < levelMap6.hei) {
                                        if (levelMap6.collisions[targetCx + targetCenterCy * levelMap6.wid] & 8 != 0) {
                                            if (levelMap6.hasColl(targetCx, targetCenterCy + 1)) {
                                                var tr0_rtIndex = targetCenterCy - 1;
                                                tr0_var44 = targetCx >= 0 && targetCx < levelMap6.wid && tr0_rtIndex >= 0 && tr0_rtIndex < levelMap6.hei && levelMap6.collisions[targetCx + (tr0_rtIndex) * levelMap6.wid] & 512 != 0;
                                            } else {
                                                tr0_var44 = true;
                                            }
                                        } else {
                                            tr0_var44 = false;
                                        }
                                    } else {
                                        tr0_var44 = false;
                                    }
                                } else {
                                    tr0_var44 = false;
                                }
                            } else {
                                tr0_var44 = true;
                            }
                            var tr0_var45: Bool;
                            if (!tr0_var44) {
                                if ((owner2 : Entity)._level == null) {
                                    levelMap7 = null;
                                } else {
                                    levelMap7 = (owner2 : Entity)._level.map;
                                }
                                var tr0_var324: Int = cast(tr0_rtLimit0, Int);
                                var cellIdx: Int = targetCx + targetCenterCy * levelMap7.wid;
                                if (cellIdx >= levelMap7.fastSpots.length) {
                                    tr0_var45 = false;
                                } else {
                                    fastSpot2 = levelMap7.fastSpots[cellIdx];
                                    if (fastSpot2 != null && (tr0_var324 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << tr0_var324 != 0) { tr0_var45 = true; } else { tr0_var45 = false; }
                                }
                            } else {
                                tr0_var45 = true;
                            }
                            tr0_var341 = !tr0_var45;
                        } else {
                            tr0_var341 = true;
                        }
                        if (tr0_var341) {
                            tr0_var361_2 = false;
                        } else {
                            var diff: Int = targetCenterCy - ownerCenterCy;
                            var diff2: Int = targetCx - ownerCx;
                            var absDiff: Int = (diff < 0 ? -diff : diff);
                            var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
                            var tr0_var350: Bool = absDiff > absDiff2;
                            if (tr0_var350) {
                                tr0_var127 = ownerCenterCy;
                                tr0_var29 = ownerCx;
                                tr0_var30 = targetCenterCy;
                                tr0_var31 = targetCx;
                            }
                            if (tr0_var30 < tr0_var127) {
                                var tr0_var351: Int = tr0_var127;
                                tr0_var127 = tr0_var30;
                                tr0_var30 = tr0_var351;
                                var tr0_var352: Int = tr0_var29;
                                tr0_var29 = tr0_var31;
                                tr0_var31 = tr0_var352;
                            }
                            var diff3: Int = tr0_var30 - tr0_var127;
                            var diff4: Int = tr0_var31 - tr0_var29;
                            var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                            var absDiff4: Int = Math.floor(absDiff3);
                            var tr0_var360: Int = Math.floor(diff3 / 2.0);
                            var tr0_var49: Int = tr0_var29;
                            var tr0_var50: Int = (tr0_var29 < tr0_var31 ? 1 : -1);
                            var tr0_var361: Bool = true;
                            if (tr0_var350) {
                                for (i in tr0_var127...(tr0_var30 + 1)) {
                                    if (tr0_rtOwner0._level == null) {
                                        levelMap8 = null;
                                    } else {
                                        levelMap8 = tr0_rtOwner0._level.map;
                                    }
                                    var tr0_var58: Bool;
                                    if (!(tr0_var49 >= 0 && tr0_var49 < levelMap8.wid && i >= 0 && i < levelMap8.hei) || (tr0_var49 >= 0 && tr0_var49 < levelMap8.wid && i >= 0 && i < levelMap8.hei ? levelMap8.collisions[tr0_var49 + i * levelMap8.wid] & 1 != 0 : true) && levelMap8.collisions[tr0_var49 + i * levelMap8.wid] & 4 == 0) {
                                        if (true) {
                                            if (tr0_rtOwner0._level == null) {
                                                levelMap9 = null;
                                            } else {
                                                levelMap9 = tr0_rtOwner0._level.map;
                                            }
                                            if (tr0_var49 >= 0 && tr0_var49 < levelMap9.wid && i >= 0 && i < levelMap9.hei) {
                                                if (levelMap9.collisions[tr0_var49 + i * levelMap9.wid] & 8 != 0) {
                                                    if (levelMap9.hasColl(tr0_var49, i + 1)) {
                                                        var tr0_rtIndex = i - 1;
                                                        tr0_var58 = tr0_var49 >= 0 && tr0_var49 < levelMap9.wid && tr0_rtIndex >= 0 && tr0_rtIndex < levelMap9.hei && levelMap9.collisions[tr0_var49 + (tr0_rtIndex) * levelMap9.wid] & 512 != 0;
                                                    } else {
                                                        tr0_var58 = true;
                                                    }
                                                } else {
                                                    tr0_var58 = false;
                                                }
                                            } else {
                                                tr0_var58 = false;
                                            }
                                        } else {
                                            tr0_var58 = false;
                                        }
                                    } else {
                                        tr0_var58 = true;
                                    }
                                    var tr0_var60: Bool;
                                    if (!tr0_var58) {
                                        if (tr0_rtOwner0._level == null) {
                                            levelMap10 = null;
                                        } else {
                                            levelMap10 = tr0_rtOwner0._level.map;
                                        }
                                        var tr0_var453: Int = cast(tr0_rtLimit0, Int);
                                        var cellIdx: Int = tr0_var49 + i * levelMap10.wid;
                                        if (cellIdx >= levelMap10.fastSpots.length) {
                                            tr0_var60 = false;
                                        } else {
                                            fastSpot3 = levelMap10.fastSpots[cellIdx];
                                            if (fastSpot3 != null && (tr0_var453 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << tr0_var453 != 0) { tr0_var60 = true; } else { tr0_var60 = false; }
                                        }
                                    } else {
                                        tr0_var60 = true;
                                    }
                                    if (!tr0_var60) {
                                        tr0_var361 = false;
                                        break;
                                    }
                                    var diff: Int = tr0_var360 - absDiff4;
                                    tr0_var360 = diff;
                                    if (diff < 0) {
                                        tr0_var49 += tr0_var50;
                                        tr0_var360 += diff3;
                                    }
                                }
                            } else {
                                for (i in tr0_var127...(tr0_var30 + 1)) {
                                    if (tr0_rtOwner0._level == null) {
                                        levelMap11 = null;
                                    } else {
                                        levelMap11 = tr0_rtOwner0._level.map;
                                    }
                                    var tr0_var571: Bool;
                                    if (!(i >= 0 && i < levelMap11.wid && tr0_var49 >= 0 && tr0_var49 < levelMap11.hei) || (i >= 0 && i < levelMap11.wid && tr0_var49 >= 0 && tr0_var49 < levelMap11.hei ? levelMap11.collisions[i + tr0_var49 * levelMap11.wid] & 1 != 0 : true) && levelMap11.collisions[i + tr0_var49 * levelMap11.wid] & 4 == 0) {
                                        if (true) {
                                            if (tr0_rtOwner0._level == null) {
                                                levelMap12 = null;
                                            } else {
                                                levelMap12 = tr0_rtOwner0._level.map;
                                            }
                                            if (i >= 0 && i < levelMap12.wid && tr0_var49 >= 0 && tr0_var49 < levelMap12.hei) {
                                                if (levelMap12.collisions[i + tr0_var49 * levelMap12.wid] & 8 != 0) {
                                                    if (levelMap12.hasColl(i, tr0_var49 + 1)) {
                                                        var tr0_rtIndex = tr0_var49 - 1;
                                                        tr0_var571 = i >= 0 && i < levelMap12.wid && tr0_rtIndex >= 0 && tr0_rtIndex < levelMap12.hei && levelMap12.collisions[i + (tr0_rtIndex) * levelMap12.wid] & 512 != 0;
                                                    } else {
                                                        tr0_var571 = true;
                                                    }
                                                } else {
                                                    tr0_var571 = false;
                                                }
                                            } else {
                                                tr0_var571 = false;
                                            }
                                        } else {
                                            tr0_var571 = false;
                                        }
                                    } else {
                                        tr0_var571 = true;
                                    }
                                    var tr0_var581: Bool;
                                    if (!tr0_var571) {
                                        if (tr0_rtOwner0._level == null) {
                                            levelMap13 = null;
                                        } else {
                                            levelMap13 = tr0_rtOwner0._level.map;
                                        }
                                        var tr0_var575: Int = cast(tr0_rtLimit0, Int);
                                        var cellIdx: Int = i + tr0_var49 * levelMap13.wid;
                                        if (cellIdx >= levelMap13.fastSpots.length) {
                                            tr0_var581 = false;
                                        } else {
                                            fastSpot4 = levelMap13.fastSpots[cellIdx];
                                            if (fastSpot4 != null && (tr0_var575 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << tr0_var575 != 0) { tr0_var581 = true; } else { tr0_var581 = false; }
                                        }
                                    } else {
                                        tr0_var581 = true;
                                    }
                                    if (!tr0_var581) {
                                        tr0_var361 = false;
                                        break;
                                    }
                                    var diff: Int = tr0_var360 - absDiff4;
                                    tr0_var360 = diff;
                                    if (diff < 0) {
                                        tr0_var49 += tr0_var50;
                                        tr0_var360 += diff3;
                                    }
                                }
                            }
                            tr0_var361_2 = tr0_var361;
                        }
                    } else {
                        var tr0_var598: Int = ownerCx;
                        var tr0_var599: Int = ownerCenterCy;
                        var tr0_var600: Int = targetCx;
                        var tr0_var601: Int = targetCenterCy;
                        var tr0_var61: ((Int, Int) -> Bool) = (true ? owner2.isPositionEmptyWithoutOneWay : owner2.isPositionEmpty);
                        if (!(tr0_var61(ownerCx, ownerCenterCy) && tr0_var61(targetCx, targetCenterCy))) {
                            tr0_var361_2 = false;
                        } else {
                            var diff: Int = targetCenterCy - ownerCenterCy;
                            var diff2: Int = targetCx - ownerCx;
                            var absDiff: Int = (diff < 0 ? -diff : diff);
                            var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
                            var tr0_var611: Bool = absDiff > absDiff2;
                            if (tr0_var611) {
                                tr0_var598 = ownerCenterCy;
                                tr0_var599 = ownerCx;
                                tr0_var600 = targetCenterCy;
                                tr0_var601 = targetCx;
                            }
                            if (tr0_var600 < tr0_var598) {
                                var tr0_var612: Int = tr0_var598;
                                tr0_var598 = tr0_var600;
                                tr0_var600 = tr0_var612;
                                var tr0_var613: Int = tr0_var599;
                                tr0_var599 = tr0_var601;
                                tr0_var601 = tr0_var613;
                            }
                            var diff3: Int = tr0_var600 - tr0_var598;
                            var diff4: Int = tr0_var601 - tr0_var599;
                            var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                            var absDiff4: Int = Math.floor(absDiff3);
                            var tr0_var623: Int = Math.floor(diff3 / 2.0);
                            var tr0_var624: Int = tr0_var599;
                            var tr0_var625: Int = (tr0_var599 < tr0_var601 ? 1 : -1);
                            var tr0_var626: Bool = true;
                            if (tr0_var611) {
                                for (i in tr0_var598...(tr0_var600 + 1)) {
                                    if (!tr0_var61(tr0_var624, i)) {
                                        tr0_var626 = false;
                                        break;
                                    }
                                    var diff: Int = tr0_var623 - absDiff4;
                                    tr0_var623 = diff;
                                    if (diff < 0) {
                                        tr0_var624 += tr0_var625;
                                        tr0_var623 += diff3;
                                    }
                                }
                            } else {
                                for (i in tr0_var598...(tr0_var600 + 1)) {
                                    if (!tr0_var61(i, tr0_var624)) {
                                        tr0_var626 = false;
                                        break;
                                    }
                                    var diff: Int = tr0_var623 - absDiff4;
                                    tr0_var623 = diff;
                                    if (diff < 0) {
                                        tr0_var624 += tr0_var625;
                                        tr0_var623 += diff3;
                                    }
                                }
                            }
                            tr0_var361_2 = tr0_var626;
                        }
                    }
                }
                flag = !tr0_var361_2;
            } else {
                flag = true;
            }
            var flag2: Bool;
            if (!flag && item.canBeDetected()) {
                var owner3: Entity;
                owner3 = this.owner;
                var viewport: Viewport;
                viewport = this.owner._level.viewport;
                var cx8: Int;
                cx8 = item.cx;
                var cx9: Float;
                cx9 = item.cx;
                var xr5: Float;
                xr5 = item.xr;
                var value: Float;
                value = (cx9 + item.xr) * 24.0;
                var x2: Float;
                x2 = viewport.x;
                var diff: Float;
                diff = value - viewport.x;
                var absDiff: Float;
                absDiff = (diff < 0.0 ? -diff : diff);
                var wid: Int;
                wid = viewport.wid;
                var flag3: Bool;
                if (viewport.wid >> 1 >= absDiff) {
                    var cy8: Int;
                    cy8 = item.cy;
                    var cy9: Float;
                    cy9 = item.cy;
                    var yr4: Float;
                    yr4 = item.yr;
                    var value4: Float;
                    value4 = (cy9 + item.yr) * 24.0;
                    var hei6: Float;
                    hei6 = item.hei;
                    var value5: Float;
                    value5 = value4 - item.hei * 0.5;
                    var y2: Float;
                    y2 = viewport.y;
                    var diff: Float;
                    diff = value5 - viewport.y;
                    var absDiff: Float;
                    absDiff = (diff < 0.0 ? -diff : diff);
                    var hei7: Int;
                    hei7 = viewport.hei;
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
            var owner6: Entity;
            owner6 = this.owner;
            var dist: Float;
            if (owner6 == null) {
                dist = 99999.0;
            } else {
                var distSq: Float;
                if (owner6 == null) {
                    distSq = 99999.0;
                } else {
                    var cx18: Int;
                    cx18 = element6.cx;
                    var cx19: Float;
                    cx19 = element6.cx;
                    var xr10: Float;
                    xr10 = element6.xr;
                    var value10: Float;
                    value10 = cx19 + element6.xr;
                    var cx20: Int;
                    cx20 = owner6.cx;
                    var cx21: Float;
                    cx21 = owner6.cx;
                    var xr3: Float;
                    xr3 = owner6.xr;
                    var value11: Float;
                    value11 = value10 - (cx21 + owner6.xr);
                    var cy10: Int;
                    cy10 = element6.cy;
                    var cy11: Float;
                    cy11 = element6.cy;
                    var yr5: Float;
                    yr5 = element6.yr;
                    var value12: Float;
                    value12 = cy11 + element6.yr;
                    var hei2: Float;
                    hei2 = element6.hei;
                    var value13: Float;
                    value13 = value12 - 0.020833333333333332 * element6.hei;
                    var cy12: Int;
                    cy12 = owner6.cy;
                    var cy13: Float;
                    cy13 = owner6.cy;
                    var yr6: Float;
                    yr6 = owner6.yr;
                    var value14: Float;
                    value14 = cy13 + owner6.yr;
                    var hei3: Float;
                    hei3 = owner6.hei;
                    var value15: Float;
                    value15 = value14 - 0.020833333333333332 * owner6.hei;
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
