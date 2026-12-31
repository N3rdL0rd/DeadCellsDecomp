// This file has been completely decompiled.
package tool.mainSkills;

import level.GameplayMod;
import level.LevelMap;

class AirJump extends tool.Cooldown.HeroMainSkill {
    public var blackboard: tool.mainSkills.blackboards.JumpBlackBoard;
    public var holdDoubleJumpLock: Float;

    public function new(hero: en.Hero, game: pr.Game, skillInfos: Rows.HeroSkillsRow) {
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
        super.passivePreUpdate();
        var hero: en.Hero = this.hero;
        var flag: Bool;
        if (hero._level != null) {
            var levelMap: LevelMap = (hero._level == null ? null : hero._level.map);
            if (levelMap != null) {
                var levelMap2: LevelMap = (hero._level == null ? null : hero._level.map);
                var cx2: Int;
                cx2 = hero.cx;
                var belowHeroCy: Int;
                belowHeroCy = hero.cy + 1;
                var levelMap3: LevelMap;
                var cx: Int;
                var cy: Int;
                if ((cx2 >= 0 && cx2 < levelMap2.wid && belowHeroCy >= 0 && belowHeroCy < levelMap2.hei ? levelMap2.collisions[cx2 + belowHeroCy * levelMap2.wid] & 1 != 0 : true) && hero.yr >= (hero._level == null ? null : hero._level.map).getGroundYr(hero.cx, hero.cy, hero.xr, hero.yr) && hero.dy == 0.0) {
                    flag = true;
                } else {
                    if (!hero.ignoreSlopes && Math.abs(hero.dy) < 0.1) {
                        if (hero._level == null) {
                            levelMap3 = null;
                        } else {
                            levelMap3 = hero._level.map;
                        }
                        cx = hero.cx;
                        cy = hero.cy;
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
        if (flag) {
            this.set_airJumps(0);
        }
    }

    public override function canUse(): Bool {
        var airJumps: Int;
        var blackboard: tool.mainSkills.blackboards.JumpBlackBoard;
        var flag: Bool;
        var flag2: Bool;
        var flag3: Bool;
        var flag4: Bool;
        if (super.canUse() && !this.hero.moveBlocked() && (Main.ME.options.holdToJump ? !this.blackboard.isHoldJumpLock && this.hero.collisionMode != CollisionMode.Ladder : !this.hero.cd.has("jumpLock"))) {
            airJumps = this.get_airJumps();
            blackboard = this.blackboard;
            flag = airJumps < (blackboard.get_game().hasGameplayMod(GameplayMod.SuperJumps) ? 4 : (blackboard.get_game().hero.inventory.hasEquipedAffix("QuadrupleJump") ? 3 : (blackboard.get_game().hero.inventory.hasEquipedAffix("TripleJump") ? 2 : 1)));
        } else {
            flag = false;
        }
        if (flag && (!this.hero.controlsLocked() || this.hero.weaponsManager.tryToCancelCharge(false))) {
            var hero2: en.Hero = this.hero;
            if (hero2._level != null && (hero2._level == null ? null : hero2._level.map) != null) {
                var groundMap: LevelMap = (hero2._level == null ? null : hero2._level.map);
                var groundX: Int = hero2.cx;
                var groundY: Int = hero2.cy + 1;
                if (!(groundMap.hasColl(groundX, groundY) && hero2.yr >= (hero2._level == null ? null : hero2._level.map).getGroundYr(hero2.cx, hero2.cy, hero2.xr, hero2.yr) && hero2.dy == 0.0)) {
                    if (!hero2.ignoreSlopes && Math.abs(hero2.dy) < 0.1) {
                        var slopeMap: LevelMap = (hero2._level == null ? null : hero2._level.map);
                        var slopeX: Int = hero2.cx;
                        var slopeY: Int = hero2.cy;
                        flag2 = slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0;
                    } else {
                        flag2 = false;
                    }
                } else {
                    flag2 = true;
                }
            } else {
                flag2 = false;
            }
            flag3 = !flag2;
        } else {
            flag3 = false;
        }
        if (flag3) {
            var hero3: en.Hero = this.hero;
            flag4 = !(hero3.collisionMode == CollisionMode.Ladder || hero3.collisionMode == CollisionMode.WallGrab);
        } else {
            flag4 = false;
        }
        if (flag4 && !this.hero.isFallingTooFast()) {
            return this.hero.affects[45].length <= 0;
        }
        return false;
    }

    public override function isUsingInputs(): Bool {
        if (!super.isEnabled()) {
            return false;
        }
        var heroController: tool.Controller.ControllerAccess = this.hero.controller;
        if (heroController.isPressed(0)) {
            return true;
        }
        if (Main.ME.options.holdToJump) {
            var heroController2: tool.Controller.ControllerAccess = this.hero.controller;
            return heroController2.isDown(0);
        }
        return false;
    }

    public override function onStart(): Void {
        super.onStart();
        this.hero.heroSignals.jumpSignal.dispatch(true);
        var hero: en.Hero = this.hero;
        var user: User;
        if (hero._level == null) {
            user = null;
        } else {
            user = hero._level.game.user;
        }
        if (user.tutorial.complete("doubleJump") && hero.tutoTip != null) {
            hero.tutoTip.hide();
        }
        var aj: tool.mainSkills.AirJump = this;
        aj.set_airJumps(aj.get_airJumps() + 1);
        if (Main.ME.options.holdToJump && this.get_airJumps() != 0) {
            this.blackboard.isHoldJumpLock = true;
            var cd2: tool.Cooldown = this.cd;
            cd2.setF("holdJumpLock", this.holdDoubleJumpLock * this.cd.baseFps, false);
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
}
