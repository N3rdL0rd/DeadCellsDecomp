// This file has been completely decompiled.
package tool.weap;

import en.bu.MiniGrenade;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import tool.Weapon;
import en.Active;

class IceShards extends tool.Weapon {
    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
    }

    public override function get_shootY(): Float {
        var owner: en.Hero = this.owner;
        return (owner.cy + owner.yr) * 24.0 - (this.owner.affects[0].length > 0 ? 24.0 : 33.599999999999994);
    }

    public override function onExecute(): Bool {
        super.onExecute();
        var c: Null<Int> = super.get_curSkillInf().glowColor;
        this.owner._level.viewport.bumpDir(-this.owner.dir, 0.3);
        var n: Null<Int> = super.get_curSkillInf().props.count;
        var i = 0;
        var rpN = n;
        while (i < rpN) {
            var i = i++;
            var owner4: Entity = this.owner;
            var createFromHero: tool.atk.AttackData = tool.atk.AttackUtils.createFromHero(this.owner, 0, null);
            var item6: tool.InventItem = this.item;
            var curSkillInf: Data.Weapon_strikeChain;
            curSkillInf = super.get_curSkillInf();
            var props2: Data.Weapon_strikeChain_props;
            props2 = curSkillInf.props;
            var value: Null<Float> = cast(props2.speed, Float) * (0.8 + 0.4 * i / (cast(n, Int) - 1));
            var curSkillInf2: Data.Weapon_strikeChain;
            curSkillInf2 = super.get_curSkillInf();
            var props3: Data.Weapon_strikeChain_props;
            props3 = curSkillInf2.props;
            var value2: Null<Float> = cast(props3.range, Float) * i / (cast(n, Int) - 1);
            if (value2 == null) {
                value2 = 0.3;
            }
            if (value == null) {
                value = 1.0;
            }
            var b: MiniGrenade = new MiniGrenade(owner4, createFromHero, item6, value, value2);
            b.init();
            b.shootFromWeapon(this);
            b.tail = en.BulletTail.Line(cast(c, Int), 0.4, null);
            var value3: Null<Float> = cast 2;
            if (value3 == null) {
                value3 = 1.0;
            }
            b.removeAllLights(true);
            var rand: Float = 0.9 + Math.random() * 0.20000000000000007;
            b.createLight(cast(c, Int), 1.2 * cast(value3, Float), 5.0 * rand, 0.35);
            var curSkillInf3: Data.Weapon_strikeChain;
            curSkillInf3 = super.get_curSkillInf();
            var props4: Data.Weapon_strikeChain_props;
            props4 = curSkillInf3.props;
            var value5: Float = cast(props4.duration, Float) * i / (cast(n, Int) - 1);
            b.bulletDelayF = (value5 <= 0.0 ? 0.0 : 60.0 * value5);
            b.canHit = function(e: Entity): Bool {
        if (!b.destroyed && e.canBeHitBy(b)) {
            return !e.cd.has("iceGrenLock");
        }
        return false;
    };
            b.onExplode = () -> {
        var e: tool.Team.TeamIterator;
        var props3: Bool;
        var value2: Int;
        var itemData: Data.Item;
        if (this.destroyed) {
            return;
        }
        var item3: tool.InventItem = this.item;
        var kindId: String;
        var r: Float = cast(item3.getItemData().props.distance, Float) * 24.0;
        this.playHitSfx(null, null);
        var fx2: Fx = this.owner._level.fx;
        fx2.smallIceGrenade((b.cx + b.xr) * 24.0, (b.cy + b.yr) * 24.0 - b.hei * 0.5, r, 9944774, 0.4);
        var owner3: en.Hero = this.owner;
        if (owner3._team == null) {
            e = null;
        } else {
            var team: tool.Team = owner3._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            var e: Entity = e.next();
            var flag21: Bool;
            if (e.life > 0 && !e.destroyed && e.canBeHitBy(b)) {
                var rpDist: Float;
                if (e == null) {
                    rpDist = 99999.0;
                } else {
                    var rpX = (b.cx + b.xr) * 24.0;
                    var rpY = (b.cy + b.yr) * 24.0 - b.hei * 0.5;
                    var rpEX = (e.cx + e.xr) * 24.0;
                    var rpEY = (e.cy + e.yr) * 24.0 - e.hei * 0.5;
                    rpDist = Math.sqrt((rpX - rpEX) * (rpX - rpEX) + (rpY - rpEY) * (rpY - rpEY));
                }
                flag21 = rpDist <= r + e.radius;
            } else {
                flag21 = false;
            }
            var tr0_var361_2: Bool;
            if (flag21) {
                var this2: tool.weap.IceShards = this;
                var owner2: en.Hero = this2.owner;
                var levelMap: LevelMap = owner2._level.map;
                var e1Cx3: Int = e.cx;
                var e1Cy3: Int = e.cy;
                var flag22: Bool;
                if (e1Cx3 >= 0 && e1Cx3 < levelMap.wid && e1Cy3 >= 0 && e1Cy3 < levelMap.hei) {
                    flag22 = levelMap.collisions[e1Cx3 + e1Cy3 * levelMap.wid] & 1 != 0;
                } else {
                    flag22 = true;
                }
                if (!flag22) {
                    var tr0_rtFlag0:Bool = false;
                    var tr0_rtLimit0:Null<Int> = null;
                    var tr0_rtOwner0:Entity = b;
                    var hasColl: Bool;
                    if (Std.is(e, en.inter.Door) || Std.is(e, en.active.EtheralDoorSocle)) {
                        var levelMap: level.LevelMap;
                        if (b._level == null) {
                            levelMap = null;
                        } else {
                            levelMap = b._level.map;
                        }
                        var tr0_eCx: Int = e.cx;
                        var tr0_eCy: Int = e.cy;
                        hasColl = levelMap.hasColl(tr0_eCx, tr0_eCy);
                    } else {
                        hasColl = false;
                    }
                    if (hasColl) {
                        tr0_var361_2 = b.sightCheckCase(e.cx - 1, e.cy, (null : Null<Int>)) || b.sightCheckCase(e.cx + 1, e.cy, (null : Null<Int>));
                    } else {
                        var bCx: Int = Std.int((b.cx + b.xr) * 24.0 / 24.0);
                        var bCenterCy: Int = Std.int(((b.cy + b.yr) * 24.0 - b.hei * 0.5) / 24.0);
                        var eCx: Int = Std.int((e.cx + e.xr) * 24.0 / 24.0);
                        var eCenterCy: Int = Std.int(((e.cy + e.yr) * 24.0 - e.hei * 0.5) / 24.0);
                        if (tr0_rtLimit0 != null) {
                            var tr0_var127: Int = bCx;
                            var tr0_var29: Int = bCenterCy;
                            var tr0_var30: Int = eCx;
                            var tr0_var31: Int = eCenterCy;
                            var levelMap: level.LevelMap;
                            if (tr0_rtOwner0._level == null) {
                                levelMap = null;
                            } else {
                                levelMap = tr0_rtOwner0._level.map;
                            }
                            var tr0_var37: Bool;
                            if (!(bCx >= 0 && bCx < levelMap.wid && bCenterCy >= 0 && bCenterCy < levelMap.hei) || levelMap.hasColl(bCx, bCenterCy) && levelMap.collisions[bCx + bCenterCy * levelMap.wid] & 4 == 0) {
                                if (tr0_rtFlag0) {
                                    var levelMap: level.LevelMap;
                                    if (tr0_rtOwner0._level == null) {
                                        levelMap = null;
                                    } else {
                                        levelMap = tr0_rtOwner0._level.map;
                                    }
                                    if (bCx >= 0 && bCx < levelMap.wid && bCenterCy >= 0 && bCenterCy < levelMap.hei) {
                                        if (levelMap.collisions[bCx + bCenterCy * levelMap.wid] & 8 != 0) {
                                            if (levelMap.hasColl(bCx, bCenterCy + 1)) {
                                                var tr0_rtIndex = bCenterCy - 1;
                                                tr0_var37 = bCx >= 0 && bCx < levelMap.wid && tr0_rtIndex >= 0 && tr0_rtIndex < levelMap.hei && levelMap.collisions[bCx + (tr0_rtIndex) * levelMap.wid] & 512 != 0;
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
                                var levelMap: level.LevelMap;
                                if (tr0_rtOwner0._level == null) {
                                    levelMap = null;
                                } else {
                                    levelMap = tr0_rtOwner0._level.map;
                                }
                                var tr0_var217: Int = cast(tr0_rtLimit0, Int);
                                var cellIdx: Int = bCx + bCenterCy * levelMap.wid;
                                if (cellIdx >= levelMap.fastSpots.length) {
                                    tr0_var40 = false;
                                } else {
                                    var fastSpot: level.LevelTypes.SpotFlags = levelMap.fastSpots[cellIdx];
                                    if (fastSpot != null && (tr0_var217 > 31 ? fastSpot.high : fastSpot.low) & 1 << tr0_var217 != 0) { tr0_var40 = true; } else { tr0_var40 = false; }
                                }
                            } else {
                                tr0_var40 = true;
                            }
                            var tr0_var341: Bool;
                            if (tr0_var40) {
                                var levelMap: level.LevelMap;
                                if (tr0_rtOwner0._level == null) {
                                    levelMap = null;
                                } else {
                                    levelMap = tr0_rtOwner0._level.map;
                                }
                                var tr0_var44: Bool;
                                if (!(eCx >= 0 && eCx < levelMap.wid && eCenterCy >= 0 && eCenterCy < levelMap.hei) || levelMap.hasColl(eCx, eCenterCy) && levelMap.collisions[eCx + eCenterCy * levelMap.wid] & 4 == 0) {
                                    if (tr0_rtFlag0) {
                                        var levelMap: level.LevelMap;
                                        if (tr0_rtOwner0._level == null) {
                                            levelMap = null;
                                        } else {
                                            levelMap = tr0_rtOwner0._level.map;
                                        }
                                        if (eCx >= 0 && eCx < levelMap.wid && eCenterCy >= 0 && eCenterCy < levelMap.hei) {
                                            if (levelMap.collisions[eCx + eCenterCy * levelMap.wid] & 8 != 0) {
                                                if (levelMap.hasColl(eCx, eCenterCy + 1)) {
                                                    var tr0_rtIndex = eCenterCy - 1;
                                                    tr0_var44 = eCx >= 0 && eCx < levelMap.wid && tr0_rtIndex >= 0 && tr0_rtIndex < levelMap.hei && levelMap.collisions[eCx + (tr0_rtIndex) * levelMap.wid] & 512 != 0;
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
                                    var levelMap: level.LevelMap;
                                    if (tr0_rtOwner0._level == null) {
                                        levelMap = null;
                                    } else {
                                        levelMap = tr0_rtOwner0._level.map;
                                    }
                                    var tr0_var324: Int = cast(tr0_rtLimit0, Int);
                                    var cellIdx: Int = eCx + eCenterCy * levelMap.wid;
                                    if (cellIdx >= levelMap.fastSpots.length) {
                                        tr0_var45 = false;
                                    } else {
                                        var fastSpot: level.LevelTypes.SpotFlags = levelMap.fastSpots[cellIdx];
                                        if (fastSpot != null && (tr0_var324 > 31 ? fastSpot.high : fastSpot.low) & 1 << tr0_var324 != 0) { tr0_var45 = true; } else { tr0_var45 = false; }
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
                                var diff: Int = eCenterCy - bCenterCy;
                                var diff2: Int = eCx - bCx;
                                var absDiff: Int = (diff < 0 ? -diff : diff);
                                var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
                                var tr0_var350: Bool = absDiff > absDiff2;
                                if (tr0_var350) {
                                    tr0_var127 = bCenterCy;
                                    tr0_var29 = bCx;
                                    tr0_var30 = eCenterCy;
                                    tr0_var31 = eCx;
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
                                var tr0_var354: Int;
                                var diff4: Int = tr0_var31 - tr0_var29;
                                var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                                var absDiff4: Int = Math.floor(absDiff3);
                                var tr0_var360: Int = Math.floor(diff3 / 2.0);
                                var tr0_var49: Int = tr0_var29;
                                var tr0_var50: Int = (tr0_var29 < tr0_var31 ? 1 : -1);
                                var tr0_var361: Bool = true;
                                if (tr0_var350) {
                                    for (i in tr0_var127...(tr0_var30 + 1)) {
                                        var levelMap: level.LevelMap;
                                        if (tr0_rtOwner0._level == null) {
                                            levelMap = null;
                                        } else {
                                            levelMap = tr0_rtOwner0._level.map;
                                        }
                                        var tr0_var58: Bool;
                                        if (!(tr0_var49 >= 0 && tr0_var49 < levelMap.wid && i >= 0 && i < levelMap.hei) || (tr0_var49 >= 0 && tr0_var49 < levelMap.wid && i >= 0 && i < levelMap.hei ? levelMap.collisions[tr0_var49 + i * levelMap.wid] & 1 != 0 : true) && levelMap.collisions[tr0_var49 + i * levelMap.wid] & 4 == 0) {
                                            if (tr0_rtFlag0) {
                                                var levelMap: level.LevelMap;
                                                if (tr0_rtOwner0._level == null) {
                                                    levelMap = null;
                                                } else {
                                                    levelMap = tr0_rtOwner0._level.map;
                                                }
                                                if (tr0_var49 >= 0 && tr0_var49 < levelMap.wid && i >= 0 && i < levelMap.hei) {
                                                    if (levelMap.collisions[tr0_var49 + i * levelMap.wid] & 8 != 0) {
                                                        if (levelMap.hasColl(tr0_var49, i + 1)) {
                                                            var tr0_rtIndex = i - 1;
                                                            tr0_var58 = tr0_var49 >= 0 && tr0_var49 < levelMap.wid && tr0_rtIndex >= 0 && tr0_rtIndex < levelMap.hei && levelMap.collisions[tr0_var49 + (tr0_rtIndex) * levelMap.wid] & 512 != 0;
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
                                            var levelMap: level.LevelMap;
                                            if (tr0_rtOwner0._level == null) {
                                                levelMap = null;
                                            } else {
                                                levelMap = tr0_rtOwner0._level.map;
                                            }
                                            var tr0_var453: Int = cast(tr0_rtLimit0, Int);
                                            var cellIdx: Int = tr0_var49 + i * levelMap.wid;
                                            if (cellIdx >= levelMap.fastSpots.length) {
                                                tr0_var60 = false;
                                            } else {
                                                var fastSpot: level.LevelTypes.SpotFlags = levelMap.fastSpots[cellIdx];
                                                if (fastSpot != null && (tr0_var453 > 31 ? fastSpot.high : fastSpot.low) & 1 << tr0_var453 != 0) { tr0_var60 = true; } else { tr0_var60 = false; }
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
                                        var levelMap: level.LevelMap;
                                        if (tr0_rtOwner0._level == null) {
                                            levelMap = null;
                                        } else {
                                            levelMap = tr0_rtOwner0._level.map;
                                        }
                                        var tr0_var571: Bool;
                                        if (!(i >= 0 && i < levelMap.wid && tr0_var49 >= 0 && tr0_var49 < levelMap.hei) || (i >= 0 && i < levelMap.wid && tr0_var49 >= 0 && tr0_var49 < levelMap.hei ? levelMap.collisions[i + tr0_var49 * levelMap.wid] & 1 != 0 : true) && levelMap.collisions[i + tr0_var49 * levelMap.wid] & 4 == 0) {
                                            if (tr0_rtFlag0) {
                                                var levelMap: level.LevelMap;
                                                if (tr0_rtOwner0._level == null) {
                                                    levelMap = null;
                                                } else {
                                                    levelMap = tr0_rtOwner0._level.map;
                                                }
                                                if (i >= 0 && i < levelMap.wid && tr0_var49 >= 0 && tr0_var49 < levelMap.hei) {
                                                    if (levelMap.collisions[i + tr0_var49 * levelMap.wid] & 8 != 0) {
                                                        if (levelMap.hasColl(i, tr0_var49 + 1)) {
                                                            var tr0_rtIndex = tr0_var49 - 1;
                                                            tr0_var571 = i >= 0 && i < levelMap.wid && tr0_rtIndex >= 0 && tr0_rtIndex < levelMap.hei && levelMap.collisions[i + (tr0_rtIndex) * levelMap.wid] & 512 != 0;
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
                                            var levelMap: level.LevelMap;
                                            if (tr0_rtOwner0._level == null) {
                                                levelMap = null;
                                            } else {
                                                levelMap = tr0_rtOwner0._level.map;
                                            }
                                            var tr0_var575: Int = cast(tr0_rtLimit0, Int);
                                            var cellIdx: Int = i + tr0_var49 * levelMap.wid;
                                            if (cellIdx >= levelMap.fastSpots.length) {
                                                tr0_var581 = false;
                                            } else {
                                                var fastSpot: level.LevelTypes.SpotFlags = levelMap.fastSpots[cellIdx];
                                                if (fastSpot != null && (tr0_var575 > 31 ? fastSpot.high : fastSpot.low) & 1 << tr0_var575 != 0) { tr0_var581 = true; } else { tr0_var581 = false; }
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
                            var tr0_var598: Int = bCx;
                            var tr0_var599: Int = bCenterCy;
                            var tr0_var600: Int = eCx;
                            var tr0_var601: Int = eCenterCy;
                            var tr0_var61: ((Int, Int) -> Bool) = (tr0_rtFlag0 ? b.isPositionEmptyWithoutOneWay : b.isPositionEmpty);
                            if (!(tr0_var61(bCx, bCenterCy) && tr0_var61(eCx, eCenterCy))) {
                                tr0_var361_2 = false;
                            } else {
                                var diff: Int = eCenterCy - bCenterCy;
                                var diff2: Int = eCx - bCx;
                                var absDiff: Int = (diff < 0 ? -diff : diff);
                                var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
                                var tr0_var611: Bool = absDiff > absDiff2;
                                if (tr0_var611) {
                                    tr0_var598 = bCenterCy;
                                    tr0_var599 = bCx;
                                    tr0_var600 = eCenterCy;
                                    tr0_var601 = eCx;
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
                                var tr0_var615: Int;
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
                } else {
                    tr0_var361_2 = true;
                }
            } else {
                tr0_var361_2 = false;
            }
            if (tr0_var361_2) {
                var this3: tool.weap.IceShards = this;
                var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this3, null);
                a.setTag(2, e.affects[94].length > 0 || e.cd.has("inWater"));
                tool.atk.AttackUtils.hit(a, e);
                if (a.isSuccess()) {
                    e.cd.setS("iceGrenLock", 0.2, false);
                    var this4: tool.weap.IceShards = this;
                    var item4: tool.InventItem = this4.item;
                    if (item4._itemData == null) {
                        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                        kindId = item4.getKindId();
                        var byId2: haxe.ds.StringMap<Dynamic> = dataItem2.byId;
                        item4._itemData = byId2.get(kindId);
                    }
                    itemData = item4._itemData;
                    var propsDuration: Null<Float> = itemData.props.duration;
                    var this5: tool.weap.IceShards = this;
                    var item5: tool.InventItem = this5.item;
                    if (item5._itemData == null) {
                        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                        kindId = item5.getKindId();
                        var byId3: haxe.ds.StringMap<Dynamic> = dataItem3.byId;
                        item5._itemData = byId3.get(kindId);
                    }
                    e.setAffectS(133, cast(propsDuration, Float), item5._itemData.props.count, null);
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
                b.maxBounces = cast(Data.affix.byId.get("Bouncy").props.count, Int);
            }
            var fx3: Fx = this.owner._level.fx;
            fx3.shoot(super.get_shootX(), this.get_shootY(), Math.atan2(b.dy + b.bdy, b.dx + b.bdx), b.getTailColor());
        }
        FlashLight.create(this.owner._level, super.get_shootX(), this.get_shootY(), cast(c, Int), 48.0, 0.8, null, null);
        return false;
    }
}
