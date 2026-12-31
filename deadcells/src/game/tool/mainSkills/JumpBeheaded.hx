// This file has been completely decompiled.
package tool.mainSkills;

import level.LevelMap;
import libs.heaps.GamePad;

class JumpBeheaded extends tool.mainSkills.Jump {
    @:s public var jumpExtra: Int = 0;

    public function new(hero: en.Hero, game: pr.Game, skillInfos: Rows.HeroSkillsRow) {
        super(hero, game, skillInfos);
    }

    public override function passiveFixedUpdate(): Void {
        var isDown: Bool;
        var jumpKeyDown: Bool;
        var flag: Bool;
        super.passiveFixedUpdate();
        if (!this.hero.controlsLocked()) {
            var heroController: tool.Controller.ControllerAccess = this.hero.controller;
            var rtInputAction: Int = 0;
            if (!heroController.manualLock && !heroController.parent.isLocked && (heroController.parent.exclusiveId == null || heroController.parent.exclusiveId == heroController.id) && !(Sys.time() < heroController.parent.suspendTimer)) {
                var parent: tool.Controller = heroController.parent;
                if (!parent.padIsDown(parent.get_bindings().padA[rtInputAction]) && !parent.padIsDown(parent.get_bindings().padB[rtInputAction]) && !parent.padIsDown(parent.get_bindings().padC[rtInputAction])) {
                    var primary: Int = parent.get_bindings().primary[rtInputAction];
                    var isDown2: Bool = (parent.mode & tool.Controller.ENABLE_KEY == 0 || primary < 0 ? false : hxd.Key.isDown(primary));
                    if (!isDown2) {
                        var secondary: Int = parent.get_bindings().secondary[rtInputAction];
                        if (parent.mode & tool.Controller.ENABLE_KEY == 0 || secondary < 0) {
                            isDown = false;
                        } else {
                            isDown = hxd.Key.isDown(secondary);
                        }
                    } else {
                        isDown = true;
                    }
                    if (!isDown) {
                        var third: Int = parent.get_bindings().third[rtInputAction];
                        jumpKeyDown = (parent.mode & tool.Controller.ENABLE_KEY == 0 || third < 0 ? false : hxd.Key.isDown(third));
                    } else {
                        jumpKeyDown = true;
                    }
                } else {
                    jumpKeyDown = true;
                }
            } else {
                jumpKeyDown = false;
            }
        } else {
            jumpKeyDown = false;
        }
        if (jumpKeyDown && this.jumpExtra > 0) {
            this.jumpExtra--;
            var hero2: en.Hero = this.hero;
            hero2.dy -= cast(this.skillInfos.props.buff, Float);
        }
        if (this.jumpExtra > 0) {
            var hero3: en.Hero = this.hero;
            if (hero3._level != null && (hero3._level == null ? null : hero3._level.map) != null) {
                var levelMap: LevelMap = (hero3._level == null ? null : hero3._level.map);
                var cx2: Int = hero3.cx;
                var n: Int = hero3.cy + 1;
                if (!(levelMap.hasColl(cx2, n) && hero3.yr >= (hero3._level == null ? null : hero3._level.map).getGroundYr(hero3.cx, hero3.cy, hero3.xr, hero3.yr) && hero3.dy == 0.0)) {
                    if (!hero3.ignoreSlopes && Math.abs(hero3.dy) < 0.1) {
                        var levelMap2: LevelMap = (hero3._level == null ? null : hero3._level.map);
                        var cx: Int = hero3.cx;
                        var cy: Int = hero3.cy;
                        flag = cx >= 0 && cx < levelMap2.wid && cy >= 0 && cy < levelMap2.hei && levelMap2.collisions[cx + cy * levelMap2.wid] & 512 != 0;
                    } else {
                        flag = false;
                    }
                } else {
                    flag = true;
                }
            } else {
                flag = false;
            }
        } else {
            flag = false;
        }
        if (flag) {
            this.jumpExtra = 0;
        }
    }

