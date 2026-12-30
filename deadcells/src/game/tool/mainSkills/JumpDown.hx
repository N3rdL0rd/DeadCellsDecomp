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
        super.passiveFixedUpdate();
        if (!this.hero._level.game.hasCinematic() && !this.hero.controlsLocked() && Main.ME.options.controlTuto && !this.hero._level.game.isScoring() && this.hero._level.map.infos.id == "PrisonStart") {
            var hero2: en.Hero = this.hero;
            var var29: Bool;
            if (hero2._level != null) {
                var var63: LevelMap = (hero2._level == null ? null : hero2._level.map);
                if (var63 != null) {
                    var var66: LevelMap = (hero2._level == null ? null : hero2._level.map);
                    var cx2: Int;
                    cx2 = hero2.cx;
                    var var68: Int;
                    var68 = hero2.cy + 1;
                    var var91: LevelMap;
                    var var93: Int;
                    var var94: Int;
                    if ((var66.hasColl(cx2, var68)) && hero2.yr >= (hero2._level == null ? null : hero2._level.map).getGroundYr(hero2.cx, hero2.cy, hero2.xr, hero2.yr) && hero2.dy == 0.0) {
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
                    var29 = false;
                }
            } else {
                var29 = false;
            }
            var var32: Bool;
            if (var29) {
                var map2: LevelMap;
                map2 = this.hero._level.map;
                var heroCx: Int;
                heroCx = this.hero.cx;
                var var116: Int;
                var116 = this.hero.cy + 1;
                var32 = map2.hasColl(heroCx, var116);
            } else {
                var32 = false;
            }
            var var33: Bool;
            if (var32) {
                var map3: LevelMap;
                map3 = this.hero._level.map;
                var heroCx2: Int;
                heroCx2 = this.hero.cx;
                var var141: Int;
                var141 = this.hero.cy + 1;
                if (heroCx2 >= 0 && heroCx2 < map3.wid && var141 >= 0 && var141 < map3.hei) {
                    if (map3.collisions[heroCx2 + var141 * map3.wid] & 8 != 0) {
                        if (map3.hasColl(heroCx2, var141 + 1)) {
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
                var e: LightTip;
                e = this.hero.createTutoTip();
                e.addControl(12);
                e.addText("+", null);
                e.addControl(0);
                e.addText(GetText.inlineL113(Lang.t, "Descendre", null), null);
            } else {
                var var364: Bool;
                if (this.hero._level.game.user.tutorial.current == "jumpDown") {
                    var hero3: en.Hero;
                    hero3 = this.hero;
                    var var46: Bool;
                    if (hero3._level != null) {
                        var var219: LevelMap = (hero3._level == null ? null : hero3._level.map);
                        if (var219 != null) {
                            var var222: LevelMap = (hero3._level == null ? null : hero3._level.map);
                            var cx3: Int;
                            cx3 = hero3.cx;
                            var var227: Int;
                            var227 = hero3.cy + 1;
                            var var259: LevelMap;
                            var var261: Int;
                            var var262: Int;
                            if ((var222.hasColl(cx3, var227)) && hero3.yr >= (hero3._level == null ? null : hero3._level.map).getGroundYr(hero3.cx, hero3.cy, hero3.xr, hero3.yr) && hero3.dy == 0.0) {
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
                            var46 = false;
                        }
                    } else {
                        var46 = false;
                    }
                    if (var46) {
                        var map4: LevelMap;
                        map4 = this.hero._level.map;
                        var heroCx3: Int;
                        heroCx3 = this.hero.cx;
                        var var286: Int;
                        var286 = this.hero.cy + 1;
                        var var48: Bool;
                        if (map4.hasColl(heroCx3, var286)) {
                            var map5: LevelMap;
                            map5 = this.hero._level.map;
                            var heroCx4: Int;
                            heroCx4 = this.hero.cx;
                            var var312: Int;
                            var312 = this.hero.cy + 1;
                            if (heroCx4 >= 0 && heroCx4 < map5.wid && var312 >= 0 && var312 < map5.hei) {
                                if (map5.collisions[heroCx4 + var312 * map5.wid] & 8 != 0) {
                                    if (map5.hasColl(heroCx4, var312 + 1)) {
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
        if (!super.isEnabled()) {
            return false;
        }
        var optionsJumpDownBind: Int = Main.ME.options.jumpDownBind;
        switch (optionsJumpDownBind) {
            case 0:
                var heroController: tool.Controller.ControllerAccess = this.hero.controller;
                var var111: Bool = heroController.isPressed(0);
                var var266: Bool;
                if (var111) {
                    var heroController2: tool.Controller.ControllerAccess = this.hero.controller;
                    var var120: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                    heroController2.getMovementSticks(true);
                    var ctlBackvar136 = 12;
                    var ctlForwardvar136 = 10;
                    var leftDeadZone2: Null<Float> = heroController2.leftDeadZone;
                    var var136: Float;
                    if (heroController2.isInputLocked()) {
                        var136 = 0.0;
                    } else if (heroController2.parent.isHeld(ctlBackvar136)) {
                        var136 = -1.0 * var120;
                    } else if (heroController2.parent.isHeld(ctlForwardvar136)) {
                        var136 = 1.0 * var120;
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
                    var heroController3: tool.Controller.ControllerAccess = this.hero.controller;
                    var var277: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                    heroController3.getMovementSticks(true);
                    var ctlBackvar295 = 12;
                    var ctlForwardvar295 = 10;
                    var leftDeadZone3: Null<Float> = heroController3.leftDeadZone;
                    var var295: Float;
                    if (heroController3.isInputLocked()) {
                        var295 = 0.0;
                    } else if (heroController3.parent.isHeld(ctlBackvar295)) {
                        var295 = -1.0 * var277;
                    } else if (heroController3.parent.isHeld(ctlForwardvar295)) {
                        var295 = 1.0 * var277;
                    } else {
                        var295 = 0.0;
                    }
                    if (var295 < 0.0) {
                        if (!this.hero.cd.fastCheck.exists(731906048)) {
                            this.hero.cd._setF(731906048, (0.1 + 0.1) * this.hero.cd.baseFps, false);
                        } else {
                            var get3: tool.Cooldown.CdInst = this.hero.cd.fastCheck.get(731906048);
                            var var473: Float;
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
                            var heroCd2: tool.Cooldown = this.hero.cd;
                            heroCd2._unsetK(731906048);
                        }
                    }
                }
            case 2:
                var heroController4: tool.Controller.ControllerAccess = this.hero.controller;
                var var578: Bool = heroController4.isPressed(12);
                if (var578) {
                    if (this.hero.cd.fastCheck.exists(725614592)) {
                        return true;
                    }
                    this.hero.cd._setF(725614592, 0.25 * this.hero.cd.baseFps, false);
                }
            case 3:
                var heroController5: tool.Controller.ControllerAccess = this.hero.controller;
                var var700: Bool = heroController5.isPressed(37);
                if (var700) {
                    return true;
                }
            default:
                return false;
        }
        return false;
    }

    public override function canUse(): Bool {
        var var89:Bool;
        if (super.canUse() && !this.hero.moveBlocked() && !this.hero.cd.fastCheck.exists(538968064) && (!this.hero.controlsLocked() || this.hero.weaponsManager.tryToCancelCharge(false))) {
            var hero2:en.Hero = this.hero;
            var var24:Bool;
            if (hero2._level != null) {
                var var10:LevelMap = (hero2._level == null ? null : hero2._level.map);
                if (var10 != null) {
                    var var40:LevelMap = (hero2._level == null ? null : hero2._level.map);
                    var cx2:Int;
                    cx2 = hero2.cx;
                    var var43:Int;
                    var43 = hero2.cy + 1;
                    var var67:LevelMap;
                    var var69:Int;
                    var var70:Int;
                    if (var40.hasColl(cx2, var43) && hero2.yr >= (hero2._level == null ? null : hero2._level.map).getGroundYr(hero2.cx, hero2.cy, hero2.xr, hero2.yr) && hero2.dy == 0.0) {
                        var24 = true;
                    } else if (!hero2.ignoreSlopes && Math.abs(hero2.dy) < 0.1) {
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
            var map2:LevelMap = this.hero._level.map;
            var heroCx:Int = this.hero.cx;
            var var99:Int = this.hero.cy + 1;
            var var109:Int;
            if (heroCx >= 0 && heroCx < map2.wid && var99 >= 0 && var99 < map2.hei) {
                var109 = map2.collisions[heroCx + var99 * map2.wid];
            } else {
                return false;
            }
            if (var109 & 8 == 0) {
                return false;
            }
            if (map2.hasColl(heroCx, var99 + 1)) {
                var var146:Int;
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
        super.onStart();
        var heroCd: tool.Cooldown = this.hero.cd;
        heroCd._setF(729808896, 0.2 * this.hero.cd.baseFps, false);
        var heroCd2: tool.Cooldown = this.hero.cd;
        heroCd2._unsetK(734003200);
        this.jumpDown();
    }

    public function jumpDown(): Void {
        var hero2: en.Hero = this.hero;
        var var5: User;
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
            cd2._setF(1174405120, this.holdNormalJumpLock * this.cd.baseFps, false);
        }
        this.hero.dy = -0.1;
        this.hero._level.lAudio.playEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/hero/jump_down.wav", hxd.res.Sound); }) : hxd.res.Sound), 0.5, null, null);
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
