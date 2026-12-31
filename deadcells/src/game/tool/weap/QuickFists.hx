// This file has been completely decompiled.
package tool.weap;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Platform;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.AnimInstance;

class QuickFists extends tool.Cooldown.Weapon {
    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
    }

    public override function dynOnFxFrame(s: tool.Weapon.WeaponSkill, cinf: Rows.StrikeRow): Void {
        super.dynOnFxFrame(s, cinf);
        var p: HSprite = this.owner._level.fx.playWeaponAnim(this.owner, cinf, super.get_curSkill().getCastSpeed(), null, null, null);
        var cycle: Int = super.get_cycle();
        switch (cycle) {
            case 0:
                p.x += 16.0;
            case 1:
                p.x += 19.0;
        }
    }

    public override function dynOnAttackAnim(s: tool.Weapon.WeaponSkill, cinf: Rows.StrikeRow): Void {
        if (cinf.animId != null) {
            var cinfAnimId: String = cinf.animId;
            var a: AnimManager;
            if (cinfAnimId == null) {
                a = this.owner.spr.get_anim().play(cinf.animId, null, null);
            } else {
                a = switch (cinfAnimId) {
                    case "atkPunchA": this.owner.spr.get_anim().playCustomSequence(cinf.animId, 0, 7, null);
                    case "atkPunchB": this.owner.spr.get_anim().playCustomSequence(cinf.animId, 0, 5, null);
                    default: this.owner.spr.get_anim().play(cinf.animId, null, null);
                }
            }
            var stopOnLastFrame: AnimManager = a.stopOnLastFrame();
            if (!stopOnLastFrame.destroyed && stopOnLastFrame.stack.length > 0) {
                var stack: AnimInstance;
                stack = stopOnLastFrame.stack[stopOnLastFrame.stack.length - 1];
                stack.speed = (cinf.animSpd != null ? cast(cinf.animSpd, Float) : 1.0);
            }
        }
    }

    public override function onExecute(): Bool {
        super.onExecute();
        var e: tool.Team.TeamIterator;
        if (super.get_cycle() <= 1) {
            var cinf = super.get_curSkillInf();
            var cachedCurSkill: tool.Weapon.WeaponSkill = super.get_curSkill();
            this.owner.delayer.addS(null, () -> {
        var fx2: Fx = this.owner._level.fx;
        var owner2: en.Hero = this.owner;
        var castSpeed: Float = cachedCurSkill.getCastSpeed();
        var e: HSprite = fx2.playWeaponAnim(owner2, cinf, castSpeed, null, null, null);
        e.alpha = 0.5;
        var x: Float = e.x + ((10 + Std.random(4) * (Std.random(2) * 2 - 1)) : Float);
        e.x = x;
        var eY: Float = e.y;
        var rand: Int = 4 + Std.random(3);
        e.y = eY - rand;
        return;
    }, 0.03);
            this.owner.delayer.addS(null, () -> {
        var fx2: Fx = this.owner._level.fx;
        var owner2: en.Hero = this.owner;
        var castSpeed: Float = cachedCurSkill.getCastSpeed();
        var e: HSprite = fx2.playWeaponAnim(owner2, cinf, castSpeed, null, null, null);
        e.alpha = 0.25;
        var x: Float = e.x + ((5 + Std.random(4) * (Std.random(2) * 2 - 1)) : Float);
        e.x = x;
        var eY: Float = e.y;
        var rand: Int = 4 + Std.random(3);
        e.y = eY + rand;
        return;
    }, 0.06);
        }
        this.owner._level.viewport.bumpDir(this.owner.dir, 0.3);
        if (super.get_curSkillInf().props.bump != null) {
            var owner3: en.Hero = this.owner;
            var value: Float = this.owner.dir * cast(super.get_curSkillInf().props.bump, Float) * (super.isLastCycle() ? 0.8 : 1.0);
            if (owner3.life > 0 && !owner3.destroyed) {
                var n2: Int;
                n2 = (value > 0.0 ? 1 : -1);
                var value2: Float;
                value2 = 0.5 + (owner3.dx + owner3.bdx + (value < 0.0 ? -value : value)) * 5.0;
                var absDiff: Float;
                if (owner3.get_pf() == null) {
                    absDiff = 0.0;
                } else {
                    var ownerCellX: Float;
                    ownerCellX = owner3.cx + owner3.xr;
                    var left: Int;
                    if (n2 == -1) {
                        left = owner3.get_pf().left;
                    } else {
                        var pf: Platform;
                        pf = owner3.get_pf();
                        left = pf.left + pf.wid - 1 + 1;
                    }
                    var diff: Float;
                    diff = ownerCellX - left;
                    absDiff = (diff < 0.0 ? -diff : diff);
                }
                if (value2 < absDiff) {
                    (cast owner3 : Entity).bump(value, 0.0, true);
                }
            }
        }
        var anyHit: Bool = false;
        var e: tool.Team.TeamIterator;
        var owner4: en.Hero = this.owner;
        if (owner4._team == null) {
            e = null;
        } else {
            var team: tool.Team = owner4._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            var e2: Entity;
            e2 = e.next();
            if (super.canHit(e2, null)) {
                this.hitFromWeapon(e2);
                anyHit = true;
            }
        }
        return anyHit;
    }

    public override function hitFromWeapon(e: Entity, _cycle: Int = -1): Void {
        super.hitFromWeapon(e, _cycle);
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        atk.setTag(2, super.get_curSkillInf().canCrit && e.getLifeRatio() <= cast(this.itemInf.props.prct, Float));
        tool.atk.AttackUtils.hit(atk, e);
        if (this.item.hasAffix("OmaeWaMou") && atk.isSuccess() && e.life <= 0) {
            this.explode(e);
        }
        if (atk.isSuccess() && super.isLastCycle() && super.get_curSkillInf().props.bump != null) {
            e.bump(this.owner.dir * cast(super.get_curSkillInf().props.bump, Float), 0.0, null);
        }
    }

    public function explode(e: Entity): Void {
        var affInf: Rows.AffixRow = Data.affix.byId.get("OmaeWaMou");
        var range: Null<Float> = affInf.props.radius;
        this.owner._level.fx.minorDeflagration((e.cx + e.xr) * 24.0, (e.cy + e.yr) * 24.0 - e.hei * 0.5, cast(range, Float) * 24.0, 16777215, 0.5);
        this.owner._level.viewport.shakeS(0.6, 0.6, 0.2);
        this.owner._level.fx.dispShockWave((e.cx + e.xr) * 24.0, (e.cy + e.yr) * 24.0 - e.hei * 0.5, 1.0, null, null);
        var entitiesToHit: Array<Entity> = ([] : Array<Entity>);
        var typeof: Type.ValueType;
        var rtLimit2: Float;
        var canHitEntity: ((Entity) -> Bool) = (e) -> {
        var dist: Float;
        var distSq: Float;
        var hasColl: Bool;
        var levelMap: LevelMap;
        var sightCheck: Bool;
        var levelMap2: LevelMap;
        var levelMap3: LevelMap;
        var flag: Bool;
        var levelMap4: LevelMap;
        var typeof: Bool;
        var n: Int;
        var levelMap5: LevelMap;
        var levelMap6: LevelMap;
        var flag2: Bool;
        var levelMap7: LevelMap;
        var flag3: Bool;
        var n3: Int;
        var flag4: Bool;
        var levelMap8: LevelMap;
        var flag5: Bool;
        var levelMap9: LevelMap;
        var flag6: Bool;
        var levelMap10: LevelMap;
        var flag7: Bool;
        var n5: Int;
        var levelMap11: LevelMap;
        var flag8: Bool;
        var levelMap12: LevelMap;
        var flag9: Bool;
        var levelMap13: LevelMap;
        var flag10: Bool;
        var n7: Int;
        var owner2: en.Hero = this.owner;
        if (e == null) {
            dist = 99999.0;
        } else {
            if (e == null) {
                distSq = 99999.0;
            } else {
                var dx: Float = owner2.cx + owner2.xr - (e.cx + e.xr);
                var ownerCenterY: Float = owner2.cy + owner2.yr - 0.020833333333333332 * owner2.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                distSq = dx * dx + ownerCenterY * ownerCenterY;
            }
            dist = Math.sqrt(distSq);
        }
        var closeEnough: Bool = dist <= cast(range, Float);
        var canHit: Bool = e.canBeHitBy(this.owner);
        var owner3: en.Hero = this.owner;
        var rtLimit:Null<Int> = null;
        var rtOwner:Entity = owner3;
        if (Std.is(e, en.inter.Door) || Std.is(e, en.active.EtheralDoorSocle)) {
            if (owner3._level == null) {
                levelMap = null;
            } else {
                levelMap = owner3._level.map;
            }
            var this_Cx: Int = e.cx;
            var this_Cy: Int = e.cy;
            hasColl = levelMap.hasColl(this_Cx, this_Cy);
        } else {
            hasColl = false;
        }
        if (hasColl) {
            sightCheck = owner3.sightCheckCase(e.cx - 1, e.cy, (null : Null<Int>)) || owner3.sightCheckCase(e.cx + 1, e.cy, (null : Null<Int>));
        } else {
            var ownerCx: Int = Std.int((owner3.cx + owner3.xr) * 24.0 / 24.0);
            var ownerCenterCy: Int = Std.int(((owner3.cy + owner3.yr) * 24.0 - owner3.hei * 0.5) / 24.0);
            var eCx: Int = Std.int((e.cx + e.xr) * 24.0 / 24.0);
            var eCenterCy: Int = Std.int(((e.cy + e.yr) * 24.0 - e.hei * 0.5) / 24.0);
            if (rtLimit != null) {
                var n12: Int = ownerCx;
                var n13: Int = ownerCenterCy;
                var n2: Int = eCx;
                var n4: Int = eCenterCy;
                if (owner3._level == null) {
                    levelMap2 = null;
                } else {
                    levelMap2 = owner3._level.map;
                }
                if (!(ownerCx >= 0 && ownerCx < levelMap2.wid && ownerCenterCy >= 0 && ownerCenterCy < levelMap2.hei) || levelMap2.hasColl(ownerCx, ownerCenterCy) && levelMap2.collisions[ownerCx + ownerCenterCy * levelMap2.wid] & 4 == 0) {
                    if (owner3._level == null) {
                        levelMap3 = null;
                    } else {
                        levelMap3 = owner3._level.map;
                    }
                    if (ownerCx >= 0 && ownerCx < levelMap3.wid && ownerCenterCy >= 0 && ownerCenterCy < levelMap3.hei) {
                        if (levelMap3.collisions[ownerCx + ownerCenterCy * levelMap3.wid] & 8 != 0) {
                            if (levelMap3.hasColl(ownerCx, ownerCenterCy + 1)) {
                                var rtIndex = ownerCenterCy - 1;
                                flag = ownerCx >= 0 && ownerCx < levelMap3.wid && rtIndex >= 0 && rtIndex < levelMap3.hei && levelMap3.collisions[ownerCx + (rtIndex) * levelMap3.wid] & 512 != 0;
                            } else {
                                flag = true;
                            }
                        } else {
                            flag = false;
                        }
                    } else {
                        flag = false;
                    }
                } else {
                    flag = true;
                }
                if (!flag) {
                    if (owner3._level == null) {
                        levelMap4 = null;
                    } else {
                        levelMap4 = owner3._level.map;
                    }
                    var rtLimit2: Int = cast(rtLimit, Int);
                    var cellIdx: Int = ownerCx + ownerCenterCy * levelMap4.wid;
                    if (cellIdx >= levelMap4.fastSpots.length) {
                        typeof = false;
                    } else {
                        var fastSpot: SpotFlags = levelMap4.fastSpots[cellIdx];
                        if (fastSpot != null && (rtLimit2 > 31 ? fastSpot.high : fastSpot.low) & 1 << rtLimit2 != 0) { typeof = true; } else { typeof = false; }
                    }
                } else {
                    typeof = true;
                }
                if (typeof) {
                    if (owner3._level == null) {
                        levelMap5 = null;
                    } else {
                        levelMap5 = owner3._level.map;
                    }
                    if (!(eCx >= 0 && eCx < levelMap5.wid && eCenterCy >= 0 && eCenterCy < levelMap5.hei) || levelMap5.hasColl(eCx, eCenterCy) && levelMap5.collisions[eCx + eCenterCy * levelMap5.wid] & 4 == 0) {
                        if (owner3._level == null) {
                            levelMap6 = null;
                        } else {
                            levelMap6 = owner3._level.map;
                        }
                        if (eCx >= 0 && eCx < levelMap6.wid && eCenterCy >= 0 && eCenterCy < levelMap6.hei) {
                            if (levelMap6.collisions[eCx + eCenterCy * levelMap6.wid] & 8 != 0) {
                                if (levelMap6.hasColl(eCx, eCenterCy + 1)) {
                                    var rtIndex = eCenterCy - 1;
                                    flag2 = eCx >= 0 && eCx < levelMap6.wid && rtIndex >= 0 && rtIndex < levelMap6.hei && levelMap6.collisions[eCx + (rtIndex) * levelMap6.wid] & 512 != 0;
                                } else {
                                    flag2 = true;
                                }
                            } else {
                                flag2 = false;
                            }
                        } else {
                            flag2 = false;
                        }
                    } else {
                        flag2 = true;
                    }
                    if (!flag2) {
                        if (owner3._level == null) {
                            levelMap7 = null;
                        } else {
                            levelMap7 = owner3._level.map;
                        }
                        var rtLimit3: Int = cast(rtLimit, Int);
                        var cellIdx: Int = eCx + eCenterCy * levelMap7.wid;
                        if (cellIdx >= levelMap7.fastSpots.length) {
                            flag3 = false;
                        } else {
                            var fastSpot2: SpotFlags = levelMap7.fastSpots[cellIdx];
                            if (fastSpot2 != null && (rtLimit3 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << rtLimit3 != 0) { flag3 = true; } else { flag3 = false; }
                        }
                    } else {
                        flag3 = true;
                    }
                    flag4 = !flag3;
                } else {
                    flag4 = true;
                }
                if (flag4) {
                    sightCheck = false;
                } else {
                    var diff: Int = eCenterCy - ownerCenterCy;
                    var diff2: Int = eCx - ownerCx;
                    var absDiff: Int = (diff < 0 ? -diff : diff);
                    var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
                    var flag11: Bool = absDiff > absDiff2;
                    if (flag11) {
                        n12 = ownerCenterCy;
                        n13 = ownerCx;
                        n2 = eCenterCy;
                        n4 = eCx;
                    }
                    if (n2 < n12) {
                        var n20: Int = n12;
                        n12 = n2;
                        n2 = n20;
                        var n21: Int = n13;
                        n13 = n4;
                        n4 = n21;
                    }
                    var diff3: Int = n2 - n12;
                    var diff4: Int = n4 - n13;
                    var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                    var absDiff4: Int = Math.floor(absDiff3);
                    var n26: Int = Math.floor(diff3 / 2.0);
                    var n6: Int = n13;
                    var n27: Int = (n13 < n4 ? 1 : -1);
                    var sightCheck2: Bool = true;
                    if (flag11) {
                        for (i in n12...n2 + 1) {
                            if (rtOwner._level == null) {
                                levelMap8 = null;
                            } else {
                                levelMap8 = rtOwner._level.map;
                            }
                            if (!(n6 >= 0 && n6 < levelMap8.wid && i >= 0 && i < levelMap8.hei) || (n6 >= 0 && n6 < levelMap8.wid && i >= 0 && i < levelMap8.hei ? levelMap8.collisions[n6 + i * levelMap8.wid] & 1 != 0 : true) && levelMap8.collisions[n6 + i * levelMap8.wid] & 4 == 0) {
                                if (rtOwner._level == null) {
                                    levelMap9 = null;
                                } else {
                                    levelMap9 = rtOwner._level.map;
                                }
                                if (n6 >= 0 && n6 < levelMap9.wid && i >= 0 && i < levelMap9.hei) {
                                    if (levelMap9.collisions[n6 + i * levelMap9.wid] & 8 != 0) {
                                        if (levelMap9.hasColl(n6, i + 1)) {
                                            var rtIndex = i - 1;
                                            flag6 = n6 >= 0 && n6 < levelMap9.wid && rtIndex >= 0 && rtIndex < levelMap9.hei && levelMap9.collisions[n6 + (rtIndex) * levelMap9.wid] & 512 != 0;
                                        } else {
                                            flag6 = true;
                                        }
                                    } else {
                                        flag6 = false;
                                    }
                                } else {
                                    flag6 = false;
                                }
                            } else {
                                flag6 = true;
                            }
                            if (!flag6) {
                                if (rtOwner._level == null) {
                                    levelMap10 = null;
                                } else {
                                    levelMap10 = rtOwner._level.map;
                                }
                                var rtLimit4: Int = cast(rtLimit, Int);
                                var wid4: Int = levelMap10.wid;
                                var cellIdx: Int = n6 + i * levelMap10.wid;
                                if (cellIdx >= levelMap10.fastSpots.length) {
                                    flag7 = false;
                                } else {
                                    var fastSpot3: SpotFlags = levelMap10.fastSpots[cellIdx];
                                    if (fastSpot3 != null && (rtLimit4 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << rtLimit4 != 0) { flag7 = true; } else { flag7 = false; }
                                }
                            } else {
                                flag7 = true;
                            }
                            if (!flag7) {
                                sightCheck2 = false;
                                break;
                            }
                            var diff: Int = n26 - absDiff4;
                            n26 = diff;
                            if (diff < 0) {
                                n6 += n27;
                                n26 += diff3;
                            }
                        }
                    } else {
                        for (i2 in n12...n2 + 1) {
                            if (rtOwner._level == null) {
                                levelMap11 = null;
                            } else {
                                levelMap11 = rtOwner._level.map;
                            }
                            if (!(i2 >= 0 && i2 < levelMap11.wid && n6 >= 0 && n6 < levelMap11.hei) || (i2 >= 0 && i2 < levelMap11.wid && n6 >= 0 && n6 < levelMap11.hei ? levelMap11.collisions[i2 + n6 * levelMap11.wid] & 1 != 0 : true) && levelMap11.collisions[i2 + n6 * levelMap11.wid] & 4 == 0) {
                                if (rtOwner._level == null) {
                                    levelMap12 = null;
                                } else {
                                    levelMap12 = rtOwner._level.map;
                                }
                                if (i2 >= 0 && i2 < levelMap12.wid && n6 >= 0 && n6 < levelMap12.hei) {
                                    if (levelMap12.collisions[i2 + n6 * levelMap12.wid] & 8 != 0) {
                                        if (levelMap12.hasColl(i2, n6 + 1)) {
                                            var rtIndex = n6 - 1;
                                            flag9 = i2 >= 0 && i2 < levelMap12.wid && rtIndex >= 0 && rtIndex < levelMap12.hei && levelMap12.collisions[i2 + (rtIndex) * levelMap12.wid] & 512 != 0;
                                        } else {
                                            flag9 = true;
                                        }
                                    } else {
                                        flag9 = false;
                                    }
                                } else {
                                    flag9 = false;
                                }
                            } else {
                                flag9 = true;
                            }
                            if (!flag9) {
                                if (rtOwner._level == null) {
                                    levelMap13 = null;
                                } else {
                                    levelMap13 = rtOwner._level.map;
                                }
                                var rtLimit5: Int = cast(rtLimit, Int);
                                var wid7: Int = levelMap13.wid;
                                var cellIdx: Int = i2 + n6 * levelMap13.wid;
                                if (cellIdx >= levelMap13.fastSpots.length) {
                                    flag10 = false;
                                } else {
                                    var fastSpot4: SpotFlags = levelMap13.fastSpots[cellIdx];
                                    if (fastSpot4 != null && (rtLimit5 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << rtLimit5 != 0) { flag10 = true; } else { flag10 = false; }
                                }
                            } else {
                                flag10 = true;
                            }
                            if (!flag10) {
                                sightCheck2 = false;
                                break;
                            }
                            var diff: Int = n26 - absDiff4;
                            n26 = diff;
                            if (diff < 0) {
                                n6 += n27;
                                n26 += diff3;
                            }
                        }
                    }
                    sightCheck = sightCheck2;
                }
            } else {
                var n32: Int = ownerCx;
                var n33: Int = ownerCenterCy;
                var n34: Int = eCx;
                var n35: Int = eCenterCy;
                var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool) = owner3.isPositionEmptyWithoutOneWay;
                if (!(isPositionEmptyWithoutOneWay(ownerCx, ownerCenterCy) && isPositionEmptyWithoutOneWay(eCx, eCenterCy))) {
                    sightCheck = false;
                } else {
                    var diff: Int = eCenterCy - ownerCenterCy;
                    var diff2: Int = eCx - ownerCx;
                    var absDiff: Int = (diff < 0 ? -diff : diff);
                    var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
                    var flag13: Bool = absDiff > absDiff2;
                    if (flag13) {
                        n32 = ownerCenterCy;
                        n33 = ownerCx;
                        n34 = eCenterCy;
                        n35 = eCx;
                    }
                    if (n34 < n32) {
                        var n40: Int = n32;
                        n32 = n34;
                        n34 = n40;
                        var n41: Int = n33;
                        n33 = n35;
                        n35 = n41;
                    }
                    var diff3: Int = n34 - n32;
                    var diff4: Int = n35 - n33;
                    var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                    var absDiff4: Int = Math.floor(absDiff3);
                    var n46: Int = Math.floor(diff3 / 2.0);
                    var n47: Int = n33;
                    var n48: Int = (n33 < n35 ? 1 : -1);
                    var sightCheck2: Bool = true;
                    if (flag13) {
                        for (i3 in n32...n34 + 1) {
                            if (!isPositionEmptyWithoutOneWay(n47, i3)) {
                                sightCheck2 = false;
                                break;
                            }
                            var diff: Int = n46 - absDiff4;
                            n46 = diff;
                            if (diff < 0) {
                                n47 += n48;
                                n46 += diff3;
                            }
                        }
                    } else {
                        for (i4 in n32...n34 + 1) {
                            if (!isPositionEmptyWithoutOneWay(i4, n47)) {
                                sightCheck2 = false;
                                break;
                            }
                            var diff: Int = n46 - absDiff4;
                            n46 = diff;
                            if (diff < 0) {
                                n47 += n48;
                                n46 += diff3;
                            }
                        }
                    }
                    sightCheck = sightCheck2;
                }
            }
        }
        return (closeEnough && canHit ? sightCheck : false);
    };
        var owner4: en.Hero = this.owner;
        var opponent: tool.Team.TeamIterator;
        if (owner4._team == null) {
            opponent = null;
        } else {
            var team: tool.Team = owner4._team;
            opponent = team.opponentsIterator.reset(team);
        }
        while (opponent.hasNext()) {
            var opponent: Entity = opponent.next();
            if (canHitEntity(opponent)) {
                entitiesToHit.push(opponent);
            }
        }
        var n13: Null<Int> = 5;
        var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = this.owner._level.map.infos.flagsProps;
        var hasFlag: Bool;
        if (null != null) {
            hasFlag = infosFlagsProps.genFlags & 1 << cast(null, Int) != 0;
        } else {
            if (null != null) {
                hasFlag = infosFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
            } else {
                if (n13 != null) {
                    hasFlag = infosFlagsProps.gameplayFlags & 1 << cast(n13, Int) != 0;
                } else {
                    if (null != null) {
                        hasFlag = infosFlagsProps.metaFlags & 1 << cast(null, Int) != 0;
                    } else {
                        hasFlag = null == null || infosFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                    }
                }
            }
        }
        if (hasFlag) {
            for (entity in this.owner._level.listCurrentQuadElements) {
                if (canHitEntity(entity)) {
                    entitiesToHit.push(entity);
                }
            }
        }
        for (target in entitiesToHit) {
            var propsPower: Dynamic = affInf.props.power;
            var rand: libs.Rand;
            rand = null;
            var flag16: Bool;
            flag16 = false;
            var dmg: Float;
            if (propsPower == null) {
                dmg = 0.0;
            } else {
                typeof = Type.typeof(propsPower);
                switch (typeof) {
                    case TInt, TFloat:
                        dmg = cast(propsPower, Float);
                    case TBool:
                        dmg = (cast(propsPower, Bool) == true ? 1.0 : 0.0);
                    case TClass(flag2):
                        if (flag2 != hl.types.ArrayBase) {
                            if (flag2 != String) {
                                dmg = 0.0;
                            } else {
                                var propsPower2: String = (propsPower == null ? null : Std.string(propsPower));
                                dmg = cast(Std.parseInt("0x" + propsPower2.substr(1, 999)), Int);
                            }
                        } else {
                            var propsPower3: Array<Float> = propsPower;
                            if (propsPower3.length == 1) {
                                if (flag16 || Cdb.NO_RANDOM) {
                                    dmg = propsPower3[0];
                                } else {
                                    var propsPower4: Float = propsPower3[0];
                                    var value5: Float;
                                    if (rand == null) {
                                        value5 = 0.9 + Math.random() * 0.20000000000000007;
                                    } else {
                                        value5 = 0.9 + rand.rand() * 0.20000000000000007;
                                    }
                                    var value6: Float = propsPower4 * value5;
                                    var dmg2: Float = (Type.typeof(propsPower3[0]) == Type.ValueType.TInt ? Std.int((value6 > 0.0 ? value6 + 0.5 : (value6 < 0.0 ? value6 - 0.5 : 0.0))) : value6);
                                    dmg = dmg2;
                                }
                            } else {
                                if (flag16) {
                                    dmg = (propsPower3[0] + propsPower3[1]) * 0.5;
                                } else {
                                    if (rand == null) {
                                        var propsPower5: Float = propsPower3[0];
                                        var propsPower6: Float;
                                        propsPower6 = propsPower3[1];
                                        dmg = propsPower5 + Math.random() * (propsPower6 - propsPower5);
                                    } else {
                                        var propsPower7: Float = propsPower3[0];
                                        rtLimit2 = (rand.seed * 16807.0) % 2147483647.0;
                                        rand.seed = rtLimit2;
                                        dmg = propsPower7 + ((Std.int(rtLimit2) & 1073741823) : Int) % 10007 / 10007.0 * (propsPower3[1] - propsPower7);
                                    }
                                }
                            }
                        }
                    default:
                        dmg = 0.0;
                }
            }
            var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroItem(this.owner, this.item, dmg);
            atk.addTag(14);
            atk.addTag(2);
            tool.atk.AttackUtils.hit(atk, target);
        }
    }
}
