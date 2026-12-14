// This file has been completely decompiled.
package en.mob;

import tool.skill.OldSkill;
import level.Platform;
import libs.heaps.HParticle;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.HSprite;

class S_HeroWorm extends en.Mob {
    public static var __eclids: Array<Int> = [43454, 32068, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.S_HeroWorm);

    public var tcx: Int;
    public var tcy: Int;
    public var ratSpeed: Float;
    public var distort: Float;
    public var sourceItem: tool.InventItem;
    public var maxParentDist: Float;
    public var teleport: OldSkill;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        var cdInst: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var cdInst3: tool.Cooldown.CdInst;
        this.maxParentDist = -1.0;
        super(lvl, x, y, "S_HeroWorm", dmgTier, lifeTier);
        this.baseWeight = 5.0;
        this.radius = 12.0;
        this.hei = 28.799999999999997;
        super.set_team(this._level.teamHero);
        this.distort = 0.0;
        var cd2: tool.Cooldown = this.cd;
        var var44: Float = Math.ffloor(Math.random() * 1.5 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(138412032);
        if (get2 == null || var44 >= get2.frames || !false) {
            if (var44 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var44;
                } else {
                    cdInst = new tool.Cooldown.CdInst(138412032, var44);
                    cd2.fastCheck.set(138412032, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        this.ratSpeed = 0.8 + Math.random() * 0.3999999999999999;
        var cd3: tool.Cooldown = this.cd;
        var var71: Float = Math.ffloor(99999.0 * this.cd.baseFps * 1000.0) / 1000.0;
        var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(132120576);
        if (get3 == null || var71 >= get3.frames || !false) {
            if (var71 <= 0.0 && get3 != null) {
                if (get3 != null) {
                    cd3.cdList.remove(get3);
                    get3.frames = 0.0;
                    cd3.fastCheck.remove(get3.k);
                }
            } else {
                if (get3 != null) {
                    get3.frames = var71;
                } else {
                    cdInst2 = new tool.Cooldown.CdInst(132120576, var71);
                    cd3.fastCheck.set(132120576, cdInst2);
                    cd3.cdList.push(cdInst2);
                }
            }
        }
        var cd4: tool.Cooldown = this.cd;
        var var104: Float = Math.ffloor((1.0 + Math.random() * 7.0) * this.cd.baseFps * 1000.0) / 1000.0;
        var get4: tool.Cooldown.CdInst = cd4.fastCheck.get(140509184);
        if (get4 == null || var104 >= get4.frames || !false) {
            if (var104 <= 0.0 && get4 != null) {
                if (get4 != null) {
                    cd4.cdList.remove(get4);
                    get4.frames = 0.0;
                    cd4.fastCheck.remove(get4.k);
                }
            } else {
                if (get4 != null) {
                    get4.frames = var104;
                } else {
                    cdInst3 = new tool.Cooldown.CdInst(140509184, var104);
                    cd4.fastCheck.set(140509184, cdInst3);
                    cd4.cdList.push(cdInst3);
                }
            }
        }
        super.setAffectS(5, 1.0, 0.0, null);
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

    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.S_HeroWorm {
        var e: en.mob.S_HeroWorm = new en.mob.S_HeroWorm(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public function setDurationS(t: Float): Void {
        var cdInst: tool.Cooldown.CdInst;
        var cd2: tool.Cooldown = this.cd;
        var var18: Float = Math.ffloor(t * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(132120576);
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
                    cdInst = new tool.Cooldown.CdInst(132120576, var18);
                    cd2.fastCheck.set(132120576, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, null, 0.5, 0.9, null, null, null, null);
        this.spr.get_anim().registerStateAnim("friendlyWorm", 0, null, null, true, null);
        var var24: Float = Math.random() * 0.09999999999999998;
        this.sprScaleX = this.sprScaleY = 0.9 + var24;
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
        atk.dynOnChargeComplete = () -> atk.playReleaseSfx(null, null, false, 0.0, null);
        atk.dynOnAttackAnim = function() {
        var var10: Bool;
        var cdInst: tool.Cooldown.CdInst;
        var var78: Int;
        var var86: Float;
        var var88: Float;
        var var92: Float;
        var var94: Int;
        var pf: Platform;
        var var101: Float;
        var arg0Cd: tool.Cooldown = this.cd;
        var var43: Float = (2.0 + Math.random() * 6.0) * this.cd.baseFps;
        if (arg0Cd.fastCheck.exists(1728053248)) {
            var10 = true;
        } else {
            var var47: Float = Math.ffloor(var43 * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = arg0Cd.fastCheck.get(1728053248);
            if (get2 == null || var47 >= get2.frames || !false) {
                if (var47 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        arg0Cd.cdList.remove(get2);
                        get2.frames = 0.0;
                        arg0Cd.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var47;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(1728053248, var47);
                        arg0Cd.fastCheck.set(1728053248, cdInst);
                        arg0Cd.cdList.push(cdInst);
                    }
                }
            }
            var10 = false;
        }
        if (!var10) {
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
        this.teleport.dynOnChargeStart = () -> this.teleport.playChargeSfx(0.2, null, false, 0.0, null);
        this.teleport.dynOnCharging = (r) -> this._level.fx.chargeCaster(this, r, 16528240);
        var teleport2: OldSkill = this.teleport;
        var secToFrames2: Float = teleport2.secToFrames(inf1.coolDown * 2.0);
        teleport2.coolDownF = secToFrames2;
        teleport2.onSetCooldown(secToFrames2);
    }

    public override function getMoveSpeedMul(): Float {
        return super.getMoveSpeedMul() * (this.cd.fastCheck.exists(1730150400) ? 2.1 : 1.0) * this.ratSpeed;
    }

    public override function onHorizontalStep(): Void {
        var cdInst: tool.Cooldown.CdInst;
        super.onHorizontalStep();
        var cd2: tool.Cooldown = this.cd;
        var var18: Float = Math.ffloor(0.2 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(222298112);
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
                    cdInst = new tool.Cooldown.CdInst(222298112, var18);
                    cd2.fastCheck.set(222298112, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
    }

    public override function postUpdate(): Void {
        var var9: Bool;
        var var35: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var51: Bool;
        super.postUpdate();
        if (this.cd.fastCheck.exists(1730150400)) {
            var cd2: tool.Cooldown = this.cd;
            var var29: Float = 0.06 * this.cd.baseFps;
            if (cd2.fastCheck.exists(2097152000)) {
                var9 = true;
            } else {
                var35 = Math.ffloor(var29 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(2097152000);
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
                            cdInst = new tool.Cooldown.CdInst(2097152000, var35);
                            cd2.fastCheck.set(2097152000, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var9 = false;
            }
            var51 = !var9;
        } else {
            var51 = false;
        }
        if (var51) {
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
        var var8: Float;
        var var17: Float;
        var var11: Float;
        var var34: Float;
        if (Std.is(source, en.Interactive)) {
            return;
        }
        if (source == null) {
            var8 = 99999.0;
        } else {
            if (source == null) {
                var17 = 99999.0;
            } else {
                var11 = this.cx + this.xr - (source.cx + source.xr);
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
        var t: Entity;
        var var5: Float;
        var var43: Float;
        var var49: Float;
        var var62: Float;
        var cdInst: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var h: tool.DecisionHelper;
        var hElementsCount: Int;
        var item2: tool.CPoint;
        var var144: Float;
        var var152: Float;
        var var156: Float;
        var var160: Float;
        var var163: tool.DecisionHelper.DecisionElement;
        var hElementsCount2: Int;
        var var194: tool.DecisionHelper.DecisionElement;
        var best: tool.CPoint;
        var cd4: tool.Cooldown;
        var var215: Float;
        var var35: Bool;
        var var223: Float;
        var get4: tool.Cooldown.CdInst;
        var cdInst3: tool.Cooldown.CdInst;
        var move2: tool.AutoMove;
        var var254: Int;
        var left2: Int;
        var pf: Platform;
        var var262: Int;
        var var263: Int;
        var pf2: Platform;
        var var270: Float;
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
        var var282: Int;
        var var288: Float;
        var var293: Int;
        var var303: Float;
        var var306: Float;
        var var310: Float;
        var var313: Int;
        var pf3: Platform;
        var var322: Float;
        var propsFrict: Null<Float>;
        var cd5: tool.Cooldown;
        var var345: Float;
        var get5: tool.Cooldown.CdInst;
        var cdInst4: tool.Cooldown.CdInst;
        var cd6: tool.Cooldown;
        var var376: Float;
        var get6: tool.Cooldown.CdInst;
        var cdInst5: tool.Cooldown.CdInst;
        var move3: tool.AutoMove;
        var pf4: Platform;
        var var404: Int;
        var tCx: Int;
        var var406: Int;
        var pf5: Platform;
        var move4: tool.AutoMove;
        var left3: Int;
        var tCx2: Int;
        var var414: Int;
        var pf6: Platform;
        if (super.get_pf() == null) {
            return;
        }
        if (this.aTarget == null) {
            t = this.parent;
        } else {
            t = this.aTarget;
        }
        if (t == null) {
            var5 = 99999.0;
        } else {
            if (t == null) {
                var43 = 99999.0;
            } else {
                var49 = this.cx + this.xr - (t.cx + t.xr);
                var62 = this.cy + this.yr - 0.020833333333333332 * this.hei - (t.cy + t.yr - 0.020833333333333332 * t.hei);
                var43 = var49 * var49 + var62 * var62;
            }
            var5 = Math.sqrt(var43);
        }
        if (var5 >= 3.0 && !this.cd.fastCheck.exists(138412032)) {
            var cd2: tool.Cooldown = this.cd;
            var var77: Float = Math.ffloor(2.0 * this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1730150400);
            if (get2 == null || var77 >= get2.frames || !false) {
                if (var77 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var77;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(1730150400, var77);
                        cd2.fastCheck.set(1730150400, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            var cd3: tool.Cooldown = this.cd;
            var var106: Float = Math.ffloor((2.0 + Math.random() * 2.0) * this.cd.baseFps * 1000.0) / 1000.0;
            var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(138412032);
            if (get3 == null || var106 >= get3.frames || !false) {
                if (var106 <= 0.0 && get3 != null) {
                    if (get3 != null) {
                        cd3.cdList.remove(get3);
                        get3.frames = 0.0;
                        cd3.fastCheck.remove(get3.k);
                    }
                } else {
                    if (get3 != null) {
                        get3.frames = var106;
                    } else {
                        cdInst2 = new tool.Cooldown.CdInst(138412032, var106);
                        cd3.fastCheck.set(138412032, cdInst2);
                        cd3.cdList.push(cdInst2);
                    }
                }
            }
        }
        if (t == null) {
            super.behaviour_platformPatrol();
        } else {
            if (t == this.parent) {
                if (t.get_pf() != null && t.get_pf() != super.get_pf() && super.canTeleportNow() && this.teleport.isReady() && !super.moveBlocked()) {
                    h = new tool.DecisionHelper((cast t.get_pf().getPoints() : Array<Dynamic>));
                    hElementsCount = h.elementsCount;
                    for (var28 in 0...hElementsCount) {
                        if (!h.all[var28].out) {
                            item2 = h.all[var28].item;
                            var144 = t.cx + t.xr;
                            var152 = t.cy + t.yr - 0.020833333333333332 * t.hei;
                            var156 = item2.cx + 0.5;
                            var160 = item2.cy + 0.5;
                            var163 = h.all[var28];
                            var163.score += -Math.sqrt((var144 - var156) * (var144 - var156) + (var152 - var160) * (var152 - var160));
                        }
                    }
                    hElementsCount2 = h.elementsCount;
                    for (var178 in 0...hElementsCount2) {
                        if (!h.all[var178].out) {
                            h.all[var178].item;
                            var194 = h.all[var178];
                            var194.score += Math.random() * 2.0;
                        }
                    }
                    best = h.getBest();
                    if (best != null) {
                        this.teleportTo(best.cx, best.cy);
                    }
                } else {
                    if (t.get_pf() != null && t.get_pf() == super.get_pf()) {
                        cd4 = this.cd;
                        var215 = (1.0 + Math.random()) * this.cd.baseFps;
                        if (cd4.fastCheck.exists(1732247552)) {
                            var35 = true;
                        } else {
                            var223 = Math.ffloor(var215 * 1000.0) / 1000.0;
                            get4 = cd4.fastCheck.get(1732247552);
                            if (get4 == null || var223 >= get4.frames || !false) {
                                if (var223 <= 0.0 && get4 != null) {
                                    if (get4 != null) {
                                        cd4.cdList.remove(get4);
                                        get4.frames = 0.0;
                                        cd4.fastCheck.remove(get4.k);
                                    }
                                } else {
                                    if (get4 != null) {
                                        get4.frames = var223;
                                    } else {
                                        cdInst3 = new tool.Cooldown.CdInst(1732247552, var223);
                                        cd4.fastCheck.set(1732247552, cdInst3);
                                        cd4.cdList.push(cdInst3);
                                    }
                                }
                            }
                            var35 = false;
                        }
                        if (!var35) {
                            move2 = this.move;
                            var254 = t.cx + Std.random(4 + 1) * (Std.random(2) * 2 - 1);
                            left2 = super.get_pf().left;
                            pf = super.get_pf();
                            var262 = pf.left + pf.wid - 1;
                            if (var254 < left2) {
                                var263 = left2;
                            } else {
                                if (var262 < var254) {
                                    var263 = var262;
                                } else {
                                    var263 = var254;
                                }
                            }
                            pf2 = super.get_pf();
                            move2.goto(var263, pf2.walkY);
                        }
                    }
                }
            } else {
                var270 = t.cx - this.cx;
                if ((var270 < 0.0 ? -var270 : var270) > 2.0 && !this.cd.fastCheck.exists(140509184)) {
                    inf = super.getOldSkillInfos("jump");
                    var282 = ((this.cx < t.cx ? 1 : -1) >= 0 ? 1 : -1);
                    if (this.onDirChange != null && this.dir != var282) {
                        this.onDirChange(var282);
                    }
                    this.dir = var282;
                    var288 = this.dir * cast(inf.props.bump, Float);
                    if (this.life > 0 && !this.destroyed) {
                        var293 = (var288 > 0.0 ? 1 : -1);
                        var303 = 0.5 + (this.dx + this.bdx + (var288 < 0.0 ? -var288 : var288)) * 5.0;
                        if (super.get_pf() == null) {
                            var306 = 0.0;
                        } else {
                            var310 = this.cx + this.xr;
                            if (var293 == -1) {
                                var313 = super.get_pf().left;
                            } else {
                                pf3 = super.get_pf();
                                var313 = pf3.left + pf3.wid - 1 + 1;
                            }
                            var322 = var310 - var313;
                            var306 = (var322 < 0.0 ? -var322 : var322);
                        }
                        if (var303 < var306) {
                            super.bump(var288, -0.3, true);
                        }
                    }
                    propsFrict = inf.props.frict;
                    this.frict = cast(propsFrict, Float);
                    cd5 = this.cd;
                    var345 = Math.ffloor(inf.coolDown * (0.8 + Math.random() * 0.3999999999999999) * this.cd.baseFps * 1000.0) / 1000.0;
                    get5 = cd5.fastCheck.get(140509184);
                    if (get5 == null || var345 >= get5.frames || !false) {
                        if (var345 <= 0.0 && get5 != null) {
                            if (get5 != null) {
                                cd5.cdList.remove(get5);
                                get5.frames = 0.0;
                                cd5.fastCheck.remove(get5.k);
                            }
                        } else {
                            if (get5 != null) {
                                get5.frames = var345;
                            } else {
                                cdInst4 = new tool.Cooldown.CdInst(140509184, var345);
                                cd5.fastCheck.set(140509184, cdInst4);
                                cd5.cdList.push(cdInst4);
                            }
                        }
                    }
                    cd6 = this.cd;
                    var376 = Math.ffloor(cast(inf.props.duration, Float) * this.cd.baseFps * 1000.0) / 1000.0;
                    get6 = cd6.fastCheck.get(1226833920);
                    if (get6 == null || var376 >= get6.frames || !false) {
                        if (var376 <= 0.0 && get6 != null) {
                            if (get6 != null) {
                                cd6.cdList.remove(get6);
                                get6.frames = 0.0;
                                cd6.fastCheck.remove(get6.k);
                            }
                        } else {
                            if (get6 != null) {
                                get6.frames = var376;
                            } else {
                                cdInst5 = new tool.Cooldown.CdInst(1226833920, var376);
                                cd6.fastCheck.set(1226833920, cdInst5);
                                cd6.cdList.push(cdInst5);
                            }
                        }
                    }
                } else {
                    if (this.cx < t.cx) {
                        move3 = this.move;
                        pf4 = super.get_pf();
                        var404 = pf4.left + pf4.wid - 1;
                        tCx = t.cx;
                        if (var404 < tCx) {
                            var406 = var404;
                        } else {
                            var406 = tCx;
                        }
                        pf5 = super.get_pf();
                        move3.goto(var406, pf5.walkY);
                    } else {
                        move4 = this.move;
                        left3 = super.get_pf().left;
                        tCx2 = t.cx;
                        if (tCx2 < left3) {
                            var414 = left3;
                        } else {
                            var414 = tCx2;
                        }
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
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1226833920);
            if (get2 != null) {
                cd2.cdList.remove(get2);
                get2.frames = 0.0;
                cd2.fastCheck.remove(get2.k);
            }
            this.frict = 0.3;
        }
    }

    public function depop(): Void {
        if (this.destroyed) {
            return;
        }
        var fx2: Fx = this._level.fx;
        var var21: Float = this.cx + this.xr;
        var var31: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        var flesh12: Null<Int> = this._infos.flesh1;
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        fx2.dirtExplosion(var21 * 24.0, var31, 24.0, cast(flesh12, Int), cast(this._infos.flesh2, Int));
        super.destroy();
    }

    public override function fixedUpdate(): Void {
        var var26: Float;
        var var27: Float;
        var var33: Float;
        var var46: Float;
        var var12: Bool;
        super.fixedUpdate();
        if (this.maxParentDist > 0.0) {
            var parent2: Entity = this.parent;
            if (parent2 == null) {
                var26 = 99999.0;
            } else {
                if (parent2 == null) {
                    var27 = 99999.0;
                } else {
                    var33 = this.cx + this.xr - (parent2.cx + parent2.xr);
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
            this._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_sidekick_worm_die.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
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
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var5: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var16: Int = input2.get(inPos2);
        if (var16 == 128) {
            var16 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.tcx = var16;
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos3: Int = __ctx.inPos;
        var var25: Int = inPos3;
        __ctx.inPos = inPos3 + 1;
        var var27: Int = input3.get(inPos3);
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
