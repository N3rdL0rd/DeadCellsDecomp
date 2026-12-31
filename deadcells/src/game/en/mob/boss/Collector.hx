// This file has been completely decompiled.
package en.mob.boss;

import achievements.EAchievement;
import cine.coll.EndCollectorPreSmash;
import tool.skill.OldSkill;
import level.LevelMap;
import level.LevelTypes.Marker;
import level.Platform;
import level.Room;
import cine.coll.EndCollectorPostSmash;
import cine.coll.EndCollectorPostSmashKS;
import libs.Delayer;
import libs.Rand;
import libs.RandDeck;
import libs.data.GetText;
import libs.heaps.HParticle;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.HSpriteBatch;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.misc.Lib;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import ui.RewardPopup;
import pow.Dash;
import tool.Cooldown.__ClosureCtx_14543;
import tool.Cooldown.__ClosureCtx_14545;
import tool.Cooldown.__ClosureCtx_14560;
import tool.Cooldown.__ClosureCtx_14574;

class Collector extends en.mob.Boss {
    @:generated public static var __eclids: Array<Int> = [24919, 44161, 32068, 38538];

    @:s public var mode: en.mob.boss.BCMode;
    @:s public var lastMode: en.mob.boss.BCMode;
    @:s public var phase: Int;
    @:s public var phaseTimer: Float;
    @:s public var initialTimer: Float;
    @:s public var stepPhase1: Int;
    @:s public var stepPhase2: Int;
    @:s public var stepPhase3: Int;
    @:s public var isSafe: Bool;
    public var rseed: Rand;
    @:s public var hasBeenInterrupted: Bool;
    @:s public var cxsBomb: Array<Int>;
    @:s public var cyBomb: Int;
    @:s public var numAtkBeforePause: Int;
    public var switchRoomSkill: OldSkill;
    @:s public var drinkPhase: Int;
    @:s public var hasDrink: Bool;
    public var powerHeal: pow.Heal;
    public var smallDashSkill: OldSkill;
    public var smallDashArea: tool.Area;
    @:s public var curSmallDash: Int;
    public var bigStompSkill: OldSkill;
    public var orgues: Array<{ var e: HSprite; var s: Float; var t: Float; }>;
    public var spinSkill: OldSkill;
    public var spinSpeed: Float = 0.0;
    public var spinArea: tool.Area;
    public var ringPortal: HSprite;
    public var throwBombSkill: OldSkill;
    public var laserBeamSkill: OldSkill;
    public var laserBeamArea: tool.Area;
    @:s public var curLaser: Int;
    public var fxLaserBeam: HSprite;
    public var fireWallsSkill: OldSkill;
    @:s public var curFW: Int;
    public var energyBallSkill: OldSkill;
    @:s public var curEB: Int;
    @:s public var randomSay: Array<String>;
    @:s public var currentSay: Int;
    public var arMobLevel1: Array<Array<Dynamic>> = ([["Zombie", "Archer", "Shield"], ["Runner", "SpikedSatyr", "Grenader"], ["Runner", "Archer", "Grenader"]] : Array<Array<String>>);
    public var arMobLevel2: Array<Array<Dynamic>> = ([["AxeThrower", null, "Mage360"], ["Lancer", null, "Lancer"], ["Arbiter", null, "Arbiter"]] : Array<Array<String>>);
    public var arMobLevel3: Array<Array<Dynamic>> = ([[null, "Golem", null], [null, "LeapingDuelyst", null], [null, "CastleKnight", null], [null, "Comboter", null]] : Array<Array<String>>);
    public var sbFx: HSpriteBatch;
    @:s public var arSBAngle: Array<Float>;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int, forRTC: Bool = false) {
        super(lvl, x, y, "Collector", 1, 1);
        this.hei = 108.0;
        this.radius = 30.0;
        this.mode = this.lastMode = en.mob.boss.BCMode.Idle;
        this.offsetCamY = -50;
        if (this._level.viewport != null) {
            this._level.viewport.minZoom = 0.75;
        }
        this.allowHitOverlapAnims = false;
        this.hasBeenInterrupted = false;
        this.drinkPhase = 1;
        this.hasDrink = true;
        this.phase = 1;
        var roomAt: Room;
        if (this._level == null) {
            roomAt = null;
        } else {
            var levelMap: LevelMap = (this._level == null ? null : this._level.map);
            roomAt = levelMap.getRoomAt(this.cx, this.cy);
        }
        this.battleZone = roomAt.getMarker("CustomSpot", "battleZone1");
        super.setAffectResist(9, 1.0);
        super.setAffectResist(15, 0.25);
        super.setAffectResist(23, 0.7);
        super.setAffectResist(46, 0.7);
        super.setAffectResist(133, 0.75);
        super.setAffectResist(8, 0.75);
        this.randomSay = ([] : Array<String>);
        this.randomSay.push(GetText.inlineL113(Lang.t, "Encore ! Ramène moi plus de cellules !", null));
        this.randomSay.push(GetText.inlineL113(Lang.t, "Allez ! Juste quelques unes de plus !", null));
        this.randomSay.push(GetText.inlineL113(Lang.t, "Ne sois pas si radin ! Pense à ton pote !", null));
        this.randomSay.push(GetText.inlineL113(Lang.t, "Avez-vous déjà vu quelque chose d’aussi beau ?", null));
        this.randomSay.push(GetText.inlineL113(Lang.t, "Rabat-joie", null));
        this.randomSay.push(GetText.inlineL113(Lang.t, "Qui est un bon toutou ? Qui ?", null));
        this.randomSay.push(GetText.inlineL113(Lang.t, "Ramenes-en plus, sale parasite !", null));
        this.randomSay.push(GetText.inlineL113(Lang.t, "J’en ai besoin ! Juste une dernière fois !", null));
        this.currentSay = 0;
    }

    @:generated public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int, forRTC: Bool = false): en.mob.boss.Collector {
        var e: en.mob.boss.Collector = new en.mob.boss.Collector(lvl, x, y, dmgTier, lifeTier, forRTC);
        e.init();
        return e;
    }

    public override function initLife(v: Float, max: Null<Int>): Void {
        super.initLife(v, max);
    }

    public override function init(): Void {
        var roomAt: Room;
        var levelMap: LevelMap;
        super.init();
        if (this._level == null) {
            roomAt = null;
        } else {
            if (this._level == null) {
                levelMap = null;
            } else {
                levelMap = this._level.map;
            }
            roomAt = levelMap.getRoomAt(this.cx, this.cy);
        }
        this.battleZone = roomAt.getMarker("CustomSpot", "battleZone" + this.phase);
        if (super.isReady()) {
            switch (this.phase) {
                case 1:
                    this._level.lDisp.loadRenderConf(Data.biome.byId.get("ObsRoom1"));
                case 2:
                    this._level.lDisp.loadRenderConf(Data.biome.byId.get("ObsRoom2"));
                case 3:
                    this._level.lDisp.loadRenderConf(Data.biome.byId.get("ObsRoom3"));
                case 4:
                    this._level.lDisp.loadRenderConf(Data.biome.byId.get("Observatory"));
                default:
                    throw "There is no phase " + this.phase + " during Collector Fight";
            }
        } else {
            this._level.lDisp.loadRenderConf(Data.biome.byId.get("Observatory"));
        }
        this.rseed = new Rand(this._level.map.seed);
        if (this.cd != null && this.cd.fastCheck.exists(29360128)) {
            this.endDrinkPhase(true);
        }
        this.defeatAchievement = EAchievement.FIGHT_BEAT_COLLECTOR;
        this.defeatFlawlessAchievement = EAchievement.FIGHT_BEAT_COLLECTOR_NODAMAGE;
    }

    public override function initSpeechDeck(): Void {
        this.speechSfxDeck = new RandDeck(null);
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_collector1.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_collector2.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_collector3.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_collector4.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_collector5.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_collector6.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_collector7.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_collector8.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.shuffle();
    }

    public override function initGfx(): Void {
        super.initGfx();
        this.orgues = ([] : Array<{ var e: HSprite; var s: Float; var t: Float; }>);
        var fxCollector: SpriteLib = Assets.tryGetAtlas(DynamicLoadAtlas.FxCollector);
        if (fxCollector != null) {
            if (fxCollector.pages.length > 1) {
                throw "Cannot access tile when there is multiple pages";
            }
            this.sbFx = new HSpriteBatch(fxCollector.pages[0], null);
            this.sbFx.blendMode = h2d.BlendMode.Add;
            this.sbFx.hasRotationScale = true;
            this._level.scroller.addChildAt(this.sbFx, Const.DP_ROOM_MAIN_FX);
        }
        var get2: SpriteLib = Assets.lib.get("atlas/observatoryBoss.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/observatoryBoss0_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.get_anim().registerStateAnim("deathIdle", 13, null, () -> this.mode == en.mob.boss.BCMode.WaitForDeath);
        this.spr.get_anim().registerStateAnim("laserLoad", 12, null, function(): Bool {
        if (this.mode == en.mob.boss.BCMode.LaserBeam) {
            return this.laserBeamSkill != null && this.laserBeamSkill.chargeF > 0.0 || this.curLaser > 0;
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("dash", 12, null, function(): Bool {
        if (this.mode == en.mob.boss.BCMode.Dash) {
            return this.cd.fastCheck.exists(27262976);
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("fall", 11, null, function(): Bool {
        var levelMap: LevelMap;
        var levelMap2: LevelMap;
        var arg0Cx: Int;
        var n: Int;
        var arg0Yr: Float;
        var get2: LevelMap;
        var groundYr: Float;
        var flag: Bool;
        var cx: LevelMap;
        var cx2: Int;
        var cy: Int;
        var flag2: Bool;
        if (this._level != null) {
            if (this._level == null) {
                levelMap = null;
            } else {
                levelMap = this._level.map;
            }
            if (levelMap != null) {
                if (this._level == null) {
                    levelMap2 = null;
                } else {
                    levelMap2 = this._level.map;
                }
                arg0Cx = this.cx;
                n = this.cy + 1;
                if ((levelMap2.hasColl(arg0Cx, n)) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                    flag = true;
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            cx = null;
                        } else {
                            cx = this._level.map;
                        }
                        cx2 = this.cx;
                        cy = this.cy;
                        flag = cx2 >= 0 && cx2 < cx.wid && cy >= 0 && cy < cx.hei && cx.collisions[cx2 + cy * cx.wid] & 512 != 0;
                    } else {
                        flag = false;
                    }
                }
            } else {
                flag = false;
            }
        } else {
            flag = false;
        }
        if (!flag && !this.cd.fastCheck.exists(39845888)) {
            flag2 = this.collisionMode == CollisionMode.Ladder || this.collisionMode == CollisionMode.WallGrab;
        } else {
            return false;
        }
        return !flag2;
    });
        this.spr.get_anim().registerStateAnim("stun", 10, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15 || this.cd.fastCheck.exists(31457280));
        this.spr.get_anim().registerStateAnim("land", 9, null, function(): Bool {
        var levelMap: LevelMap;
        var levelMap3: LevelMap;
        var arg0Cx: Int;
        var levelMap2: Int;
        var arg0Yr: Float;
        var get2: LevelMap;
        var groundYr: Float;
        var flag: Bool;
        var levelMap4: LevelMap;
        var cx: Int;
        var cy2: Int;
        if (this._level != null) {
            if (this._level == null) {
                levelMap = null;
            } else {
                levelMap = this._level.map;
            }
            if (levelMap != null) {
                if (this._level == null) {
                    levelMap3 = null;
                } else {
                    levelMap3 = this._level.map;
                }
                arg0Cx = this.cx;
                levelMap2 = this.cy + 1;
                if ((levelMap3.hasColl(arg0Cx, levelMap2)) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                    flag = true;
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            levelMap4 = null;
                        } else {
                            levelMap4 = this._level.map;
                        }
                        cx = this.cx;
                        cy2 = this.cy;
                        flag = cx >= 0 && cx < levelMap4.wid && cy2 >= 0 && cy2 < levelMap4.hei && levelMap4.collisions[cx + cy2 * levelMap4.wid] & 512 != 0;
                    } else {
                        flag = false;
                    }
                }
            } else {
                flag = false;
            }
        } else {
            flag = false;
        }
        if (flag) {
            return this.cd.fastCheck.exists(65011712);
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("spin", 8, null, function(): Bool {
        var levelMap: LevelMap;
        var levelMap3: LevelMap;
        var arg0Cx: Int;
        var levelMap2: Int;
        var arg0Yr: Float;
        var get2: LevelMap;
        var groundYr: Float;
        var flag: Bool;
        var levelMap4: LevelMap;
        var cx: Int;
        var cy2: Int;
        if (this._level != null) {
            if (this._level == null) {
                levelMap = null;
            } else {
                levelMap = this._level.map;
            }
            if (levelMap != null) {
                if (this._level == null) {
                    levelMap3 = null;
                } else {
                    levelMap3 = this._level.map;
                }
                arg0Cx = this.cx;
                levelMap2 = this.cy + 1;
                if ((levelMap3.hasColl(arg0Cx, levelMap2)) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                    flag = true;
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            levelMap4 = null;
                        } else {
                            levelMap4 = this._level.map;
                        }
                        cx = this.cx;
                        cy2 = this.cy;
                        flag = cx >= 0 && cx < levelMap4.wid && cy2 >= 0 && cy2 < levelMap4.hei && levelMap4.collisions[cx + cy2 * levelMap4.wid] & 512 != 0;
                    } else {
                        flag = false;
                    }
                }
            } else {
                flag = false;
            }
        } else {
            flag = false;
        }
        if (flag) {
            return this.cd.fastCheck.exists(25165824);
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("spinLoad", 8, null, function(): Bool {
        var levelMap: LevelMap;
        var levelMap5: LevelMap;
        var arg0Cx: Int;
        var n2: Int;
        var arg0Yr: Float;
        var get2: LevelMap;
        var groundYr: Float;
        var flag: Bool;
        var levelMap6: LevelMap;
        var cx3: Int;
        var cx: Int;
        if (this._level != null) {
            if (this._level == null) {
                levelMap = null;
            } else {
                levelMap = this._level.map;
            }
            if (levelMap != null) {
                if (this._level == null) {
                    levelMap5 = null;
                } else {
                    levelMap5 = this._level.map;
                }
                arg0Cx = this.cx;
                n2 = this.cy + 1;
                if ((levelMap5.hasColl(arg0Cx, n2)) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                    flag = true;
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            levelMap6 = null;
                        } else {
                            levelMap6 = this._level.map;
                        }
                        cx3 = this.cx;
                        cx = this.cy;
                        flag = cx3 >= 0 && cx3 < levelMap6.wid && cx >= 0 && cx < levelMap6.hei && levelMap6.collisions[cx3 + cx * levelMap6.wid] & 512 != 0;
                    } else {
                        flag = false;
                    }
                }
            } else {
                flag = false;
            }
        } else {
            flag = false;
        }
        return flag && this.spinSkill != null && this.spinSkill.chargeF > 0.0;
    });
        this.spr.get_anim().registerStateAnim("walk", 1, null, this.isWalking);
        this.spr.get_anim().registerStateAnim("idle", 0, null, null);
        this.spr.get_anim().registerTransition("lethalHit", "deathIdle", "lethalHitDeathIdle", null, null, null);
        this.spr.get_anim().registerTransition("idle", "dashLoad", "idleDashLoad", null, null, null);
        this.spr.get_anim().registerTransition("drink", "idle", "drinkIdle", null, null, null);
        this.spr.get_anim().registerTransition("idle", "pillarLoad", "idlePillarLoad", null, null, null);
        this.spr.get_anim().registerTransition("idle", "teleport", "idleTeleport", null, null, null);
        this.spr.get_anim().registerTransition("idle", "ball", "idleBall", null, null, null);
        fxCollector = Assets.tryGetAtlas(DynamicLoadAtlas.FxCollector);
        var centerFactorX: Null<Float> = 0.5;
        var centerFactorY: Null<Float> = 0.5;
        if (centerFactorY == null) {
            centerFactorY = 0.0;
        }
        if (centerFactorX == null) {
            centerFactorX = 0.0;
        }
        var hSprite: HSprite = new HSprite(fxCollector, "fxLaserLoad", 0, null);
        if (null != null) {
            null.addChild(hSprite);
        }
        var pivot: SpritePivot = hSprite.pivot;
        pivot.centerFactorX = cast(centerFactorX, Float);
        pivot.centerFactorY = cast(centerFactorY, Float);
        pivot.usingFactor = true;
        pivot.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
        this.fxLaserBeam = hSprite;
        var loop: AnimManager = this.fxLaserBeam.get_anim().play("fxLaserLoad", null, null).loop(null);
        if (!loop.destroyed && loop.stack.length > 0) {
            loop.stack[loop.stack.length - 1].speed = 0.5;
        }
        this._level.scroller.addChildAt(this.fxLaserBeam, this.curLayer);
        Assets.lib.get("atlas/zombie.atlas");
        Assets.lib.get("atlas/skeletonArcher.atlas");
        Assets.lib.get("atlas/zombieShield.atlas");
        Assets.lib.get("atlas/heroTracker.atlas");
        Assets.lib.get("atlas/satyrSpike.atlas");
        Assets.lib.get("atlas/grenadier.atlas");
        Assets.lib.get("atlas/axeKnight.atlas");
        Assets.lib.get("atlas/lancer.atlas");
        Assets.lib.get("atlas/arbiter.atlas");
        Assets.lib.get("atlas/mago360.atlas");
        Assets.lib.get("atlas/golem.atlas");
        Assets.lib.get("atlas/leapingDuelyst.atlas");
        Assets.lib.get("atlas/basher.atlas");
        Assets.lib.get("atlas/comboter.atlas");
        super.createLight(8445183, 1.8, cast 10, 0.5);
    }

    public function talkFor(s: Float): Void {
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(228589568, s * this.cd.baseFps, false);
    }

    public override function say(str: String, bgCol: Null<Int>, offsetX: Null<Int>, offsetY: Null<Int>): Void {
        super.say(str, bgCol, offsetX, offsetY);
        this.talkFor(str.length * 0.02);
    }

    public override function setReady(): Void {
        super.setReady();
        var roomAt: Room;
        if (this._level == null) {
            roomAt = null;
        } else {
            roomAt = ((this._level == null ? null : this._level.map)).getRoomAt(this.cx, this.cy);
        }
        var zone1: Marker = roomAt.getMarker("CustomSpot", "fioleBombSpawn1");
        var roomAt2: Room;
        if (this._level == null) {
            roomAt2 = null;
        } else {
            roomAt2 = ((this._level == null ? null : this._level.map)).getRoomAt(this.cx, this.cy);
        }
        var zone2: Marker = roomAt2.getMarker("CustomSpot", "fioleBombSpawn2");
        var roomAt3: Room;
        if (this._level == null) {
            roomAt3 = null;
        } else {
            roomAt3 = ((this._level == null ? null : this._level.map)).getRoomAt(this.cx, this.cy);
        }
        this.cyBomb = roomAt3.y + zone1.cy;
        this.cxsBomb = [];
        for (x in zone1.cx...zone1.cx + zone1.width) {
            this.cxsBomb.push(x);
        }
        for (x in zone2.cx...zone2.cx + zone2.width) {
            this.cxsBomb.push(x);
        }
        var value: Null<Float> = cast 2;
        if (value == null) {
            value = cast -1;
        }
        if (cast(value, Float) >= 0.0) {
            this.cd._setF(528482304, (cast(value, Float)) * this.cd.baseFps, false);
        } else {
            if (this.phase == 4) {
                this.cd._setF(528482304, this.cd.baseFps, false);
            } else {
                if (this.numAtkBeforePause > 0) {
                    this.cd._setF(528482304, (1.5) * this.cd.baseFps, false);
                } else {
                    if (this.phase == 1) {
                        this.cd._setF(528482304, ((this.stepPhase1 == 1 ? 4.0 : (this.stepPhase1 == 2 ? 3.0 : 2.0))) * this.cd.baseFps, false);
                    } else {
                        if (this.phase == 2) {
                            this.cd._setF(528482304, ((this.stepPhase2 == 1 ? 4.0 : (this.stepPhase2 == 2 ? 3.0 : 2.0))) * this.cd.baseFps, false);
                        } else {
                            if (this.phase == 3) {
                                this.cd._setF(528482304, ((this.stepPhase3 == 1 ? 4.0 : (this.stepPhase3 == 2 ? 3.0 : 2.0))) * this.cd.baseFps, false);
                            }
                        }
                    }
                    this.cd._setF(31457280, ({
                    var frameCd: tool.Cooldown = this.cd;
                    var secCd: tool.Cooldown = this.cd;
                    var inst: tool.Cooldown.ToolCdInst = secCd.fastCheck.get(528482304);
                    (inst == null ? 0.0 : inst.frames) / secCd.baseFps * frameCd.baseFps;
                }), false);
                this.say(this.randomSay[this.currentSay], null, null, null);
                    this.currentSay++;
                    if (this.currentSay >= this.randomSay.length) {
                        this.currentSay = 0;
                    }
                    this.numAtkBeforePause = (this.phase == 3 ? 2 : 3);
                }
            }
        }
        this.initialTimer = 20.0;
        this.phaseTimer = this.initialTimer * 30.0;
        this.numAtkBeforePause = 3;
        var roomAt4: Room;
        if (this._level == null) {
            roomAt4 = null;
        } else {
            roomAt4 = ((this._level == null ? null : this._level.map)).getRoomAt(this.cx, this.cy);
        }
        this.battleZone = roomAt4.getMarker("CustomSpot", "battleZone" + this.phase);
        (cast this._level.entitiesByClass.get(8781) : Array<en.FocusEntity>)[0].isActive = false;
        super.removeAllAffects(28);
        this.spr.get_anim().stopWithStateAnims();
        switch (this.phase) {
            case 1:
                this.stepPhase1++;
                if (this.stepPhase1 > 1) {
                    this.cd._setF(530579456, this.cd.baseFps, false);
                }
            case 2:
                this.stepPhase2++;
                (cast this._level.entitiesByClass.get(8781) : Array<en.FocusEntity>)[0].isActive = true;
                this.cd._setF(532676608, (2.0) * this.cd.baseFps, false);
                this.cd._setF(534773760, this.cd.baseFps, false);
                super.lockAiS(99999.0);
                super.cleanDOT();
                super.setAffectS(5, 99999.0);
                this.isSafe = true;
            case 3:
                this.stepPhase3++;
                if (this.stepPhase3 > 1) {
                    var roomAt5: Room;
                    if (this._level == null) {
                        roomAt5 = null;
                    } else {
                        roomAt5 = ((this._level == null ? null : this._level.map)).getRoomAt(this.cx, this.cy);
                    }
                    var n: Int;
                    n = roomAt5.y + this.battleZone.cy + this.battleZone.height - 1;
                    super.getOldSkillInfos("fireWalls");
                    if (this.stepPhase3 == 2) {
                        var fireWall: en.FireWall;
                        fireWall = new en.FireWall(this, "fireWalls", (this._level == null ? null : (this._level == null ? null : this._level.map).getRoomAt(this.cx, this.cy)).x + this.battleZone.cx, n, this.battleZone.height, 0.5, cast 0);
                        fireWall.init();
                        fireWall.xr = 0.5;
                        var fireWall2: en.FireWall;
                        fireWall2 = new en.FireWall(this, "fireWalls", (this._level == null ? null : (this._level == null ? null : this._level.map).getRoomAt(this.cx, this.cy)).x + this.battleZone.cx + this.battleZone.width - 1, n, this.battleZone.height, 0.5, cast 0);
                        fireWall2.init();
                        fireWall2.xr = 0.5;
                    } else {
                        if (this.stepPhase3 == 3) {
                            (new en.FireWall(this, "fireWalls", (this._level == null ? null : (this._level == null ? null : this._level.map).getRoomAt(this.cx, this.cy)).x + this.battleZone.cx + 1, n, this.battleZone.height, 1.0, cast 0)).init();
                            (new en.FireWall(this, "fireWalls", (this._level == null ? null : (this._level == null ? null : this._level.map).getRoomAt(this.cx, this.cy)).x + this.battleZone.cx + this.battleZone.width - 1, n, this.battleZone.height, 1.0, cast 0)).init();
                        } else {
                            if (this.stepPhase3 >= 4) {
                                var fireWall3: en.FireWall;
                                fireWall3 = new en.FireWall(this, "fireWalls", (this._level == null ? null : (this._level == null ? null : this._level.map).getRoomAt(this.cx, this.cy)).x + this.battleZone.cx + 1, n, this.battleZone.height, 1.5, cast 0);
                                fireWall3.init();
                                fireWall3.xr = 0.5;
                                var fireWall4: en.FireWall;
                                fireWall4 = new en.FireWall(this, "fireWalls", (this._level == null ? null : (this._level == null ? null : this._level.map).getRoomAt(this.cx, this.cy)).x + this.battleZone.cx + this.battleZone.width - 2, n, this.battleZone.height, 1.5, cast 0);
                                fireWall4.init();
                                fireWall4.xr = 0.5;
                            }
                        }
                    }
                }
            case 4:
            default:
                throw "There is no phase " + this.phase + " during Collector Fight";
        }
    }

    public override function onCooldownEnd(k: String, idx: Int): Void {
        super.onCooldownEnd(k, idx);
        if (k == "initPopSpikeBall") {
            this.initPopSpikeBall();
        }
        if (k == "popSpikeBall") {
            this.popSpikeBall();
        }
        if (k == "endPopSpikeBall") {
            this.endPopSpikeBall();
        }
        if (k == "spawnMob") {
            this.spawnMob();
        }
        if (k == "disableCameraTracking") {
            this.cameraTrackingDisabled = true;
        }
        if (k == "backToFight") {
            this.backToFight();
        }
        if (k == "laserBeam") {
            this.spr.get_anim().stopWithStateAnims();
        }
        if (k == "spinning") {
            this.stopSpin();
        }
        if (k == "lockAnim") {
            this.spr.get_anim().stopWithStateAnims();
        }
        if (k == "drink") {
            this.endDrinkPhase();
        }
    }

    public override function applyAttackResult(a: tool.atk.AttackData): Void {
        super.applyAttackResult(a);
        if (this.drinkPhase >= 4 && this.hasDrink && this.cd.fastCheck.exists(29360128) && a.isSuccess() && this.powerHeal != null && a.source != null && Std.is(a.source, en.Hero)) {
            this.loseDrink();
        }
    }

    public override function onAffectChange(x: Int, isActive: Bool): Void {
        super.onAffectChange(x, isActive);
        if (isActive && (x == 23 || x == 8 || x == 15) && this.mode == en.mob.boss.BCMode.LaserBeam) {
            this.endLaserBeamPhase(true);
        }
    }

    public override function aiLocked(): Bool {
        if (!super.aiLocked() && !this.cd.fastCheck.exists(23068672) && !this.cd.fastCheck.exists(27262976)) {
            return this.cd.fastCheck.exists(532676608);
        }
        return true;
    }

    public override function canBeHitBy(by: Entity): Bool {
        return super.canBeHitBy(by) && !this.isSafe && this.mode != en.mob.boss.BCMode.LaserBeam;
    }

    public override function initSkills(): Void {
        super.initSkills();
        var inf: Rows.MobSkillRow = super.getOldSkillInfos("bigStomp");
        var bigStompArea: tool.Area = new tool.Area(24.0 * inf.radius, cast 72);
        bigStompArea.setRelativePos(this, 0.0, 0.0);
        var announced1001: Bool = false;
        this.bigStompSkill = super.createOldSkill("bigStomp", null);
        this.bigStompSkill.setTimers(inf.charge, inf.coolDown, null);
        this.bigStompSkill.useSoundsFromMob(inf);
        this.bigStompSkill.hitFrame = inf.hitFrame;
        this.bigStompSkill.dynOnChargeStart = () -> {
        this.bigStompSkill.playChargeSfx(null, null);
        announced1001 = false;
        this.spr.get_anim().play("stomp", null, null);
        this.setAffectS(5, inf.charge * 0.9);
        return;
    };
        this.bigStompSkill.dynOnCharging = (this_) -> {
        var announced6: Float;
        var flag: Bool;
        var speed: Bool;
        var cdInst: tool.Cooldown.ToolCdInst;
        var list: LevelMap;
        var collY2: Int;
        var announced7: Bool = announced1001;
        if (!announced7) {
            var bigStompSkill: OldSkill = this.bigStompSkill;
            if (bigStompSkill.chargeF > 0.0) {
                announced6 = bigStompSkill.framesToSec(bigStompSkill.chargeF);
            } else {
                announced6 = 0.0;
            }
            flag = announced6 <= 0.32;
        } else {
            flag = false;
        }
        if (flag) {
            announced1001 = true;
            this._level.fx.attackAnnounce(this);
        }
        var cd2: tool.Cooldown = this.cd;
        var value: Float = 0.06 * this.cd.baseFps;
        if (cd2.fastCheck.exists(-1581252608)) {
            speed = true;
        } else {
            var left: Float = Math.ffloor(value * 1000.0) / 1000.0;
            var get2: tool.Cooldown.ToolCdInst = cd2.fastCheck.get(-1581252608);
            if (!(get2 != null && left < get2.frames && false)) {
                if (left <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = left;
                    } else {
                        cdInst = new tool.Cooldown.ToolCdInst(-1581252608, left);
                        cd2.fastCheck.set(-1581252608, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            speed = false;
        }
        if (!speed) {
            var rtLeft = this.get_pf().left;
            var pf: Platform = this.get_pf();
            var n: Int = pf.left + pf.wid - 1 + 1;
            for (tcx in rtLeft...n) {
                if (this._level == null) {
                    list = null;
                } else {
                    list = this._level.map;
                }
                collY2 = this.get_pf().collY;
                if (list.hasColl(tcx, collY2)) {
                    this._level.fx.mushroomAnnounce((tcx + 0.5) * 24.0, this.get_pf().collY * 24, this_ * 1.5);
                }
            }
        }
        return;
    };
        this.bigStompSkill.dynOnExecute = (this_) -> {
        var levelMap: LevelMap;
        var this2: en.mob.boss.Collector;
        var cx2: Int;
        var this3: en.mob.boss.Collector;
        var cy2: Int;
        var list2: LevelMap;
        var levelMap2: LevelMap;
        var this4: en.mob.boss.Collector;
        var cx3: Int;
        var this5: en.mob.boss.Collector;
        var cy4: Int;
        var levelMap3: LevelMap;
        var o: tool.Team.TeamIterator;
        var o1: Entity;
        var levelMap4: LevelMap;
        var levelMap5: LevelMap;
        var o1Yr: Float;
        var levelMap6: LevelMap;
        var value3: Float;
        var levelMap7: LevelMap;
        var delayer: Delayer;
        var cdInst: tool.Cooldown.ToolCdInst;
        var get3: tool.Cooldown.ToolCdInst;
        var cdInst3: tool.Cooldown.ToolCdInst;
        var value4: Float;
        var get4: tool.Cooldown.ToolCdInst;
        var cdInst4: tool.Cooldown.ToolCdInst;
        var value5: Float;
        var get5: tool.Cooldown.ToolCdInst;
        var cdInst5: tool.Cooldown.ToolCdInst;
        var value6: Float;
        var get6: tool.Cooldown.ToolCdInst;
        var cdInst6: tool.Cooldown.ToolCdInst;
        var get7: tool.Cooldown.ToolCdInst;
        var frames: Float;
        var get8: tool.Cooldown.ToolCdInst;
        var cdInst2: tool.Cooldown.ToolCdInst;
        var this9: en.mob.boss.Collector;
        var randomSay: Array<Dynamic>;
        var audioTmp1 = this._level.lAudio;
        var loaderTmp1 = hxd.Res.get_loader();
        audioTmp1.playEvent((cast loaderTmp1.loadCache("sfx/enm/enm_collector_stomp_release.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
        this._level.viewport.shakeS(0.0, 1.0, 1.0);
        for (i in 1...999) {
            if (this._level == null) {
                levelMap = null;
            } else {
                levelMap = this._level.map;
            }
            this2 = this;
            var n2: Int = this2.cx + i;
            this3 = this;
            var n3: Int = this3.cy + 1;
            var flag2: Bool;
            if (levelMap.hasColl(n2, n3)) {
                if (this._level == null) {
                    list2 = null;
                } else {
                    list2 = this._level.map;
                }
                var n4: Int = this.cx + i;
                var cy3: Int = this.cy;
                flag2 = !(list2.hasColl(n4, cy3));
            } else {
                flag2 = false;
            }
            if (flag2) {
                this.addOrgue(this.cx + i, this.cy);
            } else {
                break;
            }
        }
        for (i in 0...999) {
            if (this._level == null) {
                levelMap2 = null;
            } else {
                levelMap2 = this._level.map;
            }
            this4 = this;
            var n5: Int = this4.cx - i;
            this5 = this;
            var n6: Int = this5.cy + 1;
            var flag3: Bool;
            if (levelMap2.hasColl(n5, n6)) {
                if (this._level == null) {
                    levelMap3 = null;
                } else {
                    levelMap3 = this._level.map;
                }
                var n7: Int = this.cx - i;
                var cy5: Int = this.cy;
                flag3 = !(levelMap3.hasColl(n7, cy5));
            } else {
                flag3 = false;
            }
            if (flag3) {
                this.addOrgue(this.cx - i, this.cy);
            } else {
                break;
            }
        }
        if (this._team == null) {
            o = null;
        } else {
            var team: tool.Team = this._team;
            o = team.opponentsIterator.reset(team);
        }
        while (o.hasNext()) {
            o1 = o.next();
            var flag4: Bool;
            if (o1.get_pf() == this.get_pf()) {
                if (o1._level != null && (o1._level == null ? null : o1._level.map) != null) {
                        if (o1._level == null) {
                            levelMap5 = null;
                        } else {
                            levelMap5 = o1._level.map;
                        }
                        var o1Cx: Int = o1.cx;
                        var n8: Int = o1.cy + 1;
                        if (!((levelMap5.hasColl(o1Cx, n8)) && o1.yr >= (o1._level == null ? null : o1._level.map).getGroundYr(o1.cx, o1.cy, o1.xr, o1.yr) && o1.dy == 0.0)) {
                            if (!o1.ignoreSlopes && Math.abs(o1.dy) < 0.1) {
                                if (o1._level == null) {
                                    levelMap7 = null;
                                } else {
                                    levelMap7 = o1._level.map;
                                }
                                var cx: Int = o1.cx;
                                var cy: Int = o1.cy;
                                flag4 = cx >= 0 && cx < levelMap7.wid && cy >= 0 && cy < levelMap7.hei && levelMap7.collisions[cx + cy * levelMap7.wid] & 512 != 0;
                            } else {
                                flag4 = false;
                            }
                        } else {
                            flag4 = true;
                        }
                } else {
                    flag4 = false;
                }
            } else {
                flag4 = false;
            }
            if (flag4) {
                var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromCollector(this, inf.power, null);
                a.addTag(7);
                a.addTag(9);
                a.addTag(14);
                tool.atk.AttackUtils.hit(a, o1);
                if (a.isSuccess()) {
                    o1.setAffectS(8, 1.0);
                }
            }
        }
        var rtBomb = 1;
        var n9: Int = cast(inf.props.count, Int) + 2;
        while (rtBomb < n9) {
            var i = rtBomb++;
            this.delayer.addS(null, (() -> {
        var roomAt: Room;
        var value7: LevelMap;
        var value: LevelMap;
        if (this._level == null) {
            roomAt = null;
        } else {
            if (this._level == null) {
                value7 = null;
            } else {
                value7 = this._level.map;
            }
            roomAt = value7.getRoomAt(this.cx, this.cy);
        }
        var dir3: Float = this.battleZone.width / (cast(inf.props.count, Int) + 1);
        var n10: Int = roomAt.x + this.battleZone.cx + Std.int(dir3) * i + Std.random(3) * (Std.random(2) * 2 - 1);
        if (this._level == null) {
            value = null;
        } else {
            value = this._level.map;
        }
        var ceilY: Int = value.getCeilY(this.cx, this.cy, null, null);
        var collectorBomb: en.mob.boss.collector.CollectorBomb = new en.mob.boss.collector.CollectorBomb(this, n10, ceilY);
        collectorBomb.init();
        return collectorBomb;
        } : (Void -> en.mob.boss.collector.CollectorBomb)), Math.random() * 1.5);
        }
        if (this.phase == 4) {
            var cd2: tool.Cooldown = this.cd;
            cd2._setF(528482304, this.cd.baseFps, false);
        } else {
            if (this.numAtkBeforePause > 0) {
                var rtClock = this.cd;
                rtClock._setF(528482304, 1.5 * this.cd.baseFps, false);
            } else {
                if (this.phase == 1) {
                    var cd4: tool.Cooldown = this.cd;
                    cd4._setF(528482304, (this.stepPhase1 == 1 ? 4.0 : (this.stepPhase1 == 2 ? 3.0 : 2.0)) * this.cd.baseFps, false);
                } else {
                    if (this.phase == 2) {
                        var cd5: tool.Cooldown = this.cd;
                        cd5._setF(528482304, (this.stepPhase2 == 1 ? 4.0 : (this.stepPhase2 == 2 ? 3.0 : 2.0)) * this.cd.baseFps, false);
                    } else {
                        if (this.phase == 3) {
                            var cd6: tool.Cooldown = this.cd;
                            cd6._setF(528482304, (this.stepPhase3 == 1 ? 4.0 : (this.stepPhase3 == 2 ? 3.0 : 2.0)) * this.cd.baseFps, false);
                        }
                    }
                }
                var cd7: tool.Cooldown = this.cd;
                var cd8: tool.Cooldown = this.cd;
                get7 = this.cd.fastCheck.get(528482304);
                if (get7 == null) {
                    frames = 0.0;
                } else {
                    frames = get7.frames;
                }
                cd7._setF(31457280, frames / this.cd.baseFps * cd8.baseFps, false);
                this.say(this.randomSay[this.currentSay], null, null, null);
                this9 = this;
                this9.currentSay++;
                var currentSay: Int = this.currentSay;
                if (currentSay >= this.randomSay.length) {
                    this.currentSay = 0;
                }
                this.numAtkBeforePause = (this.phase == 3 ? 2 : 3);
            }
        }
        this.lockAiS(inf.lockAiAfter);
        return;
    };
        this.bigStompSkill.dynOnInterrupt = function(_arg: Float) {
        var cdInst: tool.Cooldown.ToolCdInst;
        var value9: Float;
        var get3: tool.Cooldown.ToolCdInst;
        var cdInst3: tool.Cooldown.ToolCdInst;
        var get4: tool.Cooldown.ToolCdInst;
        var cdInst4: tool.Cooldown.ToolCdInst;
        var arg0Cd4: tool.Cooldown;
        var levelMap2: Float;
        var get5: tool.Cooldown.ToolCdInst;
        var cdInst5: tool.Cooldown.ToolCdInst;
        var arg0Cd5: tool.Cooldown;
        var value10: Float;
        var get6: tool.Cooldown.ToolCdInst;
        var cdInst6: tool.Cooldown.ToolCdInst;
        var arg0Cd6: tool.Cooldown;
        var levelMap4: Float;
        var get7: tool.Cooldown.ToolCdInst;
        var cdInst7: tool.Cooldown.ToolCdInst;
        var get8: tool.Cooldown.ToolCdInst;
        var frames2: Float;
        var get9: tool.Cooldown.ToolCdInst;
        var cdInst2: tool.Cooldown.ToolCdInst;
        var value7: Null<Float> = cast 1;
        if (value7 == null) {
            value7 = cast -1;
        }
        if (cast(value7, Float) >= 0.0) {
            var arg0Cd: tool.Cooldown = this.cd;
            arg0Cd._setF(528482304, cast(value7, Float) * this.cd.baseFps, false);
        } else {
            if (this.phase == 4) {
                var arg0Cd2: tool.Cooldown = this.cd;
                arg0Cd2._setF(528482304, this.cd.baseFps, false);
            } else {
                if (this.numAtkBeforePause > 0) {
                    var arg0Cd3: tool.Cooldown = this.cd;
                    arg0Cd3._setF(528482304, 1.5 * this.cd.baseFps, false);
                } else {
                    if (this.phase == 1) {
                        var rtClock = this.cd;
                        rtClock._setF(528482304, (this.stepPhase1 == 1 ? 4.0 : (this.stepPhase1 == 2 ? 3.0 : 2.0)) * this.cd.baseFps, false);
                    } else {
                        if (this.phase == 2) {
                            var rtClock = this.cd;
                            rtClock._setF(528482304, (this.stepPhase2 == 1 ? 4.0 : (this.stepPhase2 == 2 ? 3.0 : 2.0)) * this.cd.baseFps, false);
                        } else {
                            if (this.phase == 3) {
                                var rtClock = this.cd;
                                rtClock._setF(528482304, (this.stepPhase3 == 1 ? 4.0 : (this.stepPhase3 == 2 ? 3.0 : 2.0)) * this.cd.baseFps, false);
                            }
                        }
                    }
                    var arg0Cd7: tool.Cooldown = this.cd;
                    var arg0Cd8: tool.Cooldown = this.cd;
                    get8 = this.cd.fastCheck.get(528482304);
                    if (get8 == null) {
                        frames2 = 0.0;
                    } else {
                        frames2 = get8.frames;
                    }
                    arg0Cd7._setF(31457280, frames2 / this.cd.baseFps * arg0Cd8.baseFps, false);
                    this.say(this.randomSay[this.currentSay], null, null, null);
                    this.currentSay++;
                    var arg0CurrentSay: Int = this.currentSay;
                    if (arg0CurrentSay >= this.randomSay.length) {
                        this.currentSay = 0;
                    }
                    this.numAtkBeforePause = (this.phase == 3 ? 2 : 3);
                }
            }
        }
        this.hasBeenInterrupted = true;
    };
        var inf1: Rows.MobSkillRow = super.getOldSkillInfos("smallDash");
        this.smallDashArea = new tool.Area(96.0, cast 72);
        this.smallDashArea.setRelativePos(this, this.smallDashArea.widPx * 0.5 + 48.0, 24.0);
        var announced1: Bool = false;
        this.smallDashSkill = super.createOldSkill("smallDash", null);
        this.smallDashSkill.setTimers(inf1.charge, inf1.coolDown, null);
        this.smallDashSkill.useSoundsFromMob(inf1);
        this.smallDashSkill.hitFrame = inf1.hitFrame;
        this.smallDashSkill.dynOnChargeStart = () -> {
        var framesToSec: Float;
        var left: Int;
        var pf: Platform;
        this.smallDashSkill.playChargeSfx(null, null);
        announced1 = false;
        this.spr.get_anim().play("dashLoad", null, null).loop(null);
        var this8: en.mob.boss.Collector = this;
        this8.curSmallDash--;
        this.lookAt(this.nemesisTarget);
        var dir: Int = this.dir;
        if (this.get_pf() == null) {
            framesToSec = 0.0;
        } else {
            var value11: Float = this.cx + this.xr;
            if (dir == -1) {
                left = this.get_pf().left;
            } else {
                pf = this.get_pf();
                left = pf.left + pf.wid - 1 + 1;
            }
            var value12: Float = value11 - left;
            framesToSec = (value12 < 0.0 ? -value12 : value12);
        }
        if (cast(inf1.props.distance, Float) * 0.5 >= framesToSec) {
            var dir4: Int = (-this.dir >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != dir4) {
                this.onDirChange(dir4);
            }
            @:bypassAccessor this.dir = dir4;
        }
        this.get_mvWalk().cancelJump();
        this.cancelVelocities();
        if (this.cd.fastCheck.exists(-1579155456)) {
            var cd2: tool.Cooldown = this.cd;
            var get2: tool.Cooldown.ToolCdInst = cd2.fastCheck.get(-1579155456);
            if (get2 != null) {
                cd2.cdList.remove(get2);
                get2.frames = 0.0;
                cd2.fastCheck.remove(get2.k);
            }
            this.get_mvWalk().hJump(-this.dir * 3, 1.0, 2.0, false);
        }
        return;
    };
        this.smallDashSkill.dynOnCharging = (announced) -> {
        var framesToSec2: Float;
        var flag: Bool;
        var announced7: Bool = announced1;
        if (!announced7) {
            var smallDashSkill: OldSkill = this.smallDashSkill;
            if (smallDashSkill.chargeF > 0.0) {
                framesToSec2 = smallDashSkill.framesToSec(smallDashSkill.chargeF);
            } else {
                framesToSec2 = 0.0;
            }
            flag = framesToSec2 <= 0.32;
        } else {
            flag = false;
        }
        if (flag) {
            announced1 = true;
            this._level.fx.attackAnnounce(this);
        }
        return;
    };
        this.smallDashSkill.dynOnExecute = function(r: Float) {
        var cdInst: tool.Cooldown.ToolCdInst;
        var frames3: Float;
        var cdInst2: tool.Cooldown.ToolCdInst;
        this.smallDashSkill.playReleaseSfx(null, null);
        var p: HParticle = this._level.fx.playDynamicAtlasAnim(this.sbFx, DynamicLoadAtlas.FxCollector, "fxCollectorDash", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir);
        this._level.fx.attachToEntity(p, this, null, null);
        this.spr.get_anim().stopWithStateAnims();
        var arg0Cd: tool.Cooldown = this.cd;
        var frames4: Float = Math.ffloor(0.4 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.ToolCdInst = arg0Cd.fastCheck.get(27262976);
        if (!(get2 != null && frames4 < get2.frames && false)) {
            if (frames4 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    arg0Cd.cdList.remove(get2);
                    get2.frames = 0.0;
                    arg0Cd.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = frames4;
                } else {
                    cdInst = new tool.Cooldown.ToolCdInst(27262976, frames4);
                    arg0Cd.fastCheck.set(27262976, cdInst);
                    arg0Cd.cdList.push(cdInst);
                }
            }
        }
        var arg0Cd2: tool.Cooldown = this.cd;
        var arg0Cd3: tool.Cooldown = this.cd;
        var get3: tool.Cooldown.ToolCdInst = this.cd.fastCheck.get(27262976);
        if (get3 == null) {
            frames3 = 0.0;
        } else {
            frames3 = get3.frames;
        }
        var frames5: Float = Math.ffloor(frames3 / this.cd.baseFps * arg0Cd3.baseFps * 1000.0) / 1000.0;
        var get4: tool.Cooldown.ToolCdInst = arg0Cd2.fastCheck.get(-1577058304);
        if (!(get4 != null && frames5 < get4.frames && false)) {
            if (frames5 <= 0.0 && get4 != null) {
                if (get4 != null) {
                    arg0Cd2.cdList.remove(get4);
                    get4.frames = 0.0;
                    arg0Cd2.fastCheck.remove(get4.k);
                }
            } else {
                if (get4 != null) {
                    get4.frames = frames5;
                } else {
                    cdInst2 = new tool.Cooldown.ToolCdInst(-1577058304, frames5);
                    arg0Cd2.fastCheck.set(-1577058304, cdInst2);
                    arg0Cd2.cdList.push(cdInst2);
                }
            }
        }
        this.bump(this.dir * 1.5, 0.0, true);
        this.checkDashHit();
    };
        this.smallDashSkill.dynOnInterrupt = function(r): Void { this.endDashPhase(true); };
        var inf2: Rows.MobSkillRow = super.getOldSkillInfos("spin");
        this.spinArea = new tool.Area(inf2.radius * 24.0 * 2.0, this.hei);
        this.spinArea.setRelativePos(this, 0.0, 0.0);
        this.spinSkill = super.createOldSkill("throwBomb", null);
        this.spinSkill.useSoundsFromMob(inf2);
        this.spinSkill.setTimers(inf2.charge, inf2.coolDown, null);
        this.spinSkill.hitFrame = inf2.hitFrame;
        this.spinSkill.dynOnChargeStart = function() {
        this.spr.get_anim().play("idleSpinLoad", null, null);
        this.spinSkill.playChargeSfx(null, null);
        this.lookAt(this.aTarget);
        this.spinSpeed = 0.0;
    };
        this.spinSkill.dynOnExecute = function(sprScaleY: Float) {
            var cd2: tool.Cooldown = this.cd;
            var value2: Float = cast(inf2.props.duration, Float) + 0.01;
            value2 *= this.cd.baseFps;
            cd2._setF(25165824, value2, false);
            var get3: tool.Cooldown.ToolCdInst = this.cd.fastCheck.get(25165824);
            this.setAffectS(6, (get3 == null ? 0.0 : get3.frames) / this.cd.baseFps);
            var get4: tool.Cooldown.ToolCdInst = this.cd.fastCheck.get(25165824);
            this.lockAiS((get4 == null ? 0.0 : get4.frames) / this.cd.baseFps + 0.2);
            this.spinSkill.playReleaseSfx(1.0, () -> this.cd.fastCheck.exists(25165824), true, 0.1, null);
            this.spr.get_anim().stopWithStateAnims();
        };
        this.spinSkill.dynOnInterrupt = function(_arg: Float) {
        var cdInst: tool.Cooldown.ToolCdInst;
        var value9: Float;
        var get3: tool.Cooldown.ToolCdInst;
        var cdInst3: tool.Cooldown.ToolCdInst;
        var get4: tool.Cooldown.ToolCdInst;
        var cdInst4: tool.Cooldown.ToolCdInst;
        var arg0Cd4: tool.Cooldown;
        var levelMap2: Float;
        var get5: tool.Cooldown.ToolCdInst;
        var cdInst5: tool.Cooldown.ToolCdInst;
        var arg0Cd5: tool.Cooldown;
        var value10: Float;
        var get6: tool.Cooldown.ToolCdInst;
        var cdInst6: tool.Cooldown.ToolCdInst;
        var arg0Cd6: tool.Cooldown;
        var levelMap4: Float;
        var get7: tool.Cooldown.ToolCdInst;
        var cdInst7: tool.Cooldown.ToolCdInst;
        var get8: tool.Cooldown.ToolCdInst;
        var frames2: Float;
        var get9: tool.Cooldown.ToolCdInst;
        var cdInst2: tool.Cooldown.ToolCdInst;
        var value7: Null<Float> = cast 1;
        if (value7 == null) {
            value7 = cast -1;
        }
        if (cast(value7, Float) >= 0.0) {
            var arg0Cd: tool.Cooldown = this.cd;
            arg0Cd._setF(528482304, cast(value7, Float) * this.cd.baseFps, false);
        } else {
            if (this.phase == 4) {
                var arg0Cd2: tool.Cooldown = this.cd;
                arg0Cd2._setF(528482304, this.cd.baseFps, false);
            } else {
                if (this.numAtkBeforePause > 0) {
                    var arg0Cd3: tool.Cooldown = this.cd;
                    arg0Cd3._setF(528482304, 1.5 * this.cd.baseFps, false);
                } else {
                    if (this.phase == 1) {
                        var rtClock = this.cd;
                        rtClock._setF(528482304, (this.stepPhase1 == 1 ? 4.0 : (this.stepPhase1 == 2 ? 3.0 : 2.0)) * this.cd.baseFps, false);
                    } else {
                        if (this.phase == 2) {
                            var rtClock = this.cd;
                            rtClock._setF(528482304, (this.stepPhase2 == 1 ? 4.0 : (this.stepPhase2 == 2 ? 3.0 : 2.0)) * this.cd.baseFps, false);
                        } else {
                            if (this.phase == 3) {
                                var rtClock = this.cd;
                                rtClock._setF(528482304, (this.stepPhase3 == 1 ? 4.0 : (this.stepPhase3 == 2 ? 3.0 : 2.0)) * this.cd.baseFps, false);
                            }
                        }
                    }
                    var arg0Cd7: tool.Cooldown = this.cd;
                    var arg0Cd8: tool.Cooldown = this.cd;
                    get8 = this.cd.fastCheck.get(528482304);
                    if (get8 == null) {
                        frames2 = 0.0;
                    } else {
                        frames2 = get8.frames;
                    }
                    arg0Cd7._setF(31457280, frames2 / this.cd.baseFps * arg0Cd8.baseFps, false);
                    this.say(this.randomSay[this.currentSay], null, null, null);
                    this.currentSay++;
                    var arg0CurrentSay: Int = this.currentSay;
                    if (arg0CurrentSay >= this.randomSay.length) {
                        this.currentSay = 0;
                    }
                    this.numAtkBeforePause = (this.phase == 3 ? 2 : 3);
                }
            }
        }
        this.hasBeenInterrupted = true;
    };
        var inf3: Rows.MobSkillRow = super.getOldSkillInfos("laserBeam");
        this.laserBeamArea = new tool.Area(48.0 * inf3.radius, 24.0 * cast(inf3.props.height, Float));
        this.laserBeamArea.setRelativePos(this, 0.0, this.laserBeamArea.heiPx * 0.5 + 24.0);
        var announced2: Bool = false;
        this.laserBeamSkill = super.createOldSkill("laserBeam", null);
        this.laserBeamSkill.useMobSkillInfos(inf3, 1.0);
        this.laserBeamSkill.dynOnChargeStart = () -> {
        this.laserBeamSkill.playChargeSfx(null, null);
        announced2 = false;
        var this6: en.mob.boss.Collector = this;
        this6.curLaser--;
        return;
    };
        this.laserBeamSkill.dynOnCharging = (announced) -> {
        var framesToSec3: Float;
        var flag: Bool;
        var speed: Bool;
        var cdInst: tool.Cooldown.ToolCdInst;
        var n3: Float;
        var relativeTo2: Entity;
        var value13: Float;
        var relativeTo3: Entity;
        var relativeTo4: Entity;
        var dir3: LevelMap;
        var announced7: Bool = announced2;
        if (!announced7) {
            var laserBeamSkill: OldSkill = this.laserBeamSkill;
            if (laserBeamSkill.chargeF > 0.0) {
                framesToSec3 = laserBeamSkill.framesToSec(laserBeamSkill.chargeF);
            } else {
                framesToSec3 = 0.0;
            }
            flag = framesToSec3 <= 0.32;
        } else {
            flag = false;
        }
        if (flag) {
            announced2 = true;
            this._level.fx.attackAnnounce(this);
        }
        var cd2: tool.Cooldown = this.cd;
        var value14: Float = 0.01 * this.cd.baseFps;
        if (cd2.fastCheck.exists(-1572864000)) {
            speed = true;
        } else {
            var frames6: Float = Math.ffloor(value14 * 1000.0) / 1000.0;
            var get2: tool.Cooldown.ToolCdInst = cd2.fastCheck.get(-1572864000);
            if (!(get2 != null && frames6 < get2.frames && false)) {
                if (frames6 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = frames6;
                    } else {
                        cdInst = new tool.Cooldown.ToolCdInst(-1572864000, frames6);
                        cd2.fastCheck.set(-1572864000, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            speed = false;
        }
        if (!speed) {
            var fx2: Fx = this._level.fx;
            var laserBeamArea2: tool.Area = this.laserBeamArea;
            if (laserBeamArea2.relativeTo == null) {
                n3 = laserBeamArea2.x;
            } else {
                relativeTo2 = laserBeamArea2.relativeTo;
                n3 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + laserBeamArea2.x * laserBeamArea2.relativeTo.dir;
            }
            var laserBeamArea3: tool.Area = this.laserBeamArea;
            if (laserBeamArea3.relativeTo == null) {
                value13 = laserBeamArea3.y;
            } else {
                if (laserBeamArea3.relativeTo.affects[0].length > 0) {
                    relativeTo3 = laserBeamArea3.relativeTo;
                    value13 = (relativeTo3.cy + relativeTo3.yr) * 24.0 - laserBeamArea3.relativeTo.hei * 0.5 + laserBeamArea3.y;
                } else {
                    relativeTo4 = laserBeamArea3.relativeTo;
                    value13 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - relativeTo4.hei * 0.5 + laserBeamArea3.y;
                }
            }
            var n5: Float = value13 - laserBeamArea3.heiPx * 0.5;
            var value15: Float = this.cx + this.xr;
            if (this._level == null) {
                dir3 = null;
            } else {
                dir3 = this._level.map;
            }
            var groundY: Int = dir3.getGroundY(this.cx, this.cy);
            fx2.collectorChargeLaserBeam(this, n3, n5, value15 * 24.0, (groundY + 1) * 24, 14477078, 16733440);
        }
        return;
    };
        this.laserBeamSkill.dynOnAttackAnim = function() {
        var p: HParticle = this._level.fx.playDynamicAtlasAnim(this.sbFx, DynamicLoadAtlas.FxCollector, "fxLaserBeam", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, 90, 1.0, this.laserBeamSkill.getCastSpeed());
        this.spr.get_anim().play("laserBeam", null, null).stopOnLastFrame();
        this._level.fx.attachToEntity(p, this, null, null);
    };
        this.laserBeamSkill.dynOnExecute = (inf) -> {
        var cdInst: tool.Cooldown.ToolCdInst;
        var o: tool.Team.TeamIterator;
        var o1: Entity;
        var frames5: Float;
        var relativeTo2: Entity;
        var value16: Float;
        var relativeTo3: Entity;
        var value17: Float;
        var relativeTo4: Entity;
        var relativeTo5: Entity;
        var value18: Float;
        var relativeTo6: Entity;
        var relativeTo7: Entity;
        var value19: Float;
        var relativeTo8: Entity;
        var value20: Float;
        var relativeTo9: Entity;
        var value21: Float;
        var relativeTo10: Entity;
        var relativeTo11: Entity;
        var value22: Float;
        var relativeTo12: Entity;
        var relativeTo13: Entity;
        var value23: Float;
        var relativeTo14: Entity;
        var value24: Float;
        var relativeTo15: Entity;
        var relativeTo16: Entity;
        var value25: Float;
        var relativeTo17: Entity;
        var value26: Float;
        var relativeTo18: Entity;
        var value27: Float;
        var relativeTo19: Entity;
        var relativeTo20: Entity;
        var value28: Float;
        var relativeTo21: Entity;
        var relativeTo22: Entity;
        this.laserBeamSkill.playReleaseSfx(null, null);
        var cd2: tool.Cooldown = this.cd;
        var frames4: Float = Math.ffloor(cast(inf3.props.duration, Float) * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.ToolCdInst = cd2.fastCheck.get(23068672);
        if (!(get2 != null && frames4 < get2.frames && false)) {
            if (frames4 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = frames4;
                } else {
                    cdInst = new tool.Cooldown.ToolCdInst(23068672, frames4);
                    cd2.fastCheck.set(23068672, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        if (ui.Console.ME.flags.exists("area")) {
            this._level.fx.debugArea(this.laserBeamArea, 16711680);
        }
        if (this._team == null) {
            o = null;
        } else {
            var n3: tool.Team = this._team;
            o = n3.opponentsIterator.reset(n3);
        }
        while (o.hasNext()) {
            var o1 = o.next();
            var laserBeamArea2: tool.Area = this.laserBeamArea;
            var flag6: Bool;
            if (!(o1.life > 0 && !o1.destroyed)) {
                flag6 = false;
            } else {
                if (o1.useRectHitbox) {
                    if (laserBeamArea2.isCircle) {
                        if (laserBeamArea2.relativeTo == null) {
                            frames5 = laserBeamArea2.x;
                        } else {
                            relativeTo2 = laserBeamArea2.relativeTo;
                            frames5 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + laserBeamArea2.x * laserBeamArea2.relativeTo.dir;
                        }
                        var flag7: Bool;
                        if (frames5 >= (o1.cx + o1.xr) * 24.0 - o1.radius - laserBeamArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                            if (laserBeamArea2.relativeTo == null) {
                                value16 = laserBeamArea2.x;
                            } else {
                                relativeTo3 = laserBeamArea2.relativeTo;
                                value16 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + laserBeamArea2.x * laserBeamArea2.relativeTo.dir;
                            }
                            flag7 = value16 < (o1.cx + o1.xr) * 24.0 + o1.radius + laserBeamArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            flag7 = false;
                        }
                        var flag5: Bool;
                        if (flag7) {
                            if (laserBeamArea2.relativeTo == null) {
                                value17 = laserBeamArea2.y;
                            } else {
                                if (laserBeamArea2.relativeTo.affects[0].length > 0) {
                                    relativeTo4 = laserBeamArea2.relativeTo;
                                    value17 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - laserBeamArea2.relativeTo.hei * 0.5 + laserBeamArea2.y;
                                } else {
                                    relativeTo5 = laserBeamArea2.relativeTo;
                                    value17 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + laserBeamArea2.y;
                                }
                            }
                            flag5 = value17 >= (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 - o1.hei * 0.5 - laserBeamArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            flag5 = false;
                        }
                        if (flag5) {
                            if (laserBeamArea2.relativeTo == null) {
                                value18 = laserBeamArea2.y;
                            } else {
                                if (laserBeamArea2.relativeTo.affects[0].length > 0) {
                                    relativeTo6 = laserBeamArea2.relativeTo;
                                    value18 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - laserBeamArea2.relativeTo.hei * 0.5 + laserBeamArea2.y;
                                } else {
                                    relativeTo7 = laserBeamArea2.relativeTo;
                                    value18 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + laserBeamArea2.y;
                                }
                            }
                            flag6 = value18 < (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 + o1.hei * 0.5 + laserBeamArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            flag6 = false;
                        }
                    } else {
                        if (laserBeamArea2.relativeTo == null) {
                            value19 = laserBeamArea2.x;
                        } else {
                            relativeTo8 = laserBeamArea2.relativeTo;
                            value19 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + laserBeamArea2.x * laserBeamArea2.relativeTo.dir;
                        }
                        var flag8: Bool;
                        if (value19 >= (o1.cx + o1.xr) * 24.0 - o1.radius - laserBeamArea2.widPx * 0.5) {
                            if (laserBeamArea2.relativeTo == null) {
                                value20 = laserBeamArea2.x;
                            } else {
                                relativeTo9 = laserBeamArea2.relativeTo;
                                value20 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + laserBeamArea2.x * laserBeamArea2.relativeTo.dir;
                            }
                            flag8 = value20 < (o1.cx + o1.xr) * 24.0 + o1.radius + laserBeamArea2.widPx * 0.5;
                        } else {
                            flag8 = false;
                        }
                        var flag9: Bool;
                        if (flag8) {
                            if (laserBeamArea2.relativeTo == null) {
                                value21 = laserBeamArea2.y;
                            } else {
                                if (laserBeamArea2.relativeTo.affects[0].length > 0) {
                                    relativeTo10 = laserBeamArea2.relativeTo;
                                    value21 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - laserBeamArea2.relativeTo.hei * 0.5 + laserBeamArea2.y;
                                } else {
                                    relativeTo11 = laserBeamArea2.relativeTo;
                                    value21 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + laserBeamArea2.y;
                                }
                            }
                            flag9 = value21 >= (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 - o1.hei * 0.5 - laserBeamArea2.heiPx * 0.5;
                        } else {
                            flag9 = false;
                        }
                        if (flag9) {
                            if (laserBeamArea2.relativeTo == null) {
                                value22 = laserBeamArea2.y;
                            } else {
                                if (laserBeamArea2.relativeTo.affects[0].length > 0) {
                                    relativeTo12 = laserBeamArea2.relativeTo;
                                    value22 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - laserBeamArea2.relativeTo.hei * 0.5 + laserBeamArea2.y;
                                } else {
                                    relativeTo13 = laserBeamArea2.relativeTo;
                                    value22 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + laserBeamArea2.y;
                                }
                            }
                            flag6 = value22 < (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 + o1.hei * 0.5 + laserBeamArea2.heiPx * 0.5;
                        } else {
                            flag6 = false;
                        }
                    }
                } else {
                    if (laserBeamArea2.isCircle) {
                        if (laserBeamArea2.relativeTo == null) {
                            value23 = laserBeamArea2.x;
                        } else {
                            relativeTo14 = laserBeamArea2.relativeTo;
                            value23 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + laserBeamArea2.x * laserBeamArea2.relativeTo.dir;
                        }
                        if (laserBeamArea2.relativeTo == null) {
                            value24 = laserBeamArea2.y;
                        } else {
                            if (laserBeamArea2.relativeTo.affects[0].length > 0) {
                                relativeTo15 = laserBeamArea2.relativeTo;
                                value24 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - laserBeamArea2.relativeTo.hei * 0.5 + laserBeamArea2.y;
                            } else {
                                relativeTo16 = laserBeamArea2.relativeTo;
                                value24 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + laserBeamArea2.y;
                            }
                        }
                        var value29: Float = (o1.cx + o1.xr) * 24.0;
                        var value30: Float = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5;
                        flag6 = (value23 - value29) * (value23 - value29) + (value24 - value30) * (value24 - value30) <= (laserBeamArea2.widPx / 24.0 * 24.0 * 0.5 + o1.radius) * (laserBeamArea2.widPx / 24.0 * 24.0 * 0.5 + o1.radius);
                    } else {
                        if (laserBeamArea2.relativeTo == null) {
                            value25 = laserBeamArea2.x;
                        } else {
                            relativeTo17 = laserBeamArea2.relativeTo;
                            value25 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + laserBeamArea2.x * laserBeamArea2.relativeTo.dir;
                        }
                        var flag10: Bool;
                        if ((o1.cx + o1.xr) * 24.0 >= value25 - laserBeamArea2.widPx * 0.5 - o1.radius * 0.75) {
                            if (laserBeamArea2.relativeTo == null) {
                                value26 = laserBeamArea2.x;
                            } else {
                                relativeTo18 = laserBeamArea2.relativeTo;
                                value26 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + laserBeamArea2.x * laserBeamArea2.relativeTo.dir;
                            }
                            flag10 = (o1.cx + o1.xr) * 24.0 < value26 + laserBeamArea2.widPx * 0.5 + o1.radius * 0.75;
                        } else {
                            flag10 = false;
                        }
                        var flag11: Bool;
                        if (flag10) {
                            if (laserBeamArea2.relativeTo == null) {
                                value27 = laserBeamArea2.y;
                            } else {
                                if (laserBeamArea2.relativeTo.affects[0].length > 0) {
                                    relativeTo19 = laserBeamArea2.relativeTo;
                                    value27 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - laserBeamArea2.relativeTo.hei * 0.5 + laserBeamArea2.y;
                                } else {
                                    relativeTo20 = laserBeamArea2.relativeTo;
                                    value27 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + laserBeamArea2.y;
                                }
                            }
                            flag11 = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 >= value27 - laserBeamArea2.heiPx * 0.5 - o1.radius * 0.75;
                        } else {
                            flag11 = false;
                        }
                        if (flag11) {
                            if (laserBeamArea2.relativeTo == null) {
                                value28 = laserBeamArea2.y;
                            } else {
                                if (laserBeamArea2.relativeTo.affects[0].length > 0) {
                                    relativeTo21 = laserBeamArea2.relativeTo;
                                    value28 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - laserBeamArea2.relativeTo.hei * 0.5 + laserBeamArea2.y;
                                } else {
                                    relativeTo22 = laserBeamArea2.relativeTo;
                                    value28 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + laserBeamArea2.y;
                                }
                            }
                            flag6 = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 < value28 + laserBeamArea2.heiPx * 0.5 + o1.radius * 0.75;
                        } else {
                            flag6 = false;
                        }
                    }
                }
            }
            if (flag6) {
                var ad: tool.atk.AttackData = tool.atk.AttackUtils.createFromCollector(this, inf3.power, null);
                ad.addTag(14);
                ad.addTag(7);
                tool.atk.AttackUtils.hit(ad, o1);
                if (ad.isSuccess()) {
                    o1.bumpAwayFrom(this, null, null);
                    o1.setAffectS(8, 0.5);
                }
            }
        }
        var laserBeamSkill: OldSkill = this.laserBeamSkill;
        var value31: Float = 0.9 + Math.random() * 0.6;
        laserBeamSkill.coolDownF *= value31;
        this.cancelVelocities();
        return;
    };
        this.laserBeamSkill.dynOnInterrupt = function(_arg): Void { this.endLaserBeamPhase(true); };
        var inf4: Rows.MobSkillRow = super.getOldSkillInfos("fireWalls");
        var announced3: Bool = false;
        this.fireWallsSkill = super.createOldSkill("fireWalls", null);
        this.fireWallsSkill.useMobSkillInfos(inf4, 1.0);
        this.fireWallsSkill.dynOnChargeStart = () -> {
        this.fireWallsSkill.playChargeSfx(null, null);
        announced3 = false;
        var sprGroupName: String = this.spr.groupName;
        if (sprGroupName != "pillar") {
            this.spr.get_anim().play("pillarLoad", null, null).loop(null);
        }
        this.setAffectS(43, 2.0);
        var this7: en.mob.boss.Collector = this;
        this7.curFW--;
        return;
    };
        this.fireWallsSkill.dynOnAttackAnim = function() {
        var p: HParticle = this._level.fx.playEnmAnim("fxPillar", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, 1.0, this.fireWallsSkill.getCastSpeed(), null);
        this.spr.get_anim().play("pillar", null, null);
    };
        this.fireWallsSkill.dynOnCharging = (announced) -> {
        var framesToSec2: Float;
        var flag: Bool;
        var announced7: Bool = announced3;
        if (!announced7) {
            var fireWallsSkill: OldSkill = this.fireWallsSkill;
            if (fireWallsSkill.chargeF > 0.0) {
                framesToSec2 = fireWallsSkill.framesToSec(fireWallsSkill.chargeF);
            } else {
                framesToSec2 = 0.0;
            }
            flag = framesToSec2 <= 0.32;
        } else {
            flag = false;
        }
        if (flag) {
            announced3 = true;
            this._level.fx.attackAnnounce(this);
        }
        return;
    };
        this.fireWallsSkill.dynOnExecute = (inf) -> {
        this.fireWallsSkill.playReleaseSfx(null, null);
        var this10: en.mob.boss.Collector = this;
        var framesToSec: Int = this.cx - 1;
        var cy2: Int = this.cy;
        var battleZoneHeight: Int = this.battleZone.height;
        var radius: Float = inf4.radius;
        var speed: Float = cast(inf4.props.speed, Float);
        speed = -speed;
        (new en.FireWall(this10, "fireWalls", framesToSec, cy2, battleZoneHeight, radius, speed)).init();
        (new en.FireWall(this, "fireWalls", this.cx + 1, this.cy, this.battleZone.height, inf4.radius, cast(inf4.props.speed, Float))).init();
        var curFW2: Int = this.curFW;
        if (curFW2 <= 0) {
            this.endFWPhase();
        }
        return;
    };
        var inf5: Rows.MobSkillRow = super.getOldSkillInfos("throwBomb");
        var list2: Array<Int> = ([] : Array<Int>);
        var list: Array<Int> = ([] : Array<Int>);
        var rtID:Int = (hxbit.Serializer.SEQ << 24) | ++hxbit.Serializer.UID;
        list[0] = -1;
        list2[0] = -1;
        var announced4: Bool = false;
        this.throwBombSkill = super.createOldSkill("throwBomb", null);
        this.throwBombSkill.useMobSkillInfos(inf5, 1.0);
        var rtCellX = list;
        var rtCellY = list2;
        this.throwBombSkill.dynOnChargeStart = () -> {
        var aTargetCx: Int = this.aTarget.cx;
        var announced7: LevelMap = (this._level == null ? null : this._level.map);
        var groundY: Int = announced7.getGroundY(this.aTarget.cx, this.aTarget.cy);
        var rtCellX2: Array<Int> = rtCellX;
        rtCellX2[0] = aTargetCx;
        var this7: Array<Int> = rtCellY;
        this7[0] = groundY;
        this.throwBombSkill.playChargeSfx(null, null);
        announced4 = false;
        return;
    };
        this.throwBombSkill.dynOnCharging = (announced) -> {
        var framesToSec: Float;
        var flag: Bool;
        var framesToSec2: LevelMap;
        var announced7: Bool = announced4;
        if (!announced7) {
            var throwBombSkill: OldSkill = this.throwBombSkill;
            if (throwBombSkill.chargeF > 0.0) {
                framesToSec = throwBombSkill.framesToSec(throwBombSkill.chargeF);
            } else {
                framesToSec = 0.0;
            }
            flag = framesToSec <= 0.32;
        } else {
            flag = false;
        }
        if (flag) {
            announced4 = true;
            this._level.fx.attackAnnounce(this);
        }
        var announced6: Bool = announced4;
        if (!announced6) {
            var aTargetCx: Int = this.aTarget.cx;
            if (this._level == null) {
                framesToSec2 = null;
            } else {
                framesToSec2 = this._level.map;
            }
            var groundY: Int = framesToSec2.getGroundY(this.aTarget.cx, this.aTarget.cy);
            var speed: Array<Int> = rtCellX;
            speed[0] = aTargetCx;
            var rtCellY2: Array<Int> = rtCellY;
            rtCellY2[0] = groundY;
        }
        return;
    };
        this.throwBombSkill.dynOnAttackAnim = () -> {
        var dir3: Int = (((rtCellX[0] + 0.5) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1) >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != dir3) {
            this.onDirChange(dir3);
        }
        @:bypassAccessor this.dir = dir3;
        this.spr.get_anim().play("throwBomb", null, null);
        return;
    };
        this.throwBombSkill.dynOnExecute = (tPoint_cx) -> {
        this.throwBombSkill.playReleaseSfx(null, null);
        var g: en.mob.boss.collector.CollectorBomb = new en.mob.boss.collector.CollectorBomb(this, this.cx, this.cy - 8);
        g.init();
        g.throwUsingFakePhysics(rtCellX[0], rtCellY[0]);
        return;
    };
        var inf5 = super.getOldSkillInfos("energyBall");
        var announced5: Bool = false;
        var eb: en.mob.boss.collector.CollectorEnergyBall = null;
        this.energyBallSkill = super.createOldSkill("energyBall", null);
        this.energyBallSkill.useSoundsFromMob(inf5);
        this.energyBallSkill.setTimers(inf5.charge, inf5.coolDown, null);
        this.energyBallSkill.hitFrame = inf5.hitFrame;
        this.energyBallSkill.dynOnChargeStart = () -> {
        this.energyBallSkill.playChargeSfx(null, null);
        this.spr.get_anim().play("ball", null, null).loop(null);
        announced5 = false;
        var list: en.mob.boss.Collector = this;
        list.curEB--;
        var collectorEnergyBall: en.mob.boss.collector.CollectorEnergyBall = new en.mob.boss.collector.CollectorEnergyBall(this, 0, 0);
        collectorEnergyBall.init();

        eb = collectorEnergyBall;
        eb.sprScaleX = eb.sprScaleY = 0.0;
        return;
    };
        this.energyBallSkill.dynOnCharging = function(sprScaleY: Float): Void {
            eb.sprScaleX = eb.sprScaleY = sprScaleY;
            var this10: Float = this.get_headX() - 30.0 * this.dir;
            var list2: Float = this.get_headY() - 72.0;
            eb.setPosPixel(this10, list2);
        };
        this.energyBallSkill.dynOnExecute = (this_) -> {
        eb.launchTo(this.nemesisTarget);
        this.energyBallSkill.playReleaseSfx(null, null);
        return;
    };
        this.energyBallSkill.dynOnInterrupt = function(_arg): Void { eb.destroy(); };
        var inf5 = super.getOldSkillInfos("switchRoom");
        var announced: Bool = false;
        this.switchRoomSkill = super.createOldSkill("switchRoom", null);
        this.switchRoomSkill.setTimers(inf5.charge, 0.0, null);
        this.switchRoomSkill.dynOnChargeStart = () -> {
        var cdInst: tool.Cooldown.ToolCdInst;
        var cdInst2: tool.Cooldown.ToolCdInst;
        var rtClock = this.cd;
        rtClock._setF(-1568669696, 0.6 * this.cd.baseFps, false);
        this.spr.get_anim().stopWithStateAnims();
        this.spr.get_anim().play("teleport", null, null).loop(null);
        this.setAffectS(28, 99999.0);
        var rtClock = this.cd;
        rtClock._setF(-1566572544, (inf5.charge + 1.0) * this.cd.baseFps, false);
        var audioTmp2 = this._level.lAudio;
        var loaderTmp2 = hxd.Res.get_loader();
        audioTmp2.playEvent((cast loaderTmp2.loadCache("sfx/enm/enm_collector_tp.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
        return;
    };
        this.switchRoomSkill.dynOnCharging = function(r: Float) {
        this.set_sprAlpha(1.0 - r);
        this._level.game.hero.set_sprAlpha(1.0 - r);
    };
        this.switchRoomSkill.dynOnExecute = function(r: Float) {
        var speed: Room;
        var levelMap8: LevelMap;
        var this10: Room;
        var levelMap9: LevelMap;
        var roomAt2: Room;
        var levelMap10: LevelMap;
        var value15: Room;
        var levelMap11: LevelMap;
        var room: Room;
        var levelMap12: LevelMap;
        var roomAt3: Room;
        var value10: LevelMap;
        var roomAt4: Room;
        var levelMap13: LevelMap;
        var room2: Room;
        var levelMap14: LevelMap;
        var n11: Int;
        var levelMap5: Room;
        var levelMap15: LevelMap;
        var value8: Float;
        var get2: tool.Cooldown.ToolCdInst;
        var cdInst: tool.Cooldown.ToolCdInst;
        var cdInst2: tool.Cooldown.ToolCdInst;
        var cdInst3: tool.Cooldown.ToolCdInst;
        var roomAt5: Room;
        var flag8: LevelMap;
        var roomAt6: Room;
        var levelMap16: LevelMap;
        var fireWall2: en.FireWall;
        var roomAt7: Room;
        var levelMap17: LevelMap;
        var fireWall: en.FireWall;
        var roomAt8: Room;
        var levelMap18: LevelMap;
        var roomAt9: Room;
        var levelMap19: LevelMap;
        var roomAt10: Room;
        var levelMap20: LevelMap;
        var fireWall3: en.FireWall;
        var roomAt11: Room;
        var levelMap21: LevelMap;
        var fireWall4: en.FireWall;
        for (flag in (cast this._level.entitiesByClass.get(40219) : Array<en.mob.boss.collector.CollectorSpikeBall>)) {
            flag.destroy();
        }
        for (entitiesByCla in (cast this._level.entitiesByClass.get(15413) : Array<en.FireWall>)) {
            entitiesByCla.destroy();
        }
        this._level.game.hero.resetTpItems();
        this.phase++;
        if (this.phase > 3) {
            this.initialTimer = 15.0;
            this.phase = 1;
        }
        if (this.drinkPhase >= 4) {
            this.phase = 4;
        }
        this.phaseTimer = this.initialTimer * 30.0;
        this.numAtkBeforePause = 3;
        if (this._level == null) {
            speed = null;
        } else {
            if (this._level == null) {
                levelMap8 = null;
            } else {
                levelMap8 = this._level.map;
            }
            speed = levelMap8.getRoomAt(this.cx, this.cy);
        }
        this.battleZone = speed.getMarker("CustomSpot", "battleZone" + this.phase);
        {
            var rtInCinematic:Bool = false;
            var rtRoomSelf = this;
            if (this._level == null) {
                this10 = null;
            } else {
                if (this._level == null) {
                    levelMap9 = null;
                } else {
                    levelMap9 = this._level.map;
                }
                this10 = levelMap9.getRoomAt(this.cx, this.cy);
            }
            var marker2: Marker = this10.getMarker("CustomSpot", "spawnBoss" + this.phase);
            if (this._level == null) {
                roomAt2 = null;
            } else {
                if (this._level == null) {
                    levelMap10 = null;
                } else {
                    levelMap10 = this._level.map;
                }
                roomAt2 = levelMap10.getRoomAt(this.cx, this.cy);
            }
            var marker: Marker = roomAt2.getMarker("CustomSpot", "spawnHero" + this.phase);
            this._level.viewport.stopTracking();
            var audioTmp3 = this._level.lAudio;
            var loaderTmp3 = hxd.Res.get_loader();
            audioTmp3.playEvent((cast loaderTmp3.loadCache("sfx/enm/enm_golem_tprelease.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
            var gameHero: en.Hero = this._level.game.hero;
            gameHero.setPosCase((this._level == null ? null : (this._level == null ? null : this._level.map).getRoomAt(this.cx, this.cy)).x + marker.cx, (this._level == null ? null : (this._level == null ? null : this._level.map).getRoomAt(this.cx, this.cy)).y + marker.cy, null, null);
            if (this._level == null) {
                roomAt3 = null;
            } else {
                if (this._level == null) {
                    value10 = null;
                } else {
                    value10 = this._level.map;
                }
                roomAt3 = value10.getRoomAt(this.cx, this.cy);
            }
            var n12: Int = roomAt3.x + marker2.cx;
            if (this._level == null) {
                roomAt4 = null;
            } else {
                if (this._level == null) {
                    levelMap13 = null;
                } else {
                    levelMap13 = this._level.map;
                }
                roomAt4 = levelMap13.getRoomAt(this.cx, this.cy);
            }
            this.setPosCase(n12, roomAt4.y + marker2.cy, null, null);
            for (flag7 in (cast this._level.entitiesByClass.get(21201) : Array<en.inter.ItemDrop>)) {
                flag7.setPosCase((this._level == null ? null : (this._level == null ? null : this._level.map).getRoomAt(this.cx, this.cy)).x + marker.cx, (this._level == null ? null : (this._level == null ? null : this._level.map).getRoomAt(this.cx, this.cy)).y + marker.cy, null, null);
            }
            this._level.fx.customMask(13756415, 1.0, 0.25, 0.4, 0.2, false);
            this._level.delayer.addS(null, function() {
                if (!rtInCinematic) {
                    rtRoomSelf._level.viewport.track(rtRoomSelf._level.game.hero, false);
                }
                rtRoomSelf.set_sprAlpha(1.0);
                rtRoomSelf._level.game.hero.set_sprAlpha(1.0);
            }, 0.1);
            this._level.delayer.addS(null, function() {
            switch (rtRoomSelf.phase) {
                case 1:
                    rtRoomSelf._level.lDisp.loadRenderConf(Data.biome.byId.get("ObsRoom1"));
                case 2:
                    rtRoomSelf._level.lDisp.loadRenderConf(Data.biome.byId.get("ObsRoom2"));
                case 3:
                    rtRoomSelf._level.lDisp.loadRenderConf(Data.biome.byId.get("ObsRoom3"));
                case 4:
                    rtRoomSelf._level.lDisp.loadRenderConf(Data.biome.byId.get("Observatory"));
                default:
                    throw "There is no phase " + rtRoomSelf.phase + " during Collector Fight";
            }
            }, 0.25);
        }
        (cast this._level.entitiesByClass.get(8781) : Array<en.FocusEntity>)[0].isActive = false;
        this.removeAllAffects(28);
        this.spr.get_anim().stopWithStateAnims();
        switch (this.phase) {
            case 1:
                this.stepPhase1++;
                if (this.stepPhase1 > 1) {
                    var arg0Cd: tool.Cooldown = this.cd;
                    arg0Cd._setF(530579456, this.cd.baseFps, false);
                }
            case 2:
                this.stepPhase2++;
                (cast this._level.entitiesByClass.get(8781) : Array<en.FocusEntity>)[0].isActive = true;
                var rtClock = this.cd;
                rtClock._setF(532676608, 2.0 * this.cd.baseFps, false);
                var arg0Cd3: tool.Cooldown = this.cd;
                arg0Cd3._setF(534773760, this.cd.baseFps, false);
                this.lockAiS(99999.0);
                this.cleanDOT();
                this.setAffectS(5, 99999.0);
                this.isSafe = true;
            case 3:
                this.stepPhase3++;
                if (this.stepPhase3 > 1) {
                    if (this._level == null) {
                        roomAt5 = null;
                    } else {
                        if (this._level == null) {
                            flag8 = null;
                        } else {
                            flag8 = this._level.map;
                        }
                        roomAt5 = flag8.getRoomAt(this.cx, this.cy);
                    }
                    var n13: Int = roomAt5.y + this.battleZone.cy + this.battleZone.height - 1;
                    this.getOldSkillInfos("fireWalls");
                    if (this.stepPhase3 == 2) {
                        if (this._level == null) {
                            roomAt6 = null;
                        } else {
                            if (this._level == null) {
                                levelMap16 = null;
                            } else {
                                levelMap16 = this._level.map;
                            }
                            roomAt6 = levelMap16.getRoomAt(this.cx, this.cy);
                        }
                        fireWall2 = new en.FireWall(this, "fireWalls", roomAt6.x + this.battleZone.cx, n13, this.battleZone.height, 0.5, cast 0);
                        fireWall2.init();
                        fireWall2.xr = 0.5;
                        if (this._level == null) {
                            roomAt7 = null;
                        } else {
                            if (this._level == null) {
                                levelMap17 = null;
                            } else {
                                levelMap17 = this._level.map;
                            }
                            roomAt7 = levelMap17.getRoomAt(this.cx, this.cy);
                        }
                        fireWall = new en.FireWall(this, "fireWalls", roomAt7.x + this.battleZone.cx + this.battleZone.width - 1, n13, this.battleZone.height, 0.5, cast 0);
                        fireWall.init();
                        fireWall.xr = 0.5;
                    } else {
                        if (this.stepPhase3 == 3) {
                            if (this._level == null) {
                                roomAt8 = null;
                            } else {
                                if (this._level == null) {
                                    levelMap18 = null;
                                } else {
                                    levelMap18 = this._level.map;
                                }
                                roomAt8 = levelMap18.getRoomAt(this.cx, this.cy);
                            }
                            (new en.FireWall(this, "fireWalls", roomAt8.x + this.battleZone.cx + 1, n13, this.battleZone.height, 1.0, cast 0)).init();
                            if (this._level == null) {
                                roomAt9 = null;
                            } else {
                                if (this._level == null) {
                                    levelMap19 = null;
                                } else {
                                    levelMap19 = this._level.map;
                                }
                                roomAt9 = levelMap19.getRoomAt(this.cx, this.cy);
                            }
                            (new en.FireWall(this, "fireWalls", roomAt9.x + this.battleZone.cx + this.battleZone.width - 1, n13, this.battleZone.height, 1.0, cast 0)).init();
                        } else {
                            if (this.stepPhase3 >= 4) {
                                if (this._level == null) {
                                    roomAt10 = null;
                                } else {
                                    if (this._level == null) {
                                        levelMap20 = null;
                                    } else {
                                        levelMap20 = this._level.map;
                                    }
                                    roomAt10 = levelMap20.getRoomAt(this.cx, this.cy);
                                }
                                fireWall3 = new en.FireWall(this, "fireWalls", roomAt10.x + this.battleZone.cx + 1, n13, this.battleZone.height, 1.5, cast 0);
                                fireWall3.init();
                                fireWall3.xr = 0.5;
                                if (this._level == null) {
                                    roomAt11 = null;
                                } else {
                                    if (this._level == null) {
                                        levelMap21 = null;
                                    } else {
                                        levelMap21 = this._level.map;
                                    }
                                    roomAt11 = levelMap21.getRoomAt(this.cx, this.cy);
                                }
                                fireWall4 = new en.FireWall(this, "fireWalls", roomAt11.x + this.battleZone.cx + this.battleZone.width - 2, n13, this.battleZone.height, 1.5, cast 0);
                                fireWall4.init();
                                fireWall4.xr = 0.5;
                            }
                        }
                    }
                }
            case 4:
            default:
                throw "There is no phase " + this.phase + " during Collector Fight";
        }
        this.lockAiS(2.0);
    };
    }

    public function addOrgue(tcx: Int, tcy: Int): Void {
        var n: Int = 5 + Std.random(2);
        for (i in 0...n) {
            var assetsFxEnemy: SpriteLib;
            assetsFxEnemy = Assets.fxEnemy;
            var rtChooser:Int->Int = null;
            var rtParent:Null<h2d.Object> = null;
            var rtFirst = 0;
            if (rtFirst < 0 || !assetsFxEnemy.groups.exists("golemOrgue") || (assetsFxEnemy.groups.get("golemOrgue") : LibGroup).frames.length <= rtFirst) {
                throw "Unknown group " + "golemOrgue";
            }
            var rtChooser2: ((Int) -> Int);
            rtChooser2 = (rtChooser == null ? Std.random : rtChooser);
            var n2: Null<Int> = rtChooser2((assetsFxEnemy.groups.get("golemOrgue") : LibGroup).frames.length);
            var rtSmooth:Null<Bool> = null;
            if (n2 == null) {
                n2 = 0;
            }
            var e: HSprite;
            e = new HSprite(assetsFxEnemy, "golemOrgue", n2);
            if (rtParent != null) {
                rtParent.addChild(e);
            }
            var ePivot: SpritePivot;
            ePivot = e.pivot;
            ePivot.centerFactorX = 0.0;
            ePivot.centerFactorY = 0.0;
            ePivot.usingFactor = true;
            ePivot.isUndefined = false;
            if (rtSmooth != null) {
                e.smooth = rtSmooth;
            }
            var ePivot2: SpritePivot;
            ePivot2 = e.pivot;
            ePivot2.centerFactorX = 0.5;
            ePivot2.centerFactorY = 0.95;
            ePivot2.usingFactor = true;
            ePivot2.isUndefined = false;
            this._level.scroller.addChildAt(e, Const.DP_ROOM_MAIN);
            e.x = (tcx + 0.2 + 0.6 * i / n) * 24.0;
            e.y = (tcy + 1) * 24;
            var s: Float;
            s = 0.5 + Math.random() * 0.5;
            var scaleX: Float;
            scaleX = s * 1.5;
            e.scaleX = scaleX;
            e.scaleY = scaleX;
            this.orgues.push({ e: e, s: s, t: -0.2 + Math.random() * 0.2 });
        }
    }

    public function canDash(): Bool {
        if (this.smallDashSkill.isReady() && !super.moveBlocked()) {
            return true;
        }
        return false;
    }

    public function initDashPhase(): Void {
        this.mode = en.mob.boss.BCMode.Dash;
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(-1579155456, 99999.0 * this.cd.baseFps, false);
        this.curSmallDash = cast(super.getOldSkillInfos("smallDash").props.count, Int) + Std.random(3);
        this.smallDashSkill.prepare(null);
    }

    public function checkDashHit(): Void {
        var o: tool.Team.TeamIterator;
        if (this._team == null) {
            o = null;
        } else {
            var team: tool.Team = this._team;
            o = team.opponentsIterator.reset(team);
        }
        while (o.hasNext()) {
            var o1: Entity = o.next();
            if (o1.isDodgingWithoutParry()) {
                continue;
            }
            var flag: Bool;
            if (this.cd.fastCheck.exists(-1577058304)) {
                var smallDashArea2: tool.Area = this.smallDashArea;
                if (o1.life > 0 && !o1.destroyed) {
                    if (o1.useRectHitbox) {
                        if (smallDashArea2.isCircle) {
                            var value: Float;
                            if (smallDashArea2.relativeTo == null) {
                                value = smallDashArea2.x;
                            } else {
                                var relativeTo2: Entity;
                                relativeTo2 = smallDashArea2.relativeTo;
                                value = (relativeTo2.cx + relativeTo2.xr) * 24.0 + smallDashArea2.x * smallDashArea2.relativeTo.dir;
                            }
                            var flag2: Bool;
                            if (value >= (o1.cx + o1.xr) * 24.0 - o1.radius - smallDashArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                var value2: Float;
                                if (smallDashArea2.relativeTo == null) {
                                    value2 = smallDashArea2.x;
                                } else {
                                    var relativeTo3: Entity;
                                    relativeTo3 = smallDashArea2.relativeTo;
                                    value2 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + smallDashArea2.x * smallDashArea2.relativeTo.dir;
                                }
                                flag2 = value2 < (o1.cx + o1.xr) * 24.0 + o1.radius + smallDashArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                flag2 = false;
                            }
                            var flag3: Bool;
                            if (flag2) {
                                var value3: Float;
                                if (smallDashArea2.relativeTo == null) {
                                    value3 = smallDashArea2.y;
                                } else {
                                    if (smallDashArea2.relativeTo.affects[0].length > 0) {
                                        var relativeTo4: Entity;
                                        relativeTo4 = smallDashArea2.relativeTo;
                                        value3 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - smallDashArea2.relativeTo.hei * 0.5 + smallDashArea2.y;
                                    } else {
                                        var relativeTo5: Entity;
                                        relativeTo5 = smallDashArea2.relativeTo;
                                        value3 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + smallDashArea2.y;
                                    }
                                }
                                flag3 = value3 >= (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 - o1.hei * 0.5 - smallDashArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                flag3 = false;
                            }
                            if (flag3) {
                                var value4: Float;
                                if (smallDashArea2.relativeTo == null) {
                                    value4 = smallDashArea2.y;
                                } else {
                                    if (smallDashArea2.relativeTo.affects[0].length > 0) {
                                        var relativeTo6: Entity;
                                        relativeTo6 = smallDashArea2.relativeTo;
                                        value4 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - smallDashArea2.relativeTo.hei * 0.5 + smallDashArea2.y;
                                    } else {
                                        var relativeTo7: Entity;
                                        relativeTo7 = smallDashArea2.relativeTo;
                                        value4 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + smallDashArea2.y;
                                    }
                                }
                                flag = value4 < (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 + o1.hei * 0.5 + smallDashArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                flag = false;
                            }
                        } else {
                            var value5: Float;
                            if (smallDashArea2.relativeTo == null) {
                                value5 = smallDashArea2.x;
                            } else {
                                var relativeTo8: Entity;
                                relativeTo8 = smallDashArea2.relativeTo;
                                value5 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + smallDashArea2.x * smallDashArea2.relativeTo.dir;
                            }
                            var flag4: Bool;
                            if (value5 >= (o1.cx + o1.xr) * 24.0 - o1.radius - smallDashArea2.widPx * 0.5) {
                                var value6: Float;
                                if (smallDashArea2.relativeTo == null) {
                                    value6 = smallDashArea2.x;
                                } else {
                                    var relativeTo9: Entity;
                                    relativeTo9 = smallDashArea2.relativeTo;
                                    value6 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + smallDashArea2.x * smallDashArea2.relativeTo.dir;
                                }
                                flag4 = value6 < (o1.cx + o1.xr) * 24.0 + o1.radius + smallDashArea2.widPx * 0.5;
                            } else {
                                flag4 = false;
                            }
                            var flag5: Bool;
                            if (flag4) {
                                var value7: Float;
                                if (smallDashArea2.relativeTo == null) {
                                    value7 = smallDashArea2.y;
                                } else {
                                    if (smallDashArea2.relativeTo.affects[0].length > 0) {
                                        var relativeTo10: Entity;
                                        relativeTo10 = smallDashArea2.relativeTo;
                                        value7 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - smallDashArea2.relativeTo.hei * 0.5 + smallDashArea2.y;
                                    } else {
                                        var relativeTo11: Entity;
                                        relativeTo11 = smallDashArea2.relativeTo;
                                        value7 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + smallDashArea2.y;
                                    }
                                }
                                flag5 = value7 >= (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 - o1.hei * 0.5 - smallDashArea2.heiPx * 0.5;
                            } else {
                                flag5 = false;
                            }
                            if (flag5) {
                                var value8: Float;
                                if (smallDashArea2.relativeTo == null) {
                                    value8 = smallDashArea2.y;
                                } else {
                                    if (smallDashArea2.relativeTo.affects[0].length > 0) {
                                        var relativeTo12: Entity;
                                        relativeTo12 = smallDashArea2.relativeTo;
                                        value8 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - smallDashArea2.relativeTo.hei * 0.5 + smallDashArea2.y;
                                    } else {
                                        var relativeTo13: Entity;
                                        relativeTo13 = smallDashArea2.relativeTo;
                                        value8 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + smallDashArea2.y;
                                    }
                                }
                                flag = value8 < (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 + o1.hei * 0.5 + smallDashArea2.heiPx * 0.5;
                            } else {
                                flag = false;
                            }
                        }
                    } else {
                        if (smallDashArea2.isCircle) {
                            var value9: Float;
                            if (smallDashArea2.relativeTo == null) {
                                value9 = smallDashArea2.x;
                            } else {
                                var relativeTo14: Entity;
                                relativeTo14 = smallDashArea2.relativeTo;
                                value9 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + smallDashArea2.x * smallDashArea2.relativeTo.dir;
                            }
                            var value10: Float;
                            if (smallDashArea2.relativeTo == null) {
                                value10 = smallDashArea2.y;
                            } else {
                                if (smallDashArea2.relativeTo.affects[0].length > 0) {
                                    var relativeTo15: Entity;
                                    relativeTo15 = smallDashArea2.relativeTo;
                                    value10 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - smallDashArea2.relativeTo.hei * 0.5 + smallDashArea2.y;
                                } else {
                                    var relativeTo16: Entity;
                                    relativeTo16 = smallDashArea2.relativeTo;
                                    value10 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + smallDashArea2.y;
                                }
                            }
                            var value11: Float;
                            value11 = (o1.cx + o1.xr) * 24.0;
                            var value12: Float;
                            value12 = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5;
                            flag = (value9 - value11) * (value9 - value11) + (value10 - value12) * (value10 - value12) <= (smallDashArea2.widPx / 24.0 * 24.0 * 0.5 + o1.radius) * (smallDashArea2.widPx / 24.0 * 24.0 * 0.5 + o1.radius);
                        } else {
                            var value13: Float;
                            if (smallDashArea2.relativeTo == null) {
                                value13 = smallDashArea2.x;
                            } else {
                                var relativeTo17: Entity;
                                relativeTo17 = smallDashArea2.relativeTo;
                                value13 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + smallDashArea2.x * smallDashArea2.relativeTo.dir;
                            }
                            var flag6: Bool;
                            if ((o1.cx + o1.xr) * 24.0 >= value13 - smallDashArea2.widPx * 0.5 - o1.radius * 0.75) {
                                var value14: Float;
                                if (smallDashArea2.relativeTo == null) {
                                    value14 = smallDashArea2.x;
                                } else {
                                    var relativeTo18: Entity;
                                    relativeTo18 = smallDashArea2.relativeTo;
                                    value14 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + smallDashArea2.x * smallDashArea2.relativeTo.dir;
                                }
                                flag6 = (o1.cx + o1.xr) * 24.0 < value14 + smallDashArea2.widPx * 0.5 + o1.radius * 0.75;
                            } else {
                                flag6 = false;
                            }
                            var flag7: Bool;
                            if (flag6) {
                                var value15: Float;
                                if (smallDashArea2.relativeTo == null) {
                                    value15 = smallDashArea2.y;
                                } else {
                                    if (smallDashArea2.relativeTo.affects[0].length > 0) {
                                        var relativeTo19: Entity;
                                        relativeTo19 = smallDashArea2.relativeTo;
                                        value15 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - smallDashArea2.relativeTo.hei * 0.5 + smallDashArea2.y;
                                    } else {
                                        var relativeTo20: Entity;
                                        relativeTo20 = smallDashArea2.relativeTo;
                                        value15 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + smallDashArea2.y;
                                    }
                                }
                                flag7 = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 >= value15 - smallDashArea2.heiPx * 0.5 - o1.radius * 0.75;
                            } else {
                                flag7 = false;
                            }
                            if (flag7) {
                                var value16: Float;
                                if (smallDashArea2.relativeTo == null) {
                                    value16 = smallDashArea2.y;
                                } else {
                                    if (smallDashArea2.relativeTo.affects[0].length > 0) {
                                        var relativeTo21: Entity;
                                        relativeTo21 = smallDashArea2.relativeTo;
                                        value16 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - smallDashArea2.relativeTo.hei * 0.5 + smallDashArea2.y;
                                    } else {
                                        var relativeTo22: Entity;
                                        relativeTo22 = smallDashArea2.relativeTo;
                                        value16 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + smallDashArea2.y;
                                    }
                                }
                                flag = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 < value16 + smallDashArea2.heiPx * 0.5 + o1.radius * 0.75;
                            } else {
                                flag = false;
                            }
                        }
                    }
                } else {
                    flag = false;
                }
            } else {
                flag = false;
            }
            if (flag && !o1.cd._hasSetF(-1574961152, 0.5 * o1.cd.baseFps, false)) {
                var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromCollector(this, super.getOldSkillInfos("smallDash").power, null);
                tool.atk.AttackUtils.hit(atk, o1);
                if (atk.hitResult != HitResult.Miss) {
                    var cd2: tool.Cooldown;
                    cd2 = this.cd;
                    cd2._setF(591396864, 0.5 * this.cd.baseFps, false);
                    o1.cancelVelocities();
                    var dir: Float;
                    dir = this.dir;
                    var value17: Float;
                    value17 = (atk.isSuccess() ? 2.0 : 0.3);
                    o1.bump(dir * value17, -0.2, null);
                }
                if (atk.hitResult == HitResult.Block) {
                    var cd3: tool.Cooldown;
                    cd3 = this.cd;
                    cd3._unsetK(-1577058304);
                    super.cancelVelocities();
                    super.bump(-this.dir, -0.2, true);
                }
            }
        }
        var flag8: Bool;
        if (this.dir == -1) {
            var smallDashArea3: tool.Area = this.smallDashArea;
            var value18: Float;
            if (smallDashArea3.relativeTo == null) {
                value18 = smallDashArea3.x;
            } else {
                var relativeTo23: Entity;
                relativeTo23 = smallDashArea3.relativeTo;
                value18 = (relativeTo23.cx + relativeTo23.xr) * 24.0 + smallDashArea3.x * smallDashArea3.relativeTo.dir;
            }
            var value19: Float = value18 - smallDashArea3.widPx * 0.5;
            var battleZoneCx: Int = this.battleZone.cx;
            var roomAt: Room;
            if (this._level == null) {
                roomAt = null;
            } else {
                var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                roomAt = levelMap.getRoomAt(this.cx, this.cy);
            }
            flag8 = value19 < (battleZoneCx + roomAt.x) * 24;
        } else {
            flag8 = false;
        }
        var flag9: Bool;
        if (!flag8) {
            if (this.dir == 1) {
                var smallDashArea4: tool.Area;
                smallDashArea4 = this.smallDashArea;
                var value20: Float;
                if (smallDashArea4.relativeTo == null) {
                    value20 = smallDashArea4.x;
                } else {
                    var relativeTo24: Entity;
                    relativeTo24 = smallDashArea4.relativeTo;
                    value20 = (relativeTo24.cx + relativeTo24.xr) * 24.0 + smallDashArea4.x * smallDashArea4.relativeTo.dir;
                }
                var value21: Float;
                value21 = value20 + smallDashArea4.widPx * 0.5;
                var roomAt2: Room;
                if (this._level == null) {
                    roomAt2 = null;
                } else {
                    var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
                    roomAt2 = levelMap2.getRoomAt(this.cx, this.cy);
                }
                flag9 = value21 > (roomAt2.x + this.battleZone.cx + this.battleZone.width) * 24;
            } else {
                flag9 = false;
            }
        } else {
            flag9 = true;
        }
        if (flag9) {
            super.cancelVelocities();
            super.bump(-this.dir, -0.2, true);
            this._level.viewport.shakeS(1.0, 0.0, 0.5);
            var cd4: tool.Cooldown = this.cd;
            cd4._unsetK(-1577058304);
            var audioTmp = this._level.lAudio;
            var loaderTmp = hxd.Res.get_loader();
            audioTmp.playEvent((cast loaderTmp.loadCache("sfx/enm/stomp_char1.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
            var flag10: Bool;
            if (this._level.game.hero != null) {
                var gameHero: en.Hero;
                gameHero = this._level.game.hero;
                flag10 = gameHero.life > 0 && !gameHero.destroyed;
            } else {
                flag10 = false;
            }
            var flag11: Bool;
            if (flag10) {
                var gameHero2: en.Hero;
                gameHero2 = this._level.game.hero;
                flag11 = gameHero2.collisionMode == CollisionMode.Ladder || gameHero2.collisionMode == CollisionMode.WallGrab;
            } else {
                flag11 = false;
            }
            if (flag11) {
                this._level.game.hero.stopClimbing();
                this._level.game.hero.setAffectS(8, 0.5);
            }
        }
    }

    public function endDashPhase(interrupt: Bool): Void {
        this.mode = en.mob.boss.BCMode.Idle;
        super.get_mvWalk().cancelJump();
        this.smallDashSkill.startCooldown(null);
        if (interrupt) {
            var value: Null<Float> = cast 1;
            if (value == null) {
                value = cast -1;
            }
            if (cast(value, Float) >= 0.0) {
                this.cd._setF(528482304, cast(value, Float) * this.cd.baseFps, false);
            } else {
                if (this.phase == 4) {
                    var cd3: tool.Cooldown = this.cd;
                    cd3._setF(528482304, this.cd.baseFps, false);
                } else {
                    if (this.numAtkBeforePause > 0) {
                        this.cd._setF(528482304, 1.5 * this.cd.baseFps, false);
                    } else {
                        if (this.phase == 1) {
                            this.cd._setF(528482304, (this.stepPhase1 == 1 ? 4.0 : (this.stepPhase1 == 2 ? 3.0 : 2.0)) * this.cd.baseFps, false);
                        } else {
                            if (this.phase == 2) {
                                this.cd._setF(528482304, (this.stepPhase2 == 1 ? 4.0 : (this.stepPhase2 == 2 ? 3.0 : 2.0)) * this.cd.baseFps, false);
                            } else {
                                if (this.phase == 3) {
                                    this.cd._setF(528482304, (this.stepPhase3 == 1 ? 4.0 : (this.stepPhase3 == 2 ? 3.0 : 2.0)) * this.cd.baseFps, false);
                                }
                            }
                        }
                        var cd8: tool.Cooldown = this.cd;
                        var cd9: tool.Cooldown = this.cd;
                        var get8: tool.Cooldown.ToolCdInst = this.cd.fastCheck.get(528482304);
                        var frames: Float;
                        if (get8 == null) {
                            frames = 0.0;
                        } else {
                            frames = get8.frames;
                        }
                        cd8._setF(31457280, frames / this.cd.baseFps * cd9.baseFps, false);
                        this.say(this.randomSay[this.currentSay], null, null, null);
                        this.currentSay++;
                        var currentSay2: Int = this.currentSay;
                        if (currentSay2 >= this.randomSay.length) {
                            this.currentSay = 0;
                        }
                        this.numAtkBeforePause = (this.phase == 3 ? 2 : 3);
                    }
                }
            }
        } else {
            if (this.phase == 4) {
                var cd10: tool.Cooldown = this.cd;
                cd10._setF(528482304, this.cd.baseFps, false);
            } else {
                if (this.numAtkBeforePause > 0) {
                    this.cd._setF(528482304, 1.5 * this.cd.baseFps, false);
                } else {
                    if (this.phase == 1) {
                        this.cd._setF(528482304, (this.stepPhase1 == 1 ? 4.0 : (this.stepPhase1 == 2 ? 3.0 : 2.0)) * this.cd.baseFps, false);
                    } else {
                        if (this.phase == 2) {
                            this.cd._setF(528482304, (this.stepPhase2 == 1 ? 4.0 : (this.stepPhase2 == 2 ? 3.0 : 2.0)) * this.cd.baseFps, false);
                        } else {
                            if (this.phase == 3) {
                                this.cd._setF(528482304, (this.stepPhase3 == 1 ? 4.0 : (this.stepPhase3 == 2 ? 3.0 : 2.0)) * this.cd.baseFps, false);
                            }
                        }
                    }
                    var cd15: tool.Cooldown = this.cd;
                    var cd16: tool.Cooldown = this.cd;
                    var get15: tool.Cooldown.ToolCdInst = this.cd.fastCheck.get(528482304);
                    var frames2: Float;
                    if (get15 == null) {
                        frames2 = 0.0;
                    } else {
                        frames2 = get15.frames;
                    }
                    cd15._setF(31457280, frames2 / this.cd.baseFps * cd16.baseFps, false);
                    this.say(this.randomSay[this.currentSay], null, null, null);
                    this.currentSay++;
                    var currentSay3: Int = this.currentSay;
                    if (currentSay3 >= this.randomSay.length) {
                        this.currentSay = 0;
                    }
                    this.numAtkBeforePause = (this.phase == 3 ? 2 : 3);
                }
            }
        }
        this.spr.get_anim().stopWithStateAnims();
        this.cd._unsetK(-1579155456);
    }

    public function canSpin(): Bool {
        if (this.spinSkill.isReady() && !super.moveBlocked()) {
            return true;
        }
        return false;
    }

    public function stopSpin(): Void {
        this.cd._unsetK(25165824);
        super.setAffectS(8, cast(super.getOldSkillInfos("spin").props.stunTime, Float));
        this._level.fx.spinnerEnd(this);
        super.removeAllAffects(6);
        this.diminishingReturns[2] = 0;
        this.diminishingReturnsTimers[2] = 0.0;
        if (this.phase == 4) {
            this.cd._setF(528482304, this.cd.baseFps, false);
        } else {
            if (this.numAtkBeforePause > 0) {
                this.cd._setF(528482304, 1.5 * this.cd.baseFps, false);
            } else {
                if (this.phase == 1) {
                    this.cd._setF(528482304, (this.stepPhase1 == 1 ? 4.0 : (this.stepPhase1 == 2 ? 3.0 : 2.0)) * this.cd.baseFps, false);
                } else {
                    if (this.phase == 2) {
                        this.cd._setF(528482304, (this.stepPhase2 == 1 ? 4.0 : (this.stepPhase2 == 2 ? 3.0 : 2.0)) * this.cd.baseFps, false);
                    } else {
                        if (this.phase == 3) {
                            this.cd._setF(528482304, (this.stepPhase3 == 1 ? 4.0 : (this.stepPhase3 == 2 ? 3.0 : 2.0)) * this.cd.baseFps, false);
                        }
                    }
                }
                var cd8: tool.Cooldown = this.cd;
                var cd9: tool.Cooldown = this.cd;
                var get8: tool.Cooldown.ToolCdInst = this.cd.fastCheck.get(528482304);
                var frames: Float = (get8 == null ? 0.0 : get8.frames);
                cd8._setF(31457280, frames / this.cd.baseFps * cd9.baseFps, false);
                this.say(this.randomSay[this.currentSay], null, null, null);
                this.currentSay++;
                if (this.currentSay >= this.randomSay.length) {
                    this.currentSay = 0;
                }
                this.numAtkBeforePause = (this.phase == 3 ? 2 : 3);
            }
        }
    }

    public function canBigStomp(): Bool {
        return this.mode == en.mob.boss.BCMode.Idle;
    }

    public function initPopSpikeBall(): Void {
        if (this.stepPhase1 <= 1) {
            return;
        }
        var bytes: hl.Bytes = new hl.Bytes(24);
        bytes.setF64(0 << 3, -Math.PI / 8.0);
        var n: Int = 0 + 1;
        bytes.setF64(n << 3, -Math.PI / 4.0);
        n++;
        bytes.setF64(n << 3, -Math.PI * 3.0 / 8.0);
        this.arSBAngle = cast hl.types.ArrayBase.allocF64(bytes, 3);
        if (this.ringPortal == null) {
            var centerFactorX: Null<Float> = 0.5;
            var centerFactorY: Null<Float> = 0.5;
            if (centerFactorY == null) {
                centerFactorY = 0.0;
            }
            if (centerFactorX == null) {
                centerFactorX = 0.0;
            }
            var hSprite: HSprite = new HSprite(Assets.fx, "portalEnterRing", 0);
            if (null != null) {
                null.addChild(hSprite);
            }
            var pivot: SpritePivot = hSprite.pivot;
            pivot.centerFactorX = cast(centerFactorX, Float);
            pivot.centerFactorY = cast(centerFactorY, Float);
            pivot.usingFactor = true;
            pivot.isUndefined = false;
            if (null != null) {
                hSprite.smooth = null;
            }
            this.ringPortal = hSprite;
            this._level.scroller.addChildAt(this.ringPortal, Const.DP_ROOM_BACK);
        }
        var ringPortal: HSprite = this.ringPortal;
        ringPortal.x = this.cx * 24;
        ringPortal.y = (this.cy - 4) * 24;
        this.ringPortal.set_visible(true);
        this._level.fx.collectorPortalStart(this.ringPortal.x, this.ringPortal.y, 8450041, 16301458);
        var tw2: Tweenie = this.tw;

        var _tween: Tween = Tweenie.inlineL357(tw2, function(): Dynamic { return this.ringPortal.scaleX; }, function(_setV: Dynamic) {
        var arg0RingPortal: HSprite = this.ringPortal;
        arg0RingPortal.scaleX = cast(_setV, Float);
    }, cast 0, 1.0, 200.0);
        var tw3: Tweenie = this.tw;

        _tween = Tweenie.inlineL357(tw3, function(): Dynamic { return this.ringPortal.scaleY; }, function(_setV: Dynamic) {
        var arg0RingPortal: HSprite = this.ringPortal;
        arg0RingPortal.scaleY = cast(_setV, Float);
    }, cast 0, 1.0, 200.0);
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(-1587544064, 0.2 * this.cd.baseFps, false);
    }

    public function popSpikeBall(): Void {
        if (this.ringPortal == null) {
            this.initPopSpikeBall();
            return;
        }
        var arraySplice: Null<Float> = this.rseed.arraySplice((cast this.arSBAngle : Array<Dynamic>));
        var rseed: Rand = this.rseed;
        var seed: Float = (rseed.seed * 16807.0) % 2147483647.0;
        rseed.seed = seed;
        var csb: en.mob.boss.collector.CollectorSpikeBall = new en.mob.boss.collector.CollectorSpikeBall(this, 0, 0, cast(arraySplice, Float) * (((Std.int(seed) & 1073741823) : Int) % 2 * 2 - 1));
        csb.init();
        csb.setPosPixel(this.ringPortal.x, this.ringPortal.y + 25.0);
        csb.spr.alpha = 0.0;
        var _tween: Tween = Tweenie.inlineL357(this.tw, function(): Dynamic {
            return csb.sprAlpha;
        }, function(_setV: Dynamic): Void {
            csb.set_sprAlpha(cast(_setV, Float));
        }, cast 0, 1.0, 200.0);
        this._level.fx.collectorPortalEnd(this.ringPortal.x, this.ringPortal.y, 8450041);
        this.ringPortal.set_visible(false);
        var numSB: Int = (pr.Level.inlineL41(this._level.entitiesByClass, 40219) : Array<en.mob.boss.collector.CollectorSpikeBall>).length;
        if (numSB != 3 && numSB != this.stepPhase1 - 1) {
            var cd3: tool.Cooldown = this.cd;
            cd3._setF(-1587544064, 0.5 * this.cd.baseFps, false);
        } else {
            var cd2: tool.Cooldown = this.cd;
            cd2._setF(-1585446912, 0.2 * this.cd.baseFps, false);
        }
    }

    public function endPopSpikeBall(): Void {
        var audio = Audio.ME;
        var loader = hxd.Res.get_loader();
        audio.playUIEvent(loader.loadCache("sfx/inter/portal_depop.wav", hxd.res.Sound));
        if (this.ringPortal != null && this._level != null && this._level.fx != null) {
            this._level.fx.collectorPortalClose(this.ringPortal.x, this.ringPortal.y, 14849133);
        }
    }

    public function initLaserBeamPhase(): Void {
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(-1568669696, 0.6 * this.cd.baseFps, false);
        this.mode = en.mob.boss.BCMode.LaserBeam;
        super.disableAllPhysics(true);
        this.curLaser = cast(super.getOldSkillInfos("laserBeam").props.count, Int);
        this.spr.get_anim().play("idleLaserLoad", null, null);
        this.laserBeamSkill.startCooldown(null);
        this.offsetCamY = -75;
        for (ts in (cast pr.Level.inlineL41(this._level.entitiesByClass, 38199) : Array<en.ltrap.TriggeredSpikes>)) {
            ts.goOut(false);
        }
    }

    public function endLaserBeamPhase(interrupt: Bool): Void {
        this.collisionMode = CollisionMode.Normal;
        this.hasGravity = true;
        this.baseWeight = 1.0;
        this.mode = en.mob.boss.BCMode.Idle;
        this.offsetCamY = -50;
        super.removeAllAffects(5);
        super.setAffectS(63, 3.0);
        this.spr.get_anim().stopWithStateAnims();
        var viewport: Viewport = this._level.viewport;
        viewport.tw.create_(function(): Dynamic {
            return viewport.zoom;
        }, function(obj: Dynamic): Void {
            viewport.set_zoom(cast(obj, Float));
        }, null, 1.0, null, cast 1000).update(viewport.updateSizes);
        if (interrupt) {
            var value: Null<Float> = cast 1;
            if (value == null) {
                value = cast -1;
            }
            if (cast(value, Float) >= 0.0) {
                this.cd._setF(528482304, cast(value, Float) * this.cd.baseFps, false);
            } else {
                if (this.phase == 4) {
                    this.cd._setF(528482304, this.cd.baseFps, false);
                } else {
                    if (this.numAtkBeforePause > 0) {
                        this.cd._setF(528482304, 1.5 * this.cd.baseFps, false);
                    } else {
                        if (this.phase == 1) {
                            this.cd._setF(528482304, (this.stepPhase1 == 1 ? 4.0 : (this.stepPhase1 == 2 ? 3.0 : 2.0)) * this.cd.baseFps, false);
                        } else {
                            if (this.phase == 2) {
                                this.cd._setF(528482304, (this.stepPhase2 == 1 ? 4.0 : (this.stepPhase2 == 2 ? 3.0 : 2.0)) * this.cd.baseFps, false);
                            } else {
                                if (this.phase == 3) {
                                    this.cd._setF(528482304, (this.stepPhase3 == 1 ? 4.0 : (this.stepPhase3 == 2 ? 3.0 : 2.0)) * this.cd.baseFps, false);
                                }
                            }
                        }
                        var cd8: tool.Cooldown;
                        cd8 = this.cd;
                        var cd9: tool.Cooldown;
                        cd9 = this.cd;
                        var get8: tool.Cooldown.ToolCdInst;
                        get8 = this.cd.fastCheck.get(528482304);
                        var frames: Float = (get8 == null ? 0.0 : get8.frames);
                        cd8._setF(31457280, frames / this.cd.baseFps * cd9.baseFps, false);
                        this.say(this.randomSay[this.currentSay], null, null, null);
                        this.currentSay++;
                        var currentSay2: Int;
                        currentSay2 = this.currentSay;
                        if (currentSay2 >= this.randomSay.length) {
                            this.currentSay = 0;
                        }
                        this.numAtkBeforePause = (this.phase == 3 ? 2 : 3);
                    }
                }
            }
        } else {
            if (this.phase == 4) {
                this.cd._setF(528482304, this.cd.baseFps, false);
            } else {
                if (this.numAtkBeforePause > 0) {
                    this.cd._setF(528482304, 1.5 * this.cd.baseFps, false);
                } else {
                    if (this.phase == 1) {
                        this.cd._setF(528482304, (this.stepPhase1 == 1 ? 4.0 : (this.stepPhase1 == 2 ? 3.0 : 2.0)) * this.cd.baseFps, false);
                    } else {
                        if (this.phase == 2) {
                            this.cd._setF(528482304, (this.stepPhase2 == 1 ? 4.0 : (this.stepPhase2 == 2 ? 3.0 : 2.0)) * this.cd.baseFps, false);
                        } else {
                            if (this.phase == 3) {
                                this.cd._setF(528482304, (this.stepPhase3 == 1 ? 4.0 : (this.stepPhase3 == 2 ? 3.0 : 2.0)) * this.cd.baseFps, false);
                            }
                        }
                    }
                    var cd15: tool.Cooldown;
                    cd15 = this.cd;
                    var cd16: tool.Cooldown;
                    cd16 = this.cd;
                    var get15: tool.Cooldown.ToolCdInst;
                    get15 = this.cd.fastCheck.get(528482304);
                    var frames2: Float = (get15 == null ? 0.0 : get15.frames);
                    cd15._setF(31457280, frames2 / this.cd.baseFps * cd16.baseFps, false);
                    this.say(this.randomSay[this.currentSay], null, null, null);
                    this.currentSay++;
                    var currentSay3: Int;
                    currentSay3 = this.currentSay;
                    if (currentSay3 >= this.randomSay.length) {
                        this.currentSay = 0;
                    }
                    this.numAtkBeforePause = (this.phase == 3 ? 2 : 3);
                }
            }
        }
        for (ts in (cast pr.Level.inlineL41(this._level.entitiesByClass, 38199) : Array<en.ltrap.TriggeredSpikes>)) {
            ts.goIn(interrupt);
        }
    }

    public function initFWPhase(): Void {
        this.curFW = 3 + Std.random(3);
        this.mode = en.mob.boss.BCMode.FireWalls;
        this.fireWallsSkill.prepare(null);
    }

    public function endFWPhase(): Void {
        this.mode = en.mob.boss.BCMode.Idle;
        super.removeAllAffects(43);
        super.lockAiS(0.3);
        this.cd._setF(-1570766848, 0.3 * this.cd.baseFps, false);
        if (this.phase == 4) {
            var cd3: tool.Cooldown = this.cd;
            cd3._setF(528482304, this.cd.baseFps, false);
        } else {
            if (this.numAtkBeforePause > 0) {
                this.cd._setF(528482304, 1.5 * this.cd.baseFps, false);
            } else {
                if (this.phase == 1) {
                    this.cd._setF(528482304, (this.stepPhase1 == 1 ? 4.0 : (this.stepPhase1 == 2 ? 3.0 : 2.0)) * this.cd.baseFps, false);
                } else {
                    if (this.phase == 2) {
                        this.cd._setF(528482304, (this.stepPhase2 == 1 ? 4.0 : (this.stepPhase2 == 2 ? 3.0 : 2.0)) * this.cd.baseFps, false);
                    } else {
                        if (this.phase == 3) {
                            this.cd._setF(528482304, (this.stepPhase3 == 1 ? 4.0 : (this.stepPhase3 == 2 ? 3.0 : 2.0)) * this.cd.baseFps, false);
                        }
                    }
                }
                var cd8: tool.Cooldown;
                cd8 = this.cd;
                var cd9: tool.Cooldown;
                cd9 = this.cd;
                var get8: tool.Cooldown.ToolCdInst;
                get8 = this.cd.fastCheck.get(528482304);
                var frames: Float = (get8 == null ? 0.0 : get8.frames);
                cd8._setF(31457280, frames / this.cd.baseFps * cd9.baseFps, false);
                this.say(this.randomSay[this.currentSay], null, null, null);
                this.currentSay++;
                var currentSay: Int;
                currentSay = this.currentSay;
                if (currentSay >= this.randomSay.length) {
                    this.currentSay = 0;
                }
                this.numAtkBeforePause = (this.phase == 3 ? 2 : 3);
            }
        }
    }

    public function initEnergyBallPhase(): Void {
        super.lookAt(this.nemesisTarget);
        this.mode = en.mob.boss.BCMode.EnergyBall;
        this.curEB = cast(super.getOldSkillInfos("energyBall").props.count, Int) + Std.random(3);
        this.energyBallSkill.prepare(null);
    }

    public function endEnergyBallPhase(): Void {
        this.mode = en.mob.boss.BCMode.Idle;
        this.spr.get_anim().stopWithStateAnims();
        if (this.phase == 4) {
            var cd2: tool.Cooldown = this.cd;
            cd2._setF(528482304, this.cd.baseFps, false);
        } else {
            if (this.numAtkBeforePause > 0) {
                this.cd._setF(528482304, 1.5 * this.cd.baseFps, false);
            } else {
                if (this.phase == 1) {
                    this.cd._setF(528482304, (this.stepPhase1 == 1 ? 4.0 : (this.stepPhase1 == 2 ? 3.0 : 2.0)) * this.cd.baseFps, false);
                } else {
                    if (this.phase == 2) {
                        this.cd._setF(528482304, (this.stepPhase2 == 1 ? 4.0 : (this.stepPhase2 == 2 ? 3.0 : 2.0)) * this.cd.baseFps, false);
                    } else {
                        if (this.phase == 3) {
                            this.cd._setF(528482304, (this.stepPhase3 == 1 ? 4.0 : (this.stepPhase3 == 2 ? 3.0 : 2.0)) * this.cd.baseFps, false);
                        }
                    }
                }
                var cd7: tool.Cooldown;
                cd7 = this.cd;
                var cd8: tool.Cooldown;
                cd8 = this.cd;
                var get7: tool.Cooldown.ToolCdInst;
                get7 = this.cd.fastCheck.get(528482304);
                var frames: Float = (get7 == null ? 0.0 : get7.frames);
                cd7._setF(31457280, frames / this.cd.baseFps * cd8.baseFps, false);
                this.say(this.randomSay[this.currentSay], null, null, null);
                this.currentSay++;
                var currentSay: Int;
                currentSay = this.currentSay;
                if (currentSay >= this.randomSay.length) {
                    this.currentSay = 0;
                }
                this.numAtkBeforePause = (this.phase == 3 ? 2 : 3);
            }
        }
    }

    public function prepareDrink(): Void {
        var value: Float;
        var value2: Float;
        this.cd._setF(29360128, 99999.0 * this.cd.baseFps, false);
        var play: AnimManager = this.spr.get_anim().play("idleDrink", null, null);
        play.play("drink", 1, true);
        play.loop(null);
        this.move.stop();
        super.cleanDOT();
        var temp: Bool = this.drinkPhase >= 4;
        var rtPaired409Obj = this._level.lAudio;
        var rtPaired409Loader = hxd.Res.get_loader();
        rtPaired409Obj.playEvent((cast rtPaired409Loader.loadCache("sfx/enm/enm_collector_potion_grab.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
        this.delayer.addS(null, function(): Void {
            this.powerHeal = new pow.Heal(this, this.maxLife - this.life, ((temp ? cast 5 : cast 2) : Null<Float>), null);
            this._level.lAudio.playEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/enm/enm_collector_potion_drink_loop.wav", hxd.res.Sound); }) : hxd.res.Sound), null, null, null).holdWhile(() -> this.cd.fastCheck.exists(29360128), true, 0.25, null);
            this.powerHeal.onFinish = () -> this.endDrinkPhase();
        }, 1.3333333333333333);
        if (this.drinkPhase < 4) {
            super.setAffectS(28, 99999.0);
        }
        super.setAffectResist(15, 1.0);
        super.setAffectResist(23, 1.0);
        super.setAffectResist(46, 1.0);
        super.setAffectResist(133, 1.0);
        super.setAffectResist(8, 1.0);
        var gameHero: en.Hero = this._level.game.hero;
        if (gameHero == null) {
            value = 99999.0;
        } else {
            if (gameHero == null) {
                value2 = 99999.0;
            } else {
                var value3: Float = this.cx + this.xr - (gameHero.cx + gameHero.xr);
                var roundtripScale:Float = 0.020833333333333332;
                var value4: Float = this.cy + this.yr - roundtripScale * this.hei - (gameHero.cy + gameHero.yr - roundtripScale * gameHero.hei);
                value2 = value3 * value3 + value4 * value4;
            }
            value = Math.sqrt(value2);
        }
        if (value <= 5.0) {
            Boot.ME.slowMo(1.0, 0.3, null, null);
            var rtPaired2128Obj = this._level.lAudio;
            var rtPaired2128Loader = hxd.Res.get_loader();
            rtPaired2128Obj.playEvent((cast rtPaired2128Loader.loadCache("sfx/enm/enm_collector_hit_slow.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
            this._level.game.hero.setAffectS(8, 1.0);
            var gameHero2: Entity = this._level.game.hero;
            this._level.game.hero.bump((gameHero2 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (gameHero2.cx + gameHero2.xr) * 24.0 ? -1 : 1)) * (0.6 + (Math.random() * 0.20000000000000007 : Float)), -(0.2 + Math.random() * 0.3), null);
        }
        this.drinkPhase++;
    }

    public function endDrinkPhase(onReload: Bool = false): Void {
        var cd2: tool.Cooldown = this.cd;
        cd2._unsetK(29360128);
        if (!onReload) {
            var powerHeal: pow.Heal = this.powerHeal;
            if (!powerHeal.destroyed) {
                powerHeal.destroyed = true;
                if (!powerHeal.owner.destroyed && powerHeal.owner._level != null) {
                    powerHeal.onEnd();
                }
            }
        }
        this.powerHeal = null;
        super.removeAllAffects(28);
        super.setAffectResist(15, 0.25);
        super.setAffectResist(23, 0.7);
        super.setAffectResist(46, 0.7);
        super.setAffectResist(133, 0.75);
        super.setAffectResist(8, 0.75);
        this.spr.get_anim().stopWithStateAnims();
        super.lockAiS((onReload ? 0.5 : 2.0));
    }

    public function loseDrink(): Void {
        this.hasDrink = false;
        Boot.ME.slowMo(2.0, 0.3, null, null);
        var collDrink: en.inter.ItemDrop = new en.inter.ItemDrop(this._level, this.cx, this.cy, tool.InventItem.fromItem("SpecialFlask", null), true, false);
        collDrink.init();
        var gameHero: en.Hero = this._level.game.hero;
        collDrink.dx = 0.75 * ((gameHero.cx + gameHero.xr) * 24.0 > (this.cx + this.xr) * 24.0 ? -1 : 1);
        collDrink.dy = -0.7;
        var audioTmp = this._level.lAudio;
        var loaderTmp = hxd.Res.get_loader();
        audioTmp.playEvent((cast loaderTmp.loadCache("sfx/enm/enm_collector_drop_potion.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
        this.endDrinkPhase();
        super.setAffectS(8, 4.0);
    }

    public function canSwitchPhase(): Bool {
        var length: Int = (pr.Level.inlineL41(this._level.entitiesByClass, 17578) : Array<Entity>).length;
        if (length > 0) {
            return false;
        }
        if (this.phase == 2 && this.isSafe) {
            return false;
        }
        if (this.phase == 4) {
            return false;
        }
        if (this.drinkPhase >= 4 && this.phase != 4) {
            return true;
        }
        var result: Bool;
        result = this.phaseTimer <= 0.0;
        return result;
    }

    public function canSwitchDrinkPhase(): Bool {
        if (!this.hasDrink) {
            return false;
        }
        if (this.phase == 2 && this.isSafe) {
            return false;
        }
        if (this.drinkPhase >= 4 && this.phase < 4) {
            return false;
        }
        if (this.drinkPhase == 1 && super.getLifeRatio() <= 0.4) {
            return true;
        }
        if (this.drinkPhase == 2 && super.getLifeRatio() <= 0.55) {
            return true;
        }
        if (this.drinkPhase == 3 && super.getLifeRatio() <= 0.7) {
            return true;
        }
        if (this.drinkPhase >= 4 && super.getLifeRatio() <= 0.9) {
            return true;
        }
        return false;
    }

    public override function getDamageReduction(ad: tool.atk.AttackData): Float {
        if (this._level.game.hero.affects[44].length > 0) {
            this.dmgSoftCapMin = this.dmgSoftCapMax = -1.0;
            return 4.0 + Math.random();
        }
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        if (this._infos.props.dmgSoftCap != null) {
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            this.dmgSoftCapMin = cast(this._infos.props.dmgSoftCap[0], Float);
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            this.dmgSoftCapMax = cast(this._infos.props.dmgSoftCap[1], Float);
        }
        if (this.drinkPhase == 1) {
            return 1.0;
        }
        if (this.drinkPhase == 2) {
            return 0.7272727272727273;
        }
        return (this.drinkPhase == 3 ? 0.5714285714285715 : 0.1);
    }

    public override function behaviourAi(): Void {
        if (this.nemesisTarget == null || this.nemesisTarget.life <= 0 || this.aiLocked() || super.hasSkillCharging() || this._level.game.hasCinematic() || super.isUnconscious() || this.cd.fastCheck.exists(29360128) || this.mode == en.mob.boss.BCMode.WaitForDeath) {
            return;
        }
        if (this.mode == en.mob.boss.BCMode.Idle && !this.cd.fastCheck.exists(31457280)) {
            var nemesisTarget: Entity = this.nemesisTarget;
            var value: Float;
            var value2: Float;
            if (nemesisTarget == null) {
                value = 99999.0;
            } else {
                if (nemesisTarget == null) {
                    value2 = 99999.0;
                } else {
                    var roundtripScale:Float = 0.020833333333333332;
                    var value3: Float = this.cx + this.xr - (nemesisTarget.cx + nemesisTarget.xr);
                    var value4: Float;
                    value4 = this.cy + this.yr - roundtripScale * this.hei - (nemesisTarget.cy + nemesisTarget.yr - roundtripScale * nemesisTarget.hei);
                    value2 = value3 * value3 + value4 * value4;
                }
                value = Math.sqrt(value2);
            }
            if (value > 3.0) {
                this.move.goto(this.nemesisTarget.cx, this.cy);
            } else {
                this.move.stop();
                super.lookAtDelayed(this.nemesisTarget);
            }
        } else {
            this.move.stop();
        }
        if (!this.cd.fastCheck.exists(23068672) && !this.cd.fastCheck.exists(27262976) && !this.cd.fastCheck.exists(25165824)) {
            var flag: Bool;
            if (this.mode == en.mob.boss.BCMode.Idle) {
                if (this._level != null && (this._level == null ? null : this._level.map) != null) {
                    var groundMap2: LevelMap = (this._level == null ? null : this._level.map);
                    var groundX: Int = this.cx;
                    var groundY: Int = this.cy + 1;
                    if (!(groundMap2.hasColl(groundX, groundY) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0)) {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            var slopeMap: LevelMap = (this._level == null ? null : this._level.map);
                            var slopeX: Int = this.cx;
                            var slopeY: Int = this.cy;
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
            } else {
                flag = false;
            }
            if (flag && this.canSwitchDrinkPhase()) {
                if (this.delayedVolte != null) {
                    super.onDelayedVolteCancel();
                    this.delayedVolte = null;
                }
                this.prepareDrink();
            } else {
                if (!this.cd.fastCheck.exists(528482304) && this.delayedVolte == null) {
                    if (this.mode == en.mob.boss.BCMode.Dash) {
                        if (this.curSmallDash > 0) {
                            this.smallDashSkill.resetCoolDown();
                            this.smallDashSkill.prepare(null);
                            var smallDashSkill: OldSkill;
                            smallDashSkill = this.smallDashSkill;
                            var value5: Float;
                            value5 = super.getOldSkillInfos("smallDash").charge - cast(super.getOldSkillInfos("smallDash").props.delay, Float);
                            if (smallDashSkill.chargeF > 0.0) {
                                var value3: Float = smallDashSkill.chargeF - smallDashSkill.secToFrames(value5);
                                smallDashSkill.chargeF = (value3 > 1.0 ? value3 : 1.0);
                            }
                        } else {
                            this.endDashPhase(false);
                        }
                    } else {
                        if (this.mode == en.mob.boss.BCMode.FireWalls) {
                            if (this.curFW > 0) {
                                this.fireWallsSkill.prepare(null);
                            } else {
                                this.endFWPhase();
                            }
                        } else {
                            if (this.mode == en.mob.boss.BCMode.LaserBeam) {
                                if (this.curLaser > 0) {
                                    this.laserBeamSkill.prepare(null);
                                } else {
                                    this.endLaserBeamPhase(false);
                                }
                            } else {
                                if (this.mode == en.mob.boss.BCMode.EnergyBall) {
                                    if (this.curEB <= 0) {
                                        this.endEnergyBallPhase();
                                    } else {
                                        this.energyBallSkill.prepare(null);
                                    }
                                } else {
                                    var flag2: Bool;
                                    if (this.mode == en.mob.boss.BCMode.Idle) {
                                        if (this._level != null && (this._level == null ? null : this._level.map) != null) {
                                            var groundMap: LevelMap = (this._level == null ? null : this._level.map);
                                            var groundX: Int = this.cx;
                                            var groundY: Int = this.cy + 1;
                                            if (!(groundMap.hasColl(groundX, groundY) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0)) {
                                                if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                                    var slopeMap: LevelMap = (this._level == null ? null : this._level.map);
                                                    var slopeX: Int = this.cx;
                                                    var slopeY: Int = this.cy;
                                                    flag2 = slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0;
                                                } else {
                                                    flag2 = false;
                                                }
                                            } else {
                                                flag2 = true;
                                            }
                                        } else {
                                            flag2 = false;
                                        }
                                    } else {
                                        flag2 = false;
                                    }
                                    if (flag2) {
                                        var ar: Array<en.mob.boss.BCMode>;
                                        ar = ([] : Array<en.mob.boss.BCMode>);
                                        if (this.canSwitchPhase()) {
                                            this.switchRoomSkill.prepare(null);
                                        } else {
                                            var phase: Int;
                                            phase = this.phase;
                                            switch (phase) {
                                                case 1:
                                                    if (this.canDash()) {
                                                        ar.push(en.mob.boss.BCMode.Dash);
                                                    }
                                                    if (this.canBigStomp()) {
                                                        ar.push(en.mob.boss.BCMode.Stomp);
                                                    }
                                                    if (this.canSpin()) {
                                                        ar.push(en.mob.boss.BCMode.Spin);
                                                    }
                                                case 2:
                                                    if (this.isSafe) {
                                                        if (this.mobsAreDead()) {
                                                            this.cameraTrackingDisabled = false;
                                                            super.lockAiS(1.0);
                                                            var cd2: tool.Cooldown;
                                                            cd2 = this.cd;
                                                            cd2._setF(-1562378240, this.cd.baseFps, false);
                                                        } else {
                                                            if (this.throwBombSkill.isReady()) {
                                                                ar.push(en.mob.boss.BCMode.ThrowBomb);
                                                            }
                                                        }
                                                    }
                                                case 3:
                                                    if (this.fireWallsSkill.isReady()) {
                                                        ar.push(en.mob.boss.BCMode.FireWalls);
                                                    }
                                                    if (this.laserBeamSkill.isReady() && !super.moveBlocked()) {
                                                        ar.push(en.mob.boss.BCMode.LaserBeam);
                                                    }
                                                    if (!this.cd.fastCheck.exists(-1564475392) && this.energyBallSkill.isReady()) {
                                                        ar.push(en.mob.boss.BCMode.EnergyBall);
                                                    }
                                                case 4:
                                                    if (this.canDash()) {
                                                        ar.push(en.mob.boss.BCMode.Dash);
                                                    }
                                                    if (this.canBigStomp()) {
                                                        ar.push(en.mob.boss.BCMode.Stomp);
                                                    }
                                                    if (this.canSpin()) {
                                                        ar.push(en.mob.boss.BCMode.Spin);
                                                    }
                                                    if (this.fireWallsSkill.isReady()) {
                                                        ar.push(en.mob.boss.BCMode.FireWalls);
                                                    }
                                                    if (this.laserBeamSkill.isReady() && !super.moveBlocked()) {
                                                        ar.push(en.mob.boss.BCMode.LaserBeam);
                                                    }
                                                    if (!this.cd.fastCheck.exists(-1564475392) && this.energyBallSkill.isReady()) {
                                                        ar.push(en.mob.boss.BCMode.EnergyBall);
                                                    }
                                            }
                                            if (ar.length > 0 || this.hasBeenInterrupted && this.lastMode != null) {
                                                if (ar.length > 1) {
                                                    ar.remove(this.lastMode);
                                                }
                                                if (!this.hasBeenInterrupted || this.lastMode == null) {
                                                    this.lastMode = ar[Std.random(ar.length)];
                                                }
                                                this.hasBeenInterrupted = false;
                                                var lastMode: en.mob.boss.BCMode;
                                                lastMode = this.lastMode;
                                                if (lastMode != null) {
                                                    switch (lastMode) {
                                                        case Stomp:
                                                            this.bigStompSkill.prepare(null);
                                                        case Spin:
                                                            this.spinSkill.prepare(null);
                                                        case Dash:
                                                            this.initDashPhase();
                                                        case FireWalls:
                                                            this.initFWPhase();
                                                        case ThrowBomb:
                                                            this.throwBombSkill.prepare(null);
                                                        case LaserBeam:
                                                            this.initLaserBeamPhase();
                                                        case EnergyBall:
                                                            this.initEnergyBallPhase();
                                                        default:
                                                    }
                                                }
                                                if (!this.isSafe) {
                                                    this.numAtkBeforePause--;
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }

    public function spawnMob(): Void {
        this.cameraTrackingDisabled = true;
        var mobs: Array<String> = this.rseed.arrayPick((cast (this.stepPhase2 == 1 ? this.arMobLevel1 : this.stepPhase2 == 2 ? this.arMobLevel2 : this.arMobLevel3) : Array<Dynamic>));
        Lib.shuffleArray((cast mobs : Array<Dynamic>), this.rseed.random);
        if (mobs[0] != null) {
            var user: Room;
            if (this._level == null) {
                user = null;
            } else {
                var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                user = levelMap.getRoomAt(this.cx, this.cy);
            }
            var lSpot = user.getMarker("CustomSpot", "spawnMobLeft");
            for (cad in (cast pr.Level.inlineL41(this._level.entitiesByClass, 33199) : Array<en.deco.CollectorAddDoor>)) {
                var cadCx: Int;
                cadCx = cad.cx;
                var roomAt: Room;
                if (this._level == null) {
                    roomAt = null;
                } else {
                    var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
                    roomAt = levelMap2.getRoomAt(this.cx, this.cy);
                }
                if (cadCx == roomAt.x + lSpot.cx) {
                    var cadCy: Int;
                    cadCy = cad.cy;
                    var roomAt2: Room;
                    if (this._level == null) {
                        roomAt2 = null;
                    } else {
                        var levelMap3: LevelMap = (this._level == null ? null : this._level.map);
                        roomAt2 = levelMap3.getRoomAt(this.cx, this.cy);
                    }
                    if (cadCy == roomAt2.y + lSpot.cy) {
                        cad.open(function(): Void {
                            var mob: String = mobs[0];
                            var level2: pr.Level = this._level;
                            var cx2: Int = cad.cx;
                            var cy2: Int = cad.cy;
                            var levelMap4: LevelMap = (this._level == null ? null : this._level.map);
                            var id2: String = levelMap4.id;
                            var user: User = (this._level == null ? null : this._level.game.user);
                            var m: en.Mob = en.Mob.create(mob, level2, cx2, cy2, Cdb.getMobTier(id2, user.br_numActivated()));
                            m.spr.alpha = m.set_sprAlpha(0.0);
                            m.lockAiS(1.0);
                            var tw2: Tweenie = this.tw;
                            var _tween: Tween = Tweenie.inlineL357(tw2, function(): Dynamic { return m.sprAlpha; }, function(_setV: Dynamic): Void { m.set_sprAlpha(cast(_setV, Float)); }, cast 0, 1.0, 250.0);
                            this.unlockAi();
                        });
                        break;
                    }
                }
            }
        }
        if (mobs[1] != null) {
            var roomAt3: Room;
            if (this._level == null) {
                roomAt3 = null;
            } else {
                var levelMap5: LevelMap = (this._level == null ? null : this._level.map);
                roomAt3 = levelMap5.getRoomAt(this.cx, this.cy);
            }
            var lSpot = roomAt3.getMarker("CustomSpot", "spawnMobMiddle");
            for (item in (cast pr.Level.inlineL41(this._level.entitiesByClass, 33199) : Array<en.deco.CollectorAddDoor>)) {
                var cx3: Int;
                cx3 = item.cx;
                var roomAt4: Room;
                if (this._level == null) {
                    roomAt4 = null;
                } else {
                    var levelMap6: LevelMap = (this._level == null ? null : this._level.map);
                    roomAt4 = levelMap6.getRoomAt(this.cx, this.cy);
                }
                if (cx3 == roomAt4.x + lSpot.cx) {
                    var cy3: Int;
                    cy3 = item.cy;
                    var roomAt5: Room;
                    if (this._level == null) {
                        roomAt5 = null;
                    } else {
                        var levelMap7: LevelMap = (this._level == null ? null : this._level.map);
                        roomAt5 = levelMap7.getRoomAt(this.cx, this.cy);
                    }
                    if (cy3 == roomAt5.y + lSpot.cy) {
                        item.open(function(): Void {
                            var mob: String = mobs[1];
                            var level2: pr.Level = this._level;
                            var cx2: Int = item.cx;
                            var cy2: Int = item.cy;
                            var levelMap4: LevelMap = (this._level == null ? null : this._level.map);
                            var id2: String = levelMap4.id;
                            var user: User = (this._level == null ? null : this._level.game.user);
                            var m: en.Mob = en.Mob.create(mob, level2, cx2, cy2, Cdb.getMobTier(id2, user.br_numActivated()));
                            m.spr.alpha = m.set_sprAlpha(0.0);
                            m.lockAiS(1.0);
                            var tw2: Tweenie = this.tw;
                            var _tween: Tween = Tweenie.inlineL357(tw2, function(): Dynamic { return m.sprAlpha; }, function(_setV: Dynamic): Void { m.set_sprAlpha(cast(_setV, Float)); }, cast 0, 1.0, 250.0);
                            this.unlockAi();
                        });
                        break;
                    }
                }
            }
        }
        if (mobs[2] != null) {
            var roomAt6: Room;
            if (this._level == null) {
                roomAt6 = null;
            } else {
                var levelMap8: LevelMap = (this._level == null ? null : this._level.map);
                roomAt6 = levelMap8.getRoomAt(this.cx, this.cy);
            }
            var lSpot = roomAt6.getMarker("CustomSpot", "spawnMobRight");
            for (item2 in (cast pr.Level.inlineL41(this._level.entitiesByClass, 33199) : Array<en.deco.CollectorAddDoor>)) {
                var cx4: Int;
                cx4 = item2.cx;
                var roomAt7: Room;
                if (this._level == null) {
                    roomAt7 = null;
                } else {
                    var levelMap9: LevelMap = (this._level == null ? null : this._level.map);
                    roomAt7 = levelMap9.getRoomAt(this.cx, this.cy);
                }
                if (cx4 == roomAt7.x + lSpot.cx) {
                    var cy4: Int;
                    cy4 = item2.cy;
                    var roomAt8: Room;
                    if (this._level == null) {
                        roomAt8 = null;
                    } else {
                        var levelMap10: LevelMap = (this._level == null ? null : this._level.map);
                        roomAt8 = levelMap10.getRoomAt(this.cx, this.cy);
                    }
                    if (cy4 == roomAt8.y + lSpot.cy) {
                        item2.open(function(): Void {
                            var mob: String = mobs[2];
                            var level2: pr.Level = this._level;
                            var cx2: Int = item2.cx;
                            var cy2: Int = item2.cy;
                            var levelMap4: LevelMap = (this._level == null ? null : this._level.map);
                            var id2: String = levelMap4.id;
                            var user: User = (this._level == null ? null : this._level.game.user);
                            var m: en.Mob = en.Mob.create(mob, level2, cx2, cy2, Cdb.getMobTier(id2, user.br_numActivated()));
                            m.spr.alpha = m.set_sprAlpha(0.0);
                            m.lockAiS(1.0);
                            var tw2: Tweenie = this.tw;
                            var _tween: Tween = Tweenie.inlineL357(tw2, function(): Dynamic { return m.sprAlpha; }, function(_setV: Dynamic): Void { m.set_sprAlpha(cast(_setV, Float)); }, cast 0, 1.0, 250.0);
                            this.unlockAi();
                        });
                        break;
                    }
                }
            }
        }
    }

    public function spawnBomb(): Void {
        var x: Null<Int> = this.rseed.arrayPick((cast this.cxsBomb : Array<Dynamic>));
        new en.mob.boss.collector.CollectorBomb(this, (this._level == null ? null : (this._level == null ? null : this._level.map).getRoomAt(this.cx, this.cy)).x + cast(x, Int), (this._level == null ? null : this._level.map).getCeilY(cast(x, Int), this.cyBomb)).init();
    }

    public function mobsAreDead(): Bool {
        for (m in (cast pr.Level.inlineL41(this._level.entitiesByClass, 32068) : Array<en.Mob>)) {
            if (m != this && m._team == this._team) {
                return false;
            }
        }
        return true;
    }

    public function backToFight(): Void {
        var ss: Marker = (this._level == null ? null : (this._level == null ? null : this._level.map).getRoomAt(this.cx, this.cy)).getMarker("CustomSpot", "spawnMobMiddle");
        var fx2: Fx = this._level.fx;
        fx2.entityTeleport((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, ((this._level == null ? null : (this._level == null ? null : this._level.map).getRoomAt(this.cx, this.cy)).x + ss.cx + 0.5) * 24.0, ((this._level == null ? null : (this._level == null ? null : this._level.map).getRoomAt(this.cx, this.cy)).y + ss.cy + 0.5) * 24.0, 16737792);
        super.setPosCase((this._level == null ? null : (this._level == null ? null : this._level.map).getRoomAt(this.cx, this.cy)).x + ss.cx, (this._level == null ? null : (this._level == null ? null : this._level.map).getRoomAt(this.cx, this.cy)).y + ss.cy, null, null);
        super.lockAiS(1.0);
        this.isSafe = false;
        var viewport: Viewport = this._level.viewport;
        var tween: Tween = viewport.tw.create_(function(): Dynamic {
            return viewport.zoom;
        }, function(obj: Dynamic): Void {
            viewport.set_zoom(cast(obj, Float));
        }, null, 1.0, null, 500.0);
        tween.update(viewport.updateSizes);
        this.cameraTrackingDisabled = false;
        this.numAtkBeforePause = 0;
        if (this.phase == 4) {
            var cd2: tool.Cooldown = this.cd;
            cd2._setF(528482304, this.cd.baseFps, false);
        } else if (this.numAtkBeforePause > 0) {
            this.cd._setF(528482304, 1.5 * this.cd.baseFps, false);
        } else {
            if (this.phase == 1) {
                this.cd._setF(528482304, (this.stepPhase1 == 1 ? 4.0 : (this.stepPhase1 == 2 ? 3.0 : 2.0)) * this.cd.baseFps, false);
            } else if (this.phase == 2) {
                this.cd._setF(528482304, (this.stepPhase2 == 1 ? 4.0 : (this.stepPhase2 == 2 ? 3.0 : 2.0)) * this.cd.baseFps, false);
            } else if (this.phase == 3) {
                this.cd._setF(528482304, (this.stepPhase3 == 1 ? 4.0 : (this.stepPhase3 == 2 ? 3.0 : 2.0)) * this.cd.baseFps, false);
            }
            var cd7: tool.Cooldown = this.cd;
            var cd8: tool.Cooldown = this.cd;
            var get7: tool.Cooldown.ToolCdInst = this.cd.fastCheck.get(528482304);
            cd7._setF(31457280, (get7 == null ? 0.0 : get7.frames) / this.cd.baseFps * cd8.baseFps, false);
            this.say(this.randomSay[this.currentSay], null, null, null);
            this.currentSay++;
            if (this.currentSay >= this.randomSay.length) {
                this.currentSay = 0;
            }
            this.numAtkBeforePause = (this.phase == 3 ? 2 : 3);
        }
        super.removeAllAffects(5);
        var phaseTimer: Float = this.phaseTimer;
        this.phaseTimer = (phaseTimer < 60.0 ? 60.0 : (phaseTimer > 150.0 ? 150.0 : phaseTimer));
    }

    public override function checkForExecute(a: tool.atk.AttackData): Void {
        if (this.phase == 4 && a.source != null && Std.is(a.source, en.Hero)) {
            if ((cast a.source : en.Hero).affects[44].length > 0) {
                super.checkForExecute(a);
            }
        }
    }

    public override function tryToPreventDeath(a: tool.atk.AttackData, prevLife: Float): Bool {
        super.tryToPreventDeath(a, prevLife);
        var flag: Bool;
        if (this.phase == 4 && a.source != null && Std.is(a.source, en.Hero)) {
            if ((cast a.source : en.Hero).affects[44].length > 0) {
                var aSource: Entity;
                aSource = a.source;
                flag = aSource.life > 0 && !aSource.destroyed;
            } else {
                flag = false;
            }
        } else {
            flag = false;
        }
        if (flag) {
            this.onLastHit();
        } else {
            if (this.mode != en.mob.boss.BCMode.WaitForDeath) {
                this.life = Std.int(prevLife);
            }
        }
        return true;
    }

    public function onLastHit(): EndCollectorPreSmash {
        var value: Float;
        var value2: Float;
        this.life = 1;
        Audio.ME.stopMusic(cast 1);
        var rtPaired167Obj = this._level.lAudio;
        var rtPaired167Loader = hxd.Res.get_loader();
        rtPaired167Obj.playEvent((cast rtPaired167Loader.loadCache("sfx/enm/enm_collector_die.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
        this._level.game.hud.hideBossBar();
        this.cd._setF(31457280, 99999.0 * this.cd.baseFps, false);
        super.lockAiS(99999.0);
        super.interruptSkills();
        if (this.cd.fastCheck.exists(25165824)) {
            this.stopSpin();
        } else {
            if (this.cd.fastCheck.exists(27262976)) {
                this.endDashPhase(true);
            }
        }
        super.cancelVelocities();
        super.cleanDOT();
        super.removeAllAffects(94);
        super.setAffectS(5, 99999.0);
        Boot.ME.slowMo(2.0, 0.3, true, false);
        this.mode = en.mob.boss.BCMode.WaitForDeath;
        var gameHero6: en.Hero = this._level.game.hero;
        if (gameHero6 == null) {
            value = 99999.0;
        } else {
            if (gameHero6 == null) {
                value2 = 99999.0;
            } else {
                var value3: Float = this.cx + this.xr - (gameHero6.cx + gameHero6.xr);
                var value4: Float = this.cy + this.yr - 0.020833333333333332 * this.hei - (gameHero6.cy + gameHero6.yr - 0.020833333333333332 * gameHero6.hei);
                value2 = value3 * value3 + value4 * value4;
            }
            value = Math.sqrt(value2);
        }
        if (value <= 5.0) {
            var gameHero7: Entity = this._level.game.hero;
            this._level.game.hero.bump((gameHero7 == null ? this.dir : ((gameHero7.cx + gameHero7.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1)) * (1.0 + (Math.random() * 0.19999999999999996 : Float)), -(0.2 + Math.random() * 0.3), null);
        }
        super.notifyHeroOfDeath();
        if (this._level.game.isTraining()) {
            this.onDie();
            return null;
        }
        return new EndCollectorPreSmash(this, function() {
        var value5: Float;
        var left: Int;
        var flag: Bool;
        var flag2: Bool;
        var value6: Float;
        var left2: Int;
        var flag3: Bool;
        var flag4: Bool;
        var flag5: Bool;
        var flag6: Bool;
        this.cameraTrackingDisabled = true;
        if (this.dir == 1) {
            var arg0Dir: Int = this.dir;
            if (this.get_pf() == null) {
                value5 = 0.0;
            } else {
                var value7: Float = this.cx + this.xr;
                if (arg0Dir == -1) {
                    left = this.get_pf().left;
                } else {
                    var pf: Platform = this.get_pf();
                    left = pf.left + pf.wid - 1 + 1;
                }
                var value8: Float = value7 - left;
                value5 = (value8 < 0.0 ? -value8 : value8);
            }
            flag = value5 < 8.0;
        } else {
            flag = false;
        }
        if (flag) {
            var gameHero: en.Hero = this._level.game.hero;
            flag2 = (this == null ? gameHero.dir : ((this.cx + this.xr) * 24.0 < (gameHero.cx + gameHero.xr) * 24.0 ? -1 : 1)) == -1;
        } else {
            flag2 = false;
        }
        if (flag2) {
            this._level.game.hero.setPosCase(this.cx - 4, this.cy, null, null);
        } else {
            if (this.dir == -1) {
                var arg0Dir2: Int = this.dir;
                if (this.get_pf() == null) {
                    value6 = 0.0;
                } else {
                    var value9: Float = this.cx + this.xr;
                    if (arg0Dir2 == -1) {
                        left2 = this.get_pf().left;
                    } else {
                        var pf2: Platform = this.get_pf();
                        left2 = pf2.left + pf2.wid - 1 + 1;
                    }
                    var value10: Float = value9 - left2;
                    value6 = (value10 < 0.0 ? -value10 : value10);
                }
                flag3 = value6 < 8.0;
            } else {
                flag3 = false;
            }
            if (flag3) {
                var gameHero2: en.Hero = this._level.game.hero;
                flag4 = (this == null ? gameHero2.dir : ((this.cx + this.xr) * 24.0 < (gameHero2.cx + gameHero2.xr) * 24.0 ? -1 : 1)) == 1;
            } else {
                flag4 = false;
            }
            if (flag4) {
                this._level.game.hero.setPosCase(this.cx + 4, this.cy, null, null);
            }
        }
        this._level.game.hero.removeAllAffects(44);
        this._level.game.hero.resetHeadMode();
        this._level.game.hero.heroHead.cineHeadMode = null;
        this._level.viewport.track(this._level.game.hero, null);
        this._level.game.hero.lookAt(this);
        var noHit: Null<Bool> = this._level.game.hero.noDamageDuringBossBattle;
        this._level.game.endGameLoots = this.loots.copy();
        this.kill();
        if (cast(noHit, Bool)) {
            var gameHero3: en.Hero = this._level.game.hero;
            flag5 = (gameHero3._level == null ? null : gameHero3._level.game.user).itemMeta.hasUnlockedItem("KingDefault") || this._level.game.hero.hasSkin("king", null);
        } else {
            flag5 = false;
        }
        if (flag5) {
            var gameHero4: en.Hero = this._level.game.hero;
            flag6 = !(gameHero4._level == null ? null : gameHero4._level.game.user).itemMeta.hasUnlockedItem("KingWhite");
        } else {
            flag6 = false;
        }
        if (flag6) {
            var gameHero5: en.Hero = this._level.game.hero;
            (gameHero5._level == null ? null : gameHero5._level.game.user).itemMeta.unlockItem("KingWhite");
            var get2: Rows.ItemRow2 = Data.item.byId.get("KingWhite");
            var fn: (Void -> GameCinematic) = function(): GameCinematic {
        if (this._level.game.hero.hasSkin("king", null)) {
            return new EndCollectorPostSmashKS();
        }
        return new EndCollectorPostSmash();
        };
            new RewardPopup(get2, fn);
            Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/jingle_unlock_collector1.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
        } else {
            if (this._level.game.hero.hasSkin("king", null)) {
                new EndCollectorPostSmashKS();
            } else {
                new EndCollectorPostSmash();
            }
        }
    });
    }

    public override function onDie(): Void {
        super.onDie();
        Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/gpfeedback/jingle_boss_win.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
        if (!this._level.game.isTraining()) {
            Boot.ME.slowMo(1.5, 0.35, true, false);
            this._level.fx.heavyMobDeath(this, 6843289);
            en.BodyPart.fromEntity(this, [6843289], 2.0, null, null, null, null, null, null);
            en.BodyPart.fromEntity(this, [6843289], 2.0, null, null, null, null, null, null);
            super.giveAchievements();
            var user: User = (this._level == null ? null : this._level.game.user);
            user.story.counters.set("collectorKilled", 1);
            this._level.game.hero.noDamageDuringBossBattle = null;
            (new en.CollectorCorpse(this._level, this.cx, this.cy, this.dir)).init();
        }
    }

    public override function dropLoot(): Void {
    }

    public override function dispose(): Void {
        super.dispose();
        for (csb in (cast pr.Level.inlineL41(this._level.entitiesByClass, 40219) : Array<en.mob.boss.collector.CollectorSpikeBall>)) {
            csb.destroy();
        }
        for (cfw in (cast pr.Level.inlineL41(this._level.entitiesByClass, 15413) : Array<en.FireWall>)) {
            cfw.destroy();
        }
        for (e in this.orgues) {
            var eE: HSprite;
            eE = e.e;
            if (eE != null && eE.parent != null) {
                eE.parent.removeChild(eE);
            }
        }
        this.orgues = null;
    }

    public override function onStep(): Void {
        super.onStep();
        if (this.cd.fastCheck.exists(27262976)) {
            this.checkDashHit();
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        this.phaseTimer -= 1.0;
        if (this.phaseTimer <= 0.0) {
            this.phaseTimer = 0.0;
        }
        if ((0.0 < this.switchRoomSkill.chargeF || this.cd.fastCheck.exists(526385152)) && !this.cd.fastCheck.exists(-1568669696)) {
            var levelMap: LevelMap = (this._level == null ? null : this._level.map);
            this.dy = ((levelMap.getGroundY(this.cx, this.cy) + 1 - 5) * 24 + this.hei * 0.5 - (this.cy + this.yr) * 24.0) / 50.0;
        }
        if (!super.isReady()) {
            return;
        }
        if (this.mode == en.mob.boss.BCMode.LaserBeam && this.nemesisTarget != null && !super.moveBlocked()) {
            if (!this.cd.fastCheck.exists(23068672) && !this.cd.fastCheck.exists(-1568669696)) {
                super.lookAt(this.nemesisTarget);
                var nemesisTarget: Entity;
                nemesisTarget = this.nemesisTarget;
                var value: Float = (nemesisTarget.spr != null ? nemesisTarget.spr.x : (nemesisTarget.cx + nemesisTarget.xr) * 24.0);
                var value2: Float = (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0);
                var value3: Float;
                value3 = (value - value2) / 300.0;
                var nemesisTargetDx: Float;
                nemesisTargetDx = this.nemesisTarget.dx;
                this.dx = value3 + nemesisTargetDx;
                var hasColl: Bool;
                if (this.dx > 0.0) {
                    var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
                    var n: Int;
                    n = this.cx + 1;
                    var cy2: Int;
                    cy2 = this.cy;
                    hasColl = levelMap2.hasColl(n, cy2);
                } else {
                    hasColl = false;
                }
                var hasColl2: Bool;
                if (!hasColl) {
                    if (this.dx < 0.0) {
                        var levelMap3: LevelMap = (this._level == null ? null : this._level.map);
                        var n2: Int;
                        n2 = this.cx - 1;
                        var cy3: Int;
                        cy3 = this.cy;
                        hasColl2 = levelMap3.hasColl(n2, cy3);
                    } else {
                        hasColl2 = false;
                    }
                } else {
                    hasColl2 = true;
                }
                if (hasColl2) {
                    this.dx = 0.0;
                }
                var levelMap4: LevelMap = (this._level == null ? null : this._level.map);
                var n3: Int;
                n3 = levelMap4.getGroundY(this.cx, this.cy) + 1;
                var value4: Float;
                value4 = cast(super.getOldSkillInfos("laserBeam").props.height, Float) + 1.0;
                this.dy = ((n3 - value4) * 24.0 + this.hei * 0.5 - (this.cy + this.yr) * 24.0) / 50.0;
            } else {
                super.cancelVelocities();
            }
        }
        if (this.cd.fastCheck.exists(25165824) && !this.cd.fastCheck.exists(-1560281088)) {
            if (!super.isUnconscious()) {
                if (this.affects[23].length <= 0) {
                    var inf: Rows.MobSkillRow;
                    inf = super.getOldSkillInfos("spin");
                    var cd2: tool.Cooldown;
                    cd2 = this.cd;
                    cd2._setF(-1560281088, cast(inf.props.tick, Float) * this.cd.baseFps, false);
                    var dir2: Int;
                    dir2 = this.dir;
                    var value5: Float;
                    if (super.get_pf() == null) {
                        value5 = 0.0;
                    } else {
                        var value6: Float;
                        value6 = this.cx + this.xr;
                        var left: Int;
                        if (dir2 == -1) {
                            left = super.get_pf().left;
                        } else {
                            var pf: Platform;
                            pf = super.get_pf();
                            left = pf.left + pf.wid - 1 + 1;
                        }
                        var value7: Float;
                        value7 = value6 - left;
                        value5 = (value7 < 0.0 ? -value7 : value7);
                    }
                    if (value5 <= 1.0) {
                        var bdx: Float;
                        bdx = this.bdx;
                        this.bdx = -bdx;
                        var bdy: Float;
                        bdy = this.bdy;
                        this.bdy = -bdy;
                        var dir: Int;
                        var directionOwner = this;
                        dir = (directionOwner.dir * -1 >= 0 ? 1 : -1);
                        if (directionOwner.onDirChange != null && directionOwner.dir != dir) {
                            directionOwner.onDirChange(dir);
                        }
                        @:bypassAccessor directionOwner.dir = dir;
                        var audioTmp = this._level.lAudio;
                        var loaderTmp = hxd.Res.get_loader();
                        audioTmp.playEvent((cast loaderTmp.loadCache("sfx/enm/stomp_char1.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
                        this._level.viewport.shakeS(1.0, 0.0, 0.5);
                        var flag: Bool;
                        if (this._level.game.hero != null) {
                            var gameHero: en.Hero;
                            gameHero = this._level.game.hero;
                            flag = gameHero.life > 0 && !gameHero.destroyed;
                        } else {
                            flag = false;
                        }
                        var flag2: Bool;
                        if (flag) {
                            var gameHero2: en.Hero;
                            gameHero2 = this._level.game.hero;
                            flag2 = gameHero2.collisionMode == CollisionMode.Ladder || gameHero2.collisionMode == CollisionMode.WallGrab;
                        } else {
                            flag2 = false;
                        }
                        if (flag2) {
                            this._level.game.hero.stopClimbing();
                            this._level.game.hero.setAffectS(8, 1.0);
                        }
                        this.spinSpeed = 0.0;
                    }
                    this.spinSpeed += 0.25;
                    super.bump(this.dir * cast(inf.props.bump, Float) * super.getMoveSpeedMul() * this.spinSpeed, 0.0, null);
                    if (ui.Console.ME.flags.exists("area")) {
                        this._level.fx.debugArea(this.spinArea, null);
                    }
                    var atk: tool.atk.AttackData;
                    atk = tool.atk.AttackUtils.createFromCollector(this, inf.power, null);
                    var e: tool.Team.TeamIterator;
                    if (this._team == null) {
                        e = null;
                    } else {
                        var team: tool.Team;
                        team = this._team;
                        e = team.opponentsIterator.reset(team);
                    }
                    while (e.hasNext()) {
                        var e1: Entity;
                        e1 = e.next();
                        var spinArea: tool.Area;
                        spinArea = this.spinArea;
                        var flag3: Bool;
                        if (e1.life > 0 && !e1.destroyed) {
                            if (e1.useRectHitbox) {
                                if (spinArea.isCircle) {
                                    var value8: Float;
                                    if (spinArea.relativeTo == null) {
                                        value8 = spinArea.x;
                                    } else {
                                        var relativeTo3: Entity;
                                        relativeTo3 = spinArea.relativeTo;
                                        var cx2: Int;
                                        cx2 = relativeTo3.cx;
                                        var cx3: Float;
                                        cx3 = relativeTo3.cx;
                                        var xr2: Float;
                                        xr2 = relativeTo3.xr;
                                        var value9: Float;
                                        value9 = (cx3 + relativeTo3.xr) * 24.0;
                                        var relativeTo2: Entity;
                                        relativeTo2 = spinArea.relativeTo;
                                        value8 = value9 + spinArea.x * spinArea.relativeTo.dir;
                                    }
                                    var e1Cx: Int;
                                    e1Cx = e1.cx;
                                    var e1Cx2: Float;
                                    e1Cx2 = e1.cx;
                                    var e1Xr: Float;
                                    e1Xr = e1.xr;
                                    var value10: Float;
                                    value10 = (e1Cx2 + e1.xr) * 24.0;
                                    var e1Radius: Float;
                                    e1Radius = e1.radius;
                                    var value11: Float;
                                    value11 = value10 - e1.radius;
                                    var widPx2: Float;
                                    widPx2 = spinArea.widPx;
                                    var flag4: Bool;
                                    if (value8 >= value11 - spinArea.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                        var value12: Float;
                                        if (spinArea.relativeTo == null) {
                                            value12 = spinArea.x;
                                        } else {
                                            var relativeTo4: Entity;
                                            relativeTo4 = spinArea.relativeTo;
                                            var cx4: Int;
                                            cx4 = relativeTo4.cx;
                                            var cx5: Float;
                                            cx5 = relativeTo4.cx;
                                            var xr3: Float;
                                            xr3 = relativeTo4.xr;
                                            var value13: Float;
                                            value13 = (cx5 + relativeTo4.xr) * 24.0;
                                            var relativeTo5: Entity;
                                            relativeTo5 = spinArea.relativeTo;
                                            value12 = value13 + spinArea.x * spinArea.relativeTo.dir;
                                        }
                                        var e1Cx3: Int;
                                        e1Cx3 = e1.cx;
                                        var e1Cx4: Float;
                                        e1Cx4 = e1.cx;
                                        var e1Xr2: Float;
                                        e1Xr2 = e1.xr;
                                        var value14: Float;
                                        value14 = (e1Cx4 + e1.xr) * 24.0;
                                        var e1Radius2: Float;
                                        e1Radius2 = e1.radius;
                                        var value15: Float;
                                        value15 = value14 + e1.radius;
                                        var widPx3: Float;
                                        widPx3 = spinArea.widPx;
                                        flag4 = value12 < value15 + spinArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                    } else {
                                        flag4 = false;
                                    }
                                    var flag5: Bool;
                                    if (flag4) {
                                        var value16: Float;
                                        if (spinArea.relativeTo == null) {
                                            value16 = spinArea.y;
                                        } else {
                                            var relativeTo6: Entity;
                                            relativeTo6 = spinArea.relativeTo;
                                            if (spinArea.relativeTo.affects[0].length > 0) {
                                                var relativeTo7: Entity;
                                                relativeTo7 = spinArea.relativeTo;
                                                var cy4: Int;
                                                cy4 = relativeTo7.cy;
                                                var cy5: Float;
                                                cy5 = relativeTo7.cy;
                                                var yr2: Float;
                                                yr2 = relativeTo7.yr;
                                                var value17: Float;
                                                value17 = (cy5 + relativeTo7.yr) * 24.0;
                                                var relativeTo8: Entity;
                                                relativeTo8 = spinArea.relativeTo;
                                                value16 = value17 - spinArea.relativeTo.hei * 0.5 + spinArea.y;
                                            } else {
                                                var relativeTo9: Entity;
                                                relativeTo9 = spinArea.relativeTo;
                                                var cy6: Int;
                                                cy6 = relativeTo9.cy;
                                                var cy7: Float;
                                                cy7 = relativeTo9.cy;
                                                var yr3: Float;
                                                yr3 = relativeTo9.yr;
                                                var value18: Float;
                                                value18 = (cy7 + relativeTo9.yr) * 24.0;
                                                var hei2: Float;
                                                hei2 = relativeTo9.hei;
                                                value16 = value18 - relativeTo9.hei * 0.5 + spinArea.y;
                                            }
                                        }
                                        var e1Cy: Int;
                                        e1Cy = e1.cy;
                                        var e1Cy2: Float;
                                        e1Cy2 = e1.cy;
                                        var e1Yr: Float;
                                        e1Yr = e1.yr;
                                        var value19: Float;
                                        value19 = (e1Cy2 + e1.yr) * 24.0;
                                        var e1Hei: Float;
                                        e1Hei = e1.hei;
                                        var value20: Float;
                                        value20 = value19 - e1.hei * 0.5;
                                        var e1Hei2: Float;
                                        e1Hei2 = e1.hei;
                                        var value21: Float;
                                        value21 = value20 - e1.hei * 0.5;
                                        var widPx4: Float;
                                        widPx4 = spinArea.widPx;
                                        flag5 = value16 >= value21 - spinArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                    } else {
                                        flag5 = false;
                                    }
                                    if (flag5) {
                                        var value22: Float;
                                        if (spinArea.relativeTo == null) {
                                            value22 = spinArea.y;
                                        } else {
                                            var relativeTo10: Entity;
                                            relativeTo10 = spinArea.relativeTo;
                                            if (spinArea.relativeTo.affects[0].length > 0) {
                                                var relativeTo11: Entity;
                                                relativeTo11 = spinArea.relativeTo;
                                                var cy8: Int;
                                                cy8 = relativeTo11.cy;
                                                var cy9: Float;
                                                cy9 = relativeTo11.cy;
                                                var yr4: Float;
                                                yr4 = relativeTo11.yr;
                                                var value23: Float;
                                                value23 = (cy9 + relativeTo11.yr) * 24.0;
                                                var relativeTo12: Entity;
                                                relativeTo12 = spinArea.relativeTo;
                                                value22 = value23 - spinArea.relativeTo.hei * 0.5 + spinArea.y;
                                            } else {
                                                var relativeTo13: Entity;
                                                relativeTo13 = spinArea.relativeTo;
                                                var cy10: Int;
                                                cy10 = relativeTo13.cy;
                                                var cy11: Float;
                                                cy11 = relativeTo13.cy;
                                                var yr5: Float;
                                                yr5 = relativeTo13.yr;
                                                var value24: Float;
                                                value24 = (cy11 + relativeTo13.yr) * 24.0;
                                                var hei3: Float;
                                                hei3 = relativeTo13.hei;
                                                value22 = value24 - relativeTo13.hei * 0.5 + spinArea.y;
                                            }
                                        }
                                        var e1Cy3: Int;
                                        e1Cy3 = e1.cy;
                                        var e1Cy4: Float;
                                        e1Cy4 = e1.cy;
                                        var e1Yr2: Float;
                                        e1Yr2 = e1.yr;
                                        var value25: Float;
                                        value25 = (e1Cy4 + e1.yr) * 24.0;
                                        var e1Hei3: Float;
                                        e1Hei3 = e1.hei;
                                        var value26: Float;
                                        value26 = value25 - e1.hei * 0.5;
                                        var e1Hei4: Float;
                                        e1Hei4 = e1.hei;
                                        var value27: Float;
                                        value27 = value26 + e1.hei * 0.5;
                                        var widPx5: Float;
                                        widPx5 = spinArea.widPx;
                                        flag3 = value22 < value27 + spinArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                    } else {
                                        flag3 = false;
                                    }
                                } else {
                                    var value28: Float;
                                    if (spinArea.relativeTo == null) {
                                        value28 = spinArea.x;
                                    } else {
                                        var relativeTo14: Entity;
                                        relativeTo14 = spinArea.relativeTo;
                                        var cx6: Int;
                                        cx6 = relativeTo14.cx;
                                        var cx7: Float;
                                        cx7 = relativeTo14.cx;
                                        var xr4: Float;
                                        xr4 = relativeTo14.xr;
                                        var value29: Float;
                                        value29 = (cx7 + relativeTo14.xr) * 24.0;
                                        var relativeTo15: Entity;
                                        relativeTo15 = spinArea.relativeTo;
                                        value28 = value29 + spinArea.x * spinArea.relativeTo.dir;
                                    }
                                    var e1Cx5: Int;
                                    e1Cx5 = e1.cx;
                                    var e1Cx6: Float;
                                    e1Cx6 = e1.cx;
                                    var e1Xr3: Float;
                                    e1Xr3 = e1.xr;
                                    var value30: Float;
                                    value30 = (e1Cx6 + e1.xr) * 24.0;
                                    var e1Radius3: Float;
                                    e1Radius3 = e1.radius;
                                    var value31: Float;
                                    value31 = value30 - e1.radius;
                                    var widPx6: Float;
                                    widPx6 = spinArea.widPx;
                                    var flag6: Bool;
                                    if (value28 >= value31 - spinArea.widPx * 0.5) {
                                        var value32: Float;
                                        if (spinArea.relativeTo == null) {
                                            value32 = spinArea.x;
                                        } else {
                                            var relativeTo16: Entity;
                                            relativeTo16 = spinArea.relativeTo;
                                            var cx8: Int;
                                            cx8 = relativeTo16.cx;
                                            var cx9: Float;
                                            cx9 = relativeTo16.cx;
                                            var xr5: Float;
                                            xr5 = relativeTo16.xr;
                                            var value33: Float;
                                            value33 = (cx9 + relativeTo16.xr) * 24.0;
                                            var relativeTo17: Entity;
                                            relativeTo17 = spinArea.relativeTo;
                                            value32 = value33 + spinArea.x * spinArea.relativeTo.dir;
                                        }
                                        var e1Cx7: Int;
                                        e1Cx7 = e1.cx;
                                        var e1Cx8: Float;
                                        e1Cx8 = e1.cx;
                                        var e1Xr4: Float;
                                        e1Xr4 = e1.xr;
                                        var value34: Float;
                                        value34 = (e1Cx8 + e1.xr) * 24.0;
                                        var e1Radius4: Float;
                                        e1Radius4 = e1.radius;
                                        var value35: Float;
                                        value35 = value34 + e1.radius;
                                        var widPx7: Float;
                                        widPx7 = spinArea.widPx;
                                        flag6 = value32 < value35 + spinArea.widPx * 0.5;
                                    } else {
                                        flag6 = false;
                                    }
                                    var flag7: Bool;
                                    if (flag6) {
                                        var value36: Float;
                                        if (spinArea.relativeTo == null) {
                                            value36 = spinArea.y;
                                        } else {
                                            var relativeTo18: Entity;
                                            relativeTo18 = spinArea.relativeTo;
                                            if (spinArea.relativeTo.affects[0].length > 0) {
                                                var relativeTo19: Entity;
                                                relativeTo19 = spinArea.relativeTo;
                                                var cy12: Int;
                                                cy12 = relativeTo19.cy;
                                                var cy13: Float;
                                                cy13 = relativeTo19.cy;
                                                var yr6: Float;
                                                yr6 = relativeTo19.yr;
                                                var value37: Float;
                                                value37 = (cy13 + relativeTo19.yr) * 24.0;
                                                var relativeTo20: Entity;
                                                relativeTo20 = spinArea.relativeTo;
                                                value36 = value37 - spinArea.relativeTo.hei * 0.5 + spinArea.y;
                                            } else {
                                                var relativeTo21: Entity;
                                                relativeTo21 = spinArea.relativeTo;
                                                var cy14: Int;
                                                cy14 = relativeTo21.cy;
                                                var cy15: Float;
                                                cy15 = relativeTo21.cy;
                                                var yr7: Float;
                                                yr7 = relativeTo21.yr;
                                                var value38: Float;
                                                value38 = (cy15 + relativeTo21.yr) * 24.0;
                                                var hei4: Float;
                                                hei4 = relativeTo21.hei;
                                                value36 = value38 - relativeTo21.hei * 0.5 + spinArea.y;
                                            }
                                        }
                                        var e1Cy5: Int;
                                        e1Cy5 = e1.cy;
                                        var e1Cy6: Float;
                                        e1Cy6 = e1.cy;
                                        var e1Yr3: Float;
                                        e1Yr3 = e1.yr;
                                        var value39: Float;
                                        value39 = (e1Cy6 + e1.yr) * 24.0;
                                        var e1Hei5: Float;
                                        e1Hei5 = e1.hei;
                                        var value40: Float;
                                        value40 = value39 - e1.hei * 0.5;
                                        var e1Hei6: Float;
                                        e1Hei6 = e1.hei;
                                        var value41: Float;
                                        value41 = value40 - e1.hei * 0.5;
                                        var heiPx2: Float;
                                        heiPx2 = spinArea.heiPx;
                                        flag7 = value36 >= value41 - spinArea.heiPx * 0.5;
                                    } else {
                                        flag7 = false;
                                    }
                                    if (flag7) {
                                        var value42: Float;
                                        if (spinArea.relativeTo == null) {
                                            value42 = spinArea.y;
                                        } else {
                                            var relativeTo22: Entity;
                                            relativeTo22 = spinArea.relativeTo;
                                            if (spinArea.relativeTo.affects[0].length > 0) {
                                                var relativeTo23: Entity;
                                                relativeTo23 = spinArea.relativeTo;
                                                var cy16: Int;
                                                cy16 = relativeTo23.cy;
                                                var cy17: Float;
                                                cy17 = relativeTo23.cy;
                                                var yr8: Float;
                                                yr8 = relativeTo23.yr;
                                                var value43: Float;
                                                value43 = (cy17 + relativeTo23.yr) * 24.0;
                                                var relativeTo24: Entity;
                                                relativeTo24 = spinArea.relativeTo;
                                                value42 = value43 - spinArea.relativeTo.hei * 0.5 + spinArea.y;
                                            } else {
                                                var relativeTo25: Entity;
                                                relativeTo25 = spinArea.relativeTo;
                                                var cy18: Int;
                                                cy18 = relativeTo25.cy;
                                                var cy19: Float;
                                                cy19 = relativeTo25.cy;
                                                var yr9: Float;
                                                yr9 = relativeTo25.yr;
                                                var value44: Float;
                                                value44 = (cy19 + relativeTo25.yr) * 24.0;
                                                var hei5: Float;
                                                hei5 = relativeTo25.hei;
                                                value42 = value44 - relativeTo25.hei * 0.5 + spinArea.y;
                                            }
                                        }
                                        var e1Cy7: Int;
                                        e1Cy7 = e1.cy;
                                        var e1Cy8: Float;
                                        e1Cy8 = e1.cy;
                                        var e1Yr4: Float;
                                        e1Yr4 = e1.yr;
                                        var value45: Float;
                                        value45 = (e1Cy8 + e1.yr) * 24.0;
                                        var e1Hei7: Float;
                                        e1Hei7 = e1.hei;
                                        var value46: Float;
                                        value46 = value45 - e1.hei * 0.5;
                                        var e1Hei8: Float;
                                        e1Hei8 = e1.hei;
                                        var value47: Float;
                                        value47 = value46 + e1.hei * 0.5;
                                        var heiPx3: Float;
                                        heiPx3 = spinArea.heiPx;
                                        flag3 = value42 < value47 + spinArea.heiPx * 0.5;
                                    } else {
                                        flag3 = false;
                                    }
                                }
                            } else {
                                if (spinArea.isCircle) {
                                    var value48: Float;
                                    if (spinArea.relativeTo == null) {
                                        value48 = spinArea.x;
                                    } else {
                                        var relativeTo26: Entity;
                                        relativeTo26 = spinArea.relativeTo;
                                        var cx10: Int;
                                        cx10 = relativeTo26.cx;
                                        var cx11: Float;
                                        cx11 = relativeTo26.cx;
                                        var xr6: Float;
                                        xr6 = relativeTo26.xr;
                                        var value49: Float;
                                        value49 = cx11 + relativeTo26.xr;
                                        var relativeTo27: Entity;
                                        relativeTo27 = spinArea.relativeTo;
                                        value48 = value49 * 24.0 + spinArea.x * spinArea.relativeTo.dir;
                                    }
                                    var value50: Float;
                                    if (spinArea.relativeTo == null) {
                                        value50 = spinArea.y;
                                    } else {
                                        var relativeTo28: Entity;
                                        relativeTo28 = spinArea.relativeTo;
                                        if (spinArea.relativeTo.affects[0].length > 0) {
                                            var relativeTo29: Entity;
                                            relativeTo29 = spinArea.relativeTo;
                                            var cy20: Int;
                                            cy20 = relativeTo29.cy;
                                            var cy21: Float;
                                            cy21 = relativeTo29.cy;
                                            var yr10: Float;
                                            yr10 = relativeTo29.yr;
                                            var value51: Float;
                                            value51 = cy21 + relativeTo29.yr;
                                            var relativeTo30: Entity;
                                            relativeTo30 = spinArea.relativeTo;
                                            value50 = value51 * 24.0 - spinArea.relativeTo.hei * 0.5 + spinArea.y;
                                        } else {
                                            var relativeTo31: Entity;
                                            relativeTo31 = spinArea.relativeTo;
                                            var cy22: Int;
                                            cy22 = relativeTo31.cy;
                                            var cy23: Float;
                                            cy23 = relativeTo31.cy;
                                            var yr11: Float;
                                            yr11 = relativeTo31.yr;
                                            var value52: Float;
                                            value52 = cy23 + relativeTo31.yr;
                                            var hei6: Float;
                                            hei6 = relativeTo31.hei;
                                            value50 = value52 * 24.0 - relativeTo31.hei * 0.5 + spinArea.y;
                                        }
                                    }
                                    var e1Cx9: Int;
                                    e1Cx9 = e1.cx;
                                    var e1Cx10: Float;
                                    e1Cx10 = e1.cx;
                                    var e1Xr5: Float;
                                    e1Xr5 = e1.xr;
                                    var value53: Float;
                                    value53 = (e1Cx10 + e1.xr) * 24.0;
                                    var e1Cy9: Int;
                                    e1Cy9 = e1.cy;
                                    var e1Cy10: Float;
                                    e1Cy10 = e1.cy;
                                    var e1Yr5: Float;
                                    e1Yr5 = e1.yr;
                                    var value54: Float;
                                    value54 = (e1Cy10 + e1.yr) * 24.0;
                                    var e1Hei9: Float;
                                    e1Hei9 = e1.hei;
                                    var value55: Float;
                                    value55 = value54 - e1.hei * 0.5;
                                    var widPx8: Float;
                                    widPx8 = spinArea.widPx;
                                    var value56: Float;
                                    value56 = spinArea.widPx / 24.0 * 24.0 * 0.5;
                                    var e1Radius5: Float;
                                    e1Radius5 = e1.radius;
                                    var value57: Float;
                                    value57 = value56 + e1.radius;
                                    var widPx9: Float;
                                    widPx9 = spinArea.widPx;
                                    var value58: Float;
                                    value58 = spinArea.widPx / 24.0;
                                    var e1Radius6: Float;
                                    e1Radius6 = e1.radius;
                                    flag3 = (value48 - value53) * (value48 - value53) + (value50 - value55) * (value50 - value55) <= value57 * (value58 * 24.0 * 0.5 + e1.radius);
                                } else {
                                    var value59: Float;
                                    if (spinArea.relativeTo == null) {
                                        value59 = spinArea.x;
                                    } else {
                                        var relativeTo32: Entity;
                                        relativeTo32 = spinArea.relativeTo;
                                        var cx12: Int;
                                        cx12 = relativeTo32.cx;
                                        var cx13: Float;
                                        cx13 = relativeTo32.cx;
                                        var xr7: Float;
                                        xr7 = relativeTo32.xr;
                                        var value60: Float;
                                        value60 = cx13 + relativeTo32.xr;
                                        var relativeTo33: Entity;
                                        relativeTo33 = spinArea.relativeTo;
                                        value59 = value60 * 24.0 + spinArea.x * spinArea.relativeTo.dir;
                                    }
                                    var e1Cx11: Int;
                                    e1Cx11 = e1.cx;
                                    var e1Cx12: Float;
                                    e1Cx12 = e1.cx;
                                    var e1Xr6: Float;
                                    e1Xr6 = e1.xr;
                                    var value61: Float;
                                    value61 = (e1Cx12 + e1.xr) * 24.0;
                                    var widPx10: Float;
                                    widPx10 = spinArea.widPx;
                                    var value62: Float;
                                    value62 = value59 - spinArea.widPx * 0.5;
                                    var e1Radius7: Float;
                                    e1Radius7 = e1.radius;
                                    var flag8: Bool;
                                    if (value61 >= value62 - e1.radius * 0.75) {
                                        var value63: Float;
                                        if (spinArea.relativeTo == null) {
                                            value63 = spinArea.x;
                                        } else {
                                            var relativeTo34: Entity;
                                            relativeTo34 = spinArea.relativeTo;
                                            var cx14: Int;
                                            cx14 = relativeTo34.cx;
                                            var cx15: Float;
                                            cx15 = relativeTo34.cx;
                                            var xr8: Float;
                                            xr8 = relativeTo34.xr;
                                            var value64: Float;
                                            value64 = cx15 + relativeTo34.xr;
                                            var relativeTo35: Entity;
                                            relativeTo35 = spinArea.relativeTo;
                                            value63 = value64 * 24.0 + spinArea.x * spinArea.relativeTo.dir;
                                        }
                                        var e1Cx13: Int;
                                        e1Cx13 = e1.cx;
                                        var e1Cx14: Float;
                                        e1Cx14 = e1.cx;
                                        var e1Xr7: Float;
                                        e1Xr7 = e1.xr;
                                        var value65: Float;
                                        value65 = e1Cx14 + e1.xr;
                                        var widPx11: Float;
                                        widPx11 = spinArea.widPx;
                                        var value66: Float;
                                        value66 = value63 + spinArea.widPx * 0.5;
                                        var e1Radius8: Float;
                                        e1Radius8 = e1.radius;
                                        flag8 = value65 * 24.0 < value66 + e1.radius * 0.75;
                                    } else {
                                        flag8 = false;
                                    }
                                    var flag9: Bool;
                                    if (flag8) {
                                        var value67: Float;
                                        if (spinArea.relativeTo == null) {
                                            value67 = spinArea.y;
                                        } else {
                                            var relativeTo36: Entity;
                                            relativeTo36 = spinArea.relativeTo;
                                            if (spinArea.relativeTo.affects[0].length > 0) {
                                                var relativeTo37: Entity;
                                                relativeTo37 = spinArea.relativeTo;
                                                var cy24: Int;
                                                cy24 = relativeTo37.cy;
                                                var cy25: Float;
                                                cy25 = relativeTo37.cy;
                                                var yr12: Float;
                                                yr12 = relativeTo37.yr;
                                                var value68: Float;
                                                value68 = cy25 + relativeTo37.yr;
                                                var relativeTo38: Entity;
                                                relativeTo38 = spinArea.relativeTo;
                                                value67 = value68 * 24.0 - spinArea.relativeTo.hei * 0.5 + spinArea.y;
                                            } else {
                                                var relativeTo39: Entity;
                                                relativeTo39 = spinArea.relativeTo;
                                                var cy26: Int;
                                                cy26 = relativeTo39.cy;
                                                var cy27: Float;
                                                cy27 = relativeTo39.cy;
                                                var yr13: Float;
                                                yr13 = relativeTo39.yr;
                                                var value69: Float;
                                                value69 = cy27 + relativeTo39.yr;
                                                var hei7: Float;
                                                hei7 = relativeTo39.hei;
                                                value67 = value69 * 24.0 - relativeTo39.hei * 0.5 + spinArea.y;
                                            }
                                        }
                                        var e1Cy11: Int;
                                        e1Cy11 = e1.cy;
                                        var e1Cy12: Float;
                                        e1Cy12 = e1.cy;
                                        var e1Yr6: Float;
                                        e1Yr6 = e1.yr;
                                        var value70: Float;
                                        value70 = (e1Cy12 + e1.yr) * 24.0;
                                        var e1Hei10: Float;
                                        e1Hei10 = e1.hei;
                                        var value71: Float;
                                        value71 = value70 - e1.hei * 0.5;
                                        var heiPx4: Float;
                                        heiPx4 = spinArea.heiPx;
                                        var value72: Float;
                                        value72 = value67 - spinArea.heiPx * 0.5;
                                        var e1Radius9: Float;
                                        e1Radius9 = e1.radius;
                                        flag9 = value71 >= value72 - e1.radius * 0.75;
                                    } else {
                                        flag9 = false;
                                    }
                                    if (flag9) {
                                        var value73: Float;
                                        if (spinArea.relativeTo == null) {
                                            value73 = spinArea.y;
                                        } else {
                                            var relativeTo40: Entity;
                                            relativeTo40 = spinArea.relativeTo;
                                            if (spinArea.relativeTo.affects[0].length > 0) {
                                                var relativeTo41: Entity;
                                                relativeTo41 = spinArea.relativeTo;
                                                var cy28: Int;
                                                cy28 = relativeTo41.cy;
                                                var cy29: Float;
                                                cy29 = relativeTo41.cy;
                                                var yr14: Float;
                                                yr14 = relativeTo41.yr;
                                                var value74: Float;
                                                value74 = cy29 + relativeTo41.yr;
                                                var relativeTo42: Entity;
                                                relativeTo42 = spinArea.relativeTo;
                                                value73 = value74 * 24.0 - spinArea.relativeTo.hei * 0.5 + spinArea.y;
                                            } else {
                                                var relativeTo43: Entity;
                                                relativeTo43 = spinArea.relativeTo;
                                                var cy30: Int;
                                                cy30 = relativeTo43.cy;
                                                var cy31: Float;
                                                cy31 = relativeTo43.cy;
                                                var yr15: Float;
                                                yr15 = relativeTo43.yr;
                                                var value75: Float;
                                                value75 = cy31 + relativeTo43.yr;
                                                var hei8: Float;
                                                hei8 = relativeTo43.hei;
                                                value73 = value75 * 24.0 - relativeTo43.hei * 0.5 + spinArea.y;
                                            }
                                        }
                                        var e1Cy13: Int;
                                        e1Cy13 = e1.cy;
                                        var e1Cy14: Float;
                                        e1Cy14 = e1.cy;
                                        var e1Yr7: Float;
                                        e1Yr7 = e1.yr;
                                        var value76: Float;
                                        value76 = (e1Cy14 + e1.yr) * 24.0;
                                        var e1Hei11: Float;
                                        e1Hei11 = e1.hei;
                                        var value77: Float;
                                        value77 = value76 - e1.hei * 0.5;
                                        var heiPx5: Float;
                                        heiPx5 = spinArea.heiPx;
                                        var value78: Float;
                                        value78 = value73 + spinArea.heiPx * 0.5;
                                        var e1Radius10: Float;
                                        e1Radius10 = e1.radius;
                                        flag3 = value77 < value78 + e1.radius * 0.75;
                                    } else {
                                        flag3 = false;
                                    }
                                }
                            }
                        } else {
                            flag3 = false;
                        }
                        if (flag3) {
                            tool.atk.AttackUtils.hit(atk, e1);
                            if (atk.isSuccess()) {
                                var infProps: Rows.MobSkillRowProps;
                                infProps = inf.props;
                                var propsStunTime: Float;
                                propsStunTime = cast(inf.props.stunTime, Float);
                                var diminishingFactor: Float;
                                diminishingFactor = e1.getDiminishingFactor(2, 1, 6, null);
                                e1.setAffectS(8, propsStunTime * diminishingFactor);
                                var dir3: Int;
                                dir3 = this.dir;
                                e1.bump(this.dir * 0.03, 0.0, null);
                            }
                        }
                    }
                } else {
                    this.stopSpin();
                }
            } else {
                this.stopSpin();
            }
        }
        if (this.phase == 2 && this.stepPhase2 > 1) {
            if (!this.cd.fastCheck.exists(532676608) && !this.cd._hasSetF(-1558183936, (this.stepPhase2 == 2 ? 4.0 : (this.stepPhase2 == 3 ? 3.0 : 2.0)) * this.cd.baseFps, false)) {
                this.spawnBomb();
            }
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.cd.fastCheck.exists(-1566572544)) {
            this._level.fx.beamMeUpCollector(this);
            this._level.fx.beamMeUpCollector(this._level.game.hero);
        }
        if (this.cd.fastCheck.exists(27262976) && !this.cd._hasSetF(-2051014656, 0.05 * this.cd.baseFps, false)) {
            tool.OnionSkin.fromEntity(this, null, 39423);
        }
        for (e in this.orgues) {
            e.e.set_visible(e.t >= 0.0);
            e.t += 0.01 * super.get_tmod();
            if (e.t < 0.4) {
                var eE: HSprite;
                eE = e.e;
                eE.scaleX = eE.scaleX + ((e.s - e.e.scaleX) * 0.15);
                var eE2: HSprite;
                eE2 = e.e;
                eE2.scaleY = eE2.scaleY + ((e.s - e.e.scaleY) * 0.15);
            } else {
                if (e.t >= 0.7 && e.t < 1.0) {
                    var eE3: HSprite;
                    eE3 = e.e;
                    eE3.scaleX = eE3.scaleX + (e.s * 1.5 - e.e.scaleX) * 0.1;
                    var eE4: HSprite;
                    eE4 = e.e;
                    eE4.scaleY = eE4.scaleY + (e.s * 1.5 - e.e.scaleY) * 0.1;
                } else {
                    var eE5: HSprite;
                    eE5 = e.e;
                    eE5.scaleX = eE5.scaleX + ((0.0 - e.e.scaleX) * 0.25);
                    var eE6: HSprite;
                    eE6 = e.e;
                    eE6.scaleY = eE6.scaleY + ((0.0 - e.e.scaleY) * 0.25);
                    if (e.e.scaleY <= 0.05) {
                        var eE7: HSprite;
                        eE7 = e.e;
                        if (eE7 != null && eE7.parent != null) {
                            eE7.parent.removeChild(eE7);
                        }
                        this.orgues.remove(e);
                    }
                }
            }
        }
        if (this.mode == en.mob.boss.BCMode.LaserBeam) {
            var fxLaserBeam2: HSprite = this.fxLaserBeam;
            fxLaserBeam2.x = ((this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0));
            fxLaserBeam2.y = ((this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0));
            var fxLaserBeam3: HSprite = this.fxLaserBeam;
            fxLaserBeam3.alpha = fxLaserBeam3.alpha + (((this.spr.groupName == "laserLoad" ? 1 : 0)) - this.fxLaserBeam.alpha) / 10.0;
            if (this.cd.fastCheck.exists(23068672) && !this.cd._hasSetF(2082471936, 0.03 * this.cd.baseFps, false)) {
                var laserBeamArea2: tool.Area;
                laserBeamArea2 = this.laserBeamArea;
                var value: Float;
                if (laserBeamArea2.relativeTo == null) {
                    value = laserBeamArea2.x;
                } else {
                    var relativeTo2: Entity;
                    relativeTo2 = laserBeamArea2.relativeTo;
                    value = (relativeTo2.cx + relativeTo2.xr) * 24.0 + laserBeamArea2.x * laserBeamArea2.relativeTo.dir;
                }
                var laserBeamArea3: tool.Area;
                laserBeamArea3 = this.laserBeamArea;
                var value2: Float;
                if (laserBeamArea3.relativeTo == null) {
                    value2 = laserBeamArea3.y;
                } else {
                    if (laserBeamArea3.relativeTo.affects[0].length > 0) {
                        var relativeTo3: Entity;
                        relativeTo3 = laserBeamArea3.relativeTo;
                        value2 = (relativeTo3.cy + relativeTo3.yr) * 24.0 - laserBeamArea3.relativeTo.hei * 0.5 + laserBeamArea3.y;
                    } else {
                        var relativeTo4: Entity;
                        relativeTo4 = laserBeamArea3.relativeTo;
                        value2 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - relativeTo4.hei * 0.5 + laserBeamArea3.y;
                    }
                }
                this._level.fx.collectorPreparingLaserBeam(value, value2 - laserBeamArea3.heiPx * 0.5, 14477078, 16733440, this);
                var laserBeamArea4: tool.Area;
                laserBeamArea4 = this.laserBeamArea;
                var value3: Float;
                if (laserBeamArea4.relativeTo == null) {
                    value3 = laserBeamArea4.x;
                } else {
                    var relativeTo5: Entity;
                    relativeTo5 = laserBeamArea4.relativeTo;
                    value3 = (relativeTo5.cx + relativeTo5.xr) * 24.0 + laserBeamArea4.x * laserBeamArea4.relativeTo.dir;
                }
                var laserBeamArea5: tool.Area;
                laserBeamArea5 = this.laserBeamArea;
                var value4: Float;
                if (laserBeamArea5.relativeTo == null) {
                    value4 = laserBeamArea5.y;
                } else {
                    if (laserBeamArea5.relativeTo.affects[0].length > 0) {
                        var relativeTo6: Entity;
                        relativeTo6 = laserBeamArea5.relativeTo;
                        value4 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - laserBeamArea5.relativeTo.hei * 0.5 + laserBeamArea5.y;
                    } else {
                        var relativeTo7: Entity;
                        relativeTo7 = laserBeamArea5.relativeTo;
                        value4 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + laserBeamArea5.y;
                    }
                }
                this._level.fx.collectorLaserBeam(this, value3, (value4 - laserBeamArea5.heiPx * 0.5), (this.cx + this.xr) * 24.0, (((this._level == null ? null : this._level.map)).getGroundY(this.cx, this.cy) + 1) * 24, 14477078, 16733440);
            }
        } else {
            var fxLaserBeam4: HSprite = this.fxLaserBeam;
            fxLaserBeam4.alpha = fxLaserBeam4.alpha + (0.0 - this.fxLaserBeam.alpha) / 10.0;
        }
        if (this.mode == en.mob.boss.BCMode.FireWalls) {
            this._level.fx.fireWallPrepare((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.radius * 2.0);
        }
        if (this.cd.fastCheck.exists(25165824) || 0.0 < this.spinSkill.chargeF) {
            if (this.cd.fastCheck.exists(25165824) && !this.cd._hasSetF(1375731712, 0.01 * this.cd.baseFps, false)) {
                this._level.fx.spinner(this, super.getOldSkillInfos("spin").radius * 24.0);
            }
        }
        if (this.drinkPhase > 1 && !this.cd.fastCheck.exists(29360128) && !this.cd.fastCheck.exists(23068672) && this.mode != en.mob.boss.BCMode.WaitForDeath) {
            this._level.fx.superCollectorPower(this, (this.drinkPhase == 2 ? 6607075 : (this.drinkPhase == 3 ? 11628287 : 16718876)));
        }
    }

    public override function giveHeadFeedback(headItem: String): Void {
        var ii: tool.InventItem = tool.InventItem.fromItem(headItem, null);
        ii.affixes.push("BlueprintOnPick");
        this._level.game.endGameLoots.push(LootType.InvItem(ii));
    }

    public override function giveHeads(): Void {
        if (this._level.game.get_isInSubMode()) {
            return;
        }
        super.giveHeads();
        var trueEndingHeadItem: String = "GlitchyHead";
        if (this._level.game.hero.hasSkin("king", null)) {
            var user: User = (this._level == null ? null : this._level.game.user);
            if (!user.itemMeta.hasUnlockedItem(trueEndingHeadItem)) {
                this.giveHeadFeedback(trueEndingHeadItem);
            }
        }
    }

    public override function disposeGfx(): Void {
        super.disposeGfx();
        if (this.sbFx != null) {
            var sbFx: HSpriteBatch = this.sbFx;
            if (sbFx != null && sbFx.parent != null) {
                sbFx.parent.removeChild(sbFx);
            }
            this.sbFx = null;
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.boss.Collector.__eclids;
    }
}
