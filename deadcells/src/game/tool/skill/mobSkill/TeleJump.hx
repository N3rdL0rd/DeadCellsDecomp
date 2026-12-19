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

    public override function initWithInfo(inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }): Void {
        super.initWithInfo(inf);
        this.maxDistance = Std.int(cast(this.infos.props.distance, Float));
    }

    public function forceSetPoint(newX: Int, newY: Int): Void {
        this.point = { x: newX, y: newY };
    }

    public function defaultOnExecute(ratio: Float): Void {
        var owner6: Entity;
        var var110: Float;
        var var112: Float;
        var var119: Float;
        var var132: Float;
        var var32: Bool;
        var eCd: tool.Cooldown;
        var var145: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        if (this.point != null) {
            var jumpDataJumpTo: tool.FPoint = this.jumpData.jumpTo;
            var pointX: Int = this.point.x;
            jumpDataJumpTo.x = (pointX + 0.5) * 24.0;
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
            var var100: Int = ((this.jumpData.jumpTo.x < (owner5.cx + owner5.xr) * 24.0 ? -1 : 1) >= 0 ? 1 : -1);
            if (owner4.onDirChange != null && owner4.dir != var100) {
                owner4.onDirChange(var100);
            }
            owner4.dir = var100;
            for (e in this.listAlikes()) {
                if (e != this.owner && e.life > 0 && !e.destroyed) {
                    owner6 = this.owner;
                    if (e == null) {
                        var110 = 99999.0;
                    } else {
                        if (e == null) {
                            var112 = 99999.0;
                        } else {
                            var119 = owner6.cx + owner6.xr - (e.cx + e.xr);
                            var132 = owner6.cy + owner6.yr - 0.020833333333333332 * owner6.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                            var112 = var119 * var119 + var132 * var132;
                        }
                        var110 = Math.sqrt(var112);
                    }
                    var32 = var110 <= 10.0;
                } else {
                    var32 = false;
                }
                if (var32) {
                    eCd = e.cd;
                    var145 = Math.ffloor(cast(this.infos.props.lock, Float) * e.cd.baseFps * 1000.0) / 1000.0;
                    get2 = eCd.fastCheck.get(492830720);
                    if (get2 != null && var145 < get2.frames && false) {
                        continue;
                    }
                    if (var145 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            eCd.cdList.remove(get2);
                            get2.frames = 0.0;
                            eCd.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var145;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(492830720, var145);
                            eCd.fastCheck.set(492830720, cdInst);
                            eCd.cdList.push(cdInst);
                        }
                    }
                }
            }
            this.owner.setDepth(Const.DP_FOREGROUND);
            this.owner.spr.get_anim().stopWithStateAnims();
            this.owner.cd._setS(73400320, 99999.0, false);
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
        var var73: Float = (distRatio < 0.0 ? 0.0 : (distRatio > 1.0 ? 1.0 : distRatio));
        distRatio = 1.0 - var73;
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
            var loop2: AnimManager = this.owner.spr.get_anim().play(this.infos.chargeAnim, null, null).loop(null);
            if (!loop2.destroyed && loop2.stack.length > 0) {
                loop2.stack[loop2.stack.length - 1].speed = cast(this.infos.chargeAnimSpd, Float);
            }
        }
    }

    public override dynamic function dynOnChargeStart(): Void {
        this.defaultOnChargeStart();
    }

    public dynamic function chooseDestination(): { var x: Int; var y: Int; } {
        var maxDistance2: Float = this.maxDistance;
        var dh: tool.DecisionHelper = new tool.DecisionHelper((cast Bresenham.getDisc(this.owner.cx, this.owner.cy, Std.int(maxDistance2)) : Array<Dynamic>));
        var dhElementsCount: Int = dh.elementsCount;
        for (var48 in 0...dhElementsCount) {
            var var116: Bool;
            if (!dh.all[var48].out) {
                var item2: h2d.col.IPoint;
                item2 = dh.all[var48].item;
                var owner3: Entity;
                owner3 = this.owner;
                var var19: LevelMap = (owner3._level == null ? null : owner3._level.map);
                var x2: Int;
                x2 = item2.x;
                var var59: Int;
                var59 = item2.y - 1;
                var var91: Bool;
                if (!(var19.hasColl(x2, var59))) {
                    var owner2: Entity;
                    owner2 = this.owner;
                    var var24: LevelMap = (owner2._level == null ? null : owner2._level.map);
                    var x3: Int;
                    x3 = item2.x;
                    var y2: Int;
                    y2 = item2.y;
                    var91 = !(var24.hasColl(x3, y2));
                } else {
                    var91 = false;
                }
                var var31: Bool;
                if (var91) {
                    var owner4: Entity;
                    owner4 = this.owner;
                    var var94: LevelMap = (owner4._level == null ? null : owner4._level.map);
                    var x4: Int;
                    x4 = item2.x;
                    var var99: Int;
                    var99 = item2.y + 1;
                    var31 = var94.hasColl(x4, var99);
                } else {
                    var31 = false;
                }
                var116 = !var31;
            } else {
                var116 = false;
            }
            if (var116) {
                dh.all[var48].out = true;
            }
        }
        var dhElementsCount2: Int = dh.elementsCount;
        for (var126 in 0...dhElementsCount2) {
            if (!dh.all[var126].out) {
                var item3: h2d.col.IPoint;
                item3 = dh.all[var126].item;
                var aTarget2: Entity;
                aTarget2 = (cast this.owner : en.Mob).aTarget;
                var var143: Float;
                var143 = aTarget2.cx + aTarget2.xr;
                var var149: Float;
                var149 = aTarget2.cy + aTarget2.yr - 0.020833333333333332 * aTarget2.hei;
                var var153: Float;
                var153 = item3.x + 0.5;
                var var156: Float;
                var156 = item3.y + 0.5;
                var var159: tool.DecisionHelper.DecisionElement;
                var159 = dh.all[var126];
                var159.score += -Math.sqrt((var143 - var153) * (var143 - var153) + (var149 - var156) * (var149 - var156));
            }
        }
        var dhElementsCount3: Int = dh.elementsCount;
        for (var172 in 0...dhElementsCount3) {
            if (!dh.all[var172].out) {
                var item4: h2d.col.IPoint;
                item4 = dh.all[var172].item;
                var aTarget3: Entity;
                aTarget3 = (cast this.owner : en.Mob).aTarget;
                var var192: Float;
                var192 = aTarget3.cx + aTarget3.xr;
                var var200: Float;
                var200 = aTarget3.cy + aTarget3.yr - 0.020833333333333332 * aTarget3.hei;
                var var204: Float;
                var204 = item4.x + 0.5;
                var var208: Float;
                var208 = item4.y + 0.5;
                var var211: tool.DecisionHelper.DecisionElement;
                var211 = dh.all[var172];
                var211.score += (Math.sqrt((var192 - var204) * (var192 - var204) + (var200 - var208) * (var200 - var208)) > 4.0 ? 5.0 : 0.0);
            }
        }
        var dhElementsCount4: Int = dh.elementsCount;
        for (var228 in 0...dhElementsCount4) {
            if (!dh.all[var228].out) {
                var item5: h2d.col.IPoint;
                item5 = dh.all[var228].item;
                var owner5: Entity;
                owner5 = this.owner;
                var var244: LevelMap = (owner5._level == null ? null : owner5._level.map);
                var var248: tool.DecisionHelper.DecisionElement;
                var248 = dh.all[var228];
                var248.score += (var244.platformGrid[item5.x + (item5.y + 1) * var244.wid] != this.owner.get_pf() ? 3.0 : 0.0);
            }
        }
        var dhElementsCount5: Int = dh.elementsCount;
        for (var268 in 0...dhElementsCount5) {
            if (!dh.all[var268].out) {
                var item6: h2d.col.IPoint;
                item6 = dh.all[var268].item;
                var owner6: Entity;
                owner6 = this.owner;
                var var284: LevelMap = (owner6._level == null ? null : owner6._level.map);
                var var288: tool.DecisionHelper.DecisionElement;
                var288 = dh.all[var268];
                var288.score += (var284.platformGrid[item6.x + (item6.y + 1) * var284.wid] == (cast this.owner : en.Mob).aTarget.get_pf() ? 10.0 : 0.0);
            }
        }
        var dhElementsCount6: Int = dh.elementsCount;
        for (var312 in 0...dhElementsCount6) {
            if (!dh.all[var312].out) {
                dh.all[var312].item;
                var var328: tool.DecisionHelper.DecisionElement;
                var328 = dh.all[var312];
                var328.score += Math.random();
            }
        }
        return cast dh.getBest();
    }

    public dynamic function onExecuteSucceed(): Void {
    }

    public override dynamic function dynOnExecute(ratio: Float): Void {
        this.defaultOnExecute(ratio);
    }

    public dynamic function listAlikes(): Array<Dynamic> {
        return null;
    }

    public dynamic function onJumpChargeStartCallback(): Void {
    }

    public dynamic function onJumpEndCallback(): Void {
    }

    public dynamic function onJumpEnd(): Void {
        this.owner.setPosPixel(this.jumpData.jumpTo.x, this.jumpData.jumpTo.y);
        var owner4: Entity = this.owner;
        var var101: Float = 0.15 * this.owner.dir;
        if (owner4.life > 0 && !owner4.destroyed) {
            var var103: Int = (var101 > 0.0 ? 1 : -1);
            var var111: Float = 0.5 + (owner4.dx + owner4.bdx + (var101 < 0.0 ? -var101 : var101)) * 5.0;
            var var113: Float;
            if (owner4.get_pf() == null) {
                var113 = 0.0;
            } else {
                var var117: Float;
                var117 = owner4.cx + owner4.xr;
                var var119: Int;
                if (var103 == -1) {
                    var119 = owner4.get_pf().left;
                } else {
                    var pf: Platform;
                    pf = owner4.get_pf();
                    var119 = pf.left + pf.wid - 1 + 1;
                }
                var var126: Float;
                var126 = var117 - var119;
                var113 = (var126 < 0.0 ? -var126 : var126);
            }
            if (var111 < var113) {
                owner4.bump(var101, 0.0, true);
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
            var var189: tool.Team = owner5._team;
            e = var189.opponentsIterator.reset(var189);
        }
        while (e.hasNext()) {
            var e1: Entity = e.next();
            var owner3: Entity = this.owner;
            var var42: Bool;
            if (e1.canBeHitBy(this.owner)) {
                var owner2: Entity = this.owner;
                var var195: Float;
                if (e1 == null) {
                    var195 = 99999.0;
                } else {
                    var var197: Float;
                    if (e1 == null) {
                        var197 = 99999.0;
                    } else {
                        var cx2: Int;
                        cx2 = owner2.cx;
                        var cx3: Float;
                        cx3 = owner2.cx;
                        var xr2: Float;
                        xr2 = owner2.xr;
                        var var202: Float;
                        var202 = cx3 + owner2.xr;
                        var e1Cx: Int;
                        e1Cx = e1.cx;
                        var e1Cx2: Float;
                        e1Cx2 = e1.cx;
                        var e1Xr: Float;
                        e1Xr = e1.xr;
                        var var207: Float;
                        var207 = var202 - (e1Cx2 + e1.xr);
                        var cy2: Int;
                        cy2 = owner2.cy;
                        var cy3: Float;
                        cy3 = owner2.cy;
                        var yr2: Float;
                        yr2 = owner2.yr;
                        var var211: Float;
                        var211 = cy3 + owner2.yr;
                        var hei2: Float;
                        hei2 = owner2.hei;
                        var var214: Float;
                        var214 = var211 - 0.020833333333333332 * owner2.hei;
                        var e1Cy: Int;
                        e1Cy = e1.cy;
                        var e1Cy2: Float;
                        e1Cy2 = e1.cy;
                        var e1Yr: Float;
                        e1Yr = e1.yr;
                        var var218: Float;
                        var218 = e1Cy2 + e1.yr;
                        var e1Hei: Float;
                        e1Hei = e1.hei;
                        var var220: Float;
                        var220 = var218 - 0.020833333333333332 * e1.hei;
                        var197 = var207 * var207 + (var214 - var220) * (var214 - var220);
                    }
                    var195 = Math.sqrt(var197);
                }
                var42 = var195 <= 4.0;
            } else {
                var42 = false;
            }
            var var260: Bool;
            if (var42) {
                var owner6: Entity = this.owner;
                var var49: Bool;
                if (!Std.is(e1, en.inter.Door) && !Std.is(e1, en.active.EtheralDoorSocle)) {
                    var49 = false;
                } else {
                    var var47: LevelMap = (owner6._level == null ? null : owner6._level.map);
                    var e1Cx3: Int;
                    e1Cx3 = e1.cx;
                    var e1Cy3: Int;
                    e1Cy3 = e1.cy;
                    if (e1Cx3 >= 0 && e1Cx3 < var47.wid && e1Cy3 >= 0 && e1Cy3 < var47.hei) {
                        var wid2: Int;
                        wid2 = var47.wid;
                        var49 = var47.collisions[e1Cx3 + e1Cy3 * var47.wid] & 1 != 0;
                    } else {
                        var49 = true;
                    }
                }
                if (var49) {
                    var e1Cx4: Int;
                    e1Cx4 = e1.cx;
                    var var249: Int;
                    var249 = e1.cx - 1;
                    var e1Cy4: Int;
                    e1Cy4 = e1.cy;
                    var260 = owner6.sightCheckCase(var249, e1.cy, false, null) || owner6.sightCheckCase(e1.cx + 1, e1.cy, false, null);
                } else {
                    var cx4: Int;
                    cx4 = owner6.cx;
                    var cx5: Float;
                    cx5 = owner6.cx;
                    var xr3: Float;
                    xr3 = owner6.xr;
                    var var269: Int;
                    var269 = Std.int((cx5 + owner6.xr) * 24.0 / 24.0);
                    var cy4: Int;
                    cy4 = owner6.cy;
                    var cy5: Float;
                    cy5 = owner6.cy;
                    var yr3: Float;
                    yr3 = owner6.yr;
                    var var275: Float;
                    var275 = (cy5 + owner6.yr) * 24.0;
                    var hei3: Float;
                    hei3 = owner6.hei;
                    var var282: Int;
                    var282 = Std.int((var275 - owner6.hei * 0.5) / 24.0);
                    var e1Cx5: Int;
                    e1Cx5 = e1.cx;
                    var e1Cx6: Float;
                    e1Cx6 = e1.cx;
                    var e1Xr2: Float;
                    e1Xr2 = e1.xr;
                    var var291: Int;
                    var291 = Std.int((e1Cx6 + e1.xr) * 24.0 / 24.0);
                    var e1Cy5: Int;
                    e1Cy5 = e1.cy;
                    var e1Cy6: Float;
                    e1Cy6 = e1.cy;
                    var e1Yr2: Float;
                    e1Yr2 = e1.yr;
                    var var297: Float;
                    var297 = (e1Cy6 + e1.yr) * 24.0;
                    var e1Hei2: Float;
                    e1Hei2 = e1.hei;
                    var var304: Int;
                    var304 = Std.int((var297 - e1.hei * 0.5) / 24.0);
                    if (null != null) {
                        var var305: Int;
                        var305 = var269;
                        var var56: Int;
                        var56 = var282;
                        var var57: Int;
                        var57 = var291;
                        var var58: Int;
                        var58 = var304;
                        var var307: LevelMap = (owner6._level == null ? null : owner6._level.map);
                        var var50: LevelMap;
                        var var64: Bool;
                        if (var269 >= 0 && var269 < var307.wid && var282 >= 0 && var282 < var307.hei) {
                            var var326: Bool;
                            if (var269 >= 0 && var269 < var307.wid && var282 >= 0 && var282 < var307.hei) {
                                var wid3: Int;
                                wid3 = var307.wid;
                                var326 = var307.collisions[var269 + var282 * var307.wid] & 1 != 0;
                            } else {
                                var326 = true;
                            }
                            if (var326) {
                                var wid5: Int;
                                wid5 = var307.wid;
                                if (var307.collisions[var269 + var282 * var307.wid] & 4 == 0) {
                                    if (false) {
                                        if (owner6._level == null) {
                                            var50 = null;
                                        } else {
                                            var50 = owner6._level.map;
                                        }
                                        if (var269 >= 0 && var269 < var50.wid && var282 >= 0 && var282 < var50.hei) {
                                            if (var50.collisions[var269 + var282 * var50.wid] & 8 != 0) {
                                                if (var50.hasColl(var269, var282 + 1)) {
                                                    var64 = var269 >= 0 && var269 < var50.wid && var282 - 1 >= 0 && var282 - 1 < var50.hei && var50.collisions[var269 + (var282 - 1) * var50.wid] & 512 != 0;
                                                } else {
                                                    var64 = true;
                                                }
                                            } else {
                                                var64 = false;
                                            }
                                        } else {
                                            var64 = false;
                                        }
                                    } else {
                                        var64 = false;
                                    }
                                } else {
                                    var64 = true;
                                }
                            } else {
                                var64 = true;
                            }
                        } else {
                            if (false) {
                                if (owner6._level == null) {
                                    var50 = null;
                                } else {
                                    var50 = owner6._level.map;
                                }
                                if (var269 >= 0 && var269 < var50.wid && var282 >= 0 && var282 < var50.hei) {
                                    if (var50.collisions[var269 + var282 * var50.wid] & 8 != 0) {
                                        if (var50.hasColl(var269, var282 + 1)) {
                                            var64 = var269 >= 0 && var269 < var50.wid && var282 - 1 >= 0 && var282 - 1 < var50.hei && var50.collisions[var269 + (var282 - 1) * var50.wid] & 512 != 0;
                                        } else {
                                            var64 = true;
                                        }
                                    } else {
                                        var64 = false;
                                    }
                                } else {
                                    var64 = false;
                                }
                            } else {
                                var64 = false;
                            }
                        }
                        var var66: Bool;
                        if (!var64) {
                            var var393: LevelMap = (owner6._level == null ? null : owner6._level.map);
                            var var395: Int;
                            var395 = cast(null, Int);
                            var wid6: Int;
                            wid6 = var393.wid;
                            var var398: Int;
                            var398 = var269 + var282 * var393.wid;
                            if (var398 >= var393.fastSpots.length) {
                                var66 = false;
                            } else {
                                var fastSpots2: Array<SpotFlags>;
                                fastSpots2 = cast var393.fastSpots;
                                var var67: SpotFlags;
                                var67 = var393.fastSpots[var398];
                                if (var67 != null && (var395 > 31 ? var67.high : var67.low) & 1 << var395 != 0) { var66 = true; } else { var66 = false; }
                            }
                        } else {
                            var66 = true;
                        }
                        var var521: Bool;
                        if (var66) {
                            var var411: LevelMap = (owner6._level == null ? null : owner6._level.map);
                            var var62: LevelMap;
                            var var69: Bool;
                            if (var291 >= 0 && var291 < var411.wid && var304 >= 0 && var304 < var411.hei) {
                                var var433: Bool;
                                if (var291 >= 0 && var291 < var411.wid && var304 >= 0 && var304 < var411.hei) {
                                    var wid7: Int;
                                    wid7 = var411.wid;
                                    var433 = var411.collisions[var291 + var304 * var411.wid] & 1 != 0;
                                } else {
                                    var433 = true;
                                }
                                if (var433) {
                                    var wid8: Int;
                                    wid8 = var411.wid;
                                    if (var411.collisions[var291 + var304 * var411.wid] & 4 == 0) {
                                        if (false) {
                                            if (owner6._level == null) {
                                                var62 = null;
                                            } else {
                                                var62 = owner6._level.map;
                                            }
                                            if (var291 >= 0 && var291 < var62.wid && var304 >= 0 && var304 < var62.hei) {
                                                if (var62.collisions[var291 + var304 * var62.wid] & 8 != 0) {
                                                    if (var62.hasColl(var291, var304 + 1)) {
                                                        var69 = var291 >= 0 && var291 < var62.wid && var304 - 1 >= 0 && var304 - 1 < var62.hei && var62.collisions[var291 + (var304 - 1) * var62.wid] & 512 != 0;
                                                    } else {
                                                        var69 = true;
                                                    }
                                                } else {
                                                    var69 = false;
                                                }
                                            } else {
                                                var69 = false;
                                            }
                                        } else {
                                            var69 = false;
                                        }
                                    } else {
                                        var69 = true;
                                    }
                                } else {
                                    var69 = true;
                                }
                            } else {
                                if (false) {
                                    if (owner6._level == null) {
                                        var62 = null;
                                    } else {
                                        var62 = owner6._level.map;
                                    }
                                    if (var291 >= 0 && var291 < var62.wid && var304 >= 0 && var304 < var62.hei) {
                                        if (var62.collisions[var291 + var304 * var62.wid] & 8 != 0) {
                                            if (var62.hasColl(var291, var304 + 1)) {
                                                var69 = var291 >= 0 && var291 < var62.wid && var304 - 1 >= 0 && var304 - 1 < var62.hei && var62.collisions[var291 + (var304 - 1) * var62.wid] & 512 != 0;
                                            } else {
                                                var69 = true;
                                            }
                                        } else {
                                            var69 = false;
                                        }
                                    } else {
                                        var69 = false;
                                    }
                                } else {
                                    var69 = false;
                                }
                            }
                            var var70: Bool;
                            if (!var69) {
                                var var502: LevelMap = (owner6._level == null ? null : owner6._level.map);
                                var var504: Int;
                                var504 = cast(null, Int);
                                var wid9: Int;
                                wid9 = var502.wid;
                                var var507: Int;
                                var507 = var291 + var304 * var502.wid;
                                if (var507 >= var502.fastSpots.length) {
                                    var70 = false;
                                } else {
                                    var fastSpots3: Array<SpotFlags>;
                                    fastSpots3 = cast var502.fastSpots;
                                    var var512: SpotFlags;
                                    var512 = var502.fastSpots[var507];
                                    if (var512 != null && (var504 > 31 ? var512.high : var512.low) & 1 << var504 != 0) { var70 = true; } else { var70 = false; }
                                }
                            } else {
                                var70 = true;
                            }
                            var521 = !var70;
                        } else {
                            var521 = true;
                        }
                        if (var521) {
                            var260 = false;
                        } else {
                            var var524: Int;
                            var524 = var304 - var282;
                            var var525: Int;
                            var525 = var291 - var269;
                            var var527: Int;
                            var527 = (var524 < 0 ? -var524 : var524);
                            var var529: Int;
                            var529 = (var525 < 0 ? -var525 : var525);
                            var var530: Bool;
                            var530 = var527 > var529;
                            if (var527 > var529) {
                                var305 = var282;
                                var56 = var269;
                                var57 = var304;
                                var58 = var291;
                            }
                            if (var57 < var305) {
                                var var531: Int;
                                var531 = var305;
                                var305 = var57;
                                var57 = var531;
                                var var532: Int;
                                var532 = var56;
                                var56 = var58;
                                var58 = var532;
                            }
                            var var533: Int;
                            var533 = var57 - var305;
                            var var534: Int;
                            var534 = var58 - var56;
                            var var536: Int;
                            var var536T: Int = (var534 < 0 ? -var534 : var534);
                            var536 = Math.floor(var536T);
                            var var540: Int;
                            var540 = Math.floor(var533 / 2.0);
                            var var74: Int;
                            var74 = var56;
                            var var75: Int;
                            var75 = (var56 < var58 ? 1 : -1);
                            var var541: Bool;
                            var541 = true;
                            if (var530) {
                                var var77: Int;
                                var77 = var57 + 1;
                                for (var542 in var305...var77) {
                                    var var544: LevelMap = (owner6._level == null ? null : owner6._level.map);
                                    var var577: LevelMap;
                                    var var83: Bool;
                                    if (var74 >= 0 && var74 < var544.wid && var542 >= 0 && var542 < var544.hei) {
                                        var var563: Bool;
                                        if (var74 >= 0 && var74 < var544.wid && var542 >= 0 && var542 < var544.hei) {
                                            var wid4: Int;
                                            wid4 = var544.wid;
                                            var563 = var544.collisions[var74 + var542 * var544.wid] & 1 != 0;
                                        } else {
                                            var563 = true;
                                        }
                                        if (var563) {
                                            var wid10: Int;
                                            wid10 = var544.wid;
                                            if (var544.collisions[var74 + var542 * var544.wid] & 4 == 0) {
                                                if (false) {
                                                    if (owner6._level == null) {
                                                        var577 = null;
                                                    } else {
                                                        var577 = owner6._level.map;
                                                    }
                                                    if (var74 >= 0 && var74 < var577.wid && var542 >= 0 && var542 < var577.hei) {
                                                        if (var577.collisions[var74 + var542 * var577.wid] & 8 != 0) {
                                                            if (var577.hasColl(var74, var542 + 1)) {
                                                                var83 = var74 >= 0 && var74 < var577.wid && var542 - 1 >= 0 && var542 - 1 < var577.hei && var577.collisions[var74 + (var542 - 1) * var577.wid] & 512 != 0;
                                                            } else {
                                                                var83 = true;
                                                            }
                                                        } else {
                                                            var83 = false;
                                                        }
                                                    } else {
                                                        var83 = false;
                                                    }
                                                } else {
                                                    var83 = false;
                                                }
                                            } else {
                                                var83 = true;
                                            }
                                        } else {
                                            var83 = true;
                                        }
                                    } else {
                                        if (false) {
                                            if (owner6._level == null) {
                                                var577 = null;
                                            } else {
                                                var577 = owner6._level.map;
                                            }
                                            if (var74 >= 0 && var74 < var577.wid && var542 >= 0 && var542 < var577.hei) {
                                                if (var577.collisions[var74 + var542 * var577.wid] & 8 != 0) {
                                                    if (var577.hasColl(var74, var542 + 1)) {
                                                        var83 = var74 >= 0 && var74 < var577.wid && var542 - 1 >= 0 && var542 - 1 < var577.hei && var577.collisions[var74 + (var542 - 1) * var577.wid] & 512 != 0;
                                                    } else {
                                                        var83 = true;
                                                    }
                                                } else {
                                                    var83 = false;
                                                }
                                            } else {
                                                var83 = false;
                                            }
                                        } else {
                                            var83 = false;
                                        }
                                    }
                                    var var85: Bool;
                                    if (!var83) {
                                        var var631: LevelMap = (owner6._level == null ? null : owner6._level.map);
                                        var var633: Int;
                                        var633 = cast(null, Int);
                                        var wid11: Int;
                                        wid11 = var631.wid;
                                        var var636: Int;
                                        var636 = var74 + var542 * var631.wid;
                                        if (var636 >= var631.fastSpots.length) {
                                            var85 = false;
                                        } else {
                                            var fastSpots4: Array<SpotFlags>;
                                            fastSpots4 = cast var631.fastSpots;
                                            var var641: SpotFlags;
                                            var641 = var631.fastSpots[var636];
                                            if (var641 != null && (var633 > 31 ? var641.high : var641.low) & 1 << var633 != 0) { var85 = true; } else { var85 = false; }
                                        }
                                    } else {
                                        var85 = true;
                                    }
                                    if (!var85) {
                                        var541 = false;
                                        break;
                                    }
                                    var var651: Int;
                                    var651 = var540 - var536;
                                    var540 = var651;
                                    if (var651 < 0) {
                                        var74 += var75;
                                        var540 += var533;
                                    }
                                }
                            } else {
                                var var657: Int;
                                var657 = var57 + 1;
                                for (var658 in var305...var657) {
                                    var var660: LevelMap = (owner6._level == null ? null : owner6._level.map);
                                    var var696: LevelMap;
                                    var var751: Bool;
                                    if (var658 >= 0 && var658 < var660.wid && var74 >= 0 && var74 < var660.hei) {
                                        var var682: Bool;
                                        if (var658 >= 0 && var658 < var660.wid && var74 >= 0 && var74 < var660.hei) {
                                            var wid12: Int;
                                            wid12 = var660.wid;
                                            var682 = var660.collisions[var658 + var74 * var660.wid] & 1 != 0;
                                        } else {
                                            var682 = true;
                                        }
                                        if (var682) {
                                            var wid13: Int;
                                            wid13 = var660.wid;
                                            if (var660.collisions[var658 + var74 * var660.wid] & 4 == 0) {
                                                if (false) {
                                                    if (owner6._level == null) {
                                                        var696 = null;
                                                    } else {
                                                        var696 = owner6._level.map;
                                                    }
                                                    if (var658 >= 0 && var658 < var696.wid && var74 >= 0 && var74 < var696.hei) {
                                                        if (var696.collisions[var658 + var74 * var696.wid] & 8 != 0) {
                                                            if (var696.hasColl(var658, var74 + 1)) {
                                                                var751 = var658 >= 0 && var658 < var696.wid && var74 - 1 >= 0 && var74 - 1 < var696.hei && var696.collisions[var658 + (var74 - 1) * var696.wid] & 512 != 0;
                                                            } else {
                                                                var751 = true;
                                                            }
                                                        } else {
                                                            var751 = false;
                                                        }
                                                    } else {
                                                        var751 = false;
                                                    }
                                                } else {
                                                    var751 = false;
                                                }
                                            } else {
                                                var751 = true;
                                            }
                                        } else {
                                            var751 = true;
                                        }
                                    } else {
                                        if (false) {
                                            if (owner6._level == null) {
                                                var696 = null;
                                            } else {
                                                var696 = owner6._level.map;
                                            }
                                            if (var658 >= 0 && var658 < var696.wid && var74 >= 0 && var74 < var696.hei) {
                                                if (var696.collisions[var658 + var74 * var696.wid] & 8 != 0) {
                                                    if (var696.hasColl(var658, var74 + 1)) {
                                                        var751 = var658 >= 0 && var658 < var696.wid && var74 - 1 >= 0 && var74 - 1 < var696.hei && var696.collisions[var658 + (var74 - 1) * var696.wid] & 512 != 0;
                                                    } else {
                                                        var751 = true;
                                                    }
                                                } else {
                                                    var751 = false;
                                                }
                                            } else {
                                                var751 = false;
                                            }
                                        } else {
                                            var751 = false;
                                        }
                                    }
                                    var var761: Bool;
                                    if (!var751) {
                                        var var753: LevelMap = (owner6._level == null ? null : owner6._level.map);
                                        var var755: Int;
                                        var755 = cast(null, Int);
                                        var wid14: Int;
                                        wid14 = var753.wid;
                                        var var758: Int;
                                        var758 = var658 + var74 * var753.wid;
                                        if (var758 >= var753.fastSpots.length) {
                                            var761 = false;
                                        } else {
                                            var fastSpots5: Array<SpotFlags>;
                                            fastSpots5 = cast var753.fastSpots;
                                            var var764: SpotFlags;
                                            var764 = var753.fastSpots[var758];
                                            if (var764 != null && (var755 > 31 ? var764.high : var764.low) & 1 << var755 != 0) { var761 = true; } else { var761 = false; }
                                        }
                                    } else {
                                        var761 = true;
                                    }
                                    if (!var761) {
                                        var541 = false;
                                        break;
                                    }
                                    var var774: Int;
                                    var774 = var540 - var536;
                                    var540 = var774;
                                    if (var774 < 0) {
                                        var74 += var75;
                                        var540 += var533;
                                    }
                                }
                            }
                            var260 = var541;
                        }
                    } else {
                        var var778: Int;
                        var778 = var269;
                        var var779: Int;
                        var779 = var282;
                        var var780: Int;
                        var780 = var291;
                        var var781: Int;
                        var781 = var304;
                        var var86: ((Int, Int) -> Bool) = (false ? owner6.isPositionEmptyWithoutOneWay : owner6.isPositionEmpty);
                        if (var86(var269, var282) && var86(var291, var304)) {
                            var var785: Int;
                            var785 = var304 - var282;
                            var var786: Int;
                            var786 = var291 - var269;
                            var var788: Int;
                            var788 = (var785 < 0 ? -var785 : var785);
                            var var790: Int;
                            var790 = (var786 < 0 ? -var786 : var786);
                            var var791: Bool;
                            var791 = var788 > var790;
                            if (var788 > var790) {
                                var778 = var282;
                                var779 = var269;
                                var780 = var304;
                                var781 = var291;
                            }
                            if (var780 < var778) {
                                var var792: Int;
                                var792 = var778;
                                var778 = var780;
                                var780 = var792;
                                var var793: Int;
                                var793 = var779;
                                var779 = var781;
                                var781 = var793;
                            }
                            var var794: Int;
                            var794 = var780 - var778;
                            var var795: Int;
                            var795 = var781 - var779;
                            var var799: Int;
                            var var799T: Int = (var795 < 0 ? -var795 : var795);
                            var799 = Math.floor(var799T);
                            var var803: Int;
                            var803 = Math.floor(var794 / 2.0);
                            var var804: Int;
                            var804 = var779;
                            var var805: Int;
                            var805 = (var779 < var781 ? 1 : -1);
                            var var806: Bool;
                            var806 = true;
                            if (var791) {
                                var var809: Int;
                                var809 = var780 + 1;
                                for (var810 in var778...var809) {
                                    if (!var86(var804, var810)) {
                                        var806 = false;
                                        break;
                                    }
                                    var var813: Int;
                                    var813 = var803 - var799;
                                    var803 = var813;
                                    if (var813 < 0) {
                                        var804 += var805;
                                        var803 += var794;
                                    }
                                }
                            } else {
                                var var819: Int;
                                var819 = var780 + 1;
                                for (var820 in var778...var819) {
                                    if (!var86(var820, var804)) {
                                        var806 = false;
                                        break;
                                    }
                                    var var823: Int;
                                    var823 = var803 - var799;
                                    var803 = var823;
                                    if (var823 < 0) {
                                        var804 += var805;
                                        var803 += var794;
                                    }
                                }
                            }
                            var260 = var806;
                        } else {
                            var260 = false;
                        }
                    }
                }
            } else {
                var260 = false;
            }
            var var843: Bool;
            if (var260) {
                var e1Affects: Array<Dynamic> = e1.affects;
                if (e1.affects[3].length <= 0) {
                    var owner7: Entity;
                    owner7 = this.owner;
                    var owner8: en.Mob;
                    owner8 = (cast this.owner : en.Mob);
                    if (owner8._infos == null) {
                        var mobById: haxe.ds.StringMap<Dynamic>;
                        mobById = Data.mob.byId;
                        var type2: String;
                        type2 = owner8.type;
                        owner8._infos = mobById.get(owner8.type);
                    }
                    var var840: { var active: Bool; @:optional var blueprints: Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>; var canBeElite: Bool; @:optional var colorSwaps: Array<DynElem>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<DynElem>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<{ var tag: String; }>; @:optional var name: String; @:optional var newSkill: Array<{ var area: Array<{ var direction: String; var offsetCase: { var x: Float; var y: Float; }; var shape: String; var size: { var x: Float; var y: Float; }; var triggerParams: { var customId: String; var delay: Float; @:optional var noAttack: Null<Bool>; @:optional var noAutoHit: Null<Bool>; @:optional var noDamage: Null<Bool>; @:optional var noTrigger: Null<Bool>; }; }>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<{ var effects: { var bump: { var x: Float; var y: Float; }; var cautiousBump: { var x: Float; var y: Float; }; @:optional var stun: Null<Float>; }; var target: String; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var fx: Array<{ var allocMode: String; var color: { @:optional var alpha: Null<Float>; @:optional var innerColor: Null<Int>; @:optional var outerColor: Null<Int>; }; var id: String; var playParams: { @:optional var loopDur: Null<Float>; @:optional var loopWhileTrigger: Null<Bool>; @:optional var speed: Null<Float>; }; var transform: { var offset: { var x: Float; var y: Float; }; var scale: { var x: Float; var y: Float; }; }; var trigger: String; var triggerParams: { var customId: String; var minMaxRatio: { var x: Float; var y: Float; }; var startFrame: Int; }; }>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<{ var collision: { @:optional var ignoreWalls: Null<Bool>; var pierce: Int; }; var movement: { @:optional var ang: Null<Float>; var rangeCase: Float; var spawnOffsetPixel: { var x: Float; var y: Float; }; var speed: Float; }; var spawnRepeat: { var angOffset: Float; var count: Int; @:optional var tick: Null<Float>; }; var sprite: String; var tail: { @:optional var color: Null<Int>; @:optional var lineAlpha: Null<Float>; @:optional var lineThickness: Null<Float>; var type: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; var type: String; }>; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var sfx: Array<{ var file: String; var sfxParams: { var fadeInOutDur: { var x: Float; var y: Float; }; @:optional var holdWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; @:optional var pitch: Null<Float>; @:optional var spatialized: Null<Bool>; @:optional var volume: Null<Float>; }; var sfxProps: { var alt: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var triggerFlags: Int; }>; @:optional var particles: Array<DynElem>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<{ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; var execAnim: String; @:optional var execAnimSpd: Null<Float>; var fxId: String; var hitFrame: Int; var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; var power: Dynamic; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; var sfxCharge: String; var sfxHit: String; var sfxRelease: String; }>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; };
                    var840 = owner8._infos;
                    var843 = owner8._infos.props.noContactAttack == false;
                } else {
                    var843 = false;
                }
            } else {
                var843 = false;
            }
            if (var843) {
                var infos2: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = this.infos;
                var infosProps: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; } = this.infos.props;
                var stunTime2: Null<Float> = infosProps.stunTime;
                e1.setAffectS(8, cast(infosProps.stunTime, Float));
                var owner9: Entity = this.owner;
                var infos3: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = this.infos;
                var infosProps2: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; } = this.infos.props;
                var bump2: Null<Float> = infosProps2.bump;
                var bump3: Float = cast(infosProps2.bump, Float);
                var var855: Int;
                if (e1 == null) {
                    var855 = owner9.dir;
                } else {
                    var cx6: Int;
                    cx6 = owner9.cx;
                    var cx7: Float;
                    cx7 = owner9.cx;
                    var xr4: Float;
                    xr4 = owner9.xr;
                    var var859: Float;
                    var859 = cx7 + owner9.xr;
                    var e1Cx7: Int;
                    e1Cx7 = e1.cx;
                    var e1Cx8: Float;
                    e1Cx8 = e1.cx;
                    var e1Xr3: Float;
                    e1Xr3 = e1.xr;
                    var855 = ((e1Cx8 + e1.xr) * 24.0 < var859 * 24.0 ? -1 : 1);
                }
                e1.bump(bump3 * var855, -0.1, null);
            }
        }
        this.onJumpEndCallback();
    }
}

class TeleJumpData implements hxbit.Serializable {
    public static var __clid: Int = hxbit.Serializer.registerClass(tool.skill.mobSkill.TeleJump.TeleJumpData);

    public var jumpFrom: tool.FPoint;
    public var jumpTo: tool.FPoint;
    public var jumpRatio: Float;
    public var jumpSpeed: Float;
    public var __uid: Int;

    public function new() {
        var var5: Int = hxbit.Serializer.SEQ << 24;
        this.__uid = var5 | (++hxbit.Serializer.UID);
    }

    public function getCLID(): Int {
        return tool.skill.mobSkill.TeleJump.TeleJumpData.__clid;
    }

    public function serialize(__ctx: hxbit.Serializer): Void {
        __ctx.addKnownRef(this.jumpFrom);
        __ctx.addKnownRef(this.jumpTo);
        var jumpRatio2: Float = this.jumpRatio;
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.size) < (@:privateAccess out2.pos) + 4) {
            (@:privateAccess out2.__expand(0));
        }
        if ((@:privateAccess out2.pos) & 3 == 0) {
            (@:privateAccess out2.b).setF32((@:privateAccess out2.pos), jumpRatio2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, jumpRatio2);
            ((@:privateAccess out2.b)).blit((@:privateAccess out2.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out2.pos += 4;
        var jumpSpeed2: Float = this.jumpSpeed;
        var out3: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out3.size) < (@:privateAccess out3.pos) + 4) {
            (@:privateAccess out3.__expand(0));
        }
        if ((@:privateAccess out3.pos) & 3 == 0) {
            (@:privateAccess out3.b).setF32((@:privateAccess out3.pos), jumpSpeed2);
        } else {
            var bytesAlignBuffer2: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer2.setF32(0, jumpSpeed2);
            ((@:privateAccess out3.b)).blit((@:privateAccess out3.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out3.pos += 4;
    }

    public function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = new hxbit.Schema();
        schema.fieldsNames.push("jumpFrom");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("tool.FPoint"));
        schema.fieldsNames.push("jumpTo");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("tool.FPoint"));
        schema.fieldsNames.push("jumpRatio");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("jumpSpeed");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.isFinal = hxbit.Serializer.isClassFinal(tool.skill.mobSkill.TeleJump.TeleJumpData.__clid);
        return schema;
    }

    public function unserializeInit(): Void {
    }

    public function unserialize(__ctx: hxbit.Serializer): Void {
        this.jumpFrom = (cast __ctx.getRef(tool.FPoint, tool.FPoint.__clid) : tool.FPoint);
        this.jumpTo = (cast __ctx.getRef(tool.FPoint, tool.FPoint.__clid) : tool.FPoint);
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.jumpRatio = float;
        var float2: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.jumpSpeed = float2;
    }
}
