// This file has been completely decompiled.
package en.mob;

import tool.skill.OldSkill;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Platform;
import libs.heaps.HParticle;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.SpriteLib;

class Rampager extends en.Mob {
    public static var __eclids: Array<Int> = [23316, 32068, 38538];

    @:s public var jumpData: tool.skill.mobSkill.TeleJump.TeleJumpData;
    public var atkCount: Int;
    public var jumpBackSkl: tool.skill.OldMobSkill;
    public var rampageSkl: tool.skill.OldMobSkill;
    public var teleJump: tool.skill.mobSkill.TeleJump;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, this.getKind(), dmgTier, lifeTier);
        this.hei = 60.0;
        this.radius = 16.32;
    }

    @:generated public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.Rampager {
        var e: en.mob.Rampager = new en.mob.Rampager(lvl, x, y, dmgTier, lifeTier);
        tool.EntityHelper.EntityInit.spawn(e);
    }

    public function getKind(): String {
        return "Rampager";
    }

    public function getLib(): SpriteLib {
        return Assets.lib.get("atlas/Rampager.atlas");
    }

    public function getNormalMap(): h3d.mat.Texture {
        return ImageExtender.toNormalMap(hxd.Res.atlas.Rampager0_n);
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(this.getLib(), null, 0.5, 0.5, null, true, null, this.getNormalMap());
        this.spr.get_anim().registerStateAnim("jumpLoop", 20, null, function(): Bool {
        var frames: Float;
        if (this.cd.has("teleJumping")) {
            frames = this.cd.getF("teleJumping");
        } else {
            return false;
        }
        return frames / this.cd.baseFps >= 0.1;
    });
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
        this.spr.get_anim().registerStateAnim("run", 5, 1.5, function(): Bool {
        if (this.isWalking()) {
            return this.cd.has("rampage");
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("walk", 1, 1.1, this.isWalking);
        this.spr.get_anim().registerStateAnim("idle", 0, null, null);
        this.spr.get_anim().registerTransition("land", "idle", "rise", null, null, null);
        this.spr.get_anim().registerTransition("stun", "idle", "stunIdle", null, null, null);
        this.spr.get_anim().registerTransition("idle", "jumpLoad", "idleJumpLoad", cast 1, null, null);
        this.spr.get_anim().onEnterFrame = function(f: Int) {
        var anim: AnimManager = this.spr.get_anim();
        if (!anim.destroyed && anim.stack.length > 0) {
            if (anim.stack[0].group == "run" && (f == 3 || f == 9)) {
                this._level.lAudio.playEventAt(hxd.Res.sfx.enm.enm_rampager_step, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.getOldSkillInfos("rampage").props.height, null, null);
            }
        }
    };
    }

    public override function initSkills(): Void {
        super.initSkills();
        var inf: Data.Mob_skill = super.getOldSkillInfos("jumpBack");
        this.jumpBackSkl = super.createOldMobSkill(inf);
        this.jumpBackSkl.addSurroundingCircle(inf.radius);
        this.jumpBackSkl.dynOnChargeStart = () -> {
        this.spr.get_anim().stopWithStateAnims();
        this.spr.get_anim().play(inf.chargeAnim, null, null).loop(null).setSpeed(cast(inf.chargeAnimSpd, Float));
        return;
    };
        this.jumpBackSkl.dynOnExecute = (this_) -> {
        var dir: Int;
        var absDiff: Float;
        var left: Int;
        var pf: Platform;
        var aTarget: Entity = this.aTarget;
        if (aTarget == null) {
            dir = this.dir;
        } else {
            var cellX: Float = this.cx + this.xr;
            dir = ((aTarget.cx + aTarget.xr) * 24.0 < cellX * 24.0 ? -1 : 1);
        }
        this.dir = dir;
        this.spr.get_anim().stopWithStateAnims();
        this.jumpBackSkl.playReleaseSfx(null, null);
        var negDir: Int = -this.dir;
        if (this.get_pf() == null) {
            absDiff = 0.0;
        } else {
            var cellX: Float = this.cx + this.xr;
            if (negDir == -1) {
                left = this.get_pf().left;
            } else {
                pf = this.get_pf();
                left = pf.left + pf.wid - 1 + 1;
            }
            var diff: Float = cellX - left;
            absDiff = (diff < 0.0 ? -diff : diff);
        }
        if (absDiff >= cast(inf.props.distance, Float) / 2.0) {
            this.get_mvWalk().hJump(-1 * this.dir * cast(inf.props.distance, Float), 0.8, cast(inf.props.speed, Float), false);
        }
        return;
    };
        this.initAtk("chain 2", "chain 1", "fxRampagerAtkB");
        this.initAtk("chain 1", "chain 2", "fxRampagerAtkA");
        var inf2: Data.Mob_skill = super.getOldSkillInfos("rampage");
        this.rampageSkl = super.createOldMobSkill(inf2);
        this.rampageSkl.dynOnChargeStart = function() {
        this.rampageSkl.playChargeSfx(null, null);
        this.spr.get_anim().play("rage", null, null).loop(null);
        this._level.fx.wakeUp(this);
    };
        this.rampageSkl.dynOnExecute = (inf) -> {
        var cd2: tool.Cooldown = this.cd;
        cd2.setF("rampage", inf2.coolDown * this.cd.baseFps, false);
        var cd3: tool.Cooldown = this.cd;
        cd3.unset("unlockAnim");
        this.spr.get_anim().stopWithStateAnims();
        this.rampageSkl.playReleaseSfx(null, null);
        this.atkCount = 4;
        this._level.fx.dispShockWave(this.get_headX(), this.get_headY(), 120.0, null, null);
        return;
    };
        this.jumpData = new tool.skill.mobSkill.TeleJump.TeleJumpData();
        this.teleJump = super.addAttack_tool_skill_mobSkill_TeleJump(tool.skill.mobSkill.TeleJump, "teleportJump");
        this.teleJump.setTeleJumpData(this.jumpData);
        this.teleJump.listAlikes = function(): Array<Entity> {
        var result: Array<Entity> = ([] : Array<Entity>);
        for (item in this._level.getEntities(en.mob.Rampager)) {
            result.push(item);
        }
        return result;
    };
        var teleJumpExec: ((Float) -> Void) = this.teleJump.dynOnExecute;
        this.teleJump.dynOnExecute = function(ratio: Float): Void {
            this.cancelChain();
            teleJumpExec(ratio);
        };
        if (this.elite) {
            var matches = this.oldSkills.filter(function(skill) return skill.id == this.eliteSkillId);
            var eliteAtk: tool.skill.OldMobSkill = (cast matches[0] : tool.skill.OldMobSkill);
            if (eliteAtk != null) {
                var defaultCanUse = eliteAtk.canUse;
                if (defaultCanUse != null) {
                    eliteAtk.canUse = () -> {
        if (defaultCanUse()) {
            return !this.cd.has("rampage");
        }
        return false;
    };
                } else {
                    eliteAtk.canUse = () -> !this.cd.has("rampage");
                }
            }
        }
    }

    public function initAtk(id: String, chainWith: String, fxId: String): tool.skill.OldMobSkill {
        var inf: Data.Mob_skill = super.getOldSkillInfos(id);
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk.addFrontRect(inf.radius, 3.0, null, null, null);
        atk.dynOnChargeStart = () -> {
        this.spr.get_anim().play(inf.chargeAnim, null, null).setSpeed(cast(inf.chargeAnimSpd, Float));
        atk.playChargeSfx(null, null);
        return;
    };
        atk.dynOnAttackAnim = () -> {
        this.spr.get_anim().play(inf.execAnim, null, null).setSpeed(cast(inf.execAnimSpd, Float)).stopOnLastFrame();
        atk.playReleaseSfx(null, null);
        var p: HParticle = this._level.fx.playMobAttackAnim(this, fxId, 16777215, null, null);
        p.animSpd = atk.getCastSpeed();
        return;
    };
        atk.dynOnExecute = function(value: Float): Void {
            var bump: Float = this.dir * cast(inf.props.bump, Float);
            var life: Int = this.life;
            if (life > 0 && !this.destroyed) {
                var signBump: Int = (bump > 0.0 ? 1 : -1);
                var value3: Float = 0.5 + (this.dx + this.bdx + (bump < 0.0 ? -bump : bump)) * 5.0;
                var absDiff: Float;
                if (this.get_pf() == null) {
                    absDiff = 0.0;
                } else {
                    var cellX: Float = this.cx + this.xr;
                    var left: Int;
                    if (signBump == -1) {
                        left = this.get_pf().left;
                    } else {
                        var pf: Platform = this.get_pf();
                        left = pf.left + pf.wid - 1 + 1;
                    }
                    var diff: Float = cellX - left;
                    absDiff = (diff < 0.0 ? -diff : diff);
                }
                if (value3 < absDiff) {
                    this.bump(bump, 0.0, true);
                }
            }
            var this2: en.mob.Rampager = this;
            var atkCount: Int = this2.atkCount - 1;
            this2.atkCount = atkCount;
            var aTargetAlive: Bool;
            if (atkCount > 0) {
                var aTarget: Entity = this.aTarget;
                aTargetAlive = aTarget.life > 0 && !aTarget.destroyed;
            } else {
                aTargetAlive = false;
            }
            if (aTargetAlive) {
                var oldSkill: OldSkill = this.getOldSkill(chainWith);
                if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + chainWith;
                }
                var downcast: tool.skill.OldMobSkill = Std.downcast(oldSkill, tool.skill.OldMobSkill);
                this.queueAttack(downcast, false, null);
            } else {
                if (this._infos == null) {
                    var mobData: Data.Mob = Data.mob.byId.get(this.type);
                    this._infos = mobData;
                }
                this.lockAiS(cast(this._infos.props.delay, Float));
                var cd2: tool.Cooldown = this.cd;
                cd2.unset("rampage");
                var cd4: tool.Cooldown = this.cd;
                var cd3: tool.Cooldown = this.cd;
                if (this._infos == null) {
                    var mobData: Data.Mob = Data.mob.byId.get(this.type);
                    this._infos = mobData;
                }
                cd4.setF("unlockAnim", cast(this._infos.props.delay, Float) * cd3.baseFps, false);
                this.rampageSkl.resetCoolDown();
            }
        };
        atk.dynOnTouchEntity = (e) -> {
        var mobData: Data.Mob;
        tool.atk.AttackUtils.createFromMobAndHit(this, inf.power, null, e);
        if (e.life > 0 && !e.destroyed) {
            var bump: Float = this.dir * cast(inf.props.bump, Float);
            e.bump(bump * 0.5, 0.0, null);
        } else {
            var cd2: tool.Cooldown = this.cd;
            cd2.unset("rampage");
            var cd4: tool.Cooldown = this.cd;
            var cd3: tool.Cooldown = this.cd;
            if (this._infos == null) {
                mobData = Data.mob.byId.get(this.type);
                this._infos = mobData;
            }
            cd4.setF("unlockAnim", cast(this._infos.props.delay, Float) * cd3.baseFps, false);
        }
        return;
    };
        atk.canUse = function(): Bool {
        if (this.atkCount > 0) {
            return !this.cd.has("land");
        }
        return false;
    };
        atk.dynOnInterrupt = function(_arg): Void { this.cancelChain(); };
        return atk;
    }

    public override function getMoveSpeedMul(): Float {
        var moveSpeedMul: Float = super.getMoveSpeedMul();
        var speed: Null<Float>;
        if (this.cd.has("rampage") && super.get_mvWalk().curJump == null) {
            speed = this.infos.props.speed;
        } else {
            speed = cast 1;
        }
        return moveSpeedMul * cast(speed, Float);
    }

    public override function onDelayedVolteStart(): Void {
        super.onDelayedVolteStart();
        this.cancelChain();
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.aTarget != null) {
            if (this.aTarget.affects[48].length > 0 && (this.atkCount > 0 || this.cd.has("rampage"))) {
                this.cancelChain();
            }
        }
        if (this.affects[15].length > 0 && this.atkCount == 4) {
            var oldSkill: OldSkill = super.getOldSkill("chain 1");
            if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                throw "Not a OldMobSkill: " + "chain 1";
            }
            super.queueAttack(Std.downcast(oldSkill, tool.skill.OldMobSkill), false, null);
        }
    }

    public override function behaviourAi(): Void {
        if (this.cd.has("teleJumping")) {
            return;
        }
        super.behaviourAi();
        var flag: Bool;
        if (this._level != null) {
            var levelMap: level.LevelMap = this.getLevelMap();
            if (levelMap != null) {
                var levelMap2: level.LevelMap = this.getLevelMap();
                var cx2: Int = this.cx;
                var belowCy: Int = this.cy + 1;
                if ((cx2 >= 0 && cx2 < levelMap2.wid && belowCy >= 0 && belowCy < levelMap2.hei ? levelMap2.collisions[cx2 + belowCy * levelMap2.wid] & 1 != 0 : true) && this.yr >= this.getLevelMap().getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                    flag = true;
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        var levelMap3: level.LevelMap = this.getLevelMap();
                        var cx3: Int = this.cx;
                        var cy2: Int = this.cy;
                        flag = cx3 >= 0 && cx3 < levelMap3.wid && cy2 >= 0 && cy2 < levelMap3.hei && levelMap3.collisions[cx3 + cy2 * levelMap3.wid] & 512 != 0;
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
        var flag2: Bool;
        if (flag && this.aTarget != null && this.aTarget.canBeDetected() && !super.moveBlocked() && !this.cd.has("tJumpLock") && this.teleJump.isReady()) {
            var aTarget2: Entity = this.aTarget;
            if (aTarget2._level != null) {
                var levelMap4: level.LevelMap = aTarget2.getLevelMap();
                if (levelMap4 != null) {
                    var levelMap5: level.LevelMap = aTarget2.getLevelMap();
                    var cx4: Int = aTarget2.cx;
                    var belowATargetCy: Int = aTarget2.cy + 1;
                    if ((cx4 >= 0 && cx4 < levelMap5.wid && belowATargetCy >= 0 && belowATargetCy < levelMap5.hei ? levelMap5.collisions[cx4 + belowATargetCy * levelMap5.wid] & 1 != 0 : true) && aTarget2.yr >= aTarget2.getLevelMap().getGroundYr(aTarget2.cx, aTarget2.cy, aTarget2.xr, aTarget2.yr) && aTarget2.dy == 0.0) {
                        flag2 = true;
                    } else {
                        if (!aTarget2.ignoreSlopes && Math.abs(aTarget2.dy) < 0.1) {
                            var levelMap6: level.LevelMap = aTarget2.getLevelMap();
                            var cx5: Int = aTarget2.cx;
                            var cy3: Int = aTarget2.cy;
                            flag2 = cx5 >= 0 && cx5 < levelMap6.wid && cy3 >= 0 && cy3 < levelMap6.hei && levelMap6.collisions[cx5 + cy3 * levelMap6.wid] & 512 != 0;
                        } else {
                            flag2 = false;
                        }
                    }
                } else {
                    flag2 = false;
                }
            } else {
                flag2 = false;
            }
        } else {
            flag2 = false;
        }
        if (flag2 && this.aTarget.get_pf() != super.get_pf()) {
            this.teleJump.prepare(null);
        }
        var flag3: Bool;
        if (!this.cd.has("rampage")) {
            var flag4: Bool;
            if (pr.Game.ME.curLevel == this._level) {
                if (this._level.viewport != null) {
                    var viewport: Viewport;
                    viewport = this._level.viewport;
                    var cellX: Float = this.cx + this.xr;
                    var centerY: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                    var propsNear: Int = Std.int(cast(this.infos.props.near, Float));
                    var value3: Float = cellX * 24.0 - viewport.x;
                    if (((viewport.wid >> 1) + propsNear : Float) >= (value3 < 0.0 ? -value3 : value3)) {
                        var dy: Float = centerY - viewport.y;
                        flag4 = (dy < 0.0 ? -dy : dy) <= ((viewport.hei >> 1) + propsNear : Float);
                    } else {
                        flag4 = false;
                    }
                } else {
                    flag4 = false;
                }
            } else {
                flag4 = false;
            }
            var flag5: Bool;
            if (flag4) {
                if (this._level != null) {
                    var levelMap7: level.LevelMap = this.getLevelMap();
                    if (levelMap7 != null) {
                        var levelMap8: level.LevelMap = this.getLevelMap();
                        var cx6: Int = this.cx;
                        var belowCy: Int = this.cy + 1;
                        if ((cx6 >= 0 && cx6 < levelMap8.wid && belowCy >= 0 && belowCy < levelMap8.hei ? levelMap8.collisions[cx6 + belowCy * levelMap8.wid] & 1 != 0 : true) && this.yr >= this.getLevelMap().getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                            flag5 = true;
                        } else {
                            if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                var levelMap9: level.LevelMap = this.getLevelMap();
                                var cx7: Int = this.cx;
                                var cy4: Int = this.cy;
                                flag5 = cx7 >= 0 && cx7 < levelMap9.wid && cy4 >= 0 && cy4 < levelMap9.hei && levelMap9.collisions[cx7 + cy4 * levelMap9.wid] & 512 != 0;
                            } else {
                                flag5 = false;
                            }
                        }
                    } else {
                        flag5 = false;
                    }
                } else {
                    flag5 = false;
                }
            } else {
                flag5 = false;
            }
            flag3 = flag5 && !this.cd.has("land");
        } else {
            flag3 = false;
        }
        var flag6: Bool;
        if (flag3 && this.shouldGoRampage() && this.aTarget != null) {
            if (this.aTarget.inSanctuaryRoom(this)) {
                var roomAt: level.Room;
                if (this._level == null) {
                    roomAt = null;
                } else {
                    var levelMap10: level.LevelMap = this.getLevelMap();
                    roomAt = levelMap10.getRoomAt(this.cx, this.cy);
                }
                var aTarget3: Entity = this.aTarget;
                var roomAt2: level.Room;
                if (aTarget3._level == null) {
                    roomAt2 = null;
                } else {
                    var levelMap11: level.LevelMap = aTarget3.getLevelMap();
                    roomAt2 = levelMap11.getRoomAt(aTarget3.cx, aTarget3.cy);
                }
                flag6 = roomAt == roomAt2;
            } else {
                flag6 = true;
            }
        } else {
            flag6 = false;
        }
        if (flag6) {
            this.rampageSkl.prepare(null);
        }
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        super.onCooldownEnd(k, subIndex);
        if (k == "rampage") {
            this.move.stop();
        } else {
            if (k == "unlockAnim") {
                this.spr.get_anim().stopWithStateAnims();
                if (this.affects[15].length <= 0 && this.atkCount == 0) {
                    this.jumpBackSkl.prepareOnOwnerTarget(null, null);
                }
            }
        }
    }

    public override function canBeHitBy(by: Entity): Bool {
        if (super.canBeHitBy(by)) {
            return !this.cd.has("teleJumping");
        }
        return false;
    }

    public override function preUpdate(): Void {
        super.preUpdate();
        if (this.aTarget != null && Std.is(this.aTarget, en.Hero) && this.nemesisTarget != this.aTarget) {
            super.setNemesisTarget(this.aTarget);
        }
        if (this.aTarget != null && !this.aTarget.canBeDetected()) {
            super.setNemesisTarget(null);
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        this.teleJump.updateJump();
    }

    public function shouldGoRampage(): Bool {
        var flag: Bool;
        if (!(0.0 < this.rampageSkl.chargeF)) {
            if (this.affects[8].length <= 0) {
                if (this.affects[23].length <= 0 && this.aTarget != null) {
                    var aTarget2: Entity = this.aTarget;
                    var dir: Int = (aTarget2 == null ? this.dir : ((aTarget2.cx + aTarget2.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
                    flag = dir == this.dir;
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
        if (flag && this.aTarget.get_pf() == super.get_pf()) {
            var aTarget3: Entity = this.aTarget;
            flag2 = this.sightCheck(aTarget3);
        } else {
            flag2 = false;
        }
        if (flag2) {
            return this.aTarget.canBeDetected();
        }
        return false;
    }

    public function cancelChain(): Void {
        this.atkCount = 0;
        var cd2: tool.Cooldown = this.cd;
        cd2.unset("rampage");
        this.rampageSkl.resetCoolDown();
        super.resetQueuedOldSkill();
    }

    public override function onBreach(a: tool.atk.AttackData): Void {
        super.onBreach(a);
        this.cancelChain();
    }

    public override function onAffectChange(x: Int, isActive: Bool): Void {
        super.onAffectChange(x, isActive);
        if (x == 8) {
            if (this.affects[8].length > 0) {
                this.cancelChain();
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.Rampager.__eclids;
    }
}
