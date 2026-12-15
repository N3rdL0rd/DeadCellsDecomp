// This file has been completely decompiled.
package tool.mainSkills;

import level.GameplayMod;
import level.LevelMap;
class AirJump extends tool.Cooldown.HeroMainSkill {
    public static var __clid: Int = hxbit.Serializer.registerClass(tool.mainSkills.AirJump);

    public var blackboard: tool.mainSkills.blackboards.JumpBlackBoard;
    public var holdDoubleJumpLock: Float;

    public function new(hero: en.Hero, game: pr.Game, skillInfos: { var cooldown: Float; var duration: Float; @:optional var flags: Null<Int>; @:optional var forbiddenItem: String; @:optional var props: { @:optional var affect: Null<Float>; @:optional var alpha: Null<Float>; @:optional var buff: Null<Float>; @:optional var buff2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var color3: Null<Int>; @:optional var count: Null<Int>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var pct: Null<Float>; @:optional var pct2: Null<Float>; @:optional var pct3: Null<Float>; @:optional var power: Null<Float>; @:optional var power2: Null<Float>; @:optional var power3: Null<Float>; @:optional var radius: Null<Float>; @:optional var radius2: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; }; @:optional var requiredItem: String; @:optional var skill: String; }) {
        super(hero, game, skillInfos);
    }

    public function get_airJumps(): Int {
        return this.blackboard.airJumps;
    }

    public function set_airJumps(v: Int): Int {
        this.blackboard.airJumps = v;
        return v;
    }

    public override function init(): Void {
        super.init();
        this.holdDoubleJumpLock = 0.2;
        this.blackboard = (cast this.hero.mainSkillsManager.getBlackBoard(tool.mainSkills.blackboards.JumpBlackBoard) : tool.mainSkills.blackboards.JumpBlackBoard);
        this.hero.heroSignals.startClimbingSignal.add(this.onStartClimbing, null, null, null);
    }

    public override function destroy(): Void {
        super.destroy();
        this.hero.heroSignals.startClimbingSignal.remove(this.onStartClimbing);
    }

    public override function passivePreUpdate(): Void {
        var var4: LevelMap;
        var var26: LevelMap;
        var cx2: Int;
        var var28: Int;
        var yr2: Float;
        var var10: LevelMap;
        var groundYr: Float;
        var var20: Bool;
        var var51: LevelMap;
        var var53: Int;
        var var54: Int;
        super.passivePreUpdate();
        var hero2: en.Hero = this.hero;
        if (hero2._level != null) {
            if (hero2._level == null) {
                var4 = null;
            } else {
                var4 = hero2._level.map;
            }
            if (var4 != null) {
                if (hero2._level == null) {
                    var26 = null;
                } else {
                    var26 = hero2._level.map;
                }
                cx2 = hero2.cx;
                var28 = hero2.cy + 1;
                if (cx2 < 0 || cx2 >= var26.wid || var28 < 0 || var28 >= var26.hei || var26.collisions[cx2 + var28 * var26.wid] & 1 != 0) {
                    yr2 = hero2.yr;
                    if (hero2._level == null) {
                        var10 = null;
                    } else {
                        var10 = hero2._level.map;
                    }
                    groundYr = var10.getGroundYr(hero2.cx, hero2.cy, hero2.xr, hero2.yr);
                    if (yr2 >= groundYr && hero2.dy == 0.0) {
                        var20 = true;
                    } else {
                        if (!hero2.ignoreSlopes && Math.abs(hero2.dy) < 0.1) {
                            if (hero2._level == null) {
                                var51 = null;
                            } else {
                                var51 = hero2._level.map;
                            }
                            var53 = hero2.cx;
                            var54 = hero2.cy;
                            var20 = var53 >= 0 && var53 < var51.wid && var54 >= 0 && var54 < var51.hei && var51.collisions[var53 + var54 * var51.wid] & 512 != 0;
                        } else {
                            var20 = false;
                        }
                    }
                } else {
                    if (!hero2.ignoreSlopes && Math.abs(hero2.dy) < 0.1) {
                        if (hero2._level == null) {
                            var51 = null;
                        } else {
                            var51 = hero2._level.map;
                        }
                        var53 = hero2.cx;
                        var54 = hero2.cy;
                        var20 = var53 >= 0 && var53 < var51.wid && var54 >= 0 && var54 < var51.hei && var51.collisions[var53 + var54 * var51.wid] & 512 != 0;
                    } else {
                        var20 = false;
                    }
                }
            } else {
                var20 = false;
            }
        } else {
            var20 = false;
        }
        if (var20) {
            this.set_airJumps(0);
        }
    }

