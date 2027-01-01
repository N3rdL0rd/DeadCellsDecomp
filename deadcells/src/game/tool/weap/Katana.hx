// This file has been completely decompiled.
package tool.weap;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.Cooldown as Pkg_libs_Cooldown;
import libs.Cooldown.CdInst;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.HSprite;

class Katana extends tool.Weapon {
    public var currentStart: Int;
    public var currentEnd: Int;
    public var katanaChargeF: Int;
    public var atkTpDmgMul: Float;
    public var mobsToHit: Array<en.Mob>;
    public var hitMobEveryF: Int;
    public var switcher: Int;
    public var nextIsChargeAtk: Bool;
    public var dashKillWithoutHitCount: Int;

    public function new(o: en.Hero, i: tool.InventItem) {
        this.dashKillWithoutHitCount = 0;
        this.nextIsChargeAtk = false;
        this.switcher = -1;
        this.hitMobEveryF = 10;
        this.mobsToHit = ([] : Array<en.Mob>);
                super(o, i);
        for (skill in this.skills) {
            if (skill.hasDynamicCharge) {
                var wasDeclaredReady: Bool = false;
                skill.dynOnChargeStart = function() {
        this.playChargeSfx(null, null, (null : Null<Bool>), null, null);
        this.owner.spr.get_anim().play("LoadAtkKatanaA", null, null).stopOnLastFrame();
        var anim: AnimManager = this.owner.spr.get_anim();
        var animSpd: Float = cast(this.get_curSkillInf().animSpd, Float);
        if (!anim.destroyed && anim.stack.length > 0) {
            anim.stack[anim.stack.length - 1].speed = animSpd;
        }
    };
                skill.dynOnExecute = function(ratio: Float): Void {
                };
                skill.dynOnCharging = (this_) -> {
                var value: Float = this.katanaChargeF / 30.0 / cast(this.get_curSkillInf().props.threshold, Float);
        if ((value < 0.0 ? 0.0 : (value > 1.0 ? 1.0 : value)) >= 1.0) {
            var wasDeclaredReady2: Bool = wasDeclaredReady;
            if (!wasDeclaredReady2) {
                wasDeclaredReady = true;
            }
        }
        return;
    };
                skill.dynOnInterrupt = function(_arg): Void { wasDeclaredReady = false; };
            }
        }
        this.owner.heroSignals.attackReceivedSignal.add(this.onOwnerAttackResultReceived, null, null, null);
    }

    public override function prepare(attackSpeed: Float): Void {
        super.prepare(attackSpeed);
    }

