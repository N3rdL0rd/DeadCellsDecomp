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
        e.init();
        return e;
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
            var toolCdInst: tool.Cooldown.ToolCdInst = this.cd.fastCheck.get(this.cd.key("teleJumping"));
            if (toolCdInst == null) {
                frames = 0.0;
            } else {
                frames = toolCdInst.frames;
            }
        } else {
            return false;
        }
        return frames / this.cd.baseFps >= 0.1;
    });
        this.spr.get_anim().registerStateAnim("fall", 11, null, function(): Bool {
        var levelMap: LevelMap;
        var levelMap2: LevelMap;
        var arg0Cx: Int;
        var n: Int;
        var arg0Yr: Float;
        var levelMap3: LevelMap;
        var groundYr: Float;
        var flag: Bool;
        var levelMap4: LevelMap;
        var cx: Int;
        var cy: Int;
        var flag2: Bool;
        flag = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && { var value = (this._level == null ? null : this._level.map); var cx = this.cx; var cy = this.cy; cx >= 0 && cx < value.wid && cy >= 0 && cy < value.hei && value.collisions[cx + cy * value.wid] & 512 != 0; });
        if (flag) {
            return false;
        }
        return !(this.collisionMode == CollisionMode.Ladder || this.collisionMode == CollisionMode.WallGrab);
    });
        this.spr.get_anim().registerStateAnim("stun", 10, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15);
        this.spr.get_anim().registerStateAnim("land", 9, null, function(): Bool {
        var levelMap: LevelMap;
        var levelMap2: LevelMap;
        var arg0Cx: Int;
        var n: Int;
        var arg0Yr: Float;
        var levelMap3: LevelMap;
        var groundYr: Float;
        var flag: Bool;
        var levelMap4: LevelMap;
        var cx: Int;
        var cy: Int;
        flag = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && { var value = (this._level == null ? null : this._level.map); var cx = this.cx; var cy = this.cy; cx >= 0 && cx < value.wid && cy >= 0 && cy < value.hei && value.collisions[cx + cy * value.wid] & 512 != 0; });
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
        var inf: Rows.MobSkillRow = super.getOldSkillInfos("jumpBack");
        this.jumpBackSkl = super.createOldMobSkill(inf);
        this.jumpBackSkl.addSurroundingCircle(inf.radius);
        this.jumpBackSkl.dynOnChargeStart = () -> {
        this.spr.get_anim().stopWithStateAnims();
        var loop: AnimManager = this.spr.get_anim().play(inf.chargeAnim, null, null).loop(null);
        if (!loop.destroyed && loop.stack.length > 0) {
            loop.stack[loop.stack.length - 1].speed = cast(inf.chargeAnimSpd, Float);
        }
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
        var dir2: Int = (dir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != dir2) {
            this.onDirChange(dir2);
        }
        @:bypassAccessor this.dir = dir2;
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
        var inf2: Rows.MobSkillRow = super.getOldSkillInfos("rampage");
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
        for (item in (cast this._level.entitiesByClass.get(23316) : Array<en.mob.Rampager>)) {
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
        var inf: Rows.MobSkillRow = super.getOldSkillInfos(id);
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk.addFrontRect(inf.radius, 3.0, null, null, null);
        atk.dynOnChargeStart = () -> {
        var play: AnimManager = this.spr.get_anim().play(inf.chargeAnim, null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = cast(inf.chargeAnimSpd, Float);
        }
        atk.playChargeSfx(null, null);
        return;
    };
        atk.dynOnAttackAnim = () -> {
        var play: AnimManager = this.spr.get_anim().play(inf.execAnim, null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = cast(inf.execAnimSpd, Float);
        }
        play.stopOnLastFrame();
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
                    var cellX: Float;
                    cellX = this.cx + this.xr;
                    var left: Int;
                    if (signBump == -1) {
                        left = this.get_pf().left;
                    } else {
                        var pf: Platform;
                        pf = this.get_pf();
                        left = pf.left + pf.wid - 1 + 1;
                    }
                    var diff: Float;
                    diff = cellX - left;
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
                    var mobData: Rows.MobRow;
                    mobData = Data.mob.byId.get(this.type);
                    this._infos = mobData;
                }
                this.lockAiS(cast(this._infos.props.delay, Float));
                var cd2: tool.Cooldown = this.cd;
                cd2.unset("rampage");
                var cd4: tool.Cooldown = this.cd;
                var cd3: tool.Cooldown = this.cd;
                if (this._infos == null) {
                    var mobData: Rows.MobRow;
                    mobData = Data.mob.byId.get(this.type);
                    this._infos = mobData;
                }
                cd4.setF("unlockAnim", cast(this._infos.props.delay, Float) * cd3.baseFps, false);
                this.rampageSkl.resetCoolDown();
            }
        };
        atk.dynOnTouchEntity = (e) -> {
        var mobData: Rows.MobRow;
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
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            speed = this._infos.props.speed;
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
            var levelMap: level.LevelMap;
            if (this._level == null) {
                levelMap = null;
            } else {
                levelMap = this._level.map;
            }
            if (levelMap != null) {
                var levelMap2: level.LevelMap;
                if (this._level == null) {
                    levelMap2 = null;
                } else {
                    levelMap2 = this._level.map;
                }
                var cx2: Int;
                cx2 = this.cx;
                var belowCy: Int;
                belowCy = this.cy + 1;
                if ((cx2 >= 0 && cx2 < levelMap2.wid && belowCy >= 0 && belowCy < levelMap2.hei ? levelMap2.collisions[cx2 + belowCy * levelMap2.wid] & 1 != 0 : true) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                    flag = true;
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        var levelMap3: level.LevelMap;
                        if (this._level == null) {
                            levelMap3 = null;
                        } else {
                            levelMap3 = this._level.map;
                        }
                        var cx3: Int;
                        cx3 = this.cx;
                        var cy2: Int;
                        cy2 = this.cy;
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
                var levelMap4: level.LevelMap;
                if (aTarget2._level == null) {
                    levelMap4 = null;
                } else {
                    levelMap4 = aTarget2._level.map;
                }
                if (levelMap4 != null) {
                    var levelMap5: level.LevelMap;
                    if (aTarget2._level == null) {
                        levelMap5 = null;
                    } else {
                        levelMap5 = aTarget2._level.map;
                    }
                    var cx4: Int;
                    cx4 = aTarget2.cx;
                    var belowATargetCy: Int;
                    belowATargetCy = aTarget2.cy + 1;
                    if ((cx4 >= 0 && cx4 < levelMap5.wid && belowATargetCy >= 0 && belowATargetCy < levelMap5.hei ? levelMap5.collisions[cx4 + belowATargetCy * levelMap5.wid] & 1 != 0 : true) && aTarget2.yr >= (aTarget2._level == null ? null : aTarget2._level.map).getGroundYr(aTarget2.cx, aTarget2.cy, aTarget2.xr, aTarget2.yr) && aTarget2.dy == 0.0) {
                        flag2 = true;
                    } else {
                        if (!aTarget2.ignoreSlopes && Math.abs(aTarget2.dy) < 0.1) {
                            var levelMap6: level.LevelMap;
                            if (aTarget2._level == null) {
                                levelMap6 = null;
                            } else {
                                levelMap6 = aTarget2._level.map;
                            }
                            var cx5: Int;
                            cx5 = aTarget2.cx;
                            var cy3: Int;
                            cy3 = aTarget2.cy;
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
                    var cellX: Float;
                    cellX = this.cx + this.xr;
                    var centerY: Float;
                    centerY = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                    if (this._infos == null) {
                        this._infos = Data.mob.byId.get(this.type);
                    }
                    var propsNear: Int;
                    propsNear = Std.int(cast(this._infos.props.near, Float));
                    var value3: Float;
                    value3 = cellX * 24.0 - viewport.x;
                    if (((viewport.wid >> 1) + propsNear : Float) >= (value3 < 0.0 ? -value3 : value3)) {
                        var dy: Float;
                        dy = centerY - viewport.y;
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
                    var levelMap7: level.LevelMap;
                    if (this._level == null) {
                        levelMap7 = null;
                    } else {
                        levelMap7 = this._level.map;
                    }
                    if (levelMap7 != null) {
                        var levelMap8: level.LevelMap;
                        if (this._level == null) {
                            levelMap8 = null;
                        } else {
                            levelMap8 = this._level.map;
                        }
                        var cx6: Int;
                        cx6 = this.cx;
                        var belowCy: Int;
                        belowCy = this.cy + 1;
                        if ((cx6 >= 0 && cx6 < levelMap8.wid && belowCy >= 0 && belowCy < levelMap8.hei ? levelMap8.collisions[cx6 + belowCy * levelMap8.wid] & 1 != 0 : true) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                            flag5 = true;
                        } else {
                            if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                var levelMap9: level.LevelMap;
                                if (this._level == null) {
                                    levelMap9 = null;
                                } else {
                                    levelMap9 = this._level.map;
                                }
                                var cx7: Int;
                                cx7 = this.cx;
                                var cy4: Int;
                                cy4 = this.cy;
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
                    var levelMap10: level.LevelMap;
                    if (this._level == null) {
                        levelMap10 = null;
                    } else {
                        levelMap10 = this._level.map;
                    }
                    roomAt = levelMap10.getRoomAt(this.cx, this.cy);
                }
                var aTarget3: Entity;
                aTarget3 = this.aTarget;
                var roomAt2: level.Room;
                if (aTarget3._level == null) {
                    roomAt2 = null;
                } else {
                    var levelMap11: level.LevelMap;
                    if (aTarget3._level == null) {
                        levelMap11 = null;
                    } else {
                        levelMap11 = aTarget3._level.map;
                    }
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
                    var aTarget2: Entity;
                    aTarget2 = this.aTarget;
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
            var flag3:Bool = false;
            var n:Null<Int> = null;
            var roundtripReceiver:Entity = this;
            var hasColl: Bool;
            if (Std.is(aTarget3, en.inter.Door) || Std.is(aTarget3, en.active.EtheralDoorSocle)) {
                var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                var cx2: Int;
                cx2 = aTarget3.cx;
                var cy2: Int;
                cy2 = aTarget3.cy;
                hasColl = levelMap.hasColl(cx2, cy2);
            } else {
                hasColl = false;
            }
            if (hasColl) {
                flag2 = super.sightCheckCase(aTarget3.cx - 1, aTarget3.cy, (null : Null<Int>)) || super.sightCheckCase(aTarget3.cx + 1, aTarget3.cy, (null : Null<Int>));
            } else {
                var cx: Int;
                cx = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                var centerCy: Int;
                centerCy = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                var aTargetCx: Int;
                aTargetCx = Std.int((aTarget3.cx + aTarget3.xr) * 24.0 / 24.0);
                var aTargetCenterCy: Int;
                aTargetCenterCy = Std.int(((aTarget3.cy + aTarget3.yr) * 24.0 - aTarget3.hei * 0.5) / 24.0);
                if (n != null) {
                    var n6: Int;
                    n6 = cx;
                    var n7: Int;
                    n7 = centerCy;
                    var n8: Int;
                    n8 = aTargetCx;
                    var n9: Int;
                    n9 = aTargetCenterCy;
                    var levelMap2: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                    var levelMap3: LevelMap;
                    var flag4: Bool;
                    if (!(cx >= 0 && cx < levelMap2.wid && centerCy >= 0 && centerCy < levelMap2.hei) || levelMap2.hasColl(cx, centerCy) && levelMap2.collisions[cx + centerCy * levelMap2.wid] & 4 == 0) {
                        if (flag3) {
                            if ((this : Entity)._level == null) {
                                levelMap3 = null;
                            } else {
                                levelMap3 = (this : Entity)._level.map;
                            }
                            if (cx >= 0 && cx < levelMap3.wid && centerCy >= 0 && centerCy < levelMap3.hei) {
                                if (levelMap3.collisions[cx + centerCy * levelMap3.wid] & 8 != 0) {
                                    if (levelMap3.hasColl(cx, centerCy + 1)) {
                                        var roundtripIndex = centerCy - 1;
                                        flag4 = cx >= 0 && cx < levelMap3.wid && roundtripIndex >= 0 && roundtripIndex < levelMap3.hei && levelMap3.collisions[cx + (roundtripIndex) * levelMap3.wid] & 512 != 0;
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
                    var flag5: Bool;
                    if (!flag4) {
                        var levelMap4: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                        var n10: Int;
                        n10 = cast(n, Int);
                        var cellIdx: Int;
                        cellIdx = cx + centerCy * levelMap4.wid;
                        if (cellIdx >= levelMap4.fastSpots.length) {
                            flag5 = false;
                        } else {
                            var fastSpot: SpotFlags;
                            fastSpot = levelMap4.fastSpots[cellIdx];
                            if (fastSpot != null && (n10 > 31 ? fastSpot.high : fastSpot.low) & 1 << n10 != 0) { flag5 = true; } else { flag5 = false; }
                        }
                    } else {
                        flag5 = true;
                    }
                    var flag6: Bool;
                    if (flag5) {
                        var levelMap5: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                        var levelMap6: LevelMap;
                        var flag7: Bool;
                        if (!(aTargetCx >= 0 && aTargetCx < levelMap5.wid && aTargetCenterCy >= 0 && aTargetCenterCy < levelMap5.hei) || levelMap5.hasColl(aTargetCx, aTargetCenterCy) && levelMap5.collisions[aTargetCx + aTargetCenterCy * levelMap5.wid] & 4 == 0) {
                            if (flag3) {
                                if ((this : Entity)._level == null) {
                                    levelMap6 = null;
                                } else {
                                    levelMap6 = (this : Entity)._level.map;
                                }
                                if (aTargetCx >= 0 && aTargetCx < levelMap6.wid && aTargetCenterCy >= 0 && aTargetCenterCy < levelMap6.hei) {
                                    if (levelMap6.collisions[aTargetCx + aTargetCenterCy * levelMap6.wid] & 8 != 0) {
                                        if (levelMap6.hasColl(aTargetCx, aTargetCenterCy + 1)) {
                                            var roundtripIndex = aTargetCenterCy - 1;
                                            flag7 = aTargetCx >= 0 && aTargetCx < levelMap6.wid && roundtripIndex >= 0 && roundtripIndex < levelMap6.hei && levelMap6.collisions[aTargetCx + (roundtripIndex) * levelMap6.wid] & 512 != 0;
                                        } else {
                                            flag7 = true;
                                        }
                                    } else {
                                        flag7 = false;
                                    }
                                } else {
                                    flag7 = false;
                                }
                            } else {
                                flag7 = false;
                            }
                        } else {
                            flag7 = true;
                        }
                        var flag8: Bool;
                        if (!flag7) {
                            var levelMap7: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                            var n12: Int;
                            n12 = cast(n, Int);
                            var cellIdx: Int;
                            cellIdx = aTargetCx + aTargetCenterCy * levelMap7.wid;
                            if (cellIdx >= levelMap7.fastSpots.length) {
                                flag8 = false;
                            } else {
                                var fastSpot2: SpotFlags;
                                fastSpot2 = levelMap7.fastSpots[cellIdx];
                                if (fastSpot2 != null && (n12 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << n12 != 0) { flag8 = true; } else { flag8 = false; }
                            }
                        } else {
                            flag8 = true;
                        }
                        flag6 = !flag8;
                    } else {
                        flag6 = true;
                    }
                    if (flag6) {
                        flag2 = false;
                    } else {
                        var diff: Int;
                        diff = aTargetCenterCy - centerCy;
                        var diff2: Int;
                        diff2 = aTargetCx - cx;
                        var absDiff: Int;
                        absDiff = (diff < 0 ? -diff : diff);
                        var absDiff2: Int;
                        absDiff2 = (diff2 < 0 ? -diff2 : diff2);
                        var flag9: Bool;
                        flag9 = absDiff > absDiff2;
                        if (flag9) {
                            n6 = centerCy;
                            n7 = cx;
                            n8 = aTargetCenterCy;
                            n9 = aTargetCx;
                        }
                        if (n8 < n6) {
                            var n18: Int;
                            n18 = n6;
                            n6 = n8;
                            n8 = n18;
                            var n19: Int;
                            n19 = n7;
                            n7 = n9;
                            n9 = n19;
                        }
                        var diff3: Int;
                        diff3 = n8 - n6;
                        var diff4: Int;
                        diff4 = n9 - n7;
                        var absDiff4: Int;
                        var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                        absDiff4 = Math.floor(absDiff3);
                        var n24: Int;
                        n24 = Math.floor(diff3 / 2.0);
                        var n25: Int;
                        n25 = n7;
                        var n26: Int;
                        n26 = (n7 < n9 ? 1 : -1);
                        var flag10: Bool;
                        flag10 = true;
                        if (flag9) {
                            for (i in n6...(n8 + 1)) {
                                var levelMap8: LevelMap = (roundtripReceiver._level == null ? null : roundtripReceiver._level.map);
                                var levelMap9: LevelMap;
                                var flag11: Bool;
                                if (!(n25 >= 0 && n25 < levelMap8.wid && i >= 0 && i < levelMap8.hei) || (n25 >= 0 && n25 < levelMap8.wid && i >= 0 && i < levelMap8.hei ? levelMap8.collisions[n25 + i * levelMap8.wid] & 1 != 0 : true) && levelMap8.collisions[n25 + i * levelMap8.wid] & 4 == 0) {
                                    if (flag3) {
                                        if (roundtripReceiver._level == null) {
                                            levelMap9 = null;
                                        } else {
                                            levelMap9 = roundtripReceiver._level.map;
                                        }
                                        if (n25 >= 0 && n25 < levelMap9.wid && i >= 0 && i < levelMap9.hei) {
                                            if (levelMap9.collisions[n25 + i * levelMap9.wid] & 8 != 0) {
                                                if (levelMap9.hasColl(n25, i + 1)) {
                                                    var roundtripIndex = i - 1;
                                                    flag11 = n25 >= 0 && n25 < levelMap9.wid && roundtripIndex >= 0 && roundtripIndex < levelMap9.hei && levelMap9.collisions[n25 + (roundtripIndex) * levelMap9.wid] & 512 != 0;
                                                } else {
                                                    flag11 = true;
                                                }
                                            } else {
                                                flag11 = false;
                                            }
                                        } else {
                                            flag11 = false;
                                        }
                                    } else {
                                        flag11 = false;
                                    }
                                } else {
                                    flag11 = true;
                                }
                                var flag12: Bool;
                                if (!flag11) {
                                    var levelMap10: LevelMap = (roundtripReceiver._level == null ? null : roundtripReceiver._level.map);
                                    var n27: Int;
                                    n27 = cast(n, Int);
                                    var cellIdx: Int;
                                    cellIdx = n25 + i * levelMap10.wid;
                                    if (cellIdx >= levelMap10.fastSpots.length) {
                                        flag12 = false;
                                    } else {
                                        var fastSpot3: SpotFlags;
                                        fastSpot3 = levelMap10.fastSpots[cellIdx];
                                        if (fastSpot3 != null && (n27 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << n27 != 0) { flag12 = true; } else { flag12 = false; }
                                    }
                                } else {
                                    flag12 = true;
                                }
                                if (!flag12) {
                                    flag10 = false;
                                    break;
                                }
                                var diff: Int;
                                diff = n24 - absDiff4;
                                n24 = diff;
                                if (diff < 0) {
                                    n25 += n26;
                                    n24 += diff3;
                                }
                            }
                        } else {
                            for (i2 in n6...(n8 + 1)) {
                                var levelMap11: LevelMap = (roundtripReceiver._level == null ? null : roundtripReceiver._level.map);
                                var levelMap12: LevelMap;
                                var flag13: Bool;
                                if (!(i2 >= 0 && i2 < levelMap11.wid && n25 >= 0 && n25 < levelMap11.hei) || (i2 >= 0 && i2 < levelMap11.wid && n25 >= 0 && n25 < levelMap11.hei ? levelMap11.collisions[i2 + n25 * levelMap11.wid] & 1 != 0 : true) && levelMap11.collisions[i2 + n25 * levelMap11.wid] & 4 == 0) {
                                    if (flag3) {
                                        if (roundtripReceiver._level == null) {
                                            levelMap12 = null;
                                        } else {
                                            levelMap12 = roundtripReceiver._level.map;
                                        }
                                        if (i2 >= 0 && i2 < levelMap12.wid && n25 >= 0 && n25 < levelMap12.hei) {
                                            if (levelMap12.collisions[i2 + n25 * levelMap12.wid] & 8 != 0) {
                                                if (levelMap12.hasColl(i2, n25 + 1)) {
                                                    var roundtripIndex = n25 - 1;
                                                    flag13 = i2 >= 0 && i2 < levelMap12.wid && roundtripIndex >= 0 && roundtripIndex < levelMap12.hei && levelMap12.collisions[i2 + (roundtripIndex) * levelMap12.wid] & 512 != 0;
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
                                var flag14: Bool;
                                if (!flag13) {
                                    var levelMap13: LevelMap = (roundtripReceiver._level == null ? null : roundtripReceiver._level.map);
                                    var n30: Int;
                                    n30 = cast(n, Int);
                                    var cellIdx: Int;
                                    cellIdx = i2 + n25 * levelMap13.wid;
                                    if (cellIdx >= levelMap13.fastSpots.length) {
                                        flag14 = false;
                                    } else {
                                        var fastSpot4: SpotFlags;
                                        fastSpot4 = levelMap13.fastSpots[cellIdx];
                                        if (fastSpot4 != null && (n30 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << n30 != 0) { flag14 = true; } else { flag14 = false; }
                                    }
                                } else {
                                    flag14 = true;
                                }
                                if (!flag14) {
                                    flag10 = false;
                                    break;
                                }
                                var diff: Int;
                                diff = n24 - absDiff4;
                                n24 = diff;
                                if (diff < 0) {
                                    n25 += n26;
                                    n24 += diff3;
                                }
                            }
                        }
                        flag2 = flag10;
                    }
                } else {
                    var n33: Int;
                    n33 = cx;
                    var n34: Int;
                    n34 = centerCy;
                    var n35: Int;
                    n35 = aTargetCx;
                    var n36: Int;
                    n36 = aTargetCenterCy;
                    var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool) = (flag3 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                    if (!(isPositionEmptyWithoutOneWay(cx, centerCy) && isPositionEmptyWithoutOneWay(aTargetCx, aTargetCenterCy))) {
                        flag2 = false;
                    } else {
                        var diff: Int;
                        diff = aTargetCenterCy - centerCy;
                        var diff2: Int;
                        diff2 = aTargetCx - cx;
                        var absDiff: Int;
                        absDiff = (diff < 0 ? -diff : diff);
                        var absDiff2: Int;
                        absDiff2 = (diff2 < 0 ? -diff2 : diff2);
                        var flag15: Bool;
                        flag15 = absDiff > absDiff2;
                        if (flag15) {
                            n33 = centerCy;
                            n34 = cx;
                            n35 = aTargetCenterCy;
                            n36 = aTargetCx;
                        }
                        if (n35 < n33) {
                            var n41: Int;
                            n41 = n33;
                            n33 = n35;
                            n35 = n41;
                            var n42: Int;
                            n42 = n34;
                            n34 = n36;
                            n36 = n42;
                        }
                        var diff3: Int;
                        diff3 = n35 - n33;
                        var diff4: Int;
                        diff4 = n36 - n34;
                        var absDiff4: Int;
                        var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                        absDiff4 = Math.floor(absDiff3);
                        var n47: Int;
                        n47 = Math.floor(diff3 / 2.0);
                        var n48: Int;
                        n48 = n34;
                        var n49: Int;
                        n49 = (n34 < n36 ? 1 : -1);
                        var flag16: Bool;
                        flag16 = true;
                        if (flag15) {
                            for (i3 in n33...(n35 + 1)) {
                                if (!isPositionEmptyWithoutOneWay(n48, i3)) {
                                    flag16 = false;
                                    break;
                                }
                                var diff: Int;
                                diff = n47 - absDiff4;
                                n47 = diff;
                                if (diff < 0) {
                                    n48 += n49;
                                    n47 += diff3;
                                }
                            }
                        } else {
                            for (i4 in n33...(n35 + 1)) {
                                if (!isPositionEmptyWithoutOneWay(i4, n48)) {
                                    flag16 = false;
                                    break;
                                }
                                var diff: Int;
                                diff = n47 - absDiff4;
                                n47 = diff;
                                if (diff < 0) {
                                    n48 += n49;
                                    n47 += diff3;
                                }
                            }
                        }
                        flag2 = flag16;
                    }
                }
            }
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
