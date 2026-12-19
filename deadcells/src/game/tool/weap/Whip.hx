// This file has been completely decompiled.
package tool.weap;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.heaps.slib.AnimManager;

class Whip extends tool.Cooldown.Weapon {
    public var r: Float;
    public var perfectArea: tool.Area;

    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
    }

    public override function onExecute(): Bool {
        super.onExecute();
        this.owner._level.viewport.bumpDir(this.owner.dir, 0.5);
        var owner2: en.Hero = this.owner;
        var var36: Float = (owner2.cx + owner2.xr) * 24.0;
        var ownerDir: Float = this.owner.dir;
        var var12: tool.Area;
        if (this.areas != null) {
            var12 = this.areas[super.get_cycle()];
        } else {
            var12 = null;
        }
        var hitX: Float = var36 + ownerDir * var12.widPx;
        var owner3: en.Hero = this.owner;
        var hitY: Float = (owner3.cy + owner3.yr) * 24.0 - owner3.hei * 0.5;
        if (!this.hasBelmontSkin()) {
            this.owner._level.fx.whipHit(hitX, hitY, cast(super.get_curSkillInf().glowColor, Int));
        }
        this.r = 24.0 * cast(super.get_curSkillInf().props.range, Float);
        this.perfectArea = new tool.Area(this.r, null);
        var perfectArea2: tool.Area = this.perfectArea;
        var owner4: en.Hero = this.owner;
        var var23: tool.Area;
        if (this.areas != null) {
            var23 = this.areas[super.get_cycle()];
        } else {
            var23 = null;
        }
        perfectArea2.setRelativePos(owner4, var23.widPx, 0.0);
        var anyHit: Bool = false;
        var owner5: en.Hero = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner5._team == null) {
            e = null;
        } else {
            var var73: tool.Team = owner5._team;
            e = var73.opponentsIterator.reset(var73);
        }
        while (e.hasNext()) {
            var e1: Entity = e.next();
            if (!super.canHit(e1, null) && !this.canHitWith(e1, this.perfectArea)) {
                continue;
            }
            this.hitFromWeapon(e1);
            anyHit = true;
        }
        return anyHit;
    }

    public function hasBelmontSkin(): Bool {
        if (!this.owner.hasSkin(null, "RichterROB") && !this.owner.hasSkin(null, "Simon")) {
            return this.owner.hasSkin(null, "Trevor");
        }
        return true;
    }

    public override function hitFromWeapon(e: Entity, _cycle: Int = -1): Void {
        super.hitFromWeapon(e, _cycle);
        this.r = 24.0 * cast(super.get_curSkillInf().props.range, Float);
        this.perfectArea = new tool.Area(this.r, null);
        var perfectArea2: tool.Area = this.perfectArea;
        var owner2: en.Hero = this.owner;
        var var14: tool.Area;
        if (this.areas != null) {
            var14 = this.areas[super.get_cycle()];
        } else {
            var14 = null;
        }
        perfectArea2.setRelativePos(owner2, var14.widPx, 0.0);
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        atk.addTag(7);
        var perfectArea3: tool.Area = this.perfectArea;
        var var46: Bool;
        if (e.life > 0 && !e.destroyed) {
            if (e.useRectHitbox) {
                if (perfectArea3.isCircle) {
                    var var49: Float;
                    if (perfectArea3.relativeTo == null) {
                        var49 = perfectArea3.x;
                    } else {
                        var relativeTo2: Entity;
                        relativeTo2 = perfectArea3.relativeTo;
                        var49 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + perfectArea3.x * perfectArea3.relativeTo.dir;
                    }
                    var var27: Bool;
                    if (var49 >= (e.cx + e.xr) * 24.0 - e.radius - perfectArea3.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                        var var77: Float;
                        if (perfectArea3.relativeTo == null) {
                            var77 = perfectArea3.x;
                        } else {
                            var relativeTo3: Entity;
                            relativeTo3 = perfectArea3.relativeTo;
                            var77 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + perfectArea3.x * perfectArea3.relativeTo.dir;
                        }
                        var27 = var77 < (e.cx + e.xr) * 24.0 + e.radius + perfectArea3.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                    } else {
                        var27 = false;
                    }
                    var var29: Bool;
                    if (var27) {
                        var var108: Float;
                        if (perfectArea3.relativeTo == null) {
                            var108 = perfectArea3.y;
                        } else {
                            if (perfectArea3.relativeTo.affects[0].length > 0) {
                                var relativeTo4: Entity;
                                relativeTo4 = perfectArea3.relativeTo;
                                var108 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - perfectArea3.relativeTo.hei * 0.5 + perfectArea3.y;
                            } else {
                                var relativeTo5: Entity;
                                relativeTo5 = perfectArea3.relativeTo;
                                var108 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + perfectArea3.y;
                            }
                        }
                        var29 = var108 >= (e.cy + e.yr) * 24.0 - e.hei * 0.5 - e.hei * 0.5 - perfectArea3.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                    } else {
                        var29 = false;
                    }
                    if (var29) {
                        var var168: Float;
                        if (perfectArea3.relativeTo == null) {
                            var168 = perfectArea3.y;
                        } else {
                            if (perfectArea3.relativeTo.affects[0].length > 0) {
                                var relativeTo6: Entity;
                                relativeTo6 = perfectArea3.relativeTo;
                                var168 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - perfectArea3.relativeTo.hei * 0.5 + perfectArea3.y;
                            } else {
                                var relativeTo7: Entity;
                                relativeTo7 = perfectArea3.relativeTo;
                                var168 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + perfectArea3.y;
                            }
                        }
                        var46 = var168 < (e.cy + e.yr) * 24.0 - e.hei * 0.5 + e.hei * 0.5 + perfectArea3.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                    } else {
                        var46 = false;
                    }
                } else {
                    var var230: Float;
                    if (perfectArea3.relativeTo == null) {
                        var230 = perfectArea3.x;
                    } else {
                        var relativeTo8: Entity;
                        relativeTo8 = perfectArea3.relativeTo;
                        var230 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + perfectArea3.x * perfectArea3.relativeTo.dir;
                    }
                    var var281: Bool;
                    if (var230 >= (e.cx + e.xr) * 24.0 - e.radius - perfectArea3.widPx * 0.5) {
                        var var256: Float;
                        if (perfectArea3.relativeTo == null) {
                            var256 = perfectArea3.x;
                        } else {
                            var relativeTo9: Entity;
                            relativeTo9 = perfectArea3.relativeTo;
                            var256 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + perfectArea3.x * perfectArea3.relativeTo.dir;
                        }
                        var281 = var256 < (e.cx + e.xr) * 24.0 + e.radius + perfectArea3.widPx * 0.5;
                    } else {
                        var281 = false;
                    }
                    var var336: Bool;
                    if (var281) {
                        var var283: Float;
                        if (perfectArea3.relativeTo == null) {
                            var283 = perfectArea3.y;
                        } else {
                            if (perfectArea3.relativeTo.affects[0].length > 0) {
                                var relativeTo10: Entity;
                                relativeTo10 = perfectArea3.relativeTo;
                                var283 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - perfectArea3.relativeTo.hei * 0.5 + perfectArea3.y;
                            } else {
                                var relativeTo11: Entity;
                                relativeTo11 = perfectArea3.relativeTo;
                                var283 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + perfectArea3.y;
                            }
                        }
                        var336 = var283 >= (e.cy + e.yr) * 24.0 - e.hei * 0.5 - e.hei * 0.5 - perfectArea3.heiPx * 0.5;
                    } else {
                        var336 = false;
                    }
                    if (var336) {
                        var var338: Float;
                        if (perfectArea3.relativeTo == null) {
                            var338 = perfectArea3.y;
                        } else {
                            if (perfectArea3.relativeTo.affects[0].length > 0) {
                                var relativeTo12: Entity;
                                relativeTo12 = perfectArea3.relativeTo;
                                var338 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - perfectArea3.relativeTo.hei * 0.5 + perfectArea3.y;
                            } else {
                                var relativeTo13: Entity;
                                relativeTo13 = perfectArea3.relativeTo;
                                var338 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + perfectArea3.y;
                            }
                        }
                        var46 = var338 < (e.cy + e.yr) * 24.0 - e.hei * 0.5 + e.hei * 0.5 + perfectArea3.heiPx * 0.5;
                    } else {
                        var46 = false;
                    }
                }
            } else {
                if (perfectArea3.isCircle) {
                    var var396: Float;
                    if (perfectArea3.relativeTo == null) {
                        var396 = perfectArea3.x;
                    } else {
                        var relativeTo14: Entity;
                        relativeTo14 = perfectArea3.relativeTo;
                        var396 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + perfectArea3.x * perfectArea3.relativeTo.dir;
                    }
                    var var412: Float;
                    if (perfectArea3.relativeTo == null) {
                        var412 = perfectArea3.y;
                    } else {
                        if (perfectArea3.relativeTo.affects[0].length > 0) {
                            var relativeTo15: Entity;
                            relativeTo15 = perfectArea3.relativeTo;
                            var412 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - perfectArea3.relativeTo.hei * 0.5 + perfectArea3.y;
                        } else {
                            var relativeTo16: Entity;
                            relativeTo16 = perfectArea3.relativeTo;
                            var412 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + perfectArea3.y;
                        }
                    }
                    var var454: Float;
                    var454 = (e.cx + e.xr) * 24.0;
                    var var464: Float;
                    var464 = (e.cy + e.yr) * 24.0 - e.hei * 0.5;
                    var46 = (var396 - var454) * (var396 - var454) + (var412 - var464) * (var412 - var464) <= (perfectArea3.widPx / 24.0 * 24.0 * 0.5 + e.radius) * (perfectArea3.widPx / 24.0 * 24.0 * 0.5 + e.radius);
                } else {
                    var var492: Float;
                    if (perfectArea3.relativeTo == null) {
                        var492 = perfectArea3.x;
                    } else {
                        var relativeTo17: Entity;
                        relativeTo17 = perfectArea3.relativeTo;
                        var492 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + perfectArea3.x * perfectArea3.relativeTo.dir;
                    }
                    var var550: Bool;
                    if ((e.cx + e.xr) * 24.0 >= var492 - perfectArea3.widPx * 0.5 - e.radius * 0.75) {
                        var var522: Float;
                        if (perfectArea3.relativeTo == null) {
                            var522 = perfectArea3.x;
                        } else {
                            var relativeTo18: Entity;
                            relativeTo18 = perfectArea3.relativeTo;
                            var522 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + perfectArea3.x * perfectArea3.relativeTo.dir;
                        }
                        var550 = (e.cx + e.xr) * 24.0 < var522 + perfectArea3.widPx * 0.5 + e.radius * 0.75;
                    } else {
                        var550 = false;
                    }
                    var var608: Bool;
                    if (var550) {
                        var var553: Float;
                        if (perfectArea3.relativeTo == null) {
                            var553 = perfectArea3.y;
                        } else {
                            if (perfectArea3.relativeTo.affects[0].length > 0) {
                                var relativeTo19: Entity;
                                relativeTo19 = perfectArea3.relativeTo;
                                var553 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - perfectArea3.relativeTo.hei * 0.5 + perfectArea3.y;
                            } else {
                                var relativeTo20: Entity;
                                relativeTo20 = perfectArea3.relativeTo;
                                var553 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + perfectArea3.y;
                            }
                        }
                        var608 = (e.cy + e.yr) * 24.0 - e.hei * 0.5 >= var553 - perfectArea3.heiPx * 0.5 - e.radius * 0.75;
                    } else {
                        var608 = false;
                    }
                    if (var608) {
                        var var611: Float;
                        if (perfectArea3.relativeTo == null) {
                            var611 = perfectArea3.y;
                        } else {
                            if (perfectArea3.relativeTo.affects[0].length > 0) {
                                var relativeTo21: Entity;
                                relativeTo21 = perfectArea3.relativeTo;
                                var611 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - perfectArea3.relativeTo.hei * 0.5 + perfectArea3.y;
                            } else {
                                var relativeTo22: Entity;
                                relativeTo22 = perfectArea3.relativeTo;
                                var611 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + perfectArea3.y;
                            }
                        }
                        var46 = (e.cy + e.yr) * 24.0 - e.hei * 0.5 < var611 + perfectArea3.heiPx * 0.5 + e.radius * 0.75;
                    } else {
                        var46 = false;
                    }
                }
            }
        } else {
            var46 = false;
        }
        atk.setTag(2, var46);
        tool.atk.AttackUtils.hit(atk, e);
        if (atk.isSuccess()) {
            var var678: Float = atk.dirSourceToTarget() * 0.1 * e.getDiminishingFactor(54, 3, 6, null);
            e.bump(var678, 0.0, null);
        }
    }

    public override function dynOnAttackAnim(s: tool.Weapon.WeaponSkill, cinf: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; }): Void {
        var animId: String = cinf.animId;
        if (this.hasBelmontSkin()) {
            animId = cinf.props.altAnim;
        }
        if (animId != null) {
            var a: AnimManager = this.owner.spr.get_anim().play(animId, null, null).stopOnLastFrame();
            var var16: Float;
            if (cinf.animSpd != null) {
                var cinfAnimSpd: Float;
                cinfAnimSpd = cast(cinf.animSpd, Float);
                var16 = (cinfAnimSpd < 0.0 ? -cinfAnimSpd : cinfAnimSpd);
            } else {
                var16 = 1.0;
            }
            var var32: Float = var16 * super.get_curSkill().getCastSpeed();
            if (!a.destroyed && a.stack.length > 0) {
                a.stack[a.stack.length - 1].speed = var32;
            }
            if (cinf.animSpd != null && cast(cinf.animSpd, Float) < 0.0) {
                a.reverse();
            }
        }
    }

    public override function dynOnFxFrame(s: tool.Weapon.WeaponSkill, cinf: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; }): Void {
        if (!this.disableSounds && !this.customSoundManagement) {
            super.playReleaseSfx(null, null);
        }
        var customId: String = null;
        if (this.hasBelmontSkin()) {
            customId = cinf.props.hitFx;
        }
        if (cinf.fxId != null || customId != null) {
            this.lastFx = this.owner._level.fx.playWeaponAnim(this.owner, cinf, super.get_curSkill().getCastSpeed(), customId, null, null);
        }
    }

    public function canHitWith(e: Entity, area: tool.Area): Bool {
        var var73: Bool;
        if (!this.destroyed && e.life > 0 && !e.destroyed) {
            var owner2: en.Hero = this.owner;
            var73 = owner2.life > 0 && !owner2.destroyed;
        } else {
            var73 = false;
        }
        var var77: Bool;
        if (var73 && area != null) {
            if (e.life > 0 && !e.destroyed) {
                if (e.useRectHitbox) {
                    if (area.isCircle) {
                        var var11: Float;
                        if (area.relativeTo == null) {
                            var11 = area.x;
                        } else {
                            var areaRelativeTo: Entity;
                            areaRelativeTo = area.relativeTo;
                            var11 = (areaRelativeTo.cx + areaRelativeTo.xr) * 24.0 + area.x * area.relativeTo.dir;
                        }
                        var var16: Bool;
                        if (var11 >= (e.cx + e.xr) * 24.0 - e.radius - area.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                            var var107: Float;
                            if (area.relativeTo == null) {
                                var107 = area.x;
                            } else {
                                var areaRelativeTo2: Entity;
                                areaRelativeTo2 = area.relativeTo;
                                var107 = (areaRelativeTo2.cx + areaRelativeTo2.xr) * 24.0 + area.x * area.relativeTo.dir;
                            }
                            var16 = var107 < (e.cx + e.xr) * 24.0 + e.radius + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var16 = false;
                        }
                        var var21: Bool;
                        if (var16) {
                            var var138: Float;
                            if (area.relativeTo == null) {
                                var138 = area.y;
                            } else {
                                if (area.relativeTo.affects[0].length > 0) {
                                    var areaRelativeTo3: Entity;
                                    areaRelativeTo3 = area.relativeTo;
                                    var138 = (areaRelativeTo3.cy + areaRelativeTo3.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var areaRelativeTo4: Entity;
                                    areaRelativeTo4 = area.relativeTo;
                                    var138 = (areaRelativeTo4.cy + areaRelativeTo4.yr) * 24.0 - areaRelativeTo4.hei * 0.5 + area.y;
                                }
                            }
                            var21 = var138 >= (e.cy + e.yr) * 24.0 - e.hei * 0.5 - e.hei * 0.5 - area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var21 = false;
                        }
                        if (var21) {
                            var var195: Float;
                            if (area.relativeTo == null) {
                                var195 = area.y;
                            } else {
                                if (area.relativeTo.affects[0].length > 0) {
                                    var areaRelativeTo5: Entity;
                                    areaRelativeTo5 = area.relativeTo;
                                    var195 = (areaRelativeTo5.cy + areaRelativeTo5.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var areaRelativeTo6: Entity;
                                    areaRelativeTo6 = area.relativeTo;
                                    var195 = (areaRelativeTo6.cy + areaRelativeTo6.yr) * 24.0 - areaRelativeTo6.hei * 0.5 + area.y;
                                }
                            }
                            var77 = var195 < (e.cy + e.yr) * 24.0 - e.hei * 0.5 + e.hei * 0.5 + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var77 = false;
                        }
                    } else {
                        var var257: Float;
                        if (area.relativeTo == null) {
                            var257 = area.x;
                        } else {
                            var areaRelativeTo7: Entity;
                            areaRelativeTo7 = area.relativeTo;
                            var257 = (areaRelativeTo7.cx + areaRelativeTo7.xr) * 24.0 + area.x * area.relativeTo.dir;
                        }
                        var var308: Bool;
                        if (var257 >= (e.cx + e.xr) * 24.0 - e.radius - area.widPx * 0.5) {
                            var var283: Float;
                            if (area.relativeTo == null) {
                                var283 = area.x;
                            } else {
                                var areaRelativeTo8: Entity;
                                areaRelativeTo8 = area.relativeTo;
                                var283 = (areaRelativeTo8.cx + areaRelativeTo8.xr) * 24.0 + area.x * area.relativeTo.dir;
                            }
                            var308 = var283 < (e.cx + e.xr) * 24.0 + e.radius + area.widPx * 0.5;
                        } else {
                            var308 = false;
                        }
                        var var363: Bool;
                        if (var308) {
                            var var310: Float;
                            if (area.relativeTo == null) {
                                var310 = area.y;
                            } else {
                                if (area.relativeTo.affects[0].length > 0) {
                                    var areaRelativeTo9: Entity;
                                    areaRelativeTo9 = area.relativeTo;
                                    var310 = (areaRelativeTo9.cy + areaRelativeTo9.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var areaRelativeTo10: Entity;
                                    areaRelativeTo10 = area.relativeTo;
                                    var310 = (areaRelativeTo10.cy + areaRelativeTo10.yr) * 24.0 - areaRelativeTo10.hei * 0.5 + area.y;
                                }
                            }
                            var363 = var310 >= (e.cy + e.yr) * 24.0 - e.hei * 0.5 - e.hei * 0.5 - area.heiPx * 0.5;
                        } else {
                            var363 = false;
                        }
                        if (var363) {
                            var var365: Float;
                            if (area.relativeTo == null) {
                                var365 = area.y;
                            } else {
                                if (area.relativeTo.affects[0].length > 0) {
                                    var areaRelativeTo11: Entity;
                                    areaRelativeTo11 = area.relativeTo;
                                    var365 = (areaRelativeTo11.cy + areaRelativeTo11.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var areaRelativeTo12: Entity;
                                    areaRelativeTo12 = area.relativeTo;
                                    var365 = (areaRelativeTo12.cy + areaRelativeTo12.yr) * 24.0 - areaRelativeTo12.hei * 0.5 + area.y;
                                }
                            }
                            var77 = var365 < (e.cy + e.yr) * 24.0 - e.hei * 0.5 + e.hei * 0.5 + area.heiPx * 0.5;
                        } else {
                            var77 = false;
                        }
                    }
                } else {
                    if (area.isCircle) {
                        var var10: Float;
                        if (area.relativeTo == null) {
                            var10 = area.x;
                        } else {
                            var areaRelativeTo13: Entity;
                            areaRelativeTo13 = area.relativeTo;
                            var10 = (areaRelativeTo13.cx + areaRelativeTo13.xr) * 24.0 + area.x * area.relativeTo.dir;
                        }
                        var var438: Float;
                        if (area.relativeTo == null) {
                            var438 = area.y;
                        } else {
                            if (area.relativeTo.affects[0].length > 0) {
                                var areaRelativeTo14: Entity;
                                areaRelativeTo14 = area.relativeTo;
                                var438 = (areaRelativeTo14.cy + areaRelativeTo14.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                            } else {
                                var areaRelativeTo15: Entity;
                                areaRelativeTo15 = area.relativeTo;
                                var438 = (areaRelativeTo15.cy + areaRelativeTo15.yr) * 24.0 - areaRelativeTo15.hei * 0.5 + area.y;
                            }
                        }
                        var var480: Float;
                        var480 = (e.cx + e.xr) * 24.0;
                        var var490: Float;
                        var490 = (e.cy + e.yr) * 24.0 - e.hei * 0.5;
                        var77 = (var10 - var480) * (var10 - var480) + (var438 - var490) * (var438 - var490) <= (area.widPx / 24.0 * 24.0 * 0.5 + e.radius) * (area.widPx / 24.0 * 24.0 * 0.5 + e.radius);
                    } else {
                        var var518: Float;
                        if (area.relativeTo == null) {
                            var518 = area.x;
                        } else {
                            var areaRelativeTo16: Entity;
                            areaRelativeTo16 = area.relativeTo;
                            var518 = (areaRelativeTo16.cx + areaRelativeTo16.xr) * 24.0 + area.x * area.relativeTo.dir;
                        }
                        var var576: Bool;
                        if ((e.cx + e.xr) * 24.0 >= var518 - area.widPx * 0.5 - e.radius * 0.75) {
                            var var548: Float;
                            if (area.relativeTo == null) {
                                var548 = area.x;
                            } else {
                                var areaRelativeTo17: Entity;
                                areaRelativeTo17 = area.relativeTo;
                                var548 = (areaRelativeTo17.cx + areaRelativeTo17.xr) * 24.0 + area.x * area.relativeTo.dir;
                            }
                            var576 = (e.cx + e.xr) * 24.0 < var548 + area.widPx * 0.5 + e.radius * 0.75;
                        } else {
                            var576 = false;
                        }
                        var var634: Bool;
                        if (var576) {
                            var var579: Float;
                            if (area.relativeTo == null) {
                                var579 = area.y;
                            } else {
                                if (area.relativeTo.affects[0].length > 0) {
                                    var areaRelativeTo18: Entity;
                                    areaRelativeTo18 = area.relativeTo;
                                    var579 = (areaRelativeTo18.cy + areaRelativeTo18.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var areaRelativeTo19: Entity;
                                    areaRelativeTo19 = area.relativeTo;
                                    var579 = (areaRelativeTo19.cy + areaRelativeTo19.yr) * 24.0 - areaRelativeTo19.hei * 0.5 + area.y;
                                }
                            }
                            var634 = (e.cy + e.yr) * 24.0 - e.hei * 0.5 >= var579 - area.heiPx * 0.5 - e.radius * 0.75;
                        } else {
                            var634 = false;
                        }
                        if (var634) {
                            var var637: Float;
                            if (area.relativeTo == null) {
                                var637 = area.y;
                            } else {
                                if (area.relativeTo.affects[0].length > 0) {
                                    var areaRelativeTo20: Entity;
                                    areaRelativeTo20 = area.relativeTo;
                                    var637 = (areaRelativeTo20.cy + areaRelativeTo20.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var areaRelativeTo21: Entity;
                                    areaRelativeTo21 = area.relativeTo;
                                    var637 = (areaRelativeTo21.cy + areaRelativeTo21.yr) * 24.0 - areaRelativeTo21.hei * 0.5 + area.y;
                                }
                            }
                            var77 = (e.cy + e.yr) * 24.0 - e.hei * 0.5 < var637 + area.heiPx * 0.5 + e.radius * 0.75;
                        } else {
                            var77 = false;
                        }
                    }
                }
            } else {
                var77 = false;
            }
        } else {
            var77 = false;
        }
        var var710: Bool;
        if (var77 && e.canBeHit()) {
            var map2: LevelMap = this.owner._level.map;
            var eCx: Int = e.cx;
            var eCy: Int = e.cy;
            var710 = eCx < 0 || eCx >= map2.wid || eCy < 0 || eCy >= map2.hei || map2.collisions[eCx + eCy * map2.wid] & 1 != 0;
        } else {
            return false;
        }
        var owner3: en.Hero;
        var var712: Bool;
        var var32: Null<Int>;
        var var713: Entity;
        var var734: Bool;
        if (!var710) {
            owner3 = this.owner;
            var712 = false;
            var32 = null;
            var713 = owner3;
            if (!Std.is(e, en.inter.Door) && !Std.is(e, en.active.EtheralDoorSocle)) {
                var734 = false;
            } else {
                var var28: LevelMap;
                if (owner3._level == null) {
                    var28 = null;
                } else {
                    var28 = owner3._level.map;
                }
                var eCx2: Int;
                eCx2 = e.cx;
                var eCy2: Int;
                eCy2 = e.cy;
                var734 = eCx2 < 0 || eCx2 >= var28.wid || eCy2 < 0 || eCy2 >= var28.hei || var28.collisions[eCx2 + eCy2 * var28.wid] & 1 != 0;
            }
        } else {
            return true;
        }
        if (var734) {
            if (!owner3.sightCheckCase(e.cx - 1, e.cy, false, null)) {
                return owner3.sightCheckCase(e.cx + 1, e.cy, false, null);
            }
            return true;
        }
        var var756: Int = Std.int((owner3.cx + owner3.xr) * 24.0 / 24.0);
        var var769: Int = Std.int(((owner3.cy + owner3.yr) * 24.0 - owner3.hei * 0.5) / 24.0);
        var var778: Int = Std.int((e.cx + e.xr) * 24.0 / 24.0);
        var var791: Int = Std.int(((e.cy + e.yr) * 24.0 - e.hei * 0.5) / 24.0);
        if (var32 != null) {
            var var792: Int = var756;
            var var40: Int = var769;
            var var41: Int = var778;
            var var42: Int = var791;
            var var794: LevelMap;
            if (owner3._level == null) {
                var794 = null;
            } else {
                var794 = owner3._level.map;
            }
            var var36: LevelMap;
            var var48: Bool;
            if (var756 >= 0 && var756 < var794.wid && var769 >= 0 && var769 < var794.hei) {
                if (var756 < 0 || var756 >= var794.wid || var769 < 0 || var769 >= var794.hei || var794.collisions[var756 + var769 * var794.wid] & 1 != 0 && var794.collisions[var756 + var769 * var794.wid] & 4 == 0) {
                    if (var712) {
                        if (owner3._level == null) {
                            var36 = null;
                        } else {
                            var36 = owner3._level.map;
                        }
                        if (var756 >= 0 && var756 < var36.wid && var769 >= 0 && var769 < var36.hei) {
                            if (var36.collisions[var756 + var769 * var36.wid] & 8 != 0) {
                                if (var756 < 0 || var756 >= var36.wid || var769 + 1 < 0 || var769 + 1 >= var36.hei || var36.collisions[var756 + (var769 + 1) * var36.wid] & 1 != 0) {
                                    var48 = var756 >= 0 && var756 < var36.wid && var769 - 1 >= 0 && var769 - 1 < var36.hei && var36.collisions[var756 + (var769 - 1) * var36.wid] & 512 != 0;
                                } else {
                                    var48 = true;
                                }
                            } else {
                                var48 = false;
                            }
                        } else {
                            var48 = false;
                        }
                    } else {
                        var48 = false;
                    }
                } else {
                    var48 = true;
                }
            } else {
                if (var712) {
                    if (owner3._level == null) {
                        var36 = null;
                    } else {
                        var36 = owner3._level.map;
                    }
                    if (var756 >= 0 && var756 < var36.wid && var769 >= 0 && var769 < var36.hei) {
                        if (var36.collisions[var756 + var769 * var36.wid] & 8 != 0) {
                            if (var756 < 0 || var756 >= var36.wid || var769 + 1 < 0 || var769 + 1 >= var36.hei || var36.collisions[var756 + (var769 + 1) * var36.wid] & 1 != 0) {
                                var48 = var756 >= 0 && var756 < var36.wid && var769 - 1 >= 0 && var769 - 1 < var36.hei && var36.collisions[var756 + (var769 - 1) * var36.wid] & 512 != 0;
                            } else {
                                var48 = true;
                            }
                        } else {
                            var48 = false;
                        }
                    } else {
                        var48 = false;
                    }
                } else {
                    var48 = false;
                }
            }
            var var50: Bool;
            if (!var48) {
                var var880: LevelMap;
                if (owner3._level == null) {
                    var880 = null;
                } else {
                    var880 = owner3._level.map;
                }
                var var882: Int;
                var882 = cast(var32, Int);
                var var885: Int;
                var885 = var756 + var769 * var880.wid;
                if (var885 >= var880.fastSpots.length) {
                    var50 = false;
                } else {
                    var var51: SpotFlags;
                    var51 = var880.fastSpots[var885];
                    if (var51 != null) {
                        var var893: Int;
                        if (var882 > 31) {
                            var893 = var51.high;
                        } else {
                            var893 = var51.low;
                        }
                        var50 = var893 & 1 << var882 != 0;
                    } else {
                        var50 = false;
                    }
                }
            } else {
                var50 = true;
            }
            var var1009: Bool;
            if (var50) {
                var var899: LevelMap;
                if (owner3._level == null) {
                    var899 = null;
                } else {
                    var899 = owner3._level.map;
                }
                var var46: LevelMap;
                var var52: Bool;
                if (var778 >= 0 && var778 < var899.wid && var791 >= 0 && var791 < var899.hei) {
                    if (var778 < 0 || var778 >= var899.wid || var791 < 0 || var791 >= var899.hei || var899.collisions[var778 + var791 * var899.wid] & 1 != 0 && var899.collisions[var778 + var791 * var899.wid] & 4 == 0) {
                        if (var712) {
                            if (owner3._level == null) {
                                var46 = null;
                            } else {
                                var46 = owner3._level.map;
                            }
                            if (var778 >= 0 && var778 < var46.wid && var791 >= 0 && var791 < var46.hei) {
                                if (var46.collisions[var778 + var791 * var46.wid] & 8 != 0) {
                                    if (var778 < 0 || var778 >= var46.wid || var791 + 1 < 0 || var791 + 1 >= var46.hei || var46.collisions[var778 + (var791 + 1) * var46.wid] & 1 != 0) {
                                        var52 = var778 >= 0 && var778 < var46.wid && var791 - 1 >= 0 && var791 - 1 < var46.hei && var46.collisions[var778 + (var791 - 1) * var46.wid] & 512 != 0;
                                    } else {
                                        var52 = true;
                                    }
                                } else {
                                    var52 = false;
                                }
                            } else {
                                var52 = false;
                            }
                        } else {
                            var52 = false;
                        }
                    } else {
                        var52 = true;
                    }
                } else {
                    if (var712) {
                        if (owner3._level == null) {
                            var46 = null;
                        } else {
                            var46 = owner3._level.map;
                        }
                        if (var778 >= 0 && var778 < var46.wid && var791 >= 0 && var791 < var46.hei) {
                            if (var46.collisions[var778 + var791 * var46.wid] & 8 != 0) {
                                if (var778 < 0 || var778 >= var46.wid || var791 + 1 < 0 || var791 + 1 >= var46.hei || var46.collisions[var778 + (var791 + 1) * var46.wid] & 1 != 0) {
                                    var52 = var778 >= 0 && var778 < var46.wid && var791 - 1 >= 0 && var791 - 1 < var46.hei && var46.collisions[var778 + (var791 - 1) * var46.wid] & 512 != 0;
                                } else {
                                    var52 = true;
                                }
                            } else {
                                var52 = false;
                            }
                        } else {
                            var52 = false;
                        }
                    } else {
                        var52 = false;
                    }
                }
                var var53: Bool;
                if (!var52) {
                    var var990: LevelMap;
                    if (owner3._level == null) {
                        var990 = null;
                    } else {
                        var990 = owner3._level.map;
                    }
                    var var992: Int;
                    var992 = cast(var32, Int);
                    var var995: Int;
                    var995 = var778 + var791 * var990.wid;
                    if (var995 >= var990.fastSpots.length) {
                        var53 = false;
                    } else {
                        var var1000: SpotFlags;
                        var1000 = var990.fastSpots[var995];
                        if (var1000 != null) {
                            var var1004: Int;
                            if (var992 > 31) {
                                var1004 = var1000.high;
                            } else {
                                var1004 = var1000.low;
                            }
                            var53 = var1004 & 1 << var992 != 0;
                        } else {
                            var53 = false;
                        }
                    }
                } else {
                    var53 = true;
                }
                var1009 = !var53;
            } else {
                var1009 = true;
            }
            if (var1009) {
                return false;
            }
            var var1012: Int = var791 - var769;
            var var1013: Int = var778 - var756;
            var var1015: Int = (var1012 < 0 ? -var1012 : var1012);
            var var1017: Int = (var1013 < 0 ? -var1013 : var1013);
            var var1018: Bool = var1015 > var1017;
            if (var1015 > var1017) {
                var792 = var769;
                var40 = var756;
                var41 = var791;
                var42 = var778;
            }
            if (var41 < var792) {
                var var1019: Int;
                var1019 = var792;
                var792 = var41;
                var41 = var1019;
                var var1020: Int;
                var1020 = var40;
                var40 = var42;
                var42 = var1020;
            }
            var var1021: Int = var41 - var792;
            var var1022: Int = var42 - var40;
            var var1024: Int = Math.floor((var42 - var40 < 0 ? -var1022 : var1022));
            var var1028: Int = Math.floor(var1021 / 2.0);
            var var57: Int = var40;
            var var58: Int = (var40 < var42 ? 1 : -1);
            var var1029: Bool = true;
            if (var1018) {
                var var60: Int;
                var60 = var41 + 1;
                for (var1030 in var792...var60) {
                    var var1032: LevelMap;
                    if (var713._level == null) {
                        var1032 = null;
                    } else {
                        var1032 = var713._level.map;
                    }
                    var var1065: LevelMap;
                    var var66: Bool;
                    if (var57 >= 0 && var57 < var1032.wid && var1030 >= 0 && var1030 < var1032.hei) {
                        var var1051: Bool;
                        if (var57 >= 0 && var57 < var1032.wid && var1030 >= 0 && var1030 < var1032.hei) {
                            var wid2: Int;
                            wid2 = var1032.wid;
                            var1051 = var1032.collisions[var57 + var1030 * var1032.wid] & 1 != 0;
                        } else {
                            var1051 = true;
                        }
                        if (var1051) {
                            var wid3: Int;
                            wid3 = var1032.wid;
                            if (var1032.collisions[var57 + var1030 * var1032.wid] & 4 == 0) {
                                if (var712) {
                                    if (var713._level == null) {
                                        var1065 = null;
                                    } else {
                                        var1065 = var713._level.map;
                                    }
                                    if (var57 >= 0 && var57 < var1065.wid && var1030 >= 0 && var1030 < var1065.hei) {
                                        if (var1065.collisions[var57 + var1030 * var1065.wid] & 8 != 0) {
                                            if (var57 < 0 || var57 >= var1065.wid || var1030 + 1 < 0 || var1030 + 1 >= var1065.hei || var1065.collisions[var57 + (var1030 + 1) * var1065.wid] & 1 != 0) {
                                                var66 = var57 >= 0 && var57 < var1065.wid && var1030 - 1 >= 0 && var1030 - 1 < var1065.hei && var1065.collisions[var57 + (var1030 - 1) * var1065.wid] & 512 != 0;
                                            } else {
                                                var66 = true;
                                            }
                                        } else {
                                            var66 = false;
                                        }
                                    } else {
                                        var66 = false;
                                    }
                                } else {
                                    var66 = false;
                                }
                            } else {
                                var66 = true;
                            }
                        } else {
                            var66 = true;
                        }
                    } else {
                        if (var712) {
                            if (var713._level == null) {
                                var1065 = null;
                            } else {
                                var1065 = var713._level.map;
                            }
                            if (var57 >= 0 && var57 < var1065.wid && var1030 >= 0 && var1030 < var1065.hei) {
                                if (var1065.collisions[var57 + var1030 * var1065.wid] & 8 != 0) {
                                    if (var57 < 0 || var57 >= var1065.wid || var1030 + 1 < 0 || var1030 + 1 >= var1065.hei || var1065.collisions[var57 + (var1030 + 1) * var1065.wid] & 1 != 0) {
                                        var66 = var57 >= 0 && var57 < var1065.wid && var1030 - 1 >= 0 && var1030 - 1 < var1065.hei && var1065.collisions[var57 + (var1030 - 1) * var1065.wid] & 512 != 0;
                                    } else {
                                        var66 = true;
                                    }
                                } else {
                                    var66 = false;
                                }
                            } else {
                                var66 = false;
                            }
                        } else {
                            var66 = false;
                        }
                    }
                    var var68: Bool;
                    if (!var66) {
                        var var1119: LevelMap;
                        if (var713._level == null) {
                            var1119 = null;
                        } else {
                            var1119 = var713._level.map;
                        }
                        var var1121: Int;
                        var1121 = cast(var32, Int);
                        var wid4: Int;
                        wid4 = var1119.wid;
                        var var1124: Int;
                        var1124 = var57 + var1030 * var1119.wid;
                        if (var1124 >= var1119.fastSpots.length) {
                            var68 = false;
                        } else {
                            var fastSpots2: Array<SpotFlags>;
                            fastSpots2 = cast var1119.fastSpots;
                            var var1129: SpotFlags;
                            var1129 = var1119.fastSpots[var1124];
                            if (var1129 != null) {
                                var var1133: Int;
                                if (var1121 > 31) {
                                    var1133 = var1129.high;
                                } else {
                                    var1133 = var1129.low;
                                }
                                var68 = var1133 & 1 << var1121 != 0;
                            } else {
                                var68 = false;
                            }
                        }
                    } else {
                        var68 = true;
                    }
                    if (!var68) {
                        var1029 = false;
                        break;
                    }
                    var var1139: Int;
                    var1139 = var1028 - var1024;
                    var1028 = var1139;
                    if (var1139 < 0) {
                        var57 += var58;
                        var1028 += var1021;
                    }
                }
            } else {
                var var1145: Int;
                var1145 = var41 + 1;
                for (var1146 in var792...var1145) {
                    var var1148: LevelMap;
                    if (var713._level == null) {
                        var1148 = null;
                    } else {
                        var1148 = var713._level.map;
                    }
                    var var1184: LevelMap;
                    var var1239: Bool;
                    if (var1146 >= 0 && var1146 < var1148.wid && var57 >= 0 && var57 < var1148.hei) {
                        var var1170: Bool;
                        if (var1146 >= 0 && var1146 < var1148.wid && var57 >= 0 && var57 < var1148.hei) {
                            var wid5: Int;
                            wid5 = var1148.wid;
                            var1170 = var1148.collisions[var1146 + var57 * var1148.wid] & 1 != 0;
                        } else {
                            var1170 = true;
                        }
                        if (var1170) {
                            var wid6: Int;
                            wid6 = var1148.wid;
                            if (var1148.collisions[var1146 + var57 * var1148.wid] & 4 == 0) {
                                if (var712) {
                                    if (var713._level == null) {
                                        var1184 = null;
                                    } else {
                                        var1184 = var713._level.map;
                                    }
                                    if (var1146 >= 0 && var1146 < var1184.wid && var57 >= 0 && var57 < var1184.hei) {
                                        if (var1184.collisions[var1146 + var57 * var1184.wid] & 8 != 0) {
                                            if (var1146 < 0 || var1146 >= var1184.wid || var57 + 1 < 0 || var57 + 1 >= var1184.hei || var1184.collisions[var1146 + (var57 + 1) * var1184.wid] & 1 != 0) {
                                                var1239 = var1146 >= 0 && var1146 < var1184.wid && var57 - 1 >= 0 && var57 - 1 < var1184.hei && var1184.collisions[var1146 + (var57 - 1) * var1184.wid] & 512 != 0;
                                            } else {
                                                var1239 = true;
                                            }
                                        } else {
                                            var1239 = false;
                                        }
                                    } else {
                                        var1239 = false;
                                    }
                                } else {
                                    var1239 = false;
                                }
                            } else {
                                var1239 = true;
                            }
                        } else {
                            var1239 = true;
                        }
                    } else {
                        if (var712) {
                            if (var713._level == null) {
                                var1184 = null;
                            } else {
                                var1184 = var713._level.map;
                            }
                            if (var1146 >= 0 && var1146 < var1184.wid && var57 >= 0 && var57 < var1184.hei) {
                                if (var1184.collisions[var1146 + var57 * var1184.wid] & 8 != 0) {
                                    if (var1146 < 0 || var1146 >= var1184.wid || var57 + 1 < 0 || var57 + 1 >= var1184.hei || var1184.collisions[var1146 + (var57 + 1) * var1184.wid] & 1 != 0) {
                                        var1239 = var1146 >= 0 && var1146 < var1184.wid && var57 - 1 >= 0 && var57 - 1 < var1184.hei && var1184.collisions[var1146 + (var57 - 1) * var1184.wid] & 512 != 0;
                                    } else {
                                        var1239 = true;
                                    }
                                } else {
                                    var1239 = false;
                                }
                            } else {
                                var1239 = false;
                            }
                        } else {
                            var1239 = false;
                        }
                    }
                    var var1249: Bool;
                    if (!var1239) {
                        var var1241: LevelMap;
                        if (var713._level == null) {
                            var1241 = null;
                        } else {
                            var1241 = var713._level.map;
                        }
                        var var1243: Int;
                        var1243 = cast(var32, Int);
                        var wid7: Int;
                        wid7 = var1241.wid;
                        var var1246: Int;
                        var1246 = var1146 + var57 * var1241.wid;
                        if (var1246 >= var1241.fastSpots.length) {
                            var1249 = false;
                        } else {
                            var fastSpots3: Array<SpotFlags>;
                            fastSpots3 = cast var1241.fastSpots;
                            var var1252: SpotFlags;
                            var1252 = var1241.fastSpots[var1246];
                            if (var1252 != null) {
                                var var1256: Int;
                                if (var1243 > 31) {
                                    var1256 = var1252.high;
                                } else {
                                    var1256 = var1252.low;
                                }
                                var1249 = var1256 & 1 << var1243 != 0;
                            } else {
                                var1249 = false;
                            }
                        }
                    } else {
                        var1249 = true;
                    }
                    if (!var1249) {
                        var1029 = false;
                        break;
                    }
                    var var1262: Int;
                    var1262 = var1028 - var1024;
                    var1028 = var1262;
                    if (var1262 < 0) {
                        var57 += var58;
                        var1028 += var1021;
                    }
                }
            }
            return var1029;
        }
        var var1266: Int = var756;
        var var1267: Int = var769;
        var var1268: Int = var778;
        var var1269: Int = var791;
        var var69: ((Int, Int) -> Bool);
        if (var712) {
            var69 = owner3.isPositionEmptyWithoutOneWay;
        } else {
            var69 = owner3.isPositionEmpty;
        }
        var var1274: Int;
        var var1276: Int;
        if (var69(var756, var769) && var69(var778, var791)) {
            var var1273: Int = var791 - var769;
            var1274 = var778 - var756;
            var1276 = (var1273 < 0 ? -var1273 : var1273);
        } else {
            return false;
        }
        var var1278: Int = (var1274 < 0 ? -var1274 : var1274);
        var var1279: Bool = var1276 > var1278;
        if (var1276 > var1278) {
            var1266 = var769;
            var1267 = var756;
            var1268 = var791;
            var1269 = var778;
        }
        if (var1268 < var1266) {
            var var1280: Int = var1266;
            var1266 = var1268;
            var1268 = var1280;
            var var1281: Int = var1267;
            var1267 = var1269;
            var1269 = var1281;
        }
        var var1282: Int = var1268 - var1266;
        var var1283: Int = var1269 - var1267;
        var var1287: Int = Math.floor((var1269 - var1267 < 0 ? -var1283 : var1283));
        var var1291: Int = Math.floor(var1282 / 2.0);
        var var1292: Int = var1267;
        var var1293: Int = (var1267 < var1269 ? 1 : -1);
        var var1294: Bool = true;
        if (var1279) {
            var var1297: Int = var1268 + 1;
            for (var1298 in var1266...var1297) {
                if (!var69(var1292, var1298)) {
                    var1294 = false;
                    break;
                }
                var var1301: Int;
                var1301 = var1291 - var1287;
                var1291 = var1301;
                if (var1301 < 0) {
                    var1292 += var1293;
                    var1291 += var1282;
                }
            }
        } else {
            var var1307: Int = var1268 + 1;
            for (var1308 in var1266...var1307) {
                if (!var69(var1308, var1292)) {
                    var1294 = false;
                    break;
                }
                var var1311: Int;
                var1311 = var1291 - var1287;
                var1291 = var1311;
                if (var1311 < 0) {
                    var1292 += var1293;
                    var1291 += var1282;
                }
            }
        }
        return var1294;
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
    }
}