    public override function onExecute(): Bool {
        super.onExecute();
        this.owner.cancelVelocities();
        var tpAtk: Bool = false;
        if (this.nextIsChargeAtk) {
            this.owner._level.viewport.bumpDir(this.owner.dir, 0.5);
            this.tryTeleport();
            super.playReleaseSfx(null, null);
            this.katanaChargeF = 0;
            var owner4: en.Hero = this.owner;
            var owner2: en.Hero = this.owner;
            this.owner._level.fx.leavesBurst((owner4.cx + owner4.xr) * 24.0, (owner2.cy + owner2.yr) * 24.0, this.owner.dir);
            if (this.owner.hasSkin(null, "KatanaZero")) {
                var owner5: en.Hero = this.owner;
                var owner3: en.Hero = this.owner;
                this.owner._level.fx.katanaZeroHitLine((owner5.cx + owner5.xr) * 24.0 + -this.owner.dir * 10 * 24, (owner3.cy + owner3.yr) * 24.0 - owner3.hei * 0.5, this.owner.dir, (this.owner.dir == 1 ? 0.0 : Math.PI));
            }
            this.nextIsChargeAtk = false;
            tpAtk = true;
            this.owner._level.fx.playWeaponFx(this.owner, "fxBeheadedKatanaA", (null : Array<Int>), null, null);
            var ownerCd: tool.Cooldown = this.owner.cd;
            var ownerCd2: tool.Cooldown = this.owner.cd;
            ownerCd.setF("dashTrail", cast(super.get_curSkillInf().props.duration, Float) * ownerCd2.baseFps, false);
            this.owner.lockControlsS(0.7);
            super.setCritFeedback(0.7);
        } else {
            if (super.get_cycle() == 2) {
                var owner6: en.Hero = this.owner;
                var owner7: en.Hero = this.owner;
                this.owner._level.fx.stoneExplosion((owner6.cx + owner6.xr) * 24.0 + this.owner.dir * 2 * 24, (owner7.cy + owner7.yr) * 24.0, 19.200000000000003, 4940167, null, null);
                pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.weapon.stomp_char3, 0.5, null, null);
                this.owner._level.viewport.shakeS(0.3, 0.5, 0.3);
            }
            this.owner.bump(this.owner.dir * cast(super.get_curSkillInf().props.bump, Float), 0.0, null);
        }
        var anyHit: Bool = false;
        var e: tool.Team.TeamIterator;
        var e2: Entity;
        if (tpAtk) {
            this.atkTpDmgMul = 0.0;
            var value: Float = this.katanaChargeF / 30.0 / cast(super.get_curSkillInf().props.threshold, Float);
            if ((value < 0.0 ? 0.0 : (value > 1.0 ? 1.0 : value)) >= 1.0) {
                this.owner._level.viewport.shakeS(0.7, 1.0, 0.6);
            }
            var owner9: en.Hero = this.owner;
            if (owner9._team == null) {
                e = null;
            } else {
                var team: tool.Team = owner9._team;
                e = team.opponentsIterator.reset(team);
            }
            while (e.hasNext()) {
                e2 = e.next();
                var ownerAlive: Bool;
                if (Std.is(e2, en.inter.Door) && !this.destroyed) {
                    var owner10: en.Hero = this.owner;
                    ownerAlive = owner10.life > 0 && !owner10.destroyed;
                } else {
                    ownerAlive = false;
                }
                if (ownerAlive && e2.canBeHit() && super.canHit(e2, null)) {
                    var atkTp: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
                    tool.atk.AttackUtils.hit(atkTp, e2);
                }
                var flag2: Bool;
                if (!this.destroyed && e2.life > 0 && !e2.destroyed) {
                    var owner11: en.Hero = this.owner;
                    flag2 = owner11.life > 0 && !owner11.destroyed;
                } else {
                    flag2 = false;
                }
                if (flag2 && e2.canBeHit()) {
                    var owner12: en.Hero = this.owner;
                    var dy: Float = e2.cy + e2.yr - (owner12.cy + owner12.yr);
                    if ((dy < 0.0 ? -dy : dy) < 3.0 && e2.cx >= Math.min(this.currentStart - 1, this.currentEnd - 1)) {
                        var e1Cx: Float = e2.cx;
                        if (Math.max(this.currentEnd + 1, this.currentStart + 1) >= e1Cx) {
                            this.atkTpDmgMul += { var value4 = this.katanaChargeF / 30.0 / cast(super.get_curSkillInf().props.threshold, Float); (value4 < 0.0 ? 0.0 : (value4 > 1.0 ? 1.0 : value4)); };
                            if (Std.is(e2, en.Mob)) {
                                var e1_2: en.Mob = (cast e2 : en.Mob);
                                if (!e1_2.infos.genTags.has(Data.Mob_genTags.WorldBoss) && !Std.is(e2, en.mob.AmazonBase)) {
                                    (cast e2 : en.Mob).lockAiS(0.7);
                                    (cast e2 : en.Mob).spr.get_anim().pauseCurrentAnim();
                                }
                                this.mobsToHit.push((cast e2 : en.Mob));
                                this.hitMobEveryF = (this.owner.hasSkin(null, "KatanaZero") ? 0 : 10);
                            }
                            this.owner.setAffectS(5, cast(super.get_curSkillInf().props.duration, Float));
                            anyHit = true;
                        }
                    }
                }
            }
            if (this.owner.dir == 1) {
                this.mobsToHit.sort(function(a: en.Mob, b: en.Mob): Int {
                    var value2: Float = (a.spr != null ? a.spr.x : (a.cx + a.xr) * 24.0);
                    var value5: Float = (b.spr != null ? b.spr.x : (b.cx + b.xr) * 24.0);
                    if (value2 < value5) {
                        return -1;
                    }
                    var value6: Float = (a.spr != null ? a.spr.x : (a.cx + a.xr) * 24.0);
                    var value7: Float = (b.spr != null ? b.spr.x : (b.cx + b.xr) * 24.0);
                    return (value7 < value6 ? 1 : 0);
                });
            } else {
                this.mobsToHit.sort(function(a: en.Mob, b: en.Mob): Int {
                    var value2: Float = (a.spr != null ? a.spr.x : (a.cx + a.xr) * 24.0);
                    var value5: Float = (b.spr != null ? b.spr.x : (b.cx + b.xr) * 24.0);
                    if (value5 < value2) {
                        return -1;
                    }
                    var value6: Float = (a.spr != null ? a.spr.x : (a.cx + a.xr) * 24.0);
                    var value7: Float = (b.spr != null ? b.spr.x : (b.cx + b.xr) * 24.0);
                    return (value6 < value7 ? 1 : 0);
                });
            }
            this.katanaChargeF = 0;
        } else {
            var owner13: en.Hero = this.owner;
            if (owner13._team == null) {
                e = null;
            } else {
                var team2: tool.Team = owner13._team;
                e = team2.opponentsIterator.reset(team2);
            }
            while (e.hasNext()) {
                e2 = e.next();
                if (super.canHit(e2, null)) {
                    super.playHitSfx(null, null);
                    this.hitFromWeapon(e2);
                    anyHit = true;
                }
            }
        }
        return anyHit;
    }

    public override function hitFromWeapon(e: Entity, _cycle: Int = -1): Void {
        super.hitFromWeapon(e, _cycle);
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        tool.atk.AttackUtils.hit(atk, e);
    }

    public override function doAreaEffect(area: tool.Area): Void {
        super.doAreaEffect(area);
        if (this.item.hasAffix("CounterBullet")) {
            this.owner._level.fx.shieldParryStart(this.owner, 4480637, null);
        }
    }

    public override function areaCounterBullet(cBullet: en.Bullet, speedMul: Float = 1.0): Void {
        cBullet.atk.addTag(2);
        super.areaCounterBullet(cBullet, speedMul);
        var value: Null<Float> = 0.2;
        var value2: Null<Float> = 0.1;
        if (value2 == null) {
            value2 = 0.1;
        }
        if (value == null) {
            value = 0.35;
        }
        this.owner._level.fx.customMask(9353156, cast(value, Float), 0.04, cast(value2, Float), cast(value2, Float) * 1.5, null);
        this.owner._level.fx.frontShieldHit(this.owner, 6921449);
        var owner3: en.Hero = this.owner;
        var owner2: en.Hero = this.owner;
        this.owner._level.fx.hitLines((owner3.cx + owner3.xr) * 24.0, (owner2.cy + owner2.yr) * 24.0 - owner2.hei * 0.5, this.owner.dir, 16777215, null);
        var levelAudio: level.LevelAudio = pr.Game.ME.curLevel.lAudio;
        levelAudio.playEvent(hxd.Res.sfx.env.hit_crit, 0.8, 1.2 + Math.random() * 0.19999999999999996, null);
    }

    public function tryTeleport(): Void {
        this.currentStart = this.owner.cx;
        var nextIsChargeAtk: Bool = this.nextIsChargeAtk;
        var range: Int;
        if (nextIsChargeAtk) {
            var propsRange: Null<Float> = super.get_curSkillInf().props.range;
            var value: Float = this.katanaChargeF / 30.0 / cast(super.get_curSkillInf().props.threshold, Float);
            range = Std.int(cast(propsRange, Float) * (1.0 + (value < 0.0 ? 0.0 : (value > 1.0 ? 1.0 : value)) / 2.0));
        } else {
            range = Std.int(cast(super.get_curSkillInf().props.range, Float));
        }
        var tcx: Int = Std.int(this.owner.cx + range * this.owner.dir);
        var tcy: Int = Std.int(this.owner.cy);
        var txr: Float = this.owner.xr;
        var distMaxOpponents: Float = 0.0;
        var mob: en.Mob = null;
        var owner6: en.Hero = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner6._team == null) {
            e = null;
        } else {
            var team: tool.Team = owner6._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            var e2: Entity = e.next();
            var owner2: en.Hero = this.owner;
            var e1Cx2: Float = e2.cx;
            var value2: Float = e1Cx2 + e2.xr;
            var cx3: Float = owner2.cx;
            var value3: Float = value2 - (cx3 + owner2.xr);
            var distMobX: Float = (value3 < 0.0 ? -value3 : value3);
            var flag: Bool;
            if (!this.destroyed && Std.is(e2, en.Mob) && e2.life > 0 && !e2.destroyed) {
                var owner3: en.Hero = this.owner;
                flag = owner3.life > 0 && !owner3.destroyed;
            } else {
                flag = false;
            }
            var flag2: Bool;
            if (flag && e2.canBeHit()) {
                var pickFlag: Bool = false;
                var pickLimit: Null<Int> = null;
                var owner7: en.Hero = this.owner;
                flag = false;
                flag2 = owner7.sightCheck(e2, pickFlag);
            } else {
                flag = false;
                flag2 = false;
            }
            if (flag2 && distMobX < range && distMaxOpponents < distMobX) {
                distMaxOpponents = distMobX + 2.0;
            }
        }
        if (distMaxOpponents != 0.0) {
            range = Std.int(distMaxOpponents);
        }
        var lastPosCx: Int = this.owner.cx;
        for (i in 0...range) {
            var value6: Float = this.owner.cx + i * this.owner.dir;
            var posCx: Int = Std.int(value6);
            var levelMap: LevelMap = this.owner._level.map;
            if (posCx >= 0 && posCx < levelMap.wid && tcy >= 0 && tcy < levelMap.hei) {
                nextIsChargeAtk = levelMap.collisions[posCx + tcy * levelMap.wid] & 1 != 0;
            } else {
                nextIsChargeAtk = true;
            }
            if (nextIsChargeAtk) {
                var levelMap: LevelMap = this.owner._level.map;
                var prevTcy: Int = tcy - 1;
                if (posCx >= 0 && posCx < levelMap.wid && tcy - 1 >= 0 && tcy - 1 < levelMap.hei) {
                    nextIsChargeAtk = levelMap.collisions[posCx + prevTcy * levelMap.wid] & 1 != 0;
                } else {
                    nextIsChargeAtk = true;
                }
                if (nextIsChargeAtk) {
                    break;
                }
                tcy--;
            }
            lastPosCx = posCx;
        }
        this.currentEnd = lastPosCx;
        this.owner.dy = 0.0;
        this.owner.bdy = 0.0;
        if (this.switcher == -1) {
            this.switcher = 1;
        } else {
            this.switcher = -1;
        }
        var randY: Int = Std.random(8);
        var owner12: en.Hero = this.owner;
        var owner13: en.Hero = this.owner;
        this.owner._level.fx.entityTeleport((owner12.cx + owner12.xr) * 24.0, (owner13.cy + owner13.yr) * 24.0 - owner13.hei * 0.5, (lastPosCx + txr) * 24.0, (tcy + 1) * 24 - this.owner.hei * 0.5, cast(super.get_curSkillInf().fxProps.fxInnerColor, Int), false, false);
        var owner14: en.Hero = this.owner;
        var owner4: en.Hero = this.owner;
        this.owner._level.fx.katanaLine((owner14.cx + owner14.xr) * 24.0, (owner4.cy + owner4.yr) * 24.0 - owner4.hei * 0.5 + randY * this.switcher, (lastPosCx + txr) * 24.0, (tcy + 1) * 24 - this.owner.hei * 0.5 - randY * this.switcher, 16761905, 7020459, null, null);
        var owner15: en.Hero = this.owner;
        var owner5: en.Hero = this.owner;
        this.owner._level.fx.katanaLine((owner15.cx + owner15.xr) * 24.0, (owner5.cy + owner5.yr) * 24.0 - owner5.hei * 0.5 + randY * this.switcher, (lastPosCx + txr) * 24.0, (tcy + 1) * 24 - this.owner.hei * 0.5 - randY * this.switcher, 16777215, 16777215, true, null);
        if (!this.owner.safeTpTo(lastPosCx, tcy, txr, 1.0, true)) {
            return;
        }
    }

    public function isWeaponButtonDown(): Bool {
        return this.owner.weaponsManager.hasButtonDownForWeapon(this);
    }

    public override function interrupt(): Void {
        if (this.nextIsChargeAtk) {
            this.dynamicChargeExecute();
        }
        super.interrupt();
    }

    public function dynamicChargeExecute(): Void {
        if (this.nextIsChargeAtk) {
            this.owner.lockControlFromSkill(super.get_curSkillInf().lockCtrlAfter);
            var cd2: Pkg_libs_Cooldown = super.get_curSkill().cd;
            var cd3: Pkg_libs_Cooldown = super.get_curSkill().cd;
            cd2.setF("execute", super.get_curSkillInf().hitFrame / 30.0 * cd3.baseFps, true, null);
            var getCdObject: CdInst = super.get_curSkill().cd._getCdObject(524288000);
            if (getCdObject == null) {
                throw 'cannot bind onComplete(${524288000}): cooldown ${524288000} isn\'t running';
            }
            var onExecute: (Void -> Bool) = this.onExecute;
            var onExecute3: (Void -> Void) = onExecute;
            getCdObject.cb = onExecute3;
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (!super.isCharging() && this.isWeaponButtonDown() && !this.owner.isChargingSkill() && super.get_cycle() != 0) {
            this.nextIsChargeAtk = true;
            super.set_cycle(3);
        }
        if (!super.isCharging() && !this.isWeaponButtonDown() && !this.owner.isChargingSkill() && super.get_cycle() == 3) {
            super.cancelChain();
            this.nextIsChargeAtk = false;
            super.set_cycle(0);
        }
        if (this.nextIsChargeAtk && super.isCharging()) {
            if (super.isCharging()) {
                this.katanaChargeF++;
            }
            var value: Float = this.katanaChargeF / 30.0 / cast(super.get_curSkillInf().props.threshold, Float);
            if ((value < 0.0 ? 0.0 : (value > 1.0 ? 1.0 : value)) >= 1.0) {
                this.onExecute();
                this.katanaChargeF = 0;
                super.cancelChain();
                this.owner.spr.get_anim().play("AtkKatanaA", null, null).stopOnLastFrame();
            }
        }
        var mobsToHitLength: Int = this.mobsToHit.length;
        if (mobsToHitLength > 0) {
            if (this.owner.hasSkin(null, "KatanaZero")) {
                for (m in this.mobsToHit) {
                    this.playHitFx(m);
                    this.tryHitDash(m);
                }
                this.mobsToHit = ([] : Array<en.Mob>);
            } else {
                this.hitMobEveryF--;
                if (this.hitMobEveryF == 2) {
                    this.playHitFx(this.mobsToHit[0]);
                }
                if (this.hitMobEveryF <= 0) {
                    this.hitMobEveryF = 3;
                    this.tryHitDash(this.mobsToHit[0], true);
                    this.mobsToHit.splice(0, 1);
                }
            }
        }
        if (this.owner.cd.has("dashTrail")) {
            this.owner.setAffectS(4, 0.1);
            tool.OnionSkin.fromEntity(this.owner, null, 12851455, cast 1, 0.3, false);
            this.owner._level.fx.tailLine(this.owner, 12851455, 0.6, 2.5, null);
        }
    }

    public function playHitFx(m: en.Mob): Void {
        var offset: Array<Int> = [0, -20];
        var p: HSprite = this.owner._level.fx.playWeaponFx(m, "fxBeheadedKatanaSlash", 1.0, offset, null, null);
        var pi: Float = Math.PI;
        var rotation: Float = Math.random() * pi;
        p.rotation = rotation;
    }

    public function tryHitDash(m: en.Mob, slowMo: Bool = false): Void {
        var atkTp: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, this.wInfos.strikeChain[3]);
        atkTp.dmgMultiplier += this.atkTpDmgMul;
        atkTp.setTag(2, true);
        tool.atk.AttackUtils.hit(atkTp, m);
        if (atkTp.isSuccess()) {
            super.playHitSfx(null, null, (null : Null<Float>), null);
            if (m.life <= 0 || m.destroyed) {
                this.addDashKillWithoutHit();
                if (slowMo) {
                    Boot.ME.slowMo(0.25, 0.2, false);
                }
            }
            var owner: en.Hero = this.owner;
            var dist: Float;
            if (m == null) {
                dist = 99999.0;
            } else {
                var distSq: Float;
                if (m == null) {
                    distSq = 99999.0;
                } else {
                    var value3: Float = 0.020833333333333332;
                    var dx: Float = owner.cx + owner.xr - (m.cx + m.xr);
                    var ownerCenterY: Float = owner.cy + owner.yr - value3 * owner.hei - (m.cy + m.yr - value3 * m.hei);
                    distSq = dx * dx + ownerCenterY * ownerCenterY;
                }
                dist = Math.sqrt(distSq);
            }
            if (dist >= super.get_curSkillInf().area.width * 0.5) {
                (m : Entity).bump(-this.owner.dir * 0.2, -0.1);
            }
        }
    }

    public function addDashKillWithoutHit(): Void { this.dashKillWithoutHitCount++; if (this.dashKillWithoutHitCount >= cast(Data.truelle.byId.get("KatanaKillWithoutHit").value0, Float) && !this.owner._level.game.user.itemMeta.hasRevealedItem("KatanaZero") && !this.owner._level.game.hero.hasBlueprint("KatanaZero")) { this.owner._level.game.user.itemMeta.unlockItem("KatanaZero"); this.owner._level.game.log.blueprint("KatanaZero", "Enigma", true, false); this.owner._level.viewport.shakeS(0.4, 0.4, 0.4); var owner4: en.Hero = this.owner; var owner2: en.Hero = this.owner; this.owner._level.fx.dust((owner4.cy + owner4.yr) * 24.0 - owner4.hei * 0.5, (owner2.cy + owner2.yr) * 24.0 - owner2.hei * 0.5, 48.0, 60, 16777215); var value: Null<Float> = 0.3; var value2: Null<Float> = cast 1; if (value2 == null) { value2 = 0.1; } if (value == null) { value = 0.35; } this.owner._level.fx.customMask(16777215, cast(value, Float), 0.04, cast(value2, Float), cast(value2, Float) * 1.5, null); var owner5: en.Hero = this.owner; var owner3: en.Hero = this.owner; var fx2: Fx = this.owner._level.fx; fx2.katanaZeroHitLine((owner5.cx + owner5.xr) * 24.0 + -this.owner.dir * 10 * 24, (owner3.cy + owner3.yr) * 24.0 - owner3.hei * 0.5, this.owner.dir, (this.owner.dir == 1 ? 0.0 : Math.PI)); } }

    public function onOwnerAttackResultReceived(a: tool.atk.AttackData): Void {
        this.dashKillWithoutHitCount = 0;
    }

    public function cancelDashCharge(): Void {
        this.interrupt();
        this.nextIsChargeAtk = false;
    }

    public override function dispose(): Void {
        super.dispose();
        this.owner.heroSignals.attackReceivedSignal.remove(this.onOwnerAttackResultReceived);
        this.mobsToHit = ([] : Array<en.Mob>);
    }
}
