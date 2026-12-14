// This file has been completely decompiled.
package tool.weap;

import level.LevelMap;
import level.Platform;
import libs.heaps.HParticle;
import libs.heaps.slib.AnimManager;
class Trident extends tool.Cooldown.Weapon {
    public var hasBegunCharge: Bool;
    public var isDoingCharge: Bool;
    public var isCrit: Bool;
    public var canTurnNbLeft: Int;
    public var cancelByWeapon: Bool;
    public var stabbedEntity: Entity;

    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
        this.isDoingCharge = false;
        this.isCrit = false;
        this.canTurnNbLeft = 0;
        this.cancelByWeapon = false;
    }

    public function canInterruptCharge(): Bool {
        if (super.get_cycle() == 1 && this.hasBegunCharge) {
            return !this.owner.cd.fastCheck.exists(1409286144);
        }
        return false;
    }

    public override function isReady(): Bool {
        if (!super.isReady()) {
            return this.canInterruptCharge();
        }
        return true;
    }

    public override function canStartChargeEarly(): Bool {
        if (!super.canStartChargeEarly()) {
            return this.canInterruptCharge();
        }
        return true;
    }

    public override function canCancel(): Bool {
        return super.get_cycle() == 1 && this.isDoingCharge || super.canCancel();
    }

    public override function allowTurnDuringCharge(): Bool {
        var canTurnFreely: Bool = super.get_cycle() != 1 || this.owner.cd.fastCheck.exists(1411383296);
        var canTurnDuringCharge: Bool = this.canTurnNbLeft > 0 && !this.owner.cd.fastCheck.exists(1413480448);
        return (!canTurnFreely ? canTurnDuringCharge : true);
    }

    public override function onOwnerTurned(): Void {
        var cdInst: tool.Cooldown.CdInst;
        this.canTurnNbLeft--;
        var ownerCd: tool.Cooldown = this.owner.cd;
        var ownerCd2: tool.Cooldown = this.owner.cd;
        var var24: Float = Math.ffloor(cast(super.get_curSkillInf().props.aoeDuration, Float) * ownerCd2.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = ownerCd.fastCheck.get(1413480448);
        if (get2 == null || var24 >= get2.frames || !false) {
            if (var24 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    ownerCd.cdList.remove(get2);
                    get2.frames = 0.0;
                    ownerCd.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var24;
                } else {
                    cdInst = new tool.Cooldown.CdInst(1413480448, var24);
                    ownerCd.fastCheck.set(1413480448, cdInst);
                    ownerCd.cdList.push(cdInst);
                }
            }
        }
    }

    public override function initSkill(idx: Int, chainInf: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; }, s: tool.Weapon.WeaponSkill): Void {
        var var8: (Void -> Void);
        var var11: ((Float) -> Void);
        super.initSkill(idx, chainInf, s);
        if (idx == 1) {
            var var6: (Void -> Int) = () -> {
        var var14: Float;
        var cdInst: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var stopOnLastFrame2: AnimManager = this.owner.spr.get_anim().play(chainInf.props.altAnim, null, null).stopOnLastFrame();
        if (chainInf.animSpd != null) {
            var animSpd2: Float = cast(chainInf.animSpd, Float);
            var14 = (animSpd2 < 0.0 ? -animSpd2 : animSpd2);
        } else {
            var14 = 1.0;
        }
        var var38: Float = var14 * s.getCastSpeed();
        if (!stopOnLastFrame2.destroyed && stopOnLastFrame2.stack.length > 0) {
            stopOnLastFrame2.stack[stopOnLastFrame2.stack.length - 1].speed = var38;
        }
        this.owner.cancelVelocities();
        var ownerYr: Float = this.owner.yr;
        if (ownerYr < 0.5) {
            var owner2: en.Hero = this.owner;
            owner2.cy -= 1;
            this.owner.yr = 1.0;
        }
        var ownerCd: tool.Cooldown = this.owner.cd;
        var var72: Float = Math.ffloor(cast(chainInf.props.duration, Float) * this.owner.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = ownerCd.fastCheck.get(1411383296);
        if (get2 == null || var72 >= get2.frames || !false) {
            if (var72 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    ownerCd.cdList.remove(get2);
                    get2.frames = 0.0;
                    ownerCd.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var72;
                } else {
                    cdInst = new tool.Cooldown.CdInst(1411383296, var72);
                    ownerCd.fastCheck.set(1411383296, cdInst);
                    ownerCd.cdList.push(cdInst);
                }
            }
        }
        var ownerCd2: tool.Cooldown = this.owner.cd;
        var var110: Float = Math.ffloor((cast(chainInf.props.duration, Float) + cast(chainInf.props.duration2, Float)) * this.owner.cd.baseFps * 1000.0) / 1000.0;
        var get3: tool.Cooldown.CdInst = ownerCd2.fastCheck.get(1409286144);
        if (get3 == null || var110 >= get3.frames || !false) {
            if (var110 <= 0.0 && get3 != null) {
                if (get3 != null) {
                    ownerCd2.cdList.remove(get3);
                    get3.frames = 0.0;
                    ownerCd2.fastCheck.remove(get3.k);
                }
            } else {
                if (get3 != null) {
                    get3.frames = var110;
                } else {
                    cdInst2 = new tool.Cooldown.CdInst(1409286144, var110);
                    ownerCd2.fastCheck.set(1409286144, cdInst2);
                    ownerCd2.cdList.push(cdInst2);
                }
            }
        }
        this.hasBegunCharge = true;
        this.isCrit = false;
        var var134: tool.weap.Trident = this;
        var propsCount: Int = cast(chainInf.props.count, Int);
        var134.canTurnNbLeft = propsCount;
        return propsCount;
    };
            var8 = var6;
            s.dynOnChargeStart = var8;
            s.dynOnCharging = function(r: Float) {
        if (cast(this.get_curSkillInf().props.duration, Float) / this.get_curSkillInf().charge < r) {
            this.doChargeAttack(r);
        }
    };
            var var10: ((Float) -> Bool) = function(r: Float): Bool {
        if (this.cancelByWeapon) {
            this.set_cycle(2);
        }
        this.hasBegunCharge = false;
        this.isDoingCharge = false;
        return false;
    };
            var11 = var10;
            s.dynOnInterrupt = var11;
        }
    }

    public override function onExecute(): Bool {
        var var50: Int;
        var var58: Float;
        var var60: Float;
        var var64: Float;
        var var66: Int;
        var pf: Platform;
        var var73: Float;
        var e: tool.Team.TeamIterator;
        var e1: Entity;
        super.onExecute();
        if (super.get_cycle() == 0) {
            this.owner.cancelVelocities();
        } else {
            if (super.get_cycle() == 1) {
                this.hasBegunCharge = false;
                this.isDoingCharge = false;
                this.set_cycle(2);
                return false;
            }
        }
        this.owner._level.viewport.bumpDir(this.owner.dir, 0.5);
        if (super.get_cycle() != 1) {
            var owner2: en.Hero = this.owner;
            var ownerDir: Int = this.owner.dir;
            var propsBump: Float = cast(super.get_curSkillInf().props.bump, Float);
            var var46: Float = ownerDir * propsBump;
            if (owner2.life > 0 && !owner2.destroyed) {
                var50 = (var46 > 0.0 ? 1 : -1);
                var58 = 0.5 + (owner2.dx + owner2.bdx + (var46 < 0.0 ? -var46 : var46)) * 5.0;
                if (owner2.get_pf() == null) {
                    var60 = 0.0;
                } else {
                    var64 = owner2.cx + owner2.xr;
                    if (var50 == -1) {
                        var66 = owner2.get_pf().left;
                    } else {
                        pf = owner2.get_pf();
                        var66 = pf.left + pf.wid - 1 + 1;
                    }
                    var73 = var64 - var66;
                    var60 = (var73 < 0.0 ? -var73 : var73);
                }
                if (var58 < var60) {
                    owner2.bump(var46, 0.0, true);
                }
            }
        }
        var anyHit: Bool = false;
        var owner3: en.Hero = this.owner;
        if (owner3._team == null) {
            e = null;
        } else {
            var var78: tool.Team = owner3._team;
            e = var78.opponentsIterator.reset(var78);
        }
        while (e.hasNext()) {
            e1 = e.next();
            if (super.canHit(e1, null)) {
                this.hitFromWeapon(e1);
                anyHit = true;
            }
        }
        return anyHit;
    }

    public override function set_cycle(v: Int): Int {
        if (v == 0) {
            super.stopCritFeedback();
        }
        this._cycle = v;
        return v;
    }

    public override function dynOnAttackAnim(s: tool.Weapon.WeaponSkill, cinf: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; }): Void {
        if (super.get_cycle() == 1) {
            this.owner.spr.get_anim().stopWithStateAnims();
            return;
        }
        super.dynOnAttackAnim(s, cinf);
    }

    public override function hitFromWeapon(e: Entity, _cycle: Int = -1): Void {
        super.hitFromWeapon(e, _cycle);
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        if (super.get_cycle() == 2) {
            atk.setTag(2, true);
        }
        tool.atk.AttackUtils.hit(atk, e);
    }

    public override function tryToCancel(byWeapon: Bool): Bool {
        this.cancelByWeapon = byWeapon;
        return super.tryToCancel(byWeapon);
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        this.cancelByWeapon = false;
    }

    public function doChargeAttack(r: Float): Void {
        var a: AnimManager;
        var infAnimSpd: Float;
        var var112: Float;
        var var115: Float;
        var var32: tool.Area;
        var var140: Float;
        var relativeTo2: Entity;
        var var171: Float;
        var relativeTo3: Entity;
        var var36: Bool;
        var var202: Float;
        var relativeTo4: Entity;
        var relativeTo5: Entity;
        var var38: Bool;
        var var262: Float;
        var relativeTo6: Entity;
        var relativeTo7: Entity;
        var var137: Bool;
        var var324: Float;
        var relativeTo8: Entity;
        var var350: Float;
        var relativeTo9: Entity;
        var var375: Bool;
        var var377: Float;
        var relativeTo10: Entity;
        var relativeTo11: Entity;
        var var430: Bool;
        var var432: Float;
        var relativeTo12: Entity;
        var relativeTo13: Entity;
        var var490: Float;
        var relativeTo14: Entity;
        var var506: Float;
        var relativeTo15: Entity;
        var relativeTo16: Entity;
        var var548: Float;
        var var558: Float;
        var var586: Float;
        var relativeTo17: Entity;
        var var616: Float;
        var relativeTo18: Entity;
        var var644: Bool;
        var var647: Float;
        var relativeTo19: Entity;
        var relativeTo20: Entity;
        var var702: Bool;
        var var705: Float;
        var relativeTo21: Entity;
        var relativeTo22: Entity;
        var var778: Float;
        var var797: Float;
        var var807: Float;
        var var861: Float;
        var var880: Float;
        var var890: Float;
        var e: tool.Team.TeamIterator;
        var e1: Entity;
        var var942: Bool;
        var var947: Float;
        var fastCheck3: haxe.ds.IntMap<tool.Cooldown.CdInst>;
        var get2: tool.Cooldown.CdInst;
        var cdList2: Array<tool.Cooldown.CdInst>;
        var cdInst: tool.Cooldown.CdInst;
        var fastCheck4: haxe.ds.IntMap<tool.Cooldown.CdInst>;
        var var966: Bool;
        var var972: Float;
        var typeof2: Type.ValueType;
        var var67: String;
        var var63: Array<Float>;
        var var989: Float;
        var var998: Float;
        var seed2: Float;
        var var1003: Float;
        var var1016: Float;
        var var1029: Float;
        var var1047: Float;
        var var1063: Float;
        var seed3: Float;
        var var1071: Float;
        var infProps3: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; };
        var propsBump: Float;
        var owner8: en.Hero;
        var infProps4: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; };
        var e1Dx: Float;
        var var1129: Float;
        var owner9: en.Hero;
        var ownerDx: Float;
        var owner10: en.Hero;
        var var1135: Float;
        var e1Dx2: Float;
        var cd2: tool.Cooldown;
        var infProps5: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; };
        var var1146: Float;
        var cd3: tool.Cooldown;
        var var1149: Float;
        var fastCheck5: haxe.ds.IntMap<tool.Cooldown.CdInst>;
        var var1153: Bool;
        var var1158: Float;
        var fastCheck6: haxe.ds.IntMap<tool.Cooldown.CdInst>;
        var get3: tool.Cooldown.CdInst;
        var cdList3: Array<tool.Cooldown.CdInst>;
        var cdInst2: tool.Cooldown.CdInst;
        var fastCheck7: haxe.ds.IntMap<tool.Cooldown.CdInst>;
        var var1178: Bool;
        var owner11: en.Hero;
        var curcycle: Int = super.get_cycle();
        this.set_cycle(1);
        var inf: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; } = super.get_curSkillInf();
        this.isCrit = r > (cast(inf.props.duration, Float) + (1.0 - cast(inf.props.pct, Float)) * (inf.charge - cast(inf.props.duration, Float))) / inf.charge;
        if (this.isCrit && !this.critFeedback) {
            super.setCritFeedback(cast 99999);
        }
        if (!this.isDoingCharge) {
            this.owner.setAffectS(13, cast(super.get_curSkillInf().props.duration, Float), 0.0, null);
            this.owner.setAffectS(80, cast(super.get_curSkillInf().props.duration, Float), 0.0, null);
            if (inf.animId != null) {
                a = this.owner.spr.get_anim().play(inf.animId, null, null).loop(null);
                if (inf.animSpd != null) {
                    infAnimSpd = cast(inf.animSpd, Float);
                    var112 = (infAnimSpd < 0.0 ? -infAnimSpd : infAnimSpd);
                } else {
                    var112 = 1.0;
                }
                var115 = var112 * super.get_curSkill().getCastSpeed();
                if (!a.destroyed && a.stack.length > 0) {
                    a.stack[a.stack.length - 1].speed = var115;
                }
            }
            this.owner.spr.get_anim().onEnterFrame = (this_) -> {
        var var13: LevelMap;
        var var46: LevelMap;
        var cx2: Int;
        var e1Cd: Int;
        var yr2: Float;
        var var17: LevelMap;
        var groundYr: Float;
        var var27: Bool;
        var var72: LevelMap;
        var var74: Int;
        var var75: Int;
        var var90: Bool;
        var sprGroupName: String = this.owner.spr.groupName;
        if (sprGroupName == inf.animId && (this_ == 3 || this_ == 11)) {
            var owner3: en.Hero = this.owner;
            if (owner3._level != null) {
                if (owner3._level == null) {
                    var13 = null;
                } else {
                    var13 = owner3._level.map;
                }
                if (var13 != null) {
                    if (owner3._level == null) {
                        var46 = null;
                    } else {
                        var46 = owner3._level.map;
                    }
                    cx2 = owner3.cx;
                    e1Cd = owner3.cy + 1;
                    if (cx2 < 0 || cx2 >= var46.wid || e1Cd < 0 || e1Cd >= var46.hei || var46.collisions[cx2 + e1Cd * var46.wid] & 1 != 0) {
                        yr2 = owner3.yr;
                        if (owner3._level == null) {
                            var17 = null;
                        } else {
                            var17 = owner3._level.map;
                        }
                        groundYr = var17.getGroundYr(owner3.cx, owner3.cy, owner3.xr, owner3.yr);
                        if (yr2 >= groundYr && owner3.dy == 0.0) {
                            var27 = true;
                        } else {
                            if (!owner3.ignoreSlopes && Math.abs(owner3.dy) < 0.1) {
                                if (owner3._level == null) {
                                    var72 = null;
                                } else {
                                    var72 = owner3._level.map;
                                }
                                var74 = owner3.cx;
                                var75 = owner3.cy;
                                var27 = var74 >= 0 && var74 < var72.wid && var75 >= 0 && var75 < var72.hei && var72.collisions[var74 + var75 * var72.wid] & 512 != 0;
                            } else {
                                var27 = false;
                            }
                        }
                    } else {
                        if (!owner3.ignoreSlopes && Math.abs(owner3.dy) < 0.1) {
                            if (owner3._level == null) {
                                var72 = null;
                            } else {
                                var72 = owner3._level.map;
                            }
                            var74 = owner3.cx;
                            var75 = owner3.cy;
                            var27 = var74 >= 0 && var74 < var72.wid && var75 >= 0 && var75 < var72.hei && var72.collisions[var74 + var75 * var72.wid] & 512 != 0;
                        } else {
                            var27 = false;
                        }
                    }
                } else {
                    var27 = false;
                }
            } else {
                var27 = false;
            }
            var90 = !var27;
        } else {
            var90 = false;
        }
        if (var90) {
            var owner4: en.Hero = this.owner;
            var owner2: en.Hero = this.owner;
            var p: HParticle = this.owner._level.fx.playAnimOld("fxAirDash", (owner4.cx + owner4.xr) * 24.0, (owner2.cy + owner2.yr) * 24.0 + 15.0, 1, 0.5, cast 1, true);
            p.a = 0.4;
            var pT: h2d.Tile = p.t;
            pT.dx = -Std.int(0.5 * pT.width);
            pT.dy = -Std.int(0.7 * pT.height);
            p.animXr = 0.5;
            p.animYr = 0.7;
        }
        return;
    };
            this.isDoingCharge = true;
        }
        if (this.stabbedEntity != null) {
            if (this.areas != null) {
                var32 = this.areas[super.get_cycle()];
            } else {
                var32 = null;
            }
            var stabbedEntity2: Entity = this.stabbedEntity;
            if (stabbedEntity2.life > 0 && !stabbedEntity2.destroyed) {
                if (stabbedEntity2.useRectHitbox) {
                    if (var32.isCircle) {
                        if (var32.relativeTo == null) {
                            var140 = var32.x;
                        } else {
                            relativeTo2 = var32.relativeTo;
                            var140 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + var32.x * var32.relativeTo.dir;
                        }
                        if (var140 >= (stabbedEntity2.cx + stabbedEntity2.xr) * 24.0 - stabbedEntity2.radius - var32.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                            if (var32.relativeTo == null) {
                                var171 = var32.x;
                            } else {
                                relativeTo3 = var32.relativeTo;
                                var171 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + var32.x * var32.relativeTo.dir;
                            }
                            var36 = var171 < (stabbedEntity2.cx + stabbedEntity2.xr) * 24.0 + stabbedEntity2.radius + var32.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var36 = false;
                        }
                        if (var36) {
                            if (var32.relativeTo == null) {
                                var202 = var32.y;
                            } else {
                                if (var32.relativeTo.affects[0].length > 0) {
                                    relativeTo4 = var32.relativeTo;
                                    var202 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - var32.relativeTo.hei * 0.5 + var32.y;
                                } else {
                                    relativeTo5 = var32.relativeTo;
                                    var202 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + var32.y;
                                }
                            }
                            var38 = var202 >= (stabbedEntity2.cy + stabbedEntity2.yr) * 24.0 - stabbedEntity2.hei * 0.5 - stabbedEntity2.hei * 0.5 - var32.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var38 = false;
                        }
                        if (var38) {
                            if (var32.relativeTo == null) {
                                var262 = var32.y;
                            } else {
                                if (var32.relativeTo.affects[0].length > 0) {
                                    relativeTo6 = var32.relativeTo;
                                    var262 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - var32.relativeTo.hei * 0.5 + var32.y;
                                } else {
                                    relativeTo7 = var32.relativeTo;
                                    var262 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + var32.y;
                                }
                            }
                            var137 = var262 < (stabbedEntity2.cy + stabbedEntity2.yr) * 24.0 - stabbedEntity2.hei * 0.5 + stabbedEntity2.hei * 0.5 + var32.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var137 = false;
                        }
                    } else {
                        if (var32.relativeTo == null) {
                            var324 = var32.x;
                        } else {
                            relativeTo8 = var32.relativeTo;
                            var324 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + var32.x * var32.relativeTo.dir;
                        }
                        if (var324 >= (stabbedEntity2.cx + stabbedEntity2.xr) * 24.0 - stabbedEntity2.radius - var32.widPx * 0.5) {
                            if (var32.relativeTo == null) {
                                var350 = var32.x;
                            } else {
                                relativeTo9 = var32.relativeTo;
                                var350 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + var32.x * var32.relativeTo.dir;
                            }
                            var375 = var350 < (stabbedEntity2.cx + stabbedEntity2.xr) * 24.0 + stabbedEntity2.radius + var32.widPx * 0.5;
                        } else {
                            var375 = false;
                        }
                        if (var375) {
                            if (var32.relativeTo == null) {
                                var377 = var32.y;
                            } else {
                                if (var32.relativeTo.affects[0].length > 0) {
                                    relativeTo10 = var32.relativeTo;
                                    var377 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - var32.relativeTo.hei * 0.5 + var32.y;
                                } else {
                                    relativeTo11 = var32.relativeTo;
                                    var377 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + var32.y;
                                }
                            }
                            var430 = var377 >= (stabbedEntity2.cy + stabbedEntity2.yr) * 24.0 - stabbedEntity2.hei * 0.5 - stabbedEntity2.hei * 0.5 - var32.heiPx * 0.5;
                        } else {
                            var430 = false;
                        }
                        if (var430) {
                            if (var32.relativeTo == null) {
                                var432 = var32.y;
                            } else {
                                if (var32.relativeTo.affects[0].length > 0) {
                                    relativeTo12 = var32.relativeTo;
                                    var432 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - var32.relativeTo.hei * 0.5 + var32.y;
                                } else {
                                    relativeTo13 = var32.relativeTo;
                                    var432 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + var32.y;
                                }
                            }
                            var137 = var432 < (stabbedEntity2.cy + stabbedEntity2.yr) * 24.0 - stabbedEntity2.hei * 0.5 + stabbedEntity2.hei * 0.5 + var32.heiPx * 0.5;
                        } else {
                            var137 = false;
                        }
                    }
                } else {
                    if (var32.isCircle) {
                        if (var32.relativeTo == null) {
                            var490 = var32.x;
                        } else {
                            relativeTo14 = var32.relativeTo;
                            var490 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + var32.x * var32.relativeTo.dir;
                        }
                        if (var32.relativeTo == null) {
                            var506 = var32.y;
                        } else {
                            if (var32.relativeTo.affects[0].length > 0) {
                                relativeTo15 = var32.relativeTo;
                                var506 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - var32.relativeTo.hei * 0.5 + var32.y;
                            } else {
                                relativeTo16 = var32.relativeTo;
                                var506 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + var32.y;
                            }
                        }
                        var548 = (stabbedEntity2.cx + stabbedEntity2.xr) * 24.0;
                        var558 = (stabbedEntity2.cy + stabbedEntity2.yr) * 24.0 - stabbedEntity2.hei * 0.5;
                        var137 = (var490 - var548) * (var490 - var548) + (var506 - var558) * (var506 - var558) <= (var32.widPx / 24.0 * 24.0 * 0.5 + stabbedEntity2.radius) * (var32.widPx / 24.0 * 24.0 * 0.5 + stabbedEntity2.radius);
                    } else {
                        if (var32.relativeTo == null) {
                            var586 = var32.x;
                        } else {
                            relativeTo17 = var32.relativeTo;
                            var586 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + var32.x * var32.relativeTo.dir;
                        }
                        if ((stabbedEntity2.cx + stabbedEntity2.xr) * 24.0 >= var586 - var32.widPx * 0.5 - stabbedEntity2.radius * 0.75) {
                            if (var32.relativeTo == null) {
                                var616 = var32.x;
                            } else {
                                relativeTo18 = var32.relativeTo;
                                var616 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + var32.x * var32.relativeTo.dir;
                            }
                            var644 = (stabbedEntity2.cx + stabbedEntity2.xr) * 24.0 < var616 + var32.widPx * 0.5 + stabbedEntity2.radius * 0.75;
                        } else {
                            var644 = false;
                        }
                        if (var644) {
                            if (var32.relativeTo == null) {
                                var647 = var32.y;
                            } else {
                                if (var32.relativeTo.affects[0].length > 0) {
                                    relativeTo19 = var32.relativeTo;
                                    var647 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - var32.relativeTo.hei * 0.5 + var32.y;
                                } else {
                                    relativeTo20 = var32.relativeTo;
                                    var647 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + var32.y;
                                }
                            }
                            var702 = (stabbedEntity2.cy + stabbedEntity2.yr) * 24.0 - stabbedEntity2.hei * 0.5 >= var647 - var32.heiPx * 0.5 - stabbedEntity2.radius * 0.75;
                        } else {
                            var702 = false;
                        }
                        if (var702) {
                            if (var32.relativeTo == null) {
                                var705 = var32.y;
                            } else {
                                if (var32.relativeTo.affects[0].length > 0) {
                                    relativeTo21 = var32.relativeTo;
                                    var705 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - var32.relativeTo.hei * 0.5 + var32.y;
                                } else {
                                    relativeTo22 = var32.relativeTo;
                                    var705 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + var32.y;
                                }
                            }
                            var137 = (stabbedEntity2.cy + stabbedEntity2.yr) * 24.0 - stabbedEntity2.hei * 0.5 < var705 + var32.heiPx * 0.5 + stabbedEntity2.radius * 0.75;
                        } else {
                            var137 = false;
                        }
                    }
                }
            } else {
                var137 = false;
            }
        } else {
            var137 = false;
        }
        if (var137) {
            var stabbedEntitySpeed: Float = this.stabbedEntity.bdx + this.stabbedEntity.dx;
            var owner5: en.Hero = this.owner;
            var var772: Float = cast(inf.props.speed, Float) * 1.3;
            var speedComboRun2: Float = owner5.speedComboRun;
            var spdComboKills2: Float = owner5.spdComboKills;
            var props2: { var coyoteTime: Float; var globalShieldRallyMalus: Float; var gravityFactor: Float; var heroLife: Float; var onHitGlobalShield: Float; var rallyLossPct: Float; var rallyLossTick: Float; var rallyPerHit: Float; var rallyPerHitCap: Float; var runSpd: Float; var speedComboClimb: Float; var speedComboDecayKills: Int; var speedComboDecayTime: Float; var speedComboMaxMobs: Float; var speedComboRoll: Float; var speedComboRun: Float; var unrallyableDamage: Float; } = owner5.get_infos().props;
            if (spdComboKills2 >= props2.speedComboMaxMobs) {
                var778 = 1.0;
            } else {
                var778 = (owner5.spdComboKills >= owner5.get_infos().props.speedComboMaxMobs * 0.5 ? 0.5 : 0.0);
            }
            var var787: Float = 1.0 + speedComboRun2 * var778;
            if (owner5.affects[116].length > 0) {
                var797 = owner5.getHighestAffectValue(116);
            } else {
                var797 = 0.0;
            }
            var var798: Float = var787 + var797;
            if (owner5.affects[72].length > 0) {
                var807 = owner5.runSpeedOnTrap;
            } else {
                var807 = 0.0;
            }
            var maxSpeed: Float = var772 * (var798 + var807 + (owner5.affects[69].length > 0 ? 0.4 : 0.0) + (owner5.affects[71].length > 0 ? 0.2 : 0.0) + (owner5.affects[70].length > 0 ? 0.2 : 0.0) + owner5.activeSkillsManager.getRunSpeedMul());
            if (Math.abs(stabbedEntitySpeed) < maxSpeed) {
                this.owner.dx = stabbedEntitySpeed;
            } else {
                this.owner.dx = this.owner.dir * maxSpeed;
            }
        } else {
            var var852: Float = this.owner.dir * cast(inf.props.speed, Float);
            var owner6: en.Hero = this.owner;
            var speedComboRun3: Float = owner6.speedComboRun;
            var spdComboKills3: Float = owner6.spdComboKills;
            var props3: { var coyoteTime: Float; var globalShieldRallyMalus: Float; var gravityFactor: Float; var heroLife: Float; var onHitGlobalShield: Float; var rallyLossPct: Float; var rallyLossTick: Float; var rallyPerHit: Float; var rallyPerHitCap: Float; var runSpd: Float; var speedComboClimb: Float; var speedComboDecayKills: Int; var speedComboDecayTime: Float; var speedComboMaxMobs: Float; var speedComboRoll: Float; var speedComboRun: Float; var unrallyableDamage: Float; } = owner6.get_infos().props;
            if (spdComboKills3 >= props3.speedComboMaxMobs) {
                var861 = 1.0;
            } else {
                var861 = (owner6.spdComboKills >= owner6.get_infos().props.speedComboMaxMobs * 0.5 ? 0.5 : 0.0);
            }
            var var870: Float = 1.0 + speedComboRun3 * var861;
            if (owner6.affects[116].length > 0) {
                var880 = owner6.getHighestAffectValue(116);
            } else {
                var880 = 0.0;
            }
            var var881: Float = var870 + var880;
            if (owner6.affects[72].length > 0) {
                var890 = owner6.runSpeedOnTrap;
            } else {
                var890 = 0.0;
            }
            var var924: Float = var881 + var890 + (owner6.affects[69].length > 0 ? 0.4 : 0.0) + (owner6.affects[71].length > 0 ? 0.2 : 0.0) + (owner6.affects[70].length > 0 ? 0.2 : 0.0) + owner6.activeSkillsManager.getRunSpeedMul();
            this.owner.dx = var852 * var924;
            this.stabbedEntity = null;
        }
        var owner7: en.Hero = this.owner;
        if (owner7._team == null) {
            e = null;
        } else {
            var var929: tool.Team = owner7._team;
            e = var929.opponentsIterator.reset(var929);
        }
        while (e.hasNext()) {
            e1 = e.next();
            if (super.canHit(e1, null)) {
                var e1Cd: tool.Cooldown = e1.cd;
                var infProps: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; } = inf.props;
                var propsTick: Float = cast(inf.props.tick, Float);
                var e1Cd2: tool.Cooldown = e1.cd;
                var var939: Float = propsTick * e1.cd.baseFps;
                var fastCheck2: haxe.ds.IntMap<tool.Cooldown.CdInst> = e1Cd.fastCheck;
                if (e1Cd.fastCheck.exists(1415577600)) {
                    var942 = true;
                } else {
                    var947 = Math.ffloor(var939 * 1000.0) / 1000.0;
                    fastCheck3 = e1Cd.fastCheck;
                    get2 = e1Cd.fastCheck.get(1415577600);
                    if (get2 == null || var947 >= get2.frames || !false) {
                        if (var947 <= 0.0 && get2 != null) {
                            if (get2 != null) {
                                cdList2 = cast e1Cd.cdList;
                                e1Cd.cdList.remove(get2);
                                get2.frames = 0.0;
                                e1Cd.fastCheck.remove(get2.k);
                            }
                        } else {
                            if (get2 != null) {
                                get2.frames = var947;
                            } else {
                                cdInst = new tool.Cooldown.CdInst(1415577600, var947);
                                fastCheck4 = e1Cd.fastCheck;
                                e1Cd.fastCheck.set(1415577600, cdInst);
                                e1Cd.cdList.push(cdInst);
                            }
                        }
                    }
                    var942 = false;
                }
                var966 = !var942;
            } else {
                var966 = false;
            }
            if (var966) {
                var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
                var infPower: Dynamic = inf.power;
                if (infPower == null) {
                    var972 = 0.0;
                } else {
                    typeof2 = Type.typeof(infPower);
                    switch (typeof2) {
                        case TInt, TFloat:
                            var972 = cast(infPower, Float);
                        case TBool:
                            var972 = (cast(infPower, Bool) == true ? 1.0 : 0.0);
                        case TClass(var60):
                            if (var60 != hl.types.ArrayBase) {
                                if (var60 != String) {
                                    var972 = 0.0;
                                } else {
                                    if (infPower == null) {
                                        var67 = null;
                                    } else {
                                        var67 = Std.string(infPower);
                                    }
                                    var972 = cast(Std.parseInt("0x" + var67.substr(1, 999)), Int);
                                }
                            } else {
                                var63 = infPower;
                                if (var63.length == 1) {
                                    if (!false && !Cdb.NO_RANDOM) {
                                        var989 = var63[0];
                                        if (null == null) {
                                            var998 = 0.9 + Math.random() * 0.20000000000000007;
                                        } else {
                                            seed2 = null.seed;
                                            var1003 = (null.seed * 16807.0) % 2147483647.0;
                                            null.seed = var1003;
                                            var998 = 0.9 + ((Std.int(var1003) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                        }
                                        var1016 = var989 * var998;
                                        if (Type.typeof(var63[0]) == Type.ValueType.TInt) {
                                            var1029 = Std.int((var1016 > 0.0 ? var1016 + 0.5 : (var1016 < 0.0 ? var1016 - 0.5 : 0.0)));
                                        } else {
                                            var1029 = var1016;
                                        }
                                        var972 = var1029;
                                    } else {
                                        var972 = var63[0];
                                    }
                                } else {
                                    if (false) {
                                        var972 = (var63[0] + var63[1]) * 0.5;
                                    } else {
                                        if (null == null) {
                                            var1047 = var63[0];
                                            var972 = var1047 + Math.random() * (var63[1] - var1047);
                                        } else {
                                            var1063 = var63[0];
                                            seed3 = null.seed;
                                            var1071 = (null.seed * 16807.0) % 2147483647.0;
                                            null.seed = var1071;
                                            var972 = var1063 + ((Std.int(var1071) & 1073741823) : Int) % 10007 / 10007.0 * (var63[1] - var1063);
                                        }
                                    }
                                }
                            }
                        default:
                            var972 = 0.0;
                    }
                }
                var infCharge: Float = inf.charge;
                var var1099: Float = var972 / inf.charge;
                var infProps2: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; } = inf.props;
                atk.overrideBaseDamage(var1099 * cast(inf.props.tick, Float));
                if (this.isCrit) {
                    atk.setTag(2, true);
                }
                tool.atk.AttackUtils.hit(atk, e1);
                if (atk.isSuccess()) {
                    infProps3 = inf.props;
                    propsBump = cast(inf.props.bump, Float);
                    owner8 = this.owner;
                    e1.bump(propsBump * this.owner.dir, 0.0, null);
                    infProps4 = inf.props;
                    e1.setAffectS(9, cast(inf.props.tick, Float), 0.0, null);
                    e1Dx = e1.dx;
                    var1129 = Math.abs(e1.bdx + e1.dx) * 0.9;
                    owner9 = this.owner;
                    ownerDx = this.owner.dx;
                    owner10 = this.owner;
                    var1135 = Math.abs(ownerDx + this.owner.bdx);
                    if (var1129 < var1135) {
                        this.stabbedEntity = e1;
                        e1Dx2 = e1.dx;
                        this.owner.dx = e1.bdx + e1.dx;
                    }
                    if (this.isCrit) {
                        cd2 = this.cd;
                        infProps5 = inf.props;
                        var1146 = cast(inf.props.tick, Float) * 2.0;
                        cd3 = this.cd;
                        var1149 = var1146 * this.cd.baseFps;
                        fastCheck5 = cd2.fastCheck;
                        if (cd2.fastCheck.exists(1417674752)) {
                            var1153 = true;
                        } else {
                            var1158 = Math.ffloor(var1149 * 1000.0) / 1000.0;
                            fastCheck6 = cd2.fastCheck;
                            get3 = cd2.fastCheck.get(1417674752);
                            if (get3 == null || var1158 >= get3.frames || !false) {
                                if (var1158 <= 0.0 && get3 != null) {
                                    if (get3 != null) {
                                        cdList3 = cast cd2.cdList;
                                        cd2.cdList.remove(get3);
                                        get3.frames = 0.0;
                                        cd2.fastCheck.remove(get3.k);
                                    }
                                } else {
                                    if (get3 != null) {
                                        get3.frames = var1158;
                                    } else {
                                        cdInst2 = new tool.Cooldown.CdInst(1417674752, var1158);
                                        fastCheck7 = cd2.fastCheck;
                                        cd2.fastCheck.set(1417674752, cdInst2);
                                        cd2.cdList.push(cdInst2);
                                    }
                                }
                            }
                            var1153 = false;
                        }
                        var1178 = !var1153;
                    } else {
                        var1178 = false;
                    }
                    if (var1178) {
                        owner11 = this.owner;
                        this.owner._level.fx.playWeaponFx(this.owner, "fxTridentAtkC", 1.0, null, null, null);
                    }
                }
            }
        }
        this.set_cycle(curcycle);
    }
}
