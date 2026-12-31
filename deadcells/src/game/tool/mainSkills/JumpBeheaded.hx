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
        var var19: Bool;
        var jumpKeyDown: Bool;
        var var167: Bool;
        super.passiveFixedUpdate();
        if (!this.hero.controlsLocked()) {
            var heroController: tool.Controller.ControllerAccess = this.hero.controller;
            var rtInputAction358: Int = 0;
            if (!heroController.manualLock && !heroController.parent.isLocked && (heroController.parent.exclusiveId == null || heroController.parent.exclusiveId == heroController.id) && !(Sys.time() < heroController.parent.suspendTimer)) {
                var parent2: tool.Controller = heroController.parent;
                if (!parent2.padIsDown(parent2.get_bindings().padA[rtInputAction358]) && !parent2.padIsDown(parent2.get_bindings().padB[rtInputAction358]) && !parent2.padIsDown(parent2.get_bindings().padC[rtInputAction358])) {
                    var var64: Int = parent2.get_bindings().primary[rtInputAction358];
                    var var72: Bool = (parent2.mode & tool.Controller.ENABLE_KEY == 0 || var64 < 0 ? false : hxd.Key.isDown(var64));
                    if (!var72) {
                        var var76: Int = parent2.get_bindings().secondary[rtInputAction358];
                        if (parent2.mode & tool.Controller.ENABLE_KEY == 0 || var76 < 0) {
                            var19 = false;
                        } else {
                            var19 = hxd.Key.isDown(var76);
                        }
                    } else {
                        var19 = true;
                    }
                    if (!var19) {
                        var var88: Int = parent2.get_bindings().third[rtInputAction358];
                        jumpKeyDown = (parent2.mode & tool.Controller.ENABLE_KEY == 0 || var88 < 0 ? false : hxd.Key.isDown(var88));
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
                var var115: LevelMap = (hero3._level == null ? null : hero3._level.map);
                var cx2: Int = hero3.cx;
                var var120: Int = hero3.cy + 1;
                if (!(var115.hasColl(cx2, var120) && hero3.yr >= (hero3._level == null ? null : hero3._level.map).getGroundYr(hero3.cx, hero3.cy, hero3.xr, hero3.yr) && hero3.dy == 0.0)) {
                    if (!hero3.ignoreSlopes && Math.abs(hero3.dy) < 0.1) {
                        var var149: LevelMap = (hero3._level == null ? null : hero3._level.map);
                        var var151: Int = hero3.cx;
                        var var152: Int = hero3.cy;
                        var167 = var151 >= 0 && var151 < var149.wid && var152 >= 0 && var152 < var149.hei && var149.collisions[var151 + var152 * var149.wid] & 512 != 0;
                    } else {
                        var167 = false;
                    }
                } else {
                    var167 = true;
                }
            } else {
                var167 = false;
            }
        } else {
            var167 = false;
        }
        if (var167) {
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
            var var125: Float = (this : JumpBeheaded).hero.dy - cast((cast Data.item.byId.get("Wings") : Rows.ItemRow2).props.bonus, Float);
            (this : JumpBeheaded).hero.dy = var125;
        }
        if (this.hero.affects[62].length > 0) {
            var var147: Float = (this : JumpBeheaded).hero.dy - cast((cast Data.item.byId.get("CollectorSpin") : Rows.ItemRow2).props.speed2, Float);
            (this : JumpBeheaded).hero.dy = var147;
        }
        for (e in (cast pr.Level.inlineL41(this.hero._level.entitiesByClass, 63654) : Array<en.inter.Elevator>)) {
            if (e.dy < 0.0 && e.isSnapping(this.hero)) {
                var hero3: en.Hero = this.hero;
                var dy2: Float = hero3.dy;
                var eDy: Float = e.dy;
                hero3.dy = dy2 + eDy;
            }
        }
        var consoleCmdId2: String = this.hero.getSkinInfo().consoleCmdId;
        if (consoleCmdId2 == "sklaus") {
            this.hero._level.lAudio.playEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/hero/xmas_jump.wav", hxd.res.Sound); }) : hxd.res.Sound), 0.5, null, null);
        } else {
            this.hero._level.lAudio.playEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/hero/jump.wav", hxd.res.Sound); }) : hxd.res.Sound), 0.5, null, null);
        }
        if (wasClimbingLadder) {
            var heroController: tool.Controller.ControllerAccess = this.hero.controller;
            var var187: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
            heroController.getMovementSticks(true);
            var rpButton5: Int = 12;
            var rpButton6: Int = 10;
            var leftDeadZone4: Null<Float> = heroController.leftDeadZone;
            var var202: Float;
            if (heroController.isInputLocked()) {
                var202 = 0.0;
            } else {
                if (heroController.parent.isHeld(rpButton5)) {
                    var202 = -1.0 * var187;
                } else if (heroController.parent.isHeld(rpButton6)) {
                    var202 = 1.0 * var187;
                } else {
                    var202 = 0.0;
                }
            }
            if (var202 > 0.0) {
                this.hero.cd._setF(736100352, 0.25 * this.hero.cd.baseFps, false);
            }
            var heroController2: tool.Controller.ControllerAccess = this.hero.controller;
            var var358: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
            heroController2.getMovementSticks(true);
            var rpButton7: Int = 12;
            var rpButton8: Int = 10;
            var leftDeadZone5: Null<Float> = heroController2.leftDeadZone;
            var var376: Float;
            if (heroController2.isInputLocked()) {
                var376 = 0.0;
            } else {
                if (heroController2.parent.isHeld(rpButton7)) {
                    var376 = -1.0 * var358;
                } else if (heroController2.parent.isHeld(rpButton8)) {
                    var376 = 1.0 * var358;
                } else {
                    var376 = 0.0;
                }
            }
            if (var376 < 0.0) {
                this.hero.dy = 0.5;
                this.hero.cd._setF(736100352, 0.35 * this.hero.cd.baseFps, false);
            }
            var heroController3: tool.Controller.ControllerAccess = this.hero.controller;
            var var549: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
            var movementSticks: Array<Int> = heroController3.getMovementSticks(null);
            var rpButton = 11;
            var rpButton2 = 13;
            var leftDeadZone2: Null<Float> = heroController3.leftDeadZone;
            var var566: Float;
            if (heroController3.isInputLocked()) {
                var566 = 0.0;
            } else if (heroController3.parent.isHeld(rpButton)) {
                var566 = -1.0 * var549;
            } else if (heroController3.parent.isHeld(rpButton2)) {
                var566 = 1.0 * var549;
            } else if (heroController3.parent.gc == null) {
                var566 = 0.0;
            } else {
                var rpSum: Float = 0.0;
                for (rpStick in movementSticks) {
                    rpSum += heroController3.parent.gc.stickValue(rpStick, leftDeadZone2);
                }
                var566 = rpSum * var549;
            }
            if (var566 < 0.0) {
                var hero4: en.Hero = this.hero;
                hero4.dx -= 0.3;
                this.hero.cd._setF(736100352, 0.4 * this.hero.cd.baseFps, false);
            }
            var heroController4: tool.Controller.ControllerAccess = this.hero.controller;
            var var779: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
            var movementSticks2: Array<Int> = heroController4.getMovementSticks(null);
            var rpButton3 = 11;
            var rpButton4 = 13;
            var leftDeadZone3: Null<Float> = heroController4.leftDeadZone;
            var var796: Float;
            if (heroController4.isInputLocked()) {
                var796 = 0.0;
            } else if (heroController4.parent.isHeld(rpButton3)) {
                var796 = -1.0 * var779;
            } else if (heroController4.parent.isHeld(rpButton4)) {
                var796 = 1.0 * var779;
            } else if (heroController4.parent.gc == null) {
                var796 = 0.0;
            } else {
                var rpSum2: Float = 0.0;
                for (rpStick2 in movementSticks2) {
                    rpSum2 += heroController4.parent.gc.stickValue(rpStick2, leftDeadZone3);
                }
                var796 = rpSum2 * var779;
            }
            if (var796 > 0.0) {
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
            var var1040: Int = 1256194048 | (this.hero.dir & 2097151);
            heroCd6._setF(var1040, 0.7 * this.hero.cd.baseFps, false);
            this.hero.bump(-this.hero.dir * 0.6, -0.2 * this.hero.cd._getRatio(1258291200), null);
            var hero6: en.Hero = (this : JumpBeheaded).hero;
            var var1086: Int = ((this : JumpBeheaded).hero.dir * -1 >= 0 ? 1 : -1);
            if (hero6.onDirChange != null && hero6.dir != var1086) {
                hero6.onDirChange(var1086);
            }
            @:bypassAccessor hero6.dir = var1086;
            this.hero.cd._setF(1260388352, 0.3 * this.hero.cd.baseFps, false);
        }
    }
}
