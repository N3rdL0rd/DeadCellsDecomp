// This file has been completely decompiled.
package tool.mainSkills;

import level.LevelMap;
import ui.LightTip;
import libs.data.GetText;

class JumpDown extends tool.Cooldown.HeroMainSkill {
    public var holdNormalJumpLock: Float;
    public var blackboard: tool.mainSkills.blackboards.JumpBlackBoard;

    public function new(hero: en.Hero, game: pr.Game, skillInfos: Rows.HeroSkillsRow) {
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
            var flag: Bool;
            if (hero2._level != null) {
                var levelMap: LevelMap = (hero2._level == null ? null : hero2._level.map);
                if (levelMap != null) {
                    var levelMap2: LevelMap = (hero2._level == null ? null : hero2._level.map);
                    var cx2: Int;
                    cx2 = hero2.cx;
                    var belowHeroCy: Int;
                    belowHeroCy = hero2.cy + 1;
                    var levelMap3: LevelMap;
                    var cx: Int;
                    var cy: Int;
                    if ((levelMap2.hasColl(cx2, belowHeroCy)) && hero2.yr >= (hero2._level == null ? null : hero2._level.map).getGroundYr(hero2.cx, hero2.cy, hero2.xr, hero2.yr) && hero2.dy == 0.0) {
                        flag = true;
                    } else {
                        if (!hero2.ignoreSlopes && Math.abs(hero2.dy) < 0.1) {
                            if (hero2._level == null) {
                                levelMap3 = null;
                            } else {
                                levelMap3 = hero2._level.map;
                            }
                            cx = hero2.cx;
                            cy = hero2.cy;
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
            var hasColl: Bool;
            if (flag) {
                var levelMap: LevelMap;
                levelMap = this.hero._level.map;
                var heroCx: Int;
                heroCx = this.hero.cx;
                var belowHeroCy: Int;
                belowHeroCy = this.hero.cy + 1;
                hasColl = levelMap.hasColl(heroCx, belowHeroCy);
            } else {
                hasColl = false;
            }
            var flag2: Bool;
            if (hasColl) {
                var levelMap: LevelMap;
                levelMap = this.hero._level.map;
                var heroCx2: Int;
                heroCx2 = this.hero.cx;
                var belowHeroCy: Int;
                belowHeroCy = this.hero.cy + 1;
                if (heroCx2 >= 0 && heroCx2 < levelMap.wid && belowHeroCy >= 0 && belowHeroCy < levelMap.hei) {
                    if (levelMap.collisions[heroCx2 + belowHeroCy * levelMap.wid] & 8 != 0) {
                        if (levelMap.hasColl(heroCx2, belowHeroCy + 1)) {
                            flag2 = heroCx2 >= 0 && heroCx2 < levelMap.wid && belowHeroCy - 1 >= 0 && belowHeroCy - 1 < levelMap.hei && levelMap.collisions[heroCx2 + (belowHeroCy - 1) * levelMap.wid] & 512 != 0;
                        } else {
                            flag2 = true;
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
            if (flag2 && this.hero._level.game.user.tutorial.tryToStart("jumpDown")) {
                var e: LightTip;
                e = this.hero.createTutoTip();
                e.addControl(12);
                e.addText("+", null);
                e.addControl(0);
                e.addText(Lang.t.get("Descendre",null), null);
            } else {
                var flag3: Bool;
                if (this.hero._level.game.user.tutorial.current == "jumpDown") {
                    var hero3: en.Hero;
                    hero3 = this.hero;
                    var flag4: Bool;
                    if (hero3._level != null) {
                        var levelMap4: LevelMap = (hero3._level == null ? null : hero3._level.map);
                        if (levelMap4 != null) {
                            var levelMap5: LevelMap = (hero3._level == null ? null : hero3._level.map);
                            var cx3: Int;
                            cx3 = hero3.cx;
                            var belowHeroCy: Int;
                            belowHeroCy = hero3.cy + 1;
                            var levelMap6: LevelMap;
                            var cx4: Int;
                            var cy2: Int;
                            if ((levelMap5.hasColl(cx3, belowHeroCy)) && hero3.yr >= (hero3._level == null ? null : hero3._level.map).getGroundYr(hero3.cx, hero3.cy, hero3.xr, hero3.yr) && hero3.dy == 0.0) {
                                flag4 = true;
                            } else {
                                if (!hero3.ignoreSlopes && Math.abs(hero3.dy) < 0.1) {
                                    if (hero3._level == null) {
                                        levelMap6 = null;
                                    } else {
                                        levelMap6 = hero3._level.map;
                                    }
                                    cx4 = hero3.cx;
                                    cy2 = hero3.cy;
                                    flag4 = cx4 >= 0 && cx4 < levelMap6.wid && cy2 >= 0 && cy2 < levelMap6.hei && levelMap6.collisions[cx4 + cy2 * levelMap6.wid] & 512 != 0;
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
                    if (flag4) {
                        var levelMap: LevelMap;
                        levelMap = this.hero._level.map;
                        var heroCx3: Int;
                        heroCx3 = this.hero.cx;
                        var belowHeroCy: Int;
                        belowHeroCy = this.hero.cy + 1;
                        var flag5: Bool;
                        if (levelMap.hasColl(heroCx3, belowHeroCy)) {
                            var levelMap: LevelMap;
                            levelMap = this.hero._level.map;
                            var heroCx4: Int;
                            heroCx4 = this.hero.cx;
                            var belowHeroCy: Int;
                            belowHeroCy = this.hero.cy + 1;
                            if (heroCx4 >= 0 && heroCx4 < levelMap.wid && belowHeroCy >= 0 && belowHeroCy < levelMap.hei) {
                                if (levelMap.collisions[heroCx4 + belowHeroCy * levelMap.wid] & 8 != 0) {
                                    if (levelMap.hasColl(heroCx4, belowHeroCy + 1)) {
                                        flag5 = heroCx4 >= 0 && heroCx4 < levelMap.wid && belowHeroCy - 1 >= 0 && belowHeroCy - 1 < levelMap.hei && levelMap.collisions[heroCx4 + (belowHeroCy - 1) * levelMap.wid] & 512 != 0;
                                    } else {
                                        flag5 = true;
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
                        flag3 = !flag5;
                    } else {
                        flag3 = true;
                    }
                } else {
                    flag3 = false;
                }
                if (flag3) {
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
                var isPressed: Bool = heroController.isPressed(0);
                var flag: Bool;
                if (isPressed) {
                    var heroController2: tool.Controller.ControllerAccess = this.hero.controller;
                    var n: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                    heroController2.getMovementSticks(true);
                    var ctlBackvar136 = 12;
                    var ctlForwardvar136 = 10;
                    var leftDeadZone2: Null<Float> = heroController2.leftDeadZone;
                    var value: Float;
                    if (heroController2.isInputLocked()) {
                        value = 0.0;
                    } else if (heroController2.parent.isHeld(ctlBackvar136)) {
                        value = -1.0 * n;
                    } else if (heroController2.parent.isHeld(ctlForwardvar136)) {
                        value = 1.0 * n;
                    } else {
                        value = 0.0;
                    }
                    flag = value < 0.0;
                } else {
                    flag = false;
                }
                if (flag) {
                    return true;
                }
            case 1:
                if (!this.hero.cd.has("diveAttackOrJumpDownHeldLock")) {
                    var heroController3: tool.Controller.ControllerAccess = this.hero.controller;
                    var n2: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                    heroController3.getMovementSticks(true);
                    var ctlBackvar295 = 12;
                    var ctlForwardvar295 = 10;
                    var leftDeadZone3: Null<Float> = heroController3.leftDeadZone;
                    var value2: Float;
                    if (heroController3.isInputLocked()) {
                        value2 = 0.0;
                    } else if (heroController3.parent.isHeld(ctlBackvar295)) {
                        value2 = -1.0 * n2;
                    } else if (heroController3.parent.isHeld(ctlForwardvar295)) {
                        value2 = 1.0 * n2;
                    } else {
                        value2 = 0.0;
                    }
                    if (value2 < 0.0) {
                        if (!this.hero.cd.has("diveAttackOrJumpDownHeld")) {
                            this.hero.cd.setF("diveAttackOrJumpDownHeld", (0.1 + 0.1) * this.hero.cd.baseFps, false);
                        } else {
                            var toolCdInst: tool.Cooldown.ToolCdInst = this.hero.cd.fastCheck.get(this.hero.cd.key("diveAttackOrJumpDownHeld"));
                            var frames: Float;
                            if (toolCdInst == null) {
                                frames = 0.0;
                            } else {
                                frames = toolCdInst.frames;
                            }
                            if (frames / this.hero.cd.baseFps <= 0.1) {
                                return true;
                            }
                        }
                    } else {
                        if (this.hero.cd.has("diveAttackOrJumpDownHeld")) {
                            var heroCd: tool.Cooldown = this.hero.cd;
                            heroCd.unset("diveAttackOrJumpDownHeld");
                        }
                    }
                }
            case 2:
                var heroController4: tool.Controller.ControllerAccess = this.hero.controller;
                var isPressed2: Bool = heroController4.isPressed(12);
                if (isPressed2) {
                    if (this.hero.cd.has("diveAttackOrJumpDownDoubleTap")) {
                        return true;
                    }
                    this.hero.cd.setF("diveAttackOrJumpDownDoubleTap", 0.25 * this.hero.cd.baseFps, false);
                }
            case 3:
                var heroController5: tool.Controller.ControllerAccess = this.hero.controller;
                var isPressed3: Bool = heroController5.isPressed(37);
                if (isPressed3) {
                    return true;
                }
            default:
                return false;
        }
        return false;
    }

    public override function canUse(): Bool {
        var flag:Bool;
        if (super.canUse() && !this.hero.moveBlocked() && !this.hero.cd.has("jumpLock") && (!this.hero.controlsLocked() || this.hero.weaponsManager.tryToCancelCharge(false))) {
            var hero:en.Hero = this.hero;
            var flag2:Bool;
            if (hero._level != null) {
                var levelMap:LevelMap = (hero._level == null ? null : hero._level.map);
                if (levelMap != null) {
                    var levelMap2:LevelMap = (hero._level == null ? null : hero._level.map);
                    var cx2:Int;
                    cx2 = hero.cx;
                    var belowHeroCy:Int;
                    belowHeroCy = hero.cy + 1;
                    var levelMap3:LevelMap;
                    var cx:Int;
                    var cy:Int;
                    if (levelMap2.hasColl(cx2, belowHeroCy) && hero.yr >= (hero._level == null ? null : hero._level.map).getGroundYr(hero.cx, hero.cy, hero.xr, hero.yr) && hero.dy == 0.0) {
                        flag2 = true;
                    } else if (!hero.ignoreSlopes && Math.abs(hero.dy) < 0.1) {
                        if (hero._level == null) {
                            levelMap3 = null;
                        } else {
                            levelMap3 = hero._level.map;
                        }
                        cx = hero.cx;
                        cy = hero.cy;
                        flag2 = cx >= 0 && cx < levelMap3.wid && cy >= 0 && cy < levelMap3.hei && levelMap3.collisions[cx + cy * levelMap3.wid] & 512 != 0;
                    } else {
                        flag2 = false;
                    }
                } else {
                    flag2 = false;
                }
            } else {
                flag2 = false;
            }
            flag = flag2 || this.hero.cd.has("wasOnGround");
        } else {
            flag = false;
        }
        if (flag) {
            var levelMap:LevelMap = this.hero._level.map;
            var heroCx:Int = this.hero.cx;
            var belowHeroCy:Int = this.hero.cy + 1;
            var collision:Int;
            if (heroCx >= 0 && heroCx < levelMap.wid && belowHeroCy >= 0 && belowHeroCy < levelMap.hei) {
                collision = levelMap.collisions[heroCx + belowHeroCy * levelMap.wid];
            } else {
                return false;
            }
            if (collision & 8 == 0) {
                return false;
            }
            if (levelMap.hasColl(heroCx, belowHeroCy + 1)) {
                var collision2:Int;
                if (heroCx >= 0 && heroCx < levelMap.wid && belowHeroCy - 1 >= 0 && belowHeroCy - 1 < levelMap.hei) {
                    collision2 = levelMap.collisions[heroCx + (belowHeroCy - 1) * levelMap.wid];
                } else {
                    return false;
                }
                return collision2 & 512 != 0;
            }
            return true;
        }
        return false;
    }

    public override function onStart(): Void {
        super.onStart();
        var heroCd: tool.Cooldown = this.hero.cd;
        heroCd.setF("diveAttackOrJumpDownHeldLock", 0.2 * this.hero.cd.baseFps, false);
        var heroCd2: tool.Cooldown = this.hero.cd;
        heroCd2.unset("wasOnGround");
        this.jumpDown();
    }

    public function jumpDown(): Void {
        var hero: en.Hero = this.hero;
        var user: User;
        if (hero._level == null) {
            user = null;
        } else {
            user = hero._level.game.user;
        }
        if (user.tutorial.complete("jumpDown") && hero.tutoTip != null) {
            hero.tutoTip.hide();
        }
        if (Main.ME.options.holdToJump) {
            this.blackboard.isHoldJumpLock = true;
            var cd2: tool.Cooldown = this.cd;
            cd2.setF("holdJumpLock", this.holdNormalJumpLock * this.cd.baseFps, false);
        }
        this.hero.dy = -0.1;
        this.hero._level.lAudio.playEvent(hxd.Res.sfx.hero.jump_down, 0.5, null, null);
        this.hero.ignoreGround = { cx: this.hero.cx, untilY: this.hero.cy + 2 };
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        super.onCooldownEnd(k, subIndex);
        if (k == "holdJumpLock") {
            this.blackboard.isHoldJumpLock = false;
        }
    }
}
