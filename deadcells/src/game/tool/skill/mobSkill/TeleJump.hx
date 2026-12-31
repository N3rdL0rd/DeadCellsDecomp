// This file has been completely decompiled.
package tool.skill.mobSkill;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Platform;
import libs.heaps.slib.AnimManager;
import libs.misc.Bresenham;

class TeleJump extends tool.skill.OldMobSkill {
    public var jumpData: tool.skill.mobSkill.TeleJump.TeleJumpData;
    public var point: { var x: Int; var y: Int; };
    public var maxDistance: Int;

    public function new(id: String, from: en.Mob) {
        this.maxDistance = 0;
        this.point = null;
        super(id, from);
    }

    public function setTeleJumpData(data: tool.skill.mobSkill.TeleJump.TeleJumpData): Void {
        this.jumpData = data;
        this.jumpData.jumpTo = new tool.FPoint(-1.0, -1.0);
        this.jumpData.jumpFrom = new tool.FPoint(-1.0, -1.0);
        this.jumpData.jumpRatio = -1.0;
    }

    public function defaultOnChargeStart(): Void {
        this.point = this.chooseDestination();
        if (this.point == null) {
            return;
        }
        this.chargeAnimSequence();
        var loop: Null<Bool> = null;
        var fadeOut: Null<Float> = null;
        super.playChargeSfx(null, null, loop, fadeOut, null);
        this.jumpData.jumpRatio = -1.0;
        this.onJumpChargeStartCallback();
    }

    public override function initWithInfo(inf: Rows.MobSkillRow): Void {
        super.initWithInfo(inf);
        this.maxDistance = Std.int(cast(this.infos.props.distance, Float));
    }

    public function forceSetPoint(newX: Int, newY: Int): Void {
        this.point = { x: newX, y: newY };
    }

    public function defaultOnExecute(ratio: Float): Void {
        var value: Float;
        var value2: Float;
        var flag: Bool;
        if (this.point != null) {
            var jumpDataJumpTo: tool.FPoint = this.jumpData.jumpTo;
            jumpDataJumpTo.x = (this.point.x + 0.5) * 24.0;
            var pointY: Int = this.point.y;
            jumpDataJumpTo.y = (pointY + 0.95) * 24.0;
            var jumpDataJumpFrom: tool.FPoint = this.jumpData.jumpFrom;
            var owner2: Entity = this.owner;
            var owner3: Entity = this.owner;
            jumpDataJumpFrom.x = (owner2.cx + owner2.xr) * 24.0;
            jumpDataJumpFrom.y = (owner3.cy + owner3.yr) * 24.0 - 2.0;
            this.jumpData.jumpRatio = 0.0;
            this.jumpData.jumpSpeed = 0.0;
            (cast this.owner : en.Mob).addThreat((cast this.owner : en.Mob).aTarget, 10.0);
            this.owner.cancelVelocities();
            this.owner.collisionMode = CollisionMode.None;
            this.owner.hasGravity = false;
            this.owner.disableRepellingForS(99999.0, true);
            var owner4: Entity = this.owner;
            var owner5: Entity = this.owner;
            var dir: Int = ((this.jumpData.jumpTo.x < (owner5.cx + owner5.xr) * 24.0 ? -1 : 1) >= 0 ? 1 : -1);
            if (owner4.onDirChange != null && owner4.dir != dir) {
                owner4.onDirChange(dir);
            }
            @:bypassAccessor owner4.dir = dir;
            for (e in this.listAlikes()) {
                if (e != this.owner && e.life > 0 && !e.destroyed) {
                    var owner6: Entity = this.owner;
                    if (e == null) {
                        value = 99999.0;
                    } else {
                        if (e == null) {
                            value2 = 99999.0;
                        } else {
                            var heiScale: Float = 0.020833333333333332;
                            var value3: Float = owner6.cx + owner6.xr - (e.cx + e.xr);
                            var value4: Float = owner6.cy + owner6.yr - heiScale * owner6.hei - (e.cy + e.yr - heiScale * e.hei);
                            value2 = value3 * value3 + value4 * value4;
                        }
                        value = Math.sqrt(value2);
                    }
                    flag = value <= 10.0;
                } else {
                    flag = false;
                }
                if (flag) {
                    var eCd: tool.Cooldown = e.cd;
                    eCd._setF(492830720, cast(this.infos.props.lock, Float) * e.cd.baseFps, false);
                }
            }
            this.owner.setDepth(Const.DP_FOREGROUND);
            this.owner.spr.get_anim().stopWithStateAnims();
            var ownerCd: tool.Cooldown = this.owner.cd;
            ownerCd._setF(73400320, 99999.0 * this.owner.cd.baseFps, false);
            (cast this.owner : en.Mob).interruptRunningEliteSkills();
            super.playReleaseSfx(null, null);
            this.onExecuteSucceed();
        } else {
            super.interrupt();
            super.resetCoolDown();
        }
    }

