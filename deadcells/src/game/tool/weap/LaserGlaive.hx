// This file has been completely decompiled.
package tool.weap;

import level.Platform;
import libs.heaps.slib.AnimManager;

class LaserGlaive extends tool.Cooldown.Weapon {
    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
    }

    public override function get_shootY(): Float {
        var owner2: en.Hero = this.owner;
        return (owner2.cy + owner2.yr) * 24.0 - (this.owner.affects[0].length > 0 ? 24.0 : 33.599999999999994);
    }

    public override function dynOnAttackAnim(s: tool.Weapon.WeaponSkill, cinf: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; }): Void {
        if (cinf.animId != null) {
            var play2: AnimManager = this.owner.spr.get_anim().play(cinf.animId, null, null);
            var var12: Float;
            if (cinf.animSpd != null) {
                var cinfAnimSpd: Float;
                cinfAnimSpd = cast(cinf.animSpd, Float);
                var12 = (cinfAnimSpd < 0.0 ? -cinfAnimSpd : cinfAnimSpd);
            } else {
                var12 = 1.0;
            }
            var var36: Float = var12 * super.get_curSkill().getCastSpeed();
            if (!play2.destroyed && play2.stack.length > 0) {
                play2.stack[play2.stack.length - 1].speed = var36;
            }
            play2.play(cinf.animId + "_endNoGlaive", 1, true);
            var var51: Float;
            if (cinf.animSpd != null) {
                var cinfAnimSpd2: Float;
                cinfAnimSpd2 = cast(cinf.animSpd, Float);
                var51 = (cinfAnimSpd2 < 0.0 ? -cinfAnimSpd2 : cinfAnimSpd2);
            } else {
                var51 = 1.0;
            }
            var var55: Float = var51 * super.get_curSkill().getCastSpeed();
            if (!play2.destroyed && play2.stack.length > 0) {
                play2.stack[play2.stack.length - 1].speed = var55;
            }
            var a: AnimManager = play2.stopOnLastFrame();
            if (cinf.animSpd != null && cast(cinf.animSpd, Float) < 0.0) {
                a.reverse();
            }
        }
    }

    public override function onExecute(): Bool {
        super.onExecute();
        if (this.item.hasAffix("ExtraAmmoFew")) {
            var curSkill: tool.Weapon.WeaponSkill = super.get_curSkill();
            var var56: Float = super.get_curSkill().coolDownF / 60.0 * 0.7;
            if (curSkill.coolDownF > 0.0) {
                curSkill.coolDownF -= curSkill.secToFrames(var56);
                if (curSkill.coolDownF <= 0.0) {
                    curSkill.dynOnCoolDownComplete();
                }
            }
        }
        this.owner._level.viewport.bumpDir(this.owner.dir, 0.3);
        var props2: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; } = super.get_curSkillInf().props;
        if (props2.bump != null) {
            var owner2: en.Hero = this.owner;
            var ownerDir: Int = this.owner.dir;
            var propsBump: Float = cast(super.get_curSkillInf().props.bump, Float);
            var var73: Float = ownerDir * propsBump;
            if (owner2.life > 0 && !owner2.destroyed) {
                var var77: Int;
                var77 = (var73 > 0.0 ? 1 : -1);
                var var85: Float;
                var85 = 0.5 + (owner2.dx + owner2.bdx + (var73 < 0.0 ? -var73 : var73)) * 5.0;
                var var87: Float;
                if (owner2.get_pf() == null) {
                    var87 = 0.0;
                } else {
                    var var91: Float;
                    var91 = owner2.cx + owner2.xr;
                    var var93: Int;
                    if (var77 == -1) {
                        var93 = owner2.get_pf().left;
                    } else {
                        var pf: Platform;
                        pf = owner2.get_pf();
                        var93 = pf.left + pf.wid - 1 + 1;
                    }
                    var var100: Float;
                    var100 = var91 - var93;
                    var87 = (var100 < 0.0 ? -var100 : var100);
                }
                if (var85 < var87) {
                    owner2.bump(var73, 0.0, true);
                }
            }
        }
        var props3: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; } = super.get_curSkillInf().props;
        var spd: Null<Float>;
        if (props3.speed == null) {
            spd = 1.0;
        } else {
            spd = super.get_curSkillInf().props.speed;
        }
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        var power3: Dynamic = super.get_curSkillInf().power;
        var var114: Float;
        if (power3 == null) {
            var114 = 0.0;
        } else {
            var typeof2: Type.ValueType = Type.typeof(power3);
            switch (typeof2) {
                case TInt, TFloat:
                    var114 = cast(power3, Float);
                case TBool:
                    var114 = (cast(power3, Bool) == true ? 1.0 : 0.0);
                case TClass(var36):
                    if (var36 != hl.types.ArrayBase) {
                        if (var36 != String) {
                            var114 = 0.0;
                        } else {
                            var var44: String;
                            if (power3 == null) {
                                var44 = null;
                            } else {
                                var44 = Std.string(power3);
                            }
                            var114 = cast(Std.parseInt("0x" + var44.substr(1, 999)), Int);
                        }
                    } else {
                        var var39: Array<Float>;
                        var39 = power3;
                        if (var39.length == 1) {
                            if (!false && !Cdb.NO_RANDOM) {
                                var var130: Float;
                                var130 = var39[0];
                                var var139: Float;
                                if (null == null) {
                                    var139 = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    var var144: Float;
                                    var144 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var144;
                                    var139 = 0.9 + ((Std.int(var144) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                }
                                var var157: Float;
                                var157 = var130 * var139;
                                var var170: Float;
                                if (Type.typeof(var39[0]) == Type.ValueType.TInt) {
                                    var170 = Std.int((var157 > 0.0 ? var157 + 0.5 : (var157 < 0.0 ? var157 - 0.5 : 0.0)));
                                } else {
                                    var170 = var157;
                                }
                                var114 = var170;
                            } else {
                                var114 = var39[0];
                            }
                        } else {
                            if (false) {
                                var114 = (var39[0] + var39[1]) * 0.5;
                            } else {
                                if (null == null) {
                                    var var188: Float;
                                    var188 = var39[0];
                                    var114 = var188 + Math.random() * (var39[1] - var188);
                                } else {
                                    var var204: Float;
                                    var204 = var39[0];
                                    var var212: Float;
                                    var212 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var212;
                                    var114 = var204 + ((Std.int(var212) & 1073741823) : Int) % 10007 / 10007.0 * (var39[1] - var204);
                                }
                            }
                        }
                    }
                default:
                    var114 = 0.0;
            }
        }
        atk.overrideBaseDamage(var114);
        atk.addTag(14);
        atk.breachBonus = (super.isLastCycle() ? 0.5 : -0.8);
        var ang: Float = (this.owner.dir == 1 ? 0.0 : 3.14);
        var owner3: en.Hero = this.owner;
        var propsPct: Float = cast(super.get_curSkillInf().props.pct, Float);
        var propsBonus: Float = cast(this.itemInf.props.bonus, Float);
        var b: en.bu.LaserGlaiveBullet = new en.bu.LaserGlaiveBullet(owner3, atk, ang, cast(spd, Float), propsPct, Std.int(propsBonus), cast(super.get_curSkillInf().props.count, Int));
        b.init();
        b.shootFromWeapon(this);
        b.canStickInWall = false;
        b.tail = en.BulletTail.Line(cast(super.get_curSkillInf().glowColor, Int), 0.7, null);
        b.maxDist = (cast 11) * 1.5 * 24.0;
        return false;
    }

    public override function hitFromWeapon(e: Entity, _cycle: Int = -1): Void {
        super.hitFromWeapon(e, _cycle);
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        tool.atk.AttackUtils.hit(atk, e);
    }
}
