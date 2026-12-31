// This file has been completely decompiled.
package tool.weap;

import en.bu.MiniGrenade;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import tool.Cooldown.Weapon;
import en.Active;

class IceShards extends tool.Cooldown.Weapon {
    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
    }

    public override function get_shootY(): Float {
        var owner2: en.Hero = this.owner;
        return (owner2.cy + owner2.yr) * 24.0 - (this.owner.affects[0].length > 0 ? 24.0 : 33.599999999999994);
    }

    public override function onExecute(): Bool {
        super.onExecute();
        var c: Null<Int> = super.get_curSkillInf().glowColor;
        this.owner._level.viewport.bumpDir(-this.owner.dir, 0.3);
        var n: Null<Int> = super.get_curSkillInf().props.count;
        var i = 0;
        var rpN = n;
        while (i < rpN) {
            var rpI = i++;
            var owner4: Entity = this.owner;
            var createFromHero2: tool.atk.AttackData = tool.atk.AttackUtils.createFromHero(this.owner, 0, null);
            var item6: tool.InventItem = this.item;
            var curSkillInf: Rows.StrikeRow;
            curSkillInf = super.get_curSkillInf();
            var props2: Rows.StrikeRowProps;
            props2 = curSkillInf.props;
            var var68: Null<Float> = cast(props2.speed, Float) * (0.8 + 0.4 * rpI / (cast(n, Int) - 1));
            var curSkillInf2: Rows.StrikeRow;
            curSkillInf2 = super.get_curSkillInf();
            var props3: Rows.StrikeRowProps;
            props3 = curSkillInf2.props;
            var var79: Null<Float> = cast(props3.range, Float) * rpI / (cast(n, Int) - 1);
            if (var79 == null) {
                var79 = 0.3;
            }
            if (var68 == null) {
                var68 = 1.0;
            }
            var b: MiniGrenade = new MiniGrenade(owner4, createFromHero2, item6, var68, var79);
            b.init();
            b.shootFromWeapon(this);
            b.tail = en.BulletTail.Line(cast(c, Int), 0.4, null);
            var var88: Null<Float> = cast 2;
            if (var88 == null) {
                var88 = 1.0;
            }
            b.removeAllLights(true);
            var var95: Float = 0.9 + Math.random() * 0.20000000000000007;
            b.createLight(cast(c, Int), 1.2 * cast(var88, Float), 5.0 * var95, 0.35);
            var curSkillInf3: Rows.StrikeRow;
            curSkillInf3 = super.get_curSkillInf();
            var props4: Rows.StrikeRowProps;
            props4 = curSkillInf3.props;
            var var114: Float = cast(props4.duration, Float) * rpI / (cast(n, Int) - 1);
            b.bulletDelayF = (var114 <= 0.0 ? 0.0 : 60.0 * var114);
            b.canHit = function(e: Entity): Bool {
        if (!b.destroyed && e.canBeHitBy(b)) {
            return !e.cd.fastCheck.exists(1509949440);
        }
        return false;
    };
            var shootY: Float;
            b.onExplode = () -> {
        var e: tool.Team.TeamIterator;
        var is2: Bool;
        var var53: Bool;
        var var204: MiniGrenade;
        var var45: LevelMap;
        var e1Cx4: Int;
        var e1Cy4: Int;
        var wid3: Int;
        var var224: MiniGrenade;
        var e1Cx5: Int;
        var var227: Int;
        var e1Cy5: Int;
        var sightCheckCase2: Bool;
        var var230: MiniGrenade;
        var e1Cx6: Int;
        var var233: Int;
        var e1Cy6: Int;
        var var238: Bool;
        var var240: MiniGrenade;
        var cx4: Int;
        var cx5: Float;
        var var243: MiniGrenade;
        var var244: Float;
        var var245: Float;
        var var246: Float;
        var var247: Int;
        var var248: MiniGrenade;
        var cy4: Int;
        var var250: MiniGrenade;
        var yr3: Float;
        var var253: MiniGrenade;
        var hei3: Float;
        var var258: Int;
        var e1Cx7: Int;
        var e1Cx8: Float;
        var e1Xr2: Float;
        var var267: Int;
        var e1Cy7: Int;
        var e1Cy8: Float;
        var e1Yr2: Float;
        var var273: Float;
        var e1Hei2: Float;
        var var280: Int;
        var var281: Int;
        var var59: Int;
        var var60: Int;
        var var61: Int;
        var var283: LevelMap;
        var wid4: Int;
        var var302: Bool;
        var wid6: Int;
        var var55: LevelMap;
        var var321: Array<Int>;
        var var322: Int;
        var var324: Int;
        var var326: Int;
        var var67: Bool;
        var var369: LevelMap;
        var var371: Int;
        var wid7: Int;
        var var374: Int;
        var props3: Bool;
        var fastSpots2: Array<Dynamic>;
        var var71: SpotFlags;
        var var380: Int;
        var var386: LevelMap;
        var wid8: Int;
        var var408: Bool;
        var wid9: Int;
        var var65: LevelMap;
        var var427: Array<Int>;
        var var428: Int;
        var var430: Int;
        var var432: Int;
        var var73: Bool;
        var var477: LevelMap;
        var var479: Int;
        var wid10: Int;
        var var482: Int;
        var var74: Bool;
        var fastSpots3: Array<Dynamic>;
        var var487: SpotFlags;
        var var491: Int;
        var var496: Bool;
        var var499: Int;
        var var500: Int;
        var var502: Int;
        var var504: Int;
        var var505: Bool;
        var var506: Int;
        var var507: Int;
        var var508: Int;
        var var509: Int;
        var var511: Int;
        var var515: Int;
        var var78: Int;
        var var79: Int;
        var var516: Bool;
        var var81: Int;
        var var519: LevelMap;
        var wid5: Int;
        var var538: Bool;
        var wid11: Int;
        var var552: LevelMap;
        var var558: Array<Int>;
        var var559: Int;
        var var561: Int;
        var var563: Int;
        var var87: Bool;
        var var606: LevelMap;
        var var608: Int;
        var wid12: Int;
        var var611: Int;
        var var89: Bool;
        var fastSpots4: Array<Dynamic>;
        var var616: SpotFlags;
        var var620: Int;
        var var626: Int;
        var var632: Int;
        var var635: LevelMap;
        var wid13: Int;
        var var657: Bool;
        var wid14: Int;
        var var671: LevelMap;
        var var677: Array<Int>;
        var var678: Int;
        var var680: Int;
        var var682: Int;
        var var726: Bool;
        var var728: LevelMap;
        var var730: Int;
        var wid15: Int;
        var var733: Int;
        var var736: Bool;
        var fastSpots5: Array<Dynamic>;
        var var739: SpotFlags;
        var var743: Int;
        var var749: Int;
        var var753: Int;
        var var754: Int;
        var var755: Int;
        var var756: Int;
        var var90: ((Int, Int) -> Bool);
        var var762: Int;
        var var763: Int;
        var var765: Int;
        var var767: Int;
        var var768: Bool;
        var var769: Int;
        var var770: Int;
        var var771: Int;
        var var772: Int;
        var var776: Int;
        var var780: Int;
        var var781: Int;
        var var782: Int;
        var var783: Bool;
        var var786: Int;
        var var788: Bool;
        var var790: Int;
        var var796: Int;
        var var798: Bool;
        var var800: Int;
        var var863: Rows.ItemRow2;
        var var890: Rows.ItemRow2;
        if (this.destroyed) {
            return;
        }
        var item3: tool.InventItem = this.item;
        var var13: String;
        if (item3._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = item3.kind;
            switch (kind2) {
                case Weapon(enumParam1226):
                    var13 = enumParam1226;
                case Active(enumParam1227):
                    var13 = enumParam1227;
                case Talisman(enumParam1228):
                    var13 = enumParam1228;
                case BagItem(enumParam1229):
                    var13 = enumParam1229;
                case __D_Passive:
                    var13 = null;
                case Consumable(enumParam1230):
                    var13 = enumParam1230;
                case PreciousLoot(enumParam1231):
                    var13 = enumParam1231;
                case Meta(enumParam1232):
                    var13 = enumParam1232;
                case Perk(enumParam1233):
                    var13 = enumParam1233;
                case Skin(enumParam1234):
                    var13 = enumParam1234;
                case Head(enumParam1235):
                    var13 = enumParam1235;
                case Aspect(enumParam1236):
                    var13 = enumParam1236;
                case BossRushStatueUnlock(enumParam1237):
                    var13 = enumParam1237;
            }
            item3._itemData = dataItem.byId.get(var13);
        }
        var r: Float = cast(item3._itemData.props.distance, Float) * 24.0;
        this.playHitSfx(null, null);
        var fx2: Fx = this.owner._level.fx;
        fx2.smallIceGrenade((b.cx + b.xr) * 24.0, (b.cy + b.yr) * 24.0 - b.hei * 0.5, r, 9944774, 0.4);
        var owner3: en.Hero = this.owner;
        if (owner3._team == null) {
            e = null;
        } else {
            var var136: tool.Team = owner3._team;
            e = var136.opponentsIterator.reset(var136);
        }
        while (e.hasNext()) {
            var e1: Entity = e.next();
            var var41: Bool;
            if (e1.life > 0 && !e1.destroyed && e1.canBeHitBy(b)) {
                var rpDist: Float;
                if (e1 == null) {
                    rpDist = 99999.0;
                } else {
                    var rpX = (b.cx + b.xr) * 24.0;
                    var rpY = (b.cy + b.yr) * 24.0 - b.hei * 0.5;
                    var rpEX = (e1.cx + e1.xr) * 24.0;
                    var rpEY = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5;
                    rpDist = Math.sqrt((rpX - rpEX) * (rpX - rpEX) + (rpY - rpEY) * (rpY - rpEY));
                }
                var41 = rpDist <= r + e1.radius;
            } else {
                var41 = false;
            }
            var var239: Bool;
            if (var41) {
                var var185: tool.weap.IceShards = this;
                var owner2: en.Hero = var185.owner;
                var map2: LevelMap = owner2._level.map;
                var e1Cx3: Int = e1.cx;
                var e1Cy3: Int = e1.cy;
                var var200: Bool;
                if (e1Cx3 >= 0 && e1Cx3 < map2.wid && e1Cy3 >= 0 && e1Cy3 < map2.hei) {
                    var200 = map2.collisions[e1Cx3 + e1Cy3 * map2.wid] & 1 != 0;
                } else {
                    var200 = true;
                }
                if (!var200) {
                    var tr0_rtFlag0:Bool = false;
                    var tr0_rtLimit0:Null<Int> = null;
                    var tr0_rtOwner0:Entity = b;
                    var tr0_var13: Bool;
                    if (Std.is(e1, en.inter.Door) || Std.is(e1, en.active.EtheralDoorSocle)) {
                        var tr0_var9: level.LevelMap;
                        if (b._level == null) {
                            tr0_var9 = null;
                        } else {
                            tr0_var9 = b._level.map;
                        }
                        var tr0_eCx: Int = e1.cx;
                        var tr0_eCy: Int = e1.cy;
                        tr0_var13 = tr0_var9.hasColl(tr0_eCx, tr0_eCy);
                    } else {
                        tr0_var13 = false;
                    }
                    if (tr0_var13) {
                        var239 = b.sightCheckCase(e1.cx - 1, e1.cy, (null : Null<Int>)) || b.sightCheckCase(e1.cx + 1, e1.cy, (null : Null<Int>));
                    } else {
                        var tr0_var95: Int = Std.int((b.cx + b.xr) * 24.0 / 24.0);
                        var tr0_var106: Int = Std.int(((b.cy + b.yr) * 24.0 - b.hei * 0.5) / 24.0);
                        var tr0_var115: Int = Std.int((e1.cx + e1.xr) * 24.0 / 24.0);
                        var tr0_var126: Int = Std.int(((e1.cy + e1.yr) * 24.0 - e1.hei * 0.5) / 24.0);
                        if (tr0_rtLimit0 != null) {
                            var tr0_var127: Int = tr0_var95;
                            var tr0_var29: Int = tr0_var106;
                            var tr0_var30: Int = tr0_var115;
                            var tr0_var31: Int = tr0_var126;
                            var tr0_var129: level.LevelMap;
                            if (tr0_rtOwner0._level == null) {
                                tr0_var129 = null;
                            } else {
                                tr0_var129 = tr0_rtOwner0._level.map;
                            }
                            var tr0_var37: Bool;
                            if (!(tr0_var95 >= 0 && tr0_var95 < tr0_var129.wid && tr0_var106 >= 0 && tr0_var106 < tr0_var129.hei) || tr0_var129.hasColl(tr0_var95, tr0_var106) && tr0_var129.collisions[tr0_var95 + tr0_var106 * tr0_var129.wid] & 4 == 0) {
                                if (tr0_rtFlag0) {
                                    var tr0_var16: level.LevelMap;
                                    if (tr0_rtOwner0._level == null) {
                                        tr0_var16 = null;
                                    } else {
                                        tr0_var16 = tr0_rtOwner0._level.map;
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
                                var tr0_var215: level.LevelMap;
                                if (tr0_rtOwner0._level == null) {
                                    tr0_var215 = null;
                                } else {
                                    tr0_var215 = tr0_rtOwner0._level.map;
                                }
                                var tr0_var217: Int = cast(tr0_rtLimit0, Int);
                                var tr0_var220: Int = tr0_var95 + tr0_var106 * tr0_var215.wid;
                                if (tr0_var220 >= tr0_var215.fastSpots.length) {
                                    tr0_var40 = false;
                                } else {
                                    var tr0_var41: level.LevelTypes.SpotFlags = tr0_var215.fastSpots[tr0_var220];
                                    if (tr0_var41 != null && (tr0_var217 > 31 ? tr0_var41.high : tr0_var41.low) & 1 << tr0_var217 != 0) { tr0_var40 = true; } else { tr0_var40 = false; }
                                }
                            } else {
                                tr0_var40 = true;
                            }
                            var tr0_var341: Bool;
                            if (tr0_var40) {
                                var tr0_var231: level.LevelMap;
                                if (tr0_rtOwner0._level == null) {
                                    tr0_var231 = null;
                                } else {
                                    tr0_var231 = tr0_rtOwner0._level.map;
                                }
                                var tr0_var44: Bool;
                                if (!(tr0_var115 >= 0 && tr0_var115 < tr0_var231.wid && tr0_var126 >= 0 && tr0_var126 < tr0_var231.hei) || tr0_var231.hasColl(tr0_var115, tr0_var126) && tr0_var231.collisions[tr0_var115 + tr0_var126 * tr0_var231.wid] & 4 == 0) {
                                    if (tr0_rtFlag0) {
                                        var tr0_var35: level.LevelMap;
                                        if (tr0_rtOwner0._level == null) {
                                            tr0_var35 = null;
                                        } else {
                                            tr0_var35 = tr0_rtOwner0._level.map;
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
                                    var tr0_var322: level.LevelMap;
                                    if (tr0_rtOwner0._level == null) {
                                        tr0_var322 = null;
                                    } else {
                                        tr0_var322 = tr0_rtOwner0._level.map;
                                    }
                                    var tr0_var324: Int = cast(tr0_rtLimit0, Int);
                                    var tr0_var327: Int = tr0_var115 + tr0_var126 * tr0_var322.wid;
                                    if (tr0_var327 >= tr0_var322.fastSpots.length) {
                                        tr0_var45 = false;
                                    } else {
                                        var tr0_var332: level.LevelTypes.SpotFlags = tr0_var322.fastSpots[tr0_var327];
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
                                var239 = false;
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
                                var tr0_var354: Int;
                                var tr0_var354: Int = tr0_var31 - tr0_var29;
                                var tr0_var356T: Int = (tr0_var354 < 0 ? -tr0_var354 : tr0_var354);
                                var tr0_var356: Int = Math.floor(tr0_var356T);
                                var tr0_var360: Int = Math.floor(tr0_var353 / 2.0);
                                var tr0_var49: Int = tr0_var29;
                                var tr0_var50: Int = (tr0_var29 < tr0_var31 ? 1 : -1);
                                var tr0_var361: Bool = true;
                                if (tr0_var350) {
                                    for (tr0_var362 in tr0_var127...(tr0_var30 + 1)) {
                                        var tr0_var364: level.LevelMap;
                                        if (tr0_rtOwner0._level == null) {
                                            tr0_var364 = null;
                                        } else {
                                            tr0_var364 = tr0_rtOwner0._level.map;
                                        }
                                        var tr0_var58: Bool;
                                        if (!(tr0_var49 >= 0 && tr0_var49 < tr0_var364.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var364.hei) || (tr0_var49 >= 0 && tr0_var49 < tr0_var364.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var364.hei ? tr0_var364.collisions[tr0_var49 + tr0_var362 * tr0_var364.wid] & 1 != 0 : true) && tr0_var364.collisions[tr0_var49 + tr0_var362 * tr0_var364.wid] & 4 == 0) {
                                            if (tr0_rtFlag0) {
                                                var tr0_var397: level.LevelMap;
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
                                            var tr0_var451: level.LevelMap;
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
                                                var tr0_var461: level.LevelTypes.SpotFlags = tr0_var451.fastSpots[tr0_var456];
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
                                        var tr0_var480: level.LevelMap;
                                        if (tr0_rtOwner0._level == null) {
                                            tr0_var480 = null;
                                        } else {
                                            tr0_var480 = tr0_rtOwner0._level.map;
                                        }
                                        var tr0_var571: Bool;
                                        if (!(tr0_var478 >= 0 && tr0_var478 < tr0_var480.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var480.hei) || (tr0_var478 >= 0 && tr0_var478 < tr0_var480.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var480.hei ? tr0_var480.collisions[tr0_var478 + tr0_var49 * tr0_var480.wid] & 1 != 0 : true) && tr0_var480.collisions[tr0_var478 + tr0_var49 * tr0_var480.wid] & 4 == 0) {
                                            if (tr0_rtFlag0) {
                                                var tr0_var516: level.LevelMap;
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
                                            var tr0_var573: level.LevelMap;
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
                                                var tr0_var584: level.LevelTypes.SpotFlags = tr0_var573.fastSpots[tr0_var578];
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
                                var239 = tr0_var361;
                            }
                        } else {
                            var tr0_var598: Int = tr0_var95;
                            var tr0_var599: Int = tr0_var106;
                            var tr0_var600: Int = tr0_var115;
                            var tr0_var601: Int = tr0_var126;
                            var tr0_var61: ((Int, Int) -> Bool) = (tr0_rtFlag0 ? b.isPositionEmptyWithoutOneWay : b.isPositionEmpty);
                            if (!(tr0_var61(tr0_var95, tr0_var106) && tr0_var61(tr0_var115, tr0_var126))) {
                                var239 = false;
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
                                var tr0_var615: Int;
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
                                var239 = tr0_var626;
                            }
                        }
                    }
                } else {
                    var239 = true;
                }
            } else {
                var239 = false;
            }
            if (var239) {
                var var806: tool.weap.IceShards = this;
                var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(var806, null);
                a.setTag(2, e1.affects[94].length > 0 || e1.cd.fastCheck.exists(10485760));
                tool.atk.AttackUtils.hit(a, e1);
                if (a.isSuccess()) {
                    e1.cd._setF(1509949440, 0.2 * e1.cd.baseFps, false);
                    var var841: tool.weap.IceShards = this;
                    var item4: tool.InventItem = var841.item;
                    if (item4._itemData == null) {
                        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                        var kind3: tool.InventItemKind = item4.kind;
                        switch (kind3) {
                            case Weapon(enumParam1238):
                                var13 = enumParam1238;
                            case Active(enumParam1239):
                                var13 = enumParam1239;
                            case Talisman(enumParam1240):
                                var13 = enumParam1240;
                            case BagItem(enumParam1241):
                                var13 = enumParam1241;
                            case __D_Passive:
                                var13 = null;
                            case Consumable(enumParam1242):
                                var13 = enumParam1242;
                            case PreciousLoot(enumParam1243):
                                var13 = enumParam1243;
                            case Meta(enumParam1244):
                                var13 = enumParam1244;
                            case Perk(enumParam1245):
                                var13 = enumParam1245;
                            case Skin(enumParam1246):
                                var13 = enumParam1246;
                            case Head(enumParam1247):
                                var13 = enumParam1247;
                            case Aspect(enumParam1248):
                                var13 = enumParam1248;
                            case BossRushStatueUnlock(enumParam1249):
                                var13 = enumParam1249;
                        }
                        var byId2: haxe.ds.StringMap<Dynamic> = dataItem2.byId;
                        item4._itemData = byId2.get(var13);
                    }
                    var863 = item4._itemData;
                    var propsDuration: Null<Float> = var863.props.duration;
                    var var866: tool.weap.IceShards = this;
                    var item5: tool.InventItem = var866.item;
                    if (item5._itemData == null) {
                        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                        var kind4: tool.InventItemKind = item5.kind;
                        switch (kind4) {
                            case Weapon(enumParam1250):
                                var13 = enumParam1250;
                            case Active(enumParam1251):
                                var13 = enumParam1251;
                            case Talisman(enumParam1252):
                                var13 = enumParam1252;
                            case BagItem(enumParam1253):
                                var13 = enumParam1253;
                            case __D_Passive:
                                var13 = null;
                            case Consumable(enumParam1254):
                                var13 = enumParam1254;
                            case PreciousLoot(enumParam1255):
                                var13 = enumParam1255;
                            case Meta(enumParam1256):
                                var13 = enumParam1256;
                            case Perk(enumParam1257):
                                var13 = enumParam1257;
                            case Skin(enumParam1258):
                                var13 = enumParam1258;
                            case Head(enumParam1259):
                                var13 = enumParam1259;
                            case Aspect(enumParam1260):
                                var13 = enumParam1260;
                            case BossRushStatueUnlock(enumParam1261):
                                var13 = enumParam1261;
                        }
                        var byId3: haxe.ds.StringMap<Dynamic> = dataItem3.byId;
                        item5._itemData = byId3.get(var13);
                    }
                    e1.setAffectS(133, cast(propsDuration, Float), item5._itemData.props.count, null);
                }
            }
        }
        this.owner._level.addTickAreaAffectS(b.cx + -2, b.cy + -2, 92, 4.0, 0.0);
        this.owner._level.addTickAreaAffectS(b.cx + -2, b.cy + -1, 92, 4.0, 0.0);
        this.owner._level.addTickAreaAffectS(b.cx + -2, b.cy, 92, 4.0, 0.0);
        this.owner._level.addTickAreaAffectS(b.cx + -2, b.cy + 1, 92, 4.0, 0.0);
        this.owner._level.addTickAreaAffectS(b.cx + -2, b.cy + 2, 92, 4.0, 0.0);
        this.owner._level.addTickAreaAffectS(b.cx + -1, b.cy + -2, 92, 4.0, 0.0);
        this.owner._level.addTickAreaAffectS(b.cx + -1, b.cy + -1, 92, 4.0, 0.0);
        this.owner._level.addTickAreaAffectS(b.cx + -1, b.cy, 92, 4.0, 0.0);
        this.owner._level.addTickAreaAffectS(b.cx + -1, b.cy + 1, 92, 4.0, 0.0);
        this.owner._level.addTickAreaAffectS(b.cx + -1, b.cy + 2, 92, 4.0, 0.0);
        this.owner._level.addTickAreaAffectS(b.cx, b.cy + -2, 92, 4.0, 0.0);
        this.owner._level.addTickAreaAffectS(b.cx, b.cy + -1, 92, 4.0, 0.0);
        this.owner._level.addTickAreaAffectS(b.cx, b.cy, 92, 4.0, 0.0);
        this.owner._level.addTickAreaAffectS(b.cx, b.cy + 1, 92, 4.0, 0.0);
        this.owner._level.addTickAreaAffectS(b.cx, b.cy + 2, 92, 4.0, 0.0);
        this.owner._level.addTickAreaAffectS(b.cx + 1, b.cy + -2, 92, 4.0, 0.0);
        this.owner._level.addTickAreaAffectS(b.cx + 1, b.cy + -1, 92, 4.0, 0.0);
        this.owner._level.addTickAreaAffectS(b.cx + 1, b.cy, 92, 4.0, 0.0);
        this.owner._level.addTickAreaAffectS(b.cx + 1, b.cy + 1, 92, 4.0, 0.0);
        this.owner._level.addTickAreaAffectS(b.cx + 1, b.cy + 2, 92, 4.0, 0.0);
        this.owner._level.addTickAreaAffectS(b.cx + 2, b.cy + -2, 92, 4.0, 0.0);
        this.owner._level.addTickAreaAffectS(b.cx + 2, b.cy + -1, 92, 4.0, 0.0);
        this.owner._level.addTickAreaAffectS(b.cx + 2, b.cy, 92, 4.0, 0.0);
        this.owner._level.addTickAreaAffectS(b.cx + 2, b.cy + 1, 92, 4.0, 0.0);
        this.owner._level.addTickAreaAffectS(b.cx + 2, b.cy + 2, 92, 4.0, 0.0);
        return;
    };
            if (this.item.hasAffix("Bouncy")) {
                b.maxBounces = cast((cast Data.affix.byId.get("Bouncy") : Rows.AffixRow).props.count, Int);
            }
            var fx3: Fx = this.owner._level.fx;
            fx3.shoot(super.get_shootX(), this.get_shootY(), Math.atan2(b.dy + b.bdy, b.dx + b.bdx), b.getTailColor());
        }
        FlashLight.create(this.owner._level, super.get_shootX(), this.get_shootY(), cast(c, Int), 48.0, 0.8, null, null);
        return false;
    }
}
