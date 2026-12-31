// This file has been completely decompiled.
package tool.weap;

import level.LevelMap;
import level.Platform;
import libs.heaps.HParticle;
import libs.heaps.slib.AnimManager;

class Trident extends tool.Cooldown.Weapon {
    public var hasBegunCharge: Bool;
    public var isDoingCharge: Bool;
    public var isCrit: Bool;
    public var canTurnNbLeft: Int;
    public var cancelByWeapon: Bool;
    public var stabbedEntity: Entity;

    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
        this.isDoingCharge = false;
        this.isCrit = false;
        this.canTurnNbLeft = 0;
        this.cancelByWeapon = false;
    }

    public function canInterruptCharge(): Bool {
        if (super.get_cycle() == 1 && this.hasBegunCharge) {
            return !this.owner.cd.has("lockTridentCharge");
        }
        return false;
    }

    public override function isReady(): Bool {
        if (!super.isReady()) {
            return this.canInterruptCharge();
        }
        return true;
    }

    public override function canStartChargeEarly(): Bool {
        if (!super.canStartChargeEarly()) {
            return this.canInterruptCharge();
        }
        return true;
    }

    public override function canCancel(): Bool {
        return super.get_cycle() == 1 && this.isDoingCharge || super.canCancel();
    }

    public override function allowTurnDuringCharge(): Bool {
        var canTurnFreely: Bool = super.get_cycle() != 1 || this.owner.cd.has("unlockTridentChargeLoad");
        var canTurnDuringCharge: Bool = this.canTurnNbLeft > 0 && !this.owner.cd.has("lockTridentChargeTurn");
        return (!canTurnFreely ? canTurnDuringCharge : true);
    }

    public override function onOwnerTurned(): Void {
        this.canTurnNbLeft--;
        var ownerCd: tool.Cooldown = this.owner.cd;
        var ownerCd2: tool.Cooldown = this.owner.cd;
        ownerCd.setF("lockTridentChargeTurn", cast(super.get_curSkillInf().props.aoeDuration, Float) * ownerCd2.baseFps, false);
    }

    public override function initSkill(idx: Int, chainInf: Rows.StrikeRow, s: tool.Weapon.WeaponSkill): Void {
        super.initSkill(idx, chainInf, s);
        if (idx == 1) {
            s.dynOnChargeStart = function(): Int {
        var animSpd3: Float;
        var stopOnLastFrame: AnimManager = this.owner.spr.get_anim().play(chainInf.props.altAnim, null, null).stopOnLastFrame();
        if (chainInf.animSpd != null) {
            var animSpd: Float = cast(chainInf.animSpd, Float);
            animSpd3 = (animSpd < 0.0 ? -animSpd : animSpd);
        } else {
            animSpd3 = 1.0;
        }
        var speed: Float = animSpd3 * s.getCastSpeed();
        if (!stopOnLastFrame.destroyed && stopOnLastFrame.stack.length > 0) {
            stopOnLastFrame.stack[stopOnLastFrame.stack.length - 1].speed = speed;
        }
        this.owner.cancelVelocities();
        var ownerYr: Float = this.owner.yr;
        if (ownerYr < 0.5) {
            var owner: en.Hero = this.owner;
            owner.cy -= 1;
            this.owner.yr = 1.0;
        }
        var ownerCd: tool.Cooldown = this.owner.cd;
        ownerCd.setF("unlockTridentChargeLoad", cast(chainInf.props.duration, Float) * this.owner.cd.baseFps, false);
        var ownerCd2: tool.Cooldown = this.owner.cd;
        ownerCd2.setF("lockTridentCharge", (cast(chainInf.props.duration, Float) + cast(chainInf.props.duration2, Float)) * this.owner.cd.baseFps, false);
        this.hasBegunCharge = true;
        this.isCrit = false;
        var this2: tool.weap.Trident = this;
        var propsCount: Int = cast(chainInf.props.count, Int);
        this2.canTurnNbLeft = propsCount;
        return propsCount;
    };
            s.dynOnCharging = function(r: Float) {
        if (cast(this.get_curSkillInf().props.duration, Float) / this.get_curSkillInf().charge < r) {
            this.doChargeAttack(r);
        }
    };
            var fn: ((Float) -> Bool) = function(r: Float): Bool {
        if (this.cancelByWeapon) {
            this.set_cycle(2);
        }
        this.hasBegunCharge = false;
        this.isDoingCharge = false;
        return false;
    };
            var fn2: ((Float) -> Void);
            fn2 = fn;
            s.dynOnInterrupt = fn2;
        }
    }

    public override function onExecute(): Bool {
        super.onExecute();
        if (super.get_cycle() == 0) {
            this.owner.cancelVelocities();
        } else {
            if (super.get_cycle() == 1) {
                this.hasBegunCharge = false;
                this.isDoingCharge = false;
                this.set_cycle(2);
                return false;
            }
        }
        this.owner._level.viewport.bumpDir(this.owner.dir, 0.5);
        if (super.get_cycle() != 1) {
            var owner2: en.Hero = this.owner;
            var ownerDir: Int = this.owner.dir;
            var propsBump: Float = cast(super.get_curSkillInf().props.bump, Float);
            var value: Float = ownerDir * propsBump;
            if (owner2.life > 0 && !owner2.destroyed) {
                var n: Int;
                n = (value > 0.0 ? 1 : -1);
                var value2: Float;
                value2 = 0.5 + (owner2.dx + owner2.bdx + (value < 0.0 ? -value : value)) * 5.0;
                var absDiff: Float;
                if (owner2.get_pf() == null) {
                    absDiff = 0.0;
                } else {
                    var ownerCellX: Float;
                    ownerCellX = owner2.cx + owner2.xr;
                    var left: Int;
                    if (n == -1) {
                        left = owner2.get_pf().left;
                    } else {
                        var pf: Platform;
                        pf = owner2.get_pf();
                        left = pf.left + pf.wid - 1 + 1;
                    }
                    var diff: Float;
                    diff = ownerCellX - left;
                    absDiff = (diff < 0.0 ? -diff : diff);
                }
                if (value2 < absDiff) {
                    (cast owner2 : Entity).bump(value, 0.0, true);
                }
            }
        }
        var anyHit: Bool = false;
        var owner3: en.Hero = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner3._team == null) {
            e = null;
        } else {
            var team: tool.Team = owner3._team;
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

    public override function set_cycle(v: Int): Int {
        if (v == 0) {
            super.stopCritFeedback();
        }
        this._cycle = v;
        return v;
    }

    public override function dynOnAttackAnim(s: tool.Weapon.WeaponSkill, cinf: Rows.StrikeRow): Void {
        if (super.get_cycle() == 1) {
            this.owner.spr.get_anim().stopWithStateAnims();
            return;
        }
        super.dynOnAttackAnim(s, cinf);
    }

    public override function hitFromWeapon(e: Entity, _cycle: Int = -1): Void {
        super.hitFromWeapon(e, _cycle);
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        if (super.get_cycle() == 2) {
            atk.setTag(2, true);
        }
        tool.atk.AttackUtils.hit(atk, e);
    }

    public override function tryToCancel(byWeapon: Bool): Bool {
        this.cancelByWeapon = byWeapon;
        return super.tryToCancel(byWeapon);
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        this.cancelByWeapon = false;
    }

    public function doChargeAttack(r: Float): Void {
        var curcycle: Int = super.get_cycle();
        this.set_cycle(1);
        var inf: Rows.StrikeRow = super.get_curSkillInf();
        this.isCrit = r > (cast(inf.props.duration, Float) + (1.0 - cast(inf.props.pct, Float)) * (inf.charge - cast(inf.props.duration, Float))) / inf.charge;
        if (this.isCrit && !this.critFeedback) {
            super.setCritFeedback(cast 99999);
        }
        if (!this.isDoingCharge) {
            this.owner.setAffectS(13, cast(super.get_curSkillInf().props.duration, Float));
            this.owner.setAffectS(80, cast(super.get_curSkillInf().props.duration, Float));
            var a: AnimManager;
            if (inf.animId != null) {
                a = this.owner.spr.get_anim().play(inf.animId, null, null).loop(null);
                var infAnimSpd2: Float;
                if (inf.animSpd != null) {
                    var infAnimSpd: Float = cast(inf.animSpd, Float);
                    infAnimSpd2 = (infAnimSpd < 0.0 ? -infAnimSpd : infAnimSpd);
                } else {
                    infAnimSpd2 = 1.0;
                }
                var speed: Float = infAnimSpd2 * super.get_curSkill().getCastSpeed();
                if (!a.destroyed && a.stack.length > 0) {
                    a.stack[a.stack.length - 1].speed = speed;
                }
            }
            this.owner.spr.get_anim().onEnterFrame = (indexFrame) -> {
        var levelMap: LevelMap;
        var levelMap2: LevelMap;
        var cx2: Int;
        var yr2: Float;
        var levelMap3: LevelMap;
        var groundYr: Float;
        var levelMap4: LevelMap;
        var n: Int;
        var n2: Int;
        var sprGroupName: String = this.owner.spr.groupName;
        var flag: Bool;
        if (sprGroupName == inf.animId && (indexFrame == 3 || indexFrame == 11)) {
            var owner3: en.Hero = this.owner;
            var flag2: Bool = owner3._level != null && (owner3._level == null ? null : owner3._level.map) != null && ((owner3._level == null ? null : owner3._level.map).hasColl(owner3.cx, owner3.cy + 1) && owner3.yr >= (owner3._level == null ? null : owner3._level.map).getGroundYr(owner3.cx, owner3.cy, owner3.xr, owner3.yr) && owner3.dy == 0.0 || !owner3.ignoreSlopes && Math.abs(owner3.dy) < 0.1 && ({ var slopeMap: LevelMap = (owner3._level == null ? null : owner3._level.map); var slopeX: Int = owner3.cx; var slopeY: Int = owner3.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
            flag = !flag2;
        } else {
            flag = false;
        }
        if (flag) {
            var owner4: en.Hero = this.owner;
            var owner2: en.Hero = this.owner;
            var p: HParticle = this.owner._level.fx.playAnimOld("fxAirDash", (owner4.cx + owner4.xr) * 24.0, (owner2.cy + owner2.yr) * 24.0 + 15.0, 1, 0.5, cast 1, true);
            p.a = 0.4;
            var pT: h2d.Tile = p.t;
            pT.dx = -Std.int(0.5 * pT.width);
            pT.dy = -Std.int(0.7 * pT.height);
            p.animXr = 0.5;
            p.animYr = 0.7;
        }
        return;
    };
            this.isDoingCharge = true;
        }
        var flag3: Bool;
        if (this.stabbedEntity != null) {
            var area: tool.Area = (this.areas != null ? this.areas[super.get_cycle()] : null);
            var stabbedEntity: Entity = this.stabbedEntity;
            if (stabbedEntity.life <= 0 || stabbedEntity.destroyed) {
                flag3 = false;
            } else {
                if (stabbedEntity.useRectHitbox) {
                    if (area.isCircle) {
                        var value: Float;
                        if (area.relativeTo == null) {
                            value = area.x;
                        } else {
                            var relativeTo2: Entity = area.relativeTo;
                            value = (relativeTo2.cx + relativeTo2.xr) * 24.0 + area.x * area.relativeTo.dir;
                        }
                        var flag4: Bool;
                        if (value >= (stabbedEntity.cx + stabbedEntity.xr) * 24.0 - stabbedEntity.radius - area.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                            var value2: Float;
                            if (area.relativeTo == null) {
                                value2 = area.x;
                            } else {
                                var relativeTo3: Entity = area.relativeTo;
                                value2 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + area.x * area.relativeTo.dir;
                            }
                            flag4 = value2 < (stabbedEntity.cx + stabbedEntity.xr) * 24.0 + stabbedEntity.radius + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            flag4 = false;
                        }
                        var flag5: Bool;
                        if (flag4) {
                            var value3: Float;
                            if (area.relativeTo == null) {
                                value3 = area.y;
                            } else {
                                if (area.relativeTo.affects[0].length > 0) {
                                    var relativeTo4: Entity = area.relativeTo;
                                    value3 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var relativeTo5: Entity = area.relativeTo;
                                    value3 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + area.y;
                                }
                            }
                            flag5 = value3 >= (stabbedEntity.cy + stabbedEntity.yr) * 24.0 - stabbedEntity.hei * 0.5 - stabbedEntity.hei * 0.5 - area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            flag5 = false;
                        }
                        if (flag5) {
                            var value4: Float;
                            if (area.relativeTo == null) {
                                value4 = area.y;
                            } else {
                                if (area.relativeTo.affects[0].length > 0) {
                                    var relativeTo6: Entity = area.relativeTo;
                                    value4 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var relativeTo7: Entity = area.relativeTo;
                                    value4 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + area.y;
                                }
                            }
                            flag3 = value4 < (stabbedEntity.cy + stabbedEntity.yr) * 24.0 - stabbedEntity.hei * 0.5 + stabbedEntity.hei * 0.5 + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            flag3 = false;
                        }
                    } else {
                        var value5: Float;
                        if (area.relativeTo == null) {
                            value5 = area.x;
                        } else {
                            var relativeTo8: Entity = area.relativeTo;
                            value5 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + area.x * area.relativeTo.dir;
                        }
                        var flag6: Bool;
                        if (value5 >= (stabbedEntity.cx + stabbedEntity.xr) * 24.0 - stabbedEntity.radius - area.widPx * 0.5) {
                            var value6: Float;
                            if (area.relativeTo == null) {
                                value6 = area.x;
                            } else {
                                var relativeTo9: Entity = area.relativeTo;
                                value6 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + area.x * area.relativeTo.dir;
                            }
                            flag6 = value6 < (stabbedEntity.cx + stabbedEntity.xr) * 24.0 + stabbedEntity.radius + area.widPx * 0.5;
                        } else {
                            flag6 = false;
                        }
                        var flag7: Bool;
                        if (flag6) {
                            var value7: Float;
                            if (area.relativeTo == null) {
                                value7 = area.y;
                            } else {
                                if (area.relativeTo.affects[0].length > 0) {
                                    var relativeTo10: Entity = area.relativeTo;
                                    value7 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var relativeTo11: Entity = area.relativeTo;
                                    value7 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + area.y;
                                }
                            }
                            flag7 = value7 >= (stabbedEntity.cy + stabbedEntity.yr) * 24.0 - stabbedEntity.hei * 0.5 - stabbedEntity.hei * 0.5 - area.heiPx * 0.5;
                        } else {
                            flag7 = false;
                        }
                        if (flag7) {
                            var value8: Float;
                            if (area.relativeTo == null) {
                                value8 = area.y;
                            } else {
                                if (area.relativeTo.affects[0].length > 0) {
                                    var relativeTo12: Entity = area.relativeTo;
                                    value8 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var relativeTo13: Entity = area.relativeTo;
                                    value8 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + area.y;
                                }
                            }
                            flag3 = value8 < (stabbedEntity.cy + stabbedEntity.yr) * 24.0 - stabbedEntity.hei * 0.5 + stabbedEntity.hei * 0.5 + area.heiPx * 0.5;
                        } else {
                            flag3 = false;
                        }
                    }
                } else {
                    if (area.isCircle) {
                        var value9: Float;
                        if (area.relativeTo == null) {
                            value9 = area.x;
                        } else {
                            var relativeTo14: Entity = area.relativeTo;
                            value9 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + area.x * area.relativeTo.dir;
                        }
                        var value10: Float;
                        if (area.relativeTo == null) {
                            value10 = area.y;
                        } else {
                            if (area.relativeTo.affects[0].length > 0) {
                                var relativeTo15: Entity = area.relativeTo;
                                value10 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                            } else {
                                var relativeTo16: Entity = area.relativeTo;
                                value10 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + area.y;
                            }
                        }
                        var stabbedEntityX: Float = (stabbedEntity.cx + stabbedEntity.xr) * 24.0;
                        var stabbedEntityCenterY: Float = (stabbedEntity.cy + stabbedEntity.yr) * 24.0 - stabbedEntity.hei * 0.5;
                        flag3 = (value9 - stabbedEntityX) * (value9 - stabbedEntityX) + (value10 - stabbedEntityCenterY) * (value10 - stabbedEntityCenterY) <= (area.widPx / 24.0 * 24.0 * 0.5 + stabbedEntity.radius) * (area.widPx / 24.0 * 24.0 * 0.5 + stabbedEntity.radius);
                    } else {
                        var value13: Float;
                        if (area.relativeTo == null) {
                            value13 = area.x;
                        } else {
                            var relativeTo17: Entity = area.relativeTo;
                            value13 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + area.x * area.relativeTo.dir;
                        }
                        var flag8: Bool;
                        if ((stabbedEntity.cx + stabbedEntity.xr) * 24.0 >= value13 - area.widPx * 0.5 - stabbedEntity.radius * 0.75) {
                            var value14: Float;
                            if (area.relativeTo == null) {
                                value14 = area.x;
                            } else {
                                var relativeTo18: Entity = area.relativeTo;
                                value14 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + area.x * area.relativeTo.dir;
                            }
                            flag8 = (stabbedEntity.cx + stabbedEntity.xr) * 24.0 < value14 + area.widPx * 0.5 + stabbedEntity.radius * 0.75;
                        } else {
                            flag8 = false;
                        }
                        var flag9: Bool;
                        if (flag8) {
                            var value15: Float;
                            if (area.relativeTo == null) {
                                value15 = area.y;
                            } else {
                                if (area.relativeTo.affects[0].length > 0) {
                                    var relativeTo19: Entity = area.relativeTo;
                                    value15 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var relativeTo20: Entity = area.relativeTo;
                                    value15 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + area.y;
                                }
                            }
                            flag9 = (stabbedEntity.cy + stabbedEntity.yr) * 24.0 - stabbedEntity.hei * 0.5 >= value15 - area.heiPx * 0.5 - stabbedEntity.radius * 0.75;
                        } else {
                            flag9 = false;
                        }
                        if (flag9) {
                            var value16: Float;
                            if (area.relativeTo == null) {
                                value16 = area.y;
                            } else {
                                if (area.relativeTo.affects[0].length > 0) {
                                    var relativeTo21: Entity = area.relativeTo;
                                    value16 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var relativeTo22: Entity = area.relativeTo;
                                    value16 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + area.y;
                                }
                            }
                            flag3 = (stabbedEntity.cy + stabbedEntity.yr) * 24.0 - stabbedEntity.hei * 0.5 < value16 + area.heiPx * 0.5 + stabbedEntity.radius * 0.75;
                        } else {
                            flag3 = false;
                        }
                    }
                }
            }
        } else {
            flag3 = false;
        }
        if (flag3) {
            var stabbedEntitySpeed: Float = this.stabbedEntity.bdx + this.stabbedEntity.dx;
            var owner5: en.Hero = this.owner;
            var value17: Float = cast(inf.props.speed, Float) * 1.3;
            var rpFactor2 = 1.0;
            var speedComboRun2: Float = owner5.speedComboRun;
            var spdComboKills2: Float = owner5.spdComboKills;
            var props2: { var coyoteTime: Float; var globalShieldRallyMalus: Float; var gravityFactor: Float; var heroLife: Float; var onHitGlobalShield: Float; var rallyLossPct: Float; var rallyLossTick: Float; var rallyPerHit: Float; var rallyPerHitCap: Float; var runSpd: Float; var speedComboClimb: Float; var speedComboDecayKills: Int; var speedComboDecayTime: Float; var speedComboMaxMobs: Float; var speedComboRoll: Float; var speedComboRun: Float; var unrallyableDamage: Float; } = owner5.get_infos().props;
            var value18: Float = (spdComboKills2 >= props2.speedComboMaxMobs ? 1.0 : (owner5.spdComboKills >= owner5.get_infos().props.speedComboMaxMobs * 0.5 ? 0.5 : 0.0));
            var value19: Float = rpFactor2 + speedComboRun2 * value18;
            var highestAffectValue: Float = (owner5.affects[116].length > 0 ? owner5.getHighestAffectValue(116) : 0.0);
            var value20: Float = value19 + highestAffectValue;
            var runSpeedOnTrap: Float = (owner5.affects[72].length > 0 ? owner5.runSpeedOnTrap : 0.0);
            var maxSpeed: Float = value17 * (value20 + runSpeedOnTrap + (owner5.affects[69].length > 0 ? 0.4 : 0.0) + (owner5.affects[71].length > 0 ? 0.2 : 0.0) + (owner5.affects[70].length > 0 ? 0.2 : 0.0) + owner5.activeSkillsManager.getRunSpeedMul());
            if (Math.abs(stabbedEntitySpeed) < maxSpeed) {
                this.owner.dx = stabbedEntitySpeed;
            } else {
                this.owner.dx = this.owner.dir * maxSpeed;
            }
        } else {
            var value21: Float = this.owner.dir * cast(inf.props.speed, Float);
            var owner6: en.Hero = this.owner;
            var rpFactor3 = 1.0;
            var speedComboRun3: Float = owner6.speedComboRun;
            var spdComboKills3: Float = owner6.spdComboKills;
            var props3: { var coyoteTime: Float; var globalShieldRallyMalus: Float; var gravityFactor: Float; var heroLife: Float; var onHitGlobalShield: Float; var rallyLossPct: Float; var rallyLossTick: Float; var rallyPerHit: Float; var rallyPerHitCap: Float; var runSpd: Float; var speedComboClimb: Float; var speedComboDecayKills: Int; var speedComboDecayTime: Float; var speedComboMaxMobs: Float; var speedComboRoll: Float; var speedComboRun: Float; var unrallyableDamage: Float; } = owner6.get_infos().props;
            var value22: Float = (spdComboKills3 >= props3.speedComboMaxMobs ? 1.0 : (owner6.spdComboKills >= owner6.get_infos().props.speedComboMaxMobs * 0.5 ? 0.5 : 0.0));
            var value23: Float = rpFactor3 + speedComboRun3 * value22;
            var highestAffectValue2: Float = (owner6.affects[116].length > 0 ? owner6.getHighestAffectValue(116) : 0.0);
            var value24: Float = value23 + highestAffectValue2;
            var runSpeedOnTrap2: Float = (owner6.affects[72].length > 0 ? owner6.runSpeedOnTrap : 0.0);
            var value25: Float = value24 + runSpeedOnTrap2 + (owner6.affects[69].length > 0 ? 0.4 : 0.0) + (owner6.affects[71].length > 0 ? 0.2 : 0.0) + (owner6.affects[70].length > 0 ? 0.2 : 0.0) + owner6.activeSkillsManager.getRunSpeedMul();
            this.owner.dx = value21 * value25;
            this.stabbedEntity = null;
        }
        var owner7: en.Hero = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner7._team == null) {
            e = null;
        } else {
            var team: tool.Team = owner7._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            var e: Entity = e.next();
            var flag10: Bool;
            if (super.canHit(e, null)) {
                var e1Cd: Int;
                var e1Cd: tool.Cooldown = e.cd;
                var infProps: Rows.StrikeRowProps = inf.props;
                var propsTick: Float = cast(infProps.tick, Float);
                var e1Cd2: tool.Cooldown = e.cd;
                var frames: Float = propsTick * e1Cd2.baseFps;
                var fastCheck2: haxe.ds.IntMap<tool.Cooldown.ToolCdInst> = e1Cd.fastCheck;
                var flag11: Bool;
                if (fastCheck2.exists(1415577600)) {
                    flag11 = true;
                } else {
                    e1Cd.setF("tridentBump", frames, false);
                    flag11 = false;
                }
                flag10 = !flag11;
            } else {
                flag10 = false;
            }
            if (flag10) {
                var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
                var infPower: Dynamic = inf.power;
                var trR0_var2: libs.Rand = null;
                var trR0_var3: Bool = false;
                var infPower2: Float;
                if (infPower == null) {
                    infPower2 = 0.0;
                } else {
                    var trR0_typeof2: Type.ValueType = Type.typeof(infPower);
                    switch (trR0_typeof2) {
                        case TInt, TFloat:
                            infPower2 = cast(infPower, Float);
                        case TBool:
                            infPower2 = (cast(infPower, Bool) == true ? 1.0 : 0.0);
                        case TClass(Array):
                            var trR0_var15: Array<Float> = infPower;
                            if (trR0_var15.length == 1) {
                                if (trR0_var3 || Cdb.NO_RANDOM) {
                                    infPower2 = trR0_var15[0];
                                } else {
                                    var trR0_var41: Float = trR0_var15[0];
                                    var trR0_var19: Float;
                                    if (trR0_var2 == null) {
                                        trR0_var19 = 0.9 + Math.random() * 0.20000000000000007;
                                    } else {
                                        var trR0_var51: Float = (trR0_var2.seed * 16807.0) % 2147483647.0;
                                        trR0_var2.seed = trR0_var51;
                                        trR0_var19 = 0.9 + ((Std.int(trR0_var51) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                    }
                                    var trR0_var63: Float = trR0_var41 * trR0_var19;
                                    infPower2 = (Type.typeof(trR0_var15[0]) == Type.ValueType.TInt ? Std.int((trR0_var63 > 0.0 ? trR0_var63 + 0.5 : (trR0_var63 < 0.0 ? trR0_var63 - 0.5 : 0.0))) : trR0_var63);
                                }
                            } else {
                                if (trR0_var3) {
                                    infPower2 = (trR0_var15[0] + trR0_var15[1]) * 0.5;
                                } else {
                                    if (trR0_var2 == null) {
                                        var trR0_var94: Float = trR0_var15[0];
                                        var trR0_var100: Float = trR0_var15[1];
                                        infPower2 = trR0_var94 + Math.random() * (trR0_var100 - trR0_var94);
                                    } else {
                                        var trR0_var110: Float = trR0_var15[0];
                                        var trR0_var118: Float = (trR0_var2.seed * 16807.0) % 2147483647.0;
                                        trR0_var2.seed = trR0_var118;
                                        infPower2 = trR0_var110 + ((Std.int(trR0_var118) & 1073741823) : Int) % 10007 / 10007.0 * (trR0_var15[1] - trR0_var110);
                                    }
                                }
                            }
                        case TClass(String):
                            infPower2 = cast(Std.parseInt("0x" + (infPower == null ? null : Std.string(infPower)).substr(1, 999)), Int);
                        default:
                            infPower2 = 0.0;
                    }
                }
                atk.overrideBaseDamage(infPower2 / inf.charge * cast(inf.props.tick, Float));
                if (this.isCrit) {
                    atk.setTag(2, true);
                }
                tool.atk.AttackUtils.hit(atk, e);
                if (atk.isSuccess()) {
                    e.bump(cast(inf.props.bump, Float) * this.owner.dir, 0.0, null);
                    e.setAffectS(9, cast(inf.props.tick, Float));
                    var value27: Float = Math.abs(e.bdx + e.dx) * 0.9;
                    var owner9: en.Hero = this.owner;
                    var ownerDx: Float = owner9.dx;
                    var owner10: en.Hero = this.owner;
                    var value28: Float = Math.abs(ownerDx + owner10.bdx);
                    if (value27 < value28) {
                        this.stabbedEntity = e;
                        var newSpeed = e.bdx + e.dx;
                        this.owner.dx = newSpeed;
                    }
                    var flag12: Bool;
                    if (this.isCrit) {
                        var cd2: tool.Cooldown = this.cd;
                        var infProps5: Rows.StrikeRowProps;
                        infProps5 = inf.props;
                        var value29: Float = cast(infProps5.tick, Float) * 2.0;
                        var cd3: tool.Cooldown = this.cd;
                        var frames: Float = value29 * cd3.baseFps;
                        var fastCheck5: haxe.ds.IntMap<tool.Cooldown.ToolCdInst> = cd2.fastCheck;
                        var flag13: Bool;
                        if (fastCheck5.exists(1417674752)) {
                            flag13 = true;
                        } else {
                            cd2.setF("tridentHitFx", frames, false);
                            flag13 = false;
                        }
                        flag12 = !flag13;
                    } else {
                        flag12 = false;
                    }
                    if (flag12) {
                        var owner11: en.Hero = this.owner;
                        owner11._level.fx.playWeaponFx(this.owner, "fxTridentAtkC", (null : Array<Int>), null, null);
                    }
                }
            }
        }
        this.set_cycle(curcycle);
    }
}
