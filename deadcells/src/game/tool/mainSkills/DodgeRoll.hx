// This file has been completely decompiled.
package tool.mainSkills;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Platform;
import libs.data.GetText;
import libs.heaps.GamePad;
import libs.heaps.slib.AnimManager;

class DodgeRoll extends tool.mainSkills.Dodge {
    public var stopDodgeOnCliff: Bool = false;
    @:s public var dodgeCancelCpt: Float = 0.0;

    public function new(hero: en.Hero, game: pr.Game, skillInfos: Rows.HeroSkillsRow) {
        super(hero, game, skillInfos);
    }

    public override function init(): Void {
        super.init();
        this.hero.heroSignals.landSignal.add(this.onOwnerLand, null, null, null);
        this.hero.heroSignals.backpackWeaponHitSignal.add(this.onBackpackWeaponHit, null, null, null);
    }

    public override function destroy(): Void {
        super.destroy();
        this.hero.heroSignals.landSignal.remove(this.onOwnerLand);
        this.hero.heroSignals.backpackWeaponHitSignal.remove(this.onBackpackWeaponHit);
    }

    public override function activePreUpdate(): Void {
        var levelMap: LevelMap = this.hero._level.map;
        var heroCx: Int = this.hero.cx;
        var heroCy: Int = this.hero.cy;
        if (!(heroCx >= 0 && heroCx < levelMap.wid && heroCy >= 0 && heroCy < levelMap.hei && levelMap.collisions[heroCx + heroCy * levelMap.wid] & 64 != 0) && !this.cd.has("noDodgeCancel")) {
            var flag:Bool;
            if (this.hero.dir == 1) {
                var controller = this.hero.controller;
                var value = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                var movementSticks = controller.getMovementSticks(null);
                var back = 11;
                var forward = 13;
                var leftDeadZone = controller.leftDeadZone;
                var value2: Float;
                if (controller.isInputLocked()) {
                    value2 = 0.0;
                } else if (controller.parent.isHeld(back)) {
                    value2 = -1.0 * value;
                } else if (controller.parent.isHeld(forward)) {
                    value2 = 1.0 * value;
                } else if (controller.parent.gc == null) {
                    value2 = 0.0;
                } else {
                    var rpSum: Float = 0.0;
                    for (rpStick in movementSticks) {
                        rpSum += controller.parent.gc.stickValue(rpStick, leftDeadZone);
                    }
                    value2 = rpSum * value;
                }
                flag = value2 < 0.0;
            } else {
                flag = false;
            }
            var flag2:Bool;
            if (flag) {
                var self = this;
                var dodgeCancelCpt = self.dodgeCancelCpt + pr.Game.ME.tmod * (this.hero.affects[24].length > 0 ? 0.05 : 1.0);
                self.dodgeCancelCpt = dodgeCancelCpt;
                flag2 = dodgeCancelCpt >= super.secToFrames(0.1);
            } else {
                flag2 = false;
            }
            if (flag2) {
                super.cancel();
                var hero = this.hero;
                var value3 = hero._level != null && (hero._level == null ? null : hero._level.map) != null && ((hero._level == null ? null : hero._level.map).hasColl(hero.cx, hero.cy + 1) && hero.yr >= (hero._level == null ? null : hero._level.map).getGroundYr(hero.cx, hero.cy, hero.xr, hero.yr) && hero.dy == 0.0 || !hero.ignoreSlopes && Math.abs(hero.dy) < 0.1 && ({ var slopeMap: LevelMap = (hero._level == null ? null : hero._level.map); var slopeX: Int = hero.cx; var slopeY: Int = hero.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
                if (value3) {
                    this.hero.cd.setF("noVolte", 0.3 * this.hero.cd.baseFps, false);
                    var play = this.hero.spr.get_anim().play("rollRun", null, null);
                    if (!play.destroyed && play.stack.length > 0) {
                        play.stack[play.stack.length - 1].speed = 0.6;
                    }
                }
            } else {
                var flag3:Bool;
                if (this.hero.dir == -1) {
                    var controller2 = this.hero.controller;
                    var value4 = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                    var movementSticks2 = controller2.getMovementSticks(null);
                    var back = 11;
                    var forward = 13;
                    var leftDeadZone2 = controller2.leftDeadZone;
                    var value5: Float;
                    if (controller2.isInputLocked()) {
                        value5 = 0.0;
                    } else if (controller2.parent.isHeld(back)) {
                        value5 = -1.0 * value4;
                    } else if (controller2.parent.isHeld(forward)) {
                        value5 = 1.0 * value4;
                    } else if (controller2.parent.gc == null) {
                        value5 = 0.0;
                    } else {
                        var rpSum2: Float = 0.0;
                        for (rpStick2 in movementSticks2) {
                            rpSum2 += controller2.parent.gc.stickValue(rpStick2, leftDeadZone2);
                        }
                        value5 = rpSum2 * value4;
                    }
                    flag3 = value5 > 0.0;
                } else {
                    flag3 = false;
                }
                var flag4:Bool;
                if (flag3) {
                    var self = this;
                    var dodgeCancelCpt2 = self.dodgeCancelCpt + pr.Game.ME.tmod * (this.hero.affects[24].length > 0 ? 0.05 : 1.0);
                    self.dodgeCancelCpt = dodgeCancelCpt2;
                    flag4 = dodgeCancelCpt2 >= super.secToFrames(0.1);
                } else {
                    flag4 = false;
                }
                if (flag4) {
                    super.cancel();
                    var hero2 = this.hero;
                    var value6 = hero2._level != null && (hero2._level == null ? null : hero2._level.map) != null && ((hero2._level == null ? null : hero2._level.map).hasColl(hero2.cx, hero2.cy + 1) && hero2.yr >= (hero2._level == null ? null : hero2._level.map).getGroundYr(hero2.cx, hero2.cy, hero2.xr, hero2.yr) && hero2.dy == 0.0 || !hero2.ignoreSlopes && Math.abs(hero2.dy) < 0.1 && ({ var slopeMap: LevelMap = (hero2._level == null ? null : hero2._level.map); var slopeX: Int = hero2.cx; var slopeY: Int = hero2.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
                    if (value6) {
                        this.hero.cd.setF("noVolte", 0.3 * this.hero.cd.baseFps, false);
                        var play2 = this.hero.spr.get_anim().play("rollRun", null, null);
                        if (!play2.destroyed && play2.stack.length > 0) {
                            play2.stack[play2.stack.length - 1].speed = 0.6;
                        }
                    }
                }
            }
        }
    }

    public override function activeFixedUpdate(): Void {
        var flag: Bool;
        if (Main.ME.options.stopDodgeOnCliff && this.hero.get_pf() != null && this.stopDodgeOnCliff) {
            var pf: Platform = this.hero.get_pf();
            if (this.hero.dir == -1) {
                flag = !pf.lMap.hasColl(pf.left - 1, pf.walkY) && !pf.lMap.hasColl(pf.left - 1, pf.walkY + 1);
            } else {
                flag = !pf.lMap.hasColl(pf.left + pf.wid - 1 + 1, pf.walkY) && !pf.lMap.hasColl(pf.left + pf.wid - 1 + 1, pf.walkY + 1);
            }
        } else {
            flag = false;
        }
        var flag2: Bool;
        if (flag) {
            var pf2: Platform = this.hero.get_pf();
            var heroCx: Int = this.hero.cx;
            var n: Int = (this.hero.dir == -1 ? heroCx - pf2.left : pf2.left + pf2.wid - 1 - heroCx);
            flag2 = n <= 0.8;
        } else {
            flag2 = false;
        }
        if (flag2) {
            super.cancel();
            this.hero.dx *= 0.5;
            var hero: en.Hero = this.hero;
            var flag3: Bool;
            if (hero._level != null) {
                if ((hero._level == null ? null : hero._level.map) != null) {
                    if ((hero._level == null ? null : hero._level.map).hasColl(hero.cx, hero.cy + 1)) {
                        if (hero.yr >= (hero._level == null ? null : hero._level.map).getGroundYr(hero.cx, hero.cy, hero.xr, hero.yr) && hero.dy == 0.0) {
                            flag3 = true;
                        } else {
                            if (!hero.ignoreSlopes && Math.abs(hero.dy) < 0.1) {
                                var lmap2: LevelMap = (hero._level == null ? null : hero._level.map);
                                var cx2: Int = hero.cx;
                                var cy2: Int = hero.cy;
                                flag3 = cx2 >= 0 && cx2 < lmap2.wid && cy2 >= 0 && cy2 < lmap2.hei && lmap2.collisions[cx2 + cy2 * lmap2.wid] & 512 != 0;
                            } else {
                                flag3 = false;
                            }
                        }
                    } else {
                        if (!hero.ignoreSlopes && Math.abs(hero.dy) < 0.1) {
                            var lmap3: LevelMap = (hero._level == null ? null : hero._level.map);
                            var cx3: Int = hero.cx;
                            var cy3: Int = hero.cy;
                            flag3 = cx3 >= 0 && cx3 < lmap3.wid && cy3 >= 0 && cy3 < lmap3.hei && lmap3.collisions[cx3 + cy3 * lmap3.wid] & 512 != 0;
                        } else {
                            flag3 = false;
                        }
                    }
                } else {
                    flag3 = false;
                }
            } else {
                flag3 = false;
            }
            if (flag3) {
                var play: AnimManager = this.hero.spr.get_anim().play("rollIdle", null, null);
                if (!play.destroyed && play.stack.length > 0) {
                    play.stack[play.stack.length - 1].speed = 0.6;
                }
            }
        }
        this.applyDodgeMovement();
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.cd.has("perfectDodge") && !this.cd.hasSetF("perfectDodgeTick", 0.05 * this.cd.baseFps, false)) {
            tool.OnionSkin.fromEntity(this.hero, null, 16724787, 0.7, 0.3, true);
        }
    }

    public override function onReady(): Void {
        if (Main.ME.options.showDodgeCd) {
            this.hero.colorBlink(6737407, 0.7, 0.12);
        }
    }

    public override function onStart(): Void {
        super.onStart();
        var hero2: en.Hero = this.hero;
        var user: User;
        if (hero2._level == null) {
            user = null;
        } else {
            user = hero2._level.game.user;
        }
        if (user.tutorial.complete("dodge1") && hero2.tutoTip != null) {
            hero2.tutoTip.hide();
        }
        var hero5: en.Hero = this.hero;
        var user2: User;
        if (hero5._level == null) {
            user2 = null;
        } else {
            user2 = hero5._level.game.user;
        }
        if (user2.tutorial.complete("dodge2") && hero5.tutoTip != null) {
            hero5.tutoTip.hide();
        }
        var cd2: tool.Cooldown = this.cd;
        cd2.unset("tentacleWhipPulling");
        var hero6: en.Hero = this.hero;
        var flag: Bool;

        if (hero6.collisionMode == CollisionMode.Ladder || hero6.collisionMode == CollisionMode.WallGrab) {
            var hero3: en.Hero = this.hero;
            if (!(hero3.dy + hero3.bdy < 0.0)) {
                var heroController: tool.Controller.ControllerAccess = this.hero.controller;
                var n: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                heroController.getMovementSticks(true);
                var rpButton: Int = 12;
                var rpButton2: Int = 10;
                var leftDeadZone: Null<Float> = heroController.leftDeadZone;

                var value: Float;
                if (heroController.isInputLocked()) {
                    value = 0.0;
                } else {
                    if (heroController.parent.isHeld(rpButton)) {
                        value = -1.0 * n;
                    } else if (heroController.parent.isHeld(rpButton2)) {
                        value = 1.0 * n;
                    } else {
                        value = 0.0;
                    }
                }
                flag = value > 0.0;
            } else {
                flag = true;
            }
        } else {
            flag = false;
        }
        if (flag) {
            var levelMap: LevelMap = this.hero._level.map;
            var spotK: Int = 1;
            var cellIdx: Int = this.hero.cx + (this.hero.cy - 3) * levelMap.wid;
            var flag2: Bool;
            if (cellIdx >= levelMap.fastSpots.length) {
                flag2 = false;
            } else {
                var fastSpot: SpotFlags = levelMap.fastSpots[cellIdx];
                if (fastSpot != null && (spotK > 31 ? fastSpot.high : fastSpot.low) & 1 << spotK != 0) { flag2 = true; } else { flag2 = false; }
            }
            if (flag2) {
                var hero7: en.Hero = this.hero;
                hero7.cy -= 2;
                this.hero.cancelVelocities();
                this.hero.dy = -0.5;
            }
            var levelMap2: LevelMap = this.hero._level.map;
            var spotK2: Int = 1;
            var cellIdx2: Int = this.hero.cx + (this.hero.cy - 2) * levelMap2.wid;
            var flag3: Bool;
            if (cellIdx2 >= levelMap2.fastSpots.length) {
                flag3 = false;
            } else {
                var fastSpot2: SpotFlags = levelMap2.fastSpots[cellIdx2];
                if (fastSpot2 != null && (spotK2 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << spotK2 != 0) { flag3 = true; } else { flag3 = false; }
            }
            if (flag3) {
                var hero8: en.Hero = this.hero;
                hero8.cy -= 1;
                this.hero.cancelVelocities();
                this.hero.dy = -0.5;
            }
        }
        this.hero.weaponsManager.startBackpackEffects(this.duration);
        this.hero.ignoreGround = null;
        var hero9: en.Hero = this.hero;
        FlashLight.create(hero9._level, (hero9.cx + hero9.xr) * 24.0, (hero9.cy + hero9.yr) * 24.0 - hero9.hei * 0.5, 24831, 96.0, 1.0, null, null);
        this.hero.stopClimbing();
        this.dodgeCancelCpt = 0.0;
        var hero10: en.Hero = this.hero;
        var flag4: Bool = hero10._level != null && (hero10._level == null ? null : hero10._level.map) != null && ((hero10._level == null ? null : hero10._level.map).hasColl(hero10.cx, hero10.cy + 1) && hero10.yr >= (hero10._level == null ? null : hero10._level.map).getGroundYr(hero10.cx, hero10.cy, hero10.xr, hero10.yr) && hero10.dy == 0.0 || !hero10.ignoreSlopes && Math.abs(hero10.dy) < 0.1 && ({ var slopeMap: LevelMap = (hero10._level == null ? null : hero10._level.map); var slopeX: Int = hero10.cx; var slopeY: Int = hero10.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
        if (flag4) {
            var hero11: en.Hero = this.hero;
            var hero4: en.Hero = this.hero;
            this.hero._level.fx.dodgeStart((hero11.cx + hero11.xr) * 24.0, (hero4.cy + hero4.yr) * 24.0, -this.hero.dir, 33023);
            var hero12: en.Hero = this.hero;
            var value2: Null<Float> = 0.1;
            if (value2 == null) {
                value2 = 0.0;
            }
            var cd3: tool.Cooldown = hero12.cd;
            var frames: Float = Math.ffloor(this.duration * hero12.cd.baseFps * 1000.0) / 1000.0;
            var toolCdInst: tool.Cooldown.ToolCdInst = cd3.fastCheck.get(cd3.key("tail"));
            if (toolCdInst == null || !(frames < toolCdInst.frames)) {
                if (frames <= 0.0 && toolCdInst != null) {
                    if (toolCdInst != null) {
                        cd3.cdList.remove(toolCdInst);
                        toolCdInst.frames = 0.0;
                        cd3.fastCheck.remove(toolCdInst.k);
                    }
                } else {
                    if (toolCdInst != null) {
                        toolCdInst.frames = frames;
                    } else {
                        var cdInst: tool.Cooldown.ToolCdInst = new tool.Cooldown.ToolCdInst(377487360, frames);
                        cd3.fastCheck.set(cd3.key("tail"), cdInst);
                        cd3.cdList.push(cdInst);
                    }
                }
            }
            if (cast(value2, Float) > 0.0) {
                hero12.cd.setS("tailDelay", cast(value2, Float), false);
            } else {
                var cd5: tool.Cooldown = hero12.cd;
                cd5.unset("tailDelay");
            }
            hero12.tailUpdate = function(): Void {
                if (hero12.cd.has("tail") && !hero12.cd.has("tailDelay")) {
                    hero12._level.fx.tailLine(hero12, 44287, 0.6 * (0.1 + 0.9 * hero12.cd._getRatio(hero12.cd.key("tail"))), 3.0, null);
                    return;
                }
            };
        } else {
            var hero13: en.Hero = this.hero;
            var cd6: tool.Cooldown = hero13.cd;
            var frames2: Float = Math.ffloor(this.duration * hero13.cd.baseFps * 1000.0) / 1000.0;
            var toolCdInst: tool.Cooldown.ToolCdInst = cd6.fastCheck.get(cd6.key("tail"));
            if (toolCdInst == null || !(frames2 < toolCdInst.frames)) {
                if (frames2 <= 0.0 && toolCdInst != null) {
                    if (toolCdInst != null) {
                        cd6.cdList.remove(toolCdInst);
                        toolCdInst.frames = 0.0;
                        cd6.fastCheck.remove(toolCdInst.k);
                    }
                } else {
                    if (toolCdInst != null) {
                        toolCdInst.frames = frames2;
                    } else {
                        var cdInst3: tool.Cooldown.ToolCdInst = new tool.Cooldown.ToolCdInst(377487360, frames2);
                        cd6.fastCheck.set(cd6.key("tail"), cdInst3);
                        cd6.cdList.push(cdInst3);
                    }
                }
            }
            var cd7: tool.Cooldown = hero13.cd;
            cd7.unset("tailDelay");
            hero13.tailUpdate = function(): Void {
                if (hero13.cd.has("tail") && !hero13.cd.has("tailDelay")) {
                    hero13._level.fx.tailLine(hero13, 44287, 0.8 * (0.1 + 0.9 * hero13.cd._getRatio(hero13.cd.key("tail"))), 3.0, null);
                    return;
                }
            };
        }
        this.hero.removeAllAffects(100);
        this.hero.removeAllAffects(98);
        this.hero.removeAllAffects(96);
        this.hero.disableRepellingForS(this.duration, true);
        var rpCooldown = this.cd;
        var rpTimer = this.cd;
        rpCooldown.setF("noDodgeCancel", this.duration * this.getNoDodgeCancelRatio() * rpTimer.baseFps, false);
        this.stopDodgeOnCliff = false;
        var pf: Platform = this.hero.get_pf();
        if (pf != null) {
            var noColl: Bool;
            if (this.hero.dir == 1) {
                var pfLMap: LevelMap = pf.lMap;
                var cx: Int = pf.left + pf.wid - 1 + 1;
                var pfWalkY: Int = pf.walkY;
                if (!(pfLMap.hasColl(cx, pfWalkY))) {
                    var pfLMap2: LevelMap = pf.lMap;
                    var cx: Int = pf.left + pf.wid - 1 + 1;
                    var belowWalkY: Int = pf.walkY + 1;
                    noColl = !(pfLMap2.hasColl(cx, belowWalkY));
                } else {
                    noColl = false;
                }
            } else {
                noColl = false;
            }
            if (noColl && pf.left + pf.wid - 1 - this.hero.cx >= 3) {
                this.stopDodgeOnCliff = true;
            }
            var noColl2: Bool;
            if (this.hero.dir == -1) {
                var pfLMap3: LevelMap = pf.lMap;
                var prevLeft: Int = pf.left - 1;
                var pfWalkY2: Int = pf.walkY;
                if (!(pfLMap3.hasColl(prevLeft, pfWalkY2))) {
                    var pfLMap4: LevelMap = pf.lMap;
                    var prevLeft: Int = pf.left - 1;
                    var belowWalkY: Int = pf.walkY + 1;
                    noColl2 = !(pfLMap4.hasColl(prevLeft, belowWalkY));
                } else {
                    noColl2 = false;
                }
            } else {
                noColl2 = false;
            }
            if (noColl2 && this.hero.cx - pf.left >= 3) {
                this.stopDodgeOnCliff = true;
            }
        }
        var isWingsDash: Bool = this.hero.affects[61].length > 0;
        if (isWingsDash) {
            this.hero._level.lAudio.playEvent(hxd.Res.sfx.active.active_feather_dash, 0.66, null, null);
        } else {
            var consoleCmdId: String = this.hero.getSkinInfo().consoleCmdId;
            if (consoleCmdId == "sklaus") {
                this.hero._level.lAudio.playEvent(hxd.Res.sfx.hero.xmas_roll, 0.66, null, null);
            } else {
                this.hero._level.lAudio.playEvent(hxd.Res.sfx.hero.roll, 0.66, null, null);
            }
        }
        if (!isWingsDash) {
            var play: AnimManager = this.hero.spr.get_anim().play("rollStart", null, null);
            var propsSpeedComboRoll: Float = this.hero.get_infos().props.speedComboRoll;
            var hero14: en.Hero = this.hero;
            var rpPower = 0.75;
            var value3: Float = 1.0 + propsSpeedComboRoll * (hero14.spdComboKills >= hero14.get_infos().props.speedComboMaxMobs ? 1.0 : (hero14.spdComboKills >= hero14.get_infos().props.speedComboMaxMobs * 0.5 ? 0.5 : 0.0));
            var rpEffect = 0.33;
            var highestAffectValue: Float = (this.hero.affects[116].length > 0 ? this.hero.getHighestAffectValue(116) : 0.0);
            var prct: Null<Float>;
            if (this.hero.affects[72].length > 0) {
                prct = (cast Data.item.byId.get("P_Traps") : Rows.ItemRow2).props.prct2;
            } else {
                prct = 0.0;
            }
            var speed: Float = rpPower * (value3 + rpEffect * (highestAffectValue + cast(prct, Float) + (this.hero.affects[69].length > 0 ? 0.4 : 0.0) + (this.hero.affects[71].length > 0 ? 0.2 : 0.0) + (this.hero.affects[70].length > 0 ? 0.2 : 0.0) + this.hero.activeSkillsManager.getDodgeSpeedMul()));
            if (!play.destroyed && play.stack.length > 0) {
                play.stack[play.stack.length - 1].speed = speed;
            }
        }
    }

    public override function onEnd(): Void {
        super.onEnd();
        if (!this.cd.has("dodgeInMob") && !ui.Console.ME.flags.exists("roll")) {
            var hero2: en.Hero = this.hero;
            var e: tool.Team.TeamIterator;
            if (hero2._team == null) {
                e = null;
            } else {
                var team: tool.Team;
                team = hero2._team;
                e = team.opponentsIterator.reset(team);
            }
            while (e.hasNext()) {
                var e2: Entity;
                e2 = e.next();
                var flag: Bool;
                if (Std.is(e2, en.Mob)) {
                    var hero3: en.Hero;
                    hero3 = this.hero;
                    if (e2 == null) {
                        flag = false;
                    } else {
                        var distSq: Float;
                        if (e2 == null) {
                            distSq = 99999.0;
                        } else {
                            var heroX: Float;
                            heroX = (hero3.cx + hero3.xr) * 24.0;
                            var heroCenterY: Float;
                            heroCenterY = (hero3.cy + hero3.yr) * 24.0 - hero3.hei * 0.5;
                            var eX: Float;
                            eX = (e2.cx + e2.xr) * 24.0;
                            var eCenterY: Float;
                            eCenterY = (e2.cy + e2.yr) * 24.0 - e2.hei * 0.5;
                            distSq = (heroX - eX) * (heroX - eX) + (heroCenterY - eCenterY) * (heroCenterY - eCenterY);
                        }
                        flag = distSq <= (hero3.radius + e2.radius) * (hero3.radius + e2.radius);
                    }
                } else {
                    flag = false;
                }
                if (flag) {
                    this.extendDodgeRoll(0.1);
                    this.cd.setF("dodgeInMob", this.cd.baseFps * 0.5, false);
                    return;
                }
            }
        }
        var levelMap: LevelMap = this.hero._level.map;
        var heroCx: Int = this.hero.cx;
        var heroCy: Int = this.hero.cy;
        var flag2: Bool;
        if (levelMap.hasColl(heroCx, heroCy)) {
            var levelMap: LevelMap = this.hero._level.map;
            var heroCx2: Int = this.hero.cx;
            var heroCy2: Int = this.hero.cy;
            flag2 = heroCx2 >= 0 && heroCx2 < levelMap.wid && heroCy2 >= 0 && heroCy2 < levelMap.hei && levelMap.collisions[heroCx2 + heroCy2 * levelMap.wid] & 64 != 0;
        } else {
            flag2 = false;
        }
        var hasCollEq: Bool;
        if (flag2) {
            this.extendDodgeRoll(0.1);
            var levelMap: LevelMap = this.hero._level.map;
            var cx: Int = this.hero.cx + this.hero.dir;
            var heroCy3: Int = this.hero.cy;
            hasCollEq = levelMap.hasCollEq(cx, heroCy3, 225, 1);
        } else {
            this.applyEndDodgeMovement();
            return;
        }
        var flag3: Bool;
        if (hasCollEq) {
            var levelMap: LevelMap = this.hero._level.map;
            var n2: Int = this.hero.cx + this.hero.dir;
            var heroCy4: Int = this.hero.cy;
            flag3 = !(n2 >= 0 && n2 < levelMap.wid && heroCy4 >= 0 && heroCy4 < levelMap.hei && levelMap.collisions[n2 + heroCy4 * levelMap.wid] & 64 != 0);
        } else {
            flag3 = false;
        }
        if (flag3) {
            var hero4: en.Hero = this.hero;
            var dir: Int = (-this.hero.dir >= 0 ? 1 : -1);
            if (hero4.onDirChange != null && hero4.dir != dir) {
                hero4.onDirChange(dir);
            }
            @:bypassAccessor hero4.dir = dir;
        }
    }

    public override function onCancel(): Void {
        super.onCancel();
        if (this.hero.affects[3].length <= 0) {
            return;
        }
        var heroCd: tool.Cooldown = this.hero.cd;
        heroCd.unset("tail");
        var hero: en.Hero = this.hero;
        hero.dx *= 0.5;
        var heroCd2: tool.Cooldown = this.hero.cd;
        heroCd2.unset("BackPack_Shield_Active");
    }

    public override function onCancelOtherSkill(heroSkill: tool.Cooldown.HeroMainSkill): Void {
        super.onCancelOtherSkill(heroSkill);
        if (Std.is(heroSkill, tool.mainSkills.DiveAttack)) {
            this.hero.setAffectS(63, this.duration);
        }
    }

    public function getNoDodgeCancelRatio(): Float {
        return 0.25;
    }

    public function applyDodgeMovement(): Void {
        if (this.hero.ignoreGround == null) {
            var skill = this;
            var heroDx: Float = skill.hero.dx;
            var hero2: en.Hero = this.hero;
            var flag: Bool;
            if (hero2._level != null && (hero2._level == null ? null : hero2._level.map) != null) {
                var groundMap: LevelMap = (hero2._level == null ? null : hero2._level.map);
                var groundX: Int = hero2.cx;
                var groundY: Int = hero2.cy + 1;
                if (!(groundMap.hasColl(groundX, groundY) && hero2.yr >= (hero2._level == null ? null : hero2._level.map).getGroundYr(hero2.cx, hero2.cy, hero2.xr, hero2.yr) && hero2.dy == 0.0)) {
                    if (!hero2.ignoreSlopes && Math.abs(hero2.dy) < 0.1) {
                        var slopeMap: LevelMap = (hero2._level == null ? null : hero2._level.map);
                        var slopeX: Int = hero2.cx;
                        var slopeY: Int = hero2.cy;
                        flag = slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0;
                    } else {
                        flag = false;
                    }
                } else {
                    flag = true;
                }
            } else {
                flag = false;
            }
            var value: Float;
            if (flag) {
                var value2: Float;
                value2 = this.hero.dir * cast(this.skillInfos.props.speed, Float);
                var propsSpeedComboRoll: Float;
                propsSpeedComboRoll = this.hero.get_infos().props.speedComboRoll;
                var hero3: en.Hero;
                hero3 = this.hero;
                value = value2 * (1.0 + propsSpeedComboRoll * (hero3.spdComboKills >= hero3.get_infos().props.speedComboMaxMobs ? 1.0 : (hero3.spdComboKills >= hero3.get_infos().props.speedComboMaxMobs * 0.5 ? 0.5 : 0.0)) + 0.33 * ((this.hero.affects[116].length > 0 ? this.hero.getHighestAffectValue(116) : 0.0) + cast((this.hero.affects[72].length > 0 ? (cast Data.item.byId.get("P_Traps") : Rows.ItemRow2).props.prct2 : 0.0), Float) + (this.hero.affects[69].length > 0 ? 0.4 : 0.0) + (this.hero.affects[71].length > 0 ? 0.2 : 0.0) + (this.hero.affects[70].length > 0 ? 0.2 : 0.0) + this.hero.activeSkillsManager.getDodgeSpeedMul()));
            } else {
                var value3: Float;
                value3 = this.hero.dir * cast(this.skillInfos.props.speed, Float) * 0.7;
                var propsSpeedComboRoll2: Float;
                propsSpeedComboRoll2 = this.hero.get_infos().props.speedComboRoll;
                var hero4: en.Hero;
                hero4 = this.hero;
                value = value3 * (1.0 + propsSpeedComboRoll2 * (hero4.spdComboKills >= hero4.get_infos().props.speedComboMaxMobs ? 1.0 : (hero4.spdComboKills >= hero4.get_infos().props.speedComboMaxMobs * 0.5 ? 0.5 : 0.0)) + 0.33 * ((this.hero.affects[116].length > 0 ? this.hero.getHighestAffectValue(116) : 0.0) + cast((this.hero.affects[72].length > 0 ? (cast Data.item.byId.get("P_Traps") : Rows.ItemRow2).props.prct2 : 0.0), Float) + (this.hero.affects[69].length > 0 ? 0.4 : 0.0) + (this.hero.affects[71].length > 0 ? 0.2 : 0.0) + (this.hero.affects[70].length > 0 ? 0.2 : 0.0) + this.hero.activeSkillsManager.getDodgeSpeedMul()));
            }
            skill.hero.dx = heroDx + value;
        }
    }

    public function applyEndDodgeMovement(): Void {
        var levelMap: LevelMap = this.hero._level.map;
        var cx: Int = this.hero.cx + this.hero.dir;
        var heroCy: Int = this.hero.cy;
        if (!(levelMap.hasColl(cx, heroCy))) {
            var hero: en.Hero = this.hero;
            hero.dx *= 0.75;
        } else {
            this.hero.dx = 0.0;
        }
    }

    public function extendDodgeRoll(sec: Float): Void {
        this.hero.setAffectS(3, sec);
        var cd2: tool.Cooldown = this.cd;
        cd2.setF("active", sec * this.cd.baseFps, false);
        var cd3: tool.Cooldown = this.cd;
        cd3.setF("mainSkillLock", sec * this.cd.baseFps, false);
        this.hero.disableRepellingForS(sec, null);
    }

    public function onBackpackWeaponHit(weapon: tool.Cooldown.Weapon, target: Entity): Void {
        var targetCd: tool.Cooldown = target.cd;
        targetCd.setF("backpackHitCD", this.cooldown * target.cd.baseFps, false);
    }

    public override function onAffectChange(x: Int, isActive: Bool): Void {
        super.onAffectChange(x, isActive);
        switch (x) {
            case 15:
                if (isActive) {
                    super.cancel();
                }
            case 77:
                if (isActive) {
                    this.cooldown = this.skillInfos.cooldown * cast((cast Data.item.byId.get("ExtraHeal") : Rows.ItemRow2).props.buff, Float);
                } else {
                    this.cooldown = this.skillInfos.cooldown;
                }
        }
    }

    public function onOwnerLand(height: Float): Void {
        if (!super.isActive()) {
            return;
        }
        var hero: en.Hero = this.hero;
        hero.dx += this.hero.dir * 0.2;
    }

    public override function onOwnerDamaged(attack: tool.atk.AttackData): Void {
        super.onOwnerDamaged(attack);
        if (Main.ME.options.controlTuto) {
            if (this.hero._level.game.user.tutorial.tryToStart("dodge1")) {
                this.hero.createTutoControlTip(1, Lang.t.get("Esquiver",null));
            }
            if (this.hero._level.game.user.tutorial.tryToStart("dodge2")) {
                this.hero.createTutoControlTip(1, Lang.t.get("Esquiver",null));
            }
        }
    }

    public override function shouldHaveSmallHitbox(): Bool {
        return this.hero.affects[3].length > 0;
    }

    public override function canWallGrab(): Bool {
        return !super.isActive();
    }

    public override function canJumpThroughUp(): Bool {
        return !super.isActive();
    }

    public override function canPreventStuckInWall(cx: Int, cy: Int): Bool {
        if (super.isActive()) {
            var levelMap: LevelMap = this.hero._level.map;
            var collision: Int;
            if (cx >= 0 && cx < levelMap.wid && cy >= 0 && cy < levelMap.hei) {
                collision = levelMap.collisions[cx + cy * levelMap.wid];
            } else {
                return false;
            }
            return collision & 64 != 0;
        }
        return false;
    }

    public override function canBreakDoors(): Bool {
        return super.isActive() && 1.0 - this.cd._getRatio(this.cd.key("active")) < 0.6;
    }

    public override function canBreakTiles(): Bool {
        return super.isActive() && 1.0 - this.cd._getRatio(this.cd.key("active")) < 0.8;
    }
}