    public function updateJump(): Void {
        if (!this.owner.cd.fastCheck.exists(73400320) && !this.owner.cd.fastCheck.exists(511705088)) {
            return;
        }
        var x: Float = this.jumpData.jumpFrom.x + (this.jumpData.jumpTo.x - this.jumpData.jumpFrom.x) * this.jumpData.jumpRatio;
        var y: Float = this.jumpData.jumpFrom.y + (this.jumpData.jumpTo.y - this.jumpData.jumpFrom.y) * this.jumpData.jumpRatio - cast(this.infos.props.height, Float) * Math.sin(Math.PI * this.jumpData.jumpRatio);
        this.owner.setPosPixel(x, y);
        var jumpDataJumpFrom: tool.FPoint = this.jumpData.jumpFrom;
        var jumpDataJumpTo: tool.FPoint = this.jumpData.jumpTo;
        var x2: Float = jumpDataJumpFrom.x;
        var y3: Float = jumpDataJumpFrom.y;
        var x3: Float = jumpDataJumpTo.x;
        var y2: Float = jumpDataJumpTo.y;
        var dist: Float = Math.sqrt((x2 - x3) * (x2 - x3) + (y3 - y2) * (y3 - y2));
        var maxDistPx: Int = this.maxDistance * 24;
        var distRatio: Float = dist / maxDistPx;
        var distRatio2: Float = (distRatio < 0.0 ? 0.0 : (distRatio > 1.0 ? 1.0 : distRatio));
        distRatio = 1.0 - distRatio2;
        distRatio = 0.5 + 0.5 * distRatio;
        var jumpData2: tool.skill.mobSkill.TeleJump.TeleJumpData = this.jumpData;
        jumpData2.jumpSpeed += cast(this.infos.props.speed, Float) * distRatio;
        var jumpData3: tool.skill.mobSkill.TeleJump.TeleJumpData = this.jumpData;
        jumpData3.jumpSpeed *= cast(this.infos.props.frict, Float);
        var jumpData4: tool.skill.mobSkill.TeleJump.TeleJumpData = this.jumpData;
        jumpData4.jumpRatio += this.jumpData.jumpSpeed * this.tmod / 2.0;
        var jumpDataJumpRatio: Float = this.jumpData.jumpRatio;
        if (jumpDataJumpRatio < 0.0) {
            this.jumpData.jumpRatio = 0.0;
        }
        if (this.jumpData.jumpRatio >= 1.0) {
            this.onJumpEnd();
        }
    }

    public dynamic function chargeAnimSequence(): Void {
        if (this.infos.chargeAnim != null) {
            var loop: AnimManager = this.owner.spr.get_anim().play(this.infos.chargeAnim, null, null).loop(null);
            if (!loop.destroyed && loop.stack.length > 0) {
                loop.stack[loop.stack.length - 1].speed = cast(this.infos.chargeAnimSpd, Float);
            }
        }
    }

    public override dynamic function dynOnChargeStart(): Void {
        this.defaultOnChargeStart();
    }

