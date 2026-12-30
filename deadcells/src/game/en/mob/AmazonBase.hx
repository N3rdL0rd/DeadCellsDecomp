// This file has been completely decompiled.
package en.mob;

import achievements.EAchievement;
import tool.skill.OldSkill;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Platform;
import level.Room;
import ui.HUD;
import libs.Rand;
import libs.StdUtils.ArrayStd;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.HSprite;
import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import ui.LogManager;

class AmazonBase extends en.Mob implements en.interfaces.BossRushEntity {
    public static var FLASK_GLOW_KEY: Int = 255;
    public static var FFOOFF_GLOW_KEY: Int = 16711935;
    public static function create(lvl: pr.Level, x: Int, y: Int, k: String, dmgTier: Int, lifeTier: Int, revealImmediatly: Bool): en.mob.AmazonBase {
        var e: en.mob.AmazonBase = new en.mob.AmazonBase(lvl, x, y, k, dmgTier, lifeTier, revealImmediatly);
        e.init();
        return e;
    }

    public static var __eclids: Array<Int> = [31269, 32068, 38538];
    @:s public var tpAwayFromHeroBool: Bool = false;
    @:s public var manager: en.AmazonManager;
    @:s public var teleportTo: tool.CPoint;
    @:s public var spinning: Bool = false;
    @:s public var dashPhase: Bool = false;
    @:s public var currentBossRoom: Room = null;
    @:s public var playingDelayTpAction: Bool = false;
    public var sisters: Array<Entity>;
    @:s public var didTriggerDoor: Bool = false;
    @:s public var inFirstBossFight: Bool = false;
    @:s public var inSecondBossFight: Bool = false;
    @:s public var inThirdBossFight: Bool = false;
    @:s public var didIntroduce: Bool = false;
    @:s public var nextIsTPBool: Bool = false;
    @:s public var endBossFightBool: Bool = false;
    @:s public var onWall: Bool = false;
    @:s public var hasFight: Bool = false;
    @:s public var waitTimeDesync: Float = 0.0;
    public var teleJump: tool.skill.mobSkill.TeleJump;
    @:s public var currentSkill: Int = -100;
    @:s public var invicibleOutsideBossRoom: Bool = false;
    @:s public var hasDotsResistance: Bool = false;
    public var fatalFallsMarker: Array<tool.CRect> = null;
    public var chaseFleeingLife: Float = 0.6;
    public var chaseLifeCap: Float = 0.4;
    @:s public var fledChase: Bool;
    @:s public var playingPotionAnim: Bool = false;
    @:s public var playingDeathAnim: Bool = false;
    @:s public var bossRushModifiers: { var enabled: Bool; var modifiersEnabled: Bool; };

    public function new(lvl: pr.Level, x: Int, y: Int, k: String, dmgTier: Int, lifeTier: Int, revealImmediatly: Bool) {
        super(lvl, x, y, k, dmgTier, lifeTier);
        this.manager = (pr.Level.inlineL41(this._level.entitiesByClass, 26020) : Array<en.AmazonManager>)[0];
        this.lootDropDelay = 1.0;
        this.bossRushModifiers = { enabled: false, modifiersEnabled: true };
    }

    public function get_inBossFight(): Bool {
        if (!this.inFirstBossFight && !this.inSecondBossFight) {
            return this.inThirdBossFight;
        }
        return true;
    }

