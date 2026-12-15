// This file has been completely decompiled.
package tool.mainSkills;

import level.LevelMap;
import ui.LightTip;
import libs.data.GetText;
class JumpDown extends tool.Cooldown.HeroMainSkill {
    public static var __clid: Int = hxbit.Serializer.registerClass(tool.mainSkills.JumpDown);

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
        var var63: LevelMap;
        var var66: LevelMap;
        var cx2: Int;
        var var68: Int;
        var yr2: Float;
        var var19: LevelMap;
        var groundYr: Float;
        var var29: Bool;
        var var91: LevelMap;
        var var93: Int;
        var var94: Int;
        var map2: LevelMap;
        var heroCx: Int;
        var var116: Int;
        var var32: Bool;
        var map3: LevelMap;
        var heroCx2: Int;
        var var141: Int;
        var var33: Bool;
        var e: LightTip;
        var hero3: en.Hero;
        var var219: LevelMap;
        var var222: LevelMap;
        var cx3: Int;
        var var227: Int;
        var yr3: Float;
        var var247: LevelMap;
        var groundYr2: Float;
        var var46: Bool;
        var var259: LevelMap;
        var var261: Int;
        var var262: Int;
        var map4: LevelMap;
        var heroCx3: Int;
        var var286: Int;
        var map5: LevelMap;
        var heroCx4: Int;
        var var312: Int;
        var var48: Bool;
        var var364: Bool;
        super.passiveFixedUpdate();
        if (!this.hero._level.game.hasCinematic() && !this.hero.controlsLocked() && Main.ME.options.controlTuto && !this.hero._level.game.isScoring() && this.hero._level.map.infos.id == "PrisonStart") {
            var hero2: en.Hero = this.hero;
            if (hero2._level != null) {
                if (hero2._level == null) {
                    var63 = null;
                } else {
                    var63 = hero2._level.map;
                }
                if (var63 != null) {
                    if (hero2._level == null) {
                        var66 = null;
                    } else {
                        var66 = hero2._level.map;
                    }
                    cx2 = hero2.cx;
                    var68 = hero2.cy + 1;
                    if (cx2 < 0 || cx2 >= var66.wid || var68 < 0 || var68 >= var66.hei || var66.collisions[cx2 + var68 * var66.wid] & 1 != 0) {
                        yr2 = hero2.yr;
                        if (hero2._level == null) {
                            var19 = null;
                        } else {
                            var19 = hero2._level.map;
                        }
                        groundYr = var19.getGroundYr(hero2.cx, hero2.cy, hero2.xr, hero2.yr);
                        if (yr2 >= groundYr && hero2.dy == 0.0) {
                            var29 = true;
                        } else {
                            if (!hero2.ignoreSlopes && Math.abs(hero2.dy) < 0.1) {
                                if (hero2._level == null) {
                                    var91 = null;
                                } else {
                                    var91 = hero2._level.map;
                                }
                                var93 = hero2.cx;
                                var94 = hero2.cy;
                                var29 = var93 >= 0 && var93 < var91.wid && var94 >= 0 && var94 < var91.hei && var91.collisions[var93 + var94 * var91.wid] & 512 != 0;
                            } else {
                                var29 = false;
                            }
                        }
                    } else {
                        if (!hero2.ignoreSlopes && Math.abs(hero2.dy) < 0.1) {
                            if (hero2._level == null) {
                                var91 = null;
                            } else {
                                var91 = hero2._level.map;
                            }
                            var93 = hero2.cx;
                            var94 = hero2.cy;
                            var29 = var93 >= 0 && var93 < var91.wid && var94 >= 0 && var94 < var91.hei && var91.collisions[var93 + var94 * var91.wid] & 512 != 0;
                        } else {
                            var29 = false;
                        }
                    }
                } else {
                    var29 = false;
                }
            } else {
                var29 = false;
            }
            if (var29) {
                map2 = this.hero._level.map;
                heroCx = this.hero.cx;
                var116 = this.hero.cy + 1;
                var32 = heroCx < 0 || heroCx >= map2.wid || var116 < 0 || var116 >= map2.hei || map2.collisions[heroCx + var116 * map2.wid] & 1 != 0;
            } else {
                var32 = false;
            }
            if (var32) {
                map3 = this.hero._level.map;
                heroCx2 = this.hero.cx;
                var141 = this.hero.cy + 1;
                if (heroCx2 >= 0 && heroCx2 < map3.wid && var141 >= 0 && var141 < map3.hei) {
                    if (map3.collisions[heroCx2 + var141 * map3.wid] & 8 != 0) {
                        if (heroCx2 < 0 || heroCx2 >= map3.wid || var141 + 1 < 0 || var141 + 1 >= map3.hei || map3.collisions[heroCx2 + (var141 + 1) * map3.wid] & 1 != 0) {
                            var33 = heroCx2 >= 0 && heroCx2 < map3.wid && var141 - 1 >= 0 && var141 - 1 < map3.hei && map3.collisions[heroCx2 + (var141 - 1) * map3.wid] & 512 != 0;
                        } else {
                            var33 = true;
                        }
                    } else {
                        var33 = false;
                    }
                } else {
                    var33 = false;
                }
            } else {
                var33 = false;
            }
            if (var33 && this.hero._level.game.user.tutorial.tryToStart("jumpDown")) {
                e = this.hero.createTutoTip();
                e.addControl(12);
                e.addText("+", null);
                e.addControl(0);
                e.addText(GetText.inlineL113(Lang.t, "Descendre", null), null);
            } else {
                if (this.hero._level.game.user.tutorial.current == "jumpDown") {
                    hero3 = this.hero;
                    if (hero3._level != null) {
                        if (hero3._level == null) {
                            var219 = null;
                        } else {
                            var219 = hero3._level.map;
                        }
                        if (var219 != null) {
                            if (hero3._level == null) {
                                var222 = null;
                            } else {
                                var222 = hero3._level.map;
                            }
                            cx3 = hero3.cx;
                            var227 = hero3.cy + 1;
                            if (cx3 < 0 || cx3 >= var222.wid || var227 < 0 || var227 >= var222.hei || var222.collisions[cx3 + var227 * var222.wid] & 1 != 0) {
                                yr3 = hero3.yr;
                                if (hero3._level == null) {
                                    var247 = null;
                                } else {
                                    var247 = hero3._level.map;
                                }
                                groundYr2 = var247.getGroundYr(hero3.cx, hero3.cy, hero3.xr, hero3.yr);
                                if (yr3 >= groundYr2 && hero3.dy == 0.0) {
                                    var46 = true;
                                } else {
                                    if (!hero3.ignoreSlopes && Math.abs(hero3.dy) < 0.1) {
                                        if (hero3._level == null) {
                                            var259 = null;
                                        } else {
                                            var259 = hero3._level.map;
                                        }
                                        var261 = hero3.cx;
                                        var262 = hero3.cy;
                                        var46 = var261 >= 0 && var261 < var259.wid && var262 >= 0 && var262 < var259.hei && var259.collisions[var261 + var262 * var259.wid] & 512 != 0;
                                    } else {
                                        var46 = false;
                                    }
                                }
                            } else {
                                if (!hero3.ignoreSlopes && Math.abs(hero3.dy) < 0.1) {
                                    if (hero3._level == null) {
                                        var259 = null;
                                    } else {
                                        var259 = hero3._level.map;
                                    }
                                    var261 = hero3.cx;
                                    var262 = hero3.cy;
                                    var46 = var261 >= 0 && var261 < var259.wid && var262 >= 0 && var262 < var259.hei && var259.collisions[var261 + var262 * var259.wid] & 512 != 0;
                                } else {
                                    var46 = false;
                                }
                            }
                        } else {
                            var46 = false;
                        }
                    } else {
                        var46 = false;
                    }
                    if (var46) {
                        map4 = this.hero._level.map;
                        heroCx3 = this.hero.cx;
                        var286 = this.hero.cy + 1;
                        if (heroCx3 < 0 || heroCx3 >= map4.wid || var286 < 0 || var286 >= map4.hei || map4.collisions[heroCx3 + var286 * map4.wid] & 1 != 0) {
                            map5 = this.hero._level.map;
                            heroCx4 = this.hero.cx;
                            var312 = this.hero.cy + 1;
                            if (heroCx4 >= 0 && heroCx4 < map5.wid && var312 >= 0 && var312 < map5.hei) {
                                if (map5.collisions[heroCx4 + var312 * map5.wid] & 8 != 0) {
                                    if (heroCx4 < 0 || heroCx4 >= map5.wid || var312 + 1 < 0 || var312 + 1 >= map5.hei || map5.collisions[heroCx4 + (var312 + 1) * map5.wid] & 1 != 0) {
                                        var48 = heroCx4 >= 0 && heroCx4 < map5.wid && var312 - 1 >= 0 && var312 - 1 < map5.hei && map5.collisions[heroCx4 + (var312 - 1) * map5.wid] & 512 != 0;
                                    } else {
                                        var48 = true;
                                    }
                                } else {
                                    var48 = false;
                                }
                            } else {
                                var48 = false;
                            }
                        } else {
                            var48 = false;
                        }
                        var364 = !var48;
                    } else {
                        var364 = true;
                    }
                } else {
                    var364 = false;
                }
                if (var364) {
                    this.hero.cancelTuto();
                }
            }
        }
    }

    public override function isUsingInputs(): Bool {
        var parent3: tool.Controller;
        var var77: Int;
        var var85: Bool;
        var var89: Int;
        var var24: Bool;
        var var101: Int;
        var var26: Bool;
        var var111: Bool;
        var heroController2: tool.Controller.ControllerAccess;
        var var120: Int;
        var leftDeadZone2: Null<Float>;
        var parent4: tool.Controller;
        var var139: Int;
        var var148: Bool;
        var var152: Int;
        var var161: Bool;
        var var165: Int;
        var var33: Bool;
        var var136: Float;
        var parent2: tool.Controller;
        var var203: Int;
        var var213: Bool;
        var var217: Int;
        var var35: Bool;
        var var229: Int;
        var var37: Bool;
        var var266: Bool;
        var heroController3: tool.Controller.ControllerAccess;
        var var277: Int;
        var leftDeadZone3: Null<Float>;
        var parent5: tool.Controller;
        var var300: Int;
        var var310: Bool;
        var var314: Int;
        var var324: Bool;
        var var328: Int;
        var var338: Bool;
        var var295: Float;
        var parent6: tool.Controller;
        var var369: Int;
        var var379: Bool;
        var var383: Int;
        var var393: Bool;
        var var397: Int;
        var var407: Bool;
        var heroCd: tool.Cooldown;
        var var451: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var get3: tool.Cooldown.CdInst;
        var var473: Float;
        var heroCd2: tool.Cooldown;
        var get4: tool.Cooldown.CdInst;
        var parent7: tool.Controller;
        var var539: Int;
        var var549: Bool;
        var var553: Int;
        var var563: Bool;
        var var567: Int;
        var var577: Bool;
        var var578: Bool;
        var heroCd3: tool.Cooldown;
        var var599: Float;
        var get5: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var parent8: tool.Controller;
        var var661: Int;
        var var671: Bool;
        var var675: Int;
        var var685: Bool;
        var var689: Int;
        var var699: Bool;
        var var700: Bool;
        if (!super.isEnabled()) {
            return false;
        }
        var optionsJumpDownBind: Int = Main.ME.options.jumpDownBind;
        switch (optionsJumpDownBind) {
            case 0:
                var heroController: tool.Controller.ControllerAccess = this.hero.controller;
                if (!heroController.manualLock && !heroController.parent.isLocked && (heroController.parent.exclusiveId == null || heroController.parent.exclusiveId == heroController.id) && !(Sys.time() < heroController.parent.suspendTimer)) {
                    parent3 = heroController.parent;
                    if (!parent3.padIsPressed(parent3.get_bindings().padA[0]) && !parent3.padIsPressed(parent3.get_bindings().padB[0]) && !parent3.padIsPressed(parent3.get_bindings().padC[0])) {
                        var77 = parent3.get_bindings().primary[0];
                        if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var77 >= 0) {
                            var85 = hxd.Key.isPressed(var77);
                        } else {
                            var85 = false;
                        }
                        if (!var85) {
                            var89 = parent3.get_bindings().secondary[0];
                            if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var89 >= 0) {
                                var24 = hxd.Key.isPressed(var89);
                            } else {
                                var24 = false;
                            }
                        } else {
                            var24 = true;
                        }
                        if (!var24) {
                            var101 = parent3.get_bindings().third[0];
                            if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var101 >= 0) {
                                var26 = hxd.Key.isPressed(var101);
                            } else {
                                var26 = false;
                            }
                            var111 = var26;
                        } else {
                            var111 = true;
                        }
                    } else {
                        var111 = true;
                    }
                } else {
                    var111 = false;
                }
                if (var111) {
                    heroController2 = this.hero.controller;
                    var120 = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                    heroController2.getMovementSticks(true);
                    leftDeadZone2 = heroController2.leftDeadZone;
                    if (!heroController2.manualLock && !heroController2.parent.isLocked && (heroController2.parent.exclusiveId == null || heroController2.parent.exclusiveId == heroController2.id) && !(Sys.time() < heroController2.parent.suspendTimer)) {
                        parent4 = heroController2.parent;
                        var139 = parent4.get_bindings().primary[12];
                        if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var139 >= 0) {
                            var148 = hxd.Key.isDown(var139);
                        } else {
                            var148 = false;
                        }
                        if (!var148) {
                            var152 = parent4.get_bindings().secondary[12];
                            if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var152 >= 0) {
                                var161 = hxd.Key.isDown(var152);
                            } else {
                                var161 = false;
                            }
                        } else {
                            var161 = true;
                        }
                        if (!var161) {
                            var165 = parent4.get_bindings().third[12];
                            if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var165 >= 0) {
                                var33 = hxd.Key.isDown(var165);
                            } else {
                                var33 = false;
                            }
                        } else {
                            var33 = true;
                        }
                        if (!(!var33 && !parent4.padIsDown(parent4.get_bindings().padA[12]) && !parent4.padIsDown(parent4.get_bindings().padB[12])) || parent4.padIsDown(parent4.get_bindings().padC[12])) {
                            var136 = -1.0 * var120;
                        } else {
                            parent2 = heroController2.parent;
                            var203 = parent2.get_bindings().primary[10];
                            if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var203 >= 0) {
                                var213 = hxd.Key.isDown(var203);
                            } else {
                                var213 = false;
                            }
                            if (!var213) {
                                var217 = parent2.get_bindings().secondary[10];
                                if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var217 >= 0) {
                                    var35 = hxd.Key.isDown(var217);
                                } else {
                                    var35 = false;
                                }
                            } else {
                                var35 = true;
                            }
                            if (!var35) {
                                var229 = parent2.get_bindings().third[10];
                                if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var229 >= 0) {
                                    var37 = hxd.Key.isDown(var229);
                                } else {
                                    var37 = false;
                                }
                            } else {
                                var37 = true;
                            }
                            if (!(!var37 && !parent2.padIsDown(parent2.get_bindings().padA[10]) && !parent2.padIsDown(parent2.get_bindings().padB[10])) || parent2.padIsDown(parent2.get_bindings().padC[10])) {
                                var136 = 1.0 * var120;
                            } else {
                                var136 = 0.0;
                            }
                        }
                    } else {
                        var136 = 0.0;
                    }
                    var266 = var136 < 0.0;
                } else {
                    var266 = false;
                }
                if (var266) {
                    return true;
                }
            case 1:
                if (!this.hero.cd.fastCheck.exists(729808896)) {
                    heroController3 = this.hero.controller;
                    var277 = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                    heroController3.getMovementSticks(true);
                    leftDeadZone3 = heroController3.leftDeadZone;
                    if (!heroController3.manualLock && !heroController3.parent.isLocked && (heroController3.parent.exclusiveId == null || heroController3.parent.exclusiveId == heroController3.id) && !(Sys.time() < heroController3.parent.suspendTimer)) {
                        parent5 = heroController3.parent;
                        var300 = parent5.get_bindings().primary[12];
                        if (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var300 >= 0) {
                            var310 = hxd.Key.isDown(var300);
                        } else {
                            var310 = false;
                        }
                        if (!var310) {
                            var314 = parent5.get_bindings().secondary[12];
                            if (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var314 >= 0) {
                                var324 = hxd.Key.isDown(var314);
                            } else {
                                var324 = false;
                            }
                        } else {
                            var324 = true;
                        }
                        if (!var324) {
                            var328 = parent5.get_bindings().third[12];
                            if (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var328 >= 0) {
                                var338 = hxd.Key.isDown(var328);
                            } else {
                                var338 = false;
                            }
                        } else {
                            var338 = true;
                        }
                        if (!(!var338 && !parent5.padIsDown(parent5.get_bindings().padA[12]) && !parent5.padIsDown(parent5.get_bindings().padB[12])) || parent5.padIsDown(parent5.get_bindings().padC[12])) {
                            var295 = -1.0 * var277;
                        } else {
                            parent6 = heroController3.parent;
                            var369 = parent6.get_bindings().primary[10];
                            if (parent6.mode & tool.Controller.ENABLE_KEY != 0 && var369 >= 0) {
                                var379 = hxd.Key.isDown(var369);
                            } else {
                                var379 = false;
                            }
                            if (!var379) {
                                var383 = parent6.get_bindings().secondary[10];
                                if (parent6.mode & tool.Controller.ENABLE_KEY != 0 && var383 >= 0) {
                                    var393 = hxd.Key.isDown(var383);
                                } else {
                                    var393 = false;
                                }
                            } else {
                                var393 = true;
                            }
                            if (!var393) {
                                var397 = parent6.get_bindings().third[10];
                                if (parent6.mode & tool.Controller.ENABLE_KEY != 0 && var397 >= 0) {
                                    var407 = hxd.Key.isDown(var397);
                                } else {
                                    var407 = false;
                                }
                            } else {
                                var407 = true;
                            }
                            if (!(!var407 && !parent6.padIsDown(parent6.get_bindings().padA[10]) && !parent6.padIsDown(parent6.get_bindings().padB[10])) || parent6.padIsDown(parent6.get_bindings().padC[10])) {
                                var295 = 1.0 * var277;
                            } else {
                                var295 = 0.0;
                            }
                        }
                    } else {
                        var295 = 0.0;
                    }
                    if (var295 < 0.0) {
                        if (!this.hero.cd.fastCheck.exists(731906048)) {
                            heroCd = this.hero.cd;
                            var451 = Math.ffloor((0.1 + 0.1) * this.hero.cd.baseFps * 1000.0) / 1000.0;
                            get2 = heroCd.fastCheck.get(731906048);
                            if (get2 == null || !(var451 < get2.frames) || !false) {
                                if (var451 <= 0.0 && get2 != null) {
                                    if (get2 != null) {
                                        heroCd.cdList.remove(get2);
                                        get2.frames = 0.0;
                                        heroCd.fastCheck.remove(get2.k);
                                    }
                                } else {
                                    if (get2 != null) {
                                        get2.frames = var451;
                                    } else {
                                        cdInst = new tool.Cooldown.CdInst(731906048, var451);
                                        heroCd.fastCheck.set(731906048, cdInst);
                                        heroCd.cdList.push(cdInst);
                                    }
                                }
                            }
                        } else {
                            get3 = this.hero.cd.fastCheck.get(731906048);
                            if (get3 == null) {
                                var473 = 0.0;
                            } else {
                                var473 = get3.frames;
                            }
                            if (var473 / this.hero.cd.baseFps <= 0.1) {
                                return true;
                            }
                        }
                    } else {
                        if (this.hero.cd.fastCheck.exists(731906048)) {
                            heroCd2 = this.hero.cd;
                            get4 = heroCd2.fastCheck.get(731906048);
                            if (get4 != null) {
                                heroCd2.cdList.remove(get4);
                                get4.frames = 0.0;
                                heroCd2.fastCheck.remove(get4.k);
                            }
                        }
                    }
                }
            case 2:
                var heroController4: tool.Controller.ControllerAccess = this.hero.controller;
                if (!heroController4.manualLock && !heroController4.parent.isLocked && (heroController4.parent.exclusiveId == null || heroController4.parent.exclusiveId == heroController4.id) && !(Sys.time() < heroController4.parent.suspendTimer)) {
                    parent7 = heroController4.parent;
                    if (!parent7.padIsPressed(parent7.get_bindings().padA[12]) && !parent7.padIsPressed(parent7.get_bindings().padB[12]) && !parent7.padIsPressed(parent7.get_bindings().padC[12])) {
                        var539 = parent7.get_bindings().primary[12];
                        if (parent7.mode & tool.Controller.ENABLE_KEY != 0 && var539 >= 0) {
                            var549 = hxd.Key.isPressed(var539);
                        } else {
                            var549 = false;
                        }
                        if (!var549) {
                            var553 = parent7.get_bindings().secondary[12];
                            if (parent7.mode & tool.Controller.ENABLE_KEY != 0 && var553 >= 0) {
                                var563 = hxd.Key.isPressed(var553);
                            } else {
                                var563 = false;
                            }
                        } else {
                            var563 = true;
                        }
                        if (!var563) {
                            var567 = parent7.get_bindings().third[12];
                            if (parent7.mode & tool.Controller.ENABLE_KEY != 0 && var567 >= 0) {
                                var577 = hxd.Key.isPressed(var567);
                            } else {
                                var577 = false;
                            }
                            var578 = var577;
                        } else {
                            var578 = true;
                        }
                    } else {
                        var578 = true;
                    }
                } else {
                    var578 = false;
                }
                if (var578) {
                    if (this.hero.cd.fastCheck.exists(725614592)) {
                        return true;
                    }
                    heroCd3 = this.hero.cd;
                    var599 = Math.ffloor(0.25 * this.hero.cd.baseFps * 1000.0) / 1000.0;
                    get5 = heroCd3.fastCheck.get(725614592);
                    if (get5 == null || !(var599 < get5.frames) || !false) {
                        if (var599 <= 0.0 && get5 != null) {
                            if (get5 != null) {
                                heroCd3.cdList.remove(get5);
                                get5.frames = 0.0;
                                heroCd3.fastCheck.remove(get5.k);
                            }
                        } else {
                            if (get5 != null) {
                                get5.frames = var599;
                            } else {
                                cdInst2 = new tool.Cooldown.CdInst(725614592, var599);
                                heroCd3.fastCheck.set(725614592, cdInst2);
                                heroCd3.cdList.push(cdInst2);
                            }
                        }
                    }
                }
            case 3:
                var heroController5: tool.Controller.ControllerAccess = this.hero.controller;
                if (!heroController5.manualLock && !heroController5.parent.isLocked && (heroController5.parent.exclusiveId == null || heroController5.parent.exclusiveId == heroController5.id) && !(Sys.time() < heroController5.parent.suspendTimer)) {
                    parent8 = heroController5.parent;
                    if (!parent8.padIsPressed(parent8.get_bindings().padA[37]) && !parent8.padIsPressed(parent8.get_bindings().padB[37]) && !parent8.padIsPressed(parent8.get_bindings().padC[37])) {
                        var661 = parent8.get_bindings().primary[37];
                        if (parent8.mode & tool.Controller.ENABLE_KEY != 0 && var661 >= 0) {
                            var671 = hxd.Key.isPressed(var661);
                        } else {
                            var671 = false;
                        }
                        if (!var671) {
                            var675 = parent8.get_bindings().secondary[37];
                            if (parent8.mode & tool.Controller.ENABLE_KEY != 0 && var675 >= 0) {
                                var685 = hxd.Key.isPressed(var675);
                            } else {
                                var685 = false;
                            }
                        } else {
                            var685 = true;
                        }
                        if (!var685) {
                            var689 = parent8.get_bindings().third[37];
                            if (parent8.mode & tool.Controller.ENABLE_KEY != 0 && var689 >= 0) {
                                var699 = hxd.Key.isPressed(var689);
                            } else {
                                var699 = false;
                            }
                            var700 = var699;
                        } else {
                            var700 = true;
                        }
                    } else {
                        var700 = true;
                    }
                } else {
                    var700 = false;
                }
                if (var700) {
                    return true;
                }
            default:
                return false;
        }
        return false;
    }

    public override function canUse(): Bool {
        var var10: LevelMap;
        var var40: LevelMap;
        var cx2: Int;
        var var43: Int;
        var yr2: Float;
        var var14: LevelMap;
        var groundYr: Float;
        var var24: Bool;
        var var67: LevelMap;
        var var69: Int;
        var var70: Int;
        var var89: Bool;
        var var109: Int;
        var var134: Bool;
        var var146: Int;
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
                        var40 = null;
                    } else {
                        var40 = hero2._level.map;
                    }
                    cx2 = hero2.cx;
                    var43 = hero2.cy + 1;
                    if (cx2 < 0 || cx2 >= var40.wid || var43 < 0 || var43 >= var40.hei || var40.collisions[cx2 + var43 * var40.wid] & 1 != 0) {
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
                                    var67 = null;
                                } else {
                                    var67 = hero2._level.map;
                                }
                                var69 = hero2.cx;
                                var70 = hero2.cy;
                                var24 = var69 >= 0 && var69 < var67.wid && var70 >= 0 && var70 < var67.hei && var67.collisions[var69 + var70 * var67.wid] & 512 != 0;
                            } else {
                                var24 = false;
                            }
                        }
                    } else {
                        if (!hero2.ignoreSlopes && Math.abs(hero2.dy) < 0.1) {
                            if (hero2._level == null) {
                                var67 = null;
                            } else {
                                var67 = hero2._level.map;
                            }
                            var69 = hero2.cx;
                            var70 = hero2.cy;
                            var24 = var69 >= 0 && var69 < var67.wid && var70 >= 0 && var70 < var67.hei && var67.collisions[var69 + var70 * var67.wid] & 512 != 0;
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
            var89 = var24 || this.hero.cd.fastCheck.exists(734003200);
        } else {
            var89 = false;
        }
        if (var89) {
            var map2: LevelMap = this.hero._level.map;
            var heroCx: Int = this.hero.cx;
            var var99: Int = this.hero.cy + 1;
            if (heroCx >= 0 && heroCx < map2.wid && var99 >= 0 && var99 < map2.hei) {
                var109 = map2.collisions[heroCx + var99 * map2.wid];
            } else {
                return false;
            }
            if (var109 & 8 != 0) {
                var134 = heroCx < 0 || heroCx >= map2.wid || var99 + 1 < 0 || var99 + 1 >= map2.hei || map2.collisions[heroCx + (var99 + 1) * map2.wid] & 1 != 0;
            } else {
                return false;
            }
            if (var134) {
                if (heroCx >= 0 && heroCx < map2.wid && var99 - 1 >= 0 && var99 - 1 < map2.hei) {
                    var146 = map2.collisions[heroCx + (var99 - 1) * map2.wid];
                } else {
                    return false;
                }
                return var146 & 512 != 0;
            }
            return true;
        }
        return false;
    }

    public override function onStart(): Void {
        var cdInst: tool.Cooldown.CdInst;
        super.onStart();
        var heroCd: tool.Cooldown = this.hero.cd;
        var var20: Float = Math.ffloor(0.2 * this.hero.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = heroCd.fastCheck.get(729808896);
        if (get2 == null || !(var20 < get2.frames) || !false) {
            if (var20 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    heroCd.cdList.remove(get2);
                    get2.frames = 0.0;
                    heroCd.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var20;
                } else {
                    cdInst = new tool.Cooldown.CdInst(729808896, var20);
                    heroCd.fastCheck.set(729808896, cdInst);
                    heroCd.cdList.push(cdInst);
                }
            }
        }
        var heroCd2: tool.Cooldown = this.hero.cd;
        var get3: tool.Cooldown.CdInst = heroCd2.fastCheck.get(734003200);
        if (get3 != null) {
            heroCd2.cdList.remove(get3);
            get3.frames = 0.0;
            heroCd2.fastCheck.remove(get3.k);
        }
        this.jumpDown();
    }

    public function jumpDown(): Void {
        var var5: User;
        var cdInst: tool.Cooldown.CdInst;
        var hero2: en.Hero = this.hero;
        if (hero2._level == null) {
            var5 = null;
        } else {
            var5 = hero2._level.game.user;
        }
        if (var5.tutorial.complete("jumpDown") && hero2.tutoTip != null) {
            hero2.tutoTip.hide();
        }
        if (Main.ME.options.holdToJump) {
            this.blackboard.isHoldJumpLock = true;
            var cd2: tool.Cooldown = this.cd;
            var var45: Float = Math.ffloor(this.holdNormalJumpLock * this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1174405120);
            if (get2 == null || !(var45 < get2.frames) || !false) {
                if (var45 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var45;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(1174405120, var45);
                        cd2.fastCheck.set(1174405120, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
        }
        this.hero.dy = -0.1;
        this.hero._level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/hero/jump_down.wav", hxd.res.Sound) : hxd.res.Sound), 0.5, null, null);
        this.hero.ignoreGround = { cx: this.hero.cx, untilY: this.hero.cy + 2 };
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        super.onCooldownEnd(k, subIndex);
        if (k == "holdJumpLock") {
            this.blackboard.isHoldJumpLock = false;
        }
    }

    public override function getCLID(): Int {
        return tool.mainSkills.JumpDown.__clid;
    }
}
