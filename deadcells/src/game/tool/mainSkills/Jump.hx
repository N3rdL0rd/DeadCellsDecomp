// This file has been completely decompiled.
package tool.mainSkills;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.data.GetText;

class Jump extends tool.Cooldown.HeroMainSkill {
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
        if (!this.hero._level.game.hasCinematic() && !this.hero.controlsLocked() && Main.ME.options.controlTuto && !this.hero._level.game.isScoring() && this.hero._level.map.infos.id == "PrisonStart" && this.hero._level.game.user.tutorial.tryToStart("jump")) {
            this.hero.createTutoControlTip(0, Lang.t.get("Sauter",null));
        }
    }

    public override function canUse(): Bool {
        var flag:Bool;
        if (super.canUse() && !this.hero.moveBlocked() && !this.hero.cd.has("jumpLock") && (!this.hero.controlsLocked() || this.hero.weaponsManager.tryToCancelCharge(false))) {
            var hero2:en.Hero = this.hero;
            if (hero2._level != null) {
                var levelMap:LevelMap = (hero2._level == null ? null : hero2._level.map);
                if (levelMap != null) {
                    var levelMap2:LevelMap = (hero2._level == null ? null : hero2._level.map);
                    var cx2:Int;
                    cx2 = hero2.cx;
                    var belowHeroCy:Int;
                    belowHeroCy = hero2.cy + 1;
                    var levelMap3:LevelMap;
                    var cx:Int;
                    var cy:Int;
                    if (levelMap2.hasColl(cx2, belowHeroCy) && hero2.yr >= (hero2._level == null ? null : hero2._level.map).getGroundYr(hero2.cx, hero2.cy, hero2.xr, hero2.yr) && hero2.dy == 0.0) {
                        flag = true;
                    } else if (!hero2.ignoreSlopes && Math.abs(hero2.dy) < 0.1) {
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
                } else {
                    flag = false;
                }
            } else {
                flag = false;
            }
        } else {
            return false;
        }
        if (!flag && !this.hero.cd.has("wasOnGround")) {
            var hero3:en.Hero = this.hero;
            return hero3.collisionMode == CollisionMode.Ladder || hero3.collisionMode == CollisionMode.WallGrab;
        }
        return true;
    }

    public override function isUsingInputs(): Bool {
        var isPressed: Bool;
        var isPressed2: Bool;
        var isDown: Bool;
        var isDown2: Bool;
        if (!super.isEnabled()) {
            return false;
        }
        var heroController: tool.Controller.ControllerAccess = this.hero.controller;
        var __clAction1: Int = 0;
        if (!heroController.manualLock && !heroController.parent.isLocked && (heroController.parent.exclusiveId == null || heroController.parent.exclusiveId == heroController.id) && !(Sys.time() < heroController.parent.suspendTimer)) {
            var parent2: tool.Controller = heroController.parent;
            if (!parent2.padIsPressed(parent2.get_bindings().padA[__clAction1]) && !parent2.padIsPressed(parent2.get_bindings().padB[__clAction1]) && !parent2.padIsPressed(parent2.get_bindings().padC[__clAction1])) {
                var primary: Int = parent2.get_bindings().primary[__clAction1];
                var isPressed3: Bool = (parent2.mode & tool.Controller.ENABLE_KEY == 0 || primary < 0 ? false : hxd.Key.isPressed(primary));
                if (!isPressed3) {
                    var secondary: Int = parent2.get_bindings().secondary[__clAction1];
                    if (parent2.mode & tool.Controller.ENABLE_KEY == 0 || secondary < 0) {
                        isPressed = false;
                    } else {
                        isPressed = hxd.Key.isPressed(secondary);
                    }
                } else {
                    isPressed = true;
                }
                if (!isPressed) {
                    var third: Int = parent2.get_bindings().third[__clAction1];
                    isPressed2 = (parent2.mode & tool.Controller.ENABLE_KEY == 0 || third < 0 ? false : hxd.Key.isPressed(third));
                } else {
                    isPressed2 = true;
                }
            } else {
                isPressed2 = true;
            }
        } else {
            isPressed2 = false;
        }
        if (!isPressed2) {
            var heroController2: tool.Controller.ControllerAccess = this.hero.controller;
            var __clAction2: Int = 0;
            if (!heroController2.manualLock && !heroController2.parent.isLocked && (heroController2.parent.exclusiveId == null || heroController2.parent.exclusiveId == heroController2.id) && !(Sys.time() < heroController2.parent.suspendTimer)) {
                var parent3: tool.Controller = heroController2.parent;
                if (!parent3.padIsDown(parent3.get_bindings().padA[__clAction2]) && !parent3.padIsDown(parent3.get_bindings().padB[__clAction2]) && !parent3.padIsDown(parent3.get_bindings().padC[__clAction2])) {
                    var primary2: Int = parent3.get_bindings().primary[__clAction2];
                    var isDown3: Bool = (parent3.mode & tool.Controller.ENABLE_KEY == 0 || primary2 < 0 ? false : hxd.Key.isDown(primary2));
                    if (!isDown3) {
                        var secondary2: Int = parent3.get_bindings().secondary[__clAction2];
                        if (parent3.mode & tool.Controller.ENABLE_KEY == 0 || secondary2 < 0) {
                            isDown = false;
                        } else {
                            isDown = hxd.Key.isDown(secondary2);
                        }
                    } else {
                        isDown = true;
                    }
                    if (!isDown) {
                        var third2: Int = parent3.get_bindings().third[__clAction2];
                        isDown2 = (parent3.mode & tool.Controller.ENABLE_KEY == 0 || third2 < 0 ? false : hxd.Key.isDown(third2));
                    } else {
                        isDown2 = true;
                    }
                } else {
                    isDown2 = true;
                }
            } else {
                isDown2 = false;
            }
        } else {
            return true;
        }
        return isDown2 && Main.ME.options.holdToJump && !this.blackboard.isHoldJumpLock && this.hero.collisionMode != CollisionMode.Ladder;
    }

    public override function onStart(): Void {
        var flag: Bool;
        var n: Int;
        var heroCd: tool.Cooldown;
        super.onStart();
        var levelMap: LevelMap = this.hero._level.map;
        var cellIdx: Int = this.hero.cx + (this.hero.cy - 3) * levelMap.wid;
        if (cellIdx >= levelMap.fastSpots.length) {
            flag = false;
        } else {
            var fastSpot: SpotFlags = levelMap.fastSpots[cellIdx];
            var spotK: Int = 1;
            if (fastSpot != null && (spotK > 31 ? fastSpot.high : fastSpot.low) & 1 << spotK != 0) { flag = true; } else { flag = false; }
        }
        if (flag) {
            this.hero.exitLadderTop(this.hero.cy - 3);
        } else {
            if (this.hero.affects[14].length <= 0) {
                heroCd = this.hero.cd;
                heroCd.unset("wasOnGround");
                this.normalJump();
            } else {
                super.cancel();
            }
        }
    }

    public function normalJump(): Void {
        this.hero.heroSignals.jumpSignal.dispatch(false);
        var hero: en.Hero = this.hero;
        var user: User = (hero._level == null ? null : hero._level.game.user);
        if (user.tutorial.complete("jump") && hero.tutoTip != null) {
            hero.tutoTip.hide();
        }
        if (Main.ME.options.holdToJump) {
            this.blackboard.isHoldJumpLock = true;
            var cd2: tool.Cooldown = this.cd;
            cd2.setF("holdJumpLock", this.holdNormalJumpLock * this.cd.baseFps, false);
        }
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        super.onCooldownEnd(k, subIndex);
        if (k == "holdJumpLock") {
            this.blackboard.isHoldJumpLock = false;
        }
    }
}
