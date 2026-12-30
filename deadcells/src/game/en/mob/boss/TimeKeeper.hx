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
    Ctx(arg0: Rows.MobSkillRow, arg1: Array<Float>, arg2: en.mob.boss.TimeKeeper);
}

enum __ClosureCtx_15196 {
    Ctx(arg0: en.mob.boss.TimeKeeper, arg1: Array<Dynamic>);
}

enum __ClosureCtx_15198 {
    Ctx(arg0: en.mob.boss.TimeKeeper, arg1: Rows.MobSkillRow);
}

enum __ClosureCtx_15205 {
    Ctx(arg0: en.mob.boss.TimeKeeper, arg1: Array<Float>);
}

enum __ClosureCtx_15213 {
    Ctx(arg0: Platform, arg1: Int, arg2: en.mob.boss.TimeKeeper);
}

class TimeKeeper extends en.mob.Boss implements en.interfaces.BossRushEntity {
    @:generated public static var __eclids: Array<Int> = [50113, 44161, 32068, 38538];

    @:s public var resistRoot: Float = 0.6;
    @:s public var resistStun: Float = 0.8;
    @:s public var shortRangeMax: Int = 4;
    @:s public var midRangeMin: Int = 7;
    @:s public var midRangeMax: Int = 13;
    @:s public var longRangeMin: Int = 16;
    @:s public var rangeHook: Int = 30;
    @:s public var dangerRange: Int = 4;
    @:s public var checkIsDanger: Int = 6;
    public var hook: tool.HookChainTimeKeeper;
    public var onions: Array<HSprite>;
    public var radiusSwords: Array<RadiusSword>;
    public var timeBeforeDanger: Float;
    public var isInDanger: Bool;
    public var fxHook: HSprite;
    public var battleVoices: RandDeck;
    @:s public var isBeaten: Bool;
    @:s public var bossRushModifiers: { var cdMod: Float; var enabled: Bool; var heal: Float; var lockMod: Float; };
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
    public var prevName: String = "";
    public var px: Float;
    public var py: Float;
    public var shuLaunch: HSprite;
    public var prevSprX: Float = 0.0;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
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

