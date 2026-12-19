// This file has been completely decompiled.
package en.mob;

import tool.skill.OldSkill;
import level.Platform;
import libs.heaps.HParticle;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.HSprite;

class S_HeroWorm extends en.Mob {
    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.S_HeroWorm {
        var e: en.mob.S_HeroWorm = new en.mob.S_HeroWorm(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public static var __eclids: Array<Int> = [43454, 32068, 38538];
    public var tcx: Int;
    public var tcy: Int;
    public var ratSpeed: Float;
    public var distort: Float;
    public var sourceItem: tool.InventItem;
    public var maxParentDist: Float;
    public var teleport: OldSkill;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        this.maxParentDist = -1.0;
        super(lvl, x, y, "S_HeroWorm", dmgTier, lifeTier);
        this.baseWeight = 5.0;
        this.radius = 12.0;
        this.hei = 28.799999999999997;
        super.set_team(this._level.teamHero);
        this.distort = 0.0;
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(138412032, Math.random() * 1.5 * this.cd.baseFps, false);
        this.ratSpeed = 0.8 + Math.random() * 0.3999999999999999;
        var cd3: tool.Cooldown = this.cd;
        cd3._setF(132120576, 99999.0 * this.cd.baseFps, false);
        var cd4: tool.Cooldown = this.cd;
        cd4._setF(140509184, (1.0 + Math.random() * 7.0) * this.cd.baseFps, false);
        super.setAffectS(5, 1.0);
        this.dontStopBullets = true;
        this.colLayer = 32;
        var gameData: tool.GameData = this._level.game.data;
        var headCheckHelperBlobbyGumHeadFlagName: String = tool.HeadCheckHelper.blobbyGumHeadFlagName;
        if (gameData.gameFlags.exists(headCheckHelperBlobbyGumHeadFlagName)) {
            gameData.gameFlags.set(headCheckHelperBlobbyGumHeadFlagName, tool.GameData.inlineL300(cast(gameData.gameFlags.get(headCheckHelperBlobbyGumHeadFlagName), Int)));
        } else {
            gameData.gameFlags.set(headCheckHelperBlobbyGumHeadFlagName, 1);
        }
        if (tool.HeadCheckHelper.checkBlobbyGum()) {
            this._level.game.log.head("BlobbyFlameGum");
        }
    }

    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.S_HeroWorm);

