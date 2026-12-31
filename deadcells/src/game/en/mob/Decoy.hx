// This file has been completely decompiled.
package en.mob;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.data.GetText;
import libs.heaps.slib.HSprite;
import tool.Cooldown.Weapon;
import en.Active;

class Decoy extends en.Mob {
    public static function create(owner: Entity, g: en.Grenade, i: tool.InventItem): en.mob.Decoy {
        var e: en.mob.Decoy = new en.mob.Decoy(owner, g, i);
        e.init();
        return e;
    }

    public static var __eclids: Array<Int> = [7928, 32068, 38538];

    @:s public var da: Float = 0.0;
    @:s public var talkId: Int;
    @:s public var item: tool.InventItem;

    public function new(owner: Entity, g: en.Grenade, i: tool.InventItem) {
        var probeFlag: Bool = false;
        var omitted: Null<Int> = null;
        var enumParam: String;
        var e1: tool.Team.TeamIterator;
        var flag: Bool;
        var levelMap: LevelMap;
        var flag2: Bool;
        var levelMap2: LevelMap;
        var flag3: Bool;
        var levelMap3: LevelMap;
        var flag4: Bool;
        var levelMap4: LevelMap;
        var flag5: Bool;
        var n: Int;
        var levelMap5: LevelMap;
        var flag6: Bool;
        var levelMap6: LevelMap;
        var flag7: Bool;
        var levelMap7: LevelMap;
        var wid9: Int;
        var flag8: Bool;
        var fastSpots3: Array<SpotFlags>;
        var n2: Int;
        var flag9: Bool;
        var n3: Int;
        var levelMap8: LevelMap;
        var wid4: Int;
        var flag10: Bool;
        var wid10: Int;
        var levelMap9: LevelMap;
        var flag11: Bool;
        var levelMap10: LevelMap;
        var wid11: Int;
        var flag12: Bool;
        var fastSpots4: Array<SpotFlags>;
        var n4: Int;
        var n5: Int;
        var levelMap11: LevelMap;
        var wid12: Int;
        var flag13: Bool;
        var wid13: Int;
        var levelMap12: LevelMap;
        var flag14: Bool;
        var levelMap13: LevelMap;
        var wid14: Int;
        var flag15: Bool;
        var fastSpots5: Array<SpotFlags>;
        var n8: Int;
        var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool);
        var n9: Int;
        var n10: Int;
        var dir: Int;
        var tier: Int = owner.getRelevantTierFor(i);
        super(owner._level, g.cx, g.cy, "Decoy", tier, tier);
        this.parent = owner;
        this.item = i;
        this.xr = g.xr;
        this.yr = g.yr;
        var dir2: Int = (g.dir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != dir2) {
            this.onDirChange(dir2);
        }
        @:bypassAccessor this.dir = dir2;
        super.set_team(owner._team);
        this.talkId = 0;
        this.hei = 52.800000000000004;
        this.radius = 14.399999999999999;
        this.bumpResistance = 0.85;
        var cd2: tool.Cooldown = this.cd;
        var checkedCooldown = this.cd;
        cd2._setF(1115684864, (0.5 + Math.random() * 0.5) * checkedCooldown.baseFps, false);
        var cd3: tool.Cooldown = this.cd;
        var cd4: tool.Cooldown = this.cd;
        var item2: tool.InventItem = this.item;
        if (item2._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = item2.kind;
            switch (kind2) {
                case Weapon(enumParam884):
                    enumParam = enumParam884;
                case Active(enumParam885):
                    enumParam = enumParam885;
                case Talisman(enumParam886):
                    enumParam = enumParam886;
                case BagItem(enumParam887):
                    enumParam = enumParam887;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam888):
                    enumParam = enumParam888;
                case PreciousLoot(enumParam889):
                    enumParam = enumParam889;
                case Meta(enumParam890):
                    enumParam = enumParam890;
                case Perk(enumParam891):
                    enumParam = enumParam891;
                case Skin(enumParam892):
                    enumParam = enumParam892;
                case Head(enumParam893):
                    enumParam = enumParam893;
                case Aspect(enumParam894):
                    enumParam = enumParam894;
                case BossRushStatueUnlock(enumParam895):
                    enumParam = enumParam895;
            }
            item2._itemData = dataItem.byId.get(enumParam);
        }
        cd3._setF(132120576, cast(item2._itemData.props.duration, Float) * cd4.baseFps, false);
        this.isAlwaysUpdated = true;
        var value2: Null<Float> = 0.2;
        var value: Null<Float> = 0.3;
        if (value == null) {
            value = 0.1;
        }
        if (value2 == null) {
            value2 = 0.35;
        }
        this._level.fx.customMask(10204360, cast(value2, Float), 0.04, cast(value, Float), cast(value, Float) * 1.5, null);
        this._level.fx.smokeBomb((owner.cx + owner.xr) * 24.0, (owner.cy + owner.yr) * 24.0 - owner.hei * 0.5, 72.0, 10204360, null, null);
        var item3: tool.InventItem = this.item;
        if (item3._itemData == null) {
            var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind3: tool.InventItemKind = item3.kind;
            switch (kind3) {
                case Weapon(enumParam896):
                    enumParam = enumParam896;
                case Active(enumParam897):
                    enumParam = enumParam897;
                case Talisman(enumParam898):
                    enumParam = enumParam898;
                case BagItem(enumParam899):
                    enumParam = enumParam899;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam900):
                    enumParam = enumParam900;
                case PreciousLoot(enumParam901):
                    enumParam = enumParam901;
                case Meta(enumParam902):
                    enumParam = enumParam902;
                case Perk(enumParam903):
                    enumParam = enumParam903;
                case Skin(enumParam904):
                    enumParam = enumParam904;
                case Head(enumParam905):
                    enumParam = enumParam905;
                case Aspect(enumParam906):
                    enumParam = enumParam906;
                case BossRushStatueUnlock(enumParam907):
                    enumParam = enumParam907;
            }
            item3._itemData = dataItem2.byId.get(enumParam);
        }
        owner.setAffectS(48, cast(item3._itemData.props.duration, Float));
        this._level.lAudio.playEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/active/active_dummy_pop.wav", hxd.res.Sound); }) : hxd.res.Sound), null, null, null);
        for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 7928) : Array<en.mob.Decoy>)) {
            if (e != this) {
                e.destroy();
            }
        }
        if (owner._team == null) {
            e1 = null;
        } else {
            var team: tool.Team = owner._team;
            e1 = team.opponentsIterator.reset(team);
        }
        while (e1.hasNext()) {
            var e2: Entity = e1.next();
            if (!Std.is(e2, en.Mob)) {
                continue;
            }
            var e3: en.Mob = (cast e2 : en.Mob);
            if (e3.aTarget != owner) {
                if (!Std.is(this, en.inter.Door) && !Std.is(this, en.active.EtheralDoorSocle)) {
                    flag = false;
                } else {
                    if (e3._level == null) {
                        levelMap = null;
                    } else {
                        levelMap = e3._level.map;
                    }
                    var cx2: Int = this.cx;
                    var cy2: Int = this.cy;
                    if (cx2 >= 0 && cx2 < levelMap.wid && cy2 >= 0 && cy2 < levelMap.hei) {
                        flag = levelMap.collisions[cx2 + cy2 * levelMap.wid] & 1 != 0;
                    } else {
                        flag = true;
                    }
                }
                if (flag) {
                    var n12: Int = this.cx - 1;
                    flag2 = e3.sightCheckCase(n12, this.cy, (null : Null<Int>)) || e3.sightCheckCase(this.cx + 1, this.cy, (null : Null<Int>));
                } else {
                    var e3Cx2: Float = e3.cx;
                    var n13: Int = Std.int((e3Cx2 + e3.xr) * 24.0 / 24.0);
                    var e3Cy2: Float = e3.cy;
                    var value3: Float = (e3Cy2 + e3.yr) * 24.0;
                    var n14: Int = Std.int((value3 - e3.hei * 0.5) / 24.0);
                    var cx5: Float = this.cx;
                    var n15: Int = Std.int((cx5 + this.xr) * 24.0 / 24.0);
                    var cy5: Float = this.cy;
                    var value4: Float = (cy5 + this.yr) * 24.0;
                    var n16: Int = Std.int((value4 - this.hei * 0.5) / 24.0);
                    if (omitted != null) {
                        var n17: Int = n13;
                        var n6: Int = n14;
                        var n18: Int = n15;
                        var n7: Int = n16;
                        if (e3._level == null) {
                            levelMap2 = null;
                        } else {
                            levelMap2 = e3._level.map;
                        }
                        if (!(n13 >= 0 && n13 < levelMap2.wid && n14 >= 0 && n14 < levelMap2.hei) || (n13 >= 0 && n13 < levelMap2.wid && n14 >= 0 && n14 < levelMap2.hei ? levelMap2.collisions[n13 + n14 * levelMap2.wid] & 1 != 0 : true) && levelMap2.collisions[n13 + n14 * levelMap2.wid] & 4 == 0) {
                            if (probeFlag) {
                                if (e3._level == null) {
                                    levelMap3 = null;
                                } else {
                                    levelMap3 = e3._level.map;
                                }
                                if (n13 >= 0 && n13 < levelMap3.wid && n14 >= 0 && n14 < levelMap3.hei) {
                                    if (levelMap3.collisions[n13 + n14 * levelMap3.wid] & 8 != 0) {
                                        if (levelMap3.hasColl(n13, n14 + 1)) {
                                            var rtIndex = n14 - 1;
                                            flag4 = n13 >= 0 && n13 < levelMap3.wid && rtIndex >= 0 && rtIndex < levelMap3.hei && levelMap3.collisions[n13 + (rtIndex) * levelMap3.wid] & 512 != 0;
                                        } else {
                                            flag4 = true;
                                        }
                                    } else {
                                        flag4 = false;
                                    }
                                } else {
                                    flag4 = false;
                                }
                            } else {
                                flag4 = false;
                            }
                        } else {
                            flag4 = true;
                        }
                        if (!flag4) {
                            if (e3._level == null) {
                                levelMap4 = null;
                            } else {
                                levelMap4 = e3._level.map;
                            }
                            var omitted2: Int = cast(omitted, Int);
                            var n19: Int = n13 + n14 * levelMap4.wid;
                            if (n19 >= levelMap4.fastSpots.length) {
                                flag5 = false;
                            } else {
                                var fastSpot: SpotFlags = levelMap4.fastSpots[n19];
                                if (fastSpot != null && (omitted2 > 31 ? fastSpot.high : fastSpot.low) & 1 << omitted2 != 0) { flag5 = true; } else { flag5 = false; }
                            }
                        } else {
                            flag5 = true;
                        }
                        if (flag5) {
                            if (e3._level == null) {
                                levelMap5 = null;
                            } else {
                                levelMap5 = e3._level.map;
                            }
                            if (!(n15 >= 0 && n15 < levelMap5.wid && n16 >= 0 && n16 < levelMap5.hei) || (n15 >= 0 && n15 < levelMap5.wid && n16 >= 0 && n16 < levelMap5.hei ? levelMap5.collisions[n15 + n16 * levelMap5.wid] & 1 != 0 : true) && levelMap5.collisions[n15 + n16 * levelMap5.wid] & 4 == 0) {
                                if (probeFlag) {
                                    if (e3._level == null) {
                                        levelMap6 = null;
                                    } else {
                                        levelMap6 = e3._level.map;
                                    }
                                    if (n15 >= 0 && n15 < levelMap6.wid && n16 >= 0 && n16 < levelMap6.hei) {
                                        if (levelMap6.collisions[n15 + n16 * levelMap6.wid] & 8 != 0) {
                                            if (levelMap6.hasColl(n15, n16 + 1)) {
                                                var rtIndex = n16 - 1;
                                                flag7 = n15 >= 0 && n15 < levelMap6.wid && rtIndex >= 0 && rtIndex < levelMap6.hei && levelMap6.collisions[n15 + (rtIndex) * levelMap6.wid] & 512 != 0;
                                            } else {
                                                flag7 = true;
                                            }
                                        } else {
                                            flag7 = false;
                                        }
                                    } else {
                                        flag7 = false;
                                    }
                                } else {
                                    flag7 = false;
                                }
                            } else {
                                flag7 = true;
                            }
                            if (!flag7) {
                                if (e3._level == null) {
                                    levelMap7 = null;
                                } else {
                                    levelMap7 = e3._level.map;
                                }
                                var omitted3: Int = cast(omitted, Int);
                                var n20: Int = n15 + n16 * levelMap7.wid;
                                if (n20 >= levelMap7.fastSpots.length) {
                                    flag8 = false;
                                } else {
                                    var fastSpot2: SpotFlags = levelMap7.fastSpots[n20];
                                    if (fastSpot2 != null && (omitted3 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << omitted3 != 0) { flag8 = true; } else { flag8 = false; }
                                }
                            } else {
                                flag8 = true;
                            }
                            flag9 = !flag8;
                        } else {
                            flag9 = true;
                        }
                        if (flag9) {
                            flag2 = false;
                        } else {
                            var n21: Int = n16 - n14;
                            var n22: Int = n15 - n13;
                            var n23: Int = (n21 < 0 ? -n21 : n21);
                            var n24: Int = (n22 < 0 ? -n22 : n22);
                            var flag16: Bool = n23 > n24;
                            if (flag16) {
                                n17 = n14;
                                n6 = n13;
                                n18 = n16;
                                n7 = n15;
                            }
                            if (n18 < n17) {
                                var n25: Int = n17;
                                n17 = n18;
                                n18 = n25;
                                var n26: Int = n6;
                                n6 = n7;
                                n7 = n26;
                            }
                            var n27: Int = n18 - n17;
                            var n28: Int = n7 - n6;
                            var n29: Int = Math.floor(cast((n28 < 0 ? -n28 : n28), Int));
                            var n30: Int = Math.floor(n27 / 2.0);
                            var n11: Int = n6;
                            var n31: Int = (n6 < n7 ? 1 : -1);
                            var flag17: Bool = true;
                            if (flag16) {
                                for (i2 in n17...(n18 + 1)) {
                                    if (e3._level == null) {
                                        levelMap8 = null;
                                    } else {
                                        levelMap8 = e3._level.map;
                                    }
                                    if (!(n11 >= 0 && n11 < levelMap8.wid && i2 >= 0 && i2 < levelMap8.hei) || (n11 >= 0 && n11 < levelMap8.wid && i2 >= 0 && i2 < levelMap8.hei ? levelMap8.collisions[n11 + i2 * levelMap8.wid] & 1 != 0 : true) && levelMap8.collisions[n11 + i2 * levelMap8.wid] & 4 == 0) {
                                        if (probeFlag) {
                                            if (e3._level == null) {
                                                levelMap9 = null;
                                            } else {
                                                levelMap9 = e3._level.map;
                                            }
                                            if (n11 >= 0 && n11 < levelMap9.wid && i2 >= 0 && i2 < levelMap9.hei) {
                                                if (levelMap9.collisions[n11 + i2 * levelMap9.wid] & 8 != 0) {
                                                    if (levelMap9.hasColl(n11, i2 + 1)) {
                                                        var rtIndex = i2 - 1;
                                                        flag11 = n11 >= 0 && n11 < levelMap9.wid && rtIndex >= 0 && rtIndex < levelMap9.hei && levelMap9.collisions[n11 + (rtIndex) * levelMap9.wid] & 512 != 0;
                                                    } else {
                                                        flag11 = true;
                                                    }
                                                } else {
                                                    flag11 = false;
                                                }
                                            } else {
                                                flag11 = false;
                                            }
                                        } else {
                                            flag11 = false;
                                        }
                                    } else {
                                        flag11 = true;
                                    }
                                    if (!flag11) {
                                        if (e3._level == null) {
                                            levelMap10 = null;
                                        } else {
                                            levelMap10 = e3._level.map;
                                        }
                                        var omitted4: Int = cast(omitted, Int);
                                        var n32: Int = n11 + i2 * levelMap10.wid;
                                        if (n32 >= levelMap10.fastSpots.length) {
                                            flag12 = false;
                                        } else {
                                            var fastSpot3: SpotFlags = levelMap10.fastSpots[n32];
                                            if (fastSpot3 != null && (omitted4 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << omitted4 != 0) { flag12 = true; } else { flag12 = false; }
                                        }
                                    } else {
                                        flag12 = true;
                                    }
                                    if (!flag12) {
                                        flag17 = false;
                                        break;
                                    }
                                    var n33: Int = n30 - n29;
                                    n30 = n33;
                                    if (n33 < 0) {
                                        n11 += n31;
                                        n30 += n27;
                                    }
                                }
                            } else {
                                for (i3 in n17...(n18 + 1)) {
                                    if (e3._level == null) {
                                        levelMap11 = null;
                                    } else {
                                        levelMap11 = e3._level.map;
                                    }
                                    if (!(i3 >= 0 && i3 < levelMap11.wid && n11 >= 0 && n11 < levelMap11.hei) || (i3 >= 0 && i3 < levelMap11.wid && n11 >= 0 && n11 < levelMap11.hei ? levelMap11.collisions[i3 + n11 * levelMap11.wid] & 1 != 0 : true) && levelMap11.collisions[i3 + n11 * levelMap11.wid] & 4 == 0) {
                                        if (probeFlag) {
                                            if (e3._level == null) {
                                                levelMap12 = null;
                                            } else {
                                                levelMap12 = e3._level.map;
                                            }
                                            if (i3 >= 0 && i3 < levelMap12.wid && n11 >= 0 && n11 < levelMap12.hei) {
                                                if (levelMap12.collisions[i3 + n11 * levelMap12.wid] & 8 != 0) {
                                                    if (levelMap12.hasColl(i3, n11 + 1)) {
                                                        var rtIndex = n11 - 1;
                                                        flag14 = i3 >= 0 && i3 < levelMap12.wid && rtIndex >= 0 && rtIndex < levelMap12.hei && levelMap12.collisions[i3 + (rtIndex) * levelMap12.wid] & 512 != 0;
                                                    } else {
                                                        flag14 = true;
                                                    }
                                                } else {
                                                    flag14 = false;
                                                }
                                            } else {
                                                flag14 = false;
                                            }
                                        } else {
                                            flag14 = false;
                                        }
                                    } else {
                                        flag14 = true;
                                    }
                                    if (!flag14) {
                                        if (e3._level == null) {
                                            levelMap13 = null;
                                        } else {
                                            levelMap13 = e3._level.map;
                                        }
                                        var omitted5: Int = cast(omitted, Int);
                                        var n34: Int = i3 + n11 * levelMap13.wid;
                                        if (n34 >= levelMap13.fastSpots.length) {
                                            flag15 = false;
                                        } else {
                                            var fastSpot4: SpotFlags = levelMap13.fastSpots[n34];
                                            if (fastSpot4 != null && (omitted5 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << omitted5 != 0) { flag15 = true; } else { flag15 = false; }
                                        }
                                    } else {
                                        flag15 = true;
                                    }
                                    if (!flag15) {
                                        flag17 = false;
                                        break;
                                    }
                                    var n35: Int = n30 - n29;
                                    n30 = n35;
                                    if (n35 < 0) {
                                        n11 += n31;
                                        n30 += n27;
                                    }
                                }
                            }
                            flag2 = flag17;
                        }
                    } else {
                        var n36: Int = n13;
                        var n37: Int = n14;
                        var n38: Int = n15;
                        var n39: Int = n16;
                        if (probeFlag) {
                            isPositionEmptyWithoutOneWay = e3.isPositionEmptyWithoutOneWay;
                        } else {
                            isPositionEmptyWithoutOneWay = e3.isPositionEmpty;
                        }
                        if (!(isPositionEmptyWithoutOneWay(n13, n14) && isPositionEmptyWithoutOneWay(n15, n16))) {
                            flag2 = false;
                        } else {
                            var n40: Int = n16 - n14;
                            var n41: Int = n15 - n13;
                            var n42: Int = (n40 < 0 ? -n40 : n40);
                            var n43: Int = (n41 < 0 ? -n41 : n41);
                            var flag18: Bool = n42 > n43;
                            if (flag18) {
                                n36 = n14;
                                n37 = n13;
                                n38 = n16;
                                n39 = n15;
                            }
                            if (n38 < n36) {
                                var n44: Int = n36;
                                n36 = n38;
                                n38 = n44;
                                var n45: Int = n37;
                                n37 = n39;
                                n39 = n45;
                            }
                            var n46: Int = n38 - n36;
                            var n47: Int = n39 - n37;
                            var n48: Int = Math.floor(cast((n47 < 0 ? -n47 : n47), Int));
                            var n49: Int = Math.floor(n46 / 2.0);
                            var n50: Int = n37;
                            var n51: Int = (n37 < n39 ? 1 : -1);
                            var flag19: Bool = true;
                            if (flag18) {
                                for (i4 in n36...(n38 + 1)) {
                                    if (!isPositionEmptyWithoutOneWay(n50, i4)) {
                                        flag19 = false;
                                        break;
                                    }
                                    var n52: Int = n49 - n48;
                                    n49 = n52;
                                    if (n52 < 0) {
                                        n50 += n51;
                                        n49 += n46;
                                    }
                                }
                            } else {
                                for (i5 in n36...(n38 + 1)) {
                                    if (!isPositionEmptyWithoutOneWay(i5, n50)) {
                                        flag19 = false;
                                        break;
                                    }
                                    var n53: Int = n49 - n48;
                                    n49 = n53;
                                    if (n53 < 0) {
                                        n50 += n51;
                                        n49 += n46;
                                    }
                                }
                            }
                            flag2 = flag19;
                        }
                    }
                }
            } else {
                flag2 = true;
            }
            if (flag2) {
                e3.removeAllThreatFor(owner);
                e3.addThreat(owner, 1.0);
                e3.addThreat(this, 50.0);
                if (owner == null) {
                    dir = e3.dir;
                } else {
                    var e3Cx4: Float = e3.cx;
                    var value5: Float = (e3Cx4 + e3.xr) * 24.0;
                    var ownerCx: Float = owner.cx;
                    if ((ownerCx + owner.xr) * 24.0 < value5) {
                        dir = -1;
                    } else {
                        dir = 1;
                    }
                }
                e3.bump(dir * 0.3, 0.0, null);
            }
        }
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "decoy", 0.5, 0.95, null, true, null, null);
        super.setDepth(Const.DP_ROOM_FRONT);
        super.enableBar(13608596, false);
    }

    public override function behaviourAi(): Void {
    }

    public override function setDirDelayed(d: Int): Bool {
        return false;
    }

    public override function onTouch(e: Entity): Void {
        var value: Float;
        var value2: Float;
        var flag: Bool;
        var flag2: Bool;
        var flag3: Bool;
        super.onTouch(e);
        if (Std.is(e, en.Mob) && super.isOpponent(e)) {
            if (e == null) {
                value = 99999.0;
            } else {
                if (e == null) {
                    value2 = 99999.0;
                } else {
                    value2 = (this.cx + this.xr - (e.cx + e.xr)) * (this.cx + this.xr - (e.cx + e.xr)) + (this.cy + this.yr - 0.020833333333333332 * this.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei)) * (this.cy + this.yr - 0.020833333333333332 * this.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei));
                }
                value = Math.sqrt(value2);
            }
            flag = value <= 1.0;
        } else {
            flag = false;
        }
        if (flag) {
            var cd2: tool.Cooldown = this.cd;
            var n: Int = -1874853888 | (e.__uid & 2097151);
            var value3: Float = 0.6 * this.cd.baseFps;
            if (cd2.fastCheck.exists(n)) {
                flag2 = true;
            } else {
                cd2._setF(n, value3, false);
                flag2 = false;
            }
            flag3 = !flag2;
        } else {
            flag3 = false;
        }
        if (flag3) {
            e.bump((e == null ? this.dir : ((e.cx + e.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1)) * 0.1, 0.0, null);
        }
    }

    public override function onDamage(a: tool.atk.AttackData): Void {
        var carrier: Entity;
        var carrier2: Entity;
        super.onDamage(a);
        if (a.carrier != null) {
            carrier = a.carrier;
        } else {
            carrier = a.source;
        }
        if (carrier != null) {
            var aRawFinalDmg: Float = a.rawFinalDmg;
            var value: Float = Std.int((aRawFinalDmg > 0.0 ? aRawFinalDmg + 0.5 : (aRawFinalDmg < 0.0 ? aRawFinalDmg - 0.5 : 0.0))) / 150.0;
            var p: Float = (value < 0.0 ? 0.0 : (value > 1.0 ? 1.0 : value));
            var spr: HSprite = this.spr;
            if (a.carrier != null) {
                carrier2 = a.carrier;
            } else {
                carrier2 = a.source;
            }
            spr.rotation += -((this.cx + this.xr) * 24.0 < (carrier2.cx + carrier2.xr) * 24.0 ? -1 : 1) * (0.1 + 0.8 * p);
        }
        if (a.source != null && a.isSuccess() && (a.hasTag(18) || a.source != null && a.carrier == null && !a.hasTag(14) && !a.hasTag(29))) {
            var aSource: Entity = a.source;
            aSource.dx *= 0.3;
            var aSource2: Entity = a.source;
            aSource2.dy *= 0.3;
            var aSource3: Entity = a.source;
            aSource3.bdx *= 0.3;
            var aSource4: Entity = a.source;
            aSource4.bdy *= 0.3;
            a.source.setAffectS(8, 0.5 * a.source.getDiminishingFactor(55, 1, 5, null));
        }
        var audioTmp = this._level.lAudio;
        var loaderTmp = hxd.Res.get_loader();
        audioTmp.playEventAt((cast loaderTmp.loadCache("sfx/weapon/weapon_shield_block.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 0.8, null, null);
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var spr2: HSprite = this.spr;
        spr2.scaleX *= -1.0;
        this.da += (0.0 - this.spr.rotation) * 0.1 * super.get_tmod();
        var da: Float = this.da;
        if ((da < 0.0 ? -da : da) >= 0.5) {
            var da2: Float = this.da;
            this.da = (da2 > 0.0 ? 1 : (da2 < 0.0 ? -1 : 0)) * 0.5;
        }
        var spr3: HSprite = this.spr;
        var value: Float = this.spr.rotation + this.da * super.get_tmod();
        spr3.rotation = (value < -1.57 ? -1.57 : (value > 1.57 ? 1.57 : value));
        this.da *= Math.pow(0.9, super.get_tmod());
    }

    public override function onDie(): Void {
        super.onDie();
        this.detonate();
    }

    public function detonate(): Void {
        var enumParam: String;
        var downcast: en.Hero;
        var e1: tool.Team.TeamIterator;
        var value: Float;
        var cx4: Int;
        var cx5: Float;
        var xr3: Float;
        var value2: Float;
        var cy4: Int;
        var cy5: Float;
        var yr3: Float;
        var value3: Float;
        var hei2: Float;
        var value4: Float;
        var e2Cx: Int;
        var e2Cx2: Float;
        var e2Xr: Float;
        var value5: Float;
        var e2Cy: Int;
        var e2Cy2: Float;
        var e2Yr: Float;
        var value6: Float;
        var e2Hei: Float;
        var value7: Float;
        var flag: Bool;
        var flag2: Bool;
        var levelMap: LevelMap;
        var e2Cx3: Int;
        var e2Cy3: Int;
        var wid2: Int;
        var e2Cx4: Int;
        var n2: Int;
        var e2Cy4: Int;
        var tr0_var361_2: Bool;
        var cx6: Int;
        var cx7: Float;
        var xr4: Float;
        var n3: Int;
        var cy6: Int;
        var cy7: Float;
        var yr4: Float;
        var value8: Float;
        var hei3: Float;
        var n4: Int;
        var e2Cx5: Int;
        var e2Cx6: Float;
        var e2Xr2: Float;
        var n5: Int;
        var e2Cy5: Int;
        var e2Cy6: Float;
        var e2Yr2: Float;
        var value9: Float;
        var e2Hei2: Float;
        var n6: Int;
        var n7: Int;
        var n8: Int;
        var n9: Int;
        var n10: Int;
        var levelMap2: LevelMap;
        var wid3: Int;
        var flag3: Bool;
        var wid5: Int;
        var levelMap3: LevelMap;
        var list: Array<Int>;
        var n11: Int;
        var n12: Int;
        var n13: Int;
        var flag4: Bool;
        var levelMap4: LevelMap;
        var n14: Int;
        var wid6: Int;
        var n15: Int;
        var flag5: Bool;
        var fastSpots2: Array<SpotFlags>;
        var spotFlags: SpotFlags;
        var n16: Int;
        var levelMap5: LevelMap;
        var wid7: Int;
        var flag6: Bool;
        var wid8: Int;
        var levelMap6: LevelMap;
        var list2: Array<Int>;
        var n17: Int;
        var n18: Int;
        var n19: Int;
        var flag7: Bool;
        var levelMap7: LevelMap;
        var n20: Int;
        var wid9: Int;
        var n21: Int;
        var flag8: Bool;
        var fastSpots3: Array<SpotFlags>;
        var spotFlags2: SpotFlags;
        var n22: Int;
        var flag9: Bool;
        var n23: Int;
        var n24: Int;
        var n25: Int;
        var n26: Int;
        var flag10: Bool;
        var n27: Int;
        var n28: Int;
        var n29: Int;
        var n30: Int;
        var n31: Int;
        var n32: Int;
        var n33: Int;
        var n34: Int;
        var flag11: Bool;
        var n35: Int;
        var levelMap8: LevelMap;
        var wid4: Int;
        var flag12: Bool;
        var wid10: Int;
        var levelMap9: LevelMap;
        var list3: Array<Int>;
        var n36: Int;
        var n37: Int;
        var n38: Int;
        var flag13: Bool;
        var levelMap10: LevelMap;
        var n39: Int;
        var wid11: Int;
        var n40: Int;
        var flag14: Bool;
        var fastSpots4: Array<SpotFlags>;
        var spotFlags3: SpotFlags;
        var n41: Int;
        var n42: Int;
        var n43: Int;
        var levelMap11: LevelMap;
        var wid12: Int;
        var flag15: Bool;
        var wid13: Int;
        var levelMap12: LevelMap;
        var list4: Array<Int>;
        var n44: Int;
        var n45: Int;
        var n46: Int;
        var flag16: Bool;
        var levelMap13: LevelMap;
        var n47: Int;
        var wid14: Int;
        var n48: Int;
        var flag17: Bool;
        var fastSpots5: Array<SpotFlags>;
        var spotFlags4: SpotFlags;
        var n49: Int;
        var n50: Int;
        var n51: Int;
        var n52: Int;
        var n53: Int;
        var n54: Int;
        var fn: ((Int, Int) -> Bool);
        var n55: Int;
        var n56: Int;
        var n57: Int;
        var n58: Int;
        var flag18: Bool;
        var n59: Int;
        var n60: Int;
        var n61: Int;
        var n62: Int;
        var n63: Int;
        var n64: Int;
        var n65: Int;
        var n66: Int;
        var flag19: Bool;
        var n67: Int;
        var flag20: Bool;
        var n68: Int;
        var n69: Int;
        var flag21: Bool;
        var n70: Int;
        var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind6: tool.InventItemKind;
        var byId3: haxe.ds.StringMap<Dynamic>;
        var item8: tool.InventItem;
        var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind7: tool.InventItemKind;
        var byId4: haxe.ds.StringMap<Dynamic>;
        var itemData: Rows.ItemRow2;
        var props4: Rows.ItemRowProps;
        var debuff: Null<Float>;
        var flag22: Bool;
        var value10: Float;
        var value11: Float;
        var cx8: Int;
        var cx9: Float;
        var xr5: Float;
        var value12: Float;
        var entityCx: Int;
        var entityCx2: Float;
        var entityXr: Float;
        var value13: Float;
        var cy8: Int;
        var cy9: Float;
        var yr5: Float;
        var value14: Float;
        var hei4: Float;
        var value15: Float;
        var entityCy: Int;
        var entityCy2: Float;
        var entityYr: Float;
        var value16: Float;
        var entityHei: Float;
        var value17: Float;
        var item11: tool.InventItem;
        var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind8: tool.InventItemKind;
        var byId5: haxe.ds.StringMap<Dynamic>;
        var itemData2: Rows.ItemRow2;
        var props5: Rows.ItemRowProps;
        var distance: Null<Float>;
        var level2: pr.Level;
        var gameHero: en.Hero;
        var item12: tool.InventItem;
        var dataItem8: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind9: tool.InventItemKind;
        var byId6: haxe.ds.StringMap<Dynamic>;
        var itemData3: Rows.ItemRow2;
        var dataItem9: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind10: tool.InventItemKind;
        var item3: tool.InventItem = this.item;
        if (item3._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = item3.kind;
            switch (kind2) {
                case Weapon(enumParam1153):
                    enumParam = enumParam1153;
                case Active(enumParam1154):
                    enumParam = enumParam1154;
                case Talisman(enumParam1155):
                    enumParam = enumParam1155;
                case BagItem(enumParam1156):
                    enumParam = enumParam1156;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam1157):
                    enumParam = enumParam1157;
                case PreciousLoot(enumParam1158):
                    enumParam = enumParam1158;
                case Meta(enumParam1159):
                    enumParam = enumParam1159;
                case Perk(enumParam1160):
                    enumParam = enumParam1160;
                case Skin(enumParam1161):
                    enumParam = enumParam1161;
                case Head(enumParam1162):
                    enumParam = enumParam1162;
                case Aspect(enumParam1163):
                    enumParam = enumParam1163;
                case BossRushStatueUnlock(enumParam1164):
                    enumParam = enumParam1164;
            }
            item3._itemData = dataItem.byId.get(enumParam);
        }
        var r: Float = 24.0 * cast(item3._itemData.props.distance, Float);
        this._level.fx.decoyExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, r);
        var audioTmp = this._level.lAudio;
        var loaderTmp = hxd.Res.get_loader();
        audioTmp.playEventAt((cast loaderTmp.loadCache("sfx/active/active_grenade_explo.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, cast 1, null, null);
        this._level.viewport.shakeS(0.7, 1.5, 2.0);
        var item4: tool.InventItem = this.item;
        if (item4._itemData == null) {
            var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind3: tool.InventItemKind = item4.kind;
            switch (kind3) {
                case Weapon(enumParam1165):
                    enumParam = enumParam1165;
                case Active(enumParam1166):
                    enumParam = enumParam1166;
                case Talisman(enumParam1167):
                    enumParam = enumParam1167;
                case BagItem(enumParam1168):
                    enumParam = enumParam1168;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam1169):
                    enumParam = enumParam1169;
                case PreciousLoot(enumParam1170):
                    enumParam = enumParam1170;
                case Meta(enumParam1171):
                    enumParam = enumParam1171;
                case Perk(enumParam1172):
                    enumParam = enumParam1172;
                case Skin(enumParam1173):
                    enumParam = enumParam1173;
                case Head(enumParam1174):
                    enumParam = enumParam1174;
                case Aspect(enumParam1175):
                    enumParam = enumParam1175;
                case BossRushStatueUnlock(enumParam1176):
                    enumParam = enumParam1176;
            }
            item4._itemData = dataItem2.byId.get(enumParam);
        }
        var throwPow: Null<Float> = item4._itemData.props.bump;
        var item5: tool.InventItem = this.item;
        if (item5._itemData == null) {
            var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind4: tool.InventItemKind = item5.kind;
            switch (kind4) {
                case Weapon(enumParam1177):
                    enumParam = enumParam1177;
                case Active(enumParam1178):
                    enumParam = enumParam1178;
                case Talisman(enumParam1179):
                    enumParam = enumParam1179;
                case BagItem(enumParam1180):
                    enumParam = enumParam1180;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam1181):
                    enumParam = enumParam1181;
                case PreciousLoot(enumParam1182):
                    enumParam = enumParam1182;
                case Meta(enumParam1183):
                    enumParam = enumParam1183;
                case Perk(enumParam1184):
                    enumParam = enumParam1184;
                case Skin(enumParam1185):
                    enumParam = enumParam1185;
                case Head(enumParam1186):
                    enumParam = enumParam1186;
                case Aspect(enumParam1187):
                    enumParam = enumParam1187;
                case BossRushStatueUnlock(enumParam1188):
                    enumParam = enumParam1188;
            }
            item5._itemData = dataItem3.byId.get(enumParam);
        }
        var n: Null<Int> = item5._itemData.props.count;
        var n71: Int = 0;
        while (true) {
            if (n71 >= cast(n, Int)) {
                break;
            }
            var i: Int = n71;
            n71++;
            var parent: Entity = this.parent;
            downcast = Std.downcast(parent, en.Hero);
            var item6: tool.InventItem = this.item;
            var item7: tool.InventItem = this.item;
            if (item7._itemData == null) {
                var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var kind5: tool.InventItemKind = item7.kind;
                switch (kind5) {
                    case Weapon(enumParam1189):
                        enumParam = enumParam1189;
                    case Active(enumParam1190):
                        enumParam = enumParam1190;
                    case Talisman(enumParam1191):
                        enumParam = enumParam1191;
                    case BagItem(enumParam1192):
                        enumParam = enumParam1192;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam1193):
                        enumParam = enumParam1193;
                    case PreciousLoot(enumParam1194):
                        enumParam = enumParam1194;
                    case Meta(enumParam1195):
                        enumParam = enumParam1195;
                    case Perk(enumParam1196):
                        enumParam = enumParam1196;
                    case Skin(enumParam1197):
                        enumParam = enumParam1197;
                    case Head(enumParam1198):
                        enumParam = enumParam1198;
                    case Aspect(enumParam1199):
                        enumParam = enumParam1199;
                    case BossRushStatueUnlock(enumParam1200):
                        enumParam = enumParam1200;
                }
                var byId2: haxe.ds.StringMap<Dynamic> = dataItem4.byId;
                item7._itemData = dataItem4.byId.get(enumParam);
            }
            var itemData4: Rows.ItemRow2 = (cast item7._itemData);
            var props2: Rows.ItemRowProps = item7._itemData.props;
            var castTime2: Null<Float> = props2.castTime;
            var castTime3: Float = cast(props2.castTime, Float);
            var value18: Float = 0.8 * i / cast(n, Int);
            var e: en.gr.ClusterBombSub = new en.gr.ClusterBombSub(downcast, item6, castTime3 * (0.2 + value18));
            e.init();
            var cx2: Int = this.cx;
            var cx3: Float = this.cx;
            var xr2: Float = this.xr;
            var value19: Float = cx3 + this.xr;
            var cy2: Int = this.cy;
            var cy3: Float = this.cy;
            var yr2: Float = this.yr;
            e.setPosPixel(value19 * 24.0, (cy3 + this.yr) * 24.0 - 1.0);
            e.throwFree(-cast(throwPow, Float) * 0.5 + cast(throwPow, Float) * i / (cast(n, Int) - 1) + Math.random() * 0.1 * (Std.random(2) * 2 - 1), -(0.4 + Math.random() * 0.29999999999999993));
        }
        var hasHitSomething: Bool = false;
        if (this._team == null) {
            e1 = null;
        } else {
            var team: tool.Team = this._team;
            e1 = team.opponentsIterator.reset(team);
        }
        while (e1.hasNext()) {
            var e2: Entity = e1.next();
            if (e2.life > 0 && !e2.destroyed && e2.canBeHitBy(this)) {
                if (e2 == null) {
                    value = 99999.0;
                } else {
                    cx4 = this.cx;
                    cx5 = this.cx;
                    xr3 = this.xr;
                    value2 = (cx5 + this.xr) * 24.0;
                    cy4 = this.cy;
                    cy5 = this.cy;
                    yr3 = this.yr;
                    value3 = (cy5 + this.yr) * 24.0;
                    hei2 = this.hei;
                    value4 = value3 - this.hei * 0.5;
                    e2Cx = e2.cx;
                    e2Cx2 = e2.cx;
                    e2Xr = e2.xr;
                    value5 = (e2Cx2 + e2.xr) * 24.0;
                    e2Cy = e2.cy;
                    e2Cy2 = e2.cy;
                    e2Yr = e2.yr;
                    value6 = (e2Cy2 + e2.yr) * 24.0;
                    e2Hei = e2.hei;
                    value7 = e2.hei * 0.5;
                    value = Math.sqrt((value2 - value5) * (value2 - value5) + (value4 - (value6 - value7)) * (value4 - (value6 - value7)));
                }
                flag = value <= r;
            } else {
                flag = false;
            }
            if (flag) {
                var tr0_var9: level.LevelMap;
                var tr0_var129: level.LevelMap;
                var tr0_var16: level.LevelMap;
                var tr0_var215: level.LevelMap;
                var tr0_var41: level.LevelTypes.SpotFlags;
                var tr0_var231: level.LevelMap;
                var tr0_var35: level.LevelMap;
                var tr0_var322: level.LevelMap;
                var tr0_var332: level.LevelTypes.SpotFlags;
                var tr0_var354: Int;
                var tr0_var364: level.LevelMap;
                var tr0_var397: level.LevelMap;
                var tr0_var451: level.LevelMap;
                var tr0_var461: level.LevelTypes.SpotFlags;
                var tr0_var480: level.LevelMap;
                var tr0_var516: level.LevelMap;
                var tr0_var573: level.LevelMap;
                var tr0_var584: level.LevelTypes.SpotFlags;
                var tr0_var615: Int;
                var tr0_rtFlag0:Bool = false;
                var tr0_rtLimit0:Null<Int> = null;
                var tr0_rtOwner0:Entity = this;
                var tr0_var13: Bool;
                if (Std.is(e2, en.inter.Door) || Std.is(e2, en.active.EtheralDoorSocle)) {
                    if (this._level == null) {
                        tr0_var9 = null;
                    } else {
                        tr0_var9 = this._level.map;
                    }
                    var tr0_eCx: Int = e2.cx;
                    var tr0_eCy: Int = e2.cy;
                    tr0_var13 = tr0_var9.hasColl(tr0_eCx, tr0_eCy);
                } else {
                    tr0_var13 = false;
                }
                if (tr0_var13) {
                    tr0_var361_2 = super.sightCheckCase(e2.cx - 1, e2.cy, (null : Null<Int>)) || super.sightCheckCase(e2.cx + 1, e2.cy, (null : Null<Int>));
                } else {
                    var tr0_var95: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                    var tr0_var106: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                    var tr0_var115: Int = Std.int((e2.cx + e2.xr) * 24.0 / 24.0);
                    var tr0_var126: Int = Std.int(((e2.cy + e2.yr) * 24.0 - e2.hei * 0.5) / 24.0);
                    if (tr0_rtLimit0 != null) {
                        var tr0_var127: Int = tr0_var95;
                        var tr0_var29: Int = tr0_var106;
                        var tr0_var30: Int = tr0_var115;
                        var tr0_var31: Int = tr0_var126;
                        if ((this : Entity)._level == null) {
                            tr0_var129 = null;
                        } else {
                            tr0_var129 = (this : Entity)._level.map;
                        }
                        var tr0_var37: Bool;
                        if (!(tr0_var95 >= 0 && tr0_var95 < tr0_var129.wid && tr0_var106 >= 0 && tr0_var106 < tr0_var129.hei) || tr0_var129.hasColl(tr0_var95, tr0_var106) && tr0_var129.collisions[tr0_var95 + tr0_var106 * tr0_var129.wid] & 4 == 0) {
                            if (tr0_rtFlag0) {
                                if ((this : Entity)._level == null) {
                                    tr0_var16 = null;
                                } else {
                                    tr0_var16 = (this : Entity)._level.map;
                                }
                                if (tr0_var95 >= 0 && tr0_var95 < tr0_var16.wid && tr0_var106 >= 0 && tr0_var106 < tr0_var16.hei) {
                                    if (tr0_var16.collisions[tr0_var95 + tr0_var106 * tr0_var16.wid] & 8 != 0) {
                                        if (tr0_var16.hasColl(tr0_var95, tr0_var106 + 1)) {
                                            var tr0_rtIndex = tr0_var106 - 1;
                                            tr0_var37 = tr0_var95 >= 0 && tr0_var95 < tr0_var16.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var16.hei && tr0_var16.collisions[tr0_var95 + (tr0_rtIndex) * tr0_var16.wid] & 512 != 0;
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
                            if ((this : Entity)._level == null) {
                                tr0_var215 = null;
                            } else {
                                tr0_var215 = (this : Entity)._level.map;
                            }
                            var tr0_var217: Int = cast(tr0_rtLimit0, Int);
                            var tr0_var220: Int = tr0_var95 + tr0_var106 * tr0_var215.wid;
                            if (tr0_var220 >= tr0_var215.fastSpots.length) {
                                tr0_var40 = false;
                            } else {
                                tr0_var41 = tr0_var215.fastSpots[tr0_var220];
                                if (tr0_var41 != null && (tr0_var217 > 31 ? tr0_var41.high : tr0_var41.low) & 1 << tr0_var217 != 0) { tr0_var40 = true; } else { tr0_var40 = false; }
                            }
                        } else {
                            tr0_var40 = true;
                        }
                        var tr0_var341: Bool;
                        if (tr0_var40) {
                            if ((this : Entity)._level == null) {
                                tr0_var231 = null;
                            } else {
                                tr0_var231 = (this : Entity)._level.map;
                            }
                            var tr0_var44: Bool;
                            if (!(tr0_var115 >= 0 && tr0_var115 < tr0_var231.wid && tr0_var126 >= 0 && tr0_var126 < tr0_var231.hei) || tr0_var231.hasColl(tr0_var115, tr0_var126) && tr0_var231.collisions[tr0_var115 + tr0_var126 * tr0_var231.wid] & 4 == 0) {
                                if (tr0_rtFlag0) {
                                    if ((this : Entity)._level == null) {
                                        tr0_var35 = null;
                                    } else {
                                        tr0_var35 = (this : Entity)._level.map;
                                    }
                                    if (tr0_var115 >= 0 && tr0_var115 < tr0_var35.wid && tr0_var126 >= 0 && tr0_var126 < tr0_var35.hei) {
                                        if (tr0_var35.collisions[tr0_var115 + tr0_var126 * tr0_var35.wid] & 8 != 0) {
                                            if (tr0_var35.hasColl(tr0_var115, tr0_var126 + 1)) {
                                                var tr0_rtIndex = tr0_var126 - 1;
                                                tr0_var44 = tr0_var115 >= 0 && tr0_var115 < tr0_var35.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var35.hei && tr0_var35.collisions[tr0_var115 + (tr0_rtIndex) * tr0_var35.wid] & 512 != 0;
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
                                if ((this : Entity)._level == null) {
                                    tr0_var322 = null;
                                } else {
                                    tr0_var322 = (this : Entity)._level.map;
                                }
                                var tr0_var324: Int = cast(tr0_rtLimit0, Int);
                                var tr0_var327: Int = tr0_var115 + tr0_var126 * tr0_var322.wid;
                                if (tr0_var327 >= tr0_var322.fastSpots.length) {
                                    tr0_var45 = false;
                                } else {
                                    tr0_var332 = tr0_var322.fastSpots[tr0_var327];
                                    if (tr0_var332 != null && (tr0_var324 > 31 ? tr0_var332.high : tr0_var332.low) & 1 << tr0_var324 != 0) { tr0_var45 = true; } else { tr0_var45 = false; }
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
                            var tr0_var344: Int = tr0_var126 - tr0_var106;
                            var tr0_var345: Int = tr0_var115 - tr0_var95;
                            var tr0_var347: Int = (tr0_var344 < 0 ? -tr0_var344 : tr0_var344);
                            var tr0_var349: Int = (tr0_var345 < 0 ? -tr0_var345 : tr0_var345);
                            var tr0_var350: Bool = tr0_var347 > tr0_var349;
                            if (tr0_var350) {
                                tr0_var127 = tr0_var106;
                                tr0_var29 = tr0_var95;
                                tr0_var30 = tr0_var126;
                                tr0_var31 = tr0_var115;
                            }
                            if (tr0_var30 < tr0_var127) {
                                var tr0_var351: Int = tr0_var127;
                                tr0_var127 = tr0_var30;
                                tr0_var30 = tr0_var351;
                                var tr0_var352: Int = tr0_var29;
                                tr0_var29 = tr0_var31;
                                tr0_var31 = tr0_var352;
                            }
                            var tr0_var353: Int = tr0_var30 - tr0_var127;
                            var tr0_var354: Int = tr0_var31 - tr0_var29;
                            var tr0_var356T: Int = (tr0_var354 < 0 ? -tr0_var354 : tr0_var354);
                            var tr0_var356: Int = Math.floor(tr0_var356T);
                            var tr0_var360: Int = Math.floor(tr0_var353 / 2.0);
                            var tr0_var49: Int = tr0_var29;
                            var tr0_var50: Int = (tr0_var29 < tr0_var31 ? 1 : -1);
                            var tr0_var361: Bool = true;
                            if (tr0_var350) {
                                for (tr0_var362 in tr0_var127...(tr0_var30 + 1)) {
                                    if (tr0_rtOwner0._level == null) {
                                        tr0_var364 = null;
                                    } else {
                                        tr0_var364 = tr0_rtOwner0._level.map;
                                    }
                                    var tr0_var58: Bool;
                                    if (!(tr0_var49 >= 0 && tr0_var49 < tr0_var364.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var364.hei) || (tr0_var49 >= 0 && tr0_var49 < tr0_var364.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var364.hei ? tr0_var364.collisions[tr0_var49 + tr0_var362 * tr0_var364.wid] & 1 != 0 : true) && tr0_var364.collisions[tr0_var49 + tr0_var362 * tr0_var364.wid] & 4 == 0) {
                                        if (tr0_rtFlag0) {
                                            if (tr0_rtOwner0._level == null) {
                                                tr0_var397 = null;
                                            } else {
                                                tr0_var397 = tr0_rtOwner0._level.map;
                                            }
                                            if (tr0_var49 >= 0 && tr0_var49 < tr0_var397.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var397.hei) {
                                                if (tr0_var397.collisions[tr0_var49 + tr0_var362 * tr0_var397.wid] & 8 != 0) {
                                                    if (tr0_var397.hasColl(tr0_var49, tr0_var362 + 1)) {
                                                        var tr0_rtIndex = tr0_var362 - 1;
                                                        tr0_var58 = tr0_var49 >= 0 && tr0_var49 < tr0_var397.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var397.hei && tr0_var397.collisions[tr0_var49 + (tr0_rtIndex) * tr0_var397.wid] & 512 != 0;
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
                                            tr0_var451 = null;
                                        } else {
                                            tr0_var451 = tr0_rtOwner0._level.map;
                                        }
                                        var tr0_var453: Int = cast(tr0_rtLimit0, Int);
                                        var tr0_var456: Int = tr0_var49 + tr0_var362 * tr0_var451.wid;
                                        if (tr0_var456 >= tr0_var451.fastSpots.length) {
                                            tr0_var60 = false;
                                        } else {
                                            tr0_var461 = tr0_var451.fastSpots[tr0_var456];
                                            if (tr0_var461 != null && (tr0_var453 > 31 ? tr0_var461.high : tr0_var461.low) & 1 << tr0_var453 != 0) { tr0_var60 = true; } else { tr0_var60 = false; }
                                        }
                                    } else {
                                        tr0_var60 = true;
                                    }
                                    if (!tr0_var60) {
                                        tr0_var361 = false;
                                        break;
                                    }
                                    var tr0_var471: Int = tr0_var360 - tr0_var356;
                                    tr0_var360 = tr0_var471;
                                    if (tr0_var471 < 0) {
                                        tr0_var49 += tr0_var50;
                                        tr0_var360 += tr0_var353;
                                    }
                                }
                            } else {
                                for (tr0_var478 in tr0_var127...(tr0_var30 + 1)) {
                                    if (tr0_rtOwner0._level == null) {
                                        tr0_var480 = null;
                                    } else {
                                        tr0_var480 = tr0_rtOwner0._level.map;
                                    }
                                    var tr0_var571: Bool;
                                    if (!(tr0_var478 >= 0 && tr0_var478 < tr0_var480.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var480.hei) || (tr0_var478 >= 0 && tr0_var478 < tr0_var480.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var480.hei ? tr0_var480.collisions[tr0_var478 + tr0_var49 * tr0_var480.wid] & 1 != 0 : true) && tr0_var480.collisions[tr0_var478 + tr0_var49 * tr0_var480.wid] & 4 == 0) {
                                        if (tr0_rtFlag0) {
                                            if (tr0_rtOwner0._level == null) {
                                                tr0_var516 = null;
                                            } else {
                                                tr0_var516 = tr0_rtOwner0._level.map;
                                            }
                                            if (tr0_var478 >= 0 && tr0_var478 < tr0_var516.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var516.hei) {
                                                if (tr0_var516.collisions[tr0_var478 + tr0_var49 * tr0_var516.wid] & 8 != 0) {
                                                    if (tr0_var516.hasColl(tr0_var478, tr0_var49 + 1)) {
                                                        var tr0_rtIndex = tr0_var49 - 1;
                                                        tr0_var571 = tr0_var478 >= 0 && tr0_var478 < tr0_var516.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var516.hei && tr0_var516.collisions[tr0_var478 + (tr0_rtIndex) * tr0_var516.wid] & 512 != 0;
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
                                            tr0_var573 = null;
                                        } else {
                                            tr0_var573 = tr0_rtOwner0._level.map;
                                        }
                                        var tr0_var575: Int = cast(tr0_rtLimit0, Int);
                                        var tr0_var578: Int = tr0_var478 + tr0_var49 * tr0_var573.wid;
                                        if (tr0_var578 >= tr0_var573.fastSpots.length) {
                                            tr0_var581 = false;
                                        } else {
                                            tr0_var584 = tr0_var573.fastSpots[tr0_var578];
                                            if (tr0_var584 != null && (tr0_var575 > 31 ? tr0_var584.high : tr0_var584.low) & 1 << tr0_var575 != 0) { tr0_var581 = true; } else { tr0_var581 = false; }
                                        }
                                    } else {
                                        tr0_var581 = true;
                                    }
                                    if (!tr0_var581) {
                                        tr0_var361 = false;
                                        break;
                                    }
                                    var tr0_var594: Int = tr0_var360 - tr0_var356;
                                    tr0_var360 = tr0_var594;
                                    if (tr0_var594 < 0) {
                                        tr0_var49 += tr0_var50;
                                        tr0_var360 += tr0_var353;
                                    }
                                }
                            }
                            tr0_var361_2 = tr0_var361;
                        }
                    } else {
                        var tr0_var598: Int = tr0_var95;
                        var tr0_var599: Int = tr0_var106;
                        var tr0_var600: Int = tr0_var115;
                        var tr0_var601: Int = tr0_var126;
                        var tr0_var61: ((Int, Int) -> Bool) = (tr0_rtFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                        if (!(tr0_var61(tr0_var95, tr0_var106) && tr0_var61(tr0_var115, tr0_var126))) {
                            tr0_var361_2 = false;
                        } else {
                            var tr0_var605: Int = tr0_var126 - tr0_var106;
                            var tr0_var606: Int = tr0_var115 - tr0_var95;
                            var tr0_var608: Int = (tr0_var605 < 0 ? -tr0_var605 : tr0_var605);
                            var tr0_var610: Int = (tr0_var606 < 0 ? -tr0_var606 : tr0_var606);
                            var tr0_var611: Bool = tr0_var608 > tr0_var610;
                            if (tr0_var611) {
                                tr0_var598 = tr0_var106;
                                tr0_var599 = tr0_var95;
                                tr0_var600 = tr0_var126;
                                tr0_var601 = tr0_var115;
                            }
                            if (tr0_var600 < tr0_var598) {
                                var tr0_var612: Int = tr0_var598;
                                tr0_var598 = tr0_var600;
                                tr0_var600 = tr0_var612;
                                var tr0_var613: Int = tr0_var599;
                                tr0_var599 = tr0_var601;
                                tr0_var601 = tr0_var613;
                            }
                            var tr0_var614: Int = tr0_var600 - tr0_var598;
                            var tr0_var615: Int = tr0_var601 - tr0_var599;
                            var tr0_var619T: Int = (tr0_var615 < 0 ? -tr0_var615 : tr0_var615);
                            var tr0_var619: Int = Math.floor(tr0_var619T);
                            var tr0_var623: Int = Math.floor(tr0_var614 / 2.0);
                            var tr0_var624: Int = tr0_var599;
                            var tr0_var625: Int = (tr0_var599 < tr0_var601 ? 1 : -1);
                            var tr0_var626: Bool = true;
                            if (tr0_var611) {
                                for (tr0_var630 in tr0_var598...(tr0_var600 + 1)) {
                                    if (!tr0_var61(tr0_var624, tr0_var630)) {
                                        tr0_var626 = false;
                                        break;
                                    }
                                    var tr0_var633: Int = tr0_var623 - tr0_var619;
                                    tr0_var623 = tr0_var633;
                                    if (tr0_var633 < 0) {
                                        tr0_var624 += tr0_var625;
                                        tr0_var623 += tr0_var614;
                                    }
                                }
                            } else {
                                for (tr0_var640 in tr0_var598...(tr0_var600 + 1)) {
                                    if (!tr0_var61(tr0_var640, tr0_var624)) {
                                        tr0_var626 = false;
                                        break;
                                    }
                                    var tr0_var643: Int = tr0_var623 - tr0_var619;
                                    tr0_var623 = tr0_var643;
                                    if (tr0_var643 < 0) {
                                        tr0_var624 += tr0_var625;
                                        tr0_var623 += tr0_var614;
                                    }
                                }
                            }
                            tr0_var361_2 = tr0_var626;
                        }
                    }
                }
            } else {
                tr0_var361_2 = false;
            }
            if (tr0_var361_2) {
                var item9: tool.InventItem = this.item;
                var item10: tool.InventItem = this.item;
                if (item10._itemData == null) {
                    dataItem5 = Data.item;
                    kind6 = item10.kind;
                    switch (kind6) {
                        case Weapon(enumParam1201):
                            enumParam = enumParam1201;
                        case Active(enumParam1202):
                            enumParam = enumParam1202;
                        case Talisman(enumParam1203):
                            enumParam = enumParam1203;
                        case BagItem(enumParam1204):
                            enumParam = enumParam1204;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam1205):
                            enumParam = enumParam1205;
                        case PreciousLoot(enumParam1206):
                            enumParam = enumParam1206;
                        case Meta(enumParam1207):
                            enumParam = enumParam1207;
                        case Perk(enumParam1208):
                            enumParam = enumParam1208;
                        case Skin(enumParam1209):
                            enumParam = enumParam1209;
                        case Head(enumParam1210):
                            enumParam = enumParam1210;
                        case Aspect(enumParam1211):
                            enumParam = enumParam1211;
                        case BossRushStatueUnlock(enumParam1212):
                            enumParam = enumParam1212;
                    }
                    byId3 = dataItem5.byId;
                    item10._itemData = dataItem5.byId.get(enumParam);
                }
                var itemData5: Rows.ItemRow2 = (cast item10._itemData);
                var props3: Rows.ItemRowProps = item10._itemData.props;
                var power: Dynamic = props3.power2;
                var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroItem(this, item9, props3.power2);
                tool.atk.AttackUtils.hit(a, e2);
                if (a.isSuccess()) {
                    item8 = this.item;
                    if (item8._itemData == null) {
                        dataItem6 = Data.item;
                        kind7 = item8.kind;
                        switch (kind7) {
                            case Weapon(enumParam1213):
                                enumParam = enumParam1213;
                            case Active(enumParam1214):
                                enumParam = enumParam1214;
                            case Talisman(enumParam1215):
                                enumParam = enumParam1215;
                            case BagItem(enumParam1216):
                                enumParam = enumParam1216;
                            case __D_Passive:
                                enumParam = null;
                            case Consumable(enumParam1217):
                                enumParam = enumParam1217;
                            case PreciousLoot(enumParam1218):
                                enumParam = enumParam1218;
                            case Meta(enumParam1219):
                                enumParam = enumParam1219;
                            case Perk(enumParam1220):
                                enumParam = enumParam1220;
                            case Skin(enumParam1221):
                                enumParam = enumParam1221;
                            case Head(enumParam1222):
                                enumParam = enumParam1222;
                            case Aspect(enumParam1223):
                                enumParam = enumParam1223;
                            case BossRushStatueUnlock(enumParam1224):
                                enumParam = enumParam1224;
                        }
                        byId4 = dataItem6.byId;
                        item8._itemData = dataItem6.byId.get(enumParam);
                    }
                    itemData = (cast item8._itemData);
                    props4 = item8._itemData.props;
                    debuff = props4.debuff;
                    e2.setAffectS(8, cast(props4.debuff, Float));
                    hasHitSomething = true;
                }
            }
        }
        if (this._level != null) {
            var n72: Null<Int> = 5;
            var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = this._level.map.infos.flagsProps;
            if (null != null) {
                flag22 = infosFlagsProps.genFlags & 1 << cast(null, Int) != 0;
            } else {
                if (null != null) {
                    flag22 = infosFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
                } else {
                    if (n72 != null) {
                        flag22 = infosFlagsProps.gameplayFlags & 1 << cast(n72, Int) != 0;
                    } else {
                        if (null != null) {
                            flag22 = infosFlagsProps.metaFlags & 1 << cast(null, Int) != 0;
                        } else {
                            flag22 = null == null || infosFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                        }
                    }
                }
            }
        } else {
            flag22 = false;
        }
        if (flag22) {
            for (entity in this._level.listCurrentQuadElements) {
                if (entity == null) {
                    value10 = 99999.0;
                } else {
                    if (entity == null) {
                        value11 = 99999.0;
                    } else {
                        cx8 = this.cx;
                        cx9 = this.cx;
                        xr5 = this.xr;
                        value12 = cx9 + this.xr;
                        entityCx = entity.cx;
                        entityCx2 = entity.cx;
                        entityXr = entity.xr;
                        value13 = value12 - (entityCx2 + entity.xr);
                        cy8 = this.cy;
                        cy9 = this.cy;
                        yr5 = this.yr;
                        value14 = cy9 + this.yr;
                        hei4 = this.hei;
                        value15 = value14 - 0.020833333333333332 * this.hei;
                        entityCy = entity.cy;
                        entityCy2 = entity.cy;
                        entityYr = entity.yr;
                        value16 = entityCy2 + entity.yr;
                        entityHei = entity.hei;
                        value17 = value16 - 0.020833333333333332 * entity.hei;
                        value11 = value13 * value13 + (value15 - value17) * (value15 - value17);
                    }
                    value10 = Math.sqrt(value11);
                }
                item11 = this.item;
                if (item11._itemData == null) {
                    dataItem7 = Data.item;
                    kind8 = item11.kind;
                    switch (kind8) {
                        case Weapon(enumParam1225):
                            enumParam = enumParam1225;
                        case Active(enumParam1226):
                            enumParam = enumParam1226;
                        case Talisman(enumParam1227):
                            enumParam = enumParam1227;
                        case BagItem(enumParam1228):
                            enumParam = enumParam1228;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam1229):
                            enumParam = enumParam1229;
                        case PreciousLoot(enumParam1230):
                            enumParam = enumParam1230;
                        case Meta(enumParam1231):
                            enumParam = enumParam1231;
                        case Perk(enumParam1232):
                            enumParam = enumParam1232;
                        case Skin(enumParam1233):
                            enumParam = enumParam1233;
                        case Head(enumParam1234):
                            enumParam = enumParam1234;
                        case Aspect(enumParam1235):
                            enumParam = enumParam1235;
                        case BossRushStatueUnlock(enumParam1236):
                            enumParam = enumParam1236;
                    }
                    byId5 = dataItem7.byId;
                    item11._itemData = dataItem7.byId.get(enumParam);
                }
                itemData2 = (cast item11._itemData);
                props5 = item11._itemData.props;
                distance = props5.distance;
                if (value10 < cast(props5.distance, Float)) {
                    level2 = this._level;
                    gameHero = this._level.game.hero;
                    item12 = this.item;
                    if (item12._itemData == null) {
                        dataItem8 = Data.item;
                        kind9 = item12.kind;
                        switch (kind9) {
                            case Weapon(enumParam1237):
                                enumParam = enumParam1237;
                            case Active(enumParam1238):
                                enumParam = enumParam1238;
                            case Talisman(enumParam1239):
                                enumParam = enumParam1239;
                            case BagItem(enumParam1240):
                                enumParam = enumParam1240;
                            case __D_Passive:
                                enumParam = null;
                            case Consumable(enumParam1241):
                                enumParam = enumParam1241;
                            case PreciousLoot(enumParam1242):
                                enumParam = enumParam1242;
                            case Meta(enumParam1243):
                                enumParam = enumParam1243;
                            case Perk(enumParam1244):
                                enumParam = enumParam1244;
                            case Skin(enumParam1245):
                                enumParam = enumParam1245;
                            case Head(enumParam1246):
                                enumParam = enumParam1246;
                            case Aspect(enumParam1247):
                                enumParam = enumParam1247;
                            case BossRushStatueUnlock(enumParam1248):
                                enumParam = enumParam1248;
                        }
                        byId6 = dataItem8.byId;
                        item12._itemData = dataItem8.byId.get(enumParam);
                    }
                    itemData3 = (cast item12._itemData);
                    tool.atk.AttackUtils.createFromHeroAndHit(gameHero, item12._itemData.props.power2, null, entity);
                }
            }
        }
        var hero: en.Hero = (cast this.parent : en.Hero);
        if (this.item.hasAffix("Foolproof") && !hasHitSomething) {
            hero.resetCooldownForItem(this.item);
        } else {
            var item13: tool.InventItem = this.item;
            var item14: tool.InventItem = this.item;
            if (item14._itemData == null) {
                dataItem9 = Data.item;
                kind10 = item14.kind;
                switch (kind10) {
                    case Weapon(enumParam1249):
                        enumParam = enumParam1249;
                    case Active(enumParam1250):
                        enumParam = enumParam1250;
                    case Talisman(enumParam1251):
                        enumParam = enumParam1251;
                    case BagItem(enumParam1252):
                        enumParam = enumParam1252;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam1253):
                        enumParam = enumParam1253;
                    case PreciousLoot(enumParam1254):
                        enumParam = enumParam1254;
                    case Meta(enumParam1255):
                        enumParam = enumParam1255;
                    case Perk(enumParam1256):
                        enumParam = enumParam1256;
                    case Skin(enumParam1257):
                        enumParam = enumParam1257;
                    case Head(enumParam1258):
                        enumParam = enumParam1258;
                    case Aspect(enumParam1259):
                        enumParam = enumParam1259;
                    case BossRushStatueUnlock(enumParam1260):
                        enumParam = enumParam1260;
                }
                item14._itemData = dataItem9.byId.get(enumParam);
            }
            hero.startCooldownForItem(item13, item14._itemData.props.cooldown);
        }
        super.destroy();
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        super.updateDeployedBuffs();
        var flag: Bool;
        if (this._level != null) {
            var levelMap: LevelMap = (this._level == null ? null : this._level.map);
            if (levelMap != null) {
                var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
                var cx2: Int;
                cx2 = this.cx;
                var n: Int;
                n = this.cy + 1;
                var levelMap3: LevelMap;
                var cx: Int;
                var cy: Int;
                if ((cx2 >= 0 && cx2 < levelMap2.wid && n >= 0 && n < levelMap2.hei ? levelMap2.collisions[cx2 + n * levelMap2.wid] & 1 != 0 : true) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                    flag = true;
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            levelMap3 = null;
                        } else {
                            levelMap3 = this._level.map;
                        }
                        cx = this.cx;
                        cy = this.cy;
                        flag = cx >= 0 && cx < levelMap3.wid && cy >= 0 && cy < levelMap3.hei && levelMap3.collisions[cx + cy * levelMap3.wid] & 512 != 0;
                    } else {
                        flag = false;
                    }
                }
            } else {
                flag = false;
            }
        } else {
            flag = false;
        }
        if (flag && !this.cd._hasSetS(1115684864, (3.0 + Math.random() * 2.0), false)) {
            var talkId: Int = this.talkId;
            var str: String = switch (talkId) {
                case 0: GetText.inlineL113(Lang.t, "Tapez moi !", null);
                case 1: GetText.inlineL113(Lang.t, "Je suis sans défense !", null);
                case 2: GetText.inlineL113(Lang.t, "Hey bande de nazes !", null);
                default: GetText.inlineL113(Lang.t, "Je suis là !", null);
            }
            if (this.life > 0 && !this.destroyed) {
                super.say(str, null, null, null);
                if (this.lastSay != null) {
                    var cd3: tool.Cooldown;
                    cd3 = this.cd;
                    var cd4: tool.Cooldown;
                    cd4 = this.cd;
                    var get3: tool.Cooldown.ToolCdInst;
                    get3 = this.cd.fastCheck.get(226492416);
                    var frames: Float = (get3 == null ? 0.0 : get3.frames);
                    cd3._setF(226492416, frames / this.cd.baseFps * 0.7 * cd4.baseFps, false);
                    this.lastSay.hideBg();
                    this.lastSay.tf.set_textColor(16777215);
                }
            }
            this.talkId++;
            if (this.talkId > 3) {
                this.talkId = 0;
            }
            var spr: HSprite = this.spr;
            var rotation: Float = spr.rotation + (0.25 + Math.random() * 0.09999999999999998) * (Std.random(2) * 2 - 1);
            spr.rotation = rotation;
        }
        if (!this.cd.fastCheck.exists(132120576)) {
            this.detonate();
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.Decoy.__eclids;
    }
}
