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
        var map2: LevelMap = this.hero._level.map;
        var heroCx: Int = this.hero.cx;
        var heroCy: Int = this.hero.cy;
        if (!(heroCx >= 0 && heroCx < map2.wid && heroCy >= 0 && heroCy < map2.hei && map2.collisions[heroCx + heroCy * map2.wid] & 64 != 0) && !this.cd.fastCheck.exists(1262485504)) {
            var var255:Bool;
            if (this.hero.dir == 1) {
                var var16 = this.hero.controller;
                var var93 = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                var var94 = var16.getMovementSticks(null);
                var back = 11;
                var forward = 13;
                var var21 = var16.leftDeadZone;
                var var103: Float;
                if (var16.isInputLocked()) {
                    var103 = 0.0;
                } else if (var16.parent.isHeld(back)) {
                    var103 = -1.0 * var93;
                } else if (var16.parent.isHeld(forward)) {
                    var103 = 1.0 * var93;
                } else if (var16.parent.gc == null) {
                    var103 = 0.0;
                } else {
                    var rpSum: Float = 0.0;
                    for (rpStick in var94) {
                        rpSum += var16.parent.gc.stickValue(rpStick, var21);
                    }
                    var103 = rpSum * var93;
                }
                var255 = var103 < 0.0;
            } else {
                var255 = false;
            }
            var var265:Bool;
            if (var255) {
                var self = this;
                var var264 = self.dodgeCancelCpt + pr.Game.ME.tmod * (this.hero.affects[24].length > 0 ? 0.05 : 1.0);
                self.dodgeCancelCpt = var264;
                var265 = var264 >= super.secToFrames(0.1);
            } else {
                var265 = false;
            }
            if (var265) {
                super.cancel();
                var var266 = this.hero;
                var var325 = var266._level != null && (var266._level == null ? null : var266._level.map) != null && ((var266._level == null ? null : var266._level.map).hasColl(var266.cx, var266.cy + 1) && var266.yr >= (var266._level == null ? null : var266._level.map).getGroundYr(var266.cx, var266.cy, var266.xr, var266.yr) && var266.dy == 0.0 || !var266.ignoreSlopes && Math.abs(var266.dy) < 0.1 && ({ var slopeMap: LevelMap = (var266._level == null ? null : var266._level.map); var slopeX: Int = var266.cx; var slopeY: Int = var266.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
                if (var325) {
                    this.hero.cd._setF(1264582656, 0.3 * this.hero.cd.baseFps, false);
                    var var351 = this.hero.spr.get_anim().play("rollRun", null, null);
                    if (!var351.destroyed && var351.stack.length > 0) {
                        var351.stack[var351.stack.length - 1].speed = 0.6;
                    }
                }
            } else {
                var var568:Bool;
                if (this.hero.dir == -1) {
                    var var368 = this.hero.controller;
                    var var373 = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                    var var375 = var368.getMovementSticks(null);
                    var back = 11;
                    var forward = 13;
                    var var378 = var368.leftDeadZone;
                    var var389: Float;
                    if (var368.isInputLocked()) {
                        var389 = 0.0;
                    } else if (var368.parent.isHeld(back)) {
                        var389 = -1.0 * var373;
                    } else if (var368.parent.isHeld(forward)) {
                        var389 = 1.0 * var373;
                    } else if (var368.parent.gc == null) {
                        var389 = 0.0;
                    } else {
                        var rpSum2: Float = 0.0;
                        for (rpStick2 in var375) {
                            rpSum2 += var368.parent.gc.stickValue(rpStick2, var378);
                        }
                        var389 = rpSum2 * var373;
                    }
                    var568 = var389 > 0.0;
                } else {
                    var568 = false;
                }
                var var583:Bool;
                if (var568) {
                    var self = this;
                    var var582 = self.dodgeCancelCpt + pr.Game.ME.tmod * (this.hero.affects[24].length > 0 ? 0.05 : 1.0);
                    self.dodgeCancelCpt = var582;
                    var583 = var582 >= super.secToFrames(0.1);
                } else {
                    var583 = false;
                }
                if (var583) {
                    super.cancel();
                    var var584 = this.hero;
                    var var649 = var584._level != null && (var584._level == null ? null : var584._level.map) != null && ((var584._level == null ? null : var584._level.map).hasColl(var584.cx, var584.cy + 1) && var584.yr >= (var584._level == null ? null : var584._level.map).getGroundYr(var584.cx, var584.cy, var584.xr, var584.yr) && var584.dy == 0.0 || !var584.ignoreSlopes && Math.abs(var584.dy) < 0.1 && ({ var slopeMap: LevelMap = (var584._level == null ? null : var584._level.map); var slopeX: Int = var584.cx; var slopeY: Int = var584.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
                    if (var649) {
                        this.hero.cd._setF(1264582656, 0.3 * this.hero.cd.baseFps, false);
                        var var687 = this.hero.spr.get_anim().play("rollRun", null, null);
                        if (!var687.destroyed && var687.stack.length > 0) {
                            var687.stack[var687.stack.length - 1].speed = 0.6;
                        }
                    }
                }
            }
        }
    }

    public override function activeFixedUpdate(): Void {
        var var80: Bool;
        if (Main.ME.options.stopDodgeOnCliff && this.hero.get_pf() != null && this.stopDodgeOnCliff) {
            var pf: Platform = this.hero.get_pf();
            if (this.hero.dir == -1) {
                var80 = !pf.lMap.hasColl(pf.left - 1, pf.walkY) && !pf.lMap.hasColl(pf.left - 1, pf.walkY + 1);
            } else {
                var80 = !pf.lMap.hasColl(pf.left + pf.wid - 1 + 1, pf.walkY) && !pf.lMap.hasColl(pf.left + pf.wid - 1 + 1, pf.walkY + 1);
            }
        } else {
            var80 = false;
        }
        var var20: Bool;
        if (var80) {
            var pf2: Platform = this.hero.get_pf();
            var heroCx: Int = this.hero.cx;
            var var143: Int = (this.hero.dir == -1 ? heroCx - pf2.left : pf2.left + pf2.wid - 1 - heroCx);
            var20 = var143 <= 0.8;
        } else {
            var20 = false;
        }
        if (var20) {
            super.cancel();
            this.hero.dx *= 0.5;
            var hero3: en.Hero = this.hero;
            var var29: Bool;
            if (hero3._level != null) {
                if ((hero3._level == null ? null : hero3._level.map) != null) {
                    if ((hero3._level == null ? null : hero3._level.map).hasColl(hero3.cx, hero3.cy + 1)) {
                        if (hero3.yr >= (hero3._level == null ? null : hero3._level.map).getGroundYr(hero3.cx, hero3.cy, hero3.xr, hero3.yr) && hero3.dy == 0.0) {
                            var29 = true;
                        } else {
                            if (!hero3.ignoreSlopes && Math.abs(hero3.dy) < 0.1) {
                                var lmap2: LevelMap = (hero3._level == null ? null : hero3._level.map);
                                var cx2: Int = hero3.cx;
                                var cy2: Int = hero3.cy;
                                var29 = cx2 >= 0 && cx2 < lmap2.wid && cy2 >= 0 && cy2 < lmap2.hei && lmap2.collisions[cx2 + cy2 * lmap2.wid] & 512 != 0;
                            } else {
                                var29 = false;
                            }
                        }
                    } else {
                        if (!hero3.ignoreSlopes && Math.abs(hero3.dy) < 0.1) {
                            var lmap3: LevelMap = (hero3._level == null ? null : hero3._level.map);
                            var cx3: Int = hero3.cx;
                            var cy3: Int = hero3.cy;
                            var29 = cx3 >= 0 && cx3 < lmap3.wid && cy3 >= 0 && cy3 < lmap3.hei && lmap3.collisions[cx3 + cy3 * lmap3.wid] & 512 != 0;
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
            if (var29) {
                var play2: AnimManager = this.hero.spr.get_anim().play("rollIdle", null, null);
                if (!play2.destroyed && play2.stack.length > 0) {
                    play2.stack[play2.stack.length - 1].speed = 0.6;
                }
            }
        }
        this.applyDodgeMovement();
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.cd.fastCheck.exists(738197504) && !this.cd._hasSetF(1266679808, 0.05 * this.cd.baseFps, false)) {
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
        var var5: User;
        if (hero2._level == null) {
            var5 = null;
        } else {
            var5 = hero2._level.game.user;
        }
        if (var5.tutorial.complete("dodge1") && hero2.tutoTip != null) {
            hero2.tutoTip.hide();
        }
        var hero5: en.Hero = this.hero;
        var var97: User;
        if (hero5._level == null) {
            var97 = null;
        } else {
            var97 = hero5._level.game.user;
        }
        if (var97.tutorial.complete("dodge2") && hero5.tutoTip != null) {
            hero5.tutoTip.hide();
        }
        var cd2: tool.Cooldown = this.cd;
        cd2._unsetK(1241513984);
        var hero6: en.Hero = this.hero;
        var var248: Bool;

        if (hero6.collisionMode == CollisionMode.Ladder || hero6.collisionMode == CollisionMode.WallGrab) {
            var hero3: en.Hero = this.hero;
            if (!(hero3.dy + hero3.bdy < 0.0)) {
                var heroController: tool.Controller.ControllerAccess = this.hero.controller;
                var var116: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                heroController.getMovementSticks(true);
                var rpButton: Int = 12;
                var rpButton2: Int = 10;
                var leftDeadZone2: Null<Float> = heroController.leftDeadZone;

                var var24: Float;
                if (heroController.isInputLocked()) {
                    var24 = 0.0;
                } else {
                    if (heroController.parent.isHeld(rpButton)) {
                        var24 = -1.0 * var116;
                    } else if (heroController.parent.isHeld(rpButton2)) {
                        var24 = 1.0 * var116;
                    } else {
                        var24 = 0.0;
                    }
                }
                var248 = var24 > 0.0;
            } else {
                var248 = true;
            }
        } else {
            var248 = false;
        }
        if (var248) {
            var map2: LevelMap = this.hero._level.map;
            var spotK: Int = 1;
            var var260: Int = this.hero.cx + (this.hero.cy - 3) * map2.wid;
            var var263: Bool;
            if (var260 >= map2.fastSpots.length) {
                var263 = false;
            } else {
                var var53: SpotFlags = map2.fastSpots[var260];
                if (var53 != null && (spotK > 31 ? var53.high : var53.low) & 1 << spotK != 0) { var263 = true; } else { var263 = false; }
            }
            if (var263) {
                var hero7: en.Hero = this.hero;
                hero7.cy -= 2;
                this.hero.cancelVelocities();
                this.hero.dy = -0.5;
            }
            var map3: LevelMap = this.hero._level.map;
            var spotK2: Int = 1;
            var var291: Int = this.hero.cx + (this.hero.cy - 2) * map3.wid;
            var var294: Bool;
            if (var291 >= map3.fastSpots.length) {
                var294 = false;
            } else {
                var var297: SpotFlags = map3.fastSpots[var291];
                if (var297 != null && (spotK2 > 31 ? var297.high : var297.low) & 1 << spotK2 != 0) { var294 = true; } else { var294 = false; }
            }
            if (var294) {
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
        var var396: Bool = hero10._level != null && (hero10._level == null ? null : hero10._level.map) != null && ((hero10._level == null ? null : hero10._level.map).hasColl(hero10.cx, hero10.cy + 1) && hero10.yr >= (hero10._level == null ? null : hero10._level.map).getGroundYr(hero10.cx, hero10.cy, hero10.xr, hero10.yr) && hero10.dy == 0.0 || !hero10.ignoreSlopes && Math.abs(hero10.dy) < 0.1 && ({ var slopeMap: LevelMap = (hero10._level == null ? null : hero10._level.map); var slopeX: Int = hero10.cx; var slopeY: Int = hero10.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
        if (var396) {
            var hero11: en.Hero = this.hero;
            var hero4: en.Hero = this.hero;
            this.hero._level.fx.dodgeStart((hero11.cx + hero11.xr) * 24.0, (hero4.cy + hero4.yr) * 24.0, -this.hero.dir, 33023);
            var hero12: en.Hero = this.hero;
            var var416: Null<Float> = 0.1;
            if (var416 == null) {
                var416 = 0.0;
            }
            var cd3: tool.Cooldown = hero12.cd;
            var var427: Float = Math.ffloor(this.duration * hero12.cd.baseFps * 1000.0) / 1000.0;
            var get3: tool.Cooldown.ToolCdInst = cd3.fastCheck.get(377487360);
            if (get3 == null || !(var427 < get3.frames)) {
                if (var427 <= 0.0 && get3 != null) {
                    if (get3 != null) {
                        cd3.cdList.remove(get3);
                        get3.frames = 0.0;
                        cd3.fastCheck.remove(get3.k);
                    }
                } else {
                    if (get3 != null) {
                        get3.frames = var427;
                    } else {
                        var cdInst: tool.Cooldown.ToolCdInst = new tool.Cooldown.ToolCdInst(377487360, var427);
                        cd3.fastCheck.set(377487360, cdInst);
                        cd3.cdList.push(cdInst);
                    }
                }
            }
            if (cast(var416, Float) > 0.0) {
                hero12.cd._setF(494927872, cast(var416, Float) * hero12.cd.baseFps, false);
            } else {
                var cd5: tool.Cooldown = hero12.cd;
                cd5._unsetK(494927872);
            }
            hero12.tailUpdate = function(): Void {
                if (hero12.cd.fastCheck.exists(377487360) && !hero12.cd.fastCheck.exists(494927872)) {
                    hero12._level.fx.tailLine(hero12, 44287, 0.6 * (0.1 + 0.9 * hero12.cd._getRatio(377487360)), 3.0, null);
                    return;
                }
            };
        } else {
            var hero13: en.Hero = this.hero;
            var cd6: tool.Cooldown = hero13.cd;
            var var497: Float = Math.ffloor(this.duration * hero13.cd.baseFps * 1000.0) / 1000.0;
            var get6: tool.Cooldown.ToolCdInst = cd6.fastCheck.get(377487360);
            if (get6 == null || !(var497 < get6.frames)) {
                if (var497 <= 0.0 && get6 != null) {
                    if (get6 != null) {
                        cd6.cdList.remove(get6);
                        get6.frames = 0.0;
                        cd6.fastCheck.remove(get6.k);
                    }
                } else {
                    if (get6 != null) {
                        get6.frames = var497;
                    } else {
                        var cdInst3: tool.Cooldown.ToolCdInst = new tool.Cooldown.ToolCdInst(377487360, var497);
                        cd6.fastCheck.set(377487360, cdInst3);
                        cd6.cdList.push(cdInst3);
                    }
                }
            }
            var cd7: tool.Cooldown = hero13.cd;
            cd7._unsetK(494927872);
            hero13.tailUpdate = function(): Void {
                if (hero13.cd.fastCheck.exists(377487360) && !hero13.cd.fastCheck.exists(494927872)) {
                    hero13._level.fx.tailLine(hero13, 44287, 0.8 * (0.1 + 0.9 * hero13.cd._getRatio(377487360)), 3.0, null);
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
        rpCooldown._setF(1262485504, this.duration * this.getNoDodgeCancelRatio() * rpTimer.baseFps, false);
        this.stopDodgeOnCliff = false;
        var pf: Platform = this.hero.get_pf();
        if (pf != null) {
            var var628: Bool;
            if (this.hero.dir == 1) {
                var pfLMap: LevelMap = pf.lMap;
                var var581: Int = pf.left + pf.wid - 1 + 1;
                var pfWalkY: Int = pf.walkY;
                if (!(pfLMap.hasColl(var581, pfWalkY))) {
                    var pfLMap2: LevelMap = pf.lMap;
                    var var607: Int = pf.left + pf.wid - 1 + 1;
                    var var610: Int = pf.walkY + 1;
                    var628 = !(pfLMap2.hasColl(var607, var610));
                } else {
                    var628 = false;
                }
            } else {
                var628 = false;
            }
            if (var628 && pf.left + pf.wid - 1 - this.hero.cx >= 3) {
                this.stopDodgeOnCliff = true;
            }
            var var688: Bool;
            if (this.hero.dir == -1) {
                var pfLMap3: LevelMap = pf.lMap;
                var var645: Int = pf.left - 1;
                var pfWalkY2: Int = pf.walkY;
                if (!(pfLMap3.hasColl(var645, pfWalkY2))) {
                    var pfLMap4: LevelMap = pf.lMap;
                    var var667: Int = pf.left - 1;
                    var var670: Int = pf.walkY + 1;
                    var688 = !(pfLMap4.hasColl(var667, var670));
                } else {
                    var688 = false;
                }
            } else {
                var688 = false;
            }
            if (var688 && this.hero.cx - pf.left >= 3) {
                this.stopDodgeOnCliff = true;
            }
        }
        var isWingsDash: Bool = this.hero.affects[61].length > 0;
        if (isWingsDash) {
            this.hero._level.lAudio.playEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/active/active_feather_dash.wav", hxd.res.Sound); }) : hxd.res.Sound), 0.66, null, null);
        } else {
            var consoleCmdId2: String = this.hero.getSkinInfo().consoleCmdId;
            if (consoleCmdId2 == "sklaus") {
                this.hero._level.lAudio.playEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/hero/xmas_roll.wav", hxd.res.Sound); }) : hxd.res.Sound), 0.66, null, null);
            } else {
                this.hero._level.lAudio.playEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/hero/roll.wav", hxd.res.Sound); }) : hxd.res.Sound), 0.66, null, null);
            }
        }
        if (!isWingsDash) {
            var play2: AnimManager = this.hero.spr.get_anim().play("rollStart", null, null);
            var propsSpeedComboRoll: Float = this.hero.get_infos().props.speedComboRoll;
            var hero14: en.Hero = this.hero;
            var rpPower = 0.75;
            var var759: Float = 1.0 + propsSpeedComboRoll * (hero14.spdComboKills >= hero14.get_infos().props.speedComboMaxMobs ? 1.0 : (hero14.spdComboKills >= hero14.get_infos().props.speedComboMaxMobs * 0.5 ? 0.5 : 0.0));
            var rpEffect = 0.33;
            var var772: Float = (this.hero.affects[116].length > 0 ? this.hero.getHighestAffectValue(116) : 0.0);
            var var784: Null<Float>;
            if (this.hero.affects[72].length > 0) {
                var784 = (cast Data.item.byId.get("P_Traps") : Rows.ItemRow2).props.prct2;
            } else {
                var784 = 0.0;
            }
            var var826: Float = rpPower * (var759 + rpEffect * (var772 + cast(var784, Float) + (this.hero.affects[69].length > 0 ? 0.4 : 0.0) + (this.hero.affects[71].length > 0 ? 0.2 : 0.0) + (this.hero.affects[70].length > 0 ? 0.2 : 0.0) + this.hero.activeSkillsManager.getDodgeSpeedMul()));
            if (!play2.destroyed && play2.stack.length > 0) {
                play2.stack[play2.stack.length - 1].speed = var826;
            }
        }
    }

    public override function onEnd(): Void {
        super.onEnd();
        if (!this.cd.fastCheck.exists(1243611136) && !ui.Console.ME.flags.exists("roll")) {
            var hero2: en.Hero = this.hero;
            var e: tool.Team.TeamIterator;
            if (hero2._team == null) {
                e = null;
            } else {
                var var48: tool.Team;
                var48 = hero2._team;
                e = var48.opponentsIterator.reset(var48);
            }
            while (e.hasNext()) {
                var e1: Entity;
                e1 = e.next();
                var var17: Bool;
                if (Std.is(e1, en.Mob)) {
                    var hero3: en.Hero;
                    hero3 = this.hero;
                    if (e1 == null) {
                        var17 = false;
                    } else {
                        var var18: Float;
                        if (e1 == null) {
                            var18 = 99999.0;
                        } else {
                            var var57: Float;
                            var57 = (hero3.cx + hero3.xr) * 24.0;
                            var var65: Float;
                            var65 = (hero3.cy + hero3.yr) * 24.0 - hero3.hei * 0.5;
                            var var71: Float;
                            var71 = (e1.cx + e1.xr) * 24.0;
                            var var79: Float;
                            var79 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5;
                            var18 = (var57 - var71) * (var57 - var71) + (var65 - var79) * (var65 - var79);
                        }
                        var17 = var18 <= (hero3.radius + e1.radius) * (hero3.radius + e1.radius);
                    }
                } else {
                    var17 = false;
                }
                if (var17) {
                    this.extendDodgeRoll(0.1);
                    this.cd._setF(1243611136, this.cd.baseFps * 0.5, false);
                    return;
                }
            }
        }
        var map2: LevelMap = this.hero._level.map;
        var heroCx: Int = this.hero.cx;
        var heroCy: Int = this.hero.cy;
        var var154: Bool;
        if (map2.hasColl(heroCx, heroCy)) {
            var map3: LevelMap = this.hero._level.map;
            var heroCx2: Int = this.hero.cx;
            var heroCy2: Int = this.hero.cy;
            var154 = heroCx2 >= 0 && heroCx2 < map3.wid && heroCy2 >= 0 && heroCy2 < map3.hei && map3.collisions[heroCx2 + heroCy2 * map3.wid] & 64 != 0;
        } else {
            var154 = false;
        }
        var var182: Bool;
        if (var154) {
            this.extendDodgeRoll(0.1);
            var map5: LevelMap = this.hero._level.map;
            var var163: Int = this.hero.cx + this.hero.dir;
            var heroCy3: Int = this.hero.cy;
            var182 = map5.hasCollEq(var163, heroCy3, 225, 1);
        } else {
            this.applyEndDodgeMovement();
            return;
        }
        var var206: Bool;
        if (var182) {
            var map4: LevelMap = this.hero._level.map;
            var var189: Int = this.hero.cx + this.hero.dir;
            var heroCy4: Int = this.hero.cy;
            var206 = !(var189 >= 0 && var189 < map4.wid && heroCy4 >= 0 && heroCy4 < map4.hei && map4.collisions[var189 + heroCy4 * map4.wid] & 64 != 0);
        } else {
            var206 = false;
        }
        if (var206) {
            var hero4: en.Hero = this.hero;
            var var212: Int = (-this.hero.dir >= 0 ? 1 : -1);
            if (hero4.onDirChange != null && hero4.dir != var212) {
                hero4.onDirChange(var212);
            }
            @:bypassAccessor hero4.dir = var212;
        }
    }

    public override function onCancel(): Void {
        super.onCancel();
        if (this.hero.affects[3].length <= 0) {
            return;
        }
        var heroCd: tool.Cooldown = this.hero.cd;
        heroCd._unsetK(377487360);
        var hero2: en.Hero = this.hero;
        hero2.dx *= 0.5;
        var heroCd2: tool.Cooldown = this.hero.cd;
        heroCd2._unsetK(0);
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
            var var23: Bool;
            if (hero2._level != null && (hero2._level == null ? null : hero2._level.map) != null) {
                var groundMap: LevelMap = (hero2._level == null ? null : hero2._level.map);
                var groundX: Int = hero2.cx;
                var groundY: Int = hero2.cy + 1;
                if (!(groundMap.hasColl(groundX, groundY) && hero2.yr >= (hero2._level == null ? null : hero2._level.map).getGroundYr(hero2.cx, hero2.cy, hero2.xr, hero2.yr) && hero2.dy == 0.0)) {
                    if (!hero2.ignoreSlopes && Math.abs(hero2.dy) < 0.1) {
                        var slopeMap: LevelMap = (hero2._level == null ? null : hero2._level.map);
                        var slopeX: Int = hero2.cx;
                        var slopeY: Int = hero2.cy;
                        var23 = slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0;
                    } else {
                        var23 = false;
                    }
                } else {
                    var23 = true;
                }
            } else {
                var23 = false;
            }
            var var31: Float;
            if (var23) {
                var var99: Float;
                var99 = this.hero.dir * cast(this.skillInfos.props.speed, Float);
                var propsSpeedComboRoll: Float;
                propsSpeedComboRoll = this.hero.get_infos().props.speedComboRoll;
                var hero3: en.Hero;
                hero3 = this.hero;
                var31 = var99 * (1.0 + propsSpeedComboRoll * (hero3.spdComboKills >= hero3.get_infos().props.speedComboMaxMobs ? 1.0 : (hero3.spdComboKills >= hero3.get_infos().props.speedComboMaxMobs * 0.5 ? 0.5 : 0.0)) + 0.33 * ((this.hero.affects[116].length > 0 ? this.hero.getHighestAffectValue(116) : 0.0) + cast((this.hero.affects[72].length > 0 ? (cast Data.item.byId.get("P_Traps") : Rows.ItemRow2).props.prct2 : 0.0), Float) + (this.hero.affects[69].length > 0 ? 0.4 : 0.0) + (this.hero.affects[71].length > 0 ? 0.2 : 0.0) + (this.hero.affects[70].length > 0 ? 0.2 : 0.0) + this.hero.activeSkillsManager.getDodgeSpeedMul()));
            } else {
                var var184: Float;
                var184 = this.hero.dir * cast(this.skillInfos.props.speed, Float) * 0.7;
                var propsSpeedComboRoll2: Float;
                propsSpeedComboRoll2 = this.hero.get_infos().props.speedComboRoll;
                var hero4: en.Hero;
                hero4 = this.hero;
                var31 = var184 * (1.0 + propsSpeedComboRoll2 * (hero4.spdComboKills >= hero4.get_infos().props.speedComboMaxMobs ? 1.0 : (hero4.spdComboKills >= hero4.get_infos().props.speedComboMaxMobs * 0.5 ? 0.5 : 0.0)) + 0.33 * ((this.hero.affects[116].length > 0 ? this.hero.getHighestAffectValue(116) : 0.0) + cast((this.hero.affects[72].length > 0 ? (cast Data.item.byId.get("P_Traps") : Rows.ItemRow2).props.prct2 : 0.0), Float) + (this.hero.affects[69].length > 0 ? 0.4 : 0.0) + (this.hero.affects[71].length > 0 ? 0.2 : 0.0) + (this.hero.affects[70].length > 0 ? 0.2 : 0.0) + this.hero.activeSkillsManager.getDodgeSpeedMul()));
            }
            skill.hero.dx = heroDx + var31;
        }
    }

    public function applyEndDodgeMovement(): Void {
        var map2: LevelMap = this.hero._level.map;
        var var17: Int = this.hero.cx + this.hero.dir;
        var heroCy: Int = this.hero.cy;
        if (!(map2.hasColl(var17, heroCy))) {
            var hero2: en.Hero = this.hero;
            hero2.dx *= 0.75;
        } else {
            this.hero.dx = 0.0;
        }
    }

    public function extendDodgeRoll(sec: Float): Void {
        this.hero.setAffectS(3, sec);
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(721420288, sec * this.cd.baseFps, false);
        var cd3: tool.Cooldown = this.cd;
        cd3._setF(719323136, sec * this.cd.baseFps, false);
        this.hero.disableRepellingForS(sec, null);
    }

    public function onBackpackWeaponHit(weapon: tool.Cooldown.Weapon, target: Entity): Void {
        var targetCd: tool.Cooldown = target.cd;
        targetCd._setF(1237319680, this.cooldown * target.cd.baseFps, false);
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
        var hero2: en.Hero = this.hero;
        hero2.dx += this.hero.dir * 0.2;
    }

    public override function onOwnerDamaged(attack: tool.atk.AttackData): Void {
        super.onOwnerDamaged(attack);
        if (Main.ME.options.controlTuto) {
            if (this.hero._level.game.user.tutorial.tryToStart("dodge1")) {
                this.hero.createTutoControlTip(1, GetText.inlineL113(Lang.t, "Esquiver", null));
            }
            if (this.hero._level.game.user.tutorial.tryToStart("dodge2")) {
                this.hero.createTutoControlTip(1, GetText.inlineL113(Lang.t, "Esquiver", null));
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
            var map2: LevelMap = this.hero._level.map;
            var var17: Int;
            if (cx >= 0 && cx < map2.wid && cy >= 0 && cy < map2.hei) {
                var17 = map2.collisions[cx + cy * map2.wid];
            } else {
                return false;
            }
            return var17 & 64 != 0;
        }
        return false;
    }

    public override function canBreakDoors(): Bool {
        return super.isActive() && 1.0 - this.cd._getRatio(721420288) < 0.6;
    }

    public override function canBreakTiles(): Bool {
        return super.isActive() && 1.0 - this.cd._getRatio(721420288) < 0.8;
    }

    public static function __anon_35992(arg0: en.Hero): Void {
        if (arg0.cd.fastCheck.exists(377487360) && !arg0.cd.fastCheck.exists(494927872)) {
            arg0._level.fx.tailLine(arg0, 44287, 0.6 * (0.1 + 0.9 * arg0.cd._getRatio(377487360)), 3.0, null);
            return;
        }
    }

    public static function __anon_35993(arg0: en.Hero): Void {
        if (arg0.cd.fastCheck.exists(377487360) && !arg0.cd.fastCheck.exists(494927872)) {
            arg0._level.fx.tailLine(arg0, 44287, 0.8 * (0.1 + 0.9 * arg0.cd._getRatio(377487360)), 3.0, null);
            return;
        }
    }
}