    public dynamic function chooseDestination(): { var x: Int; var y: Int; } {
        var me: tool.skill.mobSkill.TeleJump = this;
        var maxDistance: Float = this.maxDistance;
        var dh: tool.DecisionHelper<h2d.col.IPoint> = new tool.DecisionHelper<h2d.col.IPoint>((cast Bresenham.getDisc(this.owner.cx, this.owner.cy, Std.int(maxDistance)) : Array<h2d.col.IPoint>));
        for (i in 0...dh.elementsCount) {
            var flag: Bool;
            if (!dh.all[i].out) {
                var item2: h2d.col.IPoint = untyped dh.all[i].item;
                var owner3: Entity = me.owner;
                var levelMap: LevelMap = (owner3._level == null ? null : owner3._level.map);
                var flag2: Bool;
                if (!(levelMap.hasColl(item2.x, item2.y - 1))) {
                    var owner2: Entity = me.owner;
                    var levelMap2: LevelMap = (owner2._level == null ? null : owner2._level.map);
                    flag2 = !(levelMap2.hasColl(item2.x, item2.y));
                } else {
                    flag2 = false;
                }
                var hasColl: Bool;
                if (flag2) {
                    var owner4: Entity = me.owner;
                    var levelMap3: LevelMap = (owner4._level == null ? null : owner4._level.map);
                    hasColl = levelMap3.hasColl(item2.x, item2.y + 1);
                } else {
                    hasColl = false;
                }
                flag = !hasColl;
            } else {
                flag = false;
            }
            if (flag) {
                dh.all[i].out = true;
            }
        }
        for (i2 in 0...dh.elementsCount) {
            if (!dh.all[i2].out) {
                var item3: h2d.col.IPoint = untyped dh.all[i2].item;
                var aTarget2: Entity = (cast me.owner : en.Mob).aTarget;
                var value: Float = aTarget2.cx + aTarget2.xr;
                var value2: Float = aTarget2.cy + aTarget2.yr - 0.020833333333333332 * aTarget2.hei;
                var value3: Float = item3.x + 0.5;
                var value4: Float = item3.y + 0.5;
                var all: tool.DecisionHelper.DecisionElement<Dynamic> = dh.all[i2];
                all.score += -Math.sqrt((value - value3) * (value - value3) + (value2 - value4) * (value2 - value4));
            }
        }
        for (i3 in 0...dh.elementsCount) {
            if (!dh.all[i3].out) {
                var item4: h2d.col.IPoint = untyped dh.all[i3].item;
                var aTarget3: Entity = (cast me.owner : en.Mob).aTarget;
                var value5: Float = aTarget3.cx + aTarget3.xr;
                var value6: Float = aTarget3.cy + aTarget3.yr - 0.020833333333333332 * aTarget3.hei;
                var value7: Float = item4.x + 0.5;
                var value8: Float = item4.y + 0.5;
                var all2: tool.DecisionHelper.DecisionElement<Dynamic> = dh.all[i3];
                all2.score += (Math.sqrt((value5 - value7) * (value5 - value7) + (value6 - value8) * (value6 - value8)) > 4.0 ? 5.0 : 0.0);
            }
        }
        for (i4 in 0...dh.elementsCount) {
            if (!dh.all[i4].out) {
                var item5: h2d.col.IPoint = untyped dh.all[i4].item;
                var owner5: Entity = me.owner;
                var levelMap4: LevelMap = (owner5._level == null ? null : owner5._level.map);
                var all3: tool.DecisionHelper.DecisionElement<Dynamic> = dh.all[i4];
                all3.score += (levelMap4.platformGrid[item5.x + (item5.y + 1) * levelMap4.wid] != me.owner.get_pf() ? 3.0 : 0.0);
            }
        }
        for (i5 in 0...dh.elementsCount) {
            if (!dh.all[i5].out) {
                var item6: h2d.col.IPoint = untyped dh.all[i5].item;
                var owner6: Entity = me.owner;
                var levelMap5: LevelMap = (owner6._level == null ? null : owner6._level.map);
                var all4: tool.DecisionHelper.DecisionElement<Dynamic> = dh.all[i5];
                all4.score += (levelMap5.platformGrid[item6.x + (item6.y + 1) * levelMap5.wid] == (cast me.owner : en.Mob).aTarget.get_pf() ? 10.0 : 0.0);
            }
        }
        for (i6 in 0...dh.elementsCount) {
            if (!dh.all[i6].out) {
                var item7: h2d.col.IPoint = untyped dh.all[i6].item;
                var all5: tool.DecisionHelper.DecisionElement<Dynamic> = dh.all[i6];
                all5.score += Math.random();
            }
        }
        var best: h2d.col.IPoint = dh.getBest();
        return best;
    }

    public dynamic function onExecuteSucceed(): Void {
    }

    public override dynamic function dynOnExecute(ratio: Float): Void {
        this.defaultOnExecute(ratio);
    }

    public dynamic function listAlikes(): Array<Entity> {
        return null;
    }

    public dynamic function onJumpChargeStartCallback(): Void {
    }

    public dynamic function onJumpEndCallback(): Void {
    }

