// This file has been completely decompiled.
package tool.mainSkills;

import level.LevelMap;
import ui.LightTip;
import libs.data.GetText;

class JumpDown extends tool.HeroMainSkill {
    public var holdNormalJumpLock: Float;
    public var blackboard: tool.mainSkills.blackboards.JumpBlackBoard;

    public function new(hero: en.Hero, game: pr.Game, skillInfos: Data.Hero_skills) {
        super(hero, game, skillInfos);
    }

    public override function init(): Void {
        super.init();
        this.holdNormalJumpLock = Const.value0("HeroHoldNormalJumpLock");
        this.blackboard = (cast this.hero.mainSkillsManager.getBlackBoard(tool.mainSkills.blackboards.JumpBlackBoard) : tool.mainSkills.blackboards.JumpBlackBoard);
    }

    public override function passiveFixedUpdate(): Void {
        super.passiveFixedUpdate();
        if (!this.hero._level.game.hasCinematic() && !this.hero.controlsLocked() && Main.ME.options.controlTuto && !this.hero._level.game.isScoring() && this.hero._level.map.infos.id == Data.LevelKind.PrisonStart) {
            var flag: Bool = this.hero.isOnGround();
            var hasColl: Bool;
            if (flag) {
                var levelMap: LevelMap = this.hero._level.map;
                var heroCx: Int = this.hero.cx;
                var belowHeroCy: Int = this.hero.cy + 1;
                hasColl = levelMap.hasColl(heroCx, belowHeroCy);
            } else {
                hasColl = false;
            }
            var flag2: Bool;
            if (hasColl) {
                var levelMap: LevelMap = this.hero._level.map;
                var heroCx2: Int = this.hero.cx;
                var belowHeroCy: Int = this.hero.cy + 1;
                flag2 = heroCx2 >= 0
                    && heroCx2 < levelMap.wid
                    && belowHeroCy >= 0
                    && belowHeroCy < levelMap.hei
                    && levelMap.collisions[heroCx2 + belowHeroCy * levelMap.wid] & 8 != 0
                    && (!levelMap.hasColl(heroCx2, belowHeroCy + 1) || heroCx2 >= 0 && heroCx2 < levelMap.wid && belowHeroCy - 1 >= 0 && belowHeroCy - 1 < levelMap.hei && levelMap.collisions[heroCx2 + (belowHeroCy - 1) * levelMap.wid] & 512 != 0);
            } else {
                flag2 = false;
            }
            if (flag2 && this.hero._level.game.user.tutorial.tryToStart("jumpDown")) {
                var e: LightTip = this.hero.createTutoTip();
                e.addControl(12);
                e.addText("+", null);
                e.addControl(0);
                e.addText(Lang.t._("Descendre"), null);
            } else {
                var flag3: Bool;
                if (this.hero._level.game.user.tutorial.current == "jumpDown") {
                    if (this.hero.isOnGround()) {
                        var levelMap: LevelMap = this.hero._level.map;
                        var heroCx3: Int = this.hero.cx;
                        var belowHeroCy: Int = this.hero.cy + 1;
                        var flag5: Bool;
                        if (levelMap.hasColl(heroCx3, belowHeroCy)) {
                            var levelMap: LevelMap = this.hero._level.map;
                            var heroCx4: Int = this.hero.cx;
                            var belowHeroCy: Int = this.hero.cy + 1;
                            flag5 = heroCx4 >= 0
                                && heroCx4 < levelMap.wid
                                && belowHeroCy >= 0
                                && belowHeroCy < levelMap.hei
                                && levelMap.collisions[heroCx4 + belowHeroCy * levelMap.wid] & 8 != 0
                                && (!levelMap.hasColl(heroCx4, belowHeroCy + 1) || heroCx4 >= 0 && heroCx4 < levelMap.wid && belowHeroCy - 1 >= 0 && belowHeroCy - 1 < levelMap.hei && levelMap.collisions[heroCx4 + (belowHeroCy - 1) * levelMap.wid] & 512 != 0);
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
                            var frames: Float = this.hero.cd.getF("diveAttackOrJumpDownHeld");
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
                    this.hero.cd.setF("diveAttackOrJumpDownDoubleTap", Const.value0("DiveAttackDoubleTapTime") * this.hero.cd.baseFps, false);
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
            var flag2: Bool = this.hero.isOnGround();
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
        var user: User = hero.getUser();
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
