// This file has been completely decompiled.
package en.mob;

import level.LevelMap;
import level.Platform;
import libs.StdUtils.ArrayStd;
import libs.data.GetAudio;
import libs.data.SoundType;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;

class SoreLooser extends en.Mob {
    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.SoreLooser {
        var e: en.mob.SoreLooser = new en.mob.SoreLooser(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public static var __eclids: Array<Int> = [8735, 32068, 38538];

    public var runFx: HSprite;
    public var teleJump: tool.skill.mobSkill.TeleJump;
    @:s public var jumpData: tool.skill.mobSkill.TeleJump.TeleJumpData;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "SoreLooser", dmgTier, lifeTier);
        this.hei = 48.0;
        this.radius = 16.32;
        this.multGlobalCD = 2.0;
        super.setAffectResist(89, 0.9);
        super.setAffectResist(90, 0.9);
        super.setAffectResist(88, 0.9);
        super.setAffectResist(91, 0.9);
        super.setAffectS(25, 99999.0);
        super.setAffectS(76, 99999.0);
    }

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/soreLooser.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/soreLooser0_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.get_anim().registerStateAnim("fall", 11, null, function(): Bool {
        var get2: LevelMap;
        var levelMap: LevelMap;
        var levelMap2: LevelMap;
        var levelMap3: LevelMap;
        var flag: Bool;
        var flag2: Bool;
        if (this._level != null) {
            get2 = this._level == null ? null : this._level.map;
            if (get2 != null) {
                levelMap = this._level == null ? null : this._level.map;
                if (levelMap.hasColl(this.cx, this.cy + 1)) {
                    levelMap2 = this._level == null ? null : this._level.map;
                    if (this.yr >= levelMap2.getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                        flag = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            levelMap3 = this._level == null ? null : this._level.map;
                            flag = this.cx >= 0 && this.cx < levelMap3.wid && this.cy >= 0 && this.cy < levelMap3.hei && levelMap3.collisions[this.cx + this.cy * levelMap3.wid] & 512 != 0;
                        } else {
                            flag = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        levelMap3 = this._level == null ? null : this._level.map;
                        flag = this.cx >= 0 && this.cx < levelMap3.wid && this.cy >= 0 && this.cy < levelMap3.hei && levelMap3.collisions[this.cx + this.cy * levelMap3.wid] & 512 != 0;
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
        if (!flag) {
            flag2 = this.collisionMode == CollisionMode.Ladder || this.collisionMode == CollisionMode.WallGrab;
        } else {
            return false;
        }
        return !flag2;
    });
        this.spr.get_anim().registerStateAnim("stun", 10, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15);
        this.spr.get_anim().registerStateAnim("land", 9, null, function(): Bool {
        var get2: LevelMap;
        var levelMap: LevelMap;
        var levelMap2: LevelMap;
        var levelMap3: LevelMap;
        var flag: Bool;
        if (this._level != null) {
            get2 = this._level == null ? null : this._level.map;
            if (get2 != null) {
                levelMap = this._level == null ? null : this._level.map;
                if (levelMap.hasColl(this.cx, this.cy + 1)) {
                    levelMap2 = this._level == null ? null : this._level.map;
                    if (this.yr >= levelMap2.getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                        flag = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            levelMap3 = this._level == null ? null : this._level.map;
                            flag = this.cx >= 0 && this.cx < levelMap3.wid && this.cy >= 0 && this.cy < levelMap3.hei && levelMap3.collisions[this.cx + this.cy * levelMap3.wid] & 512 != 0;
                        } else {
                            flag = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        levelMap3 = this._level == null ? null : this._level.map;
                        flag = this.cx >= 0 && this.cx < levelMap3.wid && this.cy >= 0 && this.cy < levelMap3.hei && levelMap3.collisions[this.cx + this.cy * levelMap3.wid] & 512 != 0;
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
        if (flag) {
            return this.cd.fastCheck.exists(65011712);
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("run", 2, null, () -> this.isWalking() && this.aTarget != null);
        this.spr.get_anim().registerStateAnim("walk", 1, null, this.isWalking);
        this.spr.get_anim().registerStateAnim("idle", 0, null, null);
        this.spr.get_anim().registerTransition("land", "idle", "rise", null, null, null);
        this.spr.get_anim().registerTransition("land", "walk", "rise", null, null, null);
        this.spr.get_anim().registerTransition("land", "run", "rise", null, null, null);
        this.spr.get_anim().registerTransition("stun", "idle", "stunIdle", null, null, null);
        this.sprScaleX = this.sprScaleY = 0.9 + Math.random() * 0.09999999999999998;
        this.runFx = new HSprite(Assets.fxEnemy, "fxSoreLooserRun", this.spr);
        var runFxPivot: SpritePivot = this.runFx.pivot;
        runFxPivot.centerFactorX = 0.5;
        runFxPivot.centerFactorY = 0.5;
        runFxPivot.usingFactor = true;
        runFxPivot.isUndefined = false;
        this.runFx.set_visible(false);
    }

    public override function tryToPreventDeath(a: tool.atk.AttackData, prevLife: Float): Bool {
        if (super.tryToPreventDeath(a, prevLife)) {
            return true;
        }
        if (a.source != null && (Std.is(a.source, en.Hero) || Std.is(a.source, en.Pet) || Std.is(a.source, en.pet.PetMob) || Std.is(a.source, en.Active) || Std.is(a.source, en.Homunculus))) {
            this._level.fx.playEnmAnim("fxSoreLooserDeath", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, null, null, false);
            this._level.lAudio.playEventAt(GetAudio.inlineL62(Audio.a, "sore_looser_curse", SoundType.Enm), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
            this._level.game.hero.curse(3, null, true);
        }
        return false;
    }

    public override function initSkills(): Void {
        super.initSkills();
        this.jumpData = new tool.skill.mobSkill.TeleJump.TeleJumpData();
        this.teleJump = super.addAttack_tool_skill_mobSkill_TeleJump(tool.skill.mobSkill.TeleJump, "teleportJump");
        this.teleJump.setTeleJumpData(this.jumpData);
        this.teleJump.listAlikes = function(): Array<Entity> {
        var result: Array<Entity> = ([] : Array<Entity>);
        for (item in (cast pr.Level.inlineL41(this._level.entitiesByClass, 8735) : Array<en.mob.SoreLooser>)) {
            result.push(item);
        }
        return result;
    };
        this.teleJump.chooseDestination = this.getJumpingSpot;
        this.teleJump.onJumpEnd = function() {
        var value: Float;
        var left: Int;
        this.setPosPixel(this.jumpData.jumpTo.x, this.jumpData.jumpTo.y);
        var value2: Float = 0.15 * this.dir;
        if (this.life > 0 && !this.destroyed) {
            var n: Int = (value2 > 0.0 ? 1 : -1);
            var value3: Float = 0.5 + (this.dx + this.bdx + (value2 < 0.0 ? -value2 : value2)) * 5.0;
            if (this.get_pf() == null) {
                value = 0.0;
            } else {
                var value4: Float = this.cx + this.xr;
                if (n == -1) {
                    left = this.get_pf().left;
                } else {
                    var pf: Platform = this.get_pf();
                    left = pf.left + pf.wid - 1 + 1;
                }
                var value5: Float = value4 - left;
                value = (value5 < 0.0 ? -value5 : value5);
            }
            if (value3 < value) {
                this.bump(value2, 0.0, true);
            }
        }
        this.teleJump.playHitSfx(null, null);
        var arg0Cd: tool.Cooldown = this.cd;
        arg0Cd._unsetK(73400320);
        var arg0Cd2: tool.Cooldown = this.cd;
        arg0Cd2._unsetK(511705088);
        this.setDepth(Const.DP_ROOM_MAIN);
        this.collisionMode = CollisionMode.Normal;
        this.hasGravity = true;
        this.enableRepelling();
        this.teleJump.startCooldown(null);
        this.lockAiS(this.teleJump.infos.lockAiAfter);
        var arg0Cd3: tool.Cooldown = this.cd;
        arg0Cd3._setF(65011712, this.teleJump.infos.lockAiAfter * 0.5 * this.cd.baseFps, false);
        this.teleJump.onJumpEndCallback();
    };
        var shuffle: hl.types.ArrayObj<tool.skill.Skill> = (cast (ArrayStd.shuffle((cast this.skills : Array<Dynamic>), null)) : hl.types.ArrayObj<tool.skill.Skill>);
    }

    public override function getMoveSpeedMul(): Float {
        var moveSpeedMul: Float = super.getMoveSpeedMul();
        var speed: Null<Float>;
        if (this.aTarget != null) {
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            speed = this._infos.props.speed;
        } else {
            speed = cast 1;
        }
        return moveSpeedMul * cast(speed, Float);
    }

    public function getJumpingSpot(): { var x: Int; var y: Int; } {
        var mob: en.mob.SoreLooser = this;
        if (this.aTarget.get_pf() != null) {
            var list: Array<{ var x: Int; var y: Int; }> = ([] : Array<{ var x: Int; var y: Int; }>);
            for (point in this.aTarget.get_pf().getPoints()) {
                list.push({ x: point.cx, y: point.cy });
            }
            var dh: tool.DecisionHelper<Dynamic> = new tool.DecisionHelper((cast list : Array<Dynamic>));
            for (i in 0...(dh.elementsCount)) {
                var flag: Bool;
                if (!dh.all[i].out) {
                    var item2: { var x: Int; var y: Int; };
                    item2 = dh.all[i].item;
                    flag = !(Math.abs(mob.aTarget.cx - item2.x) <= 6.0 && Math.abs(mob.aTarget.cx - item2.x) > 1.0);
                } else {
                    flag = false;
                }
                if (flag) {
                    dh.all[i].out = true;
                }
            }
            for (i2 in 0...(dh.elementsCount)) {
                if (!dh.all[i2].out) {
                    var all: tool.DecisionHelper.DecisionElement<Dynamic>;
                    all = dh.all[i2];
                    all.score += (((mob.aTarget.cx > (cast dh.all[i2].item : { var x: Int; var y: Int; }).x ? -1 : 1) == mob.aTarget.dir ? 5.0 : 0.0));
                }
            }
            for (i3 in 0...(dh.elementsCount)) {
                if (!dh.all[i3].out) {
                    var item3: { var x: Int; var y: Int; };
                    item3 = dh.all[i3].item;
                    var all2: tool.DecisionHelper.DecisionElement<Dynamic>;
                    all2 = dh.all[i3];
                    all2.score += Math.random();
                }
            }
            return cast dh.getBest();
        }
        return null;
    }

    public override function behaviourAi(): Void {
        if (this.cd.fastCheck.exists(73400320)) {
            return;
        }
        if (this.nemesisTarget != null) {
            super.setAttackTarget(this.nemesisTarget);
        }
        if (this.aTarget != null && this.aTarget.canBeDetected()) {
            var aTarget3: Entity = this.aTarget;
            var value: Float = aTarget3.cx + aTarget3.xr - (this.cx + this.xr);
            var distCx: Float = (value < 0.0 ? -value : value);
            var flag: Bool;
            if (this._level != null) {
                var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                if (levelMap != null) {
                    var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
                    var cx2: Int;
                    cx2 = this.cx;
                    var n: Int;
                    n = this.cy + 1;
                    var levelMap3: LevelMap;
                    var cx: Int;
                    var cy: Int;
                    if ((levelMap2.hasColl(cx2, n)) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                        flag = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                levelMap3 = null;
                            } else {
                                levelMap3 = this._level.map;
                            }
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
            var flag2: Bool;
            if (flag) {
                var aTarget2: Entity;
                aTarget2 = this.aTarget;
                if (aTarget2._level != null) {
                    var levelMap4: LevelMap = (aTarget2._level == null ? null : aTarget2._level.map);
                    if (levelMap4 != null) {
                        var levelMap5: LevelMap = (aTarget2._level == null ? null : aTarget2._level.map);
                        var cx3: Int;
                        cx3 = aTarget2.cx;
                        var n2: Int;
                        n2 = aTarget2.cy + 1;
                        var levelMap6: LevelMap;
                        var cx6: Int;
                        var cy2: Int;
                        if ((levelMap5.hasColl(cx3, n2)) && aTarget2.yr >= (aTarget2._level == null ? null : aTarget2._level.map).getGroundYr(aTarget2.cx, aTarget2.cy, aTarget2.xr, aTarget2.yr) && aTarget2.dy == 0.0) {
                            flag2 = true;
                        } else {
                            if (!aTarget2.ignoreSlopes && Math.abs(aTarget2.dy) < 0.1) {
                                if (aTarget2._level == null) {
                                    levelMap6 = null;
                                } else {
                                    levelMap6 = aTarget2._level.map;
                                }
                                cx6 = aTarget2.cx;
                                cy2 = aTarget2.cy;
                                flag2 = cx6 >= 0 && cx6 < levelMap6.wid && cy2 >= 0 && cy2 < levelMap6.hei && levelMap6.collisions[cx6 + cy2 * levelMap6.wid] & 512 != 0;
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
            if ((flag2 && (!this.move.hasTarget() || super.canUpdateMove()) && distCx > 3.0 || distCx < 1.0) && !this.move.goto(this.aTarget.cx + this.aTarget.dir * 2, this.aTarget.cy)) {
                super.behaviour_platformPatrol();
            }
            if (this.dx == 0.0 && !this.move.hasTarget()) {
                var aTarget4: Entity;
                aTarget4 = this.aTarget;
                var dir: Int = (aTarget4 == null ? this.dir : ((aTarget4.cx + aTarget4.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
                var dir2: Int;
                dir2 = (dir >= 0 ? 1 : -1);
                if (this.onDirChange != null && this.dir != dir2) {
                    this.onDirChange(dir2);
                }
                @:bypassAccessor this.dir = dir2;
            }
        } else {
            super.behaviour_platformPatrol();
        }
        var flag3: Bool;
        if (this._level != null) {
            var levelMap7: LevelMap = (this._level == null ? null : this._level.map);
            if (levelMap7 != null) {
                var levelMap8: LevelMap = (this._level == null ? null : this._level.map);
                var cx4: Int;
                cx4 = this.cx;
                var n3: Int;
                n3 = this.cy + 1;
                var levelMap9: LevelMap;
                var cx7: Int;
                var cy3: Int;
                if ((levelMap8.hasColl(cx4, n3)) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                    flag3 = true;
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            levelMap9 = null;
                        } else {
                            levelMap9 = this._level.map;
                        }
                        cx7 = this.cx;
                        cy3 = this.cy;
                        flag3 = cx7 >= 0 && cx7 < levelMap9.wid && cy3 >= 0 && cy3 < levelMap9.hei && levelMap9.collisions[cx7 + cy3 * levelMap9.wid] & 512 != 0;
                    } else {
                        flag3 = false;
                    }
                }
            } else {
                flag3 = false;
            }
        } else {
            flag3 = false;
        }
        var flag4: Bool;
        if (flag3 && this.aTarget != null && this.aTarget.canBeDetected() && !super.moveBlocked() && !this.cd.fastCheck.exists(492830720) && this.teleJump.isReady()) {
            var aTarget5: Entity = this.aTarget;
            if (aTarget5._level != null) {
                var levelMap10: LevelMap = (aTarget5._level == null ? null : aTarget5._level.map);
                if (levelMap10 != null) {
                    var levelMap11: LevelMap = (aTarget5._level == null ? null : aTarget5._level.map);
                    var cx5: Int;
                    cx5 = aTarget5.cx;
                    var n4: Int;
                    n4 = aTarget5.cy + 1;
                    var levelMap12: LevelMap;
                    var cx8: Int;
                    var cy4: Int;
                    if ((levelMap11.hasColl(cx5, n4)) && aTarget5.yr >= (aTarget5._level == null ? null : aTarget5._level.map).getGroundYr(aTarget5.cx, aTarget5.cy, aTarget5.xr, aTarget5.yr) && aTarget5.dy == 0.0) {
                        flag4 = true;
                    } else {
                        if (!aTarget5.ignoreSlopes && Math.abs(aTarget5.dy) < 0.1) {
                            if (aTarget5._level == null) {
                                levelMap12 = null;
                            } else {
                                levelMap12 = aTarget5._level.map;
                            }
                            cx8 = aTarget5.cx;
                            cy4 = aTarget5.cy;
                            flag4 = cx8 >= 0 && cx8 < levelMap12.wid && cy4 >= 0 && cy4 < levelMap12.hei && levelMap12.collisions[cx8 + cy4 * levelMap12.wid] & 512 != 0;
                        } else {
                            flag4 = false;
                        }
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
        var flag5: Bool;
        if (flag4 && this.aTarget.get_pf() != null) {
            var aTarget6: Entity = this.aTarget;
            var value2: Float;
            if (aTarget6 == null) {
                value2 = 99999.0;
            } else {
                var value3: Float;
                if (aTarget6 == null) {
                    value3 = 99999.0;
                } else {
                    var roundtripScale:Float = 0.020833333333333332;
                    var value4: Float;
                    value4 = this.cx + this.xr - (aTarget6.cx + aTarget6.xr);
                    var value5: Float;
                    value5 = this.cy + this.yr - roundtripScale * this.hei - (aTarget6.cy + aTarget6.yr - roundtripScale * aTarget6.hei);
                    value3 = value4 * value4 + value5 * value5;
                }
                value2 = Math.sqrt(value3);
            }
            flag5 = value2 <= cast(this.teleJump.infos.props.distance, Float);
        } else {
            flag5 = false;
        }
        var flag6: Bool;
        if (flag5) {
            if (super.get_pf() == this.aTarget.get_pf()) {
                var aTarget7: Entity;
                aTarget7 = this.aTarget;
                var value6: Float;
                if (aTarget7 == null) {
                    value6 = 99999.0;
                } else {
                    var value7: Float;
                    if (aTarget7 == null) {
                        value7 = 99999.0;
                    } else {
                        var roundtripScale:Float = 0.020833333333333332;
                        var value8: Float;
                        value8 = this.cx + this.xr - (aTarget7.cx + aTarget7.xr);
                        var value9: Float;
                        value9 = this.cy + this.yr - roundtripScale * this.hei - (aTarget7.cy + aTarget7.yr - roundtripScale * aTarget7.hei);
                        value7 = value8 * value8 + value9 * value9;
                    }
                    value6 = Math.sqrt(value7);
                }
                flag6 = value6 > 10.0;
            } else {
                flag6 = true;
            }
        } else {
            flag6 = false;
        }
        if (flag6) {
            this.teleJump.prepare(null);
        }
        if (!super.hasSkillCharging()) {
            for (skill in this.skills) {
                this.tryPrepare((cast skill : tool.skill.MobSkill));
                if (skill.chargeF > 0.0) {
                    var shuffle: hl.types.ArrayObj<tool.skill.Skill> = (cast (ArrayStd.shuffle((cast this.skills : Array<Dynamic>), null)) : hl.types.ArrayObj<tool.skill.Skill>);
                    break;
                }
            }
        }
    }

    public function tryPrepare(skill: tool.skill.MobSkill): Void {
        if (!skill.isReady()) {
            return;
        }
        var hasTarget: Bool = this.aTarget != null && !this.aTarget.destroyed;
        if (!hasTarget) {
            return;
        }
        var hasQueuedSkill: Bool = this.queuedSkill != null;
        if (hasQueuedSkill) {
            return;
        }
        var hasOtherSkillCharging: Bool = super.hasSkillCharging() && !skill.canCancelOtherSkills;
        if (hasOtherSkillCharging) {
            return;
        }
        var isInGlobalCD: Bool = this.cd.fastCheck.exists(329252864) && !skill.ignoreGlobalCD;
        if (isInGlobalCD) {
            return;
        }
        var hasRestrictingStatusEffect: Bool = (!super.isUnconscious() ? this.affects[23].length > 0 || this.affects[9].length > 0 : true);
        if (hasRestrictingStatusEffect) {
            return;
        }
        var isWalkBounceJumping: Bool = this.cd.fastCheck.exists(715128832) && !skill.allowInAir && !this.cd.fastCheck.exists(39845888);
        if (isWalkBounceJumping) {
            return;
        }
        var targetHasSanctuaryProtection: Bool = skill.hasSanctuaryProtection(this.aTarget);
        if (targetHasSanctuaryProtection) {
            return;
        }
        var canUseOnTarget: Bool = skill.getTouchingAreaFor(this.aTarget, true) != null && skill.canUseOn(this.aTarget);
        if (!canUseOnTarget) {
            return;
        }
        skill.prepare(null);
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        this.teleJump.updateJump();
        if (super.isWalking() && this.aTarget != null) {
            var anim: AnimManager = this.runFx.get_anim();
            if (!anim.destroyed && anim.stack.length > 0) {
                if (anim.stack[0].group != "fxSoreLooserRun") {
                    this.runFx.set_visible(true);
                    this.runFx.get_anim().play("fxSoreLooserRun", null, null).loop(null);
                }
            } else {
                this.runFx.set_visible(true);
                this.runFx.get_anim().play("fxSoreLooserRun", null, null).loop(null);
            }
        } else {
            this.runFx.set_visible(false);
            this.runFx.get_anim().stopWithoutStateAnims(null, null);
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.SoreLooser.__eclids;
    }
}
