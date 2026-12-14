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
    public static var __eclids: Array<Int> = [8735, 32068, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.SoreLooser);

    public var runFx: HSprite;
    public var teleJump: tool.skill.mobSkill.TeleJump;
    public var jumpData: tool.skill.mobSkill.TeleJump.TeleJumpData;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "SoreLooser", dmgTier, lifeTier);
        this.hei = 48.0;
        this.radius = 16.32;
        this.multGlobalCD = 2.0;
        super.setAffectResist(89, 0.9);
        super.setAffectResist(90, 0.9);
        super.setAffectResist(88, 0.9);
        super.setAffectResist(91, 0.9);
        super.setAffectS(25, 99999.0, 0.0, null);
        super.setAffectS(76, 99999.0, 0.0, null);
    }

    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.SoreLooser {
        var e: en.mob.SoreLooser = new en.mob.SoreLooser(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/soreLooser.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/soreLooser0_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.get_anim().registerStateAnim("fall", 11, null, function(): Bool {
        var get2: LevelMap;
        var var26: LevelMap;
        var arg0Cx: Int;
        var var28: Int;
        var arg0Yr: Float;
        var var8: LevelMap;
        var groundYr: Float;
        var var18: Bool;
        var var51: LevelMap;
        var var53: Int;
        var var54: Int;
        var var71: Bool;
        if (this._level != null) {
            if (this._level == null) {
                get2 = null;
            } else {
                get2 = this._level.map;
            }
            if (get2 != null) {
                if (this._level == null) {
                    var26 = null;
                } else {
                    var26 = this._level.map;
                }
                arg0Cx = this.cx;
                var28 = this.cy + 1;
                if (arg0Cx < 0 || arg0Cx >= var26.wid || var28 < 0 || var28 >= var26.hei || var26.collisions[arg0Cx + var28 * var26.wid] & 1 != 0) {
                    arg0Yr = this.yr;
                    if (this._level == null) {
                        var8 = null;
                    } else {
                        var8 = this._level.map;
                    }
                    groundYr = var8.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (arg0Yr >= groundYr && this.dy == 0.0) {
                        var18 = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var51 = null;
                            } else {
                                var51 = this._level.map;
                            }
                            var53 = this.cx;
                            var54 = this.cy;
                            var18 = var53 >= 0 && var53 < var51.wid && var54 >= 0 && var54 < var51.hei && var51.collisions[var53 + var54 * var51.wid] & 512 != 0;
                        } else {
                            var18 = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var51 = null;
                        } else {
                            var51 = this._level.map;
                        }
                        var53 = this.cx;
                        var54 = this.cy;
                        var18 = var53 >= 0 && var53 < var51.wid && var54 >= 0 && var54 < var51.hei && var51.collisions[var53 + var54 * var51.wid] & 512 != 0;
                    } else {
                        var18 = false;
                    }
                }
            } else {
                var18 = false;
            }
        } else {
            var18 = false;
        }
        if (!var18) {
            var71 = this.collisionMode == CollisionMode.Ladder || this.collisionMode == CollisionMode.WallGrab;
        } else {
            return false;
        }
        return !var71;
    }, true, null);
        this.spr.get_anim().registerStateAnim("stun", 10, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15, true, null);
        this.spr.get_anim().registerStateAnim("land", 9, null, function(): Bool {
        var get2: LevelMap;
        var var26: LevelMap;
        var arg0Cx: Int;
        var var28: Int;
        var arg0Yr: Float;
        var var8: LevelMap;
        var groundYr: Float;
        var var18: Bool;
        var var51: LevelMap;
        var var53: Int;
        var var54: Int;
        if (this._level != null) {
            if (this._level == null) {
                get2 = null;
            } else {
                get2 = this._level.map;
            }
            if (get2 != null) {
                if (this._level == null) {
                    var26 = null;
                } else {
                    var26 = this._level.map;
                }
                arg0Cx = this.cx;
                var28 = this.cy + 1;
                if (arg0Cx < 0 || arg0Cx >= var26.wid || var28 < 0 || var28 >= var26.hei || var26.collisions[arg0Cx + var28 * var26.wid] & 1 != 0) {
                    arg0Yr = this.yr;
                    if (this._level == null) {
                        var8 = null;
                    } else {
                        var8 = this._level.map;
                    }
                    groundYr = var8.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (arg0Yr >= groundYr && this.dy == 0.0) {
                        var18 = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var51 = null;
                            } else {
                                var51 = this._level.map;
                            }
                            var53 = this.cx;
                            var54 = this.cy;
                            var18 = var53 >= 0 && var53 < var51.wid && var54 >= 0 && var54 < var51.hei && var51.collisions[var53 + var54 * var51.wid] & 512 != 0;
                        } else {
                            var18 = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var51 = null;
                        } else {
                            var51 = this._level.map;
                        }
                        var53 = this.cx;
                        var54 = this.cy;
                        var18 = var53 >= 0 && var53 < var51.wid && var54 >= 0 && var54 < var51.hei && var51.collisions[var53 + var54 * var51.wid] & 512 != 0;
                    } else {
                        var18 = false;
                    }
                }
            } else {
                var18 = false;
            }
        } else {
            var18 = false;
        }
        if (var18) {
            return this.cd.fastCheck.exists(65011712);
        }
        return false;
    }, true, null);
        this.spr.get_anim().registerStateAnim("run", 2, null, () -> this.isWalking() && this.aTarget != null, true, null);
        this.spr.get_anim().registerStateAnim("walk", 1, null, this.isWalking, true, null);
        this.spr.get_anim().registerStateAnim("idle", 0, null, null, true, null);
        this.spr.get_anim().registerTransition("land", "idle", "rise", null, null, null);
        this.spr.get_anim().registerTransition("land", "walk", "rise", null, null, null);
        this.spr.get_anim().registerTransition("land", "run", "rise", null, null, null);
        this.spr.get_anim().registerTransition("stun", "idle", "stunIdle", null, null, null);
        var var108: Float = Math.random() * 0.09999999999999998;
        this.sprScaleX = this.sprScaleY = 0.9 + var108;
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
        this.teleJump.listAlikes = function(): Array<Dynamic> {
        var var1: Array<Entity> = ([] : Array<Entity>);
        for (var8 in (cast pr.Level.inlineL41(this._level.entitiesByClass, 8735) : Array<en.mob.SoreLooser>)) {
            var1.push(var8);
        }
        return var1;
    };
        this.teleJump.chooseDestination = this.getJumpingSpot;
        this.teleJump.onJumpEnd = function() {
        var var51: Float;
        var var55: Float;
        var var57: Int;
        var pf: Platform;
        var var64: Float;
        var cdInst: tool.Cooldown.CdInst;
        this.setPosPixel(this.jumpData.jumpTo.x, this.jumpData.jumpTo.y);
        var var39: Float = 0.15 * this.dir;
        if (this.life > 0 && !this.destroyed) {
            var var41: Int = (var39 > 0.0 ? 1 : -1);
            var var49: Float = 0.5 + (this.dx + this.bdx + (var39 < 0.0 ? -var39 : var39)) * 5.0;
            if (this.get_pf() == null) {
                var51 = 0.0;
            } else {
                var55 = this.cx + this.xr;
                if (var41 == -1) {
                    var57 = this.get_pf().left;
                } else {
                    pf = this.get_pf();
                    var57 = pf.left + pf.wid - 1 + 1;
                }
                var64 = var55 - var57;
                var51 = (var64 < 0.0 ? -var64 : var64);
            }
            if (var49 < var51) {
                this.bump(var39, 0.0, true);
            }
        }
        this.teleJump.playHitSfx(null, null, false, 0.0, null);
        var arg0Cd: tool.Cooldown = this.cd;
        var get2: tool.Cooldown.CdInst = arg0Cd.fastCheck.get(73400320);
        if (get2 != null) {
            arg0Cd.cdList.remove(get2);
            get2.frames = 0.0;
            arg0Cd.fastCheck.remove(get2.k);
        }
        var arg0Cd2: tool.Cooldown = this.cd;
        var get3: tool.Cooldown.CdInst = arg0Cd2.fastCheck.get(511705088);
        if (get3 != null) {
            arg0Cd2.cdList.remove(get3);
            get3.frames = 0.0;
            arg0Cd2.fastCheck.remove(get3.k);
        }
        this.setDepth(Const.DP_ROOM_MAIN);
        this.collisionMode = CollisionMode.Normal;
        this.hasGravity = true;
        this.enableRepelling();
        this.teleJump.startCooldown(null);
        this.lockAiS(this.teleJump.infos.lockAiAfter);
        var arg0Cd3: tool.Cooldown = this.cd;
        var var103: Float = Math.ffloor(this.teleJump.infos.lockAiAfter * 0.5 * this.cd.baseFps * 1000.0) / 1000.0;
        var get4: tool.Cooldown.CdInst = arg0Cd3.fastCheck.get(65011712);
        if (get4 == null || var103 >= get4.frames || !false) {
            if (var103 <= 0.0 && get4 != null) {
                if (get4 != null) {
                    arg0Cd3.cdList.remove(get4);
                    get4.frames = 0.0;
                    arg0Cd3.fastCheck.remove(get4.k);
                }
            } else {
                if (get4 != null) {
                    get4.frames = var103;
                } else {
                    cdInst = new tool.Cooldown.CdInst(65011712, var103);
                    arg0Cd3.fastCheck.set(65011712, cdInst);
                    arg0Cd3.cdList.push(cdInst);
                }
            }
        }
        this.teleJump.onJumpEndCallback();
    };
        (cast (ArrayStd.shuffle((cast this.skills : Array<Dynamic>), null)));
    }

    public override function getMoveSpeedMul(): Float {
        var var9: Null<Float>;
        var moveSpeedMul: Float = super.getMoveSpeedMul();
        if (this.aTarget != null) {
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            var9 = this._infos.props.speed;
        } else {
            var9 = cast 1;
        }
        return moveSpeedMul * cast(var9, Float);
    }

    public function getJumpingSpot(): { var x: Int; var y: Int; } {
        var var5: Array<{ var x: Int; var y: Int; }>;
        var points: Array<tool.CPoint>;
        var item2: { var x: Int; var y: Int; };
        var var57: Bool;
        var var75: tool.DecisionHelper.DecisionElement;
        var var110: tool.DecisionHelper.DecisionElement;
        if (this.aTarget.get_pf() != null) {
            var5 = ([] : Array<{ var x: Int; var y: Int; }>);
            points = this.aTarget.get_pf().getPoints();
        } else {
            return null;
        }
        for (var12 in points) {
            var5.push({ x: var12.cx, y: var12.cy });
        }
        var dh: tool.DecisionHelper = new tool.DecisionHelper((cast var5 : Array<Dynamic>));
        var dhElementsCount: Int = dh.elementsCount;
        for (var35 in 0...dhElementsCount) {
            if (!dh.all[var35].out) {
                item2 = dh.all[var35].item;
                var57 = !(Math.abs(this.aTarget.cx - item2.x) <= 6.0 && Math.abs(this.aTarget.cx - item2.x) > 1.0);
            } else {
                var57 = false;
            }
            if (var57) {
                dh.all[var35].out = true;
            }
        }
        var dhElementsCount2: Int = dh.elementsCount;
        for (var66 in 0...dhElementsCount2) {
            if (!dh.all[var66].out) {
                var75 = dh.all[var66];
                var75.score += (((cast dh.all[var66].item : { var x: Int; var y: Int; }).x < this.aTarget.cx ? -1 : 1) == this.aTarget.dir ? 5.0 : 0.0);
            }
        }
        var dhElementsCount3: Int = dh.elementsCount;
        for (var94 in 0...dhElementsCount3) {
            if (!dh.all[var94].out) {
                dh.all[var94].item;
                var110 = dh.all[var94];
                var110.score += Math.random();
            }
        }
        return cast dh.getBest();
    }

    public override function behaviourAi(): Void {
        var var13: LevelMap;
        var var71: LevelMap;
        var cx2: Int;
        var var74: Int;
        var yr2: Float;
        var var17: LevelMap;
        var groundYr2: Float;
        var var26: Bool;
        var var98: LevelMap;
        var var100: Int;
        var var101: Int;
        var aTarget2: Entity;
        var var118: LevelMap;
        var var121: LevelMap;
        var cx3: Int;
        var var126: Int;
        var yr3: Float;
        var var146: LevelMap;
        var groundYr3: Float;
        var var31: Bool;
        var var157: LevelMap;
        var var159: Int;
        var var160: Int;
        var aTarget4: Entity;
        var var194: Int;
        var var202: Int;
        var var207: LevelMap;
        var var210: LevelMap;
        var cx4: Int;
        var var215: Int;
        var yr4: Float;
        var var235: LevelMap;
        var groundYr: Float;
        var var267: Bool;
        var var247: LevelMap;
        var var249: Int;
        var var250: Int;
        var var280: LevelMap;
        var var283: LevelMap;
        var cx5: Int;
        var var288: Int;
        var yr5: Float;
        var var308: LevelMap;
        var groundYr4: Float;
        var var341: Bool;
        var var321: LevelMap;
        var var323: Int;
        var var324: Int;
        var var345: Float;
        var var346: Float;
        var var353: Float;
        var var366: Float;
        var var44: Bool;
        var aTarget7: Entity;
        var var377: Float;
        var var379: Float;
        var var389: Float;
        var var404: Float;
        var var49: Bool;
        if (this.cd.fastCheck.exists(73400320)) {
            return;
        }
        if (this.nemesisTarget != null) {
            super.setAttackTarget(this.nemesisTarget);
        }
        if (this.aTarget != null && this.aTarget.canBeDetected()) {
            var aTarget3: Entity = this.aTarget;
            var var66: Float = aTarget3.cx + aTarget3.xr - (this.cx + this.xr);
            var distCx: Float = (var66 < 0.0 ? -var66 : var66);
            if (this._level != null) {
                if (this._level == null) {
                    var13 = null;
                } else {
                    var13 = this._level.map;
                }
                if (var13 != null) {
                    if (this._level == null) {
                        var71 = null;
                    } else {
                        var71 = this._level.map;
                    }
                    cx2 = this.cx;
                    var74 = this.cy + 1;
                    if (cx2 < 0 || cx2 >= var71.wid || var74 < 0 || var74 >= var71.hei || var71.collisions[cx2 + var74 * var71.wid] & 1 != 0) {
                        yr2 = this.yr;
                        if (this._level == null) {
                            var17 = null;
                        } else {
                            var17 = this._level.map;
                        }
                        groundYr2 = var17.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                        if (yr2 >= groundYr2 && this.dy == 0.0) {
                            var26 = true;
                        } else {
                            if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                if (this._level == null) {
                                    var98 = null;
                                } else {
                                    var98 = this._level.map;
                                }
                                var100 = this.cx;
                                var101 = this.cy;
                                var26 = var100 >= 0 && var100 < var98.wid && var101 >= 0 && var101 < var98.hei && var98.collisions[var100 + var101 * var98.wid] & 512 != 0;
                            } else {
                                var26 = false;
                            }
                        }
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var98 = null;
                            } else {
                                var98 = this._level.map;
                            }
                            var100 = this.cx;
                            var101 = this.cy;
                            var26 = var100 >= 0 && var100 < var98.wid && var101 >= 0 && var101 < var98.hei && var98.collisions[var100 + var101 * var98.wid] & 512 != 0;
                        } else {
                            var26 = false;
                        }
                    }
                } else {
                    var26 = false;
                }
            } else {
                var26 = false;
            }
            if (var26) {
                aTarget2 = this.aTarget;
                if (aTarget2._level != null) {
                    if (aTarget2._level == null) {
                        var118 = null;
                    } else {
                        var118 = aTarget2._level.map;
                    }
                    if (var118 != null) {
                        if (aTarget2._level == null) {
                            var121 = null;
                        } else {
                            var121 = aTarget2._level.map;
                        }
                        cx3 = aTarget2.cx;
                        var126 = aTarget2.cy + 1;
                        if (cx3 < 0 || cx3 >= var121.wid || var126 < 0 || var126 >= var121.hei || var121.collisions[cx3 + var126 * var121.wid] & 1 != 0) {
                            yr3 = aTarget2.yr;
                            if (aTarget2._level == null) {
                                var146 = null;
                            } else {
                                var146 = aTarget2._level.map;
                            }
                            groundYr3 = var146.getGroundYr(aTarget2.cx, aTarget2.cy, aTarget2.xr, aTarget2.yr);
                            if (yr3 >= groundYr3 && aTarget2.dy == 0.0) {
                                var31 = true;
                            } else {
                                if (!aTarget2.ignoreSlopes && Math.abs(aTarget2.dy) < 0.1) {
                                    if (aTarget2._level == null) {
                                        var157 = null;
                                    } else {
                                        var157 = aTarget2._level.map;
                                    }
                                    var159 = aTarget2.cx;
                                    var160 = aTarget2.cy;
                                    var31 = var159 >= 0 && var159 < var157.wid && var160 >= 0 && var160 < var157.hei && var157.collisions[var159 + var160 * var157.wid] & 512 != 0;
                                } else {
                                    var31 = false;
                                }
                            }
                        } else {
                            if (!aTarget2.ignoreSlopes && Math.abs(aTarget2.dy) < 0.1) {
                                if (aTarget2._level == null) {
                                    var157 = null;
                                } else {
                                    var157 = aTarget2._level.map;
                                }
                                var159 = aTarget2.cx;
                                var160 = aTarget2.cy;
                                var31 = var159 >= 0 && var159 < var157.wid && var160 >= 0 && var160 < var157.hei && var157.collisions[var159 + var160 * var157.wid] & 512 != 0;
                            } else {
                                var31 = false;
                            }
                        }
                    } else {
                        var31 = false;
                    }
                } else {
                    var31 = false;
                }
            } else {
                var31 = false;
            }
            if ((var31 && (!this.move.hasTarget() || super.canUpdateMove()) && distCx > 3.0 || distCx < 1.0) && !this.move.goto(this.aTarget.cx + this.aTarget.dir * 2, this.aTarget.cy)) {
                super.behaviour_platformPatrol();
            }
            if (this.dx == 0.0 && !this.move.hasTarget()) {
                aTarget4 = this.aTarget;
                if (aTarget4 == null) {
                    var194 = this.dir;
                } else {
                    var194 = ((aTarget4.cx + aTarget4.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                }
                var202 = (var194 >= 0 ? 1 : -1);
                if (this.onDirChange != null && this.dir != var202) {
                    this.onDirChange(var202);
                }
                this.dir = var202;
            }
        } else {
            super.behaviour_platformPatrol();
        }
        if (this._level != null) {
            if (this._level == null) {
                var207 = null;
            } else {
                var207 = this._level.map;
            }
            if (var207 != null) {
                if (this._level == null) {
                    var210 = null;
                } else {
                    var210 = this._level.map;
                }
                cx4 = this.cx;
                var215 = this.cy + 1;
                if (cx4 < 0 || cx4 >= var210.wid || var215 < 0 || var215 >= var210.hei || var210.collisions[cx4 + var215 * var210.wid] & 1 != 0) {
                    yr4 = this.yr;
                    if (this._level == null) {
                        var235 = null;
                    } else {
                        var235 = this._level.map;
                    }
                    groundYr = var235.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (yr4 >= groundYr && this.dy == 0.0) {
                        var267 = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var247 = null;
                            } else {
                                var247 = this._level.map;
                            }
                            var249 = this.cx;
                            var250 = this.cy;
                            var267 = var249 >= 0 && var249 < var247.wid && var250 >= 0 && var250 < var247.hei && var247.collisions[var249 + var250 * var247.wid] & 512 != 0;
                        } else {
                            var267 = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var247 = null;
                        } else {
                            var247 = this._level.map;
                        }
                        var249 = this.cx;
                        var250 = this.cy;
                        var267 = var249 >= 0 && var249 < var247.wid && var250 >= 0 && var250 < var247.hei && var247.collisions[var249 + var250 * var247.wid] & 512 != 0;
                    } else {
                        var267 = false;
                    }
                }
            } else {
                var267 = false;
            }
        } else {
            var267 = false;
        }
        if (var267 && this.aTarget != null && this.aTarget.canBeDetected() && !super.moveBlocked() && !this.cd.fastCheck.exists(492830720) && this.teleJump.isReady()) {
            var aTarget5: Entity = this.aTarget;
            if (aTarget5._level != null) {
                if (aTarget5._level == null) {
                    var280 = null;
                } else {
                    var280 = aTarget5._level.map;
                }
                if (var280 != null) {
                    if (aTarget5._level == null) {
                        var283 = null;
                    } else {
                        var283 = aTarget5._level.map;
                    }
                    cx5 = aTarget5.cx;
                    var288 = aTarget5.cy + 1;
                    if (cx5 < 0 || cx5 >= var283.wid || var288 < 0 || var288 >= var283.hei || var283.collisions[cx5 + var288 * var283.wid] & 1 != 0) {
                        yr5 = aTarget5.yr;
                        if (aTarget5._level == null) {
                            var308 = null;
                        } else {
                            var308 = aTarget5._level.map;
                        }
                        groundYr4 = var308.getGroundYr(aTarget5.cx, aTarget5.cy, aTarget5.xr, aTarget5.yr);
                        if (yr5 >= groundYr4 && aTarget5.dy == 0.0) {
                            var341 = true;
                        } else {
                            if (!aTarget5.ignoreSlopes && Math.abs(aTarget5.dy) < 0.1) {
                                if (aTarget5._level == null) {
                                    var321 = null;
                                } else {
                                    var321 = aTarget5._level.map;
                                }
                                var323 = aTarget5.cx;
                                var324 = aTarget5.cy;
                                var341 = var323 >= 0 && var323 < var321.wid && var324 >= 0 && var324 < var321.hei && var321.collisions[var323 + var324 * var321.wid] & 512 != 0;
                            } else {
                                var341 = false;
                            }
                        }
                    } else {
                        if (!aTarget5.ignoreSlopes && Math.abs(aTarget5.dy) < 0.1) {
                            if (aTarget5._level == null) {
                                var321 = null;
                            } else {
                                var321 = aTarget5._level.map;
                            }
                            var323 = aTarget5.cx;
                            var324 = aTarget5.cy;
                            var341 = var323 >= 0 && var323 < var321.wid && var324 >= 0 && var324 < var321.hei && var321.collisions[var323 + var324 * var321.wid] & 512 != 0;
                        } else {
                            var341 = false;
                        }
                    }
                } else {
                    var341 = false;
                }
            } else {
                var341 = false;
            }
        } else {
            var341 = false;
        }
        if (var341 && this.aTarget.get_pf() != null) {
            var aTarget6: Entity = this.aTarget;
            if (aTarget6 == null) {
                var345 = 99999.0;
            } else {
                if (aTarget6 == null) {
                    var346 = 99999.0;
                } else {
                    var353 = this.cx + this.xr - (aTarget6.cx + aTarget6.xr);
                    var366 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget6.cy + aTarget6.yr - 0.020833333333333332 * aTarget6.hei);
                    var346 = var353 * var353 + var366 * var366;
                }
                var345 = Math.sqrt(var346);
            }
            var44 = var345 <= cast(this.teleJump.infos.props.distance, Float);
        } else {
            var44 = false;
        }
        if (var44) {
            if (super.get_pf() == this.aTarget.get_pf()) {
                aTarget7 = this.aTarget;
                if (aTarget7 == null) {
                    var377 = 99999.0;
                } else {
                    if (aTarget7 == null) {
                        var379 = 99999.0;
                    } else {
                        var389 = this.cx + this.xr - (aTarget7.cx + aTarget7.xr);
                        var404 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget7.cy + aTarget7.yr - 0.020833333333333332 * aTarget7.hei);
                        var379 = var389 * var389 + var404 * var404;
                    }
                    var377 = Math.sqrt(var379);
                }
                var49 = var377 > 10.0;
            } else {
                var49 = true;
            }
        } else {
            var49 = false;
        }
        if (var49) {
            this.teleJump.prepare(null);
        }
        if (!super.hasSkillCharging()) {
            for (skill in this.skills) {
                this.tryPrepare((cast skill : tool.skill.MobSkill));
                if (skill.chargeF > 0.0) {
                    (cast (ArrayStd.shuffle((cast this.skills : Array<Dynamic>), null)));
                    break;
                }
            }
        }
    }

    public function tryPrepare(skill: tool.skill.MobSkill): Void {
        var hasRestrictingStatusEffect: Bool;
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
        if (!super.isUnconscious()) {
            hasRestrictingStatusEffect = this.affects[23].length > 0 || this.affects[9].length > 0;
        } else {
            hasRestrictingStatusEffect = true;
        }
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

    public override function getCLID(): Int {
        return en.mob.SoreLooser.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        __ctx.addKnownRef(this.jumpData);
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("jumpData");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("tool.skill.mobSkill.TeleJumpData"));
        schema.isFinal = hxbit.Serializer.isClassFinal(en.mob.SoreLooser.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        this.jumpData = (cast __ctx.getRef(tool.skill.mobSkill.TeleJump.TeleJumpData, tool.skill.mobSkill.TeleJump.TeleJumpData.__clid) : tool.skill.mobSkill.TeleJump.TeleJumpData);
    }
}