    public function setDurationS(t: Float): Void {
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(132120576, t * this.cd.baseFps, false);
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, null, 0.5, 0.9, null, null, null, null);
        this.spr.get_anim().registerStateAnim("friendlyWorm", 0, null, null);
        this.sprScaleX = this.sprScaleY = 0.9 + Math.random() * 0.09999999999999998;
        super.disableBar();
    }

    public override function initSkills(): Void {
        super.initSkills();
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("cc");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk.addFrontCircle(inf.radius, null, null);
        atk.dynOnChargeStart = () -> {
        this.spr.get_anim().play("friendlyWormAtkLoad", null, null).loop(null);
        atk.playChargeSfx(0.2, null, false, 0.0, null);
        return;
    };
        atk.dynOnChargeComplete = function(): Void { atk.playReleaseSfx(null, null, false, 0.0, null); };
        atk.dynOnAttackAnim = function() {
        var var78: Int;
        var var86: Float;
        var var88: Float;
        var var92: Float;
        var var94: Int;
        var pf: Platform;
        var var101: Float;
        if (!this.cd._hasSetF(1728053248, (2.0 + Math.random() * 6.0) * this.cd.baseFps, false)) {
            var var69: Float = this.dir * (0.1 + Math.random() * 0.1);
            var var74: Float = 0.2 + Math.random() * 0.09999999999999998;
            if (this.life > 0 && !this.destroyed) {
                var78 = (var69 > 0.0 ? 1 : -1);
                var86 = 0.5 + (this.dx + this.bdx + (var69 < 0.0 ? -var69 : var69)) * 5.0;
                if (this.get_pf() == null) {
                    var88 = 0.0;
                } else {
                    var92 = this.cx + this.xr;
                    if (var78 == -1) {
                        var94 = this.get_pf().left;
                    } else {
                        pf = this.get_pf();
                        var94 = pf.left + pf.wid - 1 + 1;
                    }
                    var101 = var92 - var94;
                    var88 = (var101 < 0.0 ? -var101 : var101);
                }
                if (var86 < var88) {
                    this.bump(var69, -var74, true);
                }
            }
        }
        var anim: AnimManager = this.spr.get_anim();
        anim.play("friendlyWormAtk", null, null).loop(null);
        if (!anim.destroyed && anim.stack.length > 0) {
            anim.stack[anim.stack.length - 1].playDuration = 9.0;
        }
        var p: HParticle = this._level.fx.playEnmAnim("trackerAtkFx/fxTrackerAtk", (this.cx + this.xr) * 24.0 + this.dir * 25, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.dir, 0.35, null, null);
        p.a = 0.5;
    };
        atk.dynOnTouchEntity = (this_) -> {
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromHero(this, inf.power, null);
        if (this.sourceItem != null) {
            a.useItemAffixes(this.sourceItem);
        }
        a.addTag(5);
        a.addTag(4);
        a.breachBonus = -1.0;
        tool.atk.AttackUtils.hit(a, this_);
        return;
    };
        var inf1: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("teleport");
        this.teleport = new OldSkill(inf1.id, this, function(_arg: Float) {
        var var16: Int;
        if (this.cx < this.tcx) {
            var16 = 1;
        } else {
            if (this.tcx < this.cx) {
                var16 = -1;
            } else {
                var16 = this.dir;
            }
        }
        var var20: Int = (var16 >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var20) {
            this.onDirChange(var20);
        }
        this.dir = var20;
        this._level.fx.dash(this, this.dir, 16528240);
        this.setPosCase(this.tcx, this.tcy, null, null);
        this.teleport.playReleaseSfx(0.1, null, false, 0.0, null);
    });
        this.teleport.useSoundsFromMob(inf1);
        this.teleport.setTimers(inf1.charge + Math.random() * 0.3, inf1.coolDown, null);
        this.teleport.dynOnChargeStart = function(): Void { this.teleport.playChargeSfx(0.2, null, false, 0.0, null); };
        this.teleport.dynOnCharging = function(r): Void { this._level.fx.chargeCaster(this, r, 16528240); };
        var teleport2: OldSkill = this.teleport;
        var secToFrames2: Float = teleport2.secToFrames(inf1.coolDown * 2.0);
        teleport2.coolDownF = secToFrames2;
        teleport2.onSetCooldown(secToFrames2);
    }

    public override function getMoveSpeedMul(): Float {
        return super.getMoveSpeedMul() * (this.cd.fastCheck.exists(1730150400) ? 2.1 : 1.0) * this.ratSpeed;
    }

    public override function onHorizontalStep(): Void {
        super.onHorizontalStep();
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(222298112, 0.2 * this.cd.baseFps, false);
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.cd.fastCheck.exists(1730150400) && !this.cd._hasSetF(2097152000, 0.06 * this.cd.baseFps, false)) {
            var fx2: Fx = this._level.fx;
            var var56: Float = this.cx + this.xr;
            var var62: Float = this.cy + this.yr;
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            var flesh12: Null<Int> = this._infos.flesh1;
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            fx2.slimeGroundWalk(var56 * 24.0, var62 * 24.0, cast(flesh12, Int), cast(this._infos.flesh2, Int));
        }
        if (this.cd.fastCheck.exists(222298112)) {
            this.distort += 0.3 * super.get_tmod();
            var spr2: HSprite = this.spr;
            var var93: Float = spr2.scaleX * (1.0 + 0.15 * Math.cos(this.distort));
            spr2.posChanged = true;
            spr2.scaleX = var93;
            var spr3: HSprite = this.spr;
            var var103: Float = spr3.scaleY * (1.0 + 0.15 * Math.sin(this.distort));
            spr3.posChanged = true;
            spr3.scaleY = var103;
        } else {
            this.distort += 0.07 * super.get_tmod();
            var spr4: HSprite = this.spr;
            var var118: Float = spr4.scaleX * (1.0 + 0.08 * Math.cos(this.distort));
            spr4.posChanged = true;
            spr4.scaleX = var118;
            var spr5: HSprite = this.spr;
            var var128: Float = spr5.scaleY * (1.0 + 0.08 * Math.sin(this.distort));
            spr5.posChanged = true;
            spr5.scaleY = var128;
        }
    }

    public override function addThreat(source: Entity, v: Float, max: Float = 999.0): Void {
        if (Std.is(source, en.Interactive)) {
            return;
        }
        var var8: Float;
        if (source == null) {
            var8 = 99999.0;
        } else {
            var var17: Float;
            if (source == null) {
                var17 = 99999.0;
            } else {
                var var11: Float;
                var11 = this.cx + this.xr - (source.cx + source.xr);
                var var34: Float;
                var34 = this.cy + this.yr - 0.020833333333333332 * this.hei - (source.cy + source.yr - 0.020833333333333332 * source.hei);
                var17 = var11 * var11 + var34 * var34;
            }
            var8 = Math.sqrt(var17);
        }
        var var41: Float = 1.0 - var8 / 12.0;
        super.addThreat(source, v * (0.25 + 0.75 * (var41 < 0.0 ? 0.0 : (var41 > 1.0 ? 1.0 : var41))), max);
    }

    public function teleportTo(x: Int, y: Int): Bool {
        var s: OldSkill = this.teleport;
        if (!s.isReady() || super.aiLocked() || super.isUnconscious()) {
            return false;
        }
        this.tcx = x;
        this.tcy = y;
        if (this.delayedVolte != null) {
            super.onDelayedVolteCancel();
            this.delayedVolte = null;
        }
        this.move.stop();
        s.prepare(null);
        return true;
    }

    public override function behaviourAi(): Void {
        if (super.get_pf() == null) {
            return;
        }
        var t: Entity;
        if (this.aTarget == null) {
            t = this.parent;
        } else {
            t = this.aTarget;
        }
        var var5: Float;
        if (t == null) {
            var5 = 99999.0;
        } else {
            var var43: Float;
            if (t == null) {
                var43 = 99999.0;
            } else {
                var var49: Float;
                var49 = this.cx + this.xr - (t.cx + t.xr);
                var var62: Float;
                var62 = this.cy + this.yr - 0.020833333333333332 * this.hei - (t.cy + t.yr - 0.020833333333333332 * t.hei);
                var43 = var49 * var49 + var62 * var62;
            }
            var5 = Math.sqrt(var43);
        }
        if (var5 >= 3.0 && !this.cd.fastCheck.exists(138412032)) {
            var cd2: tool.Cooldown = this.cd;
            cd2._setF(1730150400, 2.0 * this.cd.baseFps, false);
            var cd3: tool.Cooldown = this.cd;
            cd3._setF(138412032, (2.0 + Math.random() * 2.0) * this.cd.baseFps, false);
        }
        if (t == null) {
            super.behaviour_platformPatrol();
        } else {
            if (t == this.parent) {
                if (t.get_pf() != null && t.get_pf() != super.get_pf() && super.canTeleportNow() && this.teleport.isReady() && !super.moveBlocked()) {
                    var h: tool.DecisionHelper;
                    h = new tool.DecisionHelper((cast t.get_pf().getPoints() : Array<Dynamic>));
                    var hElementsCount: Int;
                    hElementsCount = h.elementsCount;
                    for (var28 in 0...hElementsCount) {
                        if (!h.all[var28].out) {
                            var item2: tool.CPoint;
                            item2 = h.all[var28].item;
                            var var144: Float;
                            var144 = t.cx + t.xr;
                            var var152: Float;
                            var152 = t.cy + t.yr - 0.020833333333333332 * t.hei;
                            var var156: Float;
                            var156 = item2.cx + 0.5;
                            var var160: Float;
                            var160 = item2.cy + 0.5;
                            var var163: tool.DecisionHelper.DecisionElement;
                            var163 = h.all[var28];
                            var163.score += -Math.sqrt((var144 - var156) * (var144 - var156) + (var152 - var160) * (var152 - var160));
                        }
                    }
                    var hElementsCount2: Int;
                    hElementsCount2 = h.elementsCount;
                    for (var178 in 0...hElementsCount2) {
                        if (!h.all[var178].out) {
                            h.all[var178].item;
                            var var194: tool.DecisionHelper.DecisionElement;
                            var194 = h.all[var178];
                            var194.score += Math.random() * 2.0;
                        }
                    }
                    var best: tool.CPoint;
                    best = h.getBest();
                    if (best != null) {
                        this.teleportTo(best.cx, best.cy);
                    }
                } else {
                    if (t.get_pf() != null && t.get_pf() == super.get_pf()) {
                        if (!this.cd._hasSetF(1732247552, (1.0 + Math.random()) * this.cd.baseFps, false)) {
                            var move2: tool.AutoMove;
                            move2 = this.move;
                            var var254: Int;
                            var254 = t.cx + Std.random(4 + 1) * (Std.random(2) * 2 - 1);
                            var left2: Int;
                            left2 = super.get_pf().left;
                            var pf: Platform;
                            pf = super.get_pf();
                            var var262: Int;
                            var262 = pf.left + pf.wid - 1;
                            var var263: Int;
                            if (var254 < left2) {
                                var263 = left2;
                            } else {
                                if (var262 < var254) {
                                    var263 = var262;
                                } else {
                                    var263 = var254;
                                }
                            }
                            var pf2: Platform;
                            pf2 = super.get_pf();
                            move2.goto(var263, pf2.walkY);
                        }
                    }
                }
            } else {
                var var270: Float;
                var270 = t.cx - this.cx;
                if ((var270 < 0.0 ? -var270 : var270) > 2.0 && !this.cd.fastCheck.exists(140509184)) {
                    var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
                    inf = super.getOldSkillInfos("jump");
                    var var282: Int;
                    var282 = ((this.cx < t.cx ? 1 : -1) >= 0 ? 1 : -1);
                    if (this.onDirChange != null && this.dir != var282) {
                        this.onDirChange(var282);
                    }
                    this.dir = var282;
                    var var288: Float;
                    var288 = this.dir * cast(inf.props.bump, Float);
                    if (this.life > 0 && !this.destroyed) {
                        var var293: Int;
                        var293 = (var288 > 0.0 ? 1 : -1);
                        var var303: Float;
                        var303 = 0.5 + (this.dx + this.bdx + (var288 < 0.0 ? -var288 : var288)) * 5.0;
                        var var306: Float;
                        if (super.get_pf() == null) {
                            var306 = 0.0;
                        } else {
                            var var310: Float;
                            var310 = this.cx + this.xr;
                            var var313: Int;
                            if (var293 == -1) {
                                var313 = super.get_pf().left;
                            } else {
                                var pf3: Platform;
                                pf3 = super.get_pf();
                                var313 = pf3.left + pf3.wid - 1 + 1;
                            }
                            var var322: Float;
                            var322 = var310 - var313;
                            var306 = (var322 < 0.0 ? -var322 : var322);
                        }
                        if (var303 < var306) {
                            super.bump(var288, -0.3, true);
                        }
                    }
                    var propsFrict: Null<Float>;
                    propsFrict = inf.props.frict;
                    this.frict = cast(propsFrict, Float);
                    var cd5: tool.Cooldown;
                    cd5 = this.cd;
                    cd5._setF(140509184, inf.coolDown * (0.8 + Math.random() * 0.3999999999999999) * this.cd.baseFps, false);
                    var cd6: tool.Cooldown;
                    cd6 = this.cd;
                    cd6._setF(1226833920, cast(inf.props.duration, Float) * this.cd.baseFps, false);
                } else {
                    if (this.cx < t.cx) {
                        var move3: tool.AutoMove;
                        move3 = this.move;
                        var pf4: Platform;
                        pf4 = super.get_pf();
                        var var404: Int;
                        var404 = pf4.left + pf4.wid - 1;
                        var tCx: Int;
                        tCx = t.cx;
                        var var406: Int;
                        if (var404 < tCx) {
                            var406 = var404;
                        } else {
                            var406 = tCx;
                        }
                        var pf5: Platform;
                        pf5 = super.get_pf();
                        move3.goto(var406, pf5.walkY);
                    } else {
                        var move4: tool.AutoMove;
                        move4 = this.move;
                        var left3: Int;
                        left3 = super.get_pf().left;
                        var tCx2: Int;
                        tCx2 = t.cx;
                        var var414: Int;
                        if (tCx2 < left3) {
                            var414 = left3;
                        } else {
                            var414 = tCx2;
                        }
                        var pf6: Platform;
                        pf6 = super.get_pf();
                        move4.goto(var414, pf6.walkY);
                    }
                }
            }
        }
    }

    public override function onLand(floors: Float): Void {
        super.onLand(floors);
        if (this.cd.fastCheck.exists(1226833920)) {
            var cd2: tool.Cooldown = this.cd;
            cd2._unsetK(1226833920);
            this.frict = 0.3;
        }
    }

    public function depop(): Void {
        if (this.destroyed) {
            return;
        }
        var fx2: Fx = this._level.fx;
        var var21: Float = (this.cx + this.xr) * 24.0;
        var var31: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        var flesh12: Null<Int> = this._infos.flesh1;
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        fx2.dirtExplosion(var21, var31, 24.0, cast(flesh12, Int), cast(this._infos.flesh2, Int));
        super.destroy();
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var var12: Bool;
        if (this.maxParentDist > 0.0) {
            var parent2: Entity = this.parent;
            var var26: Float;
            if (parent2 == null) {
                var26 = 99999.0;
            } else {
                var var27: Float;
                if (parent2 == null) {
                    var27 = 99999.0;
                } else {
                    var var33: Float;
                    var33 = this.cx + this.xr - (parent2.cx + parent2.xr);
                    var var46: Float;
                    var46 = this.cy + this.yr - 0.020833333333333332 * this.hei - (parent2.cy + parent2.yr - 0.020833333333333332 * parent2.hei);
                    var27 = var33 * var33 + var46 * var46;
                }
                var26 = Math.sqrt(var27);
            }
            var12 = var26 > this.maxParentDist;
        } else {
            var12 = false;
        }
        if (var12) {
            this.depop();
        }
        if (!this.cd.fastCheck.exists(132120576)) {
            this.depop();
            var audioTmp1 = this._level.lAudio;
            var loaderTmp1 = hxd.Res.get_loader();
            audioTmp1.playEventAt((cast loaderTmp1.loadCache("sfx/enm/enm_sidekick_worm_die.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        }
    }

    public override function getDamageReduction(a: tool.atk.AttackData): Float {
        if (a.source != null && Std.is(a.source, en.Mob)) {
            var mobTarget: Entity = (cast a.source : en.Mob).aTarget;
            if (mobTarget != null && mobTarget.__uid != this.__uid && !a.hasAnyTag([3, 9, 14, 24])) {
                if (this._infos == null) {
                    this._infos = Data.mob.byId.get(this.type);
                }
                return cast(this._infos.props.prct, Float);
            }
        }
        return super.getDamageReduction(a);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.S_HeroWorm.__eclids;
    }

    public override function getCLID(): Int {
        return en.mob.S_HeroWorm.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var tcx2: Int = this.tcx;
        if (tcx2 >= 0 && tcx2 < 128) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = tcx2;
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
            (@:privateAccess out4.b).setI32((@:privateAccess out4.pos), tcx2);
            @:privateAccess out4.pos += 4;
        }
        var tcy2: Int = this.tcy;
        if (tcy2 >= 0 && tcy2 < 128) {
            var out5: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out5.pos) == (@:privateAccess out5.size)) {
                (@:privateAccess out5.__expand(0));
            }
            var b4: hl.Bytes = (@:privateAccess out5.b);
            var pos4: Int = (@:privateAccess out5.pos);
            @:privateAccess out5.pos = pos4 + 1;
            b4[pos4] = tcy2;
        } else {
            var out6: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
                (@:privateAccess out6.__expand(0));
            }
            var b5: hl.Bytes = (@:privateAccess out6.b);
            var pos5: Int = (@:privateAccess out6.pos);
            @:privateAccess out6.pos = pos5 + 1;
            b5[pos5] = 128;
            var out7: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out7.size) < (@:privateAccess out7.pos) + 4) {
                (@:privateAccess out7.__expand(0));
            }
            (@:privateAccess out7.b).setI32((@:privateAccess out7.pos), tcy2);
            @:privateAccess out7.pos += 4;
        }
        var ratSpeed2: Float = this.ratSpeed;
        var out8: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out8.size) < (@:privateAccess out8.pos) + 4) {
            (@:privateAccess out8.__expand(0));
        }
        if ((@:privateAccess out8.pos) & 3 == 0) {
            (@:privateAccess out8.b).setF32((@:privateAccess out8.pos), ratSpeed2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, ratSpeed2);
            ((@:privateAccess out8.b)).blit((@:privateAccess out8.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out8.pos += 4;
        var distort2: Float = this.distort;
        var out9: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out9.size) < (@:privateAccess out9.pos) + 4) {
            (@:privateAccess out9.__expand(0));
        }
        if ((@:privateAccess out9.pos) & 3 == 0) {
            (@:privateAccess out9.b).setF32((@:privateAccess out9.pos), distort2);
        } else {
            var bytesAlignBuffer2: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer2.setF32(0, distort2);
            ((@:privateAccess out9.b)).blit((@:privateAccess out9.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out9.pos += 4;
        __ctx.addKnownRef(this.sourceItem);
        var maxParentDist2: Float = this.maxParentDist;
        var out10: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out10.size) < (@:privateAccess out10.pos) + 4) {
            (@:privateAccess out10.__expand(0));
        }
        if ((@:privateAccess out10.pos) & 3 == 0) {
            (@:privateAccess out10.b).setF32((@:privateAccess out10.pos), maxParentDist2);
        } else {
            var bytesAlignBuffer3: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer3.setF32(0, maxParentDist2);
            ((@:privateAccess out10.b)).blit((@:privateAccess out10.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out10.pos += 4;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("tcx");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("tcy");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("ratSpeed");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("distort");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("sourceItem");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("tool.InventItem"));
        schema.fieldsNames.push("maxParentDist");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.mob.S_HeroWorm.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.maxParentDist = -1.0;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var var16: Int = __ctx.input.get(__ctx.inPos++);
        if (var16 == 128) {
            var16 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.tcx = var16;
        var var27: Int = __ctx.input.get(__ctx.inPos++);
        if (var27 == 128) {
            var27 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.tcy = var27;
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.ratSpeed = float;
        var float2: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.distort = float2;
        this.sourceItem = (cast __ctx.getRef(tool.InventItem, tool.InventItem.__clid) : tool.InventItem);
        var float3: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.maxParentDist = float3;
    }
}
