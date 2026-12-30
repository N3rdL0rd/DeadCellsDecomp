// This file has been completely decompiled.
package en.mob;

import achievements.EAchievement;
import tool.skill.OldSkill;
import level.LevelMap;
import level.Platform;
import libs.data.GetText;
import libs.heaps.HParticle;
import libs.heaps.ImageExtender;
import libs.heaps.SpriteBatchGroup;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;

enum __ClosureCtx_13829 {
    Ctx(arg0: en.mob.S_LilStaphy, arg1: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; });
}

class S_LilStaphy extends en.pet.PetMob {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.S_LilStaphy);
    public static var __eclids: Array<Int> = [8645, 35936, 32068, 38538];

    public var tJumpTarget: Entity;
    public var paws: Array<en.mob.AnimatedPaw>;
    public var attackFxSpriteBatchGroup: SpriteBatchGroup;
    public var t: Float;
    public var superbite1: OldSkill;
    public var superbite2: OldSkill;
    public var superbite1Area: tool.Area;
    public var superbite2Area: tool.Area;
    public var superbite: Bool;
    public var wasGrouwnUpBefore: Bool;
    public var bodyAnimatedY: Bool;
    public var animPositionY: Float;
    public var bodyChargePositionY: Float;
    public var bodyEndPositionY: Float;
    public var grownUpHeight: Float;
    public var winkingCD: Float;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int, parent: Entity, item: tool.InventItem, maxDuplicates: Int = 0) {
        this.winkingCD = 2.0;
        super(lvl, x, y, "S_LilStaphy", dmgTier, lifeTier, parent, item, maxDuplicates);
        this.hei = 21.6;
        this.grownUpHeight = 42.0;
        this.radius = 9.600000000000001;
        super.set_team(this._level.teamHero);
        this.t = 0.0;
        super.setAffectS(5, 99999.0);
        var au = this._level.lAudio;
        var loader = hxd.Res.get_loader();
        au.playEventOn((cast loader.loadCache("sfx/active/active_staphy_use.wav", hxd.res.Sound) : hxd.res.Sound), this, null, null, null);
        this.pawGroundOffset = 6;
        this.superbite = false;
        this.canBePet = true;
    }

    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int, parent: Entity, item: tool.InventItem, maxDuplicates: Int = 0): en.mob.S_LilStaphy {
        var e: en.mob.S_LilStaphy = new en.mob.S_LilStaphy(lvl, x, y, dmgTier, lifeTier, parent, item, maxDuplicates);
        e.init();
        return e;
    }

    public function get_mainItem(): tool.InventItem {
        return this._level.game.hero.inventory.getByPermanentId(this.item.permanentId);
    }

    public function get_evoCounterItem(): tool.InventItem {
        return this._level.game.hero.inventory.findItemKindOrTransformed("LilStaphyEvoDummy", null);
    }

    public function get_isGrownUp(): Bool {
        if (this.get_evoCounterItem() != null && this.get_mainItem() != null) {
            var rawItemLevel: Int = this.get_evoCounterItem().getRawItemLevel();
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            var var15: String;
            var var18: Bool;
            if (!(rawItemLevel >= cast(this._infos.props.bloodGauge, Float))) {
                switch (this.get_mainItem().kind) {
                    case Weapon(enumParam56):
                        var15 = enumParam56;
                    case Active(enumParam57):
                        var15 = enumParam57;
                    case Talisman(enumParam58):
                        var15 = enumParam58;
                    case BagItem(enumParam59):
                        var15 = enumParam59;
                    case __D_Passive:
                        var15 = null;
                    case Consumable(enumParam60):
                        var15 = enumParam60;
                    case PreciousLoot(enumParam61):
                        var15 = enumParam61;
                    case Meta(enumParam62):
                        var15 = enumParam62;
                    case Perk(enumParam63):
                        var15 = enumParam63;
                    case Skin(enumParam64):
                        var15 = enumParam64;
                    case Head(enumParam65):
                        var15 = enumParam65;
                    case Aspect(enumParam66):
                        var15 = enumParam66;
                    case BossRushStatueUnlock(enumParam67):
                        var15 = enumParam67;
                }
                var18 = var15 == "SpawnAdultLilStaphy";
            } else {
                var18 = true;
            }
            if (!var18) {
                switch (this.get_mainItem().kind) {
                    case Weapon(enumParam68):
                        var15 = enumParam68;
                    case Active(enumParam69):
                        var15 = enumParam69;
                    case Talisman(enumParam70):
                        var15 = enumParam70;
                    case BagItem(enumParam71):
                        var15 = enumParam71;
                    case __D_Passive:
                        var15 = null;
                    case Consumable(enumParam72):
                        var15 = enumParam72;
                    case PreciousLoot(enumParam73):
                        var15 = enumParam73;
                    case Meta(enumParam74):
                        var15 = enumParam74;
                    case Perk(enumParam75):
                        var15 = enumParam75;
                    case Skin(enumParam76):
                        var15 = enumParam76;
                    case Head(enumParam77):
                        var15 = enumParam77;
                    case Aspect(enumParam78):
                        var15 = enumParam78;
                    case BossRushStatueUnlock(enumParam79):
                        var15 = enumParam79;
                }
                return var15 == "AdultLilStaphyStab";
            }
            return true;
        }
        return false;
    }

    public override function get_targetSprPosX(): Float {
        return super.get_headX();
    }

    public override function get_targetSprPosY(): Float {
        if (this.bodyAnimatedY) {
            return this.animPositionY;
        }
        if (this.cd != null && this.cd.fastCheck.exists(471859200)) {
            var headY: Float = super.get_headY();
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            var propsBounceMagnitude: Null<Float> = this._infos.props.bounceMagnitude;
            var t2: Float = this.t;
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            return headY + cast(propsBounceMagnitude, Float) * Math.cos(t2 * cast(this._infos.props.bounceFrequence, Float) * 3.0);
        }
        if (super.hasSkillCharging() || super.aiLocked()) {
            return super.get_headY();
        }
        var headY2: Float;
        headY2 = super.get_headY();
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        var propsBounceMagnitude2: Null<Float> = this._infos.props.bounceMagnitude;
        var t3: Float = this.t;
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        return headY2 + cast(propsBounceMagnitude2, Float) * Math.cos(t3 * cast(this._infos.props.bounceFrequence, Float));
    }

    public override function getDepopSound(): hxd.res.Sound {
        return (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/enm/enm_sidekick_worm_die.wav", hxd.res.Sound); }) : hxd.res.Sound);
    }

    public override function getUseSound(): hxd.res.Sound {
        return (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/active/active_staphy_use.wav", hxd.res.Sound); }) : hxd.res.Sound);
    }

    public override function init(): Void {
        super.init();
        if (this.get_evoCounterItem() == null) {
            this._level.game.hero.inventory.add(tool.InventItem.fromItem("LilStaphyEvoDummy", 0));
        }
        this.grownUpHeight = 42.0;
        this.wasGrouwnUpBefore = this.get_isGrownUp();
        var var26: Float = (this.get_isGrownUp() ? this.grownUpHeight : this.hei);
        this.hei = var26;
        this.initPaws(this.get_isGrownUp());
        var audioTmp1 = this._level.lAudio;
        var loaderTmp1 = hxd.Res.get_loader();
        audioTmp1.playEventAt((cast loaderTmp1.loadCache("sfx/active/active_staphy_summon.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
    }

    public function initPaws(withClaw: Bool): Void {
        var var2: Int = (this.get_isGrownUp() ? 8 : 4);
        var var5: Array<en.mob.AnimatedPaw> = ([] : Array<en.mob.AnimatedPaw>);
        if (var2 > 0) {
            var5[var2 - 1] = cast null;
        }
        this.paws = var5;
        var angRange: Float = Math.PI;
        var stepAng: Float = angRange / ((this.get_isGrownUp() ? 8 : 4) + 1);
        var offset: Float = (Math.PI - angRange) / 2.0;
        for (i in 0...((this.get_isGrownUp() ? 8 : 4))) {
            this.paws[i] = new en.mob.AnimatedPaw(this, Assets.lib.get("atlas/staphy.atlas"), ImageExtender.toNormalMap((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/staphy_n.png", hxd.res.Image); }) : hxd.res.Image)));
            this.paws[i].set_segmentLength((this.get_isGrownUp() ? 12 : 8));
            var mode: en.mob.PawMode = en.mob.PawMode.Ground;
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            var fixedCD: Float = cast(this._infos.props.fixedCD, Float);
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            var startingCD: Float = i * (fixedCD + cast(this._infos.props.moveCD, Float)) / ((this.get_isGrownUp() ? 8 : 4));
            this.paws[i].init(this._level, (this.get_isGrownUp() ? 6 : 4), (this.get_isGrownUp() ? 4 : 2), mode, startingCD, stepAng * i + stepAng + offset);
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            this.paws[i].moveCD = cast(this._infos.props.moveCD, Float) * (this.get_isGrownUp() ? 2 : 1);
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            this.paws[i].fixedCD = cast(this._infos.props.fixedCD, Float);
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            this.paws[i].yStepOffset = cast(this._infos.props.yStepOffset, Float);
            this.paws[i].set_hasClaw(withClaw);
        }
        this._level.scroller.over(this.spr);
    }

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/staphy.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/staphy_n.png", hxd.res.Image) : hxd.res.Image)));
        var anim: AnimManager = this.spr.get_anim();
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        anim.registerStateAnim("staphy_2_idleA", 1, this._infos.props.idleAnimSpeed, () -> this.get_isGrownUp());
        var anim2: AnimManager = this.spr.get_anim();
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        anim2.registerStateAnim("staphy_1_idleA", 0, this._infos.props.idleAnimSpeed, null);
        this.attackFxSpriteBatchGroup = new SpriteBatchGroup([Assets.fxWeapon], this.spr);
        this.attackFxSpriteBatchGroup.setBlendMode(h2d.BlendMode.Add);
        this.attackFxSpriteBatchGroup.setHasRotationScale(true);
    }

    public override function dispose(): Void {
        super.dispose();
        var pawsLength: Int = this.paws.length;
        for (i in 0...pawsLength) {
            if (this.paws[i] != null) {
                this.paws[i].dispose();
            }
            this.paws[i] = null;
        }
    }

    public override function getJumpingSpot(): { var x: Int; var y: Int; } {
        if (Std.is(this.tJumpTarget, en.Mob)) {
            return { x: this.tJumpTarget.cx, y: this.tJumpTarget.cy };
        }
        if (this.tJumpTarget.get_pf() != null) {
            var var10: Array<{ var x: Int; var y: Int; }> = ([] : Array<{ var x: Int; var y: Int; }>);
            for (var16 in this.tJumpTarget.get_pf().getPoints()) {
                var10.push({ x: var16.cx, y: var16.cy });
            }
            var dh: tool.DecisionHelper<{ var x: Int; var y: Int; }> = new tool.DecisionHelper<{ var x: Int; var y: Int; }>(var10);
            dh.keepOnly(function(p) return Math.abs(this.tJumpTarget.cx - p.x) <= cast(this.teleJumpInf.props.range, Int));
            dh.score(function(p) {
                var viewport2: Viewport = this._level.viewport;
                var padding: Int = cast 100;
                var var92: Float = p.x * 24 - viewport2.x;
                var var31: Bool;
                if ((var92 < 0.0 ? -var92 : var92) <= ((viewport2.wid >> 1) + padding : Float)) {
                    var var104: Float = p.y * 24 - viewport2.y;
                    var31 = (var104 < 0.0 ? -var104 : var104) <= ((viewport2.hei >> 1) + padding : Float);
                } else {
                    var31 = false;
                }
                return var31 ? 2.0 : 0.0;
            });
            dh.score(function(p) return Math.random());
            return cast dh.getBest();
        }
        return null;
    }

    public override function initSkills(): Void {
        super.initSkills();
        this.teleJump.dynOnChargeStart = function() {
            var var7: Float;
            var var24: Float;
            var var31: Float;
            var var44: Float;
            if(this.tJumpTarget==null || !(this.tJumpTarget.life>0)) {this.teleJump.interrupt(); return;}
            var arg0TJumpTarget: Entity = this.tJumpTarget;
            if (arg0TJumpTarget == null) {
                var7 = 99999.0;
            } else {
                if (arg0TJumpTarget == null) {
                    var24 = 99999.0;
                } else {
                    var scale=0.020833333333333332;
                    var var31 = this.cx + this.xr - (arg0TJumpTarget.cx + arg0TJumpTarget.xr);
                    var var44 = this.cy + this.yr - scale * this.hei - (arg0TJumpTarget.cy + arg0TJumpTarget.yr - scale * arg0TJumpTarget.hei);
                    var24 = var31 * var31 + var44 * var44;
                }
                var7 = Math.sqrt(var24);
            }
            if (this.teleJumpInf.radius < var7) {
                this.tpTo(this.tJumpTarget);
                this.teleJump.interrupt();
                return;
            }
            this.teleJump.playChargeSfx(null, null);
            this.teleJump.jumpData.jumpRatio = -1.0;
            this.teleJump.defaultOnChargeStart();
        };
        this.teleJump.chargeAnimSequence = function() {
            var var10: (Void -> Float);
            var var12: ((Float) -> Void);
            this.bodyChargePositionY = this.get_headY() + this.hei * 0.75;
            var cd: Float = this.teleJumpInf.charge;
            this.animPositionY = this.get_headY();
            var arg0Tw: Tweenie = this.tw;
            var _tween: Tween = arg0Tw.create_(function(): Dynamic { return this.animPositionY; }, function(_setV: Dynamic): Void { this.animPositionY = cast(_setV, Float); }, null, this.bodyChargePositionY, TType.TBurnOut, cd * 1000.0);
            this.bodyAnimatedY = true;
        };
        this.teleJump.dynOnExecute = function(ratio: Float) {
            var var5: Float;
            var var44: Float;
            var var50: Float;
            var var63: Float;
            var var18: (Void -> Float);
            var var20: ((Float) -> Void);
            var cdInst: tool.Cooldown.CdInst;
            var arg0TJumpTarget: Entity = this.tJumpTarget;
            if (arg0TJumpTarget == null) {
                var5 = 99999.0;
            } else {
                if (arg0TJumpTarget == null) {
                    var44 = 99999.0;
                } else {
                    var scale=0.020833333333333332;
                    var var50 = this.cx + this.xr - (arg0TJumpTarget.cx + arg0TJumpTarget.xr);
                    var var63 = this.cy + this.yr - scale * this.hei - (arg0TJumpTarget.cy + arg0TJumpTarget.yr - scale * arg0TJumpTarget.hei);
                    var44 = var50 * var50 + var63 * var63;
                }
                var5 = Math.sqrt(var44);
            }
            if (this.teleJumpInf.radius < var5) {
                this.tpTo(this.tJumpTarget);
            }
            this.bodyEndPositionY = this.get_headY();
            var arg0Tw: Tweenie = this.tw;
            var _tween: Tween = arg0Tw.create_(function(): Dynamic { return this.animPositionY; }, function(_setV: Dynamic): Void { this.animPositionY = cast(_setV, Float); }, null, this.bodyEndPositionY, TType.TElasticStart, 100.0);
            var tweenie: Tween = _tween;
            _tween.onEnd = function():Void {this.bodyAnimatedY = false;};
            var pt: { var x: Int; var y: Int; } = this.getJumpingSpot();
            if (pt != null) {
                this.teleJump.defaultOnExecute(ratio);
                if (this._infos == null) {
                    this._infos = Data.mob.byId.get(this.type);
                }
                var flesh12: Int = cast(this._infos.flesh1, Int);
                var arg0Cd: tool.Cooldown = this.cd;
                var var82: Float = Math.ffloor(99999.0 * this.cd.baseFps * 1000.0) / 1000.0;
                var get2: tool.Cooldown.CdInst = arg0Cd.fastCheck.get(377487360);
                if (get2 == null || !(var82 < get2.frames)) {
                    if (var82 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            arg0Cd.cdList.remove(get2);
                            get2.frames = 0.0;
                            arg0Cd.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var82;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(377487360, var82);
                            arg0Cd.fastCheck.set(377487360, cdInst);
                            arg0Cd.cdList.push(cdInst);
                        }
                    }
                }
                var arg0Cd2: tool.Cooldown = this.cd;
                arg0Cd2._unsetK(494927872);
                var pet:en.pet.PetMob = this;
                this.tailUpdate = () -> {
                    if(!pet.cd.fastCheck.exists(377487360) || pet.cd.fastCheck.exists(494927872))return;
                    var fx2: Fx = pet._level.fx;
                    var var25: Float = 0.1 + 0.9 * pet.cd._getRatio(377487360);
                    fx2.tailLine(pet, flesh12, var25, 0.5, null);
                    return;
                };
                this.setPawsForJumping();
            } else {
                this.teleJump.interrupt();
                this.teleJump.resetCoolDown();
            }
        };
        this.teleJump.dynOnInterrupt = function(r: Float) {
            this.bodyAnimatedY = false;
            this.tJumpTarget = null;
        };
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("superBite1");
        this.superbite1Area = new tool.Area(24.0 * inf.radius, null);
        this.superbite1Area.setRelativePos(this, 0.0, -this.hei / 2.0);
        this.superbite1 = super.createOldSkill("superBite1", null);
        this.superbite1.useMobSkillInfos(inf, 1.0);
        this.superbite1.dynOnChargeStart = function(): Void { this.superbite1.playChargeSfx(null, null); };
        this.superbite1.dynOnAttackAnim = () -> {
            var play2: AnimManager = this.spr.get_anim().play(inf.execAnim, null, null);
            if (!play2.destroyed && play2.stack.length > 0) {
                play2.stack[play2.stack.length - 1].speed = cast(inf.execAnimSpd, Float);
            }
            this.superbite1.playReleaseSfx(null, null);
            return;
        };
        this.superbite1.dynOnExecute = function(__lam0: Float): Void {
            this.playCustomAnimFx("fxStaphy_1_atkB", inf);
            var opponent: tool.Team.TeamIterator;
            if (this._team == null) {
                opponent = null;
            } else {
                var var64: tool.Team = this._team;
                opponent = var64.opponentsIterator.reset(var64);
            }
            var atk: tool.atk.AttackData;
            while (opponent.hasNext()) {
                var opponent1: Entity;
                opponent1 = opponent.next();
                var var67: en.mob.S_LilStaphy = this;
                var superbite1Area2: tool.Area = var67.superbite1Area;
                var var19: Float;
                var var69: Bool;
                if(opponent1.life<=0 || opponent1.destroyed) var69=false; else {
                    if (opponent1.useRectHitbox) {
                        if (superbite1Area2.isCircle) {
                            var rpHit0Var17: Float;
                            if (superbite1Area2.relativeTo == null) {
                                rpHit0Var17 = superbite1Area2.x;
                            } else {
                                var rpHit0Relativeto2: Entity;
                                rpHit0Relativeto2 = superbite1Area2.relativeTo;
                                rpHit0Var17 = (rpHit0Relativeto2.cx + rpHit0Relativeto2.xr) * 24.0 + superbite1Area2.x * superbite1Area2.relativeTo.dir;
                            }
                            var rpHit0Var22: Bool;
                            if (rpHit0Var17 >= (opponent1.cx + opponent1.xr) * 24.0 - opponent1.radius - superbite1Area2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                var rpHit0Var64: Float;
                                if (superbite1Area2.relativeTo == null) {
                                    rpHit0Var64 = superbite1Area2.x;
                                } else {
                                    var rpHit0Relativeto3: Entity;
                                    rpHit0Relativeto3 = superbite1Area2.relativeTo;
                                    rpHit0Var64 = (rpHit0Relativeto3.cx + rpHit0Relativeto3.xr) * 24.0 + superbite1Area2.x * superbite1Area2.relativeTo.dir;
                                }
                                rpHit0Var22 = rpHit0Var64 < (opponent1.cx + opponent1.xr) * 24.0 + opponent1.radius + superbite1Area2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                rpHit0Var22 = false;
                            }
                            var rpHit0Var26: Bool;
                            if (rpHit0Var22) {
                                var rpHit0Var95: Float;
                                if (superbite1Area2.relativeTo == null) {
                                    rpHit0Var95 = superbite1Area2.y;
                                } else {
                                    if (superbite1Area2.relativeTo.affects[0].length > 0) {
                                        var rpHit0Relativeto4: Entity;
                                        rpHit0Relativeto4 = superbite1Area2.relativeTo;
                                        rpHit0Var95 = (rpHit0Relativeto4.cy + rpHit0Relativeto4.yr) * 24.0 - superbite1Area2.relativeTo.hei * 0.5 + superbite1Area2.y;
                                    } else {
                                        var rpHit0Relativeto5: Entity;
                                        rpHit0Relativeto5 = superbite1Area2.relativeTo;
                                        rpHit0Var95 = (rpHit0Relativeto5.cy + rpHit0Relativeto5.yr) * 24.0 - rpHit0Relativeto5.hei * 0.5 + superbite1Area2.y;
                                    }
                                }
                                rpHit0Var26 = rpHit0Var95 >= (opponent1.cy + opponent1.yr) * 24.0 - opponent1.hei * 0.5 - opponent1.hei * 0.5 - superbite1Area2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                rpHit0Var26 = false;
                            }
                            if (rpHit0Var26) {
                                var rpHit0Var153: Float;
                                if (superbite1Area2.relativeTo == null) {
                                    rpHit0Var153 = superbite1Area2.y;
                                } else {
                                    if (superbite1Area2.relativeTo.affects[0].length > 0) {
                                        var rpHit0Relativeto6: Entity;
                                        rpHit0Relativeto6 = superbite1Area2.relativeTo;
                                        rpHit0Var153 = (rpHit0Relativeto6.cy + rpHit0Relativeto6.yr) * 24.0 - superbite1Area2.relativeTo.hei * 0.5 + superbite1Area2.y;
                                    } else {
                                        var rpHit0Relativeto7: Entity;
                                        rpHit0Relativeto7 = superbite1Area2.relativeTo;
                                        rpHit0Var153 = (rpHit0Relativeto7.cy + rpHit0Relativeto7.yr) * 24.0 - rpHit0Relativeto7.hei * 0.5 + superbite1Area2.y;
                                    }
                                }
                                var69 = rpHit0Var153 < (opponent1.cy + opponent1.yr) * 24.0 - opponent1.hei * 0.5 + opponent1.hei * 0.5 + superbite1Area2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var69 = false;
                            }
                        } else {
                            var rpHit0Var215: Float;
                            if (superbite1Area2.relativeTo == null) {
                                rpHit0Var215 = superbite1Area2.x;
                            } else {
                                var rpHit0Relativeto8: Entity;
                                rpHit0Relativeto8 = superbite1Area2.relativeTo;
                                rpHit0Var215 = (rpHit0Relativeto8.cx + rpHit0Relativeto8.xr) * 24.0 + superbite1Area2.x * superbite1Area2.relativeTo.dir;
                            }
                            var rpHit0Var266: Bool;
                            if (rpHit0Var215 >= (opponent1.cx + opponent1.xr) * 24.0 - opponent1.radius - superbite1Area2.widPx * 0.5) {
                                var rpHit0Var241: Float;
                                if (superbite1Area2.relativeTo == null) {
                                    rpHit0Var241 = superbite1Area2.x;
                                } else {
                                    var rpHit0Relativeto9: Entity;
                                    rpHit0Relativeto9 = superbite1Area2.relativeTo;
                                    rpHit0Var241 = (rpHit0Relativeto9.cx + rpHit0Relativeto9.xr) * 24.0 + superbite1Area2.x * superbite1Area2.relativeTo.dir;
                                }
                                rpHit0Var266 = rpHit0Var241 < (opponent1.cx + opponent1.xr) * 24.0 + opponent1.radius + superbite1Area2.widPx * 0.5;
                            } else {
                                rpHit0Var266 = false;
                            }
                            var rpHit0Var321: Bool;
                            if (rpHit0Var266) {
                                var rpHit0Var268: Float;
                                if (superbite1Area2.relativeTo == null) {
                                    rpHit0Var268 = superbite1Area2.y;
                                } else {
                                    if (superbite1Area2.relativeTo.affects[0].length > 0) {
                                        var rpHit0Relativeto10: Entity;
                                        rpHit0Relativeto10 = superbite1Area2.relativeTo;
                                        rpHit0Var268 = (rpHit0Relativeto10.cy + rpHit0Relativeto10.yr) * 24.0 - superbite1Area2.relativeTo.hei * 0.5 + superbite1Area2.y;
                                    } else {
                                        var rpHit0Relativeto11: Entity;
                                        rpHit0Relativeto11 = superbite1Area2.relativeTo;
                                        rpHit0Var268 = (rpHit0Relativeto11.cy + rpHit0Relativeto11.yr) * 24.0 - rpHit0Relativeto11.hei * 0.5 + superbite1Area2.y;
                                    }
                                }
                                rpHit0Var321 = rpHit0Var268 >= (opponent1.cy + opponent1.yr) * 24.0 - opponent1.hei * 0.5 - opponent1.hei * 0.5 - superbite1Area2.heiPx * 0.5;
                            } else {
                                rpHit0Var321 = false;
                            }
                            if (rpHit0Var321) {
                                var rpHit0Var323: Float;
                                if (superbite1Area2.relativeTo == null) {
                                    rpHit0Var323 = superbite1Area2.y;
                                } else {
                                    if (superbite1Area2.relativeTo.affects[0].length > 0) {
                                        var rpHit0Relativeto12: Entity;
                                        rpHit0Relativeto12 = superbite1Area2.relativeTo;
                                        rpHit0Var323 = (rpHit0Relativeto12.cy + rpHit0Relativeto12.yr) * 24.0 - superbite1Area2.relativeTo.hei * 0.5 + superbite1Area2.y;
                                    } else {
                                        var rpHit0Relativeto13: Entity;
                                        rpHit0Relativeto13 = superbite1Area2.relativeTo;
                                        rpHit0Var323 = (rpHit0Relativeto13.cy + rpHit0Relativeto13.yr) * 24.0 - rpHit0Relativeto13.hei * 0.5 + superbite1Area2.y;
                                    }
                                }
                                var69 = rpHit0Var323 < (opponent1.cy + opponent1.yr) * 24.0 - opponent1.hei * 0.5 + opponent1.hei * 0.5 + superbite1Area2.heiPx * 0.5;
                            } else {
                                var69 = false;
                            }
                        }
                    } else {
                        if (superbite1Area2.isCircle) {
                            var rpHit0Var16: Float;
                            if (superbite1Area2.relativeTo == null) {
                                rpHit0Var16 = superbite1Area2.x;
                            } else {
                                var rpHit0Relativeto14: Entity;
                                rpHit0Relativeto14 = superbite1Area2.relativeTo;
                                rpHit0Var16 = (rpHit0Relativeto14.cx + rpHit0Relativeto14.xr) * 24.0 + superbite1Area2.x * superbite1Area2.relativeTo.dir;
                            }
                            var rpHit0Var396: Float;
                            if (superbite1Area2.relativeTo == null) {
                                rpHit0Var396 = superbite1Area2.y;
                            } else {
                                if (superbite1Area2.relativeTo.affects[0].length > 0) {
                                    var rpHit0Relativeto15: Entity;
                                    rpHit0Relativeto15 = superbite1Area2.relativeTo;
                                    rpHit0Var396 = (rpHit0Relativeto15.cy + rpHit0Relativeto15.yr) * 24.0 - superbite1Area2.relativeTo.hei * 0.5 + superbite1Area2.y;
                                } else {
                                    var rpHit0Relativeto16: Entity;
                                    rpHit0Relativeto16 = superbite1Area2.relativeTo;
                                    rpHit0Var396 = (rpHit0Relativeto16.cy + rpHit0Relativeto16.yr) * 24.0 - rpHit0Relativeto16.hei * 0.5 + superbite1Area2.y;
                                }
                            }
                            var rpHit0Var438: Float;
                            rpHit0Var438 = (opponent1.cx + opponent1.xr) * 24.0;
                            var rpHit0Var448: Float;
                            rpHit0Var448 = (opponent1.cy + opponent1.yr) * 24.0 - opponent1.hei * 0.5;
                            var69 = (rpHit0Var16 - rpHit0Var438) * (rpHit0Var16 - rpHit0Var438) + (rpHit0Var396 - rpHit0Var448) * (rpHit0Var396 - rpHit0Var448) <= (superbite1Area2.widPx / 24.0 * 24.0 * 0.5 + opponent1.radius) * (superbite1Area2.widPx / 24.0 * 24.0 * 0.5 + opponent1.radius);
                        } else {
                            var rpHit0Var476: Float;
                            if (superbite1Area2.relativeTo == null) {
                                rpHit0Var476 = superbite1Area2.x;
                            } else {
                                var rpHit0Relativeto17: Entity;
                                rpHit0Relativeto17 = superbite1Area2.relativeTo;
                                rpHit0Var476 = (rpHit0Relativeto17.cx + rpHit0Relativeto17.xr) * 24.0 + superbite1Area2.x * superbite1Area2.relativeTo.dir;
                            }
                            var rpHit0Var534: Bool;
                            if ((opponent1.cx + opponent1.xr) * 24.0 >= rpHit0Var476 - superbite1Area2.widPx * 0.5 - opponent1.radius * 0.75) {
                                var rpHit0Var506: Float;
                                if (superbite1Area2.relativeTo == null) {
                                    rpHit0Var506 = superbite1Area2.x;
                                } else {
                                    var rpHit0Relativeto18: Entity;
                                    rpHit0Relativeto18 = superbite1Area2.relativeTo;
                                    rpHit0Var506 = (rpHit0Relativeto18.cx + rpHit0Relativeto18.xr) * 24.0 + superbite1Area2.x * superbite1Area2.relativeTo.dir;
                                }
                                rpHit0Var534 = (opponent1.cx + opponent1.xr) * 24.0 < rpHit0Var506 + superbite1Area2.widPx * 0.5 + opponent1.radius * 0.75;
                            } else {
                                rpHit0Var534 = false;
                            }
                            var rpHit0Var592: Bool;
                            if (rpHit0Var534) {
                                var rpHit0Var537: Float;
                                if (superbite1Area2.relativeTo == null) {
                                    rpHit0Var537 = superbite1Area2.y;
                                } else {
                                    if (superbite1Area2.relativeTo.affects[0].length > 0) {
                                        var rpHit0Relativeto19: Entity;
                                        rpHit0Relativeto19 = superbite1Area2.relativeTo;
                                        rpHit0Var537 = (rpHit0Relativeto19.cy + rpHit0Relativeto19.yr) * 24.0 - superbite1Area2.relativeTo.hei * 0.5 + superbite1Area2.y;
                                    } else {
                                        var rpHit0Relativeto20: Entity;
                                        rpHit0Relativeto20 = superbite1Area2.relativeTo;
                                        rpHit0Var537 = (rpHit0Relativeto20.cy + rpHit0Relativeto20.yr) * 24.0 - rpHit0Relativeto20.hei * 0.5 + superbite1Area2.y;
                                    }
                                }
                                rpHit0Var592 = (opponent1.cy + opponent1.yr) * 24.0 - opponent1.hei * 0.5 >= rpHit0Var537 - superbite1Area2.heiPx * 0.5 - opponent1.radius * 0.75;
                            } else {
                                rpHit0Var592 = false;
                            }
                            if (rpHit0Var592) {
                                var rpHit0Var595: Float;
                                if (superbite1Area2.relativeTo == null) {
                                    rpHit0Var595 = superbite1Area2.y;
                                } else {
                                    if (superbite1Area2.relativeTo.affects[0].length > 0) {
                                        var rpHit0Relativeto21: Entity;
                                        rpHit0Relativeto21 = superbite1Area2.relativeTo;
                                        rpHit0Var595 = (rpHit0Relativeto21.cy + rpHit0Relativeto21.yr) * 24.0 - superbite1Area2.relativeTo.hei * 0.5 + superbite1Area2.y;
                                    } else {
                                        var rpHit0Relativeto22: Entity;
                                        rpHit0Relativeto22 = superbite1Area2.relativeTo;
                                        rpHit0Var595 = (rpHit0Relativeto22.cy + rpHit0Relativeto22.yr) * 24.0 - rpHit0Relativeto22.hei * 0.5 + superbite1Area2.y;
                                    }
                                }
                                var69 = (opponent1.cy + opponent1.yr) * 24.0 - opponent1.hei * 0.5 < rpHit0Var595 + superbite1Area2.heiPx * 0.5 + opponent1.radius * 0.75;
                            } else {
                                var69 = false;
                            }
                        }
                    }
                }
                if (var69) {
                    var var561: en.mob.S_LilStaphy = this;
                    var item2: tool.InventItem = var561.item;
                    var var562: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = inf;
                    var power3: Dynamic = var562.power;
                    var var566: Float;
                    var trR0_var2: libs.Rand = null;
                    var trR0_var3: Bool = false;
                    if (power3 == null) {
                        var566 = 0.0;
                    } else {
                        var trR0_typeof2: Type.ValueType = Type.typeof(power3);
                        switch (trR0_typeof2) {
                            case TInt, TFloat:
                                var566 = cast(power3, Float);
                            case TBool:
                                var566 = (cast(power3, Bool) == true ? 1.0 : 0.0);
                            case TClass(Array):
                                var trR0_var15: Array<Float>;
                                trR0_var15 = power3;
                                if (trR0_var15.length == 1) {
                                    if (trR0_var3 || Cdb.NO_RANDOM) {
                                        var566 = trR0_var15[0];
                                    } else {
                                        var trR0_var41: Float = trR0_var15[0];
                                        var trR0_var19: Float;
                                        if (trR0_var2 == null) {
                                            trR0_var19 = 0.9 + Math.random() * 0.20000000000000007;
                                        } else {
                                            var trR0_var51: Float = (trR0_var2.seed * 16807.0) % 2147483647.0;
                                            trR0_var2.seed = trR0_var51;
                                            trR0_var19 = 0.9 + ((Std.int(trR0_var51) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                        }
                                        var trR0_var63: Float = trR0_var41 * trR0_var19;
                                        var566 = (Type.typeof(trR0_var15[0]) == Type.ValueType.TInt ? Std.int((trR0_var63 > 0.0 ? trR0_var63 + 0.5 : (trR0_var63 < 0.0 ? trR0_var63 - 0.5 : 0.0))) : trR0_var63);
                                    }
                                } else {
                                    if (trR0_var3) {
                                        var566 = (trR0_var15[0] + trR0_var15[1]) * 0.5;
                                    } else {
                                        if (trR0_var2 == null) {
                                            var trR0_var94: Float = trR0_var15[0];
                                            var trR0_var100: Float = trR0_var15[1];
                                            var566 = trR0_var94 + Math.random() * (trR0_var100 - trR0_var94);
                                        } else {
                                            var trR0_var110: Float = trR0_var15[0];
                                            var trR0_var118: Float = (trR0_var2.seed * 16807.0) % 2147483647.0;
                                            trR0_var2.seed = trR0_var118;
                                            var566 = trR0_var110 + ((Std.int(trR0_var118) & 1073741823) : Int) % 10007 / 10007.0 * (trR0_var15[1] - trR0_var110);
                                        }
                                    }
                                }
                            case TClass(String):
                                var566 = cast(Std.parseInt("0x" + (power3 == null ? null : Std.string(power3)).substr(1, 999)), Int);
                            default:
                                var566 = 0.0;
                        }
                    }
                    var var685: en.mob.S_LilStaphy = this;
                    atk = tool.atk.AttackUtils.createFromHeroItem(var685, item2, var566);
                    if (opponent1.affects[89].length > 0) {
                        atk.addTag(2);
                    }
                    tool.atk.AttackUtils.hit(atk, opponent1);
                    if (atk.isSuccess()) {
                        opponent1.setAffectS(89,cast(inf.props.duration, Float), Const.scaleHeroValueToTier(inf.props.dps,this.parent.getRelevantTierFor(this.item)),null);
                    }
                }
            }
            var var717: Bool;
            if (this._level != null) {
                var gen:Null<Int>=null;var loot:Null<Int>=null;var var52:Null<Int>=5;var meta:Null<Int>=null;var vis:Null<Int>=null;
                var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = this._level.map.infos.flagsProps;
                if (gen != null) {
                    var717 = infosFlagsProps.genFlags & 1 << cast(gen, Int) != 0;
                } else {
                    if (loot != null) {
                        var717 = infosFlagsProps.lootFlags & 1 << cast(loot, Int) != 0;
                    } else {
                        if (var52 != null) {
                            var717 = infosFlagsProps.gameplayFlags & 1 << cast(var52, Int) != 0;
                        } else {
                            if (meta != null) {
                                var717 = infosFlagsProps.metaFlags & 1 << cast(meta, Int) != 0;
                            } else {
                                if(vis != null) var717 = infosFlagsProps.visualFlags & 1 << cast(vis, Int) != 0; else var717=true;
                            }
                        }
                    }
                }
            } else {
                var717 = false;
            }
            if (var717) {
                for (entity in this._level.listCurrentQuadElements) {
                    var var750: en.mob.S_LilStaphy;
                    var750 = this;
                    var superbite1Area3: tool.Area;
                    superbite1Area3 = var750.superbite1Area;
                    var var756: Bool;
                    if(entity.life<=0 || entity.destroyed) var756=false; else {
                        if (entity.useRectHitbox) {
                            if (superbite1Area3.isCircle) {
                                var rpHit1Var17: Float;
                                if (superbite1Area3.relativeTo == null) {
                                    rpHit1Var17 = superbite1Area3.x;
                                } else {
                                    var rpHit1Relativeto2: Entity;
                                    rpHit1Relativeto2 = superbite1Area3.relativeTo;
                                    rpHit1Var17 = (rpHit1Relativeto2.cx + rpHit1Relativeto2.xr) * 24.0 + superbite1Area3.x * superbite1Area3.relativeTo.dir;
                                }
                                var rpHit1Var22: Bool;
                                if (rpHit1Var17 >= (entity.cx + entity.xr) * 24.0 - entity.radius - superbite1Area3.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                    var rpHit1Var64: Float;
                                    if (superbite1Area3.relativeTo == null) {
                                        rpHit1Var64 = superbite1Area3.x;
                                    } else {
                                        var rpHit1Relativeto3: Entity;
                                        rpHit1Relativeto3 = superbite1Area3.relativeTo;
                                        rpHit1Var64 = (rpHit1Relativeto3.cx + rpHit1Relativeto3.xr) * 24.0 + superbite1Area3.x * superbite1Area3.relativeTo.dir;
                                    }
                                    rpHit1Var22 = rpHit1Var64 < (entity.cx + entity.xr) * 24.0 + entity.radius + superbite1Area3.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    rpHit1Var22 = false;
                                }
                                var rpHit1Var26: Bool;
                                if (rpHit1Var22) {
                                    var rpHit1Var95: Float;
                                    if (superbite1Area3.relativeTo == null) {
                                        rpHit1Var95 = superbite1Area3.y;
                                    } else {
                                        if (superbite1Area3.relativeTo.affects[0].length > 0) {
                                            var rpHit1Relativeto4: Entity;
                                            rpHit1Relativeto4 = superbite1Area3.relativeTo;
                                            rpHit1Var95 = (rpHit1Relativeto4.cy + rpHit1Relativeto4.yr) * 24.0 - superbite1Area3.relativeTo.hei * 0.5 + superbite1Area3.y;
                                        } else {
                                            var rpHit1Relativeto5: Entity;
                                            rpHit1Relativeto5 = superbite1Area3.relativeTo;
                                            rpHit1Var95 = (rpHit1Relativeto5.cy + rpHit1Relativeto5.yr) * 24.0 - rpHit1Relativeto5.hei * 0.5 + superbite1Area3.y;
                                        }
                                    }
                                    rpHit1Var26 = rpHit1Var95 >= (entity.cy + entity.yr) * 24.0 - entity.hei * 0.5 - entity.hei * 0.5 - superbite1Area3.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    rpHit1Var26 = false;
                                }
                                if (rpHit1Var26) {
                                    var rpHit1Var153: Float;
                                    if (superbite1Area3.relativeTo == null) {
                                        rpHit1Var153 = superbite1Area3.y;
                                    } else {
                                        if (superbite1Area3.relativeTo.affects[0].length > 0) {
                                            var rpHit1Relativeto6: Entity;
                                            rpHit1Relativeto6 = superbite1Area3.relativeTo;
                                            rpHit1Var153 = (rpHit1Relativeto6.cy + rpHit1Relativeto6.yr) * 24.0 - superbite1Area3.relativeTo.hei * 0.5 + superbite1Area3.y;
                                        } else {
                                            var rpHit1Relativeto7: Entity;
                                            rpHit1Relativeto7 = superbite1Area3.relativeTo;
                                            rpHit1Var153 = (rpHit1Relativeto7.cy + rpHit1Relativeto7.yr) * 24.0 - rpHit1Relativeto7.hei * 0.5 + superbite1Area3.y;
                                        }
                                    }
                                    var756 = rpHit1Var153 < (entity.cy + entity.yr) * 24.0 - entity.hei * 0.5 + entity.hei * 0.5 + superbite1Area3.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var756 = false;
                                }
                            } else {
                                var rpHit1Var215: Float;
                                if (superbite1Area3.relativeTo == null) {
                                    rpHit1Var215 = superbite1Area3.x;
                                } else {
                                    var rpHit1Relativeto8: Entity;
                                    rpHit1Relativeto8 = superbite1Area3.relativeTo;
                                    rpHit1Var215 = (rpHit1Relativeto8.cx + rpHit1Relativeto8.xr) * 24.0 + superbite1Area3.x * superbite1Area3.relativeTo.dir;
                                }
                                var rpHit1Var266: Bool;
                                if (rpHit1Var215 >= (entity.cx + entity.xr) * 24.0 - entity.radius - superbite1Area3.widPx * 0.5) {
                                    var rpHit1Var241: Float;
                                    if (superbite1Area3.relativeTo == null) {
                                        rpHit1Var241 = superbite1Area3.x;
                                    } else {
                                        var rpHit1Relativeto9: Entity;
                                        rpHit1Relativeto9 = superbite1Area3.relativeTo;
                                        rpHit1Var241 = (rpHit1Relativeto9.cx + rpHit1Relativeto9.xr) * 24.0 + superbite1Area3.x * superbite1Area3.relativeTo.dir;
                                    }
                                    rpHit1Var266 = rpHit1Var241 < (entity.cx + entity.xr) * 24.0 + entity.radius + superbite1Area3.widPx * 0.5;
                                } else {
                                    rpHit1Var266 = false;
                                }
                                var rpHit1Var321: Bool;
                                if (rpHit1Var266) {
                                    var rpHit1Var268: Float;
                                    if (superbite1Area3.relativeTo == null) {
                                        rpHit1Var268 = superbite1Area3.y;
                                    } else {
                                        if (superbite1Area3.relativeTo.affects[0].length > 0) {
                                            var rpHit1Relativeto10: Entity;
                                            rpHit1Relativeto10 = superbite1Area3.relativeTo;
                                            rpHit1Var268 = (rpHit1Relativeto10.cy + rpHit1Relativeto10.yr) * 24.0 - superbite1Area3.relativeTo.hei * 0.5 + superbite1Area3.y;
                                        } else {
                                            var rpHit1Relativeto11: Entity;
                                            rpHit1Relativeto11 = superbite1Area3.relativeTo;
                                            rpHit1Var268 = (rpHit1Relativeto11.cy + rpHit1Relativeto11.yr) * 24.0 - rpHit1Relativeto11.hei * 0.5 + superbite1Area3.y;
                                        }
                                    }
                                    rpHit1Var321 = rpHit1Var268 >= (entity.cy + entity.yr) * 24.0 - entity.hei * 0.5 - entity.hei * 0.5 - superbite1Area3.heiPx * 0.5;
                                } else {
                                    rpHit1Var321 = false;
                                }
                                if (rpHit1Var321) {
                                    var rpHit1Var323: Float;
                                    if (superbite1Area3.relativeTo == null) {
                                        rpHit1Var323 = superbite1Area3.y;
                                    } else {
                                        if (superbite1Area3.relativeTo.affects[0].length > 0) {
                                            var rpHit1Relativeto12: Entity;
                                            rpHit1Relativeto12 = superbite1Area3.relativeTo;
                                            rpHit1Var323 = (rpHit1Relativeto12.cy + rpHit1Relativeto12.yr) * 24.0 - superbite1Area3.relativeTo.hei * 0.5 + superbite1Area3.y;
                                        } else {
                                            var rpHit1Relativeto13: Entity;
                                            rpHit1Relativeto13 = superbite1Area3.relativeTo;
                                            rpHit1Var323 = (rpHit1Relativeto13.cy + rpHit1Relativeto13.yr) * 24.0 - rpHit1Relativeto13.hei * 0.5 + superbite1Area3.y;
                                        }
                                    }
                                    var756 = rpHit1Var323 < (entity.cy + entity.yr) * 24.0 - entity.hei * 0.5 + entity.hei * 0.5 + superbite1Area3.heiPx * 0.5;
                                } else {
                                    var756 = false;
                                }
                            }
                        } else {
                            if (superbite1Area3.isCircle) {
                                var rpHit1Var16: Float;
                                if (superbite1Area3.relativeTo == null) {
                                    rpHit1Var16 = superbite1Area3.x;
                                } else {
                                    var rpHit1Relativeto14: Entity;
                                    rpHit1Relativeto14 = superbite1Area3.relativeTo;
                                    rpHit1Var16 = (rpHit1Relativeto14.cx + rpHit1Relativeto14.xr) * 24.0 + superbite1Area3.x * superbite1Area3.relativeTo.dir;
                                }
                                var rpHit1Var396: Float;
                                if (superbite1Area3.relativeTo == null) {
                                    rpHit1Var396 = superbite1Area3.y;
                                } else {
                                    if (superbite1Area3.relativeTo.affects[0].length > 0) {
                                        var rpHit1Relativeto15: Entity;
                                        rpHit1Relativeto15 = superbite1Area3.relativeTo;
                                        rpHit1Var396 = (rpHit1Relativeto15.cy + rpHit1Relativeto15.yr) * 24.0 - superbite1Area3.relativeTo.hei * 0.5 + superbite1Area3.y;
                                    } else {
                                        var rpHit1Relativeto16: Entity;
                                        rpHit1Relativeto16 = superbite1Area3.relativeTo;
                                        rpHit1Var396 = (rpHit1Relativeto16.cy + rpHit1Relativeto16.yr) * 24.0 - rpHit1Relativeto16.hei * 0.5 + superbite1Area3.y;
                                    }
                                }
                                var rpHit1Var438: Float;
                                rpHit1Var438 = (entity.cx + entity.xr) * 24.0;
                                var rpHit1Var448: Float;
                                rpHit1Var448 = (entity.cy + entity.yr) * 24.0 - entity.hei * 0.5;
                                var756 = (rpHit1Var16 - rpHit1Var438) * (rpHit1Var16 - rpHit1Var438) + (rpHit1Var396 - rpHit1Var448) * (rpHit1Var396 - rpHit1Var448) <= (superbite1Area3.widPx / 24.0 * 24.0 * 0.5 + entity.radius) * (superbite1Area3.widPx / 24.0 * 24.0 * 0.5 + entity.radius);
                            } else {
                                var rpHit1Var476: Float;
                                if (superbite1Area3.relativeTo == null) {
                                    rpHit1Var476 = superbite1Area3.x;
                                } else {
                                    var rpHit1Relativeto17: Entity;
                                    rpHit1Relativeto17 = superbite1Area3.relativeTo;
                                    rpHit1Var476 = (rpHit1Relativeto17.cx + rpHit1Relativeto17.xr) * 24.0 + superbite1Area3.x * superbite1Area3.relativeTo.dir;
                                }
                                var rpHit1Var534: Bool;
                                if ((entity.cx + entity.xr) * 24.0 >= rpHit1Var476 - superbite1Area3.widPx * 0.5 - entity.radius * 0.75) {
                                    var rpHit1Var506: Float;
                                    if (superbite1Area3.relativeTo == null) {
                                        rpHit1Var506 = superbite1Area3.x;
                                    } else {
                                        var rpHit1Relativeto18: Entity;
                                        rpHit1Relativeto18 = superbite1Area3.relativeTo;
                                        rpHit1Var506 = (rpHit1Relativeto18.cx + rpHit1Relativeto18.xr) * 24.0 + superbite1Area3.x * superbite1Area3.relativeTo.dir;
                                    }
                                    rpHit1Var534 = (entity.cx + entity.xr) * 24.0 < rpHit1Var506 + superbite1Area3.widPx * 0.5 + entity.radius * 0.75;
                                } else {
                                    rpHit1Var534 = false;
                                }
                                var rpHit1Var592: Bool;
                                if (rpHit1Var534) {
                                    var rpHit1Var537: Float;
                                    if (superbite1Area3.relativeTo == null) {
                                        rpHit1Var537 = superbite1Area3.y;
                                    } else {
                                        if (superbite1Area3.relativeTo.affects[0].length > 0) {
                                            var rpHit1Relativeto19: Entity;
                                            rpHit1Relativeto19 = superbite1Area3.relativeTo;
                                            rpHit1Var537 = (rpHit1Relativeto19.cy + rpHit1Relativeto19.yr) * 24.0 - superbite1Area3.relativeTo.hei * 0.5 + superbite1Area3.y;
                                        } else {
                                            var rpHit1Relativeto20: Entity;
                                            rpHit1Relativeto20 = superbite1Area3.relativeTo;
                                            rpHit1Var537 = (rpHit1Relativeto20.cy + rpHit1Relativeto20.yr) * 24.0 - rpHit1Relativeto20.hei * 0.5 + superbite1Area3.y;
                                        }
                                    }
                                    rpHit1Var592 = (entity.cy + entity.yr) * 24.0 - entity.hei * 0.5 >= rpHit1Var537 - superbite1Area3.heiPx * 0.5 - entity.radius * 0.75;
                                } else {
                                    rpHit1Var592 = false;
                                }
                                if (rpHit1Var592) {
                                    var rpHit1Var595: Float;
                                    if (superbite1Area3.relativeTo == null) {
                                        rpHit1Var595 = superbite1Area3.y;
                                    } else {
                                        if (superbite1Area3.relativeTo.affects[0].length > 0) {
                                            var rpHit1Relativeto21: Entity;
                                            rpHit1Relativeto21 = superbite1Area3.relativeTo;
                                            rpHit1Var595 = (rpHit1Relativeto21.cy + rpHit1Relativeto21.yr) * 24.0 - superbite1Area3.relativeTo.hei * 0.5 + superbite1Area3.y;
                                        } else {
                                            var rpHit1Relativeto22: Entity;
                                            rpHit1Relativeto22 = superbite1Area3.relativeTo;
                                            rpHit1Var595 = (rpHit1Relativeto22.cy + rpHit1Relativeto22.yr) * 24.0 - rpHit1Relativeto22.hei * 0.5 + superbite1Area3.y;
                                        }
                                    }
                                    var756 = (entity.cy + entity.yr) * 24.0 - entity.hei * 0.5 < rpHit1Var595 + superbite1Area3.heiPx * 0.5 + entity.radius * 0.75;
                                } else {
                                    var756 = false;
                                }
                            }
                        }
                    }
                    if (var756) {
                        var var1385: en.mob.S_LilStaphy;
                        var1385 = this;
                        var item4: tool.InventItem;
                        item4 = var1385.item;
                        var var1387: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
                        var1387 = inf;
                        var power4: Dynamic;
                        power4 = var1387.power;
                        var var1392: Float;
                        var trR1_var2: libs.Rand = null;
                        var trR1_var3: Bool = false;
                        if (power4 == null) {
                            var1392 = 0.0;
                        } else {
                            var trR1_typeof2: Type.ValueType = Type.typeof(power4);
                            switch (trR1_typeof2) {
                                case TInt, TFloat:
                                    var1392 = cast(power4, Float);
                                case TBool:
                                    var1392 = (cast(power4, Bool) == true ? 1.0 : 0.0);
                                case TClass(Array):
                                    var trR1_var15: Array<Float>;
                                    trR1_var15 = power4;
                                    if (trR1_var15.length == 1) {
                                        if (trR1_var3 || Cdb.NO_RANDOM) {
                                            var1392 = trR1_var15[0];
                                        } else {
                                            var trR1_var41: Float = trR1_var15[0];
                                            var trR1_var19: Float;
                                            if (trR1_var2 == null) {
                                                trR1_var19 = 0.9 + Math.random() * 0.20000000000000007;
                                            } else {
                                                var trR1_var51: Float = (trR1_var2.seed * 16807.0) % 2147483647.0;
                                                trR1_var2.seed = trR1_var51;
                                                trR1_var19 = 0.9 + ((Std.int(trR1_var51) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                            }
                                            var trR1_var63: Float = trR1_var41 * trR1_var19;
                                            var1392 = (Type.typeof(trR1_var15[0]) == Type.ValueType.TInt ? Std.int((trR1_var63 > 0.0 ? trR1_var63 + 0.5 : (trR1_var63 < 0.0 ? trR1_var63 - 0.5 : 0.0))) : trR1_var63);
                                        }
                                    } else {
                                        if (trR1_var3) {
                                            var1392 = (trR1_var15[0] + trR1_var15[1]) * 0.5;
                                        } else {
                                            if (trR1_var2 == null) {
                                                var trR1_var94: Float = trR1_var15[0];
                                                var trR1_var100: Float = trR1_var15[1];
                                                var1392 = trR1_var94 + Math.random() * (trR1_var100 - trR1_var94);
                                            } else {
                                                var trR1_var110: Float = trR1_var15[0];
                                                var trR1_var118: Float = (trR1_var2.seed * 16807.0) % 2147483647.0;
                                                trR1_var2.seed = trR1_var118;
                                                var1392 = trR1_var110 + ((Std.int(trR1_var118) & 1073741823) : Int) % 10007 / 10007.0 * (trR1_var15[1] - trR1_var110);
                                            }
                                        }
                                    }
                                case TClass(String):
                                    var1392 = cast(Std.parseInt("0x" + (power4 == null ? null : Std.string(power4)).substr(1, 999)), Int);
                                default:
                                    var1392 = 0.0;
                            }
                        }
                        var var1530: en.mob.S_LilStaphy;
                        var1530 = this;
                        atk = tool.atk.AttackUtils.createFromHeroItem(var1530, item4, var1392);
                        tool.atk.AttackUtils.hit(atk, entity);
                    }
                }
            }
        };
        var inf1: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("superBite2");
        this.superbite2Area = new tool.Area(24.0 * inf1.radius, null);
        this.superbite2Area.setRelativePos(this, 0.0, -this.grownUpHeight / 2.0);
        this.superbite2 = super.createOldSkill("superBite2", null);
        this.superbite2.useMobSkillInfos(inf1, 1.0);
        this.superbite2.dynOnChargeStart = function(): Void { this.superbite2.playChargeSfx(null, null); };
        this.superbite2.dynOnAttackAnim = () -> {
            var play2: AnimManager = this.spr.get_anim().play(inf1.execAnim, null, null);
            if (!play2.destroyed && play2.stack.length > 0) {
                play2.stack[play2.stack.length - 1].speed = cast(inf1.execAnimSpd, Float);
            }
            this.superbite2.playReleaseSfx(null, null);
            return;
        };
        this.superbite2.dynOnExecute = function(__lam0: Float): Void {
            this.playCustomAnimFx("fxStaphy_2_atkB", inf1);
            var opponent: tool.Team.TeamIterator;
            if (this._team == null) {
                opponent = null;
            } else {
                var var64: tool.Team = this._team;
                opponent = var64.opponentsIterator.reset(var64);
            }
            var atk: tool.atk.AttackData;
            while (opponent.hasNext()) {
                var opponent1: Entity;
                opponent1 = opponent.next();
                var var67: en.mob.S_LilStaphy = this;
                var superbite2Area2: tool.Area = var67.superbite2Area;
                var var19: Float;
                var var69: Bool;
                if(opponent1.life<=0 || opponent1.destroyed) var69=false; else {
                    if (opponent1.useRectHitbox) {
                        if (superbite2Area2.isCircle) {
                            var rpHit0Var17: Float;
                            if (superbite2Area2.relativeTo == null) {
                                rpHit0Var17 = superbite2Area2.x;
                            } else {
                                var rpHit0Relativeto2: Entity;
                                rpHit0Relativeto2 = superbite2Area2.relativeTo;
                                rpHit0Var17 = (rpHit0Relativeto2.cx + rpHit0Relativeto2.xr) * 24.0 + superbite2Area2.x * superbite2Area2.relativeTo.dir;
                            }
                            var rpHit0Var22: Bool;
                            if (rpHit0Var17 >= (opponent1.cx + opponent1.xr) * 24.0 - opponent1.radius - superbite2Area2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                var rpHit0Var64: Float;
                                if (superbite2Area2.relativeTo == null) {
                                    rpHit0Var64 = superbite2Area2.x;
                                } else {
                                    var rpHit0Relativeto3: Entity;
                                    rpHit0Relativeto3 = superbite2Area2.relativeTo;
                                    rpHit0Var64 = (rpHit0Relativeto3.cx + rpHit0Relativeto3.xr) * 24.0 + superbite2Area2.x * superbite2Area2.relativeTo.dir;
                                }
                                rpHit0Var22 = rpHit0Var64 < (opponent1.cx + opponent1.xr) * 24.0 + opponent1.radius + superbite2Area2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                rpHit0Var22 = false;
                            }
                            var rpHit0Var26: Bool;
                            if (rpHit0Var22) {
                                var rpHit0Var95: Float;
                                if (superbite2Area2.relativeTo == null) {
                                    rpHit0Var95 = superbite2Area2.y;
                                } else {
                                    if (superbite2Area2.relativeTo.affects[0].length > 0) {
                                        var rpHit0Relativeto4: Entity;
                                        rpHit0Relativeto4 = superbite2Area2.relativeTo;
                                        rpHit0Var95 = (rpHit0Relativeto4.cy + rpHit0Relativeto4.yr) * 24.0 - superbite2Area2.relativeTo.hei * 0.5 + superbite2Area2.y;
                                    } else {
                                        var rpHit0Relativeto5: Entity;
                                        rpHit0Relativeto5 = superbite2Area2.relativeTo;
                                        rpHit0Var95 = (rpHit0Relativeto5.cy + rpHit0Relativeto5.yr) * 24.0 - rpHit0Relativeto5.hei * 0.5 + superbite2Area2.y;
                                    }
                                }
                                rpHit0Var26 = rpHit0Var95 >= (opponent1.cy + opponent1.yr) * 24.0 - opponent1.hei * 0.5 - opponent1.hei * 0.5 - superbite2Area2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                rpHit0Var26 = false;
                            }
                            if (rpHit0Var26) {
                                var rpHit0Var153: Float;
                                if (superbite2Area2.relativeTo == null) {
                                    rpHit0Var153 = superbite2Area2.y;
                                } else {
                                    if (superbite2Area2.relativeTo.affects[0].length > 0) {
                                        var rpHit0Relativeto6: Entity;
                                        rpHit0Relativeto6 = superbite2Area2.relativeTo;
                                        rpHit0Var153 = (rpHit0Relativeto6.cy + rpHit0Relativeto6.yr) * 24.0 - superbite2Area2.relativeTo.hei * 0.5 + superbite2Area2.y;
                                    } else {
                                        var rpHit0Relativeto7: Entity;
                                        rpHit0Relativeto7 = superbite2Area2.relativeTo;
                                        rpHit0Var153 = (rpHit0Relativeto7.cy + rpHit0Relativeto7.yr) * 24.0 - rpHit0Relativeto7.hei * 0.5 + superbite2Area2.y;
                                    }
                                }
                                var69 = rpHit0Var153 < (opponent1.cy + opponent1.yr) * 24.0 - opponent1.hei * 0.5 + opponent1.hei * 0.5 + superbite2Area2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var69 = false;
                            }
                        } else {
                            var rpHit0Var215: Float;
                            if (superbite2Area2.relativeTo == null) {
                                rpHit0Var215 = superbite2Area2.x;
                            } else {
                                var rpHit0Relativeto8: Entity;
                                rpHit0Relativeto8 = superbite2Area2.relativeTo;
                                rpHit0Var215 = (rpHit0Relativeto8.cx + rpHit0Relativeto8.xr) * 24.0 + superbite2Area2.x * superbite2Area2.relativeTo.dir;
                            }
                            var rpHit0Var266: Bool;
                            if (rpHit0Var215 >= (opponent1.cx + opponent1.xr) * 24.0 - opponent1.radius - superbite2Area2.widPx * 0.5) {
                                var rpHit0Var241: Float;
                                if (superbite2Area2.relativeTo == null) {
                                    rpHit0Var241 = superbite2Area2.x;
                                } else {
                                    var rpHit0Relativeto9: Entity;
                                    rpHit0Relativeto9 = superbite2Area2.relativeTo;
                                    rpHit0Var241 = (rpHit0Relativeto9.cx + rpHit0Relativeto9.xr) * 24.0 + superbite2Area2.x * superbite2Area2.relativeTo.dir;
                                }
                                rpHit0Var266 = rpHit0Var241 < (opponent1.cx + opponent1.xr) * 24.0 + opponent1.radius + superbite2Area2.widPx * 0.5;
                            } else {
                                rpHit0Var266 = false;
                            }
                            var rpHit0Var321: Bool;
                            if (rpHit0Var266) {
                                var rpHit0Var268: Float;
                                if (superbite2Area2.relativeTo == null) {
                                    rpHit0Var268 = superbite2Area2.y;
                                } else {
                                    if (superbite2Area2.relativeTo.affects[0].length > 0) {
                                        var rpHit0Relativeto10: Entity;
                                        rpHit0Relativeto10 = superbite2Area2.relativeTo;
                                        rpHit0Var268 = (rpHit0Relativeto10.cy + rpHit0Relativeto10.yr) * 24.0 - superbite2Area2.relativeTo.hei * 0.5 + superbite2Area2.y;
                                    } else {
                                        var rpHit0Relativeto11: Entity;
                                        rpHit0Relativeto11 = superbite2Area2.relativeTo;
                                        rpHit0Var268 = (rpHit0Relativeto11.cy + rpHit0Relativeto11.yr) * 24.0 - rpHit0Relativeto11.hei * 0.5 + superbite2Area2.y;
                                    }
                                }
                                rpHit0Var321 = rpHit0Var268 >= (opponent1.cy + opponent1.yr) * 24.0 - opponent1.hei * 0.5 - opponent1.hei * 0.5 - superbite2Area2.heiPx * 0.5;
                            } else {
                                rpHit0Var321 = false;
                            }
                            if (rpHit0Var321) {
                                var rpHit0Var323: Float;
                                if (superbite2Area2.relativeTo == null) {
                                    rpHit0Var323 = superbite2Area2.y;
                                } else {
                                    if (superbite2Area2.relativeTo.affects[0].length > 0) {
                                        var rpHit0Relativeto12: Entity;
                                        rpHit0Relativeto12 = superbite2Area2.relativeTo;
                                        rpHit0Var323 = (rpHit0Relativeto12.cy + rpHit0Relativeto12.yr) * 24.0 - superbite2Area2.relativeTo.hei * 0.5 + superbite2Area2.y;
                                    } else {
                                        var rpHit0Relativeto13: Entity;
                                        rpHit0Relativeto13 = superbite2Area2.relativeTo;
                                        rpHit0Var323 = (rpHit0Relativeto13.cy + rpHit0Relativeto13.yr) * 24.0 - rpHit0Relativeto13.hei * 0.5 + superbite2Area2.y;
                                    }
                                }
                                var69 = rpHit0Var323 < (opponent1.cy + opponent1.yr) * 24.0 - opponent1.hei * 0.5 + opponent1.hei * 0.5 + superbite2Area2.heiPx * 0.5;
                            } else {
                                var69 = false;
                            }
                        }
                    } else {
                        if (superbite2Area2.isCircle) {
                            var rpHit0Var16: Float;
                            if (superbite2Area2.relativeTo == null) {
                                rpHit0Var16 = superbite2Area2.x;
                            } else {
                                var rpHit0Relativeto14: Entity;
                                rpHit0Relativeto14 = superbite2Area2.relativeTo;
                                rpHit0Var16 = (rpHit0Relativeto14.cx + rpHit0Relativeto14.xr) * 24.0 + superbite2Area2.x * superbite2Area2.relativeTo.dir;
                            }
                            var rpHit0Var396: Float;
                            if (superbite2Area2.relativeTo == null) {
                                rpHit0Var396 = superbite2Area2.y;
                            } else {
                                if (superbite2Area2.relativeTo.affects[0].length > 0) {
                                    var rpHit0Relativeto15: Entity;
                                    rpHit0Relativeto15 = superbite2Area2.relativeTo;
                                    rpHit0Var396 = (rpHit0Relativeto15.cy + rpHit0Relativeto15.yr) * 24.0 - superbite2Area2.relativeTo.hei * 0.5 + superbite2Area2.y;
                                } else {
                                    var rpHit0Relativeto16: Entity;
                                    rpHit0Relativeto16 = superbite2Area2.relativeTo;
                                    rpHit0Var396 = (rpHit0Relativeto16.cy + rpHit0Relativeto16.yr) * 24.0 - rpHit0Relativeto16.hei * 0.5 + superbite2Area2.y;
                                }
                            }
                            var rpHit0Var438: Float;
                            rpHit0Var438 = (opponent1.cx + opponent1.xr) * 24.0;
                            var rpHit0Var448: Float;
                            rpHit0Var448 = (opponent1.cy + opponent1.yr) * 24.0 - opponent1.hei * 0.5;
                            var69 = (rpHit0Var16 - rpHit0Var438) * (rpHit0Var16 - rpHit0Var438) + (rpHit0Var396 - rpHit0Var448) * (rpHit0Var396 - rpHit0Var448) <= (superbite2Area2.widPx / 24.0 * 24.0 * 0.5 + opponent1.radius) * (superbite2Area2.widPx / 24.0 * 24.0 * 0.5 + opponent1.radius);
                        } else {
                            var rpHit0Var476: Float;
                            if (superbite2Area2.relativeTo == null) {
                                rpHit0Var476 = superbite2Area2.x;
                            } else {
                                var rpHit0Relativeto17: Entity;
                                rpHit0Relativeto17 = superbite2Area2.relativeTo;
                                rpHit0Var476 = (rpHit0Relativeto17.cx + rpHit0Relativeto17.xr) * 24.0 + superbite2Area2.x * superbite2Area2.relativeTo.dir;
                            }
                            var rpHit0Var534: Bool;
                            if ((opponent1.cx + opponent1.xr) * 24.0 >= rpHit0Var476 - superbite2Area2.widPx * 0.5 - opponent1.radius * 0.75) {
                                var rpHit0Var506: Float;
                                if (superbite2Area2.relativeTo == null) {
                                    rpHit0Var506 = superbite2Area2.x;
                                } else {
                                    var rpHit0Relativeto18: Entity;
                                    rpHit0Relativeto18 = superbite2Area2.relativeTo;
                                    rpHit0Var506 = (rpHit0Relativeto18.cx + rpHit0Relativeto18.xr) * 24.0 + superbite2Area2.x * superbite2Area2.relativeTo.dir;
                                }
                                rpHit0Var534 = (opponent1.cx + opponent1.xr) * 24.0 < rpHit0Var506 + superbite2Area2.widPx * 0.5 + opponent1.radius * 0.75;
                            } else {
                                rpHit0Var534 = false;
                            }
                            var rpHit0Var592: Bool;
                            if (rpHit0Var534) {
                                var rpHit0Var537: Float;
                                if (superbite2Area2.relativeTo == null) {
                                    rpHit0Var537 = superbite2Area2.y;
                                } else {
                                    if (superbite2Area2.relativeTo.affects[0].length > 0) {
                                        var rpHit0Relativeto19: Entity;
                                        rpHit0Relativeto19 = superbite2Area2.relativeTo;
                                        rpHit0Var537 = (rpHit0Relativeto19.cy + rpHit0Relativeto19.yr) * 24.0 - superbite2Area2.relativeTo.hei * 0.5 + superbite2Area2.y;
                                    } else {
                                        var rpHit0Relativeto20: Entity;
                                        rpHit0Relativeto20 = superbite2Area2.relativeTo;
                                        rpHit0Var537 = (rpHit0Relativeto20.cy + rpHit0Relativeto20.yr) * 24.0 - rpHit0Relativeto20.hei * 0.5 + superbite2Area2.y;
                                    }
                                }
                                rpHit0Var592 = (opponent1.cy + opponent1.yr) * 24.0 - opponent1.hei * 0.5 >= rpHit0Var537 - superbite2Area2.heiPx * 0.5 - opponent1.radius * 0.75;
                            } else {
                                rpHit0Var592 = false;
                            }
                            if (rpHit0Var592) {
                                var rpHit0Var595: Float;
                                if (superbite2Area2.relativeTo == null) {
                                    rpHit0Var595 = superbite2Area2.y;
                                } else {
                                    if (superbite2Area2.relativeTo.affects[0].length > 0) {
                                        var rpHit0Relativeto21: Entity;
                                        rpHit0Relativeto21 = superbite2Area2.relativeTo;
                                        rpHit0Var595 = (rpHit0Relativeto21.cy + rpHit0Relativeto21.yr) * 24.0 - superbite2Area2.relativeTo.hei * 0.5 + superbite2Area2.y;
                                    } else {
                                        var rpHit0Relativeto22: Entity;
                                        rpHit0Relativeto22 = superbite2Area2.relativeTo;
                                        rpHit0Var595 = (rpHit0Relativeto22.cy + rpHit0Relativeto22.yr) * 24.0 - rpHit0Relativeto22.hei * 0.5 + superbite2Area2.y;
                                    }
                                }
                                var69 = (opponent1.cy + opponent1.yr) * 24.0 - opponent1.hei * 0.5 < rpHit0Var595 + superbite2Area2.heiPx * 0.5 + opponent1.radius * 0.75;
                            } else {
                                var69 = false;
                            }
                        }
                    }
                }
                if (var69) {
                    var var561: en.mob.S_LilStaphy = this;
                    var item2: tool.InventItem = var561.item;
                    var var562: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = inf1;
                    var power3: Dynamic = var562.power;
                    var var566: Float;
                    var trR0_var2: libs.Rand = null;
                    var trR0_var3: Bool = false;
                    if (power3 == null) {
                        var566 = 0.0;
                    } else {
                        var trR0_typeof2: Type.ValueType = Type.typeof(power3);
                        switch (trR0_typeof2) {
                            case TInt, TFloat:
                                var566 = cast(power3, Float);
                            case TBool:
                                var566 = (cast(power3, Bool) == true ? 1.0 : 0.0);
                            case TClass(Array):
                                var trR0_var15: Array<Float>;
                                trR0_var15 = power3;
                                if (trR0_var15.length == 1) {
                                    if (trR0_var3 || Cdb.NO_RANDOM) {
                                        var566 = trR0_var15[0];
                                    } else {
                                        var trR0_var41: Float = trR0_var15[0];
                                        var trR0_var19: Float;
                                        if (trR0_var2 == null) {
                                            trR0_var19 = 0.9 + Math.random() * 0.20000000000000007;
                                        } else {
                                            var trR0_var51: Float = (trR0_var2.seed * 16807.0) % 2147483647.0;
                                            trR0_var2.seed = trR0_var51;
                                            trR0_var19 = 0.9 + ((Std.int(trR0_var51) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                        }
                                        var trR0_var63: Float = trR0_var41 * trR0_var19;
                                        var566 = (Type.typeof(trR0_var15[0]) == Type.ValueType.TInt ? Std.int((trR0_var63 > 0.0 ? trR0_var63 + 0.5 : (trR0_var63 < 0.0 ? trR0_var63 - 0.5 : 0.0))) : trR0_var63);
                                    }
                                } else {
                                    if (trR0_var3) {
                                        var566 = (trR0_var15[0] + trR0_var15[1]) * 0.5;
                                    } else {
                                        if (trR0_var2 == null) {
                                            var trR0_var94: Float = trR0_var15[0];
                                            var trR0_var100: Float = trR0_var15[1];
                                            var566 = trR0_var94 + Math.random() * (trR0_var100 - trR0_var94);
                                        } else {
                                            var trR0_var110: Float = trR0_var15[0];
                                            var trR0_var118: Float = (trR0_var2.seed * 16807.0) % 2147483647.0;
                                            trR0_var2.seed = trR0_var118;
                                            var566 = trR0_var110 + ((Std.int(trR0_var118) & 1073741823) : Int) % 10007 / 10007.0 * (trR0_var15[1] - trR0_var110);
                                        }
                                    }
                                }
                            case TClass(String):
                                var566 = cast(Std.parseInt("0x" + (power3 == null ? null : Std.string(power3)).substr(1, 999)), Int);
                            default:
                                var566 = 0.0;
                        }
                    }
                    var var685: en.mob.S_LilStaphy = this;
                    atk = tool.atk.AttackUtils.createFromHeroItem(var685, item2, var566);
                    if (opponent1.affects[89].length > 0) {
                        atk.addTag(2);
                    }
                    tool.atk.AttackUtils.hit(atk, opponent1);
                    if (atk.isSuccess()) {
                        var ii=0;var cn = inf1.props.count;while(ii<cast(cn,Int)){ii++;opponent1.setAffectS(89,cast(inf1.props.duration, Float), Const.scaleHeroValueToTier(inf1.props.dps,this.parent.getRelevantTierFor(this.item)),null);}
                    }
                }
            }
            var var717: Bool;
            if (this._level != null) {
                var gen:Null<Int>=null;var loot:Null<Int>=null;var var52:Null<Int>=5;var meta:Null<Int>=null;var vis:Null<Int>=null;
                var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = this._level.map.infos.flagsProps;
                if (gen != null) {
                    var717 = infosFlagsProps.genFlags & 1 << cast(gen, Int) != 0;
                } else {
                    if (loot != null) {
                        var717 = infosFlagsProps.lootFlags & 1 << cast(loot, Int) != 0;
                    } else {
                        if (var52 != null) {
                            var717 = infosFlagsProps.gameplayFlags & 1 << cast(var52, Int) != 0;
                        } else {
                            if (meta != null) {
                                var717 = infosFlagsProps.metaFlags & 1 << cast(meta, Int) != 0;
                            } else {
                                if(vis != null) var717 = infosFlagsProps.visualFlags & 1 << cast(vis, Int) != 0; else var717=true;
                            }
                        }
                    }
                }
            } else {
                var717 = false;
            }
            if (var717) {
                for (entity in this._level.listCurrentQuadElements) {
                    var var750: en.mob.S_LilStaphy;
                    var750 = this;
                    var superbite2Area3: tool.Area;
                    superbite2Area3 = var750.superbite1Area;
                    var var756: Bool;
                    if(entity.life<=0 || entity.destroyed) var756=false; else {
                        if (entity.useRectHitbox) {
                            if (superbite2Area3.isCircle) {
                                var rpHit1Var17: Float;
                                if (superbite2Area3.relativeTo == null) {
                                    rpHit1Var17 = superbite2Area3.x;
                                } else {
                                    var rpHit1Relativeto2: Entity;
                                    rpHit1Relativeto2 = superbite2Area3.relativeTo;
                                    rpHit1Var17 = (rpHit1Relativeto2.cx + rpHit1Relativeto2.xr) * 24.0 + superbite2Area3.x * superbite2Area3.relativeTo.dir;
                                }
                                var rpHit1Var22: Bool;
                                if (rpHit1Var17 >= (entity.cx + entity.xr) * 24.0 - entity.radius - superbite2Area3.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                    var rpHit1Var64: Float;
                                    if (superbite2Area3.relativeTo == null) {
                                        rpHit1Var64 = superbite2Area3.x;
                                    } else {
                                        var rpHit1Relativeto3: Entity;
                                        rpHit1Relativeto3 = superbite2Area3.relativeTo;
                                        rpHit1Var64 = (rpHit1Relativeto3.cx + rpHit1Relativeto3.xr) * 24.0 + superbite2Area3.x * superbite2Area3.relativeTo.dir;
                                    }
                                    rpHit1Var22 = rpHit1Var64 < (entity.cx + entity.xr) * 24.0 + entity.radius + superbite2Area3.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    rpHit1Var22 = false;
                                }
                                var rpHit1Var26: Bool;
                                if (rpHit1Var22) {
                                    var rpHit1Var95: Float;
                                    if (superbite2Area3.relativeTo == null) {
                                        rpHit1Var95 = superbite2Area3.y;
                                    } else {
                                        if (superbite2Area3.relativeTo.affects[0].length > 0) {
                                            var rpHit1Relativeto4: Entity;
                                            rpHit1Relativeto4 = superbite2Area3.relativeTo;
                                            rpHit1Var95 = (rpHit1Relativeto4.cy + rpHit1Relativeto4.yr) * 24.0 - superbite2Area3.relativeTo.hei * 0.5 + superbite2Area3.y;
                                        } else {
                                            var rpHit1Relativeto5: Entity;
                                            rpHit1Relativeto5 = superbite2Area3.relativeTo;
                                            rpHit1Var95 = (rpHit1Relativeto5.cy + rpHit1Relativeto5.yr) * 24.0 - rpHit1Relativeto5.hei * 0.5 + superbite2Area3.y;
                                        }
                                    }
                                    rpHit1Var26 = rpHit1Var95 >= (entity.cy + entity.yr) * 24.0 - entity.hei * 0.5 - entity.hei * 0.5 - superbite2Area3.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    rpHit1Var26 = false;
                                }
                                if (rpHit1Var26) {
                                    var rpHit1Var153: Float;
                                    if (superbite2Area3.relativeTo == null) {
                                        rpHit1Var153 = superbite2Area3.y;
                                    } else {
                                        if (superbite2Area3.relativeTo.affects[0].length > 0) {
                                            var rpHit1Relativeto6: Entity;
                                            rpHit1Relativeto6 = superbite2Area3.relativeTo;
                                            rpHit1Var153 = (rpHit1Relativeto6.cy + rpHit1Relativeto6.yr) * 24.0 - superbite2Area3.relativeTo.hei * 0.5 + superbite2Area3.y;
                                        } else {
                                            var rpHit1Relativeto7: Entity;
                                            rpHit1Relativeto7 = superbite2Area3.relativeTo;
                                            rpHit1Var153 = (rpHit1Relativeto7.cy + rpHit1Relativeto7.yr) * 24.0 - rpHit1Relativeto7.hei * 0.5 + superbite2Area3.y;
                                        }
                                    }
                                    var756 = rpHit1Var153 < (entity.cy + entity.yr) * 24.0 - entity.hei * 0.5 + entity.hei * 0.5 + superbite2Area3.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var756 = false;
                                }
                            } else {
                                var rpHit1Var215: Float;
                                if (superbite2Area3.relativeTo == null) {
                                    rpHit1Var215 = superbite2Area3.x;
                                } else {
                                    var rpHit1Relativeto8: Entity;
                                    rpHit1Relativeto8 = superbite2Area3.relativeTo;
                                    rpHit1Var215 = (rpHit1Relativeto8.cx + rpHit1Relativeto8.xr) * 24.0 + superbite2Area3.x * superbite2Area3.relativeTo.dir;
                                }
                                var rpHit1Var266: Bool;
                                if (rpHit1Var215 >= (entity.cx + entity.xr) * 24.0 - entity.radius - superbite2Area3.widPx * 0.5) {
                                    var rpHit1Var241: Float;
                                    if (superbite2Area3.relativeTo == null) {
                                        rpHit1Var241 = superbite2Area3.x;
                                    } else {
                                        var rpHit1Relativeto9: Entity;
                                        rpHit1Relativeto9 = superbite2Area3.relativeTo;
                                        rpHit1Var241 = (rpHit1Relativeto9.cx + rpHit1Relativeto9.xr) * 24.0 + superbite2Area3.x * superbite2Area3.relativeTo.dir;
                                    }
                                    rpHit1Var266 = rpHit1Var241 < (entity.cx + entity.xr) * 24.0 + entity.radius + superbite2Area3.widPx * 0.5;
                                } else {
                                    rpHit1Var266 = false;
                                }
                                var rpHit1Var321: Bool;
                                if (rpHit1Var266) {
                                    var rpHit1Var268: Float;
                                    if (superbite2Area3.relativeTo == null) {
                                        rpHit1Var268 = superbite2Area3.y;
                                    } else {
                                        if (superbite2Area3.relativeTo.affects[0].length > 0) {
                                            var rpHit1Relativeto10: Entity;
                                            rpHit1Relativeto10 = superbite2Area3.relativeTo;
                                            rpHit1Var268 = (rpHit1Relativeto10.cy + rpHit1Relativeto10.yr) * 24.0 - superbite2Area3.relativeTo.hei * 0.5 + superbite2Area3.y;
                                        } else {
                                            var rpHit1Relativeto11: Entity;
                                            rpHit1Relativeto11 = superbite2Area3.relativeTo;
                                            rpHit1Var268 = (rpHit1Relativeto11.cy + rpHit1Relativeto11.yr) * 24.0 - rpHit1Relativeto11.hei * 0.5 + superbite2Area3.y;
                                        }
                                    }
                                    rpHit1Var321 = rpHit1Var268 >= (entity.cy + entity.yr) * 24.0 - entity.hei * 0.5 - entity.hei * 0.5 - superbite2Area3.heiPx * 0.5;
                                } else {
                                    rpHit1Var321 = false;
                                }
                                if (rpHit1Var321) {
                                    var rpHit1Var323: Float;
                                    if (superbite2Area3.relativeTo == null) {
                                        rpHit1Var323 = superbite2Area3.y;
                                    } else {
                                        if (superbite2Area3.relativeTo.affects[0].length > 0) {
                                            var rpHit1Relativeto12: Entity;
                                            rpHit1Relativeto12 = superbite2Area3.relativeTo;
                                            rpHit1Var323 = (rpHit1Relativeto12.cy + rpHit1Relativeto12.yr) * 24.0 - superbite2Area3.relativeTo.hei * 0.5 + superbite2Area3.y;
                                        } else {
                                            var rpHit1Relativeto13: Entity;
                                            rpHit1Relativeto13 = superbite2Area3.relativeTo;
                                            rpHit1Var323 = (rpHit1Relativeto13.cy + rpHit1Relativeto13.yr) * 24.0 - rpHit1Relativeto13.hei * 0.5 + superbite2Area3.y;
                                        }
                                    }
                                    var756 = rpHit1Var323 < (entity.cy + entity.yr) * 24.0 - entity.hei * 0.5 + entity.hei * 0.5 + superbite2Area3.heiPx * 0.5;
                                } else {
                                    var756 = false;
                                }
                            }
                        } else {
                            if (superbite2Area3.isCircle) {
                                var rpHit1Var16: Float;
                                if (superbite2Area3.relativeTo == null) {
                                    rpHit1Var16 = superbite2Area3.x;
                                } else {
                                    var rpHit1Relativeto14: Entity;
                                    rpHit1Relativeto14 = superbite2Area3.relativeTo;
                                    rpHit1Var16 = (rpHit1Relativeto14.cx + rpHit1Relativeto14.xr) * 24.0 + superbite2Area3.x * superbite2Area3.relativeTo.dir;
                                }
                                var rpHit1Var396: Float;
                                if (superbite2Area3.relativeTo == null) {
                                    rpHit1Var396 = superbite2Area3.y;
                                } else {
                                    if (superbite2Area3.relativeTo.affects[0].length > 0) {
                                        var rpHit1Relativeto15: Entity;
                                        rpHit1Relativeto15 = superbite2Area3.relativeTo;
                                        rpHit1Var396 = (rpHit1Relativeto15.cy + rpHit1Relativeto15.yr) * 24.0 - superbite2Area3.relativeTo.hei * 0.5 + superbite2Area3.y;
                                    } else {
                                        var rpHit1Relativeto16: Entity;
                                        rpHit1Relativeto16 = superbite2Area3.relativeTo;
                                        rpHit1Var396 = (rpHit1Relativeto16.cy + rpHit1Relativeto16.yr) * 24.0 - rpHit1Relativeto16.hei * 0.5 + superbite2Area3.y;
                                    }
                                }
                                var rpHit1Var438: Float;
                                rpHit1Var438 = (entity.cx + entity.xr) * 24.0;
                                var rpHit1Var448: Float;
                                rpHit1Var448 = (entity.cy + entity.yr) * 24.0 - entity.hei * 0.5;
                                var756 = (rpHit1Var16 - rpHit1Var438) * (rpHit1Var16 - rpHit1Var438) + (rpHit1Var396 - rpHit1Var448) * (rpHit1Var396 - rpHit1Var448) <= (superbite2Area3.widPx / 24.0 * 24.0 * 0.5 + entity.radius) * (superbite2Area3.widPx / 24.0 * 24.0 * 0.5 + entity.radius);
                            } else {
                                var rpHit1Var476: Float;
                                if (superbite2Area3.relativeTo == null) {
                                    rpHit1Var476 = superbite2Area3.x;
                                } else {
                                    var rpHit1Relativeto17: Entity;
                                    rpHit1Relativeto17 = superbite2Area3.relativeTo;
                                    rpHit1Var476 = (rpHit1Relativeto17.cx + rpHit1Relativeto17.xr) * 24.0 + superbite2Area3.x * superbite2Area3.relativeTo.dir;
                                }
                                var rpHit1Var534: Bool;
                                if ((entity.cx + entity.xr) * 24.0 >= rpHit1Var476 - superbite2Area3.widPx * 0.5 - entity.radius * 0.75) {
                                    var rpHit1Var506: Float;
                                    if (superbite2Area3.relativeTo == null) {
                                        rpHit1Var506 = superbite2Area3.x;
                                    } else {
                                        var rpHit1Relativeto18: Entity;
                                        rpHit1Relativeto18 = superbite2Area3.relativeTo;
                                        rpHit1Var506 = (rpHit1Relativeto18.cx + rpHit1Relativeto18.xr) * 24.0 + superbite2Area3.x * superbite2Area3.relativeTo.dir;
                                    }
                                    rpHit1Var534 = (entity.cx + entity.xr) * 24.0 < rpHit1Var506 + superbite2Area3.widPx * 0.5 + entity.radius * 0.75;
                                } else {
                                    rpHit1Var534 = false;
                                }
                                var rpHit1Var592: Bool;
                                if (rpHit1Var534) {
                                    var rpHit1Var537: Float;
                                    if (superbite2Area3.relativeTo == null) {
                                        rpHit1Var537 = superbite2Area3.y;
                                    } else {
                                        if (superbite2Area3.relativeTo.affects[0].length > 0) {
                                            var rpHit1Relativeto19: Entity;
                                            rpHit1Relativeto19 = superbite2Area3.relativeTo;
                                            rpHit1Var537 = (rpHit1Relativeto19.cy + rpHit1Relativeto19.yr) * 24.0 - superbite2Area3.relativeTo.hei * 0.5 + superbite2Area3.y;
                                        } else {
                                            var rpHit1Relativeto20: Entity;
                                            rpHit1Relativeto20 = superbite2Area3.relativeTo;
                                            rpHit1Var537 = (rpHit1Relativeto20.cy + rpHit1Relativeto20.yr) * 24.0 - rpHit1Relativeto20.hei * 0.5 + superbite2Area3.y;
                                        }
                                    }
                                    rpHit1Var592 = (entity.cy + entity.yr) * 24.0 - entity.hei * 0.5 >= rpHit1Var537 - superbite2Area3.heiPx * 0.5 - entity.radius * 0.75;
                                } else {
                                    rpHit1Var592 = false;
                                }
                                if (rpHit1Var592) {
                                    var rpHit1Var595: Float;
                                    if (superbite2Area3.relativeTo == null) {
                                        rpHit1Var595 = superbite2Area3.y;
                                    } else {
                                        if (superbite2Area3.relativeTo.affects[0].length > 0) {
                                            var rpHit1Relativeto21: Entity;
                                            rpHit1Relativeto21 = superbite2Area3.relativeTo;
                                            rpHit1Var595 = (rpHit1Relativeto21.cy + rpHit1Relativeto21.yr) * 24.0 - superbite2Area3.relativeTo.hei * 0.5 + superbite2Area3.y;
                                        } else {
                                            var rpHit1Relativeto22: Entity;
                                            rpHit1Relativeto22 = superbite2Area3.relativeTo;
                                            rpHit1Var595 = (rpHit1Relativeto22.cy + rpHit1Relativeto22.yr) * 24.0 - rpHit1Relativeto22.hei * 0.5 + superbite2Area3.y;
                                        }
                                    }
                                    var756 = (entity.cy + entity.yr) * 24.0 - entity.hei * 0.5 < rpHit1Var595 + superbite2Area3.heiPx * 0.5 + entity.radius * 0.75;
                                } else {
                                    var756 = false;
                                }
                            }
                        }
                    }
                    if (var756) {
                        var var1385: en.mob.S_LilStaphy;
                        var1385 = this;
                        var item4: tool.InventItem;
                        item4 = var1385.item;
                        var var1387: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
                        var1387 = inf1;
                        var power4: Dynamic;
                        power4 = var1387.power;
                        var var1392: Float;
                        var trR1_var2: libs.Rand = null;
                        var trR1_var3: Bool = false;
                        if (power4 == null) {
                            var1392 = 0.0;
                        } else {
                            var trR1_typeof2: Type.ValueType = Type.typeof(power4);
                            switch (trR1_typeof2) {
                                case TInt, TFloat:
                                    var1392 = cast(power4, Float);
                                case TBool:
                                    var1392 = (cast(power4, Bool) == true ? 1.0 : 0.0);
                                case TClass(Array):
                                    var trR1_var15: Array<Float>;
                                    trR1_var15 = power4;
                                    if (trR1_var15.length == 1) {
                                        if (trR1_var3 || Cdb.NO_RANDOM) {
                                            var1392 = trR1_var15[0];
                                        } else {
                                            var trR1_var41: Float = trR1_var15[0];
                                            var trR1_var19: Float;
                                            if (trR1_var2 == null) {
                                                trR1_var19 = 0.9 + Math.random() * 0.20000000000000007;
                                            } else {
                                                var trR1_var51: Float = (trR1_var2.seed * 16807.0) % 2147483647.0;
                                                trR1_var2.seed = trR1_var51;
                                                trR1_var19 = 0.9 + ((Std.int(trR1_var51) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                            }
                                            var trR1_var63: Float = trR1_var41 * trR1_var19;
                                            var1392 = (Type.typeof(trR1_var15[0]) == Type.ValueType.TInt ? Std.int((trR1_var63 > 0.0 ? trR1_var63 + 0.5 : (trR1_var63 < 0.0 ? trR1_var63 - 0.5 : 0.0))) : trR1_var63);
                                        }
                                    } else {
                                        if (trR1_var3) {
                                            var1392 = (trR1_var15[0] + trR1_var15[1]) * 0.5;
                                        } else {
                                            if (trR1_var2 == null) {
                                                var trR1_var94: Float = trR1_var15[0];
                                                var trR1_var100: Float = trR1_var15[1];
                                                var1392 = trR1_var94 + Math.random() * (trR1_var100 - trR1_var94);
                                            } else {
                                                var trR1_var110: Float = trR1_var15[0];
                                                var trR1_var118: Float = (trR1_var2.seed * 16807.0) % 2147483647.0;
                                                trR1_var2.seed = trR1_var118;
                                                var1392 = trR1_var110 + ((Std.int(trR1_var118) & 1073741823) : Int) % 10007 / 10007.0 * (trR1_var15[1] - trR1_var110);
                                            }
                                        }
                                    }
                                case TClass(String):
                                    var1392 = cast(Std.parseInt("0x" + (power4 == null ? null : Std.string(power4)).substr(1, 999)), Int);
                                default:
                                    var1392 = 0.0;
                            }
                        }
                        var var1530: en.mob.S_LilStaphy;
                        var1530 = this;
                        atk = tool.atk.AttackUtils.createFromHeroItem(var1530, item4, var1392);
                        tool.atk.AttackUtils.hit(atk, entity);
                    }
                }
            }
        };
        var inf2: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("bite1");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf2);
        atk.addFrontCircle(inf2.radius, false, null);
        atk.canUse = function(): Bool {
            if (!this.get_isGrownUp()) {
                return !this.superbite;
            }
            return false;
        };
        atk.dynOnChargeStart = function(): Void { atk.playChargeSfx(null, null); };
        atk.dynOnAttackAnim = () -> {
            var play2: AnimManager = this.spr.get_anim().play(inf2.execAnim, null, null);
            if (!play2.destroyed && play2.stack.length > 0) {
                play2.stack[play2.stack.length - 1].speed = cast(inf2.execAnimSpd, Float);
            }
            atk.playReleaseSfx(null, null);
            return;
        };
        atk.dynOnTouchEntity = (inf) -> {
            var var12: Float;
            var typeof2: Type.ValueType;
            var var34: String;
            var var22: Array<Float>;
            var var55: Float;
            var var26: Float;
            var var65: Float;
            var var77: Float;
            var var90: Float;
            var var108: Float;
            var var124: Float;
            var var132: Float;
            if (this.aTarget != null && inf == this.aTarget) {
                var item2: tool.InventItem = this.item;
                var power2: Dynamic = inf2.power;
                var trR4_var2: libs.Rand = null;
                var trR4_var3: Bool = false;
                if (power2 == null) {
                    var12 = 0.0;
                } else {
                    var trR4_typeof2: Type.ValueType = Type.typeof(power2);
                    switch (trR4_typeof2) {
                        case TInt, TFloat:
                            var12 = cast(power2, Float);
                        case TBool:
                            var12 = (cast(power2, Bool) == true ? 1.0 : 0.0);
                        case TClass(Array):
                            var trR4_var15: Array<Float>;
                            trR4_var15 = power2;
                            if (trR4_var15.length == 1) {
                                if (trR4_var3 || Cdb.NO_RANDOM) {
                                    var12 = trR4_var15[0];
                                } else {
                                    var trR4_var41: Float = trR4_var15[0];
                                    var trR4_var19: Float;
                                    if (trR4_var2 == null) {
                                        trR4_var19 = 0.9 + Math.random() * 0.20000000000000007;
                                    } else {
                                        var trR4_var51: Float = (trR4_var2.seed * 16807.0) % 2147483647.0;
                                        trR4_var2.seed = trR4_var51;
                                        trR4_var19 = 0.9 + ((Std.int(trR4_var51) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                    }
                                    var trR4_var63: Float = trR4_var41 * trR4_var19;
                                    var12 = (Type.typeof(trR4_var15[0]) == Type.ValueType.TInt ? Std.int((trR4_var63 > 0.0 ? trR4_var63 + 0.5 : (trR4_var63 < 0.0 ? trR4_var63 - 0.5 : 0.0))) : trR4_var63);
                                }
                            } else {
                                if (trR4_var3) {
                                    var12 = (trR4_var15[0] + trR4_var15[1]) * 0.5;
                                } else {
                                    if (trR4_var2 == null) {
                                        var trR4_var94: Float = trR4_var15[0];
                                        var trR4_var100: Float = trR4_var15[1];
                                        var12 = trR4_var94 + Math.random() * (trR4_var100 - trR4_var94);
                                    } else {
                                        var trR4_var110: Float = trR4_var15[0];
                                        var trR4_var118: Float = (trR4_var2.seed * 16807.0) % 2147483647.0;
                                        trR4_var2.seed = trR4_var118;
                                        var12 = trR4_var110 + ((Std.int(trR4_var118) & 1073741823) : Int) % 10007 / 10007.0 * (trR4_var15[1] - trR4_var110);
                                    }
                                }
                            }
                        case TClass(String):
                            var12 = cast(Std.parseInt("0x" + (power2 == null ? null : Std.string(power2)).substr(1, 999)), Int);
                        default:
                            var12 = 0.0;
                    }
                }
                var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroItem(this, item2, var12);
                var length2: Int = this.aTarget.affects[89].length;
                if (length2 > 0) {
                    atk.addTag(2);
                }
                tool.atk.AttackUtils.hit(atk, this.aTarget);
                if (atk.isSuccess()) {
                    this.get_evoCounterItem().setItemLevel(this.get_evoCounterItem().getRawItemLevel() + 1);
                }
            }
            return;
        };
        var inf3: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("bite2");
        var atk1: tool.skill.OldMobSkill = super.createOldMobSkill(inf3);
        atk1.addFrontCircle(inf3.radius, false, null);
        atk1.canUse = function(): Bool {
            if (this.get_isGrownUp()) {
                return !this.superbite;
            }
            return false;
        };
        atk1.dynOnChargeStart = function(): Void { atk1.playChargeSfx(null, null); };
        atk1.dynOnAttackAnim = () -> {
            var play2: AnimManager = this.spr.get_anim().play(inf3.execAnim, null, null);
            if (!play2.destroyed && play2.stack.length > 0) {
                play2.stack[play2.stack.length - 1].speed = cast(inf3.execAnimSpd, Float);
            }
            atk1.playReleaseSfx(null, null);
            return;
        };
        atk1.dynOnTouchEntity = (inf) -> {
            var var12: Float;
            var typeof2: Type.ValueType;
            var var34: String;
            var var22: Array<Float>;
            var var53: Float;
            var var26: Float;
            var var63: Float;
            var var75: Float;
            var var88: Float;
            var var106: Float;
            var var122: Float;
            var var130: Float;
            if (this.aTarget != null && inf == this.aTarget) {
                var item2: tool.InventItem = this.item;
                var power2: Dynamic = inf3.power;
                var trR5_var2: libs.Rand = null;
                var trR5_var3: Bool = false;
                if (power2 == null) {
                    var12 = 0.0;
                } else {
                    var trR5_typeof2: Type.ValueType = Type.typeof(power2);
                    switch (trR5_typeof2) {
                        case TInt, TFloat:
                            var12 = cast(power2, Float);
                        case TBool:
                            var12 = (cast(power2, Bool) == true ? 1.0 : 0.0);
                        case TClass(Array):
                            var trR5_var15: Array<Float>;
                            trR5_var15 = power2;
                            if (trR5_var15.length == 1) {
                                if (trR5_var3 || Cdb.NO_RANDOM) {
                                    var12 = trR5_var15[0];
                                } else {
                                    var trR5_var41: Float = trR5_var15[0];
                                    var trR5_var19: Float;
                                    if (trR5_var2 == null) {
                                        trR5_var19 = 0.9 + Math.random() * 0.20000000000000007;
                                    } else {
                                        var trR5_var51: Float = (trR5_var2.seed * 16807.0) % 2147483647.0;
                                        trR5_var2.seed = trR5_var51;
                                        trR5_var19 = 0.9 + ((Std.int(trR5_var51) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                    }
                                    var trR5_var63: Float = trR5_var41 * trR5_var19;
                                    var12 = (Type.typeof(trR5_var15[0]) == Type.ValueType.TInt ? Std.int((trR5_var63 > 0.0 ? trR5_var63 + 0.5 : (trR5_var63 < 0.0 ? trR5_var63 - 0.5 : 0.0))) : trR5_var63);
                                }
                            } else {
                                if (trR5_var3) {
                                    var12 = (trR5_var15[0] + trR5_var15[1]) * 0.5;
                                } else {
                                    if (trR5_var2 == null) {
                                        var trR5_var94: Float = trR5_var15[0];
                                        var trR5_var100: Float = trR5_var15[1];
                                        var12 = trR5_var94 + Math.random() * (trR5_var100 - trR5_var94);
                                    } else {
                                        var trR5_var110: Float = trR5_var15[0];
                                        var trR5_var118: Float = (trR5_var2.seed * 16807.0) % 2147483647.0;
                                        trR5_var2.seed = trR5_var118;
                                        var12 = trR5_var110 + ((Std.int(trR5_var118) & 1073741823) : Int) % 10007 / 10007.0 * (trR5_var15[1] - trR5_var110);
                                    }
                                }
                            }
                        case TClass(String):
                            var12 = cast(Std.parseInt("0x" + (power2 == null ? null : Std.string(power2)).substr(1, 999)), Int);
                        default:
                            var12 = 0.0;
                    }
                }
                var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroItem(this, item2, var12);
                var length2: Int = this.aTarget.affects[89].length;
                if (length2 > 0) {
                    atk.addTag(2);
                }
                tool.atk.AttackUtils.hit(atk, this.aTarget);
            }
            return;
        };
    }

    public function setPawsForJumping(): Void {
        for (i in 0...((this.get_isGrownUp() ? 8 : 4))) {
            var paw: en.mob.AnimatedPaw;
            paw = this.paws[i];
            paw.setRelativeToParent();
        }
    }

    public function setPawsForWalking(): Void {
        for (i in 0...((this.get_isGrownUp() ? 8 : 4))) {
            var paw: en.mob.AnimatedPaw;
            paw = this.paws[i];
            paw.unsetRelativeToParent();
            paw.moveTo = super.chooseAnchoredPoint((this.get_isGrownUp() ? 4 : 2), null, null);
            var pawMoveTo: tool.FPoint;
            pawMoveTo = paw.moveTo;
            var x2: Float;
            x2 = pawMoveTo.x;
            pawMoveTo.x += Std.random(13) * (Std.random(2) * 2 - 1);
            paw.moveFrom = paw.anchoredPoint;
            paw.state = en.mob.PawState.Moving;
            var pawCd: tool.Cooldown;
            pawCd = paw.cd;
            var var43: Float;
            var43 = Math.ffloor(0.05 * paw.cd.baseFps * 1000.0) / 1000.0;
            var fastCheck2: haxe.ds.IntMap<tool.Cooldown.CdInst>;
            fastCheck2 = pawCd.fastCheck;
            var get2: tool.Cooldown.CdInst;
            get2 = pawCd.fastCheck.get(945815552);
            if (get2 != null && var43 < get2.frames && false) {
                continue;
            }
            if (var43 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    pawCd.cdList.remove(get2);
                    get2.frames = 0.0;
                    pawCd.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var43;
                } else {
                    var cdInst: tool.Cooldown.CdInst;
                    cdInst = new tool.Cooldown.CdInst(945815552, var43);
                    pawCd.fastCheck.set(945815552, cdInst);
                    pawCd.cdList.push(cdInst);
                }
            }
        }
    }

    public override function canBuff(): Bool {
        return super.canBuff() && !this.cd.fastCheck.exists(471859200) && !this.cd.fastCheck.exists(73400320) && this.aTarget != null;
    }

    public override function onBuff(): Void {
        super.interruptSkills();
        var var28: Bool;
        if (this.get_isGrownUp()) {
            var superbite2Area2: tool.Area = this.superbite2Area;
            var aTarget2: Entity = this.aTarget;
            if (aTarget2.life > 0 && !aTarget2.destroyed) {
                if (aTarget2.useRectHitbox) {
                    if (superbite2Area2.isCircle) {
                        var var10: Float;
                        if (superbite2Area2.relativeTo == null) {
                            var10 = superbite2Area2.x;
                        } else {
                            var relativeTo2: Entity;
                            relativeTo2 = superbite2Area2.relativeTo;
                            var10 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + superbite2Area2.x * superbite2Area2.relativeTo.dir;
                        }
                        var var15: Bool;
                        if (var10 >= (aTarget2.cx + aTarget2.xr) * 24.0 - aTarget2.radius - superbite2Area2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                            var var58: Float;
                            if (superbite2Area2.relativeTo == null) {
                                var58 = superbite2Area2.x;
                            } else {
                                var relativeTo3: Entity;
                                relativeTo3 = superbite2Area2.relativeTo;
                                var58 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + superbite2Area2.x * superbite2Area2.relativeTo.dir;
                            }
                            var15 = var58 < (aTarget2.cx + aTarget2.xr) * 24.0 + aTarget2.radius + superbite2Area2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var15 = false;
                        }
                        var var20: Bool;
                        if (var15) {
                            var var89: Float;
                            if (superbite2Area2.relativeTo == null) {
                                var89 = superbite2Area2.y;
                            } else {
                                if (superbite2Area2.relativeTo.affects[0].length > 0) {
                                    var relativeTo4: Entity;
                                    relativeTo4 = superbite2Area2.relativeTo;
                                    var89 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - superbite2Area2.relativeTo.hei * 0.5 + superbite2Area2.y;
                                } else {
                                    var relativeTo5: Entity;
                                    relativeTo5 = superbite2Area2.relativeTo;
                                    var89 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + superbite2Area2.y;
                                }
                            }
                            var20 = var89 >= (aTarget2.cy + aTarget2.yr) * 24.0 - aTarget2.hei * 0.5 - aTarget2.hei * 0.5 - superbite2Area2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var20 = false;
                        }
                        if (var20) {
                            var var146: Float;
                            if (superbite2Area2.relativeTo == null) {
                                var146 = superbite2Area2.y;
                            } else {
                                if (superbite2Area2.relativeTo.affects[0].length > 0) {
                                    var relativeTo6: Entity;
                                    relativeTo6 = superbite2Area2.relativeTo;
                                    var146 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - superbite2Area2.relativeTo.hei * 0.5 + superbite2Area2.y;
                                } else {
                                    var relativeTo7: Entity;
                                    relativeTo7 = superbite2Area2.relativeTo;
                                    var146 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + superbite2Area2.y;
                                }
                            }
                            var28 = var146 < (aTarget2.cy + aTarget2.yr) * 24.0 - aTarget2.hei * 0.5 + aTarget2.hei * 0.5 + superbite2Area2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var28 = false;
                        }
                    } else {
                        var var208: Float;
                        if (superbite2Area2.relativeTo == null) {
                            var208 = superbite2Area2.x;
                        } else {
                            var relativeTo8: Entity;
                            relativeTo8 = superbite2Area2.relativeTo;
                            var208 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + superbite2Area2.x * superbite2Area2.relativeTo.dir;
                        }
                        var var259: Bool;
                        if (var208 >= (aTarget2.cx + aTarget2.xr) * 24.0 - aTarget2.radius - superbite2Area2.widPx * 0.5) {
                            var var234: Float;
                            if (superbite2Area2.relativeTo == null) {
                                var234 = superbite2Area2.x;
                            } else {
                                var relativeTo9: Entity;
                                relativeTo9 = superbite2Area2.relativeTo;
                                var234 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + superbite2Area2.x * superbite2Area2.relativeTo.dir;
                            }
                            var259 = var234 < (aTarget2.cx + aTarget2.xr) * 24.0 + aTarget2.radius + superbite2Area2.widPx * 0.5;
                        } else {
                            var259 = false;
                        }
                        var var314: Bool;
                        if (var259) {
                            var var261: Float;
                            if (superbite2Area2.relativeTo == null) {
                                var261 = superbite2Area2.y;
                            } else {
                                if (superbite2Area2.relativeTo.affects[0].length > 0) {
                                    var relativeTo10: Entity;
                                    relativeTo10 = superbite2Area2.relativeTo;
                                    var261 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - superbite2Area2.relativeTo.hei * 0.5 + superbite2Area2.y;
                                } else {
                                    var relativeTo11: Entity;
                                    relativeTo11 = superbite2Area2.relativeTo;
                                    var261 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + superbite2Area2.y;
                                }
                            }
                            var314 = var261 >= (aTarget2.cy + aTarget2.yr) * 24.0 - aTarget2.hei * 0.5 - aTarget2.hei * 0.5 - superbite2Area2.heiPx * 0.5;
                        } else {
                            var314 = false;
                        }
                        if (var314) {
                            var var316: Float;
                            if (superbite2Area2.relativeTo == null) {
                                var316 = superbite2Area2.y;
                            } else {
                                if (superbite2Area2.relativeTo.affects[0].length > 0) {
                                    var relativeTo12: Entity;
                                    relativeTo12 = superbite2Area2.relativeTo;
                                    var316 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - superbite2Area2.relativeTo.hei * 0.5 + superbite2Area2.y;
                                } else {
                                    var relativeTo13: Entity;
                                    relativeTo13 = superbite2Area2.relativeTo;
                                    var316 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + superbite2Area2.y;
                                }
                            }
                            var28 = var316 < (aTarget2.cy + aTarget2.yr) * 24.0 - aTarget2.hei * 0.5 + aTarget2.hei * 0.5 + superbite2Area2.heiPx * 0.5;
                        } else {
                            var28 = false;
                        }
                    }
                } else {
                    if (superbite2Area2.isCircle) {
                        var var9: Float;
                        if (superbite2Area2.relativeTo == null) {
                            var9 = superbite2Area2.x;
                        } else {
                            var relativeTo14: Entity;
                            relativeTo14 = superbite2Area2.relativeTo;
                            var9 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + superbite2Area2.x * superbite2Area2.relativeTo.dir;
                        }
                        var var389: Float;
                        if (superbite2Area2.relativeTo == null) {
                            var389 = superbite2Area2.y;
                        } else {
                            if (superbite2Area2.relativeTo.affects[0].length > 0) {
                                var relativeTo15: Entity;
                                relativeTo15 = superbite2Area2.relativeTo;
                                var389 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - superbite2Area2.relativeTo.hei * 0.5 + superbite2Area2.y;
                            } else {
                                var relativeTo16: Entity;
                                relativeTo16 = superbite2Area2.relativeTo;
                                var389 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + superbite2Area2.y;
                            }
                        }
                        var var431: Float;
                        var431 = (aTarget2.cx + aTarget2.xr) * 24.0;
                        var var441: Float;
                        var441 = (aTarget2.cy + aTarget2.yr) * 24.0 - aTarget2.hei * 0.5;
                        var28 = (var9 - var431) * (var9 - var431) + (var389 - var441) * (var389 - var441) <= (superbite2Area2.widPx / 24.0 * 24.0 * 0.5 + aTarget2.radius) * (superbite2Area2.widPx / 24.0 * 24.0 * 0.5 + aTarget2.radius);
                    } else {
                        var var469: Float;
                        if (superbite2Area2.relativeTo == null) {
                            var469 = superbite2Area2.x;
                        } else {
                            var relativeTo17: Entity;
                            relativeTo17 = superbite2Area2.relativeTo;
                            var469 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + superbite2Area2.x * superbite2Area2.relativeTo.dir;
                        }
                        var var527: Bool;
                        if ((aTarget2.cx + aTarget2.xr) * 24.0 >= var469 - superbite2Area2.widPx * 0.5 - aTarget2.radius * 0.75) {
                            var var499: Float;
                            if (superbite2Area2.relativeTo == null) {
                                var499 = superbite2Area2.x;
                            } else {
                                var relativeTo18: Entity;
                                relativeTo18 = superbite2Area2.relativeTo;
                                var499 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + superbite2Area2.x * superbite2Area2.relativeTo.dir;
                            }
                            var527 = (aTarget2.cx + aTarget2.xr) * 24.0 < var499 + superbite2Area2.widPx * 0.5 + aTarget2.radius * 0.75;
                        } else {
                            var527 = false;
                        }
                        var var585: Bool;
                        if (var527) {
                            var var530: Float;
                            if (superbite2Area2.relativeTo == null) {
                                var530 = superbite2Area2.y;
                            } else {
                                if (superbite2Area2.relativeTo.affects[0].length > 0) {
                                    var relativeTo19: Entity;
                                    relativeTo19 = superbite2Area2.relativeTo;
                                    var530 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - superbite2Area2.relativeTo.hei * 0.5 + superbite2Area2.y;
                                } else {
                                    var relativeTo20: Entity;
                                    relativeTo20 = superbite2Area2.relativeTo;
                                    var530 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + superbite2Area2.y;
                                }
                            }
                            var585 = (aTarget2.cy + aTarget2.yr) * 24.0 - aTarget2.hei * 0.5 >= var530 - superbite2Area2.heiPx * 0.5 - aTarget2.radius * 0.75;
                        } else {
                            var585 = false;
                        }
                        if (var585) {
                            var var588: Float;
                            if (superbite2Area2.relativeTo == null) {
                                var588 = superbite2Area2.y;
                            } else {
                                if (superbite2Area2.relativeTo.affects[0].length > 0) {
                                    var relativeTo21: Entity;
                                    relativeTo21 = superbite2Area2.relativeTo;
                                    var588 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - superbite2Area2.relativeTo.hei * 0.5 + superbite2Area2.y;
                                } else {
                                    var relativeTo22: Entity;
                                    relativeTo22 = superbite2Area2.relativeTo;
                                    var588 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + superbite2Area2.y;
                                }
                            }
                            var28 = (aTarget2.cy + aTarget2.yr) * 24.0 - aTarget2.hei * 0.5 < var588 + superbite2Area2.heiPx * 0.5 + aTarget2.radius * 0.75;
                        } else {
                            var28 = false;
                        }
                    }
                }
            } else {
                var28 = false;
            }
        } else {
            var28 = false;
        }
        if (var28) {
            this.superbite2.prepare(null);
        } else {
            var var654: Bool;
            if (!this.get_isGrownUp()) {
                var superbite1Area2: tool.Area;
                superbite1Area2 = this.superbite1Area;
                var aTarget3: Entity;
                aTarget3 = this.aTarget;
                if (aTarget3.life > 0 && !aTarget3.destroyed) {
                    if (aTarget3.useRectHitbox) {
                        if (superbite1Area2.isCircle) {
                            var var658: Float;
                            if (superbite1Area2.relativeTo == null) {
                                var658 = superbite1Area2.x;
                            } else {
                                var relativeTo23: Entity;
                                relativeTo23 = superbite1Area2.relativeTo;
                                var658 = (relativeTo23.cx + relativeTo23.xr) * 24.0 + superbite1Area2.x * superbite1Area2.relativeTo.dir;
                            }
                            var var721: Bool;
                            if (var658 >= (aTarget3.cx + aTarget3.xr) * 24.0 - aTarget3.radius - superbite1Area2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                var var690: Float;
                                if (superbite1Area2.relativeTo == null) {
                                    var690 = superbite1Area2.x;
                                } else {
                                    var relativeTo24: Entity;
                                    relativeTo24 = superbite1Area2.relativeTo;
                                    var690 = (relativeTo24.cx + relativeTo24.xr) * 24.0 + superbite1Area2.x * superbite1Area2.relativeTo.dir;
                                }
                                var721 = var690 < (aTarget3.cx + aTarget3.xr) * 24.0 + aTarget3.radius + superbite1Area2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var721 = false;
                            }
                            var var25: Bool;
                            if (var721) {
                                var var723: Float;
                                if (superbite1Area2.relativeTo == null) {
                                    var723 = superbite1Area2.y;
                                } else {
                                    if (superbite1Area2.relativeTo.affects[0].length > 0) {
                                        var relativeTo25: Entity;
                                        relativeTo25 = superbite1Area2.relativeTo;
                                        var723 = (relativeTo25.cy + relativeTo25.yr) * 24.0 - superbite1Area2.relativeTo.hei * 0.5 + superbite1Area2.y;
                                    } else {
                                        var relativeTo26: Entity;
                                        relativeTo26 = superbite1Area2.relativeTo;
                                        var723 = (relativeTo26.cy + relativeTo26.yr) * 24.0 - relativeTo26.hei * 0.5 + superbite1Area2.y;
                                    }
                                }
                                var25 = var723 >= (aTarget3.cy + aTarget3.yr) * 24.0 - aTarget3.hei * 0.5 - aTarget3.hei * 0.5 - superbite1Area2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var25 = false;
                            }
                            if (var25) {
                                var var783: Float;
                                if (superbite1Area2.relativeTo == null) {
                                    var783 = superbite1Area2.y;
                                } else {
                                    if (superbite1Area2.relativeTo.affects[0].length > 0) {
                                        var relativeTo27: Entity;
                                        relativeTo27 = superbite1Area2.relativeTo;
                                        var783 = (relativeTo27.cy + relativeTo27.yr) * 24.0 - superbite1Area2.relativeTo.hei * 0.5 + superbite1Area2.y;
                                    } else {
                                        var relativeTo28: Entity;
                                        relativeTo28 = superbite1Area2.relativeTo;
                                        var783 = (relativeTo28.cy + relativeTo28.yr) * 24.0 - relativeTo28.hei * 0.5 + superbite1Area2.y;
                                    }
                                }
                                var654 = var783 < (aTarget3.cy + aTarget3.yr) * 24.0 - aTarget3.hei * 0.5 + aTarget3.hei * 0.5 + superbite1Area2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var654 = false;
                            }
                        } else {
                            var var845: Float;
                            if (superbite1Area2.relativeTo == null) {
                                var845 = superbite1Area2.x;
                            } else {
                                var relativeTo29: Entity;
                                relativeTo29 = superbite1Area2.relativeTo;
                                var845 = (relativeTo29.cx + relativeTo29.xr) * 24.0 + superbite1Area2.x * superbite1Area2.relativeTo.dir;
                            }
                            var var896: Bool;
                            if (var845 >= (aTarget3.cx + aTarget3.xr) * 24.0 - aTarget3.radius - superbite1Area2.widPx * 0.5) {
                                var var871: Float;
                                if (superbite1Area2.relativeTo == null) {
                                    var871 = superbite1Area2.x;
                                } else {
                                    var relativeTo30: Entity;
                                    relativeTo30 = superbite1Area2.relativeTo;
                                    var871 = (relativeTo30.cx + relativeTo30.xr) * 24.0 + superbite1Area2.x * superbite1Area2.relativeTo.dir;
                                }
                                var896 = var871 < (aTarget3.cx + aTarget3.xr) * 24.0 + aTarget3.radius + superbite1Area2.widPx * 0.5;
                            } else {
                                var896 = false;
                            }
                            var var951: Bool;
                            if (var896) {
                                var var898: Float;
                                if (superbite1Area2.relativeTo == null) {
                                    var898 = superbite1Area2.y;
                                } else {
                                    if (superbite1Area2.relativeTo.affects[0].length > 0) {
                                        var relativeTo31: Entity;
                                        relativeTo31 = superbite1Area2.relativeTo;
                                        var898 = (relativeTo31.cy + relativeTo31.yr) * 24.0 - superbite1Area2.relativeTo.hei * 0.5 + superbite1Area2.y;
                                    } else {
                                        var relativeTo32: Entity;
                                        relativeTo32 = superbite1Area2.relativeTo;
                                        var898 = (relativeTo32.cy + relativeTo32.yr) * 24.0 - relativeTo32.hei * 0.5 + superbite1Area2.y;
                                    }
                                }
                                var951 = var898 >= (aTarget3.cy + aTarget3.yr) * 24.0 - aTarget3.hei * 0.5 - aTarget3.hei * 0.5 - superbite1Area2.heiPx * 0.5;
                            } else {
                                var951 = false;
                            }
                            if (var951) {
                                var var953: Float;
                                if (superbite1Area2.relativeTo == null) {
                                    var953 = superbite1Area2.y;
                                } else {
                                    if (superbite1Area2.relativeTo.affects[0].length > 0) {
                                        var relativeTo33: Entity;
                                        relativeTo33 = superbite1Area2.relativeTo;
                                        var953 = (relativeTo33.cy + relativeTo33.yr) * 24.0 - superbite1Area2.relativeTo.hei * 0.5 + superbite1Area2.y;
                                    } else {
                                        var relativeTo34: Entity;
                                        relativeTo34 = superbite1Area2.relativeTo;
                                        var953 = (relativeTo34.cy + relativeTo34.yr) * 24.0 - relativeTo34.hei * 0.5 + superbite1Area2.y;
                                    }
                                }
                                var654 = var953 < (aTarget3.cy + aTarget3.yr) * 24.0 - aTarget3.hei * 0.5 + aTarget3.hei * 0.5 + superbite1Area2.heiPx * 0.5;
                            } else {
                                var654 = false;
                            }
                        }
                    } else {
                        if (superbite1Area2.isCircle) {
                            var var1011: Float;
                            if (superbite1Area2.relativeTo == null) {
                                var1011 = superbite1Area2.x;
                            } else {
                                var relativeTo35: Entity;
                                relativeTo35 = superbite1Area2.relativeTo;
                                var1011 = (relativeTo35.cx + relativeTo35.xr) * 24.0 + superbite1Area2.x * superbite1Area2.relativeTo.dir;
                            }
                            var var1027: Float;
                            if (superbite1Area2.relativeTo == null) {
                                var1027 = superbite1Area2.y;
                            } else {
                                if (superbite1Area2.relativeTo.affects[0].length > 0) {
                                    var relativeTo36: Entity;
                                    relativeTo36 = superbite1Area2.relativeTo;
                                    var1027 = (relativeTo36.cy + relativeTo36.yr) * 24.0 - superbite1Area2.relativeTo.hei * 0.5 + superbite1Area2.y;
                                } else {
                                    var relativeTo37: Entity;
                                    relativeTo37 = superbite1Area2.relativeTo;
                                    var1027 = (relativeTo37.cy + relativeTo37.yr) * 24.0 - relativeTo37.hei * 0.5 + superbite1Area2.y;
                                }
                            }
                            var var1069: Float;
                            var1069 = (aTarget3.cx + aTarget3.xr) * 24.0;
                            var var1079: Float;
                            var1079 = (aTarget3.cy + aTarget3.yr) * 24.0 - aTarget3.hei * 0.5;
                            var654 = (var1011 - var1069) * (var1011 - var1069) + (var1027 - var1079) * (var1027 - var1079) <= (superbite1Area2.widPx / 24.0 * 24.0 * 0.5 + aTarget3.radius) * (superbite1Area2.widPx / 24.0 * 24.0 * 0.5 + aTarget3.radius);
                        } else {
                            var var1109: Float;
                            if (superbite1Area2.relativeTo == null) {
                                var1109 = superbite1Area2.x;
                            } else {
                                var relativeTo38: Entity;
                                relativeTo38 = superbite1Area2.relativeTo;
                                var1109 = (relativeTo38.cx + relativeTo38.xr) * 24.0 + superbite1Area2.x * superbite1Area2.relativeTo.dir;
                            }
                            var var1167: Bool;
                            if ((aTarget3.cx + aTarget3.xr) * 24.0 >= var1109 - superbite1Area2.widPx * 0.5 - aTarget3.radius * 0.75) {
                                var var1139: Float;
                                if (superbite1Area2.relativeTo == null) {
                                    var1139 = superbite1Area2.x;
                                } else {
                                    var relativeTo39: Entity;
                                    relativeTo39 = superbite1Area2.relativeTo;
                                    var1139 = (relativeTo39.cx + relativeTo39.xr) * 24.0 + superbite1Area2.x * superbite1Area2.relativeTo.dir;
                                }
                                var1167 = (aTarget3.cx + aTarget3.xr) * 24.0 < var1139 + superbite1Area2.widPx * 0.5 + aTarget3.radius * 0.75;
                            } else {
                                var1167 = false;
                            }
                            var var1225: Bool;
                            if (var1167) {
                                var var1170: Float;
                                if (superbite1Area2.relativeTo == null) {
                                    var1170 = superbite1Area2.y;
                                } else {
                                    if (superbite1Area2.relativeTo.affects[0].length > 0) {
                                        var relativeTo40: Entity;
                                        relativeTo40 = superbite1Area2.relativeTo;
                                        var1170 = (relativeTo40.cy + relativeTo40.yr) * 24.0 - superbite1Area2.relativeTo.hei * 0.5 + superbite1Area2.y;
                                    } else {
                                        var relativeTo41: Entity;
                                        relativeTo41 = superbite1Area2.relativeTo;
                                        var1170 = (relativeTo41.cy + relativeTo41.yr) * 24.0 - relativeTo41.hei * 0.5 + superbite1Area2.y;
                                    }
                                }
                                var1225 = (aTarget3.cy + aTarget3.yr) * 24.0 - aTarget3.hei * 0.5 >= var1170 - superbite1Area2.heiPx * 0.5 - aTarget3.radius * 0.75;
                            } else {
                                var1225 = false;
                            }
                            if (var1225) {
                                var var1228: Float;
                                if (superbite1Area2.relativeTo == null) {
                                    var1228 = superbite1Area2.y;
                                } else {
                                    if (superbite1Area2.relativeTo.affects[0].length > 0) {
                                        var relativeTo42: Entity;
                                        relativeTo42 = superbite1Area2.relativeTo;
                                        var1228 = (relativeTo42.cy + relativeTo42.yr) * 24.0 - superbite1Area2.relativeTo.hei * 0.5 + superbite1Area2.y;
                                    } else {
                                        var relativeTo43: Entity;
                                        relativeTo43 = superbite1Area2.relativeTo;
                                        var1228 = (relativeTo43.cy + relativeTo43.yr) * 24.0 - relativeTo43.hei * 0.5 + superbite1Area2.y;
                                    }
                                }
                                var654 = (aTarget3.cy + aTarget3.yr) * 24.0 - aTarget3.hei * 0.5 < var1228 + superbite1Area2.heiPx * 0.5 + aTarget3.radius * 0.75;
                            } else {
                                var654 = false;
                            }
                        }
                    }
                } else {
                    var654 = false;
                }
            } else {
                var654 = false;
            }
            if (var654) {
                this.superbite1.prepare(null);
            } else {
                this.tJumpTarget = this.aTarget;
                this.teleJump.prepare(null);
            }
        }
    }

    public override function onTeleJumpEnd(): Void {
        super.onTeleJumpEnd();
        this.setPawsForWalking();
        if (this.tJumpTarget != null && Std.is(this.tJumpTarget, en.Mob)) {
            if (this.get_isGrownUp()) {
                this.superbite2.prepare(null);
            } else {
                this.superbite1.prepare(null);
            }
        }
        this.tJumpTarget = null;
    }

    public override function behaviourAi(): Void {
        if (this.parent.life <= 0 || this.cd.fastCheck.exists(73400320)) {
            return;
        }
        if (this.parent.get_pf() != null && this.parent.get_pf() != super.get_pf()) {
            this.tJumpTarget = this.parent;
            this.teleJump.prepare(null);
        } else {
            if (super.get_pf() != null) {
                if (this.aTarget != null) {
                    this.move.goto(this.aTarget.cx, this.aTarget.cy);
                } else {
                    if (super.shouldFollowParent()) {
                        this.followParent();
                    }
                }
            }
        }
    }

    public function followParent(): Void {
        var targetX: Int = this.parent.cx - this.parent.dir * Std.int(this.followDistance * 2 / 3.0);
        var pf: Platform = super.get_pf();
        var pfEndXR: Int = pf.left + pf.wid - 1;
        var pfEndXL: Int = super.get_pf().left;
        while ((pfEndXR < targetX || targetX < pfEndXL) && targetX != this.parent.cx) {
            targetX += this.parent.dir;
        }
        this.move.goto(targetX, super.get_pf().walkY);
    }

    public override function tpTo(target: Entity): Void {
        if (target != null && this._level != null && !this.cd._hasSetF(490733568, 0.5 * this.cd.baseFps, false)) {
            this.setPawsForJumping();
            this.teleJump.interrupt();
            var cd3: tool.Cooldown = this.cd;
            cd3._unsetK(73400320);
            super.setPosCase(target.cx, target.cy, null, null);
            this.updatePaws();
            this._level.fx.petSpawn(this, 14504226);
            this._level.lAudio.playEventOn(this.getUseSound(), this, null, null, null);
            this.updatePaws();
            this.setPawsForWalking();
        }
    }

    public override function getMoveSpeedMul(): Float {
        return super.getMoveSpeedMul() * super.moveSpeedDistMul();
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        super.onCooldownEnd(k, subIndex);
        if (k == "evolving") {
            var _tween: Tween = this.tw.create_(function(): Dynamic {
                return this.hei;
            }, function(_setV: Dynamic): Void {
                this.hei = cast(_setV, Float);
            }, null, this.grownUpHeight, TType.TElasticEnd, 100.0);
        }
    }

    public override function fixedUpdate(): Void {
        if (this.cd.fastCheck.exists(73400320) && this.tJumpTarget != null && Std.is(this.tJumpTarget, en.Mob)) {
            var jumpDataJumpTo: tool.FPoint = this.teleJump.jumpData.jumpTo;
            var tJumpTarget2: Entity = this.tJumpTarget;
            jumpDataJumpTo.x = (tJumpTarget2.cx + tJumpTarget2.xr) * 24.0;
            jumpDataJumpTo.y = (this.tJumpTarget.cy + 0.95) * 24.0;
        }
        super.fixedUpdate();
    }

    public override function postUpdate(): Void {
        this.t += super.get_tmod();
        super.postUpdate();
        this.updatePaws();
        this.updateWinking();
        if (!this.wasGrouwnUpBefore && this.get_isGrownUp() && !this.cd.fastCheck.exists(950009856)) {
            this.triggerEvolution();
            this.wasGrouwnUpBefore = this.get_isGrownUp();
        }
        if (!this.cd.fastCheck.exists(73400320)) {
            if (this.cd.fastCheck.exists(939524096)) {
                this.collisionMode = CollisionMode.None;
                this.hasGravity = false;
            } else {
                this.collisionMode = CollisionMode.Normal;
                this.hasGravity = true;
            }
        }
        if (this.cd.fastCheck.exists(471859200)) {
            this._level.fx.staphyEvolution(this);
        }
    }

    public function updatePaws(): Void {
        var var101: Bool;
        if (!(Math.abs(this.dx + this.bdx) > 0.0)) {
            var var19: Bool;
            if (this._level != null && (this._level == null ? null : this._level.map) != null) {
                var groundMap: LevelMap = (this._level == null ? null : this._level.map);
                var groundX: Int = this.cx;
                var groundY: Int = this.cy + 1;
                if (!(groundMap.hasColl(groundX, groundY) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0)) {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        var slopeMap: LevelMap = (this._level == null ? null : this._level.map);
                        var slopeX: Int = this.cx;
                        var slopeY: Int = this.cy;
                        var19 = slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0;
                    } else {
                        var19 = false;
                    }
                } else {
                    var19 = true;
                }
            } else {
                var19 = false;
            }
            var101 = !var19 && Math.abs(this.dy + this.bdy) > 0.0;
        } else {
            var101 = true;
        }
        if (var101 && !super.hasSkillCharging() && !super.aiLocked()) {
            var fPoint: tool.FPoint = new tool.FPoint((this.cx + this.xr) * 24.0 + (this.get_isGrownUp() ? 4 : 2) * 24 * (this.dx + this.bdx), (this.cy + this.yr) * 24.0 - this.hei * 0.5 + (this.get_isGrownUp() ? 4 : 2) * 24 * (this.dy + this.bdy));
            for (i in 0...((this.get_isGrownUp() ? 8 : 4))) {
                var paw: en.mob.AnimatedPaw;
                paw = this.paws[i];
                if (paw != null) {
                    var pt: tool.FPoint;
                    pt = paw.anchoredPoint;
                    if (this.cd.fastCheck.exists(943718400) || paw.cd.fastCheck.exists(945815552) || paw.cd.fastCheck.exists(148897792)) {
                        var var193: Float;
                        var193 = (pt.x - (this.cx + this.xr) * 24.0) * (pt.x - (this.cx + this.xr) * 24.0) + (pt.y - ((this.cy + this.yr) * 24.0 - this.hei * 0.5)) * (pt.y - ((this.cy + this.yr) * 24.0 - this.hei * 0.5));
                        if (!((this.get_isGrownUp() ? 4 : 2) * 24 * (this.get_isGrownUp() ? 4 : 2) * 24 < var193)) {
                            continue;
                        }
                    }
                    paw.moveTo = super.chooseAnchoredPoint((this.get_isGrownUp() ? 4 : 2), null, fPoint);
                    var pawMoveTo: tool.FPoint;
                    pawMoveTo = paw.moveTo;
                    pawMoveTo.x += Std.random(13) * (Std.random(2) * 2 - 1);
                    paw.moveFrom = paw.anchoredPoint;
                    paw.state = en.mob.PawState.Moving;
                    var pawCooldown = paw.cd;
                    pawCooldown._setF(945815552, paw.moveCD * paw.cd.baseFps, false);
                    var cd2: tool.Cooldown;
                    cd2 = this.cd;
                    var cd3: tool.Cooldown;
                    cd3 = this.cd;
                    if (this._infos == null) {
                        this._infos = Data.mob.byId.get(this.type);
                    }
                    cd2._setF(943718400, cast(this._infos.props.delay, Float) * cd3.baseFps, false);
                }
            }
        }
        for (i in 0...((this.get_isGrownUp() ? 8 : 4))) {
            if (this.paws[i] != null) {
                this.paws[i].update(this.getMoveSpeedMul());
            }
        }
    }

    public function updateWinking(): Void {
        var cd2: tool.Cooldown = this.cd;
        var var31: Float = this.winkingCD * this.cd.baseFps;
        var var9: Bool;
        if (cd2.fastCheck.exists(947912704)) {
            var9 = true;
        } else {
            cd2._setF(947912704, var31, false);
            var9 = false;
        }
        if (!var9 && !super.hasSkillCharging() && !super.aiLocked()) {
            if (this.get_isGrownUp()) {
                var play2: AnimManager;
                play2 = this.spr.get_anim().play("staphy_2_idleB", null, null);
                if (this._infos == null) {
                    this._infos = Data.mob.byId.get(this.type);
                }
                if (!play2.destroyed && play2.stack.length > 0) {
                    play2.stack[play2.stack.length - 1].speed = cast(this._infos.props.idleAnimSpeed, Float);
                }
            } else {
                var play3: AnimManager;
                play3 = this.spr.get_anim().play("staphy_1_idleB", null, null);
                if (this._infos == null) {
                    this._infos = Data.mob.byId.get(this.type);
                }
                if (!play3.destroyed && play3.stack.length > 0) {
                    play3.stack[play3.stack.length - 1].speed = cast(this._infos.props.idleAnimSpeed, Float);
                }
            }
        }
    }

    public override function onHeroTeleport(): Void {
        super.onHeroTeleport();
        for (i in 0...((this.get_isGrownUp() ? 8 : 4))) {
            var paw: en.mob.AnimatedPaw;
            paw = this.paws[i];
            paw.anchoredPoint = super.chooseAnchoredPoint((this.get_isGrownUp() ? 4 : 2), null, null);
            var pawAnchoredPoint: tool.FPoint;
            pawAnchoredPoint = paw.anchoredPoint;
            pawAnchoredPoint.x += Std.random(13) * (Std.random(2) * 2 - 1);
        }
    }

    public function triggerEvolution(): Void {
        var play2: AnimManager = this.spr.get_anim().play("staphy_evolution", null, null);
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(this._infos.props.speed, Float);
        }
        play2.onEnterFrame = function(k: Int) {
        if (k == 24) {
            this._level.fx.staphyBloodEvolution(this);
        }
    };
        var var84: Int = this.spr.get_anim().stack[0].frames.length * 2;
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        var animLengthS: Float = var84 / (60.0 * cast(this._infos.props.speed, Float));
        super.lockAiS(animLengthS + 0.1);
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(471859200, animLengthS * this.cd.baseFps, false);
        var var121: Int = 0;
        var paws2: Array<en.mob.AnimatedPaw> = cast this.paws;
        while (var121 < paws2.length) {
            var paw: en.mob.AnimatedPaw = paws2[var121];
            var121++;
            paw.dispose();
            paw = null;
        }
        var radius: Int = 15;
        this._level.fx.dispShockWave(super.get_headX(), super.get_headY(), radius * 24, null, null);
        var audioTmp2 = this._level.lAudio;
        var loaderTmp2 = hxd.Res.get_loader();
        audioTmp2.playEventAt((cast loaderTmp2.loadCache("sfx/active/active_staphy_evolve.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        this._level.viewport.shakeS(0.5, 0.5, 0.2);
        var o: tool.Team.TeamIterator;
        if (this._team == null) {
            o = null;
        } else {
            var var155: tool.Team = this._team;
            o = var155.opponentsIterator.reset(var155);
        }
        while (o.hasNext()) {
            var o1: Entity;
            o1 = o.next();
            var var160: Float;
            if (o1 == null) {
                var160 = 99999.0;
            } else {
                var var169: Float = this.cx + this.xr - (o1.cx + o1.xr);
                var var182: Float = this.cy + this.yr - 0.020833333333333332 * this.hei - (o1.cy + o1.yr - 0.020833333333333332 * o1.hei);
                var160 = var169 * var169 + var182 * var182;
            }
            if (radius * radius >= var160) {
                o1.setAffectS(8, animLengthS + 0.1);
            }
        }
        this.initPaws(true);
        var cd3: tool.Cooldown = this.cd;
        cd3._setF(950009856, 99999.0 * this.cd.baseFps, false);
        var adultItem: tool.InventItem = this.get_mainItem().clone(true, "AdultLilStaphyStab");
        tool.log.LogUtils.logInformation('Staphy evolution: {${Std.string(this.get_mainItem())}} -> {${Std.string(adultItem)}}', cast { fileName: "src/en/mob/S_LilStaphy.hx", lineNumber: 649, className: "en.mob.S_LilStaphy", methodName: "triggerEvolution" });
        this._level.game.hero.transformInventoryItem(this.get_mainItem(), adultItem);
        Achievements.setAchievement(EAchievement.FEAT_STAPHY_EVOLVE);
    }

    public function playCustomAnimFx(id: String, inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }): Void {
        var p: HParticle = this._level.fx.allocMultiBatch(this.attackFxSpriteBatchGroup, this._level.fx.makeFxTile(Assets.fxWeapon.getTile(id), null), 0.0, 0.0);
        p.scaleX = this.dir;
        p.scaleY = 1.0;
        p.playAnimAndKill(Assets.fxWeapon, id, inf.execAnimSpd);
    }

    public override function noPetReaction(): Void {
        var parent2: en.Hero = (cast this.parent : en.Hero);
        var var27: String = GetText.inlineL113(Lang.t, "U30_STAFFY_NOPAT", null);
        if (parent2.life > 0 && !parent2.destroyed) {
            parent2.say(var27, null, null, null);
            if (parent2.lastSay != null) {
                var cd2: tool.Cooldown;
                cd2 = parent2.cd;
                var cd3: tool.Cooldown;
                cd3 = parent2.cd;
                var get2: tool.Cooldown.CdInst;
                get2 = parent2.cd.fastCheck.get(226492416);
                var var20: Float = (get2 == null ? 0.0 : get2.frames);
                cd2._setF(226492416, var20 / parent2.cd.baseFps * 0.7 * cd3.baseFps, false);
                parent2.lastSay.hideBg();
                parent2.lastSay.tf.set_textColor(16777215);
            }
        }
    }

    public override function petReaction(): Void {
        var parent2: en.Hero = (cast this.parent : en.Hero);
        var var27: String = GetText.inlineL113(Lang.t, "U30_STAFFY_PAT", null);
        if (parent2.life > 0 && !parent2.destroyed) {
            parent2.say(var27, null, null, null);
            if (parent2.lastSay != null) {
                var cd2: tool.Cooldown;
                cd2 = parent2.cd;
                var cd3: tool.Cooldown;
                cd3 = parent2.cd;
                var get2: tool.Cooldown.CdInst;
                get2 = parent2.cd.fastCheck.get(226492416);
                var var20: Float = (get2 == null ? 0.0 : get2.frames);
                cd2._setF(226492416, var20 / parent2.cd.baseFps * 0.7 * cd3.baseFps, false);
                parent2.lastSay.hideBg();
                parent2.lastSay.tf.set_textColor(16777215);
            }
        }
    }

    public override function getCLID(): Int {
        return en.mob.S_LilStaphy.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        __ctx.addKnownRef(this.tJumpTarget);
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("tJumpTarget");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("Entity"));
        schema.isFinal = hxbit.Serializer.isClassFinal(en.mob.S_LilStaphy.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.winkingCD = 2.0;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        this.tJumpTarget = (cast __ctx.getRef(Entity, Entity.__clid) : Entity);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.S_LilStaphy.__eclids;
    }

    public static function __anon_28531(arg0: __ClosureCtx_13829, inf: Float): Void {
        (switch (arg0) { case __ClosureCtx_13829.Ctx(__param, _): __param; }).playCustomAnimFx("fxStaphy_1_atkB", (switch (arg0) { case __ClosureCtx_13829.Ctx(_, __param): __param; }));
        var opponent: tool.Team.TeamIterator;
        if ((switch (arg0) { case __ClosureCtx_13829.Ctx(__param, _): __param; })._team == null) {
            opponent = null;
        } else {
            var var64: tool.Team = (switch (arg0) { case __ClosureCtx_13829.Ctx(__param, _): __param; })._team;
            opponent = var64.opponentsIterator.reset(var64);
        }
        var atk: tool.atk.AttackData;
        while (opponent.hasNext()) {
            var opponent1: Entity;
            opponent1 = opponent.next();
            var var67: en.mob.S_LilStaphy = (switch (arg0) { case __ClosureCtx_13829.Ctx(__param, _): __param; });
            var superbite1Area2: tool.Area = var67.superbite1Area;
            var var19: Float;
            var var69: Bool;
            if (opponent1.life > 0 && !opponent1.destroyed) {
                if (opponent1.useRectHitbox) {
                    if (superbite1Area2.isCircle) {
                        var var17: Float;
                        if (superbite1Area2.relativeTo == null) {
                            var17 = superbite1Area2.x;
                        } else {
                            var relativeTo3: Entity;
                            relativeTo3 = superbite1Area2.relativeTo;
                            var cx2: Int;
                            cx2 = relativeTo3.cx;
                            var cx3: Float;
                            cx3 = relativeTo3.cx;
                            var19 = relativeTo3.xr;
                            var var76: Float;
                            var76 = (cx3 + var19) * 24.0;
                            var19 = superbite1Area2.x;
                            var relativeTo2: Entity;
                            relativeTo2 = superbite1Area2.relativeTo;
                            var19 *= superbite1Area2.relativeTo.dir;
                            var17 = var76 + var19;
                        }
                        var opponent1Cx: Int;
                        opponent1Cx = opponent1.cx;
                        var19 = opponent1.cx;
                        var opponent1Xr: Float;
                        opponent1Xr = opponent1.xr;
                        var19 += opponent1.xr;
                        var19 *= 24.0;
                        var opponent1Radius: Float;
                        opponent1Radius = opponent1.radius;
                        var19 -= opponent1.radius;
                        var widPx2: Float;
                        widPx2 = superbite1Area2.widPx;
                        var19 -= superbite1Area2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        var var22: Bool;
                        if (var17 >= var19) {
                            if (superbite1Area2.relativeTo == null) {
                                var19 = superbite1Area2.x;
                            } else {
                                var relativeTo4: Entity;
                                relativeTo4 = superbite1Area2.relativeTo;
                                var cx4: Int;
                                cx4 = relativeTo4.cx;
                                var19 = relativeTo4.cx;
                                var xr2: Float;
                                xr2 = relativeTo4.xr;
                                var19 += relativeTo4.xr;
                                var19 *= 24.0;
                                var relativeTo5: Entity;
                                relativeTo5 = superbite1Area2.relativeTo;
                                var19 += superbite1Area2.x * superbite1Area2.relativeTo.dir;
                            }
                            var opponent1Cx2: Int;
                            opponent1Cx2 = opponent1.cx;
                            var opponent1Cx3: Float;
                            opponent1Cx3 = opponent1.cx;
                            var opponent1Xr2: Float;
                            opponent1Xr2 = opponent1.xr;
                            var var105: Float;
                            var105 = (opponent1Cx3 + opponent1.xr) * 24.0;
                            var opponent1Radius2: Float;
                            opponent1Radius2 = opponent1.radius;
                            var var107: Float;
                            var107 = var105 + opponent1.radius;
                            var widPx3: Float;
                            widPx3 = superbite1Area2.widPx;
                            var22 = var19 < var107 + superbite1Area2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var22 = false;
                        }
                        var var27: Bool;
                        if (var22) {
                            if (superbite1Area2.relativeTo == null) {
                                var19 = superbite1Area2.y;
                            } else {
                                var relativeTo6: Entity;
                                relativeTo6 = superbite1Area2.relativeTo;
                                if (superbite1Area2.relativeTo.affects[0].length > 0) {
                                    var relativeTo7: Entity;
                                    relativeTo7 = superbite1Area2.relativeTo;
                                    var cy2: Int;
                                    cy2 = relativeTo7.cy;
                                    var19 = relativeTo7.cy;
                                    var yr2: Float;
                                    yr2 = relativeTo7.yr;
                                    var19 += relativeTo7.yr;
                                    var19 *= 24.0;
                                    var relativeTo8: Entity;
                                    relativeTo8 = superbite1Area2.relativeTo;
                                    var19 -= superbite1Area2.relativeTo.hei * 0.5;
                                    var19 += superbite1Area2.y;
                                } else {
                                    var relativeTo9: Entity;
                                    relativeTo9 = superbite1Area2.relativeTo;
                                    var cy3: Int;
                                    cy3 = relativeTo9.cy;
                                    var19 = relativeTo9.cy;
                                    var yr3: Float;
                                    yr3 = relativeTo9.yr;
                                    var19 += relativeTo9.yr;
                                    var19 *= 24.0;
                                    var hei2: Float;
                                    hei2 = relativeTo9.hei;
                                    var19 -= relativeTo9.hei * 0.5;
                                    var19 += superbite1Area2.y;
                                }
                            }
                            var opponent1Cy: Int;
                            opponent1Cy = opponent1.cy;
                            var opponent1Cy2: Float;
                            opponent1Cy2 = opponent1.cy;
                            var opponent1Yr: Float;
                            opponent1Yr = opponent1.yr;
                            var var146: Float;
                            var146 = (opponent1Cy2 + opponent1.yr) * 24.0;
                            var opponent1Hei: Float;
                            opponent1Hei = opponent1.hei;
                            var var150: Float;
                            var150 = var146 - opponent1.hei * 0.5;
                            var opponent1Hei2: Float;
                            opponent1Hei2 = opponent1.hei;
                            var var154: Float;
                            var154 = var150 - opponent1.hei * 0.5;
                            var widPx4: Float;
                            widPx4 = superbite1Area2.widPx;
                            var27 = var19 >= var154 - superbite1Area2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var27 = false;
                        }
                        if (var27) {
                            if (superbite1Area2.relativeTo == null) {
                                var19 = superbite1Area2.y;
                            } else {
                                var relativeTo10: Entity;
                                relativeTo10 = superbite1Area2.relativeTo;
                                if (superbite1Area2.relativeTo.affects[0].length > 0) {
                                    var relativeTo11: Entity;
                                    relativeTo11 = superbite1Area2.relativeTo;
                                    var cy4: Int;
                                    cy4 = relativeTo11.cy;
                                    var19 = relativeTo11.cy;
                                    var yr4: Float;
                                    yr4 = relativeTo11.yr;
                                    var19 += relativeTo11.yr;
                                    var19 *= 24.0;
                                    var relativeTo12: Entity;
                                    relativeTo12 = superbite1Area2.relativeTo;
                                    var19 -= superbite1Area2.relativeTo.hei * 0.5;
                                    var19 += superbite1Area2.y;
                                } else {
                                    var relativeTo13: Entity;
                                    relativeTo13 = superbite1Area2.relativeTo;
                                    var cy5: Int;
                                    cy5 = relativeTo13.cy;
                                    var19 = relativeTo13.cy;
                                    var yr5: Float;
                                    yr5 = relativeTo13.yr;
                                    var19 += relativeTo13.yr;
                                    var19 *= 24.0;
                                    var hei3: Float;
                                    hei3 = relativeTo13.hei;
                                    var19 -= relativeTo13.hei * 0.5;
                                    var19 += superbite1Area2.y;
                                }
                            }
                            var opponent1Cy3: Int;
                            opponent1Cy3 = opponent1.cy;
                            var opponent1Cy4: Float;
                            opponent1Cy4 = opponent1.cy;
                            var opponent1Yr2: Float;
                            opponent1Yr2 = opponent1.yr;
                            var var197: Float;
                            var197 = (opponent1Cy4 + opponent1.yr) * 24.0;
                            var opponent1Hei3: Float;
                            opponent1Hei3 = opponent1.hei;
                            var var201: Float;
                            var201 = var197 - opponent1.hei * 0.5;
                            var opponent1Hei4: Float;
                            opponent1Hei4 = opponent1.hei;
                            var var205: Float;
                            var205 = var201 + opponent1.hei * 0.5;
                            var widPx5: Float;
                            widPx5 = superbite1Area2.widPx;
                            var69 = var19 < var205 + superbite1Area2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var69 = false;
                        }
                    } else {
                        var var219: Float;
                        if (superbite1Area2.relativeTo == null) {
                            var219 = superbite1Area2.x;
                        } else {
                            var relativeTo14: Entity;
                            relativeTo14 = superbite1Area2.relativeTo;
                            var cx5: Int;
                            cx5 = relativeTo14.cx;
                            var cx6: Float;
                            cx6 = relativeTo14.cx;
                            var19 = relativeTo14.xr;
                            var var224: Float;
                            var224 = (cx6 + var19) * 24.0;
                            var19 = superbite1Area2.x;
                            var relativeTo15: Entity;
                            relativeTo15 = superbite1Area2.relativeTo;
                            var19 *= superbite1Area2.relativeTo.dir;
                            var219 = var224 + var19;
                        }
                        var opponent1Cx4: Int;
                        opponent1Cx4 = opponent1.cx;
                        var19 = opponent1.cx;
                        var opponent1Xr3: Float;
                        opponent1Xr3 = opponent1.xr;
                        var19 += opponent1.xr;
                        var19 *= 24.0;
                        var opponent1Radius3: Float;
                        opponent1Radius3 = opponent1.radius;
                        var19 -= opponent1.radius;
                        var widPx6: Float;
                        widPx6 = superbite1Area2.widPx;
                        var19 -= superbite1Area2.widPx * 0.5;
                        var var257: Bool;
                        if (var219 >= var19) {
                            if (superbite1Area2.relativeTo == null) {
                                var19 = superbite1Area2.x;
                            } else {
                                var relativeTo16: Entity;
                                relativeTo16 = superbite1Area2.relativeTo;
                                var cx7: Int;
                                cx7 = relativeTo16.cx;
                                var19 = relativeTo16.cx;
                                var xr3: Float;
                                xr3 = relativeTo16.xr;
                                var19 += relativeTo16.xr;
                                var19 *= 24.0;
                                var relativeTo17: Entity;
                                relativeTo17 = superbite1Area2.relativeTo;
                                var19 += superbite1Area2.x * superbite1Area2.relativeTo.dir;
                            }
                            var opponent1Cx5: Int;
                            opponent1Cx5 = opponent1.cx;
                            var opponent1Cx6: Float;
                            opponent1Cx6 = opponent1.cx;
                            var opponent1Xr4: Float;
                            opponent1Xr4 = opponent1.xr;
                            var var250: Float;
                            var250 = (opponent1Cx6 + opponent1.xr) * 24.0;
                            var opponent1Radius4: Float;
                            opponent1Radius4 = opponent1.radius;
                            var var252: Float;
                            var252 = var250 + opponent1.radius;
                            var widPx7: Float;
                            widPx7 = superbite1Area2.widPx;
                            var257 = var19 < var252 + superbite1Area2.widPx * 0.5;
                        } else {
                            var257 = false;
                        }
                        var var303: Bool;
                        if (var257) {
                            if (superbite1Area2.relativeTo == null) {
                                var19 = superbite1Area2.y;
                            } else {
                                var relativeTo18: Entity;
                                relativeTo18 = superbite1Area2.relativeTo;
                                if (superbite1Area2.relativeTo.affects[0].length > 0) {
                                    var relativeTo19: Entity;
                                    relativeTo19 = superbite1Area2.relativeTo;
                                    var cy6: Int;
                                    cy6 = relativeTo19.cy;
                                    var19 = relativeTo19.cy;
                                    var yr6: Float;
                                    yr6 = relativeTo19.yr;
                                    var19 += relativeTo19.yr;
                                    var19 *= 24.0;
                                    var relativeTo20: Entity;
                                    relativeTo20 = superbite1Area2.relativeTo;
                                    var19 -= superbite1Area2.relativeTo.hei * 0.5;
                                    var19 += superbite1Area2.y;
                                } else {
                                    var relativeTo21: Entity;
                                    relativeTo21 = superbite1Area2.relativeTo;
                                    var cy7: Int;
                                    cy7 = relativeTo21.cy;
                                    var19 = relativeTo21.cy;
                                    var yr7: Float;
                                    yr7 = relativeTo21.yr;
                                    var19 += relativeTo21.yr;
                                    var19 *= 24.0;
                                    var hei4: Float;
                                    hei4 = relativeTo21.hei;
                                    var19 -= relativeTo21.hei * 0.5;
                                    var19 += superbite1Area2.y;
                                }
                            }
                            var opponent1Cy5: Int;
                            opponent1Cy5 = opponent1.cy;
                            var opponent1Cy6: Float;
                            opponent1Cy6 = opponent1.cy;
                            var opponent1Yr3: Float;
                            opponent1Yr3 = opponent1.yr;
                            var var290: Float;
                            var290 = (opponent1Cy6 + opponent1.yr) * 24.0;
                            var opponent1Hei5: Float;
                            opponent1Hei5 = opponent1.hei;
                            var var294: Float;
                            var294 = var290 - opponent1.hei * 0.5;
                            var opponent1Hei6: Float;
                            opponent1Hei6 = opponent1.hei;
                            var var298: Float;
                            var298 = var294 - opponent1.hei * 0.5;
                            var heiPx2: Float;
                            heiPx2 = superbite1Area2.heiPx;
                            var303 = var19 >= var298 - superbite1Area2.heiPx * 0.5;
                        } else {
                            var303 = false;
                        }
                        if (var303) {
                            if (superbite1Area2.relativeTo == null) {
                                var19 = superbite1Area2.y;
                            } else {
                                var relativeTo22: Entity;
                                relativeTo22 = superbite1Area2.relativeTo;
                                if (superbite1Area2.relativeTo.affects[0].length > 0) {
                                    var relativeTo23: Entity;
                                    relativeTo23 = superbite1Area2.relativeTo;
                                    var cy8: Int;
                                    cy8 = relativeTo23.cy;
                                    var19 = relativeTo23.cy;
                                    var yr8: Float;
                                    yr8 = relativeTo23.yr;
                                    var19 += relativeTo23.yr;
                                    var19 *= 24.0;
                                    var relativeTo24: Entity;
                                    relativeTo24 = superbite1Area2.relativeTo;
                                    var19 -= superbite1Area2.relativeTo.hei * 0.5;
                                    var19 += superbite1Area2.y;
                                } else {
                                    var relativeTo25: Entity;
                                    relativeTo25 = superbite1Area2.relativeTo;
                                    var cy9: Int;
                                    cy9 = relativeTo25.cy;
                                    var19 = relativeTo25.cy;
                                    var yr9: Float;
                                    yr9 = relativeTo25.yr;
                                    var19 += relativeTo25.yr;
                                    var19 *= 24.0;
                                    var hei5: Float;
                                    hei5 = relativeTo25.hei;
                                    var19 -= relativeTo25.hei * 0.5;
                                    var19 += superbite1Area2.y;
                                }
                            }
                            var opponent1Cy7: Int;
                            opponent1Cy7 = opponent1.cy;
                            var opponent1Cy8: Float;
                            opponent1Cy8 = opponent1.cy;
                            var opponent1Yr4: Float;
                            opponent1Yr4 = opponent1.yr;
                            var var336: Float;
                            var336 = (opponent1Cy8 + opponent1.yr) * 24.0;
                            var opponent1Hei7: Float;
                            opponent1Hei7 = opponent1.hei;
                            var var340: Float;
                            var340 = var336 - opponent1.hei * 0.5;
                            var opponent1Hei8: Float;
                            opponent1Hei8 = opponent1.hei;
                            var var344: Float;
                            var344 = var340 + opponent1.hei * 0.5;
                            var heiPx3: Float;
                            heiPx3 = superbite1Area2.heiPx;
                            var69 = var19 < var344 + superbite1Area2.heiPx * 0.5;
                        } else {
                            var69 = false;
                        }
                    }
                } else {
                    if (superbite1Area2.isCircle) {
                        var var16: Float;
                        if (superbite1Area2.relativeTo == null) {
                            var16 = superbite1Area2.x;
                        } else {
                            var relativeTo26: Entity;
                            relativeTo26 = superbite1Area2.relativeTo;
                            var cx8: Int;
                            cx8 = relativeTo26.cx;
                            var cx9: Float;
                            cx9 = relativeTo26.cx;
                            var19 = relativeTo26.xr;
                            var var357: Float;
                            var357 = cx9 + var19;
                            var19 = superbite1Area2.x;
                            var relativeTo27: Entity;
                            relativeTo27 = superbite1Area2.relativeTo;
                            var19 *= superbite1Area2.relativeTo.dir;
                            var16 = var357 * 24.0 + var19;
                        }
                        var var364: Float;
                        if (superbite1Area2.relativeTo == null) {
                            var364 = superbite1Area2.y;
                        } else {
                            var relativeTo28: Entity;
                            relativeTo28 = superbite1Area2.relativeTo;
                            if (superbite1Area2.relativeTo.affects[0].length > 0) {
                                var relativeTo29: Entity;
                                relativeTo29 = superbite1Area2.relativeTo;
                                var cy10: Int;
                                cy10 = relativeTo29.cy;
                                var19 = relativeTo29.cy;
                                var yr10: Float;
                                yr10 = relativeTo29.yr;
                                var19 += relativeTo29.yr;
                                var19 *= 24.0;
                                var relativeTo30: Entity;
                                relativeTo30 = superbite1Area2.relativeTo;
                                var19 -= superbite1Area2.relativeTo.hei * 0.5;
                                var y2: Float;
                                y2 = superbite1Area2.y;
                                var19 += superbite1Area2.y;
                                var364 = var19;
                            } else {
                                var relativeTo31: Entity;
                                relativeTo31 = superbite1Area2.relativeTo;
                                var cy11: Int;
                                cy11 = relativeTo31.cy;
                                var19 = relativeTo31.cy;
                                var yr11: Float;
                                yr11 = relativeTo31.yr;
                                var19 += relativeTo31.yr;
                                var19 *= 24.0;
                                var hei6: Float;
                                hei6 = relativeTo31.hei;
                                var19 -= relativeTo31.hei * 0.5;
                                var y3: Float;
                                y3 = superbite1Area2.y;
                                var19 += superbite1Area2.y;
                                var364 = var19;
                            }
                        }
                        var opponent1Cx7: Int;
                        opponent1Cx7 = opponent1.cx;
                        var19 = opponent1.cx;
                        var opponent1Xr5: Float;
                        opponent1Xr5 = opponent1.xr;
                        var19 += opponent1.xr;
                        var19 *= 24.0;
                        var opponent1Cy9: Int;
                        opponent1Cy9 = opponent1.cy;
                        var opponent1Cy10: Float;
                        opponent1Cy10 = opponent1.cy;
                        var opponent1Yr5: Float;
                        opponent1Yr5 = opponent1.yr;
                        var var399: Float;
                        var399 = (opponent1Cy10 + opponent1.yr) * 24.0;
                        var opponent1Hei9: Float;
                        opponent1Hei9 = opponent1.hei;
                        var var403: Float;
                        var403 = var399 - opponent1.hei * 0.5;
                        var widPx8: Float;
                        widPx8 = superbite1Area2.widPx;
                        var var416: Float;
                        var416 = superbite1Area2.widPx / 24.0 * 24.0 * 0.5;
                        var opponent1Radius5: Float;
                        opponent1Radius5 = opponent1.radius;
                        var var418: Float;
                        var418 = var416 + opponent1.radius;
                        var widPx9: Float;
                        widPx9 = superbite1Area2.widPx;
                        var var420: Float;
                        var420 = superbite1Area2.widPx / 24.0;
                        var opponent1Radius6: Float;
                        opponent1Radius6 = opponent1.radius;
                        var69 = (var16 - var19) * (var16 - var19) + (var364 - var403) * (var364 - var403) <= var418 * (var420 * 24.0 * 0.5 + opponent1.radius);
                    } else {
                        var var431: Float;
                        if (superbite1Area2.relativeTo == null) {
                            var431 = superbite1Area2.x;
                        } else {
                            var relativeTo32: Entity;
                            relativeTo32 = superbite1Area2.relativeTo;
                            var cx10: Int;
                            cx10 = relativeTo32.cx;
                            var cx11: Float;
                            cx11 = relativeTo32.cx;
                            var19 = relativeTo32.xr;
                            var var435: Float;
                            var435 = cx11 + var19;
                            var19 = superbite1Area2.x;
                            var relativeTo33: Entity;
                            relativeTo33 = superbite1Area2.relativeTo;
                            var19 *= superbite1Area2.relativeTo.dir;
                            var431 = var435 * 24.0 + var19;
                        }
                        var opponent1Cx8: Int;
                        opponent1Cx8 = opponent1.cx;
                        var opponent1Cx9: Float;
                        opponent1Cx9 = opponent1.cx;
                        var19 = opponent1.xr;
                        var var444: Float;
                        var444 = (opponent1Cx9 + var19) * 24.0;
                        var widPx10: Float;
                        widPx10 = superbite1Area2.widPx;
                        var19 = var431 - superbite1Area2.widPx * 0.5;
                        var opponent1Radius7: Float;
                        opponent1Radius7 = opponent1.radius;
                        var19 -= opponent1.radius * 0.75;
                        var var473: Bool;
                        if (var444 >= var19) {
                            var var452: Float;
                            if (superbite1Area2.relativeTo == null) {
                                var452 = superbite1Area2.x;
                            } else {
                                var relativeTo34: Entity;
                                relativeTo34 = superbite1Area2.relativeTo;
                                var cx12: Int;
                                cx12 = relativeTo34.cx;
                                var19 = relativeTo34.cx;
                                var xr4: Float;
                                xr4 = relativeTo34.xr;
                                var19 += relativeTo34.xr;
                                var19 *= 24.0;
                                var relativeTo35: Entity;
                                relativeTo35 = superbite1Area2.relativeTo;
                                var19 += superbite1Area2.x * superbite1Area2.relativeTo.dir;
                                var452 = var19;
                            }
                            var opponent1Cx10: Int;
                            opponent1Cx10 = opponent1.cx;
                            var19 = opponent1.cx;
                            var opponent1Xr6: Float;
                            opponent1Xr6 = opponent1.xr;
                            var19 += opponent1.xr;
                            var19 *= 24.0;
                            var widPx11: Float;
                            widPx11 = superbite1Area2.widPx;
                            var var468: Float;
                            var468 = var452 + superbite1Area2.widPx * 0.5;
                            var opponent1Radius8: Float;
                            opponent1Radius8 = opponent1.radius;
                            var473 = var19 < var468 + opponent1.radius * 0.75;
                        } else {
                            var473 = false;
                        }
                        var var516: Bool;
                        if (var473) {
                            var var475: Float;
                            if (superbite1Area2.relativeTo == null) {
                                var475 = superbite1Area2.y;
                            } else {
                                var relativeTo36: Entity;
                                relativeTo36 = superbite1Area2.relativeTo;
                                if (superbite1Area2.relativeTo.affects[0].length > 0) {
                                    var relativeTo37: Entity;
                                    relativeTo37 = superbite1Area2.relativeTo;
                                    var cy12: Int;
                                    cy12 = relativeTo37.cy;
                                    var19 = relativeTo37.cy;
                                    var yr12: Float;
                                    yr12 = relativeTo37.yr;
                                    var19 += relativeTo37.yr;
                                    var19 *= 24.0;
                                    var relativeTo38: Entity;
                                    relativeTo38 = superbite1Area2.relativeTo;
                                    var19 -= superbite1Area2.relativeTo.hei * 0.5;
                                    var y4: Float;
                                    y4 = superbite1Area2.y;
                                    var19 += superbite1Area2.y;
                                    var475 = var19;
                                } else {
                                    var relativeTo39: Entity;
                                    relativeTo39 = superbite1Area2.relativeTo;
                                    var cy13: Int;
                                    cy13 = relativeTo39.cy;
                                    var19 = relativeTo39.cy;
                                    var yr13: Float;
                                    yr13 = relativeTo39.yr;
                                    var19 += relativeTo39.yr;
                                    var19 *= 24.0;
                                    var hei7: Float;
                                    hei7 = relativeTo39.hei;
                                    var19 -= relativeTo39.hei * 0.5;
                                    var y5: Float;
                                    y5 = superbite1Area2.y;
                                    var19 += superbite1Area2.y;
                                    var475 = var19;
                                }
                            }
                            var opponent1Cy11: Int;
                            opponent1Cy11 = opponent1.cy;
                            var19 = opponent1.cy;
                            var opponent1Yr6: Float;
                            opponent1Yr6 = opponent1.yr;
                            var19 += opponent1.yr;
                            var19 *= 24.0;
                            var opponent1Hei10: Float;
                            opponent1Hei10 = opponent1.hei;
                            var19 -= opponent1.hei * 0.5;
                            var heiPx4: Float;
                            heiPx4 = superbite1Area2.heiPx;
                            var var511: Float;
                            var511 = var475 - superbite1Area2.heiPx * 0.5;
                            var opponent1Radius9: Float;
                            opponent1Radius9 = opponent1.radius;
                            var516 = var19 >= var511 - opponent1.radius * 0.75;
                        } else {
                            var516 = false;
                        }
                        if (var516) {
                            var var518: Float;
                            if (superbite1Area2.relativeTo == null) {
                                var518 = superbite1Area2.y;
                            } else {
                                var relativeTo40: Entity;
                                relativeTo40 = superbite1Area2.relativeTo;
                                if (superbite1Area2.relativeTo.affects[0].length > 0) {
                                    var relativeTo41: Entity;
                                    relativeTo41 = superbite1Area2.relativeTo;
                                    var cy14: Int;
                                    cy14 = relativeTo41.cy;
                                    var19 = relativeTo41.cy;
                                    var yr14: Float;
                                    yr14 = relativeTo41.yr;
                                    var19 += relativeTo41.yr;
                                    var19 *= 24.0;
                                    var relativeTo42: Entity;
                                    relativeTo42 = superbite1Area2.relativeTo;
                                    var19 -= superbite1Area2.relativeTo.hei * 0.5;
                                    var y6: Float;
                                    y6 = superbite1Area2.y;
                                    var19 += superbite1Area2.y;
                                    var518 = var19;
                                } else {
                                    var relativeTo43: Entity;
                                    relativeTo43 = superbite1Area2.relativeTo;
                                    var cy15: Int;
                                    cy15 = relativeTo43.cy;
                                    var19 = relativeTo43.cy;
                                    var yr15: Float;
                                    yr15 = relativeTo43.yr;
                                    var19 += relativeTo43.yr;
                                    var19 *= 24.0;
                                    var hei8: Float;
                                    hei8 = relativeTo43.hei;
                                    var19 -= relativeTo43.hei * 0.5;
                                    var y7: Float;
                                    y7 = superbite1Area2.y;
                                    var19 += superbite1Area2.y;
                                    var518 = var19;
                                }
                            }
                            var opponent1Cy12: Int;
                            opponent1Cy12 = opponent1.cy;
                            var19 = opponent1.cy;
                            var opponent1Yr7: Float;
                            opponent1Yr7 = opponent1.yr;
                            var19 += opponent1.yr;
                            var19 *= 24.0;
                            var opponent1Hei11: Float;
                            opponent1Hei11 = opponent1.hei;
                            var19 -= opponent1.hei * 0.5;
                            var heiPx5: Float;
                            heiPx5 = superbite1Area2.heiPx;
                            var var554: Float;
                            var554 = var518 + superbite1Area2.heiPx * 0.5;
                            var opponent1Radius10: Float;
                            opponent1Radius10 = opponent1.radius;
                            var69 = var19 < var554 + opponent1.radius * 0.75;
                        } else {
                            var69 = false;
                        }
                    }
                }
            } else {
                var69 = false;
            }
            if (var69) {
                var var561: en.mob.S_LilStaphy = (switch (arg0) { case __ClosureCtx_13829.Ctx(__param, _): __param; });
                var item2: tool.InventItem = var561.item;
                var var562: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = (switch (arg0) { case __ClosureCtx_13829.Ctx(_, __param): __param; });
                var power3: Dynamic = var562.power;
                var var566: Float;
                if (power3 == null) {
                    var566 = 0.0;
                } else {
                    var typeof2: Type.ValueType;
                    typeof2 = Type.typeof(power3);
                    switch (typeof2) {
                        case TInt, TFloat:
                            var566 = cast(power3, Float);
                        case TBool:
                            var566 = (cast(power3, Bool) == true ? 1.0 : 0.0);
                        case TClass(var35):
                            if (var35 != hl.types.ArrayBase) {
                                if (var35 != String) {
                                    var566 = 0.0;
                                } else {
                                    var var43: String = (power3 == null ? null : Std.string(power3));
                                    var566 = cast(Std.parseInt("0x" + var43.substr(1, 999)), Int);
                                }
                            } else {
                                var var38: Array<Float>;
                                var38 = power3;
                                if (var38.length == 1) {
                                    if (!false && !Cdb.NO_RANDOM) {
                                        var var584: Float;
                                        var584 = var38[0];
                                        if (null == null) {
                                            var19 = 0.9 + Math.random() * 0.20000000000000007;
                                        } else {
                                            var seed2: Float;
                                            seed2 = null.seed;
                                            var var597: Float;
                                            var597 = (null.seed * 16807.0) % 2147483647.0;
                                            null.seed = var597;
                                            var19 = 0.9 + ((Std.int(var597) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                        }
                                        var var610: Float;
                                        var610 = var584 * var19;
                                        var typeof3: Type.ValueType;
                                        typeof3 = Type.typeof(var38[0]);
                                        var var41: Type.ValueType;
                                        var41 = Type.ValueType.TInt;
                                        var var623: Float = (typeof3 == var41 ? Std.int((var610 > 0.0 ? var610 + 0.5 : (var610 < 0.0 ? var610 - 0.5 : 0.0))) : var610);
                                        var566 = var623;
                                    } else {
                                        var566 = var38[0];
                                    }
                                } else {
                                    if (false) {
                                        var19 = var38[1];
                                        var var635: Float;
                                        var635 = var38[0] + var19;
                                        var19 = 0.5;
                                        var566 = var635 * 0.5;
                                    } else {
                                        if (null == null) {
                                            var var639: Float;
                                            var639 = var38[0];
                                            var566 = var639 + Math.random() * (var38[1] - var639);
                                        } else {
                                            var var654: Float;
                                            var654 = var38[0];
                                            var19 = null.seed;
                                            var19 = null.seed * 16807.0;
                                            var19 %= 2147483647.0;
                                            null.seed = var19;
                                            var566 = var654 + ((Std.int(var19) & 1073741823) : Int) % 10007 / 10007.0 * (var38[1] - var654);
                                        }
                                    }
                                }
                            }
                        default:
                            var566 = 0.0;
                    }
                }
                var var685: en.mob.S_LilStaphy = (switch (arg0) { case __ClosureCtx_13829.Ctx(__param, _): __param; });
                atk = tool.atk.AttackUtils.createFromHeroItem(var685, item2, var566);
                var opponent1Affects: Array<Dynamic> = opponent1.affects;
                if (opponent1.affects[89].length > 0) {
                    atk.addTag(2);
                }
                tool.atk.AttackUtils.hit(atk, opponent1);
                if (atk.isSuccess()) {
                    var var698: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
                    var698 = (switch (arg0) { case __ClosureCtx_13829.Ctx(_, __param): __param; });
                    var props2: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; };
                    props2 = var698.props;
                    var propsDuration: Float;
                    propsDuration = cast(var698.props.duration, Float);
                    var var700: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
                    var700 = (switch (arg0) { case __ClosureCtx_13829.Ctx(_, __param): __param; });
                    var props3: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; };
                    props3 = var700.props;
                    var propsDps: Null<Int>;
                    propsDps = var700.props.dps;
                    var var703: en.mob.S_LilStaphy;
                    var703 = (switch (arg0) { case __ClosureCtx_13829.Ctx(__param, _): __param; });
                    var parent2: Entity;
                    parent2 = var703.parent;
                    var var705: en.mob.S_LilStaphy;
                    var705 = (switch (arg0) { case __ClosureCtx_13829.Ctx(__param, _): __param; });
                    var item3: tool.InventItem;
                    item3 = var705.item;
                    var relevantTierFor: Int;
                    relevantTierFor = parent2.getRelevantTierFor(var705.item);
                    var19 = Const.scaleHeroValueToTier(propsDps, relevantTierFor);
                    opponent1.setAffectS(89, propsDuration, var19, null);
                }
            }
        }
        var var717: Bool;
        if ((switch (arg0) { case __ClosureCtx_13829.Ctx(__param, _): __param; })._level != null) {
            var var52: Null<Int> = 5;
            var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = (switch (arg0) { case __ClosureCtx_13829.Ctx(__param, _): __param; })._level.map.infos.flagsProps;
            if (null != null) {
                var717 = infosFlagsProps.genFlags & 1 << cast(null, Int) != 0;
            } else {
                if (null != null) {
                    var717 = infosFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
                } else {
                    if (var52 != null) {
                        var717 = infosFlagsProps.gameplayFlags & 1 << cast(var52, Int) != 0;
                    } else {
                        if (null != null) {
                            var717 = infosFlagsProps.metaFlags & 1 << cast(null, Int) != 0;
                        } else {
                            var717 = null == null || infosFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                        }
                    }
                }
            }
        } else {
            var717 = false;
        }
        if (var717) {
            for (entity in (switch (arg0) { case __ClosureCtx_13829.Ctx(__param, _): __param; })._level.listCurrentQuadElements) {
                var var750: en.mob.S_LilStaphy;
                var750 = (switch (arg0) { case __ClosureCtx_13829.Ctx(__param, _): __param; });
                var superbite1Area3: tool.Area;
                superbite1Area3 = var750.superbite1Area;
                var var756: Bool;
                if (entity.life > 0 && !entity.destroyed) {
                    if (entity.useRectHitbox) {
                        if (superbite1Area3.isCircle) {
                            var var760: Float;
                            if (superbite1Area3.relativeTo == null) {
                                var760 = superbite1Area3.x;
                            } else {
                                var relativeTo44: Entity;
                                relativeTo44 = superbite1Area3.relativeTo;
                                var cx13: Int;
                                cx13 = relativeTo44.cx;
                                var cx14: Float;
                                cx14 = relativeTo44.cx;
                                var xr5: Float;
                                xr5 = relativeTo44.xr;
                                var var767: Float;
                                var767 = (cx14 + relativeTo44.xr) * 24.0;
                                var relativeTo45: Entity;
                                relativeTo45 = superbite1Area3.relativeTo;
                                var760 = var767 + superbite1Area3.x * superbite1Area3.relativeTo.dir;
                            }
                            var entityCx: Int;
                            entityCx = entity.cx;
                            var entityCx2: Float;
                            entityCx2 = entity.cx;
                            var entityXr: Float;
                            entityXr = entity.xr;
                            var var778: Float;
                            var778 = (entityCx2 + entity.xr) * 24.0;
                            var entityRadius: Float;
                            entityRadius = entity.radius;
                            var var780: Float;
                            var780 = var778 - entity.radius;
                            var widPx12: Float;
                            widPx12 = superbite1Area3.widPx;
                            var var823: Bool;
                            if (var760 >= var780 - superbite1Area3.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                var var792: Float;
                                if (superbite1Area3.relativeTo == null) {
                                    var792 = superbite1Area3.x;
                                } else {
                                    var relativeTo46: Entity;
                                    relativeTo46 = superbite1Area3.relativeTo;
                                    var cx15: Int;
                                    cx15 = relativeTo46.cx;
                                    var cx16: Float;
                                    cx16 = relativeTo46.cx;
                                    var xr6: Float;
                                    xr6 = relativeTo46.xr;
                                    var var799: Float;
                                    var799 = (cx16 + relativeTo46.xr) * 24.0;
                                    var relativeTo47: Entity;
                                    relativeTo47 = superbite1Area3.relativeTo;
                                    var792 = var799 + superbite1Area3.x * superbite1Area3.relativeTo.dir;
                                }
                                var entityCx3: Int;
                                entityCx3 = entity.cx;
                                var entityCx4: Float;
                                entityCx4 = entity.cx;
                                var entityXr2: Float;
                                entityXr2 = entity.xr;
                                var var810: Float;
                                var810 = (entityCx4 + entity.xr) * 24.0;
                                var entityRadius2: Float;
                                entityRadius2 = entity.radius;
                                var var812: Float;
                                var812 = var810 + entity.radius;
                                var widPx13: Float;
                                widPx13 = superbite1Area3.widPx;
                                var823 = var792 < var812 + superbite1Area3.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var823 = false;
                            }
                            var var60: Bool;
                            if (var823) {
                                var var825: Float;
                                if (superbite1Area3.relativeTo == null) {
                                    var825 = superbite1Area3.y;
                                } else {
                                    var relativeTo48: Entity;
                                    relativeTo48 = superbite1Area3.relativeTo;
                                    if (superbite1Area3.relativeTo.affects[0].length > 0) {
                                        var relativeTo49: Entity;
                                        relativeTo49 = superbite1Area3.relativeTo;
                                        var cy16: Int;
                                        cy16 = relativeTo49.cy;
                                        var cy17: Float;
                                        cy17 = relativeTo49.cy;
                                        var yr16: Float;
                                        yr16 = relativeTo49.yr;
                                        var var840: Float;
                                        var840 = (cy17 + relativeTo49.yr) * 24.0;
                                        var relativeTo50: Entity;
                                        relativeTo50 = superbite1Area3.relativeTo;
                                        var825 = var840 - superbite1Area3.relativeTo.hei * 0.5 + superbite1Area3.y;
                                    } else {
                                        var relativeTo51: Entity;
                                        relativeTo51 = superbite1Area3.relativeTo;
                                        var cy18: Int;
                                        cy18 = relativeTo51.cy;
                                        var cy19: Float;
                                        cy19 = relativeTo51.cy;
                                        var yr17: Float;
                                        yr17 = relativeTo51.yr;
                                        var var853: Float;
                                        var853 = (cy19 + relativeTo51.yr) * 24.0;
                                        var hei9: Float;
                                        hei9 = relativeTo51.hei;
                                        var825 = var853 - relativeTo51.hei * 0.5 + superbite1Area3.y;
                                    }
                                }
                                var entityCy: Int;
                                entityCy = entity.cy;
                                var entityCy2: Float;
                                entityCy2 = entity.cy;
                                var entityYr: Float;
                                entityYr = entity.yr;
                                var var864: Float;
                                var864 = (entityCy2 + entity.yr) * 24.0;
                                var entityHei: Float;
                                entityHei = entity.hei;
                                var var868: Float;
                                var868 = var864 - entity.hei * 0.5;
                                var entityHei2: Float;
                                entityHei2 = entity.hei;
                                var var872: Float;
                                var872 = var868 - entity.hei * 0.5;
                                var widPx14: Float;
                                widPx14 = superbite1Area3.widPx;
                                var60 = var825 >= var872 - superbite1Area3.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var60 = false;
                            }
                            if (var60) {
                                var var884: Float;
                                if (superbite1Area3.relativeTo == null) {
                                    var884 = superbite1Area3.y;
                                } else {
                                    var relativeTo52: Entity;
                                    relativeTo52 = superbite1Area3.relativeTo;
                                    if (superbite1Area3.relativeTo.affects[0].length > 0) {
                                        var relativeTo53: Entity;
                                        relativeTo53 = superbite1Area3.relativeTo;
                                        var cy20: Int;
                                        cy20 = relativeTo53.cy;
                                        var cy21: Float;
                                        cy21 = relativeTo53.cy;
                                        var yr18: Float;
                                        yr18 = relativeTo53.yr;
                                        var var900: Float;
                                        var900 = (cy21 + relativeTo53.yr) * 24.0;
                                        var relativeTo54: Entity;
                                        relativeTo54 = superbite1Area3.relativeTo;
                                        var884 = var900 - superbite1Area3.relativeTo.hei * 0.5 + superbite1Area3.y;
                                    } else {
                                        var relativeTo55: Entity;
                                        relativeTo55 = superbite1Area3.relativeTo;
                                        var cy22: Int;
                                        cy22 = relativeTo55.cy;
                                        var cy23: Float;
                                        cy23 = relativeTo55.cy;
                                        var yr19: Float;
                                        yr19 = relativeTo55.yr;
                                        var var913: Float;
                                        var913 = (cy23 + relativeTo55.yr) * 24.0;
                                        var hei10: Float;
                                        hei10 = relativeTo55.hei;
                                        var884 = var913 - relativeTo55.hei * 0.5 + superbite1Area3.y;
                                    }
                                }
                                var entityCy3: Int;
                                entityCy3 = entity.cy;
                                var entityCy4: Float;
                                entityCy4 = entity.cy;
                                var entityYr2: Float;
                                entityYr2 = entity.yr;
                                var var924: Float;
                                var924 = (entityCy4 + entity.yr) * 24.0;
                                var entityHei3: Float;
                                entityHei3 = entity.hei;
                                var var928: Float;
                                var928 = var924 - entity.hei * 0.5;
                                var entityHei4: Float;
                                entityHei4 = entity.hei;
                                var var932: Float;
                                var932 = var928 + entity.hei * 0.5;
                                var widPx15: Float;
                                widPx15 = superbite1Area3.widPx;
                                var756 = var884 < var932 + superbite1Area3.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var756 = false;
                            }
                        } else {
                            var var946: Float;
                            if (superbite1Area3.relativeTo == null) {
                                var946 = superbite1Area3.x;
                            } else {
                                var relativeTo56: Entity;
                                relativeTo56 = superbite1Area3.relativeTo;
                                var cx17: Int;
                                cx17 = relativeTo56.cx;
                                var cx18: Float;
                                cx18 = relativeTo56.cx;
                                var xr7: Float;
                                xr7 = relativeTo56.xr;
                                var var953: Float;
                                var953 = (cx18 + relativeTo56.xr) * 24.0;
                                var relativeTo57: Entity;
                                relativeTo57 = superbite1Area3.relativeTo;
                                var946 = var953 + superbite1Area3.x * superbite1Area3.relativeTo.dir;
                            }
                            var entityCx5: Int;
                            entityCx5 = entity.cx;
                            var entityCx6: Float;
                            entityCx6 = entity.cx;
                            var entityXr3: Float;
                            entityXr3 = entity.xr;
                            var var964: Float;
                            var964 = (entityCx6 + entity.xr) * 24.0;
                            var entityRadius3: Float;
                            entityRadius3 = entity.radius;
                            var var966: Float;
                            var966 = var964 - entity.radius;
                            var widPx16: Float;
                            widPx16 = superbite1Area3.widPx;
                            var var997: Bool;
                            if (var946 >= var966 - superbite1Area3.widPx * 0.5) {
                                var var972: Float;
                                if (superbite1Area3.relativeTo == null) {
                                    var972 = superbite1Area3.x;
                                } else {
                                    var relativeTo58: Entity;
                                    relativeTo58 = superbite1Area3.relativeTo;
                                    var cx19: Int;
                                    cx19 = relativeTo58.cx;
                                    var cx20: Float;
                                    cx20 = relativeTo58.cx;
                                    var xr8: Float;
                                    xr8 = relativeTo58.xr;
                                    var var979: Float;
                                    var979 = (cx20 + relativeTo58.xr) * 24.0;
                                    var relativeTo59: Entity;
                                    relativeTo59 = superbite1Area3.relativeTo;
                                    var972 = var979 + superbite1Area3.x * superbite1Area3.relativeTo.dir;
                                }
                                var entityCx7: Int;
                                entityCx7 = entity.cx;
                                var entityCx8: Float;
                                entityCx8 = entity.cx;
                                var entityXr4: Float;
                                entityXr4 = entity.xr;
                                var var990: Float;
                                var990 = (entityCx8 + entity.xr) * 24.0;
                                var entityRadius4: Float;
                                entityRadius4 = entity.radius;
                                var var992: Float;
                                var992 = var990 + entity.radius;
                                var widPx17: Float;
                                widPx17 = superbite1Area3.widPx;
                                var997 = var972 < var992 + superbite1Area3.widPx * 0.5;
                            } else {
                                var997 = false;
                            }
                            var var1052: Bool;
                            if (var997) {
                                var var999: Float;
                                if (superbite1Area3.relativeTo == null) {
                                    var999 = superbite1Area3.y;
                                } else {
                                    var relativeTo60: Entity;
                                    relativeTo60 = superbite1Area3.relativeTo;
                                    if (superbite1Area3.relativeTo.affects[0].length > 0) {
                                        var relativeTo61: Entity;
                                        relativeTo61 = superbite1Area3.relativeTo;
                                        var cy24: Int;
                                        cy24 = relativeTo61.cy;
                                        var cy25: Float;
                                        cy25 = relativeTo61.cy;
                                        var yr20: Float;
                                        yr20 = relativeTo61.yr;
                                        var var1015: Float;
                                        var1015 = (cy25 + relativeTo61.yr) * 24.0;
                                        var relativeTo62: Entity;
                                        relativeTo62 = superbite1Area3.relativeTo;
                                        var999 = var1015 - superbite1Area3.relativeTo.hei * 0.5 + superbite1Area3.y;
                                    } else {
                                        var relativeTo63: Entity;
                                        relativeTo63 = superbite1Area3.relativeTo;
                                        var cy26: Int;
                                        cy26 = relativeTo63.cy;
                                        var cy27: Float;
                                        cy27 = relativeTo63.cy;
                                        var yr21: Float;
                                        yr21 = relativeTo63.yr;
                                        var var1028: Float;
                                        var1028 = (cy27 + relativeTo63.yr) * 24.0;
                                        var hei11: Float;
                                        hei11 = relativeTo63.hei;
                                        var999 = var1028 - relativeTo63.hei * 0.5 + superbite1Area3.y;
                                    }
                                }
                                var entityCy5: Int;
                                entityCy5 = entity.cy;
                                var entityCy6: Float;
                                entityCy6 = entity.cy;
                                var entityYr3: Float;
                                entityYr3 = entity.yr;
                                var var1039: Float;
                                var1039 = (entityCy6 + entity.yr) * 24.0;
                                var entityHei5: Float;
                                entityHei5 = entity.hei;
                                var var1043: Float;
                                var1043 = var1039 - entity.hei * 0.5;
                                var entityHei6: Float;
                                entityHei6 = entity.hei;
                                var var1047: Float;
                                var1047 = var1043 - entity.hei * 0.5;
                                var heiPx6: Float;
                                heiPx6 = superbite1Area3.heiPx;
                                var1052 = var999 >= var1047 - superbite1Area3.heiPx * 0.5;
                            } else {
                                var1052 = false;
                            }
                            if (var1052) {
                                var var1054: Float;
                                if (superbite1Area3.relativeTo == null) {
                                    var1054 = superbite1Area3.y;
                                } else {
                                    var relativeTo64: Entity;
                                    relativeTo64 = superbite1Area3.relativeTo;
                                    if (superbite1Area3.relativeTo.affects[0].length > 0) {
                                        var relativeTo65: Entity;
                                        relativeTo65 = superbite1Area3.relativeTo;
                                        var cy28: Int;
                                        cy28 = relativeTo65.cy;
                                        var cy29: Float;
                                        cy29 = relativeTo65.cy;
                                        var yr22: Float;
                                        yr22 = relativeTo65.yr;
                                        var var1070: Float;
                                        var1070 = (cy29 + relativeTo65.yr) * 24.0;
                                        var relativeTo66: Entity;
                                        relativeTo66 = superbite1Area3.relativeTo;
                                        var1054 = var1070 - superbite1Area3.relativeTo.hei * 0.5 + superbite1Area3.y;
                                    } else {
                                        var relativeTo67: Entity;
                                        relativeTo67 = superbite1Area3.relativeTo;
                                        var cy30: Int;
                                        cy30 = relativeTo67.cy;
                                        var cy31: Float;
                                        cy31 = relativeTo67.cy;
                                        var yr23: Float;
                                        yr23 = relativeTo67.yr;
                                        var var1083: Float;
                                        var1083 = (cy31 + relativeTo67.yr) * 24.0;
                                        var hei12: Float;
                                        hei12 = relativeTo67.hei;
                                        var1054 = var1083 - relativeTo67.hei * 0.5 + superbite1Area3.y;
                                    }
                                }
                                var entityCy7: Int;
                                entityCy7 = entity.cy;
                                var entityCy8: Float;
                                entityCy8 = entity.cy;
                                var entityYr4: Float;
                                entityYr4 = entity.yr;
                                var var1094: Float;
                                var1094 = (entityCy8 + entity.yr) * 24.0;
                                var entityHei7: Float;
                                entityHei7 = entity.hei;
                                var var1098: Float;
                                var1098 = var1094 - entity.hei * 0.5;
                                var entityHei8: Float;
                                entityHei8 = entity.hei;
                                var var1102: Float;
                                var1102 = var1098 + entity.hei * 0.5;
                                var heiPx7: Float;
                                heiPx7 = superbite1Area3.heiPx;
                                var756 = var1054 < var1102 + superbite1Area3.heiPx * 0.5;
                            } else {
                                var756 = false;
                            }
                        }
                    } else {
                        if (superbite1Area3.isCircle) {
                            var var1112: Float;
                            if (superbite1Area3.relativeTo == null) {
                                var1112 = superbite1Area3.x;
                            } else {
                                var relativeTo68: Entity;
                                relativeTo68 = superbite1Area3.relativeTo;
                                var cx21: Int;
                                cx21 = relativeTo68.cx;
                                var cx22: Float;
                                cx22 = relativeTo68.cx;
                                var xr9: Float;
                                xr9 = relativeTo68.xr;
                                var var1117: Float;
                                var1117 = cx22 + relativeTo68.xr;
                                var relativeTo69: Entity;
                                relativeTo69 = superbite1Area3.relativeTo;
                                var1112 = var1117 * 24.0 + superbite1Area3.x * superbite1Area3.relativeTo.dir;
                            }
                            var var1128: Float;
                            if (superbite1Area3.relativeTo == null) {
                                var1128 = superbite1Area3.y;
                            } else {
                                var relativeTo70: Entity;
                                relativeTo70 = superbite1Area3.relativeTo;
                                if (superbite1Area3.relativeTo.affects[0].length > 0) {
                                    var relativeTo71: Entity;
                                    relativeTo71 = superbite1Area3.relativeTo;
                                    var cy32: Int;
                                    cy32 = relativeTo71.cy;
                                    var cy33: Float;
                                    cy33 = relativeTo71.cy;
                                    var yr24: Float;
                                    yr24 = relativeTo71.yr;
                                    var var1142: Float;
                                    var1142 = cy33 + relativeTo71.yr;
                                    var relativeTo72: Entity;
                                    relativeTo72 = superbite1Area3.relativeTo;
                                    var1128 = var1142 * 24.0 - superbite1Area3.relativeTo.hei * 0.5 + superbite1Area3.y;
                                } else {
                                    var relativeTo73: Entity;
                                    relativeTo73 = superbite1Area3.relativeTo;
                                    var cy34: Int;
                                    cy34 = relativeTo73.cy;
                                    var cy35: Float;
                                    cy35 = relativeTo73.cy;
                                    var yr25: Float;
                                    yr25 = relativeTo73.yr;
                                    var var1156: Float;
                                    var1156 = cy35 + relativeTo73.yr;
                                    var hei13: Float;
                                    hei13 = relativeTo73.hei;
                                    var1128 = var1156 * 24.0 - relativeTo73.hei * 0.5 + superbite1Area3.y;
                                }
                            }
                            var entityCx9: Int;
                            entityCx9 = entity.cx;
                            var entityCx10: Float;
                            entityCx10 = entity.cx;
                            var entityXr5: Float;
                            entityXr5 = entity.xr;
                            var var1170: Float;
                            var1170 = (entityCx10 + entity.xr) * 24.0;
                            var entityCy9: Int;
                            entityCy9 = entity.cy;
                            var entityCy10: Float;
                            entityCy10 = entity.cy;
                            var entityYr5: Float;
                            entityYr5 = entity.yr;
                            var var1176: Float;
                            var1176 = (entityCy10 + entity.yr) * 24.0;
                            var entityHei9: Float;
                            entityHei9 = entity.hei;
                            var var1180: Float;
                            var1180 = var1176 - entity.hei * 0.5;
                            var widPx18: Float;
                            widPx18 = superbite1Area3.widPx;
                            var var1194: Float;
                            var1194 = superbite1Area3.widPx / 24.0 * 24.0 * 0.5;
                            var entityRadius5: Float;
                            entityRadius5 = entity.radius;
                            var var1196: Float;
                            var1196 = var1194 + entity.radius;
                            var widPx19: Float;
                            widPx19 = superbite1Area3.widPx;
                            var var1198: Float;
                            var1198 = superbite1Area3.widPx / 24.0;
                            var entityRadius6: Float;
                            entityRadius6 = entity.radius;
                            var756 = (var1112 - var1170) * (var1112 - var1170) + (var1128 - var1180) * (var1128 - var1180) <= var1196 * (var1198 * 24.0 * 0.5 + entity.radius);
                        } else {
                            var var1209: Float;
                            if (superbite1Area3.relativeTo == null) {
                                var1209 = superbite1Area3.x;
                            } else {
                                var relativeTo74: Entity;
                                relativeTo74 = superbite1Area3.relativeTo;
                                var cx23: Int;
                                cx23 = relativeTo74.cx;
                                var cx24: Float;
                                cx24 = relativeTo74.cx;
                                var xr10: Float;
                                xr10 = relativeTo74.xr;
                                var var1214: Float;
                                var1214 = cx24 + relativeTo74.xr;
                                var relativeTo75: Entity;
                                relativeTo75 = superbite1Area3.relativeTo;
                                var1209 = var1214 * 24.0 + superbite1Area3.x * superbite1Area3.relativeTo.dir;
                            }
                            var entityCx11: Int;
                            entityCx11 = entity.cx;
                            var entityCx12: Float;
                            entityCx12 = entity.cx;
                            var entityXr6: Float;
                            entityXr6 = entity.xr;
                            var var1228: Float;
                            var1228 = (entityCx12 + entity.xr) * 24.0;
                            var widPx20: Float;
                            widPx20 = superbite1Area3.widPx;
                            var var1232: Float;
                            var1232 = var1209 - superbite1Area3.widPx * 0.5;
                            var entityRadius7: Float;
                            entityRadius7 = entity.radius;
                            var var1267: Bool;
                            if (var1228 >= var1232 - entity.radius * 0.75) {
                                var var1239: Float;
                                if (superbite1Area3.relativeTo == null) {
                                    var1239 = superbite1Area3.x;
                                } else {
                                    var relativeTo76: Entity;
                                    relativeTo76 = superbite1Area3.relativeTo;
                                    var cx25: Int;
                                    cx25 = relativeTo76.cx;
                                    var cx26: Float;
                                    cx26 = relativeTo76.cx;
                                    var xr11: Float;
                                    xr11 = relativeTo76.xr;
                                    var var1244: Float;
                                    var1244 = cx26 + relativeTo76.xr;
                                    var relativeTo77: Entity;
                                    relativeTo77 = superbite1Area3.relativeTo;
                                    var1239 = var1244 * 24.0 + superbite1Area3.x * superbite1Area3.relativeTo.dir;
                                }
                                var entityCx13: Int;
                                entityCx13 = entity.cx;
                                var entityCx14: Float;
                                entityCx14 = entity.cx;
                                var entityXr7: Float;
                                entityXr7 = entity.xr;
                                var var1256: Float;
                                var1256 = entityCx14 + entity.xr;
                                var widPx21: Float;
                                widPx21 = superbite1Area3.widPx;
                                var var1262: Float;
                                var1262 = var1239 + superbite1Area3.widPx * 0.5;
                                var entityRadius8: Float;
                                entityRadius8 = entity.radius;
                                var1267 = var1256 * 24.0 < var1262 + entity.radius * 0.75;
                            } else {
                                var1267 = false;
                            }
                            var var1325: Bool;
                            if (var1267) {
                                var var1270: Float;
                                if (superbite1Area3.relativeTo == null) {
                                    var1270 = superbite1Area3.y;
                                } else {
                                    var relativeTo78: Entity;
                                    relativeTo78 = superbite1Area3.relativeTo;
                                    if (superbite1Area3.relativeTo.affects[0].length > 0) {
                                        var relativeTo79: Entity;
                                        relativeTo79 = superbite1Area3.relativeTo;
                                        var cy36: Int;
                                        cy36 = relativeTo79.cy;
                                        var cy37: Float;
                                        cy37 = relativeTo79.cy;
                                        var yr26: Float;
                                        yr26 = relativeTo79.yr;
                                        var var1284: Float;
                                        var1284 = cy37 + relativeTo79.yr;
                                        var relativeTo80: Entity;
                                        relativeTo80 = superbite1Area3.relativeTo;
                                        var1270 = var1284 * 24.0 - superbite1Area3.relativeTo.hei * 0.5 + superbite1Area3.y;
                                    } else {
                                        var relativeTo81: Entity;
                                        relativeTo81 = superbite1Area3.relativeTo;
                                        var cy38: Int;
                                        cy38 = relativeTo81.cy;
                                        var cy39: Float;
                                        cy39 = relativeTo81.cy;
                                        var yr27: Float;
                                        yr27 = relativeTo81.yr;
                                        var var1298: Float;
                                        var1298 = cy39 + relativeTo81.yr;
                                        var hei14: Float;
                                        hei14 = relativeTo81.hei;
                                        var1270 = var1298 * 24.0 - relativeTo81.hei * 0.5 + superbite1Area3.y;
                                    }
                                }
                                var entityCy11: Int;
                                entityCy11 = entity.cy;
                                var entityCy12: Float;
                                entityCy12 = entity.cy;
                                var entityYr6: Float;
                                entityYr6 = entity.yr;
                                var var1312: Float;
                                var1312 = (entityCy12 + entity.yr) * 24.0;
                                var entityHei10: Float;
                                entityHei10 = entity.hei;
                                var var1316: Float;
                                var1316 = var1312 - entity.hei * 0.5;
                                var heiPx8: Float;
                                heiPx8 = superbite1Area3.heiPx;
                                var var1320: Float;
                                var1320 = var1270 - superbite1Area3.heiPx * 0.5;
                                var entityRadius9: Float;
                                entityRadius9 = entity.radius;
                                var1325 = var1316 >= var1320 - entity.radius * 0.75;
                            } else {
                                var1325 = false;
                            }
                            if (var1325) {
                                var var1328: Float;
                                if (superbite1Area3.relativeTo == null) {
                                    var1328 = superbite1Area3.y;
                                } else {
                                    var relativeTo82: Entity;
                                    relativeTo82 = superbite1Area3.relativeTo;
                                    if (superbite1Area3.relativeTo.affects[0].length > 0) {
                                        var relativeTo83: Entity;
                                        relativeTo83 = superbite1Area3.relativeTo;
                                        var cy40: Int;
                                        cy40 = relativeTo83.cy;
                                        var cy41: Float;
                                        cy41 = relativeTo83.cy;
                                        var yr28: Float;
                                        yr28 = relativeTo83.yr;
                                        var var1342: Float;
                                        var1342 = cy41 + relativeTo83.yr;
                                        var relativeTo84: Entity;
                                        relativeTo84 = superbite1Area3.relativeTo;
                                        var1328 = var1342 * 24.0 - superbite1Area3.relativeTo.hei * 0.5 + superbite1Area3.y;
                                    } else {
                                        var relativeTo85: Entity;
                                        relativeTo85 = superbite1Area3.relativeTo;
                                        var cy42: Int;
                                        cy42 = relativeTo85.cy;
                                        var cy43: Float;
                                        cy43 = relativeTo85.cy;
                                        var yr29: Float;
                                        yr29 = relativeTo85.yr;
                                        var var1356: Float;
                                        var1356 = cy43 + relativeTo85.yr;
                                        var hei15: Float;
                                        hei15 = relativeTo85.hei;
                                        var1328 = var1356 * 24.0 - relativeTo85.hei * 0.5 + superbite1Area3.y;
                                    }
                                }
                                var entityCy13: Int;
                                entityCy13 = entity.cy;
                                var entityCy14: Float;
                                entityCy14 = entity.cy;
                                var entityYr7: Float;
                                entityYr7 = entity.yr;
                                var var1370: Float;
                                var1370 = (entityCy14 + entity.yr) * 24.0;
                                var entityHei11: Float;
                                entityHei11 = entity.hei;
                                var var1374: Float;
                                var1374 = var1370 - entity.hei * 0.5;
                                var heiPx9: Float;
                                heiPx9 = superbite1Area3.heiPx;
                                var var1378: Float;
                                var1378 = var1328 + superbite1Area3.heiPx * 0.5;
                                var entityRadius10: Float;
                                entityRadius10 = entity.radius;
                                var756 = var1374 < var1378 + entity.radius * 0.75;
                            } else {
                                var756 = false;
                            }
                        }
                    }
                } else {
                    var756 = false;
                }
                if (var756) {
                    var var1385: en.mob.S_LilStaphy;
                    var1385 = (switch (arg0) { case __ClosureCtx_13829.Ctx(__param, _): __param; });
                    var item4: tool.InventItem;
                    item4 = var1385.item;
                    var var1387: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
                    var1387 = (switch (arg0) { case __ClosureCtx_13829.Ctx(_, __param): __param; });
                    var power4: Dynamic;
                    power4 = var1387.power;
                    var var1392: Float;
                    if (power4 == null) {
                        var1392 = 0.0;
                    } else {
                        var typeof4: Type.ValueType;
                        typeof4 = Type.typeof(power4);
                        switch (typeof4) {
                            case TInt, TFloat:
                                var1392 = cast(power4, Float);
                            case TBool:
                                var1392 = (cast(power4, Bool) == true ? 1.0 : 0.0);
                            case TClass(var1400):
                                if (var1400 != hl.types.ArrayBase) {
                                    if (var1400 != String) {
                                        var1392 = 0.0;
                                    } else {
                                        var var1521: String = (power4 == null ? null : Std.string(power4));
                                        var1392 = cast(Std.parseInt("0x" + var1521.substr(1, 999)), Int);
                                    }
                                } else {
                                    var var1404: Array<Float>;
                                    var1404 = power4;
                                    if (var1404.length == 1) {
                                        if (!false && !Cdb.NO_RANDOM) {
                                            var var1417: Float;
                                            var1417 = var1404[0];
                                            var var1426: Float;
                                            if (null == null) {
                                                var1426 = 0.9 + Math.random() * 0.20000000000000007;
                                            } else {
                                                var seed3: Float;
                                                seed3 = null.seed;
                                                var var1431: Float;
                                                var1431 = (null.seed * 16807.0) % 2147483647.0;
                                                null.seed = var1431;
                                                var1426 = 0.9 + ((Std.int(var1431) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                            }
                                            var var1444: Float;
                                            var1444 = var1417 * var1426;
                                            var typeof5: Type.ValueType;
                                            typeof5 = Type.typeof(var1404[0]);
                                            var var1453: Type.ValueType;
                                            var1453 = Type.ValueType.TInt;
                                            var var1460: Float = (typeof5 == var1453 ? Std.int((var1444 > 0.0 ? var1444 + 0.5 : (var1444 < 0.0 ? var1444 - 0.5 : 0.0))) : var1444);
                                            var1392 = var1460;
                                        } else {
                                            var1392 = var1404[0];
                                        }
                                    } else {
                                        if (false) {
                                            var1392 = (var1404[0] + var1404[1]) * 0.5;
                                        } else {
                                            if (null == null) {
                                                var var1478: Float;
                                                var1478 = var1404[0];
                                                var1392 = var1478 + Math.random() * (var1404[1] - var1478);
                                            } else {
                                                var var1494: Float;
                                                var1494 = var1404[0];
                                                var seed4: Float;
                                                seed4 = null.seed;
                                                var var1502: Float;
                                                var1502 = (null.seed * 16807.0) % 2147483647.0;
                                                null.seed = var1502;
                                                var1392 = var1494 + ((Std.int(var1502) & 1073741823) : Int) % 10007 / 10007.0 * (var1404[1] - var1494);
                                            }
                                        }
                                    }
                                }
                            default:
                                var1392 = 0.0;
                        }
                    }
                    var var1530: en.mob.S_LilStaphy;
                    var1530 = (switch (arg0) { case __ClosureCtx_13829.Ctx(__param, _): __param; });
                    atk = tool.atk.AttackUtils.createFromHeroItem(var1530, item4, var1392);
                    tool.atk.AttackUtils.hit(atk, entity);
                }
            }
        }
    }
}
