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
    public var battleVoices: RandDeck<hxd.res.Sound>;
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
        var value: Float;
        var cdInst: tool.Cooldown.ToolCdInst;
        var cdInst: Float;
        var value2: Float;
        var value3: Float;
        var arg0NemesisTarget: Entity = this.nemesisTarget;
        if (arg0NemesisTarget == null) {
            value = 99999.0;
        } else {
            if (arg0NemesisTarget == null) {
                cdInst = 99999.0;
            } else {
                value2 = this.cx + this.xr - (arg0NemesisTarget.cx + arg0NemesisTarget.xr);
                value3 = this.cy + this.yr - 0.020833333333333332 * this.hei - (arg0NemesisTarget.cy + arg0NemesisTarget.yr - 0.020833333333333332 * arg0NemesisTarget.hei);
                cdInst = value2 * value2 + value3 * value3;
            }
            value = Math.sqrt(cdInst);
        }
        return value > 10.0;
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
        for (entitiesByCla in (cast this._level.entitiesByClass.get(8781) : Array<en.FocusEntity>)) {
            var roomAt: Room;
            if (entitiesByCla._level == null) {
                roomAt = null;
            } else {
                var levelMap: LevelMap = (entitiesByCla._level == null ? null : entitiesByCla._level.map);
                roomAt = levelMap.getRoomAt(entitiesByCla.cx, entitiesByCla.cy);
            }
            var roomAt2: Room;
            if (this._level == null) {
                roomAt2 = null;
            } else {
                var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
                roomAt2 = levelMap2.getRoomAt(this.cx, this.cy);
            }
            if (roomAt == roomAt2) {
                entitiesByCla.isActive = false;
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
        var flag: Bool;
        var flag2: Bool;
        if (this._level != null && (this._level == null ? null : this._level.map) != null) {
            if (!((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0)) {
                if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                    var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                    var cx: Int = this.cx;
                    var cy: Int = this.cy;
                    flag = cx >= 0 && cx < levelMap.wid && cy >= 0 && cy < levelMap.hei && levelMap.collisions[cx + cy * levelMap.wid] & 512 != 0;
                } else {
                    flag = false;
                }
            } else {
                flag = true;
            }
        } else {
            flag = false;
        }
        if (flag && this.cd.fastCheck.exists(1761607680)) {
            var arg0Dx: Float = this.dx;
            flag2 = (arg0Dx < 0.0 ? -arg0Dx : arg0Dx) >= 0.03;
        } else {
            flag2 = false;
        }
        if (flag2 && !this.isUnconscious() && !this.moveBlocked()) {
            if (this.aiLocked()) {
                return this._level.game.hasCinematic();
            }
            return true;
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("run", 1, cast 1, function(): Bool {
        var flag: Bool;
        var flag3: Bool;
        if (this._level != null && (this._level == null ? null : this._level.map) != null) {
            if (!((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0)) {
                if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                    var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
                    var levelMap: Int = this.cx;
                    var cy2: Int = this.cy;
                    flag = levelMap >= 0 && levelMap < levelMap2.wid && cy2 >= 0 && cy2 < levelMap2.hei && levelMap2.collisions[levelMap + cy2 * levelMap2.wid] & 512 != 0;
                } else {
                    flag = false;
                }
            } else {
                flag = true;
            }
        } else {
            flag = false;
        }
        if (flag) {
            var arg0Dx: Float = this.dx;
            flag3 = (arg0Dx < 0.0 ? -arg0Dx : arg0Dx) >= 0.03;
        } else {
            flag3 = false;
        }
        if (flag3 && !this.isUnconscious() && !this.moveBlocked()) {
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
        var glowInnerColor: Null<Int> = this._infos.glowInnerColor;
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        super.setGlowColor(cast(glowInnerColor, Int), this._infos.glowOuterColor, null, this.hook.grappling);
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
        this.shurikenShootAttk.dynOnExecute = function(rtLiftedArg: Float): Void {
            var p: HSprite = this._level.fx.playTimeKeeperAttack(this, "fxThrowShuriken", 1, 16773535, 16530435);
            var anim: AnimManager = p.get_anim();
            var speed: Float = 0.5 * this.shurikenShootAttk.getCastSpeed();
            if (!anim.destroyed && anim.stack.length > 0) {
                anim.stack[anim.stack.length - 1].speed = speed;
            }
            var nemesisTarget2: Entity = this.nemesisTarget;
            var value: Float = (nemesisTarget2.cy + nemesisTarget2.yr) * 24.0 - nemesisTarget2.hei * 0.5 - this.get_shootY();
            var nemesisTarget: Entity = this.nemesisTarget;
            var value2: Float = Math.atan2(value, (nemesisTarget.cx + nemesisTarget.xr) * 24.0 - this.get_shootX());
            ang=value2;
            if (this.dir == 1 && ang>0.785) ang=0.785; else if(this.dir==1 && ang< -0.785) ang=-0.785;
            if(this.dir == -1 && ang>0.0 && ang<2.355) ang=2.355;else if(this.dir == -1 && ang<0.0 && ang> -2.355) ang=-2.355;
            var ad: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf.power, this.brutalityTier);
            var timeKeeperShuriken: en.bu.TimeKeeperShuriken = new en.bu.TimeKeeperShuriken(this, ad, ang, cast 1);
            timeKeeperShuriken.init();
            timeKeeperShuriken.initOrigin(this.get_shootX(), this.get_shootY());
            var this2: en.mob.boss.TimeKeeper = this;
            this2.curShurikenAttk--;
            var curShurikenAttk: Int = this.curShurikenAttk;
            if (curShurikenAttk > 0) {
                this.shurikenShootAttk.resetCoolDown();
                this.shurikenShootAttk.prepare(null);
                var shurikenShootAttk: OldSkill = this.shurikenShootAttk;
                if (shurikenShootAttk.chargeF > 0.0) {
                    var value3: Float = shurikenShootAttk.chargeF - shurikenShootAttk.secToFrames(0.2);
                    shurikenShootAttk.chargeF = (value3 > 1.0 ? value3 : 1.0);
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
            var fn: (Void -> Float);
            var fn2: ((Float) -> Void);
            var o: tool.Team.TeamIterator;
            var p: HSprite = this._level.fx.playTimeKeeperAttack(this, "fxKingsBladeCast", 1, 16773535, 16530435);
            var anim: AnimManager = p.get_anim();
            var speed2: Float = 0.5 * this.levelUpRadiusAttk.getCastSpeed();
            if (!anim.destroyed && anim.stack.length > 0) {
                anim.stack[anim.stack.length - 1].speed = speed2;
            }
            var arg0Cd: tool.Cooldown = this.cd;
            var frames: Float = Math.ffloor(99999.0 * this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.ToolCdInst = arg0Cd.fastCheck.get(1761607680);
            if (get2 != null && frames < get2.frames && false) {} else {
                if (frames <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        arg0Cd.cdList.remove(get2);
                        get2.frames = 0.0;
                        arg0Cd.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = frames;
                    } else {
                        cdInst = new tool.Cooldown.ToolCdInst(1761607680, frames);
                        arg0Cd.fastCheck.set(1761607680, cdInst);
                        arg0Cd.cdList.push(cdInst);
                    }
                }
            }
            if (this.bossLevel == 2) {
                var arg0Cd2: tool.Cooldown = this.cd;
                var framesToSec: Float = Math.ffloor(this.cd.baseFps * 1000.0) / 1000.0;
                var get3: tool.Cooldown.ToolCdInst = arg0Cd2.fastCheck.get(1763704832);
                if (get3 != null && framesToSec < get3.frames && false) {} else {
                    if (framesToSec <= 0.0 && get3 != null) {
                        if (get3 != null) {
                            arg0Cd2.cdList.remove(get3);
                            get3.frames = 0.0;
                            arg0Cd2.fastCheck.remove(get3.k);
                        }
                    } else {
                        if (get3 != null) {
                            get3.frames = framesToSec;
                        } else {
                            var cdInst2: tool.Cooldown.ToolCdInst = new tool.Cooldown.ToolCdInst(1763704832, framesToSec);
                            arg0Cd2.fastCheck.set(1763704832, cdInst2);
                            arg0Cd2.cdList.push(cdInst2);
                        }
                    }
                }
            }
            var viewport: Viewport = this._level.viewport;
            var tw2: Tweenie = viewport.tw;
            tw2.create_(function(): Dynamic { return viewport.zoom; }, function(obj: Dynamic): Void { viewport.set_zoom(cast(obj, Float)); }, null, 0.85, null, cast 1000).update(viewport.updateSizes);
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
                var team: tool.Team = this._team;
                o = team.opponentsIterator.reset(team);
            }
            while (o.hasNext()) {
                var o1=o.next();var value4:Float;
                if (o1 == null) {
                    value4 = 99999.0;
                } else {
                    var value5: Float;
                    if (o1 == null) {
                        value5 = 99999.0;
                    } else {
                        var rpHalf = 0.020833333333333332;
                        var value6: Float = this.cx + this.xr - (o1.cx + o1.xr);
                        var value7: Float = this.cy + this.yr - rpHalf * this.hei - (o1.cy + o1.yr - rpHalf * o1.hei);
                        value5 = value6 * value6 + value7 * value7;
                    }
                    value4 = Math.sqrt(value5);
                }
                if (value4 < 4.0) {
                    var value8 = o1==null?this.dir:((this.cx+this.xr)*24.0>(o1.cx+o1.xr)*24.0?-1:1);
                    var value9: Float;
                    if (o1 == null) {
                        value9 = 99999.0;
                    } else {
                        var value10: Float;
                        if (o1 == null) {
                            value10 = 99999.0;
                        } else {
                            var rpHalf2 = 0.020833333333333332;
                            var value11: Float = this.cx + this.xr - (o1.cx + o1.xr);
                            var value12: Float = this.cy + this.yr - rpHalf2 * this.hei - (o1.cy + o1.yr - rpHalf2 * o1.hei);
                            value10 = value11 * value11 + value12 * value12;
                        }
                        value9 = Math.sqrt(value10);
                    }
                    o1.bump(value8 * 0.5 * (4.0 - value9), -(0.2 + Math.random() * 0.3), null);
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
            var frontAttk: OldSkill;
            this.frontAttk.playChargeSfx(null, null);
            announced = false;
            this.frontAttk.hitFrame = ((cast(this.curFrontAttk, Int) : Int) % 2 == 0 ? 14 : 16);
            this.lookAt(this.nemesisTarget);
            var curFrontAttk2: Null<Int> = this.curFrontAttk;
            if (curFrontAttk2 == 0) {
                var bossRushModifiers: { var cdMod: Float; var enabled: Bool; var heal: Float; var lockMod: Float; } = this.bossRushModifiers;
                if (bossRushModifiers.enabled) {
                    this.spr.get_anim().play("atkLoadA", null, null).loop(null);
                    frontAttk = this.frontAttk;
                    if (frontAttk.chargeF > 0.0) {
                        var value13 = frontAttk.chargeF - frontAttk.secToFrames(inf.charge * 0.3);
                        frontAttk.chargeF = (value13 > 1.0 ? value13 : 1.0);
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
        this.frontAttk.dynOnCharging = function(rtLiftedArg: Float): Void {
            var announced4: Bool = announced;
            var flag: Bool;
            if (!announced4) {
                var frontAttk: OldSkill = this.frontAttk;
                var framesToSec2: Float = (frontAttk.chargeF > 0.0 ? frontAttk.framesToSec(frontAttk.chargeF) : 0.0);
                flag = framesToSec2 <= 0.32;
            } else {
                flag = false;
            }
            if (flag) {
                announced = true;
                this._level.fx.attackAnnounce(this);
            }
        };
        this.frontAttk.dynOnAttackAnim = function() {
            var framesToSec: Float;
            if ((cast(this.curFrontAttk, Int) : Int) % 2 == 0) {
                this.spr.get_anim().play("atkA", null, null);
                var fx2: Fx = this._level.fx;
                var value14: Float = (this.cx + this.xr) * 24.0 + this.dir * 22;
                var value13: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5 - 72.0;
                var arg0FrontAttk: OldSkill = this.frontAttk;
                var framesToSec3: Float;
                if (arg0FrontAttk.chargeF > 0.0) {
                    framesToSec3 = arg0FrontAttk.framesToSec(arg0FrontAttk.chargeF);
                } else {
                    framesToSec3 = 0.0;
                }
                if (this._infos == null) {
                    this._infos = Data.mob.byId.get(this.type);
                }
                fx2.chargeStarFree(value14, value13, framesToSec3, cast(this._infos.glowInnerColor, Int));
            } else {
                this.spr.get_anim().play("atkB", null, null);
                var fx3: Fx = this._level.fx;
                var value15: Float = (this.cx + this.xr) * 24.0 - this.dir * 75;
                var value16: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5 + 25.0;
                var arg0FrontAttk2: OldSkill = this.frontAttk;
                if (arg0FrontAttk2.chargeF > 0.0) {
                    framesToSec = arg0FrontAttk2.framesToSec(arg0FrontAttk2.chargeF);
                } else {
                    framesToSec = 0.0;
                }
                if (this._infos == null) {
                    this._infos = Data.mob.byId.get(this.type);
                }
                fx3.chargeStarFree(value15, value16, framesToSec, cast(this._infos.glowInnerColor, Int));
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
        this.frontAttk.dynOnExecute = function(rtLiftedArg: Float): Void {
            var p: HSprite = this._level.fx.playTimeKeeperAttack(this, (cast(this.curFrontAttk,Int)%2==0 ? "kingsBladeFxAtkA" : "kingsBladeFxAtkB"), 1, 16773535, 16530435);
            var anim: AnimManager = p.get_anim();
            var speed3: Float = 0.5 * this.frontAttk.getCastSpeed();
            if (!anim.destroyed && anim.stack.length > 0) {
                anim.stack[anim.stack.length - 1].speed = speed3;
            }
            var o: tool.Team.TeamIterator;
            if (this._team == null) {
                o = null;
            } else {
                var value: tool.Team = this._team;
                o = value.opponentsIterator.reset(value);
            }
            while (o.hasNext()) {
                var o1: Entity = o.next();
                var value2: Bool;
                if (o1.life > 0) {
                    var frontArea: tool.Area = this.frontArea;
                    if(o1.life<=0 || o1.destroyed){value2=false;}else{
                        if (o1.useRectHitbox) {
                            if (frontArea.isCircle) {
                                var value17: Float;
                                if (frontArea.relativeTo == null) {
                                    value17 = frontArea.x;
                                } else {
                                    var relativeTo2: Entity = frontArea.relativeTo;
                                    value17 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + frontArea.x * frontArea.relativeTo.dir;
                                }
                                var flag2: Bool;
                                if (value17 >= (o1.cx + o1.xr) * 24.0 - o1.radius - frontArea.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                    var value18: Float;
                                    if (frontArea.relativeTo == null) {
                                        value18 = frontArea.x;
                                    } else {
                                        var relativeTo3: Entity = frontArea.relativeTo;
                                        value18 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + frontArea.x * frontArea.relativeTo.dir;
                                    }
                                    flag2 = value18 < (o1.cx + o1.xr) * 24.0 + o1.radius + frontArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    flag2 = false;
                                }
                                var flag3: Bool;
                                if (flag2) {
                                    var value19: Float;
                                    if (frontArea.relativeTo == null) {
                                        value19 = frontArea.y;
                                    } else {
                                        if (frontArea.relativeTo.affects[0].length > 0) {
                                            var relativeTo4: Entity = frontArea.relativeTo;
                                            value19 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - frontArea.relativeTo.hei * 0.5 + frontArea.y;
                                        } else {
                                            var relativeTo5: Entity = frontArea.relativeTo;
                                            value19 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + frontArea.y;
                                        }
                                    }
                                    flag3 = value19 >= (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 - o1.hei * 0.5 - frontArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    flag3 = false;
                                }
                                if (flag3) {
                                    var value20: Float;
                                    if (frontArea.relativeTo == null) {
                                        value20 = frontArea.y;
                                    } else {
                                        if (frontArea.relativeTo.affects[0].length > 0) {
                                            var relativeTo6: Entity = frontArea.relativeTo;
                                            value20 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - frontArea.relativeTo.hei * 0.5 + frontArea.y;
                                        } else {
                                            var relativeTo7: Entity = frontArea.relativeTo;
                                            value20 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + frontArea.y;
                                        }
                                    }
                                    value2 = value20 < (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 + o1.hei * 0.5 + frontArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    value2 = false;
                                }
                            } else {
                                var value21: Float;
                                if (frontArea.relativeTo == null) {
                                    value21 = frontArea.x;
                                } else {
                                    var relativeTo8: Entity = frontArea.relativeTo;
                                    value21 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + frontArea.x * frontArea.relativeTo.dir;
                                }
                                var flag4: Bool;
                                if (value21 >= (o1.cx + o1.xr) * 24.0 - o1.radius - frontArea.widPx * 0.5) {
                                    var value22: Float;
                                    if (frontArea.relativeTo == null) {
                                        value22 = frontArea.x;
                                    } else {
                                        var relativeTo9: Entity = frontArea.relativeTo;
                                        value22 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + frontArea.x * frontArea.relativeTo.dir;
                                    }
                                    flag4 = value22 < (o1.cx + o1.xr) * 24.0 + o1.radius + frontArea.widPx * 0.5;
                                } else {
                                    flag4 = false;
                                }
                                var flag5: Bool;
                                if (flag4) {
                                    var value23: Float;
                                    if (frontArea.relativeTo == null) {
                                        value23 = frontArea.y;
                                    } else {
                                        if (frontArea.relativeTo.affects[0].length > 0) {
                                            var relativeTo10: Entity = frontArea.relativeTo;
                                            value23 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - frontArea.relativeTo.hei * 0.5 + frontArea.y;
                                        } else {
                                            var relativeTo11: Entity = frontArea.relativeTo;
                                            value23 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + frontArea.y;
                                        }
                                    }
                                    flag5 = value23 >= (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 - o1.hei * 0.5 - frontArea.heiPx * 0.5;
                                } else {
                                    flag5 = false;
                                }
                                if (flag5) {
                                    var value24: Float;
                                    if (frontArea.relativeTo == null) {
                                        value24 = frontArea.y;
                                    } else {
                                        if (frontArea.relativeTo.affects[0].length > 0) {
                                            var relativeTo12: Entity = frontArea.relativeTo;
                                            value24 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - frontArea.relativeTo.hei * 0.5 + frontArea.y;
                                        } else {
                                            var relativeTo13: Entity = frontArea.relativeTo;
                                            value24 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + frontArea.y;
                                        }
                                    }
                                    value2 = value24 < (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 + o1.hei * 0.5 + frontArea.heiPx * 0.5;
                                } else {
                                    value2 = false;
                                }
                            }
                        } else {
                            if (frontArea.isCircle) {
                                var value25: Float;
                                if (frontArea.relativeTo == null) {
                                    value25 = frontArea.x;
                                } else {
                                    var relativeTo14: Entity = frontArea.relativeTo;
                                    value25 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + frontArea.x * frontArea.relativeTo.dir;
                                }
                                var value26: Float;
                                if (frontArea.relativeTo == null) {
                                    value26 = frontArea.y;
                                } else {
                                    if (frontArea.relativeTo.affects[0].length > 0) {
                                        var relativeTo15: Entity = frontArea.relativeTo;
                                        value26 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - frontArea.relativeTo.hei * 0.5 + frontArea.y;
                                    } else {
                                        var relativeTo16: Entity = frontArea.relativeTo;
                                        value26 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + frontArea.y;
                                    }
                                }
                                var value27: Float = (o1.cx + o1.xr) * 24.0;
                                var value28: Float = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5;
                                value2 = (value25 - value27) * (value25 - value27) + (value26 - value28) * (value26 - value28) <= (frontArea.widPx / 24.0 * 24.0 * 0.5 + o1.radius) * (frontArea.widPx / 24.0 * 24.0 * 0.5 + o1.radius);
                            } else {
                                var value29: Float;
                                if (frontArea.relativeTo == null) {
                                    value29 = frontArea.x;
                                } else {
                                    var relativeTo17: Entity = frontArea.relativeTo;
                                    value29 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + frontArea.x * frontArea.relativeTo.dir;
                                }
                                var flag6: Bool;
                                if ((o1.cx + o1.xr) * 24.0 >= value29 - frontArea.widPx * 0.5 - o1.radius * 0.75) {
                                    var value30: Float;
                                    if (frontArea.relativeTo == null) {
                                        value30 = frontArea.x;
                                    } else {
                                        var relativeTo18: Entity = frontArea.relativeTo;
                                        value30 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + frontArea.x * frontArea.relativeTo.dir;
                                    }
                                    flag6 = (o1.cx + o1.xr) * 24.0 < value30 + frontArea.widPx * 0.5 + o1.radius * 0.75;
                                } else {
                                    flag6 = false;
                                }
                                var flag7: Bool;
                                if (flag6) {
                                    var value31: Float;
                                    if (frontArea.relativeTo == null) {
                                        value31 = frontArea.y;
                                    } else {
                                        if (frontArea.relativeTo.affects[0].length > 0) {
                                            var relativeTo19: Entity = frontArea.relativeTo;
                                            value31 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - frontArea.relativeTo.hei * 0.5 + frontArea.y;
                                        } else {
                                            var relativeTo20: Entity = frontArea.relativeTo;
                                            value31 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + frontArea.y;
                                        }
                                    }
                                    flag7 = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 >= value31 - frontArea.heiPx * 0.5 - o1.radius * 0.75;
                                } else {
                                    flag7 = false;
                                }
                                if (flag7) {
                                    var value32: Float;
                                    if (frontArea.relativeTo == null) {
                                        value32 = frontArea.y;
                                    } else {
                                        if (frontArea.relativeTo.affects[0].length > 0) {
                                            var relativeTo21: Entity = frontArea.relativeTo;
                                            value32 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - frontArea.relativeTo.hei * 0.5 + frontArea.y;
                                        } else {
                                            var relativeTo22: Entity = frontArea.relativeTo;
                                            value32 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + frontArea.y;
                                        }
                                    }
                                    value2 = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 < value32 + frontArea.heiPx * 0.5 + o1.radius * 0.75;
                                } else {
                                    value2 = false;
                                }
                            }
                        }
                    }
                } else {
                    value2 = false;
                }
                if (value2) {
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
                var life: Int = this.life;
                if (life > 0 && !this.destroyed) {
                    var n: Int = (dir2 > 0.0 ? 1 : -1);
                    var value33: Float = 0.5 + (this.dx + this.bdx + (dir2 < 0.0 ? -dir2 : dir2)) * 5.0;
                    var value34: Float;
                    if (this.get_pf() == null) {
                        value34 = 0.0;
                    } else {
                        var value35: Float = this.cx + this.xr;
                        var left: Int;
                        if (n == -1) {
                            left = this.get_pf().left;
                        } else {
                            var pf: Platform = this.get_pf();
                            left = pf.left + pf.wid - 1 + 1;
                        }
                        var value36: Float = value35 - left;
                        value34 = (value36 < 0.0 ? -value36 : value36);
                    }
                    if (value33 < value34) {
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
            var speed4: Float = 0.5 * this.hookAttack.getCastSpeed();
            if (!anim.destroyed && anim.stack.length > 0) {
                anim.stack[anim.stack.length - 1].speed = speed4;
            }
            announced1 = false;
            if (this.delayedVolte != null) {
                this.onDelayedVolteCancel();
                this.delayedVolte = null;
            }
            return;
        };
        this.hookAttack.dynOnCharging = (announced) -> {
            var framesToSec2: Float;
            var flag: Bool;
            var announced4: Bool = announced1;
            if (!announced4) {
                var hookAttack: OldSkill = this.hookAttack;
                if (hookAttack.chargeF > 0.0) {
                    framesToSec2 = hookAttack.framesToSec(hookAttack.chargeF);
                } else {
                    framesToSec2 = 0.0;
                }
                flag = framesToSec2 <= 0.32;
            } else {
                flag = false;
            }
            if (flag) {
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
            var nemesisTarget: Entity;
            var dir2: Int;
            var dir3: Int;
            var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf1.power, this.brutalityTier);
            var nemesisTarget2: Entity = this.nemesisTarget;
            var ang: Float = (nemesisTarget2 == null ? 0.0 : Math.atan2((nemesisTarget2.cy + nemesisTarget2.yr) * 24.0 - nemesisTarget2.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), (nemesisTarget2.cx + nemesisTarget2.xr) * 24.0 - (this.cx + this.xr) * 24.0));
            if (!this.isFacing(this.nemesisTarget)) {
                ang = (this.dir == 1 ? 0.0 : 3.14);
            } else {
                if (ang > 0.0) {
                    nemesisTarget = this.nemesisTarget;
                    var dir = nemesisTarget == null ? this.dir : ((this.cx + this.xr) * 24.0 > (nemesisTarget.cx + nemesisTarget.xr) * 24.0 ? -1 : 1);
                    ang = (dir == 1 ? 0.0 : 3.14);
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
            var inlineL113: String = GetText.inlineL113(Lang.t, "Viens par ici, toi !", null);
            var life: Int = this.life;
            if (life > 0 && !this.destroyed) {
                this.say(inlineL113, null, null, null);
                if (this.lastSay != null) {
                    cd2 = this.cd;
                    cd3 = this.cd;
                    get2 = this.cd.fastCheck.get(226492416);
                    var frames2: Float;
                    if (get2 == null) {
                        frames2 = 0.0;
                    } else {
                        frames2 = get2.frames;
                    }
                    var frames3: Float = Math.ffloor(frames2 / this.cd.baseFps * 0.7 * cd3.baseFps * 1000.0) / 1000.0;
                    get3 = cd2.fastCheck.get(226492416);
                    if (get3 != null && frames3 < get3.frames && false) {} else {
                        if (frames3 <= 0.0 && get3 != null) {
                            if (get3 != null) {
                                cd2.cdList.remove(get3);
                                get3.frames = 0.0;
                                cd2.fastCheck.remove(get3.k);
                            }
                        } else {
                            if (get3 != null) {
                                get3.frames = frames3;
                            } else {
                                cdInst = new tool.Cooldown.ToolCdInst(226492416, frames3);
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
            var framesToSec2: Float;
            var flag: Bool;
            var announced4: Bool = announced2;
            if (!announced4) {
                var bigFrontAttk: OldSkill = this.bigFrontAttk;
                if (bigFrontAttk.chargeF > 0.0) {
                    framesToSec2 = bigFrontAttk.framesToSec(bigFrontAttk.chargeF);
                } else {
                    framesToSec2 = 0.0;
                }
                flag = framesToSec2 <= 0.32;
            } else {
                flag = false;
            }
            if (flag) {
                announced2 = true;
                this._level.fx.attackAnnounce(this);
            }
            return;
        };
        this.bigFrontAttk.dynOnAttackAnim = function() {
            this.spr.get_anim().play("atkA", null, null);
            var fx2: Fx = this._level.fx;
            var dir4: Float = (this.cx + this.xr) * 24.0 + this.dir * 22;
            var speed4: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
            var arg0BigFrontAttk: OldSkill = this.bigFrontAttk;
            var framesToSec4: Float;
            if (arg0BigFrontAttk.chargeF > 0.0) {
                framesToSec4 = arg0BigFrontAttk.framesToSec(arg0BigFrontAttk.chargeF);
            } else {
                framesToSec4 = 0.0;
            }
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            fx2.chargeStarFree(dir4, speed4 - 72.0, framesToSec4, cast(this._infos.glowInnerColor, Int));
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
            var speed5: Float = 0.5 * this.bigFrontAttk.getCastSpeed();
            if (!anim.destroyed && anim.stack.length > 0) {
                anim.stack[anim.stack.length - 1].speed = speed5;
            }
            if (this._team == null) {
                o = null;
            } else {
                var team2: tool.Team = this._team;
                o = team2.opponentsIterator.reset(team2);
            }
            while (o.hasNext()) {
                var o1=o.next();
                var flag8: Bool;
                if (o1.life > 0) {
                    var frontArea: tool.Area = this.frontArea;
                    if(o1.life<=0 || o1.destroyed){flag8=false;}else{
                        if (o1.useRectHitbox) {
                            if (frontArea.isCircle) {
                                var value17: Float;
                                if (frontArea.relativeTo == null) {
                                    value17 = frontArea.x;
                                } else {
                                    var relativeTo2: Entity = frontArea.relativeTo;
                                    value17 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + frontArea.x * frontArea.relativeTo.dir;
                                }
                                var flag2: Bool;
                                if (value17 >= (o1.cx + o1.xr) * 24.0 - o1.radius - frontArea.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                    var value18: Float;
                                    if (frontArea.relativeTo == null) {
                                        value18 = frontArea.x;
                                    } else {
                                        var relativeTo3: Entity = frontArea.relativeTo;
                                        value18 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + frontArea.x * frontArea.relativeTo.dir;
                                    }
                                    flag2 = value18 < (o1.cx + o1.xr) * 24.0 + o1.radius + frontArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    flag2 = false;
                                }
                                var flag3: Bool;
                                if (flag2) {
                                    var value19: Float;
                                    if (frontArea.relativeTo == null) {
                                        value19 = frontArea.y;
                                    } else {
                                        if (frontArea.relativeTo.affects[0].length > 0) {
                                            var relativeTo4: Entity = frontArea.relativeTo;
                                            value19 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - frontArea.relativeTo.hei * 0.5 + frontArea.y;
                                        } else {
                                            var relativeTo5: Entity = frontArea.relativeTo;
                                            value19 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + frontArea.y;
                                        }
                                    }
                                    flag3 = value19 >= (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 - o1.hei * 0.5 - frontArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    flag3 = false;
                                }
                                if (flag3) {
                                    var value20: Float;
                                    if (frontArea.relativeTo == null) {
                                        value20 = frontArea.y;
                                    } else {
                                        if (frontArea.relativeTo.affects[0].length > 0) {
                                            var relativeTo6: Entity = frontArea.relativeTo;
                                            value20 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - frontArea.relativeTo.hei * 0.5 + frontArea.y;
                                        } else {
                                            var relativeTo7: Entity = frontArea.relativeTo;
                                            value20 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + frontArea.y;
                                        }
                                    }
                                    flag8 = value20 < (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 + o1.hei * 0.5 + frontArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    flag8 = false;
                                }
                            } else {
                                var value21: Float;
                                if (frontArea.relativeTo == null) {
                                    value21 = frontArea.x;
                                } else {
                                    var relativeTo8: Entity = frontArea.relativeTo;
                                    value21 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + frontArea.x * frontArea.relativeTo.dir;
                                }
                                var flag4: Bool;
                                if (value21 >= (o1.cx + o1.xr) * 24.0 - o1.radius - frontArea.widPx * 0.5) {
                                    var value22: Float;
                                    if (frontArea.relativeTo == null) {
                                        value22 = frontArea.x;
                                    } else {
                                        var relativeTo9: Entity = frontArea.relativeTo;
                                        value22 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + frontArea.x * frontArea.relativeTo.dir;
                                    }
                                    flag4 = value22 < (o1.cx + o1.xr) * 24.0 + o1.radius + frontArea.widPx * 0.5;
                                } else {
                                    flag4 = false;
                                }
                                var flag5: Bool;
                                if (flag4) {
                                    var value23: Float;
                                    if (frontArea.relativeTo == null) {
                                        value23 = frontArea.y;
                                    } else {
                                        if (frontArea.relativeTo.affects[0].length > 0) {
                                            var relativeTo10: Entity = frontArea.relativeTo;
                                            value23 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - frontArea.relativeTo.hei * 0.5 + frontArea.y;
                                        } else {
                                            var relativeTo11: Entity = frontArea.relativeTo;
                                            value23 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + frontArea.y;
                                        }
                                    }
                                    flag5 = value23 >= (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 - o1.hei * 0.5 - frontArea.heiPx * 0.5;
                                } else {
                                    flag5 = false;
                                }
                                if (flag5) {
                                    var value24: Float;
                                    if (frontArea.relativeTo == null) {
                                        value24 = frontArea.y;
                                    } else {
                                        if (frontArea.relativeTo.affects[0].length > 0) {
                                            var relativeTo12: Entity = frontArea.relativeTo;
                                            value24 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - frontArea.relativeTo.hei * 0.5 + frontArea.y;
                                        } else {
                                            var relativeTo13: Entity = frontArea.relativeTo;
                                            value24 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + frontArea.y;
                                        }
                                    }
                                    flag8 = value24 < (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 + o1.hei * 0.5 + frontArea.heiPx * 0.5;
                                } else {
                                    flag8 = false;
                                }
                            }
                        } else {
                            if (frontArea.isCircle) {
                                var value25: Float;
                                if (frontArea.relativeTo == null) {
                                    value25 = frontArea.x;
                                } else {
                                    var relativeTo14: Entity = frontArea.relativeTo;
                                    value25 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + frontArea.x * frontArea.relativeTo.dir;
                                }
                                var value26: Float;
                                if (frontArea.relativeTo == null) {
                                    value26 = frontArea.y;
                                } else {
                                    if (frontArea.relativeTo.affects[0].length > 0) {
                                        var relativeTo15: Entity = frontArea.relativeTo;
                                        value26 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - frontArea.relativeTo.hei * 0.5 + frontArea.y;
                                    } else {
                                        var relativeTo16: Entity = frontArea.relativeTo;
                                        value26 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + frontArea.y;
                                    }
                                }
                                var value27: Float = (o1.cx + o1.xr) * 24.0;
                                var value28: Float = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5;
                                flag8 = (value25 - value27) * (value25 - value27) + (value26 - value28) * (value26 - value28) <= (frontArea.widPx / 24.0 * 24.0 * 0.5 + o1.radius) * (frontArea.widPx / 24.0 * 24.0 * 0.5 + o1.radius);
                            } else {
                                var value29: Float;
                                if (frontArea.relativeTo == null) {
                                    value29 = frontArea.x;
                                } else {
                                    var relativeTo17: Entity = frontArea.relativeTo;
                                    value29 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + frontArea.x * frontArea.relativeTo.dir;
                                }
                                var flag6: Bool;
                                if ((o1.cx + o1.xr) * 24.0 >= value29 - frontArea.widPx * 0.5 - o1.radius * 0.75) {
                                    var value30: Float;
                                    if (frontArea.relativeTo == null) {
                                        value30 = frontArea.x;
                                    } else {
                                        var relativeTo18: Entity = frontArea.relativeTo;
                                        value30 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + frontArea.x * frontArea.relativeTo.dir;
                                    }
                                    flag6 = (o1.cx + o1.xr) * 24.0 < value30 + frontArea.widPx * 0.5 + o1.radius * 0.75;
                                } else {
                                    flag6 = false;
                                }
                                var flag7: Bool;
                                if (flag6) {
                                    var value31: Float;
                                    if (frontArea.relativeTo == null) {
                                        value31 = frontArea.y;
                                    } else {
                                        if (frontArea.relativeTo.affects[0].length > 0) {
                                            var relativeTo19: Entity = frontArea.relativeTo;
                                            value31 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - frontArea.relativeTo.hei * 0.5 + frontArea.y;
                                        } else {
                                            var relativeTo20: Entity = frontArea.relativeTo;
                                            value31 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + frontArea.y;
                                        }
                                    }
                                    flag7 = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 >= value31 - frontArea.heiPx * 0.5 - o1.radius * 0.75;
                                } else {
                                    flag7 = false;
                                }
                                if (flag7) {
                                    var value32: Float;
                                    if (frontArea.relativeTo == null) {
                                        value32 = frontArea.y;
                                    } else {
                                        if (frontArea.relativeTo.affects[0].length > 0) {
                                            var relativeTo21: Entity = frontArea.relativeTo;
                                            value32 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - frontArea.relativeTo.hei * 0.5 + frontArea.y;
                                        } else {
                                            var relativeTo22: Entity = frontArea.relativeTo;
                                            value32 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + frontArea.y;
                                        }
                                    }
                                    flag8 = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 < value32 + frontArea.heiPx * 0.5 + o1.radius * 0.75;
                                } else {
                                    flag8 = false;
                                }
                            }
                        }
                    }
                } else {
                    flag8 = false;
                }
                if (flag8) {
                    var ad: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf2.power, this.brutalityTier);
                    o1.removeAllAffects(15);
                    tool.atk.AttackUtils.hit(ad, o1);
                    var dir5 = o1 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (o1.cx + o1.xr) * 24.0 ? -1 : 1);
                    var value37: Float = dir5 * 3;
                    o1.bump(value37, -((0.2 + Math.random() * 0.3) : Float), null);
                    this.setOutOfDanger();
                    if (this.hookAttack != null) {
                        this.hookAttack.startCooldown(null);
                    }
                }
            }
            if (ui.Console.ME.flags.exists("area")) {
                this._level.fx.debugArea(this.frontArea, null);
            }
            var adaptLockDuration: Float = this.adaptLockDuration(inf2.lockAiAfter);
            this.lockAiS(adaptLockDuration);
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
            var value38: Float;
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
                    var value39: Float = nemesisTarget2.cx + nemesisTarget2.xr;
                    value38 = nemesisTarget2.cy + nemesisTarget2.yr - 0.020833333333333332 * nemesisTarget2.hei;
                    var value40: Float = nextX + 0.5;var centerY=walkY2+0.5;
                    if (!(Math.sqrt((value39 - value40) * (value39 - value40) + (value38 - centerY) * (value38 - centerY)) < 8.0)) {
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
                var adaptLockDuration: Float = this.adaptLockDuration(inf3.lockAiAfter);
                this.lockAiS(adaptLockDuration);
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
            var dir4: Int = (-this.dir >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != dir4) {
                this.onDirChange(dir4);
            }
            @:bypassAccessor this.dir = dir4;
            distance=99.0;
            announced3 = false;
            while (true) {
                var distance2: Float = distance;
                var flag9: Bool;
                if (distance2 > 0.0 && this.get_pf() != null) {
                    var pf: Platform = this.get_pf();
                    var n2: Int = Std.int(this.cx + distance * this.dir);
                    var cy2: Int = this.cy;
                    flag9 = !(n2 >= pf.left && pf.left + pf.wid - 1 >= n2 && cy2 >= pf.walkY && pf.collY >= cy2);
                } else {
                    flag9 = false;
                }
                if (!flag9) {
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
        this.dashAttk.dynOnCharging = function(rtLiftedArg: Float): Void {
            this._level.fx.timeKeeperDash((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, distance * 24.0, this.dir, rtLiftedArg, 15637265);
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
            var centerFactorX: Null<Float> = 0.5;
            var centerFactorY: Null<Float> = 0.5;
            if (centerFactorY == null) {
                centerFactorY = 0.0;
            }
            if (centerFactorX == null) {
                centerFactorX = 0.0;
            }
            var hSprite: HSprite = new HSprite(Assets.gameElements, "shuriken", 0, null);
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
        var shuLaunch: HSprite = this.shuLaunch;
        var x: Float = this.px + (lp : tool.AnimationTrack.AnimationTrack).x(this.spr.frame) * this.dir;
        var y: Float = this.py + (lp : tool.AnimationTrack.AnimationTrack).y(this.spr.frame);
        shuLaunch.x = x;
        shuLaunch.y = y;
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
            var value: Float;
            value = (this.cx + this.xr) * 24.0;
            var value2: Float;
            value2 = Math.cos(ang);
            var value3: Float;
            value3 = value + value2 * (this.levelUpRadiusArea.widPx / 24.0 * 24.0 * 0.5);
            var value4: Float;
            value4 = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
            var value5: Float;
            value5 = Math.sin(ang);
            bs.setPosPixel(value3, value4 + value5 * (this.levelUpRadiusArea.widPx / 24.0 * 24.0 * 0.5));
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
        var nDashAttk: Int = this.nDashAttk;
        var roll: Int = (this.bossLevel >= 3 ? Std.random(2) : 0);
        this.curDashAttk = nDashAttk + roll;
        var nemesisTarget: Entity = this.nemesisTarget;
        var dir: Int = (nemesisTarget == null ? this.dir : ((nemesisTarget.cx + nemesisTarget.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
        var dir2: Int = (-dir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != dir2) {
            this.onDirChange(dir2);
        }
        @:bypassAccessor this.dir = dir2;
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
        var viewport: Viewport = this._level.viewport;
        var tw2: Tweenie = viewport.tw;
        tw2.create_(function(): Dynamic {
            return viewport.zoom;
        }, function(obj: Dynamic): Void {
            viewport.set_zoom(cast(obj, Float));
        }, null, 1.0, null, 500.0).update(viewport.updateSizes);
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
                var team: tool.Team;
                team = this._team;
                e = team.opponentsIterator.reset(team);
            }
            while (e.hasNext()) {
                var e1: Entity;
                e1 = e.next();
                var dashHitArea: tool.Area;
                dashHitArea = this.dashHitArea;
                var flag: Bool;
                if (e1.life > 0 && !e1.destroyed) {
                    if (e1.useRectHitbox) {
                        if (dashHitArea.isCircle) {
                            var value: Float;
                            if (dashHitArea.relativeTo == null) {
                                value = dashHitArea.x;
                            } else {
                                var relativeTo2: Entity;
                                relativeTo2 = dashHitArea.relativeTo;
                                value = (relativeTo2.cx + relativeTo2.xr) * 24.0 + dashHitArea.x * dashHitArea.relativeTo.dir;
                            }
                            var flag2: Bool;
                            if (value >= (e1.cx + e1.xr) * 24.0 - e1.radius - dashHitArea.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                var value2: Float;
                                if (dashHitArea.relativeTo == null) {
                                    value2 = dashHitArea.x;
                                } else {
                                    var relativeTo3: Entity;
                                    relativeTo3 = dashHitArea.relativeTo;
                                    value2 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + dashHitArea.x * dashHitArea.relativeTo.dir;
                                }
                                flag2 = value2 < (e1.cx + e1.xr) * 24.0 + e1.radius + dashHitArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                flag2 = false;
                            }
                            var flag3: Bool;
                            if (flag2) {
                                var value3: Float;
                                if (dashHitArea.relativeTo == null) {
                                    value3 = dashHitArea.y;
                                } else {
                                    if (dashHitArea.relativeTo.affects[0].length > 0) {
                                        var relativeTo4: Entity;
                                        relativeTo4 = dashHitArea.relativeTo;
                                        value3 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - dashHitArea.relativeTo.hei * 0.5 + dashHitArea.y;
                                    } else {
                                        var relativeTo5: Entity;
                                        relativeTo5 = dashHitArea.relativeTo;
                                        value3 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + dashHitArea.y;
                                    }
                                }
                                flag3 = value3 >= (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 - e1.hei * 0.5 - dashHitArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                flag3 = false;
                            }
                            if (flag3) {
                                var value4: Float;
                                if (dashHitArea.relativeTo == null) {
                                    value4 = dashHitArea.y;
                                } else {
                                    if (dashHitArea.relativeTo.affects[0].length > 0) {
                                        var relativeTo6: Entity;
                                        relativeTo6 = dashHitArea.relativeTo;
                                        value4 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - dashHitArea.relativeTo.hei * 0.5 + dashHitArea.y;
                                    } else {
                                        var relativeTo7: Entity;
                                        relativeTo7 = dashHitArea.relativeTo;
                                        value4 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + dashHitArea.y;
                                    }
                                }
                                flag = value4 < (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 + e1.hei * 0.5 + dashHitArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                flag = false;
                            }
                        } else {
                            var value5: Float;
                            if (dashHitArea.relativeTo == null) {
                                value5 = dashHitArea.x;
                            } else {
                                var relativeTo8: Entity;
                                relativeTo8 = dashHitArea.relativeTo;
                                value5 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + dashHitArea.x * dashHitArea.relativeTo.dir;
                            }
                            var flag4: Bool;
                            if (value5 >= (e1.cx + e1.xr) * 24.0 - e1.radius - dashHitArea.widPx * 0.5) {
                                var value6: Float;
                                if (dashHitArea.relativeTo == null) {
                                    value6 = dashHitArea.x;
                                } else {
                                    var relativeTo9: Entity;
                                    relativeTo9 = dashHitArea.relativeTo;
                                    value6 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + dashHitArea.x * dashHitArea.relativeTo.dir;
                                }
                                flag4 = value6 < (e1.cx + e1.xr) * 24.0 + e1.radius + dashHitArea.widPx * 0.5;
                            } else {
                                flag4 = false;
                            }
                            var flag5: Bool;
                            if (flag4) {
                                var value7: Float;
                                if (dashHitArea.relativeTo == null) {
                                    value7 = dashHitArea.y;
                                } else {
                                    if (dashHitArea.relativeTo.affects[0].length > 0) {
                                        var relativeTo10: Entity;
                                        relativeTo10 = dashHitArea.relativeTo;
                                        value7 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - dashHitArea.relativeTo.hei * 0.5 + dashHitArea.y;
                                    } else {
                                        var relativeTo11: Entity;
                                        relativeTo11 = dashHitArea.relativeTo;
                                        value7 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + dashHitArea.y;
                                    }
                                }
                                flag5 = value7 >= (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 - e1.hei * 0.5 - dashHitArea.heiPx * 0.5;
                            } else {
                                flag5 = false;
                            }
                            if (flag5) {
                                var value8: Float;
                                if (dashHitArea.relativeTo == null) {
                                    value8 = dashHitArea.y;
                                } else {
                                    if (dashHitArea.relativeTo.affects[0].length > 0) {
                                        var relativeTo12: Entity;
                                        relativeTo12 = dashHitArea.relativeTo;
                                        value8 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - dashHitArea.relativeTo.hei * 0.5 + dashHitArea.y;
                                    } else {
                                        var relativeTo13: Entity;
                                        relativeTo13 = dashHitArea.relativeTo;
                                        value8 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + dashHitArea.y;
                                    }
                                }
                                flag = value8 < (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 + e1.hei * 0.5 + dashHitArea.heiPx * 0.5;
                            } else {
                                flag = false;
                            }
                        }
                    } else {
                        if (dashHitArea.isCircle) {
                            var value9: Float;
                            if (dashHitArea.relativeTo == null) {
                                value9 = dashHitArea.x;
                            } else {
                                var relativeTo14: Entity;
                                relativeTo14 = dashHitArea.relativeTo;
                                value9 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + dashHitArea.x * dashHitArea.relativeTo.dir;
                            }
                            var value10: Float;
                            if (dashHitArea.relativeTo == null) {
                                value10 = dashHitArea.y;
                            } else {
                                if (dashHitArea.relativeTo.affects[0].length > 0) {
                                    var relativeTo15: Entity;
                                    relativeTo15 = dashHitArea.relativeTo;
                                    value10 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - dashHitArea.relativeTo.hei * 0.5 + dashHitArea.y;
                                } else {
                                    var relativeTo16: Entity;
                                    relativeTo16 = dashHitArea.relativeTo;
                                    value10 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + dashHitArea.y;
                                }
                            }
                            var value11: Float;
                            value11 = (e1.cx + e1.xr) * 24.0;
                            var value12: Float;
                            value12 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5;
                            flag = (value9 - value11) * (value9 - value11) + (value10 - value12) * (value10 - value12) <= (dashHitArea.widPx / 24.0 * 24.0 * 0.5 + e1.radius) * (dashHitArea.widPx / 24.0 * 24.0 * 0.5 + e1.radius);
                        } else {
                            var value13: Float;
                            if (dashHitArea.relativeTo == null) {
                                value13 = dashHitArea.x;
                            } else {
                                var relativeTo17: Entity;
                                relativeTo17 = dashHitArea.relativeTo;
                                value13 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + dashHitArea.x * dashHitArea.relativeTo.dir;
                            }
                            var flag6: Bool;
                            if ((e1.cx + e1.xr) * 24.0 >= value13 - dashHitArea.widPx * 0.5 - e1.radius * 0.75) {
                                var value14: Float;
                                if (dashHitArea.relativeTo == null) {
                                    value14 = dashHitArea.x;
                                } else {
                                    var relativeTo18: Entity;
                                    relativeTo18 = dashHitArea.relativeTo;
                                    value14 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + dashHitArea.x * dashHitArea.relativeTo.dir;
                                }
                                flag6 = (e1.cx + e1.xr) * 24.0 < value14 + dashHitArea.widPx * 0.5 + e1.radius * 0.75;
                            } else {
                                flag6 = false;
                            }
                            var flag7: Bool;
                            if (flag6) {
                                var value15: Float;
                                if (dashHitArea.relativeTo == null) {
                                    value15 = dashHitArea.y;
                                } else {
                                    if (dashHitArea.relativeTo.affects[0].length > 0) {
                                        var relativeTo19: Entity;
                                        relativeTo19 = dashHitArea.relativeTo;
                                        value15 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - dashHitArea.relativeTo.hei * 0.5 + dashHitArea.y;
                                    } else {
                                        var relativeTo20: Entity;
                                        relativeTo20 = dashHitArea.relativeTo;
                                        value15 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + dashHitArea.y;
                                    }
                                }
                                flag7 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 >= value15 - dashHitArea.heiPx * 0.5 - e1.radius * 0.75;
                            } else {
                                flag7 = false;
                            }
                            if (flag7) {
                                var value16: Float;
                                if (dashHitArea.relativeTo == null) {
                                    value16 = dashHitArea.y;
                                } else {
                                    if (dashHitArea.relativeTo.affects[0].length > 0) {
                                        var relativeTo21: Entity;
                                        relativeTo21 = dashHitArea.relativeTo;
                                        value16 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - dashHitArea.relativeTo.hei * 0.5 + dashHitArea.y;
                                    } else {
                                        var relativeTo22: Entity;
                                        relativeTo22 = dashHitArea.relativeTo;
                                        value16 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + dashHitArea.y;
                                    }
                                }
                                flag = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 < value16 + dashHitArea.heiPx * 0.5 + e1.radius * 0.75;
                            } else {
                                flag = false;
                            }
                        }
                    }
                } else {
                    flag = false;
                }
                if (flag) {
                    if (e1.affects[3].length <= 0 && !e1.cd.fastCheck.exists(1772093440 | (this.__uid & 2097151))) {
                        var cd: tool.Cooldown;
                        var n: Int;
                        var atk: tool.atk.AttackData;
                        if (this.dir == 1) {
                            var value17: Float = (e1.spr != null ? e1.spr.x : (e1.cx + e1.xr) * 24.0);
                            var value18: Float = (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0);
                            if (value18 + this.dir * 5 < value17) {
                                cd = e1.cd;
                                n = 1772093440 | (this.__uid & 2097151);
                                cd._setF(n, 0.5 * e1.cd.baseFps, false);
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
                            var value19: Float = (e1.spr != null ? e1.spr.x : (e1.cx + e1.xr) * 24.0);
                            var value20: Float = (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0);
                            if (value19 < value20 + this.dir * 5) {
                                cd = e1.cd;
                                n = 1772093440 | (this.__uid & 2097151);
                                cd._setF(n, 0.5 * e1.cd.baseFps, false);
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
                var value: Float;
                if (aTarget5 == null) {
                    value = 99999.0;
                } else {
                    var value2: Float;
                    if (aTarget5 == null) {
                        value2 = 99999.0;
                    } else {
                        var roundtripScale:Float = 0.020833333333333332;
                        var value3: Float;
                        value3 = this.cx + this.xr - (aTarget5.cx + aTarget5.xr);
                        var value4: Float;
                        value4 = this.cy + this.yr - roundtripScale * this.hei - (aTarget5.cy + aTarget5.yr - roundtripScale * aTarget5.hei);
                        value2 = value3 * value3 + value4 * value4;
                    }
                    value = Math.sqrt(value2);
                }
                if (value < this.midRangeMax && !this.move.hasTarget()) {
                    var aTarget2: Entity;
                    aTarget2 = this.aTarget;
                    var move: tool.AutoMove;
                    move = this.move;
                    if (!move.goto(this.cx + 3 * -((aTarget2 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget2.cx + aTarget2.xr) * 24.0 ? -1 : 1))), this.cy)) {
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
                    var value5: Float;
                    if (aTarget6 == null) {
                        value5 = 99999.0;
                    } else {
                        var value6: Float;
                        if (aTarget6 == null) {
                            value6 = 99999.0;
                        } else {
                            var roundtripScale:Float = 0.020833333333333332;
                            var value7: Float;
                            value7 = this.cx + this.xr - (aTarget6.cx + aTarget6.xr);
                            var value8: Float;
                            value8 = this.cy + this.yr - roundtripScale * this.hei - (aTarget6.cy + aTarget6.yr - roundtripScale * aTarget6.hei);
                            value6 = value7 * value7 + value8 * value8;
                        }
                        value5 = Math.sqrt(value6);
                    }
                    if (value5 > 3.0) {
                        this.move.goto(this.aTarget.cx, this.cy);
                    } else {
                        this.move.stop();
                        super.lookAtDelayed(this.aTarget);
                    }
                }
            }
        }
        var flag: Bool;
        flag = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
        if (flag && !super.aiLocked() && this.aTarget != null && this.aTarget.life > 0 && !super.hasSkillCharging() && !this.circleShurikenAreVisible() && !this.isDashing && !this.cd.fastCheck.exists(1761607680) && !this.cd.fastCheck.exists(1774190592)) {
            var flag2: Bool;
            if (!(this.smokeBombAttk != null && this.smokeBombAttk.isReady())) {
                flag2 = false;
            } else if (!super.moveBlocked() && this.isInDanger) {
                var nemesisTarget: Entity;
                nemesisTarget = this.nemesisTarget;
                var value9: Float;
                if (nemesisTarget == null) {
                    value9 = 99999.0;
                } else {
                    var value10: Float;
                    if (nemesisTarget == null) {
                        value10 = 99999.0;
                    } else {
                        var roundtripScale:Float = 0.020833333333333332;
                        var value11: Float;
                        value11 = this.cx + this.xr - (nemesisTarget.cx + nemesisTarget.xr);
                        var value12: Float;
                        value12 = this.cy + this.yr - roundtripScale * this.hei - (nemesisTarget.cy + nemesisTarget.yr - roundtripScale * nemesisTarget.hei);
                        value10 = value11 * value11 + value12 * value12;
                    }
                    value9 = Math.sqrt(value10);
                }
                flag2 = value9 < this.shortRangeMax;
            } else {
                flag2 = false;
            }
            if (flag2) {
                this.smokeBombAttk.prepare(null);
            } else {
                var aTarget7: Entity;
                aTarget7 = this.aTarget;
                var dir2: Int;
                dir2 = this.dir;
                var dir: Int = (aTarget7 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget7.cx + aTarget7.xr) * 24.0 ? -1 : 1));
                if (dir2 == dir) {
                    var aTarget8: Entity;
                    aTarget8 = this.aTarget;
                    var value13: Float;
                    if (aTarget8 == null) {
                        value13 = 99999.0;
                    } else {
                        var value14: Float;
                        if (aTarget8 == null) {
                            value14 = 99999.0;
                        } else {
                            var roundtripScale:Float = 0.020833333333333332;
                            var value15: Float;
                            value15 = this.cx + this.xr - (aTarget8.cx + aTarget8.xr);
                            var value16: Float;
                            value16 = this.cy + this.yr - roundtripScale * this.hei - (aTarget8.cy + aTarget8.yr - roundtripScale * aTarget8.hei);
                            value14 = value15 * value15 + value16 * value16;
                        }
                        value13 = Math.sqrt(value14);
                    }
                    var flag3: Bool;
                    if (value13 >= this.midRangeMin) {
                        var aTarget9: Entity;
                        aTarget9 = this.aTarget;
                        var value17: Float;
                        if (aTarget9 == null) {
                            value17 = 99999.0;
                        } else {
                            var value18: Float;
                            if (aTarget9 == null) {
                                value18 = 99999.0;
                            } else {
                                var roundtripScale:Float = 0.020833333333333332;
                                var value19: Float;
                                value19 = this.cx + this.xr - (aTarget9.cx + aTarget9.xr);
                                var value20: Float;
                                value20 = this.cy + this.yr - roundtripScale * this.hei - (aTarget9.cy + aTarget9.yr - roundtripScale * aTarget9.hei);
                                value18 = value19 * value19 + value20 * value20;
                            }
                            value17 = Math.sqrt(value18);
                        }
                        flag3 = value17 < this.rangeHook;
                    } else {
                        flag3 = false;
                    }
                    var flag4: Bool;
                    if ((flag3) && (this.hookAttack != null && this.hookAttack.isReady())) {
                        var aTarget10: Entity;
                        aTarget10 = this.aTarget;
                        var value21: Float = (aTarget10 == null ? 0.0 : Math.atan2((aTarget10.cy + aTarget10.yr) * 24.0 - aTarget10.hei * 0.5 - this.get_shootY(), (aTarget10.cx + aTarget10.xr) * 24.0 - this.get_shootX()));
                        var aTarget3: Entity;
                        aTarget3 = this.aTarget;
                        var dir6: Int = (aTarget3 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget3.cx + aTarget3.xr) * 24.0 ? -1 : 1));
                        var value22: Float;
                        value22 = (dir6 == 1 ? 0.0 : 3.14);
                        var value23: Float;
                        value23 = value21;
                        while (value23 < -3.141592653589793) {
                            value23 += 6.283185307179586;
                        }
                        while (value23 > 3.141592653589793) {
                            value23 -= 6.283185307179586;
                        }
                        var value24: Float;
                        value24 = value22;
                        while (value24 < -3.141592653589793) {
                            value24 += 6.283185307179586;
                        }
                        while (value24 > 3.141592653589793) {
                            value24 -= 6.283185307179586;
                        }
                        var value25: Float;
                        value25 = value23 - value24;
                        while (value25 < -3.141592653589793) {
                            value25 += 6.283185307179586;
                        }
                        while (value25 > 3.141592653589793) {
                            value25 -= 6.283185307179586;
                        }
                        var value26: Float;
                        value26 = (value25 < 0.0 ? -value25 : value25);
                        var flag5: Bool;
                        if (super.moveBlocked()) {
                            var aTarget4: Entity;
                            aTarget4 = this.aTarget;
                            var dir3: Int;
                            dir3 = this.dir;
                            var dir7: Int = (aTarget4 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget4.cx + aTarget4.xr) * 24.0 ? -1 : 1));
                            flag5 = dir3 == dir7;
                        } else {
                            flag5 = true;
                        }
                        flag4 = flag5 && value26 < 0.785;
                    } else {
                        flag4 = false;
                    }
                    if (flag4) {
                        this.hookAttack.prepare(null);
                    } else {
                        var flag6: Bool;
                        if (this.dashAttk != null && this.dashAttk.isReady()) {
                            var flag7: Bool;
                            if (super.get_pf() != null && this.aTarget.get_pf() == super.get_pf() && this.aTarget.cx - super.get_pf().left >= 2) {
                                var pf: Platform;
                                pf = super.get_pf();
                                flag7 = pf.left + pf.wid - 1 - this.aTarget.cx < 2;
                            } else {
                                flag7 = true;
                            }
                            if ((flag7) || (!(!super.moveBlocked()))) {
                                flag6 = false;
                            } else {
                                var aTarget11: Entity;
                                aTarget11 = this.aTarget;
                                var value27: Float;
                                if (aTarget11 == null) {
                                    value27 = 99999.0;
                                } else {
                                    var value28: Float;
                                    if (aTarget11 == null) {
                                        value28 = 99999.0;
                                    } else {
                                        var roundtripScale:Float = 0.020833333333333332;
                                        var value29: Float;
                                        value29 = this.cx + this.xr - (aTarget11.cx + aTarget11.xr);
                                        var value30: Float;
                                        value30 = this.cy + this.yr - roundtripScale * this.hei - (aTarget11.cy + aTarget11.yr - roundtripScale * aTarget11.hei);
                                        value28 = value29 * value29 + value30 * value30;
                                    }
                                    value27 = Math.sqrt(value28);
                                }
                                flag6 = value27 >= this.midRangeMax;
                            }
                        } else {
                            flag6 = false;
                        }
                        if (flag6) {
                            this.prepareDashAttk();
                        } else {
                            var aTarget12: Entity;
                            aTarget12 = this.aTarget;
                            var value31: Float;
                            if (aTarget12 == null) {
                                value31 = 99999.0;
                            } else {
                                var value32: Float;
                                if (aTarget12 == null) {
                                    value32 = 99999.0;
                                } else {
                                    var roundtripScale:Float = 0.020833333333333332;
                                    var value33: Float;
                                    value33 = this.cx + this.xr - (aTarget12.cx + aTarget12.xr);
                                    var value34: Float;
                                    value34 = this.cy + this.yr - roundtripScale * this.hei - (aTarget12.cy + aTarget12.yr - roundtripScale * aTarget12.hei);
                                    value32 = value33 * value33 + value34 * value34;
                                }
                                value31 = Math.sqrt(value32);
                            }
                            var flag8: Bool;
                            if ((this.shortRangeMax >= value31) && ((this.frontAttk != null && this.frontAttk.isReady()) && (!(this.isInDanger)))) {
                                var flag9: Bool;
                                if (super.moveBlocked()) {
                                    var aTarget13: Entity;
                                    aTarget13 = this.aTarget;
                                    var dir4: Int;
                                    dir4 = this.dir;
                                    var dir8: Int = (aTarget13 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget13.cx + aTarget13.xr) * 24.0 ? -1 : 1));
                                    flag9 = dir4 == dir8;
                                } else {
                                    flag9 = true;
                                }
                                var flag10: Bool;
                                if (flag9) {
                                    var frontArea: tool.Area;
                                    frontArea = this.frontArea;
                                    var aTarget14: Entity;
                                    aTarget14 = this.aTarget;
                                    if (aTarget14.life > 0 && !aTarget14.destroyed) {
                                        if (aTarget14.useRectHitbox) {
                                            if (frontArea.isCircle) {
                                                var value35: Float;
                                                if (frontArea.relativeTo == null) {
                                                    value35 = frontArea.x;
                                                } else {
                                                    var relativeTo2: Entity;
                                                    relativeTo2 = frontArea.relativeTo;
                                                    value35 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + frontArea.x * frontArea.relativeTo.dir;
                                                }
                                                var flag11: Bool;
                                                if (value35 >= (aTarget14.cx + aTarget14.xr) * 24.0 - aTarget14.radius - frontArea.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                                    var value36: Float;
                                                    if (frontArea.relativeTo == null) {
                                                        value36 = frontArea.x;
                                                    } else {
                                                        var relativeTo3: Entity;
                                                        relativeTo3 = frontArea.relativeTo;
                                                        value36 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + frontArea.x * frontArea.relativeTo.dir;
                                                    }
                                                    flag11 = value36 < (aTarget14.cx + aTarget14.xr) * 24.0 + aTarget14.radius + frontArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                                } else {
                                                    flag11 = false;
                                                }
                                                var flag12: Bool;
                                                if (flag11) {
                                                    var value37: Float;
                                                    if (frontArea.relativeTo == null) {
                                                        value37 = frontArea.y;
                                                    } else {
                                                        if (frontArea.relativeTo.affects[0].length > 0) {
                                                            var relativeTo4: Entity;
                                                            relativeTo4 = frontArea.relativeTo;
                                                            value37 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - frontArea.relativeTo.hei * 0.5 + frontArea.y;
                                                        } else {
                                                            var relativeTo5: Entity;
                                                            relativeTo5 = frontArea.relativeTo;
                                                            value37 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + frontArea.y;
                                                        }
                                                    }
                                                    flag12 = value37 >= (aTarget14.cy + aTarget14.yr) * 24.0 - aTarget14.hei * 0.5 - aTarget14.hei * 0.5 - frontArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                                } else {
                                                    flag12 = false;
                                                }
                                                if (flag12) {
                                                    var value38: Float;
                                                    if (frontArea.relativeTo == null) {
                                                        value38 = frontArea.y;
                                                    } else {
                                                        if (frontArea.relativeTo.affects[0].length > 0) {
                                                            var relativeTo6: Entity;
                                                            relativeTo6 = frontArea.relativeTo;
                                                            value38 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - frontArea.relativeTo.hei * 0.5 + frontArea.y;
                                                        } else {
                                                            var relativeTo7: Entity;
                                                            relativeTo7 = frontArea.relativeTo;
                                                            value38 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + frontArea.y;
                                                        }
                                                    }
                                                    flag10 = value38 < (aTarget14.cy + aTarget14.yr) * 24.0 - aTarget14.hei * 0.5 + aTarget14.hei * 0.5 + frontArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                                } else {
                                                    flag10 = false;
                                                }
                                            } else {
                                                var value39: Float;
                                                if (frontArea.relativeTo == null) {
                                                    value39 = frontArea.x;
                                                } else {
                                                    var relativeTo8: Entity;
                                                    relativeTo8 = frontArea.relativeTo;
                                                    value39 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + frontArea.x * frontArea.relativeTo.dir;
                                                }
                                                var flag13: Bool;
                                                if (value39 >= (aTarget14.cx + aTarget14.xr) * 24.0 - aTarget14.radius - frontArea.widPx * 0.5) {
                                                    var value40: Float;
                                                    if (frontArea.relativeTo == null) {
                                                        value40 = frontArea.x;
                                                    } else {
                                                        var relativeTo9: Entity;
                                                        relativeTo9 = frontArea.relativeTo;
                                                        value40 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + frontArea.x * frontArea.relativeTo.dir;
                                                    }
                                                    flag13 = value40 < (aTarget14.cx + aTarget14.xr) * 24.0 + aTarget14.radius + frontArea.widPx * 0.5;
                                                } else {
                                                    flag13 = false;
                                                }
                                                var flag14: Bool;
                                                if (flag13) {
                                                    var value41: Float;
                                                    if (frontArea.relativeTo == null) {
                                                        value41 = frontArea.y;
                                                    } else {
                                                        if (frontArea.relativeTo.affects[0].length > 0) {
                                                            var relativeTo10: Entity;
                                                            relativeTo10 = frontArea.relativeTo;
                                                            value41 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - frontArea.relativeTo.hei * 0.5 + frontArea.y;
                                                        } else {
                                                            var relativeTo11: Entity;
                                                            relativeTo11 = frontArea.relativeTo;
                                                            value41 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + frontArea.y;
                                                        }
                                                    }
                                                    flag14 = value41 >= (aTarget14.cy + aTarget14.yr) * 24.0 - aTarget14.hei * 0.5 - aTarget14.hei * 0.5 - frontArea.heiPx * 0.5;
                                                } else {
                                                    flag14 = false;
                                                }
                                                if (flag14) {
                                                    var value42: Float;
                                                    if (frontArea.relativeTo == null) {
                                                        value42 = frontArea.y;
                                                    } else {
                                                        if (frontArea.relativeTo.affects[0].length > 0) {
                                                            var relativeTo12: Entity;
                                                            relativeTo12 = frontArea.relativeTo;
                                                            value42 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - frontArea.relativeTo.hei * 0.5 + frontArea.y;
                                                        } else {
                                                            var relativeTo13: Entity;
                                                            relativeTo13 = frontArea.relativeTo;
                                                            value42 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + frontArea.y;
                                                        }
                                                    }
                                                    flag10 = value42 < (aTarget14.cy + aTarget14.yr) * 24.0 - aTarget14.hei * 0.5 + aTarget14.hei * 0.5 + frontArea.heiPx * 0.5;
                                                } else {
                                                    flag10 = false;
                                                }
                                            }
                                        } else {
                                            if (frontArea.isCircle) {
                                                var value43: Float;
                                                if (frontArea.relativeTo == null) {
                                                    value43 = frontArea.x;
                                                } else {
                                                    var relativeTo14: Entity;
                                                    relativeTo14 = frontArea.relativeTo;
                                                    value43 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + frontArea.x * frontArea.relativeTo.dir;
                                                }
                                                var value44: Float;
                                                if (frontArea.relativeTo == null) {
                                                    value44 = frontArea.y;
                                                } else {
                                                    if (frontArea.relativeTo.affects[0].length > 0) {
                                                        var relativeTo15: Entity;
                                                        relativeTo15 = frontArea.relativeTo;
                                                        value44 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - frontArea.relativeTo.hei * 0.5 + frontArea.y;
                                                    } else {
                                                        var relativeTo16: Entity;
                                                        relativeTo16 = frontArea.relativeTo;
                                                        value44 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + frontArea.y;
                                                    }
                                                }
                                                var value45: Float;
                                                value45 = (aTarget14.cx + aTarget14.xr) * 24.0;
                                                var value46: Float;
                                                value46 = (aTarget14.cy + aTarget14.yr) * 24.0 - aTarget14.hei * 0.5;
                                                flag10 = (value43 - value45) * (value43 - value45) + (value44 - value46) * (value44 - value46) <= (frontArea.widPx / 24.0 * 24.0 * 0.5 + aTarget14.radius) * (frontArea.widPx / 24.0 * 24.0 * 0.5 + aTarget14.radius);
                                            } else {
                                                var value47: Float;
                                                if (frontArea.relativeTo == null) {
                                                    value47 = frontArea.x;
                                                } else {
                                                    var relativeTo17: Entity;
                                                    relativeTo17 = frontArea.relativeTo;
                                                    value47 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + frontArea.x * frontArea.relativeTo.dir;
                                                }
                                                var flag15: Bool;
                                                if ((aTarget14.cx + aTarget14.xr) * 24.0 >= value47 - frontArea.widPx * 0.5 - aTarget14.radius * 0.75) {
                                                    var value48: Float;
                                                    if (frontArea.relativeTo == null) {
                                                        value48 = frontArea.x;
                                                    } else {
                                                        var relativeTo18: Entity;
                                                        relativeTo18 = frontArea.relativeTo;
                                                        value48 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + frontArea.x * frontArea.relativeTo.dir;
                                                    }
                                                    flag15 = (aTarget14.cx + aTarget14.xr) * 24.0 < value48 + frontArea.widPx * 0.5 + aTarget14.radius * 0.75;
                                                } else {
                                                    flag15 = false;
                                                }
                                                var flag16: Bool;
                                                if (flag15) {
                                                    var value49: Float;
                                                    if (frontArea.relativeTo == null) {
                                                        value49 = frontArea.y;
                                                    } else {
                                                        if (frontArea.relativeTo.affects[0].length > 0) {
                                                            var relativeTo19: Entity;
                                                            relativeTo19 = frontArea.relativeTo;
                                                            value49 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - frontArea.relativeTo.hei * 0.5 + frontArea.y;
                                                        } else {
                                                            var relativeTo20: Entity;
                                                            relativeTo20 = frontArea.relativeTo;
                                                            value49 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + frontArea.y;
                                                        }
                                                    }
                                                    flag16 = (aTarget14.cy + aTarget14.yr) * 24.0 - aTarget14.hei * 0.5 >= value49 - frontArea.heiPx * 0.5 - aTarget14.radius * 0.75;
                                                } else {
                                                    flag16 = false;
                                                }
                                                if (flag16) {
                                                    var value50: Float;
                                                    if (frontArea.relativeTo == null) {
                                                        value50 = frontArea.y;
                                                    } else {
                                                        if (frontArea.relativeTo.affects[0].length > 0) {
                                                            var relativeTo21: Entity;
                                                            relativeTo21 = frontArea.relativeTo;
                                                            value50 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - frontArea.relativeTo.hei * 0.5 + frontArea.y;
                                                        } else {
                                                            var relativeTo22: Entity;
                                                            relativeTo22 = frontArea.relativeTo;
                                                            value50 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + frontArea.y;
                                                        }
                                                    }
                                                    flag10 = (aTarget14.cy + aTarget14.yr) * 24.0 - aTarget14.hei * 0.5 < value50 + frontArea.heiPx * 0.5 + aTarget14.radius * 0.75;
                                                } else {
                                                    flag10 = false;
                                                }
                                            }
                                        }
                                    } else {
                                        flag10 = false;
                                    }
                                } else {
                                    flag10 = false;
                                }
                                flag8 = flag10 && super.get_pf() == this.aTarget.get_pf();
                            } else {
                                flag8 = false;
                            }
                            if (flag8) {
                                this.prepareFrontAttk();
                            } else {
                                var flag17: Bool;
                                if (this.shurikenShootAttk != null && this.shurikenShootAttk.isReady()) {
                                    var flag18: Bool;
                                    if (super.moveBlocked()) {
                                        var aTarget15: Entity;
                                        aTarget15 = this.aTarget;
                                        var dir5: Int;
                                        dir5 = this.dir;
                                        var dir9: Int = (aTarget15 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget15.cx + aTarget15.xr) * 24.0 ? -1 : 1));
                                        flag18 = dir5 == dir9;
                                    } else {
                                        flag18 = true;
                                    }
                                    if (flag18) {
                                        var aTarget16: Entity;
                                        aTarget16 = this.aTarget;
                                        var value51: Float;
                                        if (aTarget16 == null) {
                                            value51 = 99999.0;
                                        } else {
                                            var value52: Float;
                                            if (aTarget16 == null) {
                                                value52 = 99999.0;
                                            } else {
                                                var roundtripScale:Float = 0.020833333333333332;
                                                var value53: Float;
                                                value53 = this.cx + this.xr - (aTarget16.cx + aTarget16.xr);
                                                var value54: Float;
                                                value54 = this.cy + this.yr - roundtripScale * this.hei - (aTarget16.cy + aTarget16.yr - roundtripScale * aTarget16.hei);
                                                value52 = value53 * value53 + value54 * value54;
                                            }
                                            value51 = Math.sqrt(value52);
                                        }
                                        flag17 = value51 >= this.shortRangeMax;
                                    } else {
                                        flag17 = false;
                                    }
                                } else {
                                    flag17 = false;
                                }
                                if (flag17) {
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
        var value: Null<Float> = 0.75;
        var value2: Null<Float> = 0.75;
        if (value2 == null) {
            value2 = 0.1;
        }
        if (value == null) {
            value = 0.35;
        }
        this._level.fx.customMask(16777215, cast(value, Float), 0.04, cast(value2, Float), cast(value2, Float) * 1.5, null);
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
        var levelMap: LevelMap = (this._level == null ? null : this._level.map);
        var cx2: Int = this.cx;
        var groundY: Int = levelMap.getGroundY(cx2, this.cy);
        var tpf: Platform = levelMap.platformGrid[cx2 + groundY * levelMap.wid];
        var n: Int = tpf.left + 4;
        var nextX: Int = n + Std.random(tpf.left + tpf.wid - 1 - 4 - n + 1);
        var nemesisTarget2: Entity = this.nemesisTarget;
        var value2: Float;
        if (nemesisTarget2 == null) {
            value2 = 99999.0;
        } else {
            var value3: Float;
            if (nemesisTarget2 == null) {
                value3 = 99999.0;
            } else {
                var value4: Float;
                value4 = this.cx + this.xr - (nemesisTarget2.cx + nemesisTarget2.xr);
                var value5: Float;
                value5 = this.cy + this.yr - 0.020833333333333332 * this.hei - (nemesisTarget2.cy + nemesisTarget2.yr - 0.020833333333333332 * nemesisTarget2.hei);
                value3 = value4 * value4 + value5 * value5;
            }
            value2 = Math.sqrt(value3);
        }
        if (value2 < 8.0) {
            var tries: Int = 20;
            while (true) {
                var tries2: Int;
                tries2 = tries;
                tries--;
                var flag: Bool;
                if (tries2 > 0) {
                    var nemesisTarget3: Entity;
                    nemesisTarget3 = this.nemesisTarget;
                    var value6: Float;
                    value6 = nemesisTarget3.cx + nemesisTarget3.xr;
                    var value7: Float;
                    value7 = nemesisTarget3.cy + nemesisTarget3.yr - 0.020833333333333332 * nemesisTarget3.hei;
                    var value8: Float;
                    value8 = nextX + 0.5;
                    var value9: Float;
                    value9 = tpf.walkY + 0.5;
                    var flag2: Bool;
                    if (!(Math.sqrt((value6 - value8) * (value6 - value8) + (value7 - value9) * (value7 - value9)) < 8.0)) {
                        var nemesisTarget4: Entity;
                        nemesisTarget4 = this.nemesisTarget;
                        var value11: Float;
                        value11 = nemesisTarget4.cx + nemesisTarget4.xr;
                        var value12: Float;
                        value12 = nemesisTarget4.cy + nemesisTarget4.yr - 0.020833333333333332 * nemesisTarget4.hei;
                        var value13: Float;
                        value13 = nextX + 0.5;
                        var value14: Float;
                        value14 = tpf.walkY + 0.5;
                        flag2 = Math.sqrt((value11 - value13) * (value11 - value13) + (value12 - value14) * (value12 - value14)) >= 15.0;
                    } else {
                        flag2 = true;
                    }
                    if (!flag2) {
                        var value15: Float;
                        value15 = this.cx + this.xr;
                        var value16: Float;
                        value16 = this.cy + this.yr - 0.020833333333333332 * this.hei;
                        var value17: Float;
                        value17 = nextX + 0.5;
                        var value18: Float;
                        value18 = tpf.walkY + 0.5;
                        flag = Math.sqrt((value15 - value17) * (value15 - value17) + (value16 - value18) * (value16 - value18)) < 5.0;
                    } else {
                        flag = true;
                    }
                } else {
                    flag = false;
                }
                if (!flag) {
                    break;
                }
                var n2: Int;
                n2 = tpf.left + 4;
                nextX = n2 + Std.random(tpf.left + tpf.wid - 1 - 4 - n2 + 1);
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
        var value19: Float;
        if (nemesisTarget5 == null) {
            value19 = 99999.0;
        } else {
            var value20: Float;
            if (nemesisTarget5 == null) {
                value20 = 99999.0;
            } else {
                var value21: Float;
                value21 = this.cx + this.xr - (nemesisTarget5.cx + nemesisTarget5.xr);
                var value22: Float;
                value22 = this.cy + this.yr - 0.020833333333333332 * this.hei - (nemesisTarget5.cy + nemesisTarget5.yr - 0.020833333333333332 * nemesisTarget5.hei);
                value20 = value21 * value21 + value22 * value22;
            }
            value19 = Math.sqrt(value20);
        }
        if (value19 < 8.0) {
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
        var portal3: Array<en.inter.Portal> = portal;
        portal3[0] = portal2;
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
        var value: Null<Float> = 0.6;
        var value10: Null<Float> = 0.4;
        if (value10 == null) {
            value10 = 0.1;
        }
        if (value == null) {
            value = 0.35;
        }
        this._level.fx.customMask(16777215, cast(value, Float), 0.04, cast(value10, Float), cast(value10, Float) * 1.5, null);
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
        var audioTmp = this._level.lAudio;
        var loaderTmp = hxd.Res.get_loader();
        audioTmp.playEventOn((cast loaderTmp.loadCache("sfx/enm/enm_berserk_die.wav", hxd.res.Sound) : hxd.res.Sound), this, null, null, null);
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
            var shuLaunch: HSprite = this.shuLaunch;
            if (shuLaunch != null && shuLaunch.parent != null) {
                shuLaunch.parent.removeChild(shuLaunch);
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
                var value: Float;
                if (nemesisTarget2 == null) {
                    value = 99999.0;
                } else {
                    var value2: Float;
                    if (nemesisTarget2 == null) {
                        value2 = 99999.0;
                    } else {
                        var roundtripScale: Float = 0.020833333333333332;
                        var value3: Float;
                        value3 = this.cx + this.xr - (nemesisTarget2.cx + nemesisTarget2.xr);
                        var value4: Float;
                        value4 = this.cy + this.yr - roundtripScale * this.hei - (nemesisTarget2.cy + nemesisTarget2.yr - roundtripScale * nemesisTarget2.hei);
                        value2 = value3 * value3 + value4 * value4;
                    }
                    value = Math.sqrt(value2);
                }
                if (value < this.dangerRange) {
                    this.timeBeforeDanger += 0.1;
                }
                this.timeBeforeDanger -= 0.3;
                if (this.timeBeforeDanger < 0.0 && !super.hasSkillCharging()) {
                    this.setOutOfDanger();
                }
            } else {
                var nemesisTarget3: Entity;
                nemesisTarget3 = this.nemesisTarget;
                var value5: Float;
                if (nemesisTarget3 == null) {
                    value5 = 99999.0;
                } else {
                    var value6: Float;
                    if (nemesisTarget3 == null) {
                        value6 = 99999.0;
                    } else {
                        var roundtripScale: Float = 0.020833333333333332;
                        var value7: Float;
                        value7 = this.cx + this.xr - (nemesisTarget3.cx + nemesisTarget3.xr);
                        var value8: Float;
                        value8 = this.cy + this.yr - roundtripScale * this.hei - (nemesisTarget3.cy + nemesisTarget3.yr - roundtripScale * nemesisTarget3.hei);
                        value6 = value7 * value7 + value8 * value8;
                    }
                    value5 = Math.sqrt(value6);
                }
                if (value5 < this.dangerRange) {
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
                    var team: tool.Team;
                    team = this._team;
                    e = team.opponentsIterator.reset(team);
                }
                while (e.hasNext()) {
                    var e1: Entity;
                    e1 = e.next();
                    var levelUpRadiusArea: tool.Area;
                    levelUpRadiusArea = this.levelUpRadiusArea;
                    var flag: Bool;
                    if (!(e1.life > 0 && !e1.destroyed)) {
                        flag = false;
                    } else {
                        if (e1.useRectHitbox) {
                            if (levelUpRadiusArea.isCircle) {
                                var value9: Float;
                                if (levelUpRadiusArea.relativeTo == null) {
                                    value9 = levelUpRadiusArea.x;
                                } else {
                                    var relativeTo3: Entity;
                                    relativeTo3 = levelUpRadiusArea.relativeTo;
                                    value9 = ((relativeTo3.cx + relativeTo3.xr) * 24.0) + levelUpRadiusArea.x * levelUpRadiusArea.relativeTo.dir;
                                }
                                var flag2: Bool;
                                if (value9 >= (((e1.cx + e1.xr) * 24.0) - e1.radius) - levelUpRadiusArea.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                    var value10: Float;
                                    if (levelUpRadiusArea.relativeTo == null) {
                                        value10 = levelUpRadiusArea.x;
                                    } else {
                                        var relativeTo4: Entity;
                                        relativeTo4 = levelUpRadiusArea.relativeTo;
                                        value10 = ((relativeTo4.cx + relativeTo4.xr) * 24.0) + levelUpRadiusArea.x * levelUpRadiusArea.relativeTo.dir;
                                    }
                                    flag2 = value10 < (((e1.cx + e1.xr) * 24.0) + e1.radius) + levelUpRadiusArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    flag2 = false;
                                }
                                var flag3: Bool;
                                if (flag2) {
                                    var value11: Float;
                                    if (levelUpRadiusArea.relativeTo == null) {
                                        value11 = levelUpRadiusArea.y;
                                    } else {
                                        if (levelUpRadiusArea.relativeTo.affects[0].length > 0) {
                                            var relativeTo7: Entity;
                                            relativeTo7 = levelUpRadiusArea.relativeTo;
                                            value11 = ((relativeTo7.cy + relativeTo7.yr) * 24.0) - levelUpRadiusArea.relativeTo.hei * 0.5 + levelUpRadiusArea.y;
                                        } else {
                                            var relativeTo9: Entity;
                                            relativeTo9 = levelUpRadiusArea.relativeTo;
                                            value11 = ((relativeTo9.cy + relativeTo9.yr) * 24.0) - relativeTo9.hei * 0.5 + levelUpRadiusArea.y;
                                        }
                                    }
                                    flag3 = value11 >= ((((e1.cy + e1.yr) * 24.0) - e1.hei * 0.5) - e1.hei * 0.5) - levelUpRadiusArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    flag3 = false;
                                }
                                if (flag3) {
                                    var value12: Float;
                                    if (levelUpRadiusArea.relativeTo == null) {
                                        value12 = levelUpRadiusArea.y;
                                    } else {
                                        if (levelUpRadiusArea.relativeTo.affects[0].length > 0) {
                                            var relativeTo11: Entity;
                                            relativeTo11 = levelUpRadiusArea.relativeTo;
                                            value12 = ((relativeTo11.cy + relativeTo11.yr) * 24.0) - levelUpRadiusArea.relativeTo.hei * 0.5 + levelUpRadiusArea.y;
                                        } else {
                                            var relativeTo13: Entity;
                                            relativeTo13 = levelUpRadiusArea.relativeTo;
                                            value12 = ((relativeTo13.cy + relativeTo13.yr) * 24.0) - relativeTo13.hei * 0.5 + levelUpRadiusArea.y;
                                        }
                                    }
                                    flag = value12 < ((((e1.cy + e1.yr) * 24.0) - e1.hei * 0.5) + e1.hei * 0.5) + levelUpRadiusArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    flag = false;
                                }
                            } else {
                                var value13: Float;
                                if (levelUpRadiusArea.relativeTo == null) {
                                    value13 = levelUpRadiusArea.x;
                                } else {
                                    var relativeTo14: Entity;
                                    relativeTo14 = levelUpRadiusArea.relativeTo;
                                    value13 = ((relativeTo14.cx + relativeTo14.xr) * 24.0) + levelUpRadiusArea.x * levelUpRadiusArea.relativeTo.dir;
                                }
                                var flag4: Bool;
                                if (value13 >= (((e1.cx + e1.xr) * 24.0) - e1.radius) - levelUpRadiusArea.widPx * 0.5) {
                                    var value14: Float;
                                    if (levelUpRadiusArea.relativeTo == null) {
                                        value14 = levelUpRadiusArea.x;
                                    } else {
                                        var relativeTo16: Entity;
                                        relativeTo16 = levelUpRadiusArea.relativeTo;
                                        value14 = ((relativeTo16.cx + relativeTo16.xr) * 24.0) + levelUpRadiusArea.x * levelUpRadiusArea.relativeTo.dir;
                                    }
                                    flag4 = value14 < (((e1.cx + e1.xr) * 24.0) + e1.radius) + levelUpRadiusArea.widPx * 0.5;
                                } else {
                                    flag4 = false;
                                }
                                var flag5: Bool;
                                if (flag4) {
                                    var value15: Float;
                                    if (levelUpRadiusArea.relativeTo == null) {
                                        value15 = levelUpRadiusArea.y;
                                    } else {
                                        if (levelUpRadiusArea.relativeTo.affects[0].length > 0) {
                                            var relativeTo19: Entity;
                                            relativeTo19 = levelUpRadiusArea.relativeTo;
                                            value15 = ((relativeTo19.cy + relativeTo19.yr) * 24.0) - levelUpRadiusArea.relativeTo.hei * 0.5 + levelUpRadiusArea.y;
                                        } else {
                                            var relativeTo21: Entity;
                                            relativeTo21 = levelUpRadiusArea.relativeTo;
                                            value15 = ((relativeTo21.cy + relativeTo21.yr) * 24.0) - relativeTo21.hei * 0.5 + levelUpRadiusArea.y;
                                        }
                                    }
                                    flag5 = value15 >= ((((e1.cy + e1.yr) * 24.0) - e1.hei * 0.5) - e1.hei * 0.5) - levelUpRadiusArea.heiPx * 0.5;
                                } else {
                                    flag5 = false;
                                }
                                if (flag5) {
                                    var value16: Float;
                                    if (levelUpRadiusArea.relativeTo == null) {
                                        value16 = levelUpRadiusArea.y;
                                    } else {
                                        if (levelUpRadiusArea.relativeTo.affects[0].length > 0) {
                                            var relativeTo23: Entity;
                                            relativeTo23 = levelUpRadiusArea.relativeTo;
                                            value16 = ((relativeTo23.cy + relativeTo23.yr) * 24.0) - levelUpRadiusArea.relativeTo.hei * 0.5 + levelUpRadiusArea.y;
                                        } else {
                                            var relativeTo25: Entity;
                                            relativeTo25 = levelUpRadiusArea.relativeTo;
                                            value16 = ((relativeTo25.cy + relativeTo25.yr) * 24.0) - relativeTo25.hei * 0.5 + levelUpRadiusArea.y;
                                        }
                                    }
                                    flag = value16 < ((((e1.cy + e1.yr) * 24.0) - e1.hei * 0.5) + e1.hei * 0.5) + levelUpRadiusArea.heiPx * 0.5;
                                } else {
                                    flag = false;
                                }
                            }
                        } else {
                            if (levelUpRadiusArea.isCircle) {
                                var value17: Float;
                                if (levelUpRadiusArea.relativeTo == null) {
                                    value17 = levelUpRadiusArea.x;
                                } else {
                                    var relativeTo26: Entity;
                                    relativeTo26 = levelUpRadiusArea.relativeTo;
                                    value17 = (relativeTo26.cx + relativeTo26.xr) * 24.0 + levelUpRadiusArea.x * levelUpRadiusArea.relativeTo.dir;
                                }
                                var value18: Float;
                                if (levelUpRadiusArea.relativeTo == null) {
                                    value18 = levelUpRadiusArea.y;
                                } else {
                                    if (levelUpRadiusArea.relativeTo.affects[0].length > 0) {
                                        var relativeTo29: Entity;
                                        relativeTo29 = levelUpRadiusArea.relativeTo;
                                        value18 = (relativeTo29.cy + relativeTo29.yr) * 24.0 - levelUpRadiusArea.relativeTo.hei * 0.5 + levelUpRadiusArea.y;
                                    } else {
                                        var relativeTo31: Entity;
                                        relativeTo31 = levelUpRadiusArea.relativeTo;
                                        value18 = (relativeTo31.cy + relativeTo31.yr) * 24.0 - relativeTo31.hei * 0.5 + levelUpRadiusArea.y;
                                    }
                                }
                                var value19: Float;
                                value19 = (e1.cx + e1.xr) * 24.0;
                                var value20: Float;
                                value20 = ((e1.cy + e1.yr) * 24.0) - e1.hei * 0.5;
                                flag = (value17 - value19) * (value17 - value19) + (value18 - value20) * (value18 - value20) <= ((levelUpRadiusArea.widPx / 24.0 * 24.0 * 0.5) + e1.radius) * ((levelUpRadiusArea.widPx / 24.0) * 24.0 * 0.5 + e1.radius);
                            } else {
                                var value21: Float;
                                if (levelUpRadiusArea.relativeTo == null) {
                                    value21 = levelUpRadiusArea.x;
                                } else {
                                    var relativeTo32: Entity;
                                    relativeTo32 = levelUpRadiusArea.relativeTo;
                                    value21 = (relativeTo32.cx + relativeTo32.xr) * 24.0 + levelUpRadiusArea.x * levelUpRadiusArea.relativeTo.dir;
                                }
                                var flag6: Bool;
                                if (((e1.cx + e1.xr) * 24.0) >= (value21 - levelUpRadiusArea.widPx * 0.5) - e1.radius * 0.75) {
                                    var value22: Float;
                                    if (levelUpRadiusArea.relativeTo == null) {
                                        value22 = levelUpRadiusArea.x;
                                    } else {
                                        var relativeTo34: Entity;
                                        relativeTo34 = levelUpRadiusArea.relativeTo;
                                        value22 = (relativeTo34.cx + relativeTo34.xr) * 24.0 + levelUpRadiusArea.x * levelUpRadiusArea.relativeTo.dir;
                                    }
                                    flag6 = (e1.cx + e1.xr) * 24.0 < (value22 + levelUpRadiusArea.widPx * 0.5) + e1.radius * 0.75;
                                } else {
                                    flag6 = false;
                                }
                                var flag7: Bool;
                                if (flag6) {
                                    var value23: Float;
                                    if (levelUpRadiusArea.relativeTo == null) {
                                        value23 = levelUpRadiusArea.y;
                                    } else {
                                        var owner = levelUpRadiusArea.relativeTo;
                                        if (owner.affects[0].length > 0) {
                                            var relativeTo37: Entity;
                                            relativeTo37 = levelUpRadiusArea.relativeTo;
                                            value23 = (relativeTo37.cy + relativeTo37.yr) * 24.0 - levelUpRadiusArea.relativeTo.hei * 0.5 + levelUpRadiusArea.y;
                                        } else {
                                            var relativeTo39: Entity;
                                            relativeTo39 = levelUpRadiusArea.relativeTo;
                                            value23 = (relativeTo39.cy + relativeTo39.yr) * 24.0 - relativeTo39.hei * 0.5 + levelUpRadiusArea.y;
                                        }
                                    }
                                    var value24: Float;
                                    value24 = ((e1.cy + e1.yr) * 24.0) - e1.hei * 0.5;
                                    var value25: Float;
                                    value25 = value23 - levelUpRadiusArea.heiPx * 0.5;
                                    flag7 = value24 >= value25 - e1.radius * 0.75;
                                } else {
                                    flag7 = false;
                                }
                                if (flag7) {
                                    var value26: Float;
                                    if (levelUpRadiusArea.relativeTo == null) {
                                        value26 = levelUpRadiusArea.y;
                                    } else {
                                        if (levelUpRadiusArea.relativeTo.affects[0].length > 0) {
                                            var relativeTo41: Entity;
                                            relativeTo41 = levelUpRadiusArea.relativeTo;
                                            var cy27: Float;
                                            cy27 = relativeTo41.cy;
                                            var value27: Float;
                                            value27 = cy27 + relativeTo41.yr;
                                            value26 = value27 * 24.0 - levelUpRadiusArea.relativeTo.hei * 0.5 + levelUpRadiusArea.y;
                                        } else {
                                            var relativeTo43: Entity;
                                            relativeTo43 = levelUpRadiusArea.relativeTo;
                                            var cy29: Float;
                                            cy29 = relativeTo43.cy;
                                            var value28: Float;
                                            value28 = cy29 + relativeTo43.yr;
                                            value26 = value28 * 24.0 - relativeTo43.hei * 0.5 + levelUpRadiusArea.y;
                                        }
                                    }
                                    var e1Cy14: Float;
                                    e1Cy14 = e1.cy;
                                    var value29: Float;
                                    value29 = (e1Cy14 + e1.yr) * 24.0;
                                    var value30: Float;
                                    value30 = value29 - e1.hei * 0.5;
                                    var value31: Float;
                                    value31 = value26 + levelUpRadiusArea.heiPx * 0.5;
                                    flag = value30 < value31 + e1.radius * 0.75;
                                } else {
                                    flag = false;
                                }
                            }
                        }
                    }
                    var flag8: Bool;
                    if (flag) {
                        var cd3: tool.Cooldown;
                        cd3 = this.cd;
                        var n: Int;
                        n = 1786773504 | (e1.__uid & 2097151);
                        var value32: Float;
                        value32 = 0.15 * this.cd.baseFps;
                        var flag9: Bool;
                        if (cd3.fastCheck.exists(n)) {
                            flag9 = true;
                        } else {
                            cd3._setF(n, value32, false);
                            flag9 = false;
                        }
                        flag8 = !flag9;
                    } else {
                        flag8 = false;
                    }
                    if (flag8) {
                        var a: tool.atk.AttackData;
                        a = tool.atk.AttackUtils.createFromMob(this, inf.power, this.brutalityTier);
                        tool.atk.AttackUtils.hit(a, e1);
                    }
                }
            } else {
                if (this.bossLevel == 3) {
                    var flag10: Bool;
                    if (super.get_pf() != null) {
                        var cd4: tool.Cooldown;
                        cd4 = this.cd;
                        var cd5: tool.Cooldown;
                        cd5 = this.cd;
                        var oldSkillInfos: Rows.MobSkillRow;
                        oldSkillInfos = super.getOldSkillInfos("swordRain");
                        var cool: Float = oldSkillInfos.coolDown;
                        var value33: Float;
                        value33 = (1.0 + Math.random() * (cool - 1.0)) * cd5.baseFps;
                        var flag11: Bool;
                        if (cd4.fastCheck.exists(1788870656)) {
                            flag11 = true;
                        } else {
                            cd4._setF(1788870656, value33, false);
                            flag11 = false;
                        }
                        flag10 = !flag11;
                    } else {
                        flag10 = false;
                    }
                    if (flag10) {
                        var bs: en.mob.boss.TimeKeeperSword;
                        bs = new en.mob.boss.TimeKeeperSword(this, this._level, this.nemesisTarget.cx, super.get_pf().walkY - 10);
                        bs.init();
                        this._level.lAudio.playEventOn(hxd.Res.load(super.getOldSkillInfos("swordRain").sfxRelease).toSound(), bs, null, null, null);
                    }
                    var flag12: Bool;
                    if (super.get_pf() != null) {
                        var cd6: tool.Cooldown = this.cd;
                        var cd7: tool.Cooldown = this.cd;
                        flag12 = !cd6._hasSetF(1790967808, (3.0 + Math.random() * 2.0) * cd7.baseFps, false);
                    } else {
                        flag12 = false;
                    }
                    if (flag12) {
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
        var roomAt: Room;
        if (this._level == null) {
            roomAt = null;
        } else {
            var levelMap: LevelMap = (this._level == null ? null : this._level.map);
            roomAt = levelMap.getRoomAt(this.cx, this.cy);
        }
        var flag13: Bool;
        if (roomAt != null && this.battleZone != null) {
            var battleZone: Marker = this.battleZone;
            var roomAt2: Room;
            if (this._level == null) {
                roomAt2 = null;
            } else {
                var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
                roomAt2 = levelMap2.getRoomAt(this.cx, this.cy);
            }
            var cx16: Int = this.cx;
            var cy30: Int = this.cy;
            flag13 = !(cx16 >= roomAt2.x + battleZone.cx && cx16 < roomAt2.x + battleZone.cx + battleZone.width && cy30 >= roomAt2.y + battleZone.cy && cy30 < roomAt2.y + battleZone.cy + battleZone.height);
        } else {
            flag13 = false;
        }
        if (flag13) {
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
                    var glowInnerColor: Null<Int>;
                    glowInnerColor = this._infos.glowInnerColor;
                    if (this._infos == null) {
                        this._infos = Data.mob.byId.get(this.type);
                    }
                    super.setGlowColor(cast(glowInnerColor, Int), this._infos.glowOuterColor, null, sp);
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
            var prevSprX: Float = (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0);
            this.prevSprX = prevSprX;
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
        var cdMod: Float = (this.bossRushModifiers.enabled ? this.bossRushModifiers.cdMod : 1.0);
        return cdMod * duration;
    }

    public function adaptLockDuration(duration: Float): Float {
        var lockMod: Float = (this.bossRushModifiers.enabled ? this.bossRushModifiers.lockMod : 1.0);
        return lockMod * duration;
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
        var centerFactorX: Null<Float> = 0.5;
        var centerFactorY: Null<Float> = 0.5;
        if (centerFactorY == null) {
            centerFactorY = 0.0;
        }
        if (centerFactorX == null) {
            centerFactorX = 0.0;
        }
        var hSprite: libs.heaps.slib.HSprite = new libs.heaps.slib.HSprite(Assets.gameElements, "shuriken", 0, null);
        if (null != null) {
            null.addChild(hSprite);
        }
        var pivot: libs.heaps.slib.SpritePivot = hSprite.pivot;
        pivot.centerFactorX = cast(centerFactorX, Float);
        pivot.centerFactorY = cast(centerFactorY, Float);
        pivot.usingFactor = true;
        pivot.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
        this.spr = hSprite;
        this.level.scroller.addChildAt(this.spr, Const.DP_ROOM_FRONT);
        this.spr.alpha = 0.0;
        this.isHidden = true;
        var spr: libs.heaps.slib.HSprite = this.spr;
        var rotation: Float = Math.random() * 3.1415 * (Std.random(2) * 2 - 1);
        spr.rotation = rotation;
        this.ots = ([] : Array<libs.heaps.slib.HSprite>);
    }

    public function show(baseRadius: Float): Void {
        this.baseRadius = baseRadius;
        this.radius = baseRadius;
        var beTw: Tweenie = this.be.tw;
        var _tween: Tween = beTw.create_(function(): Dynamic {
            return this.spr.alpha;
        },function(_setV: Dynamic): Void {
            this.spr.alpha = cast(_setV, Float);
        },null,1.0, null,100.0);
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
        var spr: HSprite = this.spr;
        if (spr != null && spr.parent != null) {
            spr.parent.removeChild(spr);
        }
    }

    public function postUpdate(dt: Float): Void {
        this.radius = this.baseRadius * ((this.idx : Int) % 2 == 0 ? 0.9 : 1.0);
        this.speedAng *= Math.pow(1.05, dt);
        this.ang += this.speedAng * dt;
        var spr2: HSprite = this.spr;
        var be2: en.mob.boss.TimeKeeper = this.be;
        var value: Float = (be2.spr != null ? be2.spr.x : (be2.cx + be2.xr) * 24.0);
        var x: Float = value + Math.cos(this.ang) * this.radius;
        spr2.x = x;
        var spr3: HSprite = this.spr;
        var be4: en.mob.boss.TimeKeeper = this.be;
        var value2: Float = (be4.spr != null ? be4.spr.y : (be4.cy + be4.yr) * 24.0);
        var y: Float = value2 - this.be.hei * 0.5 + Math.sin(this.ang) * this.radius;
        spr3.y = y;
        var spr4: HSprite = this.spr;
        spr4.rotation += 0.1 * dt;
        var beCd: tool.Cooldown = this.be.cd;
        var n: Int = 1793064960 | (this.idx & 2097151);
        var value3: Float = 0.1 * this.be.cd.baseFps;
        var flag: Bool;
        if (beCd.fastCheck.exists(n)) {
            flag = true;
        } else {
            beCd._setF(n, value3, false);
            flag = false;
        }
        if (!flag && !this.isHidden) {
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
                var glowInnerColor: Null<Int>;
                glowInnerColor = be6._infos.glowInnerColor;
                var be3: en.mob.boss.TimeKeeper;
                be3 = this.be;
                if (be3._infos == null) {
                    be3._infos = Data.mob.byId.get(be3.type);
                }
                be5.setGlowColor(cast(glowInnerColor, Int), be3._infos.glowOuterColor, null, sp);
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
