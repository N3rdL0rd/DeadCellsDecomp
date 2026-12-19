// This file has been completely decompiled.
package en.mob.boss;

import achievements.EAchievement;
import level.LevelMap;
import ui.HUD;
import libs.Delayer;
import libs.heaps.HParticle;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import tool.Cooldown.__ClosureCtx_12071;
import tool.Cooldown.__ClosureCtx_14427;
import tool.Cooldown.__ClosureCtx_14435;
class Behemoth extends en.mob.Boss implements en.interfaces.BossRushEntity {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.boss.Behemoth);
    public static var __eclids: Array<Int> = [13045, 44161, 32068, 38538];

    public var walkPhase: Bool;
    public var isJumping: Bool;
    public var shouldScream: Bool;
    public var blazeArea: tool.Area;
    public var bossRushModifiers: { var bossRushClone: en.mob.boss.Behemoth; var enabled: Bool; };

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        this.shouldScream = true;
        this.isJumping = false;
        this.walkPhase = false;
        super(lvl, x, y, "Behemoth", dmgTier, lifeTier);
        this.hei = 96.0;
        this.radius = 26.400000000000002;
        this.multGlobalCD = 2.0;
        super.setAffectResist(15, 0.25);
        super.setAffectResist(23, 0.25);
        super.setAffectResist(46, 0.25);
        super.setAffectResist(133, 0.5);
        super.setAffectResist(8, 0.25);
        super.setAffectResist(46, 0.25);
        super.setAffectResist(89, 0.35);
        super.setAffectResist(90, 0.35);
        super.setAffectResist(88, 0.35);
        super.setAffectResist(91, 0.35);
        this.lootDropDelay = 1.0;
        this.bossLevel = 1;
        if (this._level.game.isScoring()) {
            this.bossLevel = 6;
            super.initLife(this.maxLife * 0.4, null);
        } else {
            if (pr.Game.ME.user.br_numActivated() >= 1) {
                this.bossLevel = 3;
                super.initLife(this.maxLife * 0.8, null);
            }
        }
        this.offsetCamY = -100;
        this.allowHitOverlapAnims = false;
        this.bossRushModifiers = { enabled: false, bossRushClone: null };
    }

    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.boss.Behemoth {
        var e: en.mob.boss.Behemoth = new en.mob.boss.Behemoth(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public override function initBossBar(): Void {
        if (!HUD.ME.hasBossBar()) {
            super.initBossBar();
        }
    }

    public override function init(): Void {
        super.init();
        this.levelUpSteps.push({ curLB: 1, lifeStep: 0.9, cond: null });
        this.levelUpSteps.push({ curLB: 2, lifeStep: 0.8, cond: null });
        this.levelUpSteps.push({ curLB: 3, lifeStep: 0.6, cond: null });
        this.levelUpSteps.push({ curLB: 4, lifeStep: 0.45, cond: null });
        this.levelUpSteps.push({ curLB: 5, lifeStep: 0.3, cond: null });
        this.defeatAchievement = EAchievement.FIGHT_BEAT_BEHEMOTH;
        this.defeatFlawlessAchievement = EAchievement.FIGHT_BEAT_BEHEMOTH_NODAMAGE;
        if (pr.Game.ME.isBossRush()) {
            pr.Game.ME.bossRush.registerBoss(this);
        }
    }

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/behemoth.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/behemoth0_n.png", hxd.res.Image) : hxd.res.Image)));
        super.setColorMap("behemoth", "default", null);
        this.spr.get_anim().registerStateAnim("behemothFall", 10, null, function(): Bool {
        var get2: LevelMap;
        var var26: LevelMap;
        var arg0Cx: Int;
        var var28: Int;
        var arg0Yr: Float;
        var var8: LevelMap;
        var groundYr: Float;
        var var18: Bool;
        var var51: LevelMap;
        var var53: Int;
        var var54: Int;
        var var71: Bool;
        if (this._level != null) {
            if (this._level == null) {
                get2 = null;
            } else {
                get2 = this._level.map;
            }
            if (get2 != null) {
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
        if (!var18) {
            var71 = this.collisionMode == CollisionMode.Ladder || this.collisionMode == CollisionMode.WallGrab;
        } else {
            return false;
        }
        return !var71;
    });
        this.spr.get_anim().registerStateAnim("behemothLand", 9, null, function(): Bool {
        var loader: LevelMap;
        var var25: LevelMap;
        var arg0Cx: Int;
        var var28: Int;
        var arg0Yr: Float;
        var var10: LevelMap;
        var var52: LevelMap;
        var arg0Cx2: Int;
        var arg0Cy: Int;
        var var63: Int;
        if (this.cd.fastCheck.exists(65011712)) {
            if (this._level != null) {
                if (this._level == null) {
                    loader = null;
                } else {
                    loader = this._level.map;
                }
                if (loader != null) {
                    if (this._level == null) {
                        var25 = null;
                    } else {
                        var25 = this._level.map;
                    }
                    arg0Cx = this.cx;
                    var28 = this.cy + 1;
                    if (arg0Cx < 0 || arg0Cx >= var25.wid || var28 < 0 || var28 >= var25.hei || var25.collisions[arg0Cx + var28 * var25.wid] & 1 != 0) {
                        arg0Yr = this.yr;
                        if (this._level == null) {
                            var10 = null;
                        } else {
                            var10 = this._level.map;
                        }
                        if (arg0Yr >= var10.getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                            return true;
                        }
                    }
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var52 = null;
                        } else {
                            var52 = this._level.map;
                        }
                    } else {
                        return false;
                    }
                    arg0Cx2 = this.cx;
                    arg0Cy = this.cy;
                    if (arg0Cx2 >= 0 && arg0Cx2 < var52.wid && arg0Cy >= 0 && arg0Cy < var52.hei) {
                        var63 = var52.collisions[arg0Cx2 + arg0Cy * var52.wid];
                    } else {
                        return false;
                    }
                    return var63 & 512 != 0;
                }
            }
            return false;
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("behemothWalkIdleA", 0, null, () -> this.walkPhase);
        this.spr.get_anim().registerStateAnim("behemothWalkIdleB", 0, null, () -> !this.walkPhase);
        var anim: AnimManager = this.spr.get_anim();
        var var87_src = ["behemothLand"];
        var var28: Array<String> = ["behemothWalkIdleA", "behemothWalkIdleB", "behemothWalkA", "behemothWalkB"];
        var var82: Null<Float> = 0.5;
        if (var82 == null) {
            var82 = 1.0;
        }
        for (var87 in var87_src) {
            for (var90 in var28) {
                anim.registerTransition(var87, var90, "behemothRise", var82, false, null);
            }
        }
        var anim2: AnimManager = this.spr.get_anim();
        var var119_src = ["behemothEndClimb"];
        var var115: Array<String> = ["behemothWalkIdleA", "behemothWalkIdleB", "behemothWalkA", "behemothWalkB"];
        for (var119 in var119_src) {
            for (var125 in var115) {
                anim2.registerTransition(var119, var125, "behemothRise", 1.0, false, null);
            }
        }
        var anim3: AnimManager = this.spr.get_anim();
        var var157_src = ["behemothShout"];
        var var153: Array<String> = ["behemothWalkIdleA", "behemothWalkIdleB", "behemothWalkA", "behemothWalkB"];
        for (var157 in var157_src) {
            for (var163 in var153) {
                anim3.registerTransition(var157, var163, "behemothWalkIdleB", 1.0, false, null);
            }
        }
    }

    public function isLast(): Bool {
        var var2: Array<en.mob.boss.Behemoth> = ([] : Array<en.mob.boss.Behemoth>);
        for (var12 in (cast pr.Level.inlineL41(this._level.entitiesByClass, 13045) : Array<en.mob.boss.Behemoth>)) {
            if (var12 != this) {
                var2.push(var12);
            }
        }
        var others: Array<en.mob.boss.Behemoth> = var2;
        for (other in others) {
            if (other.life > 0 && !other.destroyed) {
                return false;
            }
        }
        return true;
    }

    public override function tryToPreventDeath(a: tool.atk.AttackData, prevLife: Float): Bool {
        super.tryToPreventDeath(a, prevLife);
        this.life = 1;
        super.lockAiS(99999.0);
        super.interruptSkills();
        super.cancelVelocities();
        var cd2: tool.Cooldown = this.cd;
        cd2._unsetK(1828716544);
        super.setAffectS(5, 99999.0);
        if (this.isLast()) {
            Boot.ME.slowMo(1.5, 0.3, true, false);
        }
        var gameHero: en.Hero = this._level.game.hero;
        var var64: Float;
        if (gameHero == null) {
            var64 = 99999.0;
        } else {
            var var65: Float;
            if (gameHero == null) {
                var65 = 99999.0;
            } else {
                var var72: Float;
                var72 = this.cx + this.xr - (gameHero.cx + gameHero.xr);
                var var85: Float;
                var85 = this.cy + this.yr - 0.020833333333333332 * this.hei - (gameHero.cy + gameHero.yr - 0.020833333333333332 * gameHero.hei);
                var65 = var72 * var72 + var85 * var85;
            }
            var64 = Math.sqrt(var65);
        }
        if (var64 <= 5.0) {
            var gameHero2: Entity = this._level.game.hero;
            var gameHero3: en.Hero = this._level.game.hero;
            var var97: Int;
            if (gameHero2 == null) {
                var97 = this.dir;
            } else {
                var97 = ((gameHero2.cx + gameHero2.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
            }
            var var114: Float = Math.random() * 0.19999999999999996;
            gameHero3.bump(var97 * (1.0 + var114), -(0.2 + Math.random() * 0.3), null);
        }
        if (this.isLast()) {
            var gc: GameCinematic = new GameCinematic();
            gc.cm.__beginNewQueue();
            for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 47407) : Array<en.inter.ForceField>)) {
                gc.cm.__add(() -> e.open(), 0, null);
            }
            gc.cm.__add(() -> __anon_28957(__ClosureCtx_14427.Ctx(gc, this)), 0, null);
            gc.cm.__add(() -> __anon_28959(__ClosureCtx_14427.Ctx(gc, this)), 0, null);
            gc.cm.__add(() -> __anon_28961(__ClosureCtx_14427.Ctx(gc, this)), 0, null);
            gc.cm.__add(__anon_28963, 0, "anim");
            gc.cm.__add(__anon_28964, 500, null);
            gc.cm.__add(() -> this.kill(), 0, null);
            gc.cm.__add(() -> gc.destroyed = true, 0, null);
        } else {
            this.spr.get_anim().play("lethalHit", null, null).stopOnLastFrame();
            var cd3: tool.Cooldown = this.cd;
            cd3._setF(1830813696, this.spr.get_anim().getDurationF(), false);
            var var197: Array<en.mob.boss.Behemoth> = ([] : Array<en.mob.boss.Behemoth>);
            for (var46 in (cast pr.Level.inlineL41(this._level.entitiesByClass, 13045) : Array<en.mob.boss.Behemoth>)) {
                if (var46 != this) {
                    var197.push(var46);
                }
            }
            var others: Array<en.mob.boss.Behemoth> = var197;
            var other: en.mob.boss.Behemoth = null;
            for (o in others) {
                if (o.life > 0 && !o.destroyed) {
                    other = o;
                    break;
                }
            }
            if (other != null) {
                other.loots = other.loots.concat(cast this.loots);
                var loots2: Array<Dynamic>;
                loots2 = this.loots;
                loots2.splice(0, loots2.length);
            }
        }
        super.notifyHeroOfDeath();
        return true;
    }

    public override function stopOverrideMusic(): Void {
        var var9: Bool;
        if (this.bossRushModifiers.bossRushClone != null) {
            var bossRushModifiersBossRushClone: en.mob.boss.Behemoth = this.bossRushModifiers.bossRushClone;
            var9 = bossRushModifiersBossRushClone.life > 0 && !bossRushModifiersBossRushClone.destroyed;
        } else {
            var9 = false;
        }
        if (var9) {
            return;
        }
        super.stopOverrideMusic();
    }

    public override function onDie(): Void {
        if (this._level.game.isBossRush()) {
            this._level.game.bossRush.onBossDeath(this);
        }
        super.onDie();
        Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/gpfeedback/jingle_boss_win.wav", hxd.res.Sound) : hxd.res.Sound), null);
        this._level.fx.heavyMobDeath(this, 6785688);
        en.BodyPart.fromEntity(this, [5669022], 2.0, null, null, null, null, null, null);
        en.BodyPart.fromEntity(this, [5669022], 2.0, null, null, null, null, null, null);
        var heroCd: tool.Cooldown = this._level.game.hero.cd;
        heroCd._setF(1809842176, this._level.game.hero.cd.baseFps, false);
        if (this._level.game.isScoring()) {
            this._level.game.scoring.endScoring();
        } else {
            if (!this._level.game.isTraining() && this.isLast()) {
                Boot.ME.slowMo(1.5, 0.35, true, false);
                for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 47407) : Array<en.inter.ForceField>)) {
                    e.open();
                }
                for (e1 in (cast pr.Level.inlineL41(this._level.entitiesByClass, 30847) : Array<en.inter.door.BossDoor>)) {
                    e1.openAndUnlock();
                }
                super.giveAchievements();
                this._level.game.hero.noDamageDuringBossBattle = null;
                var audioTmp1 = this._level.lAudio;
                var loaderTmp1 = hxd.Res.get_loader();
                audioTmp1.playEvent((cast loaderTmp1.loadCache("sfx/enm/enm_beholder_die.wav", hxd.res.Sound) : hxd.res.Sound), 1.0, 1.0, null);
            }
        }
    }

    public override function get_headX(): Float {
        var headX: Float = super.get_headX();
        var var16: Int;
        if (this.life > 0 && !this.destroyed && this.spr != null) {
            var anim: AnimManager = this.spr.get_anim();
            if (!anim.destroyed && anim.stack.length > 0) {
                if (anim.stack[0].group == "behemothShout") {
                    var16 = this.dir * 25;
                } else {
                    var16 = this.dir * 15;
                }
            } else {
                var16 = this.dir * 15;
            }
        } else {
            var16 = 0;
        }
        return headX + var16;
    }

    public override function get_headY(): Float {
        var headY: Float = super.get_headY();
        var var16: Int;
        if (this.life > 0 && !this.destroyed && this.spr != null) {
            var anim: AnimManager = this.spr.get_anim();
            if (!anim.destroyed && anim.stack.length > 0) {
                var16 = (anim.stack[0].group == "behemothShout" ? 8 : 0);
            } else {
                var16 = 0;
            }
        } else {
            var16 = 0;
        }
        return headY + var16;
    }

    public override function initSkills(): Void {
        super.initSkills();
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("cc");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk.addFrontCircle(inf.radius, null, null);
        atk.dynOnChargeStart = () -> {
        atk.playChargeSfx(null, null, false, 0.0, null);
        this.spr.get_anim().play("behemothAtkLoadA", null, null).loop(null);
        return;
    };
        atk.dynOnAttackAnim = function(): Void {
            this.spr.get_anim().play("behemothAtkA", null, null);
        };
        atk.dynOnChargeComplete = () -> {
        atk.playReleaseSfx(null, null, false, 0.0, null);
        this._level.fx.playEnmAnim("exportFxBehe/fxBeheAtkA", (this.cx + this.xr) * 24.0 + this.dir * 45, (this.cy + this.yr) * 24.0 - this.hei * 0.5 - 20.0, this.dir, 1.5, atk.getCastSpeed(), null);
        return;
    };
        atk.dynOnTouchEntity = function(this_): Void {
            tool.atk.AttackUtils.createFromMobAndHit(this, inf.power, null, this_);
        };
        if (this.bossLevel < 2) {
            return;
        }
        if (!this._level.game.isScoring()) {
            var inf1: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("blazeArmor");
            var atk1: tool.skill.OldMobSkill = super.createOldMobSkill(inf1);
            this.blazeArea = new tool.Area(cast(inf1.props.distance, Float) * 24.0, null);
            this.blazeArea.setRelativePos(this, 0.0, 0.0);
            atk1.canUse = function(): Bool {
        if (this.bossRushModifiers.enabled && this.bossRushModifiers.bossRushClone != null && this.bossRushModifiers.bossRushClone.cd != null) {
            return !this.bossRushModifiers.bossRushClone.cd.fastCheck.exists(1832910848);
        }
        return true;
    };
            atk1.addFrontRect(50.0, 5.0, cast 0, -0.5, null);
            atk1.dynOnChargeStart = () -> {
        var cdInst: tool.Cooldown.CdInst;
        atk1.playChargeSfx(null, null, false, 0.0, null);
        var cd2: tool.Cooldown = this.cd;
        var var32: Float = Math.ffloor((cast(inf1.props.duration, Float) + inf1.charge) * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1832910848);
        if (get2 == null || !(var32 < get2.frames) || !false) {
            if (var32 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var32;
                } else {
                    cdInst = new tool.Cooldown.CdInst(1832910848, var32);
                    cd2.fastCheck.set(1832910848, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        return;
    };
            atk1.dynOnAttackAnim = function(): Void {
                this.spr.get_anim().play("behemothCast", null, null);
            };
            atk1.dynOnCharging = function(r: Float) {
        this._level.fx.chargeCaster(this, r, 16711680);
        this._level.fx.chargeExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, r, 16711680);
    };
            atk1.dynOnExecute = function(__lam0: Float): Void { __anon_28975(__ClosureCtx_14435.Ctx(this, inf1, atk1), __lam0); };
            atk1.getSameSkillLockDuration = (chargeF, cooldownF) -> chargeF + cooldownF + 60.0 * cast(inf1.props.duration2, Float);
        }
        if (this.bossLevel < 3) {
            return;
        }
        var inf4: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("shockWave");
        var minDist: Int = 0;
        var dist: Null<Float> = inf4.props.distance;
        var atk4: tool.skill.OldMobSkill = super.createOldMobSkill(inf4);
        atk4.addFrontRect(cast(dist, Float), 3.0, (minDist : Float), null, null);
        atk4.dynOnChargeStart = () -> {
        atk4.playChargeSfx(null, null, false, 0.0, null);
        this.spr.get_anim().play("behemothAtkLoadB", null, null).loop(null);
        return;
    };
        atk4.dynOnAttackAnim = function(): Void {
            this.spr.get_anim().play("behemothAtkB", null, null);
        };
        var shockDir: Array<Int> = [0];
        var shockWaveHit: ((Float, Float) -> Void) = (inf, x) -> {
        var e: tool.Team.TeamIterator;
        var var41: Float;
        var var49: Float;
        var var25: Bool;
        var var68: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var81: Bool;
        this._level.fx.behemothAttack(inf, x);
        if (this._team == null) {
            e = null;
        } else {
            var var36: tool.Team = this._team;
            e = var36.opponentsIterator.reset(var36);
        }
        while (e.hasNext()) {
            var e1: Entity = e.next();
            var41 = (e1.cx + e1.xr) * 24.0;
            var49 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5;
            if ((var41 - inf) * (var41 - inf) + (var49 - x) * (var49 - x) <= 2304.0) {
                var e1Cd: tool.Cooldown = e1.cd;
                var var60: Int = 1835008000 | (this.__uid & 2097151);
                var var63: Float = 0.5 * e1.cd.baseFps;
                if (e1Cd.fastCheck.exists(var60)) {
                    var25 = true;
                } else {
                    var68 = Math.ffloor(var63 * 1000.0) / 1000.0;
                    get2 = e1Cd.fastCheck.get(var60);
                    if (get2 == null || !(var68 < get2.frames) || !false) {
                        if (var68 <= 0.0 && get2 != null) {
                            if (get2 != null) {
                                e1Cd.cdList.remove(get2);
                                get2.frames = 0.0;
                                e1Cd.fastCheck.remove(get2.k);
                            }
                        } else {
                            if (get2 != null) {
                                get2.frames = var68;
                            } else {
                                cdInst = new tool.Cooldown.CdInst(var60, var68);
                                e1Cd.fastCheck.set(var60, cdInst);
                                e1Cd.cdList.push(cdInst);
                            }
                        }
                    }
                    var25 = false;
                }
                var81 = !var25;
            } else {
                var81 = false;
            }
            if (var81) {
                var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf4.power, null);
                a.addTag(7);
                a.addTag(9);
                a.addTag(14);
                tool.atk.AttackUtils.hit(a, e1);
            }
        }
        return;
    };
        atk4.dynOnChargeComplete = () -> {
        var cdInst: tool.Cooldown.CdInst;
        var cx: Int;
        var var35: LevelMap;
        var var162: en.mob.boss.Behemoth;
        var cy2: Int;
        var var165: Int;
        var var36: LevelMap;
        var cy3: Int;
        var var38: Bool;
        var delayer2: Delayer;
        var var41: ((Float, Float) -> Void);
        var var204: Float;
        var var209: en.mob.boss.Behemoth;
        var var210: pr.Level;
        var map2: LevelMap;
        var var212: en.mob.boss.Behemoth;
        var cy4: Int;
        var var244: LevelMap;
        var var247: en.mob.boss.Behemoth;
        var cy5: Int;
        var var250: Int;
        var var270: LevelMap;
        var cy6: Int;
        var var291: Bool;
        var delayer3: Delayer;
        var var294: ((Float, Float) -> Void);
        var var295: Float;
        var var300: en.mob.boss.Behemoth;
        var var301: pr.Level;
        var map3: LevelMap;
        var var303: en.mob.boss.Behemoth;
        var cy7: Int;
        var cd2: tool.Cooldown = this.cd;
        var var47: Float = Math.ffloor(this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1459617792);
        if (get2 == null || !(var47 < get2.frames) || !false) {
            if (var47 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var47;
                } else {
                    cdInst = new tool.Cooldown.CdInst(1459617792, var47);
                    cd2.fastCheck.set(1459617792, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        atk4.playReleaseSfx(null, null, false, 0.0, null);
        var var21: Array<Int> = shockDir;
        var var61: en.mob.boss.Behemoth = this;
        var21[0] = var61.dir;
        this._level.fx.playEnmAnim("exportFxBehe/fxBeheAtkB", (this.cx + this.xr) * 24.0 + shockDir[0] * 45, (this.cy + this.yr) * 24.0 - this.hei * 0.5 - 7.0, shockDir[0], 1.5, atk4.getCastSpeed(), null);
        this._level.fx.dispLine((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, (shockDir[0] == 1 ? 0.85 : 2.29), 96.0);
        var var151: Int = Std.int(cast(dist, Float) + minDist);
        for (d in 0...var151) {
            cx = this.cx + d * shockDir[0];
            if (this._level == null) {
                var35 = null;
            } else {
                var35 = this._level.map;
            }
            var162 = this;
            cy2 = var162.cy;
            var165 = var162.cy + 1;
            if (cx < 0 || cx >= var35.wid || var165 < 0 || var165 >= var35.hei || var35.collisions[cx + var165 * var35.wid] & 1 != 0) {
                if (this._level == null) {
                    var36 = null;
                } else {
                    var36 = this._level.map;
                }
                cy3 = this.cy;
                var38 = cx < 0 || cx >= var36.wid || cy3 < 0 || cy3 >= var36.hei || var36.collisions[cx + cy3 * var36.wid] & 1 != 0;
            } else {
                var38 = true;
            }
            if (var38) {
                break;
            }
            delayer2 = atk4.delayer;
            var41 = shockWaveHit;
            var204 = cx;
            var209 = this;
            var210 = var209._level;
            map2 = var209._level.map;
            var212 = this;
            cy4 = var212.cy;
            delayer2.addS(null, () -> __anon_28982(__ClosureCtx_12071.Ctx(var41, (var204 + 0.5) * 24.0, (map2.getGroundY(cx, var212.cy) + 1) * 24)), d * 0.05);
        }
        var var230: Int = Std.int(cast(dist, Float) + minDist);
        for (d in 0...var230) {
            cx = this.cx + -d * shockDir[0];
            if (this._level == null) {
                var244 = null;
            } else {
                var244 = this._level.map;
            }
            var247 = this;
            cy5 = var247.cy;
            var250 = var247.cy + 1;
            if (cx < 0 || cx >= var244.wid || var250 < 0 || var250 >= var244.hei || var244.collisions[cx + var250 * var244.wid] & 1 != 0) {
                if (this._level == null) {
                    var270 = null;
                } else {
                    var270 = this._level.map;
                }
                cy6 = this.cy;
                var291 = cx < 0 || cx >= var270.wid || cy6 < 0 || cy6 >= var270.hei || var270.collisions[cx + cy6 * var270.wid] & 1 != 0;
            } else {
                var291 = true;
            }
            if (var291) {
                break;
            }
            delayer3 = atk4.delayer;
            var294 = shockWaveHit;
            var295 = cx;
            var300 = this;
            var301 = var300._level;
            map3 = var300._level.map;
            var303 = this;
            cy7 = var303.cy;
            delayer3.addS(null, () -> __anon_28983(__ClosureCtx_12071.Ctx(var294, (var295 + 0.5) * 24.0, (map3.getGroundY(cx, var303.cy) + 1) * 24)), d * 0.05);
        }
        return;
    };
        atk4.getSameSkillLockDuration = (chargeF, cooldownF) -> chargeF + cooldownF + 60.0 * cast(inf4.props.duration2, Float);
        atk4.canUse = function(): Bool {
        if (this.bossRushModifiers.enabled && this.bossRushModifiers.bossRushClone != null && this.bossRushModifiers.bossRushClone.cd != null) {
            if (!this.bossRushModifiers.bossRushClone.cd.fastCheck.exists(1226833920)) {
                return !this.bossRushModifiers.bossRushClone.cd.fastCheck.exists(1459617792);
            }
            return false;
        }
        return true;
    };
        if (this.bossLevel < 4) {
            return;
        }
        var inf7: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("jump");
        var atk7: tool.skill.OldMobSkill = super.createOldMobSkill(inf7);
        atk7.addFrontRect(50.0, 5.0, cast 0, -0.5, null);
        atk7.dynOnChargeStart = () -> {
        atk7.playChargeSfx(null, null, false, 0.0, null);
        this.spr.get_anim().play("behemothLand", null, null).loop(null);
        return;
    };
        atk7.dynOnExecute = (inf) -> {
        var cdInst: tool.Cooldown.CdInst;
        atk7.playReleaseSfx(null, null, false, 0.0, null);
        var play2: AnimManager = this.spr.get_anim().play("behemothFall", null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = 0.5;
        }
        var fx: HParticle = this._level.fx.playAnimOld("fxAirDash", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, 1, 0.5, cast 1, false);
        fx.a = 0.4;
        var fxT: h2d.Tile = fx.t;
        fxT.dx = -Std.int(0.5 * fxT.width);
        fxT.dy = -Std.int(0.7 * fxT.height);
        fx.animXr = 0.5;
        fx.animYr = 0.7;
        this.get_mvWalk().hJump(this.dir * (cast(inf7.props.distance, Float) + 3.0), 1.2, 2.5, false);
        this.cd._setS(1226833920, 0.2, false);
        this.isJumping = true;
        return;
    };
        atk7.canUse = function(): Bool {
        if (this.bossRushModifiers.enabled && this.bossRushModifiers.bossRushClone != null && this.bossRushModifiers.bossRushClone.cd != null) {
            if (!this.cd.fastCheck.exists(1832910848) && !this.bossRushModifiers.bossRushClone.cd.fastCheck.exists(1226833920)) {
                return !this.bossRushModifiers.bossRushClone.cd.fastCheck.exists(1459617792);
            }
            return false;
        }
        return true;
    };
        if (this.bossLevel < 5) {
            return;
        }
        this.multGlobalCD = 1.0;
        if (this.bossLevel < 6) {
            return;
        }
        this.multGlobalCD = 0.5;
    }

    public override function onScream(): Void {
        super.onScream();
        if (this.shouldScream) {
            this._level.viewport.shakeS(0.0, 1.0, 3.0);
            this._level.fx.behemothScream(this.get_headX() + 20 * this.dir, this.get_headY() + 35.0, this.dir, 0.5);
            this.spr.get_anim().play("behemothShout", null, null);
            var audioTmp2 = this._level.lAudio;
            var loaderTmp2 = hxd.Res.get_loader();
            audioTmp2.playEvent((cast loaderTmp2.loadCache("sfx/enm/enm_behemoth_shout.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
            var cd2: tool.Cooldown = this.cd;
            cd2._setF(1837105152, 0.5 * this.cd.baseFps, false);
        }
    }

    public override function canLevelUp(): Bool {
        if (!this.isJumping) {
            return super.canLevelUp();
        }
        return false;
    }

    public override function bossLevelUp(): Void {
        super.bossLevelUp();
        if (this.shouldScream) {
            super.setAffectS(28, 2.0);
        }
    }

    public override function onLand(f: Float): Void {
        super.onLand(f);
        if (f > 0.1) {
            var audioTmp3 = this._level.lAudio;
            var loaderTmp3 = hxd.Res.get_loader();
            audioTmp3.playEventOn((cast loaderTmp3.loadCache("sfx/enm/enm_behemoth_land.wav", hxd.res.Sound) : hxd.res.Sound), this, null, null, null);
            this._level.viewport.shakeS(0.0, 0.75, 0.5);
        }
        if (this.onLandCb != null) {
            this.onLandCb();
        }
    }

    public override function onCooldownEnd(k: String, idx: Int): Void {
        super.onCooldownEnd(k, idx);
        if (k == "blazeArmor") {
            var audioTmp4 = this._level.lAudio;
            var loaderTmp4 = hxd.Res.get_loader();
            audioTmp4.playEventOn((cast loaderTmp4.loadCache("sfx/enm/enm_behemoth_auraend.wav", hxd.res.Sound) : hxd.res.Sound), this, null, null, null);
        }
        if (k == "screamBump") {
            for (h in (cast pr.Level.inlineL41(this._level.entitiesByClass, 60929) : Array<en.Hero>)) {
                var var23: Float;
                if (h == null) {
                    var23 = 99999.0;
                } else {
                    var var38: Float;
                    if (h == null) {
                        var38 = 99999.0;
                    } else {
                        var var45: Float;
                        var45 = this.cx + this.xr - (h.cx + h.xr);
                        var var58: Float;
                        var58 = this.cy + this.yr - 0.020833333333333332 * this.hei - (h.cy + h.yr - 0.020833333333333332 * h.hei);
                        var38 = var45 * var45 + var58 * var58;
                    }
                    var23 = Math.sqrt(var38);
                }
                if (var23 <= 5.0) {
                    h.setAffectS(8, 1.0);
                    var var66: Int;
                    if (h == null) {
                        var66 = this.dir;
                    } else {
                        var66 = ((h.cx + h.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                    }
                    h.bump(var66 * (0.6 + Math.random() * 0.20000000000000007), 0.0, null);
                }
            }
        }
        if (k == "delayedKill") {
            super.kill();
        }
    }

    public override function onTouch(e: Entity): Void {
        var var54: Bool;
        if (this.bossRushModifiers.bossRushClone != null && e == this.bossRushModifiers.bossRushClone) {
            var cd2: tool.Cooldown = this.cd;
            var var38: Int = 1728053248 | (e.__uid & 2097151);
            var cdBaseFps: Float = this.cd.baseFps;
            var var13: Bool;
            if (cd2.fastCheck.exists(var38)) {
                var13 = true;
            } else {
                cd2._setF(var38, cdBaseFps, false);
                var13 = false;
            }
            var54 = !var13;
        } else {
            var54 = false;
        }
        if (var54) {
            var distX: Float = (e.cx + e.xr) * 24.0 - (this.cx + this.xr) * 24.0;
            var distY: Float = (e.cy + e.yr) * 24.0 - e.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5);
            var d: Float = distX * distX + distY * distY;
            var r: Float = this.radius + e.radius;
            var a1: Float = Math.atan2(distY, distX);
            var base: Float = this.circularRepel * (r * 2.0 - Math.sqrt(d)) * 0.041666666666666664;
            var cachedCoef: Float = Math.cos(a1) * base;
            var ratio: Float = super.get_weight() * super.getAdjustedWeightFactor(e) / (e.get_weight() * e.getAdjustedWeightFactor(this));
            if (ratio <= 0.2) {
                ratio = 0.0;
            }
            if (ratio >= 0.8) {
                ratio = 1.0;
            }
            e.dx += cachedCoef * ratio;
            var eCd: tool.Cooldown = e.cd;
            var var111: Int = 1709178880 | (this.__uid & 2097151);
            eCd._setF(var111, 0.1 * e.cd.baseFps, false);
        }
        super.onTouch(e);
        var var171: Bool;
        if (e._targetable && super.isOpponent(e) && this.isJumping) {
            var cd3: tool.Cooldown = this.cd;
            var var144: Int = 1728053248 | (e.__uid & 2097151);
            var cdBaseFps2: Float = this.cd.baseFps;
            var var149: Bool;
            if (cd3.fastCheck.exists(var144)) {
                var149 = true;
            } else {
                cd3._setF(var144, cdBaseFps2, false);
                var149 = false;
            }
            var171 = !var149;
        } else {
            var171 = false;
        }
        if (var171) {
            var var173: Int;
            if (e == null) {
                var173 = this.dir;
            } else {
                var173 = ((e.cx + e.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
            }
            if (var173 == this.dir && !super.moveBlocked()) {
                var a: tool.atk.AttackData;
                a = tool.atk.AttackUtils.createFromMobAndHit(this, super.getOldSkillInfos("jump").power, null, e);
                var f: Float;
                f = (a.isSuccess() ? 1.0 : 0.3);
                e.bump(this.dir * f * 0.6, -0.07 * f, null);
            }
        }
    }

    public override function onHorizontalStep(): Void {
        super.onHorizontalStep();
        var walkPhase2: Bool = this.walkPhase;
        this.walkPhase = !walkPhase2;
        this.spr.get_anim().play("behemothWalk" + (this.walkPhase ? "A" : "B"), null, null);
    }

    public function canWalkTo(target: Entity): Bool {
        var var22: Bool;
        if (this.bossRushModifiers.enabled && this.bossRushModifiers.bossRushClone != null) {
            var bossRushModifiersBossRushClone: en.mob.boss.Behemoth = this.bossRushModifiers.bossRushClone;
            var22 = bossRushModifiersBossRushClone.life > 0 && !bossRushModifiersBossRushClone.destroyed;
        } else {
            var22 = false;
        }
        if (var22) {
            var var17: Bool;
            if (this.dir == this.bossRushModifiers.bossRushClone.dir) {
                var var8: Float;
                if (target == null) {
                    var8 = 99999.0;
                } else {
                    var var27: Float;
                    if (target == null) {
                        var27 = 99999.0;
                    } else {
                        var var34: Float;
                        var34 = this.cx + this.xr - (target.cx + target.xr);
                        var var47: Float;
                        var47 = this.cy + this.yr - 0.020833333333333332 * this.hei - (target.cy + target.yr - 0.020833333333333332 * target.hei);
                        var27 = var34 * var34 + var47 * var47;
                    }
                    var8 = Math.sqrt(var27);
                }
                var bossRushModifiersBossRushClone2: en.mob.boss.Behemoth;
                bossRushModifiersBossRushClone2 = this.bossRushModifiers.bossRushClone;
                var var55: Float;
                if (target == null) {
                    var55 = 99999.0;
                } else {
                    var var57: Float;
                    if (target == null) {
                        var57 = 99999.0;
                    } else {
                        var var67: Float;
                        var67 = bossRushModifiersBossRushClone2.cx + bossRushModifiersBossRushClone2.xr - (target.cx + target.xr);
                        var var81: Float;
                        var81 = bossRushModifiersBossRushClone2.cy + bossRushModifiersBossRushClone2.yr - 0.020833333333333332 * bossRushModifiersBossRushClone2.hei - (target.cy + target.yr - 0.020833333333333332 * target.hei);
                        var57 = var67 * var67 + var81 * var81;
                    }
                    var55 = Math.sqrt(var57);
                }
                var17 = var8 > var55;
            } else {
                var17 = false;
            }
            var var18: Bool;
            if (var17) {
                var bossRushModifiersBossRushClone3: en.mob.boss.Behemoth;
                bossRushModifiersBossRushClone3 = this.bossRushModifiers.bossRushClone;
                var var89: Float;
                if (bossRushModifiersBossRushClone3 == null) {
                    var89 = 99999.0;
                } else {
                    var var91: Float;
                    if (bossRushModifiersBossRushClone3 == null) {
                        var91 = 99999.0;
                    } else {
                        var var101: Float;
                        var101 = this.cx + this.xr - (bossRushModifiersBossRushClone3.cx + bossRushModifiersBossRushClone3.xr);
                        var var116: Float;
                        var116 = this.cy + this.yr - 0.020833333333333332 * this.hei - (bossRushModifiersBossRushClone3.cy + bossRushModifiersBossRushClone3.yr - 0.020833333333333332 * bossRushModifiersBossRushClone3.hei);
                        var91 = var101 * var101 + var116 * var116;
                    }
                    var89 = Math.sqrt(var91);
                }
                var18 = var89 < 5.0;
            } else {
                var18 = false;
            }
            if (var18) {
                return false;
            }
        }
        return true;
    }

    public override function behaviourAi(): Void {
        if (this.nemesisTarget != null) {
            if (this.move.canGoto(this.nemesisTarget.cx, this.cy)) {
                super.setAttackTarget(this.nemesisTarget);
                if (this.canWalkTo(this.nemesisTarget)) {
                    this.move.goto(this.nemesisTarget.cx, this.cy);
                }
            } else {
                if (this.aTarget == null || !this.move.goto(this.aTarget.cx, this.cy)) {
                    var doorSocle: en.active.EtheralDoorSocle;
                    doorSocle = super.getNearestEtheralDoor();
                    if (doorSocle != null) {
                        super.setAttackTarget(doorSocle);
                        this.move.goto(doorSocle.cx, this.cy);
                    }
                }
            }
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (super.isReady()) {
            var var21: Bool;
            if (!this.cd.fastCheck.exists(1226833920) && this.isJumping) {
                if (this._level != null) {
                    var var7: LevelMap;
                    if (this._level == null) {
                        var7 = null;
                    } else {
                        var7 = this._level.map;
                    }
                    if (var7 != null) {
                        var var53: LevelMap;
                        if (this._level == null) {
                            var53 = null;
                        } else {
                            var53 = this._level.map;
                        }
                        var cx2: Int;
                        cx2 = this.cx;
                        var var56: Int;
                        var56 = this.cy + 1;
                        var var80: LevelMap;
                        var var82: Int;
                        var var83: Int;
                        if (cx2 < 0 || cx2 >= var53.wid || var56 < 0 || var56 >= var53.hei || var53.collisions[cx2 + var56 * var53.wid] & 1 != 0) {
                            var yr2: Float;
                            yr2 = this.yr;
                            var var11: LevelMap;
                            if (this._level == null) {
                                var11 = null;
                            } else {
                                var11 = this._level.map;
                            }
                            var groundYr: Float;
                            groundYr = var11.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                            if (yr2 >= groundYr && this.dy == 0.0) {
                                var21 = true;
                            } else {
                                if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                    if (this._level == null) {
                                        var80 = null;
                                    } else {
                                        var80 = this._level.map;
                                    }
                                    var82 = this.cx;
                                    var83 = this.cy;
                                    var21 = var82 >= 0 && var82 < var80.wid && var83 >= 0 && var83 < var80.hei && var80.collisions[var82 + var83 * var80.wid] & 512 != 0;
                                } else {
                                    var21 = false;
                                }
                            }
                        } else {
                            if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                if (this._level == null) {
                                    var80 = null;
                                } else {
                                    var80 = this._level.map;
                                }
                                var82 = this.cx;
                                var83 = this.cy;
                                var21 = var82 >= 0 && var82 < var80.wid && var83 >= 0 && var83 < var80.hei && var80.collisions[var82 + var83 * var80.wid] & 512 != 0;
                            } else {
                                var21 = false;
                            }
                        }
                    } else {
                        var21 = false;
                    }
                } else {
                    var21 = false;
                }
            } else {
                var21 = false;
            }
            if (var21) {
                this.isJumping = false;
            }
            if (this.cd.fastCheck.exists(1828716544)) {
                var e: tool.Team.TeamIterator;
                if (this._team == null) {
                    e = null;
                } else {
                    var var103: tool.Team;
                    var103 = this._team;
                    e = var103.opponentsIterator.reset(var103);
                }
                while (e.hasNext()) {
                    var e1: Entity;
                    e1 = e.next();
                    var blazeArea2: tool.Area;
                    blazeArea2 = this.blazeArea;
                    var var110: Bool;
                    if (e1.life > 0 && !e1.destroyed) {
                        if (e1.useRectHitbox) {
                            if (blazeArea2.isCircle) {
                                var var113: Float;
                                if (blazeArea2.relativeTo == null) {
                                    var113 = blazeArea2.x;
                                } else {
                                    var relativeTo2: Entity;
                                    relativeTo2 = blazeArea2.relativeTo;
                                    var113 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + blazeArea2.x * blazeArea2.relativeTo.dir;
                                }
                                var var35: Bool;
                                if (var113 >= (e1.cx + e1.xr) * 24.0 - e1.radius - blazeArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                    var var141: Float;
                                    if (blazeArea2.relativeTo == null) {
                                        var141 = blazeArea2.x;
                                    } else {
                                        var relativeTo3: Entity;
                                        relativeTo3 = blazeArea2.relativeTo;
                                        var141 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + blazeArea2.x * blazeArea2.relativeTo.dir;
                                    }
                                    var35 = var141 < (e1.cx + e1.xr) * 24.0 + e1.radius + blazeArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var35 = false;
                                }
                                var var40: Bool;
                                if (var35) {
                                    var var172: Float;
                                    if (blazeArea2.relativeTo == null) {
                                        var172 = blazeArea2.y;
                                    } else {
                                        if (blazeArea2.relativeTo.affects[0].length > 0) {
                                            var relativeTo4: Entity;
                                            relativeTo4 = blazeArea2.relativeTo;
                                            var172 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - blazeArea2.relativeTo.hei * 0.5 + blazeArea2.y;
                                        } else {
                                            var relativeTo5: Entity;
                                            relativeTo5 = blazeArea2.relativeTo;
                                            var172 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + blazeArea2.y;
                                        }
                                    }
                                    var40 = var172 >= (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 - e1.hei * 0.5 - blazeArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var40 = false;
                                }
                                if (var40) {
                                    var var229: Float;
                                    if (blazeArea2.relativeTo == null) {
                                        var229 = blazeArea2.y;
                                    } else {
                                        if (blazeArea2.relativeTo.affects[0].length > 0) {
                                            var relativeTo6: Entity;
                                            relativeTo6 = blazeArea2.relativeTo;
                                            var229 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - blazeArea2.relativeTo.hei * 0.5 + blazeArea2.y;
                                        } else {
                                            var relativeTo7: Entity;
                                            relativeTo7 = blazeArea2.relativeTo;
                                            var229 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + blazeArea2.y;
                                        }
                                    }
                                    var110 = var229 < (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 + e1.hei * 0.5 + blazeArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var110 = false;
                                }
                            } else {
                                var var291: Float;
                                if (blazeArea2.relativeTo == null) {
                                    var291 = blazeArea2.x;
                                } else {
                                    var relativeTo8: Entity;
                                    relativeTo8 = blazeArea2.relativeTo;
                                    var291 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + blazeArea2.x * blazeArea2.relativeTo.dir;
                                }
                                var var342: Bool;
                                if (var291 >= (e1.cx + e1.xr) * 24.0 - e1.radius - blazeArea2.widPx * 0.5) {
                                    var var317: Float;
                                    if (blazeArea2.relativeTo == null) {
                                        var317 = blazeArea2.x;
                                    } else {
                                        var relativeTo9: Entity;
                                        relativeTo9 = blazeArea2.relativeTo;
                                        var317 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + blazeArea2.x * blazeArea2.relativeTo.dir;
                                    }
                                    var342 = var317 < (e1.cx + e1.xr) * 24.0 + e1.radius + blazeArea2.widPx * 0.5;
                                } else {
                                    var342 = false;
                                }
                                var var397: Bool;
                                if (var342) {
                                    var var344: Float;
                                    if (blazeArea2.relativeTo == null) {
                                        var344 = blazeArea2.y;
                                    } else {
                                        if (blazeArea2.relativeTo.affects[0].length > 0) {
                                            var relativeTo10: Entity;
                                            relativeTo10 = blazeArea2.relativeTo;
                                            var344 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - blazeArea2.relativeTo.hei * 0.5 + blazeArea2.y;
                                        } else {
                                            var relativeTo11: Entity;
                                            relativeTo11 = blazeArea2.relativeTo;
                                            var344 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + blazeArea2.y;
                                        }
                                    }
                                    var397 = var344 >= (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 - e1.hei * 0.5 - blazeArea2.heiPx * 0.5;
                                } else {
                                    var397 = false;
                                }
                                if (var397) {
                                    var var399: Float;
                                    if (blazeArea2.relativeTo == null) {
                                        var399 = blazeArea2.y;
                                    } else {
                                        if (blazeArea2.relativeTo.affects[0].length > 0) {
                                            var relativeTo12: Entity;
                                            relativeTo12 = blazeArea2.relativeTo;
                                            var399 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - blazeArea2.relativeTo.hei * 0.5 + blazeArea2.y;
                                        } else {
                                            var relativeTo13: Entity;
                                            relativeTo13 = blazeArea2.relativeTo;
                                            var399 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + blazeArea2.y;
                                        }
                                    }
                                    var110 = var399 < (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 + e1.hei * 0.5 + blazeArea2.heiPx * 0.5;
                                } else {
                                    var110 = false;
                                }
                            }
                        } else {
                            if (blazeArea2.isCircle) {
                                var var457: Float;
                                if (blazeArea2.relativeTo == null) {
                                    var457 = blazeArea2.x;
                                } else {
                                    var relativeTo14: Entity;
                                    relativeTo14 = blazeArea2.relativeTo;
                                    var457 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + blazeArea2.x * blazeArea2.relativeTo.dir;
                                }
                                var var473: Float;
                                if (blazeArea2.relativeTo == null) {
                                    var473 = blazeArea2.y;
                                } else {
                                    if (blazeArea2.relativeTo.affects[0].length > 0) {
                                        var relativeTo15: Entity;
                                        relativeTo15 = blazeArea2.relativeTo;
                                        var473 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - blazeArea2.relativeTo.hei * 0.5 + blazeArea2.y;
                                    } else {
                                        var relativeTo16: Entity;
                                        relativeTo16 = blazeArea2.relativeTo;
                                        var473 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + blazeArea2.y;
                                    }
                                }
                                var var515: Float;
                                var515 = (e1.cx + e1.xr) * 24.0;
                                var var525: Float;
                                var525 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5;
                                var110 = (var457 - var515) * (var457 - var515) + (var473 - var525) * (var473 - var525) <= (blazeArea2.widPx / 24.0 * 24.0 * 0.5 + e1.radius) * (blazeArea2.widPx / 24.0 * 24.0 * 0.5 + e1.radius);
                            } else {
                                var var553: Float;
                                if (blazeArea2.relativeTo == null) {
                                    var553 = blazeArea2.x;
                                } else {
                                    var relativeTo17: Entity;
                                    relativeTo17 = blazeArea2.relativeTo;
                                    var553 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + blazeArea2.x * blazeArea2.relativeTo.dir;
                                }
                                var var611: Bool;
                                if ((e1.cx + e1.xr) * 24.0 >= var553 - blazeArea2.widPx * 0.5 - e1.radius * 0.75) {
                                    var var583: Float;
                                    if (blazeArea2.relativeTo == null) {
                                        var583 = blazeArea2.x;
                                    } else {
                                        var relativeTo18: Entity;
                                        relativeTo18 = blazeArea2.relativeTo;
                                        var583 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + blazeArea2.x * blazeArea2.relativeTo.dir;
                                    }
                                    var611 = (e1.cx + e1.xr) * 24.0 < var583 + blazeArea2.widPx * 0.5 + e1.radius * 0.75;
                                } else {
                                    var611 = false;
                                }
                                var var669: Bool;
                                if (var611) {
                                    var var614: Float;
                                    if (blazeArea2.relativeTo == null) {
                                        var614 = blazeArea2.y;
                                    } else {
                                        if (blazeArea2.relativeTo.affects[0].length > 0) {
                                            var relativeTo19: Entity;
                                            relativeTo19 = blazeArea2.relativeTo;
                                            var614 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - blazeArea2.relativeTo.hei * 0.5 + blazeArea2.y;
                                        } else {
                                            var relativeTo20: Entity;
                                            relativeTo20 = blazeArea2.relativeTo;
                                            var614 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + blazeArea2.y;
                                        }
                                    }
                                    var669 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 >= var614 - blazeArea2.heiPx * 0.5 - e1.radius * 0.75;
                                } else {
                                    var669 = false;
                                }
                                if (var669) {
                                    var var672: Float;
                                    if (blazeArea2.relativeTo == null) {
                                        var672 = blazeArea2.y;
                                    } else {
                                        if (blazeArea2.relativeTo.affects[0].length > 0) {
                                            var relativeTo21: Entity;
                                            relativeTo21 = blazeArea2.relativeTo;
                                            var672 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - blazeArea2.relativeTo.hei * 0.5 + blazeArea2.y;
                                        } else {
                                            var relativeTo22: Entity;
                                            relativeTo22 = blazeArea2.relativeTo;
                                            var672 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + blazeArea2.y;
                                        }
                                    }
                                    var110 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 < var672 + blazeArea2.heiPx * 0.5 + e1.radius * 0.75;
                                } else {
                                    var110 = false;
                                }
                            }
                        }
                    } else {
                        var110 = false;
                    }
                    if (var110) {
                        if (!this.cd._hasSetF(1839202304, 0.1 * this.cd.baseFps, false)) {
                            var a: tool.atk.AttackData;
                            a = tool.atk.AttackUtils.createFromMob(this, 2, null);
                            a.addTag(7);
                            a.addTag(0);
                            tool.atk.AttackUtils.hit(a, e1);
                        }
                    }
                }
            }
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.isJumping) {
            this._level.fx.tailLine(this, 16711680, 1.0, 3.0, null);
        }
        if (this.cd.fastCheck.exists(1828716544) && !this.cd._hasSetF(1841299456, 0.06 * this.cd.baseFps, false)) {
            this._level.fx.behemothBlazeArmor(this, this.blazeArea.widPx / 24.0 * 24.0 * 0.5, 16711680);
        }
    }

    public function applyBossRushModifier(bossRushProps: { @:optional var buff: Null<Float>; @:optional var cd: Null<Float>; @:optional var charge: Null<Float>; @:optional var delay: Null<Float>; @:optional var extraAtk: Null<Bool>; @:optional var extraMob0: Null<Bool>; @:optional var extraMob1: Null<Bool>; @:optional var heal: Null<Float>; @:optional var invincibility: Null<Bool>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var mul: Null<Float>; @:optional var speed: Null<Float>; @:optional var teleportExit: Null<Bool>; }): Void {
        this.bossRushModifiers.enabled = true;
        this.shouldScream = false;
        super.initLife(this.maxLife * 0.8 * tool.bossRush.BossRushMode.getBossLifePrctModifier(), null);
        this.bossLevel = (pr.Game.ME.user.br_numActivated() < 5 ? 3 : 6);
        this.initSkills();
        var length2: Int = (pr.Level.inlineL41(this._level.entitiesByClass, 13045) : Array<Dynamic>).length;
        if (length2 < 2) {
            var var44: Float = (this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0;
            var behemoth2: en.mob.boss.Behemoth = new en.mob.boss.Behemoth(this._level, this.cx + 1, this.cy, Std.int(var44), this.trueLifeTier);
            behemoth2.init();
            this.bossRushModifiers.bossRushClone = behemoth2;
            this.bossRushModifiers.bossRushClone.visible = false;
            HUD.ME.initBossBar(this, [this.bossRushModifiers.bossRushClone]);
            super.setColorMap("behemoth", "bossRushHard", null);
            this.bossRushModifiers.bossRushClone.setColorMap("behemoth", "bossRushHardB", null);
        } else {
            if (this.bossRushModifiers.bossRushClone == null) {
                for (beh in (cast pr.Level.inlineL41(this._level.entitiesByClass, 13045) : Array<en.mob.boss.Behemoth>)) {
                    if (beh != this) {
                        this.bossRushModifiers.bossRushClone = beh;
                    }
                }
            }
        }
    }

    public override function setReady(): Void {
        super.setReady();
        if (this.bossRushModifiers.bossRushClone != null && !this.bossRushModifiers.bossRushClone.isReady()) {
            this.bossRushModifiers.bossRushClone.setReady();
            this.bossRushModifiers.bossRushClone.enableAllPhysics();
            super.enableBar(10557440, true);
            this.bossRushModifiers.bossRushClone.enableBar(10557440, true);
        }
    }

    public override function setNemesisTarget(e: Entity): Void {
        super.setNemesisTarget(e);
        if (this.bossRushModifiers.bossRushClone != null && this.bossRushModifiers.bossRushClone.nemesisTarget == null) {
            this.bossRushModifiers.bossRushClone.setNemesisTarget(e);
        }
    }

    public override function getCLID(): Int {
        return en.mob.boss.Behemoth.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var var3: Int = (this.walkPhase ? 1 : 0);
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
            (@:privateAccess out2.__expand(0));
        }
        var b2: hl.Bytes = (@:privateAccess out2.b);
        var pos2: Int = (@:privateAccess out2.pos);
        @:privateAccess out2.pos = pos2 + 1;
        b2[pos2] = var3;
        var var19: Int = (this.isJumping ? 1 : 0);
        var out3: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
            (@:privateAccess out3.__expand(0));
        }
        var b3: hl.Bytes = (@:privateAccess out3.b);
        var pos3: Int = (@:privateAccess out3.pos);
        @:privateAccess out3.pos = pos3 + 1;
        b3[pos3] = var19;
        var var29: Int = (this.shouldScream ? 1 : 0);
        var out4: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
            (@:privateAccess out4.__expand(0));
        }
        var b4: hl.Bytes = (@:privateAccess out4.b);
        var pos4: Int = (@:privateAccess out4.pos);
        @:privateAccess out4.pos = pos4 + 1;
        b4[pos4] = var29;
        var v: { var bossRushClone: en.mob.boss.Behemoth; var enabled: Bool; } = this.bossRushModifiers;
        if (v == null) {
            var out5: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out5.pos) == (@:privateAccess out5.size)) {
                (@:privateAccess out5.__expand(0));
            }
            var b5: hl.Bytes = (@:privateAccess out5.b);
            var pos5: Int = (@:privateAccess out5.pos);
            @:privateAccess out5.pos = pos5 + 1;
            b5[pos5] = 0;
        } else {
            var fbits: Int = 0;
            if (v.bossRushClone != null) {
                fbits = fbits | 1;
            }
            var var50: Int = fbits + 1;
            if (fbits + 1 >= 0 && fbits + 1 < 128) {
                var out6: haxe.io.BytesBuffer;
                out6 = __ctx.out;
                if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
                    (@:privateAccess out6.__expand(0));
                }
                var b6: hl.Bytes;
                b6 = (@:privateAccess out6.b);
                var pos6: Int;
                pos6 = (@:privateAccess out6.pos);
                @:privateAccess out6.pos = pos6 + 1;
                b6[pos6] = var50;
            } else {
                var out7: haxe.io.BytesBuffer;
                out7 = __ctx.out;
                if ((@:privateAccess out7.pos) == (@:privateAccess out7.size)) {
                    (@:privateAccess out7.__expand(0));
                }
                var b7: hl.Bytes;
                b7 = (@:privateAccess out7.b);
                var pos7: Int;
                pos7 = (@:privateAccess out7.pos);
                @:privateAccess out7.pos = pos7 + 1;
                b7[pos7] = 128;
                var out8: haxe.io.BytesBuffer;
                out8 = __ctx.out;
                if ((@:privateAccess out8.size) < (@:privateAccess out8.pos) + 4) {
                    (@:privateAccess out8.__expand(0));
                }
                (@:privateAccess out8.b).setI32((@:privateAccess out8.pos), var50);
                @:privateAccess out8.pos += 4;
            }
            if (fbits & 1 != 0) {
                __ctx.addKnownRef(v.bossRushClone);
            }
            var var84: Int = (v.enabled ? 1 : 0);
            var out9: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out9.pos) == (@:privateAccess out9.size)) {
                (@:privateAccess out9.__expand(0));
            }
            var b8: hl.Bytes = (@:privateAccess out9.b);
            var pos8: Int = (@:privateAccess out9.pos);
            @:privateAccess out9.pos = pos8 + 1;
            b8[pos8] = var84;
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("walkPhase");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("isJumping");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("shouldScream");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("bossRushModifiers");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PObj([{ name: "bossRushClone", opt: false, type: hxbit.PropTypeDesc.PSerializable("en.mob.boss.Behemoth") }, { name: "enabled", opt: false, type: hxbit.PropTypeDesc.PBool }]));
        schema.isFinal = hxbit.Serializer.isClassFinal(en.mob.boss.Behemoth.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.walkPhase = false;
        this.isJumping = false;
        this.shouldScream = true;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        this.walkPhase = __ctx.input.get(__ctx.inPos++) != 0;
        this.isJumping = __ctx.input.get(__ctx.inPos++) != 0;
        this.shouldScream = __ctx.input.get(__ctx.inPos++) != 0;
        var var36: Int = __ctx.input.get(__ctx.inPos++);
        if (var36 == 128) {
            var36 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var fbits: Int = var36;
        if (var36 == 0) {
            this.bossRushModifiers = null;
        } else {
            fbits--;
            var bossRushClone: en.mob.boss.Behemoth = null;
            if (fbits & 1 != 0) {
                bossRushClone = (cast __ctx.getRef(en.mob.boss.Behemoth, en.mob.boss.Behemoth.__clid) : en.mob.boss.Behemoth);
            }
            var enabled: Bool = __ctx.input.get(__ctx.inPos++) != 0;
            this.bossRushModifiers = { bossRushClone: bossRushClone, enabled: enabled };
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.boss.Behemoth.__eclids;
    }

    public dynamic function onLandCb(): Void {
    }

    public static function __anon_28957(gc: __ClosureCtx_14427): Void {
        (switch (gc) { case __ClosureCtx_14427.Ctx(_, __param): __param; }).spr.get_anim().play("lethalHit", null, null).stopOnLastFrame().onEnd(() -> (switch (gc) { case __ClosureCtx_14427.Ctx(__param, _): __param; }).cm.signal("anim"));
    }

    public static function __anon_28959(gc: __ClosureCtx_14427): Void {
        (switch (gc) { case __ClosureCtx_14427.Ctx(__param, _): __param; }).cm.__addParallel(() -> (switch (gc) { case __ClosureCtx_14427.Ctx(_, __param): __param; })._level.viewport.shakeS(0.1, 1.1, 3.0), 1600, null);
    }

    public static function __anon_28961(gc: __ClosureCtx_14427): Void {
        (switch (gc) { case __ClosureCtx_14427.Ctx(__param, _): __param; }).cm.__addParallel(() -> (switch (gc) { case __ClosureCtx_14427.Ctx(_, __param): __param; })._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/enm/stomp_floorbreak.wav", hxd.res.Sound) : hxd.res.Sound), ((switch (gc) { case __ClosureCtx_14427.Ctx(_, __param): __param; }).cx + (switch (gc) { case __ClosureCtx_14427.Ctx(_, __param): __param; }).xr) * 24.0, ((switch (gc) { case __ClosureCtx_14427.Ctx(_, __param): __param; }).cy + (switch (gc) { case __ClosureCtx_14427.Ctx(_, __param): __param; }).yr) * 24.0 - (switch (gc) { case __ClosureCtx_14427.Ctx(_, __param): __param; }).hei * 0.5, null, null, null), 1600, null);
    }

    public static function __anon_28963(): Void {
    }

    public static function __anon_28964(): Void {
    }

    public static function __anon_28975(arg0: __ClosureCtx_14435, inf: Float): Void {
        (switch (arg0) { case __ClosureCtx_14435.Ctx(_, _, __param): __param; }).playReleaseSfx(null, null, false, 0.0, null);
        (switch (arg0) { case __ClosureCtx_14435.Ctx(__param, _, _): __param; })._level.fx.radiusCase(((switch (arg0) { case __ClosureCtx_14435.Ctx(__param, _, _): __param; }).cx + (switch (arg0) { case __ClosureCtx_14435.Ctx(__param, _, _): __param; }).xr) * 24.0, ((switch (arg0) { case __ClosureCtx_14435.Ctx(__param, _, _): __param; }).cy + (switch (arg0) { case __ClosureCtx_14435.Ctx(__param, _, _): __param; }).yr) * 24.0 - (switch (arg0) { case __ClosureCtx_14435.Ctx(__param, _, _): __param; }).hei * 0.5, cast((switch (arg0) { case __ClosureCtx_14435.Ctx(_, __param, _): __param; }).props.distance, Float) * 24.0, 16711680, null);
        var cd2: tool.Cooldown = (switch (arg0) { case __ClosureCtx_14435.Ctx(__param, _, _): __param; }).cd;
        cd2._setF(1828716544, cast((switch (arg0) { case __ClosureCtx_14435.Ctx(_, __param, _): __param; }).props.duration, Float) * (switch (arg0) { case __ClosureCtx_14435.Ctx(__param, _, _): __param; }).cd.baseFps, false);
        (switch (arg0) { case __ClosureCtx_14435.Ctx(__param, _, _): __param; })._level.lAudio.playEventOn((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_behemoth_auraloop.wav", hxd.res.Sound) : hxd.res.Sound), (switch (arg0) { case __ClosureCtx_14435.Ctx(__param, _, _): __param; }), 0.5, null, null).holdWhile(function(): Bool {
        if (!(switch (arg0) { case __ClosureCtx_14435.Ctx(__param, _, _): __param; }).destroyed) {
            return (switch (arg0) { case __ClosureCtx_14435.Ctx(__param, _, _): __param; }).cd.fastCheck.exists(1828716544);
        }
        return false;
    }, true, 0.0, null);
    }

    public static function __anon_28982(f: __ClosureCtx_12071): Void {
        (switch (f) { case __ClosureCtx_12071.Ctx(__param, _, _): __param; })((switch (f) { case __ClosureCtx_12071.Ctx(_, __param, _): __param; }), (switch (f) { case __ClosureCtx_12071.Ctx(_, _, __param): __param; }));
    }

    public static function __anon_28983(f: __ClosureCtx_12071): Void {
        (switch (f) { case __ClosureCtx_12071.Ctx(__param, _, _): __param; })((switch (f) { case __ClosureCtx_12071.Ctx(_, __param, _): __param; }), (switch (f) { case __ClosureCtx_12071.Ctx(_, _, __param): __param; }));
    }
}
