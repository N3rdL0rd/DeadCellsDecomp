// This file has been completely decompiled.
package tool.mainSkills;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.data.GetText;
class Jump extends tool.Cooldown.HeroMainSkill {
    public static var __clid: Int = hxbit.Serializer.registerClass(tool.mainSkills.Jump);

    public var holdNormalJumpLock: Float;
    public var blackboard: tool.mainSkills.blackboards.JumpBlackBoard;

    public function new(hero: en.Hero, game: pr.Game, skillInfos: { var cooldown: Float; var duration: Float; @:optional var flags: Null<Int>; @:optional var forbiddenItem: String; @:optional var props: { @:optional var affect: Null<Float>; @:optional var alpha: Null<Float>; @:optional var buff: Null<Float>; @:optional var buff2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var color3: Null<Int>; @:optional var count: Null<Int>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var pct: Null<Float>; @:optional var pct2: Null<Float>; @:optional var pct3: Null<Float>; @:optional var power: Null<Float>; @:optional var power2: Null<Float>; @:optional var power3: Null<Float>; @:optional var radius: Null<Float>; @:optional var radius2: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; }; @:optional var requiredItem: String; @:optional var skill: String; }) {
        super(hero, game, skillInfos);
    }

    public override function init(): Void {
        super.init();
        this.holdNormalJumpLock = 0.3;
        this.blackboard = (cast this.hero.mainSkillsManager.getBlackBoard(tool.mainSkills.blackboards.JumpBlackBoard) : tool.mainSkills.blackboards.JumpBlackBoard);
    }

    public override function passiveFixedUpdate(): Void {
        super.passiveFixedUpdate();
        if (!this.hero._level.game.hasCinematic() && !this.hero.controlsLocked() && Main.ME.options.controlTuto && !this.hero._level.game.isScoring() && this.hero._level.map.infos.id == "PrisonStart" && this.hero._level.game.user.tutorial.tryToStart("jump")) {
            this.hero.createTutoControlTip(0, GetText.inlineL113(Lang.t, "Sauter", null));
        }
    }

    public override function canUse(): Bool {
        var var10: LevelMap;
        var var41: LevelMap;
        var cx2: Int;
        var var44: Int;
        var yr2: Float;
        var var14: LevelMap;
        var groundYr: Float;
        var var24: Bool;
        var var68: LevelMap;
        var var70: Int;
        var var71: Int;
        if (super.canUse() && !this.hero.moveBlocked() && !this.hero.cd.fastCheck.exists(538968064) && (!this.hero.controlsLocked() || this.hero.weaponsManager.tryToCancelCharge(false))) {
            var hero2: en.Hero = this.hero;
            if (hero2._level != null) {
                if (hero2._level == null) {
                    var10 = null;
                } else {
                    var10 = hero2._level.map;
                }
                if (var10 != null) {
                    if (hero2._level == null) {
                        var41 = null;
                    } else {
                        var41 = hero2._level.map;
                    }
                    cx2 = hero2.cx;
                    var44 = hero2.cy + 1;
                    if (cx2 < 0 || cx2 >= var41.wid || var44 < 0 || var44 >= var41.hei || var41.collisions[cx2 + var44 * var41.wid] & 1 != 0) {
                        yr2 = hero2.yr;
                        if (hero2._level == null) {
                            var14 = null;
                        } else {
                            var14 = hero2._level.map;
                        }
                        groundYr = var14.getGroundYr(hero2.cx, hero2.cy, hero2.xr, hero2.yr);
                        if (yr2 >= groundYr && hero2.dy == 0.0) {
                            var24 = true;
                        } else {
                            if (!hero2.ignoreSlopes && Math.abs(hero2.dy) < 0.1) {
                                if (hero2._level == null) {
                                    var68 = null;
                                } else {
                                    var68 = hero2._level.map;
                                }
                                var70 = hero2.cx;
                                var71 = hero2.cy;
                                var24 = var70 >= 0 && var70 < var68.wid && var71 >= 0 && var71 < var68.hei && var68.collisions[var70 + var71 * var68.wid] & 512 != 0;
                            } else {
                                var24 = false;
                            }
                        }
                    } else {
                        if (!hero2.ignoreSlopes && Math.abs(hero2.dy) < 0.1) {
                            if (hero2._level == null) {
                                var68 = null;
                            } else {
                                var68 = hero2._level.map;
                            }
                            var70 = hero2.cx;
                            var71 = hero2.cy;
                            var24 = var70 >= 0 && var70 < var68.wid && var71 >= 0 && var71 < var68.hei && var68.collisions[var70 + var71 * var68.wid] & 512 != 0;
                        } else {
                            var24 = false;
                        }
                    }
                } else {
                    var24 = false;
                }
            } else {
                var24 = false;
            }
        } else {
            return false;
        }
        if (!var24 && !this.hero.cd.fastCheck.exists(734003200)) {
            var hero3: en.Hero = this.hero;
            return hero3.collisionMode == CollisionMode.Ladder || hero3.collisionMode == CollisionMode.WallGrab;
        }
        return true;
    }

