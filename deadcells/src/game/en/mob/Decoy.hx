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
    public var da: Float;
    public var talkId: Int;
    public var item: tool.InventItem;

    public function new(owner: Entity, g: en.Grenade, i: tool.InventItem) {
        var probeFlag0: Bool = false;
        var omitted: Null<Int> = null;
        var var31: String;
        var e1: tool.Team.TeamIterator;
        var var60: Bool;
        var var59: LevelMap;
        var var293: Bool;
        var var339: LevelMap;
        var var358: Bool;
        var var61: LevelMap;
        var var77: Bool;
        var var425: LevelMap;
        var var79: Bool;
        var var438: Int;
        var var444: LevelMap;
        var var466: Bool;
        var var75: LevelMap;
        var var81: Bool;
        var var535: LevelMap;
        var wid9: Int;
        var var82: Bool;
        var fastSpots3: Array<SpotFlags>;
        var var549: Int;
        var var554: Bool;
        var var89: Int;
        var var577: LevelMap;
        var wid4: Int;
        var var596: Bool;
        var wid10: Int;
        var var610: LevelMap;
        var var95: Bool;
        var var664: LevelMap;
        var wid11: Int;
        var var97: Bool;
        var fastSpots4: Array<SpotFlags>;
        var var678: Int;
        var var690: Int;
        var var693: LevelMap;
        var wid12: Int;
        var var715: Bool;
        var wid13: Int;
        var var729: LevelMap;
        var var784: Bool;
        var var786: LevelMap;
        var wid14: Int;
        var var794: Bool;
        var fastSpots5: Array<SpotFlags>;
        var var801: Int;
        var var98: ((Int, Int) -> Bool);
        var var842: Int;
        var var852: Int;
        var var865: Int;
        this.da = 0.0;
        var tier: Int = owner.getRelevantTierFor(i);
        super(owner._level, g.cx, g.cy, "Decoy", tier, tier);
        this.parent = owner;
        this.item = i;
        this.xr = g.xr;
        this.yr = g.yr;
        var var103: Int = (g.dir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var103) {
            this.onDirChange(var103);
        }
        this.dir = var103;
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
                    var31 = enumParam884;
                case Active(enumParam885):
                    var31 = enumParam885;
                case Talisman(enumParam886):
                    var31 = enumParam886;
                case BagItem(enumParam887):
                    var31 = enumParam887;
                case __D_Passive:
                    var31 = null;
                case Consumable(enumParam888):
                    var31 = enumParam888;
                case PreciousLoot(enumParam889):
                    var31 = enumParam889;
                case Meta(enumParam890):
                    var31 = enumParam890;
                case Perk(enumParam891):
                    var31 = enumParam891;
                case Skin(enumParam892):
                    var31 = enumParam892;
                case Head(enumParam893):
                    var31 = enumParam893;
                case Aspect(enumParam894):
                    var31 = enumParam894;
                case BossRushStatueUnlock(enumParam895):
                    var31 = enumParam895;
            }
            item2._itemData = dataItem.byId.get(var31);
        }
        cd3._setF(132120576, cast(item2._itemData.props.duration, Float) * cd4.baseFps, false);
        this.isAlwaysUpdated = true;
        var var182: Null<Float> = 0.2;
        var var35: Null<Float> = 0.3;
        if (var35 == null) {
            var35 = 0.1;
        }
        if (var182 == null) {
            var182 = 0.35;
        }
        this._level.fx.customMask(10204360, cast(var182, Float), 0.04, cast(var35, Float), cast(var35, Float) * 1.5, null);
        this._level.fx.smokeBomb((owner.cx + owner.xr) * 24.0, (owner.cy + owner.yr) * 24.0 - owner.hei * 0.5, 72.0, 10204360, null, null);
        var item3: tool.InventItem = this.item;
        if (item3._itemData == null) {
            var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind3: tool.InventItemKind = item3.kind;
            switch (kind3) {
                case Weapon(enumParam896):
                    var31 = enumParam896;
                case Active(enumParam897):
                    var31 = enumParam897;
                case Talisman(enumParam898):
                    var31 = enumParam898;
                case BagItem(enumParam899):
                    var31 = enumParam899;
                case __D_Passive:
                    var31 = null;
                case Consumable(enumParam900):
                    var31 = enumParam900;
                case PreciousLoot(enumParam901):
                    var31 = enumParam901;
                case Meta(enumParam902):
                    var31 = enumParam902;
                case Perk(enumParam903):
                    var31 = enumParam903;
                case Skin(enumParam904):
                    var31 = enumParam904;
                case Head(enumParam905):
                    var31 = enumParam905;
                case Aspect(enumParam906):
                    var31 = enumParam906;
                case BossRushStatueUnlock(enumParam907):
                    var31 = enumParam907;
            }
            item3._itemData = dataItem2.byId.get(var31);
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
            var var256: tool.Team = owner._team;
            e1 = var256.opponentsIterator.reset(var256);
        }
        while (e1.hasNext()) {
            var e2: Entity = e1.next();
            if (!Std.is(e2, en.Mob)) {
                continue;
            }
            var e3: en.Mob = (cast e2 : en.Mob);
            if (e3.aTarget != owner) {
                if (!Std.is(this, en.inter.Door) && !Std.is(this, en.active.EtheralDoorSocle)) {
                    var60 = false;
                } else {
                    if (e3._level == null) {
                        var59 = null;
                    } else {
                        var59 = e3._level.map;
                    }
                    var cx2: Int = this.cx;
                    var cy2: Int = this.cy;
                    if (cx2 >= 0 && cx2 < var59.wid && cy2 >= 0 && cy2 < var59.hei) {
                        var60 = var59.collisions[cx2 + cy2 * var59.wid] & 1 != 0;
                    } else {
                        var60 = true;
                    }
                }
                if (var60) {
                    var var283: Int = this.cx - 1;
                    var293 = e3.sightCheckCase(var283, this.cy, (null : Null<Int>)) || e3.sightCheckCase(this.cx + 1, this.cy, (null : Null<Int>));
                } else {
                    var e3Cx2: Float = e3.cx;
                    var var302: Int = Std.int((e3Cx2 + e3.xr) * 24.0 / 24.0);
                    var e3Cy2: Float = e3.cy;
                    var var308: Float = (e3Cy2 + e3.yr) * 24.0;
                    var var315: Int = Std.int((var308 - e3.hei * 0.5) / 24.0);
                    var cx5: Float = this.cx;
                    var var324: Int = Std.int((cx5 + this.xr) * 24.0 / 24.0);
                    var cy5: Float = this.cy;
                    var var330: Float = (cy5 + this.yr) * 24.0;
                    var var336: Int = Std.int((var330 - this.hei * 0.5) / 24.0);
                    if (omitted != null) {
                        var var337: Int = var302;
                        var var69: Int = var315;
                        var var70: Int = var324;
                        var var71: Int = var336;
                        if (e3._level == null) {
                            var339 = null;
                        } else {
                            var339 = e3._level.map;
                        }
                        if (!(var302 >= 0 && var302 < var339.wid && var315 >= 0 && var315 < var339.hei) || (var302 >= 0 && var302 < var339.wid && var315 >= 0 && var315 < var339.hei ? var339.collisions[var302 + var315 * var339.wid] & 1 != 0 : true) && var339.collisions[var302 + var315 * var339.wid] & 4 == 0) {
                            if (probeFlag0) {
                                if (e3._level == null) {
                                    var61 = null;
                                } else {
                                    var61 = e3._level.map;
                                }
                                if (var302 >= 0 && var302 < var61.wid && var315 >= 0 && var315 < var61.hei) {
                                    if (var61.collisions[var302 + var315 * var61.wid] & 8 != 0) {
                                        if (var61.hasColl(var302, var315 + 1)) {
                                            var rtIndex = var315 - 1;
                                            var77 = var302 >= 0 && var302 < var61.wid && rtIndex >= 0 && rtIndex < var61.hei && var61.collisions[var302 + (rtIndex) * var61.wid] & 512 != 0;
                                        } else {
                                            var77 = true;
                                        }
                                    } else {
                                        var77 = false;
                                    }
                                } else {
                                    var77 = false;
                                }
                            } else {
                                var77 = false;
                            }
                        } else {
                            var77 = true;
                        }
                        if (!var77) {
                            if (e3._level == null) {
                                var425 = null;
                            } else {
                                var425 = e3._level.map;
                            }
                            var var427: Int = cast(omitted, Int);
                            var var430: Int = var302 + var315 * var425.wid;
                            if (var430 >= var425.fastSpots.length) {
                                var79 = false;
                            } else {
                                var var80: SpotFlags = var425.fastSpots[var430];
                                if (var80 != null && (var427 > 31 ? var80.high : var80.low) & 1 << var427 != 0) { var79 = true; } else { var79 = false; }
                            }
                        } else {
                            var79 = true;
                        }
                        if (var79) {
                            if (e3._level == null) {
                                var444 = null;
                            } else {
                                var444 = e3._level.map;
                            }
                            if (!(var324 >= 0 && var324 < var444.wid && var336 >= 0 && var336 < var444.hei) || (var324 >= 0 && var324 < var444.wid && var336 >= 0 && var336 < var444.hei ? var444.collisions[var324 + var336 * var444.wid] & 1 != 0 : true) && var444.collisions[var324 + var336 * var444.wid] & 4 == 0) {
                                if (probeFlag0) {
                                    if (e3._level == null) {
                                        var75 = null;
                                    } else {
                                        var75 = e3._level.map;
                                    }
                                    if (var324 >= 0 && var324 < var75.wid && var336 >= 0 && var336 < var75.hei) {
                                        if (var75.collisions[var324 + var336 * var75.wid] & 8 != 0) {
                                            if (var75.hasColl(var324, var336 + 1)) {
                                                var rtIndex = var336 - 1;
                                                var81 = var324 >= 0 && var324 < var75.wid && rtIndex >= 0 && rtIndex < var75.hei && var75.collisions[var324 + (rtIndex) * var75.wid] & 512 != 0;
                                            } else {
                                                var81 = true;
                                            }
                                        } else {
                                            var81 = false;
                                        }
                                    } else {
                                        var81 = false;
                                    }
                                } else {
                                    var81 = false;
                                }
                            } else {
                                var81 = true;
                            }
                            if (!var81) {
                                if (e3._level == null) {
                                    var535 = null;
                                } else {
                                    var535 = e3._level.map;
                                }
                                var var537: Int = cast(omitted, Int);
                                var var540: Int = var324 + var336 * var535.wid;
                                if (var540 >= var535.fastSpots.length) {
                                    var82 = false;
                                } else {
                                    var var545: SpotFlags = var535.fastSpots[var540];
                                    if (var545 != null && (var537 > 31 ? var545.high : var545.low) & 1 << var537 != 0) { var82 = true; } else { var82 = false; }
                                }
                            } else {
                                var82 = true;
                            }
                            var554 = !var82;
                        } else {
                            var554 = true;
                        }
                        if (var554) {
                            var293 = false;
                        } else {
                            var var557: Int = var336 - var315;
                            var var558: Int = var324 - var302;
                            var var560: Int = (var557 < 0 ? -var557 : var557);
                            var var562: Int = (var558 < 0 ? -var558 : var558);
                            var var563: Bool = var560 > var562;
                            if (var563) {
                                var337 = var315;
                                var69 = var302;
                                var70 = var336;
                                var71 = var324;
                            }
                            if (var70 < var337) {
                                var var564: Int = var337;
                                var337 = var70;
                                var70 = var564;
                                var var565: Int = var69;
                                var69 = var71;
                                var71 = var565;
                            }
                            var var566: Int = var70 - var337;
                            var var567: Int = var71 - var69;
                            var var569: Int = Math.floor(cast((var567 < 0 ? -var567 : var567), Int));
                            var var573: Int = Math.floor(var566 / 2.0);
                            var var86: Int = var69;
                            var var87: Int = (var69 < var71 ? 1 : -1);
                            var var574: Bool = true;
                            if (var563) {
                                for (var575 in var337...(var70 + 1)) {
                                    if (e3._level == null) {
                                        var577 = null;
                                    } else {
                                        var577 = e3._level.map;
                                    }
                                    if (!(var86 >= 0 && var86 < var577.wid && var575 >= 0 && var575 < var577.hei) || (var86 >= 0 && var86 < var577.wid && var575 >= 0 && var575 < var577.hei ? var577.collisions[var86 + var575 * var577.wid] & 1 != 0 : true) && var577.collisions[var86 + var575 * var577.wid] & 4 == 0) {
                                        if (probeFlag0) {
                                            if (e3._level == null) {
                                                var610 = null;
                                            } else {
                                                var610 = e3._level.map;
                                            }
                                            if (var86 >= 0 && var86 < var610.wid && var575 >= 0 && var575 < var610.hei) {
                                                if (var610.collisions[var86 + var575 * var610.wid] & 8 != 0) {
                                                    if (var610.hasColl(var86, var575 + 1)) {
                                                        var rtIndex = var575 - 1;
                                                        var95 = var86 >= 0 && var86 < var610.wid && rtIndex >= 0 && rtIndex < var610.hei && var610.collisions[var86 + (rtIndex) * var610.wid] & 512 != 0;
                                                    } else {
                                                        var95 = true;
                                                    }
                                                } else {
                                                    var95 = false;
                                                }
                                            } else {
                                                var95 = false;
                                            }
                                        } else {
                                            var95 = false;
                                        }
                                    } else {
                                        var95 = true;
                                    }
                                    if (!var95) {
                                        if (e3._level == null) {
                                            var664 = null;
                                        } else {
                                            var664 = e3._level.map;
                                        }
                                        var var666: Int = cast(omitted, Int);
                                        var var669: Int = var86 + var575 * var664.wid;
                                        if (var669 >= var664.fastSpots.length) {
                                            var97 = false;
                                        } else {
                                            var var674: SpotFlags = var664.fastSpots[var669];
                                            if (var674 != null && (var666 > 31 ? var674.high : var674.low) & 1 << var666 != 0) { var97 = true; } else { var97 = false; }
                                        }
                                    } else {
                                        var97 = true;
                                    }
                                    if (!var97) {
                                        var574 = false;
                                        break;
                                    }
                                    var var684: Int = var573 - var569;
                                    var573 = var684;
                                    if (var684 < 0) {
                                        var86 += var87;
                                        var573 += var566;
                                    }
                                }
                            } else {
                                for (var691 in var337...(var70 + 1)) {
                                    if (e3._level == null) {
                                        var693 = null;
                                    } else {
                                        var693 = e3._level.map;
                                    }
                                    if (!(var691 >= 0 && var691 < var693.wid && var86 >= 0 && var86 < var693.hei) || (var691 >= 0 && var691 < var693.wid && var86 >= 0 && var86 < var693.hei ? var693.collisions[var691 + var86 * var693.wid] & 1 != 0 : true) && var693.collisions[var691 + var86 * var693.wid] & 4 == 0) {
                                        if (probeFlag0) {
                                            if (e3._level == null) {
                                                var729 = null;
                                            } else {
                                                var729 = e3._level.map;
                                            }
                                            if (var691 >= 0 && var691 < var729.wid && var86 >= 0 && var86 < var729.hei) {
                                                if (var729.collisions[var691 + var86 * var729.wid] & 8 != 0) {
                                                    if (var729.hasColl(var691, var86 + 1)) {
                                                        var rtIndex = var86 - 1;
                                                        var784 = var691 >= 0 && var691 < var729.wid && rtIndex >= 0 && rtIndex < var729.hei && var729.collisions[var691 + (rtIndex) * var729.wid] & 512 != 0;
                                                    } else {
                                                        var784 = true;
                                                    }
                                                } else {
                                                    var784 = false;
                                                }
                                            } else {
                                                var784 = false;
                                            }
                                        } else {
                                            var784 = false;
                                        }
                                    } else {
                                        var784 = true;
                                    }
                                    if (!var784) {
                                        if (e3._level == null) {
                                            var786 = null;
                                        } else {
                                            var786 = e3._level.map;
                                        }
                                        var var788: Int = cast(omitted, Int);
                                        var var791: Int = var691 + var86 * var786.wid;
                                        if (var791 >= var786.fastSpots.length) {
                                            var794 = false;
                                        } else {
                                            var var797: SpotFlags = var786.fastSpots[var791];
                                            if (var797 != null && (var788 > 31 ? var797.high : var797.low) & 1 << var788 != 0) { var794 = true; } else { var794 = false; }
                                        }
                                    } else {
                                        var794 = true;
                                    }
                                    if (!var794) {
                                        var574 = false;
                                        break;
                                    }
                                    var var807: Int = var573 - var569;
                                    var573 = var807;
                                    if (var807 < 0) {
                                        var86 += var87;
                                        var573 += var566;
                                    }
                                }
                            }
                            var293 = var574;
                        }
                    } else {
                        var var811: Int = var302;
                        var var812: Int = var315;
                        var var813: Int = var324;
                        var var814: Int = var336;
                        if (probeFlag0) {
                            var98 = e3.isPositionEmptyWithoutOneWay;
                        } else {
                            var98 = e3.isPositionEmpty;
                        }
                        if (!(var98(var302, var315) && var98(var324, var336))) {
                            var293 = false;
                        } else {
                            var var818: Int = var336 - var315;
                            var var819: Int = var324 - var302;
                            var var821: Int = (var818 < 0 ? -var818 : var818);
                            var var823: Int = (var819 < 0 ? -var819 : var819);
                            var var824: Bool = var821 > var823;
                            if (var824) {
                                var811 = var315;
                                var812 = var302;
                                var813 = var336;
                                var814 = var324;
                            }
                            if (var813 < var811) {
                                var var825: Int = var811;
                                var811 = var813;
                                var813 = var825;
                                var var826: Int = var812;
                                var812 = var814;
                                var814 = var826;
                            }
                            var var827: Int = var813 - var811;
                            var var828: Int = var814 - var812;
                            var var832: Int = Math.floor(cast((var828 < 0 ? -var828 : var828), Int));
                            var var836: Int = Math.floor(var827 / 2.0);
                            var var837: Int = var812;
                            var var838: Int = (var812 < var814 ? 1 : -1);
                            var var839: Bool = true;
                            if (var824) {
                                for (var843 in var811...(var813 + 1)) {
                                    if (!var98(var837, var843)) {
                                        var839 = false;
                                        break;
                                    }
                                    var var846: Int = var836 - var832;
                                    var836 = var846;
                                    if (var846 < 0) {
                                        var837 += var838;
                                        var836 += var827;
                                    }
                                }
                            } else {
                                for (var853 in var811...(var813 + 1)) {
                                    if (!var98(var853, var837)) {
                                        var839 = false;
                                        break;
                                    }
                                    var var856: Int = var836 - var832;
                                    var836 = var856;
                                    if (var856 < 0) {
                                        var837 += var838;
                                        var836 += var827;
                                    }
                                }
                            }
                            var293 = var839;
                        }
                    }
                }
            } else {
                var293 = true;
            }
            if (var293) {
                e3.removeAllThreatFor(owner);
                e3.addThreat(owner, 1.0);
                e3.addThreat(this, 50.0);
                if (owner == null) {
                    var865 = e3.dir;
                } else {
                    var e3Cx4: Float = e3.cx;
                    var var869: Float = (e3Cx4 + e3.xr) * 24.0;
                    var ownerCx2: Float = owner.cx;
                    if ((ownerCx2 + owner.xr) * 24.0 < var869) {
                        var865 = -1;
                    } else {
                        var865 = 1;
                    }
                }
                e3.bump(var865 * 0.3, 0.0, null);
            }
        }
    }

    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.Decoy);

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
        var var5: Float;
        var var28: Float;
        var var14: Bool;
        var var20: Bool;
        var var77: Bool;
        super.onTouch(e);
        if (Std.is(e, en.Mob) && super.isOpponent(e)) {
            if (e == null) {
                var5 = 99999.0;
            } else {
                if (e == null) {
                    var28 = 99999.0;
                } else {
                    var28 = (this.cx + this.xr - (e.cx + e.xr)) * (this.cx + this.xr - (e.cx + e.xr)) + (this.cy + this.yr - 0.020833333333333332 * this.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei)) * (this.cy + this.yr - 0.020833333333333332 * this.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei));
                }
                var5 = Math.sqrt(var28);
            }
            var14 = var5 <= 1.0;
        } else {
            var14 = false;
        }
        if (var14) {
            var cd2: tool.Cooldown = this.cd;
            var var55: Int = -1874853888 | (e.__uid & 2097151);
            var var58: Float = 0.6 * this.cd.baseFps;
            if (cd2.fastCheck.exists(var55)) {
                var20 = true;
            } else {
                cd2._setF(var55, var58, false);
                var20 = false;
            }
            var77 = !var20;
        } else {
            var77 = false;
        }
        if (var77) {
            e.bump((e == null ? this.dir : ((e.cx + e.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1)) * 0.1, 0.0, null);
        }
    }

    public override function onDamage(a: tool.atk.AttackData): Void {
        var var30: Entity;
        var var39: Entity;
        super.onDamage(a);
        if (a.carrier != null) {
            var30 = a.carrier;
        } else {
            var30 = a.source;
        }
        if (var30 != null) {
            var aRawFinalDmg: Float = a.rawFinalDmg;
            var var36: Float = Std.int((aRawFinalDmg > 0.0 ? aRawFinalDmg + 0.5 : (aRawFinalDmg < 0.0 ? aRawFinalDmg - 0.5 : 0.0))) / 150.0;
            var p: Float = (var36 < 0.0 ? 0.0 : (var36 > 1.0 ? 1.0 : var36));
            var spr2: HSprite = this.spr;
            if (a.carrier != null) {
                var39 = a.carrier;
            } else {
                var39 = a.source;
            }
            spr2.posChanged = true;
            spr2.rotation += -((this.cx + this.xr) * 24.0 < (var39.cx + var39.xr) * 24.0 ? -1 : 1) * (0.1 + 0.8 * p);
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
        var audioTmp1 = this._level.lAudio;
        var loaderTmp1 = hxd.Res.get_loader();
        audioTmp1.playEventAt((cast loaderTmp1.loadCache("sfx/weapon/weapon_shield_block.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 0.8, null, null);
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var spr2: HSprite = this.spr;
        spr2.posChanged = true;
        spr2.scaleX *= -1.0;
        this.da += (0.0 - this.spr.rotation) * 0.1 * super.get_tmod();
        var var19: Float = this.da;
        if ((var19 < 0.0 ? -var19 : var19) >= 0.5) {
            var da2: Float = this.da;
            this.da = (da2 > 0.0 ? 1 : (da2 < 0.0 ? -1 : 0)) * 0.5;
        }
        var spr3: HSprite = this.spr;
        var var33: Float = this.spr.rotation + this.da * super.get_tmod();
        spr3.posChanged = true;
        spr3.rotation = (var33 < -1.57 ? -1.57 : (var33 > 1.57 ? 1.57 : var33));
        this.da *= Math.pow(0.9, super.get_tmod());
    }

    public override function onDie(): Void {
        super.onDie();
        this.detonate();
    }

    public function detonate(): Void {
        var var10: String;
        var var39: en.Hero;
        var e1: tool.Team.TeamIterator;
        var var292: Float;
        var cx4: Int;
        var cx5: Float;
        var xr3: Float;
        var var298: Float;
        var cy4: Int;
        var cy5: Float;
        var yr3: Float;
        var var304: Float;
        var hei2: Float;
        var var307: Float;
        var e2Cx: Int;
        var e2Cx2: Float;
        var e2Xr: Float;
        var var313: Float;
        var e2Cy: Int;
        var e2Cy2: Float;
        var e2Yr: Float;
        var var318: Float;
        var e2Hei: Float;
        var var320: Float;
        var var54: Bool;
        var var59: Bool;
        var var58: LevelMap;
        var e2Cx3: Int;
        var e2Cy3: Int;
        var wid2: Int;
        var e2Cx4: Int;
        var var351: Int;
        var e2Cy4: Int;
        var var361: Bool;
        var cx6: Int;
        var cx7: Float;
        var xr4: Float;
        var var370: Int;
        var cy6: Int;
        var cy7: Float;
        var yr4: Float;
        var var376: Float;
        var hei3: Float;
        var var383: Int;
        var e2Cx5: Int;
        var e2Cx6: Float;
        var e2Xr2: Float;
        var var392: Int;
        var e2Cy5: Int;
        var e2Cy6: Float;
        var e2Yr2: Float;
        var var398: Float;
        var e2Hei2: Float;
        var var405: Int;
        var var406: Int;
        var var66: Int;
        var var67: Int;
        var var68: Int;
        var var408: LevelMap;
        var wid3: Int;
        var var427: Bool;
        var wid5: Int;
        var var60: LevelMap;
        var var446: Array<Int>;
        var var447: Int;
        var var449: Int;
        var var451: Int;
        var var74: Bool;
        var var494: LevelMap;
        var var496: Int;
        var wid6: Int;
        var var499: Int;
        var var77: Bool;
        var fastSpots2: Array<SpotFlags>;
        var var78: SpotFlags;
        var var505: Int;
        var var511: LevelMap;
        var wid7: Int;
        var var533: Bool;
        var wid8: Int;
        var var72: LevelMap;
        var var552: Array<Int>;
        var var553: Int;
        var var555: Int;
        var var557: Int;
        var var80: Bool;
        var var602: LevelMap;
        var var604: Int;
        var wid9: Int;
        var var607: Int;
        var var81: Bool;
        var fastSpots3: Array<SpotFlags>;
        var var612: SpotFlags;
        var var616: Int;
        var var621: Bool;
        var var624: Int;
        var var625: Int;
        var var627: Int;
        var var629: Int;
        var var630: Bool;
        var var631: Int;
        var var632: Int;
        var var633: Int;
        var var634: Int;
        var var636: Int;
        var var640: Int;
        var var85: Int;
        var var86: Int;
        var var641: Bool;
        var var88: Int;
        var var644: LevelMap;
        var wid4: Int;
        var var663: Bool;
        var wid10: Int;
        var var677: LevelMap;
        var var683: Array<Int>;
        var var684: Int;
        var var686: Int;
        var var688: Int;
        var var94: Bool;
        var var731: LevelMap;
        var var733: Int;
        var wid11: Int;
        var var736: Int;
        var var96: Bool;
        var fastSpots4: Array<SpotFlags>;
        var var741: SpotFlags;
        var var745: Int;
        var var751: Int;
        var var757: Int;
        var var760: LevelMap;
        var wid12: Int;
        var var782: Bool;
        var wid13: Int;
        var var796: LevelMap;
        var var802: Array<Int>;
        var var803: Int;
        var var805: Int;
        var var807: Int;
        var var851: Bool;
        var var853: LevelMap;
        var var855: Int;
        var wid14: Int;
        var var858: Int;
        var var861: Bool;
        var fastSpots5: Array<SpotFlags>;
        var var864: SpotFlags;
        var var868: Int;
        var var874: Int;
        var var878: Int;
        var var879: Int;
        var var880: Int;
        var var881: Int;
        var var97: ((Int, Int) -> Bool);
        var var885: Int;
        var var886: Int;
        var var888: Int;
        var var890: Int;
        var var891: Bool;
        var var892: Int;
        var var893: Int;
        var var894: Int;
        var var895: Int;
        var var899: Int;
        var var903: Int;
        var var904: Int;
        var var905: Int;
        var var906: Bool;
        var var909: Int;
        var var911: Bool;
        var var913: Int;
        var var919: Int;
        var var921: Bool;
        var var923: Int;
        var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind6: tool.InventItemKind;
        var byId3: haxe.ds.StringMap<Dynamic>;
        var item8: tool.InventItem;
        var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind7: tool.InventItemKind;
        var byId4: haxe.ds.StringMap<Dynamic>;
        var var977: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var props4: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
        var debuff2: Null<Float>;
        var var994: Bool;
        var var1027: Float;
        var var1029: Float;
        var cx8: Int;
        var cx9: Float;
        var xr5: Float;
        var var1034: Float;
        var entityCx: Int;
        var entityCx2: Float;
        var entityXr: Float;
        var var1039: Float;
        var cy8: Int;
        var cy9: Float;
        var yr5: Float;
        var var1043: Float;
        var hei4: Float;
        var var1046: Float;
        var entityCy: Int;
        var entityCy2: Float;
        var entityYr: Float;
        var var1050: Float;
        var entityHei: Float;
        var var1053: Float;
        var item11: tool.InventItem;
        var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind8: tool.InventItemKind;
        var byId5: haxe.ds.StringMap<Dynamic>;
        var var1081: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var props5: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
        var distance2: Null<Float>;
        var var1085: pr.Level;
        var gameHero: en.Hero;
        var item12: tool.InventItem;
        var dataItem8: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind9: tool.InventItemKind;
        var byId6: haxe.ds.StringMap<Dynamic>;
        var var1109: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var dataItem9: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind10: tool.InventItemKind;
        var item3: tool.InventItem = this.item;
        if (item3._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = item3.kind;
            switch (kind2) {
                case Weapon(enumParam1153):
                    var10 = enumParam1153;
                case Active(enumParam1154):
                    var10 = enumParam1154;
                case Talisman(enumParam1155):
                    var10 = enumParam1155;
                case BagItem(enumParam1156):
                    var10 = enumParam1156;
                case __D_Passive:
                    var10 = null;
                case Consumable(enumParam1157):
                    var10 = enumParam1157;
                case PreciousLoot(enumParam1158):
                    var10 = enumParam1158;
                case Meta(enumParam1159):
                    var10 = enumParam1159;
                case Perk(enumParam1160):
                    var10 = enumParam1160;
                case Skin(enumParam1161):
                    var10 = enumParam1161;
                case Head(enumParam1162):
                    var10 = enumParam1162;
                case Aspect(enumParam1163):
                    var10 = enumParam1163;
                case BossRushStatueUnlock(enumParam1164):
                    var10 = enumParam1164;
            }
            item3._itemData = dataItem.byId.get(var10);
        }
        var r: Float = 24.0 * cast(item3._itemData.props.distance, Float);
        this._level.fx.decoyExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, r);
        var audioTmp2 = this._level.lAudio;
        var loaderTmp2 = hxd.Res.get_loader();
        audioTmp2.playEventAt((cast loaderTmp2.loadCache("sfx/active/active_grenade_explo.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, cast 1, null, null);
        this._level.viewport.shakeS(0.7, 1.5, 2.0);
        var item4: tool.InventItem = this.item;
        if (item4._itemData == null) {
            var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind3: tool.InventItemKind = item4.kind;
            switch (kind3) {
                case Weapon(enumParam1165):
                    var10 = enumParam1165;
                case Active(enumParam1166):
                    var10 = enumParam1166;
                case Talisman(enumParam1167):
                    var10 = enumParam1167;
                case BagItem(enumParam1168):
                    var10 = enumParam1168;
                case __D_Passive:
                    var10 = null;
                case Consumable(enumParam1169):
                    var10 = enumParam1169;
                case PreciousLoot(enumParam1170):
                    var10 = enumParam1170;
                case Meta(enumParam1171):
                    var10 = enumParam1171;
                case Perk(enumParam1172):
                    var10 = enumParam1172;
                case Skin(enumParam1173):
                    var10 = enumParam1173;
                case Head(enumParam1174):
                    var10 = enumParam1174;
                case Aspect(enumParam1175):
                    var10 = enumParam1175;
                case BossRushStatueUnlock(enumParam1176):
                    var10 = enumParam1176;
            }
            item4._itemData = dataItem2.byId.get(var10);
        }
        var throwPow: Null<Float> = item4._itemData.props.bump;
        var item5: tool.InventItem = this.item;
        if (item5._itemData == null) {
            var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind4: tool.InventItemKind = item5.kind;
            switch (kind4) {
                case Weapon(enumParam1177):
                    var10 = enumParam1177;
                case Active(enumParam1178):
                    var10 = enumParam1178;
                case Talisman(enumParam1179):
                    var10 = enumParam1179;
                case BagItem(enumParam1180):
                    var10 = enumParam1180;
                case __D_Passive:
                    var10 = null;
                case Consumable(enumParam1181):
                    var10 = enumParam1181;
                case PreciousLoot(enumParam1182):
                    var10 = enumParam1182;
                case Meta(enumParam1183):
                    var10 = enumParam1183;
                case Perk(enumParam1184):
                    var10 = enumParam1184;
                case Skin(enumParam1185):
                    var10 = enumParam1185;
                case Head(enumParam1186):
                    var10 = enumParam1186;
                case Aspect(enumParam1187):
                    var10 = enumParam1187;
                case BossRushStatueUnlock(enumParam1188):
                    var10 = enumParam1188;
            }
            item5._itemData = dataItem3.byId.get(var10);
        }
        var n: Null<Int> = item5._itemData.props.count;
        var var206: Int = 0;
        while (true) {
            if (var206 >= cast(n, Int)) {
                break;
            }
            var i: Int = var206;
            var206++;
            var parent2: Entity = this.parent;
            var39 = Std.downcast(parent2, en.Hero);
            var item6: tool.InventItem = this.item;
            var item7: tool.InventItem = this.item;
            if (item7._itemData == null) {
                var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var kind5: tool.InventItemKind = item7.kind;
                switch (kind5) {
                    case Weapon(enumParam1189):
                        var10 = enumParam1189;
                    case Active(enumParam1190):
                        var10 = enumParam1190;
                    case Talisman(enumParam1191):
                        var10 = enumParam1191;
                    case BagItem(enumParam1192):
                        var10 = enumParam1192;
                    case __D_Passive:
                        var10 = null;
                    case Consumable(enumParam1193):
                        var10 = enumParam1193;
                    case PreciousLoot(enumParam1194):
                        var10 = enumParam1194;
                    case Meta(enumParam1195):
                        var10 = enumParam1195;
                    case Perk(enumParam1196):
                        var10 = enumParam1196;
                    case Skin(enumParam1197):
                        var10 = enumParam1197;
                    case Head(enumParam1198):
                        var10 = enumParam1198;
                    case Aspect(enumParam1199):
                        var10 = enumParam1199;
                    case BossRushStatueUnlock(enumParam1200):
                        var10 = enumParam1200;
                }
                var byId2: haxe.ds.StringMap<Dynamic> = dataItem4.byId;
                item7._itemData = dataItem4.byId.get(var10);
            }
            var var228: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; } = (cast item7._itemData);
            var props2: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; } = item7._itemData.props;
            var castTime2: Null<Float> = props2.castTime;
            var castTime3: Float = cast(props2.castTime, Float);
            var var238: Float = 0.8 * i / cast(n, Int);
            var e: en.gr.ClusterBombSub = new en.gr.ClusterBombSub(var39, item6, castTime3 * (0.2 + var238));
            e.init();
            var cx2: Int = this.cx;
            var cx3: Float = this.cx;
            var xr2: Float = this.xr;
            var var244: Float = cx3 + this.xr;
            var cy2: Int = this.cy;
            var cy3: Float = this.cy;
            var yr2: Float = this.yr;
            e.setPosPixel(var244 * 24.0, (cy3 + this.yr) * 24.0 - 1.0);
            e.throwFree(-cast(throwPow, Float) * 0.5 + cast(throwPow, Float) * i / (cast(n, Int) - 1) + Math.random() * 0.1 * (Std.random(2) * 2 - 1), -(0.4 + Math.random() * 0.29999999999999993));
        }
        var hasHitSomething: Bool = false;
        if (this._team == null) {
            e1 = null;
        } else {
            var var285: tool.Team = this._team;
            e1 = var285.opponentsIterator.reset(var285);
        }
        while (e1.hasNext()) {
            var e2: Entity = e1.next();
            if (e2.life > 0 && !e2.destroyed && e2.canBeHitBy(this)) {
                if (e2 == null) {
                    var292 = 99999.0;
                } else {
                    cx4 = this.cx;
                    cx5 = this.cx;
                    xr3 = this.xr;
                    var298 = (cx5 + this.xr) * 24.0;
                    cy4 = this.cy;
                    cy5 = this.cy;
                    yr3 = this.yr;
                    var304 = (cy5 + this.yr) * 24.0;
                    hei2 = this.hei;
                    var307 = var304 - this.hei * 0.5;
                    e2Cx = e2.cx;
                    e2Cx2 = e2.cx;
                    e2Xr = e2.xr;
                    var313 = (e2Cx2 + e2.xr) * 24.0;
                    e2Cy = e2.cy;
                    e2Cy2 = e2.cy;
                    e2Yr = e2.yr;
                    var318 = (e2Cy2 + e2.yr) * 24.0;
                    e2Hei = e2.hei;
                    var320 = e2.hei * 0.5;
                    var292 = Math.sqrt((var298 - var313) * (var298 - var313) + (var307 - (var318 - var320)) * (var307 - (var318 - var320)));
                }
                var54 = var292 <= r;
            } else {
                var54 = false;
            }
            if (var54) {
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
                    var361 = super.sightCheckCase(e2.cx - 1, e2.cy, (null : Null<Int>)) || super.sightCheckCase(e2.cx + 1, e2.cy, (null : Null<Int>));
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
                            var361 = false;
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
                            var361 = tr0_var361;
                        }
                    } else {
                        var tr0_var598: Int = tr0_var95;
                        var tr0_var599: Int = tr0_var106;
                        var tr0_var600: Int = tr0_var115;
                        var tr0_var601: Int = tr0_var126;
                        var tr0_var61: ((Int, Int) -> Bool) = (tr0_rtFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                        if (!(tr0_var61(tr0_var95, tr0_var106) && tr0_var61(tr0_var115, tr0_var126))) {
                            var361 = false;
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
                            var361 = tr0_var626;
                        }
                    }
                }
            } else {
                var361 = false;
            }
            if (var361) {
                var item9: tool.InventItem = this.item;
                var item10: tool.InventItem = this.item;
                if (item10._itemData == null) {
                    dataItem5 = Data.item;
                    kind6 = item10.kind;
                    switch (kind6) {
                        case Weapon(enumParam1201):
                            var10 = enumParam1201;
                        case Active(enumParam1202):
                            var10 = enumParam1202;
                        case Talisman(enumParam1203):
                            var10 = enumParam1203;
                        case BagItem(enumParam1204):
                            var10 = enumParam1204;
                        case __D_Passive:
                            var10 = null;
                        case Consumable(enumParam1205):
                            var10 = enumParam1205;
                        case PreciousLoot(enumParam1206):
                            var10 = enumParam1206;
                        case Meta(enumParam1207):
                            var10 = enumParam1207;
                        case Perk(enumParam1208):
                            var10 = enumParam1208;
                        case Skin(enumParam1209):
                            var10 = enumParam1209;
                        case Head(enumParam1210):
                            var10 = enumParam1210;
                        case Aspect(enumParam1211):
                            var10 = enumParam1211;
                        case BossRushStatueUnlock(enumParam1212):
                            var10 = enumParam1212;
                    }
                    byId3 = dataItem5.byId;
                    item10._itemData = dataItem5.byId.get(var10);
                }
                var var951: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; } = (cast item10._itemData);
                var props3: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; } = item10._itemData.props;
                var power22: Dynamic = props3.power2;
                var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroItem(this, item9, props3.power2);
                tool.atk.AttackUtils.hit(a, e2);
                if (a.isSuccess()) {
                    item8 = this.item;
                    if (item8._itemData == null) {
                        dataItem6 = Data.item;
                        kind7 = item8.kind;
                        switch (kind7) {
                            case Weapon(enumParam1213):
                                var10 = enumParam1213;
                            case Active(enumParam1214):
                                var10 = enumParam1214;
                            case Talisman(enumParam1215):
                                var10 = enumParam1215;
                            case BagItem(enumParam1216):
                                var10 = enumParam1216;
                            case __D_Passive:
                                var10 = null;
                            case Consumable(enumParam1217):
                                var10 = enumParam1217;
                            case PreciousLoot(enumParam1218):
                                var10 = enumParam1218;
                            case Meta(enumParam1219):
                                var10 = enumParam1219;
                            case Perk(enumParam1220):
                                var10 = enumParam1220;
                            case Skin(enumParam1221):
                                var10 = enumParam1221;
                            case Head(enumParam1222):
                                var10 = enumParam1222;
                            case Aspect(enumParam1223):
                                var10 = enumParam1223;
                            case BossRushStatueUnlock(enumParam1224):
                                var10 = enumParam1224;
                        }
                        byId4 = dataItem6.byId;
                        item8._itemData = dataItem6.byId.get(var10);
                    }
                    var977 = (cast item8._itemData);
                    props4 = item8._itemData.props;
                    debuff2 = props4.debuff;
                    e2.setAffectS(8, cast(props4.debuff, Float));
                    hasHitSomething = true;
                }
            }
        }
        if (this._level != null) {
            var var101: Null<Int> = 5;
            var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = this._level.map.infos.flagsProps;
            if (null != null) {
                var994 = infosFlagsProps.genFlags & 1 << cast(null, Int) != 0;
            } else {
                if (null != null) {
                    var994 = infosFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
                } else {
                    if (var101 != null) {
                        var994 = infosFlagsProps.gameplayFlags & 1 << cast(var101, Int) != 0;
                    } else {
                        if (null != null) {
                            var994 = infosFlagsProps.metaFlags & 1 << cast(null, Int) != 0;
                        } else {
                            var994 = null == null || infosFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                        }
                    }
                }
            }
        } else {
            var994 = false;
        }
        if (var994) {
            for (entity in this._level.listCurrentQuadElements) {
                if (entity == null) {
                    var1027 = 99999.0;
                } else {
                    if (entity == null) {
                        var1029 = 99999.0;
                    } else {
                        cx8 = this.cx;
                        cx9 = this.cx;
                        xr5 = this.xr;
                        var1034 = cx9 + this.xr;
                        entityCx = entity.cx;
                        entityCx2 = entity.cx;
                        entityXr = entity.xr;
                        var1039 = var1034 - (entityCx2 + entity.xr);
                        cy8 = this.cy;
                        cy9 = this.cy;
                        yr5 = this.yr;
                        var1043 = cy9 + this.yr;
                        hei4 = this.hei;
                        var1046 = var1043 - 0.020833333333333332 * this.hei;
                        entityCy = entity.cy;
                        entityCy2 = entity.cy;
                        entityYr = entity.yr;
                        var1050 = entityCy2 + entity.yr;
                        entityHei = entity.hei;
                        var1053 = var1050 - 0.020833333333333332 * entity.hei;
                        var1029 = var1039 * var1039 + (var1046 - var1053) * (var1046 - var1053);
                    }
                    var1027 = Math.sqrt(var1029);
                }
                item11 = this.item;
                if (item11._itemData == null) {
                    dataItem7 = Data.item;
                    kind8 = item11.kind;
                    switch (kind8) {
                        case Weapon(enumParam1225):
                            var10 = enumParam1225;
                        case Active(enumParam1226):
                            var10 = enumParam1226;
                        case Talisman(enumParam1227):
                            var10 = enumParam1227;
                        case BagItem(enumParam1228):
                            var10 = enumParam1228;
                        case __D_Passive:
                            var10 = null;
                        case Consumable(enumParam1229):
                            var10 = enumParam1229;
                        case PreciousLoot(enumParam1230):
                            var10 = enumParam1230;
                        case Meta(enumParam1231):
                            var10 = enumParam1231;
                        case Perk(enumParam1232):
                            var10 = enumParam1232;
                        case Skin(enumParam1233):
                            var10 = enumParam1233;
                        case Head(enumParam1234):
                            var10 = enumParam1234;
                        case Aspect(enumParam1235):
                            var10 = enumParam1235;
                        case BossRushStatueUnlock(enumParam1236):
                            var10 = enumParam1236;
                    }
                    byId5 = dataItem7.byId;
                    item11._itemData = dataItem7.byId.get(var10);
                }
                var1081 = (cast item11._itemData);
                props5 = item11._itemData.props;
                distance2 = props5.distance;
                if (var1027 < cast(props5.distance, Float)) {
                    var1085 = this._level;
                    gameHero = this._level.game.hero;
                    item12 = this.item;
                    if (item12._itemData == null) {
                        dataItem8 = Data.item;
                        kind9 = item12.kind;
                        switch (kind9) {
                            case Weapon(enumParam1237):
                                var10 = enumParam1237;
                            case Active(enumParam1238):
                                var10 = enumParam1238;
                            case Talisman(enumParam1239):
                                var10 = enumParam1239;
                            case BagItem(enumParam1240):
                                var10 = enumParam1240;
                            case __D_Passive:
                                var10 = null;
                            case Consumable(enumParam1241):
                                var10 = enumParam1241;
                            case PreciousLoot(enumParam1242):
                                var10 = enumParam1242;
                            case Meta(enumParam1243):
                                var10 = enumParam1243;
                            case Perk(enumParam1244):
                                var10 = enumParam1244;
                            case Skin(enumParam1245):
                                var10 = enumParam1245;
                            case Head(enumParam1246):
                                var10 = enumParam1246;
                            case Aspect(enumParam1247):
                                var10 = enumParam1247;
                            case BossRushStatueUnlock(enumParam1248):
                                var10 = enumParam1248;
                        }
                        byId6 = dataItem8.byId;
                        item12._itemData = dataItem8.byId.get(var10);
                    }
                    var1109 = (cast item12._itemData);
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
                        var10 = enumParam1249;
                    case Active(enumParam1250):
                        var10 = enumParam1250;
                    case Talisman(enumParam1251):
                        var10 = enumParam1251;
                    case BagItem(enumParam1252):
                        var10 = enumParam1252;
                    case __D_Passive:
                        var10 = null;
                    case Consumable(enumParam1253):
                        var10 = enumParam1253;
                    case PreciousLoot(enumParam1254):
                        var10 = enumParam1254;
                    case Meta(enumParam1255):
                        var10 = enumParam1255;
                    case Perk(enumParam1256):
                        var10 = enumParam1256;
                    case Skin(enumParam1257):
                        var10 = enumParam1257;
                    case Head(enumParam1258):
                        var10 = enumParam1258;
                    case Aspect(enumParam1259):
                        var10 = enumParam1259;
                    case BossRushStatueUnlock(enumParam1260):
                        var10 = enumParam1260;
                }
                item14._itemData = dataItem9.byId.get(var10);
            }
            hero.startCooldownForItem(item13, item14._itemData.props.cooldown);
        }
        super.destroy();
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        super.updateDeployedBuffs();
        var var19: Bool;
        if (this._level != null) {
            var var3: LevelMap = (this._level == null ? null : this._level.map);
            if (var3 != null) {
                var var47: LevelMap = (this._level == null ? null : this._level.map);
                var cx2: Int;
                cx2 = this.cx;
                var var49: Int;
                var49 = this.cy + 1;
                var var72: LevelMap;
                var var74: Int;
                var var75: Int;
                if ((cx2 >= 0 && cx2 < var47.wid && var49 >= 0 && var49 < var47.hei ? var47.collisions[cx2 + var49 * var47.wid] & 1 != 0 : true) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                    var19 = true;
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var72 = null;
                        } else {
                            var72 = this._level.map;
                        }
                        var74 = this.cx;
                        var75 = this.cy;
                        var19 = var74 >= 0 && var74 < var72.wid && var75 >= 0 && var75 < var72.hei && var72.collisions[var74 + var75 * var72.wid] & 512 != 0;
                    } else {
                        var19 = false;
                    }
                }
            } else {
                var19 = false;
            }
        } else {
            var19 = false;
        }
        if (var19 && !this.cd._hasSetS(1115684864, (3.0 + Math.random() * 2.0), false)) {
            var talkId2: Int = this.talkId;
            var var121: String = switch (talkId2) {
                case 0: GetText.inlineL113(Lang.t, "Tapez moi !", null);
                case 1: GetText.inlineL113(Lang.t, "Je suis sans défense !", null);
                case 2: GetText.inlineL113(Lang.t, "Hey bande de nazes !", null);
                default: GetText.inlineL113(Lang.t, "Je suis là !", null);
            }
            if (this.life > 0 && !this.destroyed) {
                super.say(var121, null, null, null);
                if (this.lastSay != null) {
                    var cd3: tool.Cooldown;
                    cd3 = this.cd;
                    var cd4: tool.Cooldown;
                    cd4 = this.cd;
                    var get3: tool.Cooldown.CdInst;
                    get3 = this.cd.fastCheck.get(226492416);
                    var var143: Float = (get3 == null ? 0.0 : get3.frames);
                    cd3._setF(226492416, var143 / this.cd.baseFps * 0.7 * cd4.baseFps, false);
                    this.lastSay.hideBg();
                    this.lastSay.tf.set_textColor(16777215);
                }
            }
            this.talkId++;
            if (this.talkId > 3) {
                this.talkId = 0;
            }
            var spr2: HSprite = this.spr;
            var var197: Float = spr2.rotation + (0.25 + Math.random() * 0.09999999999999998) * (Std.random(2) * 2 - 1);
            spr2.posChanged = true;
            spr2.rotation = var197;
        }
        if (!this.cd.fastCheck.exists(132120576)) {
            this.detonate();
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.Decoy.__eclids;
    }

    public override function getCLID(): Int {
        return en.mob.Decoy.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var da2: Float = this.da;
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.size) < (@:privateAccess out2.pos) + 4) {
            (@:privateAccess out2.__expand(0));
        }
        if ((@:privateAccess out2.pos) & 3 == 0) {
            (@:privateAccess out2.b).setF32((@:privateAccess out2.pos), da2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, da2);
            ((@:privateAccess out2.b)).blit((@:privateAccess out2.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out2.pos += 4;
        var talkId2: Int = this.talkId;
        if (talkId2 >= 0 && talkId2 < 128) {
            var out3: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                (@:privateAccess out3.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out3.b);
            var pos2: Int = (@:privateAccess out3.pos);
            @:privateAccess out3.pos = pos2 + 1;
            b2[pos2] = talkId2;
        } else {
            var out4: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
                (@:privateAccess out4.__expand(0));
            }
            var b3: hl.Bytes = (@:privateAccess out4.b);
            var pos3: Int = (@:privateAccess out4.pos);
            @:privateAccess out4.pos = pos3 + 1;
            b3[pos3] = 128;
            var out5: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out5.size) < (@:privateAccess out5.pos) + 4) {
                (@:privateAccess out5.__expand(0));
            }
            (@:privateAccess out5.b).setI32((@:privateAccess out5.pos), talkId2);
            @:privateAccess out5.pos += 4;
        }
        __ctx.addKnownRef(this.item);
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("da");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("talkId");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("item");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("tool.InventItem"));
        schema.isFinal = hxbit.Serializer.isClassFinal(en.mob.Decoy.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.da = 0.0;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.da = float;
        var var18: Int = __ctx.input.get(__ctx.inPos++);
        if (var18 == 128) {
            var18 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.talkId = var18;
        this.item = (cast __ctx.getRef(tool.InventItem, tool.InventItem.__clid) : tool.InventItem);
    }
}
