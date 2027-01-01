// This file has been completely decompiled.
package en.mob;

import tool.skill.OldSkill;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Platform;
import libs.MLib;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.SpriteLib;

class Samurai extends en.Mob {
    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.Samurai {
        var e: en.mob.Samurai = new en.mob.Samurai(lvl, x, y, dmgTier, lifeTier);
        tool.EntityHelper.EntityInit.spawn(e);
    }

    public static var __eclids: Array<Int> = [18133, 32068, 38538];

    public var stanceInf: Data.Mob_skill;
    public var isSlashing: Bool;
    @:s public var bulletProtec: en.Bullet;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "Samurai", dmgTier, lifeTier);
        this.hei = 48.0;
        this.radius = 18.0;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var lib: SpriteLib = Assets.lib.get("atlas/Samurai.atlas");
        super.initSprite(lib, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap(hxd.Res.atlas.Samurai0_n));
        this.spr.get_anim().registerStateAnim("loadParry", 15, null, () -> this.affects[6].length > 0);
        this.spr.get_anim().registerStateAnim("fall", 11, null, function(): Bool {
        var cx: Int;
        var cy: Int;
        var flag: Bool = this._level != null && this.getLevelMap() != null && (this.getLevelMap().hasColl(this.cx, this.cy + 1) && this.yr >= this.getLevelMap().getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && { var value = this.getLevelMap(); var cx = this.cx; var cy = this.cy; cx >= 0 && cx < value.wid && cy >= 0 && cy < value.hei && value.collisions[cx + cy * value.wid] & 512 != 0; });
        if (flag) {
            return false;
        }
        return !(this.collisionMode == CollisionMode.Ladder || this.collisionMode == CollisionMode.WallGrab);
    });
        this.spr.get_anim().registerStateAnim("stun", 10, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15);
        this.spr.get_anim().registerStateAnim("land", 9, null, function(): Bool {
        var cx: Int;
        var cy: Int;
        var flag: Bool = this._level != null && this.getLevelMap() != null && (this.getLevelMap().hasColl(this.cx, this.cy + 1) && this.yr >= this.getLevelMap().getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && { var value = this.getLevelMap(); var cx = this.cx; var cy = this.cy; cx >= 0 && cx < value.wid && cy >= 0 && cy < value.hei && value.collisions[cx + cy * value.wid] & 512 != 0; });
        if (flag) {
            return this.cd.has("land");
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("walk", 1, null, this.isWalking);
        this.spr.get_anim().registerStateAnim("idle", 0, null, null);
        this.spr.get_anim().registerTransition("land", "idle", "rise", null, null, null);
        this.spr.get_anim().registerTransition("stun", "idle", "stunIdle", null, null, null);
        this.spr.get_anim().registerTransition("atkA", "idle", "atkAIdle", null, null, null);
        this.spr.get_anim().registerTransitions(["idle", "walk", "atkA"], ["loadAtkA"], "idleLoadAtkA");
    }

    public override function initSkills(): Void {
        super.initSkills();
        var initSlash: ((String, String) -> (Void -> Void)) = function(id: String, followUp: String): (Void -> Void) {
        var inf: Data.Mob_skill = this.getOldSkillInfos(id);
        var atk: tool.skill.OldMobSkill = this.createOldMobSkill(inf);
        atk.addFrontRect(inf.radius, 4.0, null, null, null);
        atk.canUse = function(): Bool {
        if (this.aTarget != null && this.aTarget.get_pf() == this.get_pf()) {
            return !this.moveBlocked();
        }
        return false;
        };
        atk.dynOnChargeStart = () -> {
        this.spr.get_anim().play(inf.chargeAnim, null, null).loop(null).setSpeed(cast(inf.chargeAnimSpd, Float));
        atk.playChargeSfx(null, null);
        var baseX: Float = (this.cx + this.xr) * 24.0 + this.dir * 4 * 24;
        var endX: Float = (this.cx + this.xr) * 24.0 + this.dir * 24 * (Std.int((inf.radius : Float)) + 1);
        this._level.fx.tailLineFree(baseX, (this.cy + this.yr) * 24.0 - this.hei * 0.5, endX, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 56831, 1.0, 1.0, 0.5);
        return;
        };
        atk.dynOnAnnounce = function(): Void {
        var baseX: Float = (this.cx + this.xr) * 24.0 + this.dir * 4 * 24;
        var endX: Float = (this.cx + this.xr) * 24.0 + this.dir * 24 * (Std.int((inf.radius : Float)) + 1);
        this._level.fx.tailLineFree(baseX, (this.cy + this.yr) * 24.0 - this.hei * 0.5, endX, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 16768256, 1.0, 1.0, 0.5);
        };
        atk.dynOnAttackAnim = () -> {
        this.spr.get_anim().play(inf.execAnim, null, null).setSpeed(cast(inf.execAnimSpd, Float)).stopOnLastFrame();
        atk.playReleaseSfx(null, null);
        return;
        };
        var dynOnChargeComplete: (Void -> Void) = function(): Void {
        var e: tool.Team.TeamIterator;
        var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool);
        var inf2: Data.Mob_skill;
        var absDiff: Float;
        var left: Int;
        this.isSlashing = true;
        this._level.fx.playWeaponFx(this, "fxSaberA", (atk.getCastSpeed()), null, null, null);
        this._level.fx.dash(this, this.dir, 7628951);
        tool.OnionSkin.fromEntity(this, null, 2654423, 1, false);
        var x: Int = Std.int((this.dir == -1 ? this.cx - inf.radius : this.cx + inf.radius));
        if (this.get_pf() != null) {
            var fn: ((Int, Int) -> Int) = (this.dir == -1 ? MLib.max : MLib.min);
            var pf: Platform = this.get_pf();
            x = fn((this.dir == -1 ? pf.left : pf.left + pf.wid - 1), x);
        }
        var res: HitResult = HitResult.Miss;
        if (this._team == null) {
            e = null;
        } else {
            var team: tool.Team = this._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            var e: Entity = e.next();
            var sightCheckCase: Bool;
            if (atk.getTouchingAreaFor(e) != null) {
                sightCheckCase = this.sightCheck(e);
            } else {
                sightCheckCase = false;
            }
            if (sightCheckCase) {
                if (this.isTargetReachable(x, e)) {
                    var this5: en.mob.Samurai = this;
                    inf2 = inf;
                    var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMobAndHit(this5, inf2.power, null, e);
                    if (Std.is(e, en.Hero)) {
                        res = a.hitResult;
                    }
                }
            }
        }
        var dis: Int = Std.int(cast(inf.props.distance, Float));
        switch (res) {
            case Normal, Critical:
                x = this.aTarget.cx + this.dir * dis;
            case Partial, Block:
                x = this.aTarget.cx - this.dir;
            default:
                x = this.cx + this.dir * Std.int((inf.radius - dis : Float));
        }
        if (this.get_pf() != null) {
            var fn2: ((Int, Int) -> Int) = (this.dir == -1 ? MLib.max : MLib.min);
            var pf2: Platform = this.get_pf();
            x = fn2((this.dir == -1 ? pf2.left : pf2.left + pf2.wid - 1), x);
        }
        var oldX: Int = this.cx;
        this.setPosCase(x, this.cy, null, null);
        this._level.fx.tailLineFree((oldX + this.dir * 2 + 0.5) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, (this.cx + this.xr) * 24.0 + this.dir * 2 * 24, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 14483456, 1.0, 2.0, 1.0);
        if (res != HitResult.Block && res != HitResult.Partial) {
            var dx: Float = this.dir * 0.4;
            if (this.life > 0 && !this.destroyed) {
                var signDx: Int = (dx > 0.0 ? 1 : -1);
                var value6: Float = 0.5 + (this.dx + this.bdx + (dx < 0.0 ? -dx : dx)) * 5.0;
                if (this.get_pf() == null) {
                    absDiff = 0.0;
                } else {
                    var cellX: Float = this.cx + this.xr;
                    if (signDx == -1) {
                        left = this.get_pf().left;
                    } else {
                        var pf3: Platform = this.get_pf();
                        left = pf3.left + pf3.wid - 1 + 1;
                    }
                    absDiff = hxd.Math.abs((cellX - left : Float));
                }
                if (value6 < absDiff) {
                    this.bump(dx, 0.0, true);
                }
            }
        }
        var dx: Int = this.cx - oldX;
        var dist: Int = (dx < 0 ? -dx : dx);
        var count: Int = 2;
        for (dx in 0...dist * count) {
            var fx3: Fx = this._level.fx;
            var this6: en.mob.Samurai = this;
            var this7: en.mob.Samurai = this;
            fx3.minimothGroundSparks(this6, 16477444, 6, dx * -this7.dir * 24 / count);
        }
        var flag15: Bool;
        if (followUp != null) {
            var aTarget: Entity = this.aTarget;
            flag15 = (aTarget == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget.cx + aTarget.xr) * 24.0 ? -1 : 1)) != this.dir;
        } else {
            flag15 = false;
        }
        if (flag15) {
            this.cd.setF("turnAround", inf.lockAiAfter * this.cd.baseFps, false);
            var oldSkill: OldSkill = this.getOldSkill(followUp);
            if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                throw "Not a OldMobSkill: " + followUp;
            }
            this.queueAttack((Std.downcast(oldSkill, tool.skill.OldMobSkill)), true, null);
        }
        this.isSlashing = false;
        };
        atk.dynOnChargeComplete = dynOnChargeComplete;
        return dynOnChargeComplete;
    };
        initSlash("slash", "backSlash");
        initSlash("backSlash", null);
        this.stanceInf = super.getOldSkillInfos("defensiveStance");
    }

    public function isTargetReachable(x: Int, e: Entity): Bool {
        if (this.dir == 1) {
            return x >= e.cx && e.cx >= this.cx;
        }
        return e.cx >= x && e.cx <= this.cx;
    }

    public override function behaviourAi(): Void {
        super.behaviourAi();
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.life > 0 && !this.destroyed && !super.aiLocked()) {
            if (this.affects[8].length <= 0) {
                if (this.affects[23].length <= 0) {
                    var chargingSkill: OldSkill = null;
                    for (s in this.oldSkills) {
                        if (s.chargeF > 0.0) {
                            chargingSkill = s;
                            break;
                        }
                    }
                    for (b in this._level.getEntities(en.Bullet)) {
                        var inRange: Bool;
                        if (b.dir == ((b.cx + b.xr) * 24.0 > (this.cx + this.xr) * 24.0 ? -1 : 1)) {
                            var dx: Float = b.cx + b.xr - (this.cx + this.xr);
                            inRange = (dx < 0.0 ? -dx : dx) <= this.stanceInf.radius;
                        } else {
                            inRange = false;
                        }
                        var inRange2: Bool;
                        if (inRange) {
                            var dy: Float = b.cy + b.yr - (this.cy + this.yr);
                            inRange2 = (dy < 0.0 ? -dy : dy) <= cast(this.stanceInf.props.height, Float);
                        } else {
                            inRange2 = false;
                        }
                        if (inRange2) {
                            if (chargingSkill == null || (chargingSkill.chargeF > 0.0 ? chargingSkill.framesToSec(chargingSkill.chargeF) : 0.0) > Const.value0("MobAttackAnnounce")) {
                                if (chargingSkill != null) {
                                    chargingSkill.interrupt();
                                }
                                this.bulletProtec = b;
                                var dirToBullet: Int = (b == null ? this.dir : ((this.cx + this.xr) * 24.0 > (b.cx + b.xr) * 24.0 ? -1 : 1));
                                this.dir = dirToBullet;
                                this.spr.get_anim().stopWithStateAnims();
                                super.setAffectS(6, this.stanceInf.coolDown);
                                super.lockAiS(this.stanceInf.coolDown);
                                break;
                            }
                        }
                    }
                }
            }
        }
        if (this.affects[6].length > 0 && this.bulletProtec != null) {
            if (this.affects[8].length <= 0) {
                var bulletProtec: en.Bullet;
                bulletProtec = this.bulletProtec;
                var dirToBullet2: Int = (bulletProtec == null ? this.dir : ((this.cx + this.xr) * 24.0 > (bulletProtec.cx + bulletProtec.xr) * 24.0 ? -1 : 1));
                this.dir = dirToBullet2;
            }
        }
        var flag3: Bool;
        if (!super.aiLocked()) {
            var anim: AnimManager = this.spr.get_anim();
            flag3 = (anim.destroyed || anim.stack.length <= 0) && anim.spr.frame == anim.spr.totalFrames() - 1;
        } else {
            flag3 = false;
        }
        if (flag3) {
            if (this.dx != 0.0) {
                var anim2: AnimManager = this.spr.get_anim();
                anim2.play("walk", null, null).loop(null);
                if (!anim2.destroyed && anim2.stack.length > 0) {
                    anim2.stack[anim2.stack.length - 1].playDuration = 1.0;
                }
            } else {
                var anim3: AnimManager = this.spr.get_anim();
                anim3.play("idle", null, null).loop(null);
                if (!anim3.destroyed && anim3.stack.length > 0) {
                    anim3.stack[anim3.stack.length - 1].playDuration = 1.0;
                }
            }
        }
    }

    public override function onTouch(e: Entity): Void {
        super.onTouch(e);
        if (Std.is(e, en.Bullet)) {
            if (this.affects[6].length > 0) {
                var dx: Float = -this.dir * 0.1;
                if (this.life > 0 && !this.destroyed) {
                    var signDx: Int = (dx > 0.0 ? 1 : -1);
                    var value2: Float = 0.5 + (this.dx + this.bdx + (dx < 0.0 ? -dx : dx)) * 5.0;
                    var absDiff: Float;
                    if (!(super.get_pf() == null)) {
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
                    } else {
                        absDiff = 0.0;
                    }
                    if (value2 < absDiff) {
                        super.bump(dx, 0.0, true);
                    }
                }
                this._level.fx.hitLines((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.dir, 16777215, null);
            }
        }
    }

    public override function onDamage(a: tool.atk.AttackData): Void {
        super.onDamage(a);
        if (this.life <= 0 && this.isSlashing && a.hasTag(13)) {
            super.setPosCase(this.aTarget.cx - this.dir, this.cy, null, null);
        }
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        super.onCooldownEnd(k, subIndex);
        var flag: Bool;
        if (k == "turnAround" && this.aTarget != null) {
            var aTarget2: Entity = this.aTarget;
            var dir: Int = (aTarget2 == null ? this.dir : ((aTarget2.cx + aTarget2.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
            flag = dir == -this.dir;
        } else {
            flag = false;
        }
        var inRange: Bool;
        if (flag) {
            var aTarget3: Entity = this.aTarget;
            var dx: Float = aTarget3.cx + aTarget3.xr - (this.cx + this.xr);
            inRange = (dx < 0.0 ? -dx : dx) <= super.getOldSkillInfos("backSlash").radius;
        } else {
            inRange = false;
        }
        if (inRange) {
            this.dir = -this.dir;
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.Samurai.__eclids;
    }
}