    public override function normalJump(): Void {
        super.normalJump();
        var wasClimbingLadder: Bool = this.hero.collisionMode == CollisionMode.Ladder;
        var wasClimbingWall: Bool = this.hero.collisionMode == CollisionMode.WallGrab;
        var hero2: en.Hero = this.hero;
        if (hero2.collisionMode == CollisionMode.Ladder || hero2.collisionMode == CollisionMode.WallGrab) {
            this.hero.stopClimbing();
        }
        this.jumpExtra = cast(this.skillInfos.props.count, Int);
        var heroBdy: Float = this.hero.bdy;
        if (heroBdy < 0.0) {
            this.hero.bdy = 0.0;
        }
        this.hero.dy = -cast(this.skillInfos.props.power, Float);
        if (this.hero.affects[61].length > 0) {
            var dy: Float = (this : JumpBeheaded).hero.dy - cast((cast Data.item.byId.get("Wings") : Rows.ItemRow2).props.bonus, Float);
            (this : JumpBeheaded).hero.dy = dy;
        }
        if (this.hero.affects[62].length > 0) {
            var dy3: Float = (this : JumpBeheaded).hero.dy - cast((cast Data.item.byId.get("CollectorSpin") : Rows.ItemRow2).props.speed2, Float);
            (this : JumpBeheaded).hero.dy = dy3;
        }
        for (e in (cast pr.Level.inlineL41(this.hero._level.entitiesByClass, 63654) : Array<en.inter.Elevator>)) {
            if (e.dy < 0.0 && e.isSnapping(this.hero)) {
                var hero3: en.Hero = this.hero;
                var dy2: Float = hero3.dy;
                var eDy: Float = e.dy;
                hero3.dy = dy2 + eDy;
            }
        }
        var consoleCmdId: String = this.hero.getSkinInfo().consoleCmdId;
        if (consoleCmdId == "sklaus") {
            this.hero._level.lAudio.playEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/hero/xmas_jump.wav", hxd.res.Sound); }) : hxd.res.Sound), 0.5, null, null);
        } else {
            this.hero._level.lAudio.playEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/hero/jump.wav", hxd.res.Sound); }) : hxd.res.Sound), 0.5, null, null);
        }
        if (wasClimbingLadder) {
            var heroController: tool.Controller.ControllerAccess = this.hero.controller;
            var n: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
            heroController.getMovementSticks(true);
            var rpButton5: Int = 12;
            var rpButton6: Int = 10;
            var leftDeadZone4: Null<Float> = heroController.leftDeadZone;
            var value: Float;
            if (heroController.isInputLocked()) {
                value = 0.0;
            } else {
                if (heroController.parent.isHeld(rpButton5)) {
                    value = -1.0 * n;
                } else if (heroController.parent.isHeld(rpButton6)) {
                    value = 1.0 * n;
                } else {
                    value = 0.0;
                }
            }
            if (value > 0.0) {
                this.hero.cd._setF(736100352, 0.25 * this.hero.cd.baseFps, false);
            }
            var heroController2: tool.Controller.ControllerAccess = this.hero.controller;
            var n2: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
            heroController2.getMovementSticks(true);
            var rpButton7: Int = 12;
            var rpButton8: Int = 10;
            var leftDeadZone5: Null<Float> = heroController2.leftDeadZone;
            var value2: Float;
            if (heroController2.isInputLocked()) {
                value2 = 0.0;
            } else {
                if (heroController2.parent.isHeld(rpButton7)) {
                    value2 = -1.0 * n2;
                } else if (heroController2.parent.isHeld(rpButton8)) {
                    value2 = 1.0 * n2;
                } else {
                    value2 = 0.0;
                }
            }
            if (value2 < 0.0) {
                this.hero.dy = 0.5;
                this.hero.cd._setF(736100352, 0.35 * this.hero.cd.baseFps, false);
            }
            var heroController3: tool.Controller.ControllerAccess = this.hero.controller;
            var n3: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
            var movementSticks: Array<Int> = heroController3.getMovementSticks(null);
            var rpButton = 11;
            var rpButton2 = 13;
            var leftDeadZone2: Null<Float> = heroController3.leftDeadZone;
            var value3: Float;
            if (heroController3.isInputLocked()) {
                value3 = 0.0;
            } else if (heroController3.parent.isHeld(rpButton)) {
                value3 = -1.0 * n3;
            } else if (heroController3.parent.isHeld(rpButton2)) {
                value3 = 1.0 * n3;
            } else if (heroController3.parent.gc == null) {
                value3 = 0.0;
            } else {
                var rpSum: Float = 0.0;
                for (rpStick in movementSticks) {
                    rpSum += heroController3.parent.gc.stickValue(rpStick, leftDeadZone2);
                }
                value3 = rpSum * n3;
            }
            if (value3 < 0.0) {
                var hero4: en.Hero = this.hero;
                hero4.dx -= 0.3;
                this.hero.cd._setF(736100352, 0.4 * this.hero.cd.baseFps, false);
            }
            var heroController4: tool.Controller.ControllerAccess = this.hero.controller;
            var n4: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
            var movementSticks2: Array<Int> = heroController4.getMovementSticks(null);
            var rpButton3 = 11;
            var rpButton4 = 13;
            var leftDeadZone3: Null<Float> = heroController4.leftDeadZone;
            var value4: Float;
            if (heroController4.isInputLocked()) {
                value4 = 0.0;
            } else if (heroController4.parent.isHeld(rpButton3)) {
                value4 = -1.0 * n4;
            } else if (heroController4.parent.isHeld(rpButton4)) {
                value4 = 1.0 * n4;
            } else if (heroController4.parent.gc == null) {
                value4 = 0.0;
            } else {
                var rpSum2: Float = 0.0;
                for (rpStick2 in movementSticks2) {
                    rpSum2 += heroController4.parent.gc.stickValue(rpStick2, leftDeadZone3);
                }
                value4 = rpSum2 * n4;
            }
            if (value4 > 0.0) {
                var hero5: en.Hero = this.hero;
                hero5.dx += 0.3;
                this.hero.cd._setF(736100352, 0.4 * this.hero.cd.baseFps, false);
            }
        }
        if (wasClimbingWall) {
            var heroCd5: tool.Cooldown = this.hero.cd;
            var get6: tool.Cooldown.ToolCdInst = heroCd5.fastCheck.get(1256194048 | (-this.hero.dir & 2097151));
            if (get6 != null) {
                heroCd5.cdList.remove(get6);
                get6.frames = 0.0;
                heroCd5.fastCheck.remove(get6.k);
            }
            var heroCd6: tool.Cooldown = this.hero.cd;
            var n5: Int = 1256194048 | (this.hero.dir & 2097151);
            heroCd6._setF(n5, 0.7 * this.hero.cd.baseFps, false);
            this.hero.bump(-this.hero.dir * 0.6, -0.2 * this.hero.cd._getRatio(1258291200), null);
            var hero6: en.Hero = (this : JumpBeheaded).hero;
            var dir: Int = ((this : JumpBeheaded).hero.dir * -1 >= 0 ? 1 : -1);
            if (hero6.onDirChange != null && hero6.dir != dir) {
                hero6.onDirChange(dir);
            }
            @:bypassAccessor hero6.dir = dir;
            this.hero.cd._setF(1260388352, 0.3 * this.hero.cd.baseFps, false);
        }
    }
}
