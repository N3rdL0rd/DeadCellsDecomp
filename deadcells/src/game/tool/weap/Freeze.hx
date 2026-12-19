// This file has been completely decompiled.
package tool.weap;

import level.LevelMap;
import libs.data.GetText;
class Freeze extends tool.Cooldown.Weapon {
    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
        this.disableSounds = true;
    }

    public override function get_shootX(): Float {
        var owner2: en.Hero = this.owner;
        return (owner2.cx + owner2.xr) * 24.0 + this.owner.dir * 30;
    }

    public override function get_shootY(): Float {
        var owner2: en.Hero = this.owner;
        return (owner2.cy + owner2.yr) * 24.0 - 32.400000000000006;
    }

    public override function prepare(attackSpeed: Float): Void {
        super.prepare(attackSpeed);
        var loop: Null<Bool> = null;
        super.playChargeSfx(null, null, loop, null, null);
    }

    public override function onExecute(): Bool {
        super.onExecute();
        super.playReleaseSfx(null, null, false, null, null);
        var d: Int = 0;
        var lMap: LevelMap = this.owner._level.map;
        while (true) {
            var var13: Float = d;
            var curSkillInf: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; } = super.get_curSkillInf();
            var area2: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; } = curSkillInf.area;
            var var103: Bool;
            if (var13 < curSkillInf.area.width - 1.0) {
                var var60: Int = this.owner.cx + this.owner.dir * (d + 1);
                var ownerCy: Int = this.owner.cy;
                if (var60 < 0 || var60 >= lMap.wid || ownerCy < 0 || ownerCy >= lMap.hei || lMap.collisions[var60 + ownerCy * lMap.wid] & 1 != 0) {
                    var var83: Int;
                    var83 = this.owner.cx + this.owner.dir * (d + 1);
                    var var87: Int;
                    var87 = this.owner.cy - 1;
                    var103 = !(var83 < 0 || var83 >= lMap.wid || var87 < 0 || var87 >= lMap.hei || lMap.collisions[var83 + var87 * lMap.wid] & 1 != 0);
                } else {
                    var103 = true;
                }
            } else {
                var103 = false;
            }
            if (!var103) {
                break;
            }
            d++;
        }
        this.owner._level.fx.frostExplosion(this.get_shootX(), this.get_shootY(), this.owner.dir, d * 24, cast(super.get_curSkillInf().glowColor, Int));
        var anyHit: Bool = false;
        var owner2: en.Hero = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner2._team == null) {
            e = null;
        } else {
            var var116: tool.Team = owner2._team;
            e = var116.opponentsIterator.reset(var116);
        }
        while (e.hasNext()) {
            var e1: Entity;
            e1 = e.next();
            if (e1.canBeHitBy(this.owner) && super.canHit(e1, null) && !Std.is(e1, en.inter.BreakableProp)) {
                if (e1.affects[23].length <= 0) {
                    var a: tool.atk.AttackData;
                    a = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
                    a.addTag(14);
                    a.addTag(7);
                    tool.atk.AttackUtils.hit(a, e1);
                }
                if (!e1.cd.fastCheck.exists(1465909248)) {
                    e1.diminishingReturns[3] = 0;
                    e1.diminishingReturnsTimers[3] = 0.0;
                }
                e1.addAllAffixesFrom(this.item);
                var f: Float = e1.getDiminishingFactor(3, 1, 8, null);
                var var153: Float = cast(super.get_curSkillInf().props.duration, Float) * f;
                e1.setAffectS(23, var153);
                if (f > 0.0) {
                    var e1Cd: tool.Cooldown;
                    e1Cd = e1.cd;
                    e1Cd._setF(1465909248, 18.0 * e1.cd.baseFps, false);
                } else {
                    e1.popText(GetText.inlineL113(Lang.t, "Résiste", null), 16748823);
                }
                anyHit = true;
            }
        }
        for (dx in 0...d) {
            this.owner._level.addTickAreaAffectS(this.owner.cx + this.owner.dir * dx, this.owner.cy + -2, 92, 4.0, 0.0);
            this.owner._level.addTickAreaAffectS(this.owner.cx + this.owner.dir * dx, this.owner.cy + -1, 92, 4.0, 0.0);
            this.owner._level.addTickAreaAffectS(this.owner.cx + this.owner.dir * dx, this.owner.cy, 92, 4.0, 0.0);
            this.owner._level.addTickAreaAffectS(this.owner.cx + this.owner.dir * dx, this.owner.cy + 1, 92, 4.0, 0.0);
        }
        if (anyHit) {
            super.playHitSfx(null, null, false, null, null);
        }
        return anyHit;
    }
}