    public dynamic function onJumpEnd(): Void {
        var pickFlag: Bool = false;
        var pickLimit: Null<Int> = null;
        this.owner.setPosPixel(this.jumpData.jumpTo.x, this.jumpData.jumpTo.y);
        var owner4: Entity = this.owner;
        var value: Float = 0.15 * this.owner.dir;
        if (owner4.life > 0 && !owner4.destroyed) {
            var n: Int = (value > 0.0 ? 1 : -1);
            var value2: Float = 0.5 + (owner4.dx + owner4.bdx + (value < 0.0 ? -value : value)) * 5.0;
            var value3: Float;
            if (owner4.get_pf() == null) {
                value3 = 0.0;
            } else {
                var value4: Float;
                value4 = owner4.cx + owner4.xr;
                var left: Int;
                if (n == -1) {
                    left = owner4.get_pf().left;
                } else {
                    var pf: Platform;
                    pf = owner4.get_pf();
                    left = pf.left + pf.wid - 1 + 1;
                }
                var value5: Float;
                value5 = value4 - left;
                value3 = (value5 < 0.0 ? -value5 : value5);
            }
            if (value2 < value3) {
                owner4.bump(value, 0.0, true);
            }
        }
        super.playHitSfx(null, null);
        var ownerCd: tool.Cooldown = this.owner.cd;
        ownerCd._unsetK(73400320);
        var ownerCd2: tool.Cooldown = this.owner.cd;
        ownerCd2._unsetK(511705088);
        this.owner.setDepth(Const.DP_ROOM_MAIN);
        this.owner.collisionMode = CollisionMode.Normal;
        this.owner.hasGravity = true;
        this.owner.enableRepelling();
        super.startCooldown(null);
        (cast this.owner : en.Mob).lockAiS(this.infos.lockAiAfter);
        var ownerCd3: tool.Cooldown = this.owner.cd;
        ownerCd3._setF(65011712, this.infos.lockAiAfter * this.owner.cd.baseFps, false);
        var owner5: Entity = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner5._team == null) {
            e = null;
        } else {
            var team: tool.Team = owner5._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            var e1: Entity = e.next();
            var flag: Bool;
            if (e1.canBeHitBy(this.owner)) {
                var owner2: Entity = this.owner;
                var value6: Float;
                if (e1 == null) {
                    value6 = 99999.0;
                } else {
                    var value7: Float;
                    if (e1 == null) {
                        value7 = 99999.0;
                    } else {
                        var cx3: Float;
                        cx3 = owner2.cx;
                        var value8: Float;
                        value8 = cx3 + owner2.xr;
                        var e1Cx2: Float;
                        e1Cx2 = e1.cx;
                        var value9: Float;
                        value9 = value8 - (e1Cx2 + e1.xr);
                        var cy3: Float;
                        cy3 = owner2.cy;
                        var value10: Float;
                        value10 = cy3 + owner2.yr;
                        var value11: Float;
                        value11 = value10 - 0.020833333333333332 * owner2.hei;
                        var e1Cy2: Float;
                        e1Cy2 = e1.cy;
                        var value12: Float;
                        value12 = e1Cy2 + e1.yr;
                        var value13: Float;
                        value13 = value12 - 0.020833333333333332 * e1.hei;
                        value7 = value9 * value9 + (value11 - value13) * (value11 - value13);
                    }
                    value6 = Math.sqrt(value7);
                }
                flag = value6 <= 4.0;
            } else {
                flag = false;
            }
            var flag2: Bool;
            if (flag) {
                var owner6: Entity = this.owner;
                var flag3: Bool;
                if (!Std.is(e1, en.inter.Door) && !Std.is(e1, en.active.EtheralDoorSocle)) {
                    flag3 = false;
                } else {
                    var levelMap: LevelMap = (owner6._level == null ? null : owner6._level.map);
                    var e1Cx3: Int;
                    e1Cx3 = e1.cx;
                    var e1Cy3: Int;
                    e1Cy3 = e1.cy;
                    if (e1Cx3 >= 0 && e1Cx3 < levelMap.wid && e1Cy3 >= 0 && e1Cy3 < levelMap.hei) {
                        flag3 = levelMap.collisions[e1Cx3 + e1Cy3 * levelMap.wid] & 1 != 0;
                    } else {
                        flag3 = true;
                    }
                }
                if (flag3) {
                    var n2: Int;
                    n2 = e1.cx - 1;
                    flag2 = owner6.sightCheckCase(n2, e1.cy, (null : Null<Int>)) || owner6.sightCheckCase(e1.cx + 1, e1.cy, (null : Null<Int>));
                } else {
                    var cx5: Float;
                    cx5 = owner6.cx;
                    var n3: Int;
                    n3 = Std.int((cx5 + owner6.xr) * 24.0 / 24.0);
                    var cy5: Float;
                    cy5 = owner6.cy;
                    var value14: Float;
                    value14 = (cy5 + owner6.yr) * 24.0;
                    var n4: Int;
                    n4 = Std.int((value14 - owner6.hei * 0.5) / 24.0);
                    var e1Cx6: Float;
                    e1Cx6 = e1.cx;
                    var n5: Int;
                    n5 = Std.int((e1Cx6 + e1.xr) * 24.0 / 24.0);
                    var e1Cy6: Float;
                    e1Cy6 = e1.cy;
                    var value15: Float;
                    value15 = (e1Cy6 + e1.yr) * 24.0;
                    var n6: Int;
                    n6 = Std.int((value15 - e1.hei * 0.5) / 24.0);
                    if (pickLimit != null) {
                        var n7: Int;
                        n7 = n3;
                        var n8: Int;
                        n8 = n4;
                        var n9: Int;
                        n9 = n5;
                        var n10: Int;
                        n10 = n6;
                        var levelMap2: LevelMap = (owner6._level == null ? null : owner6._level.map);
                        var levelMap3: LevelMap;
                        var flag4: Bool;
                        if (n3 >= 0 && n3 < levelMap2.wid && n4 >= 0 && n4 < levelMap2.hei) {
                            var flag5: Bool;
                            if (n3 >= 0 && n3 < levelMap2.wid && n4 >= 0 && n4 < levelMap2.hei) {
                                flag5 = levelMap2.collisions[n3 + n4 * levelMap2.wid] & 1 != 0;
                            } else {
                                flag5 = true;
                            }
                            if (flag5) {
                                if (levelMap2.collisions[n3 + n4 * levelMap2.wid] & 4 == 0) {
                                    if (pickFlag) {
                                        if (owner6._level == null) {
                                            levelMap3 = null;
                                        } else {
                                            levelMap3 = owner6._level.map;
                                        }
                                        if (n3 >= 0 && n3 < levelMap3.wid && n4 >= 0 && n4 < levelMap3.hei) {
                                            if (levelMap3.collisions[n3 + n4 * levelMap3.wid] & 8 != 0) {
                                                if (levelMap3.hasColl(n3, n4 + 1)) {
                                                    flag4 = n3 >= 0 && n3 < levelMap3.wid && n4 - 1 >= 0 && n4 - 1 < levelMap3.hei && levelMap3.collisions[n3 + (n4 - 1) * levelMap3.wid] & 512 != 0;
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
                            } else {
                                flag4 = true;
                            }
                        } else {
                            if (pickFlag) {
                                if (owner6._level == null) {
                                    levelMap3 = null;
                                } else {
                                    levelMap3 = owner6._level.map;
                                }
                                if (n3 >= 0 && n3 < levelMap3.wid && n4 >= 0 && n4 < levelMap3.hei) {
                                    if (levelMap3.collisions[n3 + n4 * levelMap3.wid] & 8 != 0) {
                                        if (levelMap3.hasColl(n3, n4 + 1)) {
                                            flag4 = n3 >= 0 && n3 < levelMap3.wid && n4 - 1 >= 0 && n4 - 1 < levelMap3.hei && levelMap3.collisions[n3 + (n4 - 1) * levelMap3.wid] & 512 != 0;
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
                        }
                        var flag6: Bool;
                        if (!flag4) {
                            var levelMap4: LevelMap = (owner6._level == null ? null : owner6._level.map);
                            var pickLimit2: Int;
                            pickLimit2 = cast(pickLimit, Int);
                            var n11: Int;
                            n11 = n3 + n4 * levelMap4.wid;
                            if (n11 >= levelMap4.fastSpots.length) {
                                flag6 = false;
                            } else {
                                var fastSpots2: Array<SpotFlags>;
                                fastSpots2 = cast levelMap4.fastSpots;
                                var fastSpot: SpotFlags;
                                fastSpot = levelMap4.fastSpots[n11];
                                if (fastSpot != null && (pickLimit2 > 31 ? fastSpot.high : fastSpot.low) & 1 << pickLimit2 != 0) { flag6 = true; } else { flag6 = false; }
                            }
                        } else {
                            flag6 = true;
                        }
                        var flag7: Bool;
                        if (flag6) {
                            var levelMap5: LevelMap = (owner6._level == null ? null : owner6._level.map);
                            var levelMap6: LevelMap;
                            var flag8: Bool;
                            if (n5 >= 0 && n5 < levelMap5.wid && n6 >= 0 && n6 < levelMap5.hei) {
                                var flag9: Bool;
                                if (n5 >= 0 && n5 < levelMap5.wid && n6 >= 0 && n6 < levelMap5.hei) {
                                    flag9 = levelMap5.collisions[n5 + n6 * levelMap5.wid] & 1 != 0;
                                } else {
                                    flag9 = true;
                                }
                                if (flag9) {
                                    if (levelMap5.collisions[n5 + n6 * levelMap5.wid] & 4 == 0) {
                                        if (pickFlag) {
                                            if (owner6._level == null) {
                                                levelMap6 = null;
                                            } else {
                                                levelMap6 = owner6._level.map;
                                            }
                                            if (n5 >= 0 && n5 < levelMap6.wid && n6 >= 0 && n6 < levelMap6.hei) {
                                                if (levelMap6.collisions[n5 + n6 * levelMap6.wid] & 8 != 0) {
                                                    if (levelMap6.hasColl(n5, n6 + 1)) {
                                                        flag8 = n5 >= 0 && n5 < levelMap6.wid && n6 - 1 >= 0 && n6 - 1 < levelMap6.hei && levelMap6.collisions[n5 + (n6 - 1) * levelMap6.wid] & 512 != 0;
                                                    } else {
                                                        flag8 = true;
                                                    }
                                                } else {
                                                    flag8 = false;
                                                }
                                            } else {
                                                flag8 = false;
                                            }
                                        } else {
                                            flag8 = false;
                                        }
                                    } else {
                                        flag8 = true;
                                    }
                                } else {
                                    flag8 = true;
                                }
                            } else {
                                if (pickFlag) {
                                    if (owner6._level == null) {
                                        levelMap6 = null;
                                    } else {
                                        levelMap6 = owner6._level.map;
                                    }
                                    if (n5 >= 0 && n5 < levelMap6.wid && n6 >= 0 && n6 < levelMap6.hei) {
                                        if (levelMap6.collisions[n5 + n6 * levelMap6.wid] & 8 != 0) {
                                            if (levelMap6.hasColl(n5, n6 + 1)) {
                                                flag8 = n5 >= 0 && n5 < levelMap6.wid && n6 - 1 >= 0 && n6 - 1 < levelMap6.hei && levelMap6.collisions[n5 + (n6 - 1) * levelMap6.wid] & 512 != 0;
                                            } else {
                                                flag8 = true;
                                            }
                                        } else {
                                            flag8 = false;
                                        }
                                    } else {
                                        flag8 = false;
                                    }
                                } else {
                                    flag8 = false;
                                }
                            }
                            var flag10: Bool;
                            if (!flag8) {
                                var levelMap7: LevelMap = (owner6._level == null ? null : owner6._level.map);
                                var pickLimit3: Int;
                                pickLimit3 = cast(pickLimit, Int);
                                var n12: Int;
                                n12 = n5 + n6 * levelMap7.wid;
                                if (n12 >= levelMap7.fastSpots.length) {
                                    flag10 = false;
                                } else {
                                    var fastSpots3: Array<SpotFlags>;
                                    fastSpots3 = cast levelMap7.fastSpots;
                                    var fastSpot2: SpotFlags;
                                    fastSpot2 = levelMap7.fastSpots[n12];
                                    if (fastSpot2 != null && (pickLimit3 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << pickLimit3 != 0) { flag10 = true; } else { flag10 = false; }
                                }
                            } else {
                                flag10 = true;
                            }
                            flag7 = !flag10;
                        } else {
                            flag7 = true;
                        }
                        if (flag7) {
                            flag2 = false;
                        } else {
                            var n13: Int;
                            n13 = n6 - n4;
                            var n14: Int;
                            n14 = n5 - n3;
                            var n15: Int;
                            n15 = (n13 < 0 ? -n13 : n13);
                            var n16: Int;
                            n16 = (n14 < 0 ? -n14 : n14);
                            var flag11: Bool;
                            flag11 = n15 > n16;
                            if (flag11) {
                                n7 = n4;
                                n8 = n3;
                                n9 = n6;
                                n10 = n5;
                            }
                            if (n9 < n7) {
                                var n17: Int;
                                n17 = n7;
                                n7 = n9;
                                n9 = n17;
                                var n18: Int;
                                n18 = n8;
                                n8 = n10;
                                n10 = n18;
                            }
                            var n19: Int;
                            n19 = n9 - n7;
                            var n20: Int;
                            n20 = n10 - n8;
                            var n21: Int;
                            var n22: Int = (n20 < 0 ? -n20 : n20);
                            n21 = Math.floor(n22);
                            var n23: Int;
                            n23 = Math.floor(n19 / 2.0);
                            var n24: Int;
                            n24 = n8;
                            var n25: Int;
                            n25 = (n8 < n10 ? 1 : -1);
                            var flag12: Bool;
                            flag12 = true;
                            if (flag11) {
                                for (i in n7...n9 + 1) {
                                    var levelMap8: LevelMap = (owner6._level == null ? null : owner6._level.map);
                                    var levelMap9: LevelMap;
                                    var flag13: Bool;
                                    if (n24 >= 0 && n24 < levelMap8.wid && i >= 0 && i < levelMap8.hei) {
                                        var flag14: Bool;
                                        if (n24 >= 0 && n24 < levelMap8.wid && i >= 0 && i < levelMap8.hei) {
                                            flag14 = levelMap8.collisions[n24 + i * levelMap8.wid] & 1 != 0;
                                        } else {
                                            flag14 = true;
                                        }
                                        if (flag14) {
                                            if (levelMap8.collisions[n24 + i * levelMap8.wid] & 4 == 0) {
                                                if (pickFlag) {
                                                    if (owner6._level == null) {
                                                        levelMap9 = null;
                                                    } else {
                                                        levelMap9 = owner6._level.map;
                                                    }
                                                    if (n24 >= 0 && n24 < levelMap9.wid && i >= 0 && i < levelMap9.hei) {
                                                        if (levelMap9.collisions[n24 + i * levelMap9.wid] & 8 != 0) {
                                                            if (levelMap9.hasColl(n24, i + 1)) {
                                                                flag13 = n24 >= 0 && n24 < levelMap9.wid && i - 1 >= 0 && i - 1 < levelMap9.hei && levelMap9.collisions[n24 + (i - 1) * levelMap9.wid] & 512 != 0;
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
                                        } else {
                                            flag13 = true;
                                        }
                                    } else {
                                        if (pickFlag) {
                                            if (owner6._level == null) {
                                                levelMap9 = null;
                                            } else {
                                                levelMap9 = owner6._level.map;
                                            }
                                            if (n24 >= 0 && n24 < levelMap9.wid && i >= 0 && i < levelMap9.hei) {
                                                if (levelMap9.collisions[n24 + i * levelMap9.wid] & 8 != 0) {
                                                    if (levelMap9.hasColl(n24, i + 1)) {
                                                        flag13 = n24 >= 0 && n24 < levelMap9.wid && i - 1 >= 0 && i - 1 < levelMap9.hei && levelMap9.collisions[n24 + (i - 1) * levelMap9.wid] & 512 != 0;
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
                                    }
                                    var flag15: Bool;
                                    if (!flag13) {
                                        var levelMap10: LevelMap = (owner6._level == null ? null : owner6._level.map);
                                        var pickLimit4: Int;
                                        pickLimit4 = cast(pickLimit, Int);
                                        var n26: Int;
                                        n26 = n24 + i * levelMap10.wid;
                                        if (n26 >= levelMap10.fastSpots.length) {
                                            flag15 = false;
                                        } else {
                                            var fastSpots4: Array<SpotFlags>;
                                            fastSpots4 = cast levelMap10.fastSpots;
                                            var fastSpot3: SpotFlags;
                                            fastSpot3 = levelMap10.fastSpots[n26];
                                            if (fastSpot3 != null && (pickLimit4 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << pickLimit4 != 0) { flag15 = true; } else { flag15 = false; }
                                        }
                                    } else {
                                        flag15 = true;
                                    }
                                    if (!flag15) {
                                        flag12 = false;
                                        break;
                                    }
                                    var n27: Int;
                                    n27 = n23 - n21;
                                    n23 = n27;
                                    if (n27 < 0) {
                                        n24 += n25;
                                        n23 += n19;
                                    }
                                }
                            } else {
                                for (i2 in n7...n9 + 1) {
                                    var levelMap11: LevelMap = (owner6._level == null ? null : owner6._level.map);
                                    var levelMap12: LevelMap;
                                    var flag16: Bool;
                                    if (i2 >= 0 && i2 < levelMap11.wid && n24 >= 0 && n24 < levelMap11.hei) {
                                        var flag17: Bool;
                                        if (i2 >= 0 && i2 < levelMap11.wid && n24 >= 0 && n24 < levelMap11.hei) {
                                            flag17 = levelMap11.collisions[i2 + n24 * levelMap11.wid] & 1 != 0;
                                        } else {
                                            flag17 = true;
                                        }
                                        if (flag17) {
                                            if (levelMap11.collisions[i2 + n24 * levelMap11.wid] & 4 == 0) {
                                                if (pickFlag) {
                                                    if (owner6._level == null) {
                                                        levelMap12 = null;
                                                    } else {
                                                        levelMap12 = owner6._level.map;
                                                    }
                                                    if (i2 >= 0 && i2 < levelMap12.wid && n24 >= 0 && n24 < levelMap12.hei) {
                                                        if (levelMap12.collisions[i2 + n24 * levelMap12.wid] & 8 != 0) {
                                                            if (levelMap12.hasColl(i2, n24 + 1)) {
                                                                flag16 = i2 >= 0 && i2 < levelMap12.wid && n24 - 1 >= 0 && n24 - 1 < levelMap12.hei && levelMap12.collisions[i2 + (n24 - 1) * levelMap12.wid] & 512 != 0;
                                                            } else {
                                                                flag16 = true;
                                                            }
                                                        } else {
                                                            flag16 = false;
                                                        }
                                                    } else {
                                                        flag16 = false;
                                                    }
                                                } else {
                                                    flag16 = false;
                                                }
                                            } else {
                                                flag16 = true;
                                            }
                                        } else {
                                            flag16 = true;
                                        }
                                    } else {
                                        if (pickFlag) {
                                            if (owner6._level == null) {
                                                levelMap12 = null;
                                            } else {
                                                levelMap12 = owner6._level.map;
                                            }
                                            if (i2 >= 0 && i2 < levelMap12.wid && n24 >= 0 && n24 < levelMap12.hei) {
                                                if (levelMap12.collisions[i2 + n24 * levelMap12.wid] & 8 != 0) {
                                                    if (levelMap12.hasColl(i2, n24 + 1)) {
                                                        flag16 = i2 >= 0 && i2 < levelMap12.wid && n24 - 1 >= 0 && n24 - 1 < levelMap12.hei && levelMap12.collisions[i2 + (n24 - 1) * levelMap12.wid] & 512 != 0;
                                                    } else {
                                                        flag16 = true;
                                                    }
                                                } else {
                                                    flag16 = false;
                                                }
                                            } else {
                                                flag16 = false;
                                            }
                                        } else {
                                            flag16 = false;
                                        }
                                    }
                                    var flag18: Bool;
                                    if (!flag16) {
                                        var levelMap13: LevelMap = (owner6._level == null ? null : owner6._level.map);
                                        var pickLimit5: Int;
                                        pickLimit5 = cast(pickLimit, Int);
                                        var n28: Int;
                                        n28 = i2 + n24 * levelMap13.wid;
                                        if (n28 >= levelMap13.fastSpots.length) {
                                            flag18 = false;
                                        } else {
                                            var fastSpots5: Array<SpotFlags>;
                                            fastSpots5 = cast levelMap13.fastSpots;
                                            var fastSpot4: SpotFlags;
                                            fastSpot4 = levelMap13.fastSpots[n28];
                                            if (fastSpot4 != null && (pickLimit5 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << pickLimit5 != 0) { flag18 = true; } else { flag18 = false; }
                                        }
                                    } else {
                                        flag18 = true;
                                    }
                                    if (!flag18) {
                                        flag12 = false;
                                        break;
                                    }
                                    var n29: Int;
                                    n29 = n23 - n21;
                                    n23 = n29;
                                    if (n29 < 0) {
                                        n24 += n25;
                                        n23 += n19;
                                    }
                                }
                            }
                            flag2 = flag12;
                        }
                    } else {
                        var n30: Int;
                        n30 = n3;
                        var n31: Int;
                        n31 = n4;
                        var n32: Int;
                        n32 = n5;
                        var n33: Int;
                        n33 = n6;
                        var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool) = (pickFlag ? owner6.isPositionEmptyWithoutOneWay : owner6.isPositionEmpty);
                        if (isPositionEmptyWithoutOneWay(n3, n4) && isPositionEmptyWithoutOneWay(n5, n6)) {
                            var n34: Int;
                            n34 = n6 - n4;
                            var n35: Int;
                            n35 = n5 - n3;
                            var n36: Int;
                            n36 = (n34 < 0 ? -n34 : n34);
                            var n37: Int;
                            n37 = (n35 < 0 ? -n35 : n35);
                            var flag19: Bool;
                            flag19 = n36 > n37;
                            if (flag19) {
                                n30 = n4;
                                n31 = n3;
                                n32 = n6;
                                n33 = n5;
                            }
                            if (n32 < n30) {
                                var n38: Int;
                                n38 = n30;
                                n30 = n32;
                                n32 = n38;
                                var n39: Int;
                                n39 = n31;
                                n31 = n33;
                                n33 = n39;
                            }
                            var n40: Int;
                            n40 = n32 - n30;
                            var n41: Int;
                            n41 = n33 - n31;
                            var n42: Int;
                            var n43: Int = (n41 < 0 ? -n41 : n41);
                            n42 = Math.floor(n43);
                            var n44: Int;
                            n44 = Math.floor(n40 / 2.0);
                            var n45: Int;
                            n45 = n31;
                            var n46: Int;
                            n46 = (n31 < n33 ? 1 : -1);
                            var flag20: Bool;
                            flag20 = true;
                            if (flag19) {
                                for (i3 in n30...n32 + 1) {
                                    if (!isPositionEmptyWithoutOneWay(n45, i3)) {
                                        flag20 = false;
                                        break;
                                    }
                                    var n47: Int;
                                    n47 = n44 - n42;
                                    n44 = n47;
                                    if (n47 < 0) {
                                        n45 += n46;
                                        n44 += n40;
                                    }
                                }
                            } else {
                                for (i4 in n30...n32 + 1) {
                                    if (!isPositionEmptyWithoutOneWay(i4, n45)) {
                                        flag20 = false;
                                        break;
                                    }
                                    var n48: Int;
                                    n48 = n44 - n42;
                                    n44 = n48;
                                    if (n48 < 0) {
                                        n45 += n46;
                                        n44 += n40;
                                    }
                                }
                            }
                            flag2 = flag20;
                        } else {
                            flag2 = false;
                        }
                    }
                }
            } else {
                flag2 = false;
            }
            var flag21: Bool;
            if (flag2) {
                if (e1.affects[3].length <= 0) {
                    var owner8: en.Mob;
                    owner8 = (cast this.owner : en.Mob);
                    if (owner8._infos == null) {
                        var mobById: haxe.ds.StringMap<Dynamic>;
                        mobById = Data.mob.byId;
                        owner8._infos = mobById.get(owner8.type);
                    }
                    flag21 = owner8._infos.props.noContactAttack == false;
                } else {
                    flag21 = false;
                }
            } else {
                flag21 = false;
            }
            if (flag21) {
                var infosProps: Rows.MobSkillRowProps = this.infos.props;
                e1.setAffectS(8, cast(infosProps.stunTime, Float));
                var owner9: Entity = this.owner;
                var infosProps2: Rows.MobSkillRowProps = this.infos.props;
                var bump: Float = cast(infosProps2.bump, Float);
                var dir: Int;
                if (e1 == null) {
                    dir = owner9.dir;
                } else {
                    var cx7: Float;
                    cx7 = owner9.cx;
                    var value16: Float;
                    value16 = cx7 + owner9.xr;
                    var e1Cx8: Float;
                    e1Cx8 = e1.cx;
                    if ((e1Cx8 + e1.xr) * 24.0 < value16 * 24.0) {
                        dir = -1;
                    } else {
                        dir = 1;
                    }
                }
                e1.bump(bump * dir, -0.1, null);
            }
        }
        this.onJumpEndCallback();
    }
}

class TeleJumpData implements hxbit.Serializable {
    @:s public var jumpFrom: tool.FPoint;
    @:s public var jumpTo: tool.FPoint;
    @:s public var jumpRatio: Float;
    @:s public var jumpSpeed: Float;

    public function new() {
    }
}
