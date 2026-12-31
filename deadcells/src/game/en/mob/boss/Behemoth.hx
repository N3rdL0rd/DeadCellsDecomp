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
    @:generated public static var __eclids: Array<Int> = [13045, 44161, 32068, 38538];

    @:s public var walkPhase: Bool = false;
    @:s public var isJumping: Bool = false;
    @:s public var shouldScream: Bool = true;
    public var blazeArea: tool.Area;
    @:s public var bossRushModifiers: { var bossRushClone: en.mob.boss.Behemoth; var enabled: Bool; };

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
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

    @:generated public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.boss.Behemoth {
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
        var levelMap: LevelMap;
        var arg0Cx: Int;
        var list: Int;
        var arg0Yr: Float;
        var levelMap2: LevelMap;
        var groundYr: Float;
        var flag: Bool;
        var levelMap3: LevelMap;
        var cx: Int;
        var cy: Int;
        var flag2: Bool;
        if (this._level != null) {
            if (this._level == null) {
                get2 = null;
            } else {
                get2 = this._level.map;
            }
            if (get2 != null) {
                if (this._level == null) {
                    levelMap = null;
                } else {
                    levelMap = this._level.map;
                }
                arg0Cx = this.cx;
                list = this.cy + 1;
                if ((levelMap.hasColl(arg0Cx, list)) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                    flag = true;
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            levelMap3 = null;
                        } else {
                            levelMap3 = this._level.map;
                        }
                        cx = this.cx;
                        cy = this.cy;
                        flag = cx >= 0 && cx < levelMap3.wid && cy >= 0 && cy < levelMap3.hei && levelMap3.collisions[cx + cy * levelMap3.wid] & 512 != 0;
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
        if (!flag) {
            flag2 = this.collisionMode == CollisionMode.Ladder || this.collisionMode == CollisionMode.WallGrab;
        } else {
            return false;
        }
        return !flag2;
    });
        this.spr.get_anim().registerStateAnim("behemothLand", 9, null, function(): Bool {
        var loader: LevelMap;
        var levelMap4: LevelMap;
        var arg0Cx: Int;
        var list: Int;
        var arg0Yr: Float;
        var levelMap5: LevelMap;
        var levelMap6: LevelMap;
        var arg0Cx2: Int;
        var arg0Cy: Int;
        var collision: Int;
        if (this.cd.fastCheck.exists(65011712)) {
            if (this._level != null) {
                if (this._level == null) {
                    loader = null;
                } else {
                    loader = this._level.map;
                }
                if (loader != null) {
                    if (this._level == null) {
                        levelMap4 = null;
                    } else {
                        levelMap4 = this._level.map;
                    }
                    arg0Cx = this.cx;
                    list = this.cy + 1;
                    if (levelMap4.hasColl(arg0Cx, list)) {
                        arg0Yr = this.yr;
                        if (this._level == null) {
                            levelMap5 = null;
                        } else {
                            levelMap5 = this._level.map;
                        }
                        if (arg0Yr >= levelMap5.getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                            return true;
                        }
                    }
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            levelMap6 = null;
                        } else {
                            levelMap6 = this._level.map;
                        }
                    } else {
                        return false;
                    }
                    arg0Cx2 = this.cx;
                    arg0Cy = this.cy;
                    if (arg0Cx2 >= 0 && arg0Cx2 < levelMap6.wid && arg0Cy >= 0 && arg0Cy < levelMap6.hei) {
                        collision = levelMap6.collisions[arg0Cx2 + arg0Cy * levelMap6.wid];
                    } else {
                        return false;
                    }
                    return collision & 512 != 0;
                }
            }
            return false;
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("behemothWalkIdleA", 0, null, () -> this.walkPhase);
        this.spr.get_anim().registerStateAnim("behemothWalkIdleB", 0, null, () -> !this.walkPhase);
        var anim: AnimManager = this.spr.get_anim();
        var value = ["behemothLand"];
        var list: Array<String> = ["behemothWalkIdleA", "behemothWalkIdleB", "behemothWalkA", "behemothWalkB"];
        var value2: Null<Float> = 0.5;
        if (value2 == null) {
            value2 = 1.0;
        }
        for (item in value) {
            for (item2 in list) {
                anim.registerTransition(item, item2, "behemothRise", value2, false, null);
            }
        }
        var anim2: AnimManager = this.spr.get_anim();
        var value3 = ["behemothEndClimb"];
        var list2: Array<String> = ["behemothWalkIdleA", "behemothWalkIdleB", "behemothWalkA", "behemothWalkB"];
        for (item3 in value3) {
            for (item4 in list2) {
                anim2.registerTransition(item3, item4, "behemothRise", 1.0, false, null);
            }
        }
        var anim3: AnimManager = this.spr.get_anim();
        var value4 = ["behemothShout"];
        var list3: Array<String> = ["behemothWalkIdleA", "behemothWalkIdleB", "behemothWalkA", "behemothWalkB"];
        for (item5 in value4) {
            for (item6 in list3) {
                anim3.registerTransition(item5, item6, "behemothWalkIdleB", 1.0, false, null);
            }
        }
    }

    public function isLast(): Bool {
        var behemoths: Array<en.mob.boss.Behemoth> = ([] : Array<en.mob.boss.Behemoth>);
        for (item in (cast pr.Level.inlineL41(this._level.entitiesByClass, 13045) : Array<en.mob.boss.Behemoth>)) {
            if (item != this) {
                behemoths.push(item);
            }
        }
        var others: Array<en.mob.boss.Behemoth> = behemoths;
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
        this.cd._unsetK(1828716544);
        super.setAffectS(5, 99999.0);
        if (this.isLast()) {
            Boot.ME.slowMo(1.5, 0.3, true, false);
        }
        var gameHero: en.Hero = this._level.game.hero;
        var value: Float;
        if (gameHero == null) {
            value = 99999.0;
        } else {
            var value2: Float;
            if (gameHero == null) {
                value2 = 99999.0;
            } else {
                var value3: Float;
                value3 = this.cx + this.xr - (gameHero.cx + gameHero.xr);
                var value4: Float;
                value4 = this.cy + this.yr - 0.020833333333333332 * this.hei - (gameHero.cy + gameHero.yr - 0.020833333333333332 * gameHero.hei);
                value2 = value3 * value3 + value4 * value4;
            }
            value = Math.sqrt(value2);
        }
        if (value <= 5.0) {
            var gameHero2: Entity = this._level.game.hero;
            this._level.game.hero.bump(((gameHero2 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (gameHero2.cx + gameHero2.xr) * 24.0 ? -1 : 1))) * (1.0 + (Math.random() * 0.19999999999999996)), -(0.2 + Math.random() * 0.3), null);
        }
        if (this.isLast()) {
            var gc: GameCinematic = new GameCinematic();
            gc.cm.__beginNewQueue();
            for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 47407) : Array<en.inter.ForceField>)) {
                gc.cm.__add(() -> e.open(), 0, null);
            }
            gc.cm.__add(function(): Void {
                this.spr.get_anim().play("lethalHit", null, null).stopOnLastFrame().onEnd(() -> gc.cm.signal("anim"));
            }, 0, null);
            gc.cm.__add(function(): Void {
                gc.cm.__addParallel(() -> this._level.viewport.shakeS(0.1, 1.1, 3.0), 1600, null);
            }, 0, null);
            gc.cm.__add(function(): Void {
                gc.cm.__addParallel(function(): Void { this._level.lAudio.playEventAt((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/enm/stomp_floorbreak.wav", hxd.res.Sound); }) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null); }, 1600, null);
            }, 0, null);
            gc.cm.__add(function(): Void {
            }, 0, "anim");
            gc.cm.__add(function(): Void {
            }, 500, null);
            gc.cm.__add(() -> this.kill(), 0, null);
            gc.cm.__add(function(): Void { gc.destroyed = true; }, 0, null);
        } else {
            this.spr.get_anim().play("lethalHit", null, null).stopOnLastFrame();
            this.cd._setF(1830813696, this.spr.get_anim().getDurationF(), false);
            var behemoths: Array<en.mob.boss.Behemoth> = ([] : Array<en.mob.boss.Behemoth>);
            for (item in (cast pr.Level.inlineL41(this._level.entitiesByClass, 13045) : Array<en.mob.boss.Behemoth>)) {
                if (item != this) {
                    behemoths.push(item);
                }
            }
            var other: en.mob.boss.Behemoth = null;
            for (o in behemoths) {
                if (o.life > 0 && !o.destroyed) {
                    other = o;
                    break;
                }
            }
            if (other != null) {
                other.loots = other.loots.concat(cast this.loots);
                var loots = this.loots;
                loots.splice(0, loots.length);
            }
        }
        super.notifyHeroOfDeath();
        return true;
    }

    public override function stopOverrideMusic(): Void {
        var flag: Bool;
        if (this.bossRushModifiers.bossRushClone != null) {
            var bossRushModifiersBossRushClone: en.mob.boss.Behemoth = this.bossRushModifiers.bossRushClone;
            flag = bossRushModifiersBossRushClone.life > 0 && !bossRushModifiersBossRushClone.destroyed;
        } else {
            flag = false;
        }
        if (flag) {
            return;
        }
        super.stopOverrideMusic();
    }

    public override function onDie(): Void {
        if (this._level.game.isBossRush()) {
            this._level.game.bossRush.onBossDeath(this);
        }
        super.onDie();
        Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/gpfeedback/jingle_boss_win.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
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
                var audioTmp = this._level.lAudio;
                var loaderTmp = hxd.Res.get_loader();
                audioTmp.playEvent((cast loaderTmp.loadCache("sfx/enm/enm_beholder_die.wav", hxd.res.Sound) : hxd.res.Sound), 1.0, 1.0, null);
            }
        }
    }

    public override function get_headX(): Float {
        var headX: Float = super.get_headX();
        var n: Int;
        if (this.life > 0 && !this.destroyed && this.spr != null) {
            var anim: AnimManager = this.spr.get_anim();
            if (!anim.destroyed && anim.stack.length > 0) {
                if (anim.stack[0].group == "behemothShout") {
                    n = this.dir * 25;
                } else {
                    n = this.dir * 15;
                }
            } else {
                n = this.dir * 15;
            }
        } else {
            n = 0;
        }
        return headX + n;
    }

    public override function get_headY(): Float {
        var headY: Float = super.get_headY();
        var n: Int;
        if (this.life > 0 && !this.destroyed && this.spr != null) {
            var anim: AnimManager = this.spr.get_anim();
            if (!anim.destroyed && anim.stack.length > 0) {
                n = (anim.stack[0].group == "behemothShout" ? 8 : 0);
            } else {
                n = 0;
            }
        } else {
            n = 0;
        }
        return headY + n;
    }

    public override function initSkills(): Void {
        super.initSkills();
        var inf: Rows.MobSkillRow = super.getOldSkillInfos("cc");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk.addFrontCircle(inf.radius, null, null);
        atk.dynOnChargeStart = () -> {
        atk.playChargeSfx(null, null);
        this.spr.get_anim().play("behemothAtkLoadA", null, null).loop(null);
        return;
    };
        atk.dynOnAttackAnim = function(): Void {
            this.spr.get_anim().play("behemothAtkA", null, null);
        };
        atk.dynOnChargeComplete = () -> {
        atk.playReleaseSfx(null, null);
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
            var inf1: Rows.MobSkillRow = super.getOldSkillInfos("blazeArmor");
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
        var cdInst: tool.Cooldown.ToolCdInst;
        atk1.playChargeSfx(null, null);
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(1832910848, (cast(inf1.props.duration, Float) + inf1.charge) * this.cd.baseFps, false);
        return;
    };
            atk1.dynOnAttackAnim = function(): Void {
                this.spr.get_anim().play("behemothCast", null, null);
            };
            atk1.dynOnCharging = function(r: Float) {
        this._level.fx.chargeCaster(this, r, 16711680);
        this._level.fx.chargeExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, r, 16711680);
    };
            atk1.dynOnExecute = function(rtElapsed:Float): Void {
            atk1.playReleaseSfx(null, null);
            this._level.fx.radiusCase((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, cast(inf1.props.distance, Float) * 24.0, 16711680, null);
            var cd2: tool.Cooldown = this.cd;
            cd2._setF(1828716544, cast(inf1.props.duration, Float) * this.cd.baseFps, false);
            this._level.lAudio.playEventOn((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/enm/enm_behemoth_auraloop.wav", hxd.res.Sound); }) : hxd.res.Sound), this, 0.5, null, null).holdWhile(function(): Bool {
            if (!this.destroyed) {
                return this.cd.fastCheck.exists(1828716544);
            }
            return false;
        }, true, (null:hxd.snd.Channel->Void));
            };
            atk1.getSameSkillLockDuration = (chargeF, cooldownF) -> chargeF + cooldownF + 60.0 * cast(inf1.props.duration2, Float);
        }
        if (this.bossLevel < 3) {
            return;
        }
        var inf4: Rows.MobSkillRow = super.getOldSkillInfos("shockWave");
        var minDist: Int = 0;
        var dist: Null<Float> = inf4.props.distance;
        var atk4: tool.skill.OldMobSkill = super.createOldMobSkill(inf4);
        atk4.addFrontRect(cast(dist, Float), 3.0, (minDist : Float), null, null);
        atk4.dynOnChargeStart = () -> {
        atk4.playChargeSfx(null, null);
        this.spr.get_anim().play("behemothAtkLoadB", null, null).loop(null);
        return;
    };
        atk4.dynOnAttackAnim = function(): Void {
            this.spr.get_anim().play("behemothAtkB", null, null);
        };
        var shockDir: Int = 0;
        var shockWaveHit: ((Float, Float) -> Void) = (inf, x) -> {
        var e: tool.Team.TeamIterator;
        var shockWaveHit3: Float;
        var value: Float;
        var flag: Bool;
        var value2: Float;
        var get2: tool.Cooldown.ToolCdInst;
        var cdInst: tool.Cooldown.ToolCdInst;
        var flag2: Bool;
        this._level.fx.behemothAttack(inf, x);
        if (this._team == null) {
            e = null;
        } else {
            var team: tool.Team = this._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            var e1: Entity = e.next();
            shockWaveHit3 = (e1.cx + e1.xr) * 24.0;
            value = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5;
            if ((shockWaveHit3 - inf) * (shockWaveHit3 - inf) + (value - x) * (value - x) <= 2304.0) {
                var e1Cd: tool.Cooldown = e1.cd;
                var n3: Int = 1835008000 | (this.__uid & 2097151);
                var value3: Float = 0.5 * e1.cd.baseFps;
                if (e1Cd.fastCheck.exists(n3)) {
                    flag = true;
                } else {
                    e1Cd._setF(n3, value3, false);
                    flag = false;
                }
                flag2 = !flag;
            } else {
                flag2 = false;
            }
            if (flag2) {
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
        var cdInst: tool.Cooldown.ToolCdInst;
        var cx: Int;
        var levelMap: LevelMap;
        var this2: en.mob.boss.Behemoth;
        var cy2: Int;
        var n: Int;
        var team: LevelMap;
        var cy3: Int;
        var hasColl: Bool;
        var delayer2: Delayer;
        var shockWaveHit3: ((Float, Float) -> Void);
        var cx2: Float;
        var behemoth: en.mob.boss.Behemoth;
        var level2: pr.Level;
        var map2: LevelMap;
        var behemoth2: en.mob.boss.Behemoth;
        var cy4: Int;
        var levelMap2: LevelMap;
        var this3: en.mob.boss.Behemoth;
        var cy5: Int;
        var n2: Int;
        var levelMap3: LevelMap;
        var cy6: Int;
        var hasColl2: Bool;
        var delayer3: Delayer;
        var shockWaveHit2: ((Float, Float) -> Void);
        var cx3: Float;
        var behemoth3: en.mob.boss.Behemoth;
        var level3: pr.Level;
        var map3: LevelMap;
        var behemoth4: en.mob.boss.Behemoth;
        var cy7: Int;
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(1459617792, this.cd.baseFps, false);
        atk4.playReleaseSfx(null, null);
        shockDir = this.dir;
        this._level.fx.playEnmAnim("exportFxBehe/fxBeheAtkB", (this.cx + this.xr) * 24.0 + shockDir * 45, (this.cy + this.yr) * 24.0 - this.hei * 0.5 - 7.0, shockDir, 1.5, atk4.getCastSpeed(), null);
        this._level.fx.dispLine((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, (shockDir == 1 ? 0.85 : 2.29), 96.0);
        for (d in 0...Std.int(cast(dist, Float) + minDist)) {
            cx = this.cx + d * shockDir;
            if (this._level == null) {
                levelMap = null;
            } else {
                levelMap = this._level.map;
            }
            this2 = this;
            n = this2.cy + 1;
            if (levelMap.hasColl(cx, n)) {
                if (this._level == null) {
                    team = null;
                } else {
                    team = this._level.map;
                }
                cy3 = this.cy;
                hasColl = team.hasColl(cx, cy3);
            } else {
                hasColl = true;
            }
            if (hasColl) {
                break;
            }
            delayer2 = atk4.delayer;
            shockWaveHit3 = shockWaveHit;
            cx2 = cx;
            var rtHit = shockWaveHit3;
            var rtHitX:Float = (cx2 + 0.5) * 24.0;
            var rtHitY:Float = (this._level.map.getGroundY(cx, this.cy) + 1) * 24;
            delayer2.addS(null, function():Void { rtHit(rtHitX,rtHitY); }, d * 0.05);
        }
        for (d in 0...Std.int(cast(dist, Float) + minDist)) {
            cx = this.cx + -d * shockDir;
            if (this._level == null) {
                levelMap2 = null;
            } else {
                levelMap2 = this._level.map;
            }
            this3 = this;
            n2 = this3.cy + 1;
            if (levelMap2.hasColl(cx, n2)) {
                if (this._level == null) {
                    levelMap3 = null;
                } else {
                    levelMap3 = this._level.map;
                }
                cy6 = this.cy;
                hasColl2 = levelMap3.hasColl(cx, cy6);
            } else {
                hasColl2 = true;
            }
            if (hasColl2) {
                break;
            }
            delayer3 = atk4.delayer;
            shockWaveHit2 = shockWaveHit;
            cx3 = cx;
            var rtHit = shockWaveHit2;
            var rtHitX:Float = (cx3 + 0.5) * 24.0;
            var rtHitY:Float = (this._level.map.getGroundY(cx, this.cy) + 1) * 24;
            delayer3.addS(null, function():Void { rtHit(rtHitX,rtHitY); }, d * 0.05);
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
        var inf7: Rows.MobSkillRow = super.getOldSkillInfos("jump");
        var atk7: tool.skill.OldMobSkill = super.createOldMobSkill(inf7);
        atk7.addFrontRect(50.0, 5.0, cast 0, -0.5, null);
        atk7.dynOnChargeStart = () -> {
        atk7.playChargeSfx(null, null);
        this.spr.get_anim().play("behemothLand", null, null).loop(null);
        return;
    };
        atk7.dynOnExecute = (inf) -> {
        var cdInst: tool.Cooldown.ToolCdInst;
        atk7.playReleaseSfx(null, null);
        var play: AnimManager = this.spr.get_anim().play("behemothFall", null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = 0.5;
        }
        var fx: HParticle = this._level.fx.playAnimOld("fxAirDash", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, 1, 0.5, cast 1, false);
        fx.a = 0.4;
        var fxT: h2d.Tile = fx.t;
        fxT.dx = -Std.int(0.5 * fxT.width);
        fxT.dy = -Std.int(0.7 * fxT.height);
        fx.animXr = 0.5;
        fx.animYr = 0.7;
        this.get_mvWalk().hJump(this.dir * (cast(inf7.props.distance, Float) + 3.0), 1.2, 2.5, false);
        this.cd._setF(1226833920, 0.2 * this.cd.baseFps, false);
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
            var audioTmp = this._level.lAudio;
            var loaderTmp = hxd.Res.get_loader();
            audioTmp.playEvent((cast loaderTmp.loadCache("sfx/enm/enm_behemoth_shout.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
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
            var audioTmp = this._level.lAudio;
            var loaderTmp = hxd.Res.get_loader();
            audioTmp.playEventOn((cast loaderTmp.loadCache("sfx/enm/enm_behemoth_land.wav", hxd.res.Sound) : hxd.res.Sound), this, null, null, null);
            this._level.viewport.shakeS(0.0, 0.75, 0.5);
        }
        if (this.onLandCb != null) {
            this.onLandCb();
        }
    }

    public override function onCooldownEnd(k: String, idx: Int): Void {
        super.onCooldownEnd(k, idx);
        if (k == "blazeArmor") {
            var audioTmp = this._level.lAudio;
            var loaderTmp = hxd.Res.get_loader();
            audioTmp.playEventOn((cast loaderTmp.loadCache("sfx/enm/enm_behemoth_auraend.wav", hxd.res.Sound) : hxd.res.Sound), this, null, null, null);
        }
        if (k == "screamBump") {
            for (h in (cast pr.Level.inlineL41(this._level.entitiesByClass, 60929) : Array<en.Hero>)) {
                var value: Float;
                if (h == null) {
                    value = 99999.0;
                } else {
                    var value2: Float;
                    if (h == null) {
                        value2 = 99999.0;
                    } else {
                        var value3: Float;
                        value3 = this.cx + this.xr - (h.cx + h.xr);
                        var value4: Float;
                        value4 = this.cy + this.yr - 0.020833333333333332 * this.hei - (h.cy + h.yr - 0.020833333333333332 * h.hei);
                        value2 = value3 * value3 + value4 * value4;
                    }
                    value = Math.sqrt(value2);
                }
                if (value <= 5.0) {
                    h.setAffectS(8, 1.0);
                    var dir: Int = (h == null ? this.dir : ((h.cx + h.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
                    h.bump(dir * (0.6 + Math.random() * 0.20000000000000007), 0.0, null);
                }
            }
        }
        if (k == "delayedKill") {
            super.kill();
        }
    }

    public override function onTouch(e: Entity): Void {
        var flag: Bool;
        if (this.bossRushModifiers.bossRushClone != null && e == this.bossRushModifiers.bossRushClone) {
            var cd2: tool.Cooldown = this.cd;
            var n: Int = 1728053248 | (e.__uid & 2097151);
            var cdBaseFps: Float = this.cd.baseFps;
            var flag2: Bool;
            if (cd2.fastCheck.exists(n)) {
                flag2 = true;
            } else {
                cd2._setF(n, cdBaseFps, false);
                flag2 = false;
            }
            flag = !flag2;
        } else {
            flag = false;
        }
        if (flag) {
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
            var n2: Int = 1709178880 | (this.__uid & 2097151);
            eCd._setF(n2, 0.1 * e.cd.baseFps, false);
        }
        super.onTouch(e);
        var flag3: Bool;
        if (e._targetable && super.isOpponent(e) && this.isJumping) {
            var cd3: tool.Cooldown = this.cd;
            var n3: Int = 1728053248 | (e.__uid & 2097151);
            var cdBaseFps2: Float = this.cd.baseFps;
            var flag4: Bool;
            if (cd3.fastCheck.exists(n3)) {
                flag4 = true;
            } else {
                cd3._setF(n3, cdBaseFps2, false);
                flag4 = false;
            }
            flag3 = !flag4;
        } else {
            flag3 = false;
        }
        if (flag3) {
            var dir: Int = (e == null ? this.dir : ((e.cx + e.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
            if (dir == this.dir && !super.moveBlocked()) {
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
        var walkPhase: Bool = this.walkPhase;
        this.walkPhase = !walkPhase;
        this.spr.get_anim().play("behemothWalk" + (this.walkPhase ? "A" : "B"), null, null);
    }

    public function canWalkTo(target: Entity): Bool {
        var flag: Bool;
        if (this.bossRushModifiers.enabled && this.bossRushModifiers.bossRushClone != null) {
            var bossRushModifiersBossRushClone: en.mob.boss.Behemoth = this.bossRushModifiers.bossRushClone;
            flag = bossRushModifiersBossRushClone.life > 0 && !bossRushModifiersBossRushClone.destroyed;
        } else {
            flag = false;
        }
        if (flag) {
            var flag2: Bool;
            if (this.dir == this.bossRushModifiers.bossRushClone.dir) {
                var value: Float;
                if (target == null) {
                    value = 99999.0;
                } else {
                    var value2: Float;
                    if (target == null) {
                        value2 = 99999.0;
                    } else {
                        var value3: Float;
                        value3 = this.cx + this.xr - (target.cx + target.xr);
                        var value4: Float;
                        value4 = this.cy + this.yr - 0.020833333333333332 * this.hei - (target.cy + target.yr - 0.020833333333333332 * target.hei);
                        value2 = value3 * value3 + value4 * value4;
                    }
                    value = Math.sqrt(value2);
                }
                var bossRushModifiersBossRushClone2: en.mob.boss.Behemoth;
                bossRushModifiersBossRushClone2 = this.bossRushModifiers.bossRushClone;
                var value5: Float;
                if (target == null) {
                    value5 = 99999.0;
                } else {
                    var value6: Float;
                    if (target == null) {
                        value6 = 99999.0;
                    } else {
                        var value7: Float;
                        value7 = bossRushModifiersBossRushClone2.cx + bossRushModifiersBossRushClone2.xr - (target.cx + target.xr);
                        var value8: Float;
                        value8 = bossRushModifiersBossRushClone2.cy + bossRushModifiersBossRushClone2.yr - 0.020833333333333332 * bossRushModifiersBossRushClone2.hei - (target.cy + target.yr - 0.020833333333333332 * target.hei);
                        value6 = value7 * value7 + value8 * value8;
                    }
                    value5 = Math.sqrt(value6);
                }
                flag2 = value > value5;
            } else {
                flag2 = false;
            }
            var flag3: Bool;
            if (flag2) {
                var bossRushModifiersBossRushClone3: en.mob.boss.Behemoth;
                bossRushModifiersBossRushClone3 = this.bossRushModifiers.bossRushClone;
                var value9: Float;
                if (bossRushModifiersBossRushClone3 == null) {
                    value9 = 99999.0;
                } else {
                    var value10: Float;
                    if (bossRushModifiersBossRushClone3 == null) {
                        value10 = 99999.0;
                    } else {
                        var value11: Float;
                        value11 = this.cx + this.xr - (bossRushModifiersBossRushClone3.cx + bossRushModifiersBossRushClone3.xr);
                        var value12: Float;
                        value12 = this.cy + this.yr - 0.020833333333333332 * this.hei - (bossRushModifiersBossRushClone3.cy + bossRushModifiersBossRushClone3.yr - 0.020833333333333332 * bossRushModifiersBossRushClone3.hei);
                        value10 = value11 * value11 + value12 * value12;
                    }
                    value9 = Math.sqrt(value10);
                }
                flag3 = value9 < 5.0;
            } else {
                flag3 = false;
            }
            if (flag3) {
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
            var flag: Bool;
            if (!this.cd.fastCheck.exists(1226833920) && this.isJumping) {
                if (this._level != null) {
                    var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                    if (levelMap != null) {
                        var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
                        if (levelMap2.hasColl(this.cx, this.cy + 1)) {
                            if (this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                                flag = true;
                            } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                var levelMap3: LevelMap = (this._level == null ? null : this._level.map);
                                flag = this.cx >= 0 && this.cx < levelMap3.wid && this.cy >= 0 && this.cy < levelMap3.hei && levelMap3.collisions[this.cx + this.cy * levelMap3.wid] & 512 != 0;
                            } else {
                                flag = false;
                            }
                        } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            var levelMap3: LevelMap = (this._level == null ? null : this._level.map);
                            flag = this.cx >= 0 && this.cx < levelMap3.wid && this.cy >= 0 && this.cy < levelMap3.hei && levelMap3.collisions[this.cx + this.cy * levelMap3.wid] & 512 != 0;
                        } else {
                            flag = false;
                        }
                    } else {
                        flag = false;
                    }
                } else {
                    flag = false;
                }
            } else {
                flag = false;
            }
            if (flag) {
                this.isJumping = false;
            }
            if (this.cd.fastCheck.exists(1828716544)) {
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
                    var blazeArea: tool.Area;
                    blazeArea = this.blazeArea;
                    var flag2: Bool;
                    if (e1.life > 0 && !e1.destroyed) {
                        if (e1.useRectHitbox) {
                            if (blazeArea.isCircle) {
                                var value: Float;
                                if (blazeArea.relativeTo == null) {
                                    value = blazeArea.x;
                                } else {
                                    var relativeTo2: Entity;
                                    relativeTo2 = blazeArea.relativeTo;
                                    value = (relativeTo2.cx + relativeTo2.xr) * 24.0 + blazeArea.x * blazeArea.relativeTo.dir;
                                }
                                var flag3: Bool;
                                if (value >= (e1.cx + e1.xr) * 24.0 - e1.radius - blazeArea.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                    var value2: Float;
                                    if (blazeArea.relativeTo == null) {
                                        value2 = blazeArea.x;
                                    } else {
                                        var relativeTo3: Entity;
                                        relativeTo3 = blazeArea.relativeTo;
                                        value2 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + blazeArea.x * blazeArea.relativeTo.dir;
                                    }
                                    flag3 = value2 < (e1.cx + e1.xr) * 24.0 + e1.radius + blazeArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    flag3 = false;
                                }
                                var flag4: Bool;
                                if (flag3) {
                                    var value3: Float;
                                    if (blazeArea.relativeTo == null) {
                                        value3 = blazeArea.y;
                                    } else {
                                        if (blazeArea.relativeTo.affects[0].length > 0) {
                                            var relativeTo4: Entity;
                                            relativeTo4 = blazeArea.relativeTo;
                                            value3 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - blazeArea.relativeTo.hei * 0.5 + blazeArea.y;
                                        } else {
                                            var relativeTo5: Entity;
                                            relativeTo5 = blazeArea.relativeTo;
                                            value3 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + blazeArea.y;
                                        }
                                    }
                                    flag4 = value3 >= (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 - e1.hei * 0.5 - blazeArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    flag4 = false;
                                }
                                if (flag4) {
                                    var value4: Float;
                                    if (blazeArea.relativeTo == null) {
                                        value4 = blazeArea.y;
                                    } else {
                                        if (blazeArea.relativeTo.affects[0].length > 0) {
                                            var relativeTo6: Entity;
                                            relativeTo6 = blazeArea.relativeTo;
                                            value4 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - blazeArea.relativeTo.hei * 0.5 + blazeArea.y;
                                        } else {
                                            var relativeTo7: Entity;
                                            relativeTo7 = blazeArea.relativeTo;
                                            value4 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + blazeArea.y;
                                        }
                                    }
                                    flag2 = value4 < (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 + e1.hei * 0.5 + blazeArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    flag2 = false;
                                }
                            } else {
                                var value5: Float;
                                if (blazeArea.relativeTo == null) {
                                    value5 = blazeArea.x;
                                } else {
                                    var relativeTo8: Entity;
                                    relativeTo8 = blazeArea.relativeTo;
                                    value5 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + blazeArea.x * blazeArea.relativeTo.dir;
                                }
                                var flag5: Bool;
                                if (value5 >= (e1.cx + e1.xr) * 24.0 - e1.radius - blazeArea.widPx * 0.5) {
                                    var value6: Float;
                                    if (blazeArea.relativeTo == null) {
                                        value6 = blazeArea.x;
                                    } else {
                                        var relativeTo9: Entity;
                                        relativeTo9 = blazeArea.relativeTo;
                                        value6 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + blazeArea.x * blazeArea.relativeTo.dir;
                                    }
                                    flag5 = value6 < (e1.cx + e1.xr) * 24.0 + e1.radius + blazeArea.widPx * 0.5;
                                } else {
                                    flag5 = false;
                                }
                                var flag6: Bool;
                                if (flag5) {
                                    var value7: Float;
                                    if (blazeArea.relativeTo == null) {
                                        value7 = blazeArea.y;
                                    } else {
                                        if (blazeArea.relativeTo.affects[0].length > 0) {
                                            var relativeTo10: Entity;
                                            relativeTo10 = blazeArea.relativeTo;
                                            value7 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - blazeArea.relativeTo.hei * 0.5 + blazeArea.y;
                                        } else {
                                            var relativeTo11: Entity;
                                            relativeTo11 = blazeArea.relativeTo;
                                            value7 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + blazeArea.y;
                                        }
                                    }
                                    flag6 = value7 >= (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 - e1.hei * 0.5 - blazeArea.heiPx * 0.5;
                                } else {
                                    flag6 = false;
                                }
                                if (flag6) {
                                    var value8: Float;
                                    if (blazeArea.relativeTo == null) {
                                        value8 = blazeArea.y;
                                    } else {
                                        if (blazeArea.relativeTo.affects[0].length > 0) {
                                            var relativeTo12: Entity;
                                            relativeTo12 = blazeArea.relativeTo;
                                            value8 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - blazeArea.relativeTo.hei * 0.5 + blazeArea.y;
                                        } else {
                                            var relativeTo13: Entity;
                                            relativeTo13 = blazeArea.relativeTo;
                                            value8 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + blazeArea.y;
                                        }
                                    }
                                    flag2 = value8 < (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 + e1.hei * 0.5 + blazeArea.heiPx * 0.5;
                                } else {
                                    flag2 = false;
                                }
                            }
                        } else {
                            if (blazeArea.isCircle) {
                                var value9: Float;
                                if (blazeArea.relativeTo == null) {
                                    value9 = blazeArea.x;
                                } else {
                                    var relativeTo14: Entity;
                                    relativeTo14 = blazeArea.relativeTo;
                                    value9 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + blazeArea.x * blazeArea.relativeTo.dir;
                                }
                                var value10: Float;
                                if (blazeArea.relativeTo == null) {
                                    value10 = blazeArea.y;
                                } else {
                                    if (blazeArea.relativeTo.affects[0].length > 0) {
                                        var relativeTo15: Entity;
                                        relativeTo15 = blazeArea.relativeTo;
                                        value10 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - blazeArea.relativeTo.hei * 0.5 + blazeArea.y;
                                    } else {
                                        var relativeTo16: Entity;
                                        relativeTo16 = blazeArea.relativeTo;
                                        value10 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + blazeArea.y;
                                    }
                                }
                                var value11: Float;
                                value11 = (e1.cx + e1.xr) * 24.0;
                                var value12: Float;
                                value12 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5;
                                flag2 = (value9 - value11) * (value9 - value11) + (value10 - value12) * (value10 - value12) <= (blazeArea.widPx / 24.0 * 24.0 * 0.5 + e1.radius) * (blazeArea.widPx / 24.0 * 24.0 * 0.5 + e1.radius);
                            } else {
                                var value13: Float;
                                if (blazeArea.relativeTo == null) {
                                    value13 = blazeArea.x;
                                } else {
                                    var relativeTo17: Entity;
                                    relativeTo17 = blazeArea.relativeTo;
                                    value13 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + blazeArea.x * blazeArea.relativeTo.dir;
                                }
                                var flag7: Bool;
                                if ((e1.cx + e1.xr) * 24.0 >= value13 - blazeArea.widPx * 0.5 - e1.radius * 0.75) {
                                    var value14: Float;
                                    if (blazeArea.relativeTo == null) {
                                        value14 = blazeArea.x;
                                    } else {
                                        var relativeTo18: Entity;
                                        relativeTo18 = blazeArea.relativeTo;
                                        value14 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + blazeArea.x * blazeArea.relativeTo.dir;
                                    }
                                    flag7 = (e1.cx + e1.xr) * 24.0 < value14 + blazeArea.widPx * 0.5 + e1.radius * 0.75;
                                } else {
                                    flag7 = false;
                                }
                                var flag8: Bool;
                                if (flag7) {
                                    var value15: Float;
                                    if (blazeArea.relativeTo == null) {
                                        value15 = blazeArea.y;
                                    } else {
                                        if (blazeArea.relativeTo.affects[0].length > 0) {
                                            var relativeTo19: Entity;
                                            relativeTo19 = blazeArea.relativeTo;
                                            value15 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - blazeArea.relativeTo.hei * 0.5 + blazeArea.y;
                                        } else {
                                            var relativeTo20: Entity;
                                            relativeTo20 = blazeArea.relativeTo;
                                            value15 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + blazeArea.y;
                                        }
                                    }
                                    flag8 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 >= value15 - blazeArea.heiPx * 0.5 - e1.radius * 0.75;
                                } else {
                                    flag8 = false;
                                }
                                if (flag8) {
                                    var value16: Float;
                                    if (blazeArea.relativeTo == null) {
                                        value16 = blazeArea.y;
                                    } else {
                                        if (blazeArea.relativeTo.affects[0].length > 0) {
                                            var relativeTo21: Entity;
                                            relativeTo21 = blazeArea.relativeTo;
                                            value16 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - blazeArea.relativeTo.hei * 0.5 + blazeArea.y;
                                        } else {
                                            var relativeTo22: Entity;
                                            relativeTo22 = blazeArea.relativeTo;
                                            value16 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + blazeArea.y;
                                        }
                                    }
                                    flag2 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 < value16 + blazeArea.heiPx * 0.5 + e1.radius * 0.75;
                                } else {
                                    flag2 = false;
                                }
                            }
                        }
                    } else {
                        flag2 = false;
                    }
                    if (flag2) {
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

    public function applyBossRushModifier(bossRushProps: Rows.BossRushBossesRowProps): Void {
        this.bossRushModifiers.enabled = true;
        this.shouldScream = false;
        super.initLife(this.maxLife * 0.8 * tool.bossRush.BossRushMode.getBossLifePrctModifier(), null);
        this.bossLevel = (pr.Game.ME.user.br_numActivated() < 5 ? 3 : 6);
        this.initSkills();
        var length: Int = (pr.Level.inlineL41(this._level.entitiesByClass, 13045) : Array<en.mob.boss.Behemoth>).length;
        if (length < 2) {
            var value: Float = (this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0;
            var behemoth: en.mob.boss.Behemoth = new en.mob.boss.Behemoth(this._level, this.cx + 1, this.cy, Std.int(value), this.trueLifeTier);
            behemoth.init();
            this.bossRushModifiers.bossRushClone = behemoth;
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

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.boss.Behemoth.__eclids;
    }

    public dynamic function onLandCb(): Void {
    }
}
