// This file has been completely decompiled.
package tool.weap;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.heaps.slib.AnimManager;

class KingScepter extends tool.Cooldown.Weapon {
    public var dashingF: Float;
    public var spinning: Bool;
    public var isFirstSpin: Bool;
    public var spinCount: Int;

    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
        this.reset();
        if (this.owner != null && this.owner.spr != null && this.owner.spr.get_anim() != null) {
            this.owner.spr.get_anim().registerStateAnim("AtkKingScepterSpin", 17, null, () -> this.spinning);
        }
        this.owner.heroSignals.dodgeSignal.add(this.onDodge, null, null, null);
        this.owner.heroSignals.touchSignal.add(this.onOwnerTouch, null, null, null);
        this.owner.heroSignals.touchGroundSignal.add(this.onOwnerTouchGround, null, null, null);
    }

    public override function hitFromWeapon(e: Entity, _cycle: Int = -1): Void {
        super.hitFromWeapon(e, _cycle);
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        tool.atk.AttackUtils.hit(a, e);
    }

    public function onDodge(): Void {
        this.cancelAll();
    }

    public function cancelAll(): Void {
        if (this.spinning) {
            this.stopSpin();
        }
        this.reset();
    }

    public override function onExecute(): Bool {
        super.onExecute();
        this.reset();
        this.owner.dy = 0.0;
        this.owner.bdy = 0.0;
        var play: AnimManager = this.owner.spr.get_anim().play("AtkKingScepterLoad", null, null);
        play.play("AtkKingScepterImpact", 1, true);
        play.onEnd(function() { this.owner.spr.get_anim().play("AtkKingScepterLoop", null, null).loop(null); });
        this.owner.bump(this.owner.dir * (cast(super.get_curSkillInf().props.bump, Float) * 0.6), 0.0, null);
        var ownerCd: tool.Cooldown = this.owner.cd;
        ownerCd.setF("contactHit", 0.5 * this.owner.cd.baseFps, false);
        this.owner.ignoreGround = null;
        this.owner.unlockControls();
        this.owner.lockControlsS(0.3);
        tool.OnionSkin.fromEntity(this.owner, null, 16777011, 1.0, 1.0, false);
        this.dashingF = (this.owner.moveBlocked() ? 0.0 : 10.5);
        this.owner._level.fx.dash(this.owner, this.owner.dir, 5202096);
        return false;
    }

    public function reset(): Void {
        this.dashingF = 0.0;
        this.spinning = false;
        this.skills[0].active = true;
        this.isFirstSpin = true;
        this.spinCount = 0;
    }

    public function push(e: Entity): Void {
        e.setAffectS(17, 3.0);
        e.cancelVelocities();
        var ownerDir: Int = this.owner.dir;
        var propsBump: Float = cast(super.get_curSkillInf().props.bump, Float);
        e.bump(ownerDir * propsBump * 0.1, 0.0, null);
    }

    public function jumpAndStartSpin(e: Entity): Void {
        var ownerCd: tool.Cooldown = this.owner.cd;
        ownerCd.setF("contactHit", 0.5 * this.owner.cd.baseFps, false);
        this.reset();
        this.owner.mainSkillsManager.cancelMainSkills(tool.mainSkills.Dodge);
        this.owner.mainSkillsManager.cancelMainSkills(tool.mainSkills.DiveAttack);
        this.skills[0].active = false;
        this.spinning = true;
        this.spinCount = Std.int(cast(this.itemInf.props.effectCharge, Float));
        this.owner.spr.get_anim().play("AtkKingScepterSpin", null, null).loop(null);
        this.owner.setAffectS(13, 10.0);
        var ownerCd2: tool.Cooldown = this.owner.cd;
        ownerCd2.setF("noVolte", 10.0 * this.owner.cd.baseFps, false);
        this.onOwnerTouch(e);
    }

    public function stopSpin(): Void {
        this.owner.spr.get_anim().stopWithStateAnims();
        this.reset();
        this.owner.removeAllAffects(13);
        var ownerCd: tool.Cooldown = this.owner.cd;
        ownerCd.unset("noVolte");
    }

    public function onOwnerTouchGround(): Void {
        if (this.spinning) {
            this.stopSpin();
        }
    }

    public function onOwnerTouch(e: Entity): Void {
        var flag: Bool;
        if (Std.is(e, en.Mob) && this.owner.isOpponent(e) && e._targetable && e.canBeHitBy(this.owner) && this.spinning && this.spinCount > 0) {
            var ownerCd: tool.Cooldown = this.owner.cd;
            var n: Int = 1308622848 | (e.__uid & 2097151);
            var frames: Float = 0.2 * this.owner.cd.baseFps;
            var flag2: Bool;
            if (ownerCd.fastCheck.exists(n)) {
                flag2 = true;
            } else {
                ownerCd._setF(n, frames, false);
                flag2 = false;
            }
            flag = !flag2;
        } else {
            flag = false;
        }
        if (flag) {
            super.playHitSfx(null, null);
            this.spinCount--;
            this.owner.dy = 0.0;
            this.owner.bdy = 0.0;
            this.owner.dx *= 0.2;
            tool.OnionSkin.fromEntity(this.owner, null, 16777011, 1.0, 1.0, false);
            this.owner.bump(0.0, cast(this.itemInf.props.bump, Float), null);
            var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
            if (this.isFirstSpin == false) {
                a.addTag(7);
            }
            a.setTag(2, this.isFirstSpin == false);
            tool.atk.AttackUtils.hit(a, e);
            this.isFirstSpin = false;
            if (this.spinCount <= 0) {
                this.stopSpin();
            }
        }
    }

    public function checkHit(e: Entity): Void {
        var flag: Bool;
        var distSq: Float;
        var levelMap: LevelMap;
        var flag2: Bool;
        var levelMap2: LevelMap;
        var levelMap3: LevelMap;
        var levelMap4: LevelMap;
        var fastSpot: SpotFlags;
        var n: Int;
        var levelMap5: LevelMap;
        var levelMap6: LevelMap;
        var levelMap7: LevelMap;
        var fastSpot2: SpotFlags;
        var n2: Int;
        var n3: Int;
        var n4: Int;
        var levelMap8: LevelMap;
        var wid2: Int;
        var flag4: Bool;
        var wid3: Int;
        var levelMap9: LevelMap;
        var levelMap10: LevelMap;
        var wid4: Int;
        var fastSpot3: SpotFlags;
        var n5: Int;
        var n6: Int;
        var levelMap11: LevelMap;
        var wid5: Int;
        var flag6: Bool;
        var wid6: Int;
        var levelMap12: LevelMap;
        var levelMap13: LevelMap;
        var wid7: Int;
        var fastSpot4: SpotFlags;
        var n9: Int;
        var n10: Int;
        var n11: Int;
        var n12: Int;
        var a: tool.atk.AttackData;
        if (e.canBeHitBy(this.owner)) {
            var owner2: en.Hero = this.owner;
            if (e == null) {
                flag = false;
            } else {
                if (e == null) {
                    distSq = 99999.0;
                } else {
                    var ownerX: Float = (owner2.cx + owner2.xr) * 24.0;
                    var ownerCenterY: Float = (owner2.cy + owner2.yr) * 24.0 - owner2.hei * 0.5;
                    var eX: Float = (e.cx + e.xr) * 24.0;
                    var eCenterY: Float = (e.cy + e.yr) * 24.0 - e.hei * 0.5;
                    distSq = (ownerX - eX) * (ownerX - eX) + (ownerCenterY - eCenterY) * (ownerCenterY - eCenterY);
                }
                flag = distSq <= (owner2.radius + e.radius) * (owner2.radius + e.radius);
            }
        } else {
            flag = false;
        }
        if (flag) {
            var owner3: en.Hero = this.owner;
            var rtFlag:Bool = false;
            var rtLimit:Null<Int> = null;
            var rtOwner:Entity = owner3;
            var hasColl: Bool;
            if (Std.is(e, en.inter.Door) || Std.is(e, en.active.EtheralDoorSocle)) {
                if (owner3._level == null) {
                    levelMap = null;
                } else {
                    levelMap = owner3._level.map;
                }
                var eCx: Int = e.cx;
                var eCy: Int = e.cy;
                hasColl = levelMap.hasColl(eCx, eCy);
            } else {
                hasColl = false;
            }
            if (hasColl) {
                flag2 = (cast owner3 : Entity).sightCheckCase(e.cx - 1, e.cy, (null : Null<Int>)) || (cast owner3 : Entity).sightCheckCase(e.cx + 1, e.cy, (null : Null<Int>));
            } else {
                var ownerCx: Int = Std.int((owner3.cx + owner3.xr) * 24.0 / 24.0);
                var ownerCenterCy: Int = Std.int(((owner3.cy + owner3.yr) * 24.0 - owner3.hei * 0.5) / 24.0);
                var eCx: Int = Std.int((e.cx + e.xr) * 24.0 / 24.0);
                var eCenterCy: Int = Std.int(((e.cy + e.yr) * 24.0 - e.hei * 0.5) / 24.0);
                if (rtLimit != null) {
                    var n17: Int = ownerCx;
                    var n18: Int = ownerCenterCy;
                    var n19: Int = eCx;
                    var n20: Int = eCenterCy;
                    if (owner3._level == null) {
                        levelMap2 = null;
                    } else {
                        levelMap2 = owner3._level.map;
                    }
                    var flag3: Bool;
                    if (!(ownerCx >= 0 && ownerCx < levelMap2.wid && ownerCenterCy >= 0 && ownerCenterCy < levelMap2.hei) || levelMap2.hasColl(ownerCx, ownerCenterCy) && levelMap2.collisions[ownerCx + ownerCenterCy * levelMap2.wid] & 4 == 0) {
                        if (rtFlag) {
                            if (owner3._level == null) {
                                levelMap3 = null;
                            } else {
                                levelMap3 = owner3._level.map;
                            }
                            if (ownerCx >= 0 && ownerCx < levelMap3.wid && ownerCenterCy >= 0 && ownerCenterCy < levelMap3.hei) {
                                if (levelMap3.collisions[ownerCx + ownerCenterCy * levelMap3.wid] & 8 != 0) {
                                    if (levelMap3.hasColl(ownerCx, ownerCenterCy + 1)) {
                                        var rtIndex = ownerCenterCy - 1;
                                        flag3 = ownerCx >= 0 && ownerCx < levelMap3.wid && rtIndex >= 0 && rtIndex < levelMap3.hei && levelMap3.collisions[ownerCx + (rtIndex) * levelMap3.wid] & 512 != 0;
                                    } else {
                                        flag3 = true;
                                    }
                                } else {
                                    flag3 = false;
                                }
                            } else {
                                flag3 = false;
                            }
                        } else {
                            flag3 = false;
                        }
                    } else {
                        flag3 = true;
                    }
                    var flag5: Bool;
                    if (!flag3) {
                        if (owner3._level == null) {
                            levelMap4 = null;
                        } else {
                            levelMap4 = owner3._level.map;
                        }
                        var rtLimit2: Int = cast(rtLimit, Int);
                        var cellIdx: Int = ownerCx + ownerCenterCy * levelMap4.wid;
                        if (cellIdx >= levelMap4.fastSpots.length) {
                            flag5 = false;
                        } else {
                            fastSpot = levelMap4.fastSpots[cellIdx];
                            if (fastSpot != null && (rtLimit2 > 31 ? fastSpot.high : fastSpot.low) & 1 << rtLimit2 != 0) { flag5 = true; } else { flag5 = false; }
                        }
                    } else {
                        flag5 = true;
                    }
                    var flag8: Bool;
                    if (flag5) {
                        if (owner3._level == null) {
                            levelMap5 = null;
                        } else {
                            levelMap5 = owner3._level.map;
                        }
                        var flag9: Bool;
                        if (!(eCx >= 0 && eCx < levelMap5.wid && eCenterCy >= 0 && eCenterCy < levelMap5.hei) || levelMap5.hasColl(eCx, eCenterCy) && levelMap5.collisions[eCx + eCenterCy * levelMap5.wid] & 4 == 0) {
                            if (rtFlag) {
                                if (owner3._level == null) {
                                    levelMap6 = null;
                                } else {
                                    levelMap6 = owner3._level.map;
                                }
                                if (eCx >= 0 && eCx < levelMap6.wid && eCenterCy >= 0 && eCenterCy < levelMap6.hei) {
                                    if (levelMap6.collisions[eCx + eCenterCy * levelMap6.wid] & 8 != 0) {
                                        if (levelMap6.hasColl(eCx, eCenterCy + 1)) {
                                            var rtIndex = eCenterCy - 1;
                                            flag9 = eCx >= 0 && eCx < levelMap6.wid && rtIndex >= 0 && rtIndex < levelMap6.hei && levelMap6.collisions[eCx + (rtIndex) * levelMap6.wid] & 512 != 0;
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
                                flag9 = false;
                            }
                        } else {
                            flag9 = true;
                        }
                        var flag10: Bool;
                        if (!flag9) {
                            if (owner3._level == null) {
                                levelMap7 = null;
                            } else {
                                levelMap7 = owner3._level.map;
                            }
                            var rtLimit3: Int = cast(rtLimit, Int);
                            var cellIdx: Int = eCx + eCenterCy * levelMap7.wid;
                            if (cellIdx >= levelMap7.fastSpots.length) {
                                flag10 = false;
                            } else {
                                fastSpot2 = levelMap7.fastSpots[cellIdx];
                                if (fastSpot2 != null && (rtLimit3 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << rtLimit3 != 0) { flag10 = true; } else { flag10 = false; }
                            }
                        } else {
                            flag10 = true;
                        }
                        flag8 = !flag10;
                    } else {
                        flag8 = true;
                    }
                    if (flag8) {
                        flag2 = false;
                    } else {
                        var diff: Int = eCenterCy - ownerCenterCy;
                        var diff2: Int = eCx - ownerCx;
                        var absDiff: Int = (diff < 0 ? -diff : diff);
                        var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
                        var flag11: Bool = absDiff > absDiff2;
                        if (flag11) {
                            n17 = ownerCenterCy;
                            n18 = ownerCx;
                            n19 = eCenterCy;
                            n20 = eCx;
                        }
                        if (n19 < n17) {
                            var n27: Int = n17;
                            n17 = n19;
                            n19 = n27;
                            var n28: Int = n18;
                            n18 = n20;
                            n20 = n28;
                        }
                        var diff3: Int = n19 - n17;
                        var diff4: Int = n20 - n18;
                        var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                        var absDiff4: Int = Math.floor(absDiff3);
                        var n32: Int = Math.floor(diff3 / 2.0);
                        var n7: Int = n18;
                        var n8: Int = (n18 < n20 ? 1 : -1);
                        var flag12: Bool = true;
                        if (flag11) {
                            for (i in n17...(n19 + 1)) {
                                if (rtOwner._level == null) {
                                    levelMap8 = null;
                                } else {
                                    levelMap8 = rtOwner._level.map;
                                }
                                var flag13: Bool;
                                if (!(n7 >= 0 && n7 < levelMap8.wid && i >= 0 && i < levelMap8.hei) || (n7 >= 0 && n7 < levelMap8.wid && i >= 0 && i < levelMap8.hei ? levelMap8.collisions[n7 + i * levelMap8.wid] & 1 != 0 : true) && levelMap8.collisions[n7 + i * levelMap8.wid] & 4 == 0) {
                                    if (rtFlag) {
                                        if (rtOwner._level == null) {
                                            levelMap9 = null;
                                        } else {
                                            levelMap9 = rtOwner._level.map;
                                        }
                                        if (n7 >= 0 && n7 < levelMap9.wid && i >= 0 && i < levelMap9.hei) {
                                            if (levelMap9.collisions[n7 + i * levelMap9.wid] & 8 != 0) {
                                                if (levelMap9.hasColl(n7, i + 1)) {
                                                    var rtIndex = i - 1;
                                                    flag13 = n7 >= 0 && n7 < levelMap9.wid && rtIndex >= 0 && rtIndex < levelMap9.hei && levelMap9.collisions[n7 + (rtIndex) * levelMap9.wid] & 512 != 0;
                                                } else {
                                                    flag13 = true;
                                                }
                                            } else {
                                                flag13 = false;
                                            }
                                        } else {
                                            flag13 = false;
                                        }
                                    } else {
                                        flag13 = false;
                                    }
                                } else {
                                    flag13 = true;
                                }
                                var flag7: Bool;
                                if (!flag13) {
                                    if (rtOwner._level == null) {
                                        levelMap10 = null;
                                    } else {
                                        levelMap10 = rtOwner._level.map;
                                    }
                                    var rtLimit4: Int = cast(rtLimit, Int);
                                    var cellIdx: Int = n7 + i * levelMap10.wid;
                                    if (cellIdx >= levelMap10.fastSpots.length) {
                                        flag7 = false;
                                    } else {
                                        fastSpot3 = levelMap10.fastSpots[cellIdx];
                                        if (fastSpot3 != null && (rtLimit4 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << rtLimit4 != 0) { flag7 = true; } else { flag7 = false; }
                                    }
                                } else {
                                    flag7 = true;
                                }
                                if (!flag7) {
                                    flag12 = false;
                                    break;
                                }
                                var diff: Int = n32 - absDiff4;
                                n32 = diff;
                                if (diff < 0) {
                                    n7 += n8;
                                    n32 += diff3;
                                }
                            }
                        } else {
                            for (i2 in n17...(n19 + 1)) {
                                if (rtOwner._level == null) {
                                    levelMap11 = null;
                                } else {
                                    levelMap11 = rtOwner._level.map;
                                }
                                var flag14: Bool;
                                if (!(i2 >= 0 && i2 < levelMap11.wid && n7 >= 0 && n7 < levelMap11.hei) || (i2 >= 0 && i2 < levelMap11.wid && n7 >= 0 && n7 < levelMap11.hei ? levelMap11.collisions[i2 + n7 * levelMap11.wid] & 1 != 0 : true) && levelMap11.collisions[i2 + n7 * levelMap11.wid] & 4 == 0) {
                                    if (rtFlag) {
                                        if (rtOwner._level == null) {
                                            levelMap12 = null;
                                        } else {
                                            levelMap12 = rtOwner._level.map;
                                        }
                                        if (i2 >= 0 && i2 < levelMap12.wid && n7 >= 0 && n7 < levelMap12.hei) {
                                            if (levelMap12.collisions[i2 + n7 * levelMap12.wid] & 8 != 0) {
                                                if (levelMap12.hasColl(i2, n7 + 1)) {
                                                    var rtIndex = n7 - 1;
                                                    flag14 = i2 >= 0 && i2 < levelMap12.wid && rtIndex >= 0 && rtIndex < levelMap12.hei && levelMap12.collisions[i2 + (rtIndex) * levelMap12.wid] & 512 != 0;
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
                                var flag15: Bool;
                                if (!flag14) {
                                    if (rtOwner._level == null) {
                                        levelMap13 = null;
                                    } else {
                                        levelMap13 = rtOwner._level.map;
                                    }
                                    var rtLimit5: Int = cast(rtLimit, Int);
                                    var cellIdx: Int = i2 + n7 * levelMap13.wid;
                                    if (cellIdx >= levelMap13.fastSpots.length) {
                                        flag15 = false;
                                    } else {
                                        fastSpot4 = levelMap13.fastSpots[cellIdx];
                                        if (fastSpot4 != null && (rtLimit5 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << rtLimit5 != 0) { flag15 = true; } else { flag15 = false; }
                                    }
                                } else {
                                    flag15 = true;
                                }
                                if (!flag15) {
                                    flag12 = false;
                                    break;
                                }
                                var diff: Int = n32 - absDiff4;
                                n32 = diff;
                                if (diff < 0) {
                                    n7 += n8;
                                    n32 += diff3;
                                }
                            }
                        }
                        flag2 = flag12;
                    }
                } else {
                    var n37: Int = ownerCx;
                    var n38: Int = ownerCenterCy;
                    var n39: Int = eCx;
                    var n40: Int = eCenterCy;
                    var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool) = (rtFlag ? owner3.isPositionEmptyWithoutOneWay : owner3.isPositionEmpty);
                    if (!(isPositionEmptyWithoutOneWay(ownerCx, ownerCenterCy) && isPositionEmptyWithoutOneWay(eCx, eCenterCy))) {
                        flag2 = false;
                    } else {
                        var diff: Int = eCenterCy - ownerCenterCy;
                        var diff2: Int = eCx - ownerCx;
                        var absDiff: Int = (diff < 0 ? -diff : diff);
                        var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
                        var flag16: Bool = absDiff > absDiff2;
                        if (flag16) {
                            n37 = ownerCenterCy;
                            n38 = ownerCx;
                            n39 = eCenterCy;
                            n40 = eCx;
                        }
                        if (n39 < n37) {
                            var n45: Int = n37;
                            n37 = n39;
                            n39 = n45;
                            var n46: Int = n38;
                            n38 = n40;
                            n40 = n46;
                        }
                        var diff3: Int = n39 - n37;
                        var diff4: Int = n40 - n38;
                        var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                        var absDiff4: Int = Math.floor(absDiff3);
                        var n50: Int = Math.floor(diff3 / 2.0);
                        var n51: Int = n38;
                        var n52: Int = (n38 < n40 ? 1 : -1);
                        var flag17: Bool = true;
                        if (flag16) {
                            for (i3 in n37...(n39 + 1)) {
                                if (!isPositionEmptyWithoutOneWay(n51, i3)) {
                                    flag17 = false;
                                    break;
                                }
                                var diff: Int = n50 - absDiff4;
                                n50 = diff;
                                if (diff < 0) {
                                    n51 += n52;
                                    n50 += diff3;
                                }
                            }
                        } else {
                            for (i4 in n37...(n39 + 1)) {
                                if (!isPositionEmptyWithoutOneWay(i4, n51)) {
                                    flag17 = false;
                                    break;
                                }
                                var diff: Int = n50 - absDiff4;
                                n50 = diff;
                                if (diff < 0) {
                                    n51 += n52;
                                    n50 += diff3;
                                }
                            }
                        }
                        flag2 = flag17;
                    }
                }
            }
        } else {
            flag2 = false;
        }
        if (flag2) {
            this.push(e);
            if (Std.is(e, en.Interactive)) {
                a = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
                tool.atk.AttackUtils.hit(a, e);
            } else {
                var ownerCd: tool.Cooldown = this.owner.cd;
                var n55: Int = 1371537408 | (e.__uid & 2097151);
                var frames: Float = 0.2 * this.owner.cd.baseFps;
                var flag18: Bool;
                if (ownerCd.fastCheck.exists(n55)) {
                    flag18 = true;
                } else {
                    ownerCd._setF(n55, frames, false);
                    flag18 = false;
                }
                if (!flag18) {
                    this.jumpAndStartSpin(e);
                }
            }
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (pr.Game.ME != null && pr.Game.ME.hasCinematic()) {
            this.cancelAll();
        }
        if (this.owner.cd.has("cliffClimbing") || this.owner.moveBlocked()) {
            this.cancelAll();
        }
        if (this.spinning) {
            this.owner.setAffectS(63, 0.5);
            var owner2: en.Hero = this.owner;
            owner2.dy *= cast(this.itemInf.props.speed, Float);
        }
        if (this.spinning && !this.cd.hasSetF("spinFx", cast(this.itemInf.props.tick, Float) * this.cd.baseFps, false)) {
            if (this.item.hasAffix("SpinToWin")) {
                this.owner.setAffectS(5, cast(this.itemInf.props.tick, Float) * 2.0);
            }
            this.owner._level.fx.playWeaponFx(this.owner, "fxKingScepterSpin", cast 1, null, null, null);
        }
        if (this.dashingF > 0.0) {
            var owner3: en.Hero = this.owner;
            var e: tool.Team.TeamIterator;
            if (owner3._team == null) {
                e = null;
            } else {
                var team: tool.Team;
                team = owner3._team;
                e = team.opponentsIterator.reset(team);
            }
            while (e.hasNext()) {
                var e2: Entity;
                e2 = e.next();
                this.checkHit(e2);
            }
            this.dashingF -= 1.0;
            if (this.dashingF <= 0.0) {
                this.dashingF = 0.0;
                if (!this.owner.isChargingSkill() && this.spinning == false) {
                    this.owner.spr.get_anim().stopWithStateAnims();
                }
            }
        }
    }

    public override function dispose(): Void {
        if (this.owner != null && this.owner.spr != null && this.owner.spr.get_anim() != null) {
            this.owner.spr.get_anim().removeStateAnim("AtkKingScepterSpin", 17);
        }
        super.dispose();
        this.owner.heroSignals.dodgeSignal.remove(this.onDodge);
        this.owner.heroSignals.touchSignal.remove(this.onOwnerTouch);
        this.owner.heroSignals.touchGroundSignal.remove(this.onOwnerTouchGround);
    }
}
