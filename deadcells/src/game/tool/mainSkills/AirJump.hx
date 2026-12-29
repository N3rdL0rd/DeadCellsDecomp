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
        super.passivePreUpdate();
        var hero2: en.Hero = this.hero;
        var var20: Bool;
        if (hero2._level != null) {
            var var4: LevelMap = (hero2._level == null ? null : hero2._level.map);
            if (var4 != null) {
                var var26: LevelMap = (hero2._level == null ? null : hero2._level.map);
                var cx2: Int;
                cx2 = hero2.cx;
                var var28: Int;
                var28 = hero2.cy + 1;
                var var51: LevelMap;
                var var53: Int;
                var var54: Int;
                if ((cx2 >= 0 && cx2 < var26.wid && var28 >= 0 && var28 < var26.hei ? var26.collisions[cx2 + var28 * var26.wid] & 1 != 0 : true) && hero2.yr >= (hero2._level == null ? null : hero2._level.map).getGroundYr(hero2.cx, hero2.cy, hero2.xr, hero2.yr) && hero2.dy == 0.0) {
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
        var airJumps: Int;
        var blackboard2: tool.mainSkills.blackboards.JumpBlackBoard;
        var var58: Bool;
        var var34: Bool;
        var var114: Bool;
        var var122: Bool;
        if (super.canUse() && !this.hero.moveBlocked() && (Main.ME.options.holdToJump ? !this.blackboard.isHoldJumpLock && this.hero.collisionMode != CollisionMode.Ladder : !this.hero.cd.fastCheck.exists(538968064))) {
            airJumps = this.get_airJumps();
            blackboard2 = this.blackboard;
            var58 = airJumps < (blackboard2.get_game().hasGameplayMod(GameplayMod.SuperJumps) ? 4 : (blackboard2.get_game().hero.inventory.hasEquipedAffix("QuadrupleJump") ? 3 : (blackboard2.get_game().hero.inventory.hasEquipedAffix("TripleJump") ? 2 : 1)));
        } else {
            var58 = false;
        }
        if (var58 && (!this.hero.controlsLocked() || this.hero.weaponsManager.tryToCancelCharge(false))) {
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
                        var34 = slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0;
                    } else {
                        var34 = false;
                    }
                } else {
                    var34 = true;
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
        var hero2: en.Hero = this.hero;
        var var8: User;
        if (hero2._level == null) {
            var8 = null;
        } else {
            var8 = hero2._level.game.user;
        }
        if (var8.tutorial.complete("doubleJump") && hero2.tutoTip != null) {
            hero2.tutoTip.hide();
        }
        var aj: tool.mainSkills.AirJump = this;
        aj.set_airJumps(aj.get_airJumps() + 1);
        if (Main.ME.options.holdToJump && this.get_airJumps() != 0) {
            this.blackboard.isHoldJumpLock = true;
            var cd2: tool.Cooldown = this.cd;
            cd2._setF(1174405120, this.holdDoubleJumpLock * this.cd.baseFps, false);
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
