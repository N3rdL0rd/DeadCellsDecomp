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
    public static var __clid: Int = hxbit.Serializer.registerClass(tool.mainSkills.Dodge);

    public var dodgeHold: Bool;

    public function new(hero: en.Hero, game: pr.Game, skillInfos: { var cooldown: Float; var duration: Float; @:optional var flags: Null<Int>; @:optional var forbiddenItem: String; @:optional var props: { @:optional var affect: Null<Float>; @:optional var alpha: Null<Float>; @:optional var buff: Null<Float>; @:optional var buff2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var color3: Null<Int>; @:optional var count: Null<Int>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var pct: Null<Float>; @:optional var pct2: Null<Float>; @:optional var pct3: Null<Float>; @:optional var power: Null<Float>; @:optional var power2: Null<Float>; @:optional var power3: Null<Float>; @:optional var radius: Null<Float>; @:optional var radius2: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; }; @:optional var requiredItem: String; @:optional var skill: String; }) {
        this.dodgeHold = false;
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
        var var87: Bool;
        if (!super.isEnabled()) {
            return false;
        }
        if (this.dodgeHold) {
            var heroController: tool.Controller.ControllerAccess = this.hero.controller;
            var rtInputAction559: Int = 1;
            if (!heroController.manualLock && !heroController.parent.isLocked && (heroController.parent.exclusiveId == null || heroController.parent.exclusiveId == heroController.id) && !(Sys.time() < heroController.parent.suspendTimer)) {
                var parent2: tool.Controller = heroController.parent;
                if (!parent2.padIsDown(parent2.get_bindings().padA[rtInputAction559]) && !parent2.padIsDown(parent2.get_bindings().padB[rtInputAction559]) && !parent2.padIsDown(parent2.get_bindings().padC[rtInputAction559])) {
                    var var53: Int = parent2.get_bindings().primary[rtInputAction559];
                    var var61: Bool = (parent2.mode & tool.Controller.ENABLE_KEY == 0 || var53 < 0 ? false : hxd.Key.isDown(var53));
                    var var17: Bool;
                    if (!var61) {
                        var var65: Int = parent2.get_bindings().secondary[rtInputAction559];
                        if (parent2.mode & tool.Controller.ENABLE_KEY == 0 || var65 < 0) {
                            var17 = false;
                        } else {
                            var17 = hxd.Key.isDown(var65);
                        }
                    } else {
                        var17 = true;
                    }
                    if (!var17) {
                        var var77: Int = parent2.get_bindings().third[rtInputAction559];
                        var87 = (parent2.mode & tool.Controller.ENABLE_KEY == 0 || var77 < 0 ? false : hxd.Key.isDown(var77));
                    } else {
                        var87 = true;
                    }
                } else {
                    var87 = true;
                }
            } else {
                var87 = false;
            }
        } else {
            var heroController2: tool.Controller.ControllerAccess = this.hero.controller;
            var rtInputAction2349: Int = 1;
            if (!heroController2.manualLock && !heroController2.parent.isLocked && (heroController2.parent.exclusiveId == null || heroController2.parent.exclusiveId == heroController2.id) && !(Sys.time() < heroController2.parent.suspendTimer)) {
                var parent3: tool.Controller = heroController2.parent;
                if (!parent3.padIsPressed(parent3.get_bindings().padA[rtInputAction2349]) && !parent3.padIsPressed(parent3.get_bindings().padB[rtInputAction2349]) && !parent3.padIsPressed(parent3.get_bindings().padC[rtInputAction2349])) {
                    var var133: Int = parent3.get_bindings().primary[rtInputAction2349];
                    var var143: Bool = (parent3.mode & tool.Controller.ENABLE_KEY == 0 || var133 < 0 ? false : hxd.Key.isPressed(var133));
                    var var157: Bool;
                    if (!var143) {
                        var var147: Int = parent3.get_bindings().secondary[rtInputAction2349];
                        if (parent3.mode & tool.Controller.ENABLE_KEY == 0 || var147 < 0) {
                            var157 = false;
                        } else {
                            var157 = hxd.Key.isPressed(var147);
                        }
                    } else {
                        var157 = true;
                    }
                    if (!var157) {
                        var var161: Int = parent3.get_bindings().third[rtInputAction2349];
                        var87 = (parent3.mode & tool.Controller.ENABLE_KEY == 0 || var161 < 0 ? false : hxd.Key.isPressed(var161));
                    } else {
                        var87 = true;
                    }
                } else {
                    var87 = true;
                }
            } else {
                var87 = false;
            }
        }
        if (!var87) {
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
        var var427: Float;
        var var469: Float;
        if (this.hero.inventory.hasEquipedAffix("BombDodge") && !this.cd.fastCheck.exists(746586112)) {
            var inf: { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; } = Data.affix.byId.get("BombDodge");
            var cd3: tool.Cooldown = this.cd;
            cd3._setF(746586112, cast(inf.props.coolDown, Float) * this.cd.baseFps, false);
            var g: en.Grenade = new en.Grenade(this.hero, 3.0);
            g.init();
            var gSpr: HSprite = g.spr;
            var rpLib: SpriteLib = null;
            var rpFrame = 0;
            var pivot2: SpritePivot;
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
                    pivot2 = gSpr.pivot;
                    pivot2.centerFactorX = gSpr.lib.defaultCenterX;
                    pivot2.centerFactorY = gSpr.lib.defaultCenterY;
                    pivot2.usingFactor = true;
                    pivot2.isUndefined = false;
                }
            }
            if ("alchemyGrenade" != gSpr.groupName) {
                gSpr.groupName = "alchemyGrenade";
            }
            var lib3: SpriteLib;
            var var44: FrameData;
            if (!gSpr.destroyed && gSpr.lib != null && gSpr.groupName != null) {
                lib3 = gSpr.lib;
                var groupName2: String = gSpr.groupName;
                var var40: LibGroup = (groupName2 == null ? lib3.currentGroup : lib3.groups.get(groupName2));
                gSpr.group = var40;
                var lib2: SpriteLib = gSpr.lib;
                var groupName3: String = gSpr.groupName;
                var var188: LibGroup = (groupName3 == null ? lib2.currentGroup : lib2.groups.get(groupName3));
                if (var188 == null) {
                    var44 = null;
                } else {
                    var44 = var188.frames[rpFrame];
                }
                gSpr.frameData = var44;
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
            var var104: tool.Team = hero4._team;
            e = var104.opponentsIterator.reset(var104);
        }
        while (e.hasNext()) {
            var e1: Entity = e.next();
            var var28: Bool;
            if (e1.canBeHitBy(g)) {
                var var111: Float;
                if (e1 == null) {
                    var111 = 99999.0;
                } else {
                    var var113: Float;
                    if (e1 == null) {
                        var113 = 99999.0;
                    } else {
                        var rpHalf = 0.020833333333333332;
                        var rpX = (g.cx + g.xr) - (e1.cx + e1.xr);
                        var rpY = (g.cy + g.yr - rpHalf * g.hei) - (e1.cy + e1.yr - rpHalf * e1.hei);
                        var113 = rpX * rpX + rpY * rpY;
                    }
                    var111 = Math.sqrt(var113);
                }
                var var144: { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; } = inf;
                var28 = var111 <= cast(var144.props.radius, Float);
            } else {
                var28 = false;
            }
            var var182: Bool;
            if (var28) {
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
                    var182 = g.sightCheckCase(e1.cx - 1, e1.cy, (null : Null<Int>)) || g.sightCheckCase(e1.cx + 1, e1.cy, (null : Null<Int>));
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
                            var182 = false;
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
                            var182 = tr0_var361;
                        }
                    } else {
                        var tr0_var598: Int = tr0_var95;
                        var tr0_var599: Int = tr0_var106;
                        var tr0_var600: Int = tr0_var115;
                        var tr0_var601: Int = tr0_var126;
                        var tr0_var61: ((Int, Int) -> Bool) = (tr0_rtFlag0 ? g.isPositionEmptyWithoutOneWay : g.isPositionEmpty);
                        if (!(tr0_var61(tr0_var95, tr0_var106) && tr0_var61(tr0_var115, tr0_var126))) {
                            var182 = false;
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
                            var182 = tr0_var626;
                        }
                    }
                }
            } else {
                var182 = false;
            }
            if (var182) {
                e1.bump((e1 == null ? g.dir : ((g.cx + g.xr) * 24.0 > (e1.cx + e1.xr) * 24.0 ? -1 : 1)) * 0.2, -0.1, null);
                var hero3: en.Hero = this.hero;
                var brutalityTier2: Int = hero3.brutalityTier;
                var survivalTier2: Int = hero3.survivalTier;
                var tacticTier2: Int = hero3.tacticTier;
                var var779: Int;
                if (tacticTier2 < survivalTier2) {
                    var779 = survivalTier2;
                } else {
                    var779 = tacticTier2;
                }
                var var780: en.Grenade = g;
                var var781: { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; } = inf;
                var propsPower: Dynamic = var781.props.power;
                var var784: Int;
                if (var779 < brutalityTier2) {
                    var784 = brutalityTier2;
                } else {
                    var784 = var779;
                }
                var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromHero(var780, propsPower, var784);
                a.breachBonus = -1.0;
                tool.atk.AttackUtils.hit(a, e1);
            }
        }
        return;
    };
        }
        if (this.hero.inventory.hasEquipedAffix("PoisonDodge") && this.hero.distToGroundCase() <= 3.0) {
            var inf1: { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; } = Data.affix.byId.get("PoisonDodge");
            var var279: pr.Level = this.hero._level;
            var var283: Int = this.hero.cx + -2;
            var groundY: Int = this.hero._level.map.getGroundY(this.hero.cx, this.hero.cy);
            var var303: Float = (cast((null : Null<Bool>), Bool) ? (0.8 + Math.random() * 0.19999999999999996) * (Std.random(2) * 2 - 1) : 0.8 + Math.random() * 0.19999999999999996);
            var hero5: en.Hero = this.hero;
            var brutalityTier3: Int = hero5.brutalityTier;
            var survivalTier3: Int = hero5.survivalTier;
            var tacticTier3: Int = hero5.tacticTier;
            var var60: Int = (tacticTier3 < survivalTier3 ? survivalTier3 : tacticTier3);
            var279.addAreaAffectS(var283, groundY, var303 * cast(inf1.props.aoeDuration, Float), 90, cast(inf1.props.duration, Float), Const.scaleHeroValueToTier(inf1.props.dps, (var60 < brutalityTier3 ? brutalityTier3 : var60)), null);
            var var321: pr.Level = this.hero._level;
            var var323: Int = this.hero.cx + -1;
            var groundY2: Int = this.hero._level.map.getGroundY(this.hero.cx, this.hero.cy);
            var var345: Float = (cast((null : Null<Bool>), Bool) ? (0.8 + Math.random() * 0.19999999999999996) * (Std.random(2) * 2 - 1) : 0.8 + Math.random() * 0.19999999999999996);
            var hero6: en.Hero = this.hero;
            var brutalityTier4: Int = hero6.brutalityTier;
            var survivalTier4: Int = hero6.survivalTier;
            var tacticTier4: Int = hero6.tacticTier;
            var var69: Int = (tacticTier4 < survivalTier4 ? survivalTier4 : tacticTier4);
            var321.addAreaAffectS(var323, groundY2, var345 * cast(inf1.props.aoeDuration, Float), 90, cast(inf1.props.duration, Float), Const.scaleHeroValueToTier(inf1.props.dps, (var69 < brutalityTier4 ? brutalityTier4 : var69)), null);
            var var363: pr.Level = this.hero._level;
            var heroCx: Int = this.hero.cx;
            var groundY3: Int = this.hero._level.map.getGroundY(this.hero.cx, this.hero.cy);
            var var385: Float = (cast((null : Null<Bool>), Bool) ? (0.8 + Math.random() * 0.19999999999999996) * (Std.random(2) * 2 - 1) : 0.8 + Math.random() * 0.19999999999999996);
            var hero7: en.Hero = this.hero;
            var brutalityTier5: Int = hero7.brutalityTier;
            var survivalTier5: Int = hero7.survivalTier;
            var tacticTier5: Int = hero7.tacticTier;
            var var78: Int = (tacticTier5 < survivalTier5 ? survivalTier5 : tacticTier5);
            var363.addAreaAffectS(heroCx, groundY3, var385 * cast(inf1.props.aoeDuration, Float), 90, cast(inf1.props.duration, Float), Const.scaleHeroValueToTier(inf1.props.dps, (var78 < brutalityTier5 ? brutalityTier5 : var78)), null);
            var var403: pr.Level = this.hero._level;
            var var405: Int = this.hero.cx + 1;
            var groundY4: Int = this.hero._level.map.getGroundY(this.hero.cx, this.hero.cy);
            if (cast((null : Null<Bool>), Bool)) {
                var427 = (0.8 + Math.random() * 0.19999999999999996) * (Std.random(2) * 2 - 1);
            } else {
                var427 = 0.8 + Math.random() * 0.19999999999999996;
            }
            var hero8: en.Hero = this.hero;
            var brutalityTier6: Int = hero8.brutalityTier;
            var survivalTier6: Int = hero8.survivalTier;
            var tacticTier6: Int = hero8.tacticTier;
            var var87: Int = (tacticTier6 < survivalTier6 ? survivalTier6 : tacticTier6);
            var403.addAreaAffectS(var405, groundY4, var427 * cast(inf1.props.aoeDuration, Float), 90, cast(inf1.props.duration, Float), Const.scaleHeroValueToTier(inf1.props.dps, (var87 < brutalityTier6 ? brutalityTier6 : var87)), null);
            var var445: pr.Level = this.hero._level;
            var var447: Int = this.hero.cx + 2;
            var groundY5: Int = this.hero._level.map.getGroundY(this.hero.cx, this.hero.cy);
            if (cast((null : Null<Bool>), Bool)) {
                var469 = (0.8 + Math.random() * 0.19999999999999996) * (Std.random(2) * 2 - 1);
            } else {
                var469 = 0.8 + Math.random() * 0.19999999999999996;
            }
            var hero9: en.Hero = this.hero;
            var brutalityTier7: Int = hero9.brutalityTier;
            var survivalTier7: Int = hero9.survivalTier;
            var tacticTier7: Int = hero9.tacticTier;
            var var95: Int = (tacticTier7 < survivalTier7 ? survivalTier7 : tacticTier7);
            var445.addAreaAffectS(var447, groundY5, var469 * cast(inf1.props.aoeDuration, Float), 90, cast(inf1.props.duration, Float), Const.scaleHeroValueToTier(inf1.props.dps, (var95 < brutalityTier7 ? brutalityTier7 : var95)), null);
        }
        if (this.hero.inventory.hasItem("P_Caltrops")) {
            var info: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; } = Data.item.byId.get("P_Caltrops");
            var count: Null<Int> = info.commonProps.ammo;
            var delay: Float = this.duration / cast(count, Int);
            var map3: LevelMap = this.hero._level.map;
            var var506: Int = this.hero.cx - this.hero.dir;
            var heroCy2: Int = this.hero.cy;
            var posx: Int = (map3.hasColl(var506, heroCy2) ? this.hero.cx : this.hero.cx - this.hero.dir);
            (new en.Caltrop(this.hero, posx, this.hero.cy, info.props.power, cast(info.props.duration, Float), cast(info.props.power2, Int))).init();
            for (i in 1...count) {
                this.hero.delayer.addS(null, () -> {
        var map2: LevelMap = this.hero._level.map;
        var var27: Int = this.hero.cx - this.hero.dir;
        var heroCy: Int = this.hero.cy;
        var posx: Int = (map2.hasColl(var27, heroCy) ? this.hero.cx : this.hero.cx - this.hero.dir);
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
        var var20: Bool = this.cd._hasSetF(740294656, 0.5 * this.cd.baseFps, false);
        var playFX: Bool = !var20;
        if (playFX) {
            this.hero._level.lAudio.playEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/gpfeedback/perk_perfectdodge.wav", hxd.res.Sound); }) : hxd.res.Sound), null, null, null);
        }
        var duration: Null<Float>;
        if (this.hero.inventory.hasItem("P_DodgeHeal")) {
            duration = (cast Data.item.byId.get("P_DodgeHeal") : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }).props.duration;
            this.hero.setAffectS(41, cast(duration, Float));
            if (playFX) {
                this.hero._level.lAudio.playEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/gpfeedback/perk_perfectdodge_frenzy.wav", hxd.res.Sound); }) : hxd.res.Sound), null, null, null);
            }
        }
        if (this.hero.inventory.hasItem("P_DodgeSlow")) {
            var inf: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; } = Data.item.byId.get("P_DodgeSlow");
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
                var var223: tool.Team;
                var223 = hero6._team;
                e = var223.opponentsIterator.reset(var223);
            }
            while (e.hasNext()) {
                var e1: Entity;
                e1 = e.next();
                var var55: Bool;
                if (e1.life > 0 && !e1.destroyed && Std.is(e1, en.Mob)) {
                    var hero7: en.Hero;
                    hero7 = this.hero;
                    var var232: Float;
                    if (e1 == null) {
                        var232 = 99999.0;
                    } else {
                        var var234: Float;
                        if (e1 == null) {
                            var234 = 99999.0;
                        } else {
                            var k: Float = 0.020833333333333332;
                            var dx: Float = hero7.cx + hero7.xr - (e1.cx + e1.xr);
                            var dy: Float = hero7.cy + hero7.yr - k * hero7.hei - (e1.cy + e1.yr - k * e1.hei);
                            var234 = dx * dx + dy * dy;
                        }
                        var232 = Math.sqrt(var234);
                    }
                    var55 = var232 <= cast(inf.props.range, Float);
                } else {
                    var55 = false;
                }
                if (var55) {
                    var propsDuration: Null<Float>;
                    propsDuration = inf.props.duration;
                    var var56: libs.Rand;
                    var56 = null;
                    var var262: Bool;
                    var262 = false;
                    var var264: Float = Cdb.toFloat(propsDuration);
                    var tierDuration: Float = Const.scaleValueToTier(var264, this.hero.getRelevantPerkTier(inf.id), cast(inf.commonProps.customScaling, Float));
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

    public override function getCLID(): Int {
        return tool.mainSkills.Dodge.__clid;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.dodgeHold = false;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
    }
}
