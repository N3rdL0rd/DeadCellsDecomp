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
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.boss.Collector);
    public static var __eclids: Array<Int> = [24919, 44161, 32068, 38538];

    public var mode: en.mob.boss.BCMode;
    public var lastMode: en.mob.boss.BCMode;
    public var phase: Int;
    public var phaseTimer: Float;
    public var initialTimer: Float;
    public var stepPhase1: Int;
    public var stepPhase2: Int;
    public var stepPhase3: Int;
    public var isSafe: Bool;
    public var rseed: Rand;
    public var hasBeenInterrupted: Bool;
    public var cxsBomb: Array<Int>;
    public var cyBomb: Int;
    public var numAtkBeforePause: Int;
    public var switchRoomSkill: OldSkill;
    public var drinkPhase: Int;
    public var hasDrink: Bool;
    public var powerHeal: pow.Heal;
    public var smallDashSkill: OldSkill;
    public var smallDashArea: tool.Area;
    public var curSmallDash: Int;
    public var bigStompSkill: OldSkill;
    public var orgues: Array<{ var e: HSprite; var s: Float; var t: Float; }>;
    public var spinSkill: OldSkill;
    public var spinSpeed: Float;
    public var spinArea: tool.Area;
    public var ringPortal: HSprite;
    public var throwBombSkill: OldSkill;
    public var laserBeamSkill: OldSkill;
    public var laserBeamArea: tool.Area;
    public var curLaser: Int;
    public var fxLaserBeam: HSprite;
    public var fireWallsSkill: OldSkill;
    public var curFW: Int;
    public var energyBallSkill: OldSkill;
    public var curEB: Int;
    public var randomSay: Array<String>;
    public var currentSay: Int;
    public var arMobLevel1: Array<Array<Dynamic>>;
    public var arMobLevel2: Array<Array<Dynamic>>;
    public var arMobLevel3: Array<Array<Dynamic>>;
    public var sbFx: HSpriteBatch;
    public var arSBAngle: Array<Float>;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int, forRTC: Bool = false) {
        var var24: Room;
        var var25: LevelMap;
        this.arMobLevel3 = ([[null, "Golem", null], [null, "LeapingDuelyst", null], [null, "CastleKnight", null], [null, "Comboter", null]] : Array<Array<String>>);
        this.arMobLevel2 = ([["AxeThrower", null, "Mage360"], ["Lancer", null, "Lancer"], ["Arbiter", null, "Arbiter"]] : Array<Array<String>>);
        this.arMobLevel1 = ([["Zombie", "Archer", "Shield"], ["Runner", "SpikedSatyr", "Grenader"], ["Runner", "Archer", "Grenader"]] : Array<Array<String>>);
        this.spinSpeed = 0.0;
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
        if (this._level == null) {
            var24 = null;
        } else {
            if (this._level == null) {
                var25 = null;
            } else {
                var25 = this._level.map;
            }
            var24 = var25.getRoomAt(this.cx, this.cy);
        }
        this.battleZone = var24.getMarker("CustomSpot", "battleZone1");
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

    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int, forRTC: Bool = false): en.mob.boss.Collector {
        var e: en.mob.boss.Collector = new en.mob.boss.Collector(lvl, x, y, dmgTier, lifeTier, forRTC);
        e.init();
        return e;
    }

    public override function initLife(v: Float, max: Null<Int>): Void {
        super.initLife(v, max);
    }

    public override function init(): Void {
        var var3: Room;
        var var5: LevelMap;
        super.init();
        if (this._level == null) {
            var3 = null;
        } else {
            if (this._level == null) {
                var5 = null;
            } else {
                var5 = this._level.map;
            }
            var3 = var5.getRoomAt(this.cx, this.cy);
        }
        this.battleZone = var3.getMarker("CustomSpot", "battleZone" + this.phase);
        if (super.isReady()) {
            var phase2: Int = this.phase;
            switch (phase2) {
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
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_collector1.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_collector2.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_collector3.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_collector4.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_collector5.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_collector6.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_collector7.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_collector8.wav", hxd.res.Sound) : hxd.res.Sound));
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
        this.spr.get_anim().registerStateAnim("deathIdle", 13, null, () -> this.mode == en.mob.boss.BCMode.WaitForDeath, true, null);
        this.spr.get_anim().registerStateAnim("laserLoad", 12, null, function(): Bool {
        if (this.mode == en.mob.boss.BCMode.LaserBeam) {
            return this.laserBeamSkill != null && this.laserBeamSkill.chargeF > 0.0 || this.curLaser > 0;
        }
        return false;
    }, true, null);
        this.spr.get_anim().registerStateAnim("dash", 12, null, function(): Bool {
        if (this.mode == en.mob.boss.BCMode.Dash) {
            return this.cd.fastCheck.exists(27262976);
        }
        return false;
    }, true, null);
        this.spr.get_anim().registerStateAnim("fall", 11, null, function(): Bool {
        var var2: LevelMap;
        var var28: LevelMap;
        var arg0Cx: Int;
        var var30: Int;
        var arg0Yr: Float;
        var get2: LevelMap;
        var groundYr: Float;
        var var18: Bool;
        var var53: LevelMap;
        var var55: Int;
        var var56: Int;
        var var75: Bool;
        if (this._level != null) {
            if (this._level == null) {
                var2 = null;
            } else {
                var2 = this._level.map;
            }
            if (var2 != null) {
                if (this._level == null) {
                    var28 = null;
                } else {
                    var28 = this._level.map;
                }
                arg0Cx = this.cx;
                var30 = this.cy + 1;
                if (arg0Cx < 0 || arg0Cx >= var28.wid || var30 < 0 || var30 >= var28.hei || var28.collisions[arg0Cx + var30 * var28.wid] & 1 != 0) {
                    arg0Yr = this.yr;
                    if (this._level == null) {
                        get2 = null;
                    } else {
                        get2 = this._level.map;
                    }
                    groundYr = get2.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (arg0Yr >= groundYr && this.dy == 0.0) {
                        var18 = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var53 = null;
                            } else {
                                var53 = this._level.map;
                            }
                            var55 = this.cx;
                            var56 = this.cy;
                            var18 = var55 >= 0 && var55 < var53.wid && var56 >= 0 && var56 < var53.hei && var53.collisions[var55 + var56 * var53.wid] & 512 != 0;
                        } else {
                            var18 = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var53 = null;
                        } else {
                            var53 = this._level.map;
                        }
                        var55 = this.cx;
                        var56 = this.cy;
                        var18 = var55 >= 0 && var55 < var53.wid && var56 >= 0 && var56 < var53.hei && var53.collisions[var55 + var56 * var53.wid] & 512 != 0;
                    } else {
                        var18 = false;
                    }
                }
            } else {
                var18 = false;
            }
        } else {
            var18 = false;
        }
        if (!var18 && !this.cd.fastCheck.exists(39845888)) {
            var75 = this.collisionMode == CollisionMode.Ladder || this.collisionMode == CollisionMode.WallGrab;
        } else {
            return false;
        }
        return !var75;
    }, true, null);
        this.spr.get_anim().registerStateAnim("stun", 10, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15 || this.cd.fastCheck.exists(31457280), true, null);
        this.spr.get_anim().registerStateAnim("land", 9, null, function(): Bool {
        var var2: LevelMap;
        var var26: LevelMap;
        var arg0Cx: Int;
        var var28: Int;
        var arg0Yr: Float;
        var get2: LevelMap;
        var groundYr: Float;
        var var18: Bool;
        var var51: LevelMap;
        var var53: Int;
        var var54: Int;
        if (this._level != null) {
            if (this._level == null) {
                var2 = null;
            } else {
                var2 = this._level.map;
            }
            if (var2 != null) {
                if (this._level == null) {
                    var26 = null;
                } else {
                    var26 = this._level.map;
                }
                arg0Cx = this.cx;
                var28 = this.cy + 1;
                if (arg0Cx < 0 || arg0Cx >= var26.wid || var28 < 0 || var28 >= var26.hei || var26.collisions[arg0Cx + var28 * var26.wid] & 1 != 0) {
                    arg0Yr = this.yr;
                    if (this._level == null) {
                        get2 = null;
                    } else {
                        get2 = this._level.map;
                    }
                    groundYr = get2.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (arg0Yr >= groundYr && this.dy == 0.0) {
                        var18 = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var51 = null;
                            } else {
                                var51 = this._level.map;
                            }
                            var53 = this.cx;
                            var54 = this.cy;
                            var18 = var53 >= 0 && var53 < var51.wid && var54 >= 0 && var54 < var51.hei && var51.collisions[var53 + var54 * var51.wid] & 512 != 0;
                        } else {
                            var18 = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var51 = null;
                        } else {
                            var51 = this._level.map;
                        }
                        var53 = this.cx;
                        var54 = this.cy;
                        var18 = var53 >= 0 && var53 < var51.wid && var54 >= 0 && var54 < var51.hei && var51.collisions[var53 + var54 * var51.wid] & 512 != 0;
                    } else {
                        var18 = false;
                    }
                }
            } else {
                var18 = false;
            }
        } else {
            var18 = false;
        }
        if (var18) {
            return this.cd.fastCheck.exists(65011712);
        }
        return false;
    }, true, null);
        this.spr.get_anim().registerStateAnim("spin", 8, null, function(): Bool {
        var var2: LevelMap;
        var var26: LevelMap;
        var arg0Cx: Int;
        var var28: Int;
        var arg0Yr: Float;
        var get2: LevelMap;
        var groundYr: Float;
        var var18: Bool;
        var var51: LevelMap;
        var var53: Int;
        var var54: Int;
        if (this._level != null) {
            if (this._level == null) {
                var2 = null;
            } else {
                var2 = this._level.map;
            }
            if (var2 != null) {
                if (this._level == null) {
                    var26 = null;
                } else {
                    var26 = this._level.map;
                }
                arg0Cx = this.cx;
                var28 = this.cy + 1;
                if (arg0Cx < 0 || arg0Cx >= var26.wid || var28 < 0 || var28 >= var26.hei || var26.collisions[arg0Cx + var28 * var26.wid] & 1 != 0) {
                    arg0Yr = this.yr;
                    if (this._level == null) {
                        get2 = null;
                    } else {
                        get2 = this._level.map;
                    }
                    groundYr = get2.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (arg0Yr >= groundYr && this.dy == 0.0) {
                        var18 = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var51 = null;
                            } else {
                                var51 = this._level.map;
                            }
                            var53 = this.cx;
                            var54 = this.cy;
                            var18 = var53 >= 0 && var53 < var51.wid && var54 >= 0 && var54 < var51.hei && var51.collisions[var53 + var54 * var51.wid] & 512 != 0;
                        } else {
                            var18 = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var51 = null;
                        } else {
                            var51 = this._level.map;
                        }
                        var53 = this.cx;
                        var54 = this.cy;
                        var18 = var53 >= 0 && var53 < var51.wid && var54 >= 0 && var54 < var51.hei && var51.collisions[var53 + var54 * var51.wid] & 512 != 0;
                    } else {
                        var18 = false;
                    }
                }
            } else {
                var18 = false;
            }
        } else {
            var18 = false;
        }
        if (var18) {
            return this.cd.fastCheck.exists(25165824);
        }
        return false;
    }, true, null);
        this.spr.get_anim().registerStateAnim("spinLoad", 8, null, function(): Bool {
        var var2: LevelMap;
        var var25: LevelMap;
        var arg0Cx: Int;
        var var27: Int;
        var arg0Yr: Float;
        var get2: LevelMap;
        var groundYr: Float;
        var var18: Bool;
        var var50: LevelMap;
        var var52: Int;
        var var53: Int;
        if (this._level != null) {
            if (this._level == null) {
                var2 = null;
            } else {
                var2 = this._level.map;
            }
            if (var2 != null) {
                if (this._level == null) {
                    var25 = null;
                } else {
                    var25 = this._level.map;
                }
                arg0Cx = this.cx;
                var27 = this.cy + 1;
                if (arg0Cx < 0 || arg0Cx >= var25.wid || var27 < 0 || var27 >= var25.hei || var25.collisions[arg0Cx + var27 * var25.wid] & 1 != 0) {
                    arg0Yr = this.yr;
                    if (this._level == null) {
                        get2 = null;
                    } else {
                        get2 = this._level.map;
                    }
                    groundYr = get2.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (arg0Yr >= groundYr && this.dy == 0.0) {
                        var18 = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var50 = null;
                            } else {
                                var50 = this._level.map;
                            }
                            var52 = this.cx;
                            var53 = this.cy;
                            var18 = var52 >= 0 && var52 < var50.wid && var53 >= 0 && var53 < var50.hei && var50.collisions[var52 + var53 * var50.wid] & 512 != 0;
                        } else {
                            var18 = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var50 = null;
                        } else {
                            var50 = this._level.map;
                        }
                        var52 = this.cx;
                        var53 = this.cy;
                        var18 = var52 >= 0 && var52 < var50.wid && var53 >= 0 && var53 < var50.hei && var50.collisions[var52 + var53 * var50.wid] & 512 != 0;
                    } else {
                        var18 = false;
                    }
                }
            } else {
                var18 = false;
            }
        } else {
            var18 = false;
        }
        return var18 && this.spinSkill != null && this.spinSkill.chargeF > 0.0;
    }, true, null);
        this.spr.get_anim().registerStateAnim("walk", 1, null, this.isWalking, true, null);
        this.spr.get_anim().registerStateAnim("idle", 0, null, null, true, null);
        this.spr.get_anim().registerTransition("lethalHit", "deathIdle", "lethalHitDeathIdle", null, null, null);
        this.spr.get_anim().registerTransition("idle", "dashLoad", "idleDashLoad", null, null, null);
        this.spr.get_anim().registerTransition("drink", "idle", "drinkIdle", null, null, null);
        this.spr.get_anim().registerTransition("idle", "pillarLoad", "idlePillarLoad", null, null, null);
        this.spr.get_anim().registerTransition("idle", "teleport", "idleTeleport", null, null, null);
        this.spr.get_anim().registerTransition("idle", "ball", "idleBall", null, null, null);
        fxCollector = Assets.tryGetAtlas(DynamicLoadAtlas.FxCollector);
        var var178: Null<Float> = 0.5;
        var var180: Null<Float> = 0.5;
        if (var180 == null) {
            var180 = 0.0;
        }
        if (var178 == null) {
            var178 = 0.0;
        }
        var hSprite: HSprite = new HSprite(fxCollector, "fxLaserLoad", 0, null);
        if (null != null) {
            null.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var178, Float);
        pivot2.centerFactorY = cast(var180, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
        this.fxLaserBeam = hSprite;
        var loop2: AnimManager = this.fxLaserBeam.get_anim().play("fxLaserLoad", null, null).loop(null);
        if (!loop2.destroyed && loop2.stack.length > 0) {
            loop2.stack[loop2.stack.length - 1].speed = 0.5;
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
        var cdInst: tool.Cooldown.CdInst;
        var cd2: tool.Cooldown = this.cd;
        var var18: Float = Math.ffloor(s * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(228589568);
        if (get2 == null || var18 >= get2.frames || !false) {
            if (var18 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var18;
                } else {
                    cdInst = new tool.Cooldown.CdInst(228589568, var18);
                    cd2.fastCheck.set(228589568, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
    }

    public override function say(str: String, bgCol: Null<Int>, offsetX: Null<Int>, offsetY: Null<Int>): Void {
        super.say(str, bgCol, offsetX, offsetY);
        this.talkFor(str.length * 0.02);
    }

    public override function setReady(): Void {
        var var3: Room;
        var var5: LevelMap;
        var var54: Room;
        var var56: LevelMap;
        var var64: Room;
        var var66: LevelMap;
        var var20: Float;
        var cdInst: tool.Cooldown.CdInst;
        var cd3: tool.Cooldown;
        var get3: tool.Cooldown.CdInst;
        var cdInst3: tool.Cooldown.CdInst;
        var cd4: tool.Cooldown;
        var get4: tool.Cooldown.CdInst;
        var cdInst4: tool.Cooldown.CdInst;
        var cd5: tool.Cooldown;
        var get5: tool.Cooldown.CdInst;
        var cdInst5: tool.Cooldown.CdInst;
        var cd6: tool.Cooldown;
        var get6: tool.Cooldown.CdInst;
        var cdInst6: tool.Cooldown.CdInst;
        var cd7: tool.Cooldown;
        var get7: tool.Cooldown.CdInst;
        var cdInst7: tool.Cooldown.CdInst;
        var cd8: tool.Cooldown;
        var cd9: tool.Cooldown;
        var get8: tool.Cooldown.CdInst;
        var var229: Float;
        var get9: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var currentSay2: Int;
        var var267: Room;
        var var269: LevelMap;
        var cd10: tool.Cooldown;
        var get10: tool.Cooldown.CdInst;
        var cdInst8: tool.Cooldown.CdInst;
        var cdInst9: tool.Cooldown.CdInst;
        var cdInst10: tool.Cooldown.CdInst;
        var var383: Room;
        var var385: LevelMap;
        var var397: Int;
        var var403: Room;
        var var405: LevelMap;
        var fireWall: en.FireWall;
        var var420: Room;
        var var422: LevelMap;
        var fireWall2: en.FireWall;
        var var446: Room;
        var var448: LevelMap;
        var var466: Room;
        var var468: LevelMap;
        var var491: Room;
        var var493: LevelMap;
        var fireWall3: en.FireWall;
        var var512: Room;
        var var514: LevelMap;
        var fireWall4: en.FireWall;
        super.setReady();
        if (this._level == null) {
            var3 = null;
        } else {
            if (this._level == null) {
                var5 = null;
            } else {
                var5 = this._level.map;
            }
            var3 = var5.getRoomAt(this.cx, this.cy);
        }
        var zone1: Marker = var3.getMarker("CustomSpot", "fioleBombSpawn1");
        if (this._level == null) {
            var54 = null;
        } else {
            if (this._level == null) {
                var56 = null;
            } else {
                var56 = this._level.map;
            }
            var54 = var56.getRoomAt(this.cx, this.cy);
        }
        var zone2: Marker = var54.getMarker("CustomSpot", "fioleBombSpawn2");
        if (this._level == null) {
            var64 = null;
        } else {
            if (this._level == null) {
                var66 = null;
            } else {
                var66 = this._level.map;
            }
            var64 = var66.getRoomAt(this.cx, this.cy);
        }
        this.cyBomb = var64.y + zone1.cy;
        this.cxsBomb = cast hl.types.ArrayBase.allocI32(new hl.Bytes(0), 0);
        var var78: Int = zone1.cx + zone1.width;
        for (x in zone1.cx...var78) {
            this.cxsBomb.push(x);
        }
        var var83: Int = zone2.cx + zone2.width;
        for (x in zone2.cx...var83) {
            this.cxsBomb.push(x);
        }
        var var18: Null<Float> = cast 2;
        if (var18 == null) {
            var18 = cast -1;
        }
        if (cast(var18, Float) >= 0.0) {
            var cd2: tool.Cooldown = this.cd;
            var20 = Math.ffloor(cast(var18, Float) * this.cd.baseFps * 1000.0);
            var20 /= 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(528482304);
            if (get2 == null || var20 >= get2.frames || !false) {
                if (var20 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var20;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(528482304, var20);
                        cd2.fastCheck.set(528482304, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
        } else {
            if (this.phase == 4) {
                cd3 = this.cd;
                var20 = Math.ffloor(this.cd.baseFps * 1000.0);
                var20 /= 1000.0;
                get3 = cd3.fastCheck.get(528482304);
                if (get3 == null || var20 >= get3.frames || !false) {
                    if (var20 <= 0.0 && get3 != null) {
                        if (get3 != null) {
                            cd3.cdList.remove(get3);
                            get3.frames = 0.0;
                            cd3.fastCheck.remove(get3.k);
                        }
                    } else {
                        if (get3 != null) {
                            get3.frames = var20;
                        } else {
                            cdInst3 = new tool.Cooldown.CdInst(528482304, var20);
                            cd3.fastCheck.set(528482304, cdInst3);
                            cd3.cdList.push(cdInst3);
                        }
                    }
                }
            } else {
                if (this.numAtkBeforePause > 0) {
                    cd4 = this.cd;
                    var20 = Math.ffloor(1.5 * this.cd.baseFps * 1000.0);
                    var20 /= 1000.0;
                    get4 = cd4.fastCheck.get(528482304);
                    if (get4 == null || var20 >= get4.frames || !false) {
                        if (var20 <= 0.0 && get4 != null) {
                            if (get4 != null) {
                                cd4.cdList.remove(get4);
                                get4.frames = 0.0;
                                cd4.fastCheck.remove(get4.k);
                            }
                        } else {
                            if (get4 != null) {
                                get4.frames = var20;
                            } else {
                                cdInst4 = new tool.Cooldown.CdInst(528482304, var20);
                                cd4.fastCheck.set(528482304, cdInst4);
                                cd4.cdList.push(cdInst4);
                            }
                        }
                    }
                } else {
                    if (this.phase == 1) {
                        cd5 = this.cd;
                        var20 = Math.ffloor((this.stepPhase1 == 1 ? 4.0 : (this.stepPhase1 == 2 ? 3.0 : 2.0)) * this.cd.baseFps * 1000.0);
                        var20 /= 1000.0;
                        get5 = cd5.fastCheck.get(528482304);
                        if (get5 == null || var20 >= get5.frames || !false) {
                            if (var20 <= 0.0 && get5 != null) {
                                if (get5 != null) {
                                    cd5.cdList.remove(get5);
                                    get5.frames = 0.0;
                                    cd5.fastCheck.remove(get5.k);
                                }
                            } else {
                                if (get5 != null) {
                                    get5.frames = var20;
                                } else {
                                    cdInst5 = new tool.Cooldown.CdInst(528482304, var20);
                                    cd5.fastCheck.set(528482304, cdInst5);
                                    cd5.cdList.push(cdInst5);
                                }
                            }
                        }
                    } else {
                        if (this.phase == 2) {
                            cd6 = this.cd;
                            var20 = Math.ffloor((this.stepPhase2 == 1 ? 4.0 : (this.stepPhase2 == 2 ? 3.0 : 2.0)) * this.cd.baseFps * 1000.0);
                            var20 /= 1000.0;
                            get6 = cd6.fastCheck.get(528482304);
                            if (get6 == null || var20 >= get6.frames || !false) {
                                if (var20 <= 0.0 && get6 != null) {
                                    if (get6 != null) {
                                        cd6.cdList.remove(get6);
                                        get6.frames = 0.0;
                                        cd6.fastCheck.remove(get6.k);
                                    }
                                } else {
                                    if (get6 != null) {
                                        get6.frames = var20;
                                    } else {
                                        cdInst6 = new tool.Cooldown.CdInst(528482304, var20);
                                        cd6.fastCheck.set(528482304, cdInst6);
                                        cd6.cdList.push(cdInst6);
                                    }
                                }
                            }
                        } else {
                            if (this.phase == 3) {
                                cd7 = this.cd;
                                var20 = Math.ffloor((this.stepPhase3 == 1 ? 4.0 : (this.stepPhase3 == 2 ? 3.0 : 2.0)) * this.cd.baseFps * 1000.0);
                                var20 /= 1000.0;
                                get7 = cd7.fastCheck.get(528482304);
                                if (get7 == null || var20 >= get7.frames || !false) {
                                    if (var20 <= 0.0 && get7 != null) {
                                        if (get7 != null) {
                                            cd7.cdList.remove(get7);
                                            get7.frames = 0.0;
                                            cd7.fastCheck.remove(get7.k);
                                        }
                                    } else {
                                        if (get7 != null) {
                                            get7.frames = var20;
                                        } else {
                                            cdInst7 = new tool.Cooldown.CdInst(528482304, var20);
                                            cd7.fastCheck.set(528482304, cdInst7);
                                            cd7.cdList.push(cdInst7);
                                        }
                                    }
                                }
                            }
                        }
                    }
                    cd8 = this.cd;
                    cd9 = this.cd;
                    get8 = this.cd.fastCheck.get(528482304);
                    if (get8 == null) {
                        var229 = 0.0;
                    } else {
                        var229 = get8.frames;
                    }
                    var20 = Math.ffloor(var229 / this.cd.baseFps * cd9.baseFps * 1000.0);
                    var20 /= 1000.0;
                    get9 = cd8.fastCheck.get(31457280);
                    if (get9 == null || var20 >= get9.frames || !false) {
                        if (var20 <= 0.0 && get9 != null) {
                            if (get9 != null) {
                                cd8.cdList.remove(get9);
                                get9.frames = 0.0;
                                cd8.fastCheck.remove(get9.k);
                            }
                        } else {
                            if (get9 != null) {
                                get9.frames = var20;
                            } else {
                                cdInst2 = new tool.Cooldown.CdInst(31457280, var20);
                                cd8.fastCheck.set(31457280, cdInst2);
                                cd8.cdList.push(cdInst2);
                            }
                        }
                    }
                    this.say(this.randomSay[this.currentSay], null, null, null);
                    this.currentSay++;
                    currentSay2 = this.currentSay;
                    if (currentSay2 >= this.randomSay.length) {
                        this.currentSay = 0;
                    }
                    this.numAtkBeforePause = (this.phase == 3 ? 2 : 3);
                }
            }
        }
        this.initialTimer = 20.0;
        this.phaseTimer = this.initialTimer * 30.0;
        this.numAtkBeforePause = 3;
        if (this._level == null) {
            var267 = null;
        } else {
            if (this._level == null) {
                var269 = null;
            } else {
                var269 = this._level.map;
            }
            var267 = var269.getRoomAt(this.cx, this.cy);
        }
        this.battleZone = var267.getMarker("CustomSpot", "battleZone" + this.phase);
        (this._level.entitiesByClass.get(8781) : Array<Dynamic>)[0].isActive = false;
        super.removeAllAffects(28);
        this.spr.get_anim().stopWithStateAnims();
        var phase2: Int = this.phase;
        switch (phase2) {
            case 1:
                this.stepPhase1++;
                if (this.stepPhase1 > 1) {
                    cd10 = this.cd;
                    var20 = Math.ffloor(this.cd.baseFps * 1000.0);
                    var20 /= 1000.0;
                    get10 = cd10.fastCheck.get(530579456);
                    if (get10 == null || var20 >= get10.frames || !false) {
                        if (var20 <= 0.0 && get10 != null) {
                            if (get10 != null) {
                                cd10.cdList.remove(get10);
                                get10.frames = 0.0;
                                cd10.fastCheck.remove(get10.k);
                            }
                        } else {
                            if (get10 != null) {
                                get10.frames = var20;
                            } else {
                                cdInst8 = new tool.Cooldown.CdInst(530579456, var20);
                                cd10.fastCheck.set(530579456, cdInst8);
                                cd10.cdList.push(cdInst8);
                            }
                        }
                    }
                }
            case 2:
                this.stepPhase2++;
                (this._level.entitiesByClass.get(8781) : Array<Dynamic>)[0].isActive = true;
                var cd11: tool.Cooldown = this.cd;
                var20 = Math.ffloor(2.0 * this.cd.baseFps * 1000.0);
                var20 /= 1000.0;
                var get11: tool.Cooldown.CdInst = cd11.fastCheck.get(532676608);
                if (get11 == null || var20 >= get11.frames || !false) {
                    if (var20 <= 0.0 && get11 != null) {
                        if (get11 != null) {
                            cd11.cdList.remove(get11);
                            get11.frames = 0.0;
                            cd11.fastCheck.remove(get11.k);
                        }
                    } else {
                        if (get11 != null) {
                            get11.frames = var20;
                        } else {
                            cdInst9 = new tool.Cooldown.CdInst(532676608, var20);
                            cd11.fastCheck.set(532676608, cdInst9);
                            cd11.cdList.push(cdInst9);
                        }
                    }
                }
                var cd12: tool.Cooldown = this.cd;
                var20 = Math.ffloor(this.cd.baseFps * 1000.0);
                var20 /= 1000.0;
                var get12: tool.Cooldown.CdInst = cd12.fastCheck.get(534773760);
                if (get12 == null || var20 >= get12.frames || !false) {
                    if (var20 <= 0.0 && get12 != null) {
                        if (get12 != null) {
                            cd12.cdList.remove(get12);
                            get12.frames = 0.0;
                            cd12.fastCheck.remove(get12.k);
                        }
                    } else {
                        if (get12 != null) {
                            get12.frames = var20;
                        } else {
                            cdInst10 = new tool.Cooldown.CdInst(534773760, var20);
                            cd12.fastCheck.set(534773760, cdInst10);
                            cd12.cdList.push(cdInst10);
                        }
                    }
                }
                super.lockAiS(99999.0);
                super.cleanDOT();
                super.setAffectS(5, 99999.0, 0.0, null);
                this.isSafe = true;
            case 3:
                this.stepPhase3++;
                if (this.stepPhase3 > 1) {
                    if (this._level == null) {
                        var383 = null;
                    } else {
                        if (this._level == null) {
                            var385 = null;
                        } else {
                            var385 = this._level.map;
                        }
                        var383 = var385.getRoomAt(this.cx, this.cy);
                    }
                    var397 = var383.y + this.battleZone.cy + this.battleZone.height - 1;
                    super.getOldSkillInfos("fireWalls");
                    if (this.stepPhase3 == 2) {
                        if (this._level == null) {
                            var403 = null;
                        } else {
                            if (this._level == null) {
                                var405 = null;
                            } else {
                                var405 = this._level.map;
                            }
                            var403 = var405.getRoomAt(this.cx, this.cy);
                        }
                        fireWall = new en.FireWall(this, "fireWalls", var403.x + this.battleZone.cx, var397, this.battleZone.height, 0.5, cast 0);
                        fireWall.init();
                        fireWall.xr = 0.5;
                        if (this._level == null) {
                            var420 = null;
                        } else {
                            if (this._level == null) {
                                var422 = null;
                            } else {
                                var422 = this._level.map;
                            }
                            var420 = var422.getRoomAt(this.cx, this.cy);
                        }
                        fireWall2 = new en.FireWall(this, "fireWalls", var420.x + this.battleZone.cx + this.battleZone.width - 1, var397, this.battleZone.height, 0.5, cast 0);
                        fireWall2.init();
                        fireWall2.xr = 0.5;
                    } else {
                        if (this.stepPhase3 == 3) {
                            if (this._level == null) {
                                var446 = null;
                            } else {
                                if (this._level == null) {
                                    var448 = null;
                                } else {
                                    var448 = this._level.map;
                                }
                                var446 = var448.getRoomAt(this.cx, this.cy);
                            }
                            (new en.FireWall(this, "fireWalls", var446.x + this.battleZone.cx + 1, var397, this.battleZone.height, 1.0, cast 0)).init();
                            if (this._level == null) {
                                var466 = null;
                            } else {
                                if (this._level == null) {
                                    var468 = null;
                                } else {
                                    var468 = this._level.map;
                                }
                                var466 = var468.getRoomAt(this.cx, this.cy);
                            }
                            (new en.FireWall(this, "fireWalls", var466.x + this.battleZone.cx + this.battleZone.width - 1, var397, this.battleZone.height, 1.0, cast 0)).init();
                        } else {
                            if (this.stepPhase3 >= 4) {
                                if (this._level == null) {
                                    var491 = null;
                                } else {
                                    if (this._level == null) {
                                        var493 = null;
                                    } else {
                                        var493 = this._level.map;
                                    }
                                    var491 = var493.getRoomAt(this.cx, this.cy);
                                }
                                fireWall3 = new en.FireWall(this, "fireWalls", var491.x + this.battleZone.cx + 1, var397, this.battleZone.height, 1.5, cast 0);
                                fireWall3.init();
                                fireWall3.xr = 0.5;
                                if (this._level == null) {
                                    var512 = null;
                                } else {
                                    if (this._level == null) {
                                        var514 = null;
                                    } else {
                                        var514 = this._level.map;
                                    }
                                    var512 = var514.getRoomAt(this.cx, this.cy);
                                }
                                fireWall4 = new en.FireWall(this, "fireWalls", var512.x + this.battleZone.cx + this.battleZone.width - 2, var397, this.battleZone.height, 1.5, cast 0);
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
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("bigStomp");
        var bigStompArea: tool.Area = new tool.Area(24.0 * inf.radius, cast 72);
        bigStompArea.setRelativePos(this, 0.0, 0.0);
        var announced1001: Array<Dynamic> = [false];
        this.bigStompSkill = super.createOldSkill("bigStomp", null);
        this.bigStompSkill.setTimers(inf.charge, inf.coolDown, null);
        this.bigStompSkill.useSoundsFromMob(inf);
        this.bigStompSkill.hitFrame = inf.hitFrame;
        this.bigStompSkill.dynOnChargeStart = () -> {
        this.bigStompSkill.playChargeSfx(null, null, false, 0.0, null);
        var var9: Array<Dynamic> = announced1001;
        var9[0] = false;
        this.spr.get_anim().play("stomp", null, null);
        this.setAffectS(5, inf.charge * 0.9, 0.0, null);
        return;
    };
        this.bigStompSkill.dynOnCharging = (this_) -> {
        var var36: Float;
        var var11: Bool;
        var var19: Bool;
        var cdInst: tool.Cooldown.CdInst;
        var var28: LevelMap;
        var collY2: Int;
        var var6: Bool = announced1001[0];
        if (!var6) {
            var bigStompSkill2: OldSkill = this.bigStompSkill;
            if (bigStompSkill2.chargeF > 0.0) {
                var36 = bigStompSkill2.framesToSec(bigStompSkill2.chargeF);
            } else {
                var36 = 0.0;
            }
            var11 = var36 <= 0.32;
        } else {
            var11 = false;
        }
        if (var11) {
            var var38: Array<Dynamic> = announced1001;
            var38[0] = true;
            this._level.fx.attackAnnounce(this);
        }
        var cd2: tool.Cooldown = this.cd;
        var var50: Float = 0.06 * this.cd.baseFps;
        if (cd2.fastCheck.exists(-1581252608)) {
            var19 = true;
        } else {
            var var55: Float = Math.ffloor(var50 * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(-1581252608);
            if (get2 == null || var55 >= get2.frames || !false) {
                if (var55 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var55;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(-1581252608, var55);
                        cd2.fastCheck.set(-1581252608, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            var19 = false;
        }
        if (!var19) {
            var pf: Platform = this.get_pf();
            var var82: Int = pf.left + pf.wid - 1 + 1;
            for (tcx in this.get_pf().left...var82) {
                if (this._level == null) {
                    var28 = null;
                } else {
                    var28 = this._level.map;
                }
                collY2 = this.get_pf().collY;
                if (tcx < 0 || tcx >= var28.wid || collY2 < 0 || collY2 >= var28.hei || var28.collisions[tcx + collY2 * var28.wid] & 1 != 0) {
                    this._level.fx.mushroomAnnounce((tcx + 0.5) * 24.0, this.get_pf().collY * 24, this_ * 1.5);
                }
            }
        }
        return;
    };
        this.bigStompSkill.dynOnExecute = (this_) -> {
        var var21: LevelMap;
        var var72: en.mob.boss.Collector;
        var cx2: Int;
        var var74: Int;
        var var75: en.mob.boss.Collector;
        var cy2: Int;
        var var76: Int;
        var var26: LevelMap;
        var var95: Int;
        var cy3: Int;
        var var112: Bool;
        var var122: LevelMap;
        var var125: en.mob.boss.Collector;
        var cx3: Int;
        var var127: Int;
        var var128: en.mob.boss.Collector;
        var cy4: Int;
        var var131: Int;
        var var151: LevelMap;
        var var156: Int;
        var cy5: Int;
        var var176: Bool;
        var o: tool.Team.TeamIterator;
        var o1: Entity;
        var var192: LevelMap;
        var var195: LevelMap;
        var o1Cx: Int;
        var var199: Int;
        var o1Yr: Float;
        var var219: LevelMap;
        var var16: Float;
        var var250: Bool;
        var var230: LevelMap;
        var var232: Int;
        var var233: Int;
        var delayer2: Delayer;
        var var50: (Void -> en.mob.boss.collector.CollectorBomb);
        var var52: (Void -> Void);
        var cdInst: tool.Cooldown.CdInst;
        var cd3: tool.Cooldown;
        var var311: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst3: tool.Cooldown.CdInst;
        var phase3: Int;
        var cd4: tool.Cooldown;
        var stepPhase12: Int;
        var var339: Float;
        var var351: Float;
        var get4: tool.Cooldown.CdInst;
        var cdInst4: tool.Cooldown.CdInst;
        var phase4: Int;
        var cd5: tool.Cooldown;
        var stepPhase22: Int;
        var var379: Float;
        var var391: Float;
        var get5: tool.Cooldown.CdInst;
        var cdInst5: tool.Cooldown.CdInst;
        var phase5: Int;
        var cd6: tool.Cooldown;
        var stepPhase32: Int;
        var var419: Float;
        var var431: Float;
        var get6: tool.Cooldown.CdInst;
        var cdInst6: tool.Cooldown.CdInst;
        var cd7: tool.Cooldown;
        var cd8: tool.Cooldown;
        var get7: tool.Cooldown.CdInst;
        var var460: Float;
        var var471: Float;
        var get8: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var var499: en.mob.boss.Collector;
        var currentSay2: Int;
        var randomSay2: Array<Dynamic>;
        this._level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_collector_stomp_release.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
        this._level.viewport.shakeS(0.0, 1.0, 1.0);
        for (i in 1...999) {
            if (this._level == null) {
                var21 = null;
            } else {
                var21 = this._level.map;
            }
            var72 = this;
            cx2 = var72.cx;
            var74 = var72.cx + i;
            var75 = this;
            cy2 = var75.cy;
            var76 = var75.cy + 1;
            if (var74 < 0 || var74 >= var21.wid || var76 < 0 || var76 >= var21.hei || var21.collisions[var74 + var76 * var21.wid] & 1 != 0) {
                if (this._level == null) {
                    var26 = null;
                } else {
                    var26 = this._level.map;
                }
                var95 = this.cx + i;
                cy3 = this.cy;
                var112 = !(var95 < 0 || var95 >= var26.wid || cy3 < 0 || cy3 >= var26.hei || var26.collisions[var95 + cy3 * var26.wid] & 1 != 0);
            } else {
                var112 = false;
            }
            if (!var112) {
                break;
            }
            this.addOrgue(this.cx + i, this.cy);
        }
        for (i in 0...999) {
            if (this._level == null) {
                var122 = null;
            } else {
                var122 = this._level.map;
            }
            var125 = this;
            cx3 = var125.cx;
            var127 = var125.cx - i;
            var128 = this;
            cy4 = var128.cy;
            var131 = var128.cy + 1;
            if (var127 < 0 || var127 >= var122.wid || var131 < 0 || var131 >= var122.hei || var122.collisions[var127 + var131 * var122.wid] & 1 != 0) {
                if (this._level == null) {
                    var151 = null;
                } else {
                    var151 = this._level.map;
                }
                var156 = this.cx - i;
                cy5 = this.cy;
                var176 = !(var156 < 0 || var156 >= var151.wid || cy5 < 0 || cy5 >= var151.hei || var151.collisions[var156 + cy5 * var151.wid] & 1 != 0);
            } else {
                var176 = false;
            }
            if (!var176) {
                break;
            }
            this.addOrgue(this.cx - i, this.cy);
        }
        if (this._team == null) {
            o = null;
        } else {
            var var185: tool.Team = this._team;
            o = var185.opponentsIterator.reset(var185);
        }
        while (o.hasNext()) {
            o1 = o.next();
            if (o1.get_pf() == this.get_pf()) {
                if (o1._level != null) {
                    if (o1._level == null) {
                        var192 = null;
                    } else {
                        var192 = o1._level.map;
                    }
                    if (var192 != null) {
                        if (o1._level == null) {
                            var195 = null;
                        } else {
                            var195 = o1._level.map;
                        }
                        o1Cx = o1.cx;
                        var199 = o1.cy + 1;
                        if (o1Cx < 0 || o1Cx >= var195.wid || var199 < 0 || var199 >= var195.hei || var195.collisions[o1Cx + var199 * var195.wid] & 1 != 0) {
                            o1Yr = o1.yr;
                            if (o1._level == null) {
                                var219 = null;
                            } else {
                                var219 = o1._level.map;
                            }
                            var16 = o1.xr;
                            var16 = var219.getGroundYr(o1.cx, o1.cy, o1.xr, o1.yr);
                            if (o1Yr >= var16 && o1.dy == 0.0) {
                                var250 = true;
                            } else {
                                if (!o1.ignoreSlopes && Math.abs(o1.dy) < 0.1) {
                                    if (o1._level == null) {
                                        var230 = null;
                                    } else {
                                        var230 = o1._level.map;
                                    }
                                    var232 = o1.cx;
                                    var233 = o1.cy;
                                    var250 = var232 >= 0 && var232 < var230.wid && var233 >= 0 && var233 < var230.hei && var230.collisions[var232 + var233 * var230.wid] & 512 != 0;
                                } else {
                                    var250 = false;
                                }
                            }
                        } else {
                            if (!o1.ignoreSlopes && Math.abs(o1.dy) < 0.1) {
                                if (o1._level == null) {
                                    var230 = null;
                                } else {
                                    var230 = o1._level.map;
                                }
                                var232 = o1.cx;
                                var233 = o1.cy;
                                var250 = var232 >= 0 && var232 < var230.wid && var233 >= 0 && var233 < var230.hei && var230.collisions[var232 + var233 * var230.wid] & 512 != 0;
                            } else {
                                var250 = false;
                            }
                        }
                    } else {
                        var250 = false;
                    }
                } else {
                    var250 = false;
                }
            } else {
                var250 = false;
            }
            if (var250) {
                var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromCollector(this, inf.power, null);
                a.addTag(7);
                a.addTag(9);
                a.addTag(14);
                tool.atk.AttackUtils.hit(a, o1);
                if (a.isSuccess()) {
                    o1.setAffectS(8, 1.0, 0.0, null);
                }
            }
        }
        var var264: Int = cast(inf.props.count, Int) + 2;
        for (i in 1...var264) {
            delayer2 = this.delayer;
            var50 = () -> {
        var var1: Room;
        var var4: LevelMap;
        var var50: LevelMap;
        if (this._level == null) {
            var1 = null;
        } else {
            if (this._level == null) {
                var4 = null;
            } else {
                var4 = this._level.map;
            }
            var1 = var4.getRoomAt(this.cx, this.cy);
        }
        var var30: Float = this.battleZone.width / (cast(inf.props.count, Int) + 1);
        var var47: Int = var1.x + this.battleZone.cx + Std.int(var30) * i + Std.random(3) * (Std.random(2) * 2 - 1);
        if (this._level == null) {
            var50 = null;
        } else {
            var50 = this._level.map;
        }
        var ceilY: Int = var50.getCeilY(this.cx, this.cy, null, null);
        var collectorBomb: en.mob.boss.collector.CollectorBomb = new en.mob.boss.collector.CollectorBomb(this, var47, ceilY);
        collectorBomb.init();
        return collectorBomb;
        };
            var52 = var50;
            delayer2.addS(null, var52, Math.random() * 1.5);
        }
        var phase2: Int = this.phase;
        if (phase2 == 4) {
            var cd2: tool.Cooldown = this.cd;
            var var281: Float = Math.ffloor(this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(528482304);
            if (get2 == null || var281 >= get2.frames || !false) {
                if (var281 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var281;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(528482304, var281);
                        cd2.fastCheck.set(528482304, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
        } else {
            var numAtkBeforePause2: Int = this.numAtkBeforePause;
            if (numAtkBeforePause2 > 0) {
                cd3 = this.cd;
                var311 = Math.ffloor(1.5 * this.cd.baseFps * 1000.0) / 1000.0;
                get3 = cd3.fastCheck.get(528482304);
                if (get3 == null || var311 >= get3.frames || !false) {
                    if (var311 <= 0.0 && get3 != null) {
                        if (get3 != null) {
                            cd3.cdList.remove(get3);
                            get3.frames = 0.0;
                            cd3.fastCheck.remove(get3.k);
                        }
                    } else {
                        if (get3 != null) {
                            get3.frames = var311;
                        } else {
                            cdInst3 = new tool.Cooldown.CdInst(528482304, var311);
                            cd3.fastCheck.set(528482304, cdInst3);
                            cd3.cdList.push(cdInst3);
                        }
                    }
                }
            } else {
                phase3 = this.phase;
                if (phase3 == 1) {
                    cd4 = this.cd;
                    stepPhase12 = this.stepPhase1;
                    if (stepPhase12 == 1) {
                        var339 = 4.0;
                    } else {
                        var339 = (this.stepPhase1 == 2 ? 3.0 : 2.0);
                    }
                    var351 = Math.ffloor(var339 * this.cd.baseFps * 1000.0) / 1000.0;
                    get4 = cd4.fastCheck.get(528482304);
                    if (get4 == null || var351 >= get4.frames || !false) {
                        if (var351 <= 0.0 && get4 != null) {
                            if (get4 != null) {
                                cd4.cdList.remove(get4);
                                get4.frames = 0.0;
                                cd4.fastCheck.remove(get4.k);
                            }
                        } else {
                            if (get4 != null) {
                                get4.frames = var351;
                            } else {
                                cdInst4 = new tool.Cooldown.CdInst(528482304, var351);
                                cd4.fastCheck.set(528482304, cdInst4);
                                cd4.cdList.push(cdInst4);
                            }
                        }
                    }
                } else {
                    phase4 = this.phase;
                    if (phase4 == 2) {
                        cd5 = this.cd;
                        stepPhase22 = this.stepPhase2;
                        if (stepPhase22 == 1) {
                            var379 = 4.0;
                        } else {
                            var379 = (this.stepPhase2 == 2 ? 3.0 : 2.0);
                        }
                        var391 = Math.ffloor(var379 * this.cd.baseFps * 1000.0) / 1000.0;
                        get5 = cd5.fastCheck.get(528482304);
                        if (get5 == null || var391 >= get5.frames || !false) {
                            if (var391 <= 0.0 && get5 != null) {
                                if (get5 != null) {
                                    cd5.cdList.remove(get5);
                                    get5.frames = 0.0;
                                    cd5.fastCheck.remove(get5.k);
                                }
                            } else {
                                if (get5 != null) {
                                    get5.frames = var391;
                                } else {
                                    cdInst5 = new tool.Cooldown.CdInst(528482304, var391);
                                    cd5.fastCheck.set(528482304, cdInst5);
                                    cd5.cdList.push(cdInst5);
                                }
                            }
                        }
                    } else {
                        phase5 = this.phase;
                        if (phase5 == 3) {
                            cd6 = this.cd;
                            stepPhase32 = this.stepPhase3;
                            if (stepPhase32 == 1) {
                                var419 = 4.0;
                            } else {
                                var419 = (this.stepPhase3 == 2 ? 3.0 : 2.0);
                            }
                            var431 = Math.ffloor(var419 * this.cd.baseFps * 1000.0) / 1000.0;
                            get6 = cd6.fastCheck.get(528482304);
                            if (get6 == null || var431 >= get6.frames || !false) {
                                if (var431 <= 0.0 && get6 != null) {
                                    if (get6 != null) {
                                        cd6.cdList.remove(get6);
                                        get6.frames = 0.0;
                                        cd6.fastCheck.remove(get6.k);
                                    }
                                } else {
                                    if (get6 != null) {
                                        get6.frames = var431;
                                    } else {
                                        cdInst6 = new tool.Cooldown.CdInst(528482304, var431);
                                        cd6.fastCheck.set(528482304, cdInst6);
                                        cd6.cdList.push(cdInst6);
                                    }
                                }
                            }
                        }
                    }
                }
                cd7 = this.cd;
                cd8 = this.cd;
                get7 = this.cd.fastCheck.get(528482304);
                if (get7 == null) {
                    var460 = 0.0;
                } else {
                    var460 = get7.frames;
                }
                var471 = Math.ffloor(var460 / this.cd.baseFps * cd8.baseFps * 1000.0) / 1000.0;
                get8 = cd7.fastCheck.get(31457280);
                if (get8 == null || var471 >= get8.frames || !false) {
                    if (var471 <= 0.0 && get8 != null) {
                        if (get8 != null) {
                            cd7.cdList.remove(get8);
                            get8.frames = 0.0;
                            cd7.fastCheck.remove(get8.k);
                        }
                    } else {
                        if (get8 != null) {
                            get8.frames = var471;
                        } else {
                            cdInst2 = new tool.Cooldown.CdInst(31457280, var471);
                            cd7.fastCheck.set(31457280, cdInst2);
                            cd7.cdList.push(cdInst2);
                        }
                    }
                }
                this.say(this.randomSay[this.currentSay], null, null, null);
                var499 = this;
                var499.currentSay++;
                currentSay2 = this.currentSay;
                randomSay2 = this.randomSay;
                if (currentSay2 >= randomSay2.length) {
                    this.currentSay = 0;
                }
                this.numAtkBeforePause = (this.phase == 3 ? 2 : 3);
            }
        }
        this.lockAiS(inf.lockAiAfter);
        return;
    };
        this.bigStompSkill.dynOnInterrupt = function(_arg: Float) {
        var cdInst: tool.Cooldown.CdInst;
        var arg0Cd2: tool.Cooldown;
        var var56: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst3: tool.Cooldown.CdInst;
        var arg0Cd3: tool.Cooldown;
        var var87: Float;
        var get4: tool.Cooldown.CdInst;
        var cdInst4: tool.Cooldown.CdInst;
        var arg0Cd4: tool.Cooldown;
        var var122: Float;
        var get5: tool.Cooldown.CdInst;
        var cdInst5: tool.Cooldown.CdInst;
        var arg0Cd5: tool.Cooldown;
        var var157: Float;
        var get6: tool.Cooldown.CdInst;
        var cdInst6: tool.Cooldown.CdInst;
        var arg0Cd6: tool.Cooldown;
        var var192: Float;
        var get7: tool.Cooldown.CdInst;
        var cdInst7: tool.Cooldown.CdInst;
        var arg0Cd7: tool.Cooldown;
        var arg0Cd8: tool.Cooldown;
        var get8: tool.Cooldown.CdInst;
        var var218: Float;
        var var228: Float;
        var get9: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var arg0CurrentSay: Int;
        var var4: Null<Float> = cast 1;
        if (var4 == null) {
            var4 = cast -1;
        }
        if (cast(var4, Float) >= 0.0) {
            var arg0Cd: tool.Cooldown = this.cd;
            var var34: Float = Math.ffloor(cast(var4, Float) * this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = arg0Cd.fastCheck.get(528482304);
            if (get2 == null || var34 >= get2.frames || !false) {
                if (var34 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        arg0Cd.cdList.remove(get2);
                        get2.frames = 0.0;
                        arg0Cd.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var34;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(528482304, var34);
                        arg0Cd.fastCheck.set(528482304, cdInst);
                        arg0Cd.cdList.push(cdInst);
                    }
                }
            }
        } else {
            if (this.phase == 4) {
                arg0Cd2 = this.cd;
                var56 = Math.ffloor(this.cd.baseFps * 1000.0) / 1000.0;
                get3 = arg0Cd2.fastCheck.get(528482304);
                if (get3 == null || var56 >= get3.frames || !false) {
                    if (var56 <= 0.0 && get3 != null) {
                        if (get3 != null) {
                            arg0Cd2.cdList.remove(get3);
                            get3.frames = 0.0;
                            arg0Cd2.fastCheck.remove(get3.k);
                        }
                    } else {
                        if (get3 != null) {
                            get3.frames = var56;
                        } else {
                            cdInst3 = new tool.Cooldown.CdInst(528482304, var56);
                            arg0Cd2.fastCheck.set(528482304, cdInst3);
                            arg0Cd2.cdList.push(cdInst3);
                        }
                    }
                }
            } else {
                if (this.numAtkBeforePause > 0) {
                    arg0Cd3 = this.cd;
                    var87 = Math.ffloor(1.5 * this.cd.baseFps * 1000.0) / 1000.0;
                    get4 = arg0Cd3.fastCheck.get(528482304);
                    if (get4 == null || var87 >= get4.frames || !false) {
                        if (var87 <= 0.0 && get4 != null) {
                            if (get4 != null) {
                                arg0Cd3.cdList.remove(get4);
                                get4.frames = 0.0;
                                arg0Cd3.fastCheck.remove(get4.k);
                            }
                        } else {
                            if (get4 != null) {
                                get4.frames = var87;
                            } else {
                                cdInst4 = new tool.Cooldown.CdInst(528482304, var87);
                                arg0Cd3.fastCheck.set(528482304, cdInst4);
                                arg0Cd3.cdList.push(cdInst4);
                            }
                        }
                    }
                } else {
                    if (this.phase == 1) {
                        arg0Cd4 = this.cd;
                        var122 = Math.ffloor((this.stepPhase1 == 1 ? 4.0 : (this.stepPhase1 == 2 ? 3.0 : 2.0)) * this.cd.baseFps * 1000.0) / 1000.0;
                        get5 = arg0Cd4.fastCheck.get(528482304);
                        if (get5 == null || var122 >= get5.frames || !false) {
                            if (var122 <= 0.0 && get5 != null) {
                                if (get5 != null) {
                                    arg0Cd4.cdList.remove(get5);
                                    get5.frames = 0.0;
                                    arg0Cd4.fastCheck.remove(get5.k);
                                }
                            } else {
                                if (get5 != null) {
                                    get5.frames = var122;
                                } else {
                                    cdInst5 = new tool.Cooldown.CdInst(528482304, var122);
                                    arg0Cd4.fastCheck.set(528482304, cdInst5);
                                    arg0Cd4.cdList.push(cdInst5);
                                }
                            }
                        }
                    } else {
                        if (this.phase == 2) {
                            arg0Cd5 = this.cd;
                            var157 = Math.ffloor((this.stepPhase2 == 1 ? 4.0 : (this.stepPhase2 == 2 ? 3.0 : 2.0)) * this.cd.baseFps * 1000.0) / 1000.0;
                            get6 = arg0Cd5.fastCheck.get(528482304);
                            if (get6 == null || var157 >= get6.frames || !false) {
                                if (var157 <= 0.0 && get6 != null) {
                                    if (get6 != null) {
                                        arg0Cd5.cdList.remove(get6);
                                        get6.frames = 0.0;
                                        arg0Cd5.fastCheck.remove(get6.k);
                                    }
                                } else {
                                    if (get6 != null) {
                                        get6.frames = var157;
                                    } else {
                                        cdInst6 = new tool.Cooldown.CdInst(528482304, var157);
                                        arg0Cd5.fastCheck.set(528482304, cdInst6);
                                        arg0Cd5.cdList.push(cdInst6);
                                    }
                                }
                            }
                        } else {
                            if (this.phase == 3) {
                                arg0Cd6 = this.cd;
                                var192 = Math.ffloor((this.stepPhase3 == 1 ? 4.0 : (this.stepPhase3 == 2 ? 3.0 : 2.0)) * this.cd.baseFps * 1000.0) / 1000.0;
                                get7 = arg0Cd6.fastCheck.get(528482304);
                                if (get7 == null || var192 >= get7.frames || !false) {
                                    if (var192 <= 0.0 && get7 != null) {
                                        if (get7 != null) {
                                            arg0Cd6.cdList.remove(get7);
                                            get7.frames = 0.0;
                                            arg0Cd6.fastCheck.remove(get7.k);
                                        }
                                    } else {
                                        if (get7 != null) {
                                            get7.frames = var192;
                                        } else {
                                            cdInst7 = new tool.Cooldown.CdInst(528482304, var192);
                                            arg0Cd6.fastCheck.set(528482304, cdInst7);
                                            arg0Cd6.cdList.push(cdInst7);
                                        }
                                    }
                                }
                            }
                        }
                    }
                    arg0Cd7 = this.cd;
                    arg0Cd8 = this.cd;
                    get8 = this.cd.fastCheck.get(528482304);
                    if (get8 == null) {
                        var218 = 0.0;
                    } else {
                        var218 = get8.frames;
                    }
                    var228 = Math.ffloor(var218 / this.cd.baseFps * arg0Cd8.baseFps * 1000.0) / 1000.0;
                    get9 = arg0Cd7.fastCheck.get(31457280);
                    if (get9 == null || var228 >= get9.frames || !false) {
                        if (var228 <= 0.0 && get9 != null) {
                            if (get9 != null) {
                                arg0Cd7.cdList.remove(get9);
                                get9.frames = 0.0;
                                arg0Cd7.fastCheck.remove(get9.k);
                            }
                        } else {
                            if (get9 != null) {
                                get9.frames = var228;
                            } else {
                                cdInst2 = new tool.Cooldown.CdInst(31457280, var228);
                                arg0Cd7.fastCheck.set(31457280, cdInst2);
                                arg0Cd7.cdList.push(cdInst2);
                            }
                        }
                    }
                    this.say(this.randomSay[this.currentSay], null, null, null);
                    this.currentSay++;
                    arg0CurrentSay = this.currentSay;
                    if (arg0CurrentSay >= this.randomSay.length) {
                        this.currentSay = 0;
                    }
                    this.numAtkBeforePause = (this.phase == 3 ? 2 : 3);
                }
            }
        }
        this.hasBeenInterrupted = true;
    };
        var inf1: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("smallDash");
        this.smallDashArea = new tool.Area(96.0, cast 72);
        this.smallDashArea.setRelativePos(this, this.smallDashArea.widPx * 0.5 + 48.0, 24.0);
        var announced1: Array<Dynamic> = [false];
        this.smallDashSkill = super.createOldSkill("smallDash", null);
        this.smallDashSkill.setTimers(inf1.charge, inf1.coolDown, null);
        this.smallDashSkill.useSoundsFromMob(inf1);
        this.smallDashSkill.hitFrame = inf1.hitFrame;
        this.smallDashSkill.dynOnChargeStart = () -> {
        var var23: Float;
        var var55: Int;
        var pf: Platform;
        this.smallDashSkill.playChargeSfx(null, null, false, 0.0, null);
        var var9: Array<Dynamic> = announced1;
        var9[0] = false;
        this.spr.get_anim().play("dashLoad", null, null).loop(null);
        var var41: en.mob.boss.Collector = this;
        var41.curSmallDash--;
        this.lookAt(this.nemesisTarget);
        var dir2: Int = this.dir;
        if (this.get_pf() == null) {
            var23 = 0.0;
        } else {
            var var52: Float = this.cx + this.xr;
            if (dir2 == -1) {
                var55 = this.get_pf().left;
            } else {
                pf = this.get_pf();
                var55 = pf.left + pf.wid - 1 + 1;
            }
            var var63: Float = var52 - var55;
            var23 = (var63 < 0.0 ? -var63 : var63);
        }
        if (cast(inf1.props.distance, Float) * 0.5 >= var23) {
            var var73: Int = (-this.dir >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != var73) {
                this.onDirChange(var73);
            }
            this.dir = var73;
        }
        this.get_mvWalk().cancelJump();
        this.cancelVelocities();
        if (this.cd.fastCheck.exists(-1579155456)) {
            var cd2: tool.Cooldown = this.cd;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(-1579155456);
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
        var var17: Float;
        var var11: Bool;
        var var6: Bool = announced1[0];
        if (!var6) {
            var smallDashSkill2: OldSkill = this.smallDashSkill;
            if (smallDashSkill2.chargeF > 0.0) {
                var17 = smallDashSkill2.framesToSec(smallDashSkill2.chargeF);
            } else {
                var17 = 0.0;
            }
            var11 = var17 <= 0.32;
        } else {
            var11 = false;
        }
        if (var11) {
            var var19: Array<Dynamic> = announced1;
            var19[0] = true;
            this._level.fx.attackAnnounce(this);
        }
        return;
    };
        this.smallDashSkill.dynOnExecute = function(r: Float) {
        var cdInst: tool.Cooldown.CdInst;
        var var77: Float;
        var cdInst2: tool.Cooldown.CdInst;
        this.smallDashSkill.playReleaseSfx(null, null, false, 0.0, null);
        var p: HParticle = this._level.fx.playDynamicAtlasAnim(this.sbFx, DynamicLoadAtlas.FxCollector, "fxCollectorDash", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir);
        this._level.fx.attachToEntity(p, this, null, null);
        this.spr.get_anim().stopWithStateAnims();
        var arg0Cd: tool.Cooldown = this.cd;
        var var57: Float = Math.ffloor(0.4 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = arg0Cd.fastCheck.get(27262976);
        if (get2 == null || var57 >= get2.frames || !false) {
            if (var57 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    arg0Cd.cdList.remove(get2);
                    get2.frames = 0.0;
                    arg0Cd.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var57;
                } else {
                    cdInst = new tool.Cooldown.CdInst(27262976, var57);
                    arg0Cd.fastCheck.set(27262976, cdInst);
                    arg0Cd.cdList.push(cdInst);
                }
            }
        }
        var arg0Cd2: tool.Cooldown = this.cd;
        var arg0Cd3: tool.Cooldown = this.cd;
        var get3: tool.Cooldown.CdInst = this.cd.fastCheck.get(27262976);
        if (get3 == null) {
            var77 = 0.0;
        } else {
            var77 = get3.frames;
        }
        var var87: Float = Math.ffloor(var77 / this.cd.baseFps * arg0Cd3.baseFps * 1000.0) / 1000.0;
        var get4: tool.Cooldown.CdInst = arg0Cd2.fastCheck.get(-1577058304);
        if (get4 == null || var87 >= get4.frames || !false) {
            if (var87 <= 0.0 && get4 != null) {
                if (get4 != null) {
                    arg0Cd2.cdList.remove(get4);
                    get4.frames = 0.0;
                    arg0Cd2.fastCheck.remove(get4.k);
                }
            } else {
                if (get4 != null) {
                    get4.frames = var87;
                } else {
                    cdInst2 = new tool.Cooldown.CdInst(-1577058304, var87);
                    arg0Cd2.fastCheck.set(-1577058304, cdInst2);
                    arg0Cd2.cdList.push(cdInst2);
                }
            }
        }
        this.bump(this.dir * 1.5, 0.0, true);
        this.checkDashHit();
    };
        this.smallDashSkill.dynOnInterrupt = (r) -> this.endDashPhase(true);
        var inf2: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("spin");
        this.spinArea = new tool.Area(inf2.radius * 24.0 * 2.0, this.hei);
        this.spinArea.setRelativePos(this, 0.0, 0.0);
        this.spinSkill = super.createOldSkill("throwBomb", null);
        this.spinSkill.useSoundsFromMob(inf2);
        this.spinSkill.setTimers(inf2.charge, inf2.coolDown, null);
        this.spinSkill.hitFrame = inf2.hitFrame;
        this.spinSkill.dynOnChargeStart = function() {
        this.spr.get_anim().play("idleSpinLoad", null, null);
        this.spinSkill.playChargeSfx(null, null, false, 0.0, null);
        this.lookAt(this.aTarget);
        this.spinSpeed = 0.0;
    };
        this.spinSkill.dynOnExecute = (__anon_29089).bind(__ClosureCtx_14545.Ctx(this, inf2), _);
        this.spinSkill.dynOnInterrupt = function(_arg: Float) {
        var cdInst: tool.Cooldown.CdInst;
        var arg0Cd2: tool.Cooldown;
        var var56: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst3: tool.Cooldown.CdInst;
        var arg0Cd3: tool.Cooldown;
        var var87: Float;
        var get4: tool.Cooldown.CdInst;
        var cdInst4: tool.Cooldown.CdInst;
        var arg0Cd4: tool.Cooldown;
        var var122: Float;
        var get5: tool.Cooldown.CdInst;
        var cdInst5: tool.Cooldown.CdInst;
        var arg0Cd5: tool.Cooldown;
        var var157: Float;
        var get6: tool.Cooldown.CdInst;
        var cdInst6: tool.Cooldown.CdInst;
        var arg0Cd6: tool.Cooldown;
        var var192: Float;
        var get7: tool.Cooldown.CdInst;
        var cdInst7: tool.Cooldown.CdInst;
        var arg0Cd7: tool.Cooldown;
        var arg0Cd8: tool.Cooldown;
        var get8: tool.Cooldown.CdInst;
        var var218: Float;
        var var228: Float;
        var get9: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var arg0CurrentSay: Int;
        var var4: Null<Float> = cast 1;
        if (var4 == null) {
            var4 = cast -1;
        }
        if (cast(var4, Float) >= 0.0) {
            var arg0Cd: tool.Cooldown = this.cd;
            var var34: Float = Math.ffloor(cast(var4, Float) * this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = arg0Cd.fastCheck.get(528482304);
            if (get2 == null || var34 >= get2.frames || !false) {
                if (var34 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        arg0Cd.cdList.remove(get2);
                        get2.frames = 0.0;
                        arg0Cd.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var34;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(528482304, var34);
                        arg0Cd.fastCheck.set(528482304, cdInst);
                        arg0Cd.cdList.push(cdInst);
                    }
                }
            }
        } else {
            if (this.phase == 4) {
                arg0Cd2 = this.cd;
                var56 = Math.ffloor(this.cd.baseFps * 1000.0) / 1000.0;
                get3 = arg0Cd2.fastCheck.get(528482304);
                if (get3 == null || var56 >= get3.frames || !false) {
                    if (var56 <= 0.0 && get3 != null) {
                        if (get3 != null) {
                            arg0Cd2.cdList.remove(get3);
                            get3.frames = 0.0;
                            arg0Cd2.fastCheck.remove(get3.k);
                        }
                    } else {
                        if (get3 != null) {
                            get3.frames = var56;
                        } else {
                            cdInst3 = new tool.Cooldown.CdInst(528482304, var56);
                            arg0Cd2.fastCheck.set(528482304, cdInst3);
                            arg0Cd2.cdList.push(cdInst3);
                        }
                    }
                }
            } else {
                if (this.numAtkBeforePause > 0) {
                    arg0Cd3 = this.cd;
                    var87 = Math.ffloor(1.5 * this.cd.baseFps * 1000.0) / 1000.0;
                    get4 = arg0Cd3.fastCheck.get(528482304);
                    if (get4 == null || var87 >= get4.frames || !false) {
                        if (var87 <= 0.0 && get4 != null) {
                            if (get4 != null) {
                                arg0Cd3.cdList.remove(get4);
                                get4.frames = 0.0;
                                arg0Cd3.fastCheck.remove(get4.k);
                            }
                        } else {
                            if (get4 != null) {
                                get4.frames = var87;
                            } else {
                                cdInst4 = new tool.Cooldown.CdInst(528482304, var87);
                                arg0Cd3.fastCheck.set(528482304, cdInst4);
                                arg0Cd3.cdList.push(cdInst4);
                            }
                        }
                    }
                } else {
                    if (this.phase == 1) {
                        arg0Cd4 = this.cd;
                        var122 = Math.ffloor((this.stepPhase1 == 1 ? 4.0 : (this.stepPhase1 == 2 ? 3.0 : 2.0)) * this.cd.baseFps * 1000.0) / 1000.0;
                        get5 = arg0Cd4.fastCheck.get(528482304);
                        if (get5 == null || var122 >= get5.frames || !false) {
                            if (var122 <= 0.0 && get5 != null) {
                                if (get5 != null) {
                                    arg0Cd4.cdList.remove(get5);
                                    get5.frames = 0.0;
                                    arg0Cd4.fastCheck.remove(get5.k);
                                }
                            } else {
                                if (get5 != null) {
                                    get5.frames = var122;
                                } else {
                                    cdInst5 = new tool.Cooldown.CdInst(528482304, var122);
                                    arg0Cd4.fastCheck.set(528482304, cdInst5);
                                    arg0Cd4.cdList.push(cdInst5);
                                }
                            }
                        }
                    } else {
                        if (this.phase == 2) {
                            arg0Cd5 = this.cd;
                            var157 = Math.ffloor((this.stepPhase2 == 1 ? 4.0 : (this.stepPhase2 == 2 ? 3.0 : 2.0)) * this.cd.baseFps * 1000.0) / 1000.0;
                            get6 = arg0Cd5.fastCheck.get(528482304);
                            if (get6 == null || var157 >= get6.frames || !false) {
                                if (var157 <= 0.0 && get6 != null) {
                                    if (get6 != null) {
                                        arg0Cd5.cdList.remove(get6);
                                        get6.frames = 0.0;
                                        arg0Cd5.fastCheck.remove(get6.k);
                                    }
                                } else {
                                    if (get6 != null) {
                                        get6.frames = var157;
                                    } else {
                                        cdInst6 = new tool.Cooldown.CdInst(528482304, var157);
                                        arg0Cd5.fastCheck.set(528482304, cdInst6);
                                        arg0Cd5.cdList.push(cdInst6);
                                    }
                                }
                            }
                        } else {
                            if (this.phase == 3) {
                                arg0Cd6 = this.cd;
                                var192 = Math.ffloor((this.stepPhase3 == 1 ? 4.0 : (this.stepPhase3 == 2 ? 3.0 : 2.0)) * this.cd.baseFps * 1000.0) / 1000.0;
                                get7 = arg0Cd6.fastCheck.get(528482304);
                                if (get7 == null || var192 >= get7.frames || !false) {
                                    if (var192 <= 0.0 && get7 != null) {
                                        if (get7 != null) {
                                            arg0Cd6.cdList.remove(get7);
                                            get7.frames = 0.0;
                                            arg0Cd6.fastCheck.remove(get7.k);
                                        }
                                    } else {
                                        if (get7 != null) {
                                            get7.frames = var192;
                                        } else {
                                            cdInst7 = new tool.Cooldown.CdInst(528482304, var192);
                                            arg0Cd6.fastCheck.set(528482304, cdInst7);
                                            arg0Cd6.cdList.push(cdInst7);
                                        }
                                    }
                                }
                            }
                        }
                    }
                    arg0Cd7 = this.cd;
                    arg0Cd8 = this.cd;
                    get8 = this.cd.fastCheck.get(528482304);
                    if (get8 == null) {
                        var218 = 0.0;
                    } else {
                        var218 = get8.frames;
                    }
                    var228 = Math.ffloor(var218 / this.cd.baseFps * arg0Cd8.baseFps * 1000.0) / 1000.0;
                    get9 = arg0Cd7.fastCheck.get(31457280);
                    if (get9 == null || var228 >= get9.frames || !false) {
                        if (var228 <= 0.0 && get9 != null) {
                            if (get9 != null) {
                                arg0Cd7.cdList.remove(get9);
                                get9.frames = 0.0;
                                arg0Cd7.fastCheck.remove(get9.k);
                            }
                        } else {
                            if (get9 != null) {
                                get9.frames = var228;
                            } else {
                                cdInst2 = new tool.Cooldown.CdInst(31457280, var228);
                                arg0Cd7.fastCheck.set(31457280, cdInst2);
                                arg0Cd7.cdList.push(cdInst2);
                            }
                        }
                    }
                    this.say(this.randomSay[this.currentSay], null, null, null);
                    this.currentSay++;
                    arg0CurrentSay = this.currentSay;
                    if (arg0CurrentSay >= this.randomSay.length) {
                        this.currentSay = 0;
                    }
                    this.numAtkBeforePause = (this.phase == 3 ? 2 : 3);
                }
            }
        }
        this.hasBeenInterrupted = true;
    };
        var inf3: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("laserBeam");
        this.laserBeamArea = new tool.Area(48.0 * inf3.radius, 24.0 * cast(inf3.props.height, Float));
        this.laserBeamArea.setRelativePos(this, 0.0, this.laserBeamArea.heiPx * 0.5 + 24.0);
        var announced2: Array<Dynamic> = [false];
        this.laserBeamSkill = super.createOldSkill("laserBeam", null);
        this.laserBeamSkill.useMobSkillInfos(inf3, 1.0);
        this.laserBeamSkill.dynOnChargeStart = () -> {
        this.laserBeamSkill.playChargeSfx(null, null, false, 0.0, null);
        var var9: Array<Dynamic> = announced2;
        var9[0] = false;
        var var15: en.mob.boss.Collector = this;
        var15.curLaser--;
        return;
    };
        this.laserBeamSkill.dynOnCharging = (announced) -> {
        var var34: Float;
        var var11: Bool;
        var var19: Bool;
        var cdInst: tool.Cooldown.CdInst;
        var var76: Float;
        var relativeTo2: Entity;
        var var90: Float;
        var relativeTo3: Entity;
        var relativeTo4: Entity;
        var var30: LevelMap;
        var var6: Bool = announced2[0];
        if (!var6) {
            var laserBeamSkill2: OldSkill = this.laserBeamSkill;
            if (laserBeamSkill2.chargeF > 0.0) {
                var34 = laserBeamSkill2.framesToSec(laserBeamSkill2.chargeF);
            } else {
                var34 = 0.0;
            }
            var11 = var34 <= 0.32;
        } else {
            var11 = false;
        }
        if (var11) {
            var var36: Array<Dynamic> = announced2;
            var36[0] = true;
            this._level.fx.attackAnnounce(this);
        }
        var cd2: tool.Cooldown = this.cd;
        var var48: Float = 0.01 * this.cd.baseFps;
        if (cd2.fastCheck.exists(-1572864000)) {
            var19 = true;
        } else {
            var var53: Float = Math.ffloor(var48 * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(-1572864000);
            if (get2 == null || var53 >= get2.frames || !false) {
                if (var53 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var53;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(-1572864000, var53);
                        cd2.fastCheck.set(-1572864000, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            var19 = false;
        }
        if (!var19) {
            var fx2: Fx = this._level.fx;
            var laserBeamArea2: tool.Area = this.laserBeamArea;
            if (laserBeamArea2.relativeTo == null) {
                var76 = laserBeamArea2.x;
            } else {
                relativeTo2 = laserBeamArea2.relativeTo;
                var76 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + laserBeamArea2.x * laserBeamArea2.relativeTo.dir;
            }
            var laserBeamArea3: tool.Area = this.laserBeamArea;
            if (laserBeamArea3.relativeTo == null) {
                var90 = laserBeamArea3.y;
            } else {
                if (laserBeamArea3.relativeTo.affects[0].length > 0) {
                    relativeTo3 = laserBeamArea3.relativeTo;
                    var90 = (relativeTo3.cy + relativeTo3.yr) * 24.0 - laserBeamArea3.relativeTo.hei * 0.5 + laserBeamArea3.y;
                } else {
                    relativeTo4 = laserBeamArea3.relativeTo;
                    var90 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - relativeTo4.hei * 0.5 + laserBeamArea3.y;
                }
            }
            var var127: Float = var90 - laserBeamArea3.heiPx * 0.5;
            var var133: Float = this.cx + this.xr;
            if (this._level == null) {
                var30 = null;
            } else {
                var30 = this._level.map;
            }
            var groundY: Int = var30.getGroundY(this.cx, this.cy);
            fx2.collectorChargeLaserBeam(this, var76, var127, var133 * 24.0, (groundY + 1) * 24, 14477078, 16733440);
        }
        return;
    };
        this.laserBeamSkill.dynOnAttackAnim = function() {
        var p: HParticle = this._level.fx.playDynamicAtlasAnim(this.sbFx, DynamicLoadAtlas.FxCollector, "fxLaserBeam", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, false, 90, 1.0, this.laserBeamSkill.getCastSpeed());
        this.spr.get_anim().play("laserBeam", null, null).stopOnLastFrame();
        this._level.fx.attachToEntity(p, this, null, null);
    };
        this.laserBeamSkill.dynOnExecute = (inf) -> {
        var cdInst: tool.Cooldown.CdInst;
        var o: tool.Team.TeamIterator;
        var o1: Entity;
        var var87: Float;
        var relativeTo2: Entity;
        var var116: Float;
        var relativeTo3: Entity;
        var var42: Bool;
        var var147: Float;
        var relativeTo4: Entity;
        var relativeTo5: Entity;
        var var45: Bool;
        var var206: Float;
        var relativeTo6: Entity;
        var relativeTo7: Entity;
        var var84: Bool;
        var var268: Float;
        var relativeTo8: Entity;
        var var294: Float;
        var relativeTo9: Entity;
        var var319: Bool;
        var var321: Float;
        var relativeTo10: Entity;
        var relativeTo11: Entity;
        var var374: Bool;
        var var376: Float;
        var relativeTo12: Entity;
        var relativeTo13: Entity;
        var var434: Float;
        var relativeTo14: Entity;
        var var450: Float;
        var relativeTo15: Entity;
        var relativeTo16: Entity;
        var var492: Float;
        var var502: Float;
        var var530: Float;
        var relativeTo17: Entity;
        var var560: Float;
        var relativeTo18: Entity;
        var var588: Bool;
        var var591: Float;
        var relativeTo19: Entity;
        var relativeTo20: Entity;
        var var646: Bool;
        var var649: Float;
        var relativeTo21: Entity;
        var relativeTo22: Entity;
        this.laserBeamSkill.playReleaseSfx(null, null, false, 0.0, null);
        var cd2: tool.Cooldown = this.cd;
        var var57: Float = Math.ffloor(cast(inf3.props.duration, Float) * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(23068672);
        if (get2 == null || var57 >= get2.frames || !false) {
            if (var57 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var57;
                } else {
                    cdInst = new tool.Cooldown.CdInst(23068672, var57);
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
            var var76: tool.Team = this._team;
            o = var76.opponentsIterator.reset(var76);
        }
        while (o.hasNext()) {
            o1 = o.next();
            var laserBeamArea2: tool.Area = this.laserBeamArea;
            if (o1.life > 0 && !o1.destroyed) {
                if (o1.useRectHitbox) {
                    if (laserBeamArea2.isCircle) {
                        if (laserBeamArea2.relativeTo == null) {
                            var87 = laserBeamArea2.x;
                        } else {
                            relativeTo2 = laserBeamArea2.relativeTo;
                            var87 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + laserBeamArea2.x * laserBeamArea2.relativeTo.dir;
                        }
                        if (var87 >= (o1.cx + o1.xr) * 24.0 - o1.radius - laserBeamArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                            if (laserBeamArea2.relativeTo == null) {
                                var116 = laserBeamArea2.x;
                            } else {
                                relativeTo3 = laserBeamArea2.relativeTo;
                                var116 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + laserBeamArea2.x * laserBeamArea2.relativeTo.dir;
                            }
                            var42 = var116 < (o1.cx + o1.xr) * 24.0 + o1.radius + laserBeamArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var42 = false;
                        }
                        if (var42) {
                            if (laserBeamArea2.relativeTo == null) {
                                var147 = laserBeamArea2.y;
                            } else {
                                if (laserBeamArea2.relativeTo.affects[0].length > 0) {
                                    relativeTo4 = laserBeamArea2.relativeTo;
                                    var147 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - laserBeamArea2.relativeTo.hei * 0.5 + laserBeamArea2.y;
                                } else {
                                    relativeTo5 = laserBeamArea2.relativeTo;
                                    var147 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + laserBeamArea2.y;
                                }
                            }
                            var45 = var147 >= (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 - o1.hei * 0.5 - laserBeamArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var45 = false;
                        }
                        if (var45) {
                            if (laserBeamArea2.relativeTo == null) {
                                var206 = laserBeamArea2.y;
                            } else {
                                if (laserBeamArea2.relativeTo.affects[0].length > 0) {
                                    relativeTo6 = laserBeamArea2.relativeTo;
                                    var206 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - laserBeamArea2.relativeTo.hei * 0.5 + laserBeamArea2.y;
                                } else {
                                    relativeTo7 = laserBeamArea2.relativeTo;
                                    var206 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + laserBeamArea2.y;
                                }
                            }
                            var84 = var206 < (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 + o1.hei * 0.5 + laserBeamArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var84 = false;
                        }
                    } else {
                        if (laserBeamArea2.relativeTo == null) {
                            var268 = laserBeamArea2.x;
                        } else {
                            relativeTo8 = laserBeamArea2.relativeTo;
                            var268 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + laserBeamArea2.x * laserBeamArea2.relativeTo.dir;
                        }
                        if (var268 >= (o1.cx + o1.xr) * 24.0 - o1.radius - laserBeamArea2.widPx * 0.5) {
                            if (laserBeamArea2.relativeTo == null) {
                                var294 = laserBeamArea2.x;
                            } else {
                                relativeTo9 = laserBeamArea2.relativeTo;
                                var294 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + laserBeamArea2.x * laserBeamArea2.relativeTo.dir;
                            }
                            var319 = var294 < (o1.cx + o1.xr) * 24.0 + o1.radius + laserBeamArea2.widPx * 0.5;
                        } else {
                            var319 = false;
                        }
                        if (var319) {
                            if (laserBeamArea2.relativeTo == null) {
                                var321 = laserBeamArea2.y;
                            } else {
                                if (laserBeamArea2.relativeTo.affects[0].length > 0) {
                                    relativeTo10 = laserBeamArea2.relativeTo;
                                    var321 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - laserBeamArea2.relativeTo.hei * 0.5 + laserBeamArea2.y;
                                } else {
                                    relativeTo11 = laserBeamArea2.relativeTo;
                                    var321 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + laserBeamArea2.y;
                                }
                            }
                            var374 = var321 >= (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 - o1.hei * 0.5 - laserBeamArea2.heiPx * 0.5;
                        } else {
                            var374 = false;
                        }
                        if (var374) {
                            if (laserBeamArea2.relativeTo == null) {
                                var376 = laserBeamArea2.y;
                            } else {
                                if (laserBeamArea2.relativeTo.affects[0].length > 0) {
                                    relativeTo12 = laserBeamArea2.relativeTo;
                                    var376 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - laserBeamArea2.relativeTo.hei * 0.5 + laserBeamArea2.y;
                                } else {
                                    relativeTo13 = laserBeamArea2.relativeTo;
                                    var376 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + laserBeamArea2.y;
                                }
                            }
                            var84 = var376 < (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 + o1.hei * 0.5 + laserBeamArea2.heiPx * 0.5;
                        } else {
                            var84 = false;
                        }
                    }
                } else {
                    if (laserBeamArea2.isCircle) {
                        if (laserBeamArea2.relativeTo == null) {
                            var434 = laserBeamArea2.x;
                        } else {
                            relativeTo14 = laserBeamArea2.relativeTo;
                            var434 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + laserBeamArea2.x * laserBeamArea2.relativeTo.dir;
                        }
                        if (laserBeamArea2.relativeTo == null) {
                            var450 = laserBeamArea2.y;
                        } else {
                            if (laserBeamArea2.relativeTo.affects[0].length > 0) {
                                relativeTo15 = laserBeamArea2.relativeTo;
                                var450 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - laserBeamArea2.relativeTo.hei * 0.5 + laserBeamArea2.y;
                            } else {
                                relativeTo16 = laserBeamArea2.relativeTo;
                                var450 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + laserBeamArea2.y;
                            }
                        }
                        var492 = (o1.cx + o1.xr) * 24.0;
                        var502 = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5;
                        var84 = (var434 - var492) * (var434 - var492) + (var450 - var502) * (var450 - var502) <= (laserBeamArea2.widPx / 24.0 * 24.0 * 0.5 + o1.radius) * (laserBeamArea2.widPx / 24.0 * 24.0 * 0.5 + o1.radius);
                    } else {
                        if (laserBeamArea2.relativeTo == null) {
                            var530 = laserBeamArea2.x;
                        } else {
                            relativeTo17 = laserBeamArea2.relativeTo;
                            var530 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + laserBeamArea2.x * laserBeamArea2.relativeTo.dir;
                        }
                        if ((o1.cx + o1.xr) * 24.0 >= var530 - laserBeamArea2.widPx * 0.5 - o1.radius * 0.75) {
                            if (laserBeamArea2.relativeTo == null) {
                                var560 = laserBeamArea2.x;
                            } else {
                                relativeTo18 = laserBeamArea2.relativeTo;
                                var560 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + laserBeamArea2.x * laserBeamArea2.relativeTo.dir;
                            }
                            var588 = (o1.cx + o1.xr) * 24.0 < var560 + laserBeamArea2.widPx * 0.5 + o1.radius * 0.75;
                        } else {
                            var588 = false;
                        }
                        if (var588) {
                            if (laserBeamArea2.relativeTo == null) {
                                var591 = laserBeamArea2.y;
                            } else {
                                if (laserBeamArea2.relativeTo.affects[0].length > 0) {
                                    relativeTo19 = laserBeamArea2.relativeTo;
                                    var591 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - laserBeamArea2.relativeTo.hei * 0.5 + laserBeamArea2.y;
                                } else {
                                    relativeTo20 = laserBeamArea2.relativeTo;
                                    var591 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + laserBeamArea2.y;
                                }
                            }
                            var646 = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 >= var591 - laserBeamArea2.heiPx * 0.5 - o1.radius * 0.75;
                        } else {
                            var646 = false;
                        }
                        if (var646) {
                            if (laserBeamArea2.relativeTo == null) {
                                var649 = laserBeamArea2.y;
                            } else {
                                if (laserBeamArea2.relativeTo.affects[0].length > 0) {
                                    relativeTo21 = laserBeamArea2.relativeTo;
                                    var649 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - laserBeamArea2.relativeTo.hei * 0.5 + laserBeamArea2.y;
                                } else {
                                    relativeTo22 = laserBeamArea2.relativeTo;
                                    var649 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + laserBeamArea2.y;
                                }
                            }
                            var84 = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 < var649 + laserBeamArea2.heiPx * 0.5 + o1.radius * 0.75;
                        } else {
                            var84 = false;
                        }
                    }
                }
            } else {
                var84 = false;
            }
            if (var84) {
                var ad: tool.atk.AttackData = tool.atk.AttackUtils.createFromCollector(this, inf3.power, null);
                ad.addTag(14);
                ad.addTag(7);
                tool.atk.AttackUtils.hit(ad, o1);
                if (ad.isSuccess()) {
                    o1.bumpAwayFrom(this, null, null);
                    o1.setAffectS(8, 0.5, 0.0, null);
                }
            }
        }
        var laserBeamSkill2: OldSkill = this.laserBeamSkill;
        var var725: Float = 0.9 + Math.random() * 0.6;
        laserBeamSkill2.coolDownF *= var725;
        this.cancelVelocities();
        return;
    };
        this.laserBeamSkill.dynOnInterrupt = (_arg) -> this.endLaserBeamPhase(true);
        var inf4: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("fireWalls");
        var announced3: Array<Dynamic> = [false];
        this.fireWallsSkill = super.createOldSkill("fireWalls", null);
        this.fireWallsSkill.useMobSkillInfos(inf4, 1.0);
        this.fireWallsSkill.dynOnChargeStart = () -> {
        this.fireWallsSkill.playChargeSfx(null, null, false, 0.0, null);
        var var9: Array<Dynamic> = announced3;
        var9[0] = false;
        var sprGroupName: String = this.spr.groupName;
        if (sprGroupName != "pillar") {
            this.spr.get_anim().play("pillarLoad", null, null).loop(null);
        }
        this.setAffectS(43, 2.0, 0.0, null);
        var var33: en.mob.boss.Collector = this;
        var33.curFW--;
        return;
    };
        this.fireWallsSkill.dynOnAttackAnim = function() {
        var p: HParticle = this._level.fx.playEnmAnim("fxPillar", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, 1.0, this.fireWallsSkill.getCastSpeed(), null);
        this.spr.get_anim().play("pillar", null, null);
    };
        this.fireWallsSkill.dynOnCharging = (announced) -> {
        var var17: Float;
        var var11: Bool;
        var var6: Bool = announced3[0];
        if (!var6) {
            var fireWallsSkill2: OldSkill = this.fireWallsSkill;
            if (fireWallsSkill2.chargeF > 0.0) {
                var17 = fireWallsSkill2.framesToSec(fireWallsSkill2.chargeF);
            } else {
                var17 = 0.0;
            }
            var11 = var17 <= 0.32;
        } else {
            var11 = false;
        }
        if (var11) {
            var var19: Array<Dynamic> = announced3;
            var19[0] = true;
            this._level.fx.attackAnnounce(this);
        }
        return;
    };
        this.fireWallsSkill.dynOnExecute = (inf) -> {
        this.fireWallsSkill.playReleaseSfx(null, null, false, 0.0, null);
        var var22: en.mob.boss.Collector = this;
        var var23: Int = this.cx - 1;
        var cy2: Int = this.cy;
        var battleZoneHeight: Int = this.battleZone.height;
        var radius2: Float = inf4.radius;
        var var19: Float = cast(inf4.props.speed, Float);
        var19 = -var19;
        (new en.FireWall(var22, "fireWalls", var23, cy2, battleZoneHeight, radius2, var19)).init();
        (new en.FireWall(this, "fireWalls", this.cx + 1, this.cy, this.battleZone.height, inf4.radius, cast(inf4.props.speed, Float))).init();
        var curFW2: Int = this.curFW;
        if (curFW2 <= 0) {
            this.endFWPhase();
        }
        return;
    };
        var inf5: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("throwBomb");
        var var26: Array<Int> = ([] : Array<Int>);
        var var28: Array<Int> = ([] : Array<Int>);
        hxbit.Serializer.SEQ << 24;
        hxbit.Serializer.UID++;
        var28[0] = -1;
        var26[0] = -1;
        var announced4: Array<Dynamic> = [false];
        this.throwBombSkill = super.createOldSkill("throwBomb", null);
        this.throwBombSkill.useMobSkillInfos(inf5, 1.0);
        this.throwBombSkill.dynOnChargeStart = () -> {
        var var6: LevelMap;
        var aTargetCx: Int = this.aTarget.cx;
        if (this._level == null) {
            var6 = null;
        } else {
            var6 = this._level.map;
        }
        var groundY: Int = var6.getGroundY(this.aTarget.cx, this.aTarget.cy);
        var var9: Array<Int> = var28;
        var9[0] = aTargetCx;
        var var33: Array<Int> = var26;
        var33[0] = groundY;
        this.throwBombSkill.playChargeSfx(null, null, false, 0.0, null);
        var var18: Array<Dynamic> = announced4;
        var18[0] = false;
        return;
    };
        this.throwBombSkill.dynOnCharging = (announced) -> {
        var var23: Float;
        var var11: Bool;
        var var17: LevelMap;
        var var6: Bool = announced4[0];
        if (!var6) {
            var throwBombSkill2: OldSkill = this.throwBombSkill;
            if (throwBombSkill2.chargeF > 0.0) {
                var23 = throwBombSkill2.framesToSec(throwBombSkill2.chargeF);
            } else {
                var23 = 0.0;
            }
            var11 = var23 <= 0.32;
        } else {
            var11 = false;
        }
        if (var11) {
            var var25: Array<Dynamic> = announced4;
            var25[0] = true;
            this._level.fx.attackAnnounce(this);
        }
        var var36: Bool = announced4[0];
        if (!var36) {
            var aTargetCx: Int = this.aTarget.cx;
            if (this._level == null) {
                var17 = null;
            } else {
                var17 = this._level.map;
            }
            var groundY: Int = var17.getGroundY(this.aTarget.cx, this.aTarget.cy);
            var var19: Array<Int> = var28;
            var19[0] = aTargetCx;
            var var54: Array<Int> = var26;
            var54[0] = groundY;
        }
        return;
    };
        this.throwBombSkill.dynOnAttackAnim = () -> {
        var var30: Int = (((var28[0] + 0.5) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1) >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var30) {
            this.onDirChange(var30);
        }
        this.dir = var30;
        this.spr.get_anim().play("throwBomb", null, null);
        return;
    };
        this.throwBombSkill.dynOnExecute = (tPoint_cx) -> {
        this.throwBombSkill.playReleaseSfx(null, null, false, 0.0, null);
        var g: en.mob.boss.collector.CollectorBomb = new en.mob.boss.collector.CollectorBomb(this, this.cx, this.cy - 8);
        g.init();
        g.throwUsingFakePhysics(var28[0], var26[0]);
        return;
    };
        inf5 = super.getOldSkillInfos("energyBall");
        var announced5: Array<Dynamic> = [false];
        var eb: Array<en.mob.boss.collector.CollectorEnergyBall> = [null];
        this.energyBallSkill = super.createOldSkill("energyBall", null);
        this.energyBallSkill.useSoundsFromMob(inf5);
        this.energyBallSkill.setTimers(inf5.charge, inf5.coolDown, null);
        this.energyBallSkill.hitFrame = inf5.hitFrame;
        this.energyBallSkill.dynOnChargeStart = () -> {
        this.energyBallSkill.playChargeSfx(null, null, false, 0.0, null);
        this.spr.get_anim().play("ball", null, null).loop(null);
        var var14: Array<Dynamic> = announced5;
        var14[0] = false;
        var var28: en.mob.boss.Collector = this;
        var28.curEB--;
        var collectorEnergyBall: en.mob.boss.collector.CollectorEnergyBall = new en.mob.boss.collector.CollectorEnergyBall(this, 0, 0);
        collectorEnergyBall.init();
        var var34: Array<en.mob.boss.collector.CollectorEnergyBall> = eb;
        var34[0] = collectorEnergyBall;
        eb[0].sprScaleX = eb[0].sprScaleY = 0.0;
        return;
    };
        this.energyBallSkill.dynOnCharging = (__anon_29118).bind(__ClosureCtx_14543.Ctx(this, eb), _);
        this.energyBallSkill.dynOnExecute = (this_) -> {
        eb[0].launchTo(this.nemesisTarget);
        this.energyBallSkill.playReleaseSfx(null, null, false, 0.0, null);
        return;
    };
        this.energyBallSkill.dynOnInterrupt = (_arg) -> eb[0].destroy();
        inf5 = super.getOldSkillInfos("switchRoom");
        var announced: Bool = false;
        this.switchRoomSkill = super.createOldSkill("switchRoom", null);
        this.switchRoomSkill.setTimers(inf5.charge, 0.0, null);
        this.switchRoomSkill.dynOnChargeStart = () -> {
        var cdInst: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var cd2: tool.Cooldown = this.cd;
        var var36: Float = Math.ffloor(0.6 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(-1568669696);
        if (get2 == null || var36 >= get2.frames || !false) {
            if (var36 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var36;
                } else {
                    cdInst = new tool.Cooldown.CdInst(-1568669696, var36);
                    cd2.fastCheck.set(-1568669696, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        this.spr.get_anim().stopWithStateAnims();
        this.spr.get_anim().play("teleport", null, null).loop(null);
        this.setAffectS(28, 99999.0, 0.0, null);
        var cd3: tool.Cooldown = this.cd;
        var var73: Float = Math.ffloor((inf5.charge + 1.0) * this.cd.baseFps * 1000.0) / 1000.0;
        var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(-1566572544);
        if (get3 == null || var73 >= get3.frames || !false) {
            if (var73 <= 0.0 && get3 != null) {
                if (get3 != null) {
                    cd3.cdList.remove(get3);
                    get3.frames = 0.0;
                    cd3.fastCheck.remove(get3.k);
                }
            } else {
                if (get3 != null) {
                    get3.frames = var73;
                } else {
                    cdInst2 = new tool.Cooldown.CdInst(-1566572544, var73);
                    cd3.fastCheck.set(-1566572544, cdInst2);
                    cd3.cdList.push(cdInst2);
                }
            }
        }
        this._level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_collector_tp.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
        return;
    };
        this.switchRoomSkill.dynOnCharging = function(r: Float) {
        this.set_sprAlpha(1.0 - r);
        this._level.game.hero.set_sprAlpha(1.0 - r);
    };
        this.switchRoomSkill.dynOnExecute = function(r: Float) {
        var var19: Room;
        var var20: LevelMap;
        var var22: Room;
        var var97: LevelMap;
        var var111: Room;
        var var113: LevelMap;
        var var133: Room;
        var var135: LevelMap;
        var var143: Room;
        var var145: LevelMap;
        var var155: Room;
        var var157: LevelMap;
        var var165: Room;
        var var167: LevelMap;
        var var40: Room;
        var var187: LevelMap;
        var var193: Int;
        var var195: Room;
        var var197: LevelMap;
        var arg0Cd: tool.Cooldown;
        var var18: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var cdInst3: tool.Cooldown.CdInst;
        var var317: Room;
        var var319: LevelMap;
        var var331: Int;
        var var336: Room;
        var var338: LevelMap;
        var fireWall2: en.FireWall;
        var var355: Room;
        var var357: LevelMap;
        var fireWall: en.FireWall;
        var var380: Room;
        var var382: LevelMap;
        var var400: Room;
        var var402: LevelMap;
        var var425: Room;
        var var427: LevelMap;
        var fireWall3: en.FireWall;
        var var446: Room;
        var var448: LevelMap;
        var fireWall4: en.FireWall;
        for (var11 in (cast this._level.entitiesByClass.get(40219) : Array<en.mob.boss.collector.CollectorSpikeBall>)) {
            var11.destroy();
        }
        for (var13 in (cast this._level.entitiesByClass.get(15413) : Array<en.FireWall>)) {
            var13.destroy();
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
            var19 = null;
        } else {
            if (this._level == null) {
                var20 = null;
            } else {
                var20 = this._level.map;
            }
            var19 = var20.getRoomAt(this.cx, this.cy);
        }
        this.battleZone = var19.getMarker("CustomSpot", "battleZone" + this.phase);
        if (this._level == null) {
            var22 = null;
        } else {
            if (this._level == null) {
                var97 = null;
            } else {
                var97 = this._level.map;
            }
            var22 = var97.getRoomAt(this.cx, this.cy);
        }
        var marker2: Marker = var22.getMarker("CustomSpot", "spawnBoss" + this.phase);
        if (this._level == null) {
            var111 = null;
        } else {
            if (this._level == null) {
                var113 = null;
            } else {
                var113 = this._level.map;
            }
            var111 = var113.getRoomAt(this.cx, this.cy);
        }
        var marker: Marker = var111.getMarker("CustomSpot", "spawnHero" + this.phase);
        this._level.viewport.stopTracking();
        this._level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_golem_tprelease.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
        var gameHero: en.Hero = this._level.game.hero;
        if (this._level == null) {
            var133 = null;
        } else {
            if (this._level == null) {
                var135 = null;
            } else {
                var135 = this._level.map;
            }
            var133 = var135.getRoomAt(this.cx, this.cy);
        }
        var var141: Int = var133.x + marker.cx;
        if (this._level == null) {
            var143 = null;
        } else {
            if (this._level == null) {
                var145 = null;
            } else {
                var145 = this._level.map;
            }
            var143 = var145.getRoomAt(this.cx, this.cy);
        }
        gameHero.setPosCase(var141, var143.y + marker.cy, null, null);
        if (this._level == null) {
            var155 = null;
        } else {
            if (this._level == null) {
                var157 = null;
            } else {
                var157 = this._level.map;
            }
            var155 = var157.getRoomAt(this.cx, this.cy);
        }
        var var163: Int = var155.x + marker2.cx;
        if (this._level == null) {
            var165 = null;
        } else {
            if (this._level == null) {
                var167 = null;
            } else {
                var167 = this._level.map;
            }
            var165 = var167.getRoomAt(this.cx, this.cy);
        }
        this.setPosCase(var163, var165.y + marker2.cy, null, null);
        for (var42 in (cast this._level.entitiesByClass.get(21201) : Array<en.inter.ItemDrop>)) {
            if (this._level == null) {
                var40 = null;
            } else {
                if (this._level == null) {
                    var187 = null;
                } else {
                    var187 = this._level.map;
                }
                var40 = var187.getRoomAt(this.cx, this.cy);
            }
            var193 = var40.x + marker.cx;
            if (this._level == null) {
                var195 = null;
            } else {
                if (this._level == null) {
                    var197 = null;
                } else {
                    var197 = this._level.map;
                }
                var195 = var197.getRoomAt(this.cx, this.cy);
            }
            var42.setPosCase(var193, var195.y + marker.cy, null, null);
        }
        this._level.fx.customMask(13756415, 1.0, 0.25, 0.4, 0.2, false);
        this._level.delayer.addS(null, (__anon_29137).bind(__ClosureCtx_14560.Ctx(false, this)), 0.1);
        this._level.delayer.addS(null, function() {
        var arg0Phase: Int = this.phase;
        switch (arg0Phase) {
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
        }, 0.25);
        (this._level.entitiesByClass.get(8781) : Array<Dynamic>)[0].isActive = false;
        this.removeAllAffects(28);
        this.spr.get_anim().stopWithStateAnims();
        var arg0Phase2: Int = this.phase;
        switch (arg0Phase2) {
            case 1:
                this.stepPhase1++;
                if (this.stepPhase1 > 1) {
                    arg0Cd = this.cd;
                    var18 = Math.ffloor(this.cd.baseFps * 1000.0);
                    var18 /= 1000.0;
                    get2 = arg0Cd.fastCheck.get(530579456);
                    if (get2 == null || var18 >= get2.frames || !false) {
                        if (var18 <= 0.0 && get2 != null) {
                            if (get2 != null) {
                                arg0Cd.cdList.remove(get2);
                                get2.frames = 0.0;
                                arg0Cd.fastCheck.remove(get2.k);
                            }
                        } else {
                            if (get2 != null) {
                                get2.frames = var18;
                            } else {
                                cdInst = new tool.Cooldown.CdInst(530579456, var18);
                                arg0Cd.fastCheck.set(530579456, cdInst);
                                arg0Cd.cdList.push(cdInst);
                            }
                        }
                    }
                }
            case 2:
                this.stepPhase2++;
                (this._level.entitiesByClass.get(8781) : Array<Dynamic>)[0].isActive = true;
                var arg0Cd2: tool.Cooldown = this.cd;
                var18 = Math.ffloor(2.0 * this.cd.baseFps * 1000.0);
                var18 /= 1000.0;
                var get3: tool.Cooldown.CdInst = arg0Cd2.fastCheck.get(532676608);
                if (get3 == null || var18 >= get3.frames || !false) {
                    if (var18 <= 0.0 && get3 != null) {
                        if (get3 != null) {
                            arg0Cd2.cdList.remove(get3);
                            get3.frames = 0.0;
                            arg0Cd2.fastCheck.remove(get3.k);
                        }
                    } else {
                        if (get3 != null) {
                            get3.frames = var18;
                        } else {
                            cdInst2 = new tool.Cooldown.CdInst(532676608, var18);
                            arg0Cd2.fastCheck.set(532676608, cdInst2);
                            arg0Cd2.cdList.push(cdInst2);
                        }
                    }
                }
                var arg0Cd3: tool.Cooldown = this.cd;
                var18 = Math.ffloor(this.cd.baseFps * 1000.0);
                var18 /= 1000.0;
                var get4: tool.Cooldown.CdInst = arg0Cd3.fastCheck.get(534773760);
                if (get4 == null || var18 >= get4.frames || !false) {
                    if (var18 <= 0.0 && get4 != null) {
                        if (get4 != null) {
                            arg0Cd3.cdList.remove(get4);
                            get4.frames = 0.0;
                            arg0Cd3.fastCheck.remove(get4.k);
                        }
                    } else {
                        if (get4 != null) {
                            get4.frames = var18;
                        } else {
                            cdInst3 = new tool.Cooldown.CdInst(534773760, var18);
                            arg0Cd3.fastCheck.set(534773760, cdInst3);
                            arg0Cd3.cdList.push(cdInst3);
                        }
                    }
                }
                this.lockAiS(99999.0);
                this.cleanDOT();
                this.setAffectS(5, 99999.0, 0.0, null);
                this.isSafe = true;
            case 3:
                this.stepPhase3++;
                if (this.stepPhase3 > 1) {
                    if (this._level == null) {
                        var317 = null;
                    } else {
                        if (this._level == null) {
                            var319 = null;
                        } else {
                            var319 = this._level.map;
                        }
                        var317 = var319.getRoomAt(this.cx, this.cy);
                    }
                    var331 = var317.y + this.battleZone.cy + this.battleZone.height - 1;
                    this.getOldSkillInfos("fireWalls");
                    if (this.stepPhase3 == 2) {
                        if (this._level == null) {
                            var336 = null;
                        } else {
                            if (this._level == null) {
                                var338 = null;
                            } else {
                                var338 = this._level.map;
                            }
                            var336 = var338.getRoomAt(this.cx, this.cy);
                        }
                        fireWall2 = new en.FireWall(this, "fireWalls", var336.x + this.battleZone.cx, var331, this.battleZone.height, 0.5, cast 0);
                        fireWall2.init();
                        fireWall2.xr = 0.5;
                        if (this._level == null) {
                            var355 = null;
                        } else {
                            if (this._level == null) {
                                var357 = null;
                            } else {
                                var357 = this._level.map;
                            }
                            var355 = var357.getRoomAt(this.cx, this.cy);
                        }
                        fireWall = new en.FireWall(this, "fireWalls", var355.x + this.battleZone.cx + this.battleZone.width - 1, var331, this.battleZone.height, 0.5, cast 0);
                        fireWall.init();
                        fireWall.xr = 0.5;
                    } else {
                        if (this.stepPhase3 == 3) {
                            if (this._level == null) {
                                var380 = null;
                            } else {
                                if (this._level == null) {
                                    var382 = null;
                                } else {
                                    var382 = this._level.map;
                                }
                                var380 = var382.getRoomAt(this.cx, this.cy);
                            }
                            (new en.FireWall(this, "fireWalls", var380.x + this.battleZone.cx + 1, var331, this.battleZone.height, 1.0, cast 0)).init();
                            if (this._level == null) {
                                var400 = null;
                            } else {
                                if (this._level == null) {
                                    var402 = null;
                                } else {
                                    var402 = this._level.map;
                                }
                                var400 = var402.getRoomAt(this.cx, this.cy);
                            }
                            (new en.FireWall(this, "fireWalls", var400.x + this.battleZone.cx + this.battleZone.width - 1, var331, this.battleZone.height, 1.0, cast 0)).init();
                        } else {
                            if (this.stepPhase3 >= 4) {
                                if (this._level == null) {
                                    var425 = null;
                                } else {
                                    if (this._level == null) {
                                        var427 = null;
                                    } else {
                                        var427 = this._level.map;
                                    }
                                    var425 = var427.getRoomAt(this.cx, this.cy);
                                }
                                fireWall3 = new en.FireWall(this, "fireWalls", var425.x + this.battleZone.cx + 1, var331, this.battleZone.height, 1.5, cast 0);
                                fireWall3.init();
                                fireWall3.xr = 0.5;
                                if (this._level == null) {
                                    var446 = null;
                                } else {
                                    if (this._level == null) {
                                        var448 = null;
                                    } else {
                                        var448 = this._level.map;
                                    }
                                    var446 = var448.getRoomAt(this.cx, this.cy);
                                }
                                fireWall4 = new en.FireWall(this, "fireWalls", var446.x + this.battleZone.cx + this.battleZone.width - 2, var331, this.battleZone.height, 1.5, cast 0);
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
        var assetsFxEnemy: SpriteLib;
        var var22: ((Int) -> Int);
        var groups2: haxe.ds.StringMap<LibGroup>;
        var get2: LibGroup;
        var frames2: Array<Dynamic>;
        var var13: Int;
        var var23: Null<Int>;
        var e: HSprite;
        var ePivot: SpritePivot;
        var ePivot2: SpritePivot;
        var s: Float;
        var var80: Float;
        var n: Int = 5 + Std.random(2);
        for (i in 0...n) {
            assetsFxEnemy = Assets.fxEnemy;
            if (0 < 0 || !assetsFxEnemy.groups.exists("golemOrgue") || (assetsFxEnemy.groups.get("golemOrgue") : LibGroup).frames.length <= 0) {
                throw "Unknown group " + "golemOrgue";
            }
            var22 = (null == null ? Std.random : null);
            groups2 = assetsFxEnemy.groups;
            get2 = assetsFxEnemy.groups.get("golemOrgue");
            frames2 = get2.frames;
            var13 = get2.frames.length;
            var13 = var22(get2.frames.length);
            var23 = var13;
            if (var23 == null) {
                var23 = 0;
            }
            e = new HSprite(assetsFxEnemy, "golemOrgue", var23, null);
            if (null != null) {
                null.addChild(e);
            }
            ePivot = e.pivot;
            ePivot.centerFactorX = 0.0;
            ePivot.centerFactorY = 0.0;
            ePivot.usingFactor = true;
            ePivot.isUndefined = false;
            if (null != null) {
                e.smooth = null;
            }
            ePivot2 = e.pivot;
            ePivot2.centerFactorX = 0.5;
            ePivot2.centerFactorY = 0.95;
            ePivot2.usingFactor = true;
            ePivot2.isUndefined = false;
            this._level.scroller.addChildAt(e, Const.DP_ROOM_MAIN);
            e.posChanged = true;
            e.x = (tcx + 0.2 + 0.6 * i / n) * 24.0;
            e.posChanged = true;
            e.y = (tcy + 1) * 24;
            s = 0.5 + Math.random() * 0.5;
            var80 = s * 1.5;
            e.posChanged = true;
            e.scaleX = var80;
            e.posChanged = true;
            e.scaleY = var80;
            this.orgues.push(cast { e: e, s: s, t: -0.2 + Math.random() * 0.2 });
        }
    }

    public function canDash(): Bool {
        if (this.smallDashSkill.isReady() && !super.moveBlocked()) {
            return true;
        }
        return false;
    }

    public function initDashPhase(): Void {
        var cdInst: tool.Cooldown.CdInst;
        this.mode = en.mob.boss.BCMode.Dash;
        var cd2: tool.Cooldown = this.cd;
        var var25: Float = Math.ffloor(99999.0 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(-1579155456);
        if (get2 == null || var25 >= get2.frames || !false) {
            if (var25 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var25;
                } else {
                    cdInst = new tool.Cooldown.CdInst(-1579155456, var25);
                    cd2.fastCheck.set(-1579155456, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        this.curSmallDash = cast(super.getOldSkillInfos("smallDash").props.count, Int) + Std.random(3);
        this.smallDashSkill.prepare(null);
    }

    public function checkDashHit(): Void {
        var o: tool.Team.TeamIterator;
        var var15: Float;
        var relativeTo2: Entity;
        var var95: Float;
        var relativeTo3: Entity;
        var var20: Bool;
        var var126: Float;
        var relativeTo4: Entity;
        var relativeTo5: Entity;
        var var25: Bool;
        var var183: Float;
        var relativeTo6: Entity;
        var relativeTo7: Entity;
        var var65: Bool;
        var var245: Float;
        var relativeTo8: Entity;
        var var271: Float;
        var relativeTo9: Entity;
        var var296: Bool;
        var var298: Float;
        var relativeTo10: Entity;
        var relativeTo11: Entity;
        var var351: Bool;
        var var353: Float;
        var relativeTo12: Entity;
        var relativeTo13: Entity;
        var var14: Float;
        var relativeTo14: Entity;
        var var426: Float;
        var relativeTo15: Entity;
        var relativeTo16: Entity;
        var var468: Float;
        var var478: Float;
        var var506: Float;
        var relativeTo17: Entity;
        var var536: Float;
        var relativeTo18: Entity;
        var var564: Bool;
        var var567: Float;
        var relativeTo19: Entity;
        var relativeTo20: Entity;
        var var622: Bool;
        var var625: Float;
        var relativeTo21: Entity;
        var relativeTo22: Entity;
        var var690: Bool;
        var var695: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var714: Bool;
        var cd2: tool.Cooldown;
        var var726: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var dir2: Float;
        var var749: Float;
        var cd3: tool.Cooldown;
        var get4: tool.Cooldown.CdInst;
        var var774: Float;
        var relativeTo23: Entity;
        var var39: Room;
        var var41: LevelMap;
        var var800: Bool;
        var smallDashArea4: tool.Area;
        var var805: Float;
        var relativeTo24: Entity;
        var var821: Float;
        var var823: Room;
        var var825: LevelMap;
        var var839: Bool;
        var gameHero: en.Hero;
        var var871: Bool;
        var gameHero2: en.Hero;
        var var54: Bool;
        if (this._team == null) {
            o = null;
        } else {
            var var58: tool.Team = this._team;
            o = var58.opponentsIterator.reset(var58);
        }
        while (o.hasNext()) {
            var o1: Entity = o.next();
            if (o1.isDodgingWithoutParry()) {
                continue;
            }
            if (this.cd.fastCheck.exists(-1577058304)) {
                var smallDashArea2: tool.Area = this.smallDashArea;
                if (o1.life > 0 && !o1.destroyed) {
                    if (o1.useRectHitbox) {
                        if (smallDashArea2.isCircle) {
                            if (smallDashArea2.relativeTo == null) {
                                var15 = smallDashArea2.x;
                            } else {
                                relativeTo2 = smallDashArea2.relativeTo;
                                var15 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + smallDashArea2.x * smallDashArea2.relativeTo.dir;
                            }
                            if (var15 >= (o1.cx + o1.xr) * 24.0 - o1.radius - smallDashArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                if (smallDashArea2.relativeTo == null) {
                                    var95 = smallDashArea2.x;
                                } else {
                                    relativeTo3 = smallDashArea2.relativeTo;
                                    var95 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + smallDashArea2.x * smallDashArea2.relativeTo.dir;
                                }
                                var20 = var95 < (o1.cx + o1.xr) * 24.0 + o1.radius + smallDashArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var20 = false;
                            }
                            if (var20) {
                                if (smallDashArea2.relativeTo == null) {
                                    var126 = smallDashArea2.y;
                                } else {
                                    if (smallDashArea2.relativeTo.affects[0].length > 0) {
                                        relativeTo4 = smallDashArea2.relativeTo;
                                        var126 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - smallDashArea2.relativeTo.hei * 0.5 + smallDashArea2.y;
                                    } else {
                                        relativeTo5 = smallDashArea2.relativeTo;
                                        var126 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + smallDashArea2.y;
                                    }
                                }
                                var25 = var126 >= (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 - o1.hei * 0.5 - smallDashArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var25 = false;
                            }
                            if (var25) {
                                if (smallDashArea2.relativeTo == null) {
                                    var183 = smallDashArea2.y;
                                } else {
                                    if (smallDashArea2.relativeTo.affects[0].length > 0) {
                                        relativeTo6 = smallDashArea2.relativeTo;
                                        var183 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - smallDashArea2.relativeTo.hei * 0.5 + smallDashArea2.y;
                                    } else {
                                        relativeTo7 = smallDashArea2.relativeTo;
                                        var183 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + smallDashArea2.y;
                                    }
                                }
                                var65 = var183 < (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 + o1.hei * 0.5 + smallDashArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var65 = false;
                            }
                        } else {
                            if (smallDashArea2.relativeTo == null) {
                                var245 = smallDashArea2.x;
                            } else {
                                relativeTo8 = smallDashArea2.relativeTo;
                                var245 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + smallDashArea2.x * smallDashArea2.relativeTo.dir;
                            }
                            if (var245 >= (o1.cx + o1.xr) * 24.0 - o1.radius - smallDashArea2.widPx * 0.5) {
                                if (smallDashArea2.relativeTo == null) {
                                    var271 = smallDashArea2.x;
                                } else {
                                    relativeTo9 = smallDashArea2.relativeTo;
                                    var271 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + smallDashArea2.x * smallDashArea2.relativeTo.dir;
                                }
                                var296 = var271 < (o1.cx + o1.xr) * 24.0 + o1.radius + smallDashArea2.widPx * 0.5;
                            } else {
                                var296 = false;
                            }
                            if (var296) {
                                if (smallDashArea2.relativeTo == null) {
                                    var298 = smallDashArea2.y;
                                } else {
                                    if (smallDashArea2.relativeTo.affects[0].length > 0) {
                                        relativeTo10 = smallDashArea2.relativeTo;
                                        var298 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - smallDashArea2.relativeTo.hei * 0.5 + smallDashArea2.y;
                                    } else {
                                        relativeTo11 = smallDashArea2.relativeTo;
                                        var298 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + smallDashArea2.y;
                                    }
                                }
                                var351 = var298 >= (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 - o1.hei * 0.5 - smallDashArea2.heiPx * 0.5;
                            } else {
                                var351 = false;
                            }
                            if (var351) {
                                if (smallDashArea2.relativeTo == null) {
                                    var353 = smallDashArea2.y;
                                } else {
                                    if (smallDashArea2.relativeTo.affects[0].length > 0) {
                                        relativeTo12 = smallDashArea2.relativeTo;
                                        var353 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - smallDashArea2.relativeTo.hei * 0.5 + smallDashArea2.y;
                                    } else {
                                        relativeTo13 = smallDashArea2.relativeTo;
                                        var353 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + smallDashArea2.y;
                                    }
                                }
                                var65 = var353 < (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 + o1.hei * 0.5 + smallDashArea2.heiPx * 0.5;
                            } else {
                                var65 = false;
                            }
                        }
                    } else {
                        if (smallDashArea2.isCircle) {
                            if (smallDashArea2.relativeTo == null) {
                                var14 = smallDashArea2.x;
                            } else {
                                relativeTo14 = smallDashArea2.relativeTo;
                                var14 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + smallDashArea2.x * smallDashArea2.relativeTo.dir;
                            }
                            if (smallDashArea2.relativeTo == null) {
                                var426 = smallDashArea2.y;
                            } else {
                                if (smallDashArea2.relativeTo.affects[0].length > 0) {
                                    relativeTo15 = smallDashArea2.relativeTo;
                                    var426 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - smallDashArea2.relativeTo.hei * 0.5 + smallDashArea2.y;
                                } else {
                                    relativeTo16 = smallDashArea2.relativeTo;
                                    var426 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + smallDashArea2.y;
                                }
                            }
                            var468 = (o1.cx + o1.xr) * 24.0;
                            var478 = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5;
                            var65 = (var14 - var468) * (var14 - var468) + (var426 - var478) * (var426 - var478) <= (smallDashArea2.widPx / 24.0 * 24.0 * 0.5 + o1.radius) * (smallDashArea2.widPx / 24.0 * 24.0 * 0.5 + o1.radius);
                        } else {
                            if (smallDashArea2.relativeTo == null) {
                                var506 = smallDashArea2.x;
                            } else {
                                relativeTo17 = smallDashArea2.relativeTo;
                                var506 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + smallDashArea2.x * smallDashArea2.relativeTo.dir;
                            }
                            if ((o1.cx + o1.xr) * 24.0 >= var506 - smallDashArea2.widPx * 0.5 - o1.radius * 0.75) {
                                if (smallDashArea2.relativeTo == null) {
                                    var536 = smallDashArea2.x;
                                } else {
                                    relativeTo18 = smallDashArea2.relativeTo;
                                    var536 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + smallDashArea2.x * smallDashArea2.relativeTo.dir;
                                }
                                var564 = (o1.cx + o1.xr) * 24.0 < var536 + smallDashArea2.widPx * 0.5 + o1.radius * 0.75;
                            } else {
                                var564 = false;
                            }
                            if (var564) {
                                if (smallDashArea2.relativeTo == null) {
                                    var567 = smallDashArea2.y;
                                } else {
                                    if (smallDashArea2.relativeTo.affects[0].length > 0) {
                                        relativeTo19 = smallDashArea2.relativeTo;
                                        var567 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - smallDashArea2.relativeTo.hei * 0.5 + smallDashArea2.y;
                                    } else {
                                        relativeTo20 = smallDashArea2.relativeTo;
                                        var567 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + smallDashArea2.y;
                                    }
                                }
                                var622 = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 >= var567 - smallDashArea2.heiPx * 0.5 - o1.radius * 0.75;
                            } else {
                                var622 = false;
                            }
                            if (var622) {
                                if (smallDashArea2.relativeTo == null) {
                                    var625 = smallDashArea2.y;
                                } else {
                                    if (smallDashArea2.relativeTo.affects[0].length > 0) {
                                        relativeTo21 = smallDashArea2.relativeTo;
                                        var625 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - smallDashArea2.relativeTo.hei * 0.5 + smallDashArea2.y;
                                    } else {
                                        relativeTo22 = smallDashArea2.relativeTo;
                                        var625 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + smallDashArea2.y;
                                    }
                                }
                                var65 = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 < var625 + smallDashArea2.heiPx * 0.5 + o1.radius * 0.75;
                            } else {
                                var65 = false;
                            }
                        }
                    }
                } else {
                    var65 = false;
                }
            } else {
                var65 = false;
            }
            if (var65) {
                var o1Cd: tool.Cooldown = o1.cd;
                var var686: Float = 0.5 * o1.cd.baseFps;
                if (o1Cd.fastCheck.exists(-1574961152)) {
                    var690 = true;
                } else {
                    var695 = Math.ffloor(var686 * 1000.0) / 1000.0;
                    get2 = o1Cd.fastCheck.get(-1574961152);
                    if (get2 == null || var695 >= get2.frames || !false) {
                        if (var695 <= 0.0 && get2 != null) {
                            if (get2 != null) {
                                o1Cd.cdList.remove(get2);
                                get2.frames = 0.0;
                                o1Cd.fastCheck.remove(get2.k);
                            }
                        } else {
                            if (get2 != null) {
                                get2.frames = var695;
                            } else {
                                cdInst = new tool.Cooldown.CdInst(-1574961152, var695);
                                o1Cd.fastCheck.set(-1574961152, cdInst);
                                o1Cd.cdList.push(cdInst);
                            }
                        }
                    }
                    var690 = false;
                }
                var714 = !var690;
            } else {
                var714 = false;
            }
            if (var714) {
                var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromCollector(this, super.getOldSkillInfos("smallDash").power, null);
                tool.atk.AttackUtils.hit(atk, o1);
                if (atk.hitResult != HitResult.Miss) {
                    cd2 = this.cd;
                    var726 = Math.ffloor(0.5 * this.cd.baseFps * 1000.0) / 1000.0;
                    get3 = cd2.fastCheck.get(591396864);
                    if (get3 == null || var726 >= get3.frames || !false) {
                        if (var726 <= 0.0 && get3 != null) {
                            if (get3 != null) {
                                cd2.cdList.remove(get3);
                                get3.frames = 0.0;
                                cd2.fastCheck.remove(get3.k);
                            }
                        } else {
                            if (get3 != null) {
                                get3.frames = var726;
                            } else {
                                cdInst2 = new tool.Cooldown.CdInst(591396864, var726);
                                cd2.fastCheck.set(591396864, cdInst2);
                                cd2.cdList.push(cdInst2);
                            }
                        }
                    }
                    o1.cancelVelocities();
                    dir2 = this.dir;
                    var749 = (atk.isSuccess() ? 2.0 : 0.3);
                    o1.bump(dir2 * var749, -0.2, null);
                }
                if (atk.hitResult == HitResult.Block) {
                    cd3 = this.cd;
                    get4 = cd3.fastCheck.get(-1577058304);
                    if (get4 != null) {
                        cd3.cdList.remove(get4);
                        get4.frames = 0.0;
                        cd3.fastCheck.remove(get4.k);
                    }
                    super.cancelVelocities();
                    super.bump(-this.dir, -0.2, true);
                }
            }
        }
        if (this.dir == -1) {
            var smallDashArea3: tool.Area = this.smallDashArea;
            if (smallDashArea3.relativeTo == null) {
                var774 = smallDashArea3.x;
            } else {
                relativeTo23 = smallDashArea3.relativeTo;
                var774 = (relativeTo23.cx + relativeTo23.xr) * 24.0 + smallDashArea3.x * smallDashArea3.relativeTo.dir;
            }
            var var790: Float = var774 - smallDashArea3.widPx * 0.5;
            var battleZoneCx: Int = this.battleZone.cx;
            if (this._level == null) {
                var39 = null;
            } else {
                if (this._level == null) {
                    var41 = null;
                } else {
                    var41 = this._level.map;
                }
                var39 = var41.getRoomAt(this.cx, this.cy);
            }
            var800 = var790 < (battleZoneCx + var39.x) * 24;
        } else {
            var800 = false;
        }
        if (!var800) {
            if (this.dir == 1) {
                smallDashArea4 = this.smallDashArea;
                if (smallDashArea4.relativeTo == null) {
                    var805 = smallDashArea4.x;
                } else {
                    relativeTo24 = smallDashArea4.relativeTo;
                    var805 = (relativeTo24.cx + relativeTo24.xr) * 24.0 + smallDashArea4.x * smallDashArea4.relativeTo.dir;
                }
                var821 = var805 + smallDashArea4.widPx * 0.5;
                if (this._level == null) {
                    var823 = null;
                } else {
                    if (this._level == null) {
                        var825 = null;
                    } else {
                        var825 = this._level.map;
                    }
                    var823 = var825.getRoomAt(this.cx, this.cy);
                }
                var839 = var821 > (var823.x + this.battleZone.cx + this.battleZone.width) * 24;
            } else {
                var839 = false;
            }
        } else {
            var839 = true;
        }
        if (var839) {
            super.cancelVelocities();
            super.bump(-this.dir, -0.2, true);
            this._level.viewport.shakeS(1.0, 0.0, 0.5);
            var cd4: tool.Cooldown = this.cd;
            var get5: tool.Cooldown.CdInst = cd4.fastCheck.get(-1577058304);
            if (get5 != null) {
                cd4.cdList.remove(get5);
                get5.frames = 0.0;
                cd4.fastCheck.remove(get5.k);
            }
            this._level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/enm/stomp_char1.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
            if (this._level.game.hero != null) {
                gameHero = this._level.game.hero;
                var871 = gameHero.life > 0 && !gameHero.destroyed;
            } else {
                var871 = false;
            }
            if (var871) {
                gameHero2 = this._level.game.hero;
                var54 = gameHero2.collisionMode == CollisionMode.Ladder || gameHero2.collisionMode == CollisionMode.WallGrab;
            } else {
                var54 = false;
            }
            if (var54) {
                this._level.game.hero.stopClimbing();
                this._level.game.hero.setAffectS(8, 0.5, 0.0, null);
            }
        }
    }

    public function endDashPhase(interrupt: Bool): Void {
        var cd2: tool.Cooldown;
        var var40: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var cd3: tool.Cooldown;
        var var62: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst3: tool.Cooldown.CdInst;
        var cd4: tool.Cooldown;
        var var93: Float;
        var get4: tool.Cooldown.CdInst;
        var cdInst4: tool.Cooldown.CdInst;
        var cd5: tool.Cooldown;
        var var128: Float;
        var get5: tool.Cooldown.CdInst;
        var cdInst5: tool.Cooldown.CdInst;
        var cd6: tool.Cooldown;
        var var163: Float;
        var get6: tool.Cooldown.CdInst;
        var cdInst6: tool.Cooldown.CdInst;
        var cd7: tool.Cooldown;
        var var198: Float;
        var get7: tool.Cooldown.CdInst;
        var cdInst7: tool.Cooldown.CdInst;
        var cd8: tool.Cooldown;
        var cd9: tool.Cooldown;
        var get8: tool.Cooldown.CdInst;
        var var224: Float;
        var var234: Float;
        var get9: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var currentSay2: Int;
        var cd10: tool.Cooldown;
        var var275: Float;
        var get10: tool.Cooldown.CdInst;
        var cdInst8: tool.Cooldown.CdInst;
        var cd11: tool.Cooldown;
        var var306: Float;
        var get11: tool.Cooldown.CdInst;
        var cdInst9: tool.Cooldown.CdInst;
        var cd12: tool.Cooldown;
        var var341: Float;
        var get12: tool.Cooldown.CdInst;
        var cdInst10: tool.Cooldown.CdInst;
        var cd13: tool.Cooldown;
        var var376: Float;
        var get13: tool.Cooldown.CdInst;
        var cdInst11: tool.Cooldown.CdInst;
        var cd14: tool.Cooldown;
        var var411: Float;
        var get14: tool.Cooldown.CdInst;
        var cdInst12: tool.Cooldown.CdInst;
        var cd15: tool.Cooldown;
        var cd16: tool.Cooldown;
        var get15: tool.Cooldown.CdInst;
        var var438: Float;
        var var448: Float;
        var get16: tool.Cooldown.CdInst;
        var cdInst13: tool.Cooldown.CdInst;
        var currentSay3: Int;
        this.mode = en.mob.boss.BCMode.Idle;
        super.get_mvWalk().cancelJump();
        this.smallDashSkill.startCooldown(null);
        if (interrupt) {
            var var30: Null<Float> = cast 1;
            if (var30 == null) {
                var30 = cast -1;
            }
            if (cast(var30, Float) >= 0.0) {
                cd2 = this.cd;
                var40 = Math.ffloor(cast(var30, Float) * this.cd.baseFps * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(528482304);
                if (get2 == null || var40 >= get2.frames || !false) {
                    if (var40 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var40;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(528482304, var40);
                            cd2.fastCheck.set(528482304, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
            } else {
                if (this.phase == 4) {
                    cd3 = this.cd;
                    var62 = Math.ffloor(this.cd.baseFps * 1000.0) / 1000.0;
                    get3 = cd3.fastCheck.get(528482304);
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
                                cdInst3 = new tool.Cooldown.CdInst(528482304, var62);
                                cd3.fastCheck.set(528482304, cdInst3);
                                cd3.cdList.push(cdInst3);
                            }
                        }
                    }
                } else {
                    if (this.numAtkBeforePause > 0) {
                        cd4 = this.cd;
                        var93 = Math.ffloor(1.5 * this.cd.baseFps * 1000.0) / 1000.0;
                        get4 = cd4.fastCheck.get(528482304);
                        if (get4 == null || var93 >= get4.frames || !false) {
                            if (var93 <= 0.0 && get4 != null) {
                                if (get4 != null) {
                                    cd4.cdList.remove(get4);
                                    get4.frames = 0.0;
                                    cd4.fastCheck.remove(get4.k);
                                }
                            } else {
                                if (get4 != null) {
                                    get4.frames = var93;
                                } else {
                                    cdInst4 = new tool.Cooldown.CdInst(528482304, var93);
                                    cd4.fastCheck.set(528482304, cdInst4);
                                    cd4.cdList.push(cdInst4);
                                }
                            }
                        }
                    } else {
                        if (this.phase == 1) {
                            cd5 = this.cd;
                            var128 = Math.ffloor((this.stepPhase1 == 1 ? 4.0 : (this.stepPhase1 == 2 ? 3.0 : 2.0)) * this.cd.baseFps * 1000.0) / 1000.0;
                            get5 = cd5.fastCheck.get(528482304);
                            if (get5 == null || var128 >= get5.frames || !false) {
                                if (var128 <= 0.0 && get5 != null) {
                                    if (get5 != null) {
                                        cd5.cdList.remove(get5);
                                        get5.frames = 0.0;
                                        cd5.fastCheck.remove(get5.k);
                                    }
                                } else {
                                    if (get5 != null) {
                                        get5.frames = var128;
                                    } else {
                                        cdInst5 = new tool.Cooldown.CdInst(528482304, var128);
                                        cd5.fastCheck.set(528482304, cdInst5);
                                        cd5.cdList.push(cdInst5);
                                    }
                                }
                            }
                        } else {
                            if (this.phase == 2) {
                                cd6 = this.cd;
                                var163 = Math.ffloor((this.stepPhase2 == 1 ? 4.0 : (this.stepPhase2 == 2 ? 3.0 : 2.0)) * this.cd.baseFps * 1000.0) / 1000.0;
                                get6 = cd6.fastCheck.get(528482304);
                                if (get6 == null || var163 >= get6.frames || !false) {
                                    if (var163 <= 0.0 && get6 != null) {
                                        if (get6 != null) {
                                            cd6.cdList.remove(get6);
                                            get6.frames = 0.0;
                                            cd6.fastCheck.remove(get6.k);
                                        }
                                    } else {
                                        if (get6 != null) {
                                            get6.frames = var163;
                                        } else {
                                            cdInst6 = new tool.Cooldown.CdInst(528482304, var163);
                                            cd6.fastCheck.set(528482304, cdInst6);
                                            cd6.cdList.push(cdInst6);
                                        }
                                    }
                                }
                            } else {
                                if (this.phase == 3) {
                                    cd7 = this.cd;
                                    var198 = Math.ffloor((this.stepPhase3 == 1 ? 4.0 : (this.stepPhase3 == 2 ? 3.0 : 2.0)) * this.cd.baseFps * 1000.0) / 1000.0;
                                    get7 = cd7.fastCheck.get(528482304);
                                    if (get7 == null || var198 >= get7.frames || !false) {
                                        if (var198 <= 0.0 && get7 != null) {
                                            if (get7 != null) {
                                                cd7.cdList.remove(get7);
                                                get7.frames = 0.0;
                                                cd7.fastCheck.remove(get7.k);
                                            }
                                        } else {
                                            if (get7 != null) {
                                                get7.frames = var198;
                                            } else {
                                                cdInst7 = new tool.Cooldown.CdInst(528482304, var198);
                                                cd7.fastCheck.set(528482304, cdInst7);
                                                cd7.cdList.push(cdInst7);
                                            }
                                        }
                                    }
                                }
                            }
                        }
                        cd8 = this.cd;
                        cd9 = this.cd;
                        get8 = this.cd.fastCheck.get(528482304);
                        if (get8 == null) {
                            var224 = 0.0;
                        } else {
                            var224 = get8.frames;
                        }
                        var234 = Math.ffloor(var224 / this.cd.baseFps * cd9.baseFps * 1000.0) / 1000.0;
                        get9 = cd8.fastCheck.get(31457280);
                        if (get9 == null || var234 >= get9.frames || !false) {
                            if (var234 <= 0.0 && get9 != null) {
                                if (get9 != null) {
                                    cd8.cdList.remove(get9);
                                    get9.frames = 0.0;
                                    cd8.fastCheck.remove(get9.k);
                                }
                            } else {
                                if (get9 != null) {
                                    get9.frames = var234;
                                } else {
                                    cdInst2 = new tool.Cooldown.CdInst(31457280, var234);
                                    cd8.fastCheck.set(31457280, cdInst2);
                                    cd8.cdList.push(cdInst2);
                                }
                            }
                        }
                        this.say(this.randomSay[this.currentSay], null, null, null);
                        this.currentSay++;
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
                cd10 = this.cd;
                var275 = Math.ffloor(this.cd.baseFps * 1000.0) / 1000.0;
                get10 = cd10.fastCheck.get(528482304);
                if (get10 == null || var275 >= get10.frames || !false) {
                    if (var275 <= 0.0 && get10 != null) {
                        if (get10 != null) {
                            cd10.cdList.remove(get10);
                            get10.frames = 0.0;
                            cd10.fastCheck.remove(get10.k);
                        }
                    } else {
                        if (get10 != null) {
                            get10.frames = var275;
                        } else {
                            cdInst8 = new tool.Cooldown.CdInst(528482304, var275);
                            cd10.fastCheck.set(528482304, cdInst8);
                            cd10.cdList.push(cdInst8);
                        }
                    }
                }
            } else {
                if (this.numAtkBeforePause > 0) {
                    cd11 = this.cd;
                    var306 = Math.ffloor(1.5 * this.cd.baseFps * 1000.0) / 1000.0;
                    get11 = cd11.fastCheck.get(528482304);
                    if (get11 == null || var306 >= get11.frames || !false) {
                        if (var306 <= 0.0 && get11 != null) {
                            if (get11 != null) {
                                cd11.cdList.remove(get11);
                                get11.frames = 0.0;
                                cd11.fastCheck.remove(get11.k);
                            }
                        } else {
                            if (get11 != null) {
                                get11.frames = var306;
                            } else {
                                cdInst9 = new tool.Cooldown.CdInst(528482304, var306);
                                cd11.fastCheck.set(528482304, cdInst9);
                                cd11.cdList.push(cdInst9);
                            }
                        }
                    }
                } else {
                    if (this.phase == 1) {
                        cd12 = this.cd;
                        var341 = Math.ffloor((this.stepPhase1 == 1 ? 4.0 : (this.stepPhase1 == 2 ? 3.0 : 2.0)) * this.cd.baseFps * 1000.0) / 1000.0;
                        get12 = cd12.fastCheck.get(528482304);
                        if (get12 == null || var341 >= get12.frames || !false) {
                            if (var341 <= 0.0 && get12 != null) {
                                if (get12 != null) {
                                    cd12.cdList.remove(get12);
                                    get12.frames = 0.0;
                                    cd12.fastCheck.remove(get12.k);
                                }
                            } else {
                                if (get12 != null) {
                                    get12.frames = var341;
                                } else {
                                    cdInst10 = new tool.Cooldown.CdInst(528482304, var341);
                                    cd12.fastCheck.set(528482304, cdInst10);
                                    cd12.cdList.push(cdInst10);
                                }
                            }
                        }
                    } else {
                        if (this.phase == 2) {
                            cd13 = this.cd;
                            var376 = Math.ffloor((this.stepPhase2 == 1 ? 4.0 : (this.stepPhase2 == 2 ? 3.0 : 2.0)) * this.cd.baseFps * 1000.0) / 1000.0;
                            get13 = cd13.fastCheck.get(528482304);
                            if (get13 == null || var376 >= get13.frames || !false) {
                                if (var376 <= 0.0 && get13 != null) {
                                    if (get13 != null) {
                                        cd13.cdList.remove(get13);
                                        get13.frames = 0.0;
                                        cd13.fastCheck.remove(get13.k);
                                    }
                                } else {
                                    if (get13 != null) {
                                        get13.frames = var376;
                                    } else {
                                        cdInst11 = new tool.Cooldown.CdInst(528482304, var376);
                                        cd13.fastCheck.set(528482304, cdInst11);
                                        cd13.cdList.push(cdInst11);
                                    }
                                }
                            }
                        } else {
                            if (this.phase == 3) {
                                cd14 = this.cd;
                                var411 = Math.ffloor((this.stepPhase3 == 1 ? 4.0 : (this.stepPhase3 == 2 ? 3.0 : 2.0)) * this.cd.baseFps * 1000.0) / 1000.0;
                                get14 = cd14.fastCheck.get(528482304);
                                if (get14 == null || var411 >= get14.frames || !false) {
                                    if (var411 <= 0.0 && get14 != null) {
                                        if (get14 != null) {
                                            cd14.cdList.remove(get14);
                                            get14.frames = 0.0;
                                            cd14.fastCheck.remove(get14.k);
                                        }
                                    } else {
                                        if (get14 != null) {
                                            get14.frames = var411;
                                        } else {
                                            cdInst12 = new tool.Cooldown.CdInst(528482304, var411);
                                            cd14.fastCheck.set(528482304, cdInst12);
                                            cd14.cdList.push(cdInst12);
                                        }
                                    }
                                }
                            }
                        }
                    }
                    cd15 = this.cd;
                    cd16 = this.cd;
                    get15 = this.cd.fastCheck.get(528482304);
                    if (get15 == null) {
                        var438 = 0.0;
                    } else {
                        var438 = get15.frames;
                    }
                    var448 = Math.ffloor(var438 / this.cd.baseFps * cd16.baseFps * 1000.0) / 1000.0;
                    get16 = cd15.fastCheck.get(31457280);
                    if (get16 == null || var448 >= get16.frames || !false) {
                        if (var448 <= 0.0 && get16 != null) {
                            if (get16 != null) {
                                cd15.cdList.remove(get16);
                                get16.frames = 0.0;
                                cd15.fastCheck.remove(get16.k);
                            }
                        } else {
                            if (get16 != null) {
                                get16.frames = var448;
                            } else {
                                cdInst13 = new tool.Cooldown.CdInst(31457280, var448);
                                cd15.fastCheck.set(31457280, cdInst13);
                                cd15.cdList.push(cdInst13);
                            }
                        }
                    }
                    this.say(this.randomSay[this.currentSay], null, null, null);
                    this.currentSay++;
                    currentSay3 = this.currentSay;
                    if (currentSay3 >= this.randomSay.length) {
                        this.currentSay = 0;
                    }
                    this.numAtkBeforePause = (this.phase == 3 ? 2 : 3);
                }
            }
        }
        this.spr.get_anim().stopWithStateAnims();
        var cd17: tool.Cooldown = this.cd;
        var get17: tool.Cooldown.CdInst = cd17.fastCheck.get(-1579155456);
        if (get17 != null) {
            cd17.cdList.remove(get17);
            get17.frames = 0.0;
            cd17.fastCheck.remove(get17.k);
        }
    }

    public function canSpin(): Bool {
        if (this.spinSkill.isReady() && !super.moveBlocked()) {
            return true;
        }
        return false;
    }

    public function stopSpin(): Void {
        var cdInst: tool.Cooldown.CdInst;
        var cd4: tool.Cooldown;
        var var83: Float;
        var get4: tool.Cooldown.CdInst;
        var cdInst3: tool.Cooldown.CdInst;
        var cd5: tool.Cooldown;
        var var118: Float;
        var get5: tool.Cooldown.CdInst;
        var cdInst4: tool.Cooldown.CdInst;
        var cd6: tool.Cooldown;
        var var153: Float;
        var get6: tool.Cooldown.CdInst;
        var cdInst5: tool.Cooldown.CdInst;
        var cd7: tool.Cooldown;
        var var188: Float;
        var get7: tool.Cooldown.CdInst;
        var cdInst6: tool.Cooldown.CdInst;
        var cd8: tool.Cooldown;
        var cd9: tool.Cooldown;
        var get8: tool.Cooldown.CdInst;
        var var214: Float;
        var var224: Float;
        var get9: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var currentSay2: Int;
        var cd2: tool.Cooldown = this.cd;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(25165824);
        if (get2 != null) {
            cd2.cdList.remove(get2);
            get2.frames = 0.0;
            cd2.fastCheck.remove(get2.k);
        }
        super.setAffectS(8, cast(super.getOldSkillInfos("spin").props.stunTime, Float), 0.0, null);
        this._level.fx.spinnerEnd(this);
        super.removeAllAffects(6);
        this.diminishingReturns[2] = 0;
        this.diminishingReturnsTimers[2] = 0.0;
        if (this.phase == 4) {
            var cd3: tool.Cooldown = this.cd;
            var var53: Float = Math.ffloor(this.cd.baseFps * 1000.0) / 1000.0;
            var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(528482304);
            if (get3 == null || var53 >= get3.frames || !false) {
                if (var53 <= 0.0 && get3 != null) {
                    if (get3 != null) {
                        cd3.cdList.remove(get3);
                        get3.frames = 0.0;
                        cd3.fastCheck.remove(get3.k);
                    }
                } else {
                    if (get3 != null) {
                        get3.frames = var53;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(528482304, var53);
                        cd3.fastCheck.set(528482304, cdInst);
                        cd3.cdList.push(cdInst);
                    }
                }
            }
        } else {
            if (this.numAtkBeforePause > 0) {
                cd4 = this.cd;
                var83 = Math.ffloor(1.5 * this.cd.baseFps * 1000.0) / 1000.0;
                get4 = cd4.fastCheck.get(528482304);
                if (get4 == null || var83 >= get4.frames || !false) {
                    if (var83 <= 0.0 && get4 != null) {
                        if (get4 != null) {
                            cd4.cdList.remove(get4);
                            get4.frames = 0.0;
                            cd4.fastCheck.remove(get4.k);
                        }
                    } else {
                        if (get4 != null) {
                            get4.frames = var83;
                        } else {
                            cdInst3 = new tool.Cooldown.CdInst(528482304, var83);
                            cd4.fastCheck.set(528482304, cdInst3);
                            cd4.cdList.push(cdInst3);
                        }
                    }
                }
            } else {
                if (this.phase == 1) {
                    cd5 = this.cd;
                    var118 = Math.ffloor((this.stepPhase1 == 1 ? 4.0 : (this.stepPhase1 == 2 ? 3.0 : 2.0)) * this.cd.baseFps * 1000.0) / 1000.0;
                    get5 = cd5.fastCheck.get(528482304);
                    if (get5 == null || var118 >= get5.frames || !false) {
                        if (var118 <= 0.0 && get5 != null) {
                            if (get5 != null) {
                                cd5.cdList.remove(get5);
                                get5.frames = 0.0;
                                cd5.fastCheck.remove(get5.k);
                            }
                        } else {
                            if (get5 != null) {
                                get5.frames = var118;
                            } else {
                                cdInst4 = new tool.Cooldown.CdInst(528482304, var118);
                                cd5.fastCheck.set(528482304, cdInst4);
                                cd5.cdList.push(cdInst4);
                            }
                        }
                    }
                } else {
                    if (this.phase == 2) {
                        cd6 = this.cd;
                        var153 = Math.ffloor((this.stepPhase2 == 1 ? 4.0 : (this.stepPhase2 == 2 ? 3.0 : 2.0)) * this.cd.baseFps * 1000.0) / 1000.0;
                        get6 = cd6.fastCheck.get(528482304);
                        if (get6 == null || var153 >= get6.frames || !false) {
                            if (var153 <= 0.0 && get6 != null) {
                                if (get6 != null) {
                                    cd6.cdList.remove(get6);
                                    get6.frames = 0.0;
                                    cd6.fastCheck.remove(get6.k);
                                }
                            } else {
                                if (get6 != null) {
                                    get6.frames = var153;
                                } else {
                                    cdInst5 = new tool.Cooldown.CdInst(528482304, var153);
                                    cd6.fastCheck.set(528482304, cdInst5);
                                    cd6.cdList.push(cdInst5);
                                }
                            }
                        }
                    } else {
                        if (this.phase == 3) {
                            cd7 = this.cd;
                            var188 = Math.ffloor((this.stepPhase3 == 1 ? 4.0 : (this.stepPhase3 == 2 ? 3.0 : 2.0)) * this.cd.baseFps * 1000.0) / 1000.0;
                            get7 = cd7.fastCheck.get(528482304);
                            if (get7 == null || var188 >= get7.frames || !false) {
                                if (var188 <= 0.0 && get7 != null) {
                                    if (get7 != null) {
                                        cd7.cdList.remove(get7);
                                        get7.frames = 0.0;
                                        cd7.fastCheck.remove(get7.k);
                                    }
                                } else {
                                    if (get7 != null) {
                                        get7.frames = var188;
                                    } else {
                                        cdInst6 = new tool.Cooldown.CdInst(528482304, var188);
                                        cd7.fastCheck.set(528482304, cdInst6);
                                        cd7.cdList.push(cdInst6);
                                    }
                                }
                            }
                        }
                    }
                }
                cd8 = this.cd;
                cd9 = this.cd;
                get8 = this.cd.fastCheck.get(528482304);
                if (get8 == null) {
                    var214 = 0.0;
                } else {
                    var214 = get8.frames;
                }
                var224 = Math.ffloor(var214 / this.cd.baseFps * cd9.baseFps * 1000.0) / 1000.0;
                get9 = cd8.fastCheck.get(31457280);
                if (get9 == null || var224 >= get9.frames || !false) {
                    if (var224 <= 0.0 && get9 != null) {
                        if (get9 != null) {
                            cd8.cdList.remove(get9);
                            get9.frames = 0.0;
                            cd8.fastCheck.remove(get9.k);
                        }
                    } else {
                        if (get9 != null) {
                            get9.frames = var224;
                        } else {
                            cdInst2 = new tool.Cooldown.CdInst(31457280, var224);
                            cd8.fastCheck.set(31457280, cdInst2);
                            cd8.cdList.push(cdInst2);
                        }
                    }
                }
                this.say(this.randomSay[this.currentSay], null, null, null);
                this.currentSay++;
                currentSay2 = this.currentSay;
                if (currentSay2 >= this.randomSay.length) {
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
        var var32: (Void -> Float);
        var var34: ((Float) -> Void);
        var var105: (Void -> Float);
        var var107: ((Float) -> Void);
        var cdInst: tool.Cooldown.CdInst;
        if (this.stepPhase1 <= 1) {
            return;
        }
        var var6: hl.Bytes = new hl.Bytes(24);
        var6.setF64(0 << 3, -Math.PI / 8.0);
        var var2: Int = 0 + 1;
        var6.setF64(var2 << 3, -Math.PI / 4.0);
        var2++;
        var6.setF64(var2 << 3, -Math.PI * 3.0 / 8.0);
        this.arSBAngle = cast hl.types.ArrayBase.allocF64(var6, 3);
        if (this.ringPortal == null) {
            var var11: Null<Float> = 0.5;
            var var12: Null<Float> = 0.5;
            if (var12 == null) {
                var12 = 0.0;
            }
            if (var11 == null) {
                var11 = 0.0;
            }
            var hSprite: HSprite = new HSprite(Assets.fx, "portalEnterRing", 0, null);
            if (null != null) {
                null.addChild(hSprite);
            }
            var pivot2: SpritePivot = hSprite.pivot;
            pivot2.centerFactorX = cast(var11, Float);
            pivot2.centerFactorY = cast(var12, Float);
            pivot2.usingFactor = true;
            pivot2.isUndefined = false;
            if (null != null) {
                hSprite.smooth = null;
            }
            this.ringPortal = hSprite;
            this._level.scroller.addChildAt(this.ringPortal, Const.DP_ROOM_BACK);
        }
        var ringPortal2: HSprite = this.ringPortal;
        ringPortal2.posChanged = true;
        ringPortal2.x = this.cx * 24;
        ringPortal2.posChanged = true;
        ringPortal2.y = (this.cy - 4) * 24;
        this.ringPortal.set_visible(true);
        this._level.fx.collectorPortalStart(this.ringPortal.x, this.ringPortal.y, 8450041, 16301458);
        var tw2: Tweenie = this.tw;
        var var31: (Void -> Dynamic) = () -> this.ringPortal.scaleX;
        if (var31 == null) {
            var32 = null;
        } else {
            var32 = () -> cast(var31(), Float);
        }
        var var33: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        var arg0RingPortal: HSprite = this.ringPortal;
        arg0RingPortal.posChanged = true;
        arg0RingPortal.scaleX = cast(_setV, Float);
    };
        var34 = var33;
        var _tween: Tween = Tweenie.inlineL357(tw2, var32, var34, cast 0, 1.0, 200.0);
        var tw3: Tweenie = this.tw;
        var var104: (Void -> Dynamic) = () -> this.ringPortal.scaleY;
        if (var104 == null) {
            var105 = null;
        } else {
            var105 = () -> cast(var104(), Float);
        }
        var var106: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        var arg0RingPortal: HSprite = this.ringPortal;
        arg0RingPortal.posChanged = true;
        arg0RingPortal.scaleY = cast(_setV, Float);
    };
        var107 = var106;
        _tween = Tweenie.inlineL357(tw3, var105, var107, cast 0, 1.0, 200.0);
        var cd2: tool.Cooldown = this.cd;
        var var122: Float = Math.ffloor(0.2 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(-1587544064);
        if (get2 == null || var122 >= get2.frames || !false) {
            if (var122 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var122;
                } else {
                    cdInst = new tool.Cooldown.CdInst(-1587544064, var122);
                    cd2.fastCheck.set(-1587544064, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
    }

    public function popSpikeBall(): Void {
        var var21: (Void -> Float);
        var var23: ((Float) -> Void);
        var cdInst2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        if (this.ringPortal == null) {
            this.initPopSpikeBall();
            return;
        }
        var arraySplice2: Null<Float> = this.rseed.arraySplice((cast this.arSBAngle : Array<Dynamic>));
        var rseed2: Rand = this.rseed;
        var var39: Float = (rseed2.seed * 16807.0) % 2147483647.0;
        rseed2.seed = var39;
        var csb: en.mob.boss.collector.CollectorSpikeBall = new en.mob.boss.collector.CollectorSpikeBall(this, 0, 0, cast(arraySplice2, Float) * (((Std.int(var39) & 1073741823) : Int) % 2 * 2 - 1));
        csb.init();
        csb.setPosPixel(this.ringPortal.x, this.ringPortal.y + 25.0);
        csb.spr.alpha = 0.0;
        var tw2: Tweenie = this.tw;
        var var20: (Void -> Dynamic) = () -> csb.sprAlpha;
        if (var20 == null) {
            var21 = null;
        } else {
            var21 = () -> cast(var20(), Float);
        }
        var var22: ((Dynamic) -> Void) = (_setV) -> csb.set_sprAlpha(cast(_setV, Float));
        var23 = var22;
        var _tween: Tween = Tweenie.inlineL357(tw2, var21, var23, cast 0, 1.0, 200.0);
        this._level.fx.collectorPortalEnd(this.ringPortal.x, this.ringPortal.y, 8450041);
        this.ringPortal.set_visible(false);
        var numSB: Int = (pr.Level.inlineL41(this._level.entitiesByClass, 40219) : Array<Dynamic>).length;
        if (numSB != 3 && numSB != this.stepPhase1 - 1) {
            var cd3: tool.Cooldown = this.cd;
            var var108: Float = Math.ffloor(0.5 * this.cd.baseFps * 1000.0) / 1000.0;
            var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(-1587544064);
            if (get3 == null || var108 >= get3.frames || !false) {
                if (var108 <= 0.0 && get3 != null) {
                    if (get3 != null) {
                        cd3.cdList.remove(get3);
                        get3.frames = 0.0;
                        cd3.fastCheck.remove(get3.k);
                    }
                } else {
                    if (get3 != null) {
                        get3.frames = var108;
                    } else {
                        cdInst2 = new tool.Cooldown.CdInst(-1587544064, var108);
                        cd3.fastCheck.set(-1587544064, cdInst2);
                        cd3.cdList.push(cdInst2);
                    }
                }
            }
        } else {
            var cd2: tool.Cooldown = this.cd;
            var var81: Float = Math.ffloor(0.2 * this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(-1585446912);
            if (get2 == null || var81 >= get2.frames || !false) {
                if (var81 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var81;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(-1585446912, var81);
                        cd2.fastCheck.set(-1585446912, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
        }
    }

    public function endPopSpikeBall(): Void {
        Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/inter/portal_depop.wav", hxd.res.Sound) : hxd.res.Sound), null);
        if (this.ringPortal != null && this._level != null && this._level.fx != null) {
            this._level.fx.collectorPortalClose(this.ringPortal.x, this.ringPortal.y, 14849133);
        }
    }

    public function initLaserBeamPhase(): Void {
        var cdInst: tool.Cooldown.CdInst;
        var cd2: tool.Cooldown = this.cd;
        var var35: Float = Math.ffloor(0.6 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(-1568669696);
        if (get2 == null || var35 >= get2.frames || !false) {
            if (var35 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var35;
                } else {
                    cdInst = new tool.Cooldown.CdInst(-1568669696, var35);
                    cd2.fastCheck.set(-1568669696, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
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
        var var17: (Void -> Float);
        var var19: ((Float) -> Void);
        var cd2: tool.Cooldown;
        var var64: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var cd3: tool.Cooldown;
        var var87: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst3: tool.Cooldown.CdInst;
        var cd4: tool.Cooldown;
        var var118: Float;
        var get4: tool.Cooldown.CdInst;
        var cdInst4: tool.Cooldown.CdInst;
        var cd5: tool.Cooldown;
        var var153: Float;
        var get5: tool.Cooldown.CdInst;
        var cdInst5: tool.Cooldown.CdInst;
        var cd6: tool.Cooldown;
        var var188: Float;
        var get6: tool.Cooldown.CdInst;
        var cdInst6: tool.Cooldown.CdInst;
        var cd7: tool.Cooldown;
        var var223: Float;
        var get7: tool.Cooldown.CdInst;
        var cdInst7: tool.Cooldown.CdInst;
        var cd8: tool.Cooldown;
        var cd9: tool.Cooldown;
        var get8: tool.Cooldown.CdInst;
        var var249: Float;
        var var259: Float;
        var get9: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var currentSay2: Int;
        var cd10: tool.Cooldown;
        var var300: Float;
        var get10: tool.Cooldown.CdInst;
        var cdInst8: tool.Cooldown.CdInst;
        var cd11: tool.Cooldown;
        var var331: Float;
        var get11: tool.Cooldown.CdInst;
        var cdInst9: tool.Cooldown.CdInst;
        var cd12: tool.Cooldown;
        var var366: Float;
        var get12: tool.Cooldown.CdInst;
        var cdInst10: tool.Cooldown.CdInst;
        var cd13: tool.Cooldown;
        var var401: Float;
        var get13: tool.Cooldown.CdInst;
        var cdInst11: tool.Cooldown.CdInst;
        var cd14: tool.Cooldown;
        var var436: Float;
        var get14: tool.Cooldown.CdInst;
        var cdInst12: tool.Cooldown.CdInst;
        var cd15: tool.Cooldown;
        var cd16: tool.Cooldown;
        var get15: tool.Cooldown.CdInst;
        var var463: Float;
        var var473: Float;
        var get16: tool.Cooldown.CdInst;
        var cdInst13: tool.Cooldown.CdInst;
        var currentSay3: Int;
        this.collisionMode = CollisionMode.Normal;
        this.hasGravity = true;
        this.baseWeight = 1.0;
        this.mode = en.mob.boss.BCMode.Idle;
        this.offsetCamY = -50;
        super.removeAllAffects(5);
        super.setAffectS(63, 3.0, 0.0, null);
        this.spr.get_anim().stopWithStateAnims();
        var viewport2: Viewport = this._level.viewport;
        var tw2: Tweenie = viewport2.tw;
        var var16: (Void -> Dynamic) = () -> viewport2.zoom;
        if (var16 == null) {
            var17 = null;
        } else {
            var17 = () -> cast(var16(), Float);
        }
        var var18: ((Dynamic) -> Void) = (var1) -> viewport2.set_zoom(cast(var1, Float));
        var19 = var18;
        tw2.create_(var17, var19, null, 1.0, null, cast 1000).update(viewport2.updateSizes);
        if (interrupt) {
            var var52: Null<Float> = cast 1;
            if (var52 == null) {
                var52 = cast -1;
            }
            if (cast(var52, Float) >= 0.0) {
                cd2 = this.cd;
                var64 = Math.ffloor(cast(var52, Float) * this.cd.baseFps * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(528482304);
                if (get2 == null || var64 >= get2.frames || !false) {
                    if (var64 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var64;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(528482304, var64);
                            cd2.fastCheck.set(528482304, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
            } else {
                if (this.phase == 4) {
                    cd3 = this.cd;
                    var87 = Math.ffloor(this.cd.baseFps * 1000.0) / 1000.0;
                    get3 = cd3.fastCheck.get(528482304);
                    if (get3 == null || var87 >= get3.frames || !false) {
                        if (var87 <= 0.0 && get3 != null) {
                            if (get3 != null) {
                                cd3.cdList.remove(get3);
                                get3.frames = 0.0;
                                cd3.fastCheck.remove(get3.k);
                            }
                        } else {
                            if (get3 != null) {
                                get3.frames = var87;
                            } else {
                                cdInst3 = new tool.Cooldown.CdInst(528482304, var87);
                                cd3.fastCheck.set(528482304, cdInst3);
                                cd3.cdList.push(cdInst3);
                            }
                        }
                    }
                } else {
                    if (this.numAtkBeforePause > 0) {
                        cd4 = this.cd;
                        var118 = Math.ffloor(1.5 * this.cd.baseFps * 1000.0) / 1000.0;
                        get4 = cd4.fastCheck.get(528482304);
                        if (get4 == null || var118 >= get4.frames || !false) {
                            if (var118 <= 0.0 && get4 != null) {
                                if (get4 != null) {
                                    cd4.cdList.remove(get4);
                                    get4.frames = 0.0;
                                    cd4.fastCheck.remove(get4.k);
                                }
                            } else {
                                if (get4 != null) {
                                    get4.frames = var118;
                                } else {
                                    cdInst4 = new tool.Cooldown.CdInst(528482304, var118);
                                    cd4.fastCheck.set(528482304, cdInst4);
                                    cd4.cdList.push(cdInst4);
                                }
                            }
                        }
                    } else {
                        if (this.phase == 1) {
                            cd5 = this.cd;
                            var153 = Math.ffloor((this.stepPhase1 == 1 ? 4.0 : (this.stepPhase1 == 2 ? 3.0 : 2.0)) * this.cd.baseFps * 1000.0) / 1000.0;
                            get5 = cd5.fastCheck.get(528482304);
                            if (get5 == null || var153 >= get5.frames || !false) {
                                if (var153 <= 0.0 && get5 != null) {
                                    if (get5 != null) {
                                        cd5.cdList.remove(get5);
                                        get5.frames = 0.0;
                                        cd5.fastCheck.remove(get5.k);
                                    }
                                } else {
                                    if (get5 != null) {
                                        get5.frames = var153;
                                    } else {
                                        cdInst5 = new tool.Cooldown.CdInst(528482304, var153);
                                        cd5.fastCheck.set(528482304, cdInst5);
                                        cd5.cdList.push(cdInst5);
                                    }
                                }
                            }
                        } else {
                            if (this.phase == 2) {
                                cd6 = this.cd;
                                var188 = Math.ffloor((this.stepPhase2 == 1 ? 4.0 : (this.stepPhase2 == 2 ? 3.0 : 2.0)) * this.cd.baseFps * 1000.0) / 1000.0;
                                get6 = cd6.fastCheck.get(528482304);
                                if (get6 == null || var188 >= get6.frames || !false) {
                                    if (var188 <= 0.0 && get6 != null) {
                                        if (get6 != null) {
                                            cd6.cdList.remove(get6);
                                            get6.frames = 0.0;
                                            cd6.fastCheck.remove(get6.k);
                                        }
                                    } else {
                                        if (get6 != null) {
                                            get6.frames = var188;
                                        } else {
                                            cdInst6 = new tool.Cooldown.CdInst(528482304, var188);
                                            cd6.fastCheck.set(528482304, cdInst6);
                                            cd6.cdList.push(cdInst6);
                                        }
                                    }
                                }
                            } else {
                                if (this.phase == 3) {
                                    cd7 = this.cd;
                                    var223 = Math.ffloor((this.stepPhase3 == 1 ? 4.0 : (this.stepPhase3 == 2 ? 3.0 : 2.0)) * this.cd.baseFps * 1000.0) / 1000.0;
                                    get7 = cd7.fastCheck.get(528482304);
                                    if (get7 == null || var223 >= get7.frames || !false) {
                                        if (var223 <= 0.0 && get7 != null) {
                                            if (get7 != null) {
                                                cd7.cdList.remove(get7);
                                                get7.frames = 0.0;
                                                cd7.fastCheck.remove(get7.k);
                                            }
                                        } else {
                                            if (get7 != null) {
                                                get7.frames = var223;
                                            } else {
                                                cdInst7 = new tool.Cooldown.CdInst(528482304, var223);
                                                cd7.fastCheck.set(528482304, cdInst7);
                                                cd7.cdList.push(cdInst7);
                                            }
                                        }
                                    }
                                }
                            }
                        }
                        cd8 = this.cd;
                        cd9 = this.cd;
                        get8 = this.cd.fastCheck.get(528482304);
                        if (get8 == null) {
                            var249 = 0.0;
                        } else {
                            var249 = get8.frames;
                        }
                        var259 = Math.ffloor(var249 / this.cd.baseFps * cd9.baseFps * 1000.0) / 1000.0;
                        get9 = cd8.fastCheck.get(31457280);
                        if (get9 == null || var259 >= get9.frames || !false) {
                            if (var259 <= 0.0 && get9 != null) {
                                if (get9 != null) {
                                    cd8.cdList.remove(get9);
                                    get9.frames = 0.0;
                                    cd8.fastCheck.remove(get9.k);
                                }
                            } else {
                                if (get9 != null) {
                                    get9.frames = var259;
                                } else {
                                    cdInst2 = new tool.Cooldown.CdInst(31457280, var259);
                                    cd8.fastCheck.set(31457280, cdInst2);
                                    cd8.cdList.push(cdInst2);
                                }
                            }
                        }
                        this.say(this.randomSay[this.currentSay], null, null, null);
                        this.currentSay++;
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
                cd10 = this.cd;
                var300 = Math.ffloor(this.cd.baseFps * 1000.0) / 1000.0;
                get10 = cd10.fastCheck.get(528482304);
                if (get10 == null || var300 >= get10.frames || !false) {
                    if (var300 <= 0.0 && get10 != null) {
                        if (get10 != null) {
                            cd10.cdList.remove(get10);
                            get10.frames = 0.0;
                            cd10.fastCheck.remove(get10.k);
                        }
                    } else {
                        if (get10 != null) {
                            get10.frames = var300;
                        } else {
                            cdInst8 = new tool.Cooldown.CdInst(528482304, var300);
                            cd10.fastCheck.set(528482304, cdInst8);
                            cd10.cdList.push(cdInst8);
                        }
                    }
                }
            } else {
                if (this.numAtkBeforePause > 0) {
                    cd11 = this.cd;
                    var331 = Math.ffloor(1.5 * this.cd.baseFps * 1000.0) / 1000.0;
                    get11 = cd11.fastCheck.get(528482304);
                    if (get11 == null || var331 >= get11.frames || !false) {
                        if (var331 <= 0.0 && get11 != null) {
                            if (get11 != null) {
                                cd11.cdList.remove(get11);
                                get11.frames = 0.0;
                                cd11.fastCheck.remove(get11.k);
                            }
                        } else {
                            if (get11 != null) {
                                get11.frames = var331;
                            } else {
                                cdInst9 = new tool.Cooldown.CdInst(528482304, var331);
                                cd11.fastCheck.set(528482304, cdInst9);
                                cd11.cdList.push(cdInst9);
                            }
                        }
                    }
                } else {
                    if (this.phase == 1) {
                        cd12 = this.cd;
                        var366 = Math.ffloor((this.stepPhase1 == 1 ? 4.0 : (this.stepPhase1 == 2 ? 3.0 : 2.0)) * this.cd.baseFps * 1000.0) / 1000.0;
                        get12 = cd12.fastCheck.get(528482304);
                        if (get12 == null || var366 >= get12.frames || !false) {
                            if (var366 <= 0.0 && get12 != null) {
                                if (get12 != null) {
                                    cd12.cdList.remove(get12);
                                    get12.frames = 0.0;
                                    cd12.fastCheck.remove(get12.k);
                                }
                            } else {
                                if (get12 != null) {
                                    get12.frames = var366;
                                } else {
                                    cdInst10 = new tool.Cooldown.CdInst(528482304, var366);
                                    cd12.fastCheck.set(528482304, cdInst10);
                                    cd12.cdList.push(cdInst10);
                                }
                            }
                        }
                    } else {
                        if (this.phase == 2) {
                            cd13 = this.cd;
                            var401 = Math.ffloor((this.stepPhase2 == 1 ? 4.0 : (this.stepPhase2 == 2 ? 3.0 : 2.0)) * this.cd.baseFps * 1000.0) / 1000.0;
                            get13 = cd13.fastCheck.get(528482304);
                            if (get13 == null || var401 >= get13.frames || !false) {
                                if (var401 <= 0.0 && get13 != null) {
                                    if (get13 != null) {
                                        cd13.cdList.remove(get13);
                                        get13.frames = 0.0;
                                        cd13.fastCheck.remove(get13.k);
                                    }
                                } else {
                                    if (get13 != null) {
                                        get13.frames = var401;
                                    } else {
                                        cdInst11 = new tool.Cooldown.CdInst(528482304, var401);
                                        cd13.fastCheck.set(528482304, cdInst11);
                                        cd13.cdList.push(cdInst11);
                                    }
                                }
                            }
                        } else {
                            if (this.phase == 3) {
                                cd14 = this.cd;
                                var436 = Math.ffloor((this.stepPhase3 == 1 ? 4.0 : (this.stepPhase3 == 2 ? 3.0 : 2.0)) * this.cd.baseFps * 1000.0) / 1000.0;
                                get14 = cd14.fastCheck.get(528482304);
                                if (get14 == null || var436 >= get14.frames || !false) {
                                    if (var436 <= 0.0 && get14 != null) {
                                        if (get14 != null) {
                                            cd14.cdList.remove(get14);
                                            get14.frames = 0.0;
                                            cd14.fastCheck.remove(get14.k);
                                        }
                                    } else {
                                        if (get14 != null) {
                                            get14.frames = var436;
                                        } else {
                                            cdInst12 = new tool.Cooldown.CdInst(528482304, var436);
                                            cd14.fastCheck.set(528482304, cdInst12);
                                            cd14.cdList.push(cdInst12);
                                        }
                                    }
                                }
                            }
                        }
                    }
                    cd15 = this.cd;
                    cd16 = this.cd;
                    get15 = this.cd.fastCheck.get(528482304);
                    if (get15 == null) {
                        var463 = 0.0;
                    } else {
                        var463 = get15.frames;
                    }
                    var473 = Math.ffloor(var463 / this.cd.baseFps * cd16.baseFps * 1000.0) / 1000.0;
                    get16 = cd15.fastCheck.get(31457280);
                    if (get16 == null || var473 >= get16.frames || !false) {
                        if (var473 <= 0.0 && get16 != null) {
                            if (get16 != null) {
                                cd15.cdList.remove(get16);
                                get16.frames = 0.0;
                                cd15.fastCheck.remove(get16.k);
                            }
                        } else {
                            if (get16 != null) {
                                get16.frames = var473;
                            } else {
                                cdInst13 = new tool.Cooldown.CdInst(31457280, var473);
                                cd15.fastCheck.set(31457280, cdInst13);
                                cd15.cdList.push(cdInst13);
                            }
                        }
                    }
                    this.say(this.randomSay[this.currentSay], null, null, null);
                    this.currentSay++;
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
        var cdInst: tool.Cooldown.CdInst;
        var cdInst3: tool.Cooldown.CdInst;
        var cd4: tool.Cooldown;
        var var81: Float;
        var get4: tool.Cooldown.CdInst;
        var cdInst4: tool.Cooldown.CdInst;
        var cd5: tool.Cooldown;
        var var116: Float;
        var get5: tool.Cooldown.CdInst;
        var cdInst5: tool.Cooldown.CdInst;
        var cd6: tool.Cooldown;
        var var151: Float;
        var get6: tool.Cooldown.CdInst;
        var cdInst6: tool.Cooldown.CdInst;
        var cd7: tool.Cooldown;
        var var186: Float;
        var get7: tool.Cooldown.CdInst;
        var cdInst7: tool.Cooldown.CdInst;
        var cd8: tool.Cooldown;
        var cd9: tool.Cooldown;
        var get8: tool.Cooldown.CdInst;
        var var212: Float;
        var var222: Float;
        var get9: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var currentSay2: Int;
        this.mode = en.mob.boss.BCMode.Idle;
        super.removeAllAffects(43);
        super.lockAiS(0.3);
        var cd2: tool.Cooldown = this.cd;
        var var28: Float = Math.ffloor(0.3 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(-1570766848);
        if (get2 == null || var28 >= get2.frames || !false) {
            if (var28 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var28;
                } else {
                    cdInst = new tool.Cooldown.CdInst(-1570766848, var28);
                    cd2.fastCheck.set(-1570766848, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        if (this.phase == 4) {
            var cd3: tool.Cooldown = this.cd;
            var var50: Float = Math.ffloor(this.cd.baseFps * 1000.0) / 1000.0;
            var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(528482304);
            if (get3 == null || var50 >= get3.frames || !false) {
                if (var50 <= 0.0 && get3 != null) {
                    if (get3 != null) {
                        cd3.cdList.remove(get3);
                        get3.frames = 0.0;
                        cd3.fastCheck.remove(get3.k);
                    }
                } else {
                    if (get3 != null) {
                        get3.frames = var50;
                    } else {
                        cdInst3 = new tool.Cooldown.CdInst(528482304, var50);
                        cd3.fastCheck.set(528482304, cdInst3);
                        cd3.cdList.push(cdInst3);
                    }
                }
            }
        } else {
            if (this.numAtkBeforePause > 0) {
                cd4 = this.cd;
                var81 = Math.ffloor(1.5 * this.cd.baseFps * 1000.0) / 1000.0;
                get4 = cd4.fastCheck.get(528482304);
                if (get4 == null || var81 >= get4.frames || !false) {
                    if (var81 <= 0.0 && get4 != null) {
                        if (get4 != null) {
                            cd4.cdList.remove(get4);
                            get4.frames = 0.0;
                            cd4.fastCheck.remove(get4.k);
                        }
                    } else {
                        if (get4 != null) {
                            get4.frames = var81;
                        } else {
                            cdInst4 = new tool.Cooldown.CdInst(528482304, var81);
                            cd4.fastCheck.set(528482304, cdInst4);
                            cd4.cdList.push(cdInst4);
                        }
                    }
                }
            } else {
                if (this.phase == 1) {
                    cd5 = this.cd;
                    var116 = Math.ffloor((this.stepPhase1 == 1 ? 4.0 : (this.stepPhase1 == 2 ? 3.0 : 2.0)) * this.cd.baseFps * 1000.0) / 1000.0;
                    get5 = cd5.fastCheck.get(528482304);
                    if (get5 == null || var116 >= get5.frames || !false) {
                        if (var116 <= 0.0 && get5 != null) {
                            if (get5 != null) {
                                cd5.cdList.remove(get5);
                                get5.frames = 0.0;
                                cd5.fastCheck.remove(get5.k);
                            }
                        } else {
                            if (get5 != null) {
                                get5.frames = var116;
                            } else {
                                cdInst5 = new tool.Cooldown.CdInst(528482304, var116);
                                cd5.fastCheck.set(528482304, cdInst5);
                                cd5.cdList.push(cdInst5);
                            }
                        }
                    }
                } else {
                    if (this.phase == 2) {
                        cd6 = this.cd;
                        var151 = Math.ffloor((this.stepPhase2 == 1 ? 4.0 : (this.stepPhase2 == 2 ? 3.0 : 2.0)) * this.cd.baseFps * 1000.0) / 1000.0;
                        get6 = cd6.fastCheck.get(528482304);
                        if (get6 == null || var151 >= get6.frames || !false) {
                            if (var151 <= 0.0 && get6 != null) {
                                if (get6 != null) {
                                    cd6.cdList.remove(get6);
                                    get6.frames = 0.0;
                                    cd6.fastCheck.remove(get6.k);
                                }
                            } else {
                                if (get6 != null) {
                                    get6.frames = var151;
                                } else {
                                    cdInst6 = new tool.Cooldown.CdInst(528482304, var151);
                                    cd6.fastCheck.set(528482304, cdInst6);
                                    cd6.cdList.push(cdInst6);
                                }
                            }
                        }
                    } else {
                        if (this.phase == 3) {
                            cd7 = this.cd;
                            var186 = Math.ffloor((this.stepPhase3 == 1 ? 4.0 : (this.stepPhase3 == 2 ? 3.0 : 2.0)) * this.cd.baseFps * 1000.0) / 1000.0;
                            get7 = cd7.fastCheck.get(528482304);
                            if (get7 == null || var186 >= get7.frames || !false) {
                                if (var186 <= 0.0 && get7 != null) {
                                    if (get7 != null) {
                                        cd7.cdList.remove(get7);
                                        get7.frames = 0.0;
                                        cd7.fastCheck.remove(get7.k);
                                    }
                                } else {
                                    if (get7 != null) {
                                        get7.frames = var186;
                                    } else {
                                        cdInst7 = new tool.Cooldown.CdInst(528482304, var186);
                                        cd7.fastCheck.set(528482304, cdInst7);
                                        cd7.cdList.push(cdInst7);
                                    }
                                }
                            }
                        }
                    }
                }
                cd8 = this.cd;
                cd9 = this.cd;
                get8 = this.cd.fastCheck.get(528482304);
                if (get8 == null) {
                    var212 = 0.0;
                } else {
                    var212 = get8.frames;
                }
                var222 = Math.ffloor(var212 / this.cd.baseFps * cd9.baseFps * 1000.0) / 1000.0;
                get9 = cd8.fastCheck.get(31457280);
                if (get9 == null || var222 >= get9.frames || !false) {
                    if (var222 <= 0.0 && get9 != null) {
                        if (get9 != null) {
                            cd8.cdList.remove(get9);
                            get9.frames = 0.0;
                            cd8.fastCheck.remove(get9.k);
                        }
                    } else {
                        if (get9 != null) {
                            get9.frames = var222;
                        } else {
                            cdInst2 = new tool.Cooldown.CdInst(31457280, var222);
                            cd8.fastCheck.set(31457280, cdInst2);
                            cd8.cdList.push(cdInst2);
                        }
                    }
                }
                this.say(this.randomSay[this.currentSay], null, null, null);
                this.currentSay++;
                currentSay2 = this.currentSay;
                if (currentSay2 >= this.randomSay.length) {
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
        var cdInst: tool.Cooldown.CdInst;
        var cd3: tool.Cooldown;
        var var52: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst3: tool.Cooldown.CdInst;
        var cd4: tool.Cooldown;
        var var87: Float;
        var get4: tool.Cooldown.CdInst;
        var cdInst4: tool.Cooldown.CdInst;
        var cd5: tool.Cooldown;
        var var122: Float;
        var get5: tool.Cooldown.CdInst;
        var cdInst5: tool.Cooldown.CdInst;
        var cd6: tool.Cooldown;
        var var157: Float;
        var get6: tool.Cooldown.CdInst;
        var cdInst6: tool.Cooldown.CdInst;
        var cd7: tool.Cooldown;
        var cd8: tool.Cooldown;
        var get7: tool.Cooldown.CdInst;
        var var183: Float;
        var var193: Float;
        var get8: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var currentSay2: Int;
        this.mode = en.mob.boss.BCMode.Idle;
        this.spr.get_anim().stopWithStateAnims();
        if (this.phase == 4) {
            var cd2: tool.Cooldown = this.cd;
            var var27: Float = Math.ffloor(this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(528482304);
            if (get2 == null || var27 >= get2.frames || !false) {
                if (var27 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var27;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(528482304, var27);
                        cd2.fastCheck.set(528482304, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
        } else {
            if (this.numAtkBeforePause > 0) {
                cd3 = this.cd;
                var52 = Math.ffloor(1.5 * this.cd.baseFps * 1000.0) / 1000.0;
                get3 = cd3.fastCheck.get(528482304);
                if (get3 == null || var52 >= get3.frames || !false) {
                    if (var52 <= 0.0 && get3 != null) {
                        if (get3 != null) {
                            cd3.cdList.remove(get3);
                            get3.frames = 0.0;
                            cd3.fastCheck.remove(get3.k);
                        }
                    } else {
                        if (get3 != null) {
                            get3.frames = var52;
                        } else {
                            cdInst3 = new tool.Cooldown.CdInst(528482304, var52);
                            cd3.fastCheck.set(528482304, cdInst3);
                            cd3.cdList.push(cdInst3);
                        }
                    }
                }
            } else {
                if (this.phase == 1) {
                    cd4 = this.cd;
                    var87 = Math.ffloor((this.stepPhase1 == 1 ? 4.0 : (this.stepPhase1 == 2 ? 3.0 : 2.0)) * this.cd.baseFps * 1000.0) / 1000.0;
                    get4 = cd4.fastCheck.get(528482304);
                    if (get4 == null || var87 >= get4.frames || !false) {
                        if (var87 <= 0.0 && get4 != null) {
                            if (get4 != null) {
                                cd4.cdList.remove(get4);
                                get4.frames = 0.0;
                                cd4.fastCheck.remove(get4.k);
                            }
                        } else {
                            if (get4 != null) {
                                get4.frames = var87;
                            } else {
                                cdInst4 = new tool.Cooldown.CdInst(528482304, var87);
                                cd4.fastCheck.set(528482304, cdInst4);
                                cd4.cdList.push(cdInst4);
                            }
                        }
                    }
                } else {
                    if (this.phase == 2) {
                        cd5 = this.cd;
                        var122 = Math.ffloor((this.stepPhase2 == 1 ? 4.0 : (this.stepPhase2 == 2 ? 3.0 : 2.0)) * this.cd.baseFps * 1000.0) / 1000.0;
                        get5 = cd5.fastCheck.get(528482304);
                        if (get5 == null || var122 >= get5.frames || !false) {
                            if (var122 <= 0.0 && get5 != null) {
                                if (get5 != null) {
                                    cd5.cdList.remove(get5);
                                    get5.frames = 0.0;
                                    cd5.fastCheck.remove(get5.k);
                                }
                            } else {
                                if (get5 != null) {
                                    get5.frames = var122;
                                } else {
                                    cdInst5 = new tool.Cooldown.CdInst(528482304, var122);
                                    cd5.fastCheck.set(528482304, cdInst5);
                                    cd5.cdList.push(cdInst5);
                                }
                            }
                        }
                    } else {
                        if (this.phase == 3) {
                            cd6 = this.cd;
                            var157 = Math.ffloor((this.stepPhase3 == 1 ? 4.0 : (this.stepPhase3 == 2 ? 3.0 : 2.0)) * this.cd.baseFps * 1000.0) / 1000.0;
                            get6 = cd6.fastCheck.get(528482304);
                            if (get6 == null || var157 >= get6.frames || !false) {
                                if (var157 <= 0.0 && get6 != null) {
                                    if (get6 != null) {
                                        cd6.cdList.remove(get6);
                                        get6.frames = 0.0;
                                        cd6.fastCheck.remove(get6.k);
                                    }
                                } else {
                                    if (get6 != null) {
                                        get6.frames = var157;
                                    } else {
                                        cdInst6 = new tool.Cooldown.CdInst(528482304, var157);
                                        cd6.fastCheck.set(528482304, cdInst6);
                                        cd6.cdList.push(cdInst6);
                                    }
                                }
                            }
                        }
                    }
                }
                cd7 = this.cd;
                cd8 = this.cd;
                get7 = this.cd.fastCheck.get(528482304);
                if (get7 == null) {
                    var183 = 0.0;
                } else {
                    var183 = get7.frames;
                }
                var193 = Math.ffloor(var183 / this.cd.baseFps * cd8.baseFps * 1000.0) / 1000.0;
                get8 = cd7.fastCheck.get(31457280);
                if (get8 == null || var193 >= get8.frames || !false) {
                    if (var193 <= 0.0 && get8 != null) {
                        if (get8 != null) {
                            cd7.cdList.remove(get8);
                            get8.frames = 0.0;
                            cd7.fastCheck.remove(get8.k);
                        }
                    } else {
                        if (get8 != null) {
                            get8.frames = var193;
                        } else {
                            cdInst2 = new tool.Cooldown.CdInst(31457280, var193);
                            cd7.fastCheck.set(31457280, cdInst2);
                            cd7.cdList.push(cdInst2);
                        }
                    }
                }
                this.say(this.randomSay[this.currentSay], null, null, null);
                this.currentSay++;
                currentSay2 = this.currentSay;
                if (currentSay2 >= this.randomSay.length) {
                    this.currentSay = 0;
                }
                this.numAtkBeforePause = (this.phase == 3 ? 2 : 3);
            }
        }
    }

    public function prepareDrink(): Void {
        var cdInst: tool.Cooldown.CdInst;
        var var95: Float;
        var var97: Float;
        var var104: Float;
        var var117: Float;
        var var148: Int;
        var cd2: tool.Cooldown = this.cd;
        var var52: Float = Math.ffloor(99999.0 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(29360128);
        if (get2 == null || var52 >= get2.frames || !false) {
            if (var52 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var52;
                } else {
                    cdInst = new tool.Cooldown.CdInst(29360128, var52);
                    cd2.fastCheck.set(29360128, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        var play2: AnimManager = this.spr.get_anim().play("idleDrink", null, null);
        play2.play("drink", 1, true);
        play2.loop(null);
        this.move.stop();
        super.cleanDOT();
        var temp: Bool = this.drinkPhase >= 4;
        this._level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_collector_potion_grab.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
        this.delayer.addS(null, (__anon_29147).bind(__ClosureCtx_14560.Ctx(temp, this)), 1.3333333333333333);
        if (this.drinkPhase < 4) {
            super.setAffectS(28, 99999.0, 0.0, null);
        }
        super.setAffectResist(15, 1.0);
        super.setAffectResist(23, 1.0);
        super.setAffectResist(46, 1.0);
        super.setAffectResist(133, 1.0);
        super.setAffectResist(8, 1.0);
        var gameHero: en.Hero = this._level.game.hero;
        if (gameHero == null) {
            var95 = 99999.0;
        } else {
            if (gameHero == null) {
                var97 = 99999.0;
            } else {
                var104 = this.cx + this.xr - (gameHero.cx + gameHero.xr);
                var117 = this.cy + this.yr - 0.020833333333333332 * this.hei - (gameHero.cy + gameHero.yr - 0.020833333333333332 * gameHero.hei);
                var97 = var104 * var104 + var117 * var117;
            }
            var95 = Math.sqrt(var97);
        }
        if (var95 <= 5.0) {
            Boot.ME.slowMo(1.0, 0.3, null, null);
            this._level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_collector_hit_slow.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
            this._level.game.hero.setAffectS(8, 1.0, 0.0, null);
            var gameHero2: Entity = this._level.game.hero;
            var gameHero3: en.Hero = this._level.game.hero;
            if (gameHero2 == null) {
                var148 = this.dir;
            } else {
                var148 = ((gameHero2.cx + gameHero2.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
            }
            var var165: Float = Math.random() * 0.20000000000000007;
            gameHero3.bump(var148 * (0.6 + var165), -(0.2 + Math.random() * 0.3), null);
        }
        this.drinkPhase++;
    }

    public function endDrinkPhase(onReload: Bool = false): Void {
        var cd2: tool.Cooldown = this.cd;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(29360128);
        if (get2 != null) {
            cd2.cdList.remove(get2);
            get2.frames = 0.0;
            cd2.fastCheck.remove(get2.k);
        }
        if (!onReload) {
            var powerHeal2: pow.Heal = this.powerHeal;
            if (!powerHeal2.destroyed) {
                powerHeal2.destroyed = true;
                if (!powerHeal2.owner.destroyed && powerHeal2.owner._level != null) {
                    powerHeal2.onEnd();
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
        collDrink.dx = 0.75 * ((this.cx + this.xr) * 24.0 < (gameHero.cx + gameHero.xr) * 24.0 ? -1 : 1);
        collDrink.dy = -0.7;
        this._level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_collector_drop_potion.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
        this.endDrinkPhase();
        super.setAffectS(8, 4.0, 0.0, null);
    }

    public function canSwitchPhase(): Bool {
        var var23: Bool;
        var length2: Int = (pr.Level.inlineL41(this._level.entitiesByClass, 17578) : Array<Dynamic>).length;
        if (length2 > 0) {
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
        var23 = this.phaseTimer <= 0.0;
        return var23;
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
        var props2: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; } = this._infos.props;
        if (props2.dmgSoftCap != null) {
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
        var var14: Float;
        var var15: Float;
        var var17: Float;
        var var80: Float;
        var var23: LevelMap;
        var var111: LevelMap;
        var cx2: Int;
        var var115: Int;
        var yr2: Float;
        var var26: LevelMap;
        var var32: Bool;
        var var140: LevelMap;
        var var142: Int;
        var var143: Int;
        var smallDashSkill2: OldSkill;
        var var175: Float;
        var var207: LevelMap;
        var var210: LevelMap;
        var cx3: Int;
        var var215: Int;
        var yr3: Float;
        var var235: LevelMap;
        var var42: Bool;
        var var249: LevelMap;
        var var251: Int;
        var var252: Int;
        var ar: Array<en.mob.boss.BCMode>;
        var phase2: Int;
        var cd2: tool.Cooldown;
        var var294: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var lastMode2: en.mob.boss.BCMode;
        if (this.nemesisTarget == null || this.nemesisTarget.life <= 0 || this.aiLocked() || super.hasSkillCharging() || this._level.game.hasCinematic() || super.isUnconscious() || this.cd.fastCheck.exists(29360128) || this.mode == en.mob.boss.BCMode.WaitForDeath) {
            return;
        }
        if (this.mode == en.mob.boss.BCMode.Idle && !this.cd.fastCheck.exists(31457280)) {
            var nemesisTarget2: Entity = this.nemesisTarget;
            if (nemesisTarget2 == null) {
                var14 = 99999.0;
            } else {
                if (nemesisTarget2 == null) {
                    var15 = 99999.0;
                } else {
                    var17 = this.cx + this.xr - (nemesisTarget2.cx + nemesisTarget2.xr);
                    var80 = this.cy + this.yr - 0.020833333333333332 * this.hei - (nemesisTarget2.cy + nemesisTarget2.yr - 0.020833333333333332 * nemesisTarget2.hei);
                    var15 = var17 * var17 + var80 * var80;
                }
                var14 = Math.sqrt(var15);
            }
            if (var14 > 3.0) {
                this.move.goto(this.nemesisTarget.cx, this.cy);
            } else {
                this.move.stop();
                super.lookAtDelayed(this.nemesisTarget);
            }
        } else {
            this.move.stop();
        }
        if (!this.cd.fastCheck.exists(23068672) && !this.cd.fastCheck.exists(27262976) && !this.cd.fastCheck.exists(25165824)) {
            if (this.mode == en.mob.boss.BCMode.Idle) {
                if (this._level != null) {
                    if (this._level == null) {
                        var23 = null;
                    } else {
                        var23 = this._level.map;
                    }
                    if (var23 != null) {
                        if (this._level == null) {
                            var111 = null;
                        } else {
                            var111 = this._level.map;
                        }
                        cx2 = this.cx;
                        var115 = this.cy + 1;
                        if (cx2 < 0 || cx2 >= var111.wid || var115 < 0 || var115 >= var111.hei || var111.collisions[cx2 + var115 * var111.wid] & 1 != 0) {
                            yr2 = this.yr;
                            if (this._level == null) {
                                var26 = null;
                            } else {
                                var26 = this._level.map;
                            }
                            var15 = var26.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                            if (yr2 >= var15 && this.dy == 0.0) {
                                var32 = true;
                            } else {
                                if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                    if (this._level == null) {
                                        var140 = null;
                                    } else {
                                        var140 = this._level.map;
                                    }
                                    var142 = this.cx;
                                    var143 = this.cy;
                                    var32 = var142 >= 0 && var142 < var140.wid && var143 >= 0 && var143 < var140.hei && var140.collisions[var142 + var143 * var140.wid] & 512 != 0;
                                } else {
                                    var32 = false;
                                }
                            }
                        } else {
                            if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                if (this._level == null) {
                                    var140 = null;
                                } else {
                                    var140 = this._level.map;
                                }
                                var142 = this.cx;
                                var143 = this.cy;
                                var32 = var142 >= 0 && var142 < var140.wid && var143 >= 0 && var143 < var140.hei && var140.collisions[var142 + var143 * var140.wid] & 512 != 0;
                            } else {
                                var32 = false;
                            }
                        }
                    } else {
                        var32 = false;
                    }
                } else {
                    var32 = false;
                }
            } else {
                var32 = false;
            }
            if (var32 && this.canSwitchDrinkPhase()) {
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
                            smallDashSkill2 = this.smallDashSkill;
                            var175 = super.getOldSkillInfos("smallDash").charge - cast(super.getOldSkillInfos("smallDash").props.delay, Float);
                            var17 = smallDashSkill2.chargeF;
                            if (var17 > 0.0) {
                                var17 = smallDashSkill2.chargeF - smallDashSkill2.secToFrames(var175);
                                smallDashSkill2.chargeF = (var17 > 1.0 ? var17 : 1.0);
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
                                    if (this.mode == en.mob.boss.BCMode.Idle) {
                                        if (this._level != null) {
                                            if (this._level == null) {
                                                var207 = null;
                                            } else {
                                                var207 = this._level.map;
                                            }
                                            if (var207 != null) {
                                                if (this._level == null) {
                                                    var210 = null;
                                                } else {
                                                    var210 = this._level.map;
                                                }
                                                cx3 = this.cx;
                                                var215 = this.cy + 1;
                                                if (cx3 < 0 || cx3 >= var210.wid || var215 < 0 || var215 >= var210.hei || var210.collisions[cx3 + var215 * var210.wid] & 1 != 0) {
                                                    yr3 = this.yr;
                                                    if (this._level == null) {
                                                        var235 = null;
                                                    } else {
                                                        var235 = this._level.map;
                                                    }
                                                    var17 = var235.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                                                    if (yr3 >= var17 && this.dy == 0.0) {
                                                        var42 = true;
                                                    } else {
                                                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                                            if (this._level == null) {
                                                                var249 = null;
                                                            } else {
                                                                var249 = this._level.map;
                                                            }
                                                            var251 = this.cx;
                                                            var252 = this.cy;
                                                            var42 = var251 >= 0 && var251 < var249.wid && var252 >= 0 && var252 < var249.hei && var249.collisions[var251 + var252 * var249.wid] & 512 != 0;
                                                        } else {
                                                            var42 = false;
                                                        }
                                                    }
                                                } else {
                                                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                                        if (this._level == null) {
                                                            var249 = null;
                                                        } else {
                                                            var249 = this._level.map;
                                                        }
                                                        var251 = this.cx;
                                                        var252 = this.cy;
                                                        var42 = var251 >= 0 && var251 < var249.wid && var252 >= 0 && var252 < var249.hei && var249.collisions[var251 + var252 * var249.wid] & 512 != 0;
                                                    } else {
                                                        var42 = false;
                                                    }
                                                }
                                            } else {
                                                var42 = false;
                                            }
                                        } else {
                                            var42 = false;
                                        }
                                    } else {
                                        var42 = false;
                                    }
                                    if (var42) {
                                        ar = ([] : Array<en.mob.boss.BCMode>);
                                        if (this.canSwitchPhase()) {
                                            this.switchRoomSkill.prepare(null);
                                        } else {
                                            phase2 = this.phase;
                                            switch (phase2) {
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
                                                            cd2 = this.cd;
                                                            var294 = Math.ffloor(this.cd.baseFps * 1000.0) / 1000.0;
                                                            get2 = cd2.fastCheck.get(-1562378240);
                                                            if (get2 == null || var294 >= get2.frames || !false) {
                                                                if (var294 <= 0.0 && get2 != null) {
                                                                    if (get2 != null) {
                                                                        cd2.cdList.remove(get2);
                                                                        get2.frames = 0.0;
                                                                        cd2.fastCheck.remove(get2.k);
                                                                    }
                                                                } else {
                                                                    if (get2 != null) {
                                                                        get2.frames = var294;
                                                                    } else {
                                                                        cdInst = new tool.Cooldown.CdInst(-1562378240, var294);
                                                                        cd2.fastCheck.set(-1562378240, cdInst);
                                                                        cd2.cdList.push(cdInst);
                                                                    }
                                                                }
                                                            }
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
                                                lastMode2 = this.lastMode;
                                                if (lastMode2 != null) {
                                                    switch (lastMode2) {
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
        var var6: Array<Dynamic>;
        var var15: Room;
        var var17: LevelMap;
        var lSpot: Marker;
        var cadCx: Int;
        var var48: Room;
        var var50: LevelMap;
        var cadCy: Int;
        var var58: Room;
        var var60: LevelMap;
        var var73: Room;
        var var75: LevelMap;
        var cad1: en.deco.CollectorAddDoor;
        var var22: en.deco.CollectorAddDoor;
        var cad2: en.deco.CollectorAddDoor;
        var cx3: Int;
        var var94: Room;
        var var96: LevelMap;
        var cy3: Int;
        var var105: Room;
        var var107: LevelMap;
        var var121: Room;
        var var123: LevelMap;
        var cad3: en.deco.CollectorAddDoor;
        var var221: en.deco.CollectorAddDoor;
        var cad4: en.deco.CollectorAddDoor;
        var cx4: Int;
        var var142: Room;
        var var144: LevelMap;
        var cy4: Int;
        var var153: Room;
        var var155: LevelMap;
        this.cameraTrackingDisabled = true;
        var rseed2: Rand = this.rseed;
        if (this.stepPhase2 == 1) {
            var6 = this.arMobLevel1;
        } else {
            if (this.stepPhase2 == 2) {
                var6 = this.arMobLevel2;
            } else {
                var6 = this.arMobLevel3;
            }
        }
        var arrayPick2: Dynamic = rseed2.arrayPick((cast var6 : Array<Dynamic>));
        var mobs: Array<Dynamic> = arrayPick2;
        Lib.shuffleArray((cast mobs : Array<Dynamic>), this.rseed.random);
        if (mobs[0] != null) {
            if (this._level == null) {
                var15 = null;
            } else {
                if (this._level == null) {
                    var17 = null;
                } else {
                    var17 = this._level.map;
                }
                var15 = var17.getRoomAt(this.cx, this.cy);
            }
            lSpot = var15.getMarker("CustomSpot", "spawnMobLeft");
            for (cad in (cast pr.Level.inlineL41(this._level.entitiesByClass, 33199) : Array<en.deco.CollectorAddDoor>)) {
                cadCx = cad.cx;
                if (this._level == null) {
                    var48 = null;
                } else {
                    if (this._level == null) {
                        var50 = null;
                    } else {
                        var50 = this._level.map;
                    }
                    var48 = var50.getRoomAt(this.cx, this.cy);
                }
                if (cadCx == var48.x + lSpot.cx) {
                    cadCy = cad.cy;
                    if (this._level == null) {
                        var58 = null;
                    } else {
                        if (this._level == null) {
                            var60 = null;
                        } else {
                            var60 = this._level.map;
                        }
                        var58 = var60.getRoomAt(this.cx, this.cy);
                    }
                    if (cadCy == var58.y + lSpot.cy) {
                        cad.open(() -> {
        var var13: LevelMap;
        var var15: User;
        var var25: (Void -> Float);
        var var27: ((Float) -> Void);
        var rseed2: String = mobs[0];
        var var8: pr.Level = this._level;
        var cx2: Int = cad.cx;
        var cy2: Int = cad.cy;
        if (this._level == null) {
            var13 = null;
        } else {
            var13 = this._level.map;
        }
        var id2: String = var13.id;
        if (this._level == null) {
            var15 = null;
        } else {
            var15 = this._level.game.user;
        }
        var m: en.Mob = en.Mob.create(rseed2, var8, cx2, cy2, Cdb.getMobTier(id2, var15.br_numActivated()));
        m.spr.alpha = m.set_sprAlpha(0.0);
        m.lockAiS(1.0);
        var tw2: Tweenie = this.tw;
        var var24: (Void -> Dynamic) = () -> m.sprAlpha;
        if (var24 == null) {
            var25 = null;
        } else {
            var25 = (__anon_6276).bind(var24);
        }
        var var26: ((Dynamic) -> Void) = (_setV) -> m.set_sprAlpha(cast(_setV, Float));
        if (var26 == null) {
            var27 = null;
        } else {
            var27 = (__anon_6278).bind(var26, _);
        }
        var _tween: Tween = Tweenie.inlineL357(tw2, var25, var27, cast 0, 1.0, 250.0);
        this.unlockAi();
        return;
    });
                        break;
                    }
                }
            }
        }
        if (mobs[1] != null) {
            if (this._level == null) {
                var73 = null;
            } else {
                if (this._level == null) {
                    var75 = null;
                } else {
                    var75 = this._level.map;
                }
                var73 = var75.getRoomAt(this.cx, this.cy);
            }
            lSpot = var73.getMarker("CustomSpot", "spawnMobMiddle");
            var var82: Int = 0;
            var var87: Array<Dynamic> = pr.Level.inlineL41(this._level.entitiesByClass, 33199);
            while (var82 < var87.length) {
                if ((var82 : UInt) >= (var87.length : UInt)) {
                    cad1 = null;
                    var22 = null;
                } else {
                    cad2 = var87[var82];
                    var22 = cad2;
                }
                var82++;
                cx3 = var22.cx;
                if (this._level == null) {
                    var94 = null;
                } else {
                    if (this._level == null) {
                        var96 = null;
                    } else {
                        var96 = this._level.map;
                    }
                    var94 = var96.getRoomAt(this.cx, this.cy);
                }
                if (cx3 == var94.x + lSpot.cx) {
                    cy3 = var22.cy;
                    if (this._level == null) {
                        var105 = null;
                    } else {
                        if (this._level == null) {
                            var107 = null;
                        } else {
                            var107 = this._level.map;
                        }
                        var105 = var107.getRoomAt(this.cx, this.cy);
                    }
                    if (cy3 == var105.y + lSpot.cy) {
                        var22.open((__anon_29153).bind(__ClosureCtx_14574.Ctx(mobs, this, var22)));
                        break;
                    }
                }
            }
        }
        if (mobs[2] != null) {
            if (this._level == null) {
                var121 = null;
            } else {
                if (this._level == null) {
                    var123 = null;
                } else {
                    var123 = this._level.map;
                }
                var121 = var123.getRoomAt(this.cx, this.cy);
            }
            lSpot = var121.getMarker("CustomSpot", "spawnMobRight");
            var var130: Int = 0;
            var var135: Array<Dynamic> = pr.Level.inlineL41(this._level.entitiesByClass, 33199);
            while (var130 < var135.length) {
                if ((var130 : UInt) >= (var135.length : UInt)) {
                    cad3 = null;
                    var221 = null;
                } else {
                    cad4 = var135[var130];
                    var221 = cad4;
                }
                var130++;
                cx4 = var221.cx;
                if (this._level == null) {
                    var142 = null;
                } else {
                    if (this._level == null) {
                        var144 = null;
                    } else {
                        var144 = this._level.map;
                    }
                    var142 = var144.getRoomAt(this.cx, this.cy);
                }
                if (cx4 == var142.x + lSpot.cx) {
                    cy4 = var221.cy;
                    if (this._level == null) {
                        var153 = null;
                    } else {
                        if (this._level == null) {
                            var155 = null;
                        } else {
                            var155 = this._level.map;
                        }
                        var153 = var155.getRoomAt(this.cx, this.cy);
                    }
                    if (cy4 == var153.y + lSpot.cy) {
                        var221.open((__anon_29156).bind(__ClosureCtx_14574.Ctx(mobs, this, var221)));
                        break;
                    }
                }
            }
        }
    }

    public function spawnBomb(): Void {
        var var9: Room;
        var var11: LevelMap;
        var var22: LevelMap;
        var x: Null<Int> = this.rseed.arrayPick((cast this.cxsBomb : Array<Dynamic>));
        if (this._level == null) {
            var9 = null;
        } else {
            if (this._level == null) {
                var11 = null;
            } else {
                var11 = this._level.map;
            }
            var9 = var11.getRoomAt(this.cx, this.cy);
        }
        var var20: Int = var9.x + cast(x, Int);
        if (this._level == null) {
            var22 = null;
        } else {
            var22 = this._level.map;
        }
        (new en.mob.boss.collector.CollectorBomb(this, var20, var22.getCeilY(cast(x, Int), this.cyBomb, null, null))).init();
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
        var var2: Room;
        var var4: LevelMap;
        var var62: Room;
        var var64: LevelMap;
        var var77: Room;
        var var79: LevelMap;
        var var93: Room;
        var var95: LevelMap;
        var var103: Room;
        var var105: LevelMap;
        var var27: (Void -> Float);
        var var29: ((Float) -> Void);
        var cdInst: tool.Cooldown.CdInst;
        var cd3: tool.Cooldown;
        var var153: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst3: tool.Cooldown.CdInst;
        var cd4: tool.Cooldown;
        var var188: Float;
        var get4: tool.Cooldown.CdInst;
        var cdInst4: tool.Cooldown.CdInst;
        var cd5: tool.Cooldown;
        var var223: Float;
        var get5: tool.Cooldown.CdInst;
        var cdInst5: tool.Cooldown.CdInst;
        var cd6: tool.Cooldown;
        var var258: Float;
        var get6: tool.Cooldown.CdInst;
        var cdInst6: tool.Cooldown.CdInst;
        var cd7: tool.Cooldown;
        var cd8: tool.Cooldown;
        var get7: tool.Cooldown.CdInst;
        var var284: Float;
        var var294: Float;
        var get8: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var currentSay2: Int;
        if (this._level == null) {
            var2 = null;
        } else {
            if (this._level == null) {
                var4 = null;
            } else {
                var4 = this._level.map;
            }
            var2 = var4.getRoomAt(this.cx, this.cy);
        }
        var ss: Marker = var2.getMarker("CustomSpot", "spawnMobMiddle");
        var fx2: Fx = this._level.fx;
        var var50: Float = this.cx + this.xr;
        var var60: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        if (this._level == null) {
            var62 = null;
        } else {
            if (this._level == null) {
                var64 = null;
            } else {
                var64 = this._level.map;
            }
            var62 = var64.getRoomAt(this.cx, this.cy);
        }
        var var75: Float = (var62.x + ss.cx + 0.5) * 24.0;
        if (this._level == null) {
            var77 = null;
        } else {
            if (this._level == null) {
                var79 = null;
            } else {
                var79 = this._level.map;
            }
            var77 = var79.getRoomAt(this.cx, this.cy);
        }
        fx2.entityTeleport(var50 * 24.0, var60, var75, (var77.y + ss.cy + 0.5) * 24.0, 16737792);
        if (this._level == null) {
            var93 = null;
        } else {
            if (this._level == null) {
                var95 = null;
            } else {
                var95 = this._level.map;
            }
            var93 = var95.getRoomAt(this.cx, this.cy);
        }
        var var101: Int = var93.x + ss.cx;
        if (this._level == null) {
            var103 = null;
        } else {
            if (this._level == null) {
                var105 = null;
            } else {
                var105 = this._level.map;
            }
            var103 = var105.getRoomAt(this.cx, this.cy);
        }
        super.setPosCase(var101, var103.y + ss.cy, null, null);
        super.lockAiS(1.0);
        this.isSafe = false;
        var viewport2: Viewport = this._level.viewport;
        var tw2: Tweenie = viewport2.tw;
        var var26: (Void -> Dynamic) = () -> viewport2.zoom;
        if (var26 == null) {
            var27 = null;
        } else {
            var27 = () -> cast(var26(), Float);
        }
        var var28: ((Dynamic) -> Void) = (var1) -> viewport2.set_zoom(cast(var1, Float));
        var29 = var28;
        tw2.create_(var27, var29, null, 1.0, null, 500.0).update(viewport2.updateSizes);
        this.cameraTrackingDisabled = false;
        this.numAtkBeforePause = 0;
        if (this.phase == 4) {
            var cd2: tool.Cooldown = this.cd;
            var var127: Float = Math.ffloor(this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(528482304);
            if (get2 == null || var127 >= get2.frames || !false) {
                if (var127 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var127;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(528482304, var127);
                        cd2.fastCheck.set(528482304, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
        } else {
            if (this.numAtkBeforePause > 0) {
                cd3 = this.cd;
                var153 = Math.ffloor(1.5 * this.cd.baseFps * 1000.0) / 1000.0;
                get3 = cd3.fastCheck.get(528482304);
                if (get3 == null || var153 >= get3.frames || !false) {
                    if (var153 <= 0.0 && get3 != null) {
                        if (get3 != null) {
                            cd3.cdList.remove(get3);
                            get3.frames = 0.0;
                            cd3.fastCheck.remove(get3.k);
                        }
                    } else {
                        if (get3 != null) {
                            get3.frames = var153;
                        } else {
                            cdInst3 = new tool.Cooldown.CdInst(528482304, var153);
                            cd3.fastCheck.set(528482304, cdInst3);
                            cd3.cdList.push(cdInst3);
                        }
                    }
                }
            } else {
                if (this.phase == 1) {
                    cd4 = this.cd;
                    var188 = Math.ffloor((this.stepPhase1 == 1 ? 4.0 : (this.stepPhase1 == 2 ? 3.0 : 2.0)) * this.cd.baseFps * 1000.0) / 1000.0;
                    get4 = cd4.fastCheck.get(528482304);
                    if (get4 == null || var188 >= get4.frames || !false) {
                        if (var188 <= 0.0 && get4 != null) {
                            if (get4 != null) {
                                cd4.cdList.remove(get4);
                                get4.frames = 0.0;
                                cd4.fastCheck.remove(get4.k);
                            }
                        } else {
                            if (get4 != null) {
                                get4.frames = var188;
                            } else {
                                cdInst4 = new tool.Cooldown.CdInst(528482304, var188);
                                cd4.fastCheck.set(528482304, cdInst4);
                                cd4.cdList.push(cdInst4);
                            }
                        }
                    }
                } else {
                    if (this.phase == 2) {
                        cd5 = this.cd;
                        var223 = Math.ffloor((this.stepPhase2 == 1 ? 4.0 : (this.stepPhase2 == 2 ? 3.0 : 2.0)) * this.cd.baseFps * 1000.0) / 1000.0;
                        get5 = cd5.fastCheck.get(528482304);
                        if (get5 == null || var223 >= get5.frames || !false) {
                            if (var223 <= 0.0 && get5 != null) {
                                if (get5 != null) {
                                    cd5.cdList.remove(get5);
                                    get5.frames = 0.0;
                                    cd5.fastCheck.remove(get5.k);
                                }
                            } else {
                                if (get5 != null) {
                                    get5.frames = var223;
                                } else {
                                    cdInst5 = new tool.Cooldown.CdInst(528482304, var223);
                                    cd5.fastCheck.set(528482304, cdInst5);
                                    cd5.cdList.push(cdInst5);
                                }
                            }
                        }
                    } else {
                        if (this.phase == 3) {
                            cd6 = this.cd;
                            var258 = Math.ffloor((this.stepPhase3 == 1 ? 4.0 : (this.stepPhase3 == 2 ? 3.0 : 2.0)) * this.cd.baseFps * 1000.0) / 1000.0;
                            get6 = cd6.fastCheck.get(528482304);
                            if (get6 == null || var258 >= get6.frames || !false) {
                                if (var258 <= 0.0 && get6 != null) {
                                    if (get6 != null) {
                                        cd6.cdList.remove(get6);
                                        get6.frames = 0.0;
                                        cd6.fastCheck.remove(get6.k);
                                    }
                                } else {
                                    if (get6 != null) {
                                        get6.frames = var258;
                                    } else {
                                        cdInst6 = new tool.Cooldown.CdInst(528482304, var258);
                                        cd6.fastCheck.set(528482304, cdInst6);
                                        cd6.cdList.push(cdInst6);
                                    }
                                }
                            }
                        }
                    }
                }
                cd7 = this.cd;
                cd8 = this.cd;
                get7 = this.cd.fastCheck.get(528482304);
                if (get7 == null) {
                    var284 = 0.0;
                } else {
                    var284 = get7.frames;
                }
                var294 = Math.ffloor(var284 / this.cd.baseFps * cd8.baseFps * 1000.0) / 1000.0;
                get8 = cd7.fastCheck.get(31457280);
                if (get8 == null || var294 >= get8.frames || !false) {
                    if (var294 <= 0.0 && get8 != null) {
                        if (get8 != null) {
                            cd7.cdList.remove(get8);
                            get8.frames = 0.0;
                            cd7.fastCheck.remove(get8.k);
                        }
                    } else {
                        if (get8 != null) {
                            get8.frames = var294;
                        } else {
                            cdInst2 = new tool.Cooldown.CdInst(31457280, var294);
                            cd7.fastCheck.set(31457280, cdInst2);
                            cd7.cdList.push(cdInst2);
                        }
                    }
                }
                this.say(this.randomSay[this.currentSay], null, null, null);
                this.currentSay++;
                currentSay2 = this.currentSay;
                if (currentSay2 >= this.randomSay.length) {
                    this.currentSay = 0;
                }
                this.numAtkBeforePause = (this.phase == 3 ? 2 : 3);
            }
        }
        super.removeAllAffects(5);
        var phaseTimer2: Float = this.phaseTimer;
        this.phaseTimer = (phaseTimer2 < 60.0 ? 60.0 : (phaseTimer2 > 150.0 ? 150.0 : phaseTimer2));
    }

    public override function checkForExecute(a: tool.atk.AttackData): Void {
        if (this.phase == 4 && a.source != null && Std.is(a.source, en.Hero)) {
            if ((cast a.source : en.Hero).affects[44].length > 0) {
                super.checkForExecute(a);
            }
        }
    }

    public override function tryToPreventDeath(a: tool.atk.AttackData, prevLife: Float): Bool {
        var aSource: Entity;
        var var27: Bool;
        super.tryToPreventDeath(a, prevLife);
        if (this.phase == 4 && a.source != null && Std.is(a.source, en.Hero)) {
            if ((cast a.source : en.Hero).affects[44].length > 0) {
                aSource = a.source;
                var27 = aSource.life > 0 && !aSource.destroyed;
            } else {
                var27 = false;
            }
        } else {
            var27 = false;
        }
        if (var27) {
            this.onLastHit();
        } else {
            if (this.mode != en.mob.boss.BCMode.WaitForDeath) {
                this.life = Std.int(prevLife);
            }
        }
        return true;
    }

    public function onLastHit(): EndCollectorPreSmash {
        var cdInst: tool.Cooldown.CdInst;
        var var88: Float;
        var var90: Float;
        var var97: Float;
        var var110: Float;
        var var122: Int;
        this.life = 1;
        Audio.ME.stopMusic(cast 1);
        this._level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_collector_die.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
        this._level.game.hud.hideBossBar();
        var cd2: tool.Cooldown = this.cd;
        var var53: Float = Math.ffloor(99999.0 * this.cd.baseFps * 1000.0) / 1000.0;
        var get3: tool.Cooldown.CdInst = cd2.fastCheck.get(31457280);
        if (get3 == null || var53 >= get3.frames || !false) {
            if (var53 <= 0.0 && get3 != null) {
                if (get3 != null) {
                    cd2.cdList.remove(get3);
                    get3.frames = 0.0;
                    cd2.fastCheck.remove(get3.k);
                }
            } else {
                if (get3 != null) {
                    get3.frames = var53;
                } else {
                    cdInst = new tool.Cooldown.CdInst(31457280, var53);
                    cd2.fastCheck.set(31457280, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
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
        super.setAffectS(5, 99999.0, 0.0, null);
        Boot.ME.slowMo(2.0, 0.3, true, false);
        this.mode = en.mob.boss.BCMode.WaitForDeath;
        var gameHero6: en.Hero = this._level.game.hero;
        if (gameHero6 == null) {
            var88 = 99999.0;
        } else {
            if (gameHero6 == null) {
                var90 = 99999.0;
            } else {
                var97 = this.cx + this.xr - (gameHero6.cx + gameHero6.xr);
                var110 = this.cy + this.yr - 0.020833333333333332 * this.hei - (gameHero6.cy + gameHero6.yr - 0.020833333333333332 * gameHero6.hei);
                var90 = var97 * var97 + var110 * var110;
            }
            var88 = Math.sqrt(var90);
        }
        if (var88 <= 5.0) {
            var gameHero7: Entity = this._level.game.hero;
            var gameHero8: en.Hero = this._level.game.hero;
            if (gameHero7 == null) {
                var122 = this.dir;
            } else {
                var122 = ((gameHero7.cx + gameHero7.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
            }
            var var139: Float = Math.random() * 0.19999999999999996;
            gameHero8.bump(var122 * (1.0 + var139), -(0.2 + Math.random() * 0.3), null);
        }
        super.notifyHeroOfDeath();
        if (this._level.game.isTraining()) {
            this.onDie();
            return null;
        }
        return new EndCollectorPreSmash(this, function() {
        var var6: Float;
        var var53: Float;
        var var55: Int;
        var pf: Platform;
        var var62: Float;
        var var13: Bool;
        var var65: Int;
        var var17: Bool;
        var arg0Dir2: Int;
        var var91: Float;
        var var95: Float;
        var var98: Int;
        var pf2: Platform;
        var var107: Float;
        var var21: Bool;
        var gameHero2: en.Hero;
        var var114: Int;
        var var22: Bool;
        var var29: User;
        var var172: Bool;
        var var177: User;
        var var183: Bool;
        var var188: User;
        var var39: (Void -> Void);
        this.cameraTrackingDisabled = true;
        if (this.dir == 1) {
            var arg0Dir: Int = this.dir;
            if (this.get_pf() == null) {
                var6 = 0.0;
            } else {
                var53 = this.cx + this.xr;
                if (arg0Dir == -1) {
                    var55 = this.get_pf().left;
                } else {
                    pf = this.get_pf();
                    var55 = pf.left + pf.wid - 1 + 1;
                }
                var62 = var53 - var55;
                var6 = (var62 < 0.0 ? -var62 : var62);
            }
            var13 = var6 < 8.0;
        } else {
            var13 = false;
        }
        if (var13) {
            var gameHero: en.Hero = this._level.game.hero;
            if (this == null) {
                var65 = gameHero.dir;
            } else {
                var65 = ((this.cx + this.xr) * 24.0 < (gameHero.cx + gameHero.xr) * 24.0 ? -1 : 1);
            }
            var17 = var65 == -1;
        } else {
            var17 = false;
        }
        if (var17) {
            this._level.game.hero.setPosCase(this.cx - 4, this.cy, null, null);
        } else {
            if (this.dir == -1) {
                arg0Dir2 = this.dir;
                if (this.get_pf() == null) {
                    var91 = 0.0;
                } else {
                    var95 = this.cx + this.xr;
                    if (arg0Dir2 == -1) {
                        var98 = this.get_pf().left;
                    } else {
                        pf2 = this.get_pf();
                        var98 = pf2.left + pf2.wid - 1 + 1;
                    }
                    var107 = var95 - var98;
                    var91 = (var107 < 0.0 ? -var107 : var107);
                }
                var21 = var91 < 8.0;
            } else {
                var21 = false;
            }
            if (var21) {
                gameHero2 = this._level.game.hero;
                if (this == null) {
                    var114 = gameHero2.dir;
                } else {
                    var114 = ((this.cx + this.xr) * 24.0 < (gameHero2.cx + gameHero2.xr) * 24.0 ? -1 : 1);
                }
                var22 = var114 == 1;
            } else {
                var22 = false;
            }
            if (var22) {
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
            if (gameHero3._level == null) {
                var29 = null;
            } else {
                var29 = gameHero3._level.game.user;
            }
            var172 = var29.itemMeta.hasUnlockedItem("KingDefault") || this._level.game.hero.hasSkin("king", null);
        } else {
            var172 = false;
        }
        if (var172) {
            var gameHero4: en.Hero = this._level.game.hero;
            if (gameHero4._level == null) {
                var177 = null;
            } else {
                var177 = gameHero4._level.game.user;
            }
            var183 = !var177.itemMeta.hasUnlockedItem("KingWhite");
        } else {
            var183 = false;
        }
        if (var183) {
            var gameHero5: en.Hero = this._level.game.hero;
            if (gameHero5._level == null) {
                var188 = null;
            } else {
                var188 = gameHero5._level.game.user;
            }
            var188.itemMeta.unlockItem("KingWhite");
            var get2: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; } = Data.item.byId.get("KingWhite");
            var var38: (Void -> GameCinematic) = function(): GameCinematic {
        if (this._level.game.hero.hasSkin("king", null)) {
            return new EndCollectorPostSmashKS();
        }
        return new EndCollectorPostSmash();
        };
            var39 = var38;
            new RewardPopup(get2, var39);
            Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/ui/jingle_unlock_collector1.wav", hxd.res.Sound) : hxd.res.Sound), null);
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
        var var31: User;
        super.onDie();
        Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/gpfeedback/jingle_boss_win.wav", hxd.res.Sound) : hxd.res.Sound), null);
        if (!this._level.game.isTraining()) {
            Boot.ME.slowMo(1.5, 0.35, true, false);
            this._level.fx.heavyMobDeath(this, 6843289);
            en.BodyPart.fromEntity(this, [6843289], 2.0, null, null, null, null, null, null);
            en.BodyPart.fromEntity(this, [6843289], 2.0, null, null, null, null, null, null);
            super.giveAchievements();
            if (this._level == null) {
                var31 = null;
            } else {
                var31 = this._level.game.user;
            }
            var31.story.counters.set("collectorKilled", 1);
            this._level.game.hero.noDamageDuringBossBattle = null;
            (new en.CollectorCorpse(this._level, this.cx, this.cy, this.dir)).init();
        }
    }

    public override function dropLoot(): Void {
    }

    public override function dispose(): Void {
        var eE: HSprite;
        super.dispose();
        for (csb in (cast pr.Level.inlineL41(this._level.entitiesByClass, 40219) : Array<en.mob.boss.collector.CollectorSpikeBall>)) {
            csb.destroy();
        }
        for (cfw in (cast pr.Level.inlineL41(this._level.entitiesByClass, 15413) : Array<en.FireWall>)) {
            cfw.destroy();
        }
        for (e in this.orgues) {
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
        var var9: LevelMap;
        var nemesisTarget2: Entity;
        var var114: Float;
        var var122: Float;
        var var130: Float;
        var nemesisTargetDx: Float;
        var var136: LevelMap;
        var var140: Int;
        var cy2: Int;
        var var19: Bool;
        var var156: LevelMap;
        var var160: Int;
        var cy3: Int;
        var var25: Bool;
        var var180: LevelMap;
        var var186: Int;
        var var190: Float;
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
        var cd2: tool.Cooldown;
        var var232: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var dir2: Int;
        var var252: Float;
        var var256: Float;
        var var259: Int;
        var pf: Platform;
        var var267: Float;
        var bdx2: Float;
        var bdy2: Float;
        var var278: Int;
        var gameHero: en.Hero;
        var var296: Bool;
        var gameHero2: en.Hero;
        var var302: Bool;
        var atk: tool.atk.AttackData;
        var e: tool.Team.TeamIterator;
        var var332: tool.Team;
        var e1: Entity;
        var spinArea2: tool.Area;
        var var345: Float;
        var relativeTo3: Entity;
        var cx2: Int;
        var cx3: Float;
        var xr2: Float;
        var var352: Float;
        var relativeTo2: Entity;
        var e1Cx: Int;
        var e1Cx2: Float;
        var e1Xr: Float;
        var var362: Float;
        var e1Radius: Float;
        var var364: Float;
        var widPx2: Float;
        var var375: Float;
        var relativeTo4: Entity;
        var cx4: Int;
        var cx5: Float;
        var xr3: Float;
        var var382: Float;
        var relativeTo5: Entity;
        var e1Cx3: Int;
        var e1Cx4: Float;
        var e1Xr2: Float;
        var var393: Float;
        var e1Radius2: Float;
        var var395: Float;
        var widPx3: Float;
        var var405: Bool;
        var var407: Float;
        var relativeTo6: Entity;
        var relativeTo7: Entity;
        var cy4: Int;
        var cy5: Float;
        var yr2: Float;
        var var423: Float;
        var relativeTo8: Entity;
        var relativeTo9: Entity;
        var cy6: Int;
        var cy7: Float;
        var yr3: Float;
        var var436: Float;
        var hei2: Float;
        var e1Cy: Int;
        var e1Cy2: Float;
        var e1Yr: Float;
        var var447: Float;
        var e1Hei: Float;
        var var451: Float;
        var e1Hei2: Float;
        var var455: Float;
        var widPx4: Float;
        var var66: Bool;
        var var467: Float;
        var relativeTo10: Entity;
        var relativeTo11: Entity;
        var cy8: Int;
        var cy9: Float;
        var yr4: Float;
        var var483: Float;
        var relativeTo12: Entity;
        var relativeTo13: Entity;
        var cy10: Int;
        var cy11: Float;
        var yr5: Float;
        var var496: Float;
        var hei3: Float;
        var e1Cy3: Int;
        var e1Cy4: Float;
        var e1Yr2: Float;
        var var507: Float;
        var e1Hei3: Float;
        var var511: Float;
        var e1Hei4: Float;
        var var515: Float;
        var widPx5: Float;
        var var341: Bool;
        var var529: Float;
        var relativeTo14: Entity;
        var cx6: Int;
        var cx7: Float;
        var xr4: Float;
        var var536: Float;
        var relativeTo15: Entity;
        var e1Cx5: Int;
        var e1Cx6: Float;
        var e1Xr3: Float;
        var var547: Float;
        var e1Radius3: Float;
        var var549: Float;
        var widPx6: Float;
        var var555: Float;
        var relativeTo16: Entity;
        var cx8: Int;
        var cx9: Float;
        var xr5: Float;
        var var562: Float;
        var relativeTo17: Entity;
        var e1Cx7: Int;
        var e1Cx8: Float;
        var e1Xr4: Float;
        var var573: Float;
        var e1Radius4: Float;
        var var575: Float;
        var widPx7: Float;
        var var580: Bool;
        var var582: Float;
        var relativeTo18: Entity;
        var relativeTo19: Entity;
        var cy12: Int;
        var cy13: Float;
        var yr6: Float;
        var var598: Float;
        var relativeTo20: Entity;
        var relativeTo21: Entity;
        var cy14: Int;
        var cy15: Float;
        var yr7: Float;
        var var611: Float;
        var hei4: Float;
        var e1Cy5: Int;
        var e1Cy6: Float;
        var e1Yr3: Float;
        var var622: Float;
        var e1Hei5: Float;
        var var626: Float;
        var e1Hei6: Float;
        var var630: Float;
        var heiPx2: Float;
        var var635: Bool;
        var var637: Float;
        var relativeTo22: Entity;
        var relativeTo23: Entity;
        var cy16: Int;
        var cy17: Float;
        var yr8: Float;
        var var653: Float;
        var relativeTo24: Entity;
        var relativeTo25: Entity;
        var cy18: Int;
        var cy19: Float;
        var yr9: Float;
        var var666: Float;
        var hei5: Float;
        var e1Cy7: Int;
        var e1Cy8: Float;
        var e1Yr4: Float;
        var var677: Float;
        var e1Hei7: Float;
        var var681: Float;
        var e1Hei8: Float;
        var var685: Float;
        var heiPx3: Float;
        var var695: Float;
        var relativeTo26: Entity;
        var cx10: Int;
        var cx11: Float;
        var xr6: Float;
        var var700: Float;
        var relativeTo27: Entity;
        var var711: Float;
        var relativeTo28: Entity;
        var relativeTo29: Entity;
        var cy20: Int;
        var cy21: Float;
        var yr10: Float;
        var var725: Float;
        var relativeTo30: Entity;
        var relativeTo31: Entity;
        var cy22: Int;
        var cy23: Float;
        var yr11: Float;
        var var739: Float;
        var hei6: Float;
        var e1Cx9: Int;
        var e1Cx10: Float;
        var e1Xr5: Float;
        var var753: Float;
        var e1Cy9: Int;
        var e1Cy10: Float;
        var e1Yr5: Float;
        var var759: Float;
        var e1Hei9: Float;
        var var763: Float;
        var widPx8: Float;
        var var776: Float;
        var e1Radius5: Float;
        var var778: Float;
        var widPx9: Float;
        var var780: Float;
        var e1Radius6: Float;
        var var791: Float;
        var relativeTo32: Entity;
        var cx12: Int;
        var cx13: Float;
        var xr7: Float;
        var var796: Float;
        var relativeTo33: Entity;
        var e1Cx11: Int;
        var e1Cx12: Float;
        var e1Xr6: Float;
        var var810: Float;
        var widPx10: Float;
        var var814: Float;
        var e1Radius7: Float;
        var var821: Float;
        var relativeTo34: Entity;
        var cx14: Int;
        var cx15: Float;
        var xr8: Float;
        var var826: Float;
        var relativeTo35: Entity;
        var e1Cx13: Int;
        var e1Cx14: Float;
        var e1Xr7: Float;
        var var838: Float;
        var widPx11: Float;
        var var844: Float;
        var e1Radius8: Float;
        var var849: Bool;
        var var852: Float;
        var relativeTo36: Entity;
        var relativeTo37: Entity;
        var cy24: Int;
        var cy25: Float;
        var yr12: Float;
        var var866: Float;
        var relativeTo38: Entity;
        var relativeTo39: Entity;
        var cy26: Int;
        var cy27: Float;
        var yr13: Float;
        var var880: Float;
        var hei7: Float;
        var e1Cy11: Int;
        var e1Cy12: Float;
        var e1Yr6: Float;
        var var894: Float;
        var e1Hei10: Float;
        var var898: Float;
        var heiPx4: Float;
        var var902: Float;
        var e1Radius9: Float;
        var var907: Bool;
        var var910: Float;
        var relativeTo40: Entity;
        var relativeTo41: Entity;
        var cy28: Int;
        var cy29: Float;
        var yr14: Float;
        var var924: Float;
        var relativeTo42: Entity;
        var relativeTo43: Entity;
        var cy30: Int;
        var cy31: Float;
        var yr15: Float;
        var var938: Float;
        var hei8: Float;
        var e1Cy13: Int;
        var e1Cy14: Float;
        var e1Yr7: Float;
        var var952: Float;
        var e1Hei11: Float;
        var var956: Float;
        var heiPx5: Float;
        var var960: Float;
        var e1Radius10: Float;
        var infProps: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; };
        var propsStunTime: Float;
        var diminishingFactor: Float;
        var dir3: Int;
        var cd3: tool.Cooldown;
        var var1002: Float;
        var var1006: Bool;
        var var1011: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var var1032: Bool;
        super.fixedUpdate();
        this.phaseTimer -= 1.0;
        if (this.phaseTimer <= 0.0) {
            this.phaseTimer = 0.0;
        }
        if ((0.0 < this.switchRoomSkill.chargeF || this.cd.fastCheck.exists(526385152)) && !this.cd.fastCheck.exists(-1568669696)) {
            if (this._level == null) {
                var9 = null;
            } else {
                var9 = this._level.map;
            }
            this.dy = ((var9.getGroundY(this.cx, this.cy) + 1 - 5) * 24 + this.hei * 0.5 - (this.cy + this.yr) * 24.0) / 50.0;
        }
        if (!super.isReady()) {
            return;
        }
        if (this.mode == en.mob.boss.BCMode.LaserBeam && this.nemesisTarget != null && !super.moveBlocked()) {
            if (!this.cd.fastCheck.exists(23068672) && !this.cd.fastCheck.exists(-1568669696)) {
                super.lookAt(this.nemesisTarget);
                nemesisTarget2 = this.nemesisTarget;
                if (nemesisTarget2.spr != null) {
                    var114 = nemesisTarget2.spr.x;
                } else {
                    var114 = (nemesisTarget2.cx + nemesisTarget2.xr) * 24.0;
                }
                if (this.spr != null) {
                    var122 = this.spr.x;
                } else {
                    var122 = (this.cx + this.xr) * 24.0;
                }
                var130 = (var114 - var122) / 300.0;
                nemesisTargetDx = this.nemesisTarget.dx;
                this.dx = var130 + nemesisTargetDx;
                if (this.dx > 0.0) {
                    if (this._level == null) {
                        var136 = null;
                    } else {
                        var136 = this._level.map;
                    }
                    var140 = this.cx + 1;
                    cy2 = this.cy;
                    var19 = var140 < 0 || var140 >= var136.wid || cy2 < 0 || cy2 >= var136.hei || var136.collisions[var140 + cy2 * var136.wid] & 1 != 0;
                } else {
                    var19 = false;
                }
                if (!var19) {
                    if (this.dx < 0.0) {
                        if (this._level == null) {
                            var156 = null;
                        } else {
                            var156 = this._level.map;
                        }
                        var160 = this.cx - 1;
                        cy3 = this.cy;
                        var25 = var160 < 0 || var160 >= var156.wid || cy3 < 0 || cy3 >= var156.hei || var156.collisions[var160 + cy3 * var156.wid] & 1 != 0;
                    } else {
                        var25 = false;
                    }
                } else {
                    var25 = true;
                }
                if (var25) {
                    this.dx = 0.0;
                }
                if (this._level == null) {
                    var180 = null;
                } else {
                    var180 = this._level.map;
                }
                var186 = var180.getGroundY(this.cx, this.cy) + 1;
                var190 = cast(super.getOldSkillInfos("laserBeam").props.height, Float) + 1.0;
                this.dy = ((var186 - var190) * 24.0 + this.hei * 0.5 - (this.cy + this.yr) * 24.0) / 50.0;
            } else {
                super.cancelVelocities();
            }
        }
        if (this.cd.fastCheck.exists(25165824) && !this.cd.fastCheck.exists(-1560281088)) {
            if (!super.isUnconscious()) {
                if (this.affects[23].length <= 0) {
                    inf = super.getOldSkillInfos("spin");
                    cd2 = this.cd;
                    var232 = Math.ffloor(cast(inf.props.tick, Float) * this.cd.baseFps * 1000.0) / 1000.0;
                    get2 = cd2.fastCheck.get(-1560281088);
                    if (get2 == null || var232 >= get2.frames || !false) {
                        if (var232 <= 0.0 && get2 != null) {
                            if (get2 != null) {
                                cd2.cdList.remove(get2);
                                get2.frames = 0.0;
                                cd2.fastCheck.remove(get2.k);
                            }
                        } else {
                            if (get2 != null) {
                                get2.frames = var232;
                            } else {
                                cdInst = new tool.Cooldown.CdInst(-1560281088, var232);
                                cd2.fastCheck.set(-1560281088, cdInst);
                                cd2.cdList.push(cdInst);
                            }
                        }
                    }
                    dir2 = this.dir;
                    if (super.get_pf() == null) {
                        var252 = 0.0;
                    } else {
                        var256 = this.cx + this.xr;
                        if (dir2 == -1) {
                            var259 = super.get_pf().left;
                        } else {
                            pf = super.get_pf();
                            var259 = pf.left + pf.wid - 1 + 1;
                        }
                        var267 = var256 - var259;
                        var252 = (var267 < 0.0 ? -var267 : var267);
                    }
                    if (var252 <= 1.0) {
                        bdx2 = this.bdx;
                        this.bdx = -bdx2;
                        bdy2 = this.bdy;
                        this.bdy = -bdy2;
                        var278 = (this.dir * -1 >= 0 ? 1 : -1);
                        if (this.onDirChange != null && this.dir != var278) {
                            this.onDirChange(var278);
                        }
                        this.dir = var278;
                        this._level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/enm/stomp_char1.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
                        this._level.viewport.shakeS(1.0, 0.0, 0.5);
                        if (this._level.game.hero != null) {
                            gameHero = this._level.game.hero;
                            var296 = gameHero.life > 0 && !gameHero.destroyed;
                        } else {
                            var296 = false;
                        }
                        if (var296) {
                            gameHero2 = this._level.game.hero;
                            var302 = gameHero2.collisionMode == CollisionMode.Ladder || gameHero2.collisionMode == CollisionMode.WallGrab;
                        } else {
                            var302 = false;
                        }
                        if (var302) {
                            this._level.game.hero.stopClimbing();
                            this._level.game.hero.setAffectS(8, 1.0, 0.0, null);
                        }
                        this.spinSpeed = 0.0;
                    }
                    this.spinSpeed += 0.25;
                    super.bump(this.dir * cast(inf.props.bump, Float) * super.getMoveSpeedMul() * this.spinSpeed, 0.0, null);
                    if (ui.Console.ME.flags.exists("area")) {
                        this._level.fx.debugArea(this.spinArea, null);
                    }
                    atk = tool.atk.AttackUtils.createFromCollector(this, inf.power, null);
                    if (this._team == null) {
                        e = null;
                    } else {
                        var332 = this._team;
                        e = var332.opponentsIterator.reset(var332);
                    }
                    while (e.hasNext()) {
                        e1 = e.next();
                        spinArea2 = this.spinArea;
                        if (e1.life > 0 && !e1.destroyed) {
                            if (e1.useRectHitbox) {
                                if (spinArea2.isCircle) {
                                    if (spinArea2.relativeTo == null) {
                                        var345 = spinArea2.x;
                                    } else {
                                        relativeTo3 = spinArea2.relativeTo;
                                        cx2 = relativeTo3.cx;
                                        cx3 = relativeTo3.cx;
                                        xr2 = relativeTo3.xr;
                                        var352 = (cx3 + relativeTo3.xr) * 24.0;
                                        relativeTo2 = spinArea2.relativeTo;
                                        var345 = var352 + spinArea2.x * spinArea2.relativeTo.dir;
                                    }
                                    e1Cx = e1.cx;
                                    e1Cx2 = e1.cx;
                                    e1Xr = e1.xr;
                                    var362 = (e1Cx2 + e1.xr) * 24.0;
                                    e1Radius = e1.radius;
                                    var364 = var362 - e1.radius;
                                    widPx2 = spinArea2.widPx;
                                    if (var345 >= var364 - spinArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                        if (spinArea2.relativeTo == null) {
                                            var375 = spinArea2.x;
                                        } else {
                                            relativeTo4 = spinArea2.relativeTo;
                                            cx4 = relativeTo4.cx;
                                            cx5 = relativeTo4.cx;
                                            xr3 = relativeTo4.xr;
                                            var382 = (cx5 + relativeTo4.xr) * 24.0;
                                            relativeTo5 = spinArea2.relativeTo;
                                            var375 = var382 + spinArea2.x * spinArea2.relativeTo.dir;
                                        }
                                        e1Cx3 = e1.cx;
                                        e1Cx4 = e1.cx;
                                        e1Xr2 = e1.xr;
                                        var393 = (e1Cx4 + e1.xr) * 24.0;
                                        e1Radius2 = e1.radius;
                                        var395 = var393 + e1.radius;
                                        widPx3 = spinArea2.widPx;
                                        var405 = var375 < var395 + spinArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                    } else {
                                        var405 = false;
                                    }
                                    if (var405) {
                                        if (spinArea2.relativeTo == null) {
                                            var407 = spinArea2.y;
                                        } else {
                                            relativeTo6 = spinArea2.relativeTo;
                                            if (spinArea2.relativeTo.affects[0].length > 0) {
                                                relativeTo7 = spinArea2.relativeTo;
                                                cy4 = relativeTo7.cy;
                                                cy5 = relativeTo7.cy;
                                                yr2 = relativeTo7.yr;
                                                var423 = (cy5 + relativeTo7.yr) * 24.0;
                                                relativeTo8 = spinArea2.relativeTo;
                                                var407 = var423 - spinArea2.relativeTo.hei * 0.5 + spinArea2.y;
                                            } else {
                                                relativeTo9 = spinArea2.relativeTo;
                                                cy6 = relativeTo9.cy;
                                                cy7 = relativeTo9.cy;
                                                yr3 = relativeTo9.yr;
                                                var436 = (cy7 + relativeTo9.yr) * 24.0;
                                                hei2 = relativeTo9.hei;
                                                var407 = var436 - relativeTo9.hei * 0.5 + spinArea2.y;
                                            }
                                        }
                                        e1Cy = e1.cy;
                                        e1Cy2 = e1.cy;
                                        e1Yr = e1.yr;
                                        var447 = (e1Cy2 + e1.yr) * 24.0;
                                        e1Hei = e1.hei;
                                        var451 = var447 - e1.hei * 0.5;
                                        e1Hei2 = e1.hei;
                                        var455 = var451 - e1.hei * 0.5;
                                        widPx4 = spinArea2.widPx;
                                        var66 = var407 >= var455 - spinArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                    } else {
                                        var66 = false;
                                    }
                                    if (var66) {
                                        if (spinArea2.relativeTo == null) {
                                            var467 = spinArea2.y;
                                        } else {
                                            relativeTo10 = spinArea2.relativeTo;
                                            if (spinArea2.relativeTo.affects[0].length > 0) {
                                                relativeTo11 = spinArea2.relativeTo;
                                                cy8 = relativeTo11.cy;
                                                cy9 = relativeTo11.cy;
                                                yr4 = relativeTo11.yr;
                                                var483 = (cy9 + relativeTo11.yr) * 24.0;
                                                relativeTo12 = spinArea2.relativeTo;
                                                var467 = var483 - spinArea2.relativeTo.hei * 0.5 + spinArea2.y;
                                            } else {
                                                relativeTo13 = spinArea2.relativeTo;
                                                cy10 = relativeTo13.cy;
                                                cy11 = relativeTo13.cy;
                                                yr5 = relativeTo13.yr;
                                                var496 = (cy11 + relativeTo13.yr) * 24.0;
                                                hei3 = relativeTo13.hei;
                                                var467 = var496 - relativeTo13.hei * 0.5 + spinArea2.y;
                                            }
                                        }
                                        e1Cy3 = e1.cy;
                                        e1Cy4 = e1.cy;
                                        e1Yr2 = e1.yr;
                                        var507 = (e1Cy4 + e1.yr) * 24.0;
                                        e1Hei3 = e1.hei;
                                        var511 = var507 - e1.hei * 0.5;
                                        e1Hei4 = e1.hei;
                                        var515 = var511 + e1.hei * 0.5;
                                        widPx5 = spinArea2.widPx;
                                        var341 = var467 < var515 + spinArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                    } else {
                                        var341 = false;
                                    }
                                } else {
                                    if (spinArea2.relativeTo == null) {
                                        var529 = spinArea2.x;
                                    } else {
                                        relativeTo14 = spinArea2.relativeTo;
                                        cx6 = relativeTo14.cx;
                                        cx7 = relativeTo14.cx;
                                        xr4 = relativeTo14.xr;
                                        var536 = (cx7 + relativeTo14.xr) * 24.0;
                                        relativeTo15 = spinArea2.relativeTo;
                                        var529 = var536 + spinArea2.x * spinArea2.relativeTo.dir;
                                    }
                                    e1Cx5 = e1.cx;
                                    e1Cx6 = e1.cx;
                                    e1Xr3 = e1.xr;
                                    var547 = (e1Cx6 + e1.xr) * 24.0;
                                    e1Radius3 = e1.radius;
                                    var549 = var547 - e1.radius;
                                    widPx6 = spinArea2.widPx;
                                    if (var529 >= var549 - spinArea2.widPx * 0.5) {
                                        if (spinArea2.relativeTo == null) {
                                            var555 = spinArea2.x;
                                        } else {
                                            relativeTo16 = spinArea2.relativeTo;
                                            cx8 = relativeTo16.cx;
                                            cx9 = relativeTo16.cx;
                                            xr5 = relativeTo16.xr;
                                            var562 = (cx9 + relativeTo16.xr) * 24.0;
                                            relativeTo17 = spinArea2.relativeTo;
                                            var555 = var562 + spinArea2.x * spinArea2.relativeTo.dir;
                                        }
                                        e1Cx7 = e1.cx;
                                        e1Cx8 = e1.cx;
                                        e1Xr4 = e1.xr;
                                        var573 = (e1Cx8 + e1.xr) * 24.0;
                                        e1Radius4 = e1.radius;
                                        var575 = var573 + e1.radius;
                                        widPx7 = spinArea2.widPx;
                                        var580 = var555 < var575 + spinArea2.widPx * 0.5;
                                    } else {
                                        var580 = false;
                                    }
                                    if (var580) {
                                        if (spinArea2.relativeTo == null) {
                                            var582 = spinArea2.y;
                                        } else {
                                            relativeTo18 = spinArea2.relativeTo;
                                            if (spinArea2.relativeTo.affects[0].length > 0) {
                                                relativeTo19 = spinArea2.relativeTo;
                                                cy12 = relativeTo19.cy;
                                                cy13 = relativeTo19.cy;
                                                yr6 = relativeTo19.yr;
                                                var598 = (cy13 + relativeTo19.yr) * 24.0;
                                                relativeTo20 = spinArea2.relativeTo;
                                                var582 = var598 - spinArea2.relativeTo.hei * 0.5 + spinArea2.y;
                                            } else {
                                                relativeTo21 = spinArea2.relativeTo;
                                                cy14 = relativeTo21.cy;
                                                cy15 = relativeTo21.cy;
                                                yr7 = relativeTo21.yr;
                                                var611 = (cy15 + relativeTo21.yr) * 24.0;
                                                hei4 = relativeTo21.hei;
                                                var582 = var611 - relativeTo21.hei * 0.5 + spinArea2.y;
                                            }
                                        }
                                        e1Cy5 = e1.cy;
                                        e1Cy6 = e1.cy;
                                        e1Yr3 = e1.yr;
                                        var622 = (e1Cy6 + e1.yr) * 24.0;
                                        e1Hei5 = e1.hei;
                                        var626 = var622 - e1.hei * 0.5;
                                        e1Hei6 = e1.hei;
                                        var630 = var626 - e1.hei * 0.5;
                                        heiPx2 = spinArea2.heiPx;
                                        var635 = var582 >= var630 - spinArea2.heiPx * 0.5;
                                    } else {
                                        var635 = false;
                                    }
                                    if (var635) {
                                        if (spinArea2.relativeTo == null) {
                                            var637 = spinArea2.y;
                                        } else {
                                            relativeTo22 = spinArea2.relativeTo;
                                            if (spinArea2.relativeTo.affects[0].length > 0) {
                                                relativeTo23 = spinArea2.relativeTo;
                                                cy16 = relativeTo23.cy;
                                                cy17 = relativeTo23.cy;
                                                yr8 = relativeTo23.yr;
                                                var653 = (cy17 + relativeTo23.yr) * 24.0;
                                                relativeTo24 = spinArea2.relativeTo;
                                                var637 = var653 - spinArea2.relativeTo.hei * 0.5 + spinArea2.y;
                                            } else {
                                                relativeTo25 = spinArea2.relativeTo;
                                                cy18 = relativeTo25.cy;
                                                cy19 = relativeTo25.cy;
                                                yr9 = relativeTo25.yr;
                                                var666 = (cy19 + relativeTo25.yr) * 24.0;
                                                hei5 = relativeTo25.hei;
                                                var637 = var666 - relativeTo25.hei * 0.5 + spinArea2.y;
                                            }
                                        }
                                        e1Cy7 = e1.cy;
                                        e1Cy8 = e1.cy;
                                        e1Yr4 = e1.yr;
                                        var677 = (e1Cy8 + e1.yr) * 24.0;
                                        e1Hei7 = e1.hei;
                                        var681 = var677 - e1.hei * 0.5;
                                        e1Hei8 = e1.hei;
                                        var685 = var681 + e1.hei * 0.5;
                                        heiPx3 = spinArea2.heiPx;
                                        var341 = var637 < var685 + spinArea2.heiPx * 0.5;
                                    } else {
                                        var341 = false;
                                    }
                                }
                            } else {
                                if (spinArea2.isCircle) {
                                    if (spinArea2.relativeTo == null) {
                                        var695 = spinArea2.x;
                                    } else {
                                        relativeTo26 = spinArea2.relativeTo;
                                        cx10 = relativeTo26.cx;
                                        cx11 = relativeTo26.cx;
                                        xr6 = relativeTo26.xr;
                                        var700 = cx11 + relativeTo26.xr;
                                        relativeTo27 = spinArea2.relativeTo;
                                        var695 = var700 * 24.0 + spinArea2.x * spinArea2.relativeTo.dir;
                                    }
                                    if (spinArea2.relativeTo == null) {
                                        var711 = spinArea2.y;
                                    } else {
                                        relativeTo28 = spinArea2.relativeTo;
                                        if (spinArea2.relativeTo.affects[0].length > 0) {
                                            relativeTo29 = spinArea2.relativeTo;
                                            cy20 = relativeTo29.cy;
                                            cy21 = relativeTo29.cy;
                                            yr10 = relativeTo29.yr;
                                            var725 = cy21 + relativeTo29.yr;
                                            relativeTo30 = spinArea2.relativeTo;
                                            var711 = var725 * 24.0 - spinArea2.relativeTo.hei * 0.5 + spinArea2.y;
                                        } else {
                                            relativeTo31 = spinArea2.relativeTo;
                                            cy22 = relativeTo31.cy;
                                            cy23 = relativeTo31.cy;
                                            yr11 = relativeTo31.yr;
                                            var739 = cy23 + relativeTo31.yr;
                                            hei6 = relativeTo31.hei;
                                            var711 = var739 * 24.0 - relativeTo31.hei * 0.5 + spinArea2.y;
                                        }
                                    }
                                    e1Cx9 = e1.cx;
                                    e1Cx10 = e1.cx;
                                    e1Xr5 = e1.xr;
                                    var753 = (e1Cx10 + e1.xr) * 24.0;
                                    e1Cy9 = e1.cy;
                                    e1Cy10 = e1.cy;
                                    e1Yr5 = e1.yr;
                                    var759 = (e1Cy10 + e1.yr) * 24.0;
                                    e1Hei9 = e1.hei;
                                    var763 = var759 - e1.hei * 0.5;
                                    widPx8 = spinArea2.widPx;
                                    var776 = spinArea2.widPx / 24.0 * 24.0 * 0.5;
                                    e1Radius5 = e1.radius;
                                    var778 = var776 + e1.radius;
                                    widPx9 = spinArea2.widPx;
                                    var780 = spinArea2.widPx / 24.0;
                                    e1Radius6 = e1.radius;
                                    var341 = (var695 - var753) * (var695 - var753) + (var711 - var763) * (var711 - var763) <= var778 * (var780 * 24.0 * 0.5 + e1.radius);
                                } else {
                                    if (spinArea2.relativeTo == null) {
                                        var791 = spinArea2.x;
                                    } else {
                                        relativeTo32 = spinArea2.relativeTo;
                                        cx12 = relativeTo32.cx;
                                        cx13 = relativeTo32.cx;
                                        xr7 = relativeTo32.xr;
                                        var796 = cx13 + relativeTo32.xr;
                                        relativeTo33 = spinArea2.relativeTo;
                                        var791 = var796 * 24.0 + spinArea2.x * spinArea2.relativeTo.dir;
                                    }
                                    e1Cx11 = e1.cx;
                                    e1Cx12 = e1.cx;
                                    e1Xr6 = e1.xr;
                                    var810 = (e1Cx12 + e1.xr) * 24.0;
                                    widPx10 = spinArea2.widPx;
                                    var814 = var791 - spinArea2.widPx * 0.5;
                                    e1Radius7 = e1.radius;
                                    if (var810 >= var814 - e1.radius * 0.75) {
                                        if (spinArea2.relativeTo == null) {
                                            var821 = spinArea2.x;
                                        } else {
                                            relativeTo34 = spinArea2.relativeTo;
                                            cx14 = relativeTo34.cx;
                                            cx15 = relativeTo34.cx;
                                            xr8 = relativeTo34.xr;
                                            var826 = cx15 + relativeTo34.xr;
                                            relativeTo35 = spinArea2.relativeTo;
                                            var821 = var826 * 24.0 + spinArea2.x * spinArea2.relativeTo.dir;
                                        }
                                        e1Cx13 = e1.cx;
                                        e1Cx14 = e1.cx;
                                        e1Xr7 = e1.xr;
                                        var838 = e1Cx14 + e1.xr;
                                        widPx11 = spinArea2.widPx;
                                        var844 = var821 + spinArea2.widPx * 0.5;
                                        e1Radius8 = e1.radius;
                                        var849 = var838 * 24.0 < var844 + e1.radius * 0.75;
                                    } else {
                                        var849 = false;
                                    }
                                    if (var849) {
                                        if (spinArea2.relativeTo == null) {
                                            var852 = spinArea2.y;
                                        } else {
                                            relativeTo36 = spinArea2.relativeTo;
                                            if (spinArea2.relativeTo.affects[0].length > 0) {
                                                relativeTo37 = spinArea2.relativeTo;
                                                cy24 = relativeTo37.cy;
                                                cy25 = relativeTo37.cy;
                                                yr12 = relativeTo37.yr;
                                                var866 = cy25 + relativeTo37.yr;
                                                relativeTo38 = spinArea2.relativeTo;
                                                var852 = var866 * 24.0 - spinArea2.relativeTo.hei * 0.5 + spinArea2.y;
                                            } else {
                                                relativeTo39 = spinArea2.relativeTo;
                                                cy26 = relativeTo39.cy;
                                                cy27 = relativeTo39.cy;
                                                yr13 = relativeTo39.yr;
                                                var880 = cy27 + relativeTo39.yr;
                                                hei7 = relativeTo39.hei;
                                                var852 = var880 * 24.0 - relativeTo39.hei * 0.5 + spinArea2.y;
                                            }
                                        }
                                        e1Cy11 = e1.cy;
                                        e1Cy12 = e1.cy;
                                        e1Yr6 = e1.yr;
                                        var894 = (e1Cy12 + e1.yr) * 24.0;
                                        e1Hei10 = e1.hei;
                                        var898 = var894 - e1.hei * 0.5;
                                        heiPx4 = spinArea2.heiPx;
                                        var902 = var852 - spinArea2.heiPx * 0.5;
                                        e1Radius9 = e1.radius;
                                        var907 = var898 >= var902 - e1.radius * 0.75;
                                    } else {
                                        var907 = false;
                                    }
                                    if (var907) {
                                        if (spinArea2.relativeTo == null) {
                                            var910 = spinArea2.y;
                                        } else {
                                            relativeTo40 = spinArea2.relativeTo;
                                            if (spinArea2.relativeTo.affects[0].length > 0) {
                                                relativeTo41 = spinArea2.relativeTo;
                                                cy28 = relativeTo41.cy;
                                                cy29 = relativeTo41.cy;
                                                yr14 = relativeTo41.yr;
                                                var924 = cy29 + relativeTo41.yr;
                                                relativeTo42 = spinArea2.relativeTo;
                                                var910 = var924 * 24.0 - spinArea2.relativeTo.hei * 0.5 + spinArea2.y;
                                            } else {
                                                relativeTo43 = spinArea2.relativeTo;
                                                cy30 = relativeTo43.cy;
                                                cy31 = relativeTo43.cy;
                                                yr15 = relativeTo43.yr;
                                                var938 = cy31 + relativeTo43.yr;
                                                hei8 = relativeTo43.hei;
                                                var910 = var938 * 24.0 - relativeTo43.hei * 0.5 + spinArea2.y;
                                            }
                                        }
                                        e1Cy13 = e1.cy;
                                        e1Cy14 = e1.cy;
                                        e1Yr7 = e1.yr;
                                        var952 = (e1Cy14 + e1.yr) * 24.0;
                                        e1Hei11 = e1.hei;
                                        var956 = var952 - e1.hei * 0.5;
                                        heiPx5 = spinArea2.heiPx;
                                        var960 = var910 + spinArea2.heiPx * 0.5;
                                        e1Radius10 = e1.radius;
                                        var341 = var956 < var960 + e1.radius * 0.75;
                                    } else {
                                        var341 = false;
                                    }
                                }
                            }
                        } else {
                            var341 = false;
                        }
                        if (var341) {
                            tool.atk.AttackUtils.hit(atk, e1);
                            if (atk.isSuccess()) {
                                infProps = inf.props;
                                propsStunTime = cast(inf.props.stunTime, Float);
                                diminishingFactor = e1.getDiminishingFactor(2, 1, 6, null);
                                e1.setAffectS(8, propsStunTime * diminishingFactor, 0.0, null);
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
            if (!this.cd.fastCheck.exists(532676608)) {
                cd3 = this.cd;
                var1002 = (this.stepPhase2 == 2 ? 4.0 : (this.stepPhase2 == 3 ? 3.0 : 2.0)) * this.cd.baseFps;
                if (cd3.fastCheck.exists(-1558183936)) {
                    var1006 = true;
                } else {
                    var1011 = Math.ffloor(var1002 * 1000.0) / 1000.0;
                    get3 = cd3.fastCheck.get(-1558183936);
                    if (get3 == null || var1011 >= get3.frames || !false) {
                        if (var1011 <= 0.0 && get3 != null) {
                            if (get3 != null) {
                                cd3.cdList.remove(get3);
                                get3.frames = 0.0;
                                cd3.fastCheck.remove(get3.k);
                            }
                        } else {
                            if (get3 != null) {
                                get3.frames = var1011;
                            } else {
                                cdInst2 = new tool.Cooldown.CdInst(-1558183936, var1011);
                                cd3.fastCheck.set(-1558183936, cdInst2);
                                cd3.cdList.push(cdInst2);
                            }
                        }
                    }
                    var1006 = false;
                }
                var1032 = !var1006;
            } else {
                var1032 = false;
            }
            if (var1032) {
                this.spawnBomb();
            }
        }
    }

    public override function postUpdate(): Void {
        var var13: Bool;
        var var70: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var86: Bool;
        var eE: HSprite;
        var scaleX2: Float;
        var var111: Float;
        var eE2: HSprite;
        var scaleY2: Float;
        var var121: Float;
        var eE3: HSprite;
        var scaleX3: Float;
        var var135: Float;
        var eE4: HSprite;
        var scaleY3: Float;
        var var147: Float;
        var eE5: HSprite;
        var scaleX4: Float;
        var var159: Float;
        var eE6: HSprite;
        var scaleY4: Float;
        var var169: Float;
        var eE7: HSprite;
        var var181: Float;
        var var190: Float;
        var cd3: tool.Cooldown;
        var var214: Float;
        var var218: Bool;
        var var223: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var var243: Bool;
        var laserBeamArea2: tool.Area;
        var var246: Float;
        var relativeTo2: Entity;
        var laserBeamArea3: tool.Area;
        var var261: Float;
        var relativeTo3: Entity;
        var relativeTo4: Entity;
        var laserBeamArea4: tool.Area;
        var var305: Float;
        var relativeTo5: Entity;
        var laserBeamArea5: tool.Area;
        var var321: Float;
        var relativeTo6: Entity;
        var relativeTo7: Entity;
        var fx2: Fx;
        var var361: Float;
        var var365: Float;
        var var53: LevelMap;
        var cd4: tool.Cooldown;
        var var422: Float;
        var var426: Bool;
        var var431: Float;
        var get4: tool.Cooldown.CdInst;
        var cdInst3: tool.Cooldown.CdInst;
        var var452: Bool;
        super.postUpdate();
        if (this.cd.fastCheck.exists(-1566572544)) {
            this._level.fx.beamMeUpCollector(this);
            this._level.fx.beamMeUpCollector(this._level.game.hero);
        }
        if (this.cd.fastCheck.exists(27262976)) {
            var cd2: tool.Cooldown = this.cd;
            var var64: Float = 0.05 * this.cd.baseFps;
            if (cd2.fastCheck.exists(-2051014656)) {
                var13 = true;
            } else {
                var70 = Math.ffloor(var64 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(-2051014656);
                if (get2 == null || var70 >= get2.frames || !false) {
                    if (var70 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var70;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(-2051014656, var70);
                            cd2.fastCheck.set(-2051014656, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var13 = false;
            }
            var86 = !var13;
        } else {
            var86 = false;
        }
        if (var86) {
            tool.OnionSkin.fromEntity(this, null, 39423);
        }
        for (e in this.orgues) {
            e.e.set_visible(e.t >= 0.0);
            e.t += 0.01 * super.get_tmod();
            if (e.t < 0.4) {
                eE = e.e;
                eE.posChanged = true;
                scaleX2 = eE.scaleX;
                var111 = (e.s - e.e.scaleX) * 0.15;
                eE.scaleX = scaleX2 + var111;
                eE2 = e.e;
                eE2.posChanged = true;
                scaleY2 = eE2.scaleY;
                var121 = (e.s - e.e.scaleY) * 0.15;
                eE2.scaleY = scaleY2 + var121;
            } else {
                if (e.t >= 0.7 && e.t < 1.0) {
                    eE3 = e.e;
                    eE3.posChanged = true;
                    scaleX3 = eE3.scaleX;
                    var135 = e.s * 1.5 - e.e.scaleX;
                    eE3.scaleX = scaleX3 + var135 * 0.1;
                    eE4 = e.e;
                    eE4.posChanged = true;
                    scaleY3 = eE4.scaleY;
                    var147 = e.s * 1.5 - e.e.scaleY;
                    eE4.scaleY = scaleY3 + var147 * 0.1;
                } else {
                    eE5 = e.e;
                    eE5.posChanged = true;
                    scaleX4 = eE5.scaleX;
                    var159 = (0.0 - e.e.scaleX) * 0.25;
                    eE5.scaleX = scaleX4 + var159;
                    eE6 = e.e;
                    eE6.posChanged = true;
                    scaleY4 = eE6.scaleY;
                    var169 = (0.0 - e.e.scaleY) * 0.25;
                    eE6.scaleY = scaleY4 + var169;
                    if (e.e.scaleY <= 0.05) {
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
            fxLaserBeam2.posChanged = true;
            if (this.spr != null) {
                var181 = this.spr.x;
            } else {
                var181 = (this.cx + this.xr) * 24.0;
            }
            fxLaserBeam2.x = var181;
            fxLaserBeam2.posChanged = true;
            if (this.spr != null) {
                var190 = this.spr.y;
            } else {
                var190 = (this.cy + this.yr) * 24.0;
            }
            fxLaserBeam2.y = var190;
            var fxLaserBeam3: HSprite = this.fxLaserBeam;
            var alpha2: Float = fxLaserBeam3.alpha;
            var var198: Int = (this.spr.groupName == "laserLoad" ? 1 : 0);
            var fxLaserBeamAlpha: Float = this.fxLaserBeam.alpha;
            fxLaserBeam3.alpha = alpha2 + (var198 - fxLaserBeamAlpha) / 10.0;
            if (this.cd.fastCheck.exists(23068672)) {
                cd3 = this.cd;
                var214 = 0.03 * this.cd.baseFps;
                if (cd3.fastCheck.exists(2082471936)) {
                    var218 = true;
                } else {
                    var223 = Math.ffloor(var214 * 1000.0) / 1000.0;
                    get3 = cd3.fastCheck.get(2082471936);
                    if (get3 == null || var223 >= get3.frames || !false) {
                        if (var223 <= 0.0 && get3 != null) {
                            if (get3 != null) {
                                cd3.cdList.remove(get3);
                                get3.frames = 0.0;
                                cd3.fastCheck.remove(get3.k);
                            }
                        } else {
                            if (get3 != null) {
                                get3.frames = var223;
                            } else {
                                cdInst2 = new tool.Cooldown.CdInst(2082471936, var223);
                                cd3.fastCheck.set(2082471936, cdInst2);
                                cd3.cdList.push(cdInst2);
                            }
                        }
                    }
                    var218 = false;
                }
                var243 = !var218;
            } else {
                var243 = false;
            }
            if (var243) {
                laserBeamArea2 = this.laserBeamArea;
                if (laserBeamArea2.relativeTo == null) {
                    var246 = laserBeamArea2.x;
                } else {
                    relativeTo2 = laserBeamArea2.relativeTo;
                    var246 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + laserBeamArea2.x * laserBeamArea2.relativeTo.dir;
                }
                laserBeamArea3 = this.laserBeamArea;
                if (laserBeamArea3.relativeTo == null) {
                    var261 = laserBeamArea3.y;
                } else {
                    if (laserBeamArea3.relativeTo.affects[0].length > 0) {
                        relativeTo3 = laserBeamArea3.relativeTo;
                        var261 = (relativeTo3.cy + relativeTo3.yr) * 24.0 - laserBeamArea3.relativeTo.hei * 0.5 + laserBeamArea3.y;
                    } else {
                        relativeTo4 = laserBeamArea3.relativeTo;
                        var261 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - relativeTo4.hei * 0.5 + laserBeamArea3.y;
                    }
                }
                this._level.fx.collectorPreparingLaserBeam(var246, var261 - laserBeamArea3.heiPx * 0.5, 14477078, 16733440, this);
                laserBeamArea4 = this.laserBeamArea;
                if (laserBeamArea4.relativeTo == null) {
                    var305 = laserBeamArea4.x;
                } else {
                    relativeTo5 = laserBeamArea4.relativeTo;
                    var305 = (relativeTo5.cx + relativeTo5.xr) * 24.0 + laserBeamArea4.x * laserBeamArea4.relativeTo.dir;
                }
                laserBeamArea5 = this.laserBeamArea;
                if (laserBeamArea5.relativeTo == null) {
                    var321 = laserBeamArea5.y;
                } else {
                    if (laserBeamArea5.relativeTo.affects[0].length > 0) {
                        relativeTo6 = laserBeamArea5.relativeTo;
                        var321 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - laserBeamArea5.relativeTo.hei * 0.5 + laserBeamArea5.y;
                    } else {
                        relativeTo7 = laserBeamArea5.relativeTo;
                        var321 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + laserBeamArea5.y;
                    }
                }
                fx2 = this._level.fx;
                var361 = var321 - laserBeamArea5.heiPx * 0.5;
                var365 = this.cx + this.xr;
                if (this._level == null) {
                    var53 = null;
                } else {
                    var53 = this._level.map;
                }
                fx2.collectorLaserBeam(this, var305, var361, var365 * 24.0, (var53.getGroundY(this.cx, this.cy) + 1) * 24, 14477078, 16733440);
            }
        } else {
            var fxLaserBeam4: HSprite = this.fxLaserBeam;
            var alpha3: Float = fxLaserBeam4.alpha;
            var var385: Float = 0.0 - this.fxLaserBeam.alpha;
            fxLaserBeam4.alpha = alpha3 + var385 / 10.0;
        }
        if (this.mode == en.mob.boss.BCMode.FireWalls) {
            this._level.fx.fireWallPrepare((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.radius * 2.0);
        }
        if (this.cd.fastCheck.exists(25165824) || 0.0 < this.spinSkill.chargeF) {
            if (this.cd.fastCheck.exists(25165824)) {
                cd4 = this.cd;
                var422 = 0.01 * this.cd.baseFps;
                if (cd4.fastCheck.exists(1375731712)) {
                    var426 = true;
                } else {
                    var431 = Math.ffloor(var422 * 1000.0) / 1000.0;
                    get4 = cd4.fastCheck.get(1375731712);
                    if (get4 == null || var431 >= get4.frames || !false) {
                        if (var431 <= 0.0 && get4 != null) {
                            if (get4 != null) {
                                cd4.cdList.remove(get4);
                                get4.frames = 0.0;
                                cd4.fastCheck.remove(get4.k);
                            }
                        } else {
                            if (get4 != null) {
                                get4.frames = var431;
                            } else {
                                cdInst3 = new tool.Cooldown.CdInst(1375731712, var431);
                                cd4.fastCheck.set(1375731712, cdInst3);
                                cd4.cdList.push(cdInst3);
                            }
                        }
                    }
                    var426 = false;
                }
                var452 = !var426;
            } else {
                var452 = false;
            }
            if (var452) {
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
        var var10: User;
        if (this._level.game.get_isInSubMode()) {
            return;
        }
        super.giveHeads();
        var trueEndingHeadItem: String = "GlitchyHead";
        if (this._level.game.hero.hasSkin("king", null)) {
            if (this._level == null) {
                var10 = null;
            } else {
                var10 = this._level.game.user;
            }
            if (!var10.itemMeta.hasUnlockedItem(trueEndingHeadItem)) {
                this.giveHeadFeedback(trueEndingHeadItem);
            }
        }
    }

    public override function disposeGfx(): Void {
        super.disposeGfx();
        if (this.sbFx != null) {
            var sbFx2: HSpriteBatch = this.sbFx;
            if (sbFx2 != null && sbFx2.parent != null) {
                sbFx2.parent.removeChild(sbFx2);
            }
            this.sbFx = null;
        }
    }

    public override function getCLID(): Int {
        return en.mob.boss.Collector.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        var out19: haxe.io.BytesBuffer;
        var b13: hl.Bytes;
        var pos13: Int;
        var out20: haxe.io.BytesBuffer;
        var b14: hl.Bytes;
        var pos14: Int;
        var out21: haxe.io.BytesBuffer;
        var out22: haxe.io.BytesBuffer;
        var b15: hl.Bytes;
        var pos15: Int;
        var out23: haxe.io.BytesBuffer;
        var b16: hl.Bytes;
        var pos16: Int;
        var out24: haxe.io.BytesBuffer;
        var out48: haxe.io.BytesBuffer;
        var b33: hl.Bytes;
        var pos33: Int;
        var out49: haxe.io.BytesBuffer;
        var b34: hl.Bytes;
        var pos34: Int;
        var out50: haxe.io.BytesBuffer;
        var out51: haxe.io.BytesBuffer;
        var b35: hl.Bytes;
        var pos35: Int;
        var ofString2: haxe.io.Bytes;
        var var573: Int;
        var out52: haxe.io.BytesBuffer;
        var b36: hl.Bytes;
        var pos36: Int;
        var out53: haxe.io.BytesBuffer;
        var b37: hl.Bytes;
        var pos37: Int;
        var out54: haxe.io.BytesBuffer;
        var out59: haxe.io.BytesBuffer;
        var b41: hl.Bytes;
        var pos41: Int;
        var out60: haxe.io.BytesBuffer;
        var b42: hl.Bytes;
        var pos42: Int;
        var out61: haxe.io.BytesBuffer;
        var out62: haxe.io.BytesBuffer;
        var pos43: Int;
        var pos44: Int;
        var bytesAlignBuffer3: hl.Bytes;
        var pos45: Int;
        super.serialize(__ctx);
        hxbit.enumSer.Macros.En_mob_boss_BCMode.doSerialize(__ctx, this.mode);
        hxbit.enumSer.Macros.En_mob_boss_BCMode.doSerialize(__ctx, this.lastMode);
        var phase2: Int = this.phase;
        if (phase2 >= 0 && phase2 < 128) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = phase2;
        } else {
            var out3: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                (@:privateAccess out3.__expand(0));
            }
            var b3: hl.Bytes = (@:privateAccess out3.b);
            var pos3: Int = (@:privateAccess out3.pos);
            @:privateAccess out3.pos = pos3 + 1;
            b3[pos3] = 128;
            var out4: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out4.size) < (@:privateAccess out4.pos) + 4) {
                (@:privateAccess out4.__expand(0));
            }
            (@:privateAccess out4.b).setI32((@:privateAccess out4.pos), phase2);
            @:privateAccess out4.pos += 4;
        }
        var phaseTimer2: Float = this.phaseTimer;
        var out5: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out5.size) < (@:privateAccess out5.pos) + 4) {
            (@:privateAccess out5.__expand(0));
        }
        if ((@:privateAccess out5.pos) & 3 == 0) {
            (@:privateAccess out5.b).setF32((@:privateAccess out5.pos), phaseTimer2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, phaseTimer2);
            ((@:privateAccess out5.b)).blit((@:privateAccess out5.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out5.pos += 4;
        var initialTimer2: Float = this.initialTimer;
        var out6: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out6.size) < (@:privateAccess out6.pos) + 4) {
            (@:privateAccess out6.__expand(0));
        }
        if ((@:privateAccess out6.pos) & 3 == 0) {
            (@:privateAccess out6.b).setF32((@:privateAccess out6.pos), initialTimer2);
        } else {
            var bytesAlignBuffer2: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer2.setF32(0, initialTimer2);
            ((@:privateAccess out6.b)).blit((@:privateAccess out6.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out6.pos += 4;
        var stepPhase12: Int = this.stepPhase1;
        if (stepPhase12 >= 0 && stepPhase12 < 128) {
            var out7: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out7.pos) == (@:privateAccess out7.size)) {
                (@:privateAccess out7.__expand(0));
            }
            var b4: hl.Bytes = (@:privateAccess out7.b);
            var pos4: Int = (@:privateAccess out7.pos);
            @:privateAccess out7.pos = pos4 + 1;
            b4[pos4] = stepPhase12;
        } else {
            var out8: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out8.pos) == (@:privateAccess out8.size)) {
                (@:privateAccess out8.__expand(0));
            }
            var b5: hl.Bytes = (@:privateAccess out8.b);
            var pos5: Int = (@:privateAccess out8.pos);
            @:privateAccess out8.pos = pos5 + 1;
            b5[pos5] = 128;
            var out9: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out9.size) < (@:privateAccess out9.pos) + 4) {
                (@:privateAccess out9.__expand(0));
            }
            (@:privateAccess out9.b).setI32((@:privateAccess out9.pos), stepPhase12);
            @:privateAccess out9.pos += 4;
        }
        var stepPhase22: Int = this.stepPhase2;
        if (stepPhase22 >= 0 && stepPhase22 < 128) {
            var out10: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out10.pos) == (@:privateAccess out10.size)) {
                (@:privateAccess out10.__expand(0));
            }
            var b6: hl.Bytes = (@:privateAccess out10.b);
            var pos6: Int = (@:privateAccess out10.pos);
            @:privateAccess out10.pos = pos6 + 1;
            b6[pos6] = stepPhase22;
        } else {
            var out11: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out11.pos) == (@:privateAccess out11.size)) {
                (@:privateAccess out11.__expand(0));
            }
            var b7: hl.Bytes = (@:privateAccess out11.b);
            var pos7: Int = (@:privateAccess out11.pos);
            @:privateAccess out11.pos = pos7 + 1;
            b7[pos7] = 128;
            var out12: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out12.size) < (@:privateAccess out12.pos) + 4) {
                (@:privateAccess out12.__expand(0));
            }
            (@:privateAccess out12.b).setI32((@:privateAccess out12.pos), stepPhase22);
            @:privateAccess out12.pos += 4;
        }
        var stepPhase32: Int = this.stepPhase3;
        if (stepPhase32 >= 0 && stepPhase32 < 128) {
            var out13: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out13.pos) == (@:privateAccess out13.size)) {
                (@:privateAccess out13.__expand(0));
            }
            var b8: hl.Bytes = (@:privateAccess out13.b);
            var pos8: Int = (@:privateAccess out13.pos);
            @:privateAccess out13.pos = pos8 + 1;
            b8[pos8] = stepPhase32;
        } else {
            var out14: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out14.pos) == (@:privateAccess out14.size)) {
                (@:privateAccess out14.__expand(0));
            }
            var b9: hl.Bytes = (@:privateAccess out14.b);
            var pos9: Int = (@:privateAccess out14.pos);
            @:privateAccess out14.pos = pos9 + 1;
            b9[pos9] = 128;
            var out15: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out15.size) < (@:privateAccess out15.pos) + 4) {
                (@:privateAccess out15.__expand(0));
            }
            (@:privateAccess out15.b).setI32((@:privateAccess out15.pos), stepPhase32);
            @:privateAccess out15.pos += 4;
        }
        var var193: Int = (this.isSafe ? 1 : 0);
        var out16: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out16.pos) == (@:privateAccess out16.size)) {
            (@:privateAccess out16.__expand(0));
        }
        var b10: hl.Bytes = (@:privateAccess out16.b);
        var pos10: Int = (@:privateAccess out16.pos);
        @:privateAccess out16.pos = pos10 + 1;
        b10[pos10] = var193;
        var var203: Int = (this.hasBeenInterrupted ? 1 : 0);
        var out17: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out17.pos) == (@:privateAccess out17.size)) {
            (@:privateAccess out17.__expand(0));
        }
        var b11: hl.Bytes = (@:privateAccess out17.b);
        var pos11: Int = (@:privateAccess out17.pos);
        @:privateAccess out17.pos = pos11 + 1;
        b11[pos11] = var203;
        var cxsBomb2: Array<Int> = this.cxsBomb;
        if (cxsBomb2 == null) {
            var out18: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out18.pos) == (@:privateAccess out18.size)) {
                (@:privateAccess out18.__expand(0));
            }
            var b12: hl.Bytes = (@:privateAccess out18.b);
            var pos12: Int = (@:privateAccess out18.pos);
            @:privateAccess out18.pos = pos12 + 1;
            b12[pos12] = 0;
        } else {
            var var223: Int = cxsBomb2.length + 1;
            if (var223 >= 0 && var223 < 128) {
                out19 = __ctx.out;
                if ((@:privateAccess out19.pos) == (@:privateAccess out19.size)) {
                    (@:privateAccess out19.__expand(0));
                }
                b13 = (@:privateAccess out19.b);
                pos13 = (@:privateAccess out19.pos);
                @:privateAccess out19.pos = pos13 + 1;
                b13[pos13] = var223;
            } else {
                out20 = __ctx.out;
                if ((@:privateAccess out20.pos) == (@:privateAccess out20.size)) {
                    (@:privateAccess out20.__expand(0));
                }
                b14 = (@:privateAccess out20.b);
                pos14 = (@:privateAccess out20.pos);
                @:privateAccess out20.pos = pos14 + 1;
                b14[pos14] = 128;
                out21 = __ctx.out;
                if ((@:privateAccess out21.size) < (@:privateAccess out21.pos) + 4) {
                    (@:privateAccess out21.__expand(0));
                }
                (@:privateAccess out21.b).setI32((@:privateAccess out21.pos), var223);
                @:privateAccess out21.pos += 4;
            }
            for (var257 in cxsBomb2) {
                if (var257 >= 0 && var257 < 128) {
                    out22 = __ctx.out;
                    if ((@:privateAccess out22.pos) == (@:privateAccess out22.size)) {
                        (@:privateAccess out22.__expand(0));
                    }
                    b15 = (@:privateAccess out22.b);
                    pos15 = (@:privateAccess out22.pos);
                    @:privateAccess out22.pos = pos15 + 1;
                    b15[pos15] = var257;
                } else {
                    out23 = __ctx.out;
                    if ((@:privateAccess out23.pos) == (@:privateAccess out23.size)) {
                        (@:privateAccess out23.__expand(0));
                    }
                    b16 = (@:privateAccess out23.b);
                    pos16 = (@:privateAccess out23.pos);
                    @:privateAccess out23.pos = pos16 + 1;
                    b16[pos16] = 128;
                    out24 = __ctx.out;
                    if ((@:privateAccess out24.size) < (@:privateAccess out24.pos) + 4) {
                        (@:privateAccess out24.__expand(0));
                    }
                    (@:privateAccess out24.b).setI32((@:privateAccess out24.pos), var257);
                    @:privateAccess out24.pos += 4;
                }
            }
        }
        var cyBomb2: Int = this.cyBomb;
        if (cyBomb2 >= 0 && cyBomb2 < 128) {
            var out25: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out25.pos) == (@:privateAccess out25.size)) {
                (@:privateAccess out25.__expand(0));
            }
            var b17: hl.Bytes = (@:privateAccess out25.b);
            var pos17: Int = (@:privateAccess out25.pos);
            @:privateAccess out25.pos = pos17 + 1;
            b17[pos17] = cyBomb2;
        } else {
            var out26: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out26.pos) == (@:privateAccess out26.size)) {
                (@:privateAccess out26.__expand(0));
            }
            var b18: hl.Bytes = (@:privateAccess out26.b);
            var pos18: Int = (@:privateAccess out26.pos);
            @:privateAccess out26.pos = pos18 + 1;
            b18[pos18] = 128;
            var out27: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out27.size) < (@:privateAccess out27.pos) + 4) {
                (@:privateAccess out27.__expand(0));
            }
            (@:privateAccess out27.b).setI32((@:privateAccess out27.pos), cyBomb2);
            @:privateAccess out27.pos += 4;
        }
        var numAtkBeforePause2: Int = this.numAtkBeforePause;
        if (numAtkBeforePause2 >= 0 && numAtkBeforePause2 < 128) {
            var out28: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out28.pos) == (@:privateAccess out28.size)) {
                (@:privateAccess out28.__expand(0));
            }
            var b19: hl.Bytes = (@:privateAccess out28.b);
            var pos19: Int = (@:privateAccess out28.pos);
            @:privateAccess out28.pos = pos19 + 1;
            b19[pos19] = numAtkBeforePause2;
        } else {
            var out29: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out29.pos) == (@:privateAccess out29.size)) {
                (@:privateAccess out29.__expand(0));
            }
            var b20: hl.Bytes = (@:privateAccess out29.b);
            var pos20: Int = (@:privateAccess out29.pos);
            @:privateAccess out29.pos = pos20 + 1;
            b20[pos20] = 128;
            var out30: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out30.size) < (@:privateAccess out30.pos) + 4) {
                (@:privateAccess out30.__expand(0));
            }
            (@:privateAccess out30.b).setI32((@:privateAccess out30.pos), numAtkBeforePause2);
            @:privateAccess out30.pos += 4;
        }
        var drinkPhase2: Int = this.drinkPhase;
        if (drinkPhase2 >= 0 && drinkPhase2 < 128) {
            var out31: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out31.pos) == (@:privateAccess out31.size)) {
                (@:privateAccess out31.__expand(0));
            }
            var b21: hl.Bytes = (@:privateAccess out31.b);
            var pos21: Int = (@:privateAccess out31.pos);
            @:privateAccess out31.pos = pos21 + 1;
            b21[pos21] = drinkPhase2;
        } else {
            var out32: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out32.pos) == (@:privateAccess out32.size)) {
                (@:privateAccess out32.__expand(0));
            }
            var b22: hl.Bytes = (@:privateAccess out32.b);
            var pos22: Int = (@:privateAccess out32.pos);
            @:privateAccess out32.pos = pos22 + 1;
            b22[pos22] = 128;
            var out33: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out33.size) < (@:privateAccess out33.pos) + 4) {
                (@:privateAccess out33.__expand(0));
            }
            (@:privateAccess out33.b).setI32((@:privateAccess out33.pos), drinkPhase2);
            @:privateAccess out33.pos += 4;
        }
        var var384: Int = (this.hasDrink ? 1 : 0);
        var out34: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out34.pos) == (@:privateAccess out34.size)) {
            (@:privateAccess out34.__expand(0));
        }
        var b23: hl.Bytes = (@:privateAccess out34.b);
        var pos23: Int = (@:privateAccess out34.pos);
        @:privateAccess out34.pos = pos23 + 1;
        b23[pos23] = var384;
        var curSmallDash2: Int = this.curSmallDash;
        if (curSmallDash2 >= 0 && curSmallDash2 < 128) {
            var out35: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out35.pos) == (@:privateAccess out35.size)) {
                (@:privateAccess out35.__expand(0));
            }
            var b24: hl.Bytes = (@:privateAccess out35.b);
            var pos24: Int = (@:privateAccess out35.pos);
            @:privateAccess out35.pos = pos24 + 1;
            b24[pos24] = curSmallDash2;
        } else {
            var out36: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out36.pos) == (@:privateAccess out36.size)) {
                (@:privateAccess out36.__expand(0));
            }
            var b25: hl.Bytes = (@:privateAccess out36.b);
            var pos25: Int = (@:privateAccess out36.pos);
            @:privateAccess out36.pos = pos25 + 1;
            b25[pos25] = 128;
            var out37: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out37.size) < (@:privateAccess out37.pos) + 4) {
                (@:privateAccess out37.__expand(0));
            }
            (@:privateAccess out37.b).setI32((@:privateAccess out37.pos), curSmallDash2);
            @:privateAccess out37.pos += 4;
        }
        var curLaser2: Int = this.curLaser;
        if (curLaser2 >= 0 && curLaser2 < 128) {
            var out38: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out38.pos) == (@:privateAccess out38.size)) {
                (@:privateAccess out38.__expand(0));
            }
            var b26: hl.Bytes = (@:privateAccess out38.b);
            var pos26: Int = (@:privateAccess out38.pos);
            @:privateAccess out38.pos = pos26 + 1;
            b26[pos26] = curLaser2;
        } else {
            var out39: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out39.pos) == (@:privateAccess out39.size)) {
                (@:privateAccess out39.__expand(0));
            }
            var b27: hl.Bytes = (@:privateAccess out39.b);
            var pos27: Int = (@:privateAccess out39.pos);
            @:privateAccess out39.pos = pos27 + 1;
            b27[pos27] = 128;
            var out40: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out40.size) < (@:privateAccess out40.pos) + 4) {
                (@:privateAccess out40.__expand(0));
            }
            (@:privateAccess out40.b).setI32((@:privateAccess out40.pos), curLaser2);
            @:privateAccess out40.pos += 4;
        }
        var curFW2: Int = this.curFW;
        if (curFW2 >= 0 && curFW2 < 128) {
            var out41: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out41.pos) == (@:privateAccess out41.size)) {
                (@:privateAccess out41.__expand(0));
            }
            var b28: hl.Bytes = (@:privateAccess out41.b);
            var pos28: Int = (@:privateAccess out41.pos);
            @:privateAccess out41.pos = pos28 + 1;
            b28[pos28] = curFW2;
        } else {
            var out42: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out42.pos) == (@:privateAccess out42.size)) {
                (@:privateAccess out42.__expand(0));
            }
            var b29: hl.Bytes = (@:privateAccess out42.b);
            var pos29: Int = (@:privateAccess out42.pos);
            @:privateAccess out42.pos = pos29 + 1;
            b29[pos29] = 128;
            var out43: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out43.size) < (@:privateAccess out43.pos) + 4) {
                (@:privateAccess out43.__expand(0));
            }
            (@:privateAccess out43.b).setI32((@:privateAccess out43.pos), curFW2);
            @:privateAccess out43.pos += 4;
        }
        var curEB2: Int = this.curEB;
        if (curEB2 >= 0 && curEB2 < 128) {
            var out44: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out44.pos) == (@:privateAccess out44.size)) {
                (@:privateAccess out44.__expand(0));
            }
            var b30: hl.Bytes = (@:privateAccess out44.b);
            var pos30: Int = (@:privateAccess out44.pos);
            @:privateAccess out44.pos = pos30 + 1;
            b30[pos30] = curEB2;
        } else {
            var out45: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out45.pos) == (@:privateAccess out45.size)) {
                (@:privateAccess out45.__expand(0));
            }
            var b31: hl.Bytes = (@:privateAccess out45.b);
            var pos31: Int = (@:privateAccess out45.pos);
            @:privateAccess out45.pos = pos31 + 1;
            b31[pos31] = 128;
            var out46: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out46.size) < (@:privateAccess out46.pos) + 4) {
                (@:privateAccess out46.__expand(0));
            }
            (@:privateAccess out46.b).setI32((@:privateAccess out46.pos), curEB2);
            @:privateAccess out46.pos += 4;
        }
        var randomSay2: Array<String> = cast this.randomSay;
        if (randomSay2 == null) {
            var out47: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out47.pos) == (@:privateAccess out47.size)) {
                (@:privateAccess out47.__expand(0));
            }
            var b32: hl.Bytes = (@:privateAccess out47.b);
            var pos32: Int = (@:privateAccess out47.pos);
            @:privateAccess out47.pos = pos32 + 1;
            b32[pos32] = 0;
        } else {
            var var528: Int = randomSay2.length + 1;
            if (var528 >= 0 && var528 < 128) {
                out48 = __ctx.out;
                if ((@:privateAccess out48.pos) == (@:privateAccess out48.size)) {
                    (@:privateAccess out48.__expand(0));
                }
                b33 = (@:privateAccess out48.b);
                pos33 = (@:privateAccess out48.pos);
                @:privateAccess out48.pos = pos33 + 1;
                b33[pos33] = var528;
            } else {
                out49 = __ctx.out;
                if ((@:privateAccess out49.pos) == (@:privateAccess out49.size)) {
                    (@:privateAccess out49.__expand(0));
                }
                b34 = (@:privateAccess out49.b);
                pos34 = (@:privateAccess out49.pos);
                @:privateAccess out49.pos = pos34 + 1;
                b34[pos34] = 128;
                out50 = __ctx.out;
                if ((@:privateAccess out50.size) < (@:privateAccess out50.pos) + 4) {
                    (@:privateAccess out50.__expand(0));
                }
                (@:privateAccess out50.b).setI32((@:privateAccess out50.pos), var528);
                @:privateAccess out50.pos += 4;
            }
            for (var18 in randomSay2) {
                if (var18 == null) {
                    out51 = __ctx.out;
                    if ((@:privateAccess out51.pos) == (@:privateAccess out51.size)) {
                        (@:privateAccess out51.__expand(0));
                    }
                    b35 = (@:privateAccess out51.b);
                    pos35 = (@:privateAccess out51.pos);
                    @:privateAccess out51.pos = pos35 + 1;
                    b35[pos35] = 0;
                } else {
                    ofString2 = haxe.io.Bytes.ofString(var18, null);
                    var573 = ofString2.length + 1;
                    if (var573 >= 0 && var573 < 128) {
                        out52 = __ctx.out;
                        if ((@:privateAccess out52.pos) == (@:privateAccess out52.size)) {
                            (@:privateAccess out52.__expand(0));
                        }
                        b36 = (@:privateAccess out52.b);
                        pos36 = (@:privateAccess out52.pos);
                        @:privateAccess out52.pos = pos36 + 1;
                        b36[pos36] = var573;
                    } else {
                        out53 = __ctx.out;
                        if ((@:privateAccess out53.pos) == (@:privateAccess out53.size)) {
                            (@:privateAccess out53.__expand(0));
                        }
                        b37 = (@:privateAccess out53.b);
                        pos37 = (@:privateAccess out53.pos);
                        @:privateAccess out53.pos = pos37 + 1;
                        b37[pos37] = 128;
                        out54 = __ctx.out;
                        if ((@:privateAccess out54.size) < (@:privateAccess out54.pos) + 4) {
                            (@:privateAccess out54.__expand(0));
                        }
                        (@:privateAccess out54.b).setI32((@:privateAccess out54.pos), var573);
                        @:privateAccess out54.pos += 4;
                    }
                    (@:privateAccess __ctx.out.__add((@:privateAccess ofString2.b), 0, ofString2.length));
                }
            }
        }
        var currentSay2: Int = this.currentSay;
        if (currentSay2 >= 0 && currentSay2 < 128) {
            var out55: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out55.pos) == (@:privateAccess out55.size)) {
                (@:privateAccess out55.__expand(0));
            }
            var b38: hl.Bytes = (@:privateAccess out55.b);
            var pos38: Int = (@:privateAccess out55.pos);
            @:privateAccess out55.pos = pos38 + 1;
            b38[pos38] = currentSay2;
        } else {
            var out56: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out56.pos) == (@:privateAccess out56.size)) {
                (@:privateAccess out56.__expand(0));
            }
            var b39: hl.Bytes = (@:privateAccess out56.b);
            var pos39: Int = (@:privateAccess out56.pos);
            @:privateAccess out56.pos = pos39 + 1;
            b39[pos39] = 128;
            var out57: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out57.size) < (@:privateAccess out57.pos) + 4) {
                (@:privateAccess out57.__expand(0));
            }
            (@:privateAccess out57.b).setI32((@:privateAccess out57.pos), currentSay2);
            @:privateAccess out57.pos += 4;
        }
        var arSBAngle2: Array<Float> = this.arSBAngle;
        if (arSBAngle2 == null) {
            var out58: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out58.pos) == (@:privateAccess out58.size)) {
                (@:privateAccess out58.__expand(0));
            }
            var b40: hl.Bytes = (@:privateAccess out58.b);
            var pos40: Int = (@:privateAccess out58.pos);
            @:privateAccess out58.pos = pos40 + 1;
            b40[pos40] = 0;
        } else {
            var var650: Int = arSBAngle2.length + 1;
            if (var650 >= 0 && var650 < 128) {
                out59 = __ctx.out;
                if ((@:privateAccess out59.pos) == (@:privateAccess out59.size)) {
                    (@:privateAccess out59.__expand(0));
                }
                b41 = (@:privateAccess out59.b);
                pos41 = (@:privateAccess out59.pos);
                @:privateAccess out59.pos = pos41 + 1;
                b41[pos41] = var650;
            } else {
                out60 = __ctx.out;
                if ((@:privateAccess out60.pos) == (@:privateAccess out60.size)) {
                    (@:privateAccess out60.__expand(0));
                }
                b42 = (@:privateAccess out60.b);
                pos42 = (@:privateAccess out60.pos);
                @:privateAccess out60.pos = pos42 + 1;
                b42[pos42] = 128;
                out61 = __ctx.out;
                if ((@:privateAccess out61.size) < (@:privateAccess out61.pos) + 4) {
                    (@:privateAccess out61.__expand(0));
                }
                (@:privateAccess out61.b).setI32((@:privateAccess out61.pos), var650);
                @:privateAccess out61.pos += 4;
            }
            for (var684 in arSBAngle2) {
                out62 = __ctx.out;
                pos43 = (@:privateAccess out62.pos);
                if ((@:privateAccess out62.size) < (@:privateAccess out62.pos) + 4) {
                    (@:privateAccess out62.__expand(0));
                }
                pos44 = (@:privateAccess out62.pos);
                if ((@:privateAccess out62.pos) & 3 == 0) {
                    (@:privateAccess out62.b).setF32((@:privateAccess out62.pos), var684);
                } else {
                    bytesAlignBuffer3 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                    bytesAlignBuffer3.setF32(0, var684);
                    ((@:privateAccess out62.b)).blit((@:privateAccess out62.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                }
                pos45 = (@:privateAccess out62.pos);
                @:privateAccess out62.pos += 4;
            }
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("mode");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PEnum("en.mob.boss.BCMode"));
        schema.fieldsNames.push("lastMode");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PEnum("en.mob.boss.BCMode"));
        schema.fieldsNames.push("phase");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("phaseTimer");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("initialTimer");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("stepPhase1");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("stepPhase2");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("stepPhase3");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("isSafe");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("hasBeenInterrupted");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("cxsBomb");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PInt : Dynamic)));
        schema.fieldsNames.push("cyBomb");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("numAtkBeforePause");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("drinkPhase");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("hasDrink");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("curSmallDash");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("curLaser");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("curFW");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("curEB");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("randomSay");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PString : Dynamic)));
        schema.fieldsNames.push("currentSay");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("arSBAngle");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PFloat : Dynamic)));
        schema.isFinal = hxbit.Serializer.isClassFinal(en.mob.boss.Collector.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.spinSpeed = 0.0;
        this.arMobLevel1 = ([["Zombie", "Archer", "Shield"], ["Runner", "SpikedSatyr", "Grenader"], ["Runner", "Archer", "Grenader"]] : Array<Array<String>>);
        this.arMobLevel2 = ([["AxeThrower", null, "Mage360"], ["Lancer", null, "Lancer"], ["Arbiter", null, "Arbiter"]] : Array<Array<String>>);
        this.arMobLevel3 = ([[null, "Golem", null], [null, "LeapingDuelyst", null], [null, "CastleKnight", null], [null, "Comboter", null]] : Array<Array<String>>);
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        var var17: Array<Int>;
        var input9: haxe.io.Bytes;
        var inPos3: Int;
        var var21: Int;
        var e02: Int;
        var var26: Array<String>;
        var input19: haxe.io.Bytes;
        var inPos4: Int;
        var var31: Int;
        var var239: Int;
        var e0: String;
        var var36: Array<Float>;
        var e01: Float;
        super.unserialize(__ctx);
        var __e: en.mob.boss.BCMode = hxbit.enumSer.Macros.En_mob_boss_BCMode.doUnserialize(__ctx);
        this.mode = __e;
        __e = hxbit.enumSer.Macros.En_mob_boss_BCMode.doUnserialize(__ctx);
        this.lastMode = __e;
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var6: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var38: Int = input2.get(inPos2);
        if (var38 == 128) {
            var38 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.phase = var38;
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.phaseTimer = float;
        var float2: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.initialTimer = float2;
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos5: Int = __ctx.inPos;
        var var57: Int = inPos5;
        __ctx.inPos = inPos5 + 1;
        var var59: Int = input3.get(inPos5);
        if (var59 == 128) {
            var59 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.stepPhase1 = var59;
        var input4: haxe.io.Bytes = __ctx.input;
        var inPos6: Int = __ctx.inPos;
        var var68: Int = inPos6;
        __ctx.inPos = inPos6 + 1;
        var var70: Int = input4.get(inPos6);
        if (var70 == 128) {
            var70 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.stepPhase2 = var70;
        var input5: haxe.io.Bytes = __ctx.input;
        var inPos7: Int = __ctx.inPos;
        var var79: Int = inPos7;
        __ctx.inPos = inPos7 + 1;
        var var81: Int = input5.get(inPos7);
        if (var81 == 128) {
            var81 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.stepPhase3 = var81;
        var input6: haxe.io.Bytes = __ctx.input;
        var inPos8: Int = __ctx.inPos;
        __ctx.inPos = inPos8 + 1;
        this.isSafe = input6.get(inPos8) != 0;
        var input7: haxe.io.Bytes = __ctx.input;
        var inPos9: Int = __ctx.inPos;
        __ctx.inPos = inPos9 + 1;
        this.hasBeenInterrupted = input7.get(inPos9) != 0;
        var input8: haxe.io.Bytes = __ctx.input;
        var inPos10: Int = __ctx.inPos;
        var var103: Int = inPos10;
        __ctx.inPos = inPos10 + 1;
        var var105: Int = input8.get(inPos10);
        if (var105 == 128) {
            var105 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var105 == 0) {
            var17 = null;
        } else {
            var17 = ([] : Array<Int>);
            var var118: Int = var105 - 1;
            for (var19 in 0...var118) {
                input9 = __ctx.input;
                inPos3 = __ctx.inPos;
                var21 = inPos3;
                __ctx.inPos = inPos3 + 1;
                e02 = input9.get(inPos3);
                if (e02 == 128) {
                    e02 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                var17[var19] = e02;
            }
        }
        this.cxsBomb = var17;
        var input10: haxe.io.Bytes = __ctx.input;
        var inPos11: Int = __ctx.inPos;
        var var132: Int = inPos11;
        __ctx.inPos = inPos11 + 1;
        var var134: Int = input10.get(inPos11);
        if (var134 == 128) {
            var134 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.cyBomb = var134;
        var input11: haxe.io.Bytes = __ctx.input;
        var inPos12: Int = __ctx.inPos;
        var var144: Int = inPos12;
        __ctx.inPos = inPos12 + 1;
        var var146: Int = input11.get(inPos12);
        if (var146 == 128) {
            var146 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.numAtkBeforePause = var146;
        var input12: haxe.io.Bytes = __ctx.input;
        var inPos13: Int = __ctx.inPos;
        var var156: Int = inPos13;
        __ctx.inPos = inPos13 + 1;
        var var158: Int = input12.get(inPos13);
        if (var158 == 128) {
            var158 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.drinkPhase = var158;
        var input13: haxe.io.Bytes = __ctx.input;
        var inPos14: Int = __ctx.inPos;
        __ctx.inPos = inPos14 + 1;
        this.hasDrink = input13.get(inPos14) != 0;
        var input14: haxe.io.Bytes = __ctx.input;
        var inPos15: Int = __ctx.inPos;
        var var175: Int = inPos15;
        __ctx.inPos = inPos15 + 1;
        var var177: Int = input14.get(inPos15);
        if (var177 == 128) {
            var177 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.curSmallDash = var177;
        var input15: haxe.io.Bytes = __ctx.input;
        var inPos16: Int = __ctx.inPos;
        var var187: Int = inPos16;
        __ctx.inPos = inPos16 + 1;
        var var189: Int = input15.get(inPos16);
        if (var189 == 128) {
            var189 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.curLaser = var189;
        var input16: haxe.io.Bytes = __ctx.input;
        var inPos17: Int = __ctx.inPos;
        var var199: Int = inPos17;
        __ctx.inPos = inPos17 + 1;
        var var201: Int = input16.get(inPos17);
        if (var201 == 128) {
            var201 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.curFW = var201;
        var input17: haxe.io.Bytes = __ctx.input;
        var inPos18: Int = __ctx.inPos;
        var var211: Int = inPos18;
        __ctx.inPos = inPos18 + 1;
        var var213: Int = input17.get(inPos18);
        if (var213 == 128) {
            var213 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.curEB = var213;
        var input18: haxe.io.Bytes = __ctx.input;
        var inPos19: Int = __ctx.inPos;
        var var222: Int = inPos19;
        __ctx.inPos = inPos19 + 1;
        var var224: Int = input18.get(inPos19);
        if (var224 == 128) {
            var224 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var224 == 0) {
            var26 = null;
        } else {
            var26 = ([] : Array<String>);
            var var236: Int = var224 - 1;
            for (var29 in 0...var236) {
                input19 = __ctx.input;
                inPos4 = __ctx.inPos;
                var31 = inPos4;
                __ctx.inPos = inPos4 + 1;
                var239 = input19.get(inPos4);
                if (var239 == 128) {
                    var239 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                if (var239 == 0) {
                    e0 = null;
                } else {
                    e0 = __ctx.input.getString(__ctx.inPos, var239 - 1, null);
                    __ctx.inPos += var239 - 1;
                }
                var26[var29] = e0;
            }
        }
        this.randomSay = var26;
        var input20: haxe.io.Bytes = __ctx.input;
        var inPos20: Int = __ctx.inPos;
        var var256: Int = inPos20;
        __ctx.inPos = inPos20 + 1;
        var var258: Int = input20.get(inPos20);
        if (var258 == 128) {
            var258 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.currentSay = var258;
        var input21: haxe.io.Bytes = __ctx.input;
        var inPos21: Int = __ctx.inPos;
        var var268: Int = inPos21;
        __ctx.inPos = inPos21 + 1;
        var var270: Int = input21.get(inPos21);
        if (var270 == 128) {
            var270 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var270 == 0) {
            var36 = null;
        } else {
            var36 = ([] : Array<Float>);
            var var286: Int = var270 - 1;
            for (var287 in 0...var286) {
                e01 = __ctx.input.getFloat(__ctx.inPos);
                __ctx.inPos += 4;
                var36[var287] = e01;
            }
        }
        this.arSBAngle = var36;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.boss.Collector.__eclids;
    }

    public static function __anon_6276(var0: (Void -> Dynamic)): Float {
        return cast(var0(), Float);
    }

    public static function __anon_6278(var0: ((Dynamic) -> Void), var1: Float): Void {
        var0(var1);
    }

    public static function __anon_29089(arg0: __ClosureCtx_14545, inf: Float): Void {
        var cdInst: tool.Cooldown.CdInst;
        var cd2: tool.Cooldown = (switch (arg0) { case __ClosureCtx_14545.Ctx(__param, _): __param; }).cd;
        var var5: Float = cast((switch (arg0) { case __ClosureCtx_14545.Ctx(_, __param): __param; }).props.duration, Float) + 0.01;
        var5 *= (switch (arg0) { case __ClosureCtx_14545.Ctx(__param, _): __param; }).cd.baseFps;
        var var33: Float = Math.ffloor(var5 * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(25165824);
        if (get2 == null || var33 >= get2.frames || !false) {
            if (var33 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var33;
                } else {
                    cdInst = new tool.Cooldown.CdInst(25165824, var33);
                    cd2.fastCheck.set(25165824, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        var get3: tool.Cooldown.CdInst = (switch (arg0) { case __ClosureCtx_14545.Ctx(__param, _): __param; }).cd.fastCheck.get(25165824);
        var var50: en.mob.boss.Collector = (switch (arg0) { case __ClosureCtx_14545.Ctx(__param, _): __param; });
        if (get3 == null) {
            var5 = 0.0;
        } else {
            var5 = get3.frames;
        }
        var5 /= (switch (arg0) { case __ClosureCtx_14545.Ctx(__param, _): __param; }).cd.baseFps;
        var50.setAffectS(6, var5, 0.0, null);
        var get4: tool.Cooldown.CdInst = (switch (arg0) { case __ClosureCtx_14545.Ctx(__param, _): __param; }).cd.fastCheck.get(25165824);
        var var60: en.mob.boss.Collector = (switch (arg0) { case __ClosureCtx_14545.Ctx(__param, _): __param; });
        if (get4 == null) {
            var5 = 0.0;
        } else {
            var5 = get4.frames;
        }
        var5 /= (switch (arg0) { case __ClosureCtx_14545.Ctx(__param, _): __param; }).cd.baseFps;
        var5 += 0.2;
        var60.lockAiS(var5);
        (switch (arg0) { case __ClosureCtx_14545.Ctx(__param, _): __param; }).spinSkill.playReleaseSfx(1.0, () -> (switch (arg0) { case __ClosureCtx_14545.Ctx(__param, _): __param; }).cd.fastCheck.exists(25165824), true, 0.1, null);
        (switch (arg0) { case __ClosureCtx_14545.Ctx(__param, _): __param; }).spr.get_anim().stopWithStateAnims();
    }

    public static function __anon_29118(arg0: __ClosureCtx_14543, eb: Float): Void {
        var var5: en.mob.boss.collector.CollectorEnergyBall = (switch (arg0) { case __ClosureCtx_14543.Ctx(_, __param): __param; })[0];
        (switch (arg0) { case __ClosureCtx_14543.Ctx(_, __param): __param; })[0].sprScaleY = eb;
        var5.sprScaleX = eb;
        var var22: Float = (switch (arg0) { case __ClosureCtx_14543.Ctx(__param, _): __param; }).get_headX() - 30.0 * (switch (arg0) { case __ClosureCtx_14543.Ctx(__param, _): __param; }).dir;
        var var26: Float = (switch (arg0) { case __ClosureCtx_14543.Ctx(__param, _): __param; }).get_headY() - 72.0;
        (switch (arg0) { case __ClosureCtx_14543.Ctx(_, __param): __param; })[0].setPosPixel(var22, var26);
    }

    public static function __anon_29137(isInCinem: __ClosureCtx_14560): Void {
        if (!(switch (isInCinem) { case __ClosureCtx_14560.Ctx(__param, _): __param; })) {
            (switch (isInCinem) { case __ClosureCtx_14560.Ctx(_, __param): __param; })._level.viewport.track((switch (isInCinem) { case __ClosureCtx_14560.Ctx(_, __param): __param; })._level.game.hero, false);
        }
        (switch (isInCinem) { case __ClosureCtx_14560.Ctx(_, __param): __param; }).set_sprAlpha(1.0);
        (switch (isInCinem) { case __ClosureCtx_14560.Ctx(_, __param): __param; })._level.game.hero.set_sprAlpha(1.0);
    }

    public static function __anon_29147(temp: __ClosureCtx_14560): Void {
        var var7: Null<Float>;
        var var1: en.mob.boss.Collector = (switch (temp) { case __ClosureCtx_14560.Ctx(_, __param): __param; });
        var var3: en.mob.boss.Collector = (switch (temp) { case __ClosureCtx_14560.Ctx(_, __param): __param; });
        var var26: Int = (switch (temp) { case __ClosureCtx_14560.Ctx(_, __param): __param; }).maxLife - (switch (temp) { case __ClosureCtx_14560.Ctx(_, __param): __param; }).life;
        if ((switch (temp) { case __ClosureCtx_14560.Ctx(__param, _): __param; })) {
            var7 = cast 5;
        } else {
            var7 = cast 2;
        }
        var1.powerHeal = new pow.Heal(var3, var26, var7, null);
        (switch (temp) { case __ClosureCtx_14560.Ctx(_, __param): __param; })._level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_collector_potion_drink_loop.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null).holdWhile(() -> (switch (temp) { case __ClosureCtx_14560.Ctx(_, __param): __param; }).cd.fastCheck.exists(29360128), true, 0.25, null);
        (switch (temp) { case __ClosureCtx_14560.Ctx(_, __param): __param; }).powerHeal.onFinish = () -> (switch (temp) { case __ClosureCtx_14560.Ctx(_, __param): __param; }).endDrinkPhase();
    }

    public static function __anon_29153(mobs: __ClosureCtx_14574): Void {
        var var13: LevelMap;
        var var15: User;
        var var25: (Void -> Float);
        var var27: ((Float) -> Void);
        var var5: String = (switch (mobs) { case __ClosureCtx_14574.Ctx(__param, _, _): __param; })[1];
        var var8: pr.Level = (switch (mobs) { case __ClosureCtx_14574.Ctx(_, __param, _): __param; })._level;
        var cx2: Int = (switch (mobs) { case __ClosureCtx_14574.Ctx(_, _, __param): __param; }).cx;
        var cy2: Int = (switch (mobs) { case __ClosureCtx_14574.Ctx(_, _, __param): __param; }).cy;
        if ((switch (mobs) { case __ClosureCtx_14574.Ctx(_, __param, _): __param; })._level == null) {
            var13 = null;
        } else {
            var13 = (switch (mobs) { case __ClosureCtx_14574.Ctx(_, __param, _): __param; })._level.map;
        }
        var id2: String = var13.id;
        if ((switch (mobs) { case __ClosureCtx_14574.Ctx(_, __param, _): __param; })._level == null) {
            var15 = null;
        } else {
            var15 = (switch (mobs) { case __ClosureCtx_14574.Ctx(_, __param, _): __param; })._level.game.user;
        }
        var m: en.Mob = en.Mob.create(var5, var8, cx2, cy2, Cdb.getMobTier(id2, var15.br_numActivated()));
        m.spr.alpha = m.set_sprAlpha(0.0);
        m.lockAiS(1.0);
        var tw2: Tweenie = (switch (mobs) { case __ClosureCtx_14574.Ctx(_, __param, _): __param; }).tw;
        var var24: (Void -> Dynamic) = () -> m.sprAlpha;
        if (var24 == null) {
            var25 = null;
        } else {
            var25 = () -> cast(var24(), Float);
        }
        var var26: ((Dynamic) -> Void) = (_setV) -> m.set_sprAlpha(cast(_setV, Float));
        var27 = var26;
        var _tween: Tween = Tweenie.inlineL357(tw2, var25, var27, cast 0, 1.0, 250.0);
        (switch (mobs) { case __ClosureCtx_14574.Ctx(_, __param, _): __param; }).unlockAi();
    }

    public static function __anon_29156(mobs: __ClosureCtx_14574): Void {
        var var13: LevelMap;
        var var15: User;
        var var25: (Void -> Float);
        var var27: ((Float) -> Void);
        var var5: String = (switch (mobs) { case __ClosureCtx_14574.Ctx(__param, _, _): __param; })[2];
        var var8: pr.Level = (switch (mobs) { case __ClosureCtx_14574.Ctx(_, __param, _): __param; })._level;
        var cx2: Int = (switch (mobs) { case __ClosureCtx_14574.Ctx(_, _, __param): __param; }).cx;
        var cy2: Int = (switch (mobs) { case __ClosureCtx_14574.Ctx(_, _, __param): __param; }).cy;
        if ((switch (mobs) { case __ClosureCtx_14574.Ctx(_, __param, _): __param; })._level == null) {
            var13 = null;
        } else {
            var13 = (switch (mobs) { case __ClosureCtx_14574.Ctx(_, __param, _): __param; })._level.map;
        }
        var id2: String = var13.id;
        if ((switch (mobs) { case __ClosureCtx_14574.Ctx(_, __param, _): __param; })._level == null) {
            var15 = null;
        } else {
            var15 = (switch (mobs) { case __ClosureCtx_14574.Ctx(_, __param, _): __param; })._level.game.user;
        }
        var m: en.Mob = en.Mob.create(var5, var8, cx2, cy2, Cdb.getMobTier(id2, var15.br_numActivated()));
        m.spr.alpha = m.set_sprAlpha(0.0);
        m.lockAiS(1.0);
        var tw2: Tweenie = (switch (mobs) { case __ClosureCtx_14574.Ctx(_, __param, _): __param; }).tw;
        var var24: (Void -> Dynamic) = () -> m.sprAlpha;
        if (var24 == null) {
            var25 = null;
        } else {
            var25 = () -> cast(var24(), Float);
        }
        var var26: ((Dynamic) -> Void) = (_setV) -> m.set_sprAlpha(cast(_setV, Float));
        var27 = var26;
        var _tween: Tween = Tweenie.inlineL357(tw2, var25, var27, cast 0, 1.0, 250.0);
        (switch (mobs) { case __ClosureCtx_14574.Ctx(_, __param, _): __param; }).unlockAi();
    }
}
