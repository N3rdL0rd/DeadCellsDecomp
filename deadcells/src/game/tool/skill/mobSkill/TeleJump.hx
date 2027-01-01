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

    public override function initWithInfo(inf: Data.Mob_skill): Void {
        super.initWithInfo(inf);
        this.maxDistance = Std.int(cast(this.infos.props.distance, Float));
    }

    public function forceSetPoint(newX: Int, newY: Int): Void {
        this.point = { x: newX, y: newY };
    }

    public function defaultOnExecute(ratio: Float): Void {
        var dist: Float;
        var distSq: Float;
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
            owner4.dir = this.jumpData.jumpTo.x < (owner5.cx + owner5.xr) * 24.0 ? -1 : 1;
            for (e in this.listAlikes()) {
                var flag: Bool;
                if (e != this.owner && e.life > 0 && !e.destroyed) {
                    var owner6: Entity = this.owner;
                    if (e == null) {
                        dist = 99999.0;
                    } else {
                        if (e == null) {
                            distSq = 99999.0;
                        } else {
                            var heiScale: Float = 0.020833333333333332;
                            var dx: Float = owner6.cx + owner6.xr - (e.cx + e.xr);
                            var ownerCenterY: Float = owner6.cy + owner6.yr - heiScale * owner6.hei - (e.cy + e.yr - heiScale * e.hei);
                            distSq = dx * dx + ownerCenterY * ownerCenterY;
                        }
                        dist = Math.sqrt(distSq);
                    }
                    flag = dist <= 10.0;
                } else {
                    flag = false;
                }
                if (flag) {
                    var eCd: tool.Cooldown = e.cd;
                    eCd.setF("tJumpLock", cast(this.infos.props.lock, Float) * e.cd.baseFps, false);
                }
            }
            this.owner.setDepth(Const.DP_FOREGROUND);
            this.owner.spr.get_anim().stopWithStateAnims();
            var ownerCd: tool.Cooldown = this.owner.cd;
            ownerCd.setF("teleJumping", 99999.0 * this.owner.cd.baseFps, false);
            (cast this.owner : en.Mob).interruptRunningEliteSkills();
            super.playReleaseSfx(null, null);
            this.onExecuteSucceed();
        } else {
            super.interrupt();
            super.resetCoolDown();
        }
    }

    public function updateJump(): Void {
        if (!this.owner.cd.has("teleJumping") && !this.owner.cd.has("forceTelejump")) {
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
            this.owner.spr.get_anim().play(this.infos.chargeAnim, null, null).loop(null).setSpeed(cast(this.infos.chargeAnimSpd, Float));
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
                var levelMap: LevelMap = owner3.getLevelMap();
                var noColl: Bool;
                if (!(levelMap.hasColl(item2.x, item2.y - 1))) {
                    var owner2: Entity = me.owner;
                    var levelMap2: LevelMap = owner2.getLevelMap();
                    noColl = !(levelMap2.hasColl(item2.x, item2.y));
                } else {
                    noColl = false;
                }
                var hasColl: Bool;
                if (noColl) {
                    var owner4: Entity = me.owner;
                    var levelMap3: LevelMap = owner4.getLevelMap();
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
                var aTargetCellX: Float = aTarget2.cx + aTarget2.xr;
                var aTargetCenterY: Float = aTarget2.cy + aTarget2.yr - 0.020833333333333332 * aTarget2.hei;
                var value3: Float = item3.x + 0.5;
                var value4: Float = item3.y + 0.5;
                var all: tool.DecisionHelper.DecisionElement<Dynamic> = dh.all[i2];
                all.score += -Math.sqrt((aTargetCellX - value3) * (aTargetCellX - value3) + (aTargetCenterY - value4) * (aTargetCenterY - value4));
            }
        }
        for (i3 in 0...dh.elementsCount) {
            if (!dh.all[i3].out) {
                var item4: h2d.col.IPoint = untyped dh.all[i3].item;
                var aTarget3: Entity = (cast me.owner : en.Mob).aTarget;
                var aTargetCellX: Float = aTarget3.cx + aTarget3.xr;
                var aTargetCenterY: Float = aTarget3.cy + aTarget3.yr - 0.020833333333333332 * aTarget3.hei;
                var value7: Float = item4.x + 0.5;
                var value8: Float = item4.y + 0.5;
                var all2: tool.DecisionHelper.DecisionElement<Dynamic> = dh.all[i3];
                all2.score += (Math.sqrt((aTargetCellX - value7) * (aTargetCellX - value7) + (aTargetCenterY - value8) * (aTargetCenterY - value8)) > 4.0 ? 5.0 : 0.0);
            }
        }
        for (i4 in 0...dh.elementsCount) {
            if (!dh.all[i4].out) {
                var item5: h2d.col.IPoint = untyped dh.all[i4].item;
                var owner5: Entity = me.owner;
                var levelMap4: LevelMap = owner5.getLevelMap();
                var all3: tool.DecisionHelper.DecisionElement<Dynamic> = dh.all[i4];
                all3.score += (levelMap4.platformGrid[item5.x + (item5.y + 1) * levelMap4.wid] != me.owner.get_pf() ? 3.0 : 0.0);
            }
        }
        for (i5 in 0...dh.elementsCount) {
            if (!dh.all[i5].out) {
                var item6: h2d.col.IPoint = untyped dh.all[i5].item;
                var owner6: Entity = me.owner;
                var levelMap5: LevelMap = owner6.getLevelMap();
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
            var absDiff: Float;
            if (owner4.get_pf() == null) {
                absDiff = 0.0;
            } else {
                var ownerCellX: Float = owner4.cx + owner4.xr;
                var left: Int;
                if (n == -1) {
                    left = owner4.get_pf().left;
                } else {
                    var pf: Platform = owner4.get_pf();
                    left = pf.left + pf.wid - 1 + 1;
                }
                var diff: Float = ownerCellX - left;
                absDiff = (diff < 0.0 ? -diff : diff);
            }
            if (value2 < absDiff) {
                owner4.bump(value, 0.0, true);
            }
        }
        super.playHitSfx(null, null);
        var ownerCd: tool.Cooldown = this.owner.cd;
        ownerCd.unset("teleJumping");
        var ownerCd2: tool.Cooldown = this.owner.cd;
        ownerCd2.unset("forceTelejump");
        this.owner.setDepth(Const.DP_ROOM_MAIN);
        this.owner.collisionMode = CollisionMode.Normal;
        this.owner.hasGravity = true;
        this.owner.enableRepelling();
        super.startCooldown(null);
        (cast this.owner : en.Mob).lockAiS(this.infos.lockAiAfter);
        var ownerCd3: tool.Cooldown = this.owner.cd;
        ownerCd3.setF("land", this.infos.lockAiAfter * this.owner.cd.baseFps, false);
        var owner5: Entity = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner5._team == null) {
            e = null;
        } else {
            var team: tool.Team = owner5._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            var e: Entity = e.next();
            var flag: Bool;
            if (e.canBeHitBy(this.owner)) {
                var owner2: Entity = this.owner;
                var dist: Float;
                if (e == null) {
                    dist = 99999.0;
                } else {
                    var distSq: Float;
                    if (e == null) {
                        distSq = 99999.0;
                    } else {
                        var cx3: Float = owner2.cx;
                        var value8: Float = cx3 + owner2.xr;
                        var e1Cx2: Float = e.cx;
                        var value9: Float = value8 - (e1Cx2 + e.xr);
                        var cy3: Float = owner2.cy;
                        var value10: Float = cy3 + owner2.yr;
                        var value11: Float = value10 - 0.020833333333333332 * owner2.hei;
                        var e1Cy2: Float = e.cy;
                        var value12: Float = e1Cy2 + e.yr;
                        var value13: Float = value12 - 0.020833333333333332 * e.hei;
                        distSq = value9 * value9 + (value11 - value13) * (value11 - value13);
                    }
                    dist = Math.sqrt(distSq);
                }
                flag = dist <= 4.0;
            } else {
                flag = false;
            }
            var flag2: Bool;
            if (flag) {
                flag2 = this.owner.sightCheck(e, pickFlag);
            } else {
                flag2 = false;
            }
            var hasContactAttack: Bool;
            if (flag2) {
                if (e.affects[3].length <= 0) {
                    var owner8: en.Mob = (cast this.owner : en.Mob);
                    if (owner8._infos == null) {
                        var mobById: haxe.ds.StringMap<Dynamic> = Data.mob.byId;
                        owner8._infos = mobById.get(owner8.type);
                    }
                    hasContactAttack = owner8._infos.props.noContactAttack == false;
                } else {
                    hasContactAttack = false;
                }
            } else {
                hasContactAttack = false;
            }
            if (hasContactAttack) {
                var infosProps: Data.Mob_skill_props = this.infos.props;
                e.setAffectS(8, cast(infosProps.stunTime, Float));
                var owner9: Entity = this.owner;
                var infosProps2: Data.Mob_skill_props = this.infos.props;
                var bump: Float = cast(infosProps2.bump, Float);
                var dir: Int;
                if (e == null) {
                    dir = owner9.dir;
                } else {
                    var cx7: Float = owner9.cx;
                    var value16: Float = cx7 + owner9.xr;
                    var e1Cx8: Float = e.cx;
                    if ((e1Cx8 + e.xr) * 24.0 < value16 * 24.0) {
                        dir = -1;
                    } else {
                        dir = 1;
                    }
                }
                e.bump(bump * dir, -0.1, null);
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
