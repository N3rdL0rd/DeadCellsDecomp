// This file has been completely decompiled.
package en.mob;

import tool.skill.OldSkill;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Platform;
import libs.MLib;
import libs.heaps.HParticle;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.SpriteLib;

class Enforcer extends en.Mob {
    public static var __eclids: Array<Int> = [25112, 32068, 38538];

    @:s public var shielded: Bool = true;
    @:s public var shieldHealth: Float;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "Enforcer", dmgTier, lifeTier);
        this.hei = 43.2;
        this.radius = 24.0;
        var maxLife: Int = this.maxLife;
        this.shieldHealth = maxLife * cast(this.infos.props.prct, Float);
        super.setAffectS(96, 99999.0, Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0), null);
    }

    @:generated public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.Enforcer {
        var e: en.mob.Enforcer = new en.mob.Enforcer(lvl, x, y, dmgTier, lifeTier);
        tool.EntityHelper.EntityInit.spawn(e);
    }

    public override function initGfx(): Void {
        super.initGfx();
        var lib: SpriteLib = Assets.lib.get("atlas/Enforcer.atlas");
        super.initSprite(lib, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap(hxd.Res.atlas.Enforcer0_n));
        this.spr.get_anim().registerStateAnim("stunSHIELD", 110, null, function(): Bool {
        if (this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15) {
            return this.shielded;
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("fallSHIELD", 104, null, function(): Bool {
        var flag: Bool = this._level != null && this.getLevelMap() != null && (this.getLevelMap().hasColl(this.cx, this.cy + 1) && this.yr >= this.getLevelMap().getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = this.getLevelMap(); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
        if (!flag && this.collisionMode != CollisionMode.Ladder && this.collisionMode != CollisionMode.WallGrab) {
            return this.shielded;
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("landSHIELD", 103, null, function(): Bool {
        var flag: Bool = this._level != null && this.getLevelMap() != null && (this.getLevelMap().hasColl(this.cx, this.cy + 1) && this.yr >= this.getLevelMap().getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = this.getLevelMap(); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
        if (flag && this.cd.has("land")) {
            return this.shielded;
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("walkSHIELD", 101, null, function(): Bool {
        if (this.isWalking()) {
            return this.shielded;
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("idleSHIELD", 100, null, () -> this.shielded);
        this.spr.get_anim().registerStateAnim("stun", 10, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15);
        this.spr.get_anim().registerStateAnim("fall", 4, null, function(): Bool {
        var flag: Bool = this._level != null && this.getLevelMap() != null && (this.getLevelMap().hasColl(this.cx, this.cy + 1) && this.yr >= this.getLevelMap().getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = this.getLevelMap(); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
        if (!flag) {
            return !(this.collisionMode == CollisionMode.Ladder || this.collisionMode == CollisionMode.WallGrab);
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("land", 3, null, function(): Bool {
        var flag: Bool = this._level != null && this.getLevelMap() != null && (this.getLevelMap().hasColl(this.cx, this.cy + 1) && this.yr >= this.getLevelMap().getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = this.getLevelMap(); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
        if (flag) {
            return this.cd.has("land");
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("run", 2, null, this.isWalking);
        this.spr.get_anim().registerStateAnim("idle", 0, null, null);
        {
            this.spr.get_anim().registerTransitions(["landSHIELD"], ["idleSHIELD", "walkSHIELD"], "riseSHIELD");
        }
        this.spr.get_anim().registerTransition("stunSHIELD", "idleSHIELD", "stunIdleSHIELD", null, null, null);
        {
            this.spr.get_anim().registerTransitions(["land"], ["idle", "walk"], "rise");
        }
        this.spr.get_anim().registerTransition("stun", "idle", "stunIdle", null, null, null);
        {
            this.spr.get_anim().registerTransitions(["idleSHIELD", "walkSHIELD"], ["loadAtkASHIELD"], "idleLoadAtkASHIELD");
        }
        {
            this.spr.get_anim().registerTransitions(["idleSHIELD", "walkSHIELD"], ["loadAtkB"], "idleLoadAtkB");
        }
        {
            this.spr.get_anim().registerTransitions(["idle", "run"], ["loadAtkC1"], "idleLoadAtkC1", 2);
        }
        this.spr.get_anim().registerTransition("atkC1", "loadAtkC2", "atkC1LoadAtkC2", null, null, null);
        this.spr.get_anim().registerTransition("atkB", "idle", "atkBIdle", null, null, null);
    }

    public override function initSkills(): Void {
        super.initSkills();
        var fxs: haxe.ds.StringMap<String> = new haxe.ds.StringMap<String>();
        fxs.set("shieldedSlash", "fxEnforcerAtkA/fxEnforcerAtkA");
        fxs.set("shieldlessSlash1", "fxEnforcerAtkC1/fxEnforcerAtkC1");
        fxs.set("shieldlessSlash2", "fxEnforcerAtkC2/fxEnforcerAtkC2");
        var initAtk: ((String, Bool, Bool, String) -> ((Entity) -> Void)) = (skillName, bump2, needShield2, followUp) -> {
        var inf: Data.Mob_skill = this.getOldSkillInfos(skillName);
        var atk: tool.skill.OldMobSkill = this.createOldMobSkill(inf);
        atk.addFrontRect(inf.radius, this.hei / 24.0 * 1.5, null, null, null);
        atk.canUse = () -> this.shielded == needShield2;
        atk.dynOnChargeStart = () -> {
        var group: Int;
        if (!needShield2 && this.aTarget != null && !this.moveBlocked()) {
            var aTarget: Entity = this.aTarget;
            if (aTarget == null) {
                group = this.dir;
            } else {
                var rpPosX = (this.cx + this.xr) * 24.0;
                group = ((aTarget.cx + aTarget.xr) * 24.0 < rpPosX ? -1 : 1);
            }
            this.dir = group;
        }
        this.spr.get_anim().play(inf.chargeAnim, null, null).loop(null).setSpeed(cast(inf.chargeAnimSpd, Float));
        atk.playChargeSfx(null, null);
        return;
        };
        atk.dynOnAttackAnim = () -> {
        this.spr.get_anim().play(inf.execAnim, null, null).setSpeed(cast(inf.execAnimSpd, Float));
        atk.playReleaseSfx(null, null);
        this._level.fx.landDirt((this.cx + this.xr) * 24.0 + this.dir * inf.radius * 24.0, (this.cy + this.yr) * 24.0);
        this._level.viewport.shakeS(0.0, 0.4, 0.6);
        return;
        };
        atk.dynOnChargeComplete = () -> {
        var p: HParticle = this._level.fx.playEnmAnimTop(fxs.get(skillName), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, 1.2, atk.getCastSpeed(), null);
        if (!this.shielded) {
            p.colorize(14756869);
        }
        if (followUp != null) {
            var oldSkill: OldSkill = this.getOldSkill(followUp);
            if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                throw "Not a OldMobSkill: " + followUp;
            }
            var downcast: tool.skill.OldMobSkill = Std.downcast(oldSkill, tool.skill.OldMobSkill);
            this.queueAttack(downcast, false, null);
        }
        return;
        };
        var dynOnTouchEntity: ((Entity) -> Void) = function(skillName: Entity): Void {
            var tr0_var361_2: Bool;
            tr0_var361_2 = this.sightCheck(skillName);
            if (!tr0_var361_2) {
                return;
            }
            var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMobAndHit(this, inf.power, null, skillName);
            if (a.isSuccess() && bump2) {
                skillName.bump(this.dir * cast(inf.props.bump, Float), 0.2, null);
            }
        };
        atk.dynOnTouchEntity = dynOnTouchEntity;
        return dynOnTouchEntity;
    };
        var inf: Data.Mob_skill = super.getOldSkillInfos("shieldBash");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk.addFrontRect(inf.radius, this.hei / 24.0 * 1.5, null, null, null);
        atk.canUse = () -> this.shielded;
        atk.dynOnChargeStart = () -> {
        this.spr.get_anim().play(inf.chargeAnim, null, null).loop(null).setSpeed(cast(inf.chargeAnimSpd, Float));
        atk.playChargeSfx(null, null);
        return;
    };
        atk.dynOnAttackAnim = function(): Void {
                this.spr.get_anim().play(inf.execAnim, null, null).setSpeed(cast(inf.execAnimSpd, Float));
                atk.playReleaseSfx(null, null);
                this.delayer.addS(null, function() {
                var anim: AnimManager = this.spr.get_anim();
                var group: String = (!anim.destroyed && anim.stack.length > 0 ? anim.stack[0].group : null);
                if (group == inf.execAnim) {
                    this.spr.get_anim().play("atkBIdle", null, null);
                }
            }, inf.lockAiAfter);
        };
        atk.dynOnChargeComplete = () -> {
        var fn: ((Int, Int) -> Bool);
        tool.OnionSkin.fromEntity(this, null, 15902208, 0.4);
        var res: HitResult = HitResult.Miss;
        var radius: Float = inf.radius;
        var x: Int = this.cx + (Std.int(radius) - 2) * this.dir;
        var e: tool.Team.TeamIterator;
        if (this._team == null) {
            e = null;
        } else {
            var team: tool.Team = this._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            var e: Entity = e.next();
            var tr1_var361_2: Bool;
            if (atk.getTouchingAreaFor(e) != null) {
                tr1_var361_2 = this.sightCheck(e);
            } else {
                tr1_var361_2 = false;
            }
            if (tr1_var361_2) {
                var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMobAndHit(this, inf.power, null, e);
                    if (a.isSuccess()) {
                        e.bump(this.dir * cast(inf.props.bump, Float), 0.0, null);
                        e.setAffectS(8, cast(inf.props.stunTime, Float));
                    }
                    if (Std.is(e, en.Hero)) {
                    res = a.hitResult;
                    if (res != HitResult.Miss) {
                        x = e.cx - this.dir * 2;
                    }
                }
            }
        }
        if (this.get_pf() != null) {
            var fn2: ((Int, Int) -> Int) = (this.dir == -1 ? MLib.max : MLib.min);
            var pf: Platform = this.get_pf();
            x = fn2(this.dir == -1 ? pf.left : pf.left + pf.wid - 1, x);
        }
        this.setPosCase(x, this.cy, null, null);
        if (res != HitResult.Block) {
            var dx: Float = this.dir * 0.4;

            if (this.life > 0 && !this.destroyed) {
                var signDx: Int = (dx > 0.0 ? 1 : -1);
                var value10: Float = 0.5 + (this.dx + this.bdx + (dx < 0.0 ? -dx : dx)) * 5.0;
                var absDiff: Float;
                if (this.get_pf() == null) {
                    absDiff = 0.0;
                } else {
                    var cellX: Float = this.cx + this.xr;
                    var left: Int;
                    if (signDx == -1) {
                        left = this.get_pf().left;
                    } else {
                        var pf2: Platform = this.get_pf();
                        left = pf2.left + pf2.wid - 1 + 1;
                    }
                    var diff: Float = cellX - left;
                    absDiff = (diff < 0.0 ? -diff : diff);
                }
                if (value10 < absDiff) {
                    this.bump(dx, 0.0, true);
                }
            }
        }
        this._level.fx.dash(this, this.dir, 7628951, -50);
        return;
    };
        initAtk("shieldedSlash", false, true, null);
        initAtk("shieldlessSlash1", false, false, "shieldlessSlash2");
        initAtk("shieldlessSlash2", true, false, null);
    }

    public override function applyAttackResult(a: tool.atk.AttackData): Void {
        super.applyAttackResult(a);
        if (a.hitResult == HitResult.Block) {
            if (!this.cd.hasSetS("blockedFx", 0.2, false)) {
                this._level.fx.hitLines((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.dir, 16777215, null);
            }
            if (this.shielded && this.affects[28].length <= 0 && (this.shieldHealth -= a.finalMissedDmg) <= 0.0) {
                this._level.lAudio.playEventOn(hxd.Res.sfx.enm.enm_enforcer_shield_break, this, null, null, null);
                var value: Null<Float> = 0.1;
                if (value == null) {
                    value = 0.35;
                }
                this._level.fx.customMask(2142719, cast(value, Float), 0.04, 0.1, 0.15000000000000002, null);
                this._level.fx.wood((this.cx + this.xr) * 24.0 + 20.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5 - 20.0, 25, this.dir);
                if (a.hasTag(18) || a.source != null && a.carrier == null && !a.hasTag(14) && !a.hasTag(29)) {
                    a.source.bump(-a.source.dir * 0.1, -0.3, null);
                }
                this.shielded = false;
                super.interruptSkills();
                super.removeAllAffects(96);
                super.lockAiS(0.5);
                var play: AnimManager;
                play = this.spr.get_anim().play("hit", null, null);
                if (!play.destroyed && play.stack.length > 0) {
                    play.stack[play.stack.length - 1].speed = 0.3;
                }
                var cd3: tool.Cooldown = this.cd;
                cd3.unset("blocking");
                var dx: Float = -this.dir * 0.5;
                if (this.life > 0 && !this.destroyed) {
                    var signDx: Int = (dx > 0.0 ? 1 : -1);
                    var value3: Float = 0.5 + (this.dx + this.bdx + (dx < 0.0 ? -dx : dx)) * 5.0;
                    var absDiff: Float;
                    if (super.get_pf() == null) {
                        absDiff = 0.0;
                    } else {
                        var cellX: Float = this.cx + this.xr;
                        var left: Int;
                        if (signDx == -1) {
                            left = super.get_pf().left;
                        } else {
                            var pf: Platform = super.get_pf();
                            left = pf.left + pf.wid - 1 + 1;
                        }
                        var diff: Float = cellX - left;
                        absDiff = (diff < 0.0 ? -diff : diff);
                    }
                    if (value3 < absDiff) {
                        super.bump(dx, 0.0, true);
                    }
                }
                super.setGlowColor(16347714, 14756869, null, null);
                this.spr.get_anim().stopWithStateAnims();
            }
        }
    }

    public override function contactAttack(e: Entity): Void {
        if (this.shielded && super.isFacing(e)) {
            this.ccRepel(e);
        } else {
            super.contactAttack(e);
        }
    }

    public function ccRepel(e: Entity): Void {
        e.removeAllAffects(3);
        e.cancelVelocities();
        e.bump(-e.dir * 0.3, 0.0, null);
    }

    public override function getMoveSpeedMul(): Float {
        var moveSpeedMul: Float = super.getMoveSpeedMul();
        var maxSpeed: Null<Float>;
        if (!this.shielded) {
            maxSpeed = this.infos.props.maxSpeed;
        } else {
            maxSpeed = cast 1;
        }
        return moveSpeedMul * cast(maxSpeed, Float);
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.affects[23].length > 0) {
            return;
        }
        if (!this.shielded && !this.cd.hasSetF("smokeFx", 0.2 * this.cd.baseFps, false)) {
            this._level.fx.simpleSmoke(super.get_headX(), super.get_headY(), 1447446);
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var flag: Bool;
        if (this.shielded) {
            if (this._level != null) {
                var levelMap: LevelMap = this.getLevelMap();
                if (levelMap != null) {
                    var levelMap2: LevelMap = this.getLevelMap();
                    var cx2: Int = this.cx;
                    var belowCy: Int = this.cy + 1;
                    var levelMap3: LevelMap;
                    var cx: Int;
                    var cy: Int;
                    if ((levelMap2.hasColl(cx2, belowCy)) && this.yr >= this.getLevelMap().getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                        flag = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            levelMap3 = this.getLevelMap();
                            cx = this.cx;
                            cy = this.cy;
                            flag = cx >= 0 && cx < levelMap3.wid && cy >= 0 && cy < levelMap3.hei && levelMap3.collisions[cx + cy * levelMap3.wid] & 512 != 0;
                        } else {
                            flag = false;
                        }
                    }
                } else {
                    flag = false;
                }
            } else {
                flag = false;
            }
        } else {
            flag = false;
        }
        var flag2: Bool;
        if ((flag && !super.isUnconscious() && !super.moveBlocked() && (this.isHeroDirectAttacking() || this.isArrowIncoming() || this.isBarrelIncoming())) && !this.cd.hasSetS("blockedRecently", 2.0, false)) {
            var cd3: tool.Cooldown = this.cd;
            var frames: Float = 0.6 * this.cd.baseFps;
            var flag3: Bool;
            if (cd3.has("blocking")) {
                flag3 = true;
            } else {
                cd3.setF("blocking", frames, false);
                flag3 = false;
            }
            flag2 = !flag3;
        } else {
            flag2 = false;
        }
        if (flag2) {
            this.stopEverything();
            super.lockAiS(1.0);
            this.spr.get_anim().play("hitSHIELD", null, null).setSpeed(0.0);
            this.spr.setFrame(3);
        }
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        super.onCooldownEnd(k, subIndex);
        if (k == "blocking") {
            this.spr.get_anim().stopWithStateAnims();
        }
    }

    public function isHeroDirectAttacking(): Bool {
        var flag: Bool;
        if (this.aTarget != null) {
            var aTarget3: Entity = this.aTarget;
            flag = !(aTarget3.life > 0 && !aTarget3.destroyed);
        } else {
            flag = true;
        }
        if (!flag && Std.is(this.aTarget, en.Hero)) {
            var hero: en.Hero = (cast this.aTarget : en.Hero);
            if (!hero.isChargingSkill()) {
                return false;
            }
            for (weapon in hero.weaponsManager.mainWeapons) {
                if (weapon != null && weapon.isCharging() && weapon.itemInf.group == Data.Item_group.Shield) {
                    return false;
                }
            }
            var aTarget4: Entity = this.aTarget;
            var dir: Int = this.dir;
            var dir3: Int = (aTarget4 == null ? this.dir : ((aTarget4.cx + aTarget4.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
            var inRange: Bool;
            if (dir == dir3) {
                var aTarget2: Entity = this.aTarget;
                var dist: Float;
                if (aTarget2 == null) {
                    dist = 99999.0;
                } else {
                    var distSq: Float;
                    if (aTarget2 == null) {
                        distSq = 99999.0;
                    } else {
                        var dx: Float = this.cx + this.xr - (aTarget2.cx + aTarget2.xr);
                        var centerY: Float = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget2.cy + aTarget2.yr - 0.020833333333333332 * aTarget2.hei);
                        distSq = dx * dx + centerY * centerY;
                    }
                    dist = Math.sqrt(distSq);
                }
                inRange = dist <= cast(this.infos.props.near, Float);
            } else {
                inRange = false;
            }
            var absDy: Float;
            if (inRange) {
                var dy: Float = this.cy - this.aTarget.cy;
                absDy = (dy < 0.0 ? -dy : dy);
            } else {
                return false;
            }
            return absDy <= 2.0;
        }
        return false;
    }

    public function isArrowIncoming(): Bool {
        for (b in this._level.getEntities(en.Bullet)) {
            var dir: Int;
            dir = this.dir;
            var dir3: Int = (b == null ? this.dir : ((b.cx + b.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
            var inRange: Bool;
            if (dir == dir3) {
                var dx: Float = b.cx + b.xr - (this.cx + this.xr);
                inRange = (dx < 0.0 ? -dx : dx) <= cast(this.infos.props.near, Float);
            } else {
                inRange = false;
            }
            var inRange2: Bool;
            if (inRange) {
                var dy: Float = b.cy + b.yr - (this.cy + this.yr);
                inRange2 = (dy < 0.0 ? -dy : dy) <= 2.0;
            } else {
                inRange2 = false;
            }
            if (inRange2) {
                return true;
            }
        }
        return false;
    }

    public function isBarrelIncoming(): Bool {
        for (b in this._level.getEntities(en.inter.ExplosiveBarrel)) {
            var dir: Int;
            dir = this.dir;
            var dir3: Int = (b == null ? this.dir : ((b.cx + b.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
            var inRange: Bool;
            if (dir == dir3) {
                var dx: Float = b.cx + b.xr - (this.cx + this.xr);
                inRange = (dx < 0.0 ? -dx : dx) <= cast(this.infos.props.near, Float);
            } else {
                inRange = false;
            }
            var inRange2: Bool;
            if (inRange) {
                var dy: Float = b.cy + b.yr - (this.cy + this.yr);
                inRange2 = (dy < 0.0 ? -dy : dy) <= 4.0;
            } else {
                inRange2 = false;
            }
            if (inRange2 && b.dir == -this.dir && (b.bdx != 0.0 || b.dx != 0.0)) {
                return true;
            }
        }
        return false;
    }

    public function stopEverything(): Void {
        ui.Console.ME.flags.exists("aggTel");
        for (s in this.oldSkills) {
            if (s.chargeF > 0.0) {
                s.interrupt();
                s.resetCoolDown();
            }
        }
        this.move.stop();
        if (this.delayedVolte != null) {
            super.onDelayedVolteCancel();
            this.delayedVolte = null;
        }
        super.resetQueuedOldSkill();
        this.spr.get_anim().stopWithStateAnims();
        this.spr.get_anim().clearOverlapAnim();
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.Enforcer.__eclids;
    }
}
