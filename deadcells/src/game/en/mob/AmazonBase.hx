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
    public static var __eclids: Array<Int> = [31269, 32068, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.AmazonBase);

    public var tpAwayFromHeroBool: Bool;
    public var manager: en.AmazonManager;
    public var teleportTo: tool.CPoint;
    public var spinning: Bool;
    public var dashPhase: Bool;
    public var currentBossRoom: Room;
    public var playingDelayTpAction: Bool;
    public var sisters: Array<Entity>;
    public var didTriggerDoor: Bool;
    public var inFirstBossFight: Bool;
    public var inSecondBossFight: Bool;
    public var inThirdBossFight: Bool;
    public var didIntroduce: Bool;
    public var nextIsTPBool: Bool;
    public var endBossFightBool: Bool;
    public var onWall: Bool;
    public var hasFight: Bool;
    public var waitTimeDesync: Float;
    public var teleJump: tool.skill.mobSkill.TeleJump;
    public var currentSkill: Int;
    public var invicibleOutsideBossRoom: Bool;
    public var hasDotsResistance: Bool;
    public var fatalFallsMarker: Array<tool.CRect>;
    public var chaseFleeingLife: Float;
    public var chaseLifeCap: Float;
    public var fledChase: Bool;
    public var playingPotionAnim: Bool;
    public var playingDeathAnim: Bool;
    public var bossRushModifiers: { var enabled: Bool; var modifiersEnabled: Bool; };

    public function new(lvl: pr.Level, x: Int, y: Int, k: String, dmgTier: Int, lifeTier: Int, revealImmediatly: Bool) {
        this.playingDeathAnim = false;
        this.playingPotionAnim = false;
        this.chaseLifeCap = 0.4;
        this.chaseFleeingLife = 0.6;
        this.fatalFallsMarker = null;
        this.hasDotsResistance = false;
        this.invicibleOutsideBossRoom = false;
        this.currentSkill = -100;
        this.waitTimeDesync = 0.0;
        this.hasFight = false;
        this.onWall = false;
        this.endBossFightBool = false;
        this.nextIsTPBool = false;
        this.didIntroduce = false;
        this.inThirdBossFight = false;
        this.inSecondBossFight = false;
        this.inFirstBossFight = false;
        this.didTriggerDoor = false;
        this.playingDelayTpAction = false;
        this.currentBossRoom = null;
        this.dashPhase = false;
        this.spinning = false;
        this.tpAwayFromHeroBool = false;
        super(lvl, x, y, k, dmgTier, lifeTier);
        this.manager = (pr.Level.inlineL41(this._level.entitiesByClass, 26020) : Array<Dynamic>)[0];
        this.lootDropDelay = 1.0;
        this.bossRushModifiers = { enabled: false, modifiersEnabled: true };
    }

    public static function create(lvl: pr.Level, x: Int, y: Int, k: String, dmgTier: Int, lifeTier: Int, revealImmediatly: Bool): en.mob.AmazonBase {
        var e: en.mob.AmazonBase = new en.mob.AmazonBase(lvl, x, y, k, dmgTier, lifeTier, revealImmediatly);
        e.init();
        return e;
    }

    public function get_inBossFight(): Bool {
        if (!this.inFirstBossFight && !this.inSecondBossFight) {
            return this.inThirdBossFight;
        }
        return true;
    }

    public override function onCooldownEnd(k: String, idx: Int): Void {
        var oldSkill: OldSkill;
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
        var cdInst: tool.Cooldown.CdInst;
        super.init();
        this.setAmazonGlow();
        super.setAffectResist(9, 1.0);
        this.setDotsResistance(false);
        var cd2: tool.Cooldown = this.cd;
        var var23: Float = Math.ffloor(4.0 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(150994944);
        if (get2 == null || var23 >= get2.frames || !false) {
            if (var23 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var23;
                } else {
                    cdInst = new tool.Cooldown.CdInst(150994944, var23);
                    cd2.fastCheck.set(150994944, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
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
            var var10: { var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; } = { inner: glowInnerColor2, outer: this._infos.glowOuterColor, key: en.mob.AmazonBase.FLASK_GLOW_KEY };
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            var glowInnerColor3: Int = cast(this._infos.glowInnerColor, Int);
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            var var14: hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = new hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>(2);
            var14[0] = cast var10;
            var14[1] = cast { inner: glowInnerColor3, outer: this._infos.glowOuterColor, key: en.mob.AmazonBase.FFOOFF_GLOW_KEY };
            var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = cast hl.types.ArrayObj.alloc(var14);
            super.setGlowDatas(colorsData, null);
        }
    }

    public function registerToManager(): Void {
        tool.log.LogUtils.logError("registerToManager not overriden", cast { fileName: "src/en/mob/AmazonBase.hx", lineNumber: 144, className: "en.mob.AmazonBase", methodName: "registerToManager" });
    }

    public function tpInsideBossRoom(delay: Float = 1.0): Void {
        var cdInst: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        if (this.insideRoom() || this.cd.fastCheck.exists(1042284544)) {
            return;
        }
        super.setAffectResist(9, 1.0);
        this.setDotsResistance(false);
        var cd2: tool.Cooldown = this.cd;
        var var31: Float = Math.ffloor(99999.0 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1056964608);
        if (get2 == null || var31 >= get2.frames || !false) {
            if (var31 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var31;
                } else {
                    cdInst = new tool.Cooldown.CdInst(1056964608, var31);
                    cd2.fastCheck.set(1056964608, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        this.tpAwayFromHeroBool = false;
        this.spr.get_anim().play("jumpLoad", null, null).stopOnLastFrame();
        if (!this.cd.fastCheck.exists(1059061760)) {
            var cd3: tool.Cooldown = this.cd;
            var var62: Float = Math.ffloor(delay * this.cd.baseFps * 1000.0) / 1000.0;
            var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(1059061760);
            if (get3 == null || var62 >= get3.frames || !false) {
                if (var62 <= 0.0 && get3 != null) {
                    if (get3 != null) {
                        cd3.cdList.remove(get3);
                        get3.frames = 0.0;
                        cd3.fastCheck.remove(get3.k);
                    }
                } else {
                    if (get3 != null) {
                        get3.frames = var62;
                    } else {
                        cdInst2 = new tool.Cooldown.CdInst(1059061760, var62);
                        cd3.fastCheck.set(1059061760, cdInst2);
                        cd3.cdList.push(cdInst2);
                    }
                }
            }
        }
    }

    public function getNextIsTpWaitTime(): Float {
        return 0.2;
    }

    public function nextIsTp(): Void {
        var remainingCharge: Float;
        var chargingOldSkill: OldSkill;
        var var25: Float;
        var remainingCharge1: Float;
        var cd3: tool.Cooldown;
        var cd2: tool.Cooldown;
        var var33: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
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
            var9 = super.hasSkillCharging();
            if (!var9 && !this.spinning && !this.dashPhase) {
                this.tpAwayFromHero(0.1, true, false);
            } else {
                if (this.spinning || this.dashPhase) {
                    this.nextIsTPBool = true;
                }
                if (super.hasSkillCharging()) {
                    remainingCharge = 0.0;
                    chargingOldSkill = this.getChargingOldSkill();
                    if (chargingOldSkill.chargeF > 0.0) {
                        var25 = chargingOldSkill.framesToSec(chargingOldSkill.chargeF);
                    } else {
                        var25 = 0.0;
                    }
                    remainingCharge1 = var25 + this.getChargingOldSkill().lockControlsAfterUseS;
                    cd3 = this.cd;
                    cd2 = this.cd;
                    remainingCharge1 += this.getNextIsTpWaitTime();
                    remainingCharge1 *= cd2.baseFps;
                    var33 = Math.ffloor(remainingCharge1 * 1000.0) / 1000.0;
                    get2 = cd3.fastCheck.get(1046478848);
                    if (get2 == null || var33 >= get2.frames || !false) {
                        if (var33 <= 0.0 && get2 != null) {
                            if (get2 != null) {
                                cd3.cdList.remove(get2);
                                get2.frames = 0.0;
                                cd3.fastCheck.remove(get2.k);
                            }
                        } else {
                            if (get2 != null) {
                                get2.frames = var33;
                            } else {
                                cdInst = new tool.Cooldown.CdInst(1046478848, var33);
                                cd3.fastCheck.set(1046478848, cdInst);
                                cd3.cdList.push(cdInst);
                            }
                        }
                    }
                }
            }
        }
    }

    public function inBossRoom(): Bool {
        var var1: Room;
        var var3: LevelMap;
        var var12: Room;
        var var14: LevelMap;
        if (this._level == null) {
            var1 = null;
        } else {
            if (this._level == null) {
                var3 = null;
            } else {
                var3 = this._level.map;
            }
            var1 = var3.getRoomAt(this.cx, this.cy);
        }
        if (var1 == null) {
            return false;
        }
        if (this._level == null) {
            var12 = null;
        } else {
            if (this._level == null) {
                var14 = null;
            } else {
                var14 = this._level.map;
            }
            var12 = var14.getRoomAt(this.cx, this.cy);
        }
        return var12.rType == "Boss";
    }

    public function insideRoom(): Bool {
        var var4: Room;
        var var6: LevelMap;
        var var26: Room;
        var var28: LevelMap;
        var cx2: Int;
        var cy2: Int;
        var var17: Bool;
        var gameHero: en.Hero = this._level.game.hero;
        if (gameHero._level == null) {
            var4 = null;
        } else {
            if (gameHero._level == null) {
                var6 = null;
            } else {
                var6 = gameHero._level.map;
            }
            var4 = var6.getRoomAt(gameHero.cx, gameHero.cy);
        }
        if (var4 == null) {
            return false;
        }
        var gameHero2: en.Hero = this._level.game.hero;
        if (gameHero2._level == null) {
            var26 = null;
        } else {
            if (gameHero2._level == null) {
                var28 = null;
            } else {
                var28 = gameHero2._level.map;
            }
            var26 = var28.getRoomAt(gameHero2.cx, gameHero2.cy);
        }
        var mRects: Array<tool.CRect> = var26.getMarkerRects("CustomEntity", "dashMode");
        for (marker in mRects) {
            if (marker != null) {
                cx2 = this.cx;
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
        var var18: pr.Game;
        var hero2: en.Hero;
        var y: Int;
        var var22: LevelMap;
        var var25: LevelMap;
        var var104: Bool;
        var var106: LevelMap;
        var var111: Int;
        var var32: Bool;
        var var33: SpotFlags;
        var var117: Int;
        var var122: Bool;
        var pt: tool.CPoint;
        var var146: tool.DecisionHelper.DecisionElement;
        var score2: Float;
        var item2: tool.CPoint;
        var heroCx: Null<Float>;
        var heroCy: Null<Float>;
        var cx3: Float;
        var cy3: Float;
        var cx2: Float;
        var cy2: Float;
        var var176: Float;
        var cx4: Float;
        var cy4: Float;
        var var181: Float;
        var var182: Float;
        var var203: tool.DecisionHelper.DecisionElement;
        var score3: Float;
        var item3: tool.CPoint;
        var heroCx2: Null<Float>;
        var var228: Null<Float>;
        var cx5: Float;
        var cy5: Float;
        var cx6: Float;
        var cy6: Float;
        var var244: Float;
        var cx7: Float;
        var cy7: Float;
        var var249: Float;
        var var250: Float;
        var var271: tool.DecisionHelper.DecisionElement;
        var score4: Float;
        var item4: tool.CPoint;
        var heroCx3: Null<Float>;
        var heroCy2: Null<Float>;
        var cx8: Float;
        var cy8: Float;
        var cx9: Float;
        var cy9: Float;
        var var310: Float;
        var cx10: Float;
        var cy10: Float;
        var var315: Float;
        var var316: Float;
        var dhElementsCount4: Int;
        var var345: tool.DecisionHelper.DecisionElement;
        var score5: Float;
        var item5: tool.CPoint;
        var amazonCx2: Null<Float>;
        var amazonCy2: Null<Float>;
        var cx11: Float;
        var cy11: Float;
        var cx12: Float;
        var cy12: Float;
        var var53: Float;
        var cx13: Float;
        var cy13: Float;
        var var385: Float;
        var var386: Float;
        var amazonCx: Null<Float>;
        var amazonCy: Null<Float>;
        var cx14: Float;
        var cy14: Float;
        var cx15: Float;
        var cy15: Float;
        var var415: Float;
        var var416: Float;
        var cx16: Float;
        var cy16: Float;
        var var421: Float;
        var var422: Float;
        var item6: tool.CPoint;
        var var458: LevelMap;
        var var64: Platform;
        var var471: tool.DecisionHelper.DecisionElement;
        var var514: tool.DecisionHelper.DecisionElement;
        var debug: Bool = false;
        var lx: Int = this.cx;
        var rx: Int = this.cx;
        var pts: Array<tool.CPoint> = ([] : Array<tool.CPoint>);
        var var71: Int = rx + 2;
        for (x in lx - 2...var71) {
            var18 = pr.Game.ME;
            hero2 = var18.hero;
            y = var18.hero.cy;
            while (y > 0) {
                if (this._level == null) {
                    var22 = null;
                } else {
                    var22 = this._level.map;
                }
                if (x < 0 || x >= var22.wid || y < 0 || y >= var22.hei || var22.collisions[x + y * var22.wid] & 1 != 0) {
                    if (this._level == null) {
                        var25 = null;
                    } else {
                        var25 = this._level.map;
                    }
                    var104 = !(x < 0 || x >= var25.wid || y - 1 < 0 || y - 1 >= var25.hei || var25.collisions[x + (y - 1) * var25.wid] & 1 != 0);
                } else {
                    var104 = false;
                }
                if (var104) {
                    if (this._level == null) {
                        var106 = null;
                    } else {
                        var106 = this._level.map;
                    }
                    var111 = x + y * var106.wid;
                    if (var111 >= var106.fastSpots.length) {
                        var32 = false;
                    } else {
                        var33 = var106.fastSpots[var111];
                        if (var33 != null) {
                            if (31 < 23) {
                                var117 = var33.high;
                            } else {
                                var117 = var33.low;
                            }
                            var32 = var117 & 1 << 23 != 0;
                        } else {
                            var32 = false;
                        }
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
        if (debug) {
            for (pt in pts) {
                this._level.fx.markerCase(pt.cx, pt.cy, 47615, cast 10);
            }
        }
        var dh: tool.DecisionHelper = new tool.DecisionHelper((cast pts : Array<Dynamic>));
        if (!far) {
            var dhElementsCount: Int = dh.elementsCount;
            for (var139 in 0...dhElementsCount) {
                if (!dh.all[var139].out) {
                    var146 = dh.all[var139];
                    score2 = var146.score;
                    item2 = dh.all[var139].item;
                    heroCx = (this._level.game.hero.cx : Float);
                    heroCy = (this._level.game.hero.cy : Float);
                    if (null != null) {
                        cx3 = item2.cx;
                        cy3 = item2.cy;
                        cx2 = null.cx;
                        cy2 = null.cy;
                        var176 = Math.sqrt((cx3 - cx2) * (cx3 - cx2) + (cy3 - cy2) * (cy3 - cy2));
                    } else {
                        cx4 = item2.cx;
                        cy4 = item2.cy;
                        var181 = cast(heroCx, Float);
                        var182 = cast(heroCy, Float);
                        var176 = Math.sqrt((cx4 - var181) * (cx4 - var181) + (cy4 - var182) * (cy4 - var182));
                    }
                    var146.score = score2 + var176 * -0.5;
                }
            }
        } else {
            var dhElementsCount2: Int = dh.elementsCount;
            for (var195 in 0...dhElementsCount2) {
                if (!dh.all[var195].out) {
                    var203 = dh.all[var195];
                    score3 = var203.score;
                    item3 = dh.all[var195].item;
                    heroCx2 = (this._level.game.hero.cx : Float);
                    var228 = (this._level.game.hero.cy - 30 : Float);
                    if (null != null) {
                        cx5 = item3.cx;
                        cy5 = item3.cy;
                        cx6 = null.cx;
                        cy6 = null.cy;
                        var244 = Math.sqrt((cx5 - cx6) * (cx5 - cx6) + (cy5 - cy6) * (cy5 - cy6));
                    } else {
                        cx7 = item3.cx;
                        cy7 = item3.cy;
                        var249 = cast(heroCx2, Float);
                        var250 = cast(var228, Float);
                        var244 = Math.sqrt((cx7 - var249) * (cx7 - var249) + (cy7 - var250) * (cy7 - var250));
                    }
                    var203.score = score3 + var244 * -7.0;
                }
            }
        }
        if (close) {
            var dhElementsCount3: Int = dh.elementsCount;
            for (var263 in 0...dhElementsCount3) {
                if (!dh.all[var263].out) {
                    var271 = dh.all[var263];
                    score4 = var271.score;
                    item4 = dh.all[var263].item;
                    heroCx3 = (this._level.game.hero.cx : Float);
                    heroCy2 = (this._level.game.hero.cy : Float);
                    if (null != null) {
                        cx8 = item4.cx;
                        cy8 = item4.cy;
                        cx9 = null.cx;
                        cy9 = null.cy;
                        var310 = Math.sqrt((cx8 - cx9) * (cx8 - cx9) + (cy8 - cy9) * (cy8 - cy9));
                    } else {
                        cx10 = item4.cx;
                        cy10 = item4.cy;
                        var315 = cast(heroCx3, Float);
                        var316 = cast(heroCy2, Float);
                        var310 = Math.sqrt((cx10 - var315) * (cx10 - var315) + (cy10 - var316) * (cy10 - var316));
                    }
                    var271.score = score4 + var310 * -15.0;
                }
            }
        }
        this.checkSisters(true);
        if (this.insideRoom()) {
            for (s in this.manager.activeAmazon) {
                if (s.amazon != null && s.amazon != this) {
                    dhElementsCount4 = dh.elementsCount;
                    for (var337 in 0...dhElementsCount4) {
                        if (!dh.all[var337].out) {
                            var345 = dh.all[var337];
                            score5 = var345.score;
                            item5 = dh.all[var337].item;
                            amazonCx2 = (s.amazon.cx : Float);
                            amazonCy2 = (s.amazon.cy : Float);
                            if (null != null) {
                                cx11 = item5.cx;
                                cy11 = item5.cy;
                                cx12 = null.cx;
                                cy12 = null.cy;
                                var53 = Math.sqrt((cx11 - cx12) * (cx11 - cx12) + (cy11 - cy12) * (cy11 - cy12));
                            } else {
                                cx13 = item5.cx;
                                cy13 = item5.cy;
                                var385 = cast(amazonCx2, Float);
                                var386 = cast(amazonCy2, Float);
                                var53 = Math.sqrt((cx13 - var385) * (cx13 - var385) + (cy13 - var386) * (cy13 - var386));
                            }
                            amazonCx = (s.amazon.cx : Float);
                            amazonCy = (s.amazon.cy : Float);
                            if (null != null) {
                                cx14 = item5.cx;
                                cy14 = item5.cy;
                                cx15 = null.cx;
                                cy15 = null.cy;
                                var415 = Math.sqrt((cx14 - cx15) * (cx14 - cx15) + (cy14 - cy15) * (cy14 - cy15));
                                var416 = var415;
                            } else {
                                cx16 = item5.cx;
                                cy16 = item5.cy;
                                var421 = cast(amazonCx, Float);
                                var422 = cast(amazonCy, Float);
                                var415 = Math.sqrt((cx16 - var421) * (cx16 - var421) + (cy16 - var422) * (cy16 - var422));
                                var416 = var415;
                            }
                            var345.score = score5 + 1.0 / ((var53 < 0.0 ? -var53 : var53) * (var415 < 0.0 ? -var416 : var416) * -100.0);
                        }
                    }
                }
            }
        }
        var dhElementsCount5: Int = dh.elementsCount;
        for (var443 in 0...dhElementsCount5) {
            if (!dh.all[var443].out) {
                item6 = dh.all[var443].item;
                if (this._level == null) {
                    var458 = null;
                } else {
                    var458 = this._level.map;
                }
                var64 = var458.platformGrid[item6.cx + item6.cy * var458.wid];
                var471 = dh.all[var443];
                var471.score += (var64 != null && var64.wid > 1 ? 2.0 : 0.0);
            }
        }
        if (far == false) {
            var dhElementsCount6: Int = dh.elementsCount;
            for (var482 in 0...dhElementsCount6) {
                if (!dh.all[var482].out && (function(pt: tool.CPoint): Bool {
        var var6: LevelMap;
        var mArray: Array<Dynamic>;
        var ptCx: Int;
        var ptCy: Int;
        var var15: Bool;
        if (this.life > 0 && !this.destroyed) {
            if (this._level == null) {
                var6 = null;
            } else {
                var6 = this._level.map;
            }
            var room: Room = var6.getRoomAt(pt.cx, pt.cy);
            if (room != null && room.hasMarker("CustomEntity", "behindDoor")) {
                mArray = room.getMarkerRects("CustomEntity", "behindDoor");
                for (marker in (cast mArray : Array<tool.CRect>)) {
                    if (marker != null) {
                        ptCx = pt.cx;
                        ptCy = pt.cy;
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
            var dhElementsCount7: Int = dh.elementsCount;
            for (var505 in 0...dhElementsCount7) {
                if (!dh.all[var505].out) {
                    var514 = dh.all[var505];
                    var514.score += (function(pt: tool.CPoint): Float {
        var var3: LevelMap;
        var mArray: Array<Dynamic>;
        var ptCx: Int;
        var ptCy: Int;
        var var15: Bool;
        var m: tool.CRect;
        var ptCx2: Int;
        var ptCy2: Int;
        var var56: Bool;
        if (this._level == null) {
            var3 = null;
        } else {
            var3 = this._level.map;
        }
        var room: Room = var3.getRoomAt(pt.cx, pt.cy);
        if (room != null) {
            if (room.hasMarker("CustomEntity", "noChase")) {
                mArray = room.getMarkerRects("CustomEntity", "noChase");
                for (marker in (cast mArray : Array<tool.CRect>)) {
                    if (marker != null) {
                        ptCx = pt.cx;
                        ptCy = pt.cy;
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
                m = room.getMarkerRect("CustomEntity", "dashMode");
                if (m != null) {
                    ptCx2 = pt.cx;
                    ptCy2 = pt.cy;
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
            var dhElementsCount8: Int = dh.elementsCount;
            for (var529 in 0...dhElementsCount8) {
                if (!dh.all[var529].out && (function(pt: tool.CPoint): Bool {
        var var3: LevelMap;
        var ptCx: Int;
        var ptCy: Int;
        var var12: Bool;
        if (this._level == null) {
            var3 = null;
        } else {
            var3 = this._level.map;
        }
        var room: Room = var3.getRoomAt(pt.cx, pt.cy);
        if (room != null && room.hasMarker("CustomEntity", "dashMode")) {
            var m: tool.CRect = room.getMarkerRect("CustomEntity", "dashMode");
            if (m != null) {
                ptCx = pt.cx;
                ptCy = pt.cy;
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
            var dhElementsCount9: Int = dh.elementsCount;
            for (var553 in 0...dhElementsCount9) {
                if (!dh.all[var553].out && (function(pt: tool.CPoint): Bool {
        var var3: LevelMap;
        var ptCx: Int;
        var ptCy: Int;
        var var15: Bool;
        if (this._level == null) {
            var3 = null;
        } else {
            var3 = this._level.map;
        }
        var room: Room = var3.getRoomAt(pt.cx, pt.cy);
        if (room != null && room.hasMarker("CustomEntity", "noChase")) {
            var mArray: Array<Dynamic> = room.getMarkerRects("CustomEntity", "noChase");
            for (marker in (cast mArray : Array<tool.CRect>)) {
                if (marker != null) {
                    ptCx = pt.cx;
                    ptCy = pt.cy;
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
        var dhElementsCount10: Int = dh.elementsCount;
        for (var577 in 0...dhElementsCount10) {
            if (!dh.all[var577].out && (function(pt: tool.CPoint): Bool {
        var var3: LevelMap;
        var ptCx: Int;
        var ptCy: Int;
        var var15: Bool;
        if (this._level == null) {
            var3 = null;
        } else {
            var3 = this._level.map;
        }
        var room: Room = var3.getRoomAt(pt.cx, pt.cy);
        if (room != null && room.hasMarker("CustomEntity", "noChaseBelow")) {
            var mArray: Array<Dynamic> = room.getMarkerRects("CustomEntity", "noChaseBelow");
            for (marker in (cast mArray : Array<tool.CRect>)) {
                if (marker != null) {
                    ptCx = pt.cx;
                    ptCy = pt.cy;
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
        var var12: (Void -> Float);
        var var14: ((Float) -> Void);
        var var33: (Void -> Float);
        var var35: ((Float) -> Void);
        var var50: (Void -> Float);
        var var52: ((Float) -> Void);
        var managerAfterImageAmazon2: HSprite = this.manager.afterImageAmazon;
        managerAfterImageAmazon2.posChanged = true;
        managerAfterImageAmazon2.scaleX = dir;
        this.manager.afterImageAmazon.alpha = 1.0;
        var managerAfterImageAmazon3: HSprite = this.manager.afterImageAmazon;
        managerAfterImageAmazon3.posChanged = true;
        managerAfterImageAmazon3.x = x;
        managerAfterImageAmazon3.posChanged = true;
        managerAfterImageAmazon3.y = y;
        var managerTw: Tweenie = this.manager.tw;
        var var11: (Void -> Dynamic) = () -> this.manager.afterImageAmazon.alpha;
        if (var11 == null) {
            var12 = null;
        } else {
            var12 = () -> cast(var11(), Float);
        }
        var var13: ((Dynamic) -> Void) = (_setV) -> this.manager.afterImageAmazon.alpha = cast(_setV, Float);
        var14 = var13;
        var _tween: Tween = managerTw.create_(var12, var14, null, 0.0, TType.TLinear, 200.0);
        var managerTw2: Tweenie = this.manager.tw;
        var var32: (Void -> Dynamic) = () -> this.manager.afterImageAmazon.x;
        if (var32 == null) {
            var33 = null;
        } else {
            var33 = () -> cast(var32(), Float);
        }
        var var34: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        var managerAfterImageAmazon: HSprite = this.manager.afterImageAmazon;
        managerAfterImageAmazon.posChanged = true;
        managerAfterImageAmazon.x = cast(_setV, Float);
    };
        var35 = var34;
        _tween = managerTw2.create_(var33, var35, null, this.manager.afterImageAmazon.x + 60.0 * dir, TType.TEaseOut, 200.0);
        var managerTw3: Tweenie = this.manager.tw;
        var var49: (Void -> Dynamic) = () -> this.manager.afterImageAmazon.y;
        if (var49 == null) {
            var50 = null;
        } else {
            var50 = () -> cast(var49(), Float);
        }
        var var51: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        var managerAfterImageAmazon: HSprite = this.manager.afterImageAmazon;
        managerAfterImageAmazon.posChanged = true;
        managerAfterImageAmazon.y = cast(_setV, Float);
    };
        var52 = var51;
        _tween = managerTw3.create_(var50, var52, null, this.manager.afterImageAmazon.y + 60.0, TType.TEaseOut, 200.0);
    }

    public function findTPSpotBehindHero(closeCombatServant: Bool = false): Bool {
        var x2: Int;
        var var76: LevelMap;
        var var81: Int;
        var var21: LevelMap;
        var walkY3: Int;
        var var115: Bool;
        var var117: LevelMap;
        var var127: Int;
        var var27: Bool;
        var var28: SpotFlags;
        var var132: Int;
        var var137: Bool;
        var var149: tool.DecisionHelper.DecisionElement;
        var var178: Int;
        var var181: tool.DecisionHelper.DecisionElement;
        var item2: Int;
        var var207: tool.DecisionHelper.DecisionElement;
        var item3: Int;
        var var240: Int;
        var var244: Float;
        var var247: Int;
        var var254: tool.DecisionHelper.DecisionElement;
        var dhElementsCount6: Int;
        var item4: Int;
        var var305: Int;
        var var307: Int;
        var var309: tool.DecisionHelper.DecisionElement;
        var var9: LevelMap;
        var teleportTo2: tool.CPoint;
        if (this.aTarget != null && this.aTarget.get_pf() != null) {
            var pfCells: Array<Int> = ([] : Array<Int>);
            var pf: Platform = this.aTarget.get_pf();
            var x: { function hasNext(): Bool; function next(): Int; } = new IntIterator(pf.left, pf.left + pf.wid - 1 + 1);
            while (true) {
                if (!x.hasNext()) {
                    break;
                }
                x2 = x.next();
                if (this._level == null) {
                    var76 = null;
                } else {
                    var76 = this._level.map;
                }
                var81 = this.aTarget.get_pf().walkY + 1;
                if (x2 < 0 || x2 >= var76.wid || var81 < 0 || var81 >= var76.hei || var76.collisions[x2 + var81 * var76.wid] & 1 != 0) {
                    if (this._level == null) {
                        var21 = null;
                    } else {
                        var21 = this._level.map;
                    }
                    walkY3 = this.aTarget.get_pf().walkY;
                    var115 = !(x2 < 0 || x2 >= var21.wid || walkY3 < 0 || walkY3 >= var21.hei || var21.collisions[x2 + walkY3 * var21.wid] & 1 != 0);
                } else {
                    var115 = false;
                }
                if (var115) {
                    if (this._level == null) {
                        var117 = null;
                    } else {
                        var117 = this._level.map;
                    }
                    var127 = x2 + (this.aTarget.get_pf().walkY + 1) * var117.wid;
                    if (var127 >= var117.fastSpots.length) {
                        var27 = false;
                    } else {
                        var28 = var117.fastSpots[var127];
                        if (var28 != null) {
                            if (31 < 23) {
                                var132 = var28.high;
                            } else {
                                var132 = var28.low;
                            }
                            var27 = var132 & 1 << 23 != 0;
                        } else {
                            var27 = false;
                        }
                    }
                    var137 = !var27;
                } else {
                    var137 = false;
                }
                if (var137) {
                    pfCells.push(x2);
                }
            }
            var dh: tool.DecisionHelper = new tool.DecisionHelper((cast pfCells : Array<Dynamic>));
            var dhElementsCount: Int = dh.elementsCount;
            for (var142 in 0...dhElementsCount) {
                if (!dh.all[var142].out) {
                    var149 = dh.all[var142];
                    var149.score += (cast(dh.all[var142].item, Int) == this.aTarget.cx ? -10.0 : 0.0);
                }
            }
            var dhElementsCount2: Int = dh.elementsCount;
            for (var163 in 0...dhElementsCount2) {
                if (!dh.all[var163].out) {
                    var178 = (cast(dh.all[var163].item, Int) : Int) - this.aTarget.cx;
                    var181 = dh.all[var163];
                    var181.score += ((var178 < 0 ? -var178 : var178) < 3 ? -10.0 : 0.0);
                }
            }
            var dhElementsCount3: Int = dh.elementsCount;
            for (var192 in 0...dhElementsCount3) {
                if (!dh.all[var192].out) {
                    item2 = cast(dh.all[var192].item, Int);
                    var207 = dh.all[var192];
                    var207.score += (this.aTarget.dir == -1 && this.aTarget.cx < item2 || this.aTarget.dir == 1 && item2 < this.aTarget.cx ? 3.0 : 0.0);
                }
            }
            var dhElementsCount4: Int = dh.elementsCount;
            for (var225 in 0...dhElementsCount4) {
                if (!dh.all[var225].out) {
                    item3 = cast(dh.all[var225].item, Int);
                    if (closeCombatServant) {
                        var240 = item3 - this.aTarget.cx;
                        var244 = -(var240 < 0 ? -var240 : var240);
                    } else {
                        var247 = item3 - this.aTarget.cx;
                        var244 = (var247 < 0 ? -var247 : var247) / 2.0;
                    }
                    var254 = dh.all[var225];
                    var254.score += var244;
                }
            }
            this.checkSisters(true);
            var dhElementsCount5: Int = dh.elementsCount;
            for (var261 in 0...dhElementsCount5) {
                if (!dh.all[var261].out && (function(x: Int): Bool {
        var var3: LevelMap;
        var walkY2: Int;
        var var17: Bool;
        if (this._level == null) {
            var3 = null;
        } else {
            var3 = this._level.map;
        }
        var room: Room = var3.getRoomAt(x, this.aTarget.get_pf().walkY);
        if (room != null && room.hasMarker("CustomEntity", "noChaseBelow")) {
            var mArray: Array<Dynamic> = room.getMarkerRects("CustomEntity", "noChaseBelow");
            for (marker in (cast mArray : Array<tool.CRect>)) {
                if (marker != null) {
                    walkY2 = this.aTarget.get_pf().walkY;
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
                    dhElementsCount6 = dh.elementsCount;
                    for (var290 in 0...dhElementsCount6) {
                        if (!dh.all[var290].out) {
                            item4 = cast(dh.all[var290].item, Int);
                            var305 = item4 - (sis.amazon.cx : Int);
                            var307 = item4 - (sis.amazon.cx : Int);
                            var309 = dh.all[var290];
                            var309.score += 1.0 / ((var305 < 0 ? -var305 : var305) * (var307 < 0 ? -var307 : var307)) * (closeCombatServant ? -20 : -10);
                        }
                    }
                }
            }
            var x1: Null<Int> = dh.getBest();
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
        if (this.aTarget != null && this.inBossRoom()) {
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
                teleportTo2 = this.teleportTo;
                teleportTo2.cx = this.aTarget.cx;
                teleportTo2.cy = targetGroundCaseY;
                return true;
            }
        }
        return false;
    }

    public function teleportCloseToHero(onPos: Bool = false): Void {
        this.findTPSpotBehindHero(onPos);
    }

    public function drinkPotion(desyncTime: Float = 0.0): Void {
        var cdInst: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var cd2: tool.Cooldown = this.cd;
        var var22: Float = Math.ffloor((2.0 + desyncTime) * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(-1734344704);
        if (get2 == null || var22 >= get2.frames || !false) {
            if (var22 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var22;
                } else {
                    cdInst = new tool.Cooldown.CdInst(-1734344704, var22);
                    cd2.fastCheck.set(-1734344704, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        this.setAffectS(5, 2.5 + desyncTime, 0.0, null);
        var cd3: tool.Cooldown = this.cd;
        var var46: Float = Math.ffloor(desyncTime * this.cd.baseFps * 1000.0) / 1000.0;
        var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(-1728053248);
        if (get3 == null || var46 >= get3.frames || !false) {
            if (var46 <= 0.0 && get3 != null) {
                if (get3 != null) {
                    cd3.cdList.remove(get3);
                    get3.frames = 0.0;
                    cd3.fastCheck.remove(get3.k);
                }
            } else {
                if (get3 != null) {
                    get3.frames = var46;
                } else {
                    cdInst2 = new tool.Cooldown.CdInst(-1728053248, var46);
                    cd3.fastCheck.set(-1728053248, cdInst2);
                    cd3.cdList.push(cdInst2);
                }
            }
        }
        super.cleanDOT();
    }

    public function delayedDrinkPotion(): Void {
        this.setAffectS(5, 2.5, 0.0, null);
        this.spr.get_anim().play("drink", null, null).stopOnLastFrame();
        super.cleanDOT();
        this.delayer.addS(null, function() {
        var powerHeal: pow.Heal = new pow.Heal(this, this.maxLife - this.life, cast 3, null);
        this._level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_amazon_drink.wav", hxd.res.Sound) : hxd.res.Sound), 0.5, null, null);
    }, 0.5);
    }

    public function isFallInSecondFight(): Bool {
        var gameHero: en.Hero;
        var var7: Room;
        var var8: LevelMap;
        var var6: Bool;
        var var28: Room;
        var var30: LevelMap;
        var cx2: Int;
        var cy2: Int;
        var var18: Bool;
        if (this.inSecondBossFight) {
            if (this.fatalFallsMarker == null) {
                gameHero = this._level.game.hero;
                if (gameHero._level == null) {
                    var7 = null;
                } else {
                    if (gameHero._level == null) {
                        var8 = null;
                    } else {
                        var8 = gameHero._level.map;
                    }
                    var7 = var8.getRoomAt(gameHero.cx, gameHero.cy);
                }
                var6 = var7 != null;
            } else {
                var6 = false;
            }
        } else {
            return false;
        }
        if (var6) {
            var gameHero2: en.Hero = this._level.game.hero;
            if (gameHero2._level == null) {
                var28 = null;
            } else {
                if (gameHero2._level == null) {
                    var30 = null;
                } else {
                    var30 = gameHero2._level.map;
                }
                var28 = var30.getRoomAt(gameHero2.cx, gameHero2.cy);
            }
            this.fatalFallsMarker = var28.getMarkerRects("CustomEntity", "AmazonFatalFalls");
        }
        for (marker in this.fatalFallsMarker) {
            if (marker != null) {
                cx2 = this.cx;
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
        var var5: Float;
        var var27: Float;
        var var33: Float;
        var var46: Float;
        var oldSkill: OldSkill;
        super.fixedUpdate();
        var gameHero: en.Hero = this._level.game.hero;
        if (gameHero == null) {
            var5 = 99999.0;
        } else {
            if (gameHero == null) {
                var27 = 99999.0;
            } else {
                var33 = this.cx + this.xr - (gameHero.cx + gameHero.xr);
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
        var cdInst: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var var21: (Void -> Float);
        var var23: ((Float) -> Void);
        var cd2: tool.Cooldown = this.cd;
        var var48: Float = Math.ffloor(99999.0 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(-1744830464);
        if (get2 == null || var48 >= get2.frames || !false) {
            if (var48 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var48;
                } else {
                    cdInst = new tool.Cooldown.CdInst(-1744830464, var48);
                    cd2.fastCheck.set(-1744830464, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        var cd3: tool.Cooldown = this.cd;
        var var66: Float = Math.ffloor(3.5 * this.cd.baseFps * 1000.0) / 1000.0;
        var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(-1725956096);
        if (get3 == null || var66 >= get3.frames || !false) {
            if (var66 <= 0.0 && get3 != null) {
                if (get3 != null) {
                    cd3.cdList.remove(get3);
                    get3.frames = 0.0;
                    cd3.fastCheck.remove(get3.k);
                }
            } else {
                if (get3 != null) {
                    get3.frames = var66;
                } else {
                    cdInst2 = new tool.Cooldown.CdInst(-1725956096, var66);
                    cd3.fastCheck.set(-1725956096, cdInst2);
                    cd3.cdList.push(cdInst2);
                }
            }
        }
        super.cleanDOT();
        this.didTriggerDoor = true;
        this.manager.openedDoors = true;
        var viewport2: Viewport = this._level.viewport;
        var tw2: Tweenie = viewport2.tw;
        var var20: (Void -> Dynamic) = () -> viewport2.zoom;
        if (var20 == null) {
            var21 = null;
        } else {
            var21 = () -> cast(var20(), Float);
        }
        var var22: ((Dynamic) -> Void) = (var1) -> viewport2.set_zoom(cast(var1, Float));
        var23 = var22;
        tw2.create_(var21, var23, null, 1.3, null, 300.0).update(viewport2.updateSizes);
        var cd4: tool.Cooldown = this.cd;
        var get4: tool.Cooldown.CdInst = cd4.fastCheck.get(-1746927616);
        if (get4 != null) {
            cd4.cdList.remove(get4);
            get4.frames = 0.0;
            cd4.fastCheck.remove(get4.k);
        }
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
            this.setAffectS(80, 1.5, 0.0, null);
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
        this.setAffectS(80, 99999.0, 0.0, null);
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
        var var22: User;
        var var106: User;
        var var115: User;
        var checkBoss2: Bool;
        var gameLog: LogManager;
        var var165: User;
        var br_getDifficulty2: Int;
        var nbScrolls: Int;
        var var173: User;
        var loots: Array<tool.InventItem>;
        var var211: Null<Int>;
        var var56: Room;
        var var215: LevelMap;
        var var226: User;
        var var231: Int;
        var game2: pr.Game;
        var user2: User;
        var all: Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>;
        var var265: User;
        var hasUnlockedItem2: Bool;
        var var272: User;
        var var61: ((Dynamic, Dynamic) -> Int);
        var drop: en.Loot;
        var var322: Int;
        var var63: en.loot.Blueprint;
        var blueprint: en.loot.Blueprint;
        var var66: Float;
        var drop1: en.loot.Blueprint;
        var var375: Float;
        if (this.inThirdBossFight) {
            this.manager.onAmazonDeath();
        }
        if (this.inThirdBossFight && this.manager.activeAmazon.length == 1) {
            if (this._level.game.isTraining() && !this._level.game.hero.cd.fastCheck.exists(771751936)) {
                this._level.game.delayer.addS(null, this.tpHeroBackToTraining, 1.0);
                Audio.ME.stopOverrideMusic(null);
                return;
            }
            var hero: en.Hero = this._level.game.hero;
            if (this._level == null) {
                var22 = null;
            } else {
                var22 = this._level.game.user;
            }
            var lootGen: level.LootGen = new level.LootGen(var22, [this._level.map], this._level.map.seed, new tool.TierDistribution(), hero, false, true);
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
                    if (this._level == null) {
                        var106 = null;
                    } else {
                        var106 = this._level.game.user;
                    }
                    var106.story.setBitFlag(tool.HeadCheckHelper.flawlessHeadFlagName, tool.HeadCheckHelper.getBossFlawlessFlagIndex(this.type), true);
                    if (tool.HeadCheckHelper.checkFlawless(null)) {
                        if (this._level == null) {
                            var115 = null;
                        } else {
                            var115 = this._level.game.user;
                        }
                        var115.itemMeta.unlockItem("Flawless");
                        this._level.game.log.head("Flawless");
                    }
                }
                if (this._infos == null) {
                    this._infos = Data.mob.byId.get(this.type);
                }
                checkBoss2 = tool.HeadCheckHelper.checkBoss(this._infos.id, null);
                if (checkBoss2) {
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
                if (this._level == null) {
                    var165 = null;
                } else {
                    var165 = this._level.game.user;
                }
                br_getDifficulty2 = var165.br_getDifficulty();
                if (br_getDifficulty2 >= 3) {
                    nbScrolls = this._level.map.infos.quarterUpsBC3;
                    if (this._level == null) {
                        var173 = null;
                    } else {
                        var173 = this._level.game.user;
                    }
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
                    var211 = Std.int(cast 1);
                    if (this._level == null) {
                        var56 = null;
                    } else {
                        if (this._level == null) {
                            var215 = null;
                        } else {
                            var215 = this._level.map;
                        }
                        var56 = var215.getRoomAt(this.cx, this.cy);
                    }
                    lootGen.finalizeItem(item, var211, var56, ["boss"]);
                    if (this._level == null) {
                        var226 = null;
                    } else {
                        var226 = this._level.game.user;
                    }
                    var231 = var226.itemMeta.f_getMaxUpgradeLevel() + 1;
                    for (up in 1...var231) {
                        game2 = this._level.game;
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
                all = ([] : Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>);
                for (var59 in this._infos.blueprints) {
                    if (this._level == null) {
                        var265 = null;
                    } else {
                        var265 = this._level.game.user;
                    }
                    hasUnlockedItem2 = var265.itemMeta.hasUnlockedItem(var59.item);
                    if (!hasUnlockedItem2) {
                        if (this._level == null) {
                            var272 = null;
                        } else {
                            var272 = this._level.game.user;
                        }
                        if (!var272.itemMeta.hasRevealedItem(var59.item)) {
                            all.push(var59);
                        }
                    }
                }
                if (all.length != 0) {
                    if (((a, b) -> -Reflect.compare((a : Data.Mob_blueprints).rarity.chance, (b : Data.Mob_blueprints).rarity.chance)) == null) {
                        var61 = null;
                    } else {
                        var61 = (a, b) -> -Reflect.compare((a : Data.Mob_blueprints).rarity.chance, (b : Data.Mob_blueprints).rarity.chance);
                    }
                    all.sort(var61);
                    drop = null;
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
                        if (null == null) {
                            var66 = Math.random();
                        } else {
                            var66 = (null : () -> Dynamic)();
                        }
                        drop.dx = -0.25 + (0.25 - -0.25) * var66;
                    }
                    if (hero.shouldGetFlawlessAchievement()) {
                        if (all[all.length - 1].item == "FlawlessServante") {
                            drop1 = new en.loot.Blueprint(this._level, this.cx, this.cy, "FlawlessServante");
                            drop1.init();
                            if (null == null) {
                                var375 = Math.random();
                            } else {
                                var375 = (null : () -> Dynamic)();
                            }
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
            (cast (ArrayStd.shuffle((cast this.loots : Array<Dynamic>), null)));
        }
        super.onDie();
    }

    public function canDropServantSkin(): Bool {
        return true;
    }

    public function tpAwayFromHero(delay: Float = 1.0, forced: Bool = false, _endBossFight: Bool = false): Void {
        var cdInst: tool.Cooldown.CdInst;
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
            var var46: Float = Math.ffloor(delay * this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1044381696);
            if (get2 == null || var46 >= get2.frames || !false) {
                if (var46 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var46;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(1044381696, var46);
                        cd2.fastCheck.set(1044381696, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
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
        var cdInst: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        this.fledChase = true;
        this.setAffectS(27, 99999.0, 0.0, null);
        this.setDotsResistance(true);
        var cd2: tool.Cooldown = this.cd;
        var var42: Float = Math.ffloor(99999.0 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1042284544);
        if (get2 == null || var42 >= get2.frames || !false) {
            if (var42 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var42;
                } else {
                    cdInst = new tool.Cooldown.CdInst(1042284544, var42);
                    cd2.fastCheck.set(1042284544, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        this.move.stop();
        super.interruptSkills();
        var cd3: tool.Cooldown = this.cd;
        var var66: Float = Math.ffloor(1.25 * this.cd.baseFps * 1000.0) / 1000.0;
        var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(-1730150400);
        if (get3 == null || var66 >= get3.frames || !false) {
            if (var66 <= 0.0 && get3 != null) {
                if (get3 != null) {
                    cd3.cdList.remove(get3);
                    get3.frames = 0.0;
                    cd3.fastCheck.remove(get3.k);
                }
            } else {
                if (get3 != null) {
                    get3.frames = var66;
                } else {
                    cdInst2 = new tool.Cooldown.CdInst(-1730150400, var66);
                    cd3.fastCheck.set(-1730150400, cdInst2);
                    cd3.cdList.push(cdInst2);
                }
            }
        }
        var stopOnLastFrame2: AnimManager = this.spr.get_anim().play("rise", null, null).reverse().stopOnLastFrame();
        if (!stopOnLastFrame2.destroyed && stopOnLastFrame2.stack.length > 0) {
            stopOnLastFrame2.stack[stopOnLastFrame2.stack.length - 1].speed = 0.6;
        }
        this._level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_amazon_b_charge4.wav", hxd.res.Sound) : hxd.res.Sound), cast 1, null, null);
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

    public function applyBossRushModifier(bossRushProps: { @:optional var buff: Null<Float>; @:optional var cd: Null<Float>; @:optional var charge: Null<Float>; @:optional var delay: Null<Float>; @:optional var extraAtk: Null<Bool>; @:optional var extraMob0: Null<Bool>; @:optional var extraMob1: Null<Bool>; @:optional var heal: Null<Float>; @:optional var invincibility: Null<Bool>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var mul: Null<Float>; @:optional var speed: Null<Float>; @:optional var teleportExit: Null<Bool>; }): Void {
        this.bossRushModifiers.enabled = true;
        super.initLife(this.maxLife * tool.bossRush.BossRushMode.getBossLifePrctModifier(), null);
    }

    public function checkForBossRushEnrage(): Void {
        var sAmazon: en.mob.AmazonBase;
        var var16: LevelMap;
        var var51: LevelMap;
        var cx2: Int;
        var var55: Int;
        var yr2: Float;
        var var19: LevelMap;
        var var24: Float;
        var var29: Bool;
        var var79: LevelMap;
        var var81: Int;
        var var82: Int;
        if (!this._level.game.isBossRush()) {
            return;
        }
        for (s in this.manager.activeAmazon) {
            if (s.amazon != null && s.amazon != this) {
                if (!this.dashPhase && !this.spinning && !this.cd.fastCheck.exists(73400320)) {
                    sAmazon = s.amazon;
                    if (sAmazon._level != null) {
                        if (sAmazon._level == null) {
                            var16 = null;
                        } else {
                            var16 = sAmazon._level.map;
                        }
                        if (var16 != null) {
                            if (sAmazon._level == null) {
                                var51 = null;
                            } else {
                                var51 = sAmazon._level.map;
                            }
                            cx2 = sAmazon.cx;
                            var55 = sAmazon.cy + 1;
                            if (cx2 < 0 || cx2 >= var51.wid || var55 < 0 || var55 >= var51.hei || var51.collisions[cx2 + var55 * var51.wid] & 1 != 0) {
                                yr2 = sAmazon.yr;
                                if (sAmazon._level == null) {
                                    var19 = null;
                                } else {
                                    var19 = sAmazon._level.map;
                                }
                                var24 = sAmazon.xr;
                                var24 = var19.getGroundYr(sAmazon.cx, sAmazon.cy, sAmazon.xr, sAmazon.yr);
                                if (yr2 >= var24 && sAmazon.dy == 0.0) {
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

    public override function getCLID(): Int {
        return en.mob.AmazonBase.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        var out25: haxe.io.BytesBuffer;
        var b23: hl.Bytes;
        var pos23: Int;
        var out26: haxe.io.BytesBuffer;
        var b24: hl.Bytes;
        var pos24: Int;
        var out27: haxe.io.BytesBuffer;
        super.serialize(__ctx);
        var var3: Int = (this.tpAwayFromHeroBool ? 1 : 0);
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
            (@:privateAccess out2.__expand(0));
        }
        var b2: hl.Bytes = (@:privateAccess out2.b);
        var pos2: Int = (@:privateAccess out2.pos);
        @:privateAccess out2.pos = pos2 + 1;
        b2[pos2] = var3;
        __ctx.addKnownRef(this.manager);
        __ctx.addKnownRef(this.teleportTo);
        var var26: Int = (this.spinning ? 1 : 0);
        var out3: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
            (@:privateAccess out3.__expand(0));
        }
        var b3: hl.Bytes = (@:privateAccess out3.b);
        var pos3: Int = (@:privateAccess out3.pos);
        @:privateAccess out3.pos = pos3 + 1;
        b3[pos3] = var26;
        var var36: Int = (this.dashPhase ? 1 : 0);
        var out4: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
            (@:privateAccess out4.__expand(0));
        }
        var b4: hl.Bytes = (@:privateAccess out4.b);
        var pos4: Int = (@:privateAccess out4.pos);
        @:privateAccess out4.pos = pos4 + 1;
        b4[pos4] = var36;
        __ctx.addKnownRef(this.currentBossRoom);
        var var47: Int = (this.playingDelayTpAction ? 1 : 0);
        var out5: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out5.pos) == (@:privateAccess out5.size)) {
            (@:privateAccess out5.__expand(0));
        }
        var b5: hl.Bytes = (@:privateAccess out5.b);
        var pos5: Int = (@:privateAccess out5.pos);
        @:privateAccess out5.pos = pos5 + 1;
        b5[pos5] = var47;
        var var57: Int = (this.didTriggerDoor ? 1 : 0);
        var out6: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
            (@:privateAccess out6.__expand(0));
        }
        var b6: hl.Bytes = (@:privateAccess out6.b);
        var pos6: Int = (@:privateAccess out6.pos);
        @:privateAccess out6.pos = pos6 + 1;
        b6[pos6] = var57;
        var var67: Int = (this.inFirstBossFight ? 1 : 0);
        var out7: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out7.pos) == (@:privateAccess out7.size)) {
            (@:privateAccess out7.__expand(0));
        }
        var b7: hl.Bytes = (@:privateAccess out7.b);
        var pos7: Int = (@:privateAccess out7.pos);
        @:privateAccess out7.pos = pos7 + 1;
        b7[pos7] = var67;
        var var77: Int = (this.inSecondBossFight ? 1 : 0);
        var out8: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out8.pos) == (@:privateAccess out8.size)) {
            (@:privateAccess out8.__expand(0));
        }
        var b8: hl.Bytes = (@:privateAccess out8.b);
        var pos8: Int = (@:privateAccess out8.pos);
        @:privateAccess out8.pos = pos8 + 1;
        b8[pos8] = var77;
        var var87: Int = (this.inThirdBossFight ? 1 : 0);
        var out9: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out9.pos) == (@:privateAccess out9.size)) {
            (@:privateAccess out9.__expand(0));
        }
        var b9: hl.Bytes = (@:privateAccess out9.b);
        var pos9: Int = (@:privateAccess out9.pos);
        @:privateAccess out9.pos = pos9 + 1;
        b9[pos9] = var87;
        var var97: Int = (this.didIntroduce ? 1 : 0);
        var out10: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out10.pos) == (@:privateAccess out10.size)) {
            (@:privateAccess out10.__expand(0));
        }
        var b10: hl.Bytes = (@:privateAccess out10.b);
        var pos10: Int = (@:privateAccess out10.pos);
        @:privateAccess out10.pos = pos10 + 1;
        b10[pos10] = var97;
        var var107: Int = (this.nextIsTPBool ? 1 : 0);
        var out11: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out11.pos) == (@:privateAccess out11.size)) {
            (@:privateAccess out11.__expand(0));
        }
        var b11: hl.Bytes = (@:privateAccess out11.b);
        var pos11: Int = (@:privateAccess out11.pos);
        @:privateAccess out11.pos = pos11 + 1;
        b11[pos11] = var107;
        var var117: Int = (this.endBossFightBool ? 1 : 0);
        var out12: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out12.pos) == (@:privateAccess out12.size)) {
            (@:privateAccess out12.__expand(0));
        }
        var b12: hl.Bytes = (@:privateAccess out12.b);
        var pos12: Int = (@:privateAccess out12.pos);
        @:privateAccess out12.pos = pos12 + 1;
        b12[pos12] = var117;
        var var127: Int = (this.onWall ? 1 : 0);
        var out13: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out13.pos) == (@:privateAccess out13.size)) {
            (@:privateAccess out13.__expand(0));
        }
        var b13: hl.Bytes = (@:privateAccess out13.b);
        var pos13: Int = (@:privateAccess out13.pos);
        @:privateAccess out13.pos = pos13 + 1;
        b13[pos13] = var127;
        var var137: Int = (this.hasFight ? 1 : 0);
        var out14: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out14.pos) == (@:privateAccess out14.size)) {
            (@:privateAccess out14.__expand(0));
        }
        var b14: hl.Bytes = (@:privateAccess out14.b);
        var pos14: Int = (@:privateAccess out14.pos);
        @:privateAccess out14.pos = pos14 + 1;
        b14[pos14] = var137;
        var waitTimeDesync2: Float = this.waitTimeDesync;
        var out15: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out15.size) < (@:privateAccess out15.pos) + 4) {
            (@:privateAccess out15.__expand(0));
        }
        if ((@:privateAccess out15.pos) & 3 == 0) {
            (@:privateAccess out15.b).setF32((@:privateAccess out15.pos), waitTimeDesync2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, waitTimeDesync2);
            ((@:privateAccess out15.b)).blit((@:privateAccess out15.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out15.pos += 4;
        var currentSkill2: Int = this.currentSkill;
        if (currentSkill2 >= 0 && currentSkill2 < 128) {
            var out16: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out16.pos) == (@:privateAccess out16.size)) {
                (@:privateAccess out16.__expand(0));
            }
            var b15: hl.Bytes = (@:privateAccess out16.b);
            var pos15: Int = (@:privateAccess out16.pos);
            @:privateAccess out16.pos = pos15 + 1;
            b15[pos15] = currentSkill2;
        } else {
            var out17: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out17.pos) == (@:privateAccess out17.size)) {
                (@:privateAccess out17.__expand(0));
            }
            var b16: hl.Bytes = (@:privateAccess out17.b);
            var pos16: Int = (@:privateAccess out17.pos);
            @:privateAccess out17.pos = pos16 + 1;
            b16[pos16] = 128;
            var out18: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out18.size) < (@:privateAccess out18.pos) + 4) {
                (@:privateAccess out18.__expand(0));
            }
            (@:privateAccess out18.b).setI32((@:privateAccess out18.pos), currentSkill2);
            @:privateAccess out18.pos += 4;
        }
        var var200: Int = (this.invicibleOutsideBossRoom ? 1 : 0);
        var out19: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out19.pos) == (@:privateAccess out19.size)) {
            (@:privateAccess out19.__expand(0));
        }
        var b17: hl.Bytes = (@:privateAccess out19.b);
        var pos17: Int = (@:privateAccess out19.pos);
        @:privateAccess out19.pos = pos17 + 1;
        b17[pos17] = var200;
        var var210: Int = (this.hasDotsResistance ? 1 : 0);
        var out20: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out20.pos) == (@:privateAccess out20.size)) {
            (@:privateAccess out20.__expand(0));
        }
        var b18: hl.Bytes = (@:privateAccess out20.b);
        var pos18: Int = (@:privateAccess out20.pos);
        @:privateAccess out20.pos = pos18 + 1;
        b18[pos18] = var210;
        var var220: Int = (this.fledChase ? 1 : 0);
        var out21: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out21.pos) == (@:privateAccess out21.size)) {
            (@:privateAccess out21.__expand(0));
        }
        var b19: hl.Bytes = (@:privateAccess out21.b);
        var pos19: Int = (@:privateAccess out21.pos);
        @:privateAccess out21.pos = pos19 + 1;
        b19[pos19] = var220;
        var var230: Int = (this.playingPotionAnim ? 1 : 0);
        var out22: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out22.pos) == (@:privateAccess out22.size)) {
            (@:privateAccess out22.__expand(0));
        }
        var b20: hl.Bytes = (@:privateAccess out22.b);
        var pos20: Int = (@:privateAccess out22.pos);
        @:privateAccess out22.pos = pos20 + 1;
        b20[pos20] = var230;
        var var240: Int = (this.playingDeathAnim ? 1 : 0);
        var out23: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out23.pos) == (@:privateAccess out23.size)) {
            (@:privateAccess out23.__expand(0));
        }
        var b21: hl.Bytes = (@:privateAccess out23.b);
        var pos21: Int = (@:privateAccess out23.pos);
        @:privateAccess out23.pos = pos21 + 1;
        b21[pos21] = var240;
        var v: { var enabled: Bool; var modifiersEnabled: Bool; } = this.bossRushModifiers;
        if (v == null) {
            var out24: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out24.pos) == (@:privateAccess out24.size)) {
                (@:privateAccess out24.__expand(0));
            }
            var b22: hl.Bytes = (@:privateAccess out24.b);
            var pos22: Int = (@:privateAccess out24.pos);
            @:privateAccess out24.pos = pos22 + 1;
            b22[pos22] = 0;
        } else {
            var fbits: Int = 0;
            var var259: Int = fbits + 1;
            if (fbits + 1 >= 0 && fbits + 1 < 128) {
                out25 = __ctx.out;
                if ((@:privateAccess out25.pos) == (@:privateAccess out25.size)) {
                    (@:privateAccess out25.__expand(0));
                }
                b23 = (@:privateAccess out25.b);
                pos23 = (@:privateAccess out25.pos);
                @:privateAccess out25.pos = pos23 + 1;
                b23[pos23] = var259;
            } else {
                out26 = __ctx.out;
                if ((@:privateAccess out26.pos) == (@:privateAccess out26.size)) {
                    (@:privateAccess out26.__expand(0));
                }
                b24 = (@:privateAccess out26.b);
                pos24 = (@:privateAccess out26.pos);
                @:privateAccess out26.pos = pos24 + 1;
                b24[pos24] = 128;
                out27 = __ctx.out;
                if ((@:privateAccess out27.size) < (@:privateAccess out27.pos) + 4) {
                    (@:privateAccess out27.__expand(0));
                }
                (@:privateAccess out27.b).setI32((@:privateAccess out27.pos), var259);
                @:privateAccess out27.pos += 4;
            }
            var var290: Int = (v.enabled ? 1 : 0);
            var out28: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out28.pos) == (@:privateAccess out28.size)) {
                (@:privateAccess out28.__expand(0));
            }
            var b25: hl.Bytes = (@:privateAccess out28.b);
            var pos25: Int = (@:privateAccess out28.pos);
            @:privateAccess out28.pos = pos25 + 1;
            b25[pos25] = var290;
            var var300: Int = (v.modifiersEnabled ? 1 : 0);
            var out29: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out29.pos) == (@:privateAccess out29.size)) {
                (@:privateAccess out29.__expand(0));
            }
            var b26: hl.Bytes = (@:privateAccess out29.b);
            var pos26: Int = (@:privateAccess out29.pos);
            @:privateAccess out29.pos = pos26 + 1;
            b26[pos26] = var300;
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("tpAwayFromHeroBool");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("manager");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("en.AmazonManager"));
        schema.fieldsNames.push("teleportTo");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("tool.CPoint"));
        schema.fieldsNames.push("spinning");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("dashPhase");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("currentBossRoom");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("level.Room"));
        schema.fieldsNames.push("playingDelayTpAction");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("didTriggerDoor");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("inFirstBossFight");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("inSecondBossFight");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("inThirdBossFight");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("didIntroduce");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("nextIsTPBool");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("endBossFightBool");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("onWall");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("hasFight");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("waitTimeDesync");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("currentSkill");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("invicibleOutsideBossRoom");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("hasDotsResistance");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("fledChase");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("playingPotionAnim");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("playingDeathAnim");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("bossRushModifiers");
        var schemaFieldsTypes: Array<hxbit.PropTypeDesc> = cast schema.fieldsTypes;
        var var7: hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }> = new hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }>(2);
        var7[0] = cast { name: "enabled", opt: false, type: hxbit.PropTypeDesc.PBool };
        var7[1] = cast { name: "modifiersEnabled", opt: false, type: hxbit.PropTypeDesc.PBool };
        schemaFieldsTypes.push(hxbit.PropTypeDesc.PObj(cast hl.types.ArrayObj.alloc(var7)));
        schema.isFinal = hxbit.Serializer.isClassFinal(en.mob.AmazonBase.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.tpAwayFromHeroBool = false;
        this.spinning = false;
        this.dashPhase = false;
        this.currentBossRoom = null;
        this.playingDelayTpAction = false;
        this.didTriggerDoor = false;
        this.inFirstBossFight = false;
        this.inSecondBossFight = false;
        this.inThirdBossFight = false;
        this.didIntroduce = false;
        this.nextIsTPBool = false;
        this.endBossFightBool = false;
        this.onWall = false;
        this.hasFight = false;
        this.waitTimeDesync = 0.0;
        this.currentSkill = -100;
        this.invicibleOutsideBossRoom = false;
        this.hasDotsResistance = false;
        this.fatalFallsMarker = null;
        this.chaseFleeingLife = 0.6;
        this.chaseLifeCap = 0.4;
        this.playingPotionAnim = false;
        this.playingDeathAnim = false;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        __ctx.inPos = inPos2 + 1;
        this.tpAwayFromHeroBool = input2.get(inPos2) != 0;
        this.manager = (cast __ctx.getRef(en.AmazonManager, en.AmazonManager.__clid) : en.AmazonManager);
        this.teleportTo = (cast __ctx.getRef(tool.CPoint, tool.CPoint.__clid) : tool.CPoint);
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos3: Int = __ctx.inPos;
        __ctx.inPos = inPos3 + 1;
        this.spinning = input3.get(inPos3) != 0;
        var input4: haxe.io.Bytes = __ctx.input;
        var inPos4: Int = __ctx.inPos;
        __ctx.inPos = inPos4 + 1;
        this.dashPhase = input4.get(inPos4) != 0;
        this.currentBossRoom = (cast __ctx.getRef(Room, Room.__clid) : Room);
        var input5: haxe.io.Bytes = __ctx.input;
        var inPos5: Int = __ctx.inPos;
        __ctx.inPos = inPos5 + 1;
        this.playingDelayTpAction = input5.get(inPos5) != 0;
        var input6: haxe.io.Bytes = __ctx.input;
        var inPos6: Int = __ctx.inPos;
        __ctx.inPos = inPos6 + 1;
        this.didTriggerDoor = input6.get(inPos6) != 0;
        var input7: haxe.io.Bytes = __ctx.input;
        var inPos7: Int = __ctx.inPos;
        __ctx.inPos = inPos7 + 1;
        this.inFirstBossFight = input7.get(inPos7) != 0;
        var input8: haxe.io.Bytes = __ctx.input;
        var inPos8: Int = __ctx.inPos;
        __ctx.inPos = inPos8 + 1;
        this.inSecondBossFight = input8.get(inPos8) != 0;
        var input9: haxe.io.Bytes = __ctx.input;
        var inPos9: Int = __ctx.inPos;
        __ctx.inPos = inPos9 + 1;
        this.inThirdBossFight = input9.get(inPos9) != 0;
        var input10: haxe.io.Bytes = __ctx.input;
        var inPos10: Int = __ctx.inPos;
        __ctx.inPos = inPos10 + 1;
        this.didIntroduce = input10.get(inPos10) != 0;
        var input11: haxe.io.Bytes = __ctx.input;
        var inPos11: Int = __ctx.inPos;
        __ctx.inPos = inPos11 + 1;
        this.nextIsTPBool = input11.get(inPos11) != 0;
        var input12: haxe.io.Bytes = __ctx.input;
        var inPos12: Int = __ctx.inPos;
        __ctx.inPos = inPos12 + 1;
        this.endBossFightBool = input12.get(inPos12) != 0;
        var input13: haxe.io.Bytes = __ctx.input;
        var inPos13: Int = __ctx.inPos;
        __ctx.inPos = inPos13 + 1;
        this.onWall = input13.get(inPos13) != 0;
        var input14: haxe.io.Bytes = __ctx.input;
        var inPos14: Int = __ctx.inPos;
        __ctx.inPos = inPos14 + 1;
        this.hasFight = input14.get(inPos14) != 0;
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.waitTimeDesync = float;
        var input15: haxe.io.Bytes = __ctx.input;
        var inPos15: Int = __ctx.inPos;
        var var122: Int = inPos15;
        __ctx.inPos = inPos15 + 1;
        var var124: Int = input15.get(inPos15);
        if (var124 == 128) {
            var124 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.currentSkill = var124;
        var input16: haxe.io.Bytes = __ctx.input;
        var inPos16: Int = __ctx.inPos;
        __ctx.inPos = inPos16 + 1;
        this.invicibleOutsideBossRoom = input16.get(inPos16) != 0;
        var input17: haxe.io.Bytes = __ctx.input;
        var inPos17: Int = __ctx.inPos;
        __ctx.inPos = inPos17 + 1;
        this.hasDotsResistance = input17.get(inPos17) != 0;
        var input18: haxe.io.Bytes = __ctx.input;
        var inPos18: Int = __ctx.inPos;
        __ctx.inPos = inPos18 + 1;
        this.fledChase = input18.get(inPos18) != 0;
        var input19: haxe.io.Bytes = __ctx.input;
        var inPos19: Int = __ctx.inPos;
        __ctx.inPos = inPos19 + 1;
        this.playingPotionAnim = input19.get(inPos19) != 0;
        var input20: haxe.io.Bytes = __ctx.input;
        var inPos20: Int = __ctx.inPos;
        __ctx.inPos = inPos20 + 1;
        this.playingDeathAnim = input20.get(inPos20) != 0;
        var input21: haxe.io.Bytes = __ctx.input;
        var inPos21: Int = __ctx.inPos;
        var var168: Int = inPos21;
        __ctx.inPos = inPos21 + 1;
        var var170: Int = input21.get(inPos21);
        if (var170 == 128) {
            var170 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var fbits: Int = var170;
        if (var170 == 0) {
            this.bossRushModifiers = null;
        } else {
            fbits--;
            var input22: haxe.io.Bytes = __ctx.input;
            var inPos22: Int = __ctx.inPos;
            __ctx.inPos = inPos22 + 1;
            var enabled: Bool = input22.get(inPos22) != 0;
            var input23: haxe.io.Bytes = __ctx.input;
            var inPos23: Int = __ctx.inPos;
            __ctx.inPos = inPos23 + 1;
            var modifiersEnabled: Bool = input23.get(inPos23) != 0;
            this.bossRushModifiers = { enabled: enabled, modifiersEnabled: modifiersEnabled };
        }
    }
}
