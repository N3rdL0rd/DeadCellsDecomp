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
        this.levelUpSteps.push(cast { curLB: 1, lifeStep: 0.9, cond: null });
        this.levelUpSteps.push(cast { curLB: 2, lifeStep: 0.8, cond: null });
        this.levelUpSteps.push(cast { curLB: 3, lifeStep: 0.6, cond: null });
        this.levelUpSteps.push(cast { curLB: 4, lifeStep: 0.45, cond: null });
        this.levelUpSteps.push(cast { curLB: 5, lifeStep: 0.3, cond: null });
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
    }, true, null);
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
    }, true, null);
        this.spr.get_anim().registerStateAnim("behemothWalkIdleA", 0, null, () -> this.walkPhase, true, null);
        this.spr.get_anim().registerStateAnim("behemothWalkIdleB", 0, null, () -> !this.walkPhase, true, null);
        var anim: AnimManager = this.spr.get_anim();
        var var28: Array<String> = ["behemothWalkIdleA", "behemothWalkIdleB", "behemothWalkA", "behemothWalkB"];
        var var82: Null<Float> = 0.5;
        if (var82 == null) {
            var82 = 1.0;
        }
        var var87_src = ["behemothLand"];
        for (var87 in var87_src) {
            for (var90 in var28) {
                anim.registerTransition(var87, var90, "behemothRise", var82, false, null);
            }
        }
        var anim2: AnimManager = this.spr.get_anim();
        var var115: Array<String> = ["behemothWalkIdleA", "behemothWalkIdleB", "behemothWalkA", "behemothWalkB"];
        var var119_src = ["behemothEndClimb"];
        for (var119 in var119_src) {
            for (var125 in var115) {
                anim2.registerTransition(var119, var125, "behemothRise", 1.0, false, null);
            }
        }
        var anim3: AnimManager = this.spr.get_anim();
        var var153: Array<String> = ["behemothWalkIdleA", "behemothWalkIdleB", "behemothWalkA", "behemothWalkB"];
        var var157_src = ["behemothShout"];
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
        var var64: Float;
        var var65: Float;
        var var72: Float;
        var var85: Float;
        var var97: Int;
        var cdInst: tool.Cooldown.CdInst;
        var loots2: Array<Dynamic>;
        super.tryToPreventDeath(a, prevLife);
        this.life = 1;
        super.lockAiS(99999.0);
        super.interruptSkills();
        super.cancelVelocities();
        var cd2: tool.Cooldown = this.cd;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1828716544);
        if (get2 != null) {
            cd2.cdList.remove(get2);
            get2.frames = 0.0;
            cd2.fastCheck.remove(get2.k);
        }
        super.setAffectS(5, 99999.0, 0.0, null);
        if (this.isLast()) {
            Boot.ME.slowMo(1.5, 0.3, true, false);
        }
        var gameHero: en.Hero = this._level.game.hero;
        if (gameHero == null) {
            var64 = 99999.0;
        } else {
            if (gameHero == null) {
                var65 = 99999.0;
            } else {
                var72 = this.cx + this.xr - (gameHero.cx + gameHero.xr);
                var85 = this.cy + this.yr - 0.020833333333333332 * this.hei - (gameHero.cy + gameHero.yr - 0.020833333333333332 * gameHero.hei);
                var65 = var72 * var72 + var85 * var85;
            }
            var64 = Math.sqrt(var65);
        }
        if (var64 <= 5.0) {
            var gameHero2: Entity = this._level.game.hero;
            var gameHero3: en.Hero = this._level.game.hero;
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
            gc.cm.__add((__anon_28957).bind(__ClosureCtx_14427.Ctx(gc, this)), 0, null);
            gc.cm.__add((__anon_28959).bind(__ClosureCtx_14427.Ctx(gc, this)), 0, null);
            gc.cm.__add((__anon_28961).bind(__ClosureCtx_14427.Ctx(gc, this)), 0, null);
            gc.cm.__add(__anon_28963, 0, "anim");
            gc.cm.__add(__anon_28964, 500, null);
            gc.cm.__add(() -> this.kill(), 0, null);
            gc.cm.__add(() -> gc.destroyed = true, 0, null);
        } else {
            this.spr.get_anim().play("lethalHit", null, null).stopOnLastFrame();
            var cd3: tool.Cooldown = this.cd;
            var var176: Float = Math.ffloor(this.spr.get_anim().getDurationF() * 1000.0) / 1000.0;
            var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(1830813696);
            if (get3 == null || var176 >= get3.frames || !false) {
                if (var176 <= 0.0 && get3 != null) {
                    if (get3 != null) {
                        cd3.cdList.remove(get3);
                        get3.frames = 0.0;
                        cd3.fastCheck.remove(get3.k);
                    }
                } else {
                    if (get3 != null) {
                        get3.frames = var176;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(1830813696, var176);
                        cd3.fastCheck.set(1830813696, cdInst);
                        cd3.cdList.push(cdInst);
                    }
                }
            }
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
        var cdInst: tool.Cooldown.CdInst;
        if (this._level.game.isBossRush()) {
            this._level.game.bossRush.onBossDeath(this);
        }
        super.onDie();
        Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/gpfeedback/jingle_boss_win.wav", hxd.res.Sound) : hxd.res.Sound), null);
        this._level.fx.heavyMobDeath(this, 6785688);
        en.BodyPart.fromEntity(this, [5669022], 2.0, null, null, null, null, null, null);
        en.BodyPart.fromEntity(this, [5669022], 2.0, null, null, null, null, null, null);
        var heroCd: tool.Cooldown = this._level.game.hero.cd;
        var var84: Float = Math.ffloor(this._level.game.hero.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = heroCd.fastCheck.get(1809842176);
        if (get2 == null || var84 >= get2.frames || !false) {
            if (var84 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    heroCd.cdList.remove(get2);
                    get2.frames = 0.0;
                    heroCd.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var84;
                } else {
                    cdInst = new tool.Cooldown.CdInst(1809842176, var84);
                    heroCd.fastCheck.set(1809842176, cdInst);
                    heroCd.cdList.push(cdInst);
                }
            }
        }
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
                this._level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_beholder_die.wav", hxd.res.Sound) : hxd.res.Sound), 1.0, 1.0, null);
            }
        }
    }

    public override function get_headX(): Float {
        var var16: Int;
        var headX: Float = super.get_headX();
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
        var var16: Int;
        var headY: Float = super.get_headY();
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
        atk.dynOnAttackAnim = () -> this.spr.get_anim().play("behemothAtkA", null, null);
        atk.dynOnChargeComplete = () -> {
        atk.playReleaseSfx(null, null, false, 0.0, null);
        this._level.fx.playEnmAnim("exportFxBehe/fxBeheAtkA", (this.cx + this.xr) * 24.0 + this.dir * 45, (this.cy + this.yr) * 24.0 - this.hei * 0.5 - 20.0, this.dir, 1.5, atk.getCastSpeed(), null);
        return;
    };
        atk.dynOnTouchEntity = (this_) -> tool.atk.AttackUtils.createFromMobAndHit(this, inf.power, null, this_);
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
        if (get2 == null || var32 >= get2.frames || !false) {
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
            atk1.dynOnAttackAnim = () -> this.spr.get_anim().play("behemothCast", null, null);
            atk1.dynOnCharging = function(r: Float) {
        this._level.fx.chargeCaster(this, r, 16711680);
        this._level.fx.chargeExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, r, 16711680);
    };
            atk1.dynOnExecute = (__anon_28975).bind(__ClosureCtx_14435.Ctx(this, inf1, atk1), _);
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
        atk4.dynOnAttackAnim = () -> this.spr.get_anim().play("behemothAtkB", null, null);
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
                    if (get2 == null || var68 >= get2.frames || !false) {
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
        if (get2 == null || var47 >= get2.frames || !false) {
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
            delayer2.addS(null, (__anon_28982).bind(__ClosureCtx_12071.Ctx(var41, (var204 + 0.5) * 24.0, (map2.getGroundY(cx, var212.cy) + 1) * 24)), d * 0.05);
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
            delayer3.addS(null, (__anon_28983).bind(__ClosureCtx_12071.Ctx(var294, (var295 + 0.5) * 24.0, (map3.getGroundY(cx, var303.cy) + 1) * 24)), d * 0.05);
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
        var cd2: tool.Cooldown = this.cd;
        var var106: Float = Math.ffloor(0.2 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1226833920);
        if (get2 == null || var106 >= get2.frames || !false) {
            if (var106 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var106;
                } else {
                    cdInst = new tool.Cooldown.CdInst(1226833920, var106);
                    cd2.fastCheck.set(1226833920, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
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
        var cdInst: tool.Cooldown.CdInst;
        super.onScream();
        if (this.shouldScream) {
            this._level.viewport.shakeS(0.0, 1.0, 3.0);
            this._level.fx.behemothScream(this.get_headX() + 20 * this.dir, this.get_headY() + 35.0, this.dir, 0.5);
            this.spr.get_anim().play("behemothShout", null, null);
            this._level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_behemoth_shout.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
            var cd2: tool.Cooldown = this.cd;
            var var52: Float = Math.ffloor(0.5 * this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1837105152);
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
                        cdInst = new tool.Cooldown.CdInst(1837105152, var52);
                        cd2.fastCheck.set(1837105152, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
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
            super.setAffectS(28, 2.0, 0.0, null);
        }
    }

    public override function onLand(f: Float): Void {
        super.onLand(f);
        if (f > 0.1) {
            this._level.lAudio.playEventOn((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_behemoth_land.wav", hxd.res.Sound) : hxd.res.Sound), this, null, null, null);
            this._level.viewport.shakeS(0.0, 0.75, 0.5);
        }
        if (this.onLandCb != null) {
            this.onLandCb();
        }
    }

    public override function onCooldownEnd(k: String, idx: Int): Void {
        var var23: Float;
        var var38: Float;
        var var45: Float;
        var var58: Float;
        var var66: Int;
        super.onCooldownEnd(k, idx);
        if (k == "blazeArmor") {
            this._level.lAudio.playEventOn((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_behemoth_auraend.wav", hxd.res.Sound) : hxd.res.Sound), this, null, null, null);
        }
        if (k == "screamBump") {
            for (h in (cast pr.Level.inlineL41(this._level.entitiesByClass, 60929) : Array<en.Hero>)) {
                if (h == null) {
                    var23 = 99999.0;
                } else {
                    if (h == null) {
                        var38 = 99999.0;
                    } else {
                        var45 = this.cx + this.xr - (h.cx + h.xr);
                        var58 = this.cy + this.yr - 0.020833333333333332 * this.hei - (h.cy + h.yr - 0.020833333333333332 * h.hei);
                        var38 = var45 * var45 + var58 * var58;
                    }
                    var23 = Math.sqrt(var38);
                }
                if (var23 <= 5.0) {
                    h.setAffectS(8, 1.0, 0.0, null);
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
        var var13: Bool;
        var var41: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var54: Bool;
        var cdInst2: tool.Cooldown.CdInst;
        var var149: Bool;
        var var154: Float;
        var get4: tool.Cooldown.CdInst;
        var cdInst3: tool.Cooldown.CdInst;
        var var171: Bool;
        var var173: Int;
        var a: tool.atk.AttackData;
        var f: Float;
        if (this.bossRushModifiers.bossRushClone != null && e == this.bossRushModifiers.bossRushClone) {
            var cd2: tool.Cooldown = this.cd;
            var var38: Int = 1728053248 | (e.__uid & 2097151);
            var cdBaseFps: Float = this.cd.baseFps;
            if (cd2.fastCheck.exists(var38)) {
                var13 = true;
            } else {
                var41 = Math.ffloor(cdBaseFps * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(var38);
                if (get2 == null || var41 >= get2.frames || !false) {
                    if (var41 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var41;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(var38, var41);
                            cd2.fastCheck.set(var38, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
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
            var var119: Float = Math.ffloor(0.1 * e.cd.baseFps * 1000.0) / 1000.0;
            var get3: tool.Cooldown.CdInst = eCd.fastCheck.get(var111);
            if (get3 == null || var119 >= get3.frames || !false) {
                if (var119 <= 0.0 && get3 != null) {
                    if (get3 != null) {
                        eCd.cdList.remove(get3);
                        get3.frames = 0.0;
                        eCd.fastCheck.remove(get3.k);
                    }
                } else {
                    if (get3 != null) {
                        get3.frames = var119;
                    } else {
                        cdInst2 = new tool.Cooldown.CdInst(var111, var119);
                        eCd.fastCheck.set(var111, cdInst2);
                        eCd.cdList.push(cdInst2);
                    }
                }
            }
        }
        super.onTouch(e);
        if (e._targetable && super.isOpponent(e) && this.isJumping) {
            var cd3: tool.Cooldown = this.cd;
            var var144: Int = 1728053248 | (e.__uid & 2097151);
            var cdBaseFps2: Float = this.cd.baseFps;
            if (cd3.fastCheck.exists(var144)) {
                var149 = true;
            } else {
                var154 = Math.ffloor(cdBaseFps2 * 1000.0) / 1000.0;
                get4 = cd3.fastCheck.get(var144);
                if (get4 == null || var154 >= get4.frames || !false) {
                    if (var154 <= 0.0 && get4 != null) {
                        if (get4 != null) {
                            cd3.cdList.remove(get4);
                            get4.frames = 0.0;
                            cd3.fastCheck.remove(get4.k);
                        }
                    } else {
                        if (get4 != null) {
                            get4.frames = var154;
                        } else {
                            cdInst3 = new tool.Cooldown.CdInst(var144, var154);
                            cd3.fastCheck.set(var144, cdInst3);
                            cd3.cdList.push(cdInst3);
                        }
                    }
                }
                var149 = false;
            }
            var171 = !var149;
        } else {
            var171 = false;
        }
        if (var171) {
            if (e == null) {
                var173 = this.dir;
            } else {
                var173 = ((e.cx + e.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
            }
            if (var173 == this.dir && !super.moveBlocked()) {
                a = tool.atk.AttackUtils.createFromMobAndHit(this, super.getOldSkillInfos("jump").power, null, e);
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
        var var8: Float;
        var var27: Float;
        var var34: Float;
        var var47: Float;
        var bossRushModifiersBossRushClone2: en.mob.boss.Behemoth;
        var var55: Float;
        var var57: Float;
        var var67: Float;
        var var81: Float;
        var var17: Bool;
        var bossRushModifiersBossRushClone3: en.mob.boss.Behemoth;
        var var89: Float;
        var var91: Float;
        var var101: Float;
        var var116: Float;
        var var18: Bool;
        if (this.bossRushModifiers.enabled && this.bossRushModifiers.bossRushClone != null) {
            var bossRushModifiersBossRushClone: en.mob.boss.Behemoth = this.bossRushModifiers.bossRushClone;
            var22 = bossRushModifiersBossRushClone.life > 0 && !bossRushModifiersBossRushClone.destroyed;
        } else {
            var22 = false;
        }
        if (var22) {
            if (this.dir == this.bossRushModifiers.bossRushClone.dir) {
                if (target == null) {
                    var8 = 99999.0;
                } else {
                    if (target == null) {
                        var27 = 99999.0;
                    } else {
                        var34 = this.cx + this.xr - (target.cx + target.xr);
                        var47 = this.cy + this.yr - 0.020833333333333332 * this.hei - (target.cy + target.yr - 0.020833333333333332 * target.hei);
                        var27 = var34 * var34 + var47 * var47;
                    }
                    var8 = Math.sqrt(var27);
                }
                bossRushModifiersBossRushClone2 = this.bossRushModifiers.bossRushClone;
                if (target == null) {
                    var55 = 99999.0;
                } else {
                    if (target == null) {
                        var57 = 99999.0;
                    } else {
                        var67 = bossRushModifiersBossRushClone2.cx + bossRushModifiersBossRushClone2.xr - (target.cx + target.xr);
                        var81 = bossRushModifiersBossRushClone2.cy + bossRushModifiersBossRushClone2.yr - 0.020833333333333332 * bossRushModifiersBossRushClone2.hei - (target.cy + target.yr - 0.020833333333333332 * target.hei);
                        var57 = var67 * var67 + var81 * var81;
                    }
                    var55 = Math.sqrt(var57);
                }
                var17 = var8 > var55;
            } else {
                var17 = false;
            }
            if (var17) {
                bossRushModifiersBossRushClone3 = this.bossRushModifiers.bossRushClone;
                if (bossRushModifiersBossRushClone3 == null) {
                    var89 = 99999.0;
                } else {
                    if (bossRushModifiersBossRushClone3 == null) {
                        var91 = 99999.0;
                    } else {
                        var101 = this.cx + this.xr - (bossRushModifiersBossRushClone3.cx + bossRushModifiersBossRushClone3.xr);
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
        var doorSocle: en.active.EtheralDoorSocle;
        if (this.nemesisTarget != null) {
            if (this.move.canGoto(this.nemesisTarget.cx, this.cy)) {
                super.setAttackTarget(this.nemesisTarget);
                if (this.canWalkTo(this.nemesisTarget)) {
                    this.move.goto(this.nemesisTarget.cx, this.cy);
                }
            } else {
                if (this.aTarget == null || !this.move.goto(this.aTarget.cx, this.cy)) {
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
        var var7: LevelMap;
        var var53: LevelMap;
        var cx2: Int;
        var var56: Int;
        var yr2: Float;
        var var11: LevelMap;
        var groundYr: Float;
        var var21: Bool;
        var var80: LevelMap;
        var var82: Int;
        var var83: Int;
        var e: tool.Team.TeamIterator;
        var var103: tool.Team;
        var e1: Entity;
        var blazeArea2: tool.Area;
        var var113: Float;
        var relativeTo2: Entity;
        var var141: Float;
        var relativeTo3: Entity;
        var var35: Bool;
        var var172: Float;
        var relativeTo4: Entity;
        var relativeTo5: Entity;
        var var40: Bool;
        var var229: Float;
        var relativeTo6: Entity;
        var relativeTo7: Entity;
        var var110: Bool;
        var var291: Float;
        var relativeTo8: Entity;
        var var317: Float;
        var relativeTo9: Entity;
        var var342: Bool;
        var var344: Float;
        var relativeTo10: Entity;
        var relativeTo11: Entity;
        var var397: Bool;
        var var399: Float;
        var relativeTo12: Entity;
        var relativeTo13: Entity;
        var var457: Float;
        var relativeTo14: Entity;
        var var473: Float;
        var relativeTo15: Entity;
        var relativeTo16: Entity;
        var var515: Float;
        var var525: Float;
        var var553: Float;
        var relativeTo17: Entity;
        var var583: Float;
        var relativeTo18: Entity;
        var var611: Bool;
        var var614: Float;
        var relativeTo19: Entity;
        var relativeTo20: Entity;
        var var669: Bool;
        var var672: Float;
        var relativeTo21: Entity;
        var relativeTo22: Entity;
        var cd2: tool.Cooldown;
        var var732: Float;
        var var736: Bool;
        var var741: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var a: tool.atk.AttackData;
        super.fixedUpdate();
        if (super.isReady()) {
            if (!this.cd.fastCheck.exists(1226833920) && this.isJumping) {
                if (this._level != null) {
                    if (this._level == null) {
                        var7 = null;
                    } else {
                        var7 = this._level.map;
                    }
                    if (var7 != null) {
                        if (this._level == null) {
                            var53 = null;
                        } else {
                            var53 = this._level.map;
                        }
                        cx2 = this.cx;
                        var56 = this.cy + 1;
                        if (cx2 < 0 || cx2 >= var53.wid || var56 < 0 || var56 >= var53.hei || var53.collisions[cx2 + var56 * var53.wid] & 1 != 0) {
                            yr2 = this.yr;
                            if (this._level == null) {
                                var11 = null;
                            } else {
                                var11 = this._level.map;
                            }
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
                if (this._team == null) {
                    e = null;
                } else {
                    var103 = this._team;
                    e = var103.opponentsIterator.reset(var103);
                }
                while (e.hasNext()) {
                    e1 = e.next();
                    blazeArea2 = this.blazeArea;
                    if (e1.life > 0 && !e1.destroyed) {
                        if (e1.useRectHitbox) {
                            if (blazeArea2.isCircle) {
                                if (blazeArea2.relativeTo == null) {
                                    var113 = blazeArea2.x;
                                } else {
                                    relativeTo2 = blazeArea2.relativeTo;
                                    var113 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + blazeArea2.x * blazeArea2.relativeTo.dir;
                                }
                                if (var113 >= (e1.cx + e1.xr) * 24.0 - e1.radius - blazeArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                    if (blazeArea2.relativeTo == null) {
                                        var141 = blazeArea2.x;
                                    } else {
                                        relativeTo3 = blazeArea2.relativeTo;
                                        var141 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + blazeArea2.x * blazeArea2.relativeTo.dir;
                                    }
                                    var35 = var141 < (e1.cx + e1.xr) * 24.0 + e1.radius + blazeArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var35 = false;
                                }
                                if (var35) {
                                    if (blazeArea2.relativeTo == null) {
                                        var172 = blazeArea2.y;
                                    } else {
                                        if (blazeArea2.relativeTo.affects[0].length > 0) {
                                            relativeTo4 = blazeArea2.relativeTo;
                                            var172 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - blazeArea2.relativeTo.hei * 0.5 + blazeArea2.y;
                                        } else {
                                            relativeTo5 = blazeArea2.relativeTo;
                                            var172 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + blazeArea2.y;
                                        }
                                    }
                                    var40 = var172 >= (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 - e1.hei * 0.5 - blazeArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var40 = false;
                                }
                                if (var40) {
                                    if (blazeArea2.relativeTo == null) {
                                        var229 = blazeArea2.y;
                                    } else {
                                        if (blazeArea2.relativeTo.affects[0].length > 0) {
                                            relativeTo6 = blazeArea2.relativeTo;
                                            var229 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - blazeArea2.relativeTo.hei * 0.5 + blazeArea2.y;
                                        } else {
                                            relativeTo7 = blazeArea2.relativeTo;
                                            var229 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + blazeArea2.y;
                                        }
                                    }
                                    var110 = var229 < (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 + e1.hei * 0.5 + blazeArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var110 = false;
                                }
                            } else {
                                if (blazeArea2.relativeTo == null) {
                                    var291 = blazeArea2.x;
                                } else {
                                    relativeTo8 = blazeArea2.relativeTo;
                                    var291 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + blazeArea2.x * blazeArea2.relativeTo.dir;
                                }
                                if (var291 >= (e1.cx + e1.xr) * 24.0 - e1.radius - blazeArea2.widPx * 0.5) {
                                    if (blazeArea2.relativeTo == null) {
                                        var317 = blazeArea2.x;
                                    } else {
                                        relativeTo9 = blazeArea2.relativeTo;
                                        var317 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + blazeArea2.x * blazeArea2.relativeTo.dir;
                                    }
                                    var342 = var317 < (e1.cx + e1.xr) * 24.0 + e1.radius + blazeArea2.widPx * 0.5;
                                } else {
                                    var342 = false;
                                }
                                if (var342) {
                                    if (blazeArea2.relativeTo == null) {
                                        var344 = blazeArea2.y;
                                    } else {
                                        if (blazeArea2.relativeTo.affects[0].length > 0) {
                                            relativeTo10 = blazeArea2.relativeTo;
                                            var344 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - blazeArea2.relativeTo.hei * 0.5 + blazeArea2.y;
                                        } else {
                                            relativeTo11 = blazeArea2.relativeTo;
                                            var344 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + blazeArea2.y;
                                        }
                                    }
                                    var397 = var344 >= (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 - e1.hei * 0.5 - blazeArea2.heiPx * 0.5;
                                } else {
                                    var397 = false;
                                }
                                if (var397) {
                                    if (blazeArea2.relativeTo == null) {
                                        var399 = blazeArea2.y;
                                    } else {
                                        if (blazeArea2.relativeTo.affects[0].length > 0) {
                                            relativeTo12 = blazeArea2.relativeTo;
                                            var399 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - blazeArea2.relativeTo.hei * 0.5 + blazeArea2.y;
                                        } else {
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
                                if (blazeArea2.relativeTo == null) {
                                    var457 = blazeArea2.x;
                                } else {
                                    relativeTo14 = blazeArea2.relativeTo;
                                    var457 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + blazeArea2.x * blazeArea2.relativeTo.dir;
                                }
                                if (blazeArea2.relativeTo == null) {
                                    var473 = blazeArea2.y;
                                } else {
                                    if (blazeArea2.relativeTo.affects[0].length > 0) {
                                        relativeTo15 = blazeArea2.relativeTo;
                                        var473 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - blazeArea2.relativeTo.hei * 0.5 + blazeArea2.y;
                                    } else {
                                        relativeTo16 = blazeArea2.relativeTo;
                                        var473 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + blazeArea2.y;
                                    }
                                }
                                var515 = (e1.cx + e1.xr) * 24.0;
                                var525 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5;
                                var110 = (var457 - var515) * (var457 - var515) + (var473 - var525) * (var473 - var525) <= (blazeArea2.widPx / 24.0 * 24.0 * 0.5 + e1.radius) * (blazeArea2.widPx / 24.0 * 24.0 * 0.5 + e1.radius);
                            } else {
                                if (blazeArea2.relativeTo == null) {
                                    var553 = blazeArea2.x;
                                } else {
                                    relativeTo17 = blazeArea2.relativeTo;
                                    var553 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + blazeArea2.x * blazeArea2.relativeTo.dir;
                                }
                                if ((e1.cx + e1.xr) * 24.0 >= var553 - blazeArea2.widPx * 0.5 - e1.radius * 0.75) {
                                    if (blazeArea2.relativeTo == null) {
                                        var583 = blazeArea2.x;
                                    } else {
                                        relativeTo18 = blazeArea2.relativeTo;
                                        var583 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + blazeArea2.x * blazeArea2.relativeTo.dir;
                                    }
                                    var611 = (e1.cx + e1.xr) * 24.0 < var583 + blazeArea2.widPx * 0.5 + e1.radius * 0.75;
                                } else {
                                    var611 = false;
                                }
                                if (var611) {
                                    if (blazeArea2.relativeTo == null) {
                                        var614 = blazeArea2.y;
                                    } else {
                                        if (blazeArea2.relativeTo.affects[0].length > 0) {
                                            relativeTo19 = blazeArea2.relativeTo;
                                            var614 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - blazeArea2.relativeTo.hei * 0.5 + blazeArea2.y;
                                        } else {
                                            relativeTo20 = blazeArea2.relativeTo;
                                            var614 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + blazeArea2.y;
                                        }
                                    }
                                    var669 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 >= var614 - blazeArea2.heiPx * 0.5 - e1.radius * 0.75;
                                } else {
                                    var669 = false;
                                }
                                if (var669) {
                                    if (blazeArea2.relativeTo == null) {
                                        var672 = blazeArea2.y;
                                    } else {
                                        if (blazeArea2.relativeTo.affects[0].length > 0) {
                                            relativeTo21 = blazeArea2.relativeTo;
                                            var672 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - blazeArea2.relativeTo.hei * 0.5 + blazeArea2.y;
                                        } else {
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
                        cd2 = this.cd;
                        var732 = 0.1 * this.cd.baseFps;
                        if (cd2.fastCheck.exists(1839202304)) {
                            var736 = true;
                        } else {
                            var741 = Math.ffloor(var732 * 1000.0) / 1000.0;
                            get2 = cd2.fastCheck.get(1839202304);
                            if (get2 == null || var741 >= get2.frames || !false) {
                                if (var741 <= 0.0 && get2 != null) {
                                    if (get2 != null) {
                                        cd2.cdList.remove(get2);
                                        get2.frames = 0.0;
                                        cd2.fastCheck.remove(get2.k);
                                    }
                                } else {
                                    if (get2 != null) {
                                        get2.frames = var741;
                                    } else {
                                        cdInst = new tool.Cooldown.CdInst(1839202304, var741);
                                        cd2.fastCheck.set(1839202304, cdInst);
                                        cd2.cdList.push(cdInst);
                                    }
                                }
                            }
                            var736 = false;
                        }
                        if (!var736) {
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
        var var14: Bool;
        var var34: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var50: Bool;
        super.postUpdate();
        if (this.isJumping) {
            this._level.fx.tailLine(this, 16711680, 1.0, 3.0, null);
        }
        if (this.cd.fastCheck.exists(1828716544)) {
            var cd2: tool.Cooldown = this.cd;
            var var28: Float = 0.06 * this.cd.baseFps;
            if (cd2.fastCheck.exists(1841299456)) {
                var14 = true;
            } else {
                var34 = Math.ffloor(var28 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(1841299456);
                if (get2 == null || var34 >= get2.frames || !false) {
                    if (var34 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var34;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(1841299456, var34);
                            cd2.fastCheck.set(1841299456, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var14 = false;
            }
            var50 = !var14;
        } else {
            var50 = false;
        }
        if (var50) {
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
        var out6: haxe.io.BytesBuffer;
        var b6: hl.Bytes;
        var pos6: Int;
        var out7: haxe.io.BytesBuffer;
        var b7: hl.Bytes;
        var pos7: Int;
        var out8: haxe.io.BytesBuffer;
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
                out6 = __ctx.out;
                if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
                    (@:privateAccess out6.__expand(0));
                }
                b6 = (@:privateAccess out6.b);
                pos6 = (@:privateAccess out6.pos);
                @:privateAccess out6.pos = pos6 + 1;
                b6[pos6] = var50;
            } else {
                out7 = __ctx.out;
                if ((@:privateAccess out7.pos) == (@:privateAccess out7.size)) {
                    (@:privateAccess out7.__expand(0));
                }
                b7 = (@:privateAccess out7.b);
                pos7 = (@:privateAccess out7.pos);
                @:privateAccess out7.pos = pos7 + 1;
                b7[pos7] = 128;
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
        var schemaFieldsTypes: Array<hxbit.PropTypeDesc> = cast schema.fieldsTypes;
        var var7: hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }> = new hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }>(2);
        var7[0] = cast { name: "bossRushClone", opt: false, type: hxbit.PropTypeDesc.PSerializable("en.mob.boss.Behemoth") };
        var7[1] = cast { name: "enabled", opt: false, type: hxbit.PropTypeDesc.PBool };
        schemaFieldsTypes.push(hxbit.PropTypeDesc.PObj(cast hl.types.ArrayObj.alloc(var7)));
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
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        __ctx.inPos = inPos2 + 1;
        this.walkPhase = input2.get(inPos2) != 0;
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos3: Int = __ctx.inPos;
        __ctx.inPos = inPos3 + 1;
        this.isJumping = input3.get(inPos3) != 0;
        var input4: haxe.io.Bytes = __ctx.input;
        var inPos4: Int = __ctx.inPos;
        __ctx.inPos = inPos4 + 1;
        this.shouldScream = input4.get(inPos4) != 0;
        var input5: haxe.io.Bytes = __ctx.input;
        var inPos5: Int = __ctx.inPos;
        var var34: Int = inPos5;
        __ctx.inPos = inPos5 + 1;
        var var36: Int = input5.get(inPos5);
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
            var input6: haxe.io.Bytes = __ctx.input;
            var inPos6: Int = __ctx.inPos;
            __ctx.inPos = inPos6 + 1;
            var enabled: Bool = input6.get(inPos6) != 0;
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
        var cdInst: tool.Cooldown.CdInst;
        (switch (arg0) { case __ClosureCtx_14435.Ctx(_, _, __param): __param; }).playReleaseSfx(null, null, false, 0.0, null);
        (switch (arg0) { case __ClosureCtx_14435.Ctx(__param, _, _): __param; })._level.fx.radiusCase(((switch (arg0) { case __ClosureCtx_14435.Ctx(__param, _, _): __param; }).cx + (switch (arg0) { case __ClosureCtx_14435.Ctx(__param, _, _): __param; }).xr) * 24.0, ((switch (arg0) { case __ClosureCtx_14435.Ctx(__param, _, _): __param; }).cy + (switch (arg0) { case __ClosureCtx_14435.Ctx(__param, _, _): __param; }).yr) * 24.0 - (switch (arg0) { case __ClosureCtx_14435.Ctx(__param, _, _): __param; }).hei * 0.5, cast((switch (arg0) { case __ClosureCtx_14435.Ctx(_, __param, _): __param; }).props.distance, Float) * 24.0, 16711680, null);
        var cd2: tool.Cooldown = (switch (arg0) { case __ClosureCtx_14435.Ctx(__param, _, _): __param; }).cd;
        var var69: Float = Math.ffloor(cast((switch (arg0) { case __ClosureCtx_14435.Ctx(_, __param, _): __param; }).props.duration, Float) * (switch (arg0) { case __ClosureCtx_14435.Ctx(__param, _, _): __param; }).cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1828716544);
        if (get2 == null || var69 >= get2.frames || !false) {
            if (var69 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var69;
                } else {
                    cdInst = new tool.Cooldown.CdInst(1828716544, var69);
                    cd2.fastCheck.set(1828716544, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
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