    @:generated public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.boss.TimeKeeper {
        var e: en.mob.boss.TimeKeeper = new en.mob.boss.TimeKeeper(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public override function init(): Void {
        super.init();
        this.curFrontAttk = 0;
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(171966464, 99999.0 * this.cd.baseFps, false);
        this.needLevelUp = false;
        this.isDashing = false;
        this.animationTracks = Assets.getAnimationTracks(({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/timeKeeper_tracks.json", hxd.res.Resource); }));
        this.levelUpSteps.push({ curLB: 1, lifeStep: 0.8, cond: null });
        this.levelUpSteps.push({ curLB: 2, lifeStep: 0.5, cond: function(): Bool {
        var var2: Float;
        var cdInst: tool.Cooldown.ToolCdInst;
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
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_lady1.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_lady2.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_lady3.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_lady4.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_lady5.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_lady6.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_lady7.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_lady8.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.shuffle();
        this.battleVoices = new RandDeck(null);
        this.battleVoices.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/enm/enm_berserk_voice1.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.battleVoices.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/enm/enm_berserk_voice2.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.battleVoices.shuffle();
    }

    public override function setReady(): Void {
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
            var var14: Room;
            if (var13._level == null) {
                var14 = null;
            } else {
                var var15: LevelMap = (var13._level == null ? null : var13._level.map);
                var14 = var15.getRoomAt(var13.cx, var13.cy);
            }
            var var16: Room;
            if (this._level == null) {
                var16 = null;
            } else {
                var var35: LevelMap = (this._level == null ? null : this._level.map);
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
        var atlas: SpriteLib = Assets.lib.get("atlas/timeKeeper.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(atlas, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/timeKeeper0_n.png", hxd.res.Image) : hxd.res.Image)));
        super.setColorMap("timeKeeper", "default", null);
        this.spr.get_anim().registerStateAnim("stun", 10, null, function(): Bool {
        if (!this.isBeaten) {
            return this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15;
        }
        return true;
    });
        this.spr.get_anim().registerStateAnim("walk", 2, cast 1, function(): Bool {
        var var18: Bool;
        var var23: Bool;
        if (this._level != null && (this._level == null ? null : this._level.map) != null) {
            if (!((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0)) {
                if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                    var var54: LevelMap = (this._level == null ? null : this._level.map);
                    var var56: Int = this.cx;
                    var var57: Int = this.cy;
                    var18 = var56 >= 0 && var56 < var54.wid && var57 >= 0 && var57 < var54.hei && var54.collisions[var56 + var57 * var54.wid] & 512 != 0;
                } else {
                    var18 = false;
                }
            } else {
                var18 = true;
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
    });
        this.spr.get_anim().registerStateAnim("run", 1, cast 1, function(): Bool {
        var var18: Bool;
        var var21: Bool;
        if (this._level != null && (this._level == null ? null : this._level.map) != null) {
            if (!((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0)) {
                if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                    var var52: LevelMap = (this._level == null ? null : this._level.map);
                    var var54: Int = this.cx;
                    var var55: Int = this.cy;
                    var18 = var54 >= 0 && var54 < var52.wid && var55 >= 0 && var55 < var52.hei && var52.collisions[var54 + var55 * var52.wid] & 512 != 0;
                } else {
                    var18 = false;
                }
            } else {
                var18 = true;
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
    });
        this.spr.get_anim().registerStateAnim("idle", 0, null, null);
        this.spr.get_anim().onEnterFrame = function(f: Int): Void {
        var anim: AnimManager = this.spr.get_anim();
        if (!anim.destroyed && anim.stack.length > 0) {
            if (anim.stack[0].group == "atk") {
                if (f == 5) {
                    var fx2: Fx = this._level.fx;
                    var anim2: AnimManager = this.spr.get_anim();
                    fx2.playMobAttackAnim(this, "bigZombieFxA", null, (1.0 : Null<Float>), (anim2.genSpeed : Float) * ((!anim2.destroyed && anim2.stack.length > 0 ? anim2.stack[anim2.stack.length - 1].speed : 1.0) : Float));
                }
                if (f == 10) {
                    var fx3: Fx = this._level.fx;
                    var anim3: AnimManager = this.spr.get_anim();
                    fx3.playMobAttackAnim(this, "bigZombieFxB", null, (1.0 : Null<Float>), (anim3.genSpeed : Float) * ((!anim3.destroyed && anim3.stack.length > 0 ? anim3.stack[anim3.stack.length - 1].speed : 1.0) : Float));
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
        var targetGetterFunction: (Void -> Array<Entity>) = function(): Array<Entity> {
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
        var inf: Rows.MobSkillRow = super.getOldSkillInfos("shuriken");
        var ang=0.0;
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
        this.shurikenShootAttk.dynOnCharging = (r) -> {};
        this.shurikenShootAttk.dynOnAttackAnim = function() {
            this.spr.get_anim().play("throwShuriken", null, null).stopOnLastFrame();
            this.updateShurikenLaunch();
            this._level.fx.shurikenShine(this.shuLaunch.x, this.shuLaunch.y, 16777215);
            this.shurikenShootAttk.playReleaseSfx(null, null);
            Audio.ME.playSpeechEvent(this.battleVoices.pop(), null, null);
        };
        this.shurikenShootAttk.dynOnExecute = function(rtLiftedArg0: Float): Void {
            var p: HSprite = this._level.fx.playTimeKeeperAttack(this, "fxThrowShuriken", 1, 16773535, 16530435);
            var anim: AnimManager = p.get_anim();
            var var46: Float = 0.5 * this.shurikenShootAttk.getCastSpeed();
            if (!anim.destroyed && anim.stack.length > 0) {
                anim.stack[anim.stack.length - 1].speed = var46;
            }
            var nemesisTarget2: Entity = this.nemesisTarget;
            var var65: Float = (nemesisTarget2.cy + nemesisTarget2.yr) * 24.0 - nemesisTarget2.hei * 0.5 - this.get_shootY();
            var nemesisTarget3: Entity = this.nemesisTarget;
            var var75: Float = Math.atan2(var65, (nemesisTarget3.cx + nemesisTarget3.xr) * 24.0 - this.get_shootX());
            ang=var75;
            if (this.dir == 1 && ang>0.785) ang=0.785; else if(this.dir==1 && ang< -0.785) ang=-0.785;
            if(this.dir == -1 && ang>0.0 && ang<2.355) ang=2.355;else if(this.dir == -1 && ang<0.0 && ang> -2.355) ang=-2.355;
            var ad: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf.power, this.brutalityTier);
            var timeKeeperShuriken: en.bu.TimeKeeperShuriken = new en.bu.TimeKeeperShuriken(this, ad, ang, cast 1);
            timeKeeperShuriken.init();
            timeKeeperShuriken.initOrigin(this.get_shootX(), this.get_shootY());
            var var185: en.mob.boss.TimeKeeper = this;
            var185.curShurikenAttk--;
            var curShurikenAttk2: Int = this.curShurikenAttk;
            if (curShurikenAttk2 > 0) {
                this.shurikenShootAttk.resetCoolDown();
                this.shurikenShootAttk.prepare(null);
                var shurikenShootAttk2: OldSkill = this.shurikenShootAttk;
                if (shurikenShootAttk2.chargeF > 0.0) {
                    var var204: Float = shurikenShootAttk2.chargeF - shurikenShootAttk2.secToFrames(0.2);
                    shurikenShootAttk2.chargeF = (var204 > 1.0 ? var204 : 1.0);
                }
            } else {
                var duration: Float = this.adaptLockDuration(inf.lockAiAfter);
                this.lockAiS(duration);
                var cd2: tool.Cooldown = this.cd;
                cd2._setF(1757413376, duration * this.cd.baseFps, false);
            }
        };
        this.frontArea = new tool.Area(super.getOldSkillInfos("front").radius * 24.0, null);
        this.frontArea.setRelativePos(this, this.frontArea.widPx / 24.0 * 24.0 * 0.5, 0.0);
        this.symFrontArea = new tool.Area(super.getOldSkillInfos("front").radius * 24.0, null);
        this.symFrontArea.setRelativePos(this, -(this.frontArea.widPx / 24.0 * 24.0 * 0.5), 0.0);
        var inf = super.getOldSkillInfos("levelUpRadius");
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
            this.levelUpRadiusAttk.playChargeSfx(null, null);
            var arg0Cd: tool.Cooldown = this.cd;
            var get2: tool.Cooldown.ToolCdInst = arg0Cd.fastCheck.get(1759510528);
            if (get2 != null) {
                arg0Cd.cdList.remove(get2);
                get2.frames = 0.0;
                arg0Cd.fastCheck.remove(get2.k);
            }
            for (ps in this.radiusSwords) {
                ps.show(this.levelUpRadiusArea.widPx / 24.0 * 24.0 * 0.5);
            }
        };
        this.levelUpRadiusAttk.dynOnCharging = function(r): Void { this._level.fx.chargeArea(this.levelUpRadiusArea, r, 1370595); };
        this.levelUpRadiusAttk.dynOnAttackAnim = function(): Void {
            this.spr.get_anim().play("idleCast", null, null).stopOnLastFrame();
        };
        this.levelUpRadiusAttk.dynOnExecute = function(r: Float) {
            var cdInst: tool.Cooldown.ToolCdInst;
            var var33: (Void -> Float);
            var var35: ((Float) -> Void);
            var o: tool.Team.TeamIterator;
            var p: HSprite = this._level.fx.playTimeKeeperAttack(this, "fxKingsBladeCast", 1, 16773535, 16530435);
            var anim: AnimManager = p.get_anim();
            var var64: Float = 0.5 * this.levelUpRadiusAttk.getCastSpeed();
            if (!anim.destroyed && anim.stack.length > 0) {
                anim.stack[anim.stack.length - 1].speed = var64;
            }
            var arg0Cd: tool.Cooldown = this.cd;
            var var77: Float = Math.ffloor(99999.0 * this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.ToolCdInst = arg0Cd.fastCheck.get(1761607680);
            if (get2 != null && var77 < get2.frames && false) {} else {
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
                        cdInst = new tool.Cooldown.ToolCdInst(1761607680, var77);
                        arg0Cd.fastCheck.set(1761607680, cdInst);
                        arg0Cd.cdList.push(cdInst);
                    }
                }
            }
            if (this.bossLevel == 2) {
                var arg0Cd2: tool.Cooldown = this.cd;
                var var100: Float = Math.ffloor(this.cd.baseFps * 1000.0) / 1000.0;
                var get3: tool.Cooldown.ToolCdInst = arg0Cd2.fastCheck.get(1763704832);
                if (get3 != null && var100 < get3.frames && false) {} else {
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
                            var cdInst2: tool.Cooldown.ToolCdInst = new tool.Cooldown.ToolCdInst(1763704832, var100);
                            arg0Cd2.fastCheck.set(1763704832, cdInst2);
                            arg0Cd2.cdList.push(cdInst2);
                        }
                    }
                }
            }
            var viewport2: Viewport = this._level.viewport;
            var tw2: Tweenie = viewport2.tw;
            tw2.create_(function(): Dynamic { return viewport2.zoom; }, function(var1: Dynamic): Void { viewport2.set_zoom(cast(var1, Float)); }, null, 0.85, null, cast 1000).update(viewport2.updateSizes);
            this.lockAiS(99999.0);
            var audioTmp1 = this._level.lAudio;
            var loaderTmp1 = hxd.Res.get_loader();
            audioTmp1.playEvent((cast loaderTmp1.loadCache("sfx/enm/enm_berserk_lvluploop.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null).holdWhile(function(): Bool {
                if (!this.destroyed) {
                    return this.cd.fastCheck.exists(1761607680);
                }
                return false;
            }, true, (null : (hxd.snd.Channel -> Void)));
            if (this._team == null) {
                o = null;
            } else {
                var var128: tool.Team = this._team;
                o = var128.opponentsIterator.reset(var128);
            }
            while (o.hasNext()) {
                var o1=o.next();var var132:Float;
                if (o1 == null) {
                    var132 = 99999.0;
                } else {
                    var var134: Float;
                    if (o1 == null) {
                        var134 = 99999.0;
                    } else {
                        var rpHalf = 0.020833333333333332;
                        var var141: Float = this.cx + this.xr - (o1.cx + o1.xr);
                        var var154: Float = this.cy + this.yr - rpHalf * this.hei - (o1.cy + o1.yr - rpHalf * o1.hei);
                        var134 = var141 * var141 + var154 * var154;
                    }
                    var132 = Math.sqrt(var134);
                }
                if (var132 < 4.0) {
                    var var160 = o1==null?this.dir:((this.cx+this.xr)*24.0>(o1.cx+o1.xr)*24.0?-1:1);
                    var var174: Float;
                    if (o1 == null) {
                        var174 = 99999.0;
                    } else {
                        var var176: Float;
                        if (o1 == null) {
                            var176 = 99999.0;
                        } else {
                            var rpHalf2 = 0.020833333333333332;
                            var var186: Float = this.cx + this.xr - (o1.cx + o1.xr);
                            var var200: Float = this.cy + this.yr - rpHalf2 * this.hei - (o1.cy + o1.yr - rpHalf2 * o1.hei);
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
        var inf = super.getOldSkillInfos("front");
        var announced:Bool=false;
        this.frontAttk = super.createOldSkill("front", null);
        this.frontAttk.setTimers(inf.charge, this.adaptCDDuration(inf.coolDown), null);
        this.frontAttk.hitFrame = inf.hitFrame;
        this.frontAttk.useSoundsFromMob(inf);
        this.frontAttk.canMoveDuringCharge = false;
        this.frontAttk.dynOnChargeStart = () -> {
            var frontAttk2: OldSkill;
            this.frontAttk.playChargeSfx(null, null);
            announced = false;
            this.frontAttk.hitFrame = ((cast(this.curFrontAttk, Int) : Int) % 2 == 0 ? 14 : 16);
            this.lookAt(this.nemesisTarget);
            var curFrontAttk2: Null<Int> = this.curFrontAttk;
            if (curFrontAttk2 == 0) {
                var bossRushModifiers2: { var cdMod: Float; var enabled: Bool; var heal: Float; var lockMod: Float; } = this.bossRushModifiers;
                if (bossRushModifiers2.enabled) {
                    this.spr.get_anim().play("atkLoadA", null, null).loop(null);
                    frontAttk2 = this.frontAttk;
                    if (frontAttk2.chargeF > 0.0) {
                        var var53 = frontAttk2.chargeF - frontAttk2.secToFrames(inf.charge * 0.3);
                        frontAttk2.chargeF = (var53 > 1.0 ? var53 : 1.0);
                    }
                }
            }
            var curFrontAttk3: Null<Int> = this.curFrontAttk;
            if (curFrontAttk3 == 2) {
                this.spr.get_anim().play("atkLoadA", null, null).loop(null);
            }
            this.frontAttk.playChargeSfx(null, null);
            return;
        };
        this.frontAttk.dynOnCharging = function(rtLiftedArg0: Float): Void {
            var var6: Bool = announced;
            var var11: Bool;
            if (!var6) {
                var frontAttk2: OldSkill = this.frontAttk;
                var var17: Float = (frontAttk2.chargeF > 0.0 ? frontAttk2.framesToSec(frontAttk2.chargeF) : 0.0);
                var11 = var17 <= 0.32;
            } else {
                var11 = false;
            }
            if (var11) {
                announced = true;
                this._level.fx.attackAnnounce(this);
            }
        };
        this.frontAttk.dynOnAttackAnim = function() {
            var var100: Float;
            if ((cast(this.curFrontAttk, Int) : Int) % 2 == 0) {
                this.spr.get_anim().play("atkA", null, null);
                var fx2: Fx = this._level.fx;
                var var45: Float = (this.cx + this.xr) * 24.0 + this.dir * 22;
                var var53: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5 - 72.0;
                var arg0FrontAttk: OldSkill = this.frontAttk;
                var var59: Float;
                if (arg0FrontAttk.chargeF > 0.0) {
                    var59 = arg0FrontAttk.framesToSec(arg0FrontAttk.chargeF);
                } else {
                    var59 = 0.0;
                }
                if (this._infos == null) {
                    this._infos = Data.mob.byId.get(this.type);
                }
                fx2.chargeStarFree(var45, var53, var59, cast(this._infos.glowInnerColor, Int));
            } else {
                this.spr.get_anim().play("atkB", null, null);
                var fx3: Fx = this._level.fx;
                var var83: Float = (this.cx + this.xr) * 24.0 - this.dir * 75;
                var var93: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5 + 25.0;
                var arg0FrontAttk2: OldSkill = this.frontAttk;
                if (arg0FrontAttk2.chargeF > 0.0) {
                    var100 = arg0FrontAttk2.framesToSec(arg0FrontAttk2.chargeF);
                } else {
                    var100 = 0.0;
                }
                if (this._infos == null) {
                    this._infos = Data.mob.byId.get(this.type);
                }
                fx3.chargeStarFree(var83, var93, var100, cast(this._infos.glowInnerColor, Int));
            }
            this.move.stop();
            this.cancelVelocities();
            this.frontAttk.playReleaseSfx(null, null);
            Audio.ME.playSpeechEvent(this.battleVoices.pop(), null, null);
            if (this.delayedVolte != null) {
                this.onDelayedVolteCancel();
                this.delayedVolte = null;
            }
        };
        this.frontAttk.dynOnChargeComplete = function(): Void { this.frontAttk.playReleaseSfx(null, null); };
        this.frontAttk.dynOnExecute = function(rtLiftedArg0: Float): Void {
            var p: HSprite = this._level.fx.playTimeKeeperAttack(this, (cast(this.curFrontAttk,Int)%2==0 ? "kingsBladeFxAtkA" : "kingsBladeFxAtkB"), 1, 16773535, 16530435);
            var anim: AnimManager = p.get_anim();
            var var56: Float = 0.5 * this.frontAttk.getCastSpeed();
            if (!anim.destroyed && anim.stack.length > 0) {
                anim.stack[anim.stack.length - 1].speed = var56;
            }
            var o: tool.Team.TeamIterator;
            if (this._team == null) {
                o = null;
            } else {
                var var65: tool.Team = this._team;
                o = var65.opponentsIterator.reset(var65);
            }
            while (o.hasNext()) {
                var o1: Entity = o.next();
                var var75: Bool;
                if (o1.life > 0) {
                    var frontArea2: tool.Area = this.frontArea;
                    if(o1.life<=0 || o1.destroyed){var75=false;}else{
                        if (o1.useRectHitbox) {
                            if (frontArea2.isCircle) {
                                var var78: Float;
                                if (frontArea2.relativeTo == null) {
                                    var78 = frontArea2.x;
                                } else {
                                    var relativeTo2: Entity = frontArea2.relativeTo;
                                    var78 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + frontArea2.x * frontArea2.relativeTo.dir;
                                }
                                var var36: Bool;
                                if (var78 >= (o1.cx + o1.xr) * 24.0 - o1.radius - frontArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                    var var106: Float;
                                    if (frontArea2.relativeTo == null) {
                                        var106 = frontArea2.x;
                                    } else {
                                        var relativeTo3: Entity = frontArea2.relativeTo;
                                        var106 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + frontArea2.x * frontArea2.relativeTo.dir;
                                    }
                                    var36 = var106 < (o1.cx + o1.xr) * 24.0 + o1.radius + frontArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var36 = false;
                                }
                                var var38: Bool;
                                if (var36) {
                                    var var137: Float;
                                    if (frontArea2.relativeTo == null) {
                                        var137 = frontArea2.y;
                                    } else {
                                        if (frontArea2.relativeTo.affects[0].length > 0) {
                                            var relativeTo4: Entity = frontArea2.relativeTo;
                                            var137 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - frontArea2.relativeTo.hei * 0.5 + frontArea2.y;
                                        } else {
                                            var relativeTo5: Entity = frontArea2.relativeTo;
                                            var137 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + frontArea2.y;
                                        }
                                    }
                                    var38 = var137 >= (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 - o1.hei * 0.5 - frontArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var38 = false;
                                }
                                if (var38) {
                                    var var197: Float;
                                    if (frontArea2.relativeTo == null) {
                                        var197 = frontArea2.y;
                                    } else {
                                        if (frontArea2.relativeTo.affects[0].length > 0) {
                                            var relativeTo6: Entity = frontArea2.relativeTo;
                                            var197 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - frontArea2.relativeTo.hei * 0.5 + frontArea2.y;
                                        } else {
                                            var relativeTo7: Entity = frontArea2.relativeTo;
                                            var197 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + frontArea2.y;
                                        }
                                    }
                                    var75 = var197 < (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 + o1.hei * 0.5 + frontArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var75 = false;
                                }
                            } else {
                                var var259: Float;
                                if (frontArea2.relativeTo == null) {
                                    var259 = frontArea2.x;
                                } else {
                                    var relativeTo8: Entity = frontArea2.relativeTo;
                                    var259 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + frontArea2.x * frontArea2.relativeTo.dir;
                                }
                                var var310: Bool;
                                if (var259 >= (o1.cx + o1.xr) * 24.0 - o1.radius - frontArea2.widPx * 0.5) {
                                    var var285: Float;
                                    if (frontArea2.relativeTo == null) {
                                        var285 = frontArea2.x;
                                    } else {
                                        var relativeTo9: Entity = frontArea2.relativeTo;
                                        var285 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + frontArea2.x * frontArea2.relativeTo.dir;
                                    }
                                    var310 = var285 < (o1.cx + o1.xr) * 24.0 + o1.radius + frontArea2.widPx * 0.5;
                                } else {
                                    var310 = false;
                                }
                                var var365: Bool;
                                if (var310) {
                                    var var312: Float;
                                    if (frontArea2.relativeTo == null) {
                                        var312 = frontArea2.y;
                                    } else {
                                        if (frontArea2.relativeTo.affects[0].length > 0) {
                                            var relativeTo10: Entity = frontArea2.relativeTo;
                                            var312 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - frontArea2.relativeTo.hei * 0.5 + frontArea2.y;
                                        } else {
                                            var relativeTo11: Entity = frontArea2.relativeTo;
                                            var312 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + frontArea2.y;
                                        }
                                    }
                                    var365 = var312 >= (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 - o1.hei * 0.5 - frontArea2.heiPx * 0.5;
                                } else {
                                    var365 = false;
                                }
                                if (var365) {
                                    var var367: Float;
                                    if (frontArea2.relativeTo == null) {
                                        var367 = frontArea2.y;
                                    } else {
                                        if (frontArea2.relativeTo.affects[0].length > 0) {
                                            var relativeTo12: Entity = frontArea2.relativeTo;
                                            var367 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - frontArea2.relativeTo.hei * 0.5 + frontArea2.y;
                                        } else {
                                            var relativeTo13: Entity = frontArea2.relativeTo;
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
                                var var425: Float;
                                if (frontArea2.relativeTo == null) {
                                    var425 = frontArea2.x;
                                } else {
                                    var relativeTo14: Entity = frontArea2.relativeTo;
                                    var425 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + frontArea2.x * frontArea2.relativeTo.dir;
                                }
                                var var441: Float;
                                if (frontArea2.relativeTo == null) {
                                    var441 = frontArea2.y;
                                } else {
                                    if (frontArea2.relativeTo.affects[0].length > 0) {
                                        var relativeTo15: Entity = frontArea2.relativeTo;
                                        var441 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - frontArea2.relativeTo.hei * 0.5 + frontArea2.y;
                                    } else {
                                        var relativeTo16: Entity = frontArea2.relativeTo;
                                        var441 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + frontArea2.y;
                                    }
                                }
                                var var483: Float = (o1.cx + o1.xr) * 24.0;
                                var var493: Float = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5;
                                var75 = (var425 - var483) * (var425 - var483) + (var441 - var493) * (var441 - var493) <= (frontArea2.widPx / 24.0 * 24.0 * 0.5 + o1.radius) * (frontArea2.widPx / 24.0 * 24.0 * 0.5 + o1.radius);
                            } else {
                                var var521: Float;
                                if (frontArea2.relativeTo == null) {
                                    var521 = frontArea2.x;
                                } else {
                                    var relativeTo17: Entity = frontArea2.relativeTo;
                                    var521 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + frontArea2.x * frontArea2.relativeTo.dir;
                                }
                                var var579: Bool;
                                if ((o1.cx + o1.xr) * 24.0 >= var521 - frontArea2.widPx * 0.5 - o1.radius * 0.75) {
                                    var var551: Float;
                                    if (frontArea2.relativeTo == null) {
                                        var551 = frontArea2.x;
                                    } else {
                                        var relativeTo18: Entity = frontArea2.relativeTo;
                                        var551 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + frontArea2.x * frontArea2.relativeTo.dir;
                                    }
                                    var579 = (o1.cx + o1.xr) * 24.0 < var551 + frontArea2.widPx * 0.5 + o1.radius * 0.75;
                                } else {
                                    var579 = false;
                                }
                                var var637: Bool;
                                if (var579) {
                                    var var582: Float;
                                    if (frontArea2.relativeTo == null) {
                                        var582 = frontArea2.y;
                                    } else {
                                        if (frontArea2.relativeTo.affects[0].length > 0) {
                                            var relativeTo19: Entity = frontArea2.relativeTo;
                                            var582 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - frontArea2.relativeTo.hei * 0.5 + frontArea2.y;
                                        } else {
                                            var relativeTo20: Entity = frontArea2.relativeTo;
                                            var582 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + frontArea2.y;
                                        }
                                    }
                                    var637 = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 >= var582 - frontArea2.heiPx * 0.5 - o1.radius * 0.75;
                                } else {
                                    var637 = false;
                                }
                                if (var637) {
                                    var var640: Float;
                                    if (frontArea2.relativeTo == null) {
                                        var640 = frontArea2.y;
                                    } else {
                                        if (frontArea2.relativeTo.affects[0].length > 0) {
                                            var relativeTo21: Entity = frontArea2.relativeTo;
                                            var640 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - frontArea2.relativeTo.hei * 0.5 + frontArea2.y;
                                        } else {
                                            var relativeTo22: Entity = frontArea2.relativeTo;
                                            var640 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + frontArea2.y;
                                        }
                                    }
                                    var75 = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 < var640 + frontArea2.heiPx * 0.5 + o1.radius * 0.75;
                                } else {
                                    var75 = false;
                                }
                            }
                        }
                    }
                } else {
                    var75 = false;
                }
                if (var75) {
                    var ad: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf.power, this.brutalityTier);
                    tool.atk.AttackUtils.hit(ad, o1);
                }
            }
            if (ui.Console.ME.flags.exists("area")) {
                this._level.fx.debugArea(this.frontArea, null);
            }
            this.curFrontAttk++;
            var curFrontAttk3: Int = cast(this.curFrontAttk, Int);
            if (curFrontAttk3 < this.nFrontAttk) {
                var dir2: Float = this.dir;
                var life2: Int = this.life;
                if (life2 > 0 && !this.destroyed) {
                    var var730: Int = (dir2 > 0.0 ? 1 : -1);
                    var var742: Float = 0.5 + (this.dx + this.bdx + (dir2 < 0.0 ? -dir2 : dir2)) * 5.0;
                    var var745: Float;
                    if (this.get_pf() == null) {
                        var745 = 0.0;
                    } else {
                        var var751: Float = this.cx + this.xr;
                        var var754: Int;
                        if (var730 == -1) {
                            var754 = this.get_pf().left;
                        } else {
                            var pf: Platform = this.get_pf();
                            var754 = pf.left + pf.wid - 1 + 1;
                        }
                        var var763: Float = var751 - var754;
                        var745 = (var763 < 0.0 ? -var763 : var763);
                    }
                    if (var742 < var745) {
                        this.bump(dir2, 0.0, true);
                    }
                }
                this.frontAttk.resetCoolDown();
                this.frontAttk.prepare(null);
            } else {
                this.endFrontAttk();
            }
        };
        this.frontAttk.dynOnInterrupt = function(r): Void { this.endFrontAttk(); };
        var inf1: Rows.MobSkillRow = super.getOldSkillInfos("hook");
        var announced1:Bool=false;
        this.hookAttack = super.createOldSkill("hook", null);
        this.hookAttack.setTimers(inf1.charge, this.adaptCDDuration(inf1.coolDown), null);
        this.hookAttack.hitFrame = inf1.hitFrame;
        this.hookAttack.useSoundsFromMob(inf1);
        this.hookAttack.dynOnChargeStart = () -> {
            this.spr.get_anim().play("throwLoad", null, null).loop(null);
            this.hookAttack.playChargeSfx(null, null);
            this.lookAt(this.nemesisTarget);
            this.fxHook = this._level.fx.playTimeKeeperAttack(this, "fxThrowLoadKingsBlade", 99999, 16773535, 16530435);
            var anim: AnimManager = this.fxHook.get_anim();
            var var49: Float = 0.5 * this.hookAttack.getCastSpeed();
            if (!anim.destroyed && anim.stack.length > 0) {
                anim.stack[anim.stack.length - 1].speed = var49;
            }
            announced1 = false;
            if (this.delayedVolte != null) {
                this.onDelayedVolteCancel();
                this.delayedVolte = null;
            }
            return;
        };
        this.hookAttack.dynOnCharging = (announced) -> {
            var var17: Float;
            var var11: Bool;
            var var6: Bool = announced1;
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
                announced1 = true;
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
            var nemesisTarget3: Entity;
            var dir2: Int;
            var dir3: Int;
            var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf1.power, this.brutalityTier);
            var nemesisTarget2: Entity = this.nemesisTarget;
            var ang: Float = (nemesisTarget2 == null ? 0.0 : Math.atan2((nemesisTarget2.cy + nemesisTarget2.yr) * 24.0 - nemesisTarget2.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), (nemesisTarget2.cx + nemesisTarget2.xr) * 24.0 - (this.cx + this.xr) * 24.0));
            if (!this.isFacing(this.nemesisTarget)) {
                ang = (this.dir == 1 ? 0.0 : 3.14);
            } else {
                if (ang > 0.0) {
                    nemesisTarget3 = this.nemesisTarget;
                    var var74 = nemesisTarget3 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (nemesisTarget3.cx + nemesisTarget3.xr) * 24.0 ? -1 : 1);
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
            var audioTmp2 = this._level.lAudio;
            var loaderTmp2 = hxd.Res.get_loader();
            audioTmp2.playEvent((cast loaderTmp2.loadCache("sfx/enm/enm_berserk_hookshot.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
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
                hookHooked.setPosCase(((Std.int(this.shootXHook() / 24.0)) : Int), this.cy, null, null);
                this.hook.hooked.setAffectS(15, 1.5);
                this._level.fx.roots(this.hook.hooked, 1.5, 8186742, true);
            }
        };
        this.hook.onHook = (inf) -> {
            var cd2: tool.Cooldown;
            var cd3: tool.Cooldown;
            var get2: tool.Cooldown.ToolCdInst;
            var get3: tool.Cooldown.ToolCdInst;
            var cdInst: tool.Cooldown.ToolCdInst;
            inf.cancelVelocities();
            inf.setAffectS(8, cast(inf1.props.stunTime, Float));
            inf.lookAt(this);
            var var32: String = GetText.inlineL113(Lang.t, "Viens par ici, toi !", null);
            var life2: Int = this.life;
            if (life2 > 0 && !this.destroyed) {
                this.say(var32, null, null, null);
                if (this.lastSay != null) {
                    cd2 = this.cd;
                    cd3 = this.cd;
                    get2 = this.cd.fastCheck.get(226492416);
                    var var43: Float;
                    if (get2 == null) {
                        var43 = 0.0;
                    } else {
                        var43 = get2.frames;
                    }
                    var var54: Float = Math.ffloor(var43 / this.cd.baseFps * 0.7 * cd3.baseFps * 1000.0) / 1000.0;
                    get3 = cd2.fastCheck.get(226492416);
                    if (get3 != null && var54 < get3.frames && false) {} else {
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
                                cdInst = new tool.Cooldown.ToolCdInst(226492416, var54);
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
        var inf2: Rows.MobSkillRow = super.getOldSkillInfos("bigFront");
        var announced2:Bool=false;
        this.bigFrontAttk = super.createOldSkill("bigFront", null);
        this.bigFrontAttk.setTimers(inf2.charge, this.adaptCDDuration(inf2.coolDown), null);
        this.bigFrontAttk.hitFrame = inf2.hitFrame;
        this.bigFrontAttk.useSoundsFromMob(inf2);
        this.bigFrontAttk.dynOnChargeStart = () -> {
            this.bigFrontAttk.playChargeSfx(null, null);
            announced2 = false;
            this.lookAt(this.nemesisTarget);
            this.bigFrontAttk.playChargeSfx(null, null);
            this.spr.get_anim().play("atkLoadA", null, null).loop(null);
            return;
        };
        this.bigFrontAttk.dynOnCharging = (announced) -> {
            var var17: Float;
            var var11: Bool;
            var var6: Bool = announced2;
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
                announced2 = true;
                this._level.fx.attackAnnounce(this);
            }
            return;
        };
        this.bigFrontAttk.dynOnAttackAnim = function() {
            this.spr.get_anim().play("atkA", null, null);
            var fx2: Fx = this._level.fx;
            var var41: Float = (this.cx + this.xr) * 24.0 + this.dir * 22;
            var var49: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
            var arg0BigFrontAttk: OldSkill = this.bigFrontAttk;
            var var55: Float;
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
            this.bigFrontAttk.playReleaseSfx(null, null);
            Audio.ME.playSpeechEvent(this.battleVoices.pop(), null, null);
            if (this.delayedVolte != null) {
                this.onDelayedVolteCancel();
                this.delayedVolte = null;
            }
        };
        this.bigFrontAttk.dynOnChargeComplete = function(): Void { this.bigFrontAttk.playReleaseSfx(null, null); };
        this.bigFrontAttk.dynOnExecute = (inf) -> {
            var o: tool.Team.TeamIterator;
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
                var o1=o.next();
                var var70: Bool;
                if (o1.life > 0) {
                    var frontArea2: tool.Area = this.frontArea;
                    if(o1.life<=0 || o1.destroyed){var70=false;}else{
                        if (o1.useRectHitbox) {
                            if (frontArea2.isCircle) {
                                var var78: Float;
                                if (frontArea2.relativeTo == null) {
                                    var78 = frontArea2.x;
                                } else {
                                    var relativeTo2: Entity = frontArea2.relativeTo;
                                    var78 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + frontArea2.x * frontArea2.relativeTo.dir;
                                }
                                var var36: Bool;
                                if (var78 >= (o1.cx + o1.xr) * 24.0 - o1.radius - frontArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                    var var106: Float;
                                    if (frontArea2.relativeTo == null) {
                                        var106 = frontArea2.x;
                                    } else {
                                        var relativeTo3: Entity = frontArea2.relativeTo;
                                        var106 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + frontArea2.x * frontArea2.relativeTo.dir;
                                    }
                                    var36 = var106 < (o1.cx + o1.xr) * 24.0 + o1.radius + frontArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var36 = false;
                                }
                                var var38: Bool;
                                if (var36) {
                                    var var137: Float;
                                    if (frontArea2.relativeTo == null) {
                                        var137 = frontArea2.y;
                                    } else {
                                        if (frontArea2.relativeTo.affects[0].length > 0) {
                                            var relativeTo4: Entity = frontArea2.relativeTo;
                                            var137 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - frontArea2.relativeTo.hei * 0.5 + frontArea2.y;
                                        } else {
                                            var relativeTo5: Entity = frontArea2.relativeTo;
                                            var137 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + frontArea2.y;
                                        }
                                    }
                                    var38 = var137 >= (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 - o1.hei * 0.5 - frontArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var38 = false;
                                }
                                if (var38) {
                                    var var197: Float;
                                    if (frontArea2.relativeTo == null) {
                                        var197 = frontArea2.y;
                                    } else {
                                        if (frontArea2.relativeTo.affects[0].length > 0) {
                                            var relativeTo6: Entity = frontArea2.relativeTo;
                                            var197 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - frontArea2.relativeTo.hei * 0.5 + frontArea2.y;
                                        } else {
                                            var relativeTo7: Entity = frontArea2.relativeTo;
                                            var197 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + frontArea2.y;
                                        }
                                    }
                                    var70 = var197 < (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 + o1.hei * 0.5 + frontArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var70 = false;
                                }
                            } else {
                                var var259: Float;
                                if (frontArea2.relativeTo == null) {
                                    var259 = frontArea2.x;
                                } else {
                                    var relativeTo8: Entity = frontArea2.relativeTo;
                                    var259 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + frontArea2.x * frontArea2.relativeTo.dir;
                                }
                                var var310: Bool;
                                if (var259 >= (o1.cx + o1.xr) * 24.0 - o1.radius - frontArea2.widPx * 0.5) {
                                    var var285: Float;
                                    if (frontArea2.relativeTo == null) {
                                        var285 = frontArea2.x;
                                    } else {
                                        var relativeTo9: Entity = frontArea2.relativeTo;
                                        var285 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + frontArea2.x * frontArea2.relativeTo.dir;
                                    }
                                    var310 = var285 < (o1.cx + o1.xr) * 24.0 + o1.radius + frontArea2.widPx * 0.5;
                                } else {
                                    var310 = false;
                                }
                                var var365: Bool;
                                if (var310) {
                                    var var312: Float;
                                    if (frontArea2.relativeTo == null) {
                                        var312 = frontArea2.y;
                                    } else {
                                        if (frontArea2.relativeTo.affects[0].length > 0) {
                                            var relativeTo10: Entity = frontArea2.relativeTo;
                                            var312 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - frontArea2.relativeTo.hei * 0.5 + frontArea2.y;
                                        } else {
                                            var relativeTo11: Entity = frontArea2.relativeTo;
                                            var312 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + frontArea2.y;
                                        }
                                    }
                                    var365 = var312 >= (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 - o1.hei * 0.5 - frontArea2.heiPx * 0.5;
                                } else {
                                    var365 = false;
                                }
                                if (var365) {
                                    var var367: Float;
                                    if (frontArea2.relativeTo == null) {
                                        var367 = frontArea2.y;
                                    } else {
                                        if (frontArea2.relativeTo.affects[0].length > 0) {
                                            var relativeTo12: Entity = frontArea2.relativeTo;
                                            var367 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - frontArea2.relativeTo.hei * 0.5 + frontArea2.y;
                                        } else {
                                            var relativeTo13: Entity = frontArea2.relativeTo;
                                            var367 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + frontArea2.y;
                                        }
                                    }
                                    var70 = var367 < (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 + o1.hei * 0.5 + frontArea2.heiPx * 0.5;
                                } else {
                                    var70 = false;
                                }
                            }
                        } else {
                            if (frontArea2.isCircle) {
                                var var425: Float;
                                if (frontArea2.relativeTo == null) {
                                    var425 = frontArea2.x;
                                } else {
                                    var relativeTo14: Entity = frontArea2.relativeTo;
                                    var425 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + frontArea2.x * frontArea2.relativeTo.dir;
                                }
                                var var441: Float;
                                if (frontArea2.relativeTo == null) {
                                    var441 = frontArea2.y;
                                } else {
                                    if (frontArea2.relativeTo.affects[0].length > 0) {
                                        var relativeTo15: Entity = frontArea2.relativeTo;
                                        var441 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - frontArea2.relativeTo.hei * 0.5 + frontArea2.y;
                                    } else {
                                        var relativeTo16: Entity = frontArea2.relativeTo;
                                        var441 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + frontArea2.y;
                                    }
                                }
                                var var483: Float = (o1.cx + o1.xr) * 24.0;
                                var var493: Float = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5;
                                var70 = (var425 - var483) * (var425 - var483) + (var441 - var493) * (var441 - var493) <= (frontArea2.widPx / 24.0 * 24.0 * 0.5 + o1.radius) * (frontArea2.widPx / 24.0 * 24.0 * 0.5 + o1.radius);
                            } else {
                                var var521: Float;
                                if (frontArea2.relativeTo == null) {
                                    var521 = frontArea2.x;
                                } else {
                                    var relativeTo17: Entity = frontArea2.relativeTo;
                                    var521 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + frontArea2.x * frontArea2.relativeTo.dir;
                                }
                                var var579: Bool;
                                if ((o1.cx + o1.xr) * 24.0 >= var521 - frontArea2.widPx * 0.5 - o1.radius * 0.75) {
                                    var var551: Float;
                                    if (frontArea2.relativeTo == null) {
                                        var551 = frontArea2.x;
                                    } else {
                                        var relativeTo18: Entity = frontArea2.relativeTo;
                                        var551 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + frontArea2.x * frontArea2.relativeTo.dir;
                                    }
                                    var579 = (o1.cx + o1.xr) * 24.0 < var551 + frontArea2.widPx * 0.5 + o1.radius * 0.75;
                                } else {
                                    var579 = false;
                                }
                                var var637: Bool;
                                if (var579) {
                                    var var582: Float;
                                    if (frontArea2.relativeTo == null) {
                                        var582 = frontArea2.y;
                                    } else {
                                        if (frontArea2.relativeTo.affects[0].length > 0) {
                                            var relativeTo19: Entity = frontArea2.relativeTo;
                                            var582 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - frontArea2.relativeTo.hei * 0.5 + frontArea2.y;
                                        } else {
                                            var relativeTo20: Entity = frontArea2.relativeTo;
                                            var582 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + frontArea2.y;
                                        }
                                    }
                                    var637 = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 >= var582 - frontArea2.heiPx * 0.5 - o1.radius * 0.75;
                                } else {
                                    var637 = false;
                                }
                                if (var637) {
                                    var var640: Float;
                                    if (frontArea2.relativeTo == null) {
                                        var640 = frontArea2.y;
                                    } else {
                                        if (frontArea2.relativeTo.affects[0].length > 0) {
                                            var relativeTo21: Entity = frontArea2.relativeTo;
                                            var640 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - frontArea2.relativeTo.hei * 0.5 + frontArea2.y;
                                        } else {
                                            var relativeTo22: Entity = frontArea2.relativeTo;
                                            var640 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + frontArea2.y;
                                        }
                                    }
                                    var70 = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 < var640 + frontArea2.heiPx * 0.5 + o1.radius * 0.75;
                                } else {
                                    var70 = false;
                                }
                            }
                        }
                    }
                } else {
                    var70 = false;
                }
                if (var70) {
                    var ad: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf2.power, this.brutalityTier);
                    o1.removeAllAffects(15);
                    tool.atk.AttackUtils.hit(ad, o1);
                    var var699 = o1 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (o1.cx + o1.xr) * 24.0 ? -1 : 1);
                    var var716: Float = var699 * 3;
                    o1.bump(var716, -((0.2 + Math.random() * 0.3) : Float), null);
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
        var inf3: Rows.MobSkillRow = super.getOldSkillInfos("smokeBomb");
        this.smokeBombAttk = super.createOldSkill("smokeBomb", null);
        this.smokeBombAttk.setTimers(inf3.charge, this.adaptCDDuration(inf3.coolDown), null);
        this.smokeBombAttk.useSoundsFromMob(inf3);
        this.smokeBombAttk.dynOnChargeStart = function(): Void { this.move.stop(); };
        this.smokeBombAttk.dynOnCharging = function(r): Void { this._level.fx.chargeCircle((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 72.0, r, 1370595); };
        this.smokeBombAttk.dynOnAttackAnim = function(): Void {
            this.spr.get_anim().play("idleCast", null, null).stopOnLastFrame();
        };
        this.smokeBombAttk.dynOnExecute = (inf) -> {
            var nemesisTarget2: Entity;
            var var91: Float;
            var cd2: tool.Cooldown;
            var cd3: tool.Cooldown;
            var get2: tool.Cooldown.ToolCdInst;
            var cdInst: tool.Cooldown.ToolCdInst;
            if (this.get_pf() != null) {
                this._level.fx.smokeBombOpaque((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 96.0, 15132390, null);
                var left2: Int = this.get_pf().left;
                var pf: Platform = this.get_pf();
                var nextX: Int = left2 + Std.random(pf.left + pf.wid - 1 - left2 + 1);
                while (true) {
                    nemesisTarget2 = this.nemesisTarget;
                    var walkY2: Float = this.get_pf().walkY;
                    var var84: Float = nemesisTarget2.cx + nemesisTarget2.xr;
                    var91 = nemesisTarget2.cy + nemesisTarget2.yr - 0.020833333333333332 * nemesisTarget2.hei;
                    var var94: Float = nextX + 0.5;var centerY=walkY2+0.5;
                    if (!(Math.sqrt((var84 - var94) * (var84 - var94) + (var91 - centerY) * (var91 - centerY)) < 8.0)) {
                        break;
                    }
                    var left3: Int = this.get_pf().left;
                    var pf2: Platform = this.get_pf();
                    nextX = left3 + Std.random(pf2.left + pf2.wid - 1 - left3 + 1);
                }
                this.setPosCase(nextX, this.get_pf().walkY, null, null);
                if (!this.isBeaten) {
                    for (ps in this.radiusSwords) {
                        ps.show(this.levelUpRadiusArea.widPx/24.0*24.0*0.5);
                    }
                    cd2 = this.cd;
                    cd3 = this.cd;
                    cd2._setF(1759510528, cast(inf3.props.stayDuration, Float) * (0.8 + Math.random() * 0.3999999999999999) * cd3.baseFps, false);
                }
                this._level.fx.berserkEndSmokeBomb((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 96.0, 15457044);
                this.spr.get_anim().stopWithStateAnims();
                this.smokeBombAttk.playReleaseSfx(null, null);
                var adaptLockDuration2: Float = this.adaptLockDuration(inf3.lockAiAfter);
                this.lockAiS(adaptLockDuration2);
            }
            return;
        };
        if (this.bossLevel < 2) {
            return;
        }
        var inf4: Rows.MobSkillRow = super.getOldSkillInfos("dash");
        this.dashHitArea = new tool.Area(this.radius * 2.0, this.hei);
        this.dashHitArea.setRelativePos(this, this.radius, 0.0);
        var distance=0.0;
        var rDist=0.0;
        var announced3:Bool=false;
        this.dashAttk = super.createOldSkill("dash", null);
        this.dashAttk.setTimers(inf4.charge, this.adaptCDDuration(inf4.coolDown), null);
        this.dashAttk.useSoundsFromMob(inf4);
        this.dashAttk.hitFrame = inf4.hitFrame;
        this.dashAttk.dynOnChargeStart = () -> {
            this.spr.get_anim().play("dashLoad", null, null).loop(null);
            this.dashAttk.playChargeSfx(null, null);
            var var41: Int = (-this.dir >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != var41) {
                this.onDirChange(var41);
            }
            @:bypassAccessor this.dir = var41;
            distance=99.0;
            announced3 = false;
            while (true) {
                var var58: Float = distance;
                var var88: Bool;
                if (var58 > 0.0 && this.get_pf() != null) {
                    var pf: Platform = this.get_pf();
                    var var79: Int = Std.int(this.cx + distance * this.dir);
                    var cy2: Int = this.cy;
                    var88 = !(var79 >= pf.left && pf.left + pf.wid - 1 >= var79 && cy2 >= pf.walkY && pf.collY >= cy2);
                } else {
                    var88 = false;
                }
                if (!var88) {
                    break;
                }
                distance-=1.0;
            }
            rDist=distance/cast(inf4.props.distance,Float);
            if (this.delayedVolte != null) {
                this.onDelayedVolteCancel();
                this.delayedVolte = null;
            }
            this.dashAttk.playChargeSfx(null, null);
            return;
        };
        this.dashAttk.dynOnCharging = function(rtLiftedArg0: Float): Void {
            this._level.fx.timeKeeperDash((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, distance * 24.0, this.dir, rtLiftedArg0, 15637265);
        };
        this.dashAttk.dynOnChargeComplete = function(): Void { this.dashAttk.playReleaseSfx(null, null); };
        this.dashAttk.dynOnExecute = (this_) -> {
            Audio.ME.playSpeechEvent(this.battleVoices.pop(), null, null);
            this.spr.get_anim().play("dash", null, null).loop(null);
            this.isDashing = true;
            this.dashAttk.playReleaseSfx(null, null);
            this.get_mvWalk().hJump(this.dir * distance, 0.0, cast(inf4.props.speed, Float) * rDist, false);
            this.lockAiS(99999.0);
            this.dashAttk.playReleaseSfx(null, null);
            this._level.fx.playTimeKeeperAttack(this, "kingsBladeFxDash", 1, 16773535, 16530435);
            return;
        };
        this.dashAttk.dynOnInterrupt = function(r): Void { this.endDash(true); };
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
        shuLaunch2.x = var84;
        shuLaunch2.y = var90;
    }

    public function circleShurikenAreVisible(): Bool {
        return !this.radiusSwords[0].isHidden;
    }

    public function shootCircleShuriken(): Void {
        if (!this.circleShurikenAreVisible()) {
            return;
        }
        var cd2: tool.Cooldown = this.cd;
        cd2._unsetK(1759510528);
        var i: Int = 0;
        for (sp in this.radiusSwords) {
            var ang: Float;
            ang = 6.28 / this.radiusSwords.length * i;
            var ad: tool.atk.AttackData;
            ad = tool.atk.AttackUtils.createFromMob(this, 5, this.brutalityTier);
            var bs: en.bu.TimeKeeperShuriken;
            bs = new en.bu.TimeKeeperShuriken(this, ad, ang, cast 1);
            bs.init();
            var var45: Float;
            var45 = (this.cx + this.xr) * 24.0;
            var var46: Float;
            var46 = Math.cos(ang);
            var var53: Float;
            var53 = var45 + var46 * (this.levelUpRadiusArea.widPx / 24.0 * 24.0 * 0.5);
            var var63: Float;
            var63 = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
            var var64: Float;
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
        this.frontAttk.startCooldown(null);
        this.curFrontAttk = null;
        var duration: Float = this.adaptLockDuration(super.getOldSkillInfos("front").lockAiAfter);
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(1765801984, duration * this.cd.baseFps, false);
        super.lockAiS(duration);
    }

    public function prepareDashAttk(): Void {
        var nDashAttk2: Int = this.nDashAttk;
        var var14: Int = (this.bossLevel >= 3 ? Std.random(2) : 0);
        this.curDashAttk = nDashAttk2 + var14;
        var nemesisTarget2: Entity = this.nemesisTarget;
        var var16: Int = (nemesisTarget2 == null ? this.dir : ((nemesisTarget2.cx + nemesisTarget2.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
        var var28: Int = (-var16 >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var28) {
            this.onDirChange(var28);
        }
        @:bypassAccessor this.dir = var28;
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
        cd2._unsetK(1759510528);
        if (this.levelUpRadiusAttk != null) {
            this.levelUpRadiusAttk.prepare(null);
        }
    }

    public function endLevelUp(): Void {
        this.shootCircleShuriken();
        var cd2: tool.Cooldown = this.cd;
        cd2._unsetK(1761607680);
        super.unlockAi();
        this.initSkills();
        this.levelUpRadiusAttk.playReleaseSfx(null, null);
        var viewport2: Viewport = this._level.viewport;
        var tw2: Tweenie = viewport2.tw;
        tw2.create_(function(): Dynamic {
            return viewport2.zoom;
        }, function(var1: Dynamic): Void {
            viewport2.set_zoom(cast(var1, Float));
        }, null, 1.0, null, 500.0).update(viewport2.updateSizes);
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
        if (this.isDashing) {
            var e: tool.Team.TeamIterator;
            if (this._team == null) {
                e = null;
            } else {
                var var43: tool.Team;
                var43 = this._team;
                e = var43.opponentsIterator.reset(var43);
            }
            while (e.hasNext()) {
                var e1: Entity;
                e1 = e.next();
                var dashHitArea2: tool.Area;
                dashHitArea2 = this.dashHitArea;
                var var48: Bool;
                if (e1.life > 0 && !e1.destroyed) {
                    if (e1.useRectHitbox) {
                        if (dashHitArea2.isCircle) {
                            var var13: Float;
                            if (dashHitArea2.relativeTo == null) {
                                var13 = dashHitArea2.x;
                            } else {
                                var relativeTo2: Entity;
                                relativeTo2 = dashHitArea2.relativeTo;
                                var13 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + dashHitArea2.x * dashHitArea2.relativeTo.dir;
                            }
                            var var18: Bool;
                            if (var13 >= (e1.cx + e1.xr) * 24.0 - e1.radius - dashHitArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                var var78: Float;
                                if (dashHitArea2.relativeTo == null) {
                                    var78 = dashHitArea2.x;
                                } else {
                                    var relativeTo3: Entity;
                                    relativeTo3 = dashHitArea2.relativeTo;
                                    var78 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + dashHitArea2.x * dashHitArea2.relativeTo.dir;
                                }
                                var18 = var78 < (e1.cx + e1.xr) * 24.0 + e1.radius + dashHitArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var18 = false;
                            }
                            var var23: Bool;
                            if (var18) {
                                var var109: Float;
                                if (dashHitArea2.relativeTo == null) {
                                    var109 = dashHitArea2.y;
                                } else {
                                    if (dashHitArea2.relativeTo.affects[0].length > 0) {
                                        var relativeTo4: Entity;
                                        relativeTo4 = dashHitArea2.relativeTo;
                                        var109 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - dashHitArea2.relativeTo.hei * 0.5 + dashHitArea2.y;
                                    } else {
                                        var relativeTo5: Entity;
                                        relativeTo5 = dashHitArea2.relativeTo;
                                        var109 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + dashHitArea2.y;
                                    }
                                }
                                var23 = var109 >= (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 - e1.hei * 0.5 - dashHitArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var23 = false;
                            }
                            if (var23) {
                                var var166: Float;
                                if (dashHitArea2.relativeTo == null) {
                                    var166 = dashHitArea2.y;
                                } else {
                                    if (dashHitArea2.relativeTo.affects[0].length > 0) {
                                        var relativeTo6: Entity;
                                        relativeTo6 = dashHitArea2.relativeTo;
                                        var166 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - dashHitArea2.relativeTo.hei * 0.5 + dashHitArea2.y;
                                    } else {
                                        var relativeTo7: Entity;
                                        relativeTo7 = dashHitArea2.relativeTo;
                                        var166 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + dashHitArea2.y;
                                    }
                                }
                                var48 = var166 < (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 + e1.hei * 0.5 + dashHitArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var48 = false;
                            }
                        } else {
                            var var228: Float;
                            if (dashHitArea2.relativeTo == null) {
                                var228 = dashHitArea2.x;
                            } else {
                                var relativeTo8: Entity;
                                relativeTo8 = dashHitArea2.relativeTo;
                                var228 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + dashHitArea2.x * dashHitArea2.relativeTo.dir;
                            }
                            var var279: Bool;
                            if (var228 >= (e1.cx + e1.xr) * 24.0 - e1.radius - dashHitArea2.widPx * 0.5) {
                                var var254: Float;
                                if (dashHitArea2.relativeTo == null) {
                                    var254 = dashHitArea2.x;
                                } else {
                                    var relativeTo9: Entity;
                                    relativeTo9 = dashHitArea2.relativeTo;
                                    var254 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + dashHitArea2.x * dashHitArea2.relativeTo.dir;
                                }
                                var279 = var254 < (e1.cx + e1.xr) * 24.0 + e1.radius + dashHitArea2.widPx * 0.5;
                            } else {
                                var279 = false;
                            }
                            var var334: Bool;
                            if (var279) {
                                var var281: Float;
                                if (dashHitArea2.relativeTo == null) {
                                    var281 = dashHitArea2.y;
                                } else {
                                    if (dashHitArea2.relativeTo.affects[0].length > 0) {
                                        var relativeTo10: Entity;
                                        relativeTo10 = dashHitArea2.relativeTo;
                                        var281 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - dashHitArea2.relativeTo.hei * 0.5 + dashHitArea2.y;
                                    } else {
                                        var relativeTo11: Entity;
                                        relativeTo11 = dashHitArea2.relativeTo;
                                        var281 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + dashHitArea2.y;
                                    }
                                }
                                var334 = var281 >= (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 - e1.hei * 0.5 - dashHitArea2.heiPx * 0.5;
                            } else {
                                var334 = false;
                            }
                            if (var334) {
                                var var336: Float;
                                if (dashHitArea2.relativeTo == null) {
                                    var336 = dashHitArea2.y;
                                } else {
                                    if (dashHitArea2.relativeTo.affects[0].length > 0) {
                                        var relativeTo12: Entity;
                                        relativeTo12 = dashHitArea2.relativeTo;
                                        var336 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - dashHitArea2.relativeTo.hei * 0.5 + dashHitArea2.y;
                                    } else {
                                        var relativeTo13: Entity;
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
                            var var12: Float;
                            if (dashHitArea2.relativeTo == null) {
                                var12 = dashHitArea2.x;
                            } else {
                                var relativeTo14: Entity;
                                relativeTo14 = dashHitArea2.relativeTo;
                                var12 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + dashHitArea2.x * dashHitArea2.relativeTo.dir;
                            }
                            var var409: Float;
                            if (dashHitArea2.relativeTo == null) {
                                var409 = dashHitArea2.y;
                            } else {
                                if (dashHitArea2.relativeTo.affects[0].length > 0) {
                                    var relativeTo15: Entity;
                                    relativeTo15 = dashHitArea2.relativeTo;
                                    var409 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - dashHitArea2.relativeTo.hei * 0.5 + dashHitArea2.y;
                                } else {
                                    var relativeTo16: Entity;
                                    relativeTo16 = dashHitArea2.relativeTo;
                                    var409 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + dashHitArea2.y;
                                }
                            }
                            var var451: Float;
                            var451 = (e1.cx + e1.xr) * 24.0;
                            var var461: Float;
                            var461 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5;
                            var48 = (var12 - var451) * (var12 - var451) + (var409 - var461) * (var409 - var461) <= (dashHitArea2.widPx / 24.0 * 24.0 * 0.5 + e1.radius) * (dashHitArea2.widPx / 24.0 * 24.0 * 0.5 + e1.radius);
                        } else {
                            var var489: Float;
                            if (dashHitArea2.relativeTo == null) {
                                var489 = dashHitArea2.x;
                            } else {
                                var relativeTo17: Entity;
                                relativeTo17 = dashHitArea2.relativeTo;
                                var489 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + dashHitArea2.x * dashHitArea2.relativeTo.dir;
                            }
                            var var547: Bool;
                            if ((e1.cx + e1.xr) * 24.0 >= var489 - dashHitArea2.widPx * 0.5 - e1.radius * 0.75) {
                                var var519: Float;
                                if (dashHitArea2.relativeTo == null) {
                                    var519 = dashHitArea2.x;
                                } else {
                                    var relativeTo18: Entity;
                                    relativeTo18 = dashHitArea2.relativeTo;
                                    var519 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + dashHitArea2.x * dashHitArea2.relativeTo.dir;
                                }
                                var547 = (e1.cx + e1.xr) * 24.0 < var519 + dashHitArea2.widPx * 0.5 + e1.radius * 0.75;
                            } else {
                                var547 = false;
                            }
                            var var605: Bool;
                            if (var547) {
                                var var550: Float;
                                if (dashHitArea2.relativeTo == null) {
                                    var550 = dashHitArea2.y;
                                } else {
                                    if (dashHitArea2.relativeTo.affects[0].length > 0) {
                                        var relativeTo19: Entity;
                                        relativeTo19 = dashHitArea2.relativeTo;
                                        var550 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - dashHitArea2.relativeTo.hei * 0.5 + dashHitArea2.y;
                                    } else {
                                        var relativeTo20: Entity;
                                        relativeTo20 = dashHitArea2.relativeTo;
                                        var550 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + dashHitArea2.y;
                                    }
                                }
                                var605 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 >= var550 - dashHitArea2.heiPx * 0.5 - e1.radius * 0.75;
                            } else {
                                var605 = false;
                            }
                            if (var605) {
                                var var608: Float;
                                if (dashHitArea2.relativeTo == null) {
                                    var608 = dashHitArea2.y;
                                } else {
                                    if (dashHitArea2.relativeTo.affects[0].length > 0) {
                                        var relativeTo21: Entity;
                                        relativeTo21 = dashHitArea2.relativeTo;
                                        var608 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - dashHitArea2.relativeTo.hei * 0.5 + dashHitArea2.y;
                                    } else {
                                        var relativeTo22: Entity;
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
                        var var723: tool.Cooldown;
                        var var728: Int;
                        var atk: tool.atk.AttackData;
                        if (this.dir == 1) {
                            var var681: Float = (e1.spr != null ? e1.spr.x : (e1.cx + e1.xr) * 24.0);
                            var var689: Float = (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0);
                            if (var689 + this.dir * 5 < var681) {
                                var723 = e1.cd;
                                var728 = 1772093440 | (this.__uid & 2097151);
                                var723._setF(var728, 0.5 * e1.cd.baseFps, false);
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
                            var var704: Float = (e1.spr != null ? e1.spr.x : (e1.cx + e1.xr) * 24.0);
                            var var712: Float = (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0);
                            if (var704 < var712 + this.dir * 5) {
                                var723 = e1.cd;
                                var728 = 1772093440 | (this.__uid & 2097151);
                                var723._setF(var728, 0.5 * e1.cd.baseFps, false);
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
        if (this._level.game.hasCinematic() || this.isBeaten) {
            return;
        }
        if (this.nemesisTarget != null && this.move.canGoto(this.nemesisTarget.cx, this.cy)) {
            super.setAttackTarget(this.nemesisTarget);
        } else {
            if (this.aTarget == null || !this.move.canGoto(this.aTarget.cx, this.cy)) {
                var doorSocle: en.active.EtheralDoorSocle;
                doorSocle = super.getNearestEtheralDoor();
                if (doorSocle != null) {
                    super.setAttackTarget(doorSocle);
                }
            }
        }
        if (this.aTarget != null && !super.hasSkillCharging() && !this.isDashing && !this.cd.fastCheck.exists(1774190592)) {
            if (this.isInDanger) {
                var aTarget5: Entity;
                aTarget5 = this.aTarget;
                var var14: Float;
                if (aTarget5 == null) {
                    var14 = 99999.0;
                } else {
                    var var81: Float;
                    if (aTarget5 == null) {
                        var81 = 99999.0;
                    } else {
                        var roundtripScale:Float = 0.020833333333333332;
                        var var87: Float;
                        var87 = this.cx + this.xr - (aTarget5.cx + aTarget5.xr);
                        var var100: Float;
                        var100 = this.cy + this.yr - roundtripScale * this.hei - (aTarget5.cy + aTarget5.yr - roundtripScale * aTarget5.hei);
                        var81 = var87 * var87 + var100 * var100;
                    }
                    var14 = Math.sqrt(var81);
                }
                if (var14 < this.midRangeMax && !this.move.hasTarget()) {
                    var aTarget2: Entity;
                    aTarget2 = this.aTarget;
                    var move2: tool.AutoMove;
                    move2 = this.move;
                    if (!move2.goto(this.cx + 3 * -((aTarget2 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget2.cx + aTarget2.xr) * 24.0 ? -1 : 1))), this.cy)) {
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
                    var aTarget6: Entity;
                    aTarget6 = this.aTarget;
                    var var129: Float;
                    if (aTarget6 == null) {
                        var129 = 99999.0;
                    } else {
                        var var16: Float;
                        if (aTarget6 == null) {
                            var16 = 99999.0;
                        } else {
                            var roundtripScale:Float = 0.020833333333333332;
                            var var140: Float;
                            var140 = this.cx + this.xr - (aTarget6.cx + aTarget6.xr);
                            var var154: Float;
                            var154 = this.cy + this.yr - roundtripScale * this.hei - (aTarget6.cy + aTarget6.yr - roundtripScale * aTarget6.hei);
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
        var var36: Bool;
        var36 = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
        if (var36 && !super.aiLocked() && this.aTarget != null && this.aTarget.life > 0 && !super.hasSkillCharging() && !this.circleShurikenAreVisible() && !this.isDashing && !this.cd.fastCheck.exists(1761607680) && !this.cd.fastCheck.exists(1774190592)) {
            var var40: Bool;
            if (!(this.smokeBombAttk != null && this.smokeBombAttk.isReady())) {
                var40 = false;
            } else if (!super.moveBlocked() && this.isInDanger) {
                var nemesisTarget2: Entity;
                nemesisTarget2 = this.nemesisTarget;
                var var245: Float;
                if (nemesisTarget2 == null) {
                    var245 = 99999.0;
                } else {
                    var var247: Float;
                    if (nemesisTarget2 == null) {
                        var247 = 99999.0;
                    } else {
                        var roundtripScale:Float = 0.020833333333333332;
                        var var257: Float;
                        var257 = this.cx + this.xr - (nemesisTarget2.cx + nemesisTarget2.xr);
                        var var270: Float;
                        var270 = this.cy + this.yr - roundtripScale * this.hei - (nemesisTarget2.cy + nemesisTarget2.yr - roundtripScale * nemesisTarget2.hei);
                        var247 = var257 * var257 + var270 * var270;
                    }
                    var245 = Math.sqrt(var247);
                }
                var40 = var245 < this.shortRangeMax;
            } else {
                var40 = false;
            }
            if (var40) {
                this.smokeBombAttk.prepare(null);
            } else {
                var aTarget7: Entity;
                aTarget7 = this.aTarget;
                var dir2: Int;
                dir2 = this.dir;
                var var281: Int = (aTarget7 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget7.cx + aTarget7.xr) * 24.0 ? -1 : 1));
                if (dir2 == var281) {
                    var aTarget8: Entity;
                    aTarget8 = this.aTarget;
                    var var296: Float;
                    if (aTarget8 == null) {
                        var296 = 99999.0;
                    } else {
                        var var298: Float;
                        if (aTarget8 == null) {
                            var298 = 99999.0;
                        } else {
                            var roundtripScale:Float = 0.020833333333333332;
                            var var308: Float;
                            var308 = this.cx + this.xr - (aTarget8.cx + aTarget8.xr);
                            var var323: Float;
                            var323 = this.cy + this.yr - roundtripScale * this.hei - (aTarget8.cy + aTarget8.yr - roundtripScale * aTarget8.hei);
                            var298 = var308 * var308 + var323 * var323;
                        }
                        var296 = Math.sqrt(var298);
                    }
                    var var46: Bool;
                    if (var296 >= this.midRangeMin) {
                        var aTarget9: Entity;
                        aTarget9 = this.aTarget;
                        var var332: Float;
                        if (aTarget9 == null) {
                            var332 = 99999.0;
                        } else {
                            var var334: Float;
                            if (aTarget9 == null) {
                                var334 = 99999.0;
                            } else {
                                var roundtripScale:Float = 0.020833333333333332;
                                var var344: Float;
                                var344 = this.cx + this.xr - (aTarget9.cx + aTarget9.xr);
                                var var358: Float;
                                var358 = this.cy + this.yr - roundtripScale * this.hei - (aTarget9.cy + aTarget9.yr - roundtripScale * aTarget9.hei);
                                var334 = var344 * var344 + var358 * var358;
                            }
                            var332 = Math.sqrt(var334);
                        }
                        var46 = var332 < this.rangeHook;
                    } else {
                        var46 = false;
                    }
                    var var368: Bool;
                    if ((var46) && (this.hookAttack != null && this.hookAttack.isReady())) {
                        var aTarget10: Entity;
                        aTarget10 = this.aTarget;
                        var var370: Float = (aTarget10 == null ? 0.0 : Math.atan2((aTarget10.cy + aTarget10.yr) * 24.0 - aTarget10.hei * 0.5 - this.get_shootY(), (aTarget10.cx + aTarget10.xr) * 24.0 - this.get_shootX()));
                        var aTarget3: Entity;
                        aTarget3 = this.aTarget;
                        var var391: Int = (aTarget3 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget3.cx + aTarget3.xr) * 24.0 ? -1 : 1));
                        var var405: Float;
                        var405 = (var391 == 1 ? 0.0 : 3.14);
                        var var406: Float;
                        var406 = var370;
                        while (var406 < -3.141592653589793) {
                            var406 += 6.283185307179586;
                        }
                        while (var406 > 3.141592653589793) {
                            var406 -= 6.283185307179586;
                        }
                        var var414: Float;
                        var414 = var405;
                        while (var414 < -3.141592653589793) {
                            var414 += 6.283185307179586;
                        }
                        while (var414 > 3.141592653589793) {
                            var414 -= 6.283185307179586;
                        }
                        var var421: Float;
                        var421 = var406 - var414;
                        while (var421 < -3.141592653589793) {
                            var421 += 6.283185307179586;
                        }
                        while (var421 > 3.141592653589793) {
                            var421 -= 6.283185307179586;
                        }
                        var var428: Float;
                        var428 = (var421 < 0.0 ? -var421 : var421);
                        var var50: Bool;
                        if (super.moveBlocked()) {
                            var aTarget4: Entity;
                            aTarget4 = this.aTarget;
                            var dir3: Int;
                            dir3 = this.dir;
                            var var431: Int = (aTarget4 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget4.cx + aTarget4.xr) * 24.0 ? -1 : 1));
                            var50 = dir3 == var431;
                        } else {
                            var50 = true;
                        }
                        var368 = var50 && var428 < 0.785;
                    } else {
                        var368 = false;
                    }
                    if (var368) {
                        this.hookAttack.prepare(null);
                    } else {
                        var var452: Bool;
                        if (this.dashAttk != null && this.dashAttk.isReady()) {
                            var var56: Bool;
                            if (super.get_pf() != null && this.aTarget.get_pf() == super.get_pf() && this.aTarget.cx - super.get_pf().left >= 2) {
                                var pf: Platform;
                                pf = super.get_pf();
                                var56 = pf.left + pf.wid - 1 - this.aTarget.cx < 2;
                            } else {
                                var56 = true;
                            }
                            if ((var56) || (!(!super.moveBlocked()))) {
                                var452 = false;
                            } else {
                                var aTarget11: Entity;
                                aTarget11 = this.aTarget;
                                var var475: Float;
                                if (aTarget11 == null) {
                                    var475 = 99999.0;
                                } else {
                                    var var477: Float;
                                    if (aTarget11 == null) {
                                        var477 = 99999.0;
                                    } else {
                                        var roundtripScale:Float = 0.020833333333333332;
                                        var var487: Float;
                                        var487 = this.cx + this.xr - (aTarget11.cx + aTarget11.xr);
                                        var var502: Float;
                                        var502 = this.cy + this.yr - roundtripScale * this.hei - (aTarget11.cy + aTarget11.yr - roundtripScale * aTarget11.hei);
                                        var477 = var487 * var487 + var502 * var502;
                                    }
                                    var475 = Math.sqrt(var477);
                                }
                                var452 = var475 >= this.midRangeMax;
                            }
                        } else {
                            var452 = false;
                        }
                        if (var452) {
                            this.prepareDashAttk();
                        } else {
                            var aTarget12: Entity;
                            aTarget12 = this.aTarget;
                            var var513: Float;
                            if (aTarget12 == null) {
                                var513 = 99999.0;
                            } else {
                                var var515: Float;
                                if (aTarget12 == null) {
                                    var515 = 99999.0;
                                } else {
                                    var roundtripScale:Float = 0.020833333333333332;
                                    var var525: Float;
                                    var525 = this.cx + this.xr - (aTarget12.cx + aTarget12.xr);
                                    var var540: Float;
                                    var540 = this.cy + this.yr - roundtripScale * this.hei - (aTarget12.cy + aTarget12.yr - roundtripScale * aTarget12.hei);
                                    var515 = var525 * var525 + var540 * var540;
                                }
                                var513 = Math.sqrt(var515);
                            }
                            var var551: Bool;
                            if ((this.shortRangeMax >= var513) && ((this.frontAttk != null && this.frontAttk.isReady()) && (!(this.isInDanger)))) {
                                var var57: Bool;
                                if (super.moveBlocked()) {
                                    var aTarget13: Entity;
                                    aTarget13 = this.aTarget;
                                    var dir4: Int;
                                    dir4 = this.dir;
                                    var var557: Int = (aTarget13 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget13.cx + aTarget13.xr) * 24.0 ? -1 : 1));
                                    var57 = dir4 == var557;
                                } else {
                                    var57 = true;
                                }
                                var var574: Bool;
                                if (var57) {
                                    var frontArea2: tool.Area;
                                    frontArea2 = this.frontArea;
                                    var aTarget14: Entity;
                                    aTarget14 = this.aTarget;
                                    if (aTarget14.life > 0 && !aTarget14.destroyed) {
                                        if (aTarget14.useRectHitbox) {
                                            if (frontArea2.isCircle) {
                                                var var578: Float;
                                                if (frontArea2.relativeTo == null) {
                                                    var578 = frontArea2.x;
                                                } else {
                                                    var relativeTo2: Entity;
                                                    relativeTo2 = frontArea2.relativeTo;
                                                    var578 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + frontArea2.x * frontArea2.relativeTo.dir;
                                                }
                                                var var60: Bool;
                                                if (var578 >= (aTarget14.cx + aTarget14.xr) * 24.0 - aTarget14.radius - frontArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                                    var var609: Float;
                                                    if (frontArea2.relativeTo == null) {
                                                        var609 = frontArea2.x;
                                                    } else {
                                                        var relativeTo3: Entity;
                                                        relativeTo3 = frontArea2.relativeTo;
                                                        var609 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + frontArea2.x * frontArea2.relativeTo.dir;
                                                    }
                                                    var60 = var609 < (aTarget14.cx + aTarget14.xr) * 24.0 + aTarget14.radius + frontArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                                } else {
                                                    var60 = false;
                                                }
                                                var var63: Bool;
                                                if (var60) {
                                                    var var641: Float;
                                                    if (frontArea2.relativeTo == null) {
                                                        var641 = frontArea2.y;
                                                    } else {
                                                        if (frontArea2.relativeTo.affects[0].length > 0) {
                                                            var relativeTo4: Entity;
                                                            relativeTo4 = frontArea2.relativeTo;
                                                            var641 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - frontArea2.relativeTo.hei * 0.5 + frontArea2.y;
                                                        } else {
                                                            var relativeTo5: Entity;
                                                            relativeTo5 = frontArea2.relativeTo;
                                                            var641 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + frontArea2.y;
                                                        }
                                                    }
                                                    var63 = var641 >= (aTarget14.cy + aTarget14.yr) * 24.0 - aTarget14.hei * 0.5 - aTarget14.hei * 0.5 - frontArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                                } else {
                                                    var63 = false;
                                                }
                                                if (var63) {
                                                    var var698: Float;
                                                    if (frontArea2.relativeTo == null) {
                                                        var698 = frontArea2.y;
                                                    } else {
                                                        if (frontArea2.relativeTo.affects[0].length > 0) {
                                                            var relativeTo6: Entity;
                                                            relativeTo6 = frontArea2.relativeTo;
                                                            var698 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - frontArea2.relativeTo.hei * 0.5 + frontArea2.y;
                                                        } else {
                                                            var relativeTo7: Entity;
                                                            relativeTo7 = frontArea2.relativeTo;
                                                            var698 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + frontArea2.y;
                                                        }
                                                    }
                                                    var574 = var698 < (aTarget14.cy + aTarget14.yr) * 24.0 - aTarget14.hei * 0.5 + aTarget14.hei * 0.5 + frontArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                                } else {
                                                    var574 = false;
                                                }
                                            } else {
                                                var var760: Float;
                                                if (frontArea2.relativeTo == null) {
                                                    var760 = frontArea2.x;
                                                } else {
                                                    var relativeTo8: Entity;
                                                    relativeTo8 = frontArea2.relativeTo;
                                                    var760 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + frontArea2.x * frontArea2.relativeTo.dir;
                                                }
                                                var var811: Bool;
                                                if (var760 >= (aTarget14.cx + aTarget14.xr) * 24.0 - aTarget14.radius - frontArea2.widPx * 0.5) {
                                                    var var786: Float;
                                                    if (frontArea2.relativeTo == null) {
                                                        var786 = frontArea2.x;
                                                    } else {
                                                        var relativeTo9: Entity;
                                                        relativeTo9 = frontArea2.relativeTo;
                                                        var786 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + frontArea2.x * frontArea2.relativeTo.dir;
                                                    }
                                                    var811 = var786 < (aTarget14.cx + aTarget14.xr) * 24.0 + aTarget14.radius + frontArea2.widPx * 0.5;
                                                } else {
                                                    var811 = false;
                                                }
                                                var var866: Bool;
                                                if (var811) {
                                                    var var813: Float;
                                                    if (frontArea2.relativeTo == null) {
                                                        var813 = frontArea2.y;
                                                    } else {
                                                        if (frontArea2.relativeTo.affects[0].length > 0) {
                                                            var relativeTo10: Entity;
                                                            relativeTo10 = frontArea2.relativeTo;
                                                            var813 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - frontArea2.relativeTo.hei * 0.5 + frontArea2.y;
                                                        } else {
                                                            var relativeTo11: Entity;
                                                            relativeTo11 = frontArea2.relativeTo;
                                                            var813 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + frontArea2.y;
                                                        }
                                                    }
                                                    var866 = var813 >= (aTarget14.cy + aTarget14.yr) * 24.0 - aTarget14.hei * 0.5 - aTarget14.hei * 0.5 - frontArea2.heiPx * 0.5;
                                                } else {
                                                    var866 = false;
                                                }
                                                if (var866) {
                                                    var var868: Float;
                                                    if (frontArea2.relativeTo == null) {
                                                        var868 = frontArea2.y;
                                                    } else {
                                                        if (frontArea2.relativeTo.affects[0].length > 0) {
                                                            var relativeTo12: Entity;
                                                            relativeTo12 = frontArea2.relativeTo;
                                                            var868 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - frontArea2.relativeTo.hei * 0.5 + frontArea2.y;
                                                        } else {
                                                            var relativeTo13: Entity;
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
                                                var var926: Float;
                                                if (frontArea2.relativeTo == null) {
                                                    var926 = frontArea2.x;
                                                } else {
                                                    var relativeTo14: Entity;
                                                    relativeTo14 = frontArea2.relativeTo;
                                                    var926 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + frontArea2.x * frontArea2.relativeTo.dir;
                                                }
                                                var var942: Float;
                                                if (frontArea2.relativeTo == null) {
                                                    var942 = frontArea2.y;
                                                } else {
                                                    if (frontArea2.relativeTo.affects[0].length > 0) {
                                                        var relativeTo15: Entity;
                                                        relativeTo15 = frontArea2.relativeTo;
                                                        var942 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - frontArea2.relativeTo.hei * 0.5 + frontArea2.y;
                                                    } else {
                                                        var relativeTo16: Entity;
                                                        relativeTo16 = frontArea2.relativeTo;
                                                        var942 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + frontArea2.y;
                                                    }
                                                }
                                                var var984: Float;
                                                var984 = (aTarget14.cx + aTarget14.xr) * 24.0;
                                                var var994: Float;
                                                var994 = (aTarget14.cy + aTarget14.yr) * 24.0 - aTarget14.hei * 0.5;
                                                var574 = (var926 - var984) * (var926 - var984) + (var942 - var994) * (var942 - var994) <= (frontArea2.widPx / 24.0 * 24.0 * 0.5 + aTarget14.radius) * (frontArea2.widPx / 24.0 * 24.0 * 0.5 + aTarget14.radius);
                                            } else {
                                                var var1024: Float;
                                                if (frontArea2.relativeTo == null) {
                                                    var1024 = frontArea2.x;
                                                } else {
                                                    var relativeTo17: Entity;
                                                    relativeTo17 = frontArea2.relativeTo;
                                                    var1024 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + frontArea2.x * frontArea2.relativeTo.dir;
                                                }
                                                var var1082: Bool;
                                                if ((aTarget14.cx + aTarget14.xr) * 24.0 >= var1024 - frontArea2.widPx * 0.5 - aTarget14.radius * 0.75) {
                                                    var var1054: Float;
                                                    if (frontArea2.relativeTo == null) {
                                                        var1054 = frontArea2.x;
                                                    } else {
                                                        var relativeTo18: Entity;
                                                        relativeTo18 = frontArea2.relativeTo;
                                                        var1054 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + frontArea2.x * frontArea2.relativeTo.dir;
                                                    }
                                                    var1082 = (aTarget14.cx + aTarget14.xr) * 24.0 < var1054 + frontArea2.widPx * 0.5 + aTarget14.radius * 0.75;
                                                } else {
                                                    var1082 = false;
                                                }
                                                var var1140: Bool;
                                                if (var1082) {
                                                    var var1085: Float;
                                                    if (frontArea2.relativeTo == null) {
                                                        var1085 = frontArea2.y;
                                                    } else {
                                                        if (frontArea2.relativeTo.affects[0].length > 0) {
                                                            var relativeTo19: Entity;
                                                            relativeTo19 = frontArea2.relativeTo;
                                                            var1085 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - frontArea2.relativeTo.hei * 0.5 + frontArea2.y;
                                                        } else {
                                                            var relativeTo20: Entity;
                                                            relativeTo20 = frontArea2.relativeTo;
                                                            var1085 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + frontArea2.y;
                                                        }
                                                    }
                                                    var1140 = (aTarget14.cy + aTarget14.yr) * 24.0 - aTarget14.hei * 0.5 >= var1085 - frontArea2.heiPx * 0.5 - aTarget14.radius * 0.75;
                                                } else {
                                                    var1140 = false;
                                                }
                                                if (var1140) {
                                                    var var1143: Float;
                                                    if (frontArea2.relativeTo == null) {
                                                        var1143 = frontArea2.y;
                                                    } else {
                                                        if (frontArea2.relativeTo.affects[0].length > 0) {
                                                            var relativeTo21: Entity;
                                                            relativeTo21 = frontArea2.relativeTo;
                                                            var1143 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - frontArea2.relativeTo.hei * 0.5 + frontArea2.y;
                                                        } else {
                                                            var relativeTo22: Entity;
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
                            } else {
                                var551 = false;
                            }
                            if (var551) {
                                this.prepareFrontAttk();
                            } else {
                                var var1210: Bool;
                                if (this.shurikenShootAttk != null && this.shurikenShootAttk.isReady()) {
                                    var var1227: Bool;
                                    if (super.moveBlocked()) {
                                        var aTarget15: Entity;
                                        aTarget15 = this.aTarget;
                                        var dir5: Int;
                                        dir5 = this.dir;
                                        var var1214: Int = (aTarget15 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget15.cx + aTarget15.xr) * 24.0 ? -1 : 1));
                                        var1227 = dir5 == var1214;
                                    } else {
                                        var1227 = true;
                                    }
                                    if (var1227) {
                                        var aTarget16: Entity;
                                        aTarget16 = this.aTarget;
                                        var var1230: Float;
                                        if (aTarget16 == null) {
                                            var1230 = 99999.0;
                                        } else {
                                            var var1232: Float;
                                            if (aTarget16 == null) {
                                                var1232 = 99999.0;
                                            } else {
                                                var roundtripScale:Float = 0.020833333333333332;
                                                var var1242: Float;
                                                var1242 = this.cx + this.xr - (aTarget16.cx + aTarget16.xr);
                                                var var1257: Float;
                                                var1257 = this.cy + this.yr - roundtripScale * this.hei - (aTarget16.cy + aTarget16.yr - roundtripScale * aTarget16.hei);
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
                    var tct: TopClockTower;
                    tct = (cast this._level.lDisp : TopClockTower);
                    if (!this._level.game.hero.onDieDone) {
                        var gc: GameCinematic;
                        gc = new GameCinematic();
                        gc.cm.__beginNewQueue();
                        gc.cm.__add(() -> this._level.viewport.track(this, null), 0, null);
                        gc.cm.__add(() -> this.lockAiS(99999.0), 0, null);
                        gc.cm.__add(() -> this.lookAt(this.nemesisTarget), 0, null);
                        gc.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "Finissons-en !", null), 9965584, null, null), 0, null);
                        if (this.bossRushModifiers.enabled && this.bossRushModifiers.heal > 0.0 && tct != null) {
                            gc.cm.__add(function() {
        tct.speedMult = -20.0;
    }, 0, null);
                            gc.cm.__add(() -> this._level.fx.timeDistorsionStart((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 192.0, 3591558), 0, null);
                            gc.cm.__add(function() {
        var cdInst: tool.Cooldown.ToolCdInst;
        var arg0Cd: tool.Cooldown = this.cd;
        arg0Cd._setF(423624704, 5.0 * this.cd.baseFps, false);
    }, 0, null);
                        }
                        gc.cm.__add(function() {
        /* nop */
    }, 2000, null);
                        gc.cm.__add(() -> this.closeSay(), 0, null);
                        gc.cm.__add(() -> this.doLevelUp(), 0, null);
                        gc.cm.__add(function() {
        /* nop */
    }, 2000, null);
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
                        gc.cm.__add(function() {
        /* nop */
    }, 1250, null);
                        gc.cm.__add(function() {
        var cdInst: tool.Cooldown.ToolCdInst;
        var arg0Cd: tool.Cooldown = this.cd;
        arg0Cd._setF(1763704832, this.cd.baseFps, false);
    }, 0, null);
                        gc.cm.__add(function() {
        gc.destroyed = true;
    }, 0, null);
                    }
                    if (this.bossRushModifiers.enabled && this.bossRushModifiers.heal > 0.0) {
                        this.delayer.addS(null, function() {
        var cdInst: tool.Cooldown.ToolCdInst;
        var duration: Int = 3;
        new pow.Heal(this, Std.int((this.maxLife - this.life) * this.bossRushModifiers.heal), (duration : Float), null);
        var arg0Cd: tool.Cooldown = this.cd;
        arg0Cd._setF(1767899136, duration * this.cd.baseFps, false);
    }, 5.0);
                    }
                    this.offsetCamY = -100;
                }
            }
        }
    }

    public override function tryToPreventDeath(a: tool.atk.AttackData, prevLife: Float): Bool {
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
        super.setAffectS(5, 99999.0);
        super.lockAiS(99999.0);
        this.move.stop();
        Boot.ME.slowMo(1.5, 0.35, true, null);
        for (b in (cast pr.Level.inlineL41(this._level.entitiesByClass, 40487) : Array<en.mob.boss.TimeKeeperSword>)) {
            b.destroy();
        }
        var var29: LevelMap = (this._level == null ? null : this._level.map);
        var cx2: Int = this.cx;
        var groundY: Int = var29.getGroundY(cx2, this.cy);
        var tpf: Platform = var29.platformGrid[cx2 + groundY * var29.wid];
        var var93: Int = tpf.left + 4;
        var nextX: Int = var93 + Std.random(tpf.left + tpf.wid - 1 - 4 - var93 + 1);
        var nemesisTarget2: Entity = this.nemesisTarget;
        var var104: Float;
        if (nemesisTarget2 == null) {
            var104 = 99999.0;
        } else {
            var var105: Float;
            if (nemesisTarget2 == null) {
                var105 = 99999.0;
            } else {
                var var112: Float;
                var112 = this.cx + this.xr - (nemesisTarget2.cx + nemesisTarget2.xr);
                var var125: Float;
                var125 = this.cy + this.yr - 0.020833333333333332 * this.hei - (nemesisTarget2.cy + nemesisTarget2.yr - 0.020833333333333332 * nemesisTarget2.hei);
                var105 = var112 * var112 + var125 * var125;
            }
            var104 = Math.sqrt(var105);
        }
        if (var104 < 8.0) {
            var tries: Int = 20;
            while (true) {
                var var132: Int;
                var132 = tries;
                tries--;
                var var213: Bool;
                if (var132 > 0) {
                    var nemesisTarget3: Entity;
                    nemesisTarget3 = this.nemesisTarget;
                    var var136: Float;
                    var136 = nemesisTarget3.cx + nemesisTarget3.xr;
                    var var144: Float;
                    var144 = nemesisTarget3.cy + nemesisTarget3.yr - 0.020833333333333332 * nemesisTarget3.hei;
                    var var147: Float;
                    var147 = nextX + 0.5;
                    var var151: Float;
                    var151 = tpf.walkY + 0.5;
                    var var47: Bool;
                    if (!(Math.sqrt((var136 - var147) * (var136 - var147) + (var144 - var151) * (var144 - var151)) < 8.0)) {
                        var nemesisTarget4: Entity;
                        nemesisTarget4 = this.nemesisTarget;
                        var var164: Float;
                        var164 = nemesisTarget4.cx + nemesisTarget4.xr;
                        var var171: Float;
                        var171 = nemesisTarget4.cy + nemesisTarget4.yr - 0.020833333333333332 * nemesisTarget4.hei;
                        var var174: Float;
                        var174 = nextX + 0.5;
                        var var177: Float;
                        var177 = tpf.walkY + 0.5;
                        var47 = Math.sqrt((var164 - var174) * (var164 - var174) + (var171 - var177) * (var171 - var177)) >= 15.0;
                    } else {
                        var47 = true;
                    }
                    if (!var47) {
                        var var188: Float;
                        var188 = this.cx + this.xr;
                        var var196: Float;
                        var196 = this.cy + this.yr - 0.020833333333333332 * this.hei;
                        var var199: Float;
                        var199 = nextX + 0.5;
                        var var203: Float;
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
                var var218: Int;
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
        gc.cm.__add(function(): Void {
        }, 700, null);
        var nemesisTarget5: Entity = this.nemesisTarget;
        var var237: Float;
        if (nemesisTarget5 == null) {
            var237 = 99999.0;
        } else {
            var var239: Float;
            if (nemesisTarget5 == null) {
                var239 = 99999.0;
            } else {
                var var249: Float;
                var249 = this.cx + this.xr - (nemesisTarget5.cx + nemesisTarget5.xr);
                var var264: Float;
                var264 = this.cy + this.yr - 0.020833333333333332 * this.hei - (nemesisTarget5.cy + nemesisTarget5.yr - 0.020833333333333332 * nemesisTarget5.hei);
                var239 = var249 * var249 + var264 * var264;
            }
            var237 = Math.sqrt(var239);
        }
        if (var237 < 8.0) {
            gc.cm.__add(() -> this._level.fx.smokeBombOpaque((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 96.0, 15132390, null), 0, null);
            gc.cm.__add(function(): Void {
                this.setPosCase(nextX, tpf.walkY, null, null);
            }, 0, null);
            gc.cm.__add(() -> this.nemesisTarget.lookAt(this), 0, null);
            gc.cm.__add(() -> this._level.fx.berserkEndSmokeBomb((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 96.0, 15457044), 0, null);
            gc.cm.__add(function(): Void {
            }, 500, null);
        }
        gc.cm.__add(() -> this._level.viewport.track(this, null), 0, null);
        gc.cm.__add(() -> this.lookAt(this.nemesisTarget), 0, null);
        gc.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "Ca va mal finir...", null), null, null, null), 0, null);
        gc.cm.__add(function(): Void {
        }, 0, "");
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
        gc.cm.__add(function(): Void { portal[0].lightVisible = true; }, 0, null);
        gc.cm.__add(function(): Void { this.spr.get_anim().play("idleCast", null, null).stopOnLastFrame().onEnd(function(): Void {
            var arg0Cd: tool.Cooldown = this.cd;
            arg0Cd._setF(1776287744, 99999.0 * this.cd.baseFps, false);
        }); }, 0, null);
        gc.cm.__add(function(): Void {
        }, 1100, null);
        gc.cm.__add(() -> portal[0].show(), 0, null);
        gc.cm.__add(function(): Void {
        }, 800, null);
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
        gc.cm.__add(function(): Void { this.set_sprAlpha(0.0); }, 0, null);
        gc.cm.__add(function(): Void {
        }, 600, null);
        gc.cm.__add(function() {
        var arg0Cd: tool.Cooldown = this.cd;
        arg0Cd._unsetK(1776287744);
    }, 0, null);
        gc.cm.__add(function(): Void { this.cameraTrackingDisabled = true; }, 0, null);
        gc.cm.__add(() -> portal[0].close(), 0, null);
        gc.cm.__add(() -> this._level.fx.portalEnd((portal[0].cx + portal[0].xr) * 24.0, (portal[0].cy + portal[0].yr) * 24.0 - portal[0].hei * 0.5, 8450041), 0, null);
        gc.cm.__add(function(): Void {
        }, 800, null);
        gc.cm.__add(() -> this._level.viewport.track(this.nemesisTarget, null), 0, null);
        gc.cm.__add(function(): Void {
        }, 500, null);
        gc.cm.__add(function(): Void { this.nemesisTarget.spr.get_anim().play("what", null, null).stopOnLastFrame(); }, 0, null);
        gc.cm.__add(function(): Void {
        }, 1500, null);
        gc.cm.__add(() -> this.kill(), 0, null);
        gc.cm.__add(function(): Void { gc.destroyed = true; }, 0, null);
        super.notifyHeroOfDeath();
        return true;
    }

    public override function onDie(): Void {
        if (this._level.game.isBossRush()) {
            this._level.game.bossRush.onBossDeath(this);
        }
        super.onDie();
        Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/gpfeedback/jingle_boss_win.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
        var audioTmp3 = this._level.lAudio;
        var loaderTmp3 = hxd.Res.get_loader();
        audioTmp3.playEventOn((cast loaderTmp3.loadCache("sfx/enm/enm_berserk_die.wav", hxd.res.Sound) : hxd.res.Sound), this, null, null, null);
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
        cd2._unsetK(1759510528);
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
                var nemesisTarget2: Entity;
                nemesisTarget2 = this.nemesisTarget;
                var var74: Float;
                if (nemesisTarget2 == null) {
                    var74 = 99999.0;
                } else {
                    var var75: Float;
                    if (nemesisTarget2 == null) {
                        var75 = 99999.0;
                    } else {
                        var roundtripScale: Float = 0.020833333333333332;
                        var var82: Float;
                        var82 = this.cx + this.xr - (nemesisTarget2.cx + nemesisTarget2.xr);
                        var var95: Float;
                        var95 = this.cy + this.yr - roundtripScale * this.hei - (nemesisTarget2.cy + nemesisTarget2.yr - roundtripScale * nemesisTarget2.hei);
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
                var nemesisTarget3: Entity;
                nemesisTarget3 = this.nemesisTarget;
                var var113: Float;
                if (nemesisTarget3 == null) {
                    var113 = 99999.0;
                } else {
                    var var115: Float;
                    if (nemesisTarget3 == null) {
                        var115 = 99999.0;
                    } else {
                        var roundtripScale: Float = 0.020833333333333332;
                        var var125: Float;
                        var125 = this.cx + this.xr - (nemesisTarget3.cx + nemesisTarget3.xr);
                        var var140: Float;
                        var140 = this.cy + this.yr - roundtripScale * this.hei - (nemesisTarget3.cy + nemesisTarget3.yr - roundtripScale * nemesisTarget3.hei);
                        var115 = var125 * var125 + var140 * var140;
                    }
                    var113 = Math.sqrt(var115);
                }
                if (var113 < this.dangerRange) {
                    this.timeBeforeDanger += 0.1;
                }
                if (this.timeBeforeDanger > this.checkIsDanger && !super.hasSkillCharging()) {
                    this.startDanger();
                }
            }
            if (this.cd.fastCheck.exists(1761607680)) {
                var inf: Rows.MobSkillRow;
                inf = super.getOldSkillInfos("levelUpRadius");
                if (ui.Console.ME.flags.exists("area")) {
                    this._level.fx.debugArea(this.levelUpRadiusArea, null);
                }
                var e: tool.Team.TeamIterator;
                if (this._team == null) {
                    e = null;
                } else {
                    var var161: tool.Team;
                    var161 = this._team;
                    e = var161.opponentsIterator.reset(var161);
                }
                while (e.hasNext()) {
                    var e1: Entity;
                    e1 = e.next();
                    var levelUpRadiusArea2: tool.Area;
                    levelUpRadiusArea2 = this.levelUpRadiusArea;
                    var var168: Bool;
                    if (!(e1.life > 0 && !e1.destroyed)) {
                        var168 = false;
                    } else {
                        if (e1.useRectHitbox) {
                            if (levelUpRadiusArea2.isCircle) {
                                var var171: Float;
                                if (levelUpRadiusArea2.relativeTo == null) {
                                    var171 = levelUpRadiusArea2.x;
                                } else {
                                    var relativeTo3: Entity;
                                    relativeTo3 = levelUpRadiusArea2.relativeTo;
                                    var171 = ((relativeTo3.cx + relativeTo3.xr) * 24.0) + levelUpRadiusArea2.x * levelUpRadiusArea2.relativeTo.dir;
                                }
                                var var42: Bool;
                                if (var171 >= (((e1.cx + e1.xr) * 24.0) - e1.radius) - levelUpRadiusArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                    var var202: Float;
                                    if (levelUpRadiusArea2.relativeTo == null) {
                                        var202 = levelUpRadiusArea2.x;
                                    } else {
                                        var relativeTo4: Entity;
                                        relativeTo4 = levelUpRadiusArea2.relativeTo;
                                        var202 = ((relativeTo4.cx + relativeTo4.xr) * 24.0) + levelUpRadiusArea2.x * levelUpRadiusArea2.relativeTo.dir;
                                    }
                                    var42 = var202 < (((e1.cx + e1.xr) * 24.0) + e1.radius) + levelUpRadiusArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var42 = false;
                                }
                                var var45: Bool;
                                if (var42) {
                                    var var234: Float;
                                    if (levelUpRadiusArea2.relativeTo == null) {
                                        var234 = levelUpRadiusArea2.y;
                                    } else {
                                        if (levelUpRadiusArea2.relativeTo.affects[0].length > 0) {
                                            var relativeTo7: Entity;
                                            relativeTo7 = levelUpRadiusArea2.relativeTo;
                                            var234 = ((relativeTo7.cy + relativeTo7.yr) * 24.0) - levelUpRadiusArea2.relativeTo.hei * 0.5 + levelUpRadiusArea2.y;
                                        } else {
                                            var relativeTo9: Entity;
                                            relativeTo9 = levelUpRadiusArea2.relativeTo;
                                            var234 = ((relativeTo9.cy + relativeTo9.yr) * 24.0) - relativeTo9.hei * 0.5 + levelUpRadiusArea2.y;
                                        }
                                    }
                                    var45 = var234 >= ((((e1.cy + e1.yr) * 24.0) - e1.hei * 0.5) - e1.hei * 0.5) - levelUpRadiusArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var45 = false;
                                }
                                if (var45) {
                                    var var291: Float;
                                    if (levelUpRadiusArea2.relativeTo == null) {
                                        var291 = levelUpRadiusArea2.y;
                                    } else {
                                        if (levelUpRadiusArea2.relativeTo.affects[0].length > 0) {
                                            var relativeTo11: Entity;
                                            relativeTo11 = levelUpRadiusArea2.relativeTo;
                                            var291 = ((relativeTo11.cy + relativeTo11.yr) * 24.0) - levelUpRadiusArea2.relativeTo.hei * 0.5 + levelUpRadiusArea2.y;
                                        } else {
                                            var relativeTo13: Entity;
                                            relativeTo13 = levelUpRadiusArea2.relativeTo;
                                            var291 = ((relativeTo13.cy + relativeTo13.yr) * 24.0) - relativeTo13.hei * 0.5 + levelUpRadiusArea2.y;
                                        }
                                    }
                                    var168 = var291 < ((((e1.cy + e1.yr) * 24.0) - e1.hei * 0.5) + e1.hei * 0.5) + levelUpRadiusArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var168 = false;
                                }
                            } else {
                                var var353: Float;
                                if (levelUpRadiusArea2.relativeTo == null) {
                                    var353 = levelUpRadiusArea2.x;
                                } else {
                                    var relativeTo14: Entity;
                                    relativeTo14 = levelUpRadiusArea2.relativeTo;
                                    var353 = ((relativeTo14.cx + relativeTo14.xr) * 24.0) + levelUpRadiusArea2.x * levelUpRadiusArea2.relativeTo.dir;
                                }
                                var var404: Bool;
                                if (var353 >= (((e1.cx + e1.xr) * 24.0) - e1.radius) - levelUpRadiusArea2.widPx * 0.5) {
                                    var var379: Float;
                                    if (levelUpRadiusArea2.relativeTo == null) {
                                        var379 = levelUpRadiusArea2.x;
                                    } else {
                                        var relativeTo16: Entity;
                                        relativeTo16 = levelUpRadiusArea2.relativeTo;
                                        var379 = ((relativeTo16.cx + relativeTo16.xr) * 24.0) + levelUpRadiusArea2.x * levelUpRadiusArea2.relativeTo.dir;
                                    }
                                    var404 = var379 < (((e1.cx + e1.xr) * 24.0) + e1.radius) + levelUpRadiusArea2.widPx * 0.5;
                                } else {
                                    var404 = false;
                                }
                                var var459: Bool;
                                if (var404) {
                                    var var406: Float;
                                    if (levelUpRadiusArea2.relativeTo == null) {
                                        var406 = levelUpRadiusArea2.y;
                                    } else {
                                        if (levelUpRadiusArea2.relativeTo.affects[0].length > 0) {
                                            var relativeTo19: Entity;
                                            relativeTo19 = levelUpRadiusArea2.relativeTo;
                                            var406 = ((relativeTo19.cy + relativeTo19.yr) * 24.0) - levelUpRadiusArea2.relativeTo.hei * 0.5 + levelUpRadiusArea2.y;
                                        } else {
                                            var relativeTo21: Entity;
                                            relativeTo21 = levelUpRadiusArea2.relativeTo;
                                            var406 = ((relativeTo21.cy + relativeTo21.yr) * 24.0) - relativeTo21.hei * 0.5 + levelUpRadiusArea2.y;
                                        }
                                    }
                                    var459 = var406 >= ((((e1.cy + e1.yr) * 24.0) - e1.hei * 0.5) - e1.hei * 0.5) - levelUpRadiusArea2.heiPx * 0.5;
                                } else {
                                    var459 = false;
                                }
                                if (var459) {
                                    var var461: Float;
                                    if (levelUpRadiusArea2.relativeTo == null) {
                                        var461 = levelUpRadiusArea2.y;
                                    } else {
                                        if (levelUpRadiusArea2.relativeTo.affects[0].length > 0) {
                                            var relativeTo23: Entity;
                                            relativeTo23 = levelUpRadiusArea2.relativeTo;
                                            var461 = ((relativeTo23.cy + relativeTo23.yr) * 24.0) - levelUpRadiusArea2.relativeTo.hei * 0.5 + levelUpRadiusArea2.y;
                                        } else {
                                            var relativeTo25: Entity;
                                            relativeTo25 = levelUpRadiusArea2.relativeTo;
                                            var461 = ((relativeTo25.cy + relativeTo25.yr) * 24.0) - relativeTo25.hei * 0.5 + levelUpRadiusArea2.y;
                                        }
                                    }
                                    var168 = var461 < ((((e1.cy + e1.yr) * 24.0) - e1.hei * 0.5) + e1.hei * 0.5) + levelUpRadiusArea2.heiPx * 0.5;
                                } else {
                                    var168 = false;
                                }
                            }
                        } else {
                            if (levelUpRadiusArea2.isCircle) {
                                var var519: Float;
                                if (levelUpRadiusArea2.relativeTo == null) {
                                    var519 = levelUpRadiusArea2.x;
                                } else {
                                    var relativeTo26: Entity;
                                    relativeTo26 = levelUpRadiusArea2.relativeTo;
                                    var519 = (relativeTo26.cx + relativeTo26.xr) * 24.0 + levelUpRadiusArea2.x * levelUpRadiusArea2.relativeTo.dir;
                                }
                                var var535: Float;
                                if (levelUpRadiusArea2.relativeTo == null) {
                                    var535 = levelUpRadiusArea2.y;
                                } else {
                                    if (levelUpRadiusArea2.relativeTo.affects[0].length > 0) {
                                        var relativeTo29: Entity;
                                        relativeTo29 = levelUpRadiusArea2.relativeTo;
                                        var535 = (relativeTo29.cy + relativeTo29.yr) * 24.0 - levelUpRadiusArea2.relativeTo.hei * 0.5 + levelUpRadiusArea2.y;
                                    } else {
                                        var relativeTo31: Entity;
                                        relativeTo31 = levelUpRadiusArea2.relativeTo;
                                        var535 = (relativeTo31.cy + relativeTo31.yr) * 24.0 - relativeTo31.hei * 0.5 + levelUpRadiusArea2.y;
                                    }
                                }
                                var var577: Float;
                                var577 = (e1.cx + e1.xr) * 24.0;
                                var var587: Float;
                                var587 = ((e1.cy + e1.yr) * 24.0) - e1.hei * 0.5;
                                var168 = (var519 - var577) * (var519 - var577) + (var535 - var587) * (var535 - var587) <= ((levelUpRadiusArea2.widPx / 24.0 * 24.0 * 0.5) + e1.radius) * ((levelUpRadiusArea2.widPx / 24.0) * 24.0 * 0.5 + e1.radius);
                            } else {
                                var var617: Float;
                                if (levelUpRadiusArea2.relativeTo == null) {
                                    var617 = levelUpRadiusArea2.x;
                                } else {
                                    var relativeTo32: Entity;
                                    relativeTo32 = levelUpRadiusArea2.relativeTo;
                                    var617 = (relativeTo32.cx + relativeTo32.xr) * 24.0 + levelUpRadiusArea2.x * levelUpRadiusArea2.relativeTo.dir;
                                }
                                var var675: Bool;
                                if (((e1.cx + e1.xr) * 24.0) >= (var617 - levelUpRadiusArea2.widPx * 0.5) - e1.radius * 0.75) {
                                    var var647: Float;
                                    if (levelUpRadiusArea2.relativeTo == null) {
                                        var647 = levelUpRadiusArea2.x;
                                    } else {
                                        var relativeTo34: Entity;
                                        relativeTo34 = levelUpRadiusArea2.relativeTo;
                                        var647 = (relativeTo34.cx + relativeTo34.xr) * 24.0 + levelUpRadiusArea2.x * levelUpRadiusArea2.relativeTo.dir;
                                    }
                                    var675 = (e1.cx + e1.xr) * 24.0 < (var647 + levelUpRadiusArea2.widPx * 0.5) + e1.radius * 0.75;
                                } else {
                                    var675 = false;
                                }
                                var var733: Bool;
                                if (var675) {
                                    var var678: Float;
                                    if (levelUpRadiusArea2.relativeTo == null) {
                                        var678 = levelUpRadiusArea2.y;
                                    } else {
                                        var owner19334 = levelUpRadiusArea2.relativeTo;
                                        if (owner19334.affects[0].length > 0) {
                                            var relativeTo37: Entity;
                                            relativeTo37 = levelUpRadiusArea2.relativeTo;
                                            var678 = (relativeTo37.cy + relativeTo37.yr) * 24.0 - levelUpRadiusArea2.relativeTo.hei * 0.5 + levelUpRadiusArea2.y;
                                        } else {
                                            var relativeTo39: Entity;
                                            relativeTo39 = levelUpRadiusArea2.relativeTo;
                                            var678 = (relativeTo39.cy + relativeTo39.yr) * 24.0 - relativeTo39.hei * 0.5 + levelUpRadiusArea2.y;
                                        }
                                    }
                                    var var724: Float;
                                    var724 = ((e1.cy + e1.yr) * 24.0) - e1.hei * 0.5;
                                    var var728: Float;
                                    var728 = var678 - levelUpRadiusArea2.heiPx * 0.5;
                                    var733 = var724 >= var728 - e1.radius * 0.75;
                                } else {
                                    var733 = false;
                                }
                                if (var733) {
                                    var var736: Float;
                                    if (levelUpRadiusArea2.relativeTo == null) {
                                        var736 = levelUpRadiusArea2.y;
                                    } else {
                                        if (levelUpRadiusArea2.relativeTo.affects[0].length > 0) {
                                            var relativeTo41: Entity;
                                            relativeTo41 = levelUpRadiusArea2.relativeTo;
                                            var cy27: Float;
                                            cy27 = relativeTo41.cy;
                                            var var750: Float;
                                            var750 = cy27 + relativeTo41.yr;
                                            var736 = var750 * 24.0 - levelUpRadiusArea2.relativeTo.hei * 0.5 + levelUpRadiusArea2.y;
                                        } else {
                                            var relativeTo43: Entity;
                                            relativeTo43 = levelUpRadiusArea2.relativeTo;
                                            var cy29: Float;
                                            cy29 = relativeTo43.cy;
                                            var var764: Float;
                                            var764 = cy29 + relativeTo43.yr;
                                            var736 = var764 * 24.0 - relativeTo43.hei * 0.5 + levelUpRadiusArea2.y;
                                        }
                                    }
                                    var e1Cy14: Float;
                                    e1Cy14 = e1.cy;
                                    var var778: Float;
                                    var778 = (e1Cy14 + e1.yr) * 24.0;
                                    var var782: Float;
                                    var782 = var778 - e1.hei * 0.5;
                                    var var786: Float;
                                    var786 = var736 + levelUpRadiusArea2.heiPx * 0.5;
                                    var168 = var782 < var786 + e1.radius * 0.75;
                                } else {
                                    var168 = false;
                                }
                            }
                        }
                    }
                    var var824: Bool;
                    if (var168) {
                        var cd3: tool.Cooldown;
                        cd3 = this.cd;
                        var var797: Int;
                        var797 = 1786773504 | (e1.__uid & 2097151);
                        var var800: Float;
                        var800 = 0.15 * this.cd.baseFps;
                        var var803: Bool;
                        if (cd3.fastCheck.exists(var797)) {
                            var803 = true;
                        } else {
                            cd3._setF(var797, var800, false);
                            var803 = false;
                        }
                        var824 = !var803;
                    } else {
                        var824 = false;
                    }
                    if (var824) {
                        var a: tool.atk.AttackData;
                        a = tool.atk.AttackUtils.createFromMob(this, inf.power, this.brutalityTier);
                        tool.atk.AttackUtils.hit(a, e1);
                    }
                }
            } else {
                if (this.bossLevel == 3) {
                    var var872: Bool;
                    if (super.get_pf() != null) {
                        var cd4: tool.Cooldown;
                        cd4 = this.cd;
                        var cd5: tool.Cooldown;
                        cd5 = this.cd;
                        var oldSkillInfos: Rows.MobSkillRow;
                        oldSkillInfos = super.getOldSkillInfos("swordRain");
                        var cool: Float = oldSkillInfos.coolDown;
                        var var842: Float;
                        var842 = (1.0 + Math.random() * (cool - 1.0)) * cd5.baseFps;
                        var var846: Bool;
                        if (cd4.fastCheck.exists(1788870656)) {
                            var846 = true;
                        } else {
                            cd4._setF(1788870656, var842, false);
                            var846 = false;
                        }
                        var872 = !var846;
                    } else {
                        var872 = false;
                    }
                    if (var872) {
                        var bs: en.mob.boss.TimeKeeperSword;
                        bs = new en.mob.boss.TimeKeeperSword(this, this._level, this.nemesisTarget.cx, super.get_pf().walkY - 10);
                        bs.init();
                        this._level.lAudio.playEventOn(hxd.Res.load(super.getOldSkillInfos("swordRain").sfxRelease).toSound(), bs, null, null, null);
                    }
                    var var880: Bool;
                    if (super.get_pf() != null) {
                        var cd6: tool.Cooldown = this.cd;
                        var cd7: tool.Cooldown = this.cd;
                        var880 = !cd6._hasSetF(1790967808, (3.0 + Math.random() * 2.0) * cd7.baseFps, false);
                    } else {
                        var880 = false;
                    }
                    if (var880) {
                        var rndX: Int;
                        var maxOff: Int = this.battleZone.width - 1;
                        rndX = this.bossRoom.x + this.battleZone.cx + (1 + Std.random(maxOff - 1 + 1));
                        var bs1: en.mob.boss.TimeKeeperSword;
                        bs1 = new en.mob.boss.TimeKeeperSword(this, this._level, rndX, super.get_pf().walkY - 10);
                        bs1.init();
                        this._level.lAudio.playEventOn(hxd.Res.load(super.getOldSkillInfos("swordRain").sfxRelease).toSound(), bs1, null, null, null);
                    }
                }
            }
        }
        var var956: Room;
        if (this._level == null) {
            var956 = null;
        } else {
            var var63: LevelMap = (this._level == null ? null : this._level.map);
            var956 = var63.getRoomAt(this.cx, this.cy);
        }
        var var989: Bool;
        if (var956 != null && this.battleZone != null) {
            var battleZone2: Marker = this.battleZone;
            var var964: Room;
            if (this._level == null) {
                var964 = null;
            } else {
                var var966: LevelMap = (this._level == null ? null : this._level.map);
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
        super.postUpdate();
        for (ps in this.radiusSwords) {
            ps.postUpdate(super.get_tmod());
        }
        var anim: AnimManager = this.spr.get_anim();
        if (!anim.destroyed && anim.stack.length > 0) {
            if (anim.stack[0].group == "idleCast") {
                var sp: HSprite;
                sp = null;
                for (o in this.onions) {
                    if (o.alpha <= 0.0) {
                        sp = o;
                        break;
                    }
                }
                if (sp == null) {
                    sp = new HSprite(this.spr.lib, this.spr.groupName, this.spr.frame);
                    var spPivot: SpritePivot;
                    spPivot = sp.pivot;
                    spPivot.centerFactorX = 0.5;
                    spPivot.centerFactorY = 0.5;
                    spPivot.usingFactor = true;
                    spPivot.isUndefined = false;
                    super.setColorMap("timeKeeper", (this.bossRushModifiers.enabled ? "bossRushHard" : "default"), sp);
                    if (this._infos == null) {
                        this._infos = Data.mob.byId.get(this.type);
                    }
                    var glowInnerColor2: Null<Int>;
                    glowInnerColor2 = this._infos.glowInnerColor;
                    if (this._infos == null) {
                        this._infos = Data.mob.byId.get(this.type);
                    }
                    super.setGlowColor(cast(glowInnerColor2, Int), this._infos.glowOuterColor, null, sp);
                    this._level.scroller.addChildAt(sp, Const.DP_ROOM_MAIN);
                    this.onions.push(sp);
                }
                var sprLib: SpriteLib;
                sprLib = this.spr.lib;
                var sprGroupName: String;
                sprGroupName = this.spr.groupName;
                var sprFrame: Int;
                sprFrame = this.spr.frame;
                                sp.set(sprLib, sprGroupName, sprFrame);
                sp.x = (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0);
                sp.y = (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0);
                sp.alpha = 0.5;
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
        if (this.isDashing && this.dx != 0.0 && !this.cd._hasSetF(1795162112, 0.01 * this.cd.baseFps, false)) {
            this._level.fx.timeKeeperDashSpark(this);
            var var252: Float = (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0);
            this.prevSprX = var252;
        }
        if (this.cd.fastCheck.exists(1776287744) && !this.cd._hasSetF(1797259264, 0.2 * this.cd.baseFps, false)) {
            var destY: Int = this._level.map.getCeilY(this.cx, this.cy, null, null) * 24;
            this._level.fx.lightningBolt((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5 - 82.0, (this.cx + this.xr) * 24.0, destY, 5.0 + Math.random() * 5.0, 14477078, 15209749, null, true, null);
        }
        if (this.cd.fastCheck.exists(1767899136) && !this.cd._hasSetF(1799356416, 0.5 * this.cd.baseFps, false)) {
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
        var var2: Float = (this.bossRushModifiers.enabled ? this.bossRushModifiers.cdMod : 1.0);
        return var2 * duration;
    }

    public function adaptLockDuration(duration: Float): Float {
        var var2: Float = (this.bossRushModifiers.enabled ? this.bossRushModifiers.lockMod : 1.0);
        return var2 * duration;
    }

    public override function getVolteDelay(): Float {
        return this.adaptLockDuration(super.getVolteDelay());
    }

    public function applyBossRushModifier(bossRushProps: Rows.BossRushBossesRowProps): Void {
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

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.boss.TimeKeeper.__eclids;
    }

    @:generated public static function __anon_29985(inf: __ClosureCtx_15191, ang: Float): Void {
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
        var var99: Int;
        var var104: Float;
        var var109: Array<Float>;
        if (dir2 == 1) {
            var var86: Float = (switch (inf) { case __ClosureCtx_15191.Ctx(_, __param, _): __param; })[0];
            if (var86 > 0.785) {
                var var91: Array<Float>;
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
        var var143: Int;
        var var148: Float;
        var var156: Float;
        var var161: Array<Float>;
        if (dir3 == -1) {
            var var122: Float = (switch (inf) { case __ClosureCtx_15191.Ctx(_, __param, _): __param; })[0];
            if (var122 > 0.0) {
                var var130: Float;
                var130 = (switch (inf) { case __ClosureCtx_15191.Ctx(_, __param, _): __param; })[0];
                if (var130 < 2.355) {
                    var var135: Array<Float>;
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
                var var204: Float;
                var204 = shurikenShootAttk2.chargeF - shurikenShootAttk2.secToFrames(0.2);
                shurikenShootAttk2.chargeF = (var204 > 1.0 ? var204 : 1.0);
            }
        } else {
            var duration: Float = (switch (inf) { case __ClosureCtx_15191.Ctx(_, _, __param): __param; }).adaptLockDuration((switch (inf) { case __ClosureCtx_15191.Ctx(__param, _, _): __param; }).lockAiAfter);
            (switch (inf) { case __ClosureCtx_15191.Ctx(_, _, __param): __param; }).lockAiS(duration);
            var cd2: tool.Cooldown = (switch (inf) { case __ClosureCtx_15191.Ctx(_, _, __param): __param; }).cd;
            cd2._setF(1757413376, duration * (switch (inf) { case __ClosureCtx_15191.Ctx(_, _, __param): __param; }).cd.baseFps, false);
        }
    }

    @:generated public static function __anon_29995(arg0: __ClosureCtx_15196, announced: Float): Void {
        var var6: Bool = (switch (arg0) { case __ClosureCtx_15196.Ctx(_, __param): __param; })[0];
        var var11: Bool;
        if (!var6) {
            var frontAttk2: OldSkill = (switch (arg0) { case __ClosureCtx_15196.Ctx(__param, _): __param; }).frontAttk;
            var var17: Float = (frontAttk2.chargeF > 0.0 ? frontAttk2.framesToSec(frontAttk2.chargeF) : 0.0);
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

    @:generated public static function __anon_29998(arg0: __ClosureCtx_15198, inf: Float): Void {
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
        var o: tool.Team.TeamIterator;
        if ((switch (arg0) { case __ClosureCtx_15198.Ctx(__param, _): __param; })._team == null) {
            o = null;
        } else {
            var var65: tool.Team = (switch (arg0) { case __ClosureCtx_15198.Ctx(__param, _): __param; })._team;
            o = var65.opponentsIterator.reset(var65);
        }
        while (o.hasNext()) {
            var o1: Entity;
            o1 = o.next();
            var var75: Bool;
            if (o1.life > 0) {
                var frontArea2: tool.Area = (switch (arg0) { case __ClosureCtx_15198.Ctx(__param, _): __param; }).frontArea;
                if (o1.life > 0 && !o1.destroyed) {
                    if (o1.useRectHitbox) {
                        if (frontArea2.isCircle) {
                            var var78: Float;
                            if (frontArea2.relativeTo == null) {
                                var78 = frontArea2.x;
                            } else {
                                var relativeTo2: Entity;
                                relativeTo2 = frontArea2.relativeTo;
                                var78 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + frontArea2.x * frontArea2.relativeTo.dir;
                            }
                            var var36: Bool;
                            if (var78 >= (o1.cx + o1.xr) * 24.0 - o1.radius - frontArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                var var106: Float;
                                if (frontArea2.relativeTo == null) {
                                    var106 = frontArea2.x;
                                } else {
                                    var relativeTo3: Entity;
                                    relativeTo3 = frontArea2.relativeTo;
                                    var106 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + frontArea2.x * frontArea2.relativeTo.dir;
                                }
                                var36 = var106 < (o1.cx + o1.xr) * 24.0 + o1.radius + frontArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var36 = false;
                            }
                            var var38: Bool;
                            if (var36) {
                                var var137: Float;
                                if (frontArea2.relativeTo == null) {
                                    var137 = frontArea2.y;
                                } else {
                                    if (frontArea2.relativeTo.affects[0].length > 0) {
                                        var relativeTo4: Entity;
                                        relativeTo4 = frontArea2.relativeTo;
                                        var137 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - frontArea2.relativeTo.hei * 0.5 + frontArea2.y;
                                    } else {
                                        var relativeTo5: Entity;
                                        relativeTo5 = frontArea2.relativeTo;
                                        var137 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + frontArea2.y;
                                    }
                                }
                                var38 = var137 >= (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 - o1.hei * 0.5 - frontArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var38 = false;
                            }
                            if (var38) {
                                var var197: Float;
                                if (frontArea2.relativeTo == null) {
                                    var197 = frontArea2.y;
                                } else {
                                    if (frontArea2.relativeTo.affects[0].length > 0) {
                                        var relativeTo6: Entity;
                                        relativeTo6 = frontArea2.relativeTo;
                                        var197 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - frontArea2.relativeTo.hei * 0.5 + frontArea2.y;
                                    } else {
                                        var relativeTo7: Entity;
                                        relativeTo7 = frontArea2.relativeTo;
                                        var197 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + frontArea2.y;
                                    }
                                }
                                var75 = var197 < (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 + o1.hei * 0.5 + frontArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var75 = false;
                            }
                        } else {
                            var var259: Float;
                            if (frontArea2.relativeTo == null) {
                                var259 = frontArea2.x;
                            } else {
                                var relativeTo8: Entity;
                                relativeTo8 = frontArea2.relativeTo;
                                var259 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + frontArea2.x * frontArea2.relativeTo.dir;
                            }
                            var var310: Bool;
                            if (var259 >= (o1.cx + o1.xr) * 24.0 - o1.radius - frontArea2.widPx * 0.5) {
                                var var285: Float;
                                if (frontArea2.relativeTo == null) {
                                    var285 = frontArea2.x;
                                } else {
                                    var relativeTo9: Entity;
                                    relativeTo9 = frontArea2.relativeTo;
                                    var285 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + frontArea2.x * frontArea2.relativeTo.dir;
                                }
                                var310 = var285 < (o1.cx + o1.xr) * 24.0 + o1.radius + frontArea2.widPx * 0.5;
                            } else {
                                var310 = false;
                            }
                            var var365: Bool;
                            if (var310) {
                                var var312: Float;
                                if (frontArea2.relativeTo == null) {
                                    var312 = frontArea2.y;
                                } else {
                                    if (frontArea2.relativeTo.affects[0].length > 0) {
                                        var relativeTo10: Entity;
                                        relativeTo10 = frontArea2.relativeTo;
                                        var312 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - frontArea2.relativeTo.hei * 0.5 + frontArea2.y;
                                    } else {
                                        var relativeTo11: Entity;
                                        relativeTo11 = frontArea2.relativeTo;
                                        var312 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + frontArea2.y;
                                    }
                                }
                                var365 = var312 >= (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 - o1.hei * 0.5 - frontArea2.heiPx * 0.5;
                            } else {
                                var365 = false;
                            }
                            if (var365) {
                                var var367: Float;
                                if (frontArea2.relativeTo == null) {
                                    var367 = frontArea2.y;
                                } else {
                                    if (frontArea2.relativeTo.affects[0].length > 0) {
                                        var relativeTo12: Entity;
                                        relativeTo12 = frontArea2.relativeTo;
                                        var367 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - frontArea2.relativeTo.hei * 0.5 + frontArea2.y;
                                    } else {
                                        var relativeTo13: Entity;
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
                            var var425: Float;
                            if (frontArea2.relativeTo == null) {
                                var425 = frontArea2.x;
                            } else {
                                var relativeTo14: Entity;
                                relativeTo14 = frontArea2.relativeTo;
                                var425 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + frontArea2.x * frontArea2.relativeTo.dir;
                            }
                            var var441: Float;
                            if (frontArea2.relativeTo == null) {
                                var441 = frontArea2.y;
                            } else {
                                if (frontArea2.relativeTo.affects[0].length > 0) {
                                    var relativeTo15: Entity;
                                    relativeTo15 = frontArea2.relativeTo;
                                    var441 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - frontArea2.relativeTo.hei * 0.5 + frontArea2.y;
                                } else {
                                    var relativeTo16: Entity;
                                    relativeTo16 = frontArea2.relativeTo;
                                    var441 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + frontArea2.y;
                                }
                            }
                            var var483: Float;
                            var483 = (o1.cx + o1.xr) * 24.0;
                            var var493: Float;
                            var493 = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5;
                            var75 = (var425 - var483) * (var425 - var483) + (var441 - var493) * (var441 - var493) <= (frontArea2.widPx / 24.0 * 24.0 * 0.5 + o1.radius) * (frontArea2.widPx / 24.0 * 24.0 * 0.5 + o1.radius);
                        } else {
                            var var521: Float;
                            if (frontArea2.relativeTo == null) {
                                var521 = frontArea2.x;
                            } else {
                                var relativeTo17: Entity;
                                relativeTo17 = frontArea2.relativeTo;
                                var521 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + frontArea2.x * frontArea2.relativeTo.dir;
                            }
                            var var579: Bool;
                            if ((o1.cx + o1.xr) * 24.0 >= var521 - frontArea2.widPx * 0.5 - o1.radius * 0.75) {
                                var var551: Float;
                                if (frontArea2.relativeTo == null) {
                                    var551 = frontArea2.x;
                                } else {
                                    var relativeTo18: Entity;
                                    relativeTo18 = frontArea2.relativeTo;
                                    var551 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + frontArea2.x * frontArea2.relativeTo.dir;
                                }
                                var579 = (o1.cx + o1.xr) * 24.0 < var551 + frontArea2.widPx * 0.5 + o1.radius * 0.75;
                            } else {
                                var579 = false;
                            }
                            var var637: Bool;
                            if (var579) {
                                var var582: Float;
                                if (frontArea2.relativeTo == null) {
                                    var582 = frontArea2.y;
                                } else {
                                    if (frontArea2.relativeTo.affects[0].length > 0) {
                                        var relativeTo19: Entity;
                                        relativeTo19 = frontArea2.relativeTo;
                                        var582 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - frontArea2.relativeTo.hei * 0.5 + frontArea2.y;
                                    } else {
                                        var relativeTo20: Entity;
                                        relativeTo20 = frontArea2.relativeTo;
                                        var582 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + frontArea2.y;
                                    }
                                }
                                var637 = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 >= var582 - frontArea2.heiPx * 0.5 - o1.radius * 0.75;
                            } else {
                                var637 = false;
                            }
                            if (var637) {
                                var var640: Float;
                                if (frontArea2.relativeTo == null) {
                                    var640 = frontArea2.y;
                                } else {
                                    if (frontArea2.relativeTo.affects[0].length > 0) {
                                        var relativeTo21: Entity;
                                        relativeTo21 = frontArea2.relativeTo;
                                        var640 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - frontArea2.relativeTo.hei * 0.5 + frontArea2.y;
                                    } else {
                                        var relativeTo22: Entity;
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
                var var730: Int;
                var730 = (dir2 > 0.0 ? 1 : -1);
                var var742: Float;
                var742 = 0.5 + ((switch (arg0) { case __ClosureCtx_15198.Ctx(__param, _): __param; }).dx + (switch (arg0) { case __ClosureCtx_15198.Ctx(__param, _): __param; }).bdx + (dir2 < 0.0 ? -dir2 : dir2)) * 5.0;
                var var745: Float;
                if ((switch (arg0) { case __ClosureCtx_15198.Ctx(__param, _): __param; }).get_pf() == null) {
                    var745 = 0.0;
                } else {
                    var var751: Float;
                    var751 = (switch (arg0) { case __ClosureCtx_15198.Ctx(__param, _): __param; }).cx + (switch (arg0) { case __ClosureCtx_15198.Ctx(__param, _): __param; }).xr;
                    var var754: Int;
                    if (var730 == -1) {
                        var754 = (switch (arg0) { case __ClosureCtx_15198.Ctx(__param, _): __param; }).get_pf().left;
                    } else {
                        var pf: Platform;
                        pf = (switch (arg0) { case __ClosureCtx_15198.Ctx(__param, _): __param; }).get_pf();
                        var754 = pf.left + pf.wid - 1 + 1;
                    }
                    var var763: Float;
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

    @:generated public static function __anon_30018(arg0: __ClosureCtx_15205, distance: Float): Void {
        (switch (arg0) { case __ClosureCtx_15205.Ctx(__param, _): __param; })._level.fx.timeKeeperDash(((switch (arg0) { case __ClosureCtx_15205.Ctx(__param, _): __param; }).cx + (switch (arg0) { case __ClosureCtx_15205.Ctx(__param, _): __param; }).xr) * 24.0, ((switch (arg0) { case __ClosureCtx_15205.Ctx(__param, _): __param; }).cy + (switch (arg0) { case __ClosureCtx_15205.Ctx(__param, _): __param; }).yr) * 24.0 - (switch (arg0) { case __ClosureCtx_15205.Ctx(__param, _): __param; }).hei * 0.5, (switch (arg0) { case __ClosureCtx_15205.Ctx(_, __param): __param; })[0] * 24.0, (switch (arg0) { case __ClosureCtx_15205.Ctx(__param, _): __param; }).dir, distance, 15637265);
    }

    @:generated public static function __anon_30031(): Void {
    }

    @:generated public static function __anon_30034(): Void {
    }

    @:generated public static function __anon_30037(): Void {
    }

    @:generated public static function __anon_30056(): Void {
    }

    @:generated public static function __anon_30058(tpf: __ClosureCtx_15213): Void {
        (switch (tpf) { case __ClosureCtx_15213.Ctx(_, _, __param): __param; }).setPosCase((switch (tpf) { case __ClosureCtx_15213.Ctx(_, __param, _): __param; }), (switch (tpf) { case __ClosureCtx_15213.Ctx(__param, _, _): __param; }).walkY, null, null);
    }

    @:generated public static function __anon_30061(): Void {
    }

    @:generated public static function __anon_30065(): Void {
    }

    @:generated public static function __anon_30072(arg0: en.mob.boss.TimeKeeper): Void {
        var arg0Cd: tool.Cooldown = arg0.cd;
        arg0Cd._setF(1776287744, 99999.0 * arg0.cd.baseFps, false);
    }

    @:generated public static function __anon_30073(): Void {
    }

    @:generated public static function __anon_30075(): Void {
    }

    @:generated public static function __anon_30078(): Void {
    }

    @:generated public static function __anon_30083(): Void {
    }

    @:generated public static function __anon_30085(): Void {
    }

    @:generated public static function __anon_30087(): Void {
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
        var hSprite: libs.heaps.slib.HSprite = new libs.heaps.slib.HSprite(Assets.gameElements, "shuriken", 0, null);
        if (null != null) {
            null.addChild(hSprite);
        }
        var pivot2: libs.heaps.slib.SpritePivot = hSprite.pivot;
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
        var spr2: libs.heaps.slib.HSprite = this.spr;
        var var52: Float = Math.random() * 3.1415 * (Std.random(2) * 2 - 1);
        spr2.rotation = var52;
        this.ots = ([] : Array<libs.heaps.slib.HSprite>);
    }

    public function show(baseRadius: Float): Void {
        this.baseRadius = baseRadius;
        this.radius = baseRadius;
        var beTw: Tweenie = this.be.tw;
        var _tween: Tween = Tweenie.inlineL357(beTw, function(): Dynamic {
            return this.spr.alpha;
        }, function(_setV: Dynamic): Void {
            this.spr.alpha = cast(_setV, Float);
        }, null, 1.0, 100.0);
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
        this.radius = this.baseRadius * ((this.idx : Int) % 2 == 0 ? 0.9 : 1.0);
        this.speedAng *= Math.pow(1.05, dt);
        this.ang += this.speedAng * dt;
        var spr2: HSprite = this.spr;
        var be2: en.mob.boss.TimeKeeper = this.be;
        var var54: Float = (be2.spr != null ? be2.spr.x : (be2.cx + be2.xr) * 24.0);
        var var63: Float = var54 + Math.cos(this.ang) * this.radius;
        spr2.x = var63;
        var spr3: HSprite = this.spr;
        var be4: en.mob.boss.TimeKeeper = this.be;
        var var68: Float = (be4.spr != null ? be4.spr.y : (be4.cy + be4.yr) * 24.0);
        var var82: Float = var68 - this.be.hei * 0.5 + Math.sin(this.ang) * this.radius;
        spr3.y = var82;
        var spr4: HSprite = this.spr;
        spr4.rotation += 0.1 * dt;
        var beCd: tool.Cooldown = this.be.cd;
        var var92: Int = 1793064960 | (this.idx & 2097151);
        var var96: Float = 0.1 * this.be.cd.baseFps;
        var var17: Bool;
        if (beCd.fastCheck.exists(var92)) {
            var17 = true;
        } else {
            beCd._setF(var92, var96, false);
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
                sp = new HSprite(this.spr.lib, this.spr.groupName, this.spr.frame);
                var spPivot: SpritePivot;
                spPivot = sp.pivot;
                spPivot.centerFactorX = 0.5;
                spPivot.centerFactorY = 0.5;
                spPivot.usingFactor = true;
                spPivot.isUndefined = false;
                var be5: en.mob.boss.TimeKeeper;
                be5 = this.be;
                var be6: en.mob.boss.TimeKeeper;
                be6 = this.be;
                if (be6._infos == null) {
                    be6._infos = Data.mob.byId.get(be6.type);
                }
                var glowInnerColor2: Null<Int>;
                glowInnerColor2 = be6._infos.glowInnerColor;
                var be3: en.mob.boss.TimeKeeper;
                be3 = this.be;
                if (be3._infos == null) {
                    be3._infos = Data.mob.byId.get(be3.type);
                }
                be5.setGlowColor(cast(glowInnerColor2, Int), be3._infos.glowOuterColor, null, sp);
                this.level.scroller.addChildAt(sp, Const.DP_ROOM_BACK - 1);
                this.ots.push(sp);
            }
            sp.x = this.spr.x;
            sp.y = this.spr.y;
            sp.alpha = 0.4;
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