    public override function canUse(): Bool {
        var var45: Bool;
        var airJumps: Int;
        var blackboard2: tool.mainSkills.blackboards.JumpBlackBoard;
        var var58: Bool;
        var var22: LevelMap;
        var var68: LevelMap;
        var cx2: Int;
        var var72: Int;
        var yr2: Float;
        var var24: LevelMap;
        var groundYr: Float;
        var var34: Bool;
        var var96: LevelMap;
        var var98: Int;
        var var99: Int;
        var var114: Bool;
        var var122: Bool;
        var var128: Array<Dynamic>;
        if (super.canUse() && !this.hero.moveBlocked()) {
            if (Main.ME.options.holdToJump) {
                var45 = !this.blackboard.isHoldJumpLock && this.hero.collisionMode != CollisionMode.Ladder;
            } else {
                var45 = !this.hero.cd.fastCheck.exists(538968064);
            }
            if (var45) {
                airJumps = this.get_airJumps();
                blackboard2 = this.blackboard;
                var58 = airJumps < (blackboard2.get_game().hasGameplayMod(GameplayMod.SuperJumps) ? 4 : (blackboard2.get_game().hero.inventory.hasEquipedAffix("QuadrupleJump") ? 3 : (blackboard2.get_game().hero.inventory.hasEquipedAffix("TripleJump") ? 2 : 1)));
            } else {
                var58 = false;
            }
        } else {
            var58 = false;
        }
        if (var58 && (!this.hero.controlsLocked() || this.hero.weaponsManager.tryToCancelCharge(false))) {
            var hero2: en.Hero = this.hero;
            if (hero2._level != null) {
                if (hero2._level == null) {
                    var22 = null;
                } else {
                    var22 = hero2._level.map;
                }
                if (var22 != null) {
                    if (hero2._level == null) {
                        var68 = null;
                    } else {
                        var68 = hero2._level.map;
                    }
                    cx2 = hero2.cx;
                    var72 = hero2.cy + 1;
                    if (cx2 < 0 || cx2 >= var68.wid || var72 < 0 || var72 >= var68.hei || var68.collisions[cx2 + var72 * var68.wid] & 1 != 0) {
                        yr2 = hero2.yr;
                        if (hero2._level == null) {
                            var24 = null;
                        } else {
                            var24 = hero2._level.map;
                        }
                        groundYr = var24.getGroundYr(hero2.cx, hero2.cy, hero2.xr, hero2.yr);
                        if (yr2 >= groundYr && hero2.dy == 0.0) {
                            var34 = true;
                        } else {
                            if (!hero2.ignoreSlopes && Math.abs(hero2.dy) < 0.1) {
                                if (hero2._level == null) {
                                    var96 = null;
                                } else {
                                    var96 = hero2._level.map;
                                }
                                var98 = hero2.cx;
                                var99 = hero2.cy;
                                var34 = var98 >= 0 && var98 < var96.wid && var99 >= 0 && var99 < var96.hei && var96.collisions[var98 + var99 * var96.wid] & 512 != 0;
                            } else {
                                var34 = false;
                            }
                        }
                    } else {
                        if (!hero2.ignoreSlopes && Math.abs(hero2.dy) < 0.1) {
                            if (hero2._level == null) {
                                var96 = null;
                            } else {
                                var96 = hero2._level.map;
                            }
                            var98 = hero2.cx;
                            var99 = hero2.cy;
                            var34 = var98 >= 0 && var98 < var96.wid && var99 >= 0 && var99 < var96.hei && var96.collisions[var98 + var99 * var96.wid] & 512 != 0;
                        } else {
                            var34 = false;
                        }
                    }
                } else {
                    var34 = false;
                }
            } else {
                var34 = false;
            }
            var114 = !var34;
        } else {
            var114 = false;
        }
        if (var114) {
            var hero3: en.Hero = this.hero;
            var122 = !(hero3.collisionMode == CollisionMode.Ladder || hero3.collisionMode == CollisionMode.WallGrab);
        } else {
            var122 = false;
        }
        if (var122 && !this.hero.isFallingTooFast()) {
            var128 = this.hero.affects[45];
        } else {
            return false;
        }
        return var128.length <= 0;
    }

