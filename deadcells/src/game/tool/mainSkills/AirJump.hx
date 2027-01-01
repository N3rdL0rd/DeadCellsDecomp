// This file has been completely decompiled.
package tool.mainSkills;

import tool.GameAction;
import level.GameplayMod;
import level.LevelMap;

class AirJump extends tool.HeroMainSkill {
    public var blackboard: tool.mainSkills.blackboards.JumpBlackBoard;
    public var holdDoubleJumpLock: Float;

    public function new(hero: en.Hero, game: pr.Game, skillInfos: Data.Hero_skills) {
        super(hero, game, skillInfos);
    }

    public var airJumps(get, set): Int;
    public function get_airJumps(): Int {
        return this.blackboard.airJumps;
    }

    public function set_airJumps(v: Int): Int {
        this.blackboard.airJumps = v;
        return v;
    }

    public override function init(): Void {
        super.init();
        this.holdDoubleJumpLock = Const.value0("HeroHoldDoubleJumpLock");
        this.blackboard = (cast this.hero.mainSkillsManager.getBlackBoard(tool.mainSkills.blackboards.JumpBlackBoard) : tool.mainSkills.blackboards.JumpBlackBoard);
        this.hero.heroSignals.startClimbingSignal.add(this.onStartClimbing, null, null, null);
    }

    public override function destroy(): Void {
        super.destroy();
        this.hero.heroSignals.startClimbingSignal.remove(this.onStartClimbing);
    }

    public override function passivePreUpdate(): Void {
        super.passivePreUpdate();
        if (this.hero.isOnGround()) {
            this.airJumps = 0;
        }
    }

    public override function canUse(): Bool {
        var airJumps: Int;
        var blackboard: tool.mainSkills.blackboards.JumpBlackBoard;
        var flag: Bool;
        if (super.canUse() && !this.hero.moveBlocked() && (Main.ME.options.holdToJump ? !this.blackboard.isHoldJumpLock && this.hero.collisionMode != CollisionMode.Ladder : !this.hero.cd.has("jumpLock"))) {
            airJumps = this.airJumps;
            blackboard = this.blackboard;
            flag = airJumps < (blackboard.game.hasGameplayMod(GameplayMod.SuperJumps) ? 4 : (blackboard.game.hero.inventory.hasEquipedAffix("QuadrupleJump") ? 3 : (blackboard.game.hero.inventory.hasEquipedAffix("TripleJump") ? 2 : 1)));
        } else {
            flag = false;
        }
        var flag3: Bool;
        if (flag && (!this.hero.controlsLocked() || this.hero.weaponsManager.tryToCancelCharge(false))) {
            var hero2: en.Hero = this.hero;
            var flag2: Bool;
            if (hero2._level != null && hero2.getLevelMap() != null) {
                var groundMap: LevelMap = hero2.getLevelMap();
                var groundX: Int = hero2.cx;
                var groundY: Int = hero2.cy + 1;
                if (!(groundMap.hasColl(groundX, groundY) && hero2.yr >= hero2.getLevelMap().getGroundYr(hero2.cx, hero2.cy, hero2.xr, hero2.yr) && hero2.dy == 0.0)) {
                    if (!hero2.ignoreSlopes && Math.abs(hero2.dy) < 0.1) {
                        var slopeMap: LevelMap = hero2.getLevelMap();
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
        var flag4: Bool;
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
        if (this.hero.controller.isPressed(GameAction.JUMP)) {
            return true;
        }
        if (Main.ME.options.holdToJump) {
            return this.hero.controller.isDown(GameAction.JUMP);
        }
        return false;
    }

    public override function onStart(): Void {
        super.onStart();
        this.hero.heroSignals.jumpSignal.dispatch(true);
        var hero: en.Hero = this.hero;
        var user: User = hero.getUser();
        if (user.tutorial.complete("doubleJump") && hero.tutoTip != null) {
            hero.tutoTip.hide();
        }
        var aj: tool.mainSkills.AirJump = this;
        aj.airJumps = aj.airJumps + 1;
        if (Main.ME.options.holdToJump && this.airJumps != 0) {
            this.blackboard.isHoldJumpLock = true;
            var cd2: tool.Cooldown = this.cd;
            cd2.setF("holdJumpLock", this.holdDoubleJumpLock * this.cd.baseFps, false);
        }
    }

    public function startDoubleJumpTutorial(): Void {
    }

    public function onStartClimbing(onLadder: Bool): Void {
        this.airJumps = 0;
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        super.onCooldownEnd(k, subIndex);
        if (k == "holdJumpLock") {
            this.blackboard.isHoldJumpLock = false;
        }
    }
}
