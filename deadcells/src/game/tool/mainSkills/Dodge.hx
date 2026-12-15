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
        var cd2: tool.Cooldown;
        var var51: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        if (this.canUse() && this.hero.controlsLocked() && !this.hero.weaponsManager.tryToCancelCharge(false)) {
            if (!this.hero._level.game.hasCinematic()) {
                if (this.hero.affects[8].length <= 0) {
                    if (this.hero.affects[23].length <= 0 && (pr.Level.inlineL41(this.hero._level.entitiesByClass, 17969) : Array<Dynamic>).length == 0) {
                        cd2 = this.cd;
                        var51 = Math.ffloor(0.3 * this.cd.baseFps * 1000.0) / 1000.0;
                        get2 = cd2.fastCheck.get(744488960);
                        if (get2 == null || !(var51 < get2.frames) || !false) {
                            if (var51 <= 0.0 && get2 != null) {
                                if (get2 != null) {
                                    cd2.cdList.remove(get2);
                                    get2.frames = 0.0;
                                    cd2.fastCheck.remove(get2.k);
                                }
                            } else {
                                if (get2 != null) {
                                    get2.frames = var51;
                                } else {
                                    cdInst = new tool.Cooldown.CdInst(744488960, var51);
                                    cd2.fastCheck.set(744488960, cdInst);
                                    cd2.cdList.push(cdInst);
                                }
                            }
                        }
                    }
                }
            }
        } else {
            return super.prepare();
        }
        return false;
    }

    public override function isUsingInputs(): Bool {
        var parent2: tool.Controller;
        var var53: Int;
        var var61: Bool;
        var var65: Int;
        var var17: Bool;
        var var77: Int;
        var var19: Bool;
        var var87: Bool;
        var parent3: tool.Controller;
        var var133: Int;
        var var143: Bool;
        var var147: Int;
        var var157: Bool;
        var var161: Int;
        var var171: Bool;
        if (!super.isEnabled()) {
            return false;
        }
        if (this.dodgeHold) {
            var heroController: tool.Controller.ControllerAccess = this.hero.controller;
            if (!heroController.manualLock && !heroController.parent.isLocked && (heroController.parent.exclusiveId == null || heroController.parent.exclusiveId == heroController.id) && !(Sys.time() < heroController.parent.suspendTimer)) {
                parent2 = heroController.parent;
                if (!parent2.padIsDown(parent2.get_bindings().padA[1]) && !parent2.padIsDown(parent2.get_bindings().padB[1]) && !parent2.padIsDown(parent2.get_bindings().padC[1])) {
                    var53 = parent2.get_bindings().primary[1];
                    if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var53 >= 0) {
                        var61 = hxd.Key.isDown(var53);
                    } else {
                        var61 = false;
                    }
                    if (!var61) {
                        var65 = parent2.get_bindings().secondary[1];
                        if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var65 >= 0) {
                            var17 = hxd.Key.isDown(var65);
                        } else {
                            var17 = false;
                        }
                    } else {
                        var17 = true;
                    }
                    if (!var17) {
                        var77 = parent2.get_bindings().third[1];
                        if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var77 >= 0) {
                            var19 = hxd.Key.isDown(var77);
                        } else {
                            var19 = false;
                        }
                        var87 = var19;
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
            if (!heroController2.manualLock && !heroController2.parent.isLocked && (heroController2.parent.exclusiveId == null || heroController2.parent.exclusiveId == heroController2.id) && !(Sys.time() < heroController2.parent.suspendTimer)) {
                parent3 = heroController2.parent;
                if (!parent3.padIsPressed(parent3.get_bindings().padA[1]) && !parent3.padIsPressed(parent3.get_bindings().padB[1]) && !parent3.padIsPressed(parent3.get_bindings().padC[1])) {
                    var133 = parent3.get_bindings().primary[1];
                    if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var133 >= 0) {
                        var143 = hxd.Key.isPressed(var133);
                    } else {
                        var143 = false;
                    }
                    if (!var143) {
                        var147 = parent3.get_bindings().secondary[1];
                        if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var147 >= 0) {
                            var157 = hxd.Key.isPressed(var147);
                        } else {
                            var157 = false;
                        }
                    } else {
                        var157 = true;
                    }
                    if (!var157) {
                        var161 = parent3.get_bindings().third[1];
                        if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var161 >= 0) {
                            var171 = hxd.Key.isPressed(var161);
                        } else {
                            var171 = false;
                        }
                        var87 = var171;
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
        var cdInst: tool.Cooldown.CdInst;
        var pivot2: SpritePivot;
        var lib3: SpriteLib;
        var groupName2: String;
        var var40: LibGroup;
        var lib2: SpriteLib;
        var groupName3: String;
        var var188: LibGroup;
        var var44: FrameData;
        var cdInst2: tool.Cooldown.CdInst;
        var var303: Float;
        var var60: Int;
        var var65: Int;
        var var345: Float;
        var var69: Int;
        var var74: Int;
        var var385: Float;
        var var78: Int;
        var var83: Int;
        var var427: Float;
        var var87: Int;
        var var92: Int;
        var var469: Float;
        var var95: Int;
        var var98: Int;
        var posx: Int;
        var cd2: tool.Cooldown = this.cd;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(744488960);
        if (get2 != null) {
            cd2.cdList.remove(get2);
            get2.frames = 0.0;
            cd2.fastCheck.remove(get2.k);
        }
        (new en.PerfectDodgeCollision(this, this.hero._level, this.hero.cx, this.hero.cy, this.hero, cast(this.skillInfos.props.duration2, Float))).init();
        this.hero.setAffectS(3, this.duration);
        this.hero.weaponsManager.cancelWeaponsAnticipation();
        this.hero.interruptHeroSkills();
        if (this.hero.inventory.hasEquipedAffix("BombDodge") && !this.cd.fastCheck.exists(746586112)) {
            var inf: { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; } = Data.affix.byId.get("BombDodge");
            var cd3: tool.Cooldown = this.cd;
            var var138: Float = Math.ffloor(cast(inf.props.coolDown, Float) * this.cd.baseFps * 1000.0) / 1000.0;
            var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(746586112);
            if (get3 == null || !(var138 < get3.frames) || !false) {
                if (var138 <= 0.0 && get3 != null) {
                    if (get3 != null) {
                        cd3.cdList.remove(get3);
                        get3.frames = 0.0;
                        cd3.fastCheck.remove(get3.k);
                    }
                } else {
                    if (get3 != null) {
                        get3.frames = var138;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(746586112, var138);
                        cd3.fastCheck.set(746586112, cdInst);
                        cd3.cdList.push(cdInst);
                    }
                }
            }
            var g: en.Grenade = new en.Grenade(this.hero, 3.0);
            g.init();
            var gSpr: HSprite = g.spr;
            if (null != null) {
                if (null.pages == null || null.pages.length == 0) {
                    throw "sprite sheet has no backing texture, please generate one";
                }
                if (gSpr.allocated && gSpr.lib != null) {
                    gSpr.lib.removeChild(gSpr);
                }
                gSpr.lib = null;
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
            if (gSpr.groupName != "alchemyGrenade") {
                gSpr.groupName = "alchemyGrenade";
            }
            if (!gSpr.destroyed && gSpr.lib != null && gSpr.groupName != null) {
                lib3 = gSpr.lib;
                groupName2 = gSpr.groupName;
                if (groupName2 == null) {
                    var40 = lib3.currentGroup;
                } else {
                    var40 = lib3.groups.get(groupName2);
                }
                gSpr.group = var40;
                lib2 = gSpr.lib;
                groupName3 = gSpr.groupName;
                if (groupName3 == null) {
                    var188 = lib2.currentGroup;
                } else {
                    var188 = lib2.groups.get(groupName3);
                }
                if (var188 == null) {
                    var44 = null;
                } else {
                    var44 = var188.frames[0];
                }
                gSpr.frameData = var44;
                if (gSpr.frameData == null) {
                    throw 'Unknown frame: ${gSpr.groupName}(${0})';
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
                gSpr.setFrame(0);
            } else {
                gSpr.setEmptyTexture();
            }
            g.isMinorGrenade = true;
            g.throwFree(-this.hero.dir * 0.05, -0.15);
            g.color = 13674063;
            var gCd: tool.Cooldown = g.cd;
            var var245: Float = Math.ffloor(cast(inf.props.duration, Float) * g.cd.baseFps * 1000.0) / 1000.0;
            var get4: tool.Cooldown.CdInst = gCd.fastCheck.get(369098752);
            if (get4 == null || !(var245 < get4.frames) || !false) {
                if (var245 <= 0.0 && get4 != null) {
                    if (get4 != null) {
                        gCd.cdList.remove(get4);
                        get4.frames = 0.0;
                        gCd.fastCheck.remove(get4.k);
                    }
                } else {
                    if (get4 != null) {
                        get4.frames = var245;
                    } else {
                        cdInst2 = new tool.Cooldown.CdInst(369098752, var245);
                        gCd.fastCheck.set(369098752, cdInst2);
                        gCd.cdList.push(cdInst2);
                    }
                }
            }
            g.onTrigger = () -> {
        var e: tool.Team.TeamIterator;
        var var111: Float;
        var var113: Float;
        var var115: en.Grenade;
        var cx2: Int;
        var cx3: Float;
        var var118: en.Grenade;
        var xr2: Float;
        var var119: Float;
        var e1Cx: Int;
        var e1Cx2: Float;
        var e1Xr: Float;
        var var123: Float;
        var var124: en.Grenade;
        var cy2: Int;
        var cy3: Float;
        var var127: en.Grenade;
        var yr2: Float;
        var var129: Float;
        var var130: en.Grenade;
        var hei2: Float;
        var var132: Float;
        var e1Cy2: Int;
        var e1Cy3: Float;
        var e1Yr: Float;
        var var136: Float;
        var e1Hei: Float;
        var var139: Float;
        var var28: Bool;
        var var34: Bool;
        var var32: LevelMap;
        var e1Cx3: Int;
        var e1Cy: Int;
        var wid2: Int;
        var var168: en.Grenade;
        var e1Cx4: Int;
        var pivot2: Int;
        var e1Cy4: Int;
        var sightCheckCase2: Bool;
        var var173: en.Grenade;
        var e1Cx5: Int;
        var var176: Int;
        var e1Cy5: Int;
        var var181: Bool;
        var var182: Bool;
        var lib3: en.Grenade;
        var cx4: Int;
        var cx5: Float;
        var var186: en.Grenade;
        var xr3: Float;
        var var193: Int;
        var var194: en.Grenade;
        var cy4: Int;
        var cy5: Float;
        var var197: en.Grenade;
        var yr3: Float;
        var var201: Float;
        var var202: en.Grenade;
        var hei3: Float;
        var var209: Int;
        var e1Cx6: Int;
        var e1Cx7: Float;
        var e1Xr2: Float;
        var var218: Int;
        var e1Cy6: Int;
        var e1Cy7: Float;
        var e1Yr2: Float;
        var var224: Float;
        var e1Hei2: Float;
        var var231: Int;
        var var232: Int;
        var var44: Int;
        var var45: Int;
        var var46: Int;
        var gCd: LevelMap;
        var wid3: Int;
        var var253: Bool;
        var wid5: Int;
        var var37: LevelMap;
        var var52: Bool;
        var var320: LevelMap;
        var var322: Int;
        var wid6: Int;
        var var325: Int;
        var var55: Bool;
        var var56: SpotFlags;
        var groundY2: Int;
        var var336: LevelMap;
        var wid7: Int;
        var var358: Bool;
        var wid8: Int;
        var var50: LevelMap;
        var var58: Bool;
        var var427: LevelMap;
        var var429: Int;
        var wid9: Int;
        var hero8: Int;
        var tacticTier3: Bool;
        var var437: SpotFlags;
        var propsDuration4: Int;
        var var446: Bool;
        var var449: Int;
        var var450: Int;
        var var452: Int;
        var groundY5: Int;
        var var455: Bool;
        var var456: Int;
        var var457: Int;
        var var458: Int;
        var var459: Int;
        var var461: Int;
        var var465: Int;
        var var63: Int;
        var var64: Int;
        var var466: Bool;
        var tacticTier4: Int;
        var var469: LevelMap;
        var wid4: Int;
        var var488: Bool;
        var wid10: Int;
        var var502: LevelMap;
        var var72: Bool;
        var var556: LevelMap;
        var var558: Int;
        var wid11: Int;
        var var561: Int;
        var var74: Bool;
        var var566: SpotFlags;
        var var570: Int;
        var var576: Int;
        var var582: Int;
        var var585: LevelMap;
        var wid12: Int;
        var var607: Bool;
        var wid13: Int;
        var var621: LevelMap;
        var var676: Bool;
        var var678: LevelMap;
        var var680: Int;
        var wid14: Int;
        var var683: Int;
        var var686: Bool;
        var var689: SpotFlags;
        var var693: Int;
        var var699: Int;
        var var703: Int;
        var var704: Int;
        var var705: Int;
        var var706: Int;
        var tacticTier5: ((Int, Int) -> Bool);
        var var712: Int;
        var var713: Int;
        var var715: Int;
        var var717: Int;
        var var718: Bool;
        var var719: Int;
        var var720: Int;
        var var721: Int;
        var var722: Int;
        var var726: Int;
        var var730: Int;
        var var731: Int;
        var var732: Int;
        var var733: Bool;
        var var736: Int;
        var var740: Int;
        var var746: Int;
        var var750: Int;
        var var756: Int;
        var var757: en.Grenade;
        var cx6: Int;
        var cx7: Float;
        var var760: en.Grenade;
        var xr4: Float;
        var var762: Float;
        var e1Cx8: Int;
        var e1Cx9: Float;
        var e1Xr3: Float;
        var var779: Int;
        var var784: Int;
        var hero2: en.Hero = this.hero;
        if (hero2.destroyed) {
            return;
        }
        this.hero._level.fx.minorDeflagration((g.cx + g.xr) * 24.0, (g.cy + g.yr) * 24.0 - g.hei * 0.5, cast(inf.props.radius, Float) * 24.0, cast(g.color, Int), 0.3);
        var hero4: en.Hero = this.hero;
        if (hero4._team == null) {
            e = null;
        } else {
            var var104: tool.Team = hero4._team;
            e = var104.opponentsIterator.reset(var104);
        }
        while (e.hasNext()) {
            var e1: Entity = e.next();
            if (e1.canBeHitBy(g)) {
                if (e1 == null) {
                    var111 = 99999.0;
                } else {
                    if (e1 == null) {
                        var113 = 99999.0;
                    } else {
                        var115 = g;
                        cx2 = var115.cx;
                        cx3 = var115.cx;
                        var118 = g;
                        xr2 = var118.xr;
                        var119 = cx3 + var118.xr;
                        e1Cx = e1.cx;
                        e1Cx2 = e1.cx;
                        e1Xr = e1.xr;
                        var123 = var119 - (e1Cx2 + e1.xr);
                        var124 = g;
                        cy2 = var124.cy;
                        cy3 = var124.cy;
                        var127 = g;
                        yr2 = var127.yr;
                        var129 = cy3 + var127.yr;
                        var130 = g;
                        hei2 = var130.hei;
                        var132 = var129 - 0.020833333333333332 * var130.hei;
                        e1Cy2 = e1.cy;
                        e1Cy3 = e1.cy;
                        e1Yr = e1.yr;
                        var136 = e1Cy3 + e1.yr;
                        e1Hei = e1.hei;
                        var139 = var132 - (var136 - 0.020833333333333332 * e1.hei);
                        var113 = var123 * var123 + var139 * var139;
                    }
                    var111 = Math.sqrt(var113);
                }
                var var144: { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; } = inf;
                var props2: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; } = var144.props;
                var28 = var111 <= cast(var144.props.radius, Float);
            } else {
                var28 = false;
            }
            if (var28) {
                var var23: Entity = g;
                if (!Std.is(e1, en.inter.Door) && !Std.is(e1, en.active.EtheralDoorSocle)) {
                    var34 = false;
                } else {
                    if (g._level == null) {
                        var32 = null;
                    } else {
                        var32 = g._level.map;
                    }
                    e1Cx3 = e1.cx;
                    e1Cy = e1.cy;
                    if (e1Cx3 >= 0 && e1Cx3 < var32.wid && e1Cy >= 0 && e1Cy < var32.hei) {
                        wid2 = var32.wid;
                        var34 = var32.collisions[e1Cx3 + e1Cy * var32.wid] & 1 != 0;
                    } else {
                        var34 = true;
                    }
                }
                if (var34) {
                    var168 = g;
                    e1Cx4 = e1.cx;
                    pivot2 = e1.cx - 1;
                    e1Cy4 = e1.cy;
                    sightCheckCase2 = var168.sightCheckCase(pivot2, e1.cy, false, null);
                    if (!sightCheckCase2) {
                        var173 = g;
                        e1Cx5 = e1.cx;
                        var176 = e1.cx + 1;
                        e1Cy5 = e1.cy;
                        var181 = var173.sightCheckCase(var176, e1.cy, false, null);
                    } else {
                        var181 = true;
                    }
                    var182 = var181;
                } else {
                    lib3 = g;
                    cx4 = lib3.cx;
                    cx5 = lib3.cx;
                    var186 = g;
                    xr3 = var186.xr;
                    var193 = Std.int((cx5 + var186.xr) * 24.0 / 24.0);
                    var194 = g;
                    cy4 = var194.cy;
                    cy5 = var194.cy;
                    var197 = g;
                    yr3 = var197.yr;
                    var201 = (cy5 + var197.yr) * 24.0;
                    var202 = g;
                    hei3 = var202.hei;
                    var209 = Std.int((var201 - var202.hei * 0.5) / 24.0);
                    e1Cx6 = e1.cx;
                    e1Cx7 = e1.cx;
                    e1Xr2 = e1.xr;
                    var218 = Std.int((e1Cx7 + e1.xr) * 24.0 / 24.0);
                    e1Cy6 = e1.cy;
                    e1Cy7 = e1.cy;
                    e1Yr2 = e1.yr;
                    var224 = (e1Cy7 + e1.yr) * 24.0;
                    e1Hei2 = e1.hei;
                    var231 = Std.int((var224 - e1.hei * 0.5) / 24.0);
                    if (null != null) {
                        var232 = var193;
                        var44 = var209;
                        var45 = var218;
                        var46 = var231;
                        if (var23._level == null) {
                            gCd = null;
                        } else {
                            gCd = var23._level.map;
                        }
                        if (var193 >= 0 && var193 < gCd.wid && var209 >= 0 && var209 < gCd.hei) {
                            if (var193 >= 0 && var193 < gCd.wid && var209 >= 0 && var209 < gCd.hei) {
                                wid3 = gCd.wid;
                                var253 = gCd.collisions[var193 + var209 * gCd.wid] & 1 != 0;
                            } else {
                                var253 = true;
                            }
                            if (var253) {
                                wid5 = gCd.wid;
                                if (gCd.collisions[var193 + var209 * gCd.wid] & 4 == 0) {
                                    if (false) {
                                        if (var23._level == null) {
                                            var37 = null;
                                        } else {
                                            var37 = var23._level.map;
                                        }
                                        if (var193 >= 0 && var193 < var37.wid && var209 >= 0 && var209 < var37.hei) {
                                            if (var37.collisions[var193 + var209 * var37.wid] & 8 != 0) {
                                                if (var193 < 0 || var193 >= var37.wid || var209 + 1 < 0 || var209 + 1 >= var37.hei || var37.collisions[var193 + (var209 + 1) * var37.wid] & 1 != 0) {
                                                    var52 = var193 >= 0 && var193 < var37.wid && var209 - 1 >= 0 && var209 - 1 < var37.hei && var37.collisions[var193 + (var209 - 1) * var37.wid] & 512 != 0;
                                                } else {
                                                    var52 = true;
                                                }
                                            } else {
                                                var52 = false;
                                            }
                                        } else {
                                            var52 = false;
                                        }
                                    } else {
                                        var52 = false;
                                    }
                                } else {
                                    var52 = true;
                                }
                            } else {
                                var52 = true;
                            }
                        } else {
                            if (false) {
                                if (var23._level == null) {
                                    var37 = null;
                                } else {
                                    var37 = var23._level.map;
                                }
                                if (var193 >= 0 && var193 < var37.wid && var209 >= 0 && var209 < var37.hei) {
                                    if (var37.collisions[var193 + var209 * var37.wid] & 8 != 0) {
                                        if (var193 < 0 || var193 >= var37.wid || var209 + 1 < 0 || var209 + 1 >= var37.hei || var37.collisions[var193 + (var209 + 1) * var37.wid] & 1 != 0) {
                                            var52 = var193 >= 0 && var193 < var37.wid && var209 - 1 >= 0 && var209 - 1 < var37.hei && var37.collisions[var193 + (var209 - 1) * var37.wid] & 512 != 0;
                                        } else {
                                            var52 = true;
                                        }
                                    } else {
                                        var52 = false;
                                    }
                                } else {
                                    var52 = false;
                                }
                            } else {
                                var52 = false;
                            }
                        }
                        if (!var52) {
                            if (var23._level == null) {
                                var320 = null;
                            } else {
                                var320 = var23._level.map;
                            }
                            var322 = cast(null, Int);
                            wid6 = var320.wid;
                            var325 = var193 + var209 * var320.wid;
                            if (var325 >= var320.fastSpots.length) {
                                var55 = false;
                            } else {
                                var56 = var320.fastSpots[var325];
                                if (var56 != null) {
                                    if (var322 > 31) {
                                        groundY2 = var56.high;
                                    } else {
                                        groundY2 = var56.low;
                                    }
                                    var55 = groundY2 & 1 << var322 != 0;
                                } else {
                                    var55 = false;
                                }
                            }
                        } else {
                            var55 = true;
                        }
                        if (var55) {
                            if (var23._level == null) {
                                var336 = null;
                            } else {
                                var336 = var23._level.map;
                            }
                            if (var218 >= 0 && var218 < var336.wid && var231 >= 0 && var231 < var336.hei) {
                                if (var218 >= 0 && var218 < var336.wid && var231 >= 0 && var231 < var336.hei) {
                                    wid7 = var336.wid;
                                    var358 = var336.collisions[var218 + var231 * var336.wid] & 1 != 0;
                                } else {
                                    var358 = true;
                                }
                                if (var358) {
                                    wid8 = var336.wid;
                                    if (var336.collisions[var218 + var231 * var336.wid] & 4 == 0) {
                                        if (false) {
                                            if (var23._level == null) {
                                                var50 = null;
                                            } else {
                                                var50 = var23._level.map;
                                            }
                                            if (var218 >= 0 && var218 < var50.wid && var231 >= 0 && var231 < var50.hei) {
                                                if (var50.collisions[var218 + var231 * var50.wid] & 8 != 0) {
                                                    if (var218 < 0 || var218 >= var50.wid || var231 + 1 < 0 || var231 + 1 >= var50.hei || var50.collisions[var218 + (var231 + 1) * var50.wid] & 1 != 0) {
                                                        var58 = var218 >= 0 && var218 < var50.wid && var231 - 1 >= 0 && var231 - 1 < var50.hei && var50.collisions[var218 + (var231 - 1) * var50.wid] & 512 != 0;
                                                    } else {
                                                        var58 = true;
                                                    }
                                                } else {
                                                    var58 = false;
                                                }
                                            } else {
                                                var58 = false;
                                            }
                                        } else {
                                            var58 = false;
                                        }
                                    } else {
                                        var58 = true;
                                    }
                                } else {
                                    var58 = true;
                                }
                            } else {
                                if (false) {
                                    if (var23._level == null) {
                                        var50 = null;
                                    } else {
                                        var50 = var23._level.map;
                                    }
                                    if (var218 >= 0 && var218 < var50.wid && var231 >= 0 && var231 < var50.hei) {
                                        if (var50.collisions[var218 + var231 * var50.wid] & 8 != 0) {
                                            if (var218 < 0 || var218 >= var50.wid || var231 + 1 < 0 || var231 + 1 >= var50.hei || var50.collisions[var218 + (var231 + 1) * var50.wid] & 1 != 0) {
                                                var58 = var218 >= 0 && var218 < var50.wid && var231 - 1 >= 0 && var231 - 1 < var50.hei && var50.collisions[var218 + (var231 - 1) * var50.wid] & 512 != 0;
                                            } else {
                                                var58 = true;
                                            }
                                        } else {
                                            var58 = false;
                                        }
                                    } else {
                                        var58 = false;
                                    }
                                } else {
                                    var58 = false;
                                }
                            }
                            if (!var58) {
                                if (var23._level == null) {
                                    var427 = null;
                                } else {
                                    var427 = var23._level.map;
                                }
                                var429 = cast(null, Int);
                                wid9 = var427.wid;
                                hero8 = var218 + var231 * var427.wid;
                                if (hero8 >= var427.fastSpots.length) {
                                    tacticTier3 = false;
                                } else {
                                    var437 = var427.fastSpots[hero8];
                                    if (var437 != null) {
                                        if (var429 > 31) {
                                            propsDuration4 = var437.high;
                                        } else {
                                            propsDuration4 = var437.low;
                                        }
                                        tacticTier3 = propsDuration4 & 1 << var429 != 0;
                                    } else {
                                        tacticTier3 = false;
                                    }
                                }
                            } else {
                                tacticTier3 = true;
                            }
                            var446 = !tacticTier3;
                        } else {
                            var446 = true;
                        }
                        if (var446) {
                            var182 = false;
                        } else {
                            var449 = var231 - var209;
                            var450 = var218 - var193;
                            var452 = (var449 < 0 ? -var449 : var449);
                            groundY5 = (var450 < 0 ? -var450 : var450);
                            var455 = var452 > groundY5;
                            if (var452 > groundY5) {
                                var232 = var209;
                                var44 = var193;
                                var45 = var231;
                                var46 = var218;
                            }
                            if (var45 < var232) {
                                var456 = var232;
                                var232 = var45;
                                var45 = var456;
                                var457 = var44;
                                var44 = var46;
                                var46 = var457;
                            }
                            var458 = var45 - var232;
                            var459 = var46 - var44;
                            var461 = Math.floor((var46 - var44 < 0 ? -var459 : var459));
                            var465 = Math.floor(var458 / 2.0);
                            var63 = var44;
                            var64 = (var44 < var46 ? 1 : -1);
                            var466 = true;
                            if (var455) {
                                tacticTier4 = var45 + 1;
                                for (var467 in var232...tacticTier4) {
                                    if (var23._level == null) {
                                        var469 = null;
                                    } else {
                                        var469 = var23._level.map;
                                    }
                                    if (var63 >= 0 && var63 < var469.wid && var467 >= 0 && var467 < var469.hei) {
                                        if (var63 >= 0 && var63 < var469.wid && var467 >= 0 && var467 < var469.hei) {
                                            wid4 = var469.wid;
                                            var488 = var469.collisions[var63 + var467 * var469.wid] & 1 != 0;
                                        } else {
                                            var488 = true;
                                        }
                                        if (var488) {
                                            wid10 = var469.wid;
                                            if (var469.collisions[var63 + var467 * var469.wid] & 4 == 0) {
                                                if (false) {
                                                    if (var23._level == null) {
                                                        var502 = null;
                                                    } else {
                                                        var502 = var23._level.map;
                                                    }
                                                    if (var63 >= 0 && var63 < var502.wid && var467 >= 0 && var467 < var502.hei) {
                                                        if (var502.collisions[var63 + var467 * var502.wid] & 8 != 0) {
                                                            if (var63 < 0 || var63 >= var502.wid || var467 + 1 < 0 || var467 + 1 >= var502.hei || var502.collisions[var63 + (var467 + 1) * var502.wid] & 1 != 0) {
                                                                var72 = var63 >= 0 && var63 < var502.wid && var467 - 1 >= 0 && var467 - 1 < var502.hei && var502.collisions[var63 + (var467 - 1) * var502.wid] & 512 != 0;
                                                            } else {
                                                                var72 = true;
                                                            }
                                                        } else {
                                                            var72 = false;
                                                        }
                                                    } else {
                                                        var72 = false;
                                                    }
                                                } else {
                                                    var72 = false;
                                                }
                                            } else {
                                                var72 = true;
                                            }
                                        } else {
                                            var72 = true;
                                        }
                                    } else {
                                        if (false) {
                                            if (var23._level == null) {
                                                var502 = null;
                                            } else {
                                                var502 = var23._level.map;
                                            }
                                            if (var63 >= 0 && var63 < var502.wid && var467 >= 0 && var467 < var502.hei) {
                                                if (var502.collisions[var63 + var467 * var502.wid] & 8 != 0) {
                                                    if (var63 < 0 || var63 >= var502.wid || var467 + 1 < 0 || var467 + 1 >= var502.hei || var502.collisions[var63 + (var467 + 1) * var502.wid] & 1 != 0) {
                                                        var72 = var63 >= 0 && var63 < var502.wid && var467 - 1 >= 0 && var467 - 1 < var502.hei && var502.collisions[var63 + (var467 - 1) * var502.wid] & 512 != 0;
                                                    } else {
                                                        var72 = true;
                                                    }
                                                } else {
                                                    var72 = false;
                                                }
                                            } else {
                                                var72 = false;
                                            }
                                        } else {
                                            var72 = false;
                                        }
                                    }
                                    if (!var72) {
                                        if (var23._level == null) {
                                            var556 = null;
                                        } else {
                                            var556 = var23._level.map;
                                        }
                                        var558 = cast(null, Int);
                                        wid11 = var556.wid;
                                        var561 = var63 + var467 * var556.wid;
                                        if (var561 >= var556.fastSpots.length) {
                                            var74 = false;
                                        } else {
                                            var566 = var556.fastSpots[var561];
                                            if (var566 != null) {
                                                if (var558 > 31) {
                                                    var570 = var566.high;
                                                } else {
                                                    var570 = var566.low;
                                                }
                                                var74 = var570 & 1 << var558 != 0;
                                            } else {
                                                var74 = false;
                                            }
                                        }
                                    } else {
                                        var74 = true;
                                    }
                                    if (!var74) {
                                        var466 = false;
                                        break;
                                    }
                                    var576 = var465 - var461;
                                    var465 = var576;
                                    if (var576 < 0) {
                                        var63 += var64;
                                        var465 += var458;
                                    }
                                }
                            } else {
                                var582 = var45 + 1;
                                for (var583 in var232...var582) {
                                    if (var23._level == null) {
                                        var585 = null;
                                    } else {
                                        var585 = var23._level.map;
                                    }
                                    if (var583 >= 0 && var583 < var585.wid && var63 >= 0 && var63 < var585.hei) {
                                        if (var583 >= 0 && var583 < var585.wid && var63 >= 0 && var63 < var585.hei) {
                                            wid12 = var585.wid;
                                            var607 = var585.collisions[var583 + var63 * var585.wid] & 1 != 0;
                                        } else {
                                            var607 = true;
                                        }
                                        if (var607) {
                                            wid13 = var585.wid;
                                            if (var585.collisions[var583 + var63 * var585.wid] & 4 == 0) {
                                                if (false) {
                                                    if (var23._level == null) {
                                                        var621 = null;
                                                    } else {
                                                        var621 = var23._level.map;
                                                    }
                                                    if (var583 >= 0 && var583 < var621.wid && var63 >= 0 && var63 < var621.hei) {
                                                        if (var621.collisions[var583 + var63 * var621.wid] & 8 != 0) {
                                                            if (var583 < 0 || var583 >= var621.wid || var63 + 1 < 0 || var63 + 1 >= var621.hei || var621.collisions[var583 + (var63 + 1) * var621.wid] & 1 != 0) {
                                                                var676 = var583 >= 0 && var583 < var621.wid && var63 - 1 >= 0 && var63 - 1 < var621.hei && var621.collisions[var583 + (var63 - 1) * var621.wid] & 512 != 0;
                                                            } else {
                                                                var676 = true;
                                                            }
                                                        } else {
                                                            var676 = false;
                                                        }
                                                    } else {
                                                        var676 = false;
                                                    }
                                                } else {
                                                    var676 = false;
                                                }
                                            } else {
                                                var676 = true;
                                            }
                                        } else {
                                            var676 = true;
                                        }
                                    } else {
                                        if (false) {
                                            if (var23._level == null) {
                                                var621 = null;
                                            } else {
                                                var621 = var23._level.map;
                                            }
                                            if (var583 >= 0 && var583 < var621.wid && var63 >= 0 && var63 < var621.hei) {
                                                if (var621.collisions[var583 + var63 * var621.wid] & 8 != 0) {
                                                    if (var583 < 0 || var583 >= var621.wid || var63 + 1 < 0 || var63 + 1 >= var621.hei || var621.collisions[var583 + (var63 + 1) * var621.wid] & 1 != 0) {
                                                        var676 = var583 >= 0 && var583 < var621.wid && var63 - 1 >= 0 && var63 - 1 < var621.hei && var621.collisions[var583 + (var63 - 1) * var621.wid] & 512 != 0;
                                                    } else {
                                                        var676 = true;
                                                    }
                                                } else {
                                                    var676 = false;
                                                }
                                            } else {
                                                var676 = false;
                                            }
                                        } else {
                                            var676 = false;
                                        }
                                    }
                                    if (!var676) {
                                        if (var23._level == null) {
                                            var678 = null;
                                        } else {
                                            var678 = var23._level.map;
                                        }
                                        var680 = cast(null, Int);
                                        wid14 = var678.wid;
                                        var683 = var583 + var63 * var678.wid;
                                        if (var683 >= var678.fastSpots.length) {
                                            var686 = false;
                                        } else {
                                            var689 = var678.fastSpots[var683];
                                            if (var689 != null) {
                                                if (var680 > 31) {
                                                    var693 = var689.high;
                                                } else {
                                                    var693 = var689.low;
                                                }
                                                var686 = var693 & 1 << var680 != 0;
                                            } else {
                                                var686 = false;
                                            }
                                        }
                                    } else {
                                        var686 = true;
                                    }
                                    if (!var686) {
                                        var466 = false;
                                        break;
                                    }
                                    var699 = var465 - var461;
                                    var465 = var699;
                                    if (var699 < 0) {
                                        var63 += var64;
                                        var465 += var458;
                                    }
                                }
                            }
                            var182 = var466;
                        }
                    } else {
                        var703 = var193;
                        var704 = var209;
                        var705 = var218;
                        var706 = var231;
                        if (false) {
                            tacticTier5 = g.isPositionEmptyWithoutOneWay;
                        } else {
                            tacticTier5 = g.isPositionEmpty;
                        }
                        if (tacticTier5(var193, var209) && tacticTier5(var218, var231)) {
                            var712 = var231 - var209;
                            var713 = var218 - var193;
                            var715 = (var712 < 0 ? -var712 : var712);
                            var717 = (var713 < 0 ? -var713 : var713);
                            var718 = var715 > var717;
                            if (var715 > var717) {
                                var703 = var209;
                                var704 = var193;
                                var705 = var231;
                                var706 = var218;
                            }
                            if (var705 < var703) {
                                var719 = var703;
                                var703 = var705;
                                var705 = var719;
                                var720 = var704;
                                var704 = var706;
                                var706 = var720;
                            }
                            var721 = var705 - var703;
                            var722 = var706 - var704;
                            var726 = Math.floor((var706 - var704 < 0 ? -var722 : var722));
                            var730 = Math.floor(var721 / 2.0);
                            var731 = var704;
                            var732 = (var704 < var706 ? 1 : -1);
                            var733 = true;
                            if (var718) {
                                var736 = var705 + 1;
                                for (var737 in var703...var736) {
                                    if (!tacticTier5(var731, var737)) {
                                        var733 = false;
                                        break;
                                    }
                                    var740 = var730 - var726;
                                    var730 = var740;
                                    if (var740 < 0) {
                                        var731 += var732;
                                        var730 += var721;
                                    }
                                }
                            } else {
                                var746 = var705 + 1;
                                for (var747 in var703...var746) {
                                    if (!tacticTier5(var747, var731)) {
                                        var733 = false;
                                        break;
                                    }
                                    var750 = var730 - var726;
                                    var730 = var750;
                                    if (var750 < 0) {
                                        var731 += var732;
                                        var730 += var721;
                                    }
                                }
                            }
                            var182 = var733;
                        } else {
                            var182 = false;
                        }
                    }
                }
            } else {
                var182 = false;
            }
            if (var182) {
                if (e1 == null) {
                    var756 = g.dir;
                } else {
                    var757 = g;
                    cx6 = var757.cx;
                    cx7 = var757.cx;
                    var760 = g;
                    xr4 = var760.xr;
                    var762 = cx7 + var760.xr;
                    e1Cx8 = e1.cx;
                    e1Cx9 = e1.cx;
                    e1Xr3 = e1.xr;
                    var756 = ((e1Cx9 + e1.xr) * 24.0 < var762 * 24.0 ? -1 : 1);
                }
                e1.bump(var756 * 0.2, -0.1, null);
                var hero3: en.Hero = this.hero;
                var brutalityTier2: Int = hero3.brutalityTier;
                var survivalTier2: Int = hero3.survivalTier;
                var tacticTier2: Int = hero3.tacticTier;
                if (tacticTier2 < survivalTier2) {
                    var779 = survivalTier2;
                } else {
                    var779 = tacticTier2;
                }
                var var780: en.Grenade = g;
                var var781: { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; } = inf;
                var props3: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; } = var781.props;
                var propsPower: Dynamic = var781.props.power;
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
            var inf1: { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; } = Data.affix.byId.get("PoisonDodge");
            var var279: pr.Level = this.hero._level;
            var var283: Int = this.hero.cx + -2;
            var groundY: Int = this.hero._level.map.getGroundY(this.hero.cx, this.hero.cy);
            if (cast(null, Bool)) {
                var303 = (0.8 + Math.random() * 0.19999999999999996) * (Std.random(2) * 2 - 1);
            } else {
                var303 = 0.8 + Math.random() * 0.19999999999999996;
            }
            var hero5: en.Hero = this.hero;
            var brutalityTier3: Int = hero5.brutalityTier;
            var survivalTier3: Int = hero5.survivalTier;
            var tacticTier3: Int = hero5.tacticTier;
            if (tacticTier3 < survivalTier3) {
                var60 = survivalTier3;
            } else {
                var60 = tacticTier3;
            }
            var var314: Float = var303 * cast(inf1.props.aoeDuration, Float);
            var propsDuration: Float = cast(inf1.props.duration, Float);
            var propsDps: Null<Int> = inf1.props.dps;
            if (var60 < brutalityTier3) {
                var65 = brutalityTier3;
            } else {
                var65 = var60;
            }
            var279.addAreaAffectS(var283, groundY, var314, 90, propsDuration, Const.scaleHeroValueToTier(propsDps, var65), null);
            var var321: pr.Level = this.hero._level;
            var var323: Int = this.hero.cx + -1;
            var groundY2: Int = this.hero._level.map.getGroundY(this.hero.cx, this.hero.cy);
            if (cast(null, Bool)) {
                var345 = (0.8 + Math.random() * 0.19999999999999996) * (Std.random(2) * 2 - 1);
            } else {
                var345 = 0.8 + Math.random() * 0.19999999999999996;
            }
            var hero6: en.Hero = this.hero;
            var brutalityTier4: Int = hero6.brutalityTier;
            var survivalTier4: Int = hero6.survivalTier;
            var tacticTier4: Int = hero6.tacticTier;
            if (tacticTier4 < survivalTier4) {
                var69 = survivalTier4;
            } else {
                var69 = tacticTier4;
            }
            var var356: Float = var345 * cast(inf1.props.aoeDuration, Float);
            var propsDuration2: Float = cast(inf1.props.duration, Float);
            var propsDps2: Null<Int> = inf1.props.dps;
            if (var69 < brutalityTier4) {
                var74 = brutalityTier4;
            } else {
                var74 = var69;
            }
            var321.addAreaAffectS(var323, groundY2, var356, 90, propsDuration2, Const.scaleHeroValueToTier(propsDps2, var74), null);
            var var363: pr.Level = this.hero._level;
            var heroCx: Int = this.hero.cx;
            var groundY3: Int = this.hero._level.map.getGroundY(this.hero.cx, this.hero.cy);
            if (cast(null, Bool)) {
                var385 = (0.8 + Math.random() * 0.19999999999999996) * (Std.random(2) * 2 - 1);
            } else {
                var385 = 0.8 + Math.random() * 0.19999999999999996;
            }
            var hero7: en.Hero = this.hero;
            var brutalityTier5: Int = hero7.brutalityTier;
            var survivalTier5: Int = hero7.survivalTier;
            var tacticTier5: Int = hero7.tacticTier;
            if (tacticTier5 < survivalTier5) {
                var78 = survivalTier5;
            } else {
                var78 = tacticTier5;
            }
            var var396: Float = var385 * cast(inf1.props.aoeDuration, Float);
            var propsDuration3: Float = cast(inf1.props.duration, Float);
            var propsDps3: Null<Int> = inf1.props.dps;
            if (var78 < brutalityTier5) {
                var83 = brutalityTier5;
            } else {
                var83 = var78;
            }
            var363.addAreaAffectS(heroCx, groundY3, var396, 90, propsDuration3, Const.scaleHeroValueToTier(propsDps3, var83), null);
            var var403: pr.Level = this.hero._level;
            var var405: Int = this.hero.cx + 1;
            var groundY4: Int = this.hero._level.map.getGroundY(this.hero.cx, this.hero.cy);
            if (cast(null, Bool)) {
                var427 = (0.8 + Math.random() * 0.19999999999999996) * (Std.random(2) * 2 - 1);
            } else {
                var427 = 0.8 + Math.random() * 0.19999999999999996;
            }
            var hero8: en.Hero = this.hero;
            var brutalityTier6: Int = hero8.brutalityTier;
            var survivalTier6: Int = hero8.survivalTier;
            var tacticTier6: Int = hero8.tacticTier;
            if (tacticTier6 < survivalTier6) {
                var87 = survivalTier6;
            } else {
                var87 = tacticTier6;
            }
            var var438: Float = var427 * cast(inf1.props.aoeDuration, Float);
            var propsDuration4: Float = cast(inf1.props.duration, Float);
            var propsDps4: Null<Int> = inf1.props.dps;
            if (var87 < brutalityTier6) {
                var92 = brutalityTier6;
            } else {
                var92 = var87;
            }
            var403.addAreaAffectS(var405, groundY4, var438, 90, propsDuration4, Const.scaleHeroValueToTier(propsDps4, var92), null);
            var var445: pr.Level = this.hero._level;
            var var447: Int = this.hero.cx + 2;
            var groundY5: Int = this.hero._level.map.getGroundY(this.hero.cx, this.hero.cy);
            if (cast(null, Bool)) {
                var469 = (0.8 + Math.random() * 0.19999999999999996) * (Std.random(2) * 2 - 1);
            } else {
                var469 = 0.8 + Math.random() * 0.19999999999999996;
            }
            var hero9: en.Hero = this.hero;
            var brutalityTier7: Int = hero9.brutalityTier;
            var survivalTier7: Int = hero9.survivalTier;
            var tacticTier7: Int = hero9.tacticTier;
            if (tacticTier7 < survivalTier7) {
                var95 = survivalTier7;
            } else {
                var95 = tacticTier7;
            }
            var var480: Float = var469 * cast(inf1.props.aoeDuration, Float);
            var propsDuration5: Float = cast(inf1.props.duration, Float);
            var propsDps5: Null<Int> = inf1.props.dps;
            if (var95 < brutalityTier7) {
                var98 = brutalityTier7;
            } else {
                var98 = var95;
            }
            var445.addAreaAffectS(var447, groundY5, var480, 90, propsDuration5, Const.scaleHeroValueToTier(propsDps5, var98), null);
        }
        if (this.hero.inventory.hasItem("P_Caltrops")) {
            var info: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; } = Data.item.byId.get("P_Caltrops");
            var count: Null<Int> = info.commonProps.ammo;
            var delay: Float = this.duration / cast(count, Int);
            var map3: LevelMap = this.hero._level.map;
            var var506: Int = this.hero.cx - this.hero.dir;
            var heroCy2: Int = this.hero.cy;
            if (var506 < 0 || var506 >= map3.wid || heroCy2 < 0 || heroCy2 >= map3.hei || map3.collisions[var506 + heroCy2 * map3.wid] & 1 != 0) {
                posx = this.hero.cx;
            } else {
                posx = this.hero.cx - this.hero.dir;
            }
            (new en.Caltrop(this.hero, posx, this.hero.cy, info.props.power, cast(info.props.duration, Float), cast(info.props.power2, Int))).init();
            for (i in 1...cast(count, Int)) {
                this.hero.delayer.addS(null, () -> {
        var posx: Int;
        var map2: LevelMap = this.hero._level.map;
        var var27: Int = this.hero.cx - this.hero.dir;
        var heroCy: Int = this.hero.cy;
        if (var27 < 0 || var27 >= map2.wid || heroCy < 0 || heroCy >= map2.hei || map2.collisions[var27 + heroCy * map2.wid] & 1 != 0) {
            posx = this.hero.cx;
        } else {
            posx = this.hero.cx - this.hero.dir;
        }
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
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(744488960);
        if (get2 != null) {
            cd2.cdList.remove(get2);
            get2.frames = 0.0;
            cd2.fastCheck.remove(get2.k);
        }
        this.hero.removeAllAffects(3);
        this.hero.spr.get_anim().stopWithStateAnims();
    }

    public function perfectDodge(a: tool.atk.AttackData): Void {
        var cdInst: tool.Cooldown.CdInst;
        var var20: Bool;
        var cdInst2: tool.Cooldown.CdInst;
        var duration: Null<Float>;
        var hero4: en.Hero;
        var hero2: en.Hero;
        var var175: pr.Level;
        var var179: Float;
        var var185: Float;
        var hei2: Float;
        var var41: Float;
        var var189: Float;
        var var190: Float;
        var propsRange: Float;
        var var195: Float;
        var var196: Float;
        var var197: Null<Float>;
        var hero5: en.Hero;
        var hero3: en.Hero;
        var fx2: Fx;
        var var205: Float;
        var var211: Float;
        var hei3: Float;
        var var215: Float;
        var var216: Float;
        var propsRange2: Float;
        var var220: Float;
        var var221: Null<Float>;
        var e: tool.Team.TeamIterator;
        var var223: tool.Team;
        var e1: Entity;
        var hero7: en.Hero;
        var var232: Float;
        var var234: Float;
        var var252: Float;
        var var253: Float;
        var var55: Bool;
        var propsDuration: Null<Float>;
        var var264: Float;
        var typeof2: Type.ValueType;
        var var70: String;
        var var65: Array<Float>;
        var var280: Float;
        var var286: Float;
        var var287: Float;
        var var291: Int;
        var var310: Float;
        var var313: Int;
        var var314: Float;
        var var332: Float;
        var var347: Float;
        var seed2: Float;
        var var352: Float;
        var var353: Float;
        var propsCount: Null<Int>;
        var var390: hl.Ref<Float>;
        if (!this.hero.inventory.hasItem("P_DodgeHeal") && !this.hero.inventory.hasItem("P_DodgeSlow")) {
            return;
        }
        this.hero.colorBlink(16724787, 0.9, 0.3);
        var cd2: tool.Cooldown = this.cd;
        var var83: Float = Math.ffloor(0.3 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(738197504);
        if (get2 == null || !(var83 < get2.frames) || !false) {
            if (var83 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var83;
                } else {
                    cdInst = new tool.Cooldown.CdInst(738197504, var83);
                    cd2.fastCheck.set(738197504, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        var cd3: tool.Cooldown = this.cd;
        var var102: Float = 0.5 * this.cd.baseFps;
        if (cd3.fastCheck.exists(740294656)) {
            var20 = true;
        } else {
            var var109: Float = Math.ffloor(var102 * 1000.0) / 1000.0;
            var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(740294656);
            if (get3 == null || !(var109 < get3.frames) || !false) {
                if (var109 <= 0.0 && get3 != null) {
                    if (get3 != null) {
                        cd3.cdList.remove(get3);
                        get3.frames = 0.0;
                        cd3.fastCheck.remove(get3.k);
                    }
                } else {
                    if (get3 != null) {
                        get3.frames = var109;
                    } else {
                        cdInst2 = new tool.Cooldown.CdInst(740294656, var109);
                        cd3.fastCheck.set(740294656, cdInst2);
                        cd3.cdList.push(cdInst2);
                    }
                }
            }
            var20 = false;
        }
        var playFX: Bool = !var20;
        if (playFX) {
            this.hero._level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/gpfeedback/perk_perfectdodge.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
        }
        if (this.hero.inventory.hasItem("P_DodgeHeal")) {
            duration = (cast Data.item.byId.get("P_DodgeHeal") : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }).props.duration;
            this.hero.setAffectS(41, cast(duration, Float));
            if (playFX) {
                this.hero._level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/gpfeedback/perk_perfectdodge_frenzy.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
            }
        }
        if (this.hero.inventory.hasItem("P_DodgeSlow")) {
            var inf: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; } = Data.item.byId.get("P_DodgeSlow");
            if (playFX) {
                this.hero._level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/gpfeedback/perk_perfectdodge_tactical_retreat.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
                hero4 = this.hero;
                hero2 = this.hero;
                var175 = this.hero._level;
                var179 = hero4.cx + hero4.xr;
                var185 = hero2.cy + hero2.yr;
                hei2 = hero2.hei;
                var41 = 0.5;
                var189 = hei2 * var41;
                var190 = var185 * 24.0 - var189;
                propsRange = cast(inf.props.range, Float);
                var41 = 24.0;
                var195 = propsRange * var41;
                var41 = 1.3;
                var196 = var195 * var41;
                var41 = 0.5;
                var197 = var41;
                FlashLight.create(var175, var179 * 24.0, var190, 7625956, var196, var197, null, null);
                hero5 = this.hero;
                hero3 = this.hero;
                fx2 = this.hero._level.fx;
                var205 = hero5.cx + hero5.xr;
                var211 = hero3.cy + hero3.yr;
                hei3 = hero3.hei;
                var41 = 0.5;
                var215 = hei3 * var41;
                var216 = var211 * 24.0 - var215;
                propsRange2 = cast(inf.props.range, Float);
                var41 = 24.0;
                var220 = propsRange2 * var41;
                var41 = 0.1;
                var221 = var41;
                fx2.frostNova(var205 * 24.0, var216, var220, var221);
            }
            var hero6: en.Hero = this.hero;
            if (hero6._team == null) {
                e = null;
            } else {
                var223 = hero6._team;
                e = var223.opponentsIterator.reset(var223);
            }
            while (e.hasNext()) {
                e1 = e.next();
                if (e1.life > 0 && !e1.destroyed && Std.is(e1, en.Mob)) {
                    hero7 = this.hero;
                    if (e1 == null) {
                        var232 = 99999.0;
                    } else {
                        if (e1 == null) {
                            var234 = 99999.0;
                        } else {
                            var41 = hero7.cx;
                            var41 += hero7.xr;
                            var41 -= e1.cx + e1.xr;
                            var252 = hero7.cy + hero7.yr - 0.020833333333333332 * hero7.hei - (e1.cy + e1.yr - 0.020833333333333332 * e1.hei);
                            var253 = var41 * var41;
                            var234 = var253 + var252 * var252;
                        }
                        var232 = Math.sqrt(var234);
                    }
                    var55 = var232 <= cast(inf.props.range, Float);
                } else {
                    var55 = false;
                }
                if (var55) {
                    propsDuration = inf.props.duration;
                    if (propsDuration == null) {
                        var264 = 0.0;
                    } else {
                        typeof2 = Type.typeof(propsDuration);
                        switch (typeof2) {
                            case TInt, TFloat:
                                var264 = cast(propsDuration, Float);
                            case TBool:
                                var264 = (cast(propsDuration, Bool) == true ? 1.0 : 0.0);
                            case TClass(var62):
                                if (var62 != hl.types.ArrayBase) {
                                    if (var62 != String) {
                                        var264 = 0.0;
                                    } else {
                                        if (propsDuration == null) {
                                            var70 = null;
                                        } else {
                                            var70 = Std.string(propsDuration);
                                        }
                                        var264 = cast(Std.parseInt("0x" + var70.substr(1, 999)), Int);
                                    }
                                } else {
                                    var65 = cast cast propsDuration;
                                    if (var65.length == 1) {
                                        if (!false && !Cdb.NO_RANDOM) {
                                            var280 = var65[0];
                                            if (null == null) {
                                                var41 = 0.9;
                                                var286 = Math.random() * 0.20000000000000007;
                                                var41 += var286;
                                                var287 = var41;
                                            } else {
                                                var41 = null.seed;
                                                var41 *= 16807.0;
                                                var41 %= 2147483647.0;
                                                null.seed = var41;
                                                var291 = Std.int(var41);
                                                var287 = 0.9 + ((var291 & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                            }
                                            var41 = var280 * var287;
                                            if (Type.typeof(var65[0]) == Type.ValueType.TInt) {
                                                var310 = (var41 > 0.0 ? var41 + 0.5 : (var41 < 0.0 ? var41 - 0.5 : 0.0));
                                                var313 = Std.int(var310);
                                                var314 = var313;
                                            } else {
                                                var314 = var41;
                                            }
                                            var264 = var314;
                                        } else {
                                            var264 = var65[0];
                                        }
                                    } else {
                                        if (false) {
                                            var264 = (var65[0] + var65[1]) * 0.5;
                                        } else {
                                            if (null == null) {
                                                var332 = var65[0];
                                                var41 = var332 + Math.random() * (var65[1] - var332);
                                                var264 = var41;
                                            } else {
                                                var347 = var65[0];
                                                seed2 = null.seed;
                                                var41 = 16807.0;
                                                var352 = seed2 * var41;
                                                var41 = 2147483647.0;
                                                var353 = var352 % var41;
                                                null.seed = var353;
                                                var41 = var347 + ((Std.int(var353) & 1073741823) : Int) % 10007 / 10007.0 * (var65[1] - var347);
                                                var264 = var41;
                                            }
                                        }
                                    }
                                }
                            default:
                                var264 = 0.0;
                        }
                    }
                    duration = Const.scaleValueToTier(var264, this.hero.getRelevantPerkTier(inf.id), cast(inf.commonProps.customScaling, Float));
                    duration = Math.min(cast(inf.commonProps.scaledValueCap, Float), duration);
                    propsCount = inf.props.count;
                    if (propsCount == null) {
                        var390 = null;
                    } else {
                        var41 = cast(propsCount, Int);
                        var390 = new hl.Ref(var41);
                    }
                    e1.setAffectS(133, duration, propsCount, null);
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