    public override function isUsingInputs(): Bool {
        var var55: Int;
        var var63: Bool;
        var var67: Int;
        var var18: Bool;
        var var79: Int;
        var var20: Bool;
        var var89: Bool;
        var heroController2: tool.Controller.ControllerAccess;
        var parent3: tool.Controller;
        var var111: Int;
        var padIsDown2: Bool;
        var var135: Int;
        var var145: Bool;
        var var149: Int;
        var var158: Bool;
        var var162: Int;
        if (!super.isEnabled()) {
            return false;
        }
        var heroController: tool.Controller.ControllerAccess = this.hero.controller;
        if (!heroController.manualLock && !heroController.parent.isLocked && (heroController.parent.exclusiveId == null || heroController.parent.exclusiveId == heroController.id) && !(Sys.time() < heroController.parent.suspendTimer)) {
            var parent2: tool.Controller = heroController.parent;
            if (!parent2.padIsPressed(parent2.get_bindings().padA[0]) && !parent2.padIsPressed(parent2.get_bindings().padB[0]) && !parent2.padIsPressed(parent2.get_bindings().padC[0])) {
                var55 = parent2.get_bindings().primary[0];
                if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var55 >= 0) {
                    var63 = hxd.Key.isPressed(var55);
                } else {
                    var63 = false;
                }
                if (!var63) {
                    var67 = parent2.get_bindings().secondary[0];
                    if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var67 >= 0) {
                        var18 = hxd.Key.isPressed(var67);
                    } else {
                        var18 = false;
                    }
                } else {
                    var18 = true;
                }
                if (!var18) {
                    var79 = parent2.get_bindings().third[0];
                    if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var79 >= 0) {
                        var20 = hxd.Key.isPressed(var79);
                    } else {
                        var20 = false;
                    }
                    var89 = var20;
                } else {
                    var89 = true;
                }
            } else {
                var89 = true;
            }
        } else {
            var89 = false;
        }
        if (!var89) {
            if (Main.ME.options.holdToJump) {
                heroController2 = this.hero.controller;
                if (!heroController2.manualLock && !heroController2.parent.isLocked && (heroController2.parent.exclusiveId == null || heroController2.parent.exclusiveId == heroController2.id) && !(Sys.time() < heroController2.parent.suspendTimer)) {
                    parent3 = heroController2.parent;
                    var111 = parent3.get_bindings().padA[0];
                } else {
                    return false;
                }
                padIsDown2 = parent3.padIsDown(var111);
                if (!padIsDown2 && !parent3.padIsDown(parent3.get_bindings().padB[0]) && !parent3.padIsDown(parent3.get_bindings().padC[0])) {
                    var135 = parent3.get_bindings().primary[0];
                    if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var135 >= 0) {
                        var145 = hxd.Key.isDown(var135);
                    } else {
                        var145 = false;
                    }
                    if (!var145) {
                        var149 = parent3.get_bindings().secondary[0];
                        if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var149 >= 0) {
                            var158 = hxd.Key.isDown(var149);
                        } else {
                            var158 = false;
                        }
                    } else {
                        var158 = true;
                    }
                    if (!var158) {
                        var162 = parent3.get_bindings().third[0];
                    } else {
                        return true;
                    }
                    if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var162 >= 0) {
                        return hxd.Key.isDown(var162);
                    }
                    return false;
                }
                return true;
            }
            return false;
        }
        return true;
    }

    public override function onStart(): Void {
        var var8: User;
        var cdInst: tool.Cooldown.CdInst;
        super.onStart();
        this.hero.heroSignals.jumpSignal.dispatch(true);
        var hero2: en.Hero = this.hero;
        if (hero2._level == null) {
            var8 = null;
        } else {
            var8 = hero2._level.game.user;
        }
        if (var8.tutorial.complete("doubleJump") && hero2.tutoTip != null) {
            hero2.tutoTip.hide();
        }
        this.set_airJumps(this.get_airJumps() + 1);
        if (Main.ME.options.holdToJump && this.get_airJumps() != 0) {
            this.blackboard.isHoldJumpLock = true;
            var cd2: tool.Cooldown = this.cd;
            var var43: Float = Math.ffloor(this.holdDoubleJumpLock * this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1174405120);
            if (get2 == null || !(var43 < get2.frames) || !false) {
                if (var43 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var43;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(1174405120, var43);
                        cd2.fastCheck.set(1174405120, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
        }
    }

    public function startDoubleJumpTutorial(): Void {
    }

    public function onStartClimbing(onLadder: Bool): Void {
        this.set_airJumps(0);
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        super.onCooldownEnd(k, subIndex);
        if (k == "holdJumpLock") {
            this.blackboard.isHoldJumpLock = false;
        }
    }

    public override function getCLID(): Int {
        return tool.mainSkills.AirJump.__clid;
    }
}
