// This file has been completely decompiled.
package en.mob.boss;

import achievements.EAchievement;
import tool.skill.OldSkill;
import level.LevelMap;
import level.LevelTypes.Marker;
import level.Platform;
import level.Room;
import ui.HUD;
import level.disp.TopClockTower;
import libs.RandDeck;
import libs.data.GetText;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;

enum __ClosureCtx_15191 {
    Ctx(arg0: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }, arg1: Array<Float>, arg2: en.mob.boss.TimeKeeper);
}

enum __ClosureCtx_15196 {
    Ctx(arg0: en.mob.boss.TimeKeeper, arg1: Array<Dynamic>);
}

enum __ClosureCtx_15198 {
    Ctx(arg0: en.mob.boss.TimeKeeper, arg1: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; });
}

enum __ClosureCtx_15205 {
    Ctx(arg0: en.mob.boss.TimeKeeper, arg1: Array<Float>);
}

enum __ClosureCtx_15213 {
    Ctx(arg0: Platform, arg1: Int, arg2: en.mob.boss.TimeKeeper);
}

class TimeKeeper extends en.mob.Boss implements en.interfaces.BossRushEntity {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.boss.TimeKeeper);
    public static var __eclids: Array<Int> = [50113, 44161, 32068, 38538];

    public var resistRoot: Float;
    public var resistStun: Float;
    public var shortRangeMax: Int;
    public var midRangeMin: Int;
    public var midRangeMax: Int;
    public var longRangeMin: Int;
    public var rangeHook: Int;
    public var dangerRange: Int;
    public var checkIsDanger: Int;
    public var hook: tool.HookChainTimeKeeper;
    public var onions: Array<HSprite>;
    public var radiusSwords: Array<RadiusSword>;
    public var timeBeforeDanger: Float;
    public var isInDanger: Bool;
    public var fxHook: HSprite;
    public var battleVoices: RandDeck;
    public var isBeaten: Bool;
    public var bossRushModifiers: { var cdMod: Float; var enabled: Bool; var heal: Float; var lockMod: Float; };
    public var frontArea: tool.Area;
    public var frontAttk: OldSkill;
    public var nFrontAttk: Int;
    public var curFrontAttk: Null<Int>;
    public var hookAttack: OldSkill;
    public var bigFrontAttk: OldSkill;
    public var smokeBombAttk: OldSkill;
    public var symFrontArea: tool.Area;
    public var needLevelUp: Bool;
    public var levelUpRadiusArea: tool.Area;
    public var levelUpRadiusAttk: OldSkill;
    public var isDashing: Bool;
    public var dashHitArea: tool.Area;
    public var dashAttk: OldSkill;
    public var nDashAttk: Int;
    public var curDashAttk: Int;
    public var shurikenShootAttk: OldSkill;
    public var nShurikenAttk: Int;
    public var curShurikenAttk: Int;
    public var prevName: String;
    public var px: Float;
    public var py: Float;
    public var shuLaunch: HSprite;
    public var prevSprX: Float;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        this.prevSprX = 0.0;
        this.prevName = "";
        this.checkIsDanger = 6;
        this.dangerRange = 4;
        this.rangeHook = 30;
        this.longRangeMin = 16;
        this.midRangeMax = 13;
        this.midRangeMin = 7;
        this.shortRangeMax = 4;
        this.resistStun = 0.8;
        this.resistRoot = 0.6;
        super(lvl, x, y, "TimeKeeper", dmgTier, lifeTier);
        this.hei = 72.0;
        this.radius = 26.400000000000002;
        super.setAffectResist(15, this.resistRoot);
        super.setAffectResist(23, 0.5);
        super.setAffectResist(46, 0.5);
        super.setAffectResist(133, 0.8);
        super.setAffectResist(8, this.resistStun);
        super.setAffectResist(89, 0.35);
        super.setAffectResist(90, 0.35);
        super.setAffectResist(88, 0.35);
        super.setAffectResist(91, 0.35);
        this.isInDanger = false;
        this.timeBeforeDanger = 0.0;
        this.offsetCamY = -50;
        this.isBeaten = false;
        this.bossRushModifiers = { enabled: false, cdMod: 1.0, lockMod: 1.0, heal: 0.0 };
        if (pr.Game.ME.user.br_numActivated() >= 1) {
            this.bossLevel = 2;
            super.initLife(this.maxLife * 0.8, null);
        }
    }

    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.boss.TimeKeeper {
        var e: en.mob.boss.TimeKeeper = new en.mob.boss.TimeKeeper(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public override function init(): Void {
        var cdInst: tool.Cooldown.CdInst;
        super.init();
        this.curFrontAttk = 0;
        var cd2: tool.Cooldown = this.cd;
        var var31: Float = Math.ffloor(99999.0 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(171966464);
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
                    cdInst = new tool.Cooldown.CdInst(171966464, var31);
                    cd2.fastCheck.set(171966464, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        this.needLevelUp = false;
        this.isDashing = false;
        this.animationTracks = Assets.getAnimationTracks(hxd.Res.get_loader().loadCache("atlas/timeKeeper_tracks.json", hxd.res.Resource));
        this.levelUpSteps.push(cast { curLB: 1, lifeStep: 0.8, cond: null });
        this.levelUpSteps.push(cast { curLB: 2, lifeStep: 0.5, cond: function(): Bool {
        var var2: Float;
        var cdInst: Float;
        var var18: Float;
        var var31: Float;
        var arg0NemesisTarget: Entity = this.nemesisTarget;
        if (arg0NemesisTarget == null) {
            var2 = 99999.0;
        } else {
            if (arg0NemesisTarget == null) {
                cdInst = 99999.0;
            } else {
                var18 = this.cx + this.xr - (arg0NemesisTarget.cx + arg0NemesisTarget.xr);
                var31 = this.cy + this.yr - 0.020833333333333332 * this.hei - (arg0NemesisTarget.cy + arg0NemesisTarget.yr - 0.020833333333333332 * arg0NemesisTarget.hei);
                cdInst = var18 * var18 + var31 * var31;
            }
            var2 = Math.sqrt(cdInst);
        }
        return var2 > 10.0;
    } });
        this.defeatAchievement = EAchievement.FIGHT_BEAT_BERSERK;
        this.defeatFlawlessAchievement = EAchievement.FIGHT_BEAT_BERSERK_NODAMAGE;
        if (pr.Game.ME.isBossRush()) {
            pr.Game.ME.bossRush.registerBoss(this);
        }
    }

    public override function initSpeechDeck(): Void {
        this.speechSfxDeck = new RandDeck(null);
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_lady1.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_lady2.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_lady3.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_lady4.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_lady5.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_lady6.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_lady7.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_lady8.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.shuffle();
        this.battleVoices = new RandDeck(null);
        this.battleVoices.push((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_berserk_voice1.wav", hxd.res.Sound) : hxd.res.Sound));
        this.battleVoices.push((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_berserk_voice2.wav", hxd.res.Sound) : hxd.res.Sound));
        this.battleVoices.shuffle();
    }

    public override function setReady(): Void {
        var var14: Room;
        var var15: LevelMap;
        var var16: Room;
        var var35: LevelMap;
        super.setReady();
        this.curFrontAttk = null;
        this.initSkills();
        this.onBossLevelUp();
        if (this.bossLevel == 1) {
            this.initSkills();
            for (s in this.oldSkills) {
                s.startCooldown(null);
            }
        }
        for (var13 in (cast this._level.entitiesByClass.get(8781) : Array<en.FocusEntity>)) {
            if (var13._level == null) {
                var14 = null;
            } else {
                if (var13._level == null) {
                    var15 = null;
                } else {
                    var15 = var13._level.map;
                }
                var14 = var15.getRoomAt(var13.cx, var13.cy);
            }
            if (this._level == null) {
                var16 = null;
            } else {
                if (this._level == null) {
                    var35 = null;
                } else {
                    var35 = this._level.map;
                }
                var16 = var35.getRoomAt(this.cx, this.cy);
            }
            if (var14 == var16) {
                var13.isActive = false;
            }
        }
    }

    public override function onAffectChange(x: Int, isActive: Bool): Void {
        super.onAffectChange(x, isActive);
        if (x == 23 && this.fxHook != null) {
            this.fxHook.set_visible(!isActive);
        }
        if (x == 9) {
            if (isActive) {
                this.spr.get_anim().pauseCurrentAnim();
            } else {
                this.spr.get_anim().resumeCurrentAnim();
            }
        }
    }

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/timeKeeper.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/timeKeeper0_n.png", hxd.res.Image) : hxd.res.Image)));
        super.setColorMap("timeKeeper", "default", null);
        this.spr.get_anim().registerStateAnim("stun", 10, null, function(): Bool {
        var var9: Array<Dynamic>;
        if (!this.isBeaten) {
            var9 = this.affects[8];
        } else {
            return true;
        }
        return var9.length > 0 && this.getHighestAffectDurationS(8) > 0.15;
    }, true, null);
        this.spr.get_anim().registerStateAnim("walk", 2, cast 1, function(): Bool {
        var get2: LevelMap;
        var var29: LevelMap;
        var arg0Cx: Int;
        var var31: Int;
        var arg0Yr: Float;
        var var8: LevelMap;
        var groundYr: Float;
        var var18: Bool;
        var var54: LevelMap;
        var var56: Int;
        var var57: Int;
        var var23: Bool;
        if (this._level != null) {
            if (this._level == null) {
                get2 = null;
            } else {
                get2 = this._level.map;
            }
            if (get2 != null) {
                if (this._level == null) {
                    var29 = null;
                } else {
                    var29 = this._level.map;
                }
                arg0Cx = this.cx;
                var31 = this.cy + 1;
                if (arg0Cx < 0 || arg0Cx >= var29.wid || var31 < 0 || var31 >= var29.hei || var29.collisions[arg0Cx + var31 * var29.wid] & 1 != 0) {
                    arg0Yr = this.yr;
                    if (this._level == null) {
                        var8 = null;
                    } else {
                        var8 = this._level.map;
                    }
                    groundYr = var8.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (arg0Yr >= groundYr && this.dy == 0.0) {
                        var18 = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var54 = null;
                            } else {
                                var54 = this._level.map;
                            }
                            var56 = this.cx;
                            var57 = this.cy;
                            var18 = var56 >= 0 && var56 < var54.wid && var57 >= 0 && var57 < var54.hei && var54.collisions[var56 + var57 * var54.wid] & 512 != 0;
                        } else {
                            var18 = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var54 = null;
                        } else {
                            var54 = this._level.map;
                        }
                        var56 = this.cx;
                        var57 = this.cy;
                        var18 = var56 >= 0 && var56 < var54.wid && var57 >= 0 && var57 < var54.hei && var54.collisions[var56 + var57 * var54.wid] & 512 != 0;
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
        if (var18 && this.cd.fastCheck.exists(1761607680)) {
            var arg0Dx: Float = this.dx;
            var23 = (arg0Dx < 0.0 ? -arg0Dx : arg0Dx) >= 0.03;
        } else {
            var23 = false;
        }
        if (var23 && !this.isUnconscious() && !this.moveBlocked()) {
            if (this.aiLocked()) {
                return this._level.game.hasCinematic();
            }
            return true;
        }
        return false;
    }, true, null);
        this.spr.get_anim().registerStateAnim("run", 1, cast 1, function(): Bool {
        var get2: LevelMap;
        var var27: LevelMap;
        var arg0Cx: Int;
        var var29: Int;
        var arg0Yr: Float;
        var var8: LevelMap;
        var groundYr: Float;
        var var18: Bool;
        var var52: LevelMap;
        var var54: Int;
        var var55: Int;
        var var21: Bool;
        if (this._level != null) {
            if (this._level == null) {
                get2 = null;
            } else {
                get2 = this._level.map;
            }
            if (get2 != null) {
                if (this._level == null) {
                    var27 = null;
                } else {
                    var27 = this._level.map;
                }
                arg0Cx = this.cx;
                var29 = this.cy + 1;
                if (arg0Cx < 0 || arg0Cx >= var27.wid || var29 < 0 || var29 >= var27.hei || var27.collisions[arg0Cx + var29 * var27.wid] & 1 != 0) {
                    arg0Yr = this.yr;
                    if (this._level == null) {
                        var8 = null;
                    } else {
                        var8 = this._level.map;
                    }
                    groundYr = var8.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (arg0Yr >= groundYr && this.dy == 0.0) {
                        var18 = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var52 = null;
                            } else {
                                var52 = this._level.map;
                            }
                            var54 = this.cx;
                            var55 = this.cy;
                            var18 = var54 >= 0 && var54 < var52.wid && var55 >= 0 && var55 < var52.hei && var52.collisions[var54 + var55 * var52.wid] & 512 != 0;
                        } else {
                            var18 = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var52 = null;
                        } else {
                            var52 = this._level.map;
                        }
                        var54 = this.cx;
                        var55 = this.cy;
                        var18 = var54 >= 0 && var54 < var52.wid && var55 >= 0 && var55 < var52.hei && var52.collisions[var54 + var55 * var52.wid] & 512 != 0;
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
            var arg0Dx: Float = this.dx;
            var21 = (arg0Dx < 0.0 ? -arg0Dx : arg0Dx) >= 0.03;
        } else {
            var21 = false;
        }
        if (var21 && !this.isUnconscious() && !this.moveBlocked()) {
            if (this.aiLocked()) {
                return this._level.game.hasCinematic();
            }
            return true;
        }
        return false;
    }, true, null);
        this.spr.get_anim().registerStateAnim("idle", 0, null, null, true, null);
        this.spr.get_anim().onEnterFrame = function(f: Int) {
        var fx2: Fx;
        var anim2: AnimManager;
        var var20: Null<Float>;
        var genSpeed2: Float;
        var var21: Float;
        var fx3: Fx;
        var anim3: AnimManager;
        var var52: Null<Float>;
        var genSpeed3: Float;
        var var67: Float;
        var anim: AnimManager = this.spr.get_anim();
        if (!anim.destroyed && anim.stack.length > 0) {
            if (anim.stack[0].group == "atk") {
                if (f == 5) {
                    fx2 = this._level.fx;
                    anim2 = this.spr.get_anim();
                    var20 = 1.0;
                    genSpeed2 = anim2.genSpeed;
                    if (!anim2.destroyed && anim2.stack.length > 0) {
                        var21 = anim2.stack[anim2.stack.length - 1].speed;
                    } else {
                        var21 = 1.0;
                    }
                    fx2.playMobAttackAnim(this, "bigZombieFxA", null, var20, genSpeed2 * var21);
                }
                if (f == 10) {
                    fx3 = this._level.fx;
                    anim3 = this.spr.get_anim();
                    var52 = 1.0;
                    genSpeed3 = anim3.genSpeed;
                    if (!anim3.destroyed && anim3.stack.length > 0) {
                        var67 = anim3.stack[anim3.stack.length - 1].speed;
                    } else {
                        var67 = 1.0;
                    }
                    fx3.playMobAttackAnim(this, "bigZombieFxB", null, var52, genSpeed3 * var67);
                }
            }
        }
    };
        this.spr.get_anim().registerTransition("idle", "walk", "idleWalk", null, null, null);
        this.spr.get_anim().registerTransition("idle", "run", "idleRun", null, null, null);
        this.spr.get_anim().registerTransition("idle", "dashLoad", "idleDashLoad", null, null, null);
        this.spr.get_anim().registerTransition("idle", "atkLoadA", "idleAtkLoadA", null, null, null);
        this.spr.get_anim().registerTransition("dash", "idle", "dashIdle", null, null, null);
        this.spr.get_anim().registerTransition("stun", "idle", "stunIdle", null, null, null);
        var targetGetterFunction: (Void -> Array<Dynamic>) = function(): Array<Dynamic> {
        var ret: Array<Entity> = ([] : Array<Entity>);
        for (h in (cast pr.Level.inlineL41(this._level.entitiesByClass, 60929) : Array<en.Hero>)) {
            ret.push(h);
        }
        for (d in (cast pr.Level.inlineL41(this._level.entitiesByClass, 58953) : Array<en.active.EtheralDoorSocle>)) {
            ret.push(d);
        }
        return ret;
    };
        this.hook = new tool.HookChainTimeKeeper(this, "smallChain", "hook", this.rangeHook * 24, targetGetterFunction, 8186742);
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        var glowInnerColor2: Null<Int> = this._infos.glowInnerColor;
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        super.setGlowColor(cast(glowInnerColor2, Int), this._infos.glowOuterColor, null, this.hook.grappling);
        this.onions = ([] : Array<HSprite>);
        this.radiusSwords = ([] : Array<RadiusSword>);
        this.fxHook = null;
        var n: Int = 12;
        for (i in 0...n) {
            this.radiusSwords.push(new RadiusSword(this, i, n));
        }
        this.initSpeechDeck();
    }

    public override function initSkills(): Void {
        super.initSkills();
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("shuriken");
        var ang: Array<Float> = [0.0];
        this.shurikenShootAttk = super.createOldSkill("shuriken", null);
        this.shurikenShootAttk.setTimers(inf.charge, inf.coolDown * 10.0, null);
        this.shurikenShootAttk.hitFrame = inf.hitFrame;
        this.shurikenShootAttk.useSoundsFromMob(inf);
        this.curShurikenAttk = 0;
        this.shurikenShootAttk.dynOnChargeStart = function() {
        var anim: AnimManager = this.spr.get_anim();
        if (!anim.destroyed && anim.stack.length > 0) {
            if (anim.stack[0].group != "throwShurikenLoad") {
                this.spr.get_anim().play("throwShurikenLoad", null, null).loop(null);
            }
        } else {
            this.spr.get_anim().play("throwShurikenLoad", null, null).loop(null);
        }
        this.updateShurikenLaunch(true);
        this.lookAt(this.nemesisTarget);
    };
        this.shurikenShootAttk.dynOnCharging = __anon_29983;
        this.shurikenShootAttk.dynOnAttackAnim = function() {
        this.spr.get_anim().play("throwShuriken", null, null).stopOnLastFrame();
        this.updateShurikenLaunch();
        this._level.fx.shurikenShine(this.shuLaunch.x, this.shuLaunch.y, 16777215);
        this.shurikenShootAttk.playReleaseSfx(null, null, false, 0.0, null);
        Audio.ME.playSpeechEvent(this.battleVoices.pop(), null, null);
    };
        this.shurikenShootAttk.dynOnExecute = (__anon_29985).bind(__ClosureCtx_15191.Ctx(inf, ang, this), _);
        this.frontArea = new tool.Area(super.getOldSkillInfos("front").radius * 24.0, null);
        this.frontArea.setRelativePos(this, this.frontArea.widPx / 24.0 * 24.0 * 0.5, 0.0);
        this.symFrontArea = new tool.Area(super.getOldSkillInfos("front").radius * 24.0, null);
        this.symFrontArea.setRelativePos(this, -(this.frontArea.widPx / 24.0 * 24.0 * 0.5), 0.0);
        inf = super.getOldSkillInfos("levelUpRadius");
        this.levelUpRadiusArea = new tool.Area(inf.radius * 24.0, null);
        this.levelUpRadiusArea.setRelativePos(this, 0.0, 0.0);
        this.levelUpRadiusAttk = super.createOldSkill("levelUpRadius", null);
        this.levelUpRadiusAttk.setTimers(inf.charge, 0.0, null);
        this.levelUpRadiusAttk.useSoundsFromMob(inf);
        this.levelUpRadiusAttk.hitFrame = inf.hitFrame;
        this.levelUpRadiusAttk.dynOnChargeStart = function() {
        if (this.delayedVolte != null) {
            this.onDelayedVolteCancel();
            this.delayedVolte = null;
        }
        this.levelUpRadiusAttk.playChargeSfx(null, null, false, 0.0, null);
        var arg0Cd: tool.Cooldown = this.cd;
        var get2: tool.Cooldown.CdInst = arg0Cd.fastCheck.get(1759510528);
        if (get2 != null) {
            arg0Cd.cdList.remove(get2);
            get2.frames = 0.0;
            arg0Cd.fastCheck.remove(get2.k);
        }
        for (ps in this.radiusSwords) {
            ps.show(this.levelUpRadiusArea.widPx / 24.0 * 24.0 * 0.5);
        }
    };
        this.levelUpRadiusAttk.dynOnCharging = (r) -> this._level.fx.chargeArea(this.levelUpRadiusArea, r, 1370595);
        this.levelUpRadiusAttk.dynOnAttackAnim = () -> this.spr.get_anim().play("idleCast", null, null).stopOnLastFrame();
        this.levelUpRadiusAttk.dynOnExecute = function(r: Float) {
        var cdInst: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var var33: (Void -> Float);
        var var35: ((Float) -> Void);
        var o: tool.Team.TeamIterator;
        var o1: Entity;
        var var132: Float;
        var var134: Float;
        var var141: Float;
        var var154: Float;
        var var160: Int;
        var var174: Float;
        var var176: Float;
        var var186: Float;
        var var200: Float;
        var p: HSprite = this._level.fx.playTimeKeeperAttack(this, "fxKingsBladeCast", 1, 16773535, 16530435);
        var anim: AnimManager = p.get_anim();
        var var64: Float = 0.5 * this.levelUpRadiusAttk.getCastSpeed();
        if (!anim.destroyed && anim.stack.length > 0) {
            anim.stack[anim.stack.length - 1].speed = var64;
        }
        var arg0Cd: tool.Cooldown = this.cd;
        var var77: Float = Math.ffloor(99999.0 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = arg0Cd.fastCheck.get(1761607680);
        if (get2 == null || var77 >= get2.frames || !false) {
            if (var77 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    arg0Cd.cdList.remove(get2);
                    get2.frames = 0.0;
                    arg0Cd.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var77;
                } else {
                    cdInst = new tool.Cooldown.CdInst(1761607680, var77);
                    arg0Cd.fastCheck.set(1761607680, cdInst);
                    arg0Cd.cdList.push(cdInst);
                }
            }
        }
        if (this.bossLevel == 2) {
            var arg0Cd2: tool.Cooldown = this.cd;
            var var100: Float = Math.ffloor(this.cd.baseFps * 1000.0) / 1000.0;
            var get3: tool.Cooldown.CdInst = arg0Cd2.fastCheck.get(1763704832);
            if (get3 == null || var100 >= get3.frames || !false) {
                if (var100 <= 0.0 && get3 != null) {
                    if (get3 != null) {
                        arg0Cd2.cdList.remove(get3);
                        get3.frames = 0.0;
                        arg0Cd2.fastCheck.remove(get3.k);
                    }
                } else {
                    if (get3 != null) {
                        get3.frames = var100;
                    } else {
                        cdInst2 = new tool.Cooldown.CdInst(1763704832, var100);
                        arg0Cd2.fastCheck.set(1763704832, cdInst2);
                        arg0Cd2.cdList.push(cdInst2);
                    }
                }
            }
        }
        var viewport2: Viewport = this._level.viewport;
        var tw2: Tweenie = viewport2.tw;
        var var32: (Void -> Dynamic) = () -> viewport2.zoom;
        if (var32 == null) {
            var33 = null;
        } else {
            var33 = () -> cast(var32(), Float);
        }
        var var34: ((Dynamic) -> Void) = (var1) -> viewport2.set_zoom(cast(var1, Float));
        var35 = var34;
        tw2.create_(var33, var35, null, 0.85, null, cast 1000).update(viewport2.updateSizes);
        this.lockAiS(99999.0);
        this._level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_berserk_lvluploop.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null).holdWhile(function(): Bool {
        if (!this.destroyed) {
            return this.cd.fastCheck.exists(1761607680);
        }
        return false;
        }, true, 0.0, null);
        if (this._team == null) {
            o = null;
        } else {
            var var128: tool.Team = this._team;
            o = var128.opponentsIterator.reset(var128);
        }
        while (o.hasNext()) {
            o1 = o.next();
            if (o1 == null) {
                var132 = 99999.0;
            } else {
                if (o1 == null) {
                    var134 = 99999.0;
                } else {
                    var141 = this.cx + this.xr - (o1.cx + o1.xr);
                    var154 = this.cy + this.yr - 0.020833333333333332 * this.hei - (o1.cy + o1.yr - 0.020833333333333332 * o1.hei);
                    var134 = var141 * var141 + var154 * var154;
                }
                var132 = Math.sqrt(var134);
            }
            if (var132 < 4.0) {
                if (o1 == null) {
                    var160 = this.dir;
                } else {
                    var160 = ((o1.cx + o1.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                }
                if (o1 == null) {
                    var174 = 99999.0;
                } else {
                    if (o1 == null) {
                        var176 = 99999.0;
                    } else {
                        var186 = this.cx + this.xr - (o1.cx + o1.xr);
                        var200 = this.cy + this.yr - 0.020833333333333332 * this.hei - (o1.cy + o1.yr - 0.020833333333333332 * o1.hei);
                        var176 = var186 * var186 + var200 * var200;
                    }
                    var174 = Math.sqrt(var176);
                }
                o1.bump(var160 * 0.5 * (4.0 - var174), -(0.2 + Math.random() * 0.3), null);
            }
        }
    };
        this.levelUpRadiusAttk.dynOnInterrupt = function(r: Float) {
        for (ps in this.radiusSwords) {
            ps.hide();
        }
        this.levelUpRadiusAttk.dynOnExecute(r);
    };
        inf = super.getOldSkillInfos("front");
        var announced: Array<Dynamic> = [false];
        this.frontAttk = super.createOldSkill("front", null);
        this.frontAttk.setTimers(inf.charge, this.adaptCDDuration(inf.coolDown), null);
        this.frontAttk.hitFrame = inf.hitFrame;
        this.frontAttk.useSoundsFromMob(inf);
        this.frontAttk.canMoveDuringCharge = false;
        this.frontAttk.dynOnChargeStart = () -> {
        var frontAttk2: OldSkill;
        var var53: Float;
        this.frontAttk.playChargeSfx(null, null, false, 0.0, null);
        var var9: Array<Dynamic> = announced;
        var9[0] = false;
        this.frontAttk.hitFrame = ((cast(this.curFrontAttk, Int) : Int) % 2 == 0 ? 14 : 16);
        this.lookAt(this.nemesisTarget);
        var curFrontAttk2: Null<Int> = this.curFrontAttk;
        if (curFrontAttk2 == 0) {
            var bossRushModifiers2: { var cdMod: Float; var enabled: Bool; var heal: Float; var lockMod: Float; } = this.bossRushModifiers;
            if (bossRushModifiers2.enabled) {
                this.spr.get_anim().play("atkLoadA", null, null).loop(null);
                frontAttk2 = this.frontAttk;
                if (frontAttk2.chargeF > 0.0) {
                    var53 = frontAttk2.chargeF - frontAttk2.secToFrames(inf.charge * 0.3);
                    frontAttk2.chargeF = (var53 > 1.0 ? var53 : 1.0);
                }
            }
        }
        var curFrontAttk3: Null<Int> = this.curFrontAttk;
        if (curFrontAttk3 == 2) {
            this.spr.get_anim().play("atkLoadA", null, null).loop(null);
        }
        this.frontAttk.playChargeSfx(null, null, false, 0.0, null);
        return;
    };
        this.frontAttk.dynOnCharging = (__anon_29995).bind(__ClosureCtx_15196.Ctx(this, announced), _);
        this.frontAttk.dynOnAttackAnim = function() {
        var var59: Float;
        var var100: Float;
        if ((cast(this.curFrontAttk, Int) : Int) % 2 == 0) {
            this.spr.get_anim().play("atkA", null, null);
            var fx2: Fx = this._level.fx;
            var var45: Float = (this.cx + this.xr) * 24.0 + this.dir * 22;
            var var53: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
            var arg0FrontAttk: OldSkill = this.frontAttk;
            if (arg0FrontAttk.chargeF > 0.0) {
                var59 = arg0FrontAttk.framesToSec(arg0FrontAttk.chargeF);
            } else {
                var59 = 0.0;
            }
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            fx2.chargeStarFree(var45, var53 - 72.0, var59, cast(this._infos.glowInnerColor, Int));
        } else {
            this.spr.get_anim().play("atkB", null, null);
            var fx3: Fx = this._level.fx;
            var var83: Float = (this.cx + this.xr) * 24.0 - this.dir * 75;
            var var93: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
            var arg0FrontAttk2: OldSkill = this.frontAttk;
            if (arg0FrontAttk2.chargeF > 0.0) {
                var100 = arg0FrontAttk2.framesToSec(arg0FrontAttk2.chargeF);
            } else {
                var100 = 0.0;
            }
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            fx3.chargeStarFree(var83, var93 + 25.0, var100, cast(this._infos.glowInnerColor, Int));
        }
        this.move.stop();
        this.cancelVelocities();
        this.frontAttk.playReleaseSfx(null, null, false, 0.0, null);
        Audio.ME.playSpeechEvent(this.battleVoices.pop(), null, null);
        if (this.delayedVolte != null) {
            this.onDelayedVolteCancel();
            this.delayedVolte = null;
        }
    };
        this.frontAttk.dynOnChargeComplete = () -> this.frontAttk.playReleaseSfx(null, null, false, 0.0, null);
        this.frontAttk.dynOnExecute = (__anon_29998).bind(__ClosureCtx_15198.Ctx(this, inf), _);
        this.frontAttk.dynOnInterrupt = (r) -> this.endFrontAttk();
        var inf1: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("hook");
        var announced1: Array<Dynamic> = [false];
        this.hookAttack = super.createOldSkill("hook", null);
        this.hookAttack.setTimers(inf1.charge, this.adaptCDDuration(inf1.coolDown), null);
        this.hookAttack.hitFrame = inf1.hitFrame;
        this.hookAttack.useSoundsFromMob(inf1);
        this.hookAttack.dynOnChargeStart = () -> {
        this.spr.get_anim().play("throwLoad", null, null).loop(null);
        this.hookAttack.playChargeSfx(null, null, false, 0.0, null);
        this.lookAt(this.nemesisTarget);
        this.fxHook = this._level.fx.playTimeKeeperAttack(this, "fxThrowLoadKingsBlade", 99999, 16773535, 16530435);
        var anim: AnimManager = this.fxHook.get_anim();
        var var49: Float = 0.5 * this.hookAttack.getCastSpeed();
        if (!anim.destroyed && anim.stack.length > 0) {
            anim.stack[anim.stack.length - 1].speed = var49;
        }
        var var56: Array<Dynamic> = announced1;
        var56[0] = false;
        if (this.delayedVolte != null) {
            this.onDelayedVolteCancel();
            this.delayedVolte = null;
        }
        return;
    };
        this.hookAttack.dynOnCharging = (announced) -> {
        var var17: Float;
        var var11: Bool;
        var var6: Bool = announced1[0];
        if (!var6) {
            var hookAttack2: OldSkill = this.hookAttack;
            if (hookAttack2.chargeF > 0.0) {
                var17 = hookAttack2.framesToSec(hookAttack2.chargeF);
            } else {
                var17 = 0.0;
            }
            var11 = var17 <= 0.32;
        } else {
            var11 = false;
        }
        if (var11) {
            this._level.fx.attackAnnounce(this);
            var var21: Array<Dynamic> = announced1;
            var21[0] = true;
        }
        return;
    };
        this.hookAttack.dynOnAttackAnim = function() {
        var arg0FxHook: HSprite = this.fxHook;
        if (arg0FxHook != null && arg0FxHook.parent != null) {
            arg0FxHook.parent.removeChild(arg0FxHook);
        }
        this.fxHook = null;
        this.spr.get_anim().play("throw", null, null).stopOnLastFrame();
    };
        this.hookAttack.dynOnInterrupt = function(r: Float) {
        if (this.fxHook != null) {
            var arg0FxHook: HSprite = this.fxHook;
            if (arg0FxHook != null && arg0FxHook.parent != null) {
                arg0FxHook.parent.removeChild(arg0FxHook);
            }
            this.fxHook = null;
        }
    };
        this.hookAttack.dynOnExecute = (inf) -> {
        var ang: Float;
        var nemesisTarget3: Entity;
        var var74: Int;
        var var80: Float;
        var dir2: Int;
        var dir3: Int;
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf1.power, this.brutalityTier);
        var nemesisTarget2: Entity = this.nemesisTarget;
        if (nemesisTarget2 == null) {
            ang = 0.0;
        } else {
            ang = Math.atan2((nemesisTarget2.cy + nemesisTarget2.yr) * 24.0 - nemesisTarget2.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), (nemesisTarget2.cx + nemesisTarget2.xr) * 24.0 - (this.cx + this.xr) * 24.0);
        }
        if (!this.isFacing(this.nemesisTarget)) {
            ang = (this.dir == 1 ? 0.0 : 3.14);
        } else {
            if (ang > 0.0) {
                nemesisTarget3 = this.nemesisTarget;
                if (nemesisTarget3 == null) {
                    var74 = this.dir;
                } else {
                    var80 = this.cx + this.xr;
                    var74 = ((nemesisTarget3.cx + nemesisTarget3.xr) * 24.0 < var80 * 24.0 ? -1 : 1);
                }
                ang = (var74 == 1 ? 0.0 : 3.14);
            } else {
                dir2 = this.dir;
                if (dir2 == 1 && ang < -0.785) {
                    ang = -0.785;
                } else {
                    dir3 = this.dir;
                    if (dir3 == -1 && ang > -2.355) {
                        ang = -2.355;
                    }
                }
            }
        }
        this.hook.launch(a, ang);
        this.lockAiS(1.0);
        this._level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_berserk_hookshot.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
        return;
    };
        this.hook.onRetractStart = function() {
        this.unlockAi();
        this.lockAiS(0.5);
    };
        this.hook.onRetractComplete = function(hooked: Bool) {
        this.unlockAi();
        this.spr.get_anim().stopWithStateAnims();
        if (hooked) {
            this.bigFrontAttk.resetCoolDown();
            this.bigFrontAttk.prepare(null);
            var hookHooked: Entity = this.hook.hooked;
            var var13: Int = Std.int(this.shootXHook() / 24.0);
            hookHooked.setPosCase(var13, this.cy, null, null);
            this.hook.hooked.setAffectS(15, 1.5, 0.0, null);
            this._level.fx.roots(this.hook.hooked, 1.5, 8186742, true);
        }
    };
        this.hook.onHook = (inf) -> {
        var cd2: tool.Cooldown;
        var cd3: tool.Cooldown;
        var get2: tool.Cooldown.CdInst;
        var var43: Float;
        var var54: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        inf.cancelVelocities();
        inf.setAffectS(8, cast(inf1.props.stunTime, Float), 0.0, null);
        inf.lookAt(this);
        var var32: String = GetText.inlineL113(Lang.t, "Viens par ici, toi !", null);
        var life2: Int = this.life;
        if (life2 > 0 && !this.destroyed) {
            this.say(var32, null, null, null);
            if (this.lastSay != null) {
                cd2 = this.cd;
                cd3 = this.cd;
                get2 = this.cd.fastCheck.get(226492416);
                if (get2 == null) {
                    var43 = 0.0;
                } else {
                    var43 = get2.frames;
                }
                var54 = Math.ffloor(var43 / this.cd.baseFps * 0.7 * cd3.baseFps * 1000.0) / 1000.0;
                get3 = cd2.fastCheck.get(226492416);
                if (get3 == null || var54 >= get3.frames || !false) {
                    if (var54 <= 0.0 && get3 != null) {
                        if (get3 != null) {
                            cd2.cdList.remove(get3);
                            get3.frames = 0.0;
                            cd2.fastCheck.remove(get3.k);
                        }
                    } else {
                        if (get3 != null) {
                            get3.frames = var54;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(226492416, var54);
                            cd2.fastCheck.set(226492416, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                this.lastSay.hideBg();
                this.lastSay.tf.set_textColor(16777215);
            }
        }
        if (this.isInDanger) {
            this.setOutOfDanger();
        }
        return;
    };
        var inf2: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("bigFront");
        var announced2: Array<Dynamic> = [false];
        this.bigFrontAttk = super.createOldSkill("bigFront", null);
        this.bigFrontAttk.setTimers(inf2.charge, this.adaptCDDuration(inf2.coolDown), null);
        this.bigFrontAttk.hitFrame = inf2.hitFrame;
        this.bigFrontAttk.useSoundsFromMob(inf2);
        this.bigFrontAttk.dynOnChargeStart = () -> {
        this.bigFrontAttk.playChargeSfx(null, null, false, 0.0, null);
        var var9: Array<Dynamic> = announced2;
        var9[0] = false;
        this.lookAt(this.nemesisTarget);
        this.bigFrontAttk.playChargeSfx(null, null, false, 0.0, null);
        this.spr.get_anim().play("atkLoadA", null, null).loop(null);
        return;
    };
        this.bigFrontAttk.dynOnCharging = (announced) -> {
        var var17: Float;
        var var11: Bool;
        var var6: Bool = announced2[0];
        if (!var6) {
            var bigFrontAttk2: OldSkill = this.bigFrontAttk;
            if (bigFrontAttk2.chargeF > 0.0) {
                var17 = bigFrontAttk2.framesToSec(bigFrontAttk2.chargeF);
            } else {
                var17 = 0.0;
            }
            var11 = var17 <= 0.32;
        } else {
            var11 = false;
        }
        if (var11) {
            var var19: Array<Dynamic> = announced2;
            var19[0] = true;
            this._level.fx.attackAnnounce(this);
        }
        return;
    };
        this.bigFrontAttk.dynOnAttackAnim = function() {
        var var55: Float;
        this.spr.get_anim().play("atkA", null, null);
        var fx2: Fx = this._level.fx;
        var var41: Float = (this.cx + this.xr) * 24.0 + this.dir * 22;
        var var49: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        var arg0BigFrontAttk: OldSkill = this.bigFrontAttk;
        if (arg0BigFrontAttk.chargeF > 0.0) {
            var55 = arg0BigFrontAttk.framesToSec(arg0BigFrontAttk.chargeF);
        } else {
            var55 = 0.0;
        }
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        fx2.chargeStarFree(var41, var49 - 72.0, var55, cast(this._infos.glowInnerColor, Int));
        this.move.stop();
        this.cancelVelocities();
        this.bigFrontAttk.playReleaseSfx(null, null, false, 0.0, null);
        Audio.ME.playSpeechEvent(this.battleVoices.pop(), null, null);
        if (this.delayedVolte != null) {
            this.onDelayedVolteCancel();
            this.delayedVolte = null;
        }
    };
        this.bigFrontAttk.dynOnChargeComplete = () -> this.bigFrontAttk.playReleaseSfx(null, null, false, 0.0, null);
        this.bigFrontAttk.dynOnExecute = (inf) -> {
        var o: tool.Team.TeamIterator;
        var o1: Entity;
        var var73: Float;
        var relativeTo2: Entity;
        var var101: Float;
        var relativeTo3: Entity;
        var var35: Bool;
        var var132: Float;
        var relativeTo4: Entity;
        var relativeTo5: Entity;
        var var37: Bool;
        var var192: Float;
        var relativeTo6: Entity;
        var relativeTo7: Entity;
        var var70: Bool;
        var var254: Float;
        var relativeTo8: Entity;
        var var280: Float;
        var relativeTo9: Entity;
        var var305: Bool;
        var var307: Float;
        var relativeTo10: Entity;
        var relativeTo11: Entity;
        var var360: Bool;
        var var362: Float;
        var relativeTo12: Entity;
        var relativeTo13: Entity;
        var var420: Float;
        var relativeTo14: Entity;
        var var436: Float;
        var relativeTo15: Entity;
        var relativeTo16: Entity;
        var var478: Float;
        var var488: Float;
        var var516: Float;
        var relativeTo17: Entity;
        var var546: Float;
        var relativeTo18: Entity;
        var var574: Bool;
        var var577: Float;
        var relativeTo19: Entity;
        var relativeTo20: Entity;
        var var632: Bool;
        var var635: Float;
        var relativeTo21: Entity;
        var relativeTo22: Entity;
        var var699: Int;
        var var705: Float;
        var p: HSprite = this._level.fx.playTimeKeeperAttack(this, "kingsBladeFxAtkA", 1, 16773535, 16530435);
        var anim: AnimManager = p.get_anim();
        var var51: Float = 0.5 * this.bigFrontAttk.getCastSpeed();
        if (!anim.destroyed && anim.stack.length > 0) {
            anim.stack[anim.stack.length - 1].speed = var51;
        }
        if (this._team == null) {
            o = null;
        } else {
            var var60: tool.Team = this._team;
            o = var60.opponentsIterator.reset(var60);
        }
        while (o.hasNext()) {
            o1 = o.next();
            if (o1.life > 0) {
                var frontArea2: tool.Area = this.frontArea;
                if (o1.life > 0 && !o1.destroyed) {
                    if (o1.useRectHitbox) {
                        if (frontArea2.isCircle) {
                            if (frontArea2.relativeTo == null) {
                                var73 = frontArea2.x;
                            } else {
                                relativeTo2 = frontArea2.relativeTo;
                                var73 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + frontArea2.x * frontArea2.relativeTo.dir;
                            }
                            if (var73 >= (o1.cx + o1.xr) * 24.0 - o1.radius - frontArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                if (frontArea2.relativeTo == null) {
                                    var101 = frontArea2.x;
                                } else {
                                    relativeTo3 = frontArea2.relativeTo;
                                    var101 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + frontArea2.x * frontArea2.relativeTo.dir;
                                }
                                var35 = var101 < (o1.cx + o1.xr) * 24.0 + o1.radius + frontArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var35 = false;
                            }
                            if (var35) {
                                if (frontArea2.relativeTo == null) {
                                    var132 = frontArea2.y;
                                } else {
                                    if (frontArea2.relativeTo.affects[0].length > 0) {
                                        relativeTo4 = frontArea2.relativeTo;
                                        var132 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - frontArea2.relativeTo.hei * 0.5 + frontArea2.y;
                                    } else {
                                        relativeTo5 = frontArea2.relativeTo;
                                        var132 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + frontArea2.y;
                                    }
                                }
                                var37 = var132 >= (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 - o1.hei * 0.5 - frontArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var37 = false;
                            }
                            if (var37) {
                                if (frontArea2.relativeTo == null) {
                                    var192 = frontArea2.y;
                                } else {
                                    if (frontArea2.relativeTo.affects[0].length > 0) {
                                        relativeTo6 = frontArea2.relativeTo;
                                        var192 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - frontArea2.relativeTo.hei * 0.5 + frontArea2.y;
                                    } else {
                                        relativeTo7 = frontArea2.relativeTo;
                                        var192 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + frontArea2.y;
                                    }
                                }
                                var70 = var192 < (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 + o1.hei * 0.5 + frontArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var70 = false;
                            }
                        } else {
                            if (frontArea2.relativeTo == null) {
                                var254 = frontArea2.x;
                            } else {
                                relativeTo8 = frontArea2.relativeTo;
                                var254 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + frontArea2.x * frontArea2.relativeTo.dir;
                            }
                            if (var254 >= (o1.cx + o1.xr) * 24.0 - o1.radius - frontArea2.widPx * 0.5) {
                                if (frontArea2.relativeTo == null) {
                                    var280 = frontArea2.x;
                                } else {
                                    relativeTo9 = frontArea2.relativeTo;
                                    var280 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + frontArea2.x * frontArea2.relativeTo.dir;
                                }
                                var305 = var280 < (o1.cx + o1.xr) * 24.0 + o1.radius + frontArea2.widPx * 0.5;
                            } else {
                                var305 = false;
                            }
                            if (var305) {
                                if (frontArea2.relativeTo == null) {
                                    var307 = frontArea2.y;
                                } else {
                                    if (frontArea2.relativeTo.affects[0].length > 0) {
                                        relativeTo10 = frontArea2.relativeTo;
                                        var307 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - frontArea2.relativeTo.hei * 0.5 + frontArea2.y;
                                    } else {
                                        relativeTo11 = frontArea2.relativeTo;
                                        var307 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + frontArea2.y;
                                    }
                                }
                                var360 = var307 >= (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 - o1.hei * 0.5 - frontArea2.heiPx * 0.5;
                            } else {
                                var360 = false;
                            }
                            if (var360) {
                                if (frontArea2.relativeTo == null) {
                                    var362 = frontArea2.y;
                                } else {
                                    if (frontArea2.relativeTo.affects[0].length > 0) {
                                        relativeTo12 = frontArea2.relativeTo;
                                        var362 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - frontArea2.relativeTo.hei * 0.5 + frontArea2.y;
                                    } else {
                                        relativeTo13 = frontArea2.relativeTo;
                                        var362 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + frontArea2.y;
                                    }
                                }
                                var70 = var362 < (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 + o1.hei * 0.5 + frontArea2.heiPx * 0.5;
                            } else {
                                var70 = false;
                            }
                        }
                    } else {
                        if (frontArea2.isCircle) {
                            if (frontArea2.relativeTo == null) {
                                var420 = frontArea2.x;
                            } else {
                                relativeTo14 = frontArea2.relativeTo;
                                var420 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + frontArea2.x * frontArea2.relativeTo.dir;
                            }
                            if (frontArea2.relativeTo == null) {
                                var436 = frontArea2.y;
                            } else {
                                if (frontArea2.relativeTo.affects[0].length > 0) {
                                    relativeTo15 = frontArea2.relativeTo;
                                    var436 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - frontArea2.relativeTo.hei * 0.5 + frontArea2.y;
                                } else {
                                    relativeTo16 = frontArea2.relativeTo;
                                    var436 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + frontArea2.y;
                                }
                            }
                            var478 = (o1.cx + o1.xr) * 24.0;
                            var488 = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5;
                            var70 = (var420 - var478) * (var420 - var478) + (var436 - var488) * (var436 - var488) <= (frontArea2.widPx / 24.0 * 24.0 * 0.5 + o1.radius) * (frontArea2.widPx / 24.0 * 24.0 * 0.5 + o1.radius);
                        } else {
                            if (frontArea2.relativeTo == null) {
                                var516 = frontArea2.x;
                            } else {
                                relativeTo17 = frontArea2.relativeTo;
                                var516 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + frontArea2.x * frontArea2.relativeTo.dir;
                            }
                            if ((o1.cx + o1.xr) * 24.0 >= var516 - frontArea2.widPx * 0.5 - o1.radius * 0.75) {
                                if (frontArea2.relativeTo == null) {
                                    var546 = frontArea2.x;
                                } else {
                                    relativeTo18 = frontArea2.relativeTo;
                                    var546 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + frontArea2.x * frontArea2.relativeTo.dir;
                                }
                                var574 = (o1.cx + o1.xr) * 24.0 < var546 + frontArea2.widPx * 0.5 + o1.radius * 0.75;
                            } else {
                                var574 = false;
                            }
                            if (var574) {
                                if (frontArea2.relativeTo == null) {
                                    var577 = frontArea2.y;
                                } else {
                                    if (frontArea2.relativeTo.affects[0].length > 0) {
                                        relativeTo19 = frontArea2.relativeTo;
                                        var577 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - frontArea2.relativeTo.hei * 0.5 + frontArea2.y;
                                    } else {
                                        relativeTo20 = frontArea2.relativeTo;
                                        var577 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + frontArea2.y;
                                    }
                                }
                                var632 = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 >= var577 - frontArea2.heiPx * 0.5 - o1.radius * 0.75;
                            } else {
                                var632 = false;
                            }
                            if (var632) {
                                if (frontArea2.relativeTo == null) {
                                    var635 = frontArea2.y;
                                } else {
                                    if (frontArea2.relativeTo.affects[0].length > 0) {
                                        relativeTo21 = frontArea2.relativeTo;
                                        var635 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - frontArea2.relativeTo.hei * 0.5 + frontArea2.y;
                                    } else {
                                        relativeTo22 = frontArea2.relativeTo;
                                        var635 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + frontArea2.y;
                                    }
                                }
                                var70 = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 < var635 + frontArea2.heiPx * 0.5 + o1.radius * 0.75;
                            } else {
                                var70 = false;
                            }
                        }
                    }
                } else {
                    var70 = false;
                }
            } else {
                var70 = false;
            }
            if (var70) {
                var ad: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf2.power, this.brutalityTier);
                o1.removeAllAffects(15);
                tool.atk.AttackUtils.hit(ad, o1);
                if (o1 == null) {
                    var699 = this.dir;
                } else {
                    var705 = this.cx + this.xr;
                    var699 = ((o1.cx + o1.xr) * 24.0 < var705 * 24.0 ? -1 : 1);
                }
                var var716: Float = var699 * 3;
                var var721: Float = 0.2 + Math.random() * 0.3;
                o1.bump(var716, -var721, null);
                this.setOutOfDanger();
                if (this.hookAttack != null) {
                    this.hookAttack.startCooldown(null);
                }
            }
        }
        if (ui.Console.ME.flags.exists("area")) {
            this._level.fx.debugArea(this.frontArea, null);
        }
        var adaptLockDuration2: Float = this.adaptLockDuration(inf2.lockAiAfter);
        this.lockAiS(adaptLockDuration2);
        return;
    };
        var inf3: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("smokeBomb");
        this.smokeBombAttk = super.createOldSkill("smokeBomb", null);
        this.smokeBombAttk.setTimers(inf3.charge, this.adaptCDDuration(inf3.coolDown), null);
        this.smokeBombAttk.useSoundsFromMob(inf3);
        this.smokeBombAttk.dynOnChargeStart = () -> this.move.stop();
        this.smokeBombAttk.dynOnCharging = (r) -> this._level.fx.chargeCircle((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 72.0, r, 1370595);
        this.smokeBombAttk.dynOnAttackAnim = () -> this.spr.get_anim().play("idleCast", null, null).stopOnLastFrame();
        this.smokeBombAttk.dynOnExecute = (inf) -> {
        var nemesisTarget2: Entity;
        var walkY2: Float;
        var var84: Float;
        var var91: Float;
        var var94: Float;
        var left3: Int;
        var pf2: Platform;
        var var124: en.mob.boss.TimeKeeper;
        var levelUpRadiusArea2: tool.Area;
        var cd2: tool.Cooldown;
        var cd3: tool.Cooldown;
        var var148: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        if (this.get_pf() != null) {
            this._level.fx.smokeBombOpaque((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 96.0, 15132390, null);
            var left2: Int = this.get_pf().left;
            var pf: Platform = this.get_pf();
            var nextX: Int = left2 + Std.random(pf.left + pf.wid - 1 - left2 + 1);
            while (true) {
                nemesisTarget2 = this.nemesisTarget;
                walkY2 = this.get_pf().walkY;
                var84 = nemesisTarget2.cx + nemesisTarget2.xr;
                var91 = nemesisTarget2.cy + nemesisTarget2.yr - 0.020833333333333332 * nemesisTarget2.hei;
                var94 = nextX + 0.5;
                if (!(Math.sqrt((var84 - var94) * (var84 - var94) + (var91 - (walkY2 + 0.5)) * (var91 - (walkY2 + 0.5))) < 8.0)) {
                    break;
                }
                left3 = this.get_pf().left;
                pf2 = this.get_pf();
                nextX = left3 + Std.random(pf2.left + pf2.wid - 1 - left3 + 1);
            }
            this.setPosCase(nextX, this.get_pf().walkY, null, null);
            if (!this.isBeaten) {
                for (ps in this.radiusSwords) {
                    var124 = this;
                    levelUpRadiusArea2 = var124.levelUpRadiusArea;
                    ps.show(var124.levelUpRadiusArea.widPx / 24.0 * 24.0 * 0.5);
                }
                cd2 = this.cd;
                cd3 = this.cd;
                var148 = Math.ffloor(cast(inf3.props.stayDuration, Float) * (0.8 + Math.random() * 0.3999999999999999) * cd3.baseFps * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(1759510528);
                if (get2 == null || var148 >= get2.frames || !false) {
                    if (var148 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var148;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(1759510528, var148);
                            cd2.fastCheck.set(1759510528, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
            }
            this._level.fx.berserkEndSmokeBomb((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 96.0, 15457044);
            this.spr.get_anim().stopWithStateAnims();
            this.smokeBombAttk.playReleaseSfx(null, null, false, 0.0, null);
            var adaptLockDuration2: Float = this.adaptLockDuration(inf3.lockAiAfter);
            this.lockAiS(adaptLockDuration2);
        }
        return;
    };
        if (this.bossLevel < 2) {
            return;
        }
        var inf4: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("dash");
        this.dashHitArea = new tool.Area(this.radius * 2.0, this.hei);
        this.dashHitArea.setRelativePos(this, this.radius, 0.0);
        var distance: Array<Float> = [0.0];
        var rDist: Array<Float> = [0.0];
        var announced3: Array<Dynamic> = [false];
        this.dashAttk = super.createOldSkill("dash", null);
        this.dashAttk.setTimers(inf4.charge, this.adaptCDDuration(inf4.coolDown), null);
        this.dashAttk.useSoundsFromMob(inf4);
        this.dashAttk.hitFrame = inf4.hitFrame;
        this.dashAttk.dynOnChargeStart = () -> {
        var var88: Bool;
        this.spr.get_anim().play("dashLoad", null, null).loop(null);
        this.dashAttk.playChargeSfx(null, null, false, 0.0, null);
        var var41: Int = (-this.dir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var41) {
            this.onDirChange(var41);
        }
        this.dir = var41;
        var var18: Array<Float> = distance;
        var18[0] = 99.0;
        var var21: Array<Dynamic> = announced3;
        var21[0] = false;
        while (true) {
            var var58: Float = distance[0];
            if (var58 > 0.0 && this.get_pf() != null) {
                var pf: Platform = this.get_pf();
                var var79: Int = Std.int(this.cx + distance[0] * this.dir);
                var cy2: Int = this.cy;
                var88 = !(var79 >= pf.left && pf.left + pf.wid - 1 >= var79 && cy2 >= pf.walkY && pf.collY >= cy2);
            } else {
                var88 = false;
            }
            if (!var88) {
                break;
            }
            var var89: Array<Float> = distance;
            var89[0] = var89[0] - 1.0;
        }
        var var98: Array<Float> = rDist;
        var var101: Float = distance[0];
        var98[0] = var101 / cast(inf4.props.distance, Float);
        if (this.delayedVolte != null) {
            this.onDelayedVolteCancel();
            this.delayedVolte = null;
        }
        this.dashAttk.playChargeSfx(null, null, false, 0.0, null);
        return;
    };
        this.dashAttk.dynOnCharging = (__anon_30018).bind(__ClosureCtx_15205.Ctx(this, distance), _);
        this.dashAttk.dynOnChargeComplete = () -> this.dashAttk.playReleaseSfx(null, null, false, 0.0, null);
        this.dashAttk.dynOnExecute = (this_) -> {
        Audio.ME.playSpeechEvent(this.battleVoices.pop(), null, null);
        this.spr.get_anim().play("dash", null, null).loop(null);
        this.isDashing = true;
        this.dashAttk.playReleaseSfx(null, null, false, 0.0, null);
        this.get_mvWalk().hJump(this.dir * distance[0], 0.0, cast(inf4.props.speed, Float) * rDist[0], false);
        this.lockAiS(99999.0);
        this.dashAttk.playReleaseSfx(null, null, false, 0.0, null);
        this._level.fx.playTimeKeeperAttack(this, "kingsBladeFxDash", 1, 16773535, 16530435);
        return;
    };
        this.dashAttk.dynOnInterrupt = (r) -> this.endDash(true);
    }

    public function updateShurikenLaunch(forced: Bool = false): Void {
        if (this.shuLaunch == null) {
            var var6: Null<Float> = 0.5;
            var var7: Null<Float> = 0.5;
            if (var7 == null) {
                var7 = 0.0;
            }
            if (var6 == null) {
                var6 = 0.0;
            }
            var hSprite: HSprite = new HSprite(Assets.gameElements, "shuriken", 0, null);
            if (null != null) {
                null.addChild(hSprite);
            }
            var pivot2: SpritePivot = hSprite.pivot;
            pivot2.centerFactorX = cast(var6, Float);
            pivot2.centerFactorY = cast(var7, Float);
            pivot2.usingFactor = true;
            pivot2.isUndefined = false;
            if (null != null) {
                hSprite.smooth = null;
            }
            this.shuLaunch = hSprite;
            this.shuLaunch.set_visible(false);
            this._level.scroller.addChildAt(this.shuLaunch, this.curLayer);
        }
        if (!(0.0 < this.shurikenShootAttk.chargeF) && !forced) {
            this.shuLaunch.set_visible(false);
            return;
        }
        this.shuLaunch.set_visible(true);
        var lp: Array<Int> = (this.animationTracks.get(this.spr.groupName) : haxe.ds.StringMap<Dynamic>).get("weaponBone0");
        this.px = this.spr.x - this.spr.frameData.realWid * this.spr.pivot.centerFactorX * this.dir;
        this.py = this.spr.y - this.spr.frameData.realHei * this.spr.pivot.centerFactorY;
        var shuLaunch2: HSprite = this.shuLaunch;
        var var84: Float = this.px + (lp : tool.AnimationTrack.AnimationTrack).x(this.spr.frame) * this.dir;
        var var90: Float = this.py + (lp : tool.AnimationTrack.AnimationTrack).y(this.spr.frame);
        shuLaunch2.posChanged = true;
        shuLaunch2.x = var84;
        shuLaunch2.posChanged = true;
        shuLaunch2.y = var90;
    }

    public function circleShurikenAreVisible(): Bool {
        return !this.radiusSwords[0].isHidden;
    }

    public function shootCircleShuriken(): Void {
        var ang: Float;
        var ad: tool.atk.AttackData;
        var bs: en.bu.TimeKeeperShuriken;
        var var45: Float;
        var var46: Float;
        var var53: Float;
        var var63: Float;
        var var64: Float;
        if (!this.circleShurikenAreVisible()) {
            return;
        }
        var cd2: tool.Cooldown = this.cd;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1759510528);
        if (get2 != null) {
            cd2.cdList.remove(get2);
            get2.frames = 0.0;
            cd2.fastCheck.remove(get2.k);
        }
        var i: Int = 0;
        for (sp in this.radiusSwords) {
            ang = 6.28 / this.radiusSwords.length * i;
            ad = tool.atk.AttackUtils.createFromMob(this, 5, this.brutalityTier);
            bs = new en.bu.TimeKeeperShuriken(this, ad, ang, cast 1);
            bs.init();
            var45 = (this.cx + this.xr) * 24.0;
            var46 = Math.cos(ang);
            var53 = var45 + var46 * (this.levelUpRadiusArea.widPx / 24.0 * 24.0 * 0.5);
            var63 = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
            var64 = Math.sin(ang);
            bs.setPosPixel(var53, var63 + var64 * (this.levelUpRadiusArea.widPx / 24.0 * 24.0 * 0.5));
            sp.hide();
            i++;
        }
    }

    public override function get_shootX(): Float {
        return (this.cx + this.xr) * 24.0 + this.dir * 40;
    }

    public override function get_shootY(): Float {
        return (this.cy + this.yr) * 24.0 - (this.affects[0].length > 0 ? 23 : 30) - 10.0;
    }

    public override function shootXHook(): Float {
        return (this.cx + this.xr) * 24.0 + this.dir * 62;
    }

    public override function shootYHook(): Float {
        return (this.cy + this.yr) * 24.0 - 25.0;
    }

    public function prepareFrontAttk(): Void {
        this.curFrontAttk = 0;
        this.frontAttk.prepare(null);
    }

    public function endFrontAttk(): Void {
        var cdInst: tool.Cooldown.CdInst;
        this.frontAttk.startCooldown(null);
        this.curFrontAttk = null;
        var duration: Float = this.adaptLockDuration(super.getOldSkillInfos("front").lockAiAfter);
        var cd2: tool.Cooldown = this.cd;
        var var23: Float = Math.ffloor(duration * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1765801984);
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
                    cdInst = new tool.Cooldown.CdInst(1765801984, var23);
                    cd2.fastCheck.set(1765801984, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        super.lockAiS(duration);
    }

    public function prepareDashAttk(): Void {
        var var14: Int;
        var var16: Int;
        var nDashAttk2: Int = this.nDashAttk;
        if (this.bossLevel >= 3) {
            var14 = Std.random(2);
        } else {
            var14 = 0;
        }
        this.curDashAttk = nDashAttk2 + var14;
        var nemesisTarget2: Entity = this.nemesisTarget;
        if (nemesisTarget2 == null) {
            var16 = this.dir;
        } else {
            var16 = ((nemesisTarget2.cx + nemesisTarget2.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
        }
        var var28: Int = (-var16 >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var28) {
            this.onDirChange(var28);
        }
        this.dir = var28;
        this.dashAttk.prepare(null);
    }

    public function endDash(forceEnd: Bool): Void {
        this.curDashAttk--;
        this.isDashing = false;
        super.unlockAi();
        this.spr.get_anim().stopWithStateAnims();
        if (!forceEnd && this.curDashAttk != 0) {
            this.dashAttk.resetCoolDown();
            this.dashAttk.prepare(null);
        } else {
            this.dashAttk.startCooldown(null);
            this.move.stop();
            super.cancelVelocities();
        }
    }

    public function prepareShurikenAttk(): Void {
        this.curShurikenAttk = this.nShurikenAttk + Std.random(3);
        this.shurikenShootAttk.prepare(null);
    }

    public function doLevelUp(): Void {
        super.cleanDOT();
        super.removeAllAffects(8);
        super.setAffectResist(8, 1.0);
        var cd2: tool.Cooldown = this.cd;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1759510528);
        if (get2 != null) {
            cd2.cdList.remove(get2);
            get2.frames = 0.0;
            cd2.fastCheck.remove(get2.k);
        }
        if (this.levelUpRadiusAttk != null) {
            this.levelUpRadiusAttk.prepare(null);
        }
    }

    public function endLevelUp(): Void {
        var var21: (Void -> Float);
        var var23: ((Float) -> Void);
        this.shootCircleShuriken();
        var cd2: tool.Cooldown = this.cd;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1761607680);
        if (get2 != null) {
            cd2.cdList.remove(get2);
            get2.frames = 0.0;
            cd2.fastCheck.remove(get2.k);
        }
        super.unlockAi();
        this.initSkills();
        this.levelUpRadiusAttk.playReleaseSfx(null, null, false, 0.0, null);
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
        tw2.create_(var21, var23, null, 1.0, null, 500.0).update(viewport2.updateSizes);
        super.setAffectResist(8, this.resistStun);
        this.spr.get_anim().stopWithStateAnims();
        this.spr.get_anim().play("castIdle", null, null);
        super.lockAiS(0.5);
        for (s in this.oldSkills) {
            s.startCooldown(null);
        }
        if (this.bossLevel == 3) {
            var tct: TopClockTower = (cast this._level.lDisp : TopClockTower);
            if (tct != null) {
                tct.speedMult = 10.0;
            }
        }
    }

    public function startDanger(timeMult: Float = 1.0): Void {
        if (this.isInDanger) {
            return;
        }
        this.isInDanger = true;
        if (this.shurikenShootAttk != null) {
            this.shurikenShootAttk.setTimers(super.getOldSkillInfos("shuriken").charge, super.getOldSkillInfos("shuriken").coolDown, null);
        }
        this.shurikenShootAttk.startCooldown(null);
        this.move.stop();
        this.timeBeforeDanger = 50.0 * timeMult;
    }

    public function setOutOfDanger(): Void {
        if (!this.isInDanger) {
            return;
        }
        this.isInDanger = false;
        this.timeBeforeDanger = 0.0;
        if (this.shurikenShootAttk != null) {
            this.shurikenShootAttk.setTimers(super.getOldSkillInfos("shuriken").charge, super.getOldSkillInfos("shuriken").coolDown * 5.0, null);
        }
        this.shurikenShootAttk.startCooldown(null);
    }

    public override function onStep(): Void {
        super.onStep();
        this.onDashing();
    }

    public function onDashing(): Void {
        var e: tool.Team.TeamIterator;
        var var43: tool.Team;
        var e1: Entity;
        var dashHitArea2: tool.Area;
        var var13: Float;
        var relativeTo2: Entity;
        var var78: Float;
        var relativeTo3: Entity;
        var var18: Bool;
        var var109: Float;
        var relativeTo4: Entity;
        var relativeTo5: Entity;
        var var23: Bool;
        var var166: Float;
        var relativeTo6: Entity;
        var relativeTo7: Entity;
        var var48: Bool;
        var var228: Float;
        var relativeTo8: Entity;
        var var254: Float;
        var relativeTo9: Entity;
        var var279: Bool;
        var var281: Float;
        var relativeTo10: Entity;
        var relativeTo11: Entity;
        var var334: Bool;
        var var336: Float;
        var relativeTo12: Entity;
        var relativeTo13: Entity;
        var var12: Float;
        var relativeTo14: Entity;
        var var409: Float;
        var relativeTo15: Entity;
        var relativeTo16: Entity;
        var var451: Float;
        var var461: Float;
        var var489: Float;
        var relativeTo17: Entity;
        var var519: Float;
        var relativeTo18: Entity;
        var var547: Bool;
        var var550: Float;
        var relativeTo19: Entity;
        var relativeTo20: Entity;
        var var605: Bool;
        var var608: Float;
        var relativeTo21: Entity;
        var relativeTo22: Entity;
        var var681: Float;
        var var689: Float;
        var var723: tool.Cooldown;
        var var728: Int;
        var var736: Float;
        var var31: tool.Cooldown.CdInst;
        var var32: tool.Cooldown.CdInst;
        var atk: tool.atk.AttackData;
        var var704: Float;
        var var712: Float;
        if (this.isDashing) {
            if (this._team == null) {
                e = null;
            } else {
                var43 = this._team;
                e = var43.opponentsIterator.reset(var43);
            }
            while (e.hasNext()) {
                e1 = e.next();
                dashHitArea2 = this.dashHitArea;
                if (e1.life > 0 && !e1.destroyed) {
                    if (e1.useRectHitbox) {
                        if (dashHitArea2.isCircle) {
                            if (dashHitArea2.relativeTo == null) {
                                var13 = dashHitArea2.x;
                            } else {
                                relativeTo2 = dashHitArea2.relativeTo;
                                var13 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + dashHitArea2.x * dashHitArea2.relativeTo.dir;
                            }
                            if (var13 >= (e1.cx + e1.xr) * 24.0 - e1.radius - dashHitArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                if (dashHitArea2.relativeTo == null) {
                                    var78 = dashHitArea2.x;
                                } else {
                                    relativeTo3 = dashHitArea2.relativeTo;
                                    var78 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + dashHitArea2.x * dashHitArea2.relativeTo.dir;
                                }
                                var18 = var78 < (e1.cx + e1.xr) * 24.0 + e1.radius + dashHitArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var18 = false;
                            }
                            if (var18) {
                                if (dashHitArea2.relativeTo == null) {
                                    var109 = dashHitArea2.y;
                                } else {
                                    if (dashHitArea2.relativeTo.affects[0].length > 0) {
                                        relativeTo4 = dashHitArea2.relativeTo;
                                        var109 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - dashHitArea2.relativeTo.hei * 0.5 + dashHitArea2.y;
                                    } else {
                                        relativeTo5 = dashHitArea2.relativeTo;
                                        var109 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + dashHitArea2.y;
                                    }
                                }
                                var23 = var109 >= (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 - e1.hei * 0.5 - dashHitArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var23 = false;
                            }
                            if (var23) {
                                if (dashHitArea2.relativeTo == null) {
                                    var166 = dashHitArea2.y;
                                } else {
                                    if (dashHitArea2.relativeTo.affects[0].length > 0) {
                                        relativeTo6 = dashHitArea2.relativeTo;
                                        var166 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - dashHitArea2.relativeTo.hei * 0.5 + dashHitArea2.y;
                                    } else {
                                        relativeTo7 = dashHitArea2.relativeTo;
                                        var166 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + dashHitArea2.y;
                                    }
                                }
                                var48 = var166 < (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 + e1.hei * 0.5 + dashHitArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var48 = false;
                            }
                        } else {
                            if (dashHitArea2.relativeTo == null) {
                                var228 = dashHitArea2.x;
                            } else {
                                relativeTo8 = dashHitArea2.relativeTo;
                                var228 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + dashHitArea2.x * dashHitArea2.relativeTo.dir;
                            }
                            if (var228 >= (e1.cx + e1.xr) * 24.0 - e1.radius - dashHitArea2.widPx * 0.5) {
                                if (dashHitArea2.relativeTo == null) {
                                    var254 = dashHitArea2.x;
                                } else {
                                    relativeTo9 = dashHitArea2.relativeTo;
                                    var254 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + dashHitArea2.x * dashHitArea2.relativeTo.dir;
                                }
                                var279 = var254 < (e1.cx + e1.xr) * 24.0 + e1.radius + dashHitArea2.widPx * 0.5;
                            } else {
                                var279 = false;
                            }
                            if (var279) {
                                if (dashHitArea2.relativeTo == null) {
                                    var281 = dashHitArea2.y;
                                } else {
                                    if (dashHitArea2.relativeTo.affects[0].length > 0) {
                                        relativeTo10 = dashHitArea2.relativeTo;
                                        var281 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - dashHitArea2.relativeTo.hei * 0.5 + dashHitArea2.y;
                                    } else {
                                        relativeTo11 = dashHitArea2.relativeTo;
                                        var281 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + dashHitArea2.y;
                                    }
                                }
                                var334 = var281 >= (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 - e1.hei * 0.5 - dashHitArea2.heiPx * 0.5;
                            } else {
                                var334 = false;
                            }
                            if (var334) {
                                if (dashHitArea2.relativeTo == null) {
                                    var336 = dashHitArea2.y;
                                } else {
                                    if (dashHitArea2.relativeTo.affects[0].length > 0) {
                                        relativeTo12 = dashHitArea2.relativeTo;
                                        var336 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - dashHitArea2.relativeTo.hei * 0.5 + dashHitArea2.y;
                                    } else {
                                        relativeTo13 = dashHitArea2.relativeTo;
                                        var336 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + dashHitArea2.y;
                                    }
                                }
                                var48 = var336 < (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 + e1.hei * 0.5 + dashHitArea2.heiPx * 0.5;
                            } else {
                                var48 = false;
                            }
                        }
                    } else {
                        if (dashHitArea2.isCircle) {
                            if (dashHitArea2.relativeTo == null) {
                                var12 = dashHitArea2.x;
                            } else {
                                relativeTo14 = dashHitArea2.relativeTo;
                                var12 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + dashHitArea2.x * dashHitArea2.relativeTo.dir;
                            }
                            if (dashHitArea2.relativeTo == null) {
                                var409 = dashHitArea2.y;
                            } else {
                                if (dashHitArea2.relativeTo.affects[0].length > 0) {
                                    relativeTo15 = dashHitArea2.relativeTo;
                                    var409 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - dashHitArea2.relativeTo.hei * 0.5 + dashHitArea2.y;
                                } else {
                                    relativeTo16 = dashHitArea2.relativeTo;
                                    var409 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + dashHitArea2.y;
                                }
                            }
                            var451 = (e1.cx + e1.xr) * 24.0;
                            var461 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5;
                            var48 = (var12 - var451) * (var12 - var451) + (var409 - var461) * (var409 - var461) <= (dashHitArea2.widPx / 24.0 * 24.0 * 0.5 + e1.radius) * (dashHitArea2.widPx / 24.0 * 24.0 * 0.5 + e1.radius);
                        } else {
                            if (dashHitArea2.relativeTo == null) {
                                var489 = dashHitArea2.x;
                            } else {
                                relativeTo17 = dashHitArea2.relativeTo;
                                var489 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + dashHitArea2.x * dashHitArea2.relativeTo.dir;
                            }
                            if ((e1.cx + e1.xr) * 24.0 >= var489 - dashHitArea2.widPx * 0.5 - e1.radius * 0.75) {
                                if (dashHitArea2.relativeTo == null) {
                                    var519 = dashHitArea2.x;
                                } else {
                                    relativeTo18 = dashHitArea2.relativeTo;
                                    var519 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + dashHitArea2.x * dashHitArea2.relativeTo.dir;
                                }
                                var547 = (e1.cx + e1.xr) * 24.0 < var519 + dashHitArea2.widPx * 0.5 + e1.radius * 0.75;
                            } else {
                                var547 = false;
                            }
                            if (var547) {
                                if (dashHitArea2.relativeTo == null) {
                                    var550 = dashHitArea2.y;
                                } else {
                                    if (dashHitArea2.relativeTo.affects[0].length > 0) {
                                        relativeTo19 = dashHitArea2.relativeTo;
                                        var550 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - dashHitArea2.relativeTo.hei * 0.5 + dashHitArea2.y;
                                    } else {
                                        relativeTo20 = dashHitArea2.relativeTo;
                                        var550 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + dashHitArea2.y;
                                    }
                                }
                                var605 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 >= var550 - dashHitArea2.heiPx * 0.5 - e1.radius * 0.75;
                            } else {
                                var605 = false;
                            }
                            if (var605) {
                                if (dashHitArea2.relativeTo == null) {
                                    var608 = dashHitArea2.y;
                                } else {
                                    if (dashHitArea2.relativeTo.affects[0].length > 0) {
                                        relativeTo21 = dashHitArea2.relativeTo;
                                        var608 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - dashHitArea2.relativeTo.hei * 0.5 + dashHitArea2.y;
                                    } else {
                                        relativeTo22 = dashHitArea2.relativeTo;
                                        var608 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + dashHitArea2.y;
                                    }
                                }
                                var48 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 < var608 + dashHitArea2.heiPx * 0.5 + e1.radius * 0.75;
                            } else {
                                var48 = false;
                            }
                        }
                    }
                } else {
                    var48 = false;
                }
                if (var48) {
                    if (e1.affects[3].length <= 0 && !e1.cd.fastCheck.exists(1772093440 | (this.__uid & 2097151))) {
                        if (this.dir == 1) {
                            if (e1.spr != null) {
                                var681 = e1.spr.x;
                            } else {
                                var681 = (e1.cx + e1.xr) * 24.0;
                            }
                            if (this.spr != null) {
                                var689 = this.spr.x;
                            } else {
                                var689 = (this.cx + this.xr) * 24.0;
                            }
                            if (var689 + this.dir * 5 < var681) {
                                var723 = e1.cd;
                                var728 = 1772093440 | (this.__uid & 2097151);
                                var736 = Math.ffloor(0.5 * e1.cd.baseFps * 1000.0) / 1000.0;
                                var31 = var723.fastCheck.get(var728);
                                if (var31 == null || var736 >= var31.frames || !false) {
                                    if (var736 <= 0.0 && var31 != null) {
                                        if (var31 != null) {
                                            var723.cdList.remove(var31);
                                            var31.frames = 0.0;
                                            var723.fastCheck.remove(var31.k);
                                        }
                                    } else {
                                        if (var31 != null) {
                                            var31.frames = var736;
                                        } else {
                                            var32 = new tool.Cooldown.CdInst(var728, var736);
                                            var723.fastCheck.set(var728, var32);
                                            var723.cdList.push(var32);
                                        }
                                    }
                                }
                                e1.cancelVelocities();
                                atk = tool.atk.AttackUtils.createFromMob(this, super.getOldSkillInfos("dash").power, this.brutalityTier);
                                tool.atk.AttackUtils.hit(atk, e1);
                                if (atk.hitResult == HitResult.Block) {
                                    super.get_mvWalk().cancelJump();
                                    this.dx = 0.0;
                                    this.bdx = 0.0;
                                    this.endDash(true);
                                    super.bump(-this.dir * 0.1, -0.2, null);
                                    super.setPosCase(e1.cx + e1.dir * 2, e1.cy, null, null);
                                    continue;
                                }
                                continue;
                            }
                        }
                        if (this.dir == -1) {
                            if (e1.spr != null) {
                                var704 = e1.spr.x;
                            } else {
                                var704 = (e1.cx + e1.xr) * 24.0;
                            }
                            if (this.spr != null) {
                                var712 = this.spr.x;
                            } else {
                                var712 = (this.cx + this.xr) * 24.0;
                            }
                            if (var704 < var712 + this.dir * 5) {
                                var723 = e1.cd;
                                var728 = 1772093440 | (this.__uid & 2097151);
                                var736 = Math.ffloor(0.5 * e1.cd.baseFps * 1000.0) / 1000.0;
                                var31 = var723.fastCheck.get(var728);
                                if (var31 == null || var736 >= var31.frames || !false) {
                                    if (var736 <= 0.0 && var31 != null) {
                                        if (var31 != null) {
                                            var723.cdList.remove(var31);
                                            var31.frames = 0.0;
                                            var723.fastCheck.remove(var31.k);
                                        }
                                    } else {
                                        if (var31 != null) {
                                            var31.frames = var736;
                                        } else {
                                            var32 = new tool.Cooldown.CdInst(var728, var736);
                                            var723.fastCheck.set(var728, var32);
                                            var723.cdList.push(var32);
                                        }
                                    }
                                }
                                e1.cancelVelocities();
                                atk = tool.atk.AttackUtils.createFromMob(this, super.getOldSkillInfos("dash").power, this.brutalityTier);
                                tool.atk.AttackUtils.hit(atk, e1);
                                if (atk.hitResult == HitResult.Block) {
                                    super.get_mvWalk().cancelJump();
                                    this.dx = 0.0;
                                    this.bdx = 0.0;
                                    this.endDash(true);
                                    super.bump(-this.dir * 0.1, -0.2, null);
                                    super.setPosCase(e1.cx + e1.dir * 2, e1.cy, null, null);
                                }
                            }
                        }
                    }
                }
            }
        }
    }

    public override function onCooldownEnd(k: String, idx: Int): Void {
        super.onCooldownEnd(k, idx);
        if (k == "endShuriken") {
            this.spr.get_anim().stopWithStateAnims();
        }
        if (k == "frontEnd") {
            this.spr.get_anim().stopWithStateAnims();
        }
        if (k == "stopLU") {
            this.endLevelUp();
        }
        if (k == "circleShuriken") {
            this.shootCircleShuriken();
        }
    }

    public override function behaviourAi(): Void {
        var doorSocle: en.active.EtheralDoorSocle;
        var aTarget5: Entity;
        var var14: Float;
        var var81: Float;
        var var87: Float;
        var var100: Float;
        var var16: Float;
        var aTarget2: Entity;
        var move2: tool.AutoMove;
        var cx2: Int;
        var var22: Int;
        var aTarget6: Entity;
        var var129: Float;
        var var140: Float;
        var var154: Float;
        var var29: LevelMap;
        var var172: LevelMap;
        var cx3: Int;
        var var177: Int;
        var yr2: Float;
        var var31: LevelMap;
        var var36: Bool;
        var var205: LevelMap;
        var var207: Int;
        var var208: Int;
        var nemesisTarget2: Entity;
        var var245: Float;
        var var247: Float;
        var var257: Float;
        var var270: Float;
        var var40: Bool;
        var aTarget7: Entity;
        var dir2: Int;
        var var281: Int;
        var aTarget8: Entity;
        var var296: Float;
        var var298: Float;
        var var308: Float;
        var var323: Float;
        var aTarget9: Entity;
        var var332: Float;
        var var334: Float;
        var var344: Float;
        var var358: Float;
        var var46: Bool;
        var aTarget10: Entity;
        var var370: Float;
        var aTarget3: Entity;
        var var391: Int;
        var var405: Float;
        var var406: Float;
        var var414: Float;
        var var421: Float;
        var var428: Float;
        var aTarget4: Entity;
        var dir3: Int;
        var var431: Int;
        var var50: Bool;
        var var368: Bool;
        var pf: Platform;
        var var56: Bool;
        var var452: Bool;
        var aTarget11: Entity;
        var var475: Float;
        var var477: Float;
        var var487: Float;
        var var502: Float;
        var aTarget12: Entity;
        var var513: Float;
        var var515: Float;
        var var525: Float;
        var var540: Float;
        var var551: Bool;
        var aTarget13: Entity;
        var dir4: Int;
        var var557: Int;
        var var57: Bool;
        var frontArea2: tool.Area;
        var aTarget14: Entity;
        var var578: Float;
        var relativeTo2: Entity;
        var var609: Float;
        var relativeTo3: Entity;
        var var60: Bool;
        var var641: Float;
        var relativeTo4: Entity;
        var relativeTo5: Entity;
        var var63: Bool;
        var var698: Float;
        var relativeTo6: Entity;
        var relativeTo7: Entity;
        var var574: Bool;
        var var760: Float;
        var relativeTo8: Entity;
        var var786: Float;
        var relativeTo9: Entity;
        var var811: Bool;
        var var813: Float;
        var relativeTo10: Entity;
        var relativeTo11: Entity;
        var var866: Bool;
        var var868: Float;
        var relativeTo12: Entity;
        var relativeTo13: Entity;
        var var926: Float;
        var relativeTo14: Entity;
        var var942: Float;
        var relativeTo15: Entity;
        var relativeTo16: Entity;
        var var984: Float;
        var var994: Float;
        var var1024: Float;
        var relativeTo17: Entity;
        var var1054: Float;
        var relativeTo18: Entity;
        var var1082: Bool;
        var var1085: Float;
        var relativeTo19: Entity;
        var relativeTo20: Entity;
        var var1140: Bool;
        var var1143: Float;
        var relativeTo21: Entity;
        var relativeTo22: Entity;
        var aTarget15: Entity;
        var dir5: Int;
        var var1214: Int;
        var var1227: Bool;
        var aTarget16: Entity;
        var var1230: Float;
        var var1232: Float;
        var var1242: Float;
        var var1257: Float;
        var var1210: Bool;
        if (this._level.game.hasCinematic() || this.isBeaten) {
            return;
        }
        if (this.nemesisTarget != null && this.move.canGoto(this.nemesisTarget.cx, this.cy)) {
            super.setAttackTarget(this.nemesisTarget);
        } else {
            if (this.aTarget == null || !this.move.canGoto(this.aTarget.cx, this.cy)) {
                doorSocle = super.getNearestEtheralDoor();
                if (doorSocle != null) {
                    super.setAttackTarget(doorSocle);
                }
            }
        }
        if (this.aTarget != null && !super.hasSkillCharging() && !this.isDashing && !this.cd.fastCheck.exists(1774190592)) {
            if (this.isInDanger) {
                aTarget5 = this.aTarget;
                if (aTarget5 == null) {
                    var14 = 99999.0;
                } else {
                    if (aTarget5 == null) {
                        var81 = 99999.0;
                    } else {
                        var87 = this.cx + this.xr - (aTarget5.cx + aTarget5.xr);
                        var100 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget5.cy + aTarget5.yr - 0.020833333333333332 * aTarget5.hei);
                        var81 = var87 * var87 + var100 * var100;
                    }
                    var14 = Math.sqrt(var81);
                }
                var16 = this.midRangeMax;
                if (var14 < var16 && !this.move.hasTarget()) {
                    aTarget2 = this.aTarget;
                    move2 = this.move;
                    cx2 = this.cx;
                    if (aTarget2 == null) {
                        var22 = this.dir;
                    } else {
                        var22 = ((aTarget2.cx + aTarget2.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                    }
                    if (!move2.goto(cx2 + 3 * -var22, this.cy)) {
                        super.lookAtDelayed(this.aTarget);
                    }
                } else {
                    if (!this.move.hasTarget()) {
                        super.lookAtDelayed(this.aTarget);
                    }
                }
            } else {
                if ((cast this.nemesisTarget : en.Hero).collisionMode == CollisionMode.WallGrab) {
                    this.startDanger(0.5);
                } else {
                    aTarget6 = this.aTarget;
                    if (aTarget6 == null) {
                        var129 = 99999.0;
                    } else {
                        if (aTarget6 == null) {
                            var16 = 99999.0;
                        } else {
                            var140 = this.cx + this.xr - (aTarget6.cx + aTarget6.xr);
                            var154 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget6.cy + aTarget6.yr - 0.020833333333333332 * aTarget6.hei);
                            var16 = var140 * var140 + var154 * var154;
                        }
                        var129 = Math.sqrt(var16);
                    }
                    if (var129 > 3.0) {
                        this.move.goto(this.aTarget.cx, this.cy);
                    } else {
                        this.move.stop();
                        super.lookAtDelayed(this.aTarget);
                    }
                }
            }
        }
        if (this._level != null) {
            if (this._level == null) {
                var29 = null;
            } else {
                var29 = this._level.map;
            }
            if (var29 != null) {
                if (this._level == null) {
                    var172 = null;
                } else {
                    var172 = this._level.map;
                }
                cx3 = this.cx;
                var177 = this.cy + 1;
                if (cx3 < 0 || cx3 >= var172.wid || var177 < 0 || var177 >= var172.hei || var172.collisions[cx3 + var177 * var172.wid] & 1 != 0) {
                    yr2 = this.yr;
                    if (this._level == null) {
                        var31 = null;
                    } else {
                        var31 = this._level.map;
                    }
                    var16 = var31.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (yr2 >= var16 && this.dy == 0.0) {
                        var36 = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var205 = null;
                            } else {
                                var205 = this._level.map;
                            }
                            var207 = this.cx;
                            var208 = this.cy;
                            var36 = var207 >= 0 && var207 < var205.wid && var208 >= 0 && var208 < var205.hei && var205.collisions[var207 + var208 * var205.wid] & 512 != 0;
                        } else {
                            var36 = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var205 = null;
                        } else {
                            var205 = this._level.map;
                        }
                        var207 = this.cx;
                        var208 = this.cy;
                        var36 = var207 >= 0 && var207 < var205.wid && var208 >= 0 && var208 < var205.hei && var205.collisions[var207 + var208 * var205.wid] & 512 != 0;
                    } else {
                        var36 = false;
                    }
                }
            } else {
                var36 = false;
            }
        } else {
            var36 = false;
        }
        if (var36 && !super.aiLocked() && this.aTarget != null && this.aTarget.life > 0 && !super.hasSkillCharging() && !this.circleShurikenAreVisible() && !this.isDashing && !this.cd.fastCheck.exists(1761607680) && !this.cd.fastCheck.exists(1774190592)) {
            if (this.smokeBombAttk != null && this.smokeBombAttk.isReady()) {
                if (!super.moveBlocked() && this.isInDanger) {
                    nemesisTarget2 = this.nemesisTarget;
                    if (nemesisTarget2 == null) {
                        var245 = 99999.0;
                    } else {
                        if (nemesisTarget2 == null) {
                            var247 = 99999.0;
                        } else {
                            var257 = this.cx + this.xr - (nemesisTarget2.cx + nemesisTarget2.xr);
                            var270 = this.cy + this.yr - 0.020833333333333332 * this.hei - (nemesisTarget2.cy + nemesisTarget2.yr - 0.020833333333333332 * nemesisTarget2.hei);
                            var247 = var257 * var257 + var270 * var270;
                        }
                        var245 = Math.sqrt(var247);
                    }
                    var40 = var245 < this.shortRangeMax;
                } else {
                    var40 = false;
                }
            } else {
                var40 = false;
            }
            if (var40) {
                this.smokeBombAttk.prepare(null);
            } else {
                aTarget7 = this.aTarget;
                dir2 = this.dir;
                if (aTarget7 == null) {
                    var281 = this.dir;
                } else {
                    var281 = ((aTarget7.cx + aTarget7.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                }
                if (dir2 == var281) {
                    aTarget8 = this.aTarget;
                    if (aTarget8 == null) {
                        var296 = 99999.0;
                    } else {
                        if (aTarget8 == null) {
                            var298 = 99999.0;
                        } else {
                            var308 = this.cx + this.xr - (aTarget8.cx + aTarget8.xr);
                            var323 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget8.cy + aTarget8.yr - 0.020833333333333332 * aTarget8.hei);
                            var298 = var308 * var308 + var323 * var323;
                        }
                        var296 = Math.sqrt(var298);
                    }
                    if (var296 >= this.midRangeMin) {
                        aTarget9 = this.aTarget;
                        if (aTarget9 == null) {
                            var332 = 99999.0;
                        } else {
                            if (aTarget9 == null) {
                                var334 = 99999.0;
                            } else {
                                var344 = this.cx + this.xr - (aTarget9.cx + aTarget9.xr);
                                var358 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget9.cy + aTarget9.yr - 0.020833333333333332 * aTarget9.hei);
                                var334 = var344 * var344 + var358 * var358;
                            }
                            var332 = Math.sqrt(var334);
                        }
                        var46 = var332 < this.rangeHook;
                    } else {
                        var46 = false;
                    }
                    if (var46) {
                        if (this.hookAttack != null && this.hookAttack.isReady()) {
                            aTarget10 = this.aTarget;
                            if (aTarget10 == null) {
                                var370 = 0.0;
                            } else {
                                var370 = Math.atan2((aTarget10.cy + aTarget10.yr) * 24.0 - aTarget10.hei * 0.5 - this.get_shootY(), (aTarget10.cx + aTarget10.xr) * 24.0 - this.get_shootX());
                            }
                            aTarget3 = this.aTarget;
                            if (aTarget3 == null) {
                                var391 = this.dir;
                            } else {
                                var391 = ((aTarget3.cx + aTarget3.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                            }
                            var405 = (var391 == 1 ? 0.0 : 3.14);
                            var406 = var370;
                            while (var406 < -3.141592653589793) {
                                var406 += 6.283185307179586;
                            }
                            while (var406 > 3.141592653589793) {
                                var406 -= 6.283185307179586;
                            }
                            var414 = var405;
                            while (var414 < -3.141592653589793) {
                                var414 += 6.283185307179586;
                            }
                            while (var414 > 3.141592653589793) {
                                var414 -= 6.283185307179586;
                            }
                            var421 = var406 - var414;
                            while (var421 < -3.141592653589793) {
                                var421 += 6.283185307179586;
                            }
                            while (var421 > 3.141592653589793) {
                                var421 -= 6.283185307179586;
                            }
                            var428 = (var421 < 0.0 ? -var421 : var421);
                            if (super.moveBlocked()) {
                                aTarget4 = this.aTarget;
                                dir3 = this.dir;
                                if (aTarget4 == null) {
                                    var431 = this.dir;
                                } else {
                                    var431 = ((aTarget4.cx + aTarget4.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                                }
                                var50 = dir3 == var431;
                            } else {
                                var50 = true;
                            }
                            var368 = var50 && var428 < 0.785;
                        } else {
                            var368 = false;
                        }
                    } else {
                        var368 = false;
                    }
                    if (var368) {
                        this.hookAttack.prepare(null);
                    } else {
                        if (this.dashAttk != null && this.dashAttk.isReady()) {
                            if (super.get_pf() != null && this.aTarget.get_pf() == super.get_pf() && this.aTarget.cx - super.get_pf().left >= 2) {
                                pf = super.get_pf();
                                var56 = pf.left + pf.wid - 1 - this.aTarget.cx < 2;
                            } else {
                                var56 = true;
                            }
                            if (var56) {
                                var452 = false;
                            } else {
                                if (!super.moveBlocked()) {
                                    aTarget11 = this.aTarget;
                                    if (aTarget11 == null) {
                                        var475 = 99999.0;
                                    } else {
                                        if (aTarget11 == null) {
                                            var477 = 99999.0;
                                        } else {
                                            var487 = this.cx + this.xr - (aTarget11.cx + aTarget11.xr);
                                            var502 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget11.cy + aTarget11.yr - 0.020833333333333332 * aTarget11.hei);
                                            var477 = var487 * var487 + var502 * var502;
                                        }
                                        var475 = Math.sqrt(var477);
                                    }
                                    var452 = var475 >= this.midRangeMax;
                                } else {
                                    var452 = false;
                                }
                            }
                        } else {
                            var452 = false;
                        }
                        if (var452) {
                            this.prepareDashAttk();
                        } else {
                            aTarget12 = this.aTarget;
                            if (aTarget12 == null) {
                                var513 = 99999.0;
                            } else {
                                if (aTarget12 == null) {
                                    var515 = 99999.0;
                                } else {
                                    var525 = this.cx + this.xr - (aTarget12.cx + aTarget12.xr);
                                    var540 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget12.cy + aTarget12.yr - 0.020833333333333332 * aTarget12.hei);
                                    var515 = var525 * var525 + var540 * var540;
                                }
                                var513 = Math.sqrt(var515);
                            }
                            if (this.shortRangeMax >= var513) {
                                if (this.frontAttk != null && this.frontAttk.isReady()) {
                                    if (this.isInDanger) {
                                        var551 = false;
                                    } else {
                                        if (super.moveBlocked()) {
                                            aTarget13 = this.aTarget;
                                            dir4 = this.dir;
                                            if (aTarget13 == null) {
                                                var557 = this.dir;
                                            } else {
                                                var557 = ((aTarget13.cx + aTarget13.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                                            }
                                            var57 = dir4 == var557;
                                        } else {
                                            var57 = true;
                                        }
                                        if (var57) {
                                            frontArea2 = this.frontArea;
                                            aTarget14 = this.aTarget;
                                            if (aTarget14.life > 0 && !aTarget14.destroyed) {
                                                if (aTarget14.useRectHitbox) {
                                                    if (frontArea2.isCircle) {
                                                        if (frontArea2.relativeTo == null) {
                                                            var578 = frontArea2.x;
                                                        } else {
                                                            relativeTo2 = frontArea2.relativeTo;
                                                            var578 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + frontArea2.x * frontArea2.relativeTo.dir;
                                                        }
                                                        if (var578 >= (aTarget14.cx + aTarget14.xr) * 24.0 - aTarget14.radius - frontArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                                            if (frontArea2.relativeTo == null) {
                                                                var609 = frontArea2.x;
                                                            } else {
                                                                relativeTo3 = frontArea2.relativeTo;
                                                                var609 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + frontArea2.x * frontArea2.relativeTo.dir;
                                                            }
                                                            var60 = var609 < (aTarget14.cx + aTarget14.xr) * 24.0 + aTarget14.radius + frontArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                                        } else {
                                                            var60 = false;
                                                        }
                                                        if (var60) {
                                                            if (frontArea2.relativeTo == null) {
                                                                var641 = frontArea2.y;
                                                            } else {
                                                                if (frontArea2.relativeTo.affects[0].length > 0) {
                                                                    relativeTo4 = frontArea2.relativeTo;
                                                                    var641 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - frontArea2.relativeTo.hei * 0.5 + frontArea2.y;
                                                                } else {
                                                                    relativeTo5 = frontArea2.relativeTo;
                                                                    var641 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + frontArea2.y;
                                                                }
                                                            }
                                                            var63 = var641 >= (aTarget14.cy + aTarget14.yr) * 24.0 - aTarget14.hei * 0.5 - aTarget14.hei * 0.5 - frontArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                                        } else {
                                                            var63 = false;
                                                        }
                                                        if (var63) {
                                                            if (frontArea2.relativeTo == null) {
                                                                var698 = frontArea2.y;
                                                            } else {
                                                                if (frontArea2.relativeTo.affects[0].length > 0) {
                                                                    relativeTo6 = frontArea2.relativeTo;
                                                                    var698 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - frontArea2.relativeTo.hei * 0.5 + frontArea2.y;
                                                                } else {
                                                                    relativeTo7 = frontArea2.relativeTo;
                                                                    var698 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + frontArea2.y;
                                                                }
                                                            }
                                                            var574 = var698 < (aTarget14.cy + aTarget14.yr) * 24.0 - aTarget14.hei * 0.5 + aTarget14.hei * 0.5 + frontArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                                        } else {
                                                            var574 = false;
                                                        }
                                                    } else {
                                                        if (frontArea2.relativeTo == null) {
                                                            var760 = frontArea2.x;
                                                        } else {
                                                            relativeTo8 = frontArea2.relativeTo;
                                                            var760 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + frontArea2.x * frontArea2.relativeTo.dir;
                                                        }
                                                        if (var760 >= (aTarget14.cx + aTarget14.xr) * 24.0 - aTarget14.radius - frontArea2.widPx * 0.5) {
                                                            if (frontArea2.relativeTo == null) {
                                                                var786 = frontArea2.x;
                                                            } else {
                                                                relativeTo9 = frontArea2.relativeTo;
                                                                var786 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + frontArea2.x * frontArea2.relativeTo.dir;
                                                            }
                                                            var811 = var786 < (aTarget14.cx + aTarget14.xr) * 24.0 + aTarget14.radius + frontArea2.widPx * 0.5;
                                                        } else {
                                                            var811 = false;
                                                        }
                                                        if (var811) {
                                                            if (frontArea2.relativeTo == null) {
                                                                var813 = frontArea2.y;
                                                            } else {
                                                                if (frontArea2.relativeTo.affects[0].length > 0) {
                                                                    relativeTo10 = frontArea2.relativeTo;
                                                                    var813 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - frontArea2.relativeTo.hei * 0.5 + frontArea2.y;
                                                                } else {
                                                                    relativeTo11 = frontArea2.relativeTo;
                                                                    var813 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + frontArea2.y;
                                                                }
                                                            }
                                                            var866 = var813 >= (aTarget14.cy + aTarget14.yr) * 24.0 - aTarget14.hei * 0.5 - aTarget14.hei * 0.5 - frontArea2.heiPx * 0.5;
                                                        } else {
                                                            var866 = false;
                                                        }
                                                        if (var866) {
                                                            if (frontArea2.relativeTo == null) {
                                                                var868 = frontArea2.y;
                                                            } else {
                                                                if (frontArea2.relativeTo.affects[0].length > 0) {
                                                                    relativeTo12 = frontArea2.relativeTo;
                                                                    var868 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - frontArea2.relativeTo.hei * 0.5 + frontArea2.y;
                                                                } else {
                                                                    relativeTo13 = frontArea2.relativeTo;
                                                                    var868 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + frontArea2.y;
                                                                }
                                                            }
                                                            var574 = var868 < (aTarget14.cy + aTarget14.yr) * 24.0 - aTarget14.hei * 0.5 + aTarget14.hei * 0.5 + frontArea2.heiPx * 0.5;
                                                        } else {
                                                            var574 = false;
                                                        }
                                                    }
                                                } else {
                                                    if (frontArea2.isCircle) {
                                                        if (frontArea2.relativeTo == null) {
                                                            var926 = frontArea2.x;
                                                        } else {
                                                            relativeTo14 = frontArea2.relativeTo;
                                                            var926 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + frontArea2.x * frontArea2.relativeTo.dir;
                                                        }
                                                        if (frontArea2.relativeTo == null) {
                                                            var942 = frontArea2.y;
                                                        } else {
                                                            if (frontArea2.relativeTo.affects[0].length > 0) {
                                                                relativeTo15 = frontArea2.relativeTo;
                                                                var942 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - frontArea2.relativeTo.hei * 0.5 + frontArea2.y;
                                                            } else {
                                                                relativeTo16 = frontArea2.relativeTo;
                                                                var942 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + frontArea2.y;
                                                            }
                                                        }
                                                        var984 = (aTarget14.cx + aTarget14.xr) * 24.0;
                                                        var994 = (aTarget14.cy + aTarget14.yr) * 24.0 - aTarget14.hei * 0.5;
                                                        var574 = (var926 - var984) * (var926 - var984) + (var942 - var994) * (var942 - var994) <= (frontArea2.widPx / 24.0 * 24.0 * 0.5 + aTarget14.radius) * (frontArea2.widPx / 24.0 * 24.0 * 0.5 + aTarget14.radius);
                                                    } else {
                                                        if (frontArea2.relativeTo == null) {
                                                            var1024 = frontArea2.x;
                                                        } else {
                                                            relativeTo17 = frontArea2.relativeTo;
                                                            var1024 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + frontArea2.x * frontArea2.relativeTo.dir;
                                                        }
                                                        if ((aTarget14.cx + aTarget14.xr) * 24.0 >= var1024 - frontArea2.widPx * 0.5 - aTarget14.radius * 0.75) {
                                                            if (frontArea2.relativeTo == null) {
                                                                var1054 = frontArea2.x;
                                                            } else {
                                                                relativeTo18 = frontArea2.relativeTo;
                                                                var1054 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + frontArea2.x * frontArea2.relativeTo.dir;
                                                            }
                                                            var1082 = (aTarget14.cx + aTarget14.xr) * 24.0 < var1054 + frontArea2.widPx * 0.5 + aTarget14.radius * 0.75;
                                                        } else {
                                                            var1082 = false;
                                                        }
                                                        if (var1082) {
                                                            if (frontArea2.relativeTo == null) {
                                                                var1085 = frontArea2.y;
                                                            } else {
                                                                if (frontArea2.relativeTo.affects[0].length > 0) {
                                                                    relativeTo19 = frontArea2.relativeTo;
                                                                    var1085 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - frontArea2.relativeTo.hei * 0.5 + frontArea2.y;
                                                                } else {
                                                                    relativeTo20 = frontArea2.relativeTo;
                                                                    var1085 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + frontArea2.y;
                                                                }
                                                            }
                                                            var1140 = (aTarget14.cy + aTarget14.yr) * 24.0 - aTarget14.hei * 0.5 >= var1085 - frontArea2.heiPx * 0.5 - aTarget14.radius * 0.75;
                                                        } else {
                                                            var1140 = false;
                                                        }
                                                        if (var1140) {
                                                            if (frontArea2.relativeTo == null) {
                                                                var1143 = frontArea2.y;
                                                            } else {
                                                                if (frontArea2.relativeTo.affects[0].length > 0) {
                                                                    relativeTo21 = frontArea2.relativeTo;
                                                                    var1143 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - frontArea2.relativeTo.hei * 0.5 + frontArea2.y;
                                                                } else {
                                                                    relativeTo22 = frontArea2.relativeTo;
                                                                    var1143 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + frontArea2.y;
                                                                }
                                                            }
                                                            var574 = (aTarget14.cy + aTarget14.yr) * 24.0 - aTarget14.hei * 0.5 < var1143 + frontArea2.heiPx * 0.5 + aTarget14.radius * 0.75;
                                                        } else {
                                                            var574 = false;
                                                        }
                                                    }
                                                }
                                            } else {
                                                var574 = false;
                                            }
                                        } else {
                                            var574 = false;
                                        }
                                        var551 = var574 && super.get_pf() == this.aTarget.get_pf();
                                    }
                                } else {
                                    var551 = false;
                                }
                            } else {
                                var551 = false;
                            }
                            if (var551) {
                                this.prepareFrontAttk();
                            } else {
                                if (this.shurikenShootAttk != null && this.shurikenShootAttk.isReady()) {
                                    if (super.moveBlocked()) {
                                        aTarget15 = this.aTarget;
                                        dir5 = this.dir;
                                        if (aTarget15 == null) {
                                            var1214 = this.dir;
                                        } else {
                                            var1214 = ((aTarget15.cx + aTarget15.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                                        }
                                        var1227 = dir5 == var1214;
                                    } else {
                                        var1227 = true;
                                    }
                                    if (var1227) {
                                        aTarget16 = this.aTarget;
                                        if (aTarget16 == null) {
                                            var1230 = 99999.0;
                                        } else {
                                            if (aTarget16 == null) {
                                                var1232 = 99999.0;
                                            } else {
                                                var1242 = this.cx + this.xr - (aTarget16.cx + aTarget16.xr);
                                                var1257 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget16.cy + aTarget16.yr - 0.020833333333333332 * aTarget16.hei);
                                                var1232 = var1242 * var1242 + var1257 * var1257;
                                            }
                                            var1230 = Math.sqrt(var1232);
                                        }
                                        var1210 = var1230 >= this.shortRangeMax;
                                    } else {
                                        var1210 = false;
                                    }
                                } else {
                                    var1210 = false;
                                }
                                if (var1210) {
                                    this.prepareShurikenAttk();
                                }
                            }
                        }
                    }
                }
            }
        }
    }

    public override function prepareLevelUp(): Void {
        if (this.isBeaten) {
            return;
        }
        super.prepareLevelUp();
    }

    public override function canLevelUp(): Bool {
        return super.canLevelUp() && !this.cd.fastCheck.exists(1761607680) && !this.isDashing && this.curFrontAttk == null;
    }

    public override function onBossLevelUp(): Void {
        var tct: TopClockTower;
        var gc: GameCinematic;
        super.onBossLevelUp();
        super.interruptSkills();
        this.curFrontAttk = null;
        this.spr.get_anim().stopWithStateAnims();
        if (this.dashAttk != null) {
            this.endDash(true);
        }
        this.setOutOfDanger();
        if (this.bossLevel == 1) {
            this.nDashAttk = 1;
            this.nFrontAttk = 1;
            this.nShurikenAttk = 1;
        } else {
            if (this.bossLevel == 2) {
                this.nDashAttk = 1;
                this.nFrontAttk = 2;
                this.nShurikenAttk = 3;
                this.doLevelUp();
            } else {
                if (this.bossLevel == 3) {
                    this.nDashAttk = 2;
                    this.nFrontAttk = 3;
                    this.nShurikenAttk = 5;
                    super.cleanDOT();
                    tct = (cast this._level.lDisp : TopClockTower);
                    if (!this._level.game.hero.onDieDone) {
                        gc = new GameCinematic();
                        gc.cm.__beginNewQueue();
                        gc.cm.__add(() -> this._level.viewport.track(this, null), 0, null);
                        gc.cm.__add(() -> this.lockAiS(99999.0), 0, null);
                        gc.cm.__add(() -> this.lookAt(this.nemesisTarget), 0, null);
                        gc.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "Finissons-en !", null), 9965584, null, null), 0, null);
                        if (this.bossRushModifiers.enabled && this.bossRushModifiers.heal > 0.0 && tct != null) {
                            gc.cm.__add(() -> tct.speedMult = -20.0, 0, null);
                            gc.cm.__add(() -> this._level.fx.timeDistorsionStart((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 192.0, 3591558), 0, null);
                            gc.cm.__add(function() {
        var cdInst: tool.Cooldown.CdInst;
        var arg0Cd: tool.Cooldown = this.cd;
        var var18: Float = Math.ffloor(5.0 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = arg0Cd.fastCheck.get(423624704);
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
                    cdInst = new tool.Cooldown.CdInst(423624704, var18);
                    arg0Cd.fastCheck.set(423624704, cdInst);
                    arg0Cd.cdList.push(cdInst);
                }
            }
        }
    }, 0, null);
                        }
                        gc.cm.__add(__anon_30031, 2000, null);
                        gc.cm.__add(() -> this.closeSay(), 0, null);
                        gc.cm.__add(() -> this.doLevelUp(), 0, null);
                        gc.cm.__add(__anon_30034, 2000, null);
                        gc.cm.__add(() -> this._level.viewport.track(this._level.game.hero, null), 0, null);
                        gc.cm.__add(function() {
        var var2: Null<Float> = 0.75;
        var var4: Null<Float> = 0.75;
        if (var4 == null) {
            var4 = 0.1;
        }
        if (var2 == null) {
            var2 = 0.35;
        }
        this._level.fx.customMask(16777215, cast(var2, Float), 0.04, cast(var4, Float), cast(var4, Float) * 1.5, null);
    }, 0, null);
                        gc.cm.__add(__anon_30037, 1250, null);
                        gc.cm.__add(function() {
        var cdInst: tool.Cooldown.CdInst;
        var arg0Cd: tool.Cooldown = this.cd;
        var var16: Float = Math.ffloor(this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = arg0Cd.fastCheck.get(1763704832);
        if (get2 == null || var16 >= get2.frames || !false) {
            if (var16 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    arg0Cd.cdList.remove(get2);
                    get2.frames = 0.0;
                    arg0Cd.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var16;
                } else {
                    cdInst = new tool.Cooldown.CdInst(1763704832, var16);
                    arg0Cd.fastCheck.set(1763704832, cdInst);
                    arg0Cd.cdList.push(cdInst);
                }
            }
        }
    }, 0, null);
                        gc.cm.__add(() -> gc.destroyed = true, 0, null);
                    }
                    if (this.bossRushModifiers.enabled && this.bossRushModifiers.heal > 0.0) {
                        this.delayer.addS(null, function() {
        var cdInst: tool.Cooldown.CdInst;
        var duration: Int = 3;
        new pow.Heal(this, Std.int((this.maxLife - this.life) * this.bossRushModifiers.heal), (duration : Float), null);
        var arg0Cd: tool.Cooldown = this.cd;
        var var30: Float = Math.ffloor(duration * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = arg0Cd.fastCheck.get(1767899136);
        if (get2 == null || var30 >= get2.frames || !false) {
            if (var30 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    arg0Cd.cdList.remove(get2);
                    get2.frames = 0.0;
                    arg0Cd.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var30;
                } else {
                    cdInst = new tool.Cooldown.CdInst(1767899136, var30);
                    arg0Cd.fastCheck.set(1767899136, cdInst);
                    arg0Cd.cdList.push(cdInst);
                }
            }
        }
    }, 5.0);
                    }
                    this.offsetCamY = -100;
                }
            }
        }
    }

    public override function tryToPreventDeath(a: tool.atk.AttackData, prevLife: Float): Bool {
        var var29: LevelMap;
        var var104: Float;
        var var105: Float;
        var var112: Float;
        var var125: Float;
        var var132: Int;
        var nemesisTarget3: Entity;
        var var136: Float;
        var var144: Float;
        var var147: Float;
        var var151: Float;
        var nemesisTarget4: Entity;
        var var164: Float;
        var var171: Float;
        var var174: Float;
        var var177: Float;
        var var47: Bool;
        var var188: Float;
        var var196: Float;
        var var199: Float;
        var var203: Float;
        var var213: Bool;
        var var218: Int;
        var var237: Float;
        var var239: Float;
        var var249: Float;
        var var264: Float;
        super.tryToPreventDeath(a, prevLife);
        this.life = 1;
        this.isBeaten = true;
        HUD.ME.hideBossBar();
        this.disableDeathSplatter = true;
        for (sp in this.radiusSwords) {
            sp.hide();
        }
        var tct: TopClockTower = (cast this._level.lDisp : TopClockTower);
        if (tct != null) {
            tct.clockIsBroken = true;
        }
        super.setAffectS(5, 99999.0, 0.0, null);
        super.lockAiS(99999.0);
        this.move.stop();
        Boot.ME.slowMo(1.5, 0.35, true, null);
        for (b in (cast pr.Level.inlineL41(this._level.entitiesByClass, 40487) : Array<en.mob.boss.TimeKeeperSword>)) {
            b.destroy();
        }
        if (this._level == null) {
            var29 = null;
        } else {
            var29 = this._level.map;
        }
        var cx2: Int = this.cx;
        var groundY: Int = var29.getGroundY(cx2, this.cy);
        var tpf: Platform = var29.platformGrid[cx2 + groundY * var29.wid];
        var var93: Int = tpf.left + 4;
        var nextX: Int = var93 + Std.random(tpf.left + tpf.wid - 1 - 4 - var93 + 1);
        var nemesisTarget2: Entity = this.nemesisTarget;
        if (nemesisTarget2 == null) {
            var104 = 99999.0;
        } else {
            if (nemesisTarget2 == null) {
                var105 = 99999.0;
            } else {
                var112 = this.cx + this.xr - (nemesisTarget2.cx + nemesisTarget2.xr);
                var125 = this.cy + this.yr - 0.020833333333333332 * this.hei - (nemesisTarget2.cy + nemesisTarget2.yr - 0.020833333333333332 * nemesisTarget2.hei);
                var105 = var112 * var112 + var125 * var125;
            }
            var104 = Math.sqrt(var105);
        }
        if (var104 < 8.0) {
            var tries: Int = 20;
            while (true) {
                var132 = tries;
                tries--;
                if (var132 > 0) {
                    nemesisTarget3 = this.nemesisTarget;
                    var136 = nemesisTarget3.cx + nemesisTarget3.xr;
                    var144 = nemesisTarget3.cy + nemesisTarget3.yr - 0.020833333333333332 * nemesisTarget3.hei;
                    var147 = nextX + 0.5;
                    var151 = tpf.walkY + 0.5;
                    if (!(Math.sqrt((var136 - var147) * (var136 - var147) + (var144 - var151) * (var144 - var151)) < 8.0)) {
                        nemesisTarget4 = this.nemesisTarget;
                        var164 = nemesisTarget4.cx + nemesisTarget4.xr;
                        var171 = nemesisTarget4.cy + nemesisTarget4.yr - 0.020833333333333332 * nemesisTarget4.hei;
                        var174 = nextX + 0.5;
                        var177 = tpf.walkY + 0.5;
                        var47 = Math.sqrt((var164 - var174) * (var164 - var174) + (var171 - var177) * (var171 - var177)) >= 15.0;
                    } else {
                        var47 = true;
                    }
                    if (!var47) {
                        var188 = this.cx + this.xr;
                        var196 = this.cy + this.yr - 0.020833333333333332 * this.hei;
                        var199 = nextX + 0.5;
                        var203 = tpf.walkY + 0.5;
                        var213 = Math.sqrt((var188 - var199) * (var188 - var199) + (var196 - var203) * (var196 - var203)) < 5.0;
                    } else {
                        var213 = true;
                    }
                } else {
                    var213 = false;
                }
                if (!var213) {
                    break;
                }
                var218 = tpf.left + 4;
                nextX = var218 + Std.random(tpf.left + tpf.wid - 1 - 4 - var218 + 1);
            }
        }
        var portal: Array<en.inter.Portal> = ([] : Array<en.inter.Portal>);
        if (this._level.game.hero.onDieDone) {
            return true;
        }
        var gc: GameCinematic = new GameCinematic();
        gc.cm.__beginNewQueue();
        gc.cm.__add(__anon_30056, 700, null);
        var nemesisTarget5: Entity = this.nemesisTarget;
        if (nemesisTarget5 == null) {
            var237 = 99999.0;
        } else {
            if (nemesisTarget5 == null) {
                var239 = 99999.0;
            } else {
                var249 = this.cx + this.xr - (nemesisTarget5.cx + nemesisTarget5.xr);
                var264 = this.cy + this.yr - 0.020833333333333332 * this.hei - (nemesisTarget5.cy + nemesisTarget5.yr - 0.020833333333333332 * nemesisTarget5.hei);
                var239 = var249 * var249 + var264 * var264;
            }
            var237 = Math.sqrt(var239);
        }
        if (var237 < 8.0) {
            gc.cm.__add(() -> this._level.fx.smokeBombOpaque((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 96.0, 15132390, null), 0, null);
            gc.cm.__add((__anon_30058).bind(__ClosureCtx_15213.Ctx(tpf, nextX, this)), 0, null);
            gc.cm.__add(() -> this.nemesisTarget.lookAt(this), 0, null);
            gc.cm.__add(() -> this._level.fx.berserkEndSmokeBomb((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 96.0, 15457044), 0, null);
            gc.cm.__add(__anon_30061, 500, null);
        }
        gc.cm.__add(() -> this._level.viewport.track(this, null), 0, null);
        gc.cm.__add(() -> this.lookAt(this.nemesisTarget), 0, null);
        gc.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "Ca va mal finir...", null), null, null, null), 0, null);
        gc.cm.__add(__anon_30065, 0, "");
        gc.cm.__add(() -> this.closeSay(), 0, null);
        gc.cm.__add(() -> {
        var portal2: en.inter.Portal = new en.inter.Portal(this._level, this.cx, this.cy + 1, null, false);
        portal2.init();
        var var11: Array<en.inter.Portal> = portal;
        var11[0] = portal2;
        return;
    }, 0, null);
        gc.cm.__add(() -> portal[0].setPosPixel((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 + 14.0), 0, null);
        gc.cm.__add(() -> this._level.fx.portalStart((portal[0].cx + portal[0].xr) * 24.0, (portal[0].cy + portal[0].yr) * 24.0 - portal[0].hei * 0.5, 8450041, 16301458), 0, null);
        gc.cm.__add(() -> portal[0].lightVisible = true, 0, null);
        gc.cm.__add(() -> this.spr.get_anim().play("idleCast", null, null).stopOnLastFrame().onEnd((__anon_30072).bind(this)), 0, null);
        gc.cm.__add(__anon_30073, 1100, null);
        gc.cm.__add(() -> portal[0].show(), 0, null);
        gc.cm.__add(__anon_30075, 800, null);
        gc.cm.__add(function() {
        var var2: Null<Float> = 0.6;
        var var4: Null<Float> = 0.4;
        if (var4 == null) {
            var4 = 0.1;
        }
        if (var2 == null) {
            var2 = 0.35;
        }
        this._level.fx.customMask(16777215, cast(var2, Float), 0.04, cast(var4, Float), cast(var4, Float) * 1.5, null);
    }, 0, null);
        gc.cm.__add(() -> this.set_sprAlpha(0.0), 0, null);
        gc.cm.__add(__anon_30078, 600, null);
        gc.cm.__add(function() {
        var arg0Cd: tool.Cooldown = this.cd;
        var get2: tool.Cooldown.CdInst = arg0Cd.fastCheck.get(1776287744);
        if (get2 != null) {
            arg0Cd.cdList.remove(get2);
            get2.frames = 0.0;
            arg0Cd.fastCheck.remove(get2.k);
        }
    }, 0, null);
        gc.cm.__add(() -> this.cameraTrackingDisabled = true, 0, null);
        gc.cm.__add(() -> portal[0].close(), 0, null);
        gc.cm.__add(() -> this._level.fx.portalEnd((portal[0].cx + portal[0].xr) * 24.0, (portal[0].cy + portal[0].yr) * 24.0 - portal[0].hei * 0.5, 8450041), 0, null);
        gc.cm.__add(__anon_30083, 800, null);
        gc.cm.__add(() -> this._level.viewport.track(this.nemesisTarget, null), 0, null);
        gc.cm.__add(__anon_30085, 500, null);
        gc.cm.__add(() -> this.nemesisTarget.spr.get_anim().play("what", null, null).stopOnLastFrame(), 0, null);
        gc.cm.__add(__anon_30087, 1500, null);
        gc.cm.__add(() -> this.kill(), 0, null);
        gc.cm.__add(() -> gc.destroyed = true, 0, null);
        super.notifyHeroOfDeath();
        return true;
    }

    public override function onDie(): Void {
        if (this._level.game.isBossRush()) {
            this._level.game.bossRush.onBossDeath(this);
        }
        super.onDie();
        Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/gpfeedback/jingle_boss_win.wav", hxd.res.Sound) : hxd.res.Sound), null);
        this._level.lAudio.playEventOn((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_berserk_die.wav", hxd.res.Sound) : hxd.res.Sound), this, null, null, null);
        if (!this._level.game.isTraining()) {
            for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 47407) : Array<en.inter.ForceField>)) {
                e.open();
            }
            for (e1 in (cast pr.Level.inlineL41(this._level.entitiesByClass, 30847) : Array<en.inter.door.BossDoor>)) {
                e1.openAndUnlock();
            }
            Achievements.setAchievement(EAchievement.FIGHT_BEAT_BERSERK);
            if (this._level.game.hero.shouldGetFlawlessAchievement()) {
                Achievements.setAchievement(EAchievement.FIGHT_BEAT_BERSERK_NODAMAGE);
            }
            this._level.game.hero.noDamageDuringBossBattle = null;
        }
        if (this._level.viewport.tracked != this._level.game.hero) {
            this._level.viewport.track(this._level.game.hero, null);
        }
        for (sp in this.radiusSwords) {
            sp.hide();
        }
        var cd2: tool.Cooldown = this.cd;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1759510528);
        if (get2 != null) {
            cd2.cdList.remove(get2);
            get2.frames = 0.0;
            cd2.fastCheck.remove(get2.k);
        }
    }

    public override function dispose(): Void {
        super.dispose();
        this.hook.destroyed = true;
        this.hook = null;
        for (o in this.onions) {
            if (o != null && o.parent != null) {
                o.parent.removeChild(o);
            }
        }
        for (rs in this.radiusSwords) {
            rs.destroy();
        }
        this.radiusSwords = ([] : Array<RadiusSword>);
        if (this.shuLaunch != null) {
            var shuLaunch2: HSprite = this.shuLaunch;
            if (shuLaunch2 != null && shuLaunch2.parent != null) {
                shuLaunch2.parent.removeChild(shuLaunch2);
            }
        }
        this.shuLaunch = null;
        for (be in (cast pr.Level.inlineL41(this._level.entitiesByClass, 40487) : Array<en.mob.boss.TimeKeeperSword>)) {
            be.destroy();
        }
        for (be1 in (cast pr.Level.inlineL41(this._level.entitiesByClass, 12895) : Array<en.bu.TimeKeeperShuriken>)) {
            be1.destroy();
        }
    }

    public override function fixedUpdate(): Void {
        var nemesisTarget2: Entity;
        var var74: Float;
        var var75: Float;
        var var82: Float;
        var var95: Float;
        var nemesisTarget3: Entity;
        var var113: Float;
        var var115: Float;
        var var125: Float;
        var var140: Float;
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
        var e: tool.Team.TeamIterator;
        var var161: tool.Team;
        var e1: Entity;
        var levelUpRadiusArea2: tool.Area;
        var var171: Float;
        var relativeTo3: Entity;
        var cx2: Int;
        var cx3: Float;
        var xr2: Float;
        var var178: Float;
        var relativeTo2: Entity;
        var e1Cx: Int;
        var e1Cx2: Float;
        var e1Xr: Float;
        var var188: Float;
        var e1Radius: Float;
        var var190: Float;
        var widPx2: Float;
        var var202: Float;
        var relativeTo4: Entity;
        var cx4: Int;
        var cx5: Float;
        var xr3: Float;
        var var209: Float;
        var relativeTo5: Entity;
        var e1Cx3: Int;
        var e1Cx4: Float;
        var e1Xr2: Float;
        var var220: Float;
        var e1Radius2: Float;
        var var222: Float;
        var widPx3: Float;
        var var42: Bool;
        var var234: Float;
        var relativeTo6: Entity;
        var relativeTo7: Entity;
        var cy2: Int;
        var cy3: Float;
        var yr2: Float;
        var var247: Float;
        var relativeTo8: Entity;
        var relativeTo9: Entity;
        var cy4: Int;
        var cy5: Float;
        var yr3: Float;
        var var260: Float;
        var hei2: Float;
        var e1Cy: Int;
        var e1Cy2: Float;
        var e1Yr: Float;
        var var271: Float;
        var e1Hei: Float;
        var var275: Float;
        var e1Hei2: Float;
        var var279: Float;
        var widPx4: Float;
        var var45: Bool;
        var var291: Float;
        var relativeTo10: Entity;
        var relativeTo11: Entity;
        var cy6: Int;
        var cy7: Float;
        var yr4: Float;
        var var307: Float;
        var relativeTo12: Entity;
        var relativeTo13: Entity;
        var cy8: Int;
        var cy9: Float;
        var yr5: Float;
        var var320: Float;
        var hei3: Float;
        var e1Cy3: Int;
        var e1Cy4: Float;
        var e1Yr2: Float;
        var var331: Float;
        var e1Hei3: Float;
        var var335: Float;
        var e1Hei4: Float;
        var var339: Float;
        var widPx5: Float;
        var var168: Bool;
        var var353: Float;
        var relativeTo14: Entity;
        var cx6: Int;
        var cx7: Float;
        var xr4: Float;
        var var360: Float;
        var relativeTo15: Entity;
        var e1Cx5: Int;
        var e1Cx6: Float;
        var e1Xr3: Float;
        var var371: Float;
        var e1Radius3: Float;
        var var373: Float;
        var widPx6: Float;
        var var379: Float;
        var relativeTo16: Entity;
        var cx8: Int;
        var cx9: Float;
        var xr5: Float;
        var var386: Float;
        var relativeTo17: Entity;
        var e1Cx7: Int;
        var e1Cx8: Float;
        var e1Xr4: Float;
        var var397: Float;
        var e1Radius4: Float;
        var var399: Float;
        var widPx7: Float;
        var var404: Bool;
        var var406: Float;
        var relativeTo18: Entity;
        var relativeTo19: Entity;
        var cy10: Int;
        var cy11: Float;
        var yr6: Float;
        var var422: Float;
        var relativeTo20: Entity;
        var relativeTo21: Entity;
        var cy12: Int;
        var cy13: Float;
        var yr7: Float;
        var var435: Float;
        var hei4: Float;
        var e1Cy5: Int;
        var e1Cy6: Float;
        var e1Yr3: Float;
        var var446: Float;
        var e1Hei5: Float;
        var var450: Float;
        var e1Hei6: Float;
        var var454: Float;
        var heiPx2: Float;
        var var459: Bool;
        var var461: Float;
        var relativeTo22: Entity;
        var relativeTo23: Entity;
        var cy14: Int;
        var cy15: Float;
        var yr8: Float;
        var var477: Float;
        var relativeTo24: Entity;
        var relativeTo25: Entity;
        var cy16: Int;
        var cy17: Float;
        var yr9: Float;
        var var490: Float;
        var hei5: Float;
        var e1Cy7: Int;
        var e1Cy8: Float;
        var e1Yr4: Float;
        var var501: Float;
        var e1Hei7: Float;
        var var505: Float;
        var e1Hei8: Float;
        var var509: Float;
        var heiPx3: Float;
        var var519: Float;
        var relativeTo26: Entity;
        var cx10: Int;
        var cx11: Float;
        var xr6: Float;
        var var524: Float;
        var relativeTo27: Entity;
        var var535: Float;
        var relativeTo28: Entity;
        var relativeTo29: Entity;
        var cy18: Int;
        var cy19: Float;
        var yr10: Float;
        var var549: Float;
        var relativeTo30: Entity;
        var relativeTo31: Entity;
        var cy20: Int;
        var cy21: Float;
        var yr11: Float;
        var var563: Float;
        var hei6: Float;
        var e1Cx9: Int;
        var e1Cx10: Float;
        var e1Xr5: Float;
        var var577: Float;
        var e1Cy9: Int;
        var e1Cy10: Float;
        var e1Yr5: Float;
        var var583: Float;
        var e1Hei9: Float;
        var var587: Float;
        var widPx8: Float;
        var var601: Float;
        var e1Radius5: Float;
        var var603: Float;
        var widPx9: Float;
        var var606: Float;
        var e1Radius6: Float;
        var var617: Float;
        var relativeTo32: Entity;
        var cx12: Int;
        var cx13: Float;
        var xr7: Float;
        var var622: Float;
        var relativeTo33: Entity;
        var e1Cx11: Int;
        var e1Cx12: Float;
        var e1Xr6: Float;
        var var636: Float;
        var widPx10: Float;
        var var640: Float;
        var e1Radius7: Float;
        var var647: Float;
        var relativeTo34: Entity;
        var cx14: Int;
        var cx15: Float;
        var xr8: Float;
        var var652: Float;
        var relativeTo35: Entity;
        var e1Cx13: Int;
        var e1Cx14: Float;
        var e1Xr7: Float;
        var var664: Float;
        var widPx11: Float;
        var var670: Float;
        var e1Radius8: Float;
        var var675: Bool;
        var var678: Float;
        var relativeTo36: Entity;
        var relativeTo37: Entity;
        var cy22: Int;
        var cy23: Float;
        var yr12: Float;
        var var692: Float;
        var relativeTo38: Entity;
        var relativeTo39: Entity;
        var cy24: Int;
        var cy25: Float;
        var yr13: Float;
        var var706: Float;
        var hei7: Float;
        var e1Cy11: Int;
        var e1Cy12: Float;
        var e1Yr6: Float;
        var var720: Float;
        var e1Hei10: Float;
        var var724: Float;
        var heiPx4: Float;
        var var728: Float;
        var e1Radius9: Float;
        var var733: Bool;
        var var736: Float;
        var relativeTo40: Entity;
        var relativeTo41: Entity;
        var cy26: Int;
        var cy27: Float;
        var yr14: Float;
        var var750: Float;
        var relativeTo42: Entity;
        var relativeTo43: Entity;
        var cy28: Int;
        var cy29: Float;
        var yr15: Float;
        var var764: Float;
        var hei8: Float;
        var e1Cy13: Int;
        var e1Cy14: Float;
        var e1Yr7: Float;
        var var778: Float;
        var e1Hei11: Float;
        var var782: Float;
        var heiPx5: Float;
        var var786: Float;
        var e1Radius10: Float;
        var cd3: tool.Cooldown;
        var var795: Int;
        var var797: Int;
        var cd2: tool.Cooldown;
        var var800: Float;
        var fastCheck2: haxe.ds.IntMap<tool.Cooldown.CdInst>;
        var var803: Bool;
        var var808: Float;
        var fastCheck3: haxe.ds.IntMap<tool.Cooldown.CdInst>;
        var get2: tool.Cooldown.CdInst;
        var cdList2: Array<tool.Cooldown.CdInst>;
        var cdInst: tool.Cooldown.CdInst;
        var fastCheck4: haxe.ds.IntMap<tool.Cooldown.CdInst>;
        var var824: Bool;
        var brutalityTier2: Int;
        var a: tool.atk.AttackData;
        var cd4: tool.Cooldown;
        var cd5: tool.Cooldown;
        var oldSkillInfos: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
        var var842: Float;
        var var846: Bool;
        var var851: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var var872: Bool;
        var bs: en.mob.boss.TimeKeeperSword;
        var cd6: tool.Cooldown;
        var var895: Float;
        var var899: Bool;
        var var904: Float;
        var get4: tool.Cooldown.CdInst;
        var cdInst3: tool.Cooldown.CdInst;
        var var925: Bool;
        var rndX: Int;
        var bs1: en.mob.boss.TimeKeeperSword;
        var var956: Room;
        var var63: LevelMap;
        var var964: Room;
        var var966: LevelMap;
        var var989: Bool;
        super.fixedUpdate();
        if (this._level.game.hasCinematic()) {
            super.removeAllAffects(9);
            return;
        }
        if (this.isDashing && super.get_mvWalk().curJump == null) {
            if (super.isReady()) {
                if (this.dx != 0.0) {
                    if (this.spr.groupName == "dash") {
                        this.spr.get_anim().play("dashIdle", null, null).stopOnLastFrame();
                    }
                } else {
                    this.endDash(false);
                }
            } else {
                this.move.stop();
                super.cancelVelocities();
            }
        }
        if (super.isReady()) {
            if (this.isInDanger) {
                nemesisTarget2 = this.nemesisTarget;
                if (nemesisTarget2 == null) {
                    var74 = 99999.0;
                } else {
                    if (nemesisTarget2 == null) {
                        var75 = 99999.0;
                    } else {
                        var82 = this.cx + this.xr - (nemesisTarget2.cx + nemesisTarget2.xr);
                        var95 = this.cy + this.yr - 0.020833333333333332 * this.hei - (nemesisTarget2.cy + nemesisTarget2.yr - 0.020833333333333332 * nemesisTarget2.hei);
                        var75 = var82 * var82 + var95 * var95;
                    }
                    var74 = Math.sqrt(var75);
                }
                if (var74 < this.dangerRange) {
                    this.timeBeforeDanger += 0.1;
                }
                this.timeBeforeDanger -= 0.3;
                if (this.timeBeforeDanger < 0.0 && !super.hasSkillCharging()) {
                    this.setOutOfDanger();
                }
            } else {
                nemesisTarget3 = this.nemesisTarget;
                if (nemesisTarget3 == null) {
                    var113 = 99999.0;
                } else {
                    if (nemesisTarget3 == null) {
                        var115 = 99999.0;
                    } else {
                        var125 = this.cx + this.xr - (nemesisTarget3.cx + nemesisTarget3.xr);
                        var140 = this.cy + this.yr - 0.020833333333333332 * this.hei - (nemesisTarget3.cy + nemesisTarget3.yr - 0.020833333333333332 * nemesisTarget3.hei);
                        var115 = var125 * var125 + var140 * var140;
                    }
                    var113 = Math.sqrt(var115);
                }
                if (var113 < this.dangerRange) {
                    this.timeBeforeDanger += 0.1;
                }
                if (this.checkIsDanger < this.timeBeforeDanger && !super.hasSkillCharging()) {
                    this.startDanger();
                }
            }
            if (this.cd.fastCheck.exists(1761607680)) {
                inf = super.getOldSkillInfos("levelUpRadius");
                if (ui.Console.ME.flags.exists("area")) {
                    this._level.fx.debugArea(this.levelUpRadiusArea, null);
                }
                if (this._team == null) {
                    e = null;
                } else {
                    var161 = this._team;
                    e = var161.opponentsIterator.reset(var161);
                }
                while (e.hasNext()) {
                    e1 = e.next();
                    levelUpRadiusArea2 = this.levelUpRadiusArea;
                    if (e1.life > 0 && !e1.destroyed) {
                        if (e1.useRectHitbox) {
                            if (levelUpRadiusArea2.isCircle) {
                                if (levelUpRadiusArea2.relativeTo == null) {
                                    var171 = levelUpRadiusArea2.x;
                                } else {
                                    relativeTo3 = levelUpRadiusArea2.relativeTo;
                                    cx2 = relativeTo3.cx;
                                    cx3 = relativeTo3.cx;
                                    xr2 = relativeTo3.xr;
                                    var178 = (cx3 + relativeTo3.xr) * 24.0;
                                    relativeTo2 = levelUpRadiusArea2.relativeTo;
                                    var171 = var178 + levelUpRadiusArea2.x * levelUpRadiusArea2.relativeTo.dir;
                                }
                                e1Cx = e1.cx;
                                e1Cx2 = e1.cx;
                                e1Xr = e1.xr;
                                var188 = (e1Cx2 + e1.xr) * 24.0;
                                e1Radius = e1.radius;
                                var190 = var188 - e1.radius;
                                widPx2 = levelUpRadiusArea2.widPx;
                                if (var171 >= var190 - levelUpRadiusArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                    if (levelUpRadiusArea2.relativeTo == null) {
                                        var202 = levelUpRadiusArea2.x;
                                    } else {
                                        relativeTo4 = levelUpRadiusArea2.relativeTo;
                                        cx4 = relativeTo4.cx;
                                        cx5 = relativeTo4.cx;
                                        xr3 = relativeTo4.xr;
                                        var209 = (cx5 + relativeTo4.xr) * 24.0;
                                        relativeTo5 = levelUpRadiusArea2.relativeTo;
                                        var202 = var209 + levelUpRadiusArea2.x * levelUpRadiusArea2.relativeTo.dir;
                                    }
                                    e1Cx3 = e1.cx;
                                    e1Cx4 = e1.cx;
                                    e1Xr2 = e1.xr;
                                    var220 = (e1Cx4 + e1.xr) * 24.0;
                                    e1Radius2 = e1.radius;
                                    var222 = var220 + e1.radius;
                                    widPx3 = levelUpRadiusArea2.widPx;
                                    var42 = var202 < var222 + levelUpRadiusArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var42 = false;
                                }
                                if (var42) {
                                    if (levelUpRadiusArea2.relativeTo == null) {
                                        var234 = levelUpRadiusArea2.y;
                                    } else {
                                        relativeTo6 = levelUpRadiusArea2.relativeTo;
                                        if (levelUpRadiusArea2.relativeTo.affects[0].length > 0) {
                                            relativeTo7 = levelUpRadiusArea2.relativeTo;
                                            cy2 = relativeTo7.cy;
                                            cy3 = relativeTo7.cy;
                                            yr2 = relativeTo7.yr;
                                            var247 = (cy3 + relativeTo7.yr) * 24.0;
                                            relativeTo8 = levelUpRadiusArea2.relativeTo;
                                            var234 = var247 - levelUpRadiusArea2.relativeTo.hei * 0.5 + levelUpRadiusArea2.y;
                                        } else {
                                            relativeTo9 = levelUpRadiusArea2.relativeTo;
                                            cy4 = relativeTo9.cy;
                                            cy5 = relativeTo9.cy;
                                            yr3 = relativeTo9.yr;
                                            var260 = (cy5 + relativeTo9.yr) * 24.0;
                                            hei2 = relativeTo9.hei;
                                            var234 = var260 - relativeTo9.hei * 0.5 + levelUpRadiusArea2.y;
                                        }
                                    }
                                    e1Cy = e1.cy;
                                    e1Cy2 = e1.cy;
                                    e1Yr = e1.yr;
                                    var271 = (e1Cy2 + e1.yr) * 24.0;
                                    e1Hei = e1.hei;
                                    var275 = var271 - e1.hei * 0.5;
                                    e1Hei2 = e1.hei;
                                    var279 = var275 - e1.hei * 0.5;
                                    widPx4 = levelUpRadiusArea2.widPx;
                                    var45 = var234 >= var279 - levelUpRadiusArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var45 = false;
                                }
                                if (var45) {
                                    if (levelUpRadiusArea2.relativeTo == null) {
                                        var291 = levelUpRadiusArea2.y;
                                    } else {
                                        relativeTo10 = levelUpRadiusArea2.relativeTo;
                                        if (levelUpRadiusArea2.relativeTo.affects[0].length > 0) {
                                            relativeTo11 = levelUpRadiusArea2.relativeTo;
                                            cy6 = relativeTo11.cy;
                                            cy7 = relativeTo11.cy;
                                            yr4 = relativeTo11.yr;
                                            var307 = (cy7 + relativeTo11.yr) * 24.0;
                                            relativeTo12 = levelUpRadiusArea2.relativeTo;
                                            var291 = var307 - levelUpRadiusArea2.relativeTo.hei * 0.5 + levelUpRadiusArea2.y;
                                        } else {
                                            relativeTo13 = levelUpRadiusArea2.relativeTo;
                                            cy8 = relativeTo13.cy;
                                            cy9 = relativeTo13.cy;
                                            yr5 = relativeTo13.yr;
                                            var320 = (cy9 + relativeTo13.yr) * 24.0;
                                            hei3 = relativeTo13.hei;
                                            var291 = var320 - relativeTo13.hei * 0.5 + levelUpRadiusArea2.y;
                                        }
                                    }
                                    e1Cy3 = e1.cy;
                                    e1Cy4 = e1.cy;
                                    e1Yr2 = e1.yr;
                                    var331 = (e1Cy4 + e1.yr) * 24.0;
                                    e1Hei3 = e1.hei;
                                    var335 = var331 - e1.hei * 0.5;
                                    e1Hei4 = e1.hei;
                                    var339 = var335 + e1.hei * 0.5;
                                    widPx5 = levelUpRadiusArea2.widPx;
                                    var168 = var291 < var339 + levelUpRadiusArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var168 = false;
                                }
                            } else {
                                if (levelUpRadiusArea2.relativeTo == null) {
                                    var353 = levelUpRadiusArea2.x;
                                } else {
                                    relativeTo14 = levelUpRadiusArea2.relativeTo;
                                    cx6 = relativeTo14.cx;
                                    cx7 = relativeTo14.cx;
                                    xr4 = relativeTo14.xr;
                                    var360 = (cx7 + relativeTo14.xr) * 24.0;
                                    relativeTo15 = levelUpRadiusArea2.relativeTo;
                                    var353 = var360 + levelUpRadiusArea2.x * levelUpRadiusArea2.relativeTo.dir;
                                }
                                e1Cx5 = e1.cx;
                                e1Cx6 = e1.cx;
                                e1Xr3 = e1.xr;
                                var371 = (e1Cx6 + e1.xr) * 24.0;
                                e1Radius3 = e1.radius;
                                var373 = var371 - e1.radius;
                                widPx6 = levelUpRadiusArea2.widPx;
                                if (var353 >= var373 - levelUpRadiusArea2.widPx * 0.5) {
                                    if (levelUpRadiusArea2.relativeTo == null) {
                                        var379 = levelUpRadiusArea2.x;
                                    } else {
                                        relativeTo16 = levelUpRadiusArea2.relativeTo;
                                        cx8 = relativeTo16.cx;
                                        cx9 = relativeTo16.cx;
                                        xr5 = relativeTo16.xr;
                                        var386 = (cx9 + relativeTo16.xr) * 24.0;
                                        relativeTo17 = levelUpRadiusArea2.relativeTo;
                                        var379 = var386 + levelUpRadiusArea2.x * levelUpRadiusArea2.relativeTo.dir;
                                    }
                                    e1Cx7 = e1.cx;
                                    e1Cx8 = e1.cx;
                                    e1Xr4 = e1.xr;
                                    var397 = (e1Cx8 + e1.xr) * 24.0;
                                    e1Radius4 = e1.radius;
                                    var399 = var397 + e1.radius;
                                    widPx7 = levelUpRadiusArea2.widPx;
                                    var404 = var379 < var399 + levelUpRadiusArea2.widPx * 0.5;
                                } else {
                                    var404 = false;
                                }
                                if (var404) {
                                    if (levelUpRadiusArea2.relativeTo == null) {
                                        var406 = levelUpRadiusArea2.y;
                                    } else {
                                        relativeTo18 = levelUpRadiusArea2.relativeTo;
                                        if (levelUpRadiusArea2.relativeTo.affects[0].length > 0) {
                                            relativeTo19 = levelUpRadiusArea2.relativeTo;
                                            cy10 = relativeTo19.cy;
                                            cy11 = relativeTo19.cy;
                                            yr6 = relativeTo19.yr;
                                            var422 = (cy11 + relativeTo19.yr) * 24.0;
                                            relativeTo20 = levelUpRadiusArea2.relativeTo;
                                            var406 = var422 - levelUpRadiusArea2.relativeTo.hei * 0.5 + levelUpRadiusArea2.y;
                                        } else {
                                            relativeTo21 = levelUpRadiusArea2.relativeTo;
                                            cy12 = relativeTo21.cy;
                                            cy13 = relativeTo21.cy;
                                            yr7 = relativeTo21.yr;
                                            var435 = (cy13 + relativeTo21.yr) * 24.0;
                                            hei4 = relativeTo21.hei;
                                            var406 = var435 - relativeTo21.hei * 0.5 + levelUpRadiusArea2.y;
                                        }
                                    }
                                    e1Cy5 = e1.cy;
                                    e1Cy6 = e1.cy;
                                    e1Yr3 = e1.yr;
                                    var446 = (e1Cy6 + e1.yr) * 24.0;
                                    e1Hei5 = e1.hei;
                                    var450 = var446 - e1.hei * 0.5;
                                    e1Hei6 = e1.hei;
                                    var454 = var450 - e1.hei * 0.5;
                                    heiPx2 = levelUpRadiusArea2.heiPx;
                                    var459 = var406 >= var454 - levelUpRadiusArea2.heiPx * 0.5;
                                } else {
                                    var459 = false;
                                }
                                if (var459) {
                                    if (levelUpRadiusArea2.relativeTo == null) {
                                        var461 = levelUpRadiusArea2.y;
                                    } else {
                                        relativeTo22 = levelUpRadiusArea2.relativeTo;
                                        if (levelUpRadiusArea2.relativeTo.affects[0].length > 0) {
                                            relativeTo23 = levelUpRadiusArea2.relativeTo;
                                            cy14 = relativeTo23.cy;
                                            cy15 = relativeTo23.cy;
                                            yr8 = relativeTo23.yr;
                                            var477 = (cy15 + relativeTo23.yr) * 24.0;
                                            relativeTo24 = levelUpRadiusArea2.relativeTo;
                                            var461 = var477 - levelUpRadiusArea2.relativeTo.hei * 0.5 + levelUpRadiusArea2.y;
                                        } else {
                                            relativeTo25 = levelUpRadiusArea2.relativeTo;
                                            cy16 = relativeTo25.cy;
                                            cy17 = relativeTo25.cy;
                                            yr9 = relativeTo25.yr;
                                            var490 = (cy17 + relativeTo25.yr) * 24.0;
                                            hei5 = relativeTo25.hei;
                                            var461 = var490 - relativeTo25.hei * 0.5 + levelUpRadiusArea2.y;
                                        }
                                    }
                                    e1Cy7 = e1.cy;
                                    e1Cy8 = e1.cy;
                                    e1Yr4 = e1.yr;
                                    var501 = (e1Cy8 + e1.yr) * 24.0;
                                    e1Hei7 = e1.hei;
                                    var505 = var501 - e1.hei * 0.5;
                                    e1Hei8 = e1.hei;
                                    var509 = var505 + e1.hei * 0.5;
                                    heiPx3 = levelUpRadiusArea2.heiPx;
                                    var168 = var461 < var509 + levelUpRadiusArea2.heiPx * 0.5;
                                } else {
                                    var168 = false;
                                }
                            }
                        } else {
                            if (levelUpRadiusArea2.isCircle) {
                                if (levelUpRadiusArea2.relativeTo == null) {
                                    var519 = levelUpRadiusArea2.x;
                                } else {
                                    relativeTo26 = levelUpRadiusArea2.relativeTo;
                                    cx10 = relativeTo26.cx;
                                    cx11 = relativeTo26.cx;
                                    xr6 = relativeTo26.xr;
                                    var524 = cx11 + relativeTo26.xr;
                                    relativeTo27 = levelUpRadiusArea2.relativeTo;
                                    var519 = var524 * 24.0 + levelUpRadiusArea2.x * levelUpRadiusArea2.relativeTo.dir;
                                }
                                if (levelUpRadiusArea2.relativeTo == null) {
                                    var535 = levelUpRadiusArea2.y;
                                } else {
                                    relativeTo28 = levelUpRadiusArea2.relativeTo;
                                    if (levelUpRadiusArea2.relativeTo.affects[0].length > 0) {
                                        relativeTo29 = levelUpRadiusArea2.relativeTo;
                                        cy18 = relativeTo29.cy;
                                        cy19 = relativeTo29.cy;
                                        yr10 = relativeTo29.yr;
                                        var549 = cy19 + relativeTo29.yr;
                                        relativeTo30 = levelUpRadiusArea2.relativeTo;
                                        var535 = var549 * 24.0 - levelUpRadiusArea2.relativeTo.hei * 0.5 + levelUpRadiusArea2.y;
                                    } else {
                                        relativeTo31 = levelUpRadiusArea2.relativeTo;
                                        cy20 = relativeTo31.cy;
                                        cy21 = relativeTo31.cy;
                                        yr11 = relativeTo31.yr;
                                        var563 = cy21 + relativeTo31.yr;
                                        hei6 = relativeTo31.hei;
                                        var535 = var563 * 24.0 - relativeTo31.hei * 0.5 + levelUpRadiusArea2.y;
                                    }
                                }
                                e1Cx9 = e1.cx;
                                e1Cx10 = e1.cx;
                                e1Xr5 = e1.xr;
                                var577 = (e1Cx10 + e1.xr) * 24.0;
                                e1Cy9 = e1.cy;
                                e1Cy10 = e1.cy;
                                e1Yr5 = e1.yr;
                                var583 = (e1Cy10 + e1.yr) * 24.0;
                                e1Hei9 = e1.hei;
                                var587 = var583 - e1.hei * 0.5;
                                widPx8 = levelUpRadiusArea2.widPx;
                                var601 = levelUpRadiusArea2.widPx / 24.0 * 24.0 * 0.5;
                                e1Radius5 = e1.radius;
                                var603 = var601 + e1.radius;
                                widPx9 = levelUpRadiusArea2.widPx;
                                var606 = levelUpRadiusArea2.widPx / 24.0;
                                e1Radius6 = e1.radius;
                                var168 = (var519 - var577) * (var519 - var577) + (var535 - var587) * (var535 - var587) <= var603 * (var606 * 24.0 * 0.5 + e1.radius);
                            } else {
                                if (levelUpRadiusArea2.relativeTo == null) {
                                    var617 = levelUpRadiusArea2.x;
                                } else {
                                    relativeTo32 = levelUpRadiusArea2.relativeTo;
                                    cx12 = relativeTo32.cx;
                                    cx13 = relativeTo32.cx;
                                    xr7 = relativeTo32.xr;
                                    var622 = cx13 + relativeTo32.xr;
                                    relativeTo33 = levelUpRadiusArea2.relativeTo;
                                    var617 = var622 * 24.0 + levelUpRadiusArea2.x * levelUpRadiusArea2.relativeTo.dir;
                                }
                                e1Cx11 = e1.cx;
                                e1Cx12 = e1.cx;
                                e1Xr6 = e1.xr;
                                var636 = (e1Cx12 + e1.xr) * 24.0;
                                widPx10 = levelUpRadiusArea2.widPx;
                                var640 = var617 - levelUpRadiusArea2.widPx * 0.5;
                                e1Radius7 = e1.radius;
                                if (var636 >= var640 - e1.radius * 0.75) {
                                    if (levelUpRadiusArea2.relativeTo == null) {
                                        var647 = levelUpRadiusArea2.x;
                                    } else {
                                        relativeTo34 = levelUpRadiusArea2.relativeTo;
                                        cx14 = relativeTo34.cx;
                                        cx15 = relativeTo34.cx;
                                        xr8 = relativeTo34.xr;
                                        var652 = cx15 + relativeTo34.xr;
                                        relativeTo35 = levelUpRadiusArea2.relativeTo;
                                        var647 = var652 * 24.0 + levelUpRadiusArea2.x * levelUpRadiusArea2.relativeTo.dir;
                                    }
                                    e1Cx13 = e1.cx;
                                    e1Cx14 = e1.cx;
                                    e1Xr7 = e1.xr;
                                    var664 = e1Cx14 + e1.xr;
                                    widPx11 = levelUpRadiusArea2.widPx;
                                    var670 = var647 + levelUpRadiusArea2.widPx * 0.5;
                                    e1Radius8 = e1.radius;
                                    var675 = var664 * 24.0 < var670 + e1.radius * 0.75;
                                } else {
                                    var675 = false;
                                }
                                if (var675) {
                                    if (levelUpRadiusArea2.relativeTo == null) {
                                        var678 = levelUpRadiusArea2.y;
                                    } else {
                                        relativeTo36 = levelUpRadiusArea2.relativeTo;
                                        if (levelUpRadiusArea2.relativeTo.affects[0].length > 0) {
                                            relativeTo37 = levelUpRadiusArea2.relativeTo;
                                            cy22 = relativeTo37.cy;
                                            cy23 = relativeTo37.cy;
                                            yr12 = relativeTo37.yr;
                                            var692 = cy23 + relativeTo37.yr;
                                            relativeTo38 = levelUpRadiusArea2.relativeTo;
                                            var678 = var692 * 24.0 - levelUpRadiusArea2.relativeTo.hei * 0.5 + levelUpRadiusArea2.y;
                                        } else {
                                            relativeTo39 = levelUpRadiusArea2.relativeTo;
                                            cy24 = relativeTo39.cy;
                                            cy25 = relativeTo39.cy;
                                            yr13 = relativeTo39.yr;
                                            var706 = cy25 + relativeTo39.yr;
                                            hei7 = relativeTo39.hei;
                                            var678 = var706 * 24.0 - relativeTo39.hei * 0.5 + levelUpRadiusArea2.y;
                                        }
                                    }
                                    e1Cy11 = e1.cy;
                                    e1Cy12 = e1.cy;
                                    e1Yr6 = e1.yr;
                                    var720 = (e1Cy12 + e1.yr) * 24.0;
                                    e1Hei10 = e1.hei;
                                    var724 = var720 - e1.hei * 0.5;
                                    heiPx4 = levelUpRadiusArea2.heiPx;
                                    var728 = var678 - levelUpRadiusArea2.heiPx * 0.5;
                                    e1Radius9 = e1.radius;
                                    var733 = var724 >= var728 - e1.radius * 0.75;
                                } else {
                                    var733 = false;
                                }
                                if (var733) {
                                    if (levelUpRadiusArea2.relativeTo == null) {
                                        var736 = levelUpRadiusArea2.y;
                                    } else {
                                        relativeTo40 = levelUpRadiusArea2.relativeTo;
                                        if (levelUpRadiusArea2.relativeTo.affects[0].length > 0) {
                                            relativeTo41 = levelUpRadiusArea2.relativeTo;
                                            cy26 = relativeTo41.cy;
                                            cy27 = relativeTo41.cy;
                                            yr14 = relativeTo41.yr;
                                            var750 = cy27 + relativeTo41.yr;
                                            relativeTo42 = levelUpRadiusArea2.relativeTo;
                                            var736 = var750 * 24.0 - levelUpRadiusArea2.relativeTo.hei * 0.5 + levelUpRadiusArea2.y;
                                        } else {
                                            relativeTo43 = levelUpRadiusArea2.relativeTo;
                                            cy28 = relativeTo43.cy;
                                            cy29 = relativeTo43.cy;
                                            yr15 = relativeTo43.yr;
                                            var764 = cy29 + relativeTo43.yr;
                                            hei8 = relativeTo43.hei;
                                            var736 = var764 * 24.0 - relativeTo43.hei * 0.5 + levelUpRadiusArea2.y;
                                        }
                                    }
                                    e1Cy13 = e1.cy;
                                    e1Cy14 = e1.cy;
                                    e1Yr7 = e1.yr;
                                    var778 = (e1Cy14 + e1.yr) * 24.0;
                                    e1Hei11 = e1.hei;
                                    var782 = var778 - e1.hei * 0.5;
                                    heiPx5 = levelUpRadiusArea2.heiPx;
                                    var786 = var736 + levelUpRadiusArea2.heiPx * 0.5;
                                    e1Radius10 = e1.radius;
                                    var168 = var782 < var786 + e1.radius * 0.75;
                                } else {
                                    var168 = false;
                                }
                            }
                        }
                    } else {
                        var168 = false;
                    }
                    if (var168) {
                        cd3 = this.cd;
                        var795 = e1.__uid;
                        var797 = 1786773504 | (e1.__uid & 2097151);
                        cd2 = this.cd;
                        var800 = 0.15 * this.cd.baseFps;
                        fastCheck2 = cd3.fastCheck;
                        if (cd3.fastCheck.exists(var797)) {
                            var803 = true;
                        } else {
                            var808 = Math.ffloor(var800 * 1000.0) / 1000.0;
                            fastCheck3 = cd3.fastCheck;
                            get2 = cd3.fastCheck.get(var797);
                            if (get2 == null || var808 >= get2.frames || !false) {
                                if (var808 <= 0.0 && get2 != null) {
                                    if (get2 != null) {
                                        cdList2 = cast cd3.cdList;
                                        cd3.cdList.remove(get2);
                                        get2.frames = 0.0;
                                        cd3.fastCheck.remove(get2.k);
                                    }
                                } else {
                                    if (get2 != null) {
                                        get2.frames = var808;
                                    } else {
                                        cdInst = new tool.Cooldown.CdInst(var797, var808);
                                        fastCheck4 = cd3.fastCheck;
                                        cd3.fastCheck.set(var797, cdInst);
                                        cd3.cdList.push(cdInst);
                                    }
                                }
                            }
                            var803 = false;
                        }
                        var824 = !var803;
                    } else {
                        var824 = false;
                    }
                    if (var824) {
                        brutalityTier2 = this.brutalityTier;
                        a = tool.atk.AttackUtils.createFromMob(this, inf.power, this.brutalityTier);
                        tool.atk.AttackUtils.hit(a, e1);
                    }
                }
            } else {
                if (this.bossLevel == 3) {
                    if (super.get_pf() != null) {
                        cd4 = this.cd;
                        cd5 = this.cd;
                        oldSkillInfos = super.getOldSkillInfos("swordRain");
                        var842 = (1.0 + Math.random() * (oldSkillInfos.coolDown - 1.0)) * cd5.baseFps;
                        if (cd4.fastCheck.exists(1788870656)) {
                            var846 = true;
                        } else {
                            var851 = Math.ffloor(var842 * 1000.0) / 1000.0;
                            get3 = cd4.fastCheck.get(1788870656);
                            if (get3 == null || var851 >= get3.frames || !false) {
                                if (var851 <= 0.0 && get3 != null) {
                                    if (get3 != null) {
                                        cd4.cdList.remove(get3);
                                        get3.frames = 0.0;
                                        cd4.fastCheck.remove(get3.k);
                                    }
                                } else {
                                    if (get3 != null) {
                                        get3.frames = var851;
                                    } else {
                                        cdInst2 = new tool.Cooldown.CdInst(1788870656, var851);
                                        cd4.fastCheck.set(1788870656, cdInst2);
                                        cd4.cdList.push(cdInst2);
                                    }
                                }
                            }
                            var846 = false;
                        }
                        var872 = !var846;
                    } else {
                        var872 = false;
                    }
                    if (var872) {
                        bs = new en.mob.boss.TimeKeeperSword(this, this._level, this.nemesisTarget.cx, super.get_pf().walkY - 10);
                        bs.init();
                        this._level.lAudio.playEventOn(hxd.Res.load(super.getOldSkillInfos("swordRain").sfxRelease).toSound(), bs, null, null, null);
                    }
                    if (super.get_pf() != null) {
                        cd6 = this.cd;
                        var895 = (3.0 + Math.random() * 2.0) * this.cd.baseFps;
                        if (cd6.fastCheck.exists(1790967808)) {
                            var899 = true;
                        } else {
                            var904 = Math.ffloor(var895 * 1000.0) / 1000.0;
                            get4 = cd6.fastCheck.get(1790967808);
                            if (get4 == null || var904 >= get4.frames || !false) {
                                if (var904 <= 0.0 && get4 != null) {
                                    if (get4 != null) {
                                        cd6.cdList.remove(get4);
                                        get4.frames = 0.0;
                                        cd6.fastCheck.remove(get4.k);
                                    }
                                } else {
                                    if (get4 != null) {
                                        get4.frames = var904;
                                    } else {
                                        cdInst3 = new tool.Cooldown.CdInst(1790967808, var904);
                                        cd6.fastCheck.set(1790967808, cdInst3);
                                        cd6.cdList.push(cdInst3);
                                    }
                                }
                            }
                            var899 = false;
                        }
                        var925 = !var899;
                    } else {
                        var925 = false;
                    }
                    if (var925) {
                        rndX = this.bossRoom.x + this.battleZone.cx + 1 + Std.random(this.battleZone.width - 1 - 1 + 1);
                        bs1 = new en.mob.boss.TimeKeeperSword(this, this._level, rndX, super.get_pf().walkY - 10);
                        bs1.init();
                        this._level.lAudio.playEventOn(hxd.Res.load(super.getOldSkillInfos("swordRain").sfxRelease).toSound(), bs1, null, null, null);
                    }
                }
            }
        }
        if (this._level == null) {
            var956 = null;
        } else {
            if (this._level == null) {
                var63 = null;
            } else {
                var63 = this._level.map;
            }
            var956 = var63.getRoomAt(this.cx, this.cy);
        }
        if (var956 != null && this.battleZone != null) {
            var battleZone2: Marker = this.battleZone;
            if (this._level == null) {
                var964 = null;
            } else {
                if (this._level == null) {
                    var966 = null;
                } else {
                    var966 = this._level.map;
                }
                var964 = var966.getRoomAt(this.cx, this.cy);
            }
            var cx16: Int = this.cx;
            var cy30: Int = this.cy;
            var989 = !(cx16 >= var964.x + battleZone2.cx && cx16 < var964.x + battleZone2.cx + battleZone2.width && cy30 >= var964.y + battleZone2.cy && cy30 < var964.y + battleZone2.cy + battleZone2.height);
        } else {
            var989 = false;
        }
        if (var989) {
            if (this.cx < this.bossRoom.x + this.battleZone.cx) {
                super.setPosCase(this.bossRoom.x + this.battleZone.cx, this.cy, null, null);
            } else {
                if (this.bossRoom.x + this.battleZone.cx + this.battleZone.width - 1 < this.cx) {
                    super.setPosCase(this.bossRoom.x + this.battleZone.cx + this.battleZone.width - 1, this.cy, null, null);
                }
            }
            if (this.cy < this.bossRoom.y + this.battleZone.cy || this.bossRoom.y + this.battleZone.cy + this.battleZone.height - 1 < this.cy) {
                super.setPosCase(this.cx, this.bossRoom.y + this.battleZone.cy + this.battleZone.height - 1, null, null);
            }
        }
    }

    public override function postUpdate(): Void {
        var sp: HSprite;
        var spPivot: SpritePivot;
        var glowInnerColor2: Null<Int>;
        var sprLib: SpriteLib;
        var sprGroupName: String;
        var sprFrame: Int;
        var spPivot2: SpritePivot;
        var spLib2: SpriteLib;
        var spGroupName: String;
        var var134: LibGroup;
        var spLib: SpriteLib;
        var spGroupName2: String;
        var var138: LibGroup;
        var var141: FrameData;
        var var176: Float;
        var var185: Float;
        var var57: Bool;
        var var228: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var246: Bool;
        var var252: Float;
        var var270: Bool;
        var var275: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var var295: Bool;
        var var343: Bool;
        var var348: Float;
        var get4: tool.Cooldown.CdInst;
        var cdInst3: tool.Cooldown.CdInst;
        var var368: Bool;
        super.postUpdate();
        for (ps in this.radiusSwords) {
            ps.postUpdate(super.get_tmod());
        }
        var anim: AnimManager = this.spr.get_anim();
        if (!anim.destroyed && anim.stack.length > 0) {
            if (anim.stack[0].group == "idleCast") {
                sp = null;
                for (o in this.onions) {
                    if (o.alpha <= 0.0) {
                        sp = o;
                        break;
                    }
                }
                if (sp == null) {
                    sp = new HSprite(this.spr.lib, this.spr.groupName, this.spr.frame, null);
                    spPivot = sp.pivot;
                    spPivot.centerFactorX = 0.5;
                    spPivot.centerFactorY = 0.5;
                    spPivot.usingFactor = true;
                    spPivot.isUndefined = false;
                    super.setColorMap("timeKeeper", (this.bossRushModifiers.enabled ? "bossRushHard" : "default"), sp);
                    if (this._infos == null) {
                        this._infos = Data.mob.byId.get(this.type);
                    }
                    glowInnerColor2 = this._infos.glowInnerColor;
                    if (this._infos == null) {
                        this._infos = Data.mob.byId.get(this.type);
                    }
                    super.setGlowColor(cast(glowInnerColor2, Int), this._infos.glowOuterColor, null, sp);
                    this._level.scroller.addChildAt(sp, Const.DP_ROOM_MAIN);
                    this.onions.push(sp);
                }
                sprLib = this.spr.lib;
                sprGroupName = this.spr.groupName;
                sprFrame = this.spr.frame;
                if (sprLib != null) {
                    if (sprLib.pages == null || sprLib.pages.length == 0) {
                        throw "sprite sheet has no backing texture, please generate one";
                    }
                    if (sprGroupName == null) {
                        sp.groupName = null;
                        sp.group = null;
                        sp.frameData = null;
                    }
                    if (sp.allocated && sp.lib != null) {
                        sp.lib.removeChild(sp);
                    }
                    sp.lib = sprLib;
                    if (sp.allocated) {
                        sp.lib.addChild(sp);
                    }
                    if (sp.pivot.isUndefined) {
                        spPivot2 = sp.pivot;
                        spPivot2.centerFactorX = sp.lib.defaultCenterX;
                        spPivot2.centerFactorY = sp.lib.defaultCenterY;
                        spPivot2.usingFactor = true;
                        spPivot2.isUndefined = false;
                    }
                }
                if (sprGroupName != null && sprGroupName != sp.groupName) {
                    sp.groupName = sprGroupName;
                }
                if (!sp.destroyed && sp.lib != null && sp.groupName != null) {
                    spLib2 = sp.lib;
                    spGroupName = sp.groupName;
                    if (spGroupName == null) {
                        var134 = spLib2.currentGroup;
                    } else {
                        var134 = spLib2.groups.get(spGroupName);
                    }
                    sp.group = var134;
                    spLib = sp.lib;
                    spGroupName2 = sp.groupName;
                    if (spGroupName2 == null) {
                        var138 = spLib.currentGroup;
                    } else {
                        var138 = spLib.groups.get(spGroupName2);
                    }
                    if (var138 == null) {
                        var141 = null;
                    } else {
                        var141 = var138.frames[sprFrame];
                    }
                    sp.frameData = var141;
                    if (sp.frameData == null) {
                        throw 'Unknown frame: ${sp.groupName}($sprFrame)';
                    }
                    if (sp.rawTile == null) {
                        sp.rawTile = sp.lib.pages[sp.frameData.page].clone();
                    } else {
                        sp.rawTile.setTexture(sp.lib.pages[sp.frameData.page].innerTex);
                    }
                    if (sp.lastPage != sp.frameData.page && sp.onPageChange != null) {
                        sp.onPageChange();
                    }
                    sp.lastPage = sp.frameData.page;
                    sp.setFrame(sprFrame);
                } else {
                    sp.setEmptyTexture();
                }
                sp.posChanged = true;
                if (this.spr != null) {
                    var176 = this.spr.x;
                } else {
                    var176 = (this.cx + this.xr) * 24.0;
                }
                sp.x = var176;
                sp.posChanged = true;
                if (this.spr != null) {
                    var185 = this.spr.y;
                } else {
                    var185 = (this.cy + this.yr) * 24.0;
                }
                sp.y = var185;
                sp.alpha = 0.5;
                sp.posChanged = true;
                sp.rotation = this.spr.rotation;
            }
        }
        for (o1 in this.onions) {
            o1.alpha -= 0.03 * super.get_tmod();
            if (o1.alpha < 0.0) {
                o1.alpha = 0.0;
            }
        }
        this.updateShurikenLaunch();
        if (this.isDashing && this.dx != 0.0) {
            this._level.fx.tailLine(this, 15637265, 1.0, 4.0, 0.5);
        }
        if (this.isDashing && this.dx != 0.0) {
            var cd2: tool.Cooldown = this.cd;
            var var222: Float = 0.01 * this.cd.baseFps;
            if (cd2.fastCheck.exists(1795162112)) {
                var57 = true;
            } else {
                var228 = Math.ffloor(var222 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(1795162112);
                if (get2 == null || var228 >= get2.frames || !false) {
                    if (var228 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var228;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(1795162112, var228);
                            cd2.fastCheck.set(1795162112, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var57 = false;
            }
            var246 = !var57;
        } else {
            var246 = false;
        }
        if (var246) {
            this._level.fx.timeKeeperDashSpark(this);
            if (this.spr != null) {
                var252 = this.spr.x;
            } else {
                var252 = (this.cx + this.xr) * 24.0;
            }
            this.prevSprX = var252;
        }
        if (this.cd.fastCheck.exists(1776287744)) {
            var cd3: tool.Cooldown = this.cd;
            var var266: Float = 0.2 * this.cd.baseFps;
            if (cd3.fastCheck.exists(1797259264)) {
                var270 = true;
            } else {
                var275 = Math.ffloor(var266 * 1000.0) / 1000.0;
                get3 = cd3.fastCheck.get(1797259264);
                if (get3 == null || var275 >= get3.frames || !false) {
                    if (var275 <= 0.0 && get3 != null) {
                        if (get3 != null) {
                            cd3.cdList.remove(get3);
                            get3.frames = 0.0;
                            cd3.fastCheck.remove(get3.k);
                        }
                    } else {
                        if (get3 != null) {
                            get3.frames = var275;
                        } else {
                            cdInst2 = new tool.Cooldown.CdInst(1797259264, var275);
                            cd3.fastCheck.set(1797259264, cdInst2);
                            cd3.cdList.push(cdInst2);
                        }
                    }
                }
                var270 = false;
            }
            var295 = !var270;
        } else {
            var295 = false;
        }
        if (var295) {
            var destY: Int = this._level.map.getCeilY(this.cx, this.cy, null, null) * 24;
            this._level.fx.lightningBolt((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5 - 82.0, (this.cx + this.xr) * 24.0, destY, 5.0 + Math.random() * 5.0, 14477078, 15209749, null, true, null);
        }
        if (this.cd.fastCheck.exists(1767899136)) {
            var cd4: tool.Cooldown = this.cd;
            var var339: Float = 0.5 * this.cd.baseFps;
            if (cd4.fastCheck.exists(1799356416)) {
                var343 = true;
            } else {
                var348 = Math.ffloor(var339 * 1000.0) / 1000.0;
                get4 = cd4.fastCheck.get(1799356416);
                if (get4 == null || var348 >= get4.frames || !false) {
                    if (var348 <= 0.0 && get4 != null) {
                        if (get4 != null) {
                            cd4.cdList.remove(get4);
                            get4.frames = 0.0;
                            cd4.fastCheck.remove(get4.k);
                        }
                    } else {
                        if (get4 != null) {
                            get4.frames = var348;
                        } else {
                            cdInst3 = new tool.Cooldown.CdInst(1799356416, var348);
                            cd4.fastCheck.set(1799356416, cdInst3);
                            cd4.cdList.push(cdInst3);
                        }
                    }
                }
                var343 = false;
            }
            var368 = !var343;
        } else {
            var368 = false;
        }
        if (var368) {
            this._level.fx.healing(this, 16777215);
            this._level.fx.healing(this, 16777215);
            this._level.fx.healing(this, 16777215);
            this._level.fx.healing(this, 16777215);
            this._level.fx.healing(this, 16777215);
            this._level.fx.healing(this, 16777215);
            this._level.fx.healing(this, 16777215);
            this._level.fx.healing(this, 16777215);
            this._level.fx.healing(this, 16777215);
            this._level.fx.healing(this, 16777215);
            this._level.fx.healing(this, 16777215);
            this._level.fx.healing(this, 16777215);
            this._level.fx.healing(this, 16777215);
            this._level.fx.healing(this, 16777215);
            this._level.fx.healing(this, 16777215);
            this._level.fx.healing(this, 16777215);
            this._level.fx.healing(this, 16777215);
            this._level.fx.healing(this, 16777215);
            this._level.fx.healing(this, 16777215);
            this._level.fx.healing(this, 16777215);
            this._level.fx.healing(this, 16777215);
            this._level.fx.healing(this, 16777215);
            this._level.fx.healing(this, 16777215);
            this._level.fx.healing(this, 16777215);
            this._level.fx.healing(this, 16777215);
        }
    }

    public function adaptCDDuration(duration: Float): Float {
        var var2: Float;
        if (this.bossRushModifiers.enabled) {
            var2 = this.bossRushModifiers.cdMod;
        } else {
            var2 = 1.0;
        }
        return var2 * duration;
    }

    public function adaptLockDuration(duration: Float): Float {
        var var2: Float;
        if (this.bossRushModifiers.enabled) {
            var2 = this.bossRushModifiers.lockMod;
        } else {
            var2 = 1.0;
        }
        return var2 * duration;
    }

    public override function getVolteDelay(): Float {
        return this.adaptLockDuration(super.getVolteDelay());
    }

    public function applyBossRushModifier(bossRushProps: { @:optional var buff: Null<Float>; @:optional var cd: Null<Float>; @:optional var charge: Null<Float>; @:optional var delay: Null<Float>; @:optional var extraAtk: Null<Bool>; @:optional var extraMob0: Null<Bool>; @:optional var extraMob1: Null<Bool>; @:optional var heal: Null<Float>; @:optional var invincibility: Null<Bool>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var mul: Null<Float>; @:optional var speed: Null<Float>; @:optional var teleportExit: Null<Bool>; }): Void {
        this.bossRushModifiers.enabled = true;
        if (bossRushProps.cd != null) {
            this.bossRushModifiers.cdMod = cast(bossRushProps.cd, Float);
        }
        if (bossRushProps.lock != null) {
            this.bossRushModifiers.lockMod = cast(bossRushProps.lock, Float);
        }
        if (bossRushProps.heal != null) {
            this.bossRushModifiers.heal = cast(bossRushProps.heal, Float);
        }
        super.initLife(this.maxLife * 1.25 * tool.bossRush.BossRushMode.getBossLifePrctModifier(), null);
        super.setColorMap("timeKeeper", "bossRushHard", null);
    }

    public override function getCLID(): Int {
        return en.mob.boss.TimeKeeper.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        var out27: haxe.io.BytesBuffer;
        var b18: hl.Bytes;
        var pos18: Int;
        var out28: haxe.io.BytesBuffer;
        var b19: hl.Bytes;
        var pos19: Int;
        var out29: haxe.io.BytesBuffer;
        var bytesAlignBuffer3: hl.Bytes;
        var bytesAlignBuffer4: hl.Bytes;
        var bytesAlignBuffer5: hl.Bytes;
        super.serialize(__ctx);
        var resistRoot2: Float = this.resistRoot;
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.size) < (@:privateAccess out2.pos) + 4) {
            (@:privateAccess out2.__expand(0));
        }
        if ((@:privateAccess out2.pos) & 3 == 0) {
            (@:privateAccess out2.b).setF32((@:privateAccess out2.pos), resistRoot2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, resistRoot2);
            ((@:privateAccess out2.b)).blit((@:privateAccess out2.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out2.pos += 4;
        var resistStun2: Float = this.resistStun;
        var out3: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out3.size) < (@:privateAccess out3.pos) + 4) {
            (@:privateAccess out3.__expand(0));
        }
        if ((@:privateAccess out3.pos) & 3 == 0) {
            (@:privateAccess out3.b).setF32((@:privateAccess out3.pos), resistStun2);
        } else {
            var bytesAlignBuffer2: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer2.setF32(0, resistStun2);
            ((@:privateAccess out3.b)).blit((@:privateAccess out3.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out3.pos += 4;
        var shortRangeMax2: Int = this.shortRangeMax;
        if (shortRangeMax2 >= 0 && shortRangeMax2 < 128) {
            var out4: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
                (@:privateAccess out4.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out4.b);
            var pos2: Int = (@:privateAccess out4.pos);
            @:privateAccess out4.pos = pos2 + 1;
            b2[pos2] = shortRangeMax2;
        } else {
            var out5: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out5.pos) == (@:privateAccess out5.size)) {
                (@:privateAccess out5.__expand(0));
            }
            var b3: hl.Bytes = (@:privateAccess out5.b);
            var pos3: Int = (@:privateAccess out5.pos);
            @:privateAccess out5.pos = pos3 + 1;
            b3[pos3] = 128;
            var out6: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out6.size) < (@:privateAccess out6.pos) + 4) {
                (@:privateAccess out6.__expand(0));
            }
            (@:privateAccess out6.b).setI32((@:privateAccess out6.pos), shortRangeMax2);
            @:privateAccess out6.pos += 4;
        }
        var midRangeMin2: Int = this.midRangeMin;
        if (midRangeMin2 >= 0 && midRangeMin2 < 128) {
            var out7: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out7.pos) == (@:privateAccess out7.size)) {
                (@:privateAccess out7.__expand(0));
            }
            var b4: hl.Bytes = (@:privateAccess out7.b);
            var pos4: Int = (@:privateAccess out7.pos);
            @:privateAccess out7.pos = pos4 + 1;
            b4[pos4] = midRangeMin2;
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
            (@:privateAccess out9.b).setI32((@:privateAccess out9.pos), midRangeMin2);
            @:privateAccess out9.pos += 4;
        }
        var midRangeMax2: Int = this.midRangeMax;
        if (midRangeMax2 >= 0 && midRangeMax2 < 128) {
            var out10: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out10.pos) == (@:privateAccess out10.size)) {
                (@:privateAccess out10.__expand(0));
            }
            var b6: hl.Bytes = (@:privateAccess out10.b);
            var pos6: Int = (@:privateAccess out10.pos);
            @:privateAccess out10.pos = pos6 + 1;
            b6[pos6] = midRangeMax2;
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
            (@:privateAccess out12.b).setI32((@:privateAccess out12.pos), midRangeMax2);
            @:privateAccess out12.pos += 4;
        }
        var longRangeMin2: Int = this.longRangeMin;
        if (longRangeMin2 >= 0 && longRangeMin2 < 128) {
            var out13: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out13.pos) == (@:privateAccess out13.size)) {
                (@:privateAccess out13.__expand(0));
            }
            var b8: hl.Bytes = (@:privateAccess out13.b);
            var pos8: Int = (@:privateAccess out13.pos);
            @:privateAccess out13.pos = pos8 + 1;
            b8[pos8] = longRangeMin2;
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
            (@:privateAccess out15.b).setI32((@:privateAccess out15.pos), longRangeMin2);
            @:privateAccess out15.pos += 4;
        }
        var rangeHook2: Int = this.rangeHook;
        if (rangeHook2 >= 0 && rangeHook2 < 128) {
            var out16: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out16.pos) == (@:privateAccess out16.size)) {
                (@:privateAccess out16.__expand(0));
            }
            var b10: hl.Bytes = (@:privateAccess out16.b);
            var pos10: Int = (@:privateAccess out16.pos);
            @:privateAccess out16.pos = pos10 + 1;
            b10[pos10] = rangeHook2;
        } else {
            var out17: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out17.pos) == (@:privateAccess out17.size)) {
                (@:privateAccess out17.__expand(0));
            }
            var b11: hl.Bytes = (@:privateAccess out17.b);
            var pos11: Int = (@:privateAccess out17.pos);
            @:privateAccess out17.pos = pos11 + 1;
            b11[pos11] = 128;
            var out18: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out18.size) < (@:privateAccess out18.pos) + 4) {
                (@:privateAccess out18.__expand(0));
            }
            (@:privateAccess out18.b).setI32((@:privateAccess out18.pos), rangeHook2);
            @:privateAccess out18.pos += 4;
        }
        var dangerRange2: Int = this.dangerRange;
        if (dangerRange2 >= 0 && dangerRange2 < 128) {
            var out19: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out19.pos) == (@:privateAccess out19.size)) {
                (@:privateAccess out19.__expand(0));
            }
            var b12: hl.Bytes = (@:privateAccess out19.b);
            var pos12: Int = (@:privateAccess out19.pos);
            @:privateAccess out19.pos = pos12 + 1;
            b12[pos12] = dangerRange2;
        } else {
            var out20: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out20.pos) == (@:privateAccess out20.size)) {
                (@:privateAccess out20.__expand(0));
            }
            var b13: hl.Bytes = (@:privateAccess out20.b);
            var pos13: Int = (@:privateAccess out20.pos);
            @:privateAccess out20.pos = pos13 + 1;
            b13[pos13] = 128;
            var out21: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out21.size) < (@:privateAccess out21.pos) + 4) {
                (@:privateAccess out21.__expand(0));
            }
            (@:privateAccess out21.b).setI32((@:privateAccess out21.pos), dangerRange2);
            @:privateAccess out21.pos += 4;
        }
        var checkIsDanger2: Int = this.checkIsDanger;
        if (checkIsDanger2 >= 0 && checkIsDanger2 < 128) {
            var out22: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out22.pos) == (@:privateAccess out22.size)) {
                (@:privateAccess out22.__expand(0));
            }
            var b14: hl.Bytes = (@:privateAccess out22.b);
            var pos14: Int = (@:privateAccess out22.pos);
            @:privateAccess out22.pos = pos14 + 1;
            b14[pos14] = checkIsDanger2;
        } else {
            var out23: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out23.pos) == (@:privateAccess out23.size)) {
                (@:privateAccess out23.__expand(0));
            }
            var b15: hl.Bytes = (@:privateAccess out23.b);
            var pos15: Int = (@:privateAccess out23.pos);
            @:privateAccess out23.pos = pos15 + 1;
            b15[pos15] = 128;
            var out24: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out24.size) < (@:privateAccess out24.pos) + 4) {
                (@:privateAccess out24.__expand(0));
            }
            (@:privateAccess out24.b).setI32((@:privateAccess out24.pos), checkIsDanger2);
            @:privateAccess out24.pos += 4;
        }
        var var277: Int = (this.isBeaten ? 1 : 0);
        var out25: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out25.pos) == (@:privateAccess out25.size)) {
            (@:privateAccess out25.__expand(0));
        }
        var b16: hl.Bytes = (@:privateAccess out25.b);
        var pos16: Int = (@:privateAccess out25.pos);
        @:privateAccess out25.pos = pos16 + 1;
        b16[pos16] = var277;
        var v: { var cdMod: Float; var enabled: Bool; var heal: Float; var lockMod: Float; } = this.bossRushModifiers;
        if (v == null) {
            var out26: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out26.pos) == (@:privateAccess out26.size)) {
                (@:privateAccess out26.__expand(0));
            }
            var b17: hl.Bytes = (@:privateAccess out26.b);
            var pos17: Int = (@:privateAccess out26.pos);
            @:privateAccess out26.pos = pos17 + 1;
            b17[pos17] = 0;
        } else {
            var fbits: Int = 0;
            var var296: Int = fbits + 1;
            if (fbits + 1 >= 0 && fbits + 1 < 128) {
                out27 = __ctx.out;
                if ((@:privateAccess out27.pos) == (@:privateAccess out27.size)) {
                    (@:privateAccess out27.__expand(0));
                }
                b18 = (@:privateAccess out27.b);
                pos18 = (@:privateAccess out27.pos);
                @:privateAccess out27.pos = pos18 + 1;
                b18[pos18] = var296;
            } else {
                out28 = __ctx.out;
                if ((@:privateAccess out28.pos) == (@:privateAccess out28.size)) {
                    (@:privateAccess out28.__expand(0));
                }
                b19 = (@:privateAccess out28.b);
                pos19 = (@:privateAccess out28.pos);
                @:privateAccess out28.pos = pos19 + 1;
                b19[pos19] = 128;
                out29 = __ctx.out;
                if ((@:privateAccess out29.size) < (@:privateAccess out29.pos) + 4) {
                    (@:privateAccess out29.__expand(0));
                }
                (@:privateAccess out29.b).setI32((@:privateAccess out29.pos), var296);
                @:privateAccess out29.pos += 4;
            }
            var vCdMod: Float = v.cdMod;
            var out30: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out30.size) < (@:privateAccess out30.pos) + 4) {
                (@:privateAccess out30.__expand(0));
            }
            if ((@:privateAccess out30.pos) & 3 == 0) {
                (@:privateAccess out30.b).setF32((@:privateAccess out30.pos), vCdMod);
            } else {
                bytesAlignBuffer3 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                bytesAlignBuffer3.setF32(0, vCdMod);
                ((@:privateAccess out30.b)).blit((@:privateAccess out30.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
            }
            @:privateAccess out30.pos += 4;
            var var354: Int = (v.enabled ? 1 : 0);
            var out31: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out31.pos) == (@:privateAccess out31.size)) {
                (@:privateAccess out31.__expand(0));
            }
            var b20: hl.Bytes = (@:privateAccess out31.b);
            var pos20: Int = (@:privateAccess out31.pos);
            @:privateAccess out31.pos = pos20 + 1;
            b20[pos20] = var354;
            var vHeal: Float = v.heal;
            var out32: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out32.size) < (@:privateAccess out32.pos) + 4) {
                (@:privateAccess out32.__expand(0));
            }
            if ((@:privateAccess out32.pos) & 3 == 0) {
                (@:privateAccess out32.b).setF32((@:privateAccess out32.pos), vHeal);
            } else {
                bytesAlignBuffer4 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                bytesAlignBuffer4.setF32(0, vHeal);
                ((@:privateAccess out32.b)).blit((@:privateAccess out32.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
            }
            @:privateAccess out32.pos += 4;
            var vLockMod: Float = v.lockMod;
            var out33: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out33.size) < (@:privateAccess out33.pos) + 4) {
                (@:privateAccess out33.__expand(0));
            }
            if ((@:privateAccess out33.pos) & 3 == 0) {
                (@:privateAccess out33.b).setF32((@:privateAccess out33.pos), vLockMod);
            } else {
                bytesAlignBuffer5 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                bytesAlignBuffer5.setF32(0, vLockMod);
                ((@:privateAccess out33.b)).blit((@:privateAccess out33.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
            }
            @:privateAccess out33.pos += 4;
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("resistRoot");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("resistStun");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("shortRangeMax");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("midRangeMin");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("midRangeMax");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("longRangeMin");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("rangeHook");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("dangerRange");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("checkIsDanger");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("isBeaten");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("bossRushModifiers");
        var schemaFieldsTypes: Array<hxbit.PropTypeDesc> = cast schema.fieldsTypes;
        var var7: hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }> = new hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }>(4);
        var7[0] = cast { name: "cdMod", opt: false, type: hxbit.PropTypeDesc.PFloat };
        var7[1] = cast { name: "enabled", opt: false, type: hxbit.PropTypeDesc.PBool };
        var7[2] = cast { name: "heal", opt: false, type: hxbit.PropTypeDesc.PFloat };
        var7[3] = cast { name: "lockMod", opt: false, type: hxbit.PropTypeDesc.PFloat };
        schemaFieldsTypes.push(hxbit.PropTypeDesc.PObj(cast hl.types.ArrayObj.alloc(var7)));
        schema.isFinal = hxbit.Serializer.isClassFinal(en.mob.boss.TimeKeeper.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.resistRoot = 0.6;
        this.resistStun = 0.8;
        this.shortRangeMax = 4;
        this.midRangeMin = 7;
        this.midRangeMax = 13;
        this.longRangeMin = 16;
        this.rangeHook = 30;
        this.dangerRange = 4;
        this.checkIsDanger = 6;
        this.prevName = "";
        this.prevSprX = 0.0;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.resistRoot = float;
        var float2: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.resistStun = float2;
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var31: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var33: Int = input2.get(inPos2);
        if (var33 == 128) {
            var33 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.shortRangeMax = var33;
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos3: Int = __ctx.inPos;
        var var42: Int = inPos3;
        __ctx.inPos = inPos3 + 1;
        var var44: Int = input3.get(inPos3);
        if (var44 == 128) {
            var44 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.midRangeMin = var44;
        var input4: haxe.io.Bytes = __ctx.input;
        var inPos4: Int = __ctx.inPos;
        var var53: Int = inPos4;
        __ctx.inPos = inPos4 + 1;
        var var55: Int = input4.get(inPos4);
        if (var55 == 128) {
            var55 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.midRangeMax = var55;
        var input5: haxe.io.Bytes = __ctx.input;
        var inPos5: Int = __ctx.inPos;
        var var64: Int = inPos5;
        __ctx.inPos = inPos5 + 1;
        var var66: Int = input5.get(inPos5);
        if (var66 == 128) {
            var66 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.longRangeMin = var66;
        var input6: haxe.io.Bytes = __ctx.input;
        var inPos6: Int = __ctx.inPos;
        var var75: Int = inPos6;
        __ctx.inPos = inPos6 + 1;
        var var77: Int = input6.get(inPos6);
        if (var77 == 128) {
            var77 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.rangeHook = var77;
        var input7: haxe.io.Bytes = __ctx.input;
        var inPos7: Int = __ctx.inPos;
        var var86: Int = inPos7;
        __ctx.inPos = inPos7 + 1;
        var var88: Int = input7.get(inPos7);
        if (var88 == 128) {
            var88 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.dangerRange = var88;
        var input8: haxe.io.Bytes = __ctx.input;
        var inPos8: Int = __ctx.inPos;
        var var97: Int = inPos8;
        __ctx.inPos = inPos8 + 1;
        var var99: Int = input8.get(inPos8);
        if (var99 == 128) {
            var99 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.checkIsDanger = var99;
        var input9: haxe.io.Bytes = __ctx.input;
        var inPos9: Int = __ctx.inPos;
        __ctx.inPos = inPos9 + 1;
        this.isBeaten = input9.get(inPos9) != 0;
        var input10: haxe.io.Bytes = __ctx.input;
        var inPos10: Int = __ctx.inPos;
        var var114: Int = inPos10;
        __ctx.inPos = inPos10 + 1;
        var var116: Int = input10.get(inPos10);
        if (var116 == 128) {
            var116 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var fbits: Int = var116;
        if (var116 == 0) {
            this.bossRushModifiers = null;
        } else {
            fbits--;
            var cdMod: Float = __ctx.input.getFloat(__ctx.inPos);
            __ctx.inPos += 4;
            var input11: haxe.io.Bytes = __ctx.input;
            var inPos11: Int = __ctx.inPos;
            __ctx.inPos = inPos11 + 1;
            var enabled: Bool = input11.get(inPos11) != 0;
            var heal: Float = __ctx.input.getFloat(__ctx.inPos);
            __ctx.inPos += 4;
            var lockMod: Float = __ctx.input.getFloat(__ctx.inPos);
            __ctx.inPos += 4;
            this.bossRushModifiers = { cdMod: cdMod, enabled: enabled, heal: heal, lockMod: lockMod };
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.boss.TimeKeeper.__eclids;
    }

    public static function __anon_29983(r: Float): Void {
    }

    public static function __anon_29985(inf: __ClosureCtx_15191, ang: Float): Void {
        var var91: Array<Float>;
        var var99: Int;
        var var104: Float;
        var var109: Array<Float>;
        var var130: Float;
        var var135: Array<Float>;
        var var143: Int;
        var var148: Float;
        var var156: Float;
        var var161: Array<Float>;
        var var204: Float;
        var cdInst: tool.Cooldown.CdInst;
        var p: HSprite = (switch (inf) { case __ClosureCtx_15191.Ctx(_, _, __param): __param; })._level.fx.playTimeKeeperAttack((switch (inf) { case __ClosureCtx_15191.Ctx(_, _, __param): __param; }), "fxThrowShuriken", 1, 16773535, 16530435);
        var anim: AnimManager = p.get_anim();
        var var46: Float = 0.5 * (switch (inf) { case __ClosureCtx_15191.Ctx(_, _, __param): __param; }).shurikenShootAttk.getCastSpeed();
        if (!anim.destroyed && anim.stack.length > 0) {
            anim.stack[anim.stack.length - 1].speed = var46;
        }
        var nemesisTarget2: Entity = (switch (inf) { case __ClosureCtx_15191.Ctx(_, _, __param): __param; }).nemesisTarget;
        var var65: Float = (nemesisTarget2.cy + nemesisTarget2.yr) * 24.0 - nemesisTarget2.hei * 0.5 - (switch (inf) { case __ClosureCtx_15191.Ctx(_, _, __param): __param; }).get_shootY();
        var nemesisTarget3: Entity = (switch (inf) { case __ClosureCtx_15191.Ctx(_, _, __param): __param; }).nemesisTarget;
        var var75: Float = Math.atan2(var65, (nemesisTarget3.cx + nemesisTarget3.xr) * 24.0 - (switch (inf) { case __ClosureCtx_15191.Ctx(_, _, __param): __param; }).get_shootX());
        var var28: Array<Float> = (switch (inf) { case __ClosureCtx_15191.Ctx(_, __param, _): __param; });
        var28[0] = var75;
        var dir2: Int = (switch (inf) { case __ClosureCtx_15191.Ctx(_, _, __param): __param; }).dir;
        if (dir2 == 1) {
            var var86: Float = (switch (inf) { case __ClosureCtx_15191.Ctx(_, __param, _): __param; })[0];
            if (var86 > 0.785) {
                var91 = (switch (inf) { case __ClosureCtx_15191.Ctx(_, __param, _): __param; });
                var91[0] = 0.785;
            } else {
                var99 = (switch (inf) { case __ClosureCtx_15191.Ctx(_, _, __param): __param; }).dir;
                if (var99 == 1) {
                    var104 = (switch (inf) { case __ClosureCtx_15191.Ctx(_, __param, _): __param; })[0];
                    if (var104 < -0.785) {
                        var109 = (switch (inf) { case __ClosureCtx_15191.Ctx(_, __param, _): __param; });
                        var109[0] = -0.785;
                    }
                }
            }
        } else {
            var99 = (switch (inf) { case __ClosureCtx_15191.Ctx(_, _, __param): __param; }).dir;
            if (var99 == 1) {
                var104 = (switch (inf) { case __ClosureCtx_15191.Ctx(_, __param, _): __param; })[0];
                if (var104 < -0.785) {
                    var109 = (switch (inf) { case __ClosureCtx_15191.Ctx(_, __param, _): __param; });
                    var109[0] = -0.785;
                }
            }
        }
        var dir3: Int = (switch (inf) { case __ClosureCtx_15191.Ctx(_, _, __param): __param; }).dir;
        if (dir3 == -1) {
            var var122: Float = (switch (inf) { case __ClosureCtx_15191.Ctx(_, __param, _): __param; })[0];
            if (var122 > 0.0) {
                var130 = (switch (inf) { case __ClosureCtx_15191.Ctx(_, __param, _): __param; })[0];
                if (var130 < 2.355) {
                    var135 = (switch (inf) { case __ClosureCtx_15191.Ctx(_, __param, _): __param; });
                    var135[0] = 2.355;
                } else {
                    var143 = (switch (inf) { case __ClosureCtx_15191.Ctx(_, _, __param): __param; }).dir;
                    if (var143 == -1) {
                        var148 = (switch (inf) { case __ClosureCtx_15191.Ctx(_, __param, _): __param; })[0];
                        if (var148 < 0.0) {
                            var156 = (switch (inf) { case __ClosureCtx_15191.Ctx(_, __param, _): __param; })[0];
                            if (var156 > -2.355) {
                                var161 = (switch (inf) { case __ClosureCtx_15191.Ctx(_, __param, _): __param; });
                                var161[0] = -2.355;
                            }
                        }
                    }
                }
            } else {
                var143 = (switch (inf) { case __ClosureCtx_15191.Ctx(_, _, __param): __param; }).dir;
                if (var143 == -1) {
                    var148 = (switch (inf) { case __ClosureCtx_15191.Ctx(_, __param, _): __param; })[0];
                    if (var148 < 0.0) {
                        var156 = (switch (inf) { case __ClosureCtx_15191.Ctx(_, __param, _): __param; })[0];
                        if (var156 > -2.355) {
                            var161 = (switch (inf) { case __ClosureCtx_15191.Ctx(_, __param, _): __param; });
                            var161[0] = -2.355;
                        }
                    }
                }
            }
        } else {
            var143 = (switch (inf) { case __ClosureCtx_15191.Ctx(_, _, __param): __param; }).dir;
            if (var143 == -1) {
                var148 = (switch (inf) { case __ClosureCtx_15191.Ctx(_, __param, _): __param; })[0];
                if (var148 < 0.0) {
                    var156 = (switch (inf) { case __ClosureCtx_15191.Ctx(_, __param, _): __param; })[0];
                    if (var156 > -2.355) {
                        var161 = (switch (inf) { case __ClosureCtx_15191.Ctx(_, __param, _): __param; });
                        var161[0] = -2.355;
                    }
                }
            }
        }
        var ad: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob((switch (inf) { case __ClosureCtx_15191.Ctx(_, _, __param): __param; }), (switch (inf) { case __ClosureCtx_15191.Ctx(__param, _, _): __param; }).power, (switch (inf) { case __ClosureCtx_15191.Ctx(_, _, __param): __param; }).brutalityTier);
        var timeKeeperShuriken: en.bu.TimeKeeperShuriken = new en.bu.TimeKeeperShuriken((switch (inf) { case __ClosureCtx_15191.Ctx(_, _, __param): __param; }), ad, (switch (inf) { case __ClosureCtx_15191.Ctx(_, __param, _): __param; })[0], cast 1);
        timeKeeperShuriken.init();
        timeKeeperShuriken.initOrigin((switch (inf) { case __ClosureCtx_15191.Ctx(_, _, __param): __param; }).get_shootX(), (switch (inf) { case __ClosureCtx_15191.Ctx(_, _, __param): __param; }).get_shootY());
        var var185: en.mob.boss.TimeKeeper = (switch (inf) { case __ClosureCtx_15191.Ctx(_, _, __param): __param; });
        var185.curShurikenAttk--;
        var curShurikenAttk2: Int = (switch (inf) { case __ClosureCtx_15191.Ctx(_, _, __param): __param; }).curShurikenAttk;
        if (curShurikenAttk2 > 0) {
            (switch (inf) { case __ClosureCtx_15191.Ctx(_, _, __param): __param; }).shurikenShootAttk.resetCoolDown();
            (switch (inf) { case __ClosureCtx_15191.Ctx(_, _, __param): __param; }).shurikenShootAttk.prepare(null);
            var shurikenShootAttk2: OldSkill = (switch (inf) { case __ClosureCtx_15191.Ctx(_, _, __param): __param; }).shurikenShootAttk;
            if (shurikenShootAttk2.chargeF > 0.0) {
                var204 = shurikenShootAttk2.chargeF - shurikenShootAttk2.secToFrames(0.2);
                shurikenShootAttk2.chargeF = (var204 > 1.0 ? var204 : 1.0);
            }
        } else {
            var duration: Float = (switch (inf) { case __ClosureCtx_15191.Ctx(_, _, __param): __param; }).adaptLockDuration((switch (inf) { case __ClosureCtx_15191.Ctx(__param, _, _): __param; }).lockAiAfter);
            (switch (inf) { case __ClosureCtx_15191.Ctx(_, _, __param): __param; }).lockAiS(duration);
            var cd2: tool.Cooldown = (switch (inf) { case __ClosureCtx_15191.Ctx(_, _, __param): __param; }).cd;
            var var217: Float = Math.ffloor(duration * (switch (inf) { case __ClosureCtx_15191.Ctx(_, _, __param): __param; }).cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1757413376);
            if (get2 == null || var217 >= get2.frames || !false) {
                if (var217 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var217;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(1757413376, var217);
                        cd2.fastCheck.set(1757413376, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
        }
    }

    public static function __anon_29995(arg0: __ClosureCtx_15196, announced: Float): Void {
        var var17: Float;
        var var11: Bool;
        var var6: Bool = (switch (arg0) { case __ClosureCtx_15196.Ctx(_, __param): __param; })[0];
        if (!var6) {
            var frontAttk2: OldSkill = (switch (arg0) { case __ClosureCtx_15196.Ctx(__param, _): __param; }).frontAttk;
            if (frontAttk2.chargeF > 0.0) {
                var17 = frontAttk2.framesToSec(frontAttk2.chargeF);
            } else {
                var17 = 0.0;
            }
            var11 = var17 <= 0.32;
        } else {
            var11 = false;
        }
        if (var11) {
            var var19: Array<Dynamic> = (switch (arg0) { case __ClosureCtx_15196.Ctx(_, __param): __param; });
            var19[0] = true;
            (switch (arg0) { case __ClosureCtx_15196.Ctx(__param, _): __param; })._level.fx.attackAnnounce((switch (arg0) { case __ClosureCtx_15196.Ctx(__param, _): __param; }));
        }
    }

    public static function __anon_29998(arg0: __ClosureCtx_15198, inf: Float): Void {
        var o: tool.Team.TeamIterator;
        var o1: Entity;
        var var78: Float;
        var relativeTo2: Entity;
        var var106: Float;
        var relativeTo3: Entity;
        var var36: Bool;
        var var137: Float;
        var relativeTo4: Entity;
        var relativeTo5: Entity;
        var var38: Bool;
        var var197: Float;
        var relativeTo6: Entity;
        var relativeTo7: Entity;
        var var75: Bool;
        var var259: Float;
        var relativeTo8: Entity;
        var var285: Float;
        var relativeTo9: Entity;
        var var310: Bool;
        var var312: Float;
        var relativeTo10: Entity;
        var relativeTo11: Entity;
        var var365: Bool;
        var var367: Float;
        var relativeTo12: Entity;
        var relativeTo13: Entity;
        var var425: Float;
        var relativeTo14: Entity;
        var var441: Float;
        var relativeTo15: Entity;
        var relativeTo16: Entity;
        var var483: Float;
        var var493: Float;
        var var521: Float;
        var relativeTo17: Entity;
        var var551: Float;
        var relativeTo18: Entity;
        var var579: Bool;
        var var582: Float;
        var relativeTo19: Entity;
        var relativeTo20: Entity;
        var var637: Bool;
        var var640: Float;
        var relativeTo21: Entity;
        var relativeTo22: Entity;
        var var730: Int;
        var var742: Float;
        var var745: Float;
        var var751: Float;
        var var754: Int;
        var pf: Platform;
        var var763: Float;
        var fx2: Fx = (switch (arg0) { case __ClosureCtx_15198.Ctx(__param, _): __param; })._level.fx;
        var var50: en.mob.boss.TimeKeeper = (switch (arg0) { case __ClosureCtx_15198.Ctx(__param, _): __param; });
        var var7: Int = cast((switch (arg0) { case __ClosureCtx_15198.Ctx(__param, _): __param; }).curFrontAttk, Int);
        var7 = var7 % 2;
        var p: HSprite = fx2.playTimeKeeperAttack(var50, (var7 == 0 ? "kingsBladeFxAtkA" : "kingsBladeFxAtkB"), 1, 16773535, 16530435);
        var anim: AnimManager = p.get_anim();
        var var56: Float = 0.5 * (switch (arg0) { case __ClosureCtx_15198.Ctx(__param, _): __param; }).frontAttk.getCastSpeed();
        if (!anim.destroyed && anim.stack.length > 0) {
            anim.stack[anim.stack.length - 1].speed = var56;
        }
        if ((switch (arg0) { case __ClosureCtx_15198.Ctx(__param, _): __param; })._team == null) {
            o = null;
        } else {
            var var65: tool.Team = (switch (arg0) { case __ClosureCtx_15198.Ctx(__param, _): __param; })._team;
            o = var65.opponentsIterator.reset(var65);
        }
        while (o.hasNext()) {
            o1 = o.next();
            if (o1.life > 0) {
                var frontArea2: tool.Area = (switch (arg0) { case __ClosureCtx_15198.Ctx(__param, _): __param; }).frontArea;
                if (o1.life > 0 && !o1.destroyed) {
                    if (o1.useRectHitbox) {
                        if (frontArea2.isCircle) {
                            if (frontArea2.relativeTo == null) {
                                var78 = frontArea2.x;
                            } else {
                                relativeTo2 = frontArea2.relativeTo;
                                var78 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + frontArea2.x * frontArea2.relativeTo.dir;
                            }
                            if (var78 >= (o1.cx + o1.xr) * 24.0 - o1.radius - frontArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                if (frontArea2.relativeTo == null) {
                                    var106 = frontArea2.x;
                                } else {
                                    relativeTo3 = frontArea2.relativeTo;
                                    var106 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + frontArea2.x * frontArea2.relativeTo.dir;
                                }
                                var36 = var106 < (o1.cx + o1.xr) * 24.0 + o1.radius + frontArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var36 = false;
                            }
                            if (var36) {
                                if (frontArea2.relativeTo == null) {
                                    var137 = frontArea2.y;
                                } else {
                                    if (frontArea2.relativeTo.affects[0].length > 0) {
                                        relativeTo4 = frontArea2.relativeTo;
                                        var137 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - frontArea2.relativeTo.hei * 0.5 + frontArea2.y;
                                    } else {
                                        relativeTo5 = frontArea2.relativeTo;
                                        var137 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + frontArea2.y;
                                    }
                                }
                                var38 = var137 >= (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 - o1.hei * 0.5 - frontArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var38 = false;
                            }
                            if (var38) {
                                if (frontArea2.relativeTo == null) {
                                    var197 = frontArea2.y;
                                } else {
                                    if (frontArea2.relativeTo.affects[0].length > 0) {
                                        relativeTo6 = frontArea2.relativeTo;
                                        var197 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - frontArea2.relativeTo.hei * 0.5 + frontArea2.y;
                                    } else {
                                        relativeTo7 = frontArea2.relativeTo;
                                        var197 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + frontArea2.y;
                                    }
                                }
                                var75 = var197 < (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 + o1.hei * 0.5 + frontArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var75 = false;
                            }
                        } else {
                            if (frontArea2.relativeTo == null) {
                                var259 = frontArea2.x;
                            } else {
                                relativeTo8 = frontArea2.relativeTo;
                                var259 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + frontArea2.x * frontArea2.relativeTo.dir;
                            }
                            if (var259 >= (o1.cx + o1.xr) * 24.0 - o1.radius - frontArea2.widPx * 0.5) {
                                if (frontArea2.relativeTo == null) {
                                    var285 = frontArea2.x;
                                } else {
                                    relativeTo9 = frontArea2.relativeTo;
                                    var285 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + frontArea2.x * frontArea2.relativeTo.dir;
                                }
                                var310 = var285 < (o1.cx + o1.xr) * 24.0 + o1.radius + frontArea2.widPx * 0.5;
                            } else {
                                var310 = false;
                            }
                            if (var310) {
                                if (frontArea2.relativeTo == null) {
                                    var312 = frontArea2.y;
                                } else {
                                    if (frontArea2.relativeTo.affects[0].length > 0) {
                                        relativeTo10 = frontArea2.relativeTo;
                                        var312 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - frontArea2.relativeTo.hei * 0.5 + frontArea2.y;
                                    } else {
                                        relativeTo11 = frontArea2.relativeTo;
                                        var312 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + frontArea2.y;
                                    }
                                }
                                var365 = var312 >= (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 - o1.hei * 0.5 - frontArea2.heiPx * 0.5;
                            } else {
                                var365 = false;
                            }
                            if (var365) {
                                if (frontArea2.relativeTo == null) {
                                    var367 = frontArea2.y;
                                } else {
                                    if (frontArea2.relativeTo.affects[0].length > 0) {
                                        relativeTo12 = frontArea2.relativeTo;
                                        var367 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - frontArea2.relativeTo.hei * 0.5 + frontArea2.y;
                                    } else {
                                        relativeTo13 = frontArea2.relativeTo;
                                        var367 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + frontArea2.y;
                                    }
                                }
                                var75 = var367 < (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 + o1.hei * 0.5 + frontArea2.heiPx * 0.5;
                            } else {
                                var75 = false;
                            }
                        }
                    } else {
                        if (frontArea2.isCircle) {
                            if (frontArea2.relativeTo == null) {
                                var425 = frontArea2.x;
                            } else {
                                relativeTo14 = frontArea2.relativeTo;
                                var425 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + frontArea2.x * frontArea2.relativeTo.dir;
                            }
                            if (frontArea2.relativeTo == null) {
                                var441 = frontArea2.y;
                            } else {
                                if (frontArea2.relativeTo.affects[0].length > 0) {
                                    relativeTo15 = frontArea2.relativeTo;
                                    var441 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - frontArea2.relativeTo.hei * 0.5 + frontArea2.y;
                                } else {
                                    relativeTo16 = frontArea2.relativeTo;
                                    var441 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + frontArea2.y;
                                }
                            }
                            var483 = (o1.cx + o1.xr) * 24.0;
                            var493 = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5;
                            var75 = (var425 - var483) * (var425 - var483) + (var441 - var493) * (var441 - var493) <= (frontArea2.widPx / 24.0 * 24.0 * 0.5 + o1.radius) * (frontArea2.widPx / 24.0 * 24.0 * 0.5 + o1.radius);
                        } else {
                            if (frontArea2.relativeTo == null) {
                                var521 = frontArea2.x;
                            } else {
                                relativeTo17 = frontArea2.relativeTo;
                                var521 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + frontArea2.x * frontArea2.relativeTo.dir;
                            }
                            if ((o1.cx + o1.xr) * 24.0 >= var521 - frontArea2.widPx * 0.5 - o1.radius * 0.75) {
                                if (frontArea2.relativeTo == null) {
                                    var551 = frontArea2.x;
                                } else {
                                    relativeTo18 = frontArea2.relativeTo;
                                    var551 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + frontArea2.x * frontArea2.relativeTo.dir;
                                }
                                var579 = (o1.cx + o1.xr) * 24.0 < var551 + frontArea2.widPx * 0.5 + o1.radius * 0.75;
                            } else {
                                var579 = false;
                            }
                            if (var579) {
                                if (frontArea2.relativeTo == null) {
                                    var582 = frontArea2.y;
                                } else {
                                    if (frontArea2.relativeTo.affects[0].length > 0) {
                                        relativeTo19 = frontArea2.relativeTo;
                                        var582 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - frontArea2.relativeTo.hei * 0.5 + frontArea2.y;
                                    } else {
                                        relativeTo20 = frontArea2.relativeTo;
                                        var582 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + frontArea2.y;
                                    }
                                }
                                var637 = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 >= var582 - frontArea2.heiPx * 0.5 - o1.radius * 0.75;
                            } else {
                                var637 = false;
                            }
                            if (var637) {
                                if (frontArea2.relativeTo == null) {
                                    var640 = frontArea2.y;
                                } else {
                                    if (frontArea2.relativeTo.affects[0].length > 0) {
                                        relativeTo21 = frontArea2.relativeTo;
                                        var640 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - frontArea2.relativeTo.hei * 0.5 + frontArea2.y;
                                    } else {
                                        relativeTo22 = frontArea2.relativeTo;
                                        var640 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + frontArea2.y;
                                    }
                                }
                                var75 = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 < var640 + frontArea2.heiPx * 0.5 + o1.radius * 0.75;
                            } else {
                                var75 = false;
                            }
                        }
                    }
                } else {
                    var75 = false;
                }
            } else {
                var75 = false;
            }
            if (var75) {
                var ad: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob((switch (arg0) { case __ClosureCtx_15198.Ctx(__param, _): __param; }), (switch (arg0) { case __ClosureCtx_15198.Ctx(_, __param): __param; }).power, (switch (arg0) { case __ClosureCtx_15198.Ctx(__param, _): __param; }).brutalityTier);
                tool.atk.AttackUtils.hit(ad, o1);
            }
        }
        if (ui.Console.ME.flags.exists("area")) {
            (switch (arg0) { case __ClosureCtx_15198.Ctx(__param, _): __param; })._level.fx.debugArea((switch (arg0) { case __ClosureCtx_15198.Ctx(__param, _): __param; }).frontArea, null);
        }
        var var711: en.mob.boss.TimeKeeper = (switch (arg0) { case __ClosureCtx_15198.Ctx(__param, _): __param; });
        var curFrontAttk2: Int = cast(var711.curFrontAttk, Int);
        var711.curFrontAttk = curFrontAttk2 + 1;
        var curFrontAttk3: Int = cast((switch (arg0) { case __ClosureCtx_15198.Ctx(__param, _): __param; }).curFrontAttk, Int);
        if (curFrontAttk3 < (switch (arg0) { case __ClosureCtx_15198.Ctx(__param, _): __param; }).nFrontAttk) {
            var dir2: Float = (switch (arg0) { case __ClosureCtx_15198.Ctx(__param, _): __param; }).dir;
            var life2: Int = (switch (arg0) { case __ClosureCtx_15198.Ctx(__param, _): __param; }).life;
            if (life2 > 0 && !(switch (arg0) { case __ClosureCtx_15198.Ctx(__param, _): __param; }).destroyed) {
                var730 = (dir2 > 0.0 ? 1 : -1);
                var742 = 0.5 + ((switch (arg0) { case __ClosureCtx_15198.Ctx(__param, _): __param; }).dx + (switch (arg0) { case __ClosureCtx_15198.Ctx(__param, _): __param; }).bdx + (dir2 < 0.0 ? -dir2 : dir2)) * 5.0;
                if ((switch (arg0) { case __ClosureCtx_15198.Ctx(__param, _): __param; }).get_pf() == null) {
                    var745 = 0.0;
                } else {
                    var751 = (switch (arg0) { case __ClosureCtx_15198.Ctx(__param, _): __param; }).cx + (switch (arg0) { case __ClosureCtx_15198.Ctx(__param, _): __param; }).xr;
                    if (var730 == -1) {
                        var754 = (switch (arg0) { case __ClosureCtx_15198.Ctx(__param, _): __param; }).get_pf().left;
                    } else {
                        pf = (switch (arg0) { case __ClosureCtx_15198.Ctx(__param, _): __param; }).get_pf();
                        var754 = pf.left + pf.wid - 1 + 1;
                    }
                    var763 = var751 - var754;
                    var745 = (var763 < 0.0 ? -var763 : var763);
                }
                if (var742 < var745) {
                    (switch (arg0) { case __ClosureCtx_15198.Ctx(__param, _): __param; }).bump(dir2, 0.0, true);
                }
            }
            (switch (arg0) { case __ClosureCtx_15198.Ctx(__param, _): __param; }).frontAttk.resetCoolDown();
            (switch (arg0) { case __ClosureCtx_15198.Ctx(__param, _): __param; }).frontAttk.prepare(null);
        } else {
            (switch (arg0) { case __ClosureCtx_15198.Ctx(__param, _): __param; }).endFrontAttk();
        }
    }

    public static function __anon_30018(arg0: __ClosureCtx_15205, distance: Float): Void {
        (switch (arg0) { case __ClosureCtx_15205.Ctx(__param, _): __param; })._level.fx.timeKeeperDash(((switch (arg0) { case __ClosureCtx_15205.Ctx(__param, _): __param; }).cx + (switch (arg0) { case __ClosureCtx_15205.Ctx(__param, _): __param; }).xr) * 24.0, ((switch (arg0) { case __ClosureCtx_15205.Ctx(__param, _): __param; }).cy + (switch (arg0) { case __ClosureCtx_15205.Ctx(__param, _): __param; }).yr) * 24.0 - (switch (arg0) { case __ClosureCtx_15205.Ctx(__param, _): __param; }).hei * 0.5, (switch (arg0) { case __ClosureCtx_15205.Ctx(_, __param): __param; })[0] * 24.0, (switch (arg0) { case __ClosureCtx_15205.Ctx(__param, _): __param; }).dir, distance, 15637265);
    }

    public static function __anon_30031(): Void {
    }

    public static function __anon_30034(): Void {
    }

    public static function __anon_30037(): Void {
    }

    public static function __anon_30056(): Void {
    }

    public static function __anon_30058(tpf: __ClosureCtx_15213): Void {
        (switch (tpf) { case __ClosureCtx_15213.Ctx(_, _, __param): __param; }).setPosCase((switch (tpf) { case __ClosureCtx_15213.Ctx(_, __param, _): __param; }), (switch (tpf) { case __ClosureCtx_15213.Ctx(__param, _, _): __param; }).walkY, null, null);
    }

    public static function __anon_30061(): Void {
    }

    public static function __anon_30065(): Void {
    }

    public static function __anon_30072(arg0: en.mob.boss.TimeKeeper): Void {
        var cdInst: tool.Cooldown.CdInst;
        var arg0Cd: tool.Cooldown = arg0.cd;
        var var18: Float = Math.ffloor(99999.0 * arg0.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = arg0Cd.fastCheck.get(1776287744);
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
                    cdInst = new tool.Cooldown.CdInst(1776287744, var18);
                    arg0Cd.fastCheck.set(1776287744, cdInst);
                    arg0Cd.cdList.push(cdInst);
                }
            }
        }
    }

    public static function __anon_30073(): Void {
    }

    public static function __anon_30075(): Void {
    }

    public static function __anon_30078(): Void {
    }

    public static function __anon_30083(): Void {
    }

    public static function __anon_30085(): Void {
    }

    public static function __anon_30087(): Void {
    }
}

private class RadiusSword {
    public var isHidden: Bool;
    public var spr: HSprite;
    public var be: en.mob.boss.TimeKeeper;
    public var level: pr.Level;
    public var baseRadius: Float;
    public var radius: Float;
    public var ang: Float;
    public var idx: Int;
    public var max: Int;
    public var ots: Array<HSprite>;
    public var defaultSpeedAng: Float;
    public var speedAng: Float;

    public function new(be: en.mob.boss.TimeKeeper, idx: Int, max: Int) {
        this.speedAng = 0.0;
        this.defaultSpeedAng = 0.03;
        this.max = max;
        this.be = be;
        this.level = be._level;
        this.idx = idx;
        var var7: Null<Float> = 0.5;
        var var9: Null<Float> = 0.5;
        if (var9 == null) {
            var9 = 0.0;
        }
        if (var7 == null) {
            var7 = 0.0;
        }
        var hSprite: HSprite = new HSprite(Assets.gameElements, "shuriken", 0, null);
        if (null != null) {
            null.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var7, Float);
        pivot2.centerFactorY = cast(var9, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
        this.spr = hSprite;
        this.level.scroller.addChildAt(this.spr, Const.DP_ROOM_FRONT);
        this.spr.alpha = 0.0;
        this.isHidden = true;
        var spr2: HSprite = this.spr;
        var var52: Float = Math.random() * 3.1415 * (Std.random(2) * 2 - 1);
        spr2.posChanged = true;
        spr2.rotation = var52;
        this.ots = ([] : Array<HSprite>);
    }

    public function show(baseRadius: Float): Void {
        var var8: (Void -> Float);
        var var10: ((Float) -> Void);
        this.baseRadius = baseRadius;
        this.radius = baseRadius;
        var beTw: Tweenie = this.be.tw;
        var var7: (Void -> Dynamic) = () -> this.spr.alpha;
        if (var7 == null) {
            var8 = null;
        } else {
            var8 = () -> cast(var7(), Float);
        }
        var var9: ((Dynamic) -> Void) = (_setV) -> this.spr.alpha = cast(_setV, Float);
        var10 = var9;
        var _tween: Tween = Tweenie.inlineL357(beTw, var8, var10, null, 1.0, 100.0);
        this.isHidden = false;
        this.speedAng = this.defaultSpeedAng;
        this.ang = this.idx * (6.28 / this.max);
    }

    public function hide(): Void {
        this.spr.alpha = 0.0;
        this.isHidden = true;
    }

    public function destroy(): Void {
        for (ot in this.ots) {
            if (ot != null && ot.parent != null) {
                ot.parent.removeChild(ot);
            }
        }
        var spr2: HSprite = this.spr;
        if (spr2 != null && spr2.parent != null) {
            spr2.parent.removeChild(spr2);
        }
    }

    public function postUpdate(dt: Float): Void {
        var var54: Float;
        var var68: Float;
        var var17: Bool;
        var cdInst: tool.Cooldown.CdInst;
        var spPivot: SpritePivot;
        var be5: en.mob.boss.TimeKeeper;
        var be6: en.mob.boss.TimeKeeper;
        var glowInnerColor2: Null<Int>;
        var be3: en.mob.boss.TimeKeeper;
        this.radius = this.baseRadius * ((this.idx : Int) % 2 == 0 ? 0.9 : 1.0);
        this.speedAng *= Math.pow(1.05, dt);
        this.ang += this.speedAng * dt;
        var spr2: HSprite = this.spr;
        var be2: en.mob.boss.TimeKeeper = this.be;
        if (be2.spr != null) {
            var54 = be2.spr.x;
        } else {
            var54 = (be2.cx + be2.xr) * 24.0;
        }
        var var63: Float = var54 + Math.cos(this.ang) * this.radius;
        spr2.posChanged = true;
        spr2.x = var63;
        var spr3: HSprite = this.spr;
        var be4: en.mob.boss.TimeKeeper = this.be;
        if (be4.spr != null) {
            var68 = be4.spr.y;
        } else {
            var68 = (be4.cy + be4.yr) * 24.0;
        }
        var var82: Float = var68 - this.be.hei * 0.5 + Math.sin(this.ang) * this.radius;
        spr3.posChanged = true;
        spr3.y = var82;
        var spr4: HSprite = this.spr;
        spr4.posChanged = true;
        spr4.rotation += 0.1 * dt;
        var beCd: tool.Cooldown = this.be.cd;
        var var92: Int = 1793064960 | (this.idx & 2097151);
        var var96: Float = 0.1 * this.be.cd.baseFps;
        if (beCd.fastCheck.exists(var92)) {
            var17 = true;
        } else {
            var var101: Float = Math.ffloor(var96 * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = beCd.fastCheck.get(var92);
            if (get2 == null || var101 >= get2.frames || !false) {
                if (var101 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        beCd.cdList.remove(get2);
                        get2.frames = 0.0;
                        beCd.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var101;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(var92, var101);
                        beCd.fastCheck.set(var92, cdInst);
                        beCd.cdList.push(cdInst);
                    }
                }
            }
            var17 = false;
        }
        if (!var17 && !this.isHidden) {
            var sp: HSprite = null;
            for (o in this.ots) {
                if (o.alpha <= 0.0) {
                    sp = o;
                    break;
                }
            }
            if (sp == null) {
                sp = new HSprite(this.spr.lib, this.spr.groupName, this.spr.frame, null);
                spPivot = sp.pivot;
                spPivot.centerFactorX = 0.5;
                spPivot.centerFactorY = 0.5;
                spPivot.usingFactor = true;
                spPivot.isUndefined = false;
                be5 = this.be;
                be6 = this.be;
                if (be6._infos == null) {
                    be6._infos = Data.mob.byId.get(be6.type);
                }
                glowInnerColor2 = be6._infos.glowInnerColor;
                be3 = this.be;
                if (be3._infos == null) {
                    be3._infos = Data.mob.byId.get(be3.type);
                }
                be5.setGlowColor(cast(glowInnerColor2, Int), be3._infos.glowOuterColor, null, sp);
                this.level.scroller.addChildAt(sp, Const.DP_ROOM_BACK - 1);
                this.ots.push(sp);
            }
            sp.posChanged = true;
            sp.x = this.spr.x;
            sp.posChanged = true;
            sp.y = this.spr.y;
            sp.alpha = 0.4;
            sp.posChanged = true;
            sp.rotation = this.spr.rotation;
        }
        for (o in this.ots) {
            o.alpha -= 0.02 * this.be.get_tmod();
            if (o.alpha < 0.0) {
                o.alpha = 0.0;
            }
        }
    }
}
