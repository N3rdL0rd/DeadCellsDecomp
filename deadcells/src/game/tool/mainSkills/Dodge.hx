// This file has been completely decompiled.
package tool.mainSkills;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.heaps.slib.AnimManager.SpriteLib;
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
                    if (this.hero.affects[23].length <= 0 && (pr.Level.inlineL41(this.hero._level.entitiesByClass, 17969) : Array<en.Homunculus>).length == 0) {
                        var cd2: tool.Cooldown;
                        cd2 = this.cd;
                        cd2._setF(744488960, 0.3 * this.cd.baseFps, false);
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
            return this.cd.fastCheck.exists(744488960);
        }
        return true;
    }

    public override function canUse(): Bool {
        return super.canUse() && !this.hero.moveBlocked() && this.hero.collisionMode != CollisionMode.Pully;
    }

    public override function onStart(): Void {
        var cd2: tool.Cooldown = this.cd;
        cd2._unsetK(744488960);
        (new en.PerfectDodgeCollision(this, this.hero._level, this.hero.cx, this.hero.cy, this.hero, cast(this.skillInfos.props.duration2, Float))).init();
        this.hero.setAffectS(3, this.duration);
        this.hero.weaponsManager.cancelWeaponsAnticipation();
        this.hero.interruptHeroSkills();
        var value: Float;
        var value2: Float;
        if (this.hero.inventory.hasEquipedAffix("BombDodge") && !this.cd.fastCheck.exists(746586112)) {
            var inf: Rows.AffixRow = Data.affix.byId.get("BombDodge");
            var cd3: tool.Cooldown = this.cd;
            cd3._setF(746586112, cast(inf.props.coolDown, Float) * this.cd.baseFps, false);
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
            gCd._setF(369098752, cast(inf.props.duration, Float) * g.cd.baseFps, false);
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
            var e1: Entity = e.next();
            var flag: Bool;
            if (e1.canBeHitBy(g)) {
                var value3: Float;
                if (e1 == null) {
                    value3 = 99999.0;
                } else {
                    var value4: Float;
                    if (e1 == null) {
                        value4 = 99999.0;
                    } else {
                        var rpHalf = 0.020833333333333332;
                        var rpX = (g.cx + g.xr) - (e1.cx + e1.xr);
                        var rpY = (g.cy + g.yr - rpHalf * g.hei) - (e1.cy + e1.yr - rpHalf * e1.hei);
                        value4 = rpX * rpX + rpY * rpY;
                    }
                    value3 = Math.sqrt(value4);
                }
                var inf2: Rows.AffixRow = inf;
                flag = value3 <= cast(inf2.props.radius, Float);
            } else {
                flag = false;
            }
            var tr0_var361_2: Bool;
            if (flag) {
                var tr0_rtFlag0:Bool = false;
                var tr0_rtLimit0:Null<Int> = null;
                var tr0_rtOwner0:Entity = g;
                var tr0_var13: Bool;
                if (Std.is(e1, en.inter.Door) || Std.is(e1, en.active.EtheralDoorSocle)) {
                    var tr0_var9: level.LevelMap;
                    if (g._level == null) {
                        tr0_var9 = null;
                    } else {
                        tr0_var9 = g._level.map;
                    }
                    var tr0_eCx: Int = e1.cx;
                    var tr0_eCy: Int = e1.cy;
                    tr0_var13 = tr0_var9.hasColl(tr0_eCx, tr0_eCy);
                } else {
                    tr0_var13 = false;
                }
                if (tr0_var13) {
                    tr0_var361_2 = g.sightCheckCase(e1.cx - 1, e1.cy, (null : Null<Int>)) || g.sightCheckCase(e1.cx + 1, e1.cy, (null : Null<Int>));
                } else {
                    var tr0_var95: Int = Std.int((g.cx + g.xr) * 24.0 / 24.0);
                    var tr0_var106: Int = Std.int(((g.cy + g.yr) * 24.0 - g.hei * 0.5) / 24.0);
                    var tr0_var115: Int = Std.int((e1.cx + e1.xr) * 24.0 / 24.0);
                    var tr0_var126: Int = Std.int(((e1.cy + e1.yr) * 24.0 - e1.hei * 0.5) / 24.0);
                    if (tr0_rtLimit0 != null) {
                        var tr0_var127: Int = tr0_var95;
                        var tr0_var29: Int = tr0_var106;
                        var tr0_var30: Int = tr0_var115;
                        var tr0_var31: Int = tr0_var126;
                        var tr0_var129: level.LevelMap;
                        if (tr0_rtOwner0._level == null) {
                            tr0_var129 = null;
                        } else {
                            tr0_var129 = tr0_rtOwner0._level.map;
                        }
                        var tr0_var37: Bool;
                        if (!(tr0_var95 >= 0 && tr0_var95 < tr0_var129.wid && tr0_var106 >= 0 && tr0_var106 < tr0_var129.hei) || tr0_var129.hasColl(tr0_var95, tr0_var106) && tr0_var129.collisions[tr0_var95 + tr0_var106 * tr0_var129.wid] & 4 == 0) {
                            if (tr0_rtFlag0) {
                                var tr0_var16: level.LevelMap;
                                if (tr0_rtOwner0._level == null) {
                                    tr0_var16 = null;
                                } else {
                                    tr0_var16 = tr0_rtOwner0._level.map;
                                }
                                if (tr0_var95 >= 0 && tr0_var95 < tr0_var16.wid && tr0_var106 >= 0 && tr0_var106 < tr0_var16.hei) {
                                    if (tr0_var16.collisions[tr0_var95 + tr0_var106 * tr0_var16.wid] & 8 != 0) {
                                        if (tr0_var16.hasColl(tr0_var95, tr0_var106 + 1)) {
                                            var tr0_rtIndex = tr0_var106 - 1;
                                            tr0_var37 = tr0_var95 >= 0 && tr0_var95 < tr0_var16.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var16.hei && tr0_var16.collisions[tr0_var95 + (tr0_rtIndex) * tr0_var16.wid] & 512 != 0;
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
                            var tr0_var215: level.LevelMap;
                            if (tr0_rtOwner0._level == null) {
                                tr0_var215 = null;
                            } else {
                                tr0_var215 = tr0_rtOwner0._level.map;
                            }
                            var tr0_var217: Int = cast(tr0_rtLimit0, Int);
                            var tr0_var220: Int = tr0_var95 + tr0_var106 * tr0_var215.wid;
                            if (tr0_var220 >= tr0_var215.fastSpots.length) {
                                tr0_var40 = false;
                            } else {
                                var tr0_var41: level.LevelTypes.SpotFlags = tr0_var215.fastSpots[tr0_var220];
                                if (tr0_var41 != null && (tr0_var217 > 31 ? tr0_var41.high : tr0_var41.low) & 1 << tr0_var217 != 0) { tr0_var40 = true; } else { tr0_var40 = false; }
                            }
                        } else {
                            tr0_var40 = true;
                        }
                        var tr0_var341: Bool;
                        if (tr0_var40) {
                            var tr0_var231: level.LevelMap;
                            if (tr0_rtOwner0._level == null) {
                                tr0_var231 = null;
                            } else {
                                tr0_var231 = tr0_rtOwner0._level.map;
                            }
                            var tr0_var44: Bool;
                            if (!(tr0_var115 >= 0 && tr0_var115 < tr0_var231.wid && tr0_var126 >= 0 && tr0_var126 < tr0_var231.hei) || tr0_var231.hasColl(tr0_var115, tr0_var126) && tr0_var231.collisions[tr0_var115 + tr0_var126 * tr0_var231.wid] & 4 == 0) {
                                if (tr0_rtFlag0) {
                                    var tr0_var35: level.LevelMap;
                                    if (tr0_rtOwner0._level == null) {
                                        tr0_var35 = null;
                                    } else {
                                        tr0_var35 = tr0_rtOwner0._level.map;
                                    }
                                    if (tr0_var115 >= 0 && tr0_var115 < tr0_var35.wid && tr0_var126 >= 0 && tr0_var126 < tr0_var35.hei) {
                                        if (tr0_var35.collisions[tr0_var115 + tr0_var126 * tr0_var35.wid] & 8 != 0) {
                                            if (tr0_var35.hasColl(tr0_var115, tr0_var126 + 1)) {
                                                var tr0_rtIndex = tr0_var126 - 1;
                                                tr0_var44 = tr0_var115 >= 0 && tr0_var115 < tr0_var35.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var35.hei && tr0_var35.collisions[tr0_var115 + (tr0_rtIndex) * tr0_var35.wid] & 512 != 0;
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
                                var tr0_var322: level.LevelMap;
                                if (tr0_rtOwner0._level == null) {
                                    tr0_var322 = null;
                                } else {
                                    tr0_var322 = tr0_rtOwner0._level.map;
                                }
                                var tr0_var324: Int = cast(tr0_rtLimit0, Int);
                                var tr0_var327: Int = tr0_var115 + tr0_var126 * tr0_var322.wid;
                                if (tr0_var327 >= tr0_var322.fastSpots.length) {
                                    tr0_var45 = false;
                                } else {
                                    var tr0_var332: level.LevelTypes.SpotFlags = tr0_var322.fastSpots[tr0_var327];
                                    if (tr0_var332 != null && (tr0_var324 > 31 ? tr0_var332.high : tr0_var332.low) & 1 << tr0_var324 != 0) { tr0_var45 = true; } else { tr0_var45 = false; }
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
                            var tr0_var344: Int = tr0_var126 - tr0_var106;
                            var tr0_var345: Int = tr0_var115 - tr0_var95;
                            var tr0_var347: Int = (tr0_var344 < 0 ? -tr0_var344 : tr0_var344);
                            var tr0_var349: Int = (tr0_var345 < 0 ? -tr0_var345 : tr0_var345);
                            var tr0_var350: Bool = tr0_var347 > tr0_var349;
                            if (tr0_var350) {
                                tr0_var127 = tr0_var106;
                                tr0_var29 = tr0_var95;
                                tr0_var30 = tr0_var126;
                                tr0_var31 = tr0_var115;
                            }
                            if (tr0_var30 < tr0_var127) {
                                var tr0_var351: Int = tr0_var127;
                                tr0_var127 = tr0_var30;
                                tr0_var30 = tr0_var351;
                                var tr0_var352: Int = tr0_var29;
                                tr0_var29 = tr0_var31;
                                tr0_var31 = tr0_var352;
                            }
                            var tr0_var353: Int = tr0_var30 - tr0_var127;
                            var tr0_var354: Int;
                            var tr0_var354: Int = tr0_var31 - tr0_var29;
                            var tr0_var356T: Int = (tr0_var354 < 0 ? -tr0_var354 : tr0_var354);
                            var tr0_var356: Int = Math.floor(tr0_var356T);
                            var tr0_var360: Int = Math.floor(tr0_var353 / 2.0);
                            var tr0_var49: Int = tr0_var29;
                            var tr0_var50: Int = (tr0_var29 < tr0_var31 ? 1 : -1);
                            var tr0_var361: Bool = true;
                            if (tr0_var350) {
                                for (tr0_var362 in tr0_var127...(tr0_var30 + 1)) {
                                    var tr0_var364: level.LevelMap;
                                    if (tr0_rtOwner0._level == null) {
                                        tr0_var364 = null;
                                    } else {
                                        tr0_var364 = tr0_rtOwner0._level.map;
                                    }
                                    var tr0_var58: Bool;
                                    if (!(tr0_var49 >= 0 && tr0_var49 < tr0_var364.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var364.hei) || (tr0_var49 >= 0 && tr0_var49 < tr0_var364.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var364.hei ? tr0_var364.collisions[tr0_var49 + tr0_var362 * tr0_var364.wid] & 1 != 0 : true) && tr0_var364.collisions[tr0_var49 + tr0_var362 * tr0_var364.wid] & 4 == 0) {
                                        if (tr0_rtFlag0) {
                                            var tr0_var397: level.LevelMap;
                                            if (tr0_rtOwner0._level == null) {
                                                tr0_var397 = null;
                                            } else {
                                                tr0_var397 = tr0_rtOwner0._level.map;
                                            }
                                            if (tr0_var49 >= 0 && tr0_var49 < tr0_var397.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var397.hei) {
                                                if (tr0_var397.collisions[tr0_var49 + tr0_var362 * tr0_var397.wid] & 8 != 0) {
                                                    if (tr0_var397.hasColl(tr0_var49, tr0_var362 + 1)) {
                                                        var tr0_rtIndex = tr0_var362 - 1;
                                                        tr0_var58 = tr0_var49 >= 0 && tr0_var49 < tr0_var397.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var397.hei && tr0_var397.collisions[tr0_var49 + (tr0_rtIndex) * tr0_var397.wid] & 512 != 0;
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
                                        var tr0_var451: level.LevelMap;
                                        if (tr0_rtOwner0._level == null) {
                                            tr0_var451 = null;
                                        } else {
                                            tr0_var451 = tr0_rtOwner0._level.map;
                                        }
                                        var tr0_var453: Int = cast(tr0_rtLimit0, Int);
                                        var tr0_var456: Int = tr0_var49 + tr0_var362 * tr0_var451.wid;
                                        if (tr0_var456 >= tr0_var451.fastSpots.length) {
                                            tr0_var60 = false;
                                        } else {
                                            var tr0_var461: level.LevelTypes.SpotFlags = tr0_var451.fastSpots[tr0_var456];
                                            if (tr0_var461 != null && (tr0_var453 > 31 ? tr0_var461.high : tr0_var461.low) & 1 << tr0_var453 != 0) { tr0_var60 = true; } else { tr0_var60 = false; }
                                        }
                                    } else {
                                        tr0_var60 = true;
                                    }
                                    if (!tr0_var60) {
                                        tr0_var361 = false;
                                        break;
                                    }
                                    var tr0_var471: Int = tr0_var360 - tr0_var356;
                                    tr0_var360 = tr0_var471;
                                    if (tr0_var471 < 0) {
                                        tr0_var49 += tr0_var50;
                                        tr0_var360 += tr0_var353;
                                    }
                                }
                            } else {
                                for (tr0_var478 in tr0_var127...(tr0_var30 + 1)) {
                                    var tr0_var480: level.LevelMap;
                                    if (tr0_rtOwner0._level == null) {
                                        tr0_var480 = null;
                                    } else {
                                        tr0_var480 = tr0_rtOwner0._level.map;
                                    }
                                    var tr0_var571: Bool;
                                    if (!(tr0_var478 >= 0 && tr0_var478 < tr0_var480.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var480.hei) || (tr0_var478 >= 0 && tr0_var478 < tr0_var480.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var480.hei ? tr0_var480.collisions[tr0_var478 + tr0_var49 * tr0_var480.wid] & 1 != 0 : true) && tr0_var480.collisions[tr0_var478 + tr0_var49 * tr0_var480.wid] & 4 == 0) {
                                        if (tr0_rtFlag0) {
                                            var tr0_var516: level.LevelMap;
                                            if (tr0_rtOwner0._level == null) {
                                                tr0_var516 = null;
                                            } else {
                                                tr0_var516 = tr0_rtOwner0._level.map;
                                            }
                                            if (tr0_var478 >= 0 && tr0_var478 < tr0_var516.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var516.hei) {
                                                if (tr0_var516.collisions[tr0_var478 + tr0_var49 * tr0_var516.wid] & 8 != 0) {
                                                    if (tr0_var516.hasColl(tr0_var478, tr0_var49 + 1)) {
                                                        var tr0_rtIndex = tr0_var49 - 1;
                                                        tr0_var571 = tr0_var478 >= 0 && tr0_var478 < tr0_var516.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var516.hei && tr0_var516.collisions[tr0_var478 + (tr0_rtIndex) * tr0_var516.wid] & 512 != 0;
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
                                        var tr0_var573: level.LevelMap;
                                        if (tr0_rtOwner0._level == null) {
                                            tr0_var573 = null;
                                        } else {
                                            tr0_var573 = tr0_rtOwner0._level.map;
                                        }
                                        var tr0_var575: Int = cast(tr0_rtLimit0, Int);
                                        var tr0_var578: Int = tr0_var478 + tr0_var49 * tr0_var573.wid;
                                        if (tr0_var578 >= tr0_var573.fastSpots.length) {
                                            tr0_var581 = false;
                                        } else {
                                            var tr0_var584: level.LevelTypes.SpotFlags = tr0_var573.fastSpots[tr0_var578];
                                            if (tr0_var584 != null && (tr0_var575 > 31 ? tr0_var584.high : tr0_var584.low) & 1 << tr0_var575 != 0) { tr0_var581 = true; } else { tr0_var581 = false; }
                                        }
                                    } else {
                                        tr0_var581 = true;
                                    }
                                    if (!tr0_var581) {
                                        tr0_var361 = false;
                                        break;
                                    }
                                    var tr0_var594: Int = tr0_var360 - tr0_var356;
                                    tr0_var360 = tr0_var594;
                                    if (tr0_var594 < 0) {
                                        tr0_var49 += tr0_var50;
                                        tr0_var360 += tr0_var353;
                                    }
                                }
                            }
                            tr0_var361_2 = tr0_var361;
                        }
                    } else {
                        var tr0_var598: Int = tr0_var95;
                        var tr0_var599: Int = tr0_var106;
                        var tr0_var600: Int = tr0_var115;
                        var tr0_var601: Int = tr0_var126;
                        var tr0_var61: ((Int, Int) -> Bool) = (tr0_rtFlag0 ? g.isPositionEmptyWithoutOneWay : g.isPositionEmpty);
                        if (!(tr0_var61(tr0_var95, tr0_var106) && tr0_var61(tr0_var115, tr0_var126))) {
                            tr0_var361_2 = false;
                        } else {
                            var tr0_var605: Int = tr0_var126 - tr0_var106;
                            var tr0_var606: Int = tr0_var115 - tr0_var95;
                            var tr0_var608: Int = (tr0_var605 < 0 ? -tr0_var605 : tr0_var605);
                            var tr0_var610: Int = (tr0_var606 < 0 ? -tr0_var606 : tr0_var606);
                            var tr0_var611: Bool = tr0_var608 > tr0_var610;
                            if (tr0_var611) {
                                tr0_var598 = tr0_var106;
                                tr0_var599 = tr0_var95;
                                tr0_var600 = tr0_var126;
                                tr0_var601 = tr0_var115;
                            }
                            if (tr0_var600 < tr0_var598) {
                                var tr0_var612: Int = tr0_var598;
                                tr0_var598 = tr0_var600;
                                tr0_var600 = tr0_var612;
                                var tr0_var613: Int = tr0_var599;
                                tr0_var599 = tr0_var601;
                                tr0_var601 = tr0_var613;
                            }
                            var tr0_var614: Int = tr0_var600 - tr0_var598;
                            var tr0_var615: Int;
                            var tr0_var615: Int = tr0_var601 - tr0_var599;
                            var tr0_var619T: Int = (tr0_var615 < 0 ? -tr0_var615 : tr0_var615);
                            var tr0_var619: Int = Math.floor(tr0_var619T);
                            var tr0_var623: Int = Math.floor(tr0_var614 / 2.0);
                            var tr0_var624: Int = tr0_var599;
                            var tr0_var625: Int = (tr0_var599 < tr0_var601 ? 1 : -1);
                            var tr0_var626: Bool = true;
                            if (tr0_var611) {
                                for (tr0_var630 in tr0_var598...(tr0_var600 + 1)) {
                                    if (!tr0_var61(tr0_var624, tr0_var630)) {
                                        tr0_var626 = false;
                                        break;
                                    }
                                    var tr0_var633: Int = tr0_var623 - tr0_var619;
                                    tr0_var623 = tr0_var633;
                                    if (tr0_var633 < 0) {
                                        tr0_var624 += tr0_var625;
                                        tr0_var623 += tr0_var614;
                                    }
                                }
                            } else {
                                for (tr0_var640 in tr0_var598...(tr0_var600 + 1)) {
                                    if (!tr0_var61(tr0_var640, tr0_var624)) {
                                        tr0_var626 = false;
                                        break;
                                    }
                                    var tr0_var643: Int = tr0_var623 - tr0_var619;
                                    tr0_var623 = tr0_var643;
                                    if (tr0_var643 < 0) {
                                        tr0_var624 += tr0_var625;
                                        tr0_var623 += tr0_var614;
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
                e1.bump((e1 == null ? g.dir : ((g.cx + g.xr) * 24.0 > (e1.cx + e1.xr) * 24.0 ? -1 : 1)) * 0.2, -0.1, null);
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
                tool.atk.AttackUtils.hit(a, e1);
            }
        }
        return;
    };
        }
        if (this.hero.inventory.hasEquipedAffix("PoisonDodge") && this.hero.distToGroundCase() <= 3.0) {
            var inf1: Rows.AffixRow = Data.affix.byId.get("PoisonDodge");
            var level2: pr.Level = this.hero._level;
            var n2: Int = this.hero.cx + -2;
            var groundY: Int = this.hero._level.map.getGroundY(this.hero.cx, this.hero.cy);
            var value6: Float = (cast((null : Null<Bool>), Bool) ? (0.8 + Math.random() * 0.19999999999999996) * (Std.random(2) * 2 - 1) : 0.8 + Math.random() * 0.19999999999999996);
            var hero5: en.Hero = this.hero;
            var brutalityTier3: Int = hero5.brutalityTier;
            var survivalTier3: Int = hero5.survivalTier;
            var tacticTier3: Int = hero5.tacticTier;
            var survivalTier8: Int = (tacticTier3 < survivalTier3 ? survivalTier3 : tacticTier3);
            level2.addAreaAffectS(n2, groundY, value6 * cast(inf1.props.aoeDuration, Float), 90, cast(inf1.props.duration, Float), Const.scaleHeroValueToTier(inf1.props.dps, (survivalTier8 < brutalityTier3 ? brutalityTier3 : survivalTier8)), null);
            var level3: pr.Level = this.hero._level;
            var n3: Int = this.hero.cx + -1;
            var groundY2: Int = this.hero._level.map.getGroundY(this.hero.cx, this.hero.cy);
            var value5: Float = (cast((null : Null<Bool>), Bool) ? (0.8 + Math.random() * 0.19999999999999996) * (Std.random(2) * 2 - 1) : 0.8 + Math.random() * 0.19999999999999996);
            var hero6: en.Hero = this.hero;
            var brutalityTier4: Int = hero6.brutalityTier;
            var survivalTier4: Int = hero6.survivalTier;
            var tacticTier4: Int = hero6.tacticTier;
            var survivalTier11: Int = (tacticTier4 < survivalTier4 ? survivalTier4 : tacticTier4);
            level3.addAreaAffectS(n3, groundY2, value5 * cast(inf1.props.aoeDuration, Float), 90, cast(inf1.props.duration, Float), Const.scaleHeroValueToTier(inf1.props.dps, (survivalTier11 < brutalityTier4 ? brutalityTier4 : survivalTier11)), null);
            var level4: pr.Level = this.hero._level;
            var heroCx: Int = this.hero.cx;
            var groundY3: Int = this.hero._level.map.getGroundY(this.hero.cx, this.hero.cy);
            var value7: Float = (cast((null : Null<Bool>), Bool) ? (0.8 + Math.random() * 0.19999999999999996) * (Std.random(2) * 2 - 1) : 0.8 + Math.random() * 0.19999999999999996);
            var hero7: en.Hero = this.hero;
            var brutalityTier5: Int = hero7.brutalityTier;
            var survivalTier5: Int = hero7.survivalTier;
            var tacticTier5: Int = hero7.tacticTier;
            var survivalTier10: Int = (tacticTier5 < survivalTier5 ? survivalTier5 : tacticTier5);
            level4.addAreaAffectS(heroCx, groundY3, value7 * cast(inf1.props.aoeDuration, Float), 90, cast(inf1.props.duration, Float), Const.scaleHeroValueToTier(inf1.props.dps, (survivalTier10 < brutalityTier5 ? brutalityTier5 : survivalTier10)), null);
            var level5: pr.Level = this.hero._level;
            var n4: Int = this.hero.cx + 1;
            var groundY4: Int = this.hero._level.map.getGroundY(this.hero.cx, this.hero.cy);
            if (cast((null : Null<Bool>), Bool)) {
                value = (0.8 + Math.random() * 0.19999999999999996) * (Std.random(2) * 2 - 1);
            } else {
                value = 0.8 + Math.random() * 0.19999999999999996;
            }
            var hero8: en.Hero = this.hero;
            var brutalityTier6: Int = hero8.brutalityTier;
            var survivalTier6: Int = hero8.survivalTier;
            var tacticTier6: Int = hero8.tacticTier;
            var survivalTier12: Int = (tacticTier6 < survivalTier6 ? survivalTier6 : tacticTier6);
            level5.addAreaAffectS(n4, groundY4, value * cast(inf1.props.aoeDuration, Float), 90, cast(inf1.props.duration, Float), Const.scaleHeroValueToTier(inf1.props.dps, (survivalTier12 < brutalityTier6 ? brutalityTier6 : survivalTier12)), null);
            var level6: pr.Level = this.hero._level;
            var n5: Int = this.hero.cx + 2;
            var groundY5: Int = this.hero._level.map.getGroundY(this.hero.cx, this.hero.cy);
            if (cast((null : Null<Bool>), Bool)) {
                value2 = (0.8 + Math.random() * 0.19999999999999996) * (Std.random(2) * 2 - 1);
            } else {
                value2 = 0.8 + Math.random() * 0.19999999999999996;
            }
            var hero9: en.Hero = this.hero;
            var brutalityTier7: Int = hero9.brutalityTier;
            var survivalTier7: Int = hero9.survivalTier;
            var tacticTier7: Int = hero9.tacticTier;
            var survivalTier: Int = (tacticTier7 < survivalTier7 ? survivalTier7 : tacticTier7);
            level6.addAreaAffectS(n5, groundY5, value2 * cast(inf1.props.aoeDuration, Float), 90, cast(inf1.props.duration, Float), Const.scaleHeroValueToTier(inf1.props.dps, (survivalTier < brutalityTier7 ? brutalityTier7 : survivalTier)), null);
        }
        if (this.hero.inventory.hasItem("P_Caltrops")) {
            var info: Rows.ItemRow2 = Data.item.byId.get("P_Caltrops");
            var count: Null<Int> = info.commonProps.ammo;
            var delay: Float = this.duration / cast(count, Int);
            var map3: LevelMap = this.hero._level.map;
            var n6: Int = this.hero.cx - this.hero.dir;
            var heroCy2: Int = this.hero.cy;
            var posx: Int = (map3.hasColl(n6, heroCy2) ? this.hero.cx : this.hero.cx - this.hero.dir);
            (new en.Caltrop(this.hero, posx, this.hero.cy, info.props.power, cast(info.props.duration, Float), cast(info.props.power2, Int))).init();
            for (i in 1...count) {
                this.hero.delayer.addS(null, () -> {
        var map2: LevelMap = this.hero._level.map;
        var n: Int = this.hero.cx - this.hero.dir;
        var heroCy: Int = this.hero.cy;
        var posx: Int = (map2.hasColl(n, heroCy) ? this.hero.cx : this.hero.cx - this.hero.dir);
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
        cd2._unsetK(744488960);
        this.hero.removeAllAffects(3);
        this.hero.spr.get_anim().stopWithStateAnims();
    }

    public function perfectDodge(a: tool.atk.AttackData): Void {
        if (!this.hero.inventory.hasItem("P_DodgeHeal") && !this.hero.inventory.hasItem("P_DodgeSlow")) {
            return;
        }
        this.hero.colorBlink(16724787, 0.9, 0.3);
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(738197504, 0.3 * this.cd.baseFps, false);
        var hasSetF: Bool = this.cd._hasSetF(740294656, 0.5 * this.cd.baseFps, false);
        var playFX: Bool = !hasSetF;
        if (playFX) {
            this.hero._level.lAudio.playEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/gpfeedback/perk_perfectdodge.wav", hxd.res.Sound); }) : hxd.res.Sound), null, null, null);
        }
        var duration: Null<Float>;
        if (this.hero.inventory.hasItem("P_DodgeHeal")) {
            duration = (cast Data.item.byId.get("P_DodgeHeal") : Rows.ItemRow2).props.duration;
            this.hero.setAffectS(41, cast(duration, Float));
            if (playFX) {
                this.hero._level.lAudio.playEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/gpfeedback/perk_perfectdodge_frenzy.wav", hxd.res.Sound); }) : hxd.res.Sound), null, null, null);
            }
        }
        if (this.hero.inventory.hasItem("P_DodgeSlow")) {
            var inf: Rows.ItemRow2 = Data.item.byId.get("P_DodgeSlow");
            if (playFX) {
                this.hero._level.lAudio.playEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/gpfeedback/perk_perfectdodge_tactical_retreat.wav", hxd.res.Sound); }) : hxd.res.Sound), null, null, null);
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
                var e1: Entity;
                e1 = e.next();
                var flag: Bool;
                if (e1.life > 0 && !e1.destroyed && Std.is(e1, en.Mob)) {
                    var hero7: en.Hero;
                    hero7 = this.hero;
                    var value: Float;
                    if (e1 == null) {
                        value = 99999.0;
                    } else {
                        var value2: Float;
                        if (e1 == null) {
                            value2 = 99999.0;
                        } else {
                            var k: Float = 0.020833333333333332;
                            var dx: Float = hero7.cx + hero7.xr - (e1.cx + e1.xr);
                            var dy: Float = hero7.cy + hero7.yr - k * hero7.hei - (e1.cy + e1.yr - k * e1.hei);
                            value2 = dx * dx + dy * dy;
                        }
                        value = Math.sqrt(value2);
                    }
                    flag = value <= cast(inf.props.range, Float);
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
                    var tierDuration: Float = Const.scaleValueToTier(toFloat, this.hero.getRelevantPerkTier(inf.id), cast(inf.commonProps.customScaling, Float));
                    tierDuration = Math.min(cast(inf.commonProps.scaledValueCap, Float), tierDuration);
                    e1.setAffectS(133, tierDuration, inf.props.count, null);
                }
            }
        }
    }

    public function onOwnerDamaged(attack: tool.atk.AttackData): Void {
        for (e in (cast pr.Level.inlineL41(this.hero._level.entitiesByClass, 25094) : Array<en.PerfectDodgeCollision>)) {
            e.canceled = true;
        }
    }

    public function onOwnerMissed(attack: tool.atk.AttackData): Void {
        if (super.isActive() && attack.source != null && Std.is(attack.source, en.Mob)) {
            this.perfectDodge(attack);
        }
    }
}
