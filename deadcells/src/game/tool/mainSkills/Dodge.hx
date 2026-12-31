// This file has been completely decompiled.
package tool.mainSkills;

import level.LevelMap;
import libs.heaps.slib.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;

class Dodge extends tool.Cooldown.HeroMainSkill {
    public var dodgeHold: Bool = false;

    public function new(hero: en.Hero, game: pr.Game, skillInfos: Rows.HeroSkillsRow) {
        super(hero, game, skillInfos);
    }

    public override function init(): Void {
        super.init();
        this.hero.heroSignals.damagedSignal.add(this.onOwnerDamaged, null, null, null);
        this.hero.heroSignals.attackMissedSignal.add(this.onOwnerMissed, null, null, null);
    }

    public override function destroy(): Void {
        super.destroy();
        this.hero.heroSignals.damagedSignal.remove(this.onOwnerDamaged);
        this.hero.heroSignals.attackMissedSignal.remove(this.onOwnerMissed);
    }

    public override function preUpdate(): Void {
        this.dodgeHold = Main.ME.options.holdToDodge;
        super.preUpdate();
    }

    public override function prepare(): Bool {
        if (this.canUse() && this.hero.controlsLocked() && !this.hero.weaponsManager.tryToCancelCharge(false)) {
            if (!this.hero._level.game.hasCinematic()) {
                if (this.hero.affects[8].length <= 0) {
                    if (this.hero.affects[23].length <= 0 && (cast this.hero._level.entitiesByClass.get(17969) : Array<en.Homunculus>).length == 0) {
                        var cd2: tool.Cooldown;
                        cd2 = this.cd;
                        cd2.setF("anticipateDodge", 0.3 * this.cd.baseFps, false);
                    }
                }
            }
        } else {
            return super.prepare();
        }
        return false;
    }

    public override function isUsingInputs(): Bool {
        var isDown: Bool;
        if (!super.isEnabled()) {
            return false;
        }
        if (this.dodgeHold) {
            var heroController: tool.Controller.ControllerAccess = this.hero.controller;
            var rtInputAction559: Int = 1;
            if (!heroController.manualLock && !heroController.parent.isLocked && (heroController.parent.exclusiveId == null || heroController.parent.exclusiveId == heroController.id) && !(Sys.time() < heroController.parent.suspendTimer)) {
                var parent2: tool.Controller = heroController.parent;
                if (!parent2.padIsDown(parent2.get_bindings().padA[rtInputAction559]) && !parent2.padIsDown(parent2.get_bindings().padB[rtInputAction559]) && !parent2.padIsDown(parent2.get_bindings().padC[rtInputAction559])) {
                    var primary: Int = parent2.get_bindings().primary[rtInputAction559];
                    var isDown2: Bool = (parent2.mode & tool.Controller.ENABLE_KEY == 0 || primary < 0 ? false : hxd.Key.isDown(primary));
                    var isDown3: Bool;
                    if (!isDown2) {
                        var secondary: Int = parent2.get_bindings().secondary[rtInputAction559];
                        if (parent2.mode & tool.Controller.ENABLE_KEY == 0 || secondary < 0) {
                            isDown3 = false;
                        } else {
                            isDown3 = hxd.Key.isDown(secondary);
                        }
                    } else {
                        isDown3 = true;
                    }
                    if (!isDown3) {
                        var third: Int = parent2.get_bindings().third[rtInputAction559];
                        isDown = (parent2.mode & tool.Controller.ENABLE_KEY == 0 || third < 0 ? false : hxd.Key.isDown(third));
                    } else {
                        isDown = true;
                    }
                } else {
                    isDown = true;
                }
            } else {
                isDown = false;
            }
        } else {
            var heroController2: tool.Controller.ControllerAccess = this.hero.controller;
            var rtInputAction2349: Int = 1;
            if (!heroController2.manualLock && !heroController2.parent.isLocked && (heroController2.parent.exclusiveId == null || heroController2.parent.exclusiveId == heroController2.id) && !(Sys.time() < heroController2.parent.suspendTimer)) {
                var parent3: tool.Controller = heroController2.parent;
                if (!parent3.padIsPressed(parent3.get_bindings().padA[rtInputAction2349]) && !parent3.padIsPressed(parent3.get_bindings().padB[rtInputAction2349]) && !parent3.padIsPressed(parent3.get_bindings().padC[rtInputAction2349])) {
                    var primary2: Int = parent3.get_bindings().primary[rtInputAction2349];
                    var isPressed: Bool = (parent3.mode & tool.Controller.ENABLE_KEY == 0 || primary2 < 0 ? false : hxd.Key.isPressed(primary2));
                    var isPressed2: Bool;
                    if (!isPressed) {
                        var secondary2: Int = parent3.get_bindings().secondary[rtInputAction2349];
                        if (parent3.mode & tool.Controller.ENABLE_KEY == 0 || secondary2 < 0) {
                            isPressed2 = false;
                        } else {
                            isPressed2 = hxd.Key.isPressed(secondary2);
                        }
                    } else {
                        isPressed2 = true;
                    }
                    if (!isPressed2) {
                        var third2: Int = parent3.get_bindings().third[rtInputAction2349];
                        isDown = (parent3.mode & tool.Controller.ENABLE_KEY == 0 || third2 < 0 ? false : hxd.Key.isPressed(third2));
                    } else {
                        isDown = true;
                    }
                } else {
                    isDown = true;
                }
            } else {
                isDown = false;
            }
        }
        if (!isDown) {
            return this.cd.has("anticipateDodge");
        }
        return true;
    }

