// This file has been completely decompiled.
package en.mob.boss.death;

import achievements.EAchievement;
import en.mob.boss.death.DeathChain;
import level.LevelTypes.Marker;
import ui.HUD;
import libs.Rand;
import libs.RandList;
import libs.heaps.HParticle;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.HSpriteBatch;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import tool.Cooldown.Weapon;
import en.Active;
import tool.Cooldown.__ClosureCtx_15270;
import tool.Cooldown.__ClosureCtx_15276;
import tool.Cooldown.__ClosureCtx_15279;
import tool.Cooldown.__ClosureCtx_15290;
import tool.Cooldown.__ClosureCtx_15292;
import tool.Cooldown.__ClosureCtx_15294;
import tool.Cooldown.__ClosureCtx_15302;
class Death extends en.mob.Boss implements en.interfaces.BossRushEntity {
    @:generated public static var __eclids: Array<Int> = [7758, 44161, 32068, 38538];

    public var rseed: Rand;
    public var phases: Array<Int> = cast hl.types.ArrayBase.allocI32(new hl.Bytes(0), 0);
    public var sicklesEnabled: Bool = false;
    public var currentAction: en.mob.boss.death.DeathAction = en.mob.boss.death.DeathAction.None;
    public var nextAction: en.mob.boss.death.DeathAction = en.mob.boss.death.DeathAction.None;
    public var forcedAction: en.mob.boss.death.DeathAction = en.mob.boss.death.DeathAction.None;
    public var moveMode: en.mob.boss.death.DeathMoveMode = en.mob.boss.death.DeathMoveMode.Constant;
    public var moveSpeed: Float = 1.5;
    public var availableDests: Array<tool.CPoint>;
    public var arenaRight: tool.CPoint;
    public var arenaLeft: tool.CPoint;
    public var groundY: Float;
    public var moveDest: tool.FPoint;
    public var oldDir: Int;
    @:s public var scythe: en.mob.boss.death.DeathScythe = null;
    @:s public var ultiChains: Array<DeathChain> = ([] : Array<DeathChain>);
    @:s public var soulLevel: Int = 0;
    @:s public var soulOrbs: Array<en.mob.boss.death.SoulOrb> = ([] : Array<en.mob.boss.death.SoulOrb>);
    @:s public var isChokingHero: Bool = false;
    @:s public var bossRushModifiers: { var cdMul: Float; var enabled: Bool; var lockMul: Float; var soulsToSteal: Int; };
    public var speedMul: Float;
    public var shotSouls: Int = 0;
    public var scytheCombo: tool.skill.OldMobSkill;
    public var bigScytheAtkDown: tool.skill.OldMobSkill;
    public var bigScytheAtkUp: tool.skill.OldMobSkill;
    public var scytheThrow: tool.skill.OldMobSkill;
    public var soulShot: tool.skill.OldMobSkill;
    public var soulBlast: tool.skill.OldMobSkill;
    public var soulUltimate: tool.skill.OldMobSkill;
    public var sbFx: HSpriteBatch;
    public var sbFxAdd: HSpriteBatch;
    public var sbFxBack: HSpriteBatch;
    public var scytheComboFx: HParticle;
    public var ultiDarkness: h2d.Graphics;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "Death", dmgTier, lifeTier);
        super.setPosCase(this.cx + 20, this.cy, null, null);
        this.hei = 132.0;
        this.radius = 36.0;
        this.hasGravity = false;
        this.collisionMode = CollisionMode.IgnoreOneWay;
        this.isAlwaysUpdated = true;
        this.frict = 0.7;
        this.useRectHitbox = true;
        this.resetAffectResist();
        super.setAffectResist(89, 0.8);
        super.setAffectResist(90, 0.35);
        super.setAffectResist(88, 0.35);
        super.setAffectResist(91, 0.35);
        super.setAffectResist(9, 0.7);
        super.setAffectResist(114, 0.8);
        super.setAffectResist(119, 0.4);
        super.setAffectResist(92, 0.5);
        this.setAffectS(47, 99999.0);
        this.bossLevel = 0;
        this.bossRushModifiers = { enabled: false, soulsToSteal: 2, cdMul: 0.25, lockMul: 0.125 };
    }

    @:generated public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.boss.death.Death {
        var e: en.mob.boss.death.Death = new en.mob.boss.death.Death(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public function get_coreTracks(): Array<Int> {
        if (this.animationTracks != null) {
            return (this.animationTracks.get(this.spr.groupName) : haxe.ds.StringMap<Dynamic>).get("Bip001 Spine2");
        }
        return null;
    }

    public override function get_shootY(): Float {
        return (this.cy + this.yr) * 24.0 - 112.0;
    }

    public override function get_shootX(): Float {
        return (this.cx + this.xr) * 24.0 + this.dir * 50;
    }

    public function coreX(): Float {
        var pivotXToGlobal: Float = this.spr.x - this.spr.frameData.realWid * this.spr.pivot.centerFactorX * this.dir;
        return pivotXToGlobal + (this.get_coreTracks() : tool.AnimationTrack.AnimationTrack).x(this.spr.frame) * this.dir;
    }

    public function coreY(): Float {
        var pivotYToGlobal: Float = this.spr.y - this.spr.frameData.realHei * this.spr.pivot.centerFactorY;
        return pivotYToGlobal + (this.get_coreTracks() : tool.AnimationTrack.AnimationTrack).y(this.spr.frame);
    }

    public override function init(): Void {
        super.init();
        this.rseed = new Rand(this._level.map.seed);
        var nbBossCells: Int = pr.Game.ME.user.br_numActivated();
        switch (nbBossCells) {
            case 1, 2, 3:
                this.phases = [1, 2, 3, 5];
                this.levelUpSteps.push({ curLB: 0, lifeStep: 0.8, cond: null });
                this.levelUpSteps.push({ curLB: 1, lifeStep: 0.6, cond: null });
                this.levelUpSteps.push({ curLB: 2, lifeStep: 0.3, cond: null });
            case 4, 5:
                this.phases = [2, 4, 5];
                this.levelUpSteps.push({ curLB: 0, lifeStep: 0.6, cond: null });
                this.levelUpSteps.push({ curLB: 1, lifeStep: 0.3, cond: null });
            default:
                this.phases = [0, 1, 2, 3];
                this.levelUpSteps.push({ curLB: 0, lifeStep: 0.8, cond: null });
                this.levelUpSteps.push({ curLB: 1, lifeStep: 0.6, cond: null });
                this.levelUpSteps.push({ curLB: 2, lifeStep: 0.3, cond: null });
        }
        this.onBossLevelUp();
        this.availableDests = ([] : Array<tool.CPoint>);
        for (m in this.bossRoom.getMarkersOfType("CustomSpot")) {
            var mCustomId: String;
            mCustomId = m.customId;
            switch (mCustomId) {
                case "arenaLeft":
                    this.arenaLeft = new tool.CPoint(m.cx + this.bossRoom.x, m.cy + this.bossRoom.y);
                case "arenaRight":
                    this.arenaRight = new tool.CPoint(m.cx + this.bossRoom.x, m.cy + this.bossRoom.y);
                case "deathDestination":
                    this.availableDests.push(new tool.CPoint(m.cx + this.bossRoom.x, m.cy + this.bossRoom.y));
                default:
                    continue;
            }
        }
        this.groundY = (this._level.map.getGroundY(this.arenaRight.cx, this.arenaRight.cy) + 1) * 24;
        this.oldDir = this.dir;
        this.defeatAchievement = EAchievement.FIGHT_BEAT_DEATH;
        this.defeatFlawlessAchievement = EAchievement.FIGHT_BEAT_DEATH_NODAMAGE;
        if (pr.Game.ME.isBossRush()) {
            pr.Game.ME.bossRush.registerBoss(this);
        }
    }

    public override function initGfx(): Void {
        super.initGfx();
        var get3: SpriteLib = Assets.lib.get("atlas/Adele.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get3, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/Adele0_n.png", hxd.res.Image) : hxd.res.Image)));
        super.setColorMap("Adele", "default", null);
        super.set_easeSpritePos(true);
        this.spr.get_anim().registerStateAnim("idle", 0, null, () -> true);
        this.spr.get_anim().registerStateAnim("walkBack", 1, null, () -> this.isMovingAtWalkSpeed() && this.dx * this.dir < 0.0);
        this.spr.get_anim().registerStateAnim("walk", 2, null, () -> this.isMovingAtWalkSpeed() && this.dx * this.dir >= 0.0);
        this.spr.get_anim().registerStateAnim("lanceFauxDash_load", 5, null, function(): Bool {
        var sprLib: SpriteLib;
        var var9: Float;
        if (this.cd.fastCheck.exists(184549376)) {
            var get2: tool.Cooldown.ToolCdInst = this.cd.fastCheck.get(184549376);
            sprLib = this.spr.lib;
            if (get2 == null) {
                var9 = 0.0;
            } else {
                var9 = get2.frames;
            }
        } else {
            return false;
        }
        return var9 < (sprLib.groups.get("lanceFauxDash_load") : LibGroup).anim.length - 20;
    });
        this.spr.get_anim().registerStateAnim("lanceFauxDash_charge", 6, null, () -> this.cd.fastCheck.exists(186646528));
        this.spr.get_anim().registerStateAnim("stun", 7, null, () -> this.affects[8].length > 0);
        this.spr.get_anim().registerTransition("walk", "idle", "walk_toIdle", null, null, null);
        this.spr.get_anim().registerTransition("idle", "walk", "walk_toIdle", null, true, null);
        this.spr.get_anim().registerTransition("walkBack", "idle", "walkBack_toIdle", null, null, null);
        this.spr.get_anim().registerTransition("idle", "walkBack", "walkBack_toIdle", null, true, null);
        this.animationTracks = Assets.getAnimationTracks(({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/Adele_tracks.json", hxd.res.Resource); }));
        if (this.sbFx != null) {
            var sbFx2: HSpriteBatch = this.sbFx;
            if (sbFx2 != null && sbFx2.parent != null) {
                sbFx2.parent.removeChild(sbFx2);
            }
        }
        if (this.sbFxAdd != null) {
            var sbFxAdd2: HSpriteBatch = this.sbFxAdd;
            if (sbFxAdd2 != null && sbFxAdd2.parent != null) {
                sbFxAdd2.parent.removeChild(sbFxAdd2);
            }
        }
        if (this.sbFxBack != null) {
            var sbFxBack2: HSpriteBatch = this.sbFxBack;
            if (sbFxBack2 != null && sbFxBack2.parent != null) {
                sbFxBack2.parent.removeChild(sbFxBack2);
            }
        }
        var fxDeath: SpriteLib = Assets.tryGetAtlas(DynamicLoadAtlas.FxDeath);
        if (fxDeath != null) {
            if (fxDeath.pages.length > 1) {
                throw "Cannot access tile when there is multiple pages";
            }
            this.sbFx = new HSpriteBatch(fxDeath.pages[0], null);
            this.sbFx.hasRotationScale = true;
            this._level.scroller.addChildAt(this.sbFx, Const.DP_FOREGROUND_FX);
            if (fxDeath.pages.length > 1) {
                throw "Cannot access tile when there is multiple pages";
            }
            this.sbFxAdd = new HSpriteBatch(fxDeath.pages[0], null);
            this.sbFxAdd.hasRotationScale = true;
            this.sbFxAdd.blendMode = h2d.BlendMode.Add;
            this._level.scroller.addChildAt(this.sbFxAdd, Const.DP_FOREGROUND_FX);
            if (fxDeath.pages.length > 1) {
                throw "Cannot access tile when there is multiple pages";
            }
            this.sbFxBack = new HSpriteBatch(fxDeath.pages[0], null);
            this.sbFxBack.hasRotationScale = true;
            this._level.scroller.addChildAt(this.sbFxBack, Const.DP_ROOM_BACK_FX);
        }
        Assets.lib.get("atlas/AdeleSytheProjectile.atlas");
        Assets.lib.get("atlas/AdeleSythe.atlas");
    }

    public override function initSkills(): Void {
        super.initSkills();
        var inf: Rows.MobSkillRow = super.getOldSkillInfos("scytheCombo");
        this.scytheCombo = super.createOldMobSkill(inf);
        this.scytheCombo.setTimers(inf.charge, this.adaptCDDuration(inf.coolDown), null);
        this.scytheCombo.addFrontRect(inf.radius, 10.0, null, null, null);
        this.scytheCombo.dynOnChargeStart = function(): Void {
            this.scytheCombo.playChargeSfx(null, null);
            var atkFx: HParticle = this._level.fx.playDynamicAtlasAnim(this.sbFx, DynamicLoadAtlas.FxDeath, "fxSytheSummoning", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, 90, 1.0, this.scytheCombo.getCastSpeed());
            var play2: AnimManager = this.spr.get_anim().play("invocation_start", null, null);
            play2.play(inf.chargeAnim, 1, true);
            if (!play2.destroyed && play2.stack.length > 0) {
                play2.stack[play2.stack.length - 1].speed = cast(inf.chargeAnimSpd, Float);
            }
            atkFx.onUpdate = function(this_: HParticle) {
                var scytheComboChargeF: Float = this.scytheCombo.chargeF;
                if (!(0.0 < scytheComboChargeF)) {
                    this_.kill();
                }
            };
        };
        this.scytheCombo.dynOnCharging = (this_) -> {
            var gameHero: en.Hero;
            if (this.moveDest == null && this_ > 0.95) {
                var dir2: Int = this.dir;
                if (dir2 == -1) {
                    gameHero = this._level.game.hero;
                    this.moveDest = new tool.FPoint((this.arenaLeft.cx + 0.5) * 24.0, (gameHero.cy + gameHero.yr) * 24.0 - this.hei / 2.0 - 5.0);
                } else {
                    var gameHero2: en.Hero = this._level.game.hero;
                    this.moveDest = new tool.FPoint((this.arenaRight.cx + 0.5) * 24.0, (gameHero2.cy + gameHero2.yr) * 24.0 - this.hei / 2.0 - 5.0);
                }
                this.moveMode = en.mob.boss.death.DeathMoveMode.Constant;
                this.moveSpeed = cast(inf.props.move, Float);
            }
            return;
        };
        this.scytheCombo.dynOnAttackAnim = () -> {
            var cdInst: tool.Cooldown.ToolCdInst;
            var fx2: Fx = this._level.fx;
            var sbFx2: HSpriteBatch = this.sbFx;
            var fxId2: String = inf.fxId;
            this.scytheComboFx = fx2.playDynamicAtlasAnim(sbFx2, DynamicLoadAtlas.FxDeath, fxId2, (this.cx+this.xr)*24.0, (this.cy+this.yr)*24.0, this.dir, true, 99999, 1.0, cast(inf.execAnimSpd,Float)*this.scytheCombo.getCastSpeed());
            var loop2: AnimManager = this.spr.get_anim().play(inf.execAnim, null, null).loop(null);
            if (!loop2.destroyed && loop2.stack.length > 0) {
                loop2.stack[loop2.stack.length - 1].speed = cast(inf.execAnimSpd, Float);
            }
            var cd2: tool.Cooldown = this.cd;
            var var86: Float = Math.ffloor(99999.0 * this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.ToolCdInst = cd2.fastCheck.get(752877568);
            if (get2 != null && var86 < get2.frames && false) {} else {
                if (var86 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var86;
                    } else {
                        cdInst = new tool.Cooldown.ToolCdInst(752877568, var86);
                        cd2.fastCheck.set(752877568, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            this.lockAiS(99999.0);
            this.resistAllAffects();
            return;
        };
        this.scytheCombo.dynOnExecute = function(rtLiftedArg0: Float): Void {
            this.moveSpeed = cast(inf.props.speed, Float);
            this.scytheCombo.playReleaseSfx(null, null);
        };
        this.scytheCombo.dynOnTouchEntity = (this_) -> {
            var cdInst: tool.Cooldown.ToolCdInst;
            var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf.power, null);
            tool.atk.AttackUtils.hit(a, this_);
            var cd2: tool.Cooldown = this.cd;
            var var26: Int = 754974720 | (this_.__uid & 2097151);
            var var30: Float = Math.ffloor(this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.ToolCdInst = cd2.fastCheck.get(var26);
            if (get2 != null && var30 < get2.frames && false) {} else {
                if (var30 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var30;
                    } else {
                        cdInst = new tool.Cooldown.ToolCdInst(var26, var30);
                        cd2.fastCheck.set(var26, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            if (Std.is(this_, en.Hero) && (a.hitResult == HitResult.Normal || a.hitResult == HitResult.Critical)) {
                var stealSoulCount: Int = this.getStealSoulCount();
                this.stealSoul(stealSoulCount);
            }
            return;
        };
        this.scytheCombo.dynOnInterrupt = function(ratio: Float) {
            var cdInst: tool.Cooldown.ToolCdInst;
            this.currentAction = en.mob.boss.death.DeathAction.None;
            this.unlockAi();
            this.lockAiAdaptedS(0.5);
            var arg0Cd: tool.Cooldown = this.cd;
            var var28: Float = Math.ffloor(0.3 * this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.ToolCdInst = arg0Cd.fastCheck.get(748683264);
            if (get2 != null && var28 < get2.frames && false) {} else {
                if (var28 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        arg0Cd.cdList.remove(get2);
                        get2.frames = 0.0;
                        arg0Cd.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var28;
                    } else {
                        cdInst = new tool.Cooldown.ToolCdInst(748683264, var28);
                        arg0Cd.fastCheck.set(748683264, cdInst);
                        arg0Cd.cdList.push(cdInst);
                    }
                }
            }
            var arg0ScytheCombo: tool.skill.OldMobSkill = this.scytheCombo;
            var secToFrames2: Float = arg0ScytheCombo.secToFrames(this.adaptCDDuration(this.scytheCombo.infos.coolDown));
            arg0ScytheCombo.coolDownF = secToFrames2;
            arg0ScytheCombo.onSetCooldown(secToFrames2);
            this.spr.get_anim().stopWithStateAnims();
            if (this.scytheComboFx != null) {
                this.scytheComboFx.kill();
                this.scytheComboFx = null;
            }
            this.resetMove();
            var arg0Cd2: tool.Cooldown = this.cd;
            var get3: tool.Cooldown.ToolCdInst = arg0Cd2.fastCheck.get(752877568);
            if (get3 != null) {
                arg0Cd2.cdList.remove(get3);
                get3.frames = 0.0;
                arg0Cd2.fastCheck.remove(get3.k);
            }
            this.resetAffectResist();
        };
        var preshotFxOffsetX: Int = 80;
        var preshotFxOffsetY: Int = -100;
        var inf1: Rows.MobSkillRow = super.getOldSkillInfos("bigScytheAtkDown");
        this.bigScytheAtkDown = super.createOldMobSkill(inf1);
        this.bigScytheAtkDown.setTimers(inf1.charge, this.adaptCDDuration(inf1.coolDown), null);
        this.bigScytheAtkDown.addFrontRect(inf1.radius, cast(inf1.props.height, Float), null, null, null);
        this.bigScytheAtkDown.dynOnChargeStart = function():Void {
            this.bigScytheAtkDown.playChargeSfx(null, null);
            var invocationAnim: AnimManager = this.spr.get_anim().play("invocation_start", null, null);
            invocationAnim.onEnd(function() {
                var var13: Float = inf1.charge - this.spr.get_anim().getDurationS(60.0);
                this.scythePreshotFx_loop(var13, preshotFxOffsetX, preshotFxOffsetY, this.bigScytheAtkDown);
            });
            var atkFx: HParticle = this._level.fx.playDynamicAtlasAnim(this.sbFx, DynamicLoadAtlas.FxDeath, "fxSytheSummoning", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, 90, 1.0, this.bigScytheAtkDown.getCastSpeed());
            invocationAnim.play(inf1.chargeAnim, 1, true);
            if (!invocationAnim.destroyed && invocationAnim.stack.length > 0) {
                invocationAnim.stack[invocationAnim.stack.length - 1].speed = cast(inf1.chargeAnimSpd, Float);
            }
            invocationAnim.play("fauchageDown_charge", 99999, true);
            if (!invocationAnim.destroyed && invocationAnim.stack.length > 0) {
                invocationAnim.stack[invocationAnim.stack.length - 1].speed = cast(inf1.chargeAnimSpd, Float);
            }
            atkFx.onUpdate = function(preshotFxOffsetX: HParticle) {
                var bigScytheAtkDownChargeF: Float = this.bigScytheAtkDown.chargeF;
                if (!(0.0 < bigScytheAtkDownChargeF)) {
                    preshotFxOffsetX.kill();
                }
            };
        };
        this.bigScytheAtkDown.dynOnCharging = function(r: Float) {
            var var26: Int;
            var anim: AnimManager = this.spr.get_anim();
            var var5: String = (!anim.destroyed && anim.stack.length > 0 ? anim.stack[0].group : null);
            if (var5 == "invocation_start" && this.spr.get_anim().getPlayRatio() >= 0.95) {
                var gameHero: en.Hero = this._level.game.hero;
                if (gameHero == null) {
                    var26 = this.dir;
                } else {
                    var px=(this.cx+this.xr)*24.0; var26=((gameHero.cx+gameHero.xr)*24.0 < px ? -1 : 1);
                }
                var var39: Int = (var26 >= 0 ? 1 : -1);
                if (this.onDirChange != null && this.dir != var39) {
                    this.onDirChange(var39);
                }
                @:bypassAccessor this.dir = var39;
            }
        };
        this.bigScytheAtkDown.dynOnAttackAnim = function(): Void {
            var play2: AnimManager = this.spr.get_anim().play(inf1.execAnim, null, null);
            if (!play2.destroyed && play2.stack.length > 0) {
                play2.stack[play2.stack.length - 1].speed = cast(inf1.execAnimSpd, Float);
            }
            if (!this.bigScytheAtkUp.isReady()) {
                var cd2: tool.Cooldown = this.cd;
                cd2._setF(759169024, (this.spr.get_anim().getDurationF() - 1.0), false);
            }
            var xFx: Float = (this.cx + this.xr) * 24.0 + this.dir * cast(inf1.props.x, Float);
            var yFx: Float = (this.cy + this.yr) * 24.0 + cast(inf1.props.y, Float);
            var atkFx: HParticle = this._level.fx.playDynamicAtlasAnim(this.sbFx, DynamicLoadAtlas.FxDeath, inf1.fxId, xFx, yFx, this.dir, false, 0, 1.0, cast(inf1.execAnimSpd, Float) * this.bigScytheAtkDown.getCastSpeed());
            atkFx.onUpdate = function(inf: HParticle) {
                var bigScytheAtkDownChargeF: Float = this.bigScytheAtkDown.chargeF;
                if (!(0.0 < bigScytheAtkDownChargeF)) {
                    inf.kill();
                }
            };
            var cd4: tool.Cooldown = this.cd;
            var cd3: tool.Cooldown = this.cd;
            cd4._setF(748683264, (this.spr.get_anim().getDurationS(60.0) + 0.15) * cd3.baseFps, false);
        };
        this.bigScytheAtkDown.dynOnExecute = function(rtLiftedArg0: Float): Void {
            this.bigScytheAtkDown.playReleaseSfx(null, null);
            this.scythePreshotFx_exec(preshotFxOffsetX, preshotFxOffsetY, inf1);
            if (this.bigScytheAtkUp.isReady()) {
                this.lockAiS(0.3);
            } else {
                this.currentAction = en.mob.boss.death.DeathAction.None;
                var var35: Float = 1.2 + Math.random() * 1.3;
                this.lockAiAdaptedS(var35);
                var cd2: tool.Cooldown = this.cd;
                cd2._setF(748683264, this.cd.baseFps, false);
            }
            var w: Float = inf1.radius * 24.0;
            var h: Float = cast(inf1.props.height, Float) * 24.0;
            var a: tool.Area = new tool.Area(w, h);
            a.setRelativePos(this, w * 0.5, 0.0);
        };
        this.bigScytheAtkDown.dynOnTouchEntity = (inf) -> {
            var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf1.power, null);
            a.addTag(7);
            tool.atk.AttackUtils.hit(a, inf);
            if (Std.is(inf, en.Hero) && (a.hitResult == HitResult.Normal || a.hitResult == HitResult.Critical)) {
                var stealSoulCount: Int = this.getStealSoulCount();
                this.stealSoul(stealSoulCount);
            }
            return;
        };
        this.bigScytheAtkDown.dynOnInterrupt = function(ratio: Float) {
            var cdInst: tool.Cooldown.ToolCdInst;
            this.currentAction = en.mob.boss.death.DeathAction.None;
            this.lockAiAdaptedS(0.5 + Math.random() * 0.5);
            var arg0Cd: tool.Cooldown = this.cd;
            var var25: Float = Math.ffloor(0.3 * this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.ToolCdInst = arg0Cd.fastCheck.get(748683264);
            if (get2 != null && var25 < get2.frames && false) {} else {
                if (var25 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        arg0Cd.cdList.remove(get2);
                        get2.frames = 0.0;
                        arg0Cd.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var25;
                    } else {
                        cdInst = new tool.Cooldown.ToolCdInst(748683264, var25);
                        arg0Cd.fastCheck.set(748683264, cdInst);
                        arg0Cd.cdList.push(cdInst);
                    }
                }
            }
        };
        var inf2: Rows.MobSkillRow = super.getOldSkillInfos("bigScytheAtkUp");
        this.bigScytheAtkUp = super.createOldMobSkill(inf2);
        this.bigScytheAtkUp.setTimers(inf2.charge, this.adaptCDDuration(inf2.coolDown), null);
        this.bigScytheAtkUp.addFrontRect(inf2.radius, cast(inf2.props.height, Float), null, null, null);
        this.bigScytheAtkUp.dynOnChargeStart = () -> {
            this.bigScytheAtkUp.playChargeSfx(null, null);
            var play2: AnimManager = this.spr.get_anim().play(inf2.chargeAnim, null, null);
            if (!play2.destroyed && play2.stack.length > 0) {
                play2.stack[play2.stack.length - 1].speed = cast(inf2.chargeAnimSpd, Float);
            }
            play2.play("fauchageUp_charge", 99999, true);
            if (!play2.destroyed && play2.stack.length > 0) {
                play2.stack[play2.stack.length - 1].speed = cast(inf2.chargeAnimSpd, Float);
            }
            this.scythePreshotFx_loop(inf2.charge, preshotFxOffsetX, preshotFxOffsetY, this.bigScytheAtkUp);
            return;
        };
        this.bigScytheAtkUp.dynOnAttackAnim = () -> {
            var cdInst: tool.Cooldown.ToolCdInst;
            var cdInst2: tool.Cooldown.ToolCdInst;
            var play2: AnimManager = this.spr.get_anim().play(inf2.execAnim, null, null);
            if (!play2.destroyed && play2.stack.length > 0) {
                play2.stack[play2.stack.length - 1].speed = cast(inf2.execAnimSpd, Float);
            }
            var cd2: tool.Cooldown = this.cd;
            var var57: Float = Math.ffloor((this.spr.get_anim().getDurationF() - 1.0) * 1000.0) / 1000.0;
            var get2: tool.Cooldown.ToolCdInst = cd2.fastCheck.get(761266176);
            if (get2 != null && var57 < get2.frames && false) {} else {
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
                        cdInst = new tool.Cooldown.ToolCdInst(761266176, var57);
                        cd2.fastCheck.set(761266176, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            var xFx: Float = (this.cx + this.xr) * 24.0 + this.dir * cast(inf2.props.x, Float);
            var yFx: Float = (this.cy + this.yr) * 24.0 + cast(inf2.props.y, Float);
            this._level.fx.playDynamicAtlasAnim(this.sbFx, DynamicLoadAtlas.FxDeath, inf2.fxId, xFx, yFx, this.dir, false, 0, 1.0, cast(inf2.execAnimSpd, Float) * this.bigScytheAtkUp.getCastSpeed());
            var cd4: tool.Cooldown = this.cd;
            var cd3: tool.Cooldown = this.cd;
            var var123: Float = Math.ffloor((this.spr.get_anim().getDurationS(60.0) + 0.15) * cd3.baseFps * 1000.0) / 1000.0;
            var get3: tool.Cooldown.ToolCdInst = cd4.fastCheck.get(748683264);
            if (get3 != null && var123 < get3.frames && false) {} else {
                if (var123 <= 0.0 && get3 != null) {
                    if (get3 != null) {
                        cd4.cdList.remove(get3);
                        get3.frames = 0.0;
                        cd4.fastCheck.remove(get3.k);
                    }
                } else {
                    if (get3 != null) {
                        get3.frames = var123;
                    } else {
                        cdInst2 = new tool.Cooldown.ToolCdInst(748683264, var123);
                        cd4.fastCheck.set(748683264, cdInst2);
                        cd4.cdList.push(cdInst2);
                    }
                }
            }
            return;
        };
        this.bigScytheAtkUp.dynOnExecute = function(rtLiftedArg0: Float): Void {
            this.bigScytheAtkUp.playReleaseSfx(null, null);
            this.scythePreshotFx_exec(preshotFxOffsetX, preshotFxOffsetY, inf2);
            this.currentAction = en.mob.boss.death.DeathAction.None;
            var var32: Float = 1.2 + Math.random() * 1.3;
            this.lockAiAdaptedS(var32);
            var cd2: tool.Cooldown = this.cd;
            cd2._setF(748683264, this.cd.baseFps, false);
            var w: Float = inf2.radius * 24.0;
            var h: Float = cast(inf2.props.height, Float) * 24.0;
            var a: tool.Area = new tool.Area(w, h);
            a.setRelativePos(this, w * 0.5, 0.0);
        };
        this.bigScytheAtkUp.dynOnTouchEntity = (inf) -> {
            var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf2.power, null);
            a.addTag(7);
            tool.atk.AttackUtils.hit(a, inf);
            if (Std.is(inf, en.Hero) && (a.hitResult == HitResult.Normal || a.hitResult == HitResult.Critical)) {
                var stealSoulCount: Int = this.getStealSoulCount();
                this.stealSoul(stealSoulCount);
            }
            return;
        };
        this.bigScytheAtkUp.dynOnInterrupt = function(ratio: Float) {
            var cdInst: tool.Cooldown.ToolCdInst;
            this.currentAction = en.mob.boss.death.DeathAction.None;
            this.lockAiAdaptedS(0.5 + Math.random() * 0.5);
            var arg0Cd: tool.Cooldown = this.cd;
            var var25: Float = Math.ffloor(0.3 * this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.ToolCdInst = arg0Cd.fastCheck.get(748683264);
            if (get2 != null && var25 < get2.frames && false) {} else {
                if (var25 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        arg0Cd.cdList.remove(get2);
                        get2.frames = 0.0;
                        arg0Cd.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var25;
                    } else {
                        cdInst = new tool.Cooldown.ToolCdInst(748683264, var25);
                        arg0Cd.fastCheck.set(748683264, cdInst);
                        arg0Cd.cdList.push(cdInst);
                    }
                }
            }
        };
        var inf3: Rows.MobSkillRow = super.getOldSkillInfos("scytheThrow");
        this.scytheThrow = super.createOldMobSkill(inf3);
        this.scytheThrow.setTimers(inf3.charge, this.adaptCDDuration(inf3.coolDown), null);
        this.scytheThrow.dynOnChargeStart = function(): Void {
            this.scytheThrow.playChargeSfx(null, null);
            var currentAction2: en.mob.boss.death.DeathAction = this.currentAction;
            var var111: AnimManager;
            if(currentAction2==en.mob.boss.death.DeathAction.ScytheThrow && !this.bossRushModifiers.enabled) {
                var atkFx: HParticle = this._level.fx.playDynamicAtlasAnim(this.sbFx, DynamicLoadAtlas.FxDeath, "fxSytheSummoning", (this.cx + this.xr)*24.0, (this.cy + this.yr)*24.0, this.dir, 90, cast 1, this.scytheThrow.getCastSpeed());
                var play2: AnimManager = this.spr.get_anim().play("invocation_start", null, null);
                play2.play(inf3.chargeAnim, 1, true);
                if (!play2.destroyed && play2.stack.length > 0) {
                    play2.stack[play2.stack.length - 1].speed = cast(inf3.chargeAnimSpd, Float);
                }
                play2.play("lanceFaux_charge", 99999, true);
                if (!play2.destroyed && play2.stack.length > 0) {
                    play2.stack[play2.stack.length - 1].speed = cast(inf3.chargeAnimSpd, Float);
                }
                atkFx.onUpdate = function(inf: HParticle) {
                    var scytheThrowChargeF: Float = this.scytheThrow.chargeF;
                    if (!(0.0 < scytheThrowChargeF)) {
                        inf.kill();
                    }
                };
            } else {
                var111 = this.spr.get_anim().play(inf3.chargeAnim, null, null);
                if (!var111.destroyed && var111.stack.length > 0) {
                    var111.stack[var111.stack.length - 1].speed = cast(inf3.chargeAnimSpd, Float);
                }
                var111.play("lanceFaux_charge", 99999, true);
                if (!var111.destroyed && var111.stack.length > 0) {
                    var111.stack[var111.stack.length - 1].speed = cast(inf3.chargeAnimSpd, Float);
                }
                this.currentAction = en.mob.boss.death.DeathAction.ScytheThrow;
            }
        };
        this.scytheThrow.dynOnAttackAnim = () -> {
            var play2: AnimManager = this.spr.get_anim().play(inf3.execAnim, null, null);
            if (!play2.destroyed && play2.stack.length > 0) {
                play2.stack[play2.stack.length - 1].speed = cast(inf3.execAnimSpd, Float);
            }
            play2.play("lanceFaux_endNoSythe", 1, true);
            this.resistAllAffects();
            return;
        };
        this.scytheThrow.dynOnExecute = function(inf: Float): Void {
            this.scytheThrow.playReleaseSfx(null, null);
            var gameHero: en.Hero = this._level.game.hero;
            var fPoint = new tool.FPoint((this.dir==-1?this.arenaLeft.cx:this.arenaRight.cx)*24,(gameHero.cy+gameHero.yr)*24.0-gameHero.hei*0.5-24.0);
            var deathScythe: en.mob.boss.death.DeathScythe = new en.mob.boss.death.DeathScythe(this._level, (this.cx + this.xr) * 24.0 + this.dir * 25, (this.cy + this.yr) * 24.0 - this.hei * 0.5 + 24.0, this, fPoint, inf3.power, this.speedMul);
            deathScythe.init();
            this.scythe = deathScythe;
            this.scythe.onHit = function(inf: Entity, e: tool.atk.AttackData) {
                if (Std.is(inf, en.Hero) && (e.hitResult == HitResult.Normal || e.hitResult == HitResult.Critical)) {
                    var stealSoulCount: Int = this.getStealSoulCount();
                    this.stealSoul(stealSoulCount);
                }
            };
            if (this.soulShot.isReady()) {
                this.lockAiS(0.3);
                var cd2: tool.Cooldown = this.cd;
                cd2._setF(748683264, 0.3 * this.cd.baseFps, false);
            } else {
                this.lockAiS(1.1);
                var cd3: tool.Cooldown = this.cd;
                cd3._setF(184549376, this.cd.baseFps, false);
                this.resetAffectResist();
            }
            this.scytheThrow.chargeMul = 1.0;
        };
        this.scytheThrow.dynOnInterrupt = function(ratio: Float) {
            var cdInst: tool.Cooldown.ToolCdInst;
            this.currentAction = en.mob.boss.death.DeathAction.None;
            this.resetAffectResist();
            this.lockAiAdaptedS(0.5);
            var arg0Cd: tool.Cooldown = this.cd;
            var var21: Float = Math.ffloor(0.3 * this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.ToolCdInst = arg0Cd.fastCheck.get(748683264);
            if (get2 != null && var21 < get2.frames && false) {} else {
                if (var21 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        arg0Cd.cdList.remove(get2);
                        get2.frames = 0.0;
                        arg0Cd.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var21;
                    } else {
                        cdInst = new tool.Cooldown.ToolCdInst(748683264, var21);
                        arg0Cd.fastCheck.set(748683264, cdInst);
                        arg0Cd.cdList.push(cdInst);
                    }
                }
            }
        };
        var inf4: Rows.MobSkillRow = super.getOldSkillInfos("soulShot");
        this.soulShot = super.createOldMobSkill(inf4);
        this.soulShot.setTimers(inf4.charge, this.adaptCDDuration(inf4.coolDown), null);
        this.soulShot.dynOnChargeStart = () -> {
            this.soulShot.playChargeSfx(null, null);
            var play2: AnimManager = this.spr.get_anim().play(inf4.chargeAnim, null, null);
            if (!play2.destroyed && play2.stack.length > 0) {
                play2.stack[play2.stack.length - 1].speed = cast(inf4.chargeAnimSpd, Float);
            }
            play2.play("teteChercheuse_charge", 99999, true);
            if (!play2.destroyed && play2.stack.length > 0) {
                play2.stack[play2.stack.length - 1].speed = cast(inf4.chargeAnimSpd, Float);
            }
            return;
        };
        this.soulShot.dynOnAttackAnim = () -> {
            var play2: AnimManager = this.spr.get_anim().play(inf4.execAnim, null, null);
            if (!play2.destroyed && play2.stack.length > 0) {
                play2.stack[play2.stack.length - 1].speed = cast(inf4.execAnimSpd, Float);
            }
            return;
        };
        this.soulShot.dynOnExecute = function(_arg: Float) {
            var cdInst: tool.Cooldown.ToolCdInst;
            this.soulShot.playReleaseSfx(null, null);
            var arg0Cd: tool.Cooldown = this.cd;
            var var25: Float = Math.ffloor(0.8 * this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.ToolCdInst = arg0Cd.fastCheck.get(763363328);
            if (get2 != null && var25 < get2.frames && false) {} else {
                if (var25 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        arg0Cd.cdList.remove(get2);
                        get2.frames = 0.0;
                        arg0Cd.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var25;
                    } else {
                        cdInst = new tool.Cooldown.ToolCdInst(763363328, var25);
                        arg0Cd.fastCheck.set(763363328, cdInst);
                        arg0Cd.cdList.push(cdInst);
                    }
                }
            }
            this.lockAiAdaptedS(0.75 + Math.random() * 0.75);
        };
        this.soulShot.dynOnInterrupt = function(ratio: Float) {
            var cdInst: tool.Cooldown.ToolCdInst;
            var cdInst2: tool.Cooldown.ToolCdInst;
            if (this.currentAction == en.mob.boss.death.DeathAction.ScytheThrow) {
                var arg0Cd: tool.Cooldown = this.cd;
                var var21: Float = Math.ffloor(0.5 * this.cd.baseFps * 1000.0) / 1000.0;
                var get2: tool.Cooldown.ToolCdInst = arg0Cd.fastCheck.get(184549376);
                if (get2 != null && var21 < get2.frames && false) {} else {
                    if (var21 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            arg0Cd.cdList.remove(get2);
                            get2.frames = 0.0;
                            arg0Cd.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var21;
                        } else {
                            cdInst = new tool.Cooldown.ToolCdInst(184549376, var21);
                            arg0Cd.fastCheck.set(184549376, cdInst);
                            arg0Cd.cdList.push(cdInst);
                        }
                    }
                }
                this.lockAiS(0.6);
            } else {
                this.lockAiAdaptedS(0.6);
            }
            this.currentAction = en.mob.boss.death.DeathAction.None;
            this.resetAffectResist();
            var arg0Cd2: tool.Cooldown = this.cd;
            var var46: Float = Math.ffloor(0.3 * this.cd.baseFps * 1000.0) / 1000.0;
            var get3: tool.Cooldown.ToolCdInst = arg0Cd2.fastCheck.get(748683264);
            if (get3 != null && var46 < get3.frames && false) {} else {
                if (var46 <= 0.0 && get3 != null) {
                    if (get3 != null) {
                        arg0Cd2.cdList.remove(get3);
                        get3.frames = 0.0;
                        arg0Cd2.fastCheck.remove(get3.k);
                    }
                } else {
                    if (get3 != null) {
                        get3.frames = var46;
                    } else {
                        cdInst2 = new tool.Cooldown.ToolCdInst(748683264, var46);
                        arg0Cd2.fastCheck.set(748683264, cdInst2);
                        arg0Cd2.cdList.push(cdInst2);
                    }
                }
            }
        };
        var inf5: Rows.MobSkillRow = super.getOldSkillInfos("soulBlast");
        this.soulBlast = super.createOldMobSkill(inf5);
        this.soulBlast.setTimers(inf5.charge, this.adaptCDDuration(inf5.coolDown), null);
        this.soulBlast.addSurroundingCircle(inf5.radius);
        this.soulBlast.dynOnChargeStart = function(): Void {
            this.soulBlast.playChargeSfx(null, null);
            var fxCharge: HParticle = this._level.fx.playDynamicAtlasAnim(this.sbFx, DynamicLoadAtlas.FxDeath, "FXAtkExplosion", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, false, 0, 1.0, cast(inf5.chargeAnimSpd, Float) * this.soulBlast.getCastSpeed());
            var play2: AnimManager = this.spr.get_anim().play(inf5.chargeAnim, null, null);
            if (!play2.destroyed && play2.stack.length > 0) {
                play2.stack[play2.stack.length - 1].speed = cast(inf5.chargeAnimSpd, Float);
            }
            play2.play("explosion_charge", 99999, true);
            if (!play2.destroyed && play2.stack.length > 0) {
                play2.stack[play2.stack.length - 1].speed = cast(inf5.chargeAnimSpd, Float);
            }
            fxCharge.set_lifeS(inf5.charge - inf5.hitFrame / 60.0);
            fxCharge.onUpdate = function(inf: HParticle) {
                var soulBlastChargeF: Float = this.soulBlast.chargeF;
                if (!(0.0 < soulBlastChargeF)) {
                    inf.kill();
                }
            };
        };
        this.soulBlast.dynOnAttackAnim = () -> {
            var play2: AnimManager = this.spr.get_anim().play(inf5.execAnim, null, null);
            if (!play2.destroyed && play2.stack.length > 0) {
                play2.stack[play2.stack.length - 1].speed = cast(inf5.execAnimSpd, Float);
            }
            return;
        };
        this.soulBlast.dynOnExecute = (inf) -> {
            var cdInst: tool.Cooldown.ToolCdInst;
            var cdInst2: tool.Cooldown.ToolCdInst;
            this.soulBlast.playReleaseSfx(null, null);
            var currentAction2: en.mob.boss.death.DeathAction = this.currentAction;
            if (currentAction2 == en.mob.boss.death.DeathAction.ScytheThrow) {
                var cd2: tool.Cooldown = this.cd;
                var var51: Float = Math.ffloor(0.5 * this.cd.baseFps * 1000.0) / 1000.0;
                var get2: tool.Cooldown.ToolCdInst = cd2.fastCheck.get(184549376);
                if (get2 != null && var51 < get2.frames && false) {} else {
                    if (var51 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var51;
                        } else {
                            cdInst = new tool.Cooldown.ToolCdInst(184549376, var51);
                            cd2.fastCheck.set(184549376, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                this.lockAiS(0.6);
            } else {
                var var70: Float = 0.75 + Math.random() * 0.75;
                this.lockAiAdaptedS(var70);
            }
            this.currentAction = en.mob.boss.death.DeathAction.None;
            {
                var cd2: tool.Cooldown = this.cd;
                var var86: Float = Math.ffloor(0.6 * this.cd.baseFps * 1000.0) / 1000.0;
                var get2: tool.Cooldown.ToolCdInst = cd2.fastCheck.get(748683264);
                if (get2 != null && var86 < get2.frames && false) {} else {
                    if (var86 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var86;
                        } else {
                            cdInst = new tool.Cooldown.ToolCdInst(748683264, var86);
                            cd2.fastCheck.set(748683264, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
            }
            FlashLight.create(this._level, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 7625956, inf5.radius * 24.0 * 1.3, 2.5, 1.5, null);
            var fx2: Fx = this._level.fx;
            var var143: Float = (this.cx+this.xr)*24.0;
            var var158: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
            var var162: Float = inf5.radius * 24.0;
            if (this._infos == null) {
                var get4: Rows.MobRow = Data.mob.byId.get(this.type);
                this._infos = get4;
            }
            var glowInnerColor2: Null<Int> = this._infos.glowInnerColor;
            if (this._infos == null) {
                var get5: Rows.MobRow = Data.mob.byId.get(this.type);
                this._infos = get5;
            }
            fx2.deflagration(var143, var158, var162, cast(glowInnerColor2, Int), cast(this._infos.glowOuterColor, Int));
            this._level.fx.deathSoulsScatter(this.sbFxBack, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.dir, inf5.radius * 24.0);
            this._level.viewport.shakeS(0.5, 0.5, 1.0);
            return;
        };
        this.soulBlast.dynOnTouchEntity = (inf) -> {
            var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf5.power, null);
            a.addTag(7);
            tool.atk.AttackUtils.hit(a, inf);
            return;
        };
        this.soulBlast.dynOnInterrupt = function(ratio: Float) {
            var cdInst: tool.Cooldown.ToolCdInst;
            var cdInst2: tool.Cooldown.ToolCdInst;
            if (this.currentAction == en.mob.boss.death.DeathAction.ScytheThrow) {
                var arg0Cd: tool.Cooldown = this.cd;
                var var21: Float = Math.ffloor(0.5 * this.cd.baseFps * 1000.0) / 1000.0;
                var get2: tool.Cooldown.ToolCdInst = arg0Cd.fastCheck.get(184549376);
                if (get2 != null && var21 < get2.frames && false) {} else {
                    if (var21 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            arg0Cd.cdList.remove(get2);
                            get2.frames = 0.0;
                            arg0Cd.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var21;
                        } else {
                            cdInst = new tool.Cooldown.ToolCdInst(184549376, var21);
                            arg0Cd.fastCheck.set(184549376, cdInst);
                            arg0Cd.cdList.push(cdInst);
                        }
                    }
                }
                this.lockAiS(0.6);
            } else {
                this.lockAiAdaptedS(0.6);
            }
            this.currentAction = en.mob.boss.death.DeathAction.None;
            var arg0Cd2: tool.Cooldown = this.cd;
            var var46: Float = Math.ffloor(0.3 * this.cd.baseFps * 1000.0) / 1000.0;
            var get3: tool.Cooldown.ToolCdInst = arg0Cd2.fastCheck.get(748683264);
            if (get3 != null && var46 < get3.frames && false) {} else {
                if (var46 <= 0.0 && get3 != null) {
                    if (get3 != null) {
                        arg0Cd2.cdList.remove(get3);
                        get3.frames = 0.0;
                        arg0Cd2.fastCheck.remove(get3.k);
                    }
                } else {
                    if (get3 != null) {
                        get3.frames = var46;
                    } else {
                        cdInst2 = new tool.Cooldown.ToolCdInst(748683264, var46);
                        arg0Cd2.fastCheck.set(748683264, cdInst2);
                        arg0Cd2.cdList.push(cdInst2);
                    }
                }
            }
        };
        var inf6: Rows.MobSkillRow = super.getOldSkillInfos("soulUltimate");
        this.soulUltimate = super.createOldMobSkill(inf6);
        this.soulUltimate.setTimers(inf6.charge, this.adaptCDDuration(inf6.coolDown), null);
        this.soulUltimate.ignoreInterrupt = true;
        this.soulUltimate.dynOnChargeStart = () -> {
            var var69: Rows.MobSkillRow;
            var var46: (Void -> Float);
            var var48: ((Float) -> Void);
            this.soulUltimate.playChargeSfx(null, null);
            var loop2: AnimManager = this.spr.get_anim().play(inf6.chargeAnim, null, null).loop(null);
            if (!loop2.destroyed && loop2.stack.length > 0) {
                loop2.stack[loop2.stack.length - 1].speed = cast(inf6.chargeAnimSpd, Float);
            }
            var var23: Float;
            for (orb in this.soulOrbs) {
                orb.speed = 0.2;
                orb.startSpiral(inf6.charge-inf6.hitFrame/60.0-0.7);
            }
            var gameHero: en.Hero = this._level.game.hero;
            var var16: Int;
            if (gameHero == null) {
                var16 = this.dir;
            } else {
                var var23 = (this.cx+this.xr)*24.0;
                var16 = ((gameHero.cx + gameHero.xr) * 24.0 < var23 ? -1 : 1);
            }
            var16 = (var16 >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != var16) {
                this.onDirChange(var16);
            }
            @:bypassAccessor this.dir = var16;
            this.ultiDarkness = new h2d.Graphics(null);
            this.ultiDarkness.blendMode = h2d.BlendMode.Alpha;
            this.ultiDarkness.beginFill(0, 1.0);
            var viewport2: Viewport = this._level.viewport;
            var viewport3: Viewport = this._level.viewport;
            this.ultiDarkness.drawRect(viewport2.realX - viewport2.wid * 0.5 - 50.0, viewport3.realY - viewport3.hei * 0.5 - 50.0, this._level.viewport.wid + 100, this._level.viewport.hei + 100);
            this.ultiDarkness.endFill();
            this._level.scroller.addChildAt(this.ultiDarkness, Const.DP_ROOM_MAIN);
            this._level.scroller.under(this.ultiDarkness);
            var viewport4: Viewport = this._level.viewport;
            var tw2: Tweenie = viewport4.tw;
            tw2.create_(function(): Dynamic { return viewport4.zoom; }, function(v1: Dynamic): Void { viewport4.set_zoom(cast(v1, Float)); }, null, 1.2, null, 3000.0).update(viewport4.updateSizes);
            HUD.ME.hide(null);
            return;
        };
        this.soulUltimate.dynOnCharging = function(r: Float) {
            var var2: Float = r * 3.0;
            this.ultiDarkness.alpha = (var2 < 0.05 ? 0.05 : (var2 > 1.0 ? 1.0 : var2));
            var var15: Float = 1.0 - r * 3.0;
            this._level.lDisp.tgSmoke.alpha = (var15 < 0.0 ? 0.0 : (var15 > 1.0 ? 1.0 : var15));
        };
        this.soulUltimate.dynOnAttackAnim = () -> {
            var cdInst: tool.Cooldown.ToolCdInst;
            var fxUlti: HParticle = this._level.fx.playDynamicAtlasAnim(this.sbFx, DynamicLoadAtlas.FxDeath, inf6.fxId, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, false, 0, 1.0, cast(inf6.execAnimSpd, Float) * this.soulUltimate.getCastSpeed());
            var play2: AnimManager = this.spr.get_anim().play(inf6.execAnim, null, null);
            if (!play2.destroyed && play2.stack.length > 0) {
                play2.stack[play2.stack.length - 1].speed = cast(inf6.execAnimSpd, Float);
            }
            fxUlti.set_lifeF(this.spr.get_anim().getDurationF());
            var cd2: tool.Cooldown = this.cd;
            cd2._setF(748683264, this.spr.get_anim().getDurationF(), false);
            this.resetSoulLevel();
            return;
        };
        this.soulUltimate.dynOnExecute = function(_arg: Float) {
            var cdInst: tool.Cooldown.ToolCdInst;
            var var45: (Void -> Float);
            var var47: ((Float) -> Void);
            var cdInst2: tool.Cooldown.ToolCdInst;
            this.soulUltimate.playReleaseSfx(null, null);
            this.currentAction = en.mob.boss.death.DeathAction.None;
            this.lockAiS(2.5);
            {
                var cd2: tool.Cooldown = this.cd;
                var var86: Float = Math.ffloor(0.6 * this.cd.baseFps * 1000.0) / 1000.0;
                var get2: tool.Cooldown.ToolCdInst = cd2.fastCheck.get(748683264);
                if (get2 != null && var86 < get2.frames && false) {} else {
                    if (var86 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var86;
                        } else {
                            cdInst = new tool.Cooldown.ToolCdInst(748683264, var86);
                            cd2.fastCheck.set(748683264, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
            }
            var arg0Cd2: tool.Cooldown = this.cd;
            arg0Cd2._unsetK(717225984);
            this.endHeroChoke();
            var arg0UltiDarkness: h2d.Graphics = this.ultiDarkness;
            if (arg0UltiDarkness != null && arg0UltiDarkness.parent != null) {
                arg0UltiDarkness.parent.removeChild(arg0UltiDarkness);
            }
            this.ultiDarkness = null;
            this._level.lDisp.tgSmoke.alpha = 1.0;
            var var106: pr.Level = this._level;
            var var110: Float = (this.cx+this.xr)*24.0;
            var var121: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            FlashLight.create(var106, var110, var121, cast(this._infos.glowOuterColor, Int), 240.0, 5.0, 0.5, null);
            this._level.fx.dispShockWave((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 72.0, 1.0, 0.5);
            this._level.fx.customMask(16711680, 0.5, 0.0, 0.1, 0.15, null);
            this._level.viewport.shakeS(2.0, 2.0, 0.3);
            var viewport2: Viewport = this._level.viewport;
            var tw2: Tweenie = viewport2.tw;
            tw2.create_(function(): Dynamic { return viewport2.zoom; }, function(var1: Dynamic): Void { viewport2.set_zoom(cast(var1, Float)); }, null, 1.0, null, 300.0).update(viewport2.updateSizes);
            Boot.ME.slowMoTweenie(0.0, 0.1, 0.5, 0.1, TType.TEaseOut, TType.TEaseIn);
            this._level.scroller.lightningPos = this._level.viewport.getNormalizeScreenPos((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5);
            var tw3: Tweenie = this._level.tw;
            var _tween: Tween = Tweenie.inlineL357(tw3, function(): Dynamic {
                return this._level.scroller.lightningAmount;
            }, function(_setV: Dynamic): Void {
                this._level.scroller.lightningAmount = cast(_setV, Float);
            }, cast 1, 0.0, 600.0);
            HUD.ME.show(null);
            for (pet in (cast pr.Level.inlineL41(this._level.entitiesByClass, 48197) : Array<en.Pet>)) {
                pet.depop();
                this._level.game.hero.startCooldownForItem(pet.item, null);
            }
            for (pet1 in (cast pr.Level.inlineL41(this._level.entitiesByClass, 35936) : Array<en.pet.PetMob>)) {
                pet1.depop();
                this._level.game.hero.startCooldownForItem(pet1.item, null);
            }
            for (active in (cast pr.Level.inlineL41(this._level.entitiesByClass, 30318) : Array<en.Active>)) {
                if (active != null && !active.destroyed) {
                    if (Std.is(active, en.active.EtheralDoorSocle)) {
                        (cast active : en.active.EtheralDoorSocle).door.kill();
                    }
                    active.kill();
                    this._level.game.hero.startCooldownForItem(active.item, null);
                }
            }
            {
                var cd2: tool.Cooldown = this._level.game.hero.cd;
                var var86: Float = Math.ffloor(0.5 * this._level.game.hero.cd.baseFps * 1000.0) / 1000.0;
                var get2: tool.Cooldown.ToolCdInst = cd2.fastCheck.get(765460480);
                if (get2 != null && var86 < get2.frames && false) {} else {
                    if (var86 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var86;
                        } else {
                            cdInst = new tool.Cooldown.ToolCdInst(765460480, var86);
                            cd2.fastCheck.set(765460480, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
            }
            var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(null, this._level.game.hero.maxLife * 0.9, null);
            if (this._level.game.hero.life < cast(atk.baseDmg, Float) * this._level.game.hero.getDamageReduction(atk) * this._level.game.hero.inventory.getDamageReduction()) {
                this._level.game.hero.kill();
            } else {
                tool.atk.AttackUtils.hit(atk, this._level.game.hero);
                this._level.game.hero.setLifeAndRally(this._level.game.hero.life, 0);
            }
        };
    }

    public function applyBossRushModifier(bossRushProps: Rows.BossRushBossesRowProps): Void {
        this.bossRushModifiers.enabled = true;
        super.setColorMap("Adele", "bossRushHard", null);
        this.multGlobalCD = 0.5;
    }

    public function adaptCDDuration(duration: Float): Float {
        if (this.bossRushModifiers.enabled) {
            return duration * this.bossRushModifiers.cdMul;
        }
        return duration;
    }

    public function adaptLockDuration(duration: Float): Float {
        if (this.bossRushModifiers.enabled) {
            return duration * this.bossRushModifiers.lockMul;
        }
        return duration;
    }

    public override function lockAiS(sec: Float): Void {
        var cd2: tool.Cooldown = this.cd;
        var var18: Float = Math.ffloor(sec * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.ToolCdInst = cd2.fastCheck.get(54525952);
        if (get2 == null || !(var18 < get2.frames)) {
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
                    var cdInst: tool.Cooldown.ToolCdInst;
                    cdInst = new tool.Cooldown.ToolCdInst(54525952, var18);
                    cd2.fastCheck.set(54525952, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
    }

    public function lockAiAdaptedS(sec: Float): Void {
        var cd2: tool.Cooldown = this.cd;
        var var19: Float = Math.ffloor(this.adaptLockDuration(sec) * cd2.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.ToolCdInst = cd2.fastCheck.get(54525952);
        if (get2 == null || !(var19 < get2.frames)) {
            if (var19 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var19;
                } else {
                    var cdInst: tool.Cooldown.ToolCdInst;
                    cdInst = new tool.Cooldown.ToolCdInst(54525952, var19);
                    cd2.fastCheck.set(54525952, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
    }

    public function scythePreshotFx_loop(duration: Float, preshotFxOffsetX: Int, preshotFxOffsetY: Int, mobAttack: tool.skill.OldMobSkill): Void {
		var preshotFx0: HParticle = this._level.fx.playDynamicAtlasAnim(this.sbFx, DynamicLoadAtlas.FxDeath, "FXAtkfauchagePreshot_loop", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, true, Std.int(this._level.fx.secToFrames(duration)), 1.0, 0.8 + Math.random() * 0.3999999999999999);
		preshotFx0.fadeOutSpeed = 99.0;
		preshotFx0.x = (this.cx + this.xr) * 24.0 + this.dir * preshotFxOffsetX;
		preshotFx0.y = this.groundY + preshotFxOffsetY;
		preshotFx0.onUpdate = function(fx0: HParticle) {
			if (!(0.0 < mobAttack.chargeF)) {
				fx0.kill();
				return;
			}
			fx0.x = (this.cx + this.xr) * 24.0 + this.dir * preshotFxOffsetX;
			fx0.y = this.groundY + preshotFxOffsetY;
		};
		var preshotFx1: HParticle = this._level.fx.playDynamicAtlasAnim(this.sbFx, DynamicLoadAtlas.FxDeath, "FXAtkfauchagePreshot_loop", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, true, Std.int(this._level.fx.secToFrames(duration)), 1.0, 0.8 + Math.random() * 0.3999999999999999);
		preshotFx1.fadeOutSpeed = 99.0;
		preshotFx1.x = preshotFx0.x + this.dir * preshotFxOffsetX * 1.5;
		preshotFx1.y = this.groundY + preshotFxOffsetY;
		preshotFx1.onUpdate = function(fx1: HParticle) {
			if (!(0.0 < mobAttack.chargeF)) {
				fx1.kill();
				return;
			}
			fx1.x = preshotFx0.x + this.dir * preshotFxOffsetX * 1.5;
			fx1.y = this.groundY + preshotFxOffsetY;
		};
		var preshotFx2: HParticle = this._level.fx.playDynamicAtlasAnim(this.sbFx, DynamicLoadAtlas.FxDeath, "FXAtkfauchagePreshot_loop", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, true, Std.int(this._level.fx.secToFrames(duration)), 1.0, 0.8 + Math.random() * 0.3999999999999999);
		preshotFx2.fadeOutSpeed = 99.0;
		preshotFx2.x = preshotFx1.x + this.dir * preshotFxOffsetX * 1.5;
		preshotFx2.y = this.groundY + preshotFxOffsetY;
		preshotFx2.onUpdate = function(fx2: HParticle) {
			if (!(0.0 < mobAttack.chargeF)) {
				fx2.kill();
				return;
			}
			fx2.x = preshotFx1.x + this.dir * preshotFxOffsetX * 1.5;
			fx2.y = this.groundY + preshotFxOffsetY;
		};
	}

    public function scythePreshotFx_exec(preshotFxOffsetX: Int, preshotFxOffsetY: Int, inf: Rows.MobSkillRow): Void {
        var preshotFx0: HParticle = this._level.fx.playDynamicAtlasAnim(this.sbFx, DynamicLoadAtlas.FxDeath, "FXAtkfauchagePreshot", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, false, 0, 1.0, 1.0);
        preshotFx0.x = (this.cx + this.xr) * 24.0 + this.dir * preshotFxOffsetX;
        preshotFx0.onUpdate = function(this_) { this_.y = this.groundY + preshotFxOffsetY; };
        var preshotFx1: HParticle = this._level.fx.playDynamicAtlasAnim(this.sbFx, DynamicLoadAtlas.FxDeath, "FXAtkfauchagePreshot", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, false, 0, 1.0, 0.6);
        preshotFx1.x = preshotFx0.x + this.dir * preshotFxOffsetX * 1.5;
        preshotFx1.onUpdate = function(this_) { this_.y = this.groundY + preshotFxOffsetY; };
        var preshotFx2: HParticle = this._level.fx.playDynamicAtlasAnim(this.sbFx, DynamicLoadAtlas.FxDeath, "FXAtkfauchagePreshot", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, false, 0, 1.0, 0.3);
        preshotFx2.x = preshotFx1.x + this.dir * preshotFxOffsetX * 1.5;
        preshotFx2.onUpdate = function(this_) { this_.y = this.groundY + preshotFxOffsetY; };
        var gradientHei: Int = 960;
        var preshotFx_gradient: HParticle = this._level.fx.playDynamicAtlasAnim(this.sbFx, DynamicLoadAtlas.FxDeath, "FXAtkfauchagePreshot_gradient", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.dir);
        preshotFx_gradient.x = (this.cx + this.xr) * 24.0 + this.dir * inf.radius * 24.0 * 0.5;
        preshotFx_gradient.y = this.groundY - gradientHei * 0.5;
        preshotFx_gradient.scaleX = this.dir * inf.radius * 24.0 / preshotFx_gradient.t.width;
        preshotFx_gradient.scaleY = gradientHei / preshotFx_gradient.t.height;
        var preshotFx_gradientBorderR: HParticle = this._level.fx.playDynamicAtlasAnim(this.sbFx, DynamicLoadAtlas.FxDeath, "FXAtkfauchagePreshot_gradientBorder", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.dir);
        preshotFx_gradientBorderR.scaleX = preshotFx_gradientBorderR.scaleY = gradientHei / preshotFx_gradient.t.height;
        var var218: Float = preshotFx_gradient.t.width * preshotFx_gradient.scaleX * 0.5;
        var var225: Float = preshotFx_gradientBorderR.t.width * preshotFx_gradientBorderR.scaleX * 0.6;
        preshotFx_gradientBorderR.x = preshotFx_gradient.x + (var218 < 0.0 ? -var218 : var218) + (var225 < 0.0 ? -var225 : var225);
        preshotFx_gradientBorderR.y = this.groundY - gradientHei * 0.5;
        var preshotFx_gradientBorderL: HParticle = this._level.fx.playDynamicAtlasAnim(this.sbFx, DynamicLoadAtlas.FxDeath, "FXAtkfauchagePreshot_gradientBorder", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.dir);
        preshotFx_gradientBorderL.scaleY = gradientHei / preshotFx_gradient.t.height;
        preshotFx_gradientBorderL.scaleX = -preshotFx_gradientBorderL.scaleY;
        var var276: Float = preshotFx_gradient.t.width * preshotFx_gradient.scaleX * 0.5;
        var var283: Float = preshotFx_gradientBorderL.t.width * preshotFx_gradientBorderL.scaleX * 0.6;
        preshotFx_gradientBorderL.x = preshotFx_gradient.x - (var276 < 0.0 ? -var276 : var276) - (var283 < 0.0 ? -var283 : var283);
        preshotFx_gradientBorderL.y = this.groundY - gradientHei * 0.5;
    }

    public override function isMovingAtWalkSpeed(): Bool {
        var dx2: Float = this.dx;
        return (dx2 < 0.0 ? -dx2 : dx2) > 0.0;
    }

    public override function initMove(): Void {
        this.move = new tool.mv.MvFly(this);
        super.get_mvFly().onTargetReached = function() {
        if (this.moveDest != null) {
            this.setPosPixel(this.moveDest.x, this.moveDest.y + (this.cy + this.yr) * 24.0 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5));
        }
        this.resetMove();
        if (this.phases[this.bossLevel] == 0) {
            var cd0: tool.Cooldown = this.cd;
            cd0._setF(748683264, (1.0 + Math.random() * 2.0) * cd0.baseFps, false);
            return;
        }
        if (this.cd.fastCheck.exists(752877568)) {
            this.cd._unsetK(752877568);
            this.unlockAi();
            if (this.scytheComboFx != null) {
                this.scytheComboFx.kill();
                this.scytheComboFx = null;
            }
            if (this.scytheThrow.isReady() && Math.random() < 0.5) {
                this.lockAiS(0.1);
                this.cd._setF(748683264, 0.15 * this.cd.baseFps, false);
            } else {
                this.currentAction = en.mob.boss.death.DeathAction.None;
                this.spr.get_anim().play("hacheMenu_deleteSythe", null, null);
                this._level.fx.playDynamicAtlasAnim(this.sbFx, DynamicLoadAtlas.FxDeath, "fxAtkhacheMenu_deleteSythe", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir);
                this.resetMove();
                this.lockAiAdaptedS(0.8 + Math.random() * 0.5);
                this.resetAffectResist();
                this.cd._setF(748683264, 0.1 * this.cd.baseFps, false);
            }
            return;
        }
        this.lockAiAdaptedS(0.4);
        this.cd._setF(748683264, 0.5 * this.cd.baseFps, false);
    };
    }

    public override function setReady(): Void {
        super.setReady();
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(717225984, this.cd.baseFps, false);
        this.initMove();
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (!super.combatStarted()) {
            return;
        }
        if (this.cd.fastCheck.exists(1595932672)) {
            if (this.cd.fastCheck.exists(1598029824) && !this.move.hasTarget()) {
                var bossSpot: Marker;
                bossSpot = this.bossRoom.getMarker("BossSpot", null, false);
                var moveDestX: Int;
                moveDestX = this.bossRoom.x + bossSpot.cx;
                var moveDestY: Int;
                moveDestY = this.bossRoom.y + bossSpot.cy - 3;
                this.move.gotoPixel(moveDestX * 24, moveDestY * 24, true);
                this.move.speed = 0.17;
            }
            return;
        }
        if (this.phases[this.bossLevel] == 0) {
            var gameHero: en.Hero = this._level.game.hero;
            var var88: Int = (gameHero == null ? this.dir : ((gameHero.cx + gameHero.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
            var var101: Int = (var88 >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != var101) {
                this.onDirChange(var101);
            }
            @:bypassAccessor this.dir = var101;
        }
        var var146: Bool;
        if (this.sicklesEnabled) {
            var cd3: tool.Cooldown = this.cd;
            var cd2: tool.Cooldown = this.cd;
            var var117: Float = (this.phases[this.bossLevel] == 0 ? 5.0 + Math.random() * 3.0 : 10.0 + Math.random() * 4.0);
            var var123: Float = var117 * cd2.baseFps;
            var var30: Bool;
            if (cd3.fastCheck.exists(717225984)) {
                var30 = true;
            } else {
                cd3._setF(717225984, var123, false);
                var30 = false;
            }
            var146 = !var30;
        } else {
            var146 = false;
        }
        if (var146) {
            this.spawnSickles();
        }
        if (this.cd.fastCheck.exists(184549376)) {
            var scythe2: en.mob.boss.death.DeathScythe = this.scythe;
            var var152: Int = (scythe2 == null ? this.dir : ((scythe2.cx + scythe2.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
            var var166: Int = (var152 >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != var166) {
                this.onDirChange(var166);
            }
            @:bypassAccessor this.dir = var166;
            return;
        }
        var a: tool.atk.AttackData;
        if (this.cd.fastCheck.exists(763363328)) {
            if (!this.cd._hasSetF(1600126976, 0.19 / this.speedMul * this.cd.baseFps, false)) {
                var shootAng: Float = (this.dir > 0 ? Math.PI / 8.0 - this.shotSouls * Math.PI / 12.0 : Math.PI - Math.PI / 8.0 + this.shotSouls * Math.PI / 12.0);
                a = tool.atk.AttackUtils.createFromMob(this, this.soulShot.infos.power, null);
                a.addTag(14);
                var b: en.bu.HomingSoul;
                b = new en.bu.HomingSoul(this, a, this._level.game.hero, shootAng, cast(this.soulShot.infos.props.speed, Float), cast(this.soulShot.infos.props.duration, Float));
                b.init();
                this._level.fx.playAnimOld("shot", (b.cx + b.xr) * 24.0, (b.cy + b.yr) * 24.0 - b.hei * 0.5, this.dir, null, null, null);
                b.tail = en.BulletTail.Line(30719, 1.0, cast 3);
                var bSpr: HSprite;
                bSpr = b.spr;
                bSpr.scaleX = 1.0;
                bSpr.scaleY = 1.0;
                this.shotSouls++;
            }
            return;
        }
        if (this.cd.fastCheck.exists(752877568)) {
            if (this.affects[8].length > 0) {
                this.currentAction = en.mob.boss.death.DeathAction.None;
                this.spr.get_anim().stopWithStateAnims();
                if (this.scytheComboFx != null) {
                    this.scytheComboFx.kill();
                    this.scytheComboFx = null;
                }
                this.resetMove();
                this.lockAiAdaptedS(0.5);
                var cd5: tool.Cooldown;
                cd5 = this.cd;
                cd5._setF(748683264, 0.3 * this.cd.baseFps, false);
                var cd6: tool.Cooldown;
                cd6 = this.cd;
                cd6._unsetK(752877568);
                this.resetAffectResist();
                return;
            }
            var inf: Rows.MobSkillRow;
            inf = this.scytheCombo.infos;
            if (!this.cd._hasSetF(754974720, cast(inf.props.tick, Float) / this.speedMul * this.cd.baseFps, false)) {
                var e: tool.Team.TeamIterator;
                if (this._team == null) {
                    e = null;
                } else {
                    var var372: tool.Team;
                    var372 = this._team;
                    e = var372.opponentsIterator.reset(var372);
                }
                while (e.hasNext()) {
                    var e1: Entity;
                    e1 = e.next();
                    var var407: Bool;
                    if (this.scytheCombo.getTouchingAreaFor(e1) != null) {
                        var cd8: tool.Cooldown;
                        cd8 = this.cd;
                        var var382: Int;
                        var382 = 754974720 | (e1.__uid & 2097151);
                        var cdBaseFps: Float;
                        cdBaseFps = this.cd.baseFps;
                        var var60: Bool;
                        if (cd8.fastCheck.exists(var382)) {
                            var60 = true;
                        } else {
                            cd8._setF(var382, cdBaseFps, false);
                            var60 = false;
                        }
                        var407 = !var60;
                    } else {
                        var407 = false;
                    }
                    if (var407) {
                        a = tool.atk.AttackUtils.createFromMob(this, inf.power, null);
                        tool.atk.AttackUtils.hit(a, e1);
                        if (Std.is(e1, en.Hero) && (a.hitResult == HitResult.Normal || a.hitResult == HitResult.Critical)) {
                            this.stealSoul(this.getStealSoulCount());
                        }
                    }
                }
            }
        }
        var var433: Bool;
        if (this.isChokingHero) {
            var anim: AnimManager;
            anim = this._level.game.hero.spr.get_anim();
            var433 = !(!anim.destroyed && anim.stack.length > 0 && anim.stack[0].group == "Choke");
        } else {
            var433 = false;
        }
        if (var433) {
            this._level.game.hero.spr.get_anim().play("Choke", null, null).loop(null);
        }
        this.movementUpdate();
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.scytheComboFx != null) {
            var scytheComboFx2: HParticle = this.scytheComboFx;
            var var3: Float = (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0);
            scytheComboFx2.x = var3;
            var var27: Float = (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0);
            scytheComboFx2.y = var27;
        }
        var var52: Bool;
        if (this.dir != this.oldDir) {
            var anim: AnimManager = this.spr.get_anim();
            var var10: AnimManager;
            if (!anim.destroyed && anim.stack.length > 0) {
                if (anim.stack[0].group != "walk") {
                    var10 = this.spr.get_anim();
                    var52 = !var10.destroyed && var10.stack.length > 0 && var10.stack[0].group == "walkBack";
                } else {
                    var52 = true;
                }
            } else {
                var10 = this.spr.get_anim();
                var52 = !var10.destroyed && var10.stack.length > 0 && var10.stack[0].group == "walkBack";
            }
        } else {
            var52 = false;
        }
        if (var52) {
            this.spr.get_anim().play("walk_flipSide", null, null);
        }
        this.oldDir = this.dir;
    }

    public override function destroy(): Void {
        super.destroy();
        for (orb in this.soulOrbs) {
            orb.destroy();
        }
        this.soulOrbs = ([] : Array<en.mob.boss.death.SoulOrb>);
    }

    public override function disposeGfx(): Void {
        super.disposeGfx();
        if (this.sbFx != null) {
            var sbFx2: HSpriteBatch = this.sbFx;
            if (sbFx2 != null && sbFx2.parent != null) {
                sbFx2.parent.removeChild(sbFx2);
            }
        }
        if (this.sbFxAdd != null) {
            var sbFxAdd2: HSpriteBatch = this.sbFxAdd;
            if (sbFxAdd2 != null && sbFxAdd2.parent != null) {
                sbFxAdd2.parent.removeChild(sbFxAdd2);
            }
        }
        if (this.sbFxBack != null) {
            var sbFxBack2: HSpriteBatch = this.sbFxBack;
            if (sbFxBack2 != null && sbFxBack2.parent != null) {
                sbFxBack2.parent.removeChild(sbFxBack2);
            }
        }
    }

    public override function behaviourAi(): Void {
        this.actionUpdate();
    }

    public override function onScream(): Void {
        super.onScream();
        this._level.viewport.shakeS(0.0, 1.0, 3.0);
        this._level.fx.scream(super.get_headX() + 20 * this.dir, super.get_headY() + 35.0, this.dir, 1.2, 8);
        this.spr.get_anim().play("scream", null, null);
        var audioTmp1 = this._level.lAudio;
        var loaderTmp1 = hxd.Res.get_loader();
        audioTmp1.playEvent((cast loaderTmp1.loadCache("sfx/enm/purpleDLC_Death_interphaseScream.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(1602224128, 2.0 * this.cd.baseFps, false);
        this.setAffectS(28, 2.0);
        this.destroySickles();
    }

    public override function onCooldownEnd(k: String, idx: Int): Void {
        super.onCooldownEnd(k, idx);
        switch (k) {
            case "bsadDeleteScytheFx":
                this.spr.get_anim().play("fauchageDown_deleteSythe", null, null);
                this._level.fx.playDynamicAtlasAnim(this.sbFx, DynamicLoadAtlas.FxDeath, "fxAtkfauchageDown_deleteSythe", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir);
            case "bsauDeleteScytheFx":
                this.spr.get_anim().play("fauchageUp_deleteSythe", null, null);
                this._level.fx.playDynamicAtlasAnim(this.sbFx, DynamicLoadAtlas.FxDeath, "fxAtkfauchageUp_deleteSythe", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir);
            case "goToScythe":
                var scythe2: en.mob.boss.death.DeathScythe = this.scythe;
                var scythe3: en.mob.boss.death.DeathScythe = this.scythe;
                this.moveDest = new tool.FPoint((scythe2.cx + scythe2.xr) * 24.0, (scythe3.cy + scythe3.yr) * 24.0 - scythe3.hei * 0.5);
                this.moveSpeed = 7.0;
                this.moveMode = en.mob.boss.death.DeathMoveMode.Constant;
                var cd2: tool.Cooldown = this.cd;
                cd2._setF(186646528, 99999.0 * this.cd.baseFps, false);
            case "shootingSouls":
                if (this.currentAction != en.mob.boss.death.DeathAction.ScytheThrow && this.currentAction != en.mob.boss.death.DeathAction.ScytheCombo) {
                    this.lockAiAdaptedS(0.6);
                } else {
                    var cd3: tool.Cooldown;
                    cd3 = this.cd;
                    cd3._setF(184549376, 0.5 * this.cd.baseFps, false);
                    this.lockAiS(0.6);
                }
                this.currentAction = en.mob.boss.death.DeathAction.None;
                var cd4: tool.Cooldown = this.cd;
                cd4._setF(748683264, 0.3 * this.cd.baseFps, false);
                this.shotSouls = 0;
                this.resetAffectResist();
        }
    }

    public override function bossLevelUp(): Void {
        this.bossLevel++;
        this.lockAiS(1.1);
        if (this.life > 0 && !this.destroyed) {
            this.onScream();
        }
        this.onBossLevelUp();
    }

    public override function canLevelUp(): Bool {
        return !super.hasSkillCharging() && this.life > 0 && !this._level.game.hasCinematic() && this.currentAction == en.mob.boss.death.DeathAction.None;
    }

    public override function onBossLevelUp(): Void {
        super.onBossLevelUp();
        this.resetMove();
        this.resetAffectResist();
        this.currentAction = en.mob.boss.death.DeathAction.None;
        this.nextAction = en.mob.boss.death.DeathAction.None;
        this.forcedAction = en.mob.boss.death.DeathAction.None;
        if (this.scythe != null) {
            this.scythe.destroy();
            this.scythe = null;
        }
        var cd2: tool.Cooldown = this.cd;
        cd2._unsetK(184549376);
        var cd3: tool.Cooldown = this.cd;
        cd3._unsetK(186646528);
        if (this.scytheComboFx != null) {
            this.scytheComboFx.kill();
            this.scytheComboFx = null;
        }
        var var38: Int = this.phases[this.bossLevel];
        switch (var38) {
            case 0:
                this.speedMul = 1.0;
                this.scytheCombo.speedMod = this.speedMul;
                this.bigScytheAtkDown.speedMod = this.speedMul;
                this.bigScytheAtkUp.speedMod = this.speedMul;
                this.scytheThrow.speedMod = this.speedMul;
                this.soulShot.speedMod = this.speedMul;
                this.soulBlast.speedMod = this.speedMul;
                this.sicklesEnabled = true;
                this.scytheCombo.active = false;
                this.bigScytheAtkDown.active = false;
                this.bigScytheAtkUp.active = false;
                this.scytheThrow.active = false;
                this.soulShot.active = false;
                this.soulBlast.active = false;
                this.soulUltimate.active = false;
            case 1:
                this.speedMul = 1.0;
                this.scytheCombo.speedMod = this.speedMul;
                this.bigScytheAtkDown.speedMod = this.speedMul;
                this.bigScytheAtkUp.speedMod = this.speedMul;
                this.scytheThrow.speedMod = this.speedMul;
                this.soulShot.speedMod = this.speedMul;
                this.soulBlast.speedMod = this.speedMul;
                this.sicklesEnabled = false;
                this.soulShot.active = true;
                this.soulBlast.active = true;
                this.scytheCombo.active = false;
                this.bigScytheAtkDown.active = false;
                this.bigScytheAtkUp.active = false;
                this.scytheThrow.active = true;
                this.soulUltimate.active = true;
                this.forcedAction = en.mob.boss.death.DeathAction.ScytheThrow;
            case 2:
                this.speedMul = 1.0;
                this.scytheCombo.speedMod = this.speedMul;
                this.bigScytheAtkDown.speedMod = this.speedMul;
                this.bigScytheAtkUp.speedMod = this.speedMul;
                this.scytheThrow.speedMod = this.speedMul;
                this.soulShot.speedMod = this.speedMul;
                this.soulBlast.speedMod = this.speedMul;
                this.sicklesEnabled = false;
                this.soulShot.active = true;
                this.soulBlast.active = true;
                this.scytheCombo.active = false;
                this.bigScytheAtkDown.active = true;
                this.bigScytheAtkUp.active = false;
                this.scytheThrow.active = true;
                this.soulUltimate.active = true;
                this.forcedAction = en.mob.boss.death.DeathAction.BigScytheAttack;
            case 3:
                this.speedMul = 1.0;
                this.scytheCombo.speedMod = this.speedMul;
                this.bigScytheAtkDown.speedMod = this.speedMul;
                this.bigScytheAtkUp.speedMod = this.speedMul;
                this.scytheThrow.speedMod = this.speedMul;
                this.soulShot.speedMod = this.speedMul;
                this.soulBlast.speedMod = this.speedMul;
                this.sicklesEnabled = false;
                this.soulShot.active = true;
                this.soulBlast.active = true;
                this.scytheCombo.active = true;
                this.bigScytheAtkDown.active = true;
                this.bigScytheAtkUp.active = true;
                this.scytheThrow.active = true;
                this.soulUltimate.active = true;
                this.forcedAction = en.mob.boss.death.DeathAction.ScytheCombo;
            case 4:
                this.speedMul = 1.0;
                this.scytheCombo.speedMod = this.speedMul;
                this.bigScytheAtkDown.speedMod = this.speedMul;
                this.bigScytheAtkUp.speedMod = this.speedMul;
                this.scytheThrow.speedMod = this.speedMul;
                this.soulShot.speedMod = this.speedMul;
                this.soulBlast.speedMod = this.speedMul;
                this.sicklesEnabled = true;
                this.soulShot.active = true;
                this.soulBlast.active = true;
                this.scytheCombo.active = true;
                this.bigScytheAtkDown.active = true;
                this.bigScytheAtkUp.active = true;
                this.scytheThrow.active = true;
                this.soulUltimate.active = true;
            case 5:
                this.speedMul = 1.0;
                this.scytheCombo.speedMod = this.speedMul;
                this.bigScytheAtkDown.speedMod = this.speedMul;
                this.bigScytheAtkUp.speedMod = this.speedMul;
                this.scytheThrow.speedMod = this.speedMul;
                this.soulShot.speedMod = this.speedMul;
                this.soulBlast.speedMod = this.speedMul;
                this.sicklesEnabled = true;
                this.soulShot.active = true;
                this.soulBlast.active = true;
                this.scytheCombo.active = true;
                this.bigScytheAtkDown.active = true;
                this.bigScytheAtkUp.active = true;
                this.scytheThrow.active = true;
                this.soulUltimate.active = true;
        }
    }

    public override function tryToPreventDeath(a: tool.atk.AttackData, prevLife: Float): Bool {
    super.tryToPreventDeath(a, prevLife);
    this.life = 1;
    super.stopOverrideMusic();
    this.setAffectS(5, 99999.0);
    this.currentAction = en.mob.boss.death.DeathAction.None;
    this.nextAction = en.mob.boss.death.DeathAction.None;
    this.forcedAction = en.mob.boss.death.DeathAction.None;
    this.resetSoulLevel();
    if (this.scythe != null) {
        this.scythe.destroy();
        this.scythe = null;
    }
    this.cd._unsetK(184549376);
    this.cd._unsetK(186646528);
    this.sicklesEnabled = false;
    this.destroySickles();
    for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 3370) : Array<en.bu.HomingSoul>)) {
        e.destroy();
    }
    if (this.scytheComboFx != null) {
        this.scytheComboFx.kill();
        this.scytheComboFx = null;
    }
    this._level.viewport.track(this, null);
    this.lockAiS(99999.0);
    this.cd._setF(748683264, 99999.0 * this.cd.baseFps, false);
    this.cd._setF(1595932672, 99999.0 * this.cd.baseFps, false);
    this.resetMove();
    var bossSpot: Marker = this.bossRoom.getMarker("BossSpot", null, false);
    var moveDestX: Int = this.bossRoom.x + bossSpot.cx;
    var moveDestY: Int = this.bossRoom.y + bossSpot.cy - 3;
    var destroyForceFields: (Void -> Void) = function() {
        for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 47407) : Array<en.inter.ForceField>)) {
            e.open();
        }
    };
    if (this.isChokingHero) {
        this.endHeroChoke();
    }
    for (chain in this.ultiChains) {
        chain.destroy();
    }
    var ultiChains2: Array<DeathChain> = cast this.ultiChains;
    ultiChains2.splice(0, ultiChains2.length);
    var var45: Bool;
    if (a != null && a.sourceItem != null) {
        var var32: String;
        switch (a.sourceItem.kind) {
            case Weapon(enumParam273): var32 = enumParam273;
            case Active(enumParam274): var32 = enumParam274;
            case Talisman(enumParam275): var32 = enumParam275;
            case BagItem(enumParam276): var32 = enumParam276;
            case __D_Passive: var32 = null;
            case Consumable(enumParam277): var32 = enumParam277;
            case PreciousLoot(enumParam278): var32 = enumParam278;
            case Meta(enumParam279): var32 = enumParam279;
            case Perk(enumParam280): var32 = enumParam280;
            case Skin(enumParam281): var32 = enumParam281;
            case Head(enumParam282): var32 = enumParam282;
            case Aspect(enumParam283): var32 = enumParam283;
            case BossRushStatueUnlock(enumParam284): var32 = enumParam284;
        }
        if (var32 == "SpawnCat") {
            var45 = true;
        } else {
            var var43: String;
            switch (a.sourceItem.kind) {
                case Weapon(enumParam285): var43 = enumParam285;
                case Active(enumParam286): var43 = enumParam286;
                case Talisman(enumParam287): var43 = enumParam287;
                case BagItem(enumParam288): var43 = enumParam288;
                case __D_Passive: var43 = null;
                case Consumable(enumParam289): var43 = enumParam289;
                case PreciousLoot(enumParam290): var43 = enumParam290;
                case Meta(enumParam291): var43 = enumParam291;
                case Perk(enumParam292): var43 = enumParam292;
                case Skin(enumParam293): var43 = enumParam293;
                case Head(enumParam294): var43 = enumParam294;
                case Aspect(enumParam295): var43 = enumParam295;
                case BossRushStatueUnlock(enumParam296): var43 = enumParam296;
            }
            var45 = var43 == "CatAttack";
        }
    } else {
        var45 = false;
    }
    if (var45 && !this._level.game.isBossRush() && !this._level.game.isTraining()) {
        Achievements.setAchievement(EAchievement.FEAT_CAT_KILL_DEATH);
    }
    var gc: GameCinematic = new GameCinematic();
    gc.cm.__beginNewQueue();
    gc.cm.__add(function() {
        var audioTmp2 = this._level.lAudio;
        var loaderTmp2 = hxd.Res.get_loader();
        audioTmp2.playEvent((cast loaderTmp2.loadCache("sfx/cine/rtc_death_die1.wav", hxd.res.Sound) : hxd.res.Sound), cast 1, null, null);
    }, 0, null);
    gc.cm.__add(function() {
        var play2: AnimManager = this.spr.get_anim().play("implosion", null, null);
        play2.play("implosion_loop", 99999, true);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = 0.5;
        }
    }, 0, null);
    gc.cm.__add(function() {
        var cx2: Int = this.cx;
        var var6: Int = (moveDestX < cx2 ? -1 : 1);
        var var8: Int = (var6 >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var8) {
            this.onDirChange(var8);
        }
        @:bypassAccessor this.dir = var8;
    }, 0, null);
    gc.cm.__add(function() {
        this.cd._setF(1598029824, 99999.0 * this.cd.baseFps, false);
    }, 0, null);
    gc.cm.__add(function() {
        this.get_mvFly().onTargetReached = function() {
            gc.cm.signal("targetReached");
            this.cd._unsetK(1598029824);
        };
    }, 0, null);
    gc.cm.__add(function() {
        this.move.gotoPixel(moveDestX * 24, moveDestY * 24, true);
    }, 0, null);
    gc.cm.__add(function() {
        this.move.speed = 0.17;
    }, 0, null);
    gc.cm.__add(function() {
    }, 0, "targetReached");
    gc.cm.__add(function() {
    }, 500, null);
    gc.cm.__add(function() {
        destroyForceFields();
    }, 0, null);
    gc.cm.__add(function() {
        if (this.onDirChange != null && this.dir != 1) {
            this.onDirChange(1);
        }
        @:bypassAccessor this.dir = 1;
    }, 0, null);
    gc.cm.__add(function() {
        this.spr.get_anim().play("death_start", null, null).play("death_loop", 99999, true);
    }, 0, null);
    gc.cm.__add(function() {
        var audioTmp2 = this._level.lAudio;
        var loaderTmp2 = hxd.Res.get_loader();
        audioTmp2.playEvent((cast loaderTmp2.loadCache("sfx/cine/rtc_death_die2.wav", hxd.res.Sound) : hxd.res.Sound), cast 1, null, null);
    }, 0, null);
    gc.cm.__add(function() {
        var viewport2: Viewport = this._level.viewport;
        viewport2.tw.create_(function(): Dynamic {
            return viewport2.zoom;
        }, function(var1: Dynamic): Void {
            viewport2.set_zoom(cast(var1, Float));
        }, null, 0.85, null, 4000.0).update(viewport2.updateSizes);
    }, 0, null);
    gc.cm.__add(function() {
    }, 4000, null);
    gc.cm.__add(function() {
        this._level.fx.playDynamicAtlasAnim(this.sbFx, DynamicLoadAtlas.FxDeath, "fx_adeleDeath", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir);
    }, 0, null);
    gc.cm.__add(function() {
    }, 1000, null);
    gc.cm.__add(function() {
        this._level.scroller.lightningPos = this._level.viewport.getNormalizeScreenPos((this.cx + this.xr) * 24.0 + 96.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5 - 192.0);
    }, 0, null);
    gc.cm.__add(function() {
        var _tween: Tween = this._level.tw.create_(function(): Dynamic {
            return this._level.scroller.lightningAmount;
        }, function(_setV: Dynamic): Void {
            this._level.scroller.lightningAmount = cast(_setV, Float);
        }, cast 1, 0.0, TType.TEaseIn, 1000.0);
    }, 0, null);
    gc.cm.__add(function() {
        this.kill();
    }, 0, null);
    gc.cm.__add(function() {
    }, 500, null);
    gc.cm.__add(function() {
        gc.destroyed = true;
    }, 0, null);
    super.notifyHeroOfDeath();
    return true;
}

    public override function onDie(): Void {
        if (this._level.game.isBossRush()) {
            this._level.game.bossRush.onBossDeath(this);
        }
        super.onDie();
        Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/gpfeedback/jingle_boss_win.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
        Boot.ME.slowMo(1.5, 0.35, true, false);
        var viewport2: Viewport = this._level.viewport;
        var tw2: Tweenie = viewport2.tw;
        tw2.create_(function(): Dynamic {
            return viewport2.zoom;
        }, function(var1: Dynamic): Void {
            viewport2.set_zoom(cast(var1, Float));
        }, null, 1.0, null, 4000.0).update(viewport2.updateSizes);
        this._level.game.delayer.addS(null, function() {
        if (this._level.viewport.tracked != this._level.game.hero) {
            this._level.viewport.track(this._level.game.hero, null);
        }
    }, 1.0);
        for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 30847) : Array<en.inter.door.BossDoor>)) {
            e.openAndUnlock();
        }
        var audioTmp2 = this._level.lAudio;
        var loaderTmp2 = hxd.Res.get_loader();
        audioTmp2.playEvent((cast loaderTmp2.loadCache("sfx/enm/enm_beholder_die.wav", hxd.res.Sound) : hxd.res.Sound), 1.0, 1.0, null);
        super.giveAchievements();
    }

    public override function onTouch(e: Entity): Void {
        super.onTouch(e);
        if (e == this.scythe && this.cd.fastCheck.exists(186646528)) {
            var cd2: tool.Cooldown = this.cd;
            cd2._unsetK(186646528);
            this.scythe.destroy();
            this.scythe = null;
            this.resetMove();
            this.currentAction = en.mob.boss.death.DeathAction.None;
            this.lockAiAdaptedS(1.5 + Math.random());
            var cd3: tool.Cooldown = this.cd;
            cd3._setF(748683264, 0.3 * this.cd.baseFps, false);
        }
    }

    public function getRandomDest(distMin: Float): tool.CPoint {
        var ar: Array<tool.CPoint> = ([] : Array<tool.CPoint>);
        for (c in this.availableDests) {
            var var23: Float;
            var23 = this.cx + this.xr;
            var var29: Float;
            var29 = this.cy + this.yr - 0.020833333333333332 * this.hei;
            var var33: Float;
            var33 = c.cx + 0.5;
            var var36: Float;
            var36 = c.cy + 0.5;
            var dist: Float;
            dist = Math.sqrt((var23 - var33) * (var23 - var33) + (var29 - var36) * (var29 - var36));
            if (dist >= distMin) {
                ar.push(c);
            }
        }
        if (ar.length == 0) {
            return this.getRandomDest(distMin * 0.5);
        }
        return this.rseed.arrayPick((cast ar : Array<Dynamic>));
    }

    public function movementUpdate(): Void {
        if (this.cd.fastCheck.exists(1602224128) || this.cd.fastCheck.exists(748683264)) {
            return;
        }
        var distToDest: Float;
        if (this.phases[this.bossLevel] == 0) {
            if (!this.move.hasTarget()) {
                var var11: Array<tool.CPoint>;
                var11 = ([] : Array<tool.CPoint>);
                for (var17 in this.availableDests) {
                    var var57: Float;
                    var57 = this.cx + this.xr;
                    var var63: Float;
                    var63 = this.cy + this.yr - 0.020833333333333332 * this.hei;
                    var var67: Float;
                    var67 = var17.cx + 0.5;
                    var var70: Float;
                    var70 = var17.cy + 0.5;
                    if (Math.sqrt((var57 - var67) * (var57 - var67) + (var63 - var70) * (var63 - var70)) >= 5.0) {
                        var11.push(var17);
                    }
                }
                var destMove: tool.CPoint;
                if (var11.length == 0) {
                    var var84: Array<tool.CPoint>;
                    var84 = ([] : Array<tool.CPoint>);
                    for (var88 in this.availableDests) {
                        var var94: Float;
                        var94 = this.cx + this.xr;
                        var var102: Float;
                        var102 = this.cy + this.yr - 0.020833333333333332 * this.hei;
                        var var106: Float;
                        var106 = var88.cx + 0.5;
                        var var110: Float;
                        var110 = var88.cy + 0.5;
                        if (Math.sqrt((var94 - var106) * (var94 - var106) + (var102 - var110) * (var102 - var110)) >= 2.5) {
                            var84.push(var88);
                        }
                    }
                    if (var84.length == 0) {
                        destMove = this.getRandomDest(1.25);
                    } else {
                        destMove = this.rseed.arrayPick((cast var84 : Array<Dynamic>));
                    }
                } else {
                    destMove = this.rseed.arrayPick((cast var11 : Array<Dynamic>));
                }
                this.move.goto(destMove.cx, destMove.cy);
                this.move.speed = 2.0;
            } else {
                var tx2: Float;
                tx2 = super.get_mvFly().tx;
                var ty2: Float;
                ty2 = super.get_mvFly().ty;
                var var142: Float;
                var142 = (this.cx + this.xr) * 24.0;
                var var152: Float;
                var152 = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                distToDest = Math.sqrt((var142 - tx2) * (var142 - tx2) + (var152 - ty2) * (var152 - ty2));
                var maxDist: Int;
                maxDist = 240;
                var var161: Float = (maxDist > distToDest ? distToDest : maxDist);
                var normalizedDist: Float;
                normalizedDist = var161 / maxDist;
                var factor: Float;
                factor = 0.08 * normalizedDist;
                var ang: Float;
                ang = Math.atan2(this.dy + this.bdy, this.dx + this.bdx) - this.dir * Math.PI / 4.0;
                this.dx += factor * Math.cos(ang);
                this.dy += factor * Math.sin(ang);
            }
            return;
        }
        this.frict = 0.7;
        if (this.moveDest != null) {
            this.move.gotoPixel(this.moveDest.x, this.moveDest.y);
            if (this.moveMode == en.mob.boss.death.DeathMoveMode.Constant) {
                this.move.speed = this.moveSpeed * this.speedMul;
            } else {
                if (this.moveMode == en.mob.boss.death.DeathMoveMode.Distance) {
                    var moveDestX: Float;
                    moveDestX = this.moveDest.x;
                    var moveDestY: Float;
                    moveDestY = this.moveDest.y;
                    var var203: Float;
                    var203 = (this.cx + this.xr) * 24.0;
                    var var213: Float;
                    var213 = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                    distToDest = Math.sqrt((var203 - moveDestX) * (var203 - moveDestX) + (var213 - moveDestY) * (var213 - moveDestY));
                    this.move.speed = Math.max(distToDest * 0.041666666666666664 * this.moveSpeed * this.speedMul, 1.0);
                }
            }
        } else {
            if (!super.hasSkillCharging()) {
                this.frict = 0.97;
                var gameHero: en.Hero;
                gameHero = this._level.game.hero;
                var var232: Int = (gameHero == null ? this.dir : ((gameHero.cx + gameHero.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
                var var246: Int;
                var246 = (var232 >= 0 ? 1 : -1);
                if (this.onDirChange != null && this.dir != var246) {
                    this.onDirChange(var246);
                }
                @:bypassAccessor this.dir = var246;
                this.hoverHero();
            }
        }
    }

    public function actionUpdate(): Void {
        if (this.cd.fastCheck.exists(1602224128) || this.cd.fastCheck.exists(186646528)) {
            return;
        }
        var var31: Int = Type.enumIndex(this.currentAction);
        var var207: Int;
        switch (var31) {
            case 0:
                if (this.nextAction == en.mob.boss.death.DeathAction.None) {
                    this.chooseNextAction();
                } else {
                    if (this.moveDest == null) {
                        this.currentAction = this.nextAction;
                        this.nextAction = en.mob.boss.death.DeathAction.None;
                        var var36: Int;
                        var36 = Type.enumIndex(this.currentAction);
                        var var47: Int;
                        var gameHero: en.Hero;
                        var var52: Int;
                        var var65: Int;
                        var var88: Int;
                        var gameHero2: en.Hero;
                        var var103: Int;
                        var var117: Int;
                        var gameHero3: en.Hero;
                        var var129: Int;
                        var var143: Int;
                        var gameHero4: en.Hero;
                        var var155: Int;
                        var var169: Int;
                        switch (var36) {
                            case 1:
                                var47 = ((Math.abs(this.cx - this.arenaLeft.cx) < Math.abs(this.cx - this.arenaRight.cx) ? 1 : -1) >= 0 ? 1 : -1);
                                if (this.onDirChange != null && this.dir != var47) {
                                    this.onDirChange(var47);
                                }
                                @:bypassAccessor this.dir = var47;
                                this.scytheCombo.prepareOnOwnerTarget(true, null);
                            case 2:
                                gameHero = this._level.game.hero;
                                if (gameHero == null) {
                                    var52 = this.dir;
                                } else {
                                    var52 = ((gameHero.cx + gameHero.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                                }
                                var65 = (var52 >= 0 ? 1 : -1);
                                if (this.onDirChange != null && this.dir != var65) {
                                    this.onDirChange(var65);
                                }
                                @:bypassAccessor this.dir = var65;
                                this.bigScytheAtkDown.prepareOnOwnerTarget(true, null);
                            case 3:
                                var88 = ((Math.abs(this.cx - this.arenaLeft.cx) < Math.abs(this.cx - this.arenaRight.cx) ? 1 : -1) >= 0 ? 1 : -1);
                                if (this.onDirChange != null && this.dir != var88) {
                                    this.onDirChange(var88);
                                }
                                @:bypassAccessor this.dir = var88;
                                if (this.bossRushModifiers.enabled) {
                                    this.scytheThrow.chargeMul = 0.5;
                                }
                                this.scytheThrow.prepareOnOwnerTarget(true, null);
                            case 4:
                                gameHero2 = this._level.game.hero;
                                if (gameHero2 == null) {
                                    var103 = this.dir;
                                } else {
                                    var103 = ((gameHero2.cx + gameHero2.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                                }
                                var117 = (var103 >= 0 ? 1 : -1);
                                if (this.onDirChange != null && this.dir != var117) {
                                    this.onDirChange(var117);
                                }
                                @:bypassAccessor this.dir = var117;
                                this.soulShot.prepareOnOwnerTarget(true, null);
                            case 5:
                                gameHero3 = this._level.game.hero;
                                if (gameHero3 == null) {
                                    var129 = this.dir;
                                } else {
                                    var129 = ((gameHero3.cx + gameHero3.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                                }
                                var143 = (var129 >= 0 ? 1 : -1);
                                if (this.onDirChange != null && this.dir != var143) {
                                    this.onDirChange(var143);
                                }
                                @:bypassAccessor this.dir = var143;
                                this.soulBlast.prepareOnOwnerTarget(true, null);
                            case 6:
                                gameHero4 = this._level.game.hero;
                                if (gameHero4 == null) {
                                    var155 = this.dir;
                                } else {
                                    var155 = ((gameHero4.cx + gameHero4.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                                }
                                var169 = (var155 >= 0 ? 1 : -1);
                                if (this.onDirChange != null && this.dir != var169) {
                                    this.onDirChange(var169);
                                }
                                @:bypassAccessor this.dir = var169;
                                this.soulUltimate.prepareOnOwnerTarget(true, null);
                        }
                    }
                }
            case 1:
                if (this.moveDest == null) {
                    var var193: Int;
                    var193 = ((Math.abs(this.cx - this.arenaLeft.cx) < Math.abs(this.cx - this.arenaRight.cx) ? 1 : -1) >= 0 ? 1 : -1);
                    if (this.onDirChange != null && this.dir != var193) {
                        this.onDirChange(var193);
                    }
                    @:bypassAccessor this.dir = var193;
                    this.scytheThrow.chargeMul = 0.5;
                    this.scytheThrow.prepareOnOwnerTarget(true, null);
                }
            case 2:
                var gameHero5: en.Hero = this._level.game.hero;
                if (gameHero5 == null) {
                    var207 = this.dir;
                } else {
                    var207 = ((gameHero5.cx + gameHero5.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                }
                var var221: Int = (var207 >= 0 ? 1 : -1);
                if (this.onDirChange != null && this.dir != var221) {
                    this.onDirChange(var221);
                }
                @:bypassAccessor this.dir = var221;
                this.bigScytheAtkUp.prepareOnOwnerTarget(true, null);
            case 3:
                if (this.moveDest == null) {
                    var gameHero6: en.Hero;
                    gameHero6 = this._level.game.hero;
                    var var235: Float;
                    if (gameHero6 == null) {
                        var235 = 99999.0;
                    } else {
                        var var241: Float;
                        var241 = (this.cx + this.xr) * 24.0;
                        var var249: Float;
                        var249 = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                        var var255: Float;
                        var255 = (gameHero6.cx + gameHero6.xr) * 24.0;
                        var var263: Float;
                        var263 = (gameHero6.cy + gameHero6.yr) * 24.0 - gameHero6.hei * 0.5;
                        var235 = Math.sqrt((var241 - var255) * (var241 - var255) + (var249 - var263) * (var249 - var263));
                    }
                    if (var235 < 144.0) {
                        this.soulBlast.prepareOnOwnerTarget(true, null);
                    } else {
                        this.soulShot.prepareOnOwnerTarget(true, null);
                    }
                }
        }
    }

    public function hoverHero(): Void {
        var time: Float = pr.Game.ME.framesToSec(pr.Game.ME.ftime);
        var destX: Float = this._level.game.hero.get_headX() + Math.cos(2.0 * time) * 5.0 * 24.0;
        var destY: Float = this._level.game.hero.get_headY() - 48.0;
        var diff: tool.FPoint = new tool.FPoint(destX - (this.cx + this.xr) * 24.0, destY - ((this.cy + this.yr) * 24.0 - this.hei * 0.5));
        diff.normalize();
        this.dx += diff.x / 72.0;
        this.dy += diff.y / 72.0;
    }

    public function resetMove(): Void {
        this.move.stop();
        this.moveDest = null;
        this.moveMode = en.mob.boss.death.DeathMoveMode.Constant;
        this.moveSpeed = 1.5;
        this.dx = 0.0;
        this.dy = 0.0;
    }

    public function chooseNextAction(): Void {
        if (this.forcedAction != en.mob.boss.death.DeathAction.None) {
            this.nextAction = this.forcedAction;
            this.forcedAction = en.mob.boss.death.DeathAction.None;
        } else {
            if (this.soulLevel >= 6) {
                this.summonUltiChains();
                this.lockAiS(99999.0);
                return;
            }
            var usableActions: RandList = new RandList(Std.random, cast null);
            if (this.scytheCombo.isReady()) {
                usableActions.add(en.mob.boss.death.DeathAction.ScytheCombo, 3);
            } else {
                if (this.scytheThrow.isReady()) {
                    usableActions.add(en.mob.boss.death.DeathAction.ScytheThrow, 3);
                }
            }
            if (this.bigScytheAtkDown.isReady()) {
                usableActions.add(en.mob.boss.death.DeathAction.BigScytheAttack, 2);
            }
            var var26: Bool;
            if (this.soulShot.isReady()) {
                var gameHero: en.Hero;
                gameHero = this._level.game.hero;
                var var55: Float;
                if (gameHero == null) {
                    var55 = 99999.0;
                } else {
                    var var60: Float;
                    var60 = (this.cx + this.xr) * 24.0;
                    var var68: Float;
                    var68 = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                    var var74: Float;
                    var74 = (gameHero.cx + gameHero.xr) * 24.0;
                    var var82: Float;
                    var82 = (gameHero.cy + gameHero.yr) * 24.0 - gameHero.hei * 0.5;
                    var55 = Math.sqrt((var60 - var74) * (var60 - var74) + (var68 - var82) * (var68 - var82));
                }
                var26 = var55 > 144.0;
            } else {
                var26 = false;
            }
            if (var26) {
                usableActions.add(en.mob.boss.death.DeathAction.SoulShot, 4);
            }
            if (this.soulBlast.isReady()) {
                usableActions.add(en.mob.boss.death.DeathAction.SoulBlast, 4);
            }
            if (usableActions.drawList.length == 0) {
                return;
            }
            this.nextAction = usableActions.draw(null);
        }
        switch (Type.enumIndex(this.nextAction)) {
            case 1, 3:
                var cxDest: Int = if (Math.abs(this.cx - this.arenaRight.cx) < Math.abs(this.cx - this.arenaLeft.cx)) this.arenaRight.cx else this.arenaLeft.cx;
                var gameHeroA: en.Hero = this._level.game.hero;
                this.moveDest = new tool.FPoint((cxDest + 0.5) * 24.0, (gameHeroA.cy + gameHeroA.yr) * 24.0 - this.hei / 2.0 - 5.0);
                this.moveMode = en.mob.boss.death.DeathMoveMode.Distance;
                this.moveSpeed = 0.7;
            case 2:
                var gameHeroB: en.Hero = this._level.game.hero;
                var dirToHeroB: Int = gameHeroB == null ? this.dir : ((gameHeroB.cx + gameHeroB.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                var gameHeroC: en.Hero = this._level.game.hero;
                var xDestB: Float = (gameHeroC.cx + gameHeroC.xr) * 24.0 - dirToHeroB * 3 * 24;
                if (dirToHeroB < 0 && (this.arenaRight.cx + 1) * 24 < xDestB || dirToHeroB > 0 && xDestB < this.arenaLeft.cx * 24) {
                    var gameHeroD: en.Hero = this._level.game.hero;
                    xDestB = (gameHeroD.cx + gameHeroD.xr) * 24.0 + dirToHeroB * 3 * 24;
                }
                var gameHeroE: en.Hero = this._level.game.hero;
                this.moveDest = new tool.FPoint(xDestB, (gameHeroE.cy + gameHeroE.yr) * 24.0 - this.hei / 2.0 - 12.0);
                this.moveMode = en.mob.boss.death.DeathMoveMode.Distance;
                this.moveSpeed = 0.7;
            case 4:
                this.lockAiS(0.2);
                var cd2: tool.Cooldown = this.cd;
                cd2._setF(748683264, 0.25 * this.cd.baseFps, false);
                this.resetMove();
            case 5:
                var gameHeroF: en.Hero = this._level.game.hero;
                var dirToHeroF: Int = gameHeroF == null ? this.dir : ((gameHeroF.cx + gameHeroF.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                var gameHeroG: en.Hero = this._level.game.hero;
                var xDestF: Float = (gameHeroG.cx + gameHeroG.xr) * 24.0 - dirToHeroF * 24;
                if (dirToHeroF < 0 && (this.arenaRight.cx + 1) * 24 < xDestF || dirToHeroF > 0 && xDestF < this.arenaLeft.cx * 24) {
                    var gameHeroH: en.Hero = this._level.game.hero;
                    xDestF = (gameHeroH.cx + gameHeroH.xr) * 24.0 + dirToHeroF * 24;
                }
                var gameHeroI: en.Hero = this._level.game.hero;
                this.moveDest = new tool.FPoint(xDestF, (gameHeroI.cy + gameHeroI.yr) * 24.0 - this.hei / 2.0 - 5.0);
                this.moveMode = en.mob.boss.death.DeathMoveMode.Distance;
                this.moveSpeed = 0.7;
        }
    }

    public function startHeroChoke(): Void {
        this._level.game.hero.lockControlsS(99999.0);
        this._level.game.hero.setAffectS(5, 99999.0);
        this._level.game.hero.setAffectS(16, 99999.0);
        this._level.game.hero.dx = 0.0;
        this._level.game.hero.bdx = 0.0;
        this._level.game.hero.dy = 0.0;
        this._level.game.hero.bdy = 0.0;
        this._level.game.hero.hasGravity = false;
        this._level.game.hero.spr.get_anim().play("Choke", null, null).loop(null);
        this.isChokingHero = true;
        this.setAffectS(5, 99999.0);
    }

    public function endHeroChoke(): Void {
        this._level.game.hero.removeAllAffects(5);
        this._level.game.hero.removeAllAffects(16);
        this._level.game.hero.spr.get_anim().stopWithStateAnims();
        this._level.game.hero.unlockControls();
        this._level.game.hero.hasGravity = true;
        this.isChokingHero = false;
        super.removeAllAffects(5);
        for (chain in this.ultiChains) {
            chain.destroy();
        }
        var ultiChains2: Array<DeathChain> = cast this.ultiChains;
        ultiChains2.splice(0, ultiChains2.length);
    }

    public function summonUltiChains(): Void {
        var ultiChains2: Array<DeathChain> = cast this.ultiChains;
        var var4: pr.Level = this._level;
        var var8: Float = (this.arenaRight.cx + 15) * 24;
        var var28: Int = (this.arenaRight.cy + 1) * 24;
        var game2: pr.Game = this._level.game;
        var deathChain: DeathChain = new DeathChain(var4, var8, var28, this, game2.hero, null);
        deathChain.init();
        ultiChains2.push(deathChain);
        var ultiChains3: Array<DeathChain> = cast this.ultiChains;
        var var30: pr.Level = this._level;
        var var37: Float = (this.arenaLeft.cx - 16) * 24;
        var var43: Int = (this.arenaRight.cy + 1) * 24;
        var game3: pr.Game = this._level.game;
        var deathChain2: DeathChain = new DeathChain(var30, var37, var43, this, game3.hero, null);
        deathChain2.init();
        ultiChains3.push(deathChain2);
        var ultiChains4: Array<DeathChain> = cast this.ultiChains;
        var var50: pr.Level = this._level;
        var var57: Float = (this.arenaRight.cx + 15) * 24;
        var var63: Int = (this.arenaRight.cy - 18) * 24;
        var game4: pr.Game = this._level.game;
        var deathChain3: DeathChain = new DeathChain(var50, var57, var63, this, game4.hero, null);
        deathChain3.init();
        ultiChains4.push(deathChain3);
        var ultiChains5: Array<DeathChain> = cast this.ultiChains;
        var var70: pr.Level = this._level;
        var var77: Float = (this.arenaLeft.cx - 16) * 24;
        var var83: Int = (this.arenaRight.cy - 18) * 24;
        var game5: pr.Game = this._level.game;
        var deathChain4: DeathChain = new DeathChain(var70, var77, var83, this, game5.hero, null);
        deathChain4.init();
        ultiChains5.push(deathChain4);
    }

    public function onHeroCaughtByChain(): Bool {
        if (this.nextAction == en.mob.boss.death.DeathAction.SoulUltimate || this.currentAction == en.mob.boss.death.DeathAction.SoulUltimate) {
            return false;
        }
        this.resetMove();
        this.nextAction = en.mob.boss.death.DeathAction.SoulUltimate;
        var gameHero: en.Hero = this._level.game.hero;
        var dirToHero: Int = (gameHero == null ? this.dir : ((gameHero.cx + gameHero.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
        var gameHero5: en.Hero = this._level.game.hero;
        var xDest: Float = (gameHero5.cx + gameHero5.xr) * 24.0 - dirToHero * 4.9 * 24.0;
        if (dirToHero < 0 && (this.arenaRight.cx + 1) * 24 < xDest || dirToHero > 0 && xDest < this.arenaLeft.cx * 24) {
            var gameHero2: en.Hero = this._level.game.hero;
            xDest = (gameHero2.cx + gameHero2.xr) * 24.0 + dirToHero * 4.9 * 24.0;
        }
        var gameHero6: en.Hero = this._level.game.hero;
        this.moveDest = new tool.FPoint(xDest, (gameHero6.cy + gameHero6.yr) * 24.0 - gameHero6.hei * 0.5 - 139.2);
        this.moveMode = en.mob.boss.death.DeathMoveMode.Distance;
        this.moveSpeed = 0.7;
        this.destroySickles();
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(717225984, 99999.0 * this.cd.baseFps, false);
        var gameHero3: en.Hero = this._level.game.hero;
        var gameHero4: en.Hero = this._level.game.hero;
        var var137: Int = ((xDest < (gameHero4.cx + gameHero4.xr) * 24.0 ? -1 : 1) >= 0 ? 1 : -1);
        if (gameHero3.onDirChange != null && gameHero3.dir != var137) {
            gameHero3.onDirChange(var137);
        }
        @:bypassAccessor gameHero3.dir = var137;
        this.startHeroChoke();
        super.unlockAi();
        var audioTmp3 = this._level.lAudio;
        var loaderTmp3 = hxd.Res.get_loader();
        audioTmp3.playEventOn((cast loaderTmp3.loadCache("sfx/env/purpleDLC_DeathChain_Grab.wav", hxd.res.Sound) : hxd.res.Sound), this._level.game.hero, null, null, null);
        return true;
    }

    public function getStealSoulCount(): Int {
        if (this.bossRushModifiers.enabled) {
            return this.bossRushModifiers.soulsToSteal;
        }
        return 1;
    }

    public function stealSoul(soul: Int): Void {
        if (this.soulLevel >= 6 || !this.soulUltimate.active) {
            return;
        }
        var var24: Int = this.soulLevel + 1;
        var min2: Int = Std.int(Math.min(this.soulLevel + soul + 1, 7.0));
        for (i in var24...min2) {
            var soulOrbs2: Array<en.mob.boss.death.SoulOrb>;
            soulOrbs2 = cast this.soulOrbs;
            var var13: pr.Level;
            var13 = this._level;
            var game2: pr.Game;
            game2 = this._level.game;
            var hero2: en.Hero;
            hero2 = game2.hero;
            var heroCx: Int;
            heroCx = game2.hero.cx;
            var game3: pr.Game;
            game3 = this._level.game;
            var hero3: en.Hero;
            hero3 = game3.hero;
            var soulOrb: en.mob.boss.death.SoulOrb;
            soulOrb = new en.mob.boss.death.SoulOrb(var13, heroCx, game3.hero.cy, this, i * 2 * Math.PI / 6.0);
            soulOrb.init();
            soulOrbs2.push(soulOrb);
        }
        this.soulLevel += soul;
    }

    public function resetSoulLevel(): Void {
        this.soulLevel = 0;
        for (orb in this.soulOrbs) {
            orb.destroy();
        }
        this.soulOrbs = ([] : Array<en.mob.boss.death.SoulOrb>);
    }

    public function resistAllAffects(): Void {
        super.setAffectResist(15, 1.0);
        super.setAffectResist(23, 1.0);
        super.setAffectResist(133, 1.0);
        super.setAffectResist(8, 1.0);
        super.setAffectResist(93, 1.0);
    }

    public function resetAffectResist(): Void {
        super.setAffectResist(15, 0.7);
        super.setAffectResist(23, 0.95);
        super.setAffectResist(133, 0.5);
        super.setAffectResist(8, 0.9);
        super.setAffectResist(93, 0.7);
        super.setAffectResist(46, 0.7);
    }

    public override function setAffectS(x: Int, sec: Float, val: Float = 0.0, ignoreResist: Null<Bool> = false): Void {
        if (!cast(ignoreResist, Bool) && x == 8) {
            var f: Float = super.getDiminishingFactor(74, 1, 3, cast 10);
            sec *= f;
        }
        super.setAffectS(x, sec, val, ignoreResist);
    }

    public function spawnSickles(): Void {
        if (this._level.game.hero == null) {
            return;
        }
        var curNbSickles: Int = (pr.Level.inlineL41(this._level.entitiesByClass, 6565) : Array<en.mob.boss.death.DeathSickle>).length;
        var viewport2: Viewport = this._level.viewport;
        var minX: Float = viewport2.realX - viewport2.wid * 0.5;
        var viewport3: Viewport = this._level.viewport;
        var maxX: Float = viewport3.realX + viewport3.wid * 0.5;
        var viewport4: Viewport = this._level.viewport;
        var minY: Float = viewport4.realY - viewport4.hei * 0.5;
        var viewport5: Viewport = this._level.viewport;
        var maxY: Float = viewport5.realY + viewport5.hei * 0.5;
        var i: Int = curNbSickles;
        while (i < 4) {
            i++;
            var posX: Float = minX + Math.random() * (maxX - minX);
            var gameHero: en.Hero = this._level.game.hero;
            var diffX: Float = Math.abs((gameHero.cx + gameHero.xr) * 24.0 - posX);
            if (diffX < 96.0) {
                var gameHero2: en.Hero = this._level.game.hero;
                if ((gameHero2.cx + gameHero2.xr) * 24.0 < posX) {
                    var var68: Float = 96.0 - diffX;
                    posX += var68 + Math.random() * (maxX - posX - var68);
                }
            }
            var posY: Float = minY + Math.random() * (maxY - minY);
            var sickle: en.mob.boss.death.DeathSickle = new en.mob.boss.death.DeathSickle(this._level, posX, posY, this, this._level.game.hero);
            sickle.init();
            sickle.speedMul = this.speedMul;
        }
    }

    public function destroySickles(): Void {
        for (sickle in (cast pr.Level.inlineL41(this._level.entitiesByClass, 6565) : Array<en.mob.boss.death.DeathSickle>)) {
            sickle.destroy();
        }
    }

    public override function createBodyPart(): Array<en.BodyPart> {
        var bodyPartArray: Array<en.BodyPart> = ([] : Array<en.BodyPart>);
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        var flesh12: Null<Int> = this._infos.flesh1;
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        var var14: hl.Bytes = new hl.Bytes(8);
        var14.setI32(0 << 2, cast(flesh12, Int));
        var14.setI32(0 + 1 << 2, cast(this._infos.flesh2, Int));
        bodyPartArray = en.BodyPart.fromEntity(this, cast hl.types.ArrayBase.allocI32(var14, 2), 1.0, 2.0, null, null, null, "bodyPartBone", null);
        return bodyPartArray;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.boss.death.Death.__eclids;
    }

    @:generated public static function __anon_6276(var0: (Void -> Dynamic)): Float {
        return cast(var0(), Float);
    }

    @:generated public static function __anon_6278(var0: ((Dynamic) -> Void), var1: Float): Void {
        var0(var1);
    }

    @:generated public static function __anon_30103(inf: __ClosureCtx_15270): Void {
        (switch (inf) { case __ClosureCtx_15270.Ctx(_, __param): __param; }).scytheCombo.playChargeSfx(null, null);
        var atkFx: HParticle = (switch (inf) { case __ClosureCtx_15270.Ctx(_, __param): __param; })._level.fx.playDynamicAtlasAnim((switch (inf) { case __ClosureCtx_15270.Ctx(_, __param): __param; }).sbFx, DynamicLoadAtlas.FxDeath, "fxSytheSummoning", ((switch (inf) { case __ClosureCtx_15270.Ctx(_, __param): __param; }).cx + (switch (inf) { case __ClosureCtx_15270.Ctx(_, __param): __param; }).xr) * 24.0, ((switch (inf) { case __ClosureCtx_15270.Ctx(_, __param): __param; }).cy + (switch (inf) { case __ClosureCtx_15270.Ctx(_, __param): __param; }).yr) * 24.0, (switch (inf) { case __ClosureCtx_15270.Ctx(_, __param): __param; }).dir, false, 90, 1.0, (switch (inf) { case __ClosureCtx_15270.Ctx(_, __param): __param; }).scytheCombo.getCastSpeed());
        var play2: AnimManager = (switch (inf) { case __ClosureCtx_15270.Ctx(_, __param): __param; }).spr.get_anim().play("invocation_start", null, null);
        play2.play((switch (inf) { case __ClosureCtx_15270.Ctx(__param, _): __param; }).chargeAnim, 1, true);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast((switch (inf) { case __ClosureCtx_15270.Ctx(__param, _): __param; }).chargeAnimSpd, Float);
        }
        atkFx.onUpdate = function(this_: HParticle) {
        var scytheComboChargeF: Float = (switch (inf) { case __ClosureCtx_15270.Ctx(_, __param): __param; }).scytheCombo.chargeF;
        if (!(0.0 < scytheComboChargeF)) {
            this_.kill();
        }
    };
    }

    @:generated public static function __anon_30107(_arg: __ClosureCtx_15270, inf: Float): Void {
        (switch (_arg) { case __ClosureCtx_15270.Ctx(_, __param): __param; }).moveSpeed = cast((switch (_arg) { case __ClosureCtx_15270.Ctx(__param, _): __param; }).props.speed, Float);
        (switch (_arg) { case __ClosureCtx_15270.Ctx(_, __param): __param; }).scytheCombo.playReleaseSfx(null, null);
    }

    @:generated public static function __anon_30110(arg0: __ClosureCtx_15276): Void {
        (switch (arg0) { case __ClosureCtx_15276.Ctx(__param, _, _, _): __param; }).bigScytheAtkDown.playChargeSfx(null, null);
        var invocationAnim: AnimManager = (switch (arg0) { case __ClosureCtx_15276.Ctx(__param, _, _, _): __param; }).spr.get_anim().play("invocation_start", null, null);
        invocationAnim.onEnd(function() {
        var var13: Float = (switch (arg0) { case __ClosureCtx_15276.Ctx(_, _, _, __param): __param; }).charge - (switch (arg0) { case __ClosureCtx_15276.Ctx(__param, _, _, _): __param; }).spr.get_anim().getDurationS(60.0);
        (switch (arg0) { case __ClosureCtx_15276.Ctx(__param, _, _, _): __param; }).scythePreshotFx_loop(var13, (switch (arg0) { case __ClosureCtx_15276.Ctx(_, __param, _, _): __param; }), (switch (arg0) { case __ClosureCtx_15276.Ctx(_, _, __param, _): __param; }), (switch (arg0) { case __ClosureCtx_15276.Ctx(__param, _, _, _): __param; }).bigScytheAtkDown);
    });
        var atkFx: HParticle = (switch (arg0) { case __ClosureCtx_15276.Ctx(__param, _, _, _): __param; })._level.fx.playDynamicAtlasAnim((switch (arg0) { case __ClosureCtx_15276.Ctx(__param, _, _, _): __param; }).sbFx, DynamicLoadAtlas.FxDeath, "fxSytheSummoning", ((switch (arg0) { case __ClosureCtx_15276.Ctx(__param, _, _, _): __param; }).cx + (switch (arg0) { case __ClosureCtx_15276.Ctx(__param, _, _, _): __param; }).xr) * 24.0, ((switch (arg0) { case __ClosureCtx_15276.Ctx(__param, _, _, _): __param; }).cy + (switch (arg0) { case __ClosureCtx_15276.Ctx(__param, _, _, _): __param; }).yr) * 24.0, (switch (arg0) { case __ClosureCtx_15276.Ctx(__param, _, _, _): __param; }).dir, false, 90, 1.0, (switch (arg0) { case __ClosureCtx_15276.Ctx(__param, _, _, _): __param; }).bigScytheAtkDown.getCastSpeed());
        invocationAnim.play((switch (arg0) { case __ClosureCtx_15276.Ctx(_, _, _, __param): __param; }).chargeAnim, 1, true);
        if (!invocationAnim.destroyed && invocationAnim.stack.length > 0) {
            invocationAnim.stack[invocationAnim.stack.length - 1].speed = cast((switch (arg0) { case __ClosureCtx_15276.Ctx(_, _, _, __param): __param; }).chargeAnimSpd, Float);
        }
        invocationAnim.play("fauchageDown_charge", 99999, true);
        if (!invocationAnim.destroyed && invocationAnim.stack.length > 0) {
            invocationAnim.stack[invocationAnim.stack.length - 1].speed = cast((switch (arg0) { case __ClosureCtx_15276.Ctx(_, _, _, __param): __param; }).chargeAnimSpd, Float);
        }
        atkFx.onUpdate = function(preshotFxOffsetX: HParticle) {
        var bigScytheAtkDownChargeF: Float = (switch (arg0) { case __ClosureCtx_15276.Ctx(__param, _, _, _): __param; }).bigScytheAtkDown.chargeF;
        if (!(0.0 < bigScytheAtkDownChargeF)) {
            preshotFxOffsetX.kill();
        }
    };
    }

    @:generated public static function __anon_30114(arg0: __ClosureCtx_15279): Void {
        var play2: AnimManager = (switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).spr.get_anim().play((switch (arg0) { case __ClosureCtx_15279.Ctx(_, __param): __param; }).execAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast((switch (arg0) { case __ClosureCtx_15279.Ctx(_, __param): __param; }).execAnimSpd, Float);
        }
        if (!(switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).bigScytheAtkUp.isReady()) {
            var cd2: tool.Cooldown = (switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).cd;
            cd2._setF(759169024, ((switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).spr.get_anim().getDurationF() - 1.0), false);
        }
        var xFx: Float = ((switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).cx + (switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).xr) * 24.0 + (switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).dir * cast((switch (arg0) { case __ClosureCtx_15279.Ctx(_, __param): __param; }).props.x, Float);
        var yFx: Float = ((switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).cy + (switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).yr) * 24.0 + cast((switch (arg0) { case __ClosureCtx_15279.Ctx(_, __param): __param; }).props.y, Float);
        var atkFx: HParticle = (switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; })._level.fx.playDynamicAtlasAnim((switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).sbFx, DynamicLoadAtlas.FxDeath, (switch (arg0) { case __ClosureCtx_15279.Ctx(_, __param): __param; }).fxId, xFx, yFx, (switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).dir, false, 0, 1.0, cast((switch (arg0) { case __ClosureCtx_15279.Ctx(_, __param): __param; }).execAnimSpd, Float) * (switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).bigScytheAtkDown.getCastSpeed());
        atkFx.onUpdate = function(inf: HParticle) {
        var bigScytheAtkDownChargeF: Float = (switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).bigScytheAtkDown.chargeF;
        if (!(0.0 < bigScytheAtkDownChargeF)) {
            inf.kill();
        }
    };
        var cd4: tool.Cooldown = (switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).cd;
        var cd3: tool.Cooldown = (switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).cd;
        cd4._setF(748683264, ((switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).spr.get_anim().getDurationS(60.0) + 0.15) * cd3.baseFps, false);
    }

    @:generated public static function __anon_30116(arg0: __ClosureCtx_15276, preshotFxOffsetX: Float): Void {
        (switch (arg0) { case __ClosureCtx_15276.Ctx(__param, _, _, _): __param; }).bigScytheAtkDown.playReleaseSfx(null, null);
        (switch (arg0) { case __ClosureCtx_15276.Ctx(__param, _, _, _): __param; }).scythePreshotFx_exec((switch (arg0) { case __ClosureCtx_15276.Ctx(_, __param, _, _): __param; }), (switch (arg0) { case __ClosureCtx_15276.Ctx(_, _, __param, _): __param; }), (switch (arg0) { case __ClosureCtx_15276.Ctx(_, _, _, __param): __param; }));
        if ((switch (arg0) { case __ClosureCtx_15276.Ctx(__param, _, _, _): __param; }).bigScytheAtkUp.isReady()) {
            (switch (arg0) { case __ClosureCtx_15276.Ctx(__param, _, _, _): __param; }).lockAiS(0.3);
        } else {
            (switch (arg0) { case __ClosureCtx_15276.Ctx(__param, _, _, _): __param; }).currentAction = en.mob.boss.death.DeathAction.None;
            var var35: Float = 1.2 + Math.random() * 1.3;
            (switch (arg0) { case __ClosureCtx_15276.Ctx(__param, _, _, _): __param; }).lockAiAdaptedS(var35);
            var cd2: tool.Cooldown = (switch (arg0) { case __ClosureCtx_15276.Ctx(__param, _, _, _): __param; }).cd;
            cd2._setF(748683264, (switch (arg0) { case __ClosureCtx_15276.Ctx(__param, _, _, _): __param; }).cd.baseFps, false);
        }
        var w: Float = (switch (arg0) { case __ClosureCtx_15276.Ctx(_, _, _, __param): __param; }).radius * 24.0;
        var h: Float = cast((switch (arg0) { case __ClosureCtx_15276.Ctx(_, _, _, __param): __param; }).props.height, Float) * 24.0;
        var a: tool.Area = new tool.Area(w, h);
        a.setRelativePos((switch (arg0) { case __ClosureCtx_15276.Ctx(__param, _, _, _): __param; }), w * 0.5, 0.0);
    }

    @:generated public static function __anon_30121(arg0: __ClosureCtx_15276, preshotFxOffsetX: Float): Void {
        (switch (arg0) { case __ClosureCtx_15276.Ctx(__param, _, _, _): __param; }).bigScytheAtkUp.playReleaseSfx(null, null);
        (switch (arg0) { case __ClosureCtx_15276.Ctx(__param, _, _, _): __param; }).scythePreshotFx_exec((switch (arg0) { case __ClosureCtx_15276.Ctx(_, __param, _, _): __param; }), (switch (arg0) { case __ClosureCtx_15276.Ctx(_, _, __param, _): __param; }), (switch (arg0) { case __ClosureCtx_15276.Ctx(_, _, _, __param): __param; }));
        (switch (arg0) { case __ClosureCtx_15276.Ctx(__param, _, _, _): __param; }).currentAction = en.mob.boss.death.DeathAction.None;
        var var32: Float = 1.2 + Math.random() * 1.3;
        (switch (arg0) { case __ClosureCtx_15276.Ctx(__param, _, _, _): __param; }).lockAiAdaptedS(var32);
        var cd2: tool.Cooldown = (switch (arg0) { case __ClosureCtx_15276.Ctx(__param, _, _, _): __param; }).cd;
        cd2._setF(748683264, (switch (arg0) { case __ClosureCtx_15276.Ctx(__param, _, _, _): __param; }).cd.baseFps, false);
        var w: Float = (switch (arg0) { case __ClosureCtx_15276.Ctx(_, _, _, __param): __param; }).radius * 24.0;
        var h: Float = cast((switch (arg0) { case __ClosureCtx_15276.Ctx(_, _, _, __param): __param; }).props.height, Float) * 24.0;
        var a: tool.Area = new tool.Area(w, h);
        a.setRelativePos((switch (arg0) { case __ClosureCtx_15276.Ctx(__param, _, _, _): __param; }), w * 0.5, 0.0);
    }

    @:generated public static function __anon_30124(arg0: __ClosureCtx_15279): Void {
        (switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).scytheThrow.playChargeSfx(null, null);
        var currentAction2: en.mob.boss.death.DeathAction = (switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).currentAction;
        var var111: AnimManager;
        if (currentAction2 == en.mob.boss.death.DeathAction.ScytheThrow) {
            var bossRushModifiers2: { var cdMul: Float; var enabled: Bool; var lockMul: Float; var soulsToSteal: Int; } = (switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).bossRushModifiers;
            if (!bossRushModifiers2.enabled) {
                var fx2: Fx;
                fx2 = (switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; })._level.fx;
                var sbFx2: HSpriteBatch;
                sbFx2 = (switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).sbFx;
                var var17: DynamicLoadAtlas;
                var17 = DynamicLoadAtlas.FxDeath;
                var var49: Float;
                var49 = (switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).cx + (switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).xr;
                var var56: Float;
                var56 = (switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).cy + (switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).yr;
                var dir2: Int;
                dir2 = (switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).dir;
                var castSpeed: Float;
                castSpeed = (switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).scytheThrow.getCastSpeed();
                var atkFx: HParticle;
                atkFx = fx2.playDynamicAtlasAnim(sbFx2, var17, "fxSytheSummoning", var49 * 24.0, var56 * 24.0, dir2, false, 90, cast 1, castSpeed);
                var play2: AnimManager;
                play2 = (switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).spr.get_anim().play("invocation_start", null, null);
                play2.play((switch (arg0) { case __ClosureCtx_15279.Ctx(_, __param): __param; }).chargeAnim, 1, true);
                if (!play2.destroyed && play2.stack.length > 0) {
                    play2.stack[play2.stack.length - 1].speed = cast((switch (arg0) { case __ClosureCtx_15279.Ctx(_, __param): __param; }).chargeAnimSpd, Float);
                }
                play2.play("lanceFaux_charge", 99999, true);
                if (!play2.destroyed && play2.stack.length > 0) {
                    play2.stack[play2.stack.length - 1].speed = cast((switch (arg0) { case __ClosureCtx_15279.Ctx(_, __param): __param; }).chargeAnimSpd, Float);
                }
                atkFx.onUpdate = function(inf: HParticle) {
        var scytheThrowChargeF: Float = (switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).scytheThrow.chargeF;
        if (!(0.0 < scytheThrowChargeF)) {
            inf.kill();
        }
    };
            } else {
                var111 = (switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).spr.get_anim().play((switch (arg0) { case __ClosureCtx_15279.Ctx(_, __param): __param; }).chargeAnim, null, null);
                if (!var111.destroyed && var111.stack.length > 0) {
                    var111.stack[var111.stack.length - 1].speed = cast((switch (arg0) { case __ClosureCtx_15279.Ctx(_, __param): __param; }).chargeAnimSpd, Float);
                }
                var111.play("lanceFaux_charge", 99999, true);
                if (!var111.destroyed && var111.stack.length > 0) {
                    var111.stack[var111.stack.length - 1].speed = cast((switch (arg0) { case __ClosureCtx_15279.Ctx(_, __param): __param; }).chargeAnimSpd, Float);
                }
                (switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).currentAction = en.mob.boss.death.DeathAction.ScytheThrow;
            }
        } else {
            var111 = (switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).spr.get_anim().play((switch (arg0) { case __ClosureCtx_15279.Ctx(_, __param): __param; }).chargeAnim, null, null);
            if (!var111.destroyed && var111.stack.length > 0) {
                var111.stack[var111.stack.length - 1].speed = cast((switch (arg0) { case __ClosureCtx_15279.Ctx(_, __param): __param; }).chargeAnimSpd, Float);
            }
            var111.play("lanceFaux_charge", 99999, true);
            if (!var111.destroyed && var111.stack.length > 0) {
                var111.stack[var111.stack.length - 1].speed = cast((switch (arg0) { case __ClosureCtx_15279.Ctx(_, __param): __param; }).chargeAnimSpd, Float);
            }
            (switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).currentAction = en.mob.boss.death.DeathAction.ScytheThrow;
        }
    }

    @:generated public static function __anon_30127(arg0: __ClosureCtx_15279, inf: Float): Void {
        (switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).scytheThrow.playReleaseSfx(null, null);
        var gameHero: en.Hero = (switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; })._level.game.hero;
        var dir2: Int = (switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).dir;
        var var37: Int = (dir2 == -1 ? (switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).arenaLeft.cx : (switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).arenaRight.cx);
        var var48: Float = (gameHero.cy + gameHero.yr) * 24.0 - gameHero.hei * 0.5;
        var fPoint: tool.FPoint = new tool.FPoint(var37 * 24, var48 - 24.0);
        var deathScythe: en.mob.boss.death.DeathScythe = new en.mob.boss.death.DeathScythe((switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; })._level, ((switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).cx + (switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).xr) * 24.0 + (switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).dir * 25, ((switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).cy + (switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).yr) * 24.0 - (switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).hei * 0.5 + 24.0, (switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }), fPoint, (switch (arg0) { case __ClosureCtx_15279.Ctx(_, __param): __param; }).power, (switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).speedMul);
        deathScythe.init();
        (switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).scythe = deathScythe;
        (switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).scythe.onHit = function(inf: Entity, e: tool.atk.AttackData) {
        if (Std.is(inf, en.Hero) && (e.hitResult == HitResult.Normal || e.hitResult == HitResult.Critical)) {
            var stealSoulCount: Int = (switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).getStealSoulCount();
            (switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).stealSoul(stealSoulCount);
        }
    };
        if ((switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).soulShot.isReady()) {
            (switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).lockAiS(0.3);
            var cd2: tool.Cooldown = (switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).cd;
            cd2._setF(748683264, 0.3 * (switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).cd.baseFps, false);
        } else {
            (switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).lockAiS(1.1);
            var cd3: tool.Cooldown = (switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).cd;
            cd3._setF(184549376, (switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).cd.baseFps, false);
            (switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).resetAffectResist();
        }
        (switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).scytheThrow.chargeMul = 1.0;
    }

    @:generated public static function __anon_30134(arg0: __ClosureCtx_15279): Void {
        (switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).soulBlast.playChargeSfx(null, null);
        var fxCharge: HParticle = (switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; })._level.fx.playDynamicAtlasAnim((switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).sbFx, DynamicLoadAtlas.FxDeath, "FXAtkExplosion", ((switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).cx + (switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).xr) * 24.0, ((switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).cy + (switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).yr) * 24.0, (switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).dir, false, 0, 1.0, cast((switch (arg0) { case __ClosureCtx_15279.Ctx(_, __param): __param; }).chargeAnimSpd, Float) * (switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).soulBlast.getCastSpeed());
        var play2: AnimManager = (switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).spr.get_anim().play((switch (arg0) { case __ClosureCtx_15279.Ctx(_, __param): __param; }).chargeAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast((switch (arg0) { case __ClosureCtx_15279.Ctx(_, __param): __param; }).chargeAnimSpd, Float);
        }
        play2.play("explosion_charge", 99999, true);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast((switch (arg0) { case __ClosureCtx_15279.Ctx(_, __param): __param; }).chargeAnimSpd, Float);
        }
        fxCharge.set_lifeS((switch (arg0) { case __ClosureCtx_15279.Ctx(_, __param): __param; }).charge - (switch (arg0) { case __ClosureCtx_15279.Ctx(_, __param): __param; }).hitFrame / 60.0);
        fxCharge.onUpdate = function(inf: HParticle) {
        var soulBlastChargeF: Float = (switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).soulBlast.chargeF;
        if (!(0.0 < soulBlastChargeF)) {
            inf.kill();
        }
    };
    }

    @:generated public static function __anon_30150(preshotFxOffsetX: __ClosureCtx_15290, preshotFxOffsetY: HParticle): Void {
        var chargeF2: Float = (switch (preshotFxOffsetX) { case __ClosureCtx_15290.Ctx(_, _, __param, _): __param; }).chargeF;
        if (!(0.0 < chargeF2)) {
            preshotFxOffsetY.kill();
            return;
        }
        preshotFxOffsetY.x = ((switch (preshotFxOffsetX) { case __ClosureCtx_15290.Ctx(_, _, _, __param): __param; }).cx + (switch (preshotFxOffsetX) { case __ClosureCtx_15290.Ctx(_, _, _, __param): __param; }).xr) * 24.0 + (switch (preshotFxOffsetX) { case __ClosureCtx_15290.Ctx(_, _, _, __param): __param; }).dir * (switch (preshotFxOffsetX) { case __ClosureCtx_15290.Ctx(__param, _, _, _): __param; });
        preshotFxOffsetY.y = (switch (preshotFxOffsetX) { case __ClosureCtx_15290.Ctx(_, _, _, __param): __param; }).groundY + (switch (preshotFxOffsetX) { case __ClosureCtx_15290.Ctx(_, __param, _, _): __param; });
    }

    @:generated public static function __anon_30151(preshotFxOffsetX: __ClosureCtx_15292, preshotFxOffsetY: HParticle): Void {
        var chargeF2: Float = (switch (preshotFxOffsetX) { case __ClosureCtx_15292.Ctx(_, _, __param, _, _): __param; }).chargeF;
        if (!(0.0 < chargeF2)) {
            preshotFxOffsetY.kill();
            return;
        }
        preshotFxOffsetY.x = (switch (preshotFxOffsetX) { case __ClosureCtx_15292.Ctx(_, _, _, __param, _): __param; }).x + (switch (preshotFxOffsetX) { case __ClosureCtx_15292.Ctx(_, _, _, _, __param): __param; }).dir * (switch (preshotFxOffsetX) { case __ClosureCtx_15292.Ctx(__param, _, _, _, _): __param; }) * 1.5;
        preshotFxOffsetY.y = (switch (preshotFxOffsetX) { case __ClosureCtx_15292.Ctx(_, _, _, _, __param): __param; }).groundY + (switch (preshotFxOffsetX) { case __ClosureCtx_15292.Ctx(_, __param, _, _, _): __param; });
    }

    @:generated public static function __anon_30152(preshotFxOffsetX: __ClosureCtx_15294, preshotFxOffsetY: HParticle): Void {
        var chargeF2: Float = (switch (preshotFxOffsetX) { case __ClosureCtx_15294.Ctx(_, _, __param, _, _): __param; }).chargeF;
        if (!(0.0 < chargeF2)) {
            preshotFxOffsetY.kill();
            return;
        }
        preshotFxOffsetY.x = (switch (preshotFxOffsetX) { case __ClosureCtx_15294.Ctx(_, _, _, _, __param): __param; }).x + (switch (preshotFxOffsetX) { case __ClosureCtx_15294.Ctx(_, _, _, __param, _): __param; }).dir * (switch (preshotFxOffsetX) { case __ClosureCtx_15294.Ctx(__param, _, _, _, _): __param; }) * 1.5;
        preshotFxOffsetY.y = (switch (preshotFxOffsetX) { case __ClosureCtx_15294.Ctx(_, _, _, __param, _): __param; }).groundY + (switch (preshotFxOffsetX) { case __ClosureCtx_15294.Ctx(_, __param, _, _, _): __param; });
    }

    @:generated public static function __anon_30162(arg0: __ClosureCtx_15302): Void {
        (switch (arg0) { case __ClosureCtx_15302.Ctx(__param, _): __param; }).get_mvFly().onTargetReached = function() {
        (switch (arg0) { case __ClosureCtx_15302.Ctx(_, __param): __param; }).cm.signal("targetReached");
        var cd2: tool.Cooldown = (switch (arg0) { case __ClosureCtx_15302.Ctx(__param, _): __param; }).cd;
        cd2._unsetK(1598029824);
    };
    }

    @:generated public static function __anon_30166(): Void {
    }

    @:generated public static function __anon_30167(): Void {
    }

    @:generated public static function __anon_30174(arg0: Viewport, var1: Dynamic): Void {
        arg0.set_zoom(cast(var1, Float));
    }

    @:generated public static function __anon_30175(): Void {
    }

    @:generated public static function __anon_30177(): Void {
    }

    @:generated public static function __anon_30183(): Void {
    }
}