    public override function onCooldownEnd(k: String, idx: Int): Void {
        super.onCooldownEnd(k, idx);
        switch (k) {
            case "checkSisters":
                this.checkSisters();
            case "endOfBossFightTpEnd":
                this.tpAwayFromHeroBool = false;
                this.setDotsResistance(false);
            case "fleeDuringChase":
                if (Std.is(this, en.mob.AmazonBrutal)) {
                    super.getOldSkill("teleport").prepare(null);
                } else {
                    var oldSkill: OldSkill;
                    oldSkill = super.getOldSkill("teleport");
                    if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                        throw "Not a OldMobSkill: " + "teleport";
                    }
                    Std.downcast(oldSkill, tool.skill.OldMobSkill).prepareOnOwnerTarget(null, null);
                }
            case "potionDesyncTime":
                this.delayedDrinkPotion();
            case "tpAwayFromHero":
                this.tpAwayFromHero(0.1, true, this.endBossFightBool);
        }
    }

    public function checkSisters(checkIfNull: Bool = false): Void {
        if (checkIfNull && this.sisters != null) {
            return;
        }
        var var15: Array<Entity> = ([] : Array<Entity>);
        for (var14 in (cast pr.Level.inlineL41(this._level.entitiesByClass, 31269) : Array<en.mob.AmazonBase>)) {
            var15.push(var14);
        }
        this.sisters = var15;
    }

    public override function init(): Void {
        super.init();
        this.setAmazonGlow();
        super.setAffectResist(9, 1.0);
        this.setDotsResistance(false);
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(150994944, 4.0 * this.cd.baseFps, false);
        this.registerToManager();
        if (pr.Game.ME.isBossRush()) {
            pr.Game.ME.bossRush.registerBoss(this);
        }
    }

    public function setAmazonGlow(): Void {
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        if (this._infos.glowInnerColor != null) {
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            var glowInnerColor2: Int = cast(this._infos.glowInnerColor, Int);
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            var glow1 = {
                inner: glowInnerColor2,
                outer: this._infos.glowOuterColor,
                key: (en.mob.AmazonBase.FLASK_GLOW_KEY : Null<Int>)
            };
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            var glowInnerColor3: Int = cast(this._infos.glowInnerColor, Int);
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = [glow1, { inner: glowInnerColor3, outer: this._infos.glowOuterColor, key: en.mob.AmazonBase.FFOOFF_GLOW_KEY }];
            super.setGlowDatas(colorsData, null);
        }
    }

    public function registerToManager(): Void {
        tool.log.LogUtils.logError("registerToManager not overriden", cast { fileName: "src/en/mob/AmazonBase.hx", lineNumber: 144, className: "en.mob.AmazonBase", methodName: "registerToManager" });
    }

    public function tpInsideBossRoom(delay: Float = 1.0): Void {
        if (this.insideRoom() || this.cd.fastCheck.exists(1042284544)) {
            return;
        }
        super.setAffectResist(9, 1.0);
        this.setDotsResistance(false);
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(1056964608, 99999.0 * this.cd.baseFps, false);
        this.tpAwayFromHeroBool = false;
        this.spr.get_anim().play("jumpLoad", null, null).stopOnLastFrame();
        if (!this.cd.fastCheck.exists(1059061760)) {
            var cd3: tool.Cooldown = this.cd;
            cd3._setF(1059061760, delay * this.cd.baseFps, false);
        }
    }

    public function getNextIsTpWaitTime(): Float {
        return 0.2;
    }

    public function nextIsTp(): Void {
        if (this.onWall) {
            if (super.hasSkillCharging()) {
                this.nextIsTPBool = true;
                return;
            }
            this.tpAwayFromHero(0.1, true, false);
            return;
        }
        var var9: Bool = this.cd.fastCheck.exists(1061158912);
        if (!var9) {
            if (this.playingDelayTpAction) {
                this.nextIsTPBool = true;
                return;
            }
            if (super.hasSkillCharging() || this.spinning || this.dashPhase) {
                if (this.spinning || this.dashPhase) {
                    this.nextIsTPBool = true;
                }
                if (super.hasSkillCharging()) {
                    var remainingCharge: Float;
                    remainingCharge = 0.0;
                    var chargingOldSkill: OldSkill;
                    chargingOldSkill = this.getChargingOldSkill();
                    var var25: Float = (chargingOldSkill.chargeF > 0.0 ? chargingOldSkill.framesToSec(chargingOldSkill.chargeF) : 0.0);
                    var remainingCharge1: Float;
                    remainingCharge1 = var25 + this.getChargingOldSkill().lockControlsAfterUseS;
                    var cd3: tool.Cooldown;
                    cd3 = this.cd;
                    var cd2: tool.Cooldown;
                    cd2 = this.cd;
                    remainingCharge1 += this.getNextIsTpWaitTime();
                    remainingCharge1 *= cd2.baseFps;
                    cd3._setF(1046478848, remainingCharge1, false);
                }
            } else {
                this.tpAwayFromHero(0.1, true, false);
            }
        }
    }

    public function inBossRoom(): Bool {
        var var1: Room;
        if (this._level == null) {
            var1 = null;
        } else {
            var var3: LevelMap = (this._level == null ? null : this._level.map);
            var1 = var3.getRoomAt(this.cx, this.cy);
        }
        if (var1 == null) {
            return false;
        }
        var var12: Room;
        if (this._level == null) {
            var12 = null;
        } else {
            var var14: LevelMap = (this._level == null ? null : this._level.map);
            var12 = var14.getRoomAt(this.cx, this.cy);
        }
        return var12.rType == "Boss";
    }

    public function insideRoom(): Bool {
        var gameHero: en.Hero = this._level.game.hero;
        var var4: Room;
        if (gameHero._level == null) {
            var4 = null;
        } else {
            var var6: LevelMap = (gameHero._level == null ? null : gameHero._level.map);
            var4 = var6.getRoomAt(gameHero.cx, gameHero.cy);
        }
        if (var4 == null) {
            return false;
        }
        var gameHero2: en.Hero = this._level.game.hero;
        var var26: Room;
        if (gameHero2._level == null) {
            var26 = null;
        } else {
            var var28: LevelMap = (gameHero2._level == null ? null : gameHero2._level.map);
            var26 = var28.getRoomAt(gameHero2.cx, gameHero2.cy);
        }
        var mRects: Array<tool.CRect> = var26.getMarkerRects("CustomEntity", "dashMode");
        for (marker in mRects) {
            var var17: Bool;
            if (marker != null) {
                var cx2: Int;
                cx2 = this.cx;
                var cy2: Int;
                cy2 = this.cy;
                var17 = cx2 >= marker.cx && marker.cx + marker.wid - 1 >= cx2 && cy2 >= marker.cy && marker.cy + marker.hei - 1 >= cy2;
            } else {
                var17 = false;
            }
            if (var17) {
                return true;
            }
        }
        return false;
    }

    public function pickASpotToTP(far: Bool = false, close: Bool = false): Void {
        var debug: Bool = false;
        var startCx: Int = this.cx;
        var endCx: Int = this.cx;
        var pts: Array<tool.CPoint> = ([] : Array<tool.CPoint>);
        for (x in startCx - 2...(endCx + 2)) {
            var var18: pr.Game = pr.Game.ME;
            var y: Int = var18.hero.cy;
            while (y > 0) {
                var var104: Bool;
                if (((this._level == null ? null : this._level.map)).hasColl(x, y)) {
                    var104 = !(((this._level == null ? null : this._level.map)).hasColl(x, y - 1));
                } else {
                    var104 = false;
                }
                var var122: Bool;
                if (var104) {
                    var var106: LevelMap = (this._level == null ? null : this._level.map);
                    var var111: Int = x + y * var106.wid;
                    var var32: Bool;
                    if (var111 >= var106.fastSpots.length) {
                        var32 = false;
                    } else {
                        var var33: SpotFlags = var106.fastSpots[var111];
                        var spotK: Int = 23;
                        if (var33 != null && (spotK > 31 ? var33.high : var33.low) & 1 << spotK != 0) { var32 = true; } else { var32 = false; }
                    }
                    var122 = !var32;
                } else {
                    var122 = false;
                }
                if (var122) {
                    pts.push(new tool.CPoint(x, y - 1));
                }
                y--;
            }
        }
        var pt: tool.CPoint;
        if (debug) {
            for (pt in pts) {
                this._level.fx.markerCase(pt.cx, pt.cy, 47615, cast 10);
            }
        }
        var dh: tool.DecisionHelper<tool.CPoint> = new tool.DecisionHelper<tool.CPoint>((cast pts : Array<tool.CPoint>));
        if (!far) {
            dh.score(function(element1) {
                var var176: Float;
                var target1: tool.CPoint = null;
                var tx1: Null<Float> = this._level.game.hero.cx;
                var ty1: Null<Float> = this._level.game.hero.cy;
                if (target1 != null) {
                    var cx3: Float = element1.cx;
                    var cy3: Float = element1.cy;
                    var cx2: Float = target1.cx;
                    var cy2: Float = target1.cy;
                    var176 = Math.sqrt((cx3 - cx2) * (cx3 - cx2) + (cy3 - cy2) * (cy3 - cy2));
                } else {
                    var cx4: Float = element1.cx;
                    var cy4: Float = element1.cy;
                    var var181: Float = tx1;
                    var var182: Float = ty1;
                    var176 = Math.sqrt((cx4 - var181) * (cx4 - var181) + (cy4 - var182) * (cy4 - var182));
                }
                return var176 * -0.5;
            });
        } else {
            dh.score(function(element2) {
                var var244: Float;
                var target2: tool.CPoint = null;
                var tx2: Null<Float> = this._level.game.hero.cx;
                var ty2: Null<Float> = this._level.game.hero.cy - 30;
                if (target2 != null) {
                    var cx5: Float = element2.cx;
                    var cy5: Float = element2.cy;
                    var cx6: Float = target2.cx;
                    var cy6: Float = target2.cy;
                    var244 = Math.sqrt((cx5 - cx6) * (cx5 - cx6) + (cy5 - cy6) * (cy5 - cy6));
                } else {
                    var cx7: Float = element2.cx;
                    var cy7: Float = element2.cy;
                    var var249: Float = tx2;
                    var var250: Float = ty2;
                    var244 = Math.sqrt((cx7 - var249) * (cx7 - var249) + (cy7 - var250) * (cy7 - var250));
                }
                return var244 * -7.0;
            });
        }
        if (close) {
            dh.score(function(element3) {
                var var310: Float;
                var target3: tool.CPoint = null;
                var tx3: Null<Float> = this._level.game.hero.cx;
                var ty3: Null<Float> = this._level.game.hero.cy;
                if (target3 != null) {
                    var cx8: Float = element3.cx;
                    var cy8: Float = element3.cy;
                    var cx9: Float = target3.cx;
                    var cy9: Float = target3.cy;
                    var310 = Math.sqrt((cx8 - cx9) * (cx8 - cx9) + (cy8 - cy9) * (cy8 - cy9));
                } else {
                    var cx10: Float = element3.cx;
                    var cy10: Float = element3.cy;
                    var var315: Float = tx3;
                    var var316: Float = ty3;
                    var310 = Math.sqrt((cx10 - var315) * (cx10 - var315) + (cy10 - var316) * (cy10 - var316));
                }
                return var310 * -15.0;
            });
        }
        this.checkSisters(true);
        if (this.insideRoom()) {
            for (s in this.manager.activeAmazon) {
                if (s.amazon != null && s.amazon != this) {
                    dh.score(function(element1) {
                        var var53: Float;
                        var target4: tool.CPoint = null;
                        var tx4: Null<Float> = s.amazon.cx;
                        var ty4: Null<Float> = s.amazon.cy;
                        if (target4 != null) {
                            var cx11: Float = element1.cx;
                            var cy11: Float = element1.cy;
                            var cx12: Float = target4.cx;
                            var cy12: Float = target4.cy;
                            var53 = Math.sqrt((cx11 - cx12) * (cx11 - cx12) + (cy11 - cy12) * (cy11 - cy12));
                        } else {
                            var cx13: Float = element1.cx;
                            var cy13: Float = element1.cy;
                            var var385: Float = tx4;
                            var var386: Float = ty4;
                            var53 = Math.sqrt((cx13 - var385) * (cx13 - var385) + (cy13 - var386) * (cy13 - var386));
                        }
                        var var415: Float;
                        var var416: Float;
                        var target5: tool.CPoint = null;
                        var tx5: Null<Float> = s.amazon.cx;
                        var ty5: Null<Float> = s.amazon.cy;
                        if (target5 != null) {
                            var cx14: Float = element1.cx;
                            var cy14: Float = element1.cy;
                            var cx15: Float = target5.cx;
                            var cy15: Float = target5.cy;
                            var415 = Math.sqrt((cx14 - cx15) * (cx14 - cx15) + (cy14 - cy15) * (cy14 - cy15));
                            var416 = var415;
                        } else {
                            var cx16: Float = element1.cx;
                            var cy16: Float = element1.cy;
                            var var421: Float = tx5;
                            var var422: Float = ty5;
                            var415 = Math.sqrt((cx16 - var421) * (cx16 - var421) + (cy16 - var422) * (cy16 - var422));
                            var416 = var415;
                        }
                        return 1.0 / ((var53 < 0.0 ? -var53 : var53) * (var415 < 0.0 ? -var416 : var416) * -100.0);
                    });
                }
            }
        }
        dh.score(function(element4) {
            var var458: LevelMap = (this._level == null ? null : this._level.map);
            var var64: Platform = var458.platformGrid[element4.cx + element4.cy * var458.wid];
            return var64 != null && var64.wid > 1 ? 2.0 : 0.0;
        });
        if (far == false) {
            for (var482 in 0...(dh.elementsCount)) {
                if (!dh.all[var482].out && (function(pt: tool.CPoint): Bool {
        var var6: LevelMap;
        var var15: Bool;
        if (this.life > 0 && !this.destroyed) {
            if (this._level == null) {
                var6 = null;
            } else {
                var6 = this._level.map;
            }
            var room: Room = var6.getRoomAt(pt.cx, pt.cy);
            if (room != null && room.hasMarker("CustomEntity", "behindDoor")) {
                for (marker in (cast room.getMarkerRects("CustomEntity", "behindDoor") : Array<tool.CRect>)) {
                    if (marker != null) {
                        var ptCx: Int = pt.cx;
                        var ptCy: Int = pt.cy;
                        var15 = ptCx >= marker.cx && marker.cx + marker.wid - 1 >= ptCx && ptCy >= marker.cy && marker.cy + marker.hei - 1 >= ptCy;
                    } else {
                        var15 = false;
                    }
                    if (var15) {
                        return true;
                    }
                }
            }
        }
        return false;
    })(dh.all[var482].item)) {
                    dh.all[var482].out = true;
                }
            }
            for (var505 in 0...(dh.elementsCount)) {
                if (!dh.all[var505].out) {
                    dh.all[var505].score += (function(pt: tool.CPoint): Float {
        var var15: Bool;
        var var56: Bool;
        var room: Room = ((this._level == null ? null : this._level.map)).getRoomAt(pt.cx, pt.cy);
        if (room != null) {
            if (room.hasMarker("CustomEntity", "noChase")) {
                for (marker in (cast room.getMarkerRects("CustomEntity", "noChase") : Array<tool.CRect>)) {
                    if (marker != null) {
                        var ptCx: Int = pt.cx;
                        var ptCy: Int = pt.cy;
                        var15 = ptCx >= marker.cx && marker.cx + marker.wid - 1 >= ptCx && ptCy >= marker.cy && marker.cy + marker.hei - 1 >= ptCy;
                    } else {
                        var15 = false;
                    }
                    if (var15) {
                        return 1000.0;
                    }
                }
            }
            if (room.hasMarker("CustomEntity", "dashMode")) {
                var m: tool.CRect = room.getMarkerRect("CustomEntity", "dashMode");
                if (m != null) {
                    var ptCx2: Int = pt.cx;
                    var ptCy2: Int = pt.cy;
                    var56 = ptCx2 >= m.cx && m.cx + m.wid - 1 >= ptCx2 && ptCy2 >= m.cy && m.cy + m.hei - 1 >= ptCy2;
                } else {
                    var56 = false;
                }
                if (!var56) {
                    return 80.0;
                }
            }
        }
        return 0.0;
    })(dh.all[var505].item);
                }
            }
            for (var529 in 0...(dh.elementsCount)) {
                if (!dh.all[var529].out && (function(pt: tool.CPoint): Bool {
        var var12: Bool;
        var room: Room = ((this._level == null ? null : this._level.map)).getRoomAt(pt.cx, pt.cy);
        if (room != null && room.hasMarker("CustomEntity", "dashMode")) {
            var m: tool.CRect = room.getMarkerRect("CustomEntity", "dashMode");
            if (m != null) {
                var ptCx: Int = pt.cx;
                var ptCy: Int = pt.cy;
                var12 = ptCx >= m.cx && m.cx + m.wid - 1 >= ptCx && ptCy >= m.cy && m.cy + m.hei - 1 >= ptCy;
            } else {
                var12 = false;
            }
            if (var12) {
                return true;
            }
        }
        return false;
    })(dh.all[var529].item)) {
                    dh.all[var529].out = true;
                }
            }
        } else {
            for (var553 in 0...(dh.elementsCount)) {
                if (!dh.all[var553].out && (function(pt: tool.CPoint): Bool {
        var var15: Bool;
        var room: Room = ((this._level == null ? null : this._level.map)).getRoomAt(pt.cx, pt.cy);
        if (room != null && room.hasMarker("CustomEntity", "noChase")) {
            for (marker in (cast room.getMarkerRects("CustomEntity", "noChase") : Array<tool.CRect>)) {
                if (marker != null) {
                    var ptCx: Int = pt.cx;
                    var ptCy: Int = pt.cy;
                    var15 = ptCx >= marker.cx && marker.cx + marker.wid - 1 >= ptCx && ptCy >= marker.cy && marker.cy + marker.hei - 1 >= ptCy;
                } else {
                    var15 = false;
                }
                if (var15) {
                    return true;
                }
            }
        }
        return false;
    })(dh.all[var553].item)) {
                    dh.all[var553].out = true;
                }
            }
        }
        for (var577 in 0...(dh.elementsCount)) {
            if (!dh.all[var577].out && (function(pt: tool.CPoint): Bool {
        var var15: Bool;
        var room: Room = ((this._level == null ? null : this._level.map)).getRoomAt(pt.cx, pt.cy);
        if (room != null && room.hasMarker("CustomEntity", "noChaseBelow")) {
            for (marker in (cast room.getMarkerRects("CustomEntity", "noChaseBelow") : Array<tool.CRect>)) {
                if (marker != null) {
                    var ptCx: Int = pt.cx;
                    var ptCy: Int = pt.cy;
                    var15 = ptCx >= marker.cx && marker.cx + marker.wid - 1 >= ptCx && ptCy >= marker.cy && marker.cy + marker.hei - 1 >= ptCy;
                } else {
                    var15 = false;
                }
                if (var15) {
                    return true;
                }
            }
        }
        return false;
    })(dh.all[var577].item)) {
                dh.all[var577].out = true;
            }
        }
        pt = dh.getBest();
        if (pt != null) {
            this.lastStablePt = pt;
        } else {
            ui.Console.ME.log("ERROR: no valid repop spot!", 16711680);
        }
        if (debug) {
            this._level.fx.markerCase(this.lastStablePt.cx, this.lastStablePt.cy, 65280, cast 10);
        }
        if (this.teleportTo == null) {
            this.teleportTo = new tool.CPoint(0, 0);
        }
        var teleportTo2: tool.CPoint = this.teleportTo;
        teleportTo2.cx = this.lastStablePt.cx;
        teleportTo2.cy = this.lastStablePt.cy;
    }

    public override function onDamage(a: tool.atk.AttackData): Void {
        if (!this._level.game.hasCinematic()) {
            super.onDamage(a);
        }
    }

    public function addAfterImage(x: Float, y: Float, dir: Float): Void {
        var managerAfterImageAmazon2: HSprite = this.manager.afterImageAmazon;
        managerAfterImageAmazon2.scaleX = dir;
        this.manager.afterImageAmazon.alpha = 1.0;
        var managerAfterImageAmazon3: HSprite = this.manager.afterImageAmazon;
        managerAfterImageAmazon3.x = x;
        managerAfterImageAmazon3.y = y;
        var managerTw: Tweenie = this.manager.tw;
        var _tween: Tween = managerTw.create_(function(): Dynamic {
            return this.manager.afterImageAmazon.alpha;
        }, function(_setV: Dynamic): Void {
            this.manager.afterImageAmazon.alpha = cast(_setV, Float);
        }, null, 0.0, TType.TLinear, 200.0);
        var managerTw2: Tweenie = this.manager.tw;
        
        
        
        

        _tween = managerTw2.create_(function(): Dynamic { return this.manager.afterImageAmazon.x; }, function(_setV: Dynamic) {
        var managerAfterImageAmazon: HSprite = this.manager.afterImageAmazon;
        managerAfterImageAmazon.x = cast(_setV, Float);
    }, null, this.manager.afterImageAmazon.x + 60.0 * dir, TType.TEaseOut, 200.0);
        var managerTw3: Tweenie = this.manager.tw;
        
        
        
        

        _tween = managerTw3.create_(function(): Dynamic { return this.manager.afterImageAmazon.y; }, function(_setV: Dynamic) {
        var managerAfterImageAmazon: HSprite = this.manager.afterImageAmazon;
        managerAfterImageAmazon.y = cast(_setV, Float);
    }, null, this.manager.afterImageAmazon.y + 60.0, TType.TEaseOut, 200.0);
    }

    public function findTPSpotBehindHero(closeCombatServant: Bool = false): Bool {
        if (this.aTarget == null || this.aTarget.get_pf() == null) {
        if (this.aTarget != null && this.inBossRoom()) {
            var var9: LevelMap;
            if (this._level == null) {
                var9 = null;
            } else {
                var9 = this._level.map;
            }
            var targetGroundCaseY: Int = var9.getGroundY(this.aTarget.cx, this.aTarget.cy);
            var var54: Int = targetGroundCaseY - this.aTarget.cy;
            if (var54 < 8) {
                if (this.teleportTo == null) {
                    this.teleportTo = new tool.CPoint(0, 0);
                }
                var teleportTo2: tool.CPoint = this.teleportTo;
                teleportTo2.cx = this.aTarget.cx;
                teleportTo2.cy = targetGroundCaseY;
                return true;
            }
        }
            return false;
        }
            var pfCells: Array<Int> = ([] : Array<Int>);
            var pf: Platform = this.aTarget.get_pf();
            var x: { function hasNext(): Bool; function next(): Int; } = new IntIterator(pf.left, pf.left + pf.wid - 1 + 1);
            while (true) {
                if (!x.hasNext()) {
                    break;
                }
                var x2: Int = x.next();
                var var76: LevelMap;
                if (this._level == null) {
                    var76 = null;
                } else {
                    var76 = this._level.map;
                }
                var var81: Int = this.aTarget.get_pf().walkY + 1;
                var var115: Bool;
                if (var76.hasColl(x2, var81)) {
                    var var21: LevelMap;
                    if (this._level == null) {
                        var21 = null;
                    } else {
                        var21 = this._level.map;
                    }
                    var walkY3: Int = this.aTarget.get_pf().walkY;
                    var115 = !(var21.hasColl(x2, walkY3));
                } else {
                    var115 = false;
                }
                var var137: Bool;
                if (var115) {
                    var var117: LevelMap;
                    if (this._level == null) {
                        var117 = null;
                    } else {
                        var117 = this._level.map;
                    }
                    var var127: Int = x2 + (this.aTarget.get_pf().walkY + 1) * var117.wid;
                    var var27: Bool;
                    if (var127 >= var117.fastSpots.length) {
                        var27 = false;
                    } else {
                        var var28: SpotFlags = var117.fastSpots[var127];
                        var spotK2: Int = 23;
                        if (var28 != null && (spotK2 > 31 ? var28.high : var28.low) & 1 << spotK2 != 0) { var27 = true; } else { var27 = false; }
                    }
                    var137 = !var27;
                } else {
                    var137 = false;
                }
                if (var137) {
                    pfCells.push(x2);
                }
            }
            var dh: tool.DecisionHelper<Int> = new tool.DecisionHelper<Int>((cast pfCells : Array<Int>));
            dh.score(function(element1) return element1 == this.aTarget.cx ? -10.0 : 0.0);
            dh.score(function(element2) {
                var var178: Int = (element2 : Int) - this.aTarget.cx;
                return (var178 < 0 ? -var178 : var178) < 3 ? -10.0 : 0.0;
            });
            dh.score(function(element3) return this.aTarget.dir == -1 && this.aTarget.cx < element3 || this.aTarget.dir == 1 && element3 < this.aTarget.cx ? 3.0 : 0.0);
            dh.score(function(element4) {
                var var244: Float;
                if (closeCombatServant) {
                    var var240: Int = element4 - this.aTarget.cx;
                    var244 = -(var240 < 0 ? -var240 : var240);
                } else {
                    var var247: Int = element4 - this.aTarget.cx;
                    var244 = (var247 < 0 ? -var247 : var247) / 2.0;
                }
                return var244;
            });
            this.checkSisters(true);
            for (var261 in 0...(dh.elementsCount)) {
                if (!dh.all[var261].out && (function(x: Int): Bool {
        var var3: LevelMap;
        var var17: Bool;
        if (this._level == null) {
            var3 = null;
        } else {
            var3 = this._level.map;
        }
        var room: Room = var3.getRoomAt(x, this.aTarget.get_pf().walkY);
        if (room != null && room.hasMarker("CustomEntity", "noChaseBelow")) {
                for (marker in (cast room.getMarkerRects("CustomEntity", "noChaseBelow") : Array<tool.CRect>)) {
                if (marker != null) {
                    var walkY2: Int = this.aTarget.get_pf().walkY;
                    var17 = x >= marker.cx && marker.cx + marker.wid - 1 >= x && walkY2 >= marker.cy && marker.cy + marker.hei - 1 >= walkY2;
                } else {
                    var17 = false;
                }
                if (var17) {
                    return true;
                }
            }
        }
        return false;
    })(cast(dh.all[var261].item, Int))) {
                    dh.all[var261].out = true;
                }
            }
            for (sis in this.manager.activeAmazon) {
                if (sis != null && sis.amazon != this) {
                    dh.score(function(element1) {
                        var var305: Int = element1 - (sis.amazon.cx : Int);
                        var var307: Int = element1 - (sis.amazon.cx : Int);
                        return 1.0 / ((var305 < 0 ? -var305 : var305) * (var307 < 0 ? -var307 : var307)) * (closeCombatServant ? -20 : -10);
                    });
                }
            }
            var x1: Null<Int> = (cast dh : tool.DecisionHelper<Null<Int>>).getBest();
            if (x1 != null) {
                if (this.teleportTo == null) {
                    this.teleportTo = new tool.CPoint(0, 0);
                }
            } else {
                return false;
            }
            var teleportTo3: tool.CPoint = this.teleportTo;
            var walkY4: Int = this.aTarget.get_pf().walkY;
            teleportTo3.cx = cast(x1, Int);
            teleportTo3.cy = walkY4;
            return true;
            }

    public function teleportCloseToHero(onPos: Bool = false): Void {
        this.findTPSpotBehindHero(onPos);
    }

    public function drinkPotion(desyncTime: Float = 0.0): Void {
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(-1734344704, (2.0 + desyncTime) * this.cd.baseFps, false);
        this.setAffectS(5, 2.5 + desyncTime);
        var cd3: tool.Cooldown = this.cd;
        cd3._setF(-1728053248, desyncTime * this.cd.baseFps, false);
        super.cleanDOT();
    }

    public function delayedDrinkPotion(): Void {
        this.setAffectS(5, 2.5);
        this.spr.get_anim().play("drink", null, null).stopOnLastFrame();
        super.cleanDOT();
        this.delayer.addS(null, function() {
        var powerHeal: pow.Heal = new pow.Heal(this, this.maxLife - this.life, cast 3, null);
        this._level.lAudio.playEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/enm/enm_amazon_drink.wav", hxd.res.Sound); }) : hxd.res.Sound), 0.5, null, null);
    }, 0.5);
    }

    public function isFallInSecondFight(): Bool {
        if (!this.inSecondBossFight) {
            return false;
        }
        var var6: Bool;
        if (this.fatalFallsMarker == null) {
            var gameHero: en.Hero;
            gameHero = this._level.game.hero;
            var var7: Room;
            if (gameHero._level == null) {
                var7 = null;
            } else {
                var var8: LevelMap = (gameHero._level == null ? null : gameHero._level.map);
                var7 = var8.getRoomAt(gameHero.cx, gameHero.cy);
            }
            var6 = var7 != null;
        } else {
            var6 = false;
        }
        if (var6) {
            var gameHero2: en.Hero = this._level.game.hero;
            var var28: Room;
            if (gameHero2._level == null) {
                var28 = null;
            } else {
                var var30: LevelMap = (gameHero2._level == null ? null : gameHero2._level.map);
                var28 = var30.getRoomAt(gameHero2.cx, gameHero2.cy);
            }
            this.fatalFallsMarker = var28.getMarkerRects("CustomEntity", "AmazonFatalFalls");
        }
        for (marker in this.fatalFallsMarker) {
            var var18: Bool;
            if (marker != null) {
                var cx2: Int;
                cx2 = this.cx;
                var cy2: Int;
                cy2 = this.cy;
                var18 = cx2 >= marker.cx && marker.cx + marker.wid - 1 >= cx2 && cy2 >= marker.cy && marker.cy + marker.hei - 1 >= cy2;
            } else {
                var18 = false;
            }
            if (var18) {
                return true;
            }
        }
        return false;
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (!this.isFallInSecondFight() || this.cd.fastCheck.exists(1044381696) || this.cd.fastCheck.exists(1046478848) || this.cd.fastCheck.exists(1061158912)) {
            return;
        }
        if (!this.cd.fastCheck.exists(1042284544) && (!this.cd.fastCheck.exists(-1744830464) || !this.cd.fastCheck.exists(-1746927616))) {
            if (!this.cd.fastCheck.exists(1056964608)) {
                this.tpAwayFromHeroBool = false;
                this.tpInsideBossRoom(0.1);
            }
        } else {
            this.tpAwayFromHeroBool = true;
            this.nextIsTp();
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var gameHero: en.Hero = this._level.game.hero;
        var var5: Float;
        if (gameHero == null) {
            var5 = 99999.0;
        } else {
            var var27: Float;
            if (gameHero == null) {
                var27 = 99999.0;
            } else {
                var var33: Float;
                var33 = this.cx + this.xr - (gameHero.cx + gameHero.xr);
                var var46: Float;
                var46 = this.cy + this.yr - 0.020833333333333332 * this.hei - (gameHero.cy + gameHero.yr - 0.020833333333333332 * gameHero.hei);
                var27 = var33 * var33 + var46 * var46;
            }
            var5 = Math.sqrt(var27);
        }
        var distToHero: Float = Math.abs(var5);
        if (distToHero > 50.0 && this.didIntroduce && !this.cd.fastCheck.exists(-1744830464) && !this.cd.fastCheck.exists(-1746927616) && !this.cd.fastCheck.exists(1042284544) && !this.cd.fastCheck.exists(1048576000) && !this.cd.fastCheck.exists(1061158912) && !this._level.game.hasCinematic()) {
            if (this.teleJump != null) {
                this.teleJump.interrupt();
            }
            this.tpAwayFromHeroBool = false;
            if (Std.is(this, en.mob.AmazonBrutal)) {
                super.getOldSkill("teleport").prepare(null);
            } else {
                if (Std.is(this, en.mob.AmazonSurvival)) {
                    var oldSkill: OldSkill;
                    oldSkill = super.getOldSkill("teleport");
                    if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                        throw "Not a OldMobSkill: " + "teleport";
                    }
                    Std.downcast(oldSkill, tool.skill.OldMobSkill).prepareOnOwnerTarget(null, null);
                }
            }
        }
    }

    public function endBossFight(delay: Float): Void {
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(-1744830464, 99999.0 * this.cd.baseFps, false);
        var cd3: tool.Cooldown = this.cd;
        cd3._setF(-1725956096, 3.5 * this.cd.baseFps, false);
        super.cleanDOT();
        this.didTriggerDoor = true;
        this.manager.openedDoors = true;
        var viewport2: Viewport = this._level.viewport;
        var tw2: Tweenie = viewport2.tw;
        tw2.create_(function(): Dynamic {
            return viewport2.zoom;
        }, function(var1: Dynamic): Void {
            viewport2.set_zoom(cast(var1, Float));
        }, null, 1.3, null, 300.0).update(viewport2.updateSizes);
        var cd4: tool.Cooldown = this.cd;
        cd4._unsetK(-1746927616);
        super.interruptSkills();
        this.unlockAi();
        this.tpAwayFromHero(delay, true, true);
        HUD.ME.hideBossBar();
        super.enableBar(16711680, true);
        for (ammo in (cast pr.Level.inlineL41(this._level.entitiesByClass, 60619) : Array<en.loot.Ammo>)) {
            if (ammo.snappedEnt != null && Std.is(ammo.snappedEnt, en.Mob)) {
                ammo.fallFromEntity(true);
            }
        }
        for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 30847) : Array<en.inter.door.BossDoor>)) {
            e.openAndUnlock();
        }
        this.setDotsResistance(true);
        super.removeAllAffects(5);
        super.removeAllAffects(27);
        super.removeAllAffects(80);
        super.removeAllAffects(76);
    }

    public function tpResistance(state: Bool): Void {
        super.removeAllAffects(8);
        super.removeAllAffects(23);
        super.removeAllAffects(15);
        super.removeAllAffects(10);
        super.removeAllAffects(133);
        this.setDotsResistance(state);
        if (state) {
            this.setAffectS(80, 1.5);
        } else {
            super.removeAllAffects(80);
        }
    }

    public function setDotsResistance(state: Bool): Void {
        this.hasDotsResistance = state;
        if (state) {
            super.setAffectResist(88, 1.0);
            super.setAffectResist(89, 1.0);
            super.setAffectResist(90, 1.0);
            super.setAffectResist(91, 1.0);
            super.setAffectResist(15, 1.0);
            super.setAffectResist(23, 1.0);
            super.setAffectResist(46, 1.0);
            super.setAffectResist(133, 1.0);
            super.setAffectResist(8, 1.0);
            super.setAffectResist(10, 1.0);
        } else {
            super.setAffectResist(88, 0.45);
            super.setAffectResist(89, 0.45);
            super.setAffectResist(90, 0.45);
            super.setAffectResist(91, 0.45);
            super.setAffectResist(15, 0.5);
            super.setAffectResist(23, 0.5);
            super.setAffectResist(46, 0.5);
            super.setAffectResist(133, 0.8);
            super.setAffectResist(8, 0.8);
            super.setAffectResist(10, 0.7);
        }
    }

    public override function onBreach(a: tool.atk.AttackData): Void {
        if (this.hasDotsResistance) {
            return;
        }
        var s: OldSkill = this.getChargingOldSkill();
        if (s != null && s.id == "teleport") {
            return;
        }
        super.onBreach(a);
    }

    public function sendToGround(): Void {
        super.enableAllPhysics();
        this.dx *= 0.1;
        if (this.dy < 0.0) {
            this.dy *= 0.1;
        }
        super.removeAllAffects(80);
        this.bump(0.0, 1.0, null);
        this.setAffectS(80, 99999.0);
    }

    public function startDeathAnim(): Void {
        this.playingDeathAnim = true;
        this.sendToGround();
    }

    public function startPotionAnim(): Void {
        this.playingPotionAnim = true;
        this.sendToGround();
    }

    public function endPotionAnim(): Void {
        this.playingPotionAnim = false;
    }

    public override function onDie(): Void {
        var rtSelf = this;
        if (this.inThirdBossFight) {
            this.manager.onAmazonDeath();
        }
        var loots: Array<tool.InventItem>;
        if (this.inThirdBossFight && this.manager.activeAmazon.length == 1) {
            if (this._level.game.isTraining() && !this._level.game.hero.cd.fastCheck.exists(771751936)) {
                this._level.game.delayer.addS(null, this.tpHeroBackToTraining, 1.0);
                Audio.ME.stopOverrideMusic(null);
                return;
            }
            var hero: en.Hero = this._level.game.hero;
            var lootGen: level.LootGen = new level.LootGen((this._level == null ? null : this._level.game.user), [this._level.map], this._level.map.seed, new tool.TierDistribution(), hero, false, true);
            lootGen.rseed = new Rand(lootGen.baseSeed + 667);
            lootGen.initPools();
            var item: tool.InventItem = tool.InventItem.fromItem("GreedGem", null);
            var i: Int = 0;
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            var propsGemDropSize: Null<Int> = this._infos.props.gemDropSize;
            while (i < cast(propsGemDropSize, Int)) {
                i++;
                super.addToLoot(LootType.InvItem(item));
            }
            if (!pr.Game.ME.isBossRush()) {
                Achievements.setAchievement(EAchievement.FIGHT_BEAT_AMAZONS);
                if (hero != null && !hero.destroyed && hero.shouldGetFlawlessAchievement()) {
                    Achievements.setAchievement(EAchievement.FIGHT_BEAT_AMAZONS_NODAMAGE);
                    var var106: User = (this._level == null ? null : this._level.game.user);
                    var106.story.setBitFlag(tool.HeadCheckHelper.flawlessHeadFlagName, tool.HeadCheckHelper.getBossFlawlessFlagIndex(this.type), true);
                    if (tool.HeadCheckHelper.checkFlawless(null)) {
                        var var115: User = (this._level == null ? null : this._level.game.user);
                        var115.itemMeta.unlockItem("Flawless");
                        this._level.game.log.head("Flawless");
                    }
                }
                if (this._infos == null) {
                    this._infos = Data.mob.byId.get(this.type);
                }
                var checkBoss2: Bool;
                checkBoss2 = tool.HeadCheckHelper.checkBoss(this._infos.id, null);
                if (checkBoss2) {
                    var gameLog: LogManager;
                    gameLog = this._level.game.log;
                    if (this._infos == null) {
                        this._infos = Data.mob.byId.get(this.type);
                    }
                    gameLog.head(tool.HeadCheckHelper.getBossHead(this._infos.id));
                }
                if (hero.life == 1 && tool.HeadCheckHelper.unlockHead("BlowTorchBlack")) {
                    this._level.game.log.head("BlowTorchBlack");
                }
                if (this.lastAtkData.sourceWeapon != null && Std.is(this.lastAtkData.sourceWeapon, tool.weap.FlameThrower) && tool.HeadCheckHelper.unlockHead("BlowTorchRed")) {
                    this._level.game.log.head("BlowTorchRed");
                }
                var var165: User = (this._level == null ? null : this._level.game.user);
                var br_getDifficulty2: Int;
                br_getDifficulty2 = var165.br_getDifficulty();
                if (br_getDifficulty2 >= 3) {
                    var nbScrolls: Int;
                    nbScrolls = this._level.map.infos.quarterUpsBC3;
                    var var173: User = (this._level == null ? null : this._level.game.user);
                    if (var173.br_getDifficulty() >= 4) {
                        nbScrolls += this._level.map.infos.quarterUpsBC4;
                    }
                    i = 0;
                    while (i < nbScrolls) {
                        i++;
                        super.addToLoot(LootType.InvItem(tool.InventItem.fromItem("QuarterUp", null)));
                    }
                }
                loots = [lootGen.pickAny(1, 0, 0), lootGen.pickAny(0, 1, 0)];
                for (item in loots) {
                    if (item == null) {
                        continue;
                    }
                    lootGen.finalizeItem(item, Std.int(cast 1), (this._level == null ? null : (this._level == null ? null : this._level.map).getRoomAt(this.cx, this.cy)), ["boss"]);
                    var var226: User = (this._level == null ? null : this._level.game.user);
                    var var231: Int;
                    var231 = var226.itemMeta.f_getMaxUpgradeLevel() + 1;
                    for (up in 1...var231) {
                        var game2: pr.Game;
                        game2 = this._level.game;
                        var user2: User;
                        user2 = game2.user;
                        if (!(game2.user.itemMeta.f_getIngameLootRatio(up) >= Math.random())) {
                            break;
                        }
                        if (item.canReceiveAffix("QualityUp") && !item.hasAffix("Cursed") && !item.hasTag("RustyItem") && !item.hasTag("DualWeaponOffhand")) {
                            lootGen.upgradeAndRerollItem(item, up);
                        }
                    }
                    super.addToLoot(LootType.InvItem(item));
                }
                if (this._infos == null) {
                    this._infos = Data.mob.byId.get(this.type);
                }
                var all: Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>;
                all = ([] : Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>);
                for (var59 in this._infos.blueprints) {
                    var var265: User = (rtSelf._level == null ? null : rtSelf._level.game.user);
                    var hasUnlockedItem2: Bool;
                    hasUnlockedItem2 = var265.itemMeta.hasUnlockedItem(var59.item);
                    if (!hasUnlockedItem2) {
                        var var272: User = (rtSelf._level == null ? null : rtSelf._level.game.user);
                        if (!var272.itemMeta.hasRevealedItem(var59.item)) {
                            all.push(var59);
                        }
                    }
                }
                if (all.length != 0) {
                    var var61: ((Dynamic, Dynamic) -> Int) = (((a, b) -> -Reflect.compare((a : Data.Mob_blueprints).rarity.chance, (b : Data.Mob_blueprints).rarity.chance)) == null ? null : (a, b) -> -Reflect.compare((a : Data.Mob_blueprints).rarity.chance, (b : Data.Mob_blueprints).rarity.chance));
                    all.sort(var61);
                    var drop: en.Loot;
                    drop = null;
                    var var322: Int;
                    var var63: en.loot.Blueprint;
                    if (all[0].item != "ServanteDefault") {
                        if (all[0].item != "Servante1") {
                            if (all[0].item != "Servante2") {
                                if (all[0].item != "Servante3") {
                                    if (all[0].item == "Servante4") {
                                        if (this.canDropServantSkin()) {
                                            var322 = all[0].minDifficulty;
                                            if (this._level.game.user.br_getDifficulty() >= var322) {
                                                var63 = new en.loot.Blueprint(this._level, this.cx, this.cy, all[0].item);
                                                var63.init();
                                                drop = var63;
                                            }
                                        }
                                    } else {
                                        if (all[0].item != "FlawlessServante") {
                                            var blueprint: en.loot.Blueprint;
                                            blueprint = new en.loot.Blueprint(this._level, this.cx, this.cy, all[0].item);
                                            blueprint.init();
                                            drop = blueprint;
                                        }
                                    }
                                } else {
                                    if (this.canDropServantSkin()) {
                                        var322 = all[0].minDifficulty;
                                        if (this._level.game.user.br_getDifficulty() >= var322) {
                                            var63 = new en.loot.Blueprint(this._level, this.cx, this.cy, all[0].item);
                                            var63.init();
                                            drop = var63;
                                        }
                                    }
                                }
                            } else {
                                if (this.canDropServantSkin()) {
                                    var322 = all[0].minDifficulty;
                                    if (this._level.game.user.br_getDifficulty() >= var322) {
                                        var63 = new en.loot.Blueprint(this._level, this.cx, this.cy, all[0].item);
                                        var63.init();
                                        drop = var63;
                                    }
                                }
                            }
                        } else {
                            if (this.canDropServantSkin()) {
                                var322 = all[0].minDifficulty;
                                if (this._level.game.user.br_getDifficulty() >= var322) {
                                    var63 = new en.loot.Blueprint(this._level, this.cx, this.cy, all[0].item);
                                    var63.init();
                                    drop = var63;
                                }
                            }
                        }
                    } else {
                        if (this.canDropServantSkin()) {
                            var322 = all[0].minDifficulty;
                            if (this._level.game.user.br_getDifficulty() >= var322) {
                                var63 = new en.loot.Blueprint(this._level, this.cx, this.cy, all[0].item);
                                var63.init();
                                drop = var63;
                            }
                        }
                    }
                    if (drop != null) {
                        var var66: Float = (null == null ? Math.random() : (null : () -> Dynamic)());
                        drop.dx = -0.25 + (0.25 - -0.25) * var66;
                    }
                    if (hero.shouldGetFlawlessAchievement()) {
                        if (all[all.length - 1].item == "FlawlessServante") {
                            var drop1: en.loot.Blueprint;
                            drop1 = new en.loot.Blueprint(this._level, this.cx, this.cy, "FlawlessServante");
                            drop1.init();
                            var var375: Float = (null == null ? Math.random() : (null : () -> Dynamic)());
                            drop1.dx = -0.25 + (0.25 - -0.25) * var375;
                        }
                    }
                }
            }
            hero.noDamageDuringBossBattle = null;
        }
        if (this._level.game.isBossRush()) {
            this._level.game.bossRush.onBossDeath(this);
        }
        if (this.loots != null) {
            var rtLoot: Array<LootType> = cast ArrayStd.shuffle(this.loots, null);
        }
        super.onDie();
    }

    public function canDropServantSkin(): Bool {
        return true;
    }

    public function tpAwayFromHero(delay: Float = 1.0, forced: Bool = false, _endBossFight: Bool = false): Void {
        if ((!this.tpAwayFromHeroBool || forced) && !this.cd.fastCheck.exists(1044381696)) {
            this.tpResistance(true);
            super.removeAllAffects(8);
            this.tpAwayFromHeroBool = true;
            super.interruptSkills();
            this.spr.get_anim().stopWithStateAnims();
            if (!this.onWall && !this.spinning && !this.dashPhase) {
                this.spr.get_anim().play("jumpLoad", null, null).stopOnLastFrame();
            }
            this.endBossFightBool = _endBossFight;
            if (!_endBossFight) {
                this.setDotsResistance(true);
                this.invicibleOutsideBossRoom = true;
            } else {
                this.invicibleOutsideBossRoom = false;
                this.manager.fightAmazonIndex = 0;
                this.hasFight = false;
            }
            var cd2: tool.Cooldown = this.cd;
            cd2._setF(1044381696, delay * this.cd.baseFps, false);
        }
    }

    public override function applyAttackResult(a: tool.atk.AttackData): Void {
        if ((!this.invicibleOutsideBossRoom || this.invicibleOutsideBossRoom && this.insideRoom()) && !this.cd.fastCheck.exists(1048576000)) {
            super.applyAttackResult(a);
        }
        if (!this.inBossRoom()) {
            this.capChaseLife();
            this.checkForFleeDuringChase();
        }
    }

    public override function tryToPreventDeath(a: tool.atk.AttackData, prevLife: Float): Bool {
        super.tryToPreventDeath(a, prevLife);
        if (!this.inBossRoom()) {
            this.capChaseLife();
            return true;
        }
        return false;
    }

    public function checkForFleeDuringChase(): Void {
        if (this.fledChase) {
            return;
        }
        var lifeRatio: Float = super.getLifeRatio();
        if (this.chaseFleeingLife >= lifeRatio) {
            this.fleeDuringChase();
        }
    }

    public function fleeDuringChase(): Void {
        this.fledChase = true;
        this.setAffectS(27, 99999.0);
        this.setDotsResistance(true);
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(1042284544, 99999.0 * this.cd.baseFps, false);
        this.move.stop();
        super.interruptSkills();
        var cd3: tool.Cooldown = this.cd;
        cd3._setF(-1730150400, 1.25 * this.cd.baseFps, false);
        var stopOnLastFrame2: AnimManager = this.spr.get_anim().play("rise", null, null).reverse().stopOnLastFrame();
        if (!stopOnLastFrame2.destroyed && stopOnLastFrame2.stack.length > 0) {
            stopOnLastFrame2.stack[stopOnLastFrame2.stack.length - 1].speed = 0.6;
        }
        var audioTmp1 = this._level.lAudio;
        var loaderTmp1 = hxd.Res.get_loader();
        audioTmp1.playEvent((cast loaderTmp1.loadCache("sfx/enm/enm_amazon_b_charge4.wav", hxd.res.Sound) : hxd.res.Sound), cast 1, null, null);
        this._level.fx.servantChaseDefeat(this);
    }

    public function resetFledDuringChase(): Void {
        this.setDotsResistance(false);
        this.fledChase = false;
        super.removeAllAffects(27);
    }

    public function capChaseLife(): Void {
        if (super.getLifeRatio() < this.chaseLifeCap) {
            this.life = Std.int(this.maxLife * this.chaseLifeCap);
        }
    }

    public function applyBossRushModifier(bossRushProps: Rows.BossRushBossesRowProps): Void {
        this.bossRushModifiers.enabled = true;
        super.initLife(this.maxLife * tool.bossRush.BossRushMode.getBossLifePrctModifier(), null);
    }

    public function checkForBossRushEnrage(): Void {
        if (!this._level.game.isBossRush()) {
            return;
        }
        for (s in this.manager.activeAmazon) {
            if (s.amazon != null && s.amazon != this) {
                var var29: Bool;
                if (!this.dashPhase && !this.spinning && !this.cd.fastCheck.exists(73400320)) {
                    var sAmazon: en.mob.AmazonBase;
                    sAmazon = s.amazon;
                    if (sAmazon._level != null) {
                        var var16: LevelMap;
                        if (sAmazon._level == null) {
                            var16 = null;
                        } else {
                            var16 = sAmazon._level.map;
                        }
                        if (var16 != null) {
                            var var51: LevelMap;
                            if (sAmazon._level == null) {
                                var51 = null;
                            } else {
                                var51 = sAmazon._level.map;
                            }
                            var cx2: Int;
                            cx2 = sAmazon.cx;
                            var var55: Int;
                            var55 = sAmazon.cy + 1;
                            var var79: LevelMap;
                            var var81: Int;
                            var var82: Int;
                            if ((var51.hasColl(cx2, var55)) && sAmazon.yr >= (sAmazon._level == null ? null : sAmazon._level.map).getGroundYr(sAmazon.cx, sAmazon.cy, sAmazon.xr, sAmazon.yr) && sAmazon.dy == 0.0) {
                                var29 = true;
                            } else {
                                if (!sAmazon.ignoreSlopes && Math.abs(sAmazon.dy) < 0.1) {
                                    if (sAmazon._level == null) {
                                        var79 = null;
                                    } else {
                                        var79 = sAmazon._level.map;
                                    }
                                    var81 = sAmazon.cx;
                                    var82 = sAmazon.cy;
                                    var29 = var81 >= 0 && var81 < var79.wid && var82 >= 0 && var82 < var79.hei && var79.collisions[var81 + var82 * var79.wid] & 512 != 0;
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
                } else {
                    var29 = false;
                }
                if (var29) {
                    s.amazon.spr.get_anim().play("rage", null, null);
                }
                if (this._level.game.bossRush.getDifficulty() == tool.bossRush.BossRushModeDifficulty.Hard) {
                    s.amazon.bossRushModifiers.modifiersEnabled = true;
                }
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.AmazonBase.__eclids;
    }

}