    public override function canUse(): Bool {
        return super.canUse() && !this.hero.moveBlocked() && this.hero.collisionMode != CollisionMode.Pully;
    }

    public override function onStart(): Void {
        var cd2: tool.Cooldown = this.cd;
        cd2.unset("anticipateDodge");
        (new en.PerfectDodgeCollision(this, this.hero._level, this.hero.cx, this.hero.cy, this.hero, cast(this.skillInfos.props.duration2, Float))).init();
        this.hero.setAffectS(3, this.duration);
        this.hero.weaponsManager.cancelWeaponsAnticipation();
        this.hero.interruptHeroSkills();
        var rand: Float;
        var rand2: Float;
        if (this.hero.inventory.hasEquipedAffix("BombDodge") && !this.cd.has("bombDodge")) {
            var inf: Rows.AffixRow = Data.affix.byId.get("BombDodge");
            var cd3: tool.Cooldown = this.cd;
            cd3.setF("bombDodge", cast(inf.props.coolDown, Float) * this.cd.baseFps, false);
            var g: en.Grenade = new en.Grenade(this.hero, 3.0);
            g.init();
            var gSpr: HSprite = g.spr;
            var rpLib: SpriteLib = null;
            var rpFrame = 0;
            var pivot: SpritePivot;
            if (rpLib != null) {
                if (rpLib.pages == null || rpLib.pages.length == 0) {
                    throw "sprite sheet has no backing texture, please generate one";
                }
                if (gSpr.allocated && gSpr.lib != null) {
                    gSpr.lib.removeChild(gSpr);
                }
                gSpr.lib = rpLib;
                if (gSpr.allocated) {
                    gSpr.lib.addChild(gSpr);
                }
                if (gSpr.pivot.isUndefined) {
                    pivot = gSpr.pivot;
                    pivot.centerFactorX = gSpr.lib.defaultCenterX;
                    pivot.centerFactorY = gSpr.lib.defaultCenterY;
                    pivot.usingFactor = true;
                    pivot.isUndefined = false;
                }
            }
            if ("alchemyGrenade" != gSpr.groupName) {
                gSpr.groupName = "alchemyGrenade";
            }
            var lib3: SpriteLib;
            var frame: FrameData;
            if (!gSpr.destroyed && gSpr.lib != null && gSpr.groupName != null) {
                lib3 = gSpr.lib;
                var groupName2: String = gSpr.groupName;
                var currentGroup: LibGroup = (groupName2 == null ? lib3.currentGroup : lib3.groups.get(groupName2));
                gSpr.group = currentGroup;
                var lib2: SpriteLib = gSpr.lib;
                var groupName3: String = gSpr.groupName;
                var currentGroup2: LibGroup = (groupName3 == null ? lib2.currentGroup : lib2.groups.get(groupName3));
                if (currentGroup2 == null) {
                    frame = null;
                } else {
                    frame = currentGroup2.frames[rpFrame];
                }
                gSpr.frameData = frame;
                if (gSpr.frameData == null) {
                    throw 'Unknown frame: ${gSpr.groupName}(${rpFrame})';
                }
                if (gSpr.rawTile == null) {
                    gSpr.rawTile = gSpr.lib.pages[gSpr.frameData.page].clone();
                } else {
                    gSpr.rawTile.setTexture(gSpr.lib.pages[gSpr.frameData.page].innerTex);
                }
                if (gSpr.lastPage != gSpr.frameData.page && gSpr.onPageChange != null) {
                    gSpr.onPageChange();
                }
                gSpr.lastPage = gSpr.frameData.page;
                gSpr.setFrame(rpFrame);
            } else {
                gSpr.setEmptyTexture();
            }
            g.isMinorGrenade = true;
            g.throwFree(-this.hero.dir * 0.05, -0.15);
            g.color = 13674063;
            var gCd: tool.Cooldown = g.cd;
            gCd.setF("gTimer", cast(inf.props.duration, Float) * g.cd.baseFps, false);
            g.onTrigger = () -> {
        var hero2: en.Hero = this.hero;
        if (hero2.destroyed) {
            return;
        }
        this.hero._level.fx.minorDeflagration((g.cx + g.xr) * 24.0, (g.cy + g.yr) * 24.0 - g.hei * 0.5, cast(inf.props.radius, Float) * 24.0, cast(g.color, Int), 0.3);
        var hero4: en.Hero = this.hero;
        var e: tool.Team.TeamIterator;
        if (hero4._team == null) {
            e = null;
        } else {
            var team: tool.Team = hero4._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            var e: Entity = e.next();
            var flag: Bool;
            if (e.canBeHitBy(g)) {
                var dist: Float;
                if (e == null) {
                    dist = 99999.0;
                } else {
                    var distSq: Float;
                    if (e == null) {
                        distSq = 99999.0;
                    } else {
                        var rpHalf = 0.020833333333333332;
                        var rpX = (g.cx + g.xr) - (e.cx + e.xr);
                        var rpY = (g.cy + g.yr - rpHalf * g.hei) - (e.cy + e.yr - rpHalf * e.hei);
                        distSq = rpX * rpX + rpY * rpY;
                    }
                    dist = Math.sqrt(distSq);
                }
                var inf2: Rows.AffixRow = inf;
                flag = dist <= cast(inf2.props.radius, Float);
            } else {
                flag = false;
            }
            var tr0_var361_2: Bool;
            if (flag) {
                var tr0_rtFlag0:Bool = false;
                var tr0_rtLimit0:Null<Int> = null;
                var tr0_rtOwner0:Entity = g;
                var hasColl: Bool;
                if (Std.is(e, en.inter.Door) || Std.is(e, en.active.EtheralDoorSocle)) {
                    var levelMap: level.LevelMap;
                    if (g._level == null) {
                        levelMap = null;
                    } else {
                        levelMap = g._level.map;
                    }
                    var tr0_eCx: Int = e.cx;
                    var tr0_eCy: Int = e.cy;
                    hasColl = levelMap.hasColl(tr0_eCx, tr0_eCy);
                } else {
                    hasColl = false;
                }
                if (hasColl) {
                    tr0_var361_2 = g.sightCheckCase(e.cx - 1, e.cy, (null : Null<Int>)) || g.sightCheckCase(e.cx + 1, e.cy, (null : Null<Int>));
                } else {
                    var gCx: Int = Std.int((g.cx + g.xr) * 24.0 / 24.0);
                    var gCenterCy: Int = Std.int(((g.cy + g.yr) * 24.0 - g.hei * 0.5) / 24.0);
                    var eCx: Int = Std.int((e.cx + e.xr) * 24.0 / 24.0);
                    var eCenterCy: Int = Std.int(((e.cy + e.yr) * 24.0 - e.hei * 0.5) / 24.0);
                    if (tr0_rtLimit0 != null) {
                        var tr0_var127: Int = gCx;
                        var tr0_var29: Int = gCenterCy;
                        var tr0_var30: Int = eCx;
                        var tr0_var31: Int = eCenterCy;
                        var levelMap: level.LevelMap;
                        if (tr0_rtOwner0._level == null) {
                            levelMap = null;
                        } else {
                            levelMap = tr0_rtOwner0._level.map;
                        }
                        var tr0_var37: Bool;
                        if (!(gCx >= 0 && gCx < levelMap.wid && gCenterCy >= 0 && gCenterCy < levelMap.hei) || levelMap.hasColl(gCx, gCenterCy) && levelMap.collisions[gCx + gCenterCy * levelMap.wid] & 4 == 0) {
                            if (tr0_rtFlag0) {
                                var levelMap: level.LevelMap;
                                if (tr0_rtOwner0._level == null) {
                                    levelMap = null;
                                } else {
                                    levelMap = tr0_rtOwner0._level.map;
                                }
                                if (gCx >= 0 && gCx < levelMap.wid && gCenterCy >= 0 && gCenterCy < levelMap.hei) {
                                    if (levelMap.collisions[gCx + gCenterCy * levelMap.wid] & 8 != 0) {
                                        if (levelMap.hasColl(gCx, gCenterCy + 1)) {
                                            var tr0_rtIndex = gCenterCy - 1;
                                            tr0_var37 = gCx >= 0 && gCx < levelMap.wid && tr0_rtIndex >= 0 && tr0_rtIndex < levelMap.hei && levelMap.collisions[gCx + (tr0_rtIndex) * levelMap.wid] & 512 != 0;
                                        } else {
                                            tr0_var37 = true;
                                        }
                                    } else {
                                        tr0_var37 = false;
                                    }
                                } else {
                                    tr0_var37 = false;
                                }
                            } else {
                                tr0_var37 = false;
                            }
                        } else {
                            tr0_var37 = true;
                        }
                        var tr0_var40: Bool;
                        if (!tr0_var37) {
                            var levelMap: level.LevelMap;
                            if (tr0_rtOwner0._level == null) {
                                levelMap = null;
                            } else {
                                levelMap = tr0_rtOwner0._level.map;
                            }
                            var tr0_var217: Int = cast(tr0_rtLimit0, Int);
                            var cellIdx: Int = gCx + gCenterCy * levelMap.wid;
                            if (cellIdx >= levelMap.fastSpots.length) {
                                tr0_var40 = false;
                            } else {
                                var fastSpot: level.LevelTypes.SpotFlags = levelMap.fastSpots[cellIdx];
                                if (fastSpot != null && (tr0_var217 > 31 ? fastSpot.high : fastSpot.low) & 1 << tr0_var217 != 0) { tr0_var40 = true; } else { tr0_var40 = false; }
                            }
                        } else {
                            tr0_var40 = true;
                        }
                        var tr0_var341: Bool;
                        if (tr0_var40) {
                            var levelMap: level.LevelMap;
                            if (tr0_rtOwner0._level == null) {
                                levelMap = null;
                            } else {
                                levelMap = tr0_rtOwner0._level.map;
                            }
                            var tr0_var44: Bool;
                            if (!(eCx >= 0 && eCx < levelMap.wid && eCenterCy >= 0 && eCenterCy < levelMap.hei) || levelMap.hasColl(eCx, eCenterCy) && levelMap.collisions[eCx + eCenterCy * levelMap.wid] & 4 == 0) {
                                if (tr0_rtFlag0) {
                                    var levelMap: level.LevelMap;
                                    if (tr0_rtOwner0._level == null) {
                                        levelMap = null;
                                    } else {
                                        levelMap = tr0_rtOwner0._level.map;
                                    }
                                    if (eCx >= 0 && eCx < levelMap.wid && eCenterCy >= 0 && eCenterCy < levelMap.hei) {
                                        if (levelMap.collisions[eCx + eCenterCy * levelMap.wid] & 8 != 0) {
                                            if (levelMap.hasColl(eCx, eCenterCy + 1)) {
                                                var tr0_rtIndex = eCenterCy - 1;
                                                tr0_var44 = eCx >= 0 && eCx < levelMap.wid && tr0_rtIndex >= 0 && tr0_rtIndex < levelMap.hei && levelMap.collisions[eCx + (tr0_rtIndex) * levelMap.wid] & 512 != 0;
                                            } else {
                                                tr0_var44 = true;
                                            }
                                        } else {
                                            tr0_var44 = false;
                                        }
                                    } else {
                                        tr0_var44 = false;
                                    }
                                } else {
                                    tr0_var44 = false;
                                }
                            } else {
                                tr0_var44 = true;
                            }
                            var tr0_var45: Bool;
                            if (!tr0_var44) {
                                var levelMap: level.LevelMap;
                                if (tr0_rtOwner0._level == null) {
                                    levelMap = null;
                                } else {
                                    levelMap = tr0_rtOwner0._level.map;
                                }
                                var tr0_var324: Int = cast(tr0_rtLimit0, Int);
                                var cellIdx: Int = eCx + eCenterCy * levelMap.wid;
                                if (cellIdx >= levelMap.fastSpots.length) {
                                    tr0_var45 = false;
                                } else {
                                    var fastSpot: level.LevelTypes.SpotFlags = levelMap.fastSpots[cellIdx];
                                    if (fastSpot != null && (tr0_var324 > 31 ? fastSpot.high : fastSpot.low) & 1 << tr0_var324 != 0) { tr0_var45 = true; } else { tr0_var45 = false; }
                                }
                            } else {
                                tr0_var45 = true;
                            }
                            tr0_var341 = !tr0_var45;
                        } else {
                            tr0_var341 = true;
                        }
                        if (tr0_var341) {
                            tr0_var361_2 = false;
                        } else {
                            var diff: Int = eCenterCy - gCenterCy;
                            var diff2: Int = eCx - gCx;
                            var absDiff: Int = (diff < 0 ? -diff : diff);
                            var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
                            var tr0_var350: Bool = absDiff > absDiff2;
                            if (tr0_var350) {
                                tr0_var127 = gCenterCy;
                                tr0_var29 = gCx;
                                tr0_var30 = eCenterCy;
                                tr0_var31 = eCx;
                            }
                            if (tr0_var30 < tr0_var127) {
                                var tr0_var351: Int = tr0_var127;
                                tr0_var127 = tr0_var30;
                                tr0_var30 = tr0_var351;
                                var tr0_var352: Int = tr0_var29;
                                tr0_var29 = tr0_var31;
                                tr0_var31 = tr0_var352;
                            }
                            var diff3: Int = tr0_var30 - tr0_var127;
                            var tr0_var354: Int;
                            var diff4: Int = tr0_var31 - tr0_var29;
                            var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                            var absDiff4: Int = Math.floor(absDiff3);
                            var tr0_var360: Int = Math.floor(diff3 / 2.0);
                            var tr0_var49: Int = tr0_var29;
                            var tr0_var50: Int = (tr0_var29 < tr0_var31 ? 1 : -1);
                            var tr0_var361: Bool = true;
                            if (tr0_var350) {
                                for (i in tr0_var127...(tr0_var30 + 1)) {
                                    var levelMap: level.LevelMap;
                                    if (tr0_rtOwner0._level == null) {
                                        levelMap = null;
                                    } else {
                                        levelMap = tr0_rtOwner0._level.map;
                                    }
                                    var tr0_var58: Bool;
                                    if (!(tr0_var49 >= 0 && tr0_var49 < levelMap.wid && i >= 0 && i < levelMap.hei) || (tr0_var49 >= 0 && tr0_var49 < levelMap.wid && i >= 0 && i < levelMap.hei ? levelMap.collisions[tr0_var49 + i * levelMap.wid] & 1 != 0 : true) && levelMap.collisions[tr0_var49 + i * levelMap.wid] & 4 == 0) {
                                        if (tr0_rtFlag0) {
                                            var levelMap: level.LevelMap;
                                            if (tr0_rtOwner0._level == null) {
                                                levelMap = null;
                                            } else {
                                                levelMap = tr0_rtOwner0._level.map;
                                            }
                                            if (tr0_var49 >= 0 && tr0_var49 < levelMap.wid && i >= 0 && i < levelMap.hei) {
                                                if (levelMap.collisions[tr0_var49 + i * levelMap.wid] & 8 != 0) {
                                                    if (levelMap.hasColl(tr0_var49, i + 1)) {
                                                        var tr0_rtIndex = i - 1;
                                                        tr0_var58 = tr0_var49 >= 0 && tr0_var49 < levelMap.wid && tr0_rtIndex >= 0 && tr0_rtIndex < levelMap.hei && levelMap.collisions[tr0_var49 + (tr0_rtIndex) * levelMap.wid] & 512 != 0;
                                                    } else {
                                                        tr0_var58 = true;
                                                    }
                                                } else {
                                                    tr0_var58 = false;
                                                }
                                            } else {
                                                tr0_var58 = false;
                                            }
                                        } else {
                                            tr0_var58 = false;
                                        }
                                    } else {
                                        tr0_var58 = true;
                                    }
                                    var tr0_var60: Bool;
                                    if (!tr0_var58) {
                                        var levelMap: level.LevelMap;
                                        if (tr0_rtOwner0._level == null) {
                                            levelMap = null;
                                        } else {
                                            levelMap = tr0_rtOwner0._level.map;
                                        }
                                        var tr0_var453: Int = cast(tr0_rtLimit0, Int);
                                        var cellIdx: Int = tr0_var49 + i * levelMap.wid;
                                        if (cellIdx >= levelMap.fastSpots.length) {
                                            tr0_var60 = false;
                                        } else {
                                            var fastSpot: level.LevelTypes.SpotFlags = levelMap.fastSpots[cellIdx];
                                            if (fastSpot != null && (tr0_var453 > 31 ? fastSpot.high : fastSpot.low) & 1 << tr0_var453 != 0) { tr0_var60 = true; } else { tr0_var60 = false; }
                                        }
                                    } else {
                                        tr0_var60 = true;
                                    }
                                    if (!tr0_var60) {
                                        tr0_var361 = false;
                                        break;
                                    }
                                    var diff: Int = tr0_var360 - absDiff4;
                                    tr0_var360 = diff;
                                    if (diff < 0) {
                                        tr0_var49 += tr0_var50;
                                        tr0_var360 += diff3;
                                    }
                                }
                            } else {
                                for (i in tr0_var127...(tr0_var30 + 1)) {
                                    var levelMap: level.LevelMap;
                                    if (tr0_rtOwner0._level == null) {
                                        levelMap = null;
                                    } else {
                                        levelMap = tr0_rtOwner0._level.map;
                                    }
                                    var tr0_var571: Bool;
                                    if (!(i >= 0 && i < levelMap.wid && tr0_var49 >= 0 && tr0_var49 < levelMap.hei) || (i >= 0 && i < levelMap.wid && tr0_var49 >= 0 && tr0_var49 < levelMap.hei ? levelMap.collisions[i + tr0_var49 * levelMap.wid] & 1 != 0 : true) && levelMap.collisions[i + tr0_var49 * levelMap.wid] & 4 == 0) {
                                        if (tr0_rtFlag0) {
                                            var levelMap: level.LevelMap;
                                            if (tr0_rtOwner0._level == null) {
                                                levelMap = null;
                                            } else {
                                                levelMap = tr0_rtOwner0._level.map;
                                            }
                                            if (i >= 0 && i < levelMap.wid && tr0_var49 >= 0 && tr0_var49 < levelMap.hei) {
                                                if (levelMap.collisions[i + tr0_var49 * levelMap.wid] & 8 != 0) {
                                                    if (levelMap.hasColl(i, tr0_var49 + 1)) {
                                                        var tr0_rtIndex = tr0_var49 - 1;
                                                        tr0_var571 = i >= 0 && i < levelMap.wid && tr0_rtIndex >= 0 && tr0_rtIndex < levelMap.hei && levelMap.collisions[i + (tr0_rtIndex) * levelMap.wid] & 512 != 0;
                                                    } else {
                                                        tr0_var571 = true;
                                                    }
                                                } else {
                                                    tr0_var571 = false;
                                                }
                                            } else {
                                                tr0_var571 = false;
                                            }
                                        } else {
                                            tr0_var571 = false;
                                        }
                                    } else {
                                        tr0_var571 = true;
                                    }
                                    var tr0_var581: Bool;
                                    if (!tr0_var571) {
                                        var levelMap: level.LevelMap;
                                        if (tr0_rtOwner0._level == null) {
                                            levelMap = null;
                                        } else {
                                            levelMap = tr0_rtOwner0._level.map;
                                        }
                                        var tr0_var575: Int = cast(tr0_rtLimit0, Int);
                                        var cellIdx: Int = i + tr0_var49 * levelMap.wid;
                                        if (cellIdx >= levelMap.fastSpots.length) {
                                            tr0_var581 = false;
                                        } else {
                                            var fastSpot: level.LevelTypes.SpotFlags = levelMap.fastSpots[cellIdx];
                                            if (fastSpot != null && (tr0_var575 > 31 ? fastSpot.high : fastSpot.low) & 1 << tr0_var575 != 0) { tr0_var581 = true; } else { tr0_var581 = false; }
                                        }
                                    } else {
                                        tr0_var581 = true;
                                    }
                                    if (!tr0_var581) {
                                        tr0_var361 = false;
                                        break;
                                    }
                                    var diff: Int = tr0_var360 - absDiff4;
                                    tr0_var360 = diff;
                                    if (diff < 0) {
                                        tr0_var49 += tr0_var50;
                                        tr0_var360 += diff3;
                                    }
                                }
                            }
                            tr0_var361_2 = tr0_var361;
                        }
                    } else {
                        var tr0_var598: Int = gCx;
                        var tr0_var599: Int = gCenterCy;
                        var tr0_var600: Int = eCx;
                        var tr0_var601: Int = eCenterCy;
                        var tr0_var61: ((Int, Int) -> Bool) = (tr0_rtFlag0 ? g.isPositionEmptyWithoutOneWay : g.isPositionEmpty);
                        if (!(tr0_var61(gCx, gCenterCy) && tr0_var61(eCx, eCenterCy))) {
                            tr0_var361_2 = false;
                        } else {
                            var diff: Int = eCenterCy - gCenterCy;
                            var diff2: Int = eCx - gCx;
                            var absDiff: Int = (diff < 0 ? -diff : diff);
                            var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
                            var tr0_var611: Bool = absDiff > absDiff2;
                            if (tr0_var611) {
                                tr0_var598 = gCenterCy;
                                tr0_var599 = gCx;
                                tr0_var600 = eCenterCy;
                                tr0_var601 = eCx;
                            }
                            if (tr0_var600 < tr0_var598) {
                                var tr0_var612: Int = tr0_var598;
                                tr0_var598 = tr0_var600;
                                tr0_var600 = tr0_var612;
                                var tr0_var613: Int = tr0_var599;
                                tr0_var599 = tr0_var601;
                                tr0_var601 = tr0_var613;
                            }
                            var diff3: Int = tr0_var600 - tr0_var598;
                            var tr0_var615: Int;
                            var diff4: Int = tr0_var601 - tr0_var599;
                            var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                            var absDiff4: Int = Math.floor(absDiff3);
                            var tr0_var623: Int = Math.floor(diff3 / 2.0);
                            var tr0_var624: Int = tr0_var599;
                            var tr0_var625: Int = (tr0_var599 < tr0_var601 ? 1 : -1);
                            var tr0_var626: Bool = true;
                            if (tr0_var611) {
                                for (i in tr0_var598...(tr0_var600 + 1)) {
                                    if (!tr0_var61(tr0_var624, i)) {
                                        tr0_var626 = false;
                                        break;
                                    }
                                    var diff: Int = tr0_var623 - absDiff4;
                                    tr0_var623 = diff;
                                    if (diff < 0) {
                                        tr0_var624 += tr0_var625;
                                        tr0_var623 += diff3;
                                    }
                                }
                            } else {
                                for (i in tr0_var598...(tr0_var600 + 1)) {
                                    if (!tr0_var61(i, tr0_var624)) {
                                        tr0_var626 = false;
                                        break;
                                    }
                                    var diff: Int = tr0_var623 - absDiff4;
                                    tr0_var623 = diff;
                                    if (diff < 0) {
                                        tr0_var624 += tr0_var625;
                                        tr0_var623 += diff3;
                                    }
                                }
                            }
                            tr0_var361_2 = tr0_var626;
                        }
                    }
                }
            } else {
                tr0_var361_2 = false;
            }
            if (tr0_var361_2) {
                e.bump((e == null ? g.dir : ((g.cx + g.xr) * 24.0 > (e.cx + e.xr) * 24.0 ? -1 : 1)) * 0.2, -0.1, null);
                var hero3: en.Hero = this.hero;
                var brutalityTier2: Int = hero3.brutalityTier;
                var survivalTier2: Int = hero3.survivalTier;
                var tacticTier2: Int = hero3.tacticTier;
                var survivalTier9: Int;
                if (tacticTier2 < survivalTier2) {
                    survivalTier9 = survivalTier2;
                } else {
                    survivalTier9 = tacticTier2;
                }
                var grenade: en.Grenade = g;
                var inf3: Rows.AffixRow = inf;
                var propsPower: Dynamic = inf3.props.power;
                var brutalityTier: Int;
                if (survivalTier9 < brutalityTier2) {
                    brutalityTier = brutalityTier2;
                } else {
                    brutalityTier = survivalTier9;
                }
                var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromHero(grenade, propsPower, brutalityTier);
                a.breachBonus = -1.0;
                tool.atk.AttackUtils.hit(a, e);
            }
        }
        return;
    };
        }
        if (this.hero.inventory.hasEquipedAffix("PoisonDodge") && this.hero.distToGroundCase() <= 3.0) {
            var inf: Rows.AffixRow = Data.affix.byId.get("PoisonDodge");
            var level2: pr.Level = this.hero._level;
            var cx: Int = this.hero.cx + -2;
            var groundY: Int = this.hero._level.map.getGroundY(this.hero.cx, this.hero.cy);
            var rand3: Float = (cast((null : Null<Bool>), Bool) ? (0.8 + Math.random() * 0.19999999999999996) * (Std.random(2) * 2 - 1) : 0.8 + Math.random() * 0.19999999999999996);
            var hero5: en.Hero = this.hero;
            var brutalityTier3: Int = hero5.brutalityTier;
            var survivalTier3: Int = hero5.survivalTier;
            var tacticTier3: Int = hero5.tacticTier;
            var survivalTier8: Int = (tacticTier3 < survivalTier3 ? survivalTier3 : tacticTier3);
            level2.addAreaAffectS(cx, groundY, rand3 * cast(inf.props.aoeDuration, Float), 90, cast(inf.props.duration, Float), Const.scaleHeroValueToTier(inf.props.dps, (survivalTier8 < brutalityTier3 ? brutalityTier3 : survivalTier8)), null);
            var level3: pr.Level = this.hero._level;
            var cx2: Int = this.hero.cx + -1;
            var groundY2: Int = this.hero._level.map.getGroundY(this.hero.cx, this.hero.cy);
            var rand4: Float = (cast((null : Null<Bool>), Bool) ? (0.8 + Math.random() * 0.19999999999999996) * (Std.random(2) * 2 - 1) : 0.8 + Math.random() * 0.19999999999999996);
            var hero6: en.Hero = this.hero;
            var brutalityTier4: Int = hero6.brutalityTier;
            var survivalTier4: Int = hero6.survivalTier;
            var tacticTier4: Int = hero6.tacticTier;
            var survivalTier11: Int = (tacticTier4 < survivalTier4 ? survivalTier4 : tacticTier4);
            level3.addAreaAffectS(cx2, groundY2, rand4 * cast(inf.props.aoeDuration, Float), 90, cast(inf.props.duration, Float), Const.scaleHeroValueToTier(inf.props.dps, (survivalTier11 < brutalityTier4 ? brutalityTier4 : survivalTier11)), null);
            var level4: pr.Level = this.hero._level;
            var heroCx: Int = this.hero.cx;
            var groundY3: Int = this.hero._level.map.getGroundY(this.hero.cx, this.hero.cy);
            var rand5: Float = (cast((null : Null<Bool>), Bool) ? (0.8 + Math.random() * 0.19999999999999996) * (Std.random(2) * 2 - 1) : 0.8 + Math.random() * 0.19999999999999996);
            var hero7: en.Hero = this.hero;
            var brutalityTier5: Int = hero7.brutalityTier;
            var survivalTier5: Int = hero7.survivalTier;
            var tacticTier5: Int = hero7.tacticTier;
            var survivalTier10: Int = (tacticTier5 < survivalTier5 ? survivalTier5 : tacticTier5);
            level4.addAreaAffectS(heroCx, groundY3, rand5 * cast(inf.props.aoeDuration, Float), 90, cast(inf.props.duration, Float), Const.scaleHeroValueToTier(inf.props.dps, (survivalTier10 < brutalityTier5 ? brutalityTier5 : survivalTier10)), null);
            var level5: pr.Level = this.hero._level;
            var rightHeroCx: Int = this.hero.cx + 1;
            var groundY4: Int = this.hero._level.map.getGroundY(this.hero.cx, this.hero.cy);
            if (cast((null : Null<Bool>), Bool)) {
                rand = (0.8 + Math.random() * 0.19999999999999996) * (Std.random(2) * 2 - 1);
            } else {
                rand = 0.8 + Math.random() * 0.19999999999999996;
            }
            var hero8: en.Hero = this.hero;
            var brutalityTier6: Int = hero8.brutalityTier;
            var survivalTier6: Int = hero8.survivalTier;
            var tacticTier6: Int = hero8.tacticTier;
            var survivalTier12: Int = (tacticTier6 < survivalTier6 ? survivalTier6 : tacticTier6);
            level5.addAreaAffectS(rightHeroCx, groundY4, rand * cast(inf.props.aoeDuration, Float), 90, cast(inf.props.duration, Float), Const.scaleHeroValueToTier(inf.props.dps, (survivalTier12 < brutalityTier6 ? brutalityTier6 : survivalTier12)), null);
            var level6: pr.Level = this.hero._level;
            var cx3: Int = this.hero.cx + 2;
            var groundY5: Int = this.hero._level.map.getGroundY(this.hero.cx, this.hero.cy);
            if (cast((null : Null<Bool>), Bool)) {
                rand2 = (0.8 + Math.random() * 0.19999999999999996) * (Std.random(2) * 2 - 1);
            } else {
                rand2 = 0.8 + Math.random() * 0.19999999999999996;
            }
            var hero9: en.Hero = this.hero;
            var brutalityTier7: Int = hero9.brutalityTier;
            var survivalTier7: Int = hero9.survivalTier;
            var tacticTier7: Int = hero9.tacticTier;
            var survivalTier: Int = (tacticTier7 < survivalTier7 ? survivalTier7 : tacticTier7);
            level6.addAreaAffectS(cx3, groundY5, rand2 * cast(inf.props.aoeDuration, Float), 90, cast(inf.props.duration, Float), Const.scaleHeroValueToTier(inf.props.dps, (survivalTier < brutalityTier7 ? brutalityTier7 : survivalTier)), null);
        }
        if (this.hero.inventory.hasItem("P_Caltrops")) {
            var info: Rows.ItemRow2 = Data.item.byId.get("P_Caltrops");
            var count: Null<Int> = info.commonProps.ammo;
            var delay: Float = this.duration / cast(count, Int);
            var levelMap: LevelMap = this.hero._level.map;
            var diff: Int = this.hero.cx - this.hero.dir;
            var heroCy2: Int = this.hero.cy;
            var posx: Int = (levelMap.hasColl(diff, heroCy2) ? this.hero.cx : this.hero.cx - this.hero.dir);
            (new en.Caltrop(this.hero, posx, this.hero.cy, info.props.power, cast(info.props.duration, Float), cast(info.props.power2, Int))).init();
            for (i in 1...count) {
                this.hero.delayer.addS(null, () -> {
        var levelMap: LevelMap = this.hero._level.map;
        var diff: Int = this.hero.cx - this.hero.dir;
        var heroCy: Int = this.hero.cy;
        var posx: Int = (levelMap.hasColl(diff, heroCy) ? this.hero.cx : this.hero.cx - this.hero.dir);
        (new en.Caltrop(this.hero, posx, this.hero.cy, info.props.power, cast(info.props.duration, Float), cast(info.props.power2, Int))).init();
        return;
    }, delay * i);
            }
        }
        this.hero.cancelSkillControlLock();
        this.hero.heroSignals.dodgeSignal.dispatch();
    }