    public override function isUsingInputs(): Bool {
        var var59: Int;
        var var67: Bool;
        var var71: Int;
        var var18: Bool;
        var var83: Int;
        var var20: Bool;
        var var93: Bool;
        var parent3: tool.Controller;
        var var138: Int;
        var var148: Bool;
        var var152: Int;
        var var161: Bool;
        var var165: Int;
        var var22: Bool;
        var var175: Bool;
        if (!super.isEnabled()) {
            return false;
        }
        var heroController: tool.Controller.ControllerAccess = this.hero.controller;
        if (!heroController.manualLock && !heroController.parent.isLocked && (heroController.parent.exclusiveId == null || heroController.parent.exclusiveId == heroController.id) && !(Sys.time() < heroController.parent.suspendTimer)) {
            var parent2: tool.Controller = heroController.parent;
            if (!parent2.padIsPressed(parent2.get_bindings().padA[0]) && !parent2.padIsPressed(parent2.get_bindings().padB[0]) && !parent2.padIsPressed(parent2.get_bindings().padC[0])) {
                var59 = parent2.get_bindings().primary[0];
                if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var59 >= 0) {
                    var67 = hxd.Key.isPressed(var59);
                } else {
                    var67 = false;
                }
                if (!var67) {
                    var71 = parent2.get_bindings().secondary[0];
                    if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var71 >= 0) {
                        var18 = hxd.Key.isPressed(var71);
                    } else {
                        var18 = false;
                    }
                } else {
                    var18 = true;
                }
                if (!var18) {
                    var83 = parent2.get_bindings().third[0];
                    if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var83 >= 0) {
                        var20 = hxd.Key.isPressed(var83);
                    } else {
                        var20 = false;
                    }
                    var93 = var20;
                } else {
                    var93 = true;
                }
            } else {
                var93 = true;
            }
        } else {
            var93 = false;
        }
        if (!var93) {
            var heroController2: tool.Controller.ControllerAccess = this.hero.controller;
            if (!heroController2.manualLock && !heroController2.parent.isLocked && (heroController2.parent.exclusiveId == null || heroController2.parent.exclusiveId == heroController2.id) && !(Sys.time() < heroController2.parent.suspendTimer)) {
                parent3 = heroController2.parent;
                if (!parent3.padIsDown(parent3.get_bindings().padA[0]) && !parent3.padIsDown(parent3.get_bindings().padB[0]) && !parent3.padIsDown(parent3.get_bindings().padC[0])) {
                    var138 = parent3.get_bindings().primary[0];
                    if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var138 >= 0) {
                        var148 = hxd.Key.isDown(var138);
                    } else {
                        var148 = false;
                    }
                    if (!var148) {
                        var152 = parent3.get_bindings().secondary[0];
                        if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var152 >= 0) {
                            var161 = hxd.Key.isDown(var152);
                        } else {
                            var161 = false;
                        }
                    } else {
                        var161 = true;
                    }
                    if (!var161) {
                        var165 = parent3.get_bindings().third[0];
                        if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var165 >= 0) {
                            var22 = hxd.Key.isDown(var165);
                        } else {
                            var22 = false;
                        }
                        var175 = var22;
                    } else {
                        var175 = true;
                    }
                } else {
                    var175 = true;
                }
            } else {
                var175 = false;
            }
        } else {
            return true;
        }
        return var175 && Main.ME.options.holdToJump && !this.blackboard.isHoldJumpLock && this.hero.collisionMode != CollisionMode.Ladder;
    }

    public override function onStart(): Void {
        var var10: Bool;
        var var29: Int;
        var heroCd: tool.Cooldown;
        var get2: tool.Cooldown.CdInst;
        super.onStart();
        var map2: LevelMap = this.hero._level.map;
        var var24: Int = this.hero.cx + (this.hero.cy - 3) * map2.wid;
        if (var24 >= map2.fastSpots.length) {
            var10 = false;
        } else {
            var var11: SpotFlags = map2.fastSpots[var24];
            if (var11 != null) {
                if (31 < 1) {
                    var29 = var11.high;
                } else {
                    var29 = var11.low;
                }
                var10 = var29 & 1 << 1 != 0;
            } else {
                var10 = false;
            }
        }
        if (var10) {
            this.hero.exitLadderTop(this.hero.cy - 3);
        } else {
            if (this.hero.affects[14].length <= 0) {
                heroCd = this.hero.cd;
                get2 = heroCd.fastCheck.get(734003200);
                if (get2 != null) {
                    heroCd.cdList.remove(get2);
                    get2.frames = 0.0;
                    heroCd.fastCheck.remove(get2.k);
                }
                this.normalJump();
            } else {
                super.cancel();
            }
        }
    }

    public function normalJump(): Void {
        var var8: User;
        var cdInst: tool.Cooldown.CdInst;
        this.hero.heroSignals.jumpSignal.dispatch(false);
        var hero2: en.Hero = this.hero;
        if (hero2._level == null) {
            var8 = null;
        } else {
            var8 = hero2._level.game.user;
        }
        if (var8.tutorial.complete("jump") && hero2.tutoTip != null) {
            hero2.tutoTip.hide();
        }
        if (Main.ME.options.holdToJump) {
            this.blackboard.isHoldJumpLock = true;
            var cd2: tool.Cooldown = this.cd;
            var var38: Float = Math.ffloor(this.holdNormalJumpLock * this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1174405120);
            if (get2 == null || !(var38 < get2.frames) || !false) {
                if (var38 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var38;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(1174405120, var38);
                        cd2.fastCheck.set(1174405120, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
        }
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        super.onCooldownEnd(k, subIndex);
        if (k == "holdJumpLock") {
            this.blackboard.isHoldJumpLock = false;
        }
    }

    public override function getCLID(): Int {
        return tool.mainSkills.Jump.__clid;
    }
}