    public override function onCancel(): Void {
        if (this.hero.affects[3].length <= 0) {
            return;
        }
        var cd2: tool.Cooldown = this.cd;
        cd2.unset("anticipateDodge");
        this.hero.removeAllAffects(3);
        this.hero.spr.get_anim().stopWithStateAnims();
    }

    public function perfectDodge(a: tool.atk.AttackData): Void {
        if (!this.hero.inventory.hasItem("P_DodgeHeal") && !this.hero.inventory.hasItem("P_DodgeSlow")) {
            return;
        }
        this.hero.colorBlink(16724787, 0.9, 0.3);
        var cd2: tool.Cooldown = this.cd;
        cd2.setF("perfectDodge", 0.3 * this.cd.baseFps, false);
        var hasSetF: Bool = this.cd.hasSetS("playPerfectDodgeFX", 0.5, false);
        var playFX: Bool = !hasSetF;
        if (playFX) {
            this.hero._level.lAudio.playEvent(hxd.Res.sfx.gpfeedback.perk_perfectdodge, null, null, null);
        }
        var duration: Null<Float>;
        if (this.hero.inventory.hasItem("P_DodgeHeal")) {
            duration = (cast Data.item.byId.get("P_DodgeHeal") : Rows.ItemRow2).props.duration;
            this.hero.setAffectS(41, cast(duration, Float));
            if (playFX) {
                this.hero._level.lAudio.playEvent(hxd.Res.sfx.gpfeedback.perk_perfectdodge_frenzy, null, null, null);
            }
        }
        if (this.hero.inventory.hasItem("P_DodgeSlow")) {
            var inf: Rows.ItemRow2 = Data.item.byId.get("P_DodgeSlow");
            if (playFX) {
                this.hero._level.lAudio.playEvent(hxd.Res.sfx.gpfeedback.perk_perfectdodge_tactical_retreat, null, null, null);
                var lightX: en.Hero = this.hero;
                var lightY: en.Hero = this.hero;
                FlashLight.create(this.hero._level, (lightX.cx + lightX.xr) * 24.0, (lightY.cy + lightY.yr) * 24.0 - lightY.hei * 0.5, 7625956, cast(inf.props.range, Float) * 24.0 * 1.3, 0.5, null, null);
                var novaX: en.Hero = this.hero;
                var novaY: en.Hero = this.hero;
                this.hero._level.fx.frostNova((novaX.cx + novaX.xr) * 24.0, (novaY.cy + novaY.yr) * 24.0 - novaY.hei * 0.5, cast(inf.props.range, Float) * 24.0, 0.1);
            }
            var hero6: en.Hero = this.hero;
            var e: tool.Team.TeamIterator;
            if (hero6._team == null) {
                e = null;
            } else {
                var team: tool.Team;
                team = hero6._team;
                e = team.opponentsIterator.reset(team);
            }
            while (e.hasNext()) {
                var e2: Entity;
                e2 = e.next();
                var flag: Bool;
                if (e2.life > 0 && !e2.destroyed && Std.is(e2, en.Mob)) {
                    var hero7: en.Hero;
                    hero7 = this.hero;
                    var dist: Float;
                    if (e2 == null) {
                        dist = 99999.0;
                    } else {
                        var distSq: Float;
                        if (e2 == null) {
                            distSq = 99999.0;
                        } else {
                            var k: Float = 0.020833333333333332;
                            var dx: Float = hero7.cx + hero7.xr - (e2.cx + e2.xr);
                            var dy: Float = hero7.cy + hero7.yr - k * hero7.hei - (e2.cy + e2.yr - k * e2.hei);
                            distSq = dx * dx + dy * dy;
                        }
                        dist = Math.sqrt(distSq);
                    }
                    flag = dist <= cast(inf.props.range, Float);
                } else {
                    flag = false;
                }
                if (flag) {
                    var propsDuration: Null<Float>;
                    propsDuration = inf.props.duration;
                    var rand: libs.Rand;
                    rand = null;
                    var flag2: Bool;
                    flag2 = false;
                    var toFloat: Float = Cdb.toFloat(propsDuration);
                    var duration: Float = Const.scaleValueToTier(toFloat, this.hero.getRelevantPerkTier(inf.id), cast(inf.commonProps.customScaling, Float));
                    duration = Math.min(cast(inf.commonProps.scaledValueCap, Float), duration);
                    e2.setAffectS(133, duration, inf.props.count, null);
                }
            }
        }
    }

    public function onOwnerDamaged(attack: tool.atk.AttackData): Void {
        for (e in (cast this.hero._level.entitiesByClass.get(25094) : Array<en.PerfectDodgeCollision>)) {
            e.canceled = true;
        }
    }

    public function onOwnerMissed(attack: tool.atk.AttackData): Void {
        if (super.isActive() && attack.source != null && Std.is(attack.source, en.Mob)) {
            this.perfectDodge(attack);
        }
    }
}
