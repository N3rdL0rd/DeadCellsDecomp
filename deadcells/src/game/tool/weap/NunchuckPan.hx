// This file has been completely decompiled.
package tool.weap;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Platform;
import libs.Delayer;

enum __ClosureCtx_23003 {
    Ctx(arg0: ((Entity, Int, Null<Int>, ?Null<Bool>) -> Void), arg1: Entity, arg2: Int);
}

class NunchuckPan extends tool.Cooldown.Weapon {
    public var oneCrit: Bool;
    public var areaBis: Array<tool.Area>;
    public var areaBisMulthit: Array<tool.Area>;

    public function new(o: en.Hero, i: tool.InventItem) {
        this.areaBisMulthit = ([] : Array<tool.Area>);
        this.areaBis = ([] : Array<tool.Area>);
        this.oneCrit = false;
        super(o, i);
        var a1: tool.Area = new tool.Area(84.0, cast 48);
        a1.setRelativePos(this.owner, -36.0, 0.0);
        this.areaBis = [a1];
        var am1: tool.Area = new tool.Area(108.0, 55.199999999999996);
        am1.setRelativePos(this.owner, -18.0, -36.0);
        var am2: tool.Area = new tool.Area(72.0, 84.0);
        am2.setRelativePos(this.owner, -36.0, -12.0);
        var am3: tool.Area = new tool.Area(72.0, 84.0);
        am3.setRelativePos(this.owner, 48.0, -12.0);
        var am4: tool.Area = new tool.Area(48.0, null);
        am4.setRelativePos(this.owner, 48.0, -12.0);
        this.areaBisMulthit = [am1, am2, am3, am4];
    }

    public override function dynOnAttackAnim(s: tool.Weapon.WeaponSkill, cinf: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; }): Void {
        super.dynOnAttackAnim(s, cinf);
        if (cinf.fxId != null) {
            this.lastFx = this.owner._level.fx.playWeaponAnim(this.owner, cinf, super.get_curSkill().getCastSpeed(), null, null, null);
        }
    }

    public override function dynOnFxFrame(s: tool.Weapon.WeaponSkill, cinf: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; }): Void {
        if (!this.disableSounds && !this.customSoundManagement) {
            super.playReleaseSfx(null, null);
        }
    }

    public override function onExecute(): Bool {
        super.onExecute();
        if (super.isLastCycle()) {
            this.owner._level.viewport.bumpDir(this.owner.dir, 1.5);
        } else {
            this.owner._level.viewport.bumpDir(this.owner.dir, 0.8);
        }
        var owner2: en.Hero = this.owner;
        var var66: Float = cast(super.get_curSkillInf().props.bump, Float) * this.owner.dir;
        if (owner2.life > 0 && !owner2.destroyed) {
            var var69: Int = (var66 > 0.0 ? 1 : -1);
            var var77: Float = 0.5 + (owner2.dx + owner2.bdx + (var66 < 0.0 ? -var66 : var66)) * 5.0;
            var var79: Float;
            if (owner2.get_pf() == null) {
                var79 = 0.0;
            } else {
                var var83: Float;
                var83 = owner2.cx + owner2.xr;
                var var85: Int;
                if (var69 == -1) {
                    var85 = owner2.get_pf().left;
                } else {
                    var pf: Platform;
                    pf = owner2.get_pf();
                    var85 = pf.left + pf.wid - 1 + 1;
                }
                var var92: Float;
                var92 = var83 - var85;
                var79 = (var92 < 0.0 ? -var92 : var92);
            }
            if (var77 < var79) {
                owner2.bump(var66, 0.0, true);
            }
        }
        var anyHit: Bool = false;
        this.oneCrit = false;
        var owner3: en.Hero = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner3._team == null) {
            e = null;
        } else {
            var var97: tool.Team = owner3._team;
            e = var97.opponentsIterator.reset(var97);
        }
        while (e.hasNext()) {
            var e1: Entity;
            e1 = e.next();
            if (super.get_cycle() == 7) {
                var var108: Int = cast(super.get_curSkillInf().props.count, Int) + 1;
                for (i in 1...var108) {
                    var delayer2: Delayer;
                    delayer2 = this.owner._level.delayer;
                    var checkAreahit2: ((Entity, Int, Null<Int>, ?Null<Bool>) -> Void);
                    checkAreahit2 = this.checkAreahit;
                    var cycle: Int;
                    cycle = super.get_cycle();
                    var var112: String;
                    var112 = "nunchuck_atk" + i;
                    var var37: (Void -> Void);
                    var37 = () -> {
        var var2: ((Entity, Int, Null<Int>, ?Null<Bool>) -> Void) = checkAreahit2;
        var var3: Entity = e1;
        var var4: Int = cycle;
        var var6: Null<Int> = 3;
        var var7: Bool = true;
        var var8: hl.Ref<Bool> = new hl.Ref(var7);
        var2(var3, var4, var6, var7);
        return;
    };
                    var var113: Float;
                    var113 = i;
                    var curSkillInf: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; };
                    curSkillInf = super.get_curSkillInf();
                    var props2: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; };
                    props2 = curSkillInf.props;
                    delayer2.addF(var112, var37, var113 * cast(curSkillInf.props.tick, Float));
                }
            } else {
                if (super.get_cycle() == 8) {
                    this.owner._level.delayer.addF("nunchuck_atk1", (__anon_36233).bind(__ClosureCtx_23003.Ctx(this.checkAreahit, e1, super.get_cycle())), 2.0);
                    this.owner._level.delayer.addF("nunchuck_atk2", (__anon_36234).bind(__ClosureCtx_23003.Ctx(this.checkAreahit, e1, super.get_cycle())), 6.0);
                    this.owner._level.delayer.addF("nunchuck_atk3", (__anon_36235).bind(__ClosureCtx_23003.Ctx(this.checkAreahit, e1, super.get_cycle())), 11.0);
                    this.owner._level.delayer.addF("nunchuck_atk4", (__anon_36236).bind(__ClosureCtx_23003.Ctx(this.checkAreahit, e1, super.get_cycle())), 15.0);
                    this.owner._level.delayer.addF("nunchuck_atk5", (__anon_36237).bind(__ClosureCtx_23003.Ctx(this.checkAreahit, e1, super.get_cycle())), 18.0);
                    this.owner._level.delayer.addF("nunchuck_atk6", (__anon_36238).bind(__ClosureCtx_23003.Ctx(this.checkAreahit, e1, super.get_cycle())), 21.0);
                    this.owner._level.delayer.addF("nunchuck_atk7", (__anon_36239).bind(__ClosureCtx_23003.Ctx(this.checkAreahit, e1, super.get_cycle())), 25.0);
                } else {
                    var props3: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; };
                    props3 = super.get_curSkillInf().props;
                    if (props3.tick != null && cast(super.get_curSkillInf().props.tick, Float) > 0.0) {
                        this.owner._level.delayer.addF("nunchuck_delayedhit", (__anon_36240).bind(__ClosureCtx_23003.Ctx(this.checkAreahit, e1, super.get_cycle())), cast(super.get_curSkillInf().props.tick, Float));
                    }
                }
            }
            if (super.canHit(e1, null)) {
                this.hitFromWeapon(e1);
                anyHit = true;
            }
        }
        return anyHit;
    }

    public function checkAreahit(e: Entity, previousCycle: Int, multipleHitAreaIdx: Null<Int>, kickGrenades: Bool = false): Void {
        if (this.destroyed || this.owner == null || this.owner.destroyed || this.owner.isUnconscious() || pr.Game.ME.hasCinematic()) {
            return;
        }
        var area: tool.Area = null;
        if (multipleHitAreaIdx == null) {
            if (previousCycle == 1) {
                area = this.areaBis[0];
            }
        } else {
            area = this.areaBisMulthit[cast(multipleHitAreaIdx, Int)];
        }
        if (area == null) {
            return;
        }
        if (kickGrenades) {
            this.owner.tryToKickGrenades(area, this.item, 1.4 + Math.random() * 0.6000000000000001, this.owner.getRelevantTierFor(this.item), null, null);
        }
        var areaHits: Bool;
        if (e.life > 0 && !e.destroyed) {
            if (e.useRectHitbox) {
                if (area.isCircle) {
                    var var110: Float;
                    if (area.relativeTo == null) {
                        var110 = area.x;
                    } else {
                        var areaRelativeTo: Entity;
                        areaRelativeTo = area.relativeTo;
                        var110 = (areaRelativeTo.cx + areaRelativeTo.xr) * 24.0 + area.x * area.relativeTo.dir;
                    }
                    var var32: Bool;
                    if (var110 >= (e.cx + e.xr) * 24.0 - e.radius - area.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                        var var139: Float;
                        if (area.relativeTo == null) {
                            var139 = area.x;
                        } else {
                            var areaRelativeTo2: Entity;
                            areaRelativeTo2 = area.relativeTo;
                            var139 = (areaRelativeTo2.cx + areaRelativeTo2.xr) * 24.0 + area.x * area.relativeTo.dir;
                        }
                        var32 = var139 < (e.cx + e.xr) * 24.0 + e.radius + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                    } else {
                        var32 = false;
                    }
                    var var34: Bool;
                    if (var32) {
                        var var170: Float;
                        if (area.relativeTo == null) {
                            var170 = area.y;
                        } else {
                            if (area.relativeTo.affects[0].length > 0) {
                                var areaRelativeTo3: Entity;
                                areaRelativeTo3 = area.relativeTo;
                                var170 = (areaRelativeTo3.cy + areaRelativeTo3.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                            } else {
                                var areaRelativeTo4: Entity;
                                areaRelativeTo4 = area.relativeTo;
                                var170 = (areaRelativeTo4.cy + areaRelativeTo4.yr) * 24.0 - areaRelativeTo4.hei * 0.5 + area.y;
                            }
                        }
                        var34 = var170 >= (e.cy + e.yr) * 24.0 - e.hei * 0.5 - e.hei * 0.5 - area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                    } else {
                        var34 = false;
                    }
                    if (var34) {
                        var var230: Float;
                        if (area.relativeTo == null) {
                            var230 = area.y;
                        } else {
                            if (area.relativeTo.affects[0].length > 0) {
                                var areaRelativeTo5: Entity;
                                areaRelativeTo5 = area.relativeTo;
                                var230 = (areaRelativeTo5.cy + areaRelativeTo5.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                            } else {
                                var areaRelativeTo6: Entity;
                                areaRelativeTo6 = area.relativeTo;
                                var230 = (areaRelativeTo6.cy + areaRelativeTo6.yr) * 24.0 - areaRelativeTo6.hei * 0.5 + area.y;
                            }
                        }
                        areaHits = var230 < (e.cy + e.yr) * 24.0 - e.hei * 0.5 + e.hei * 0.5 + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                    } else {
                        areaHits = false;
                    }
                } else {
                    var var292: Float;
                    if (area.relativeTo == null) {
                        var292 = area.x;
                    } else {
                        var areaRelativeTo7: Entity;
                        areaRelativeTo7 = area.relativeTo;
                        var292 = (areaRelativeTo7.cx + areaRelativeTo7.xr) * 24.0 + area.x * area.relativeTo.dir;
                    }
                    var var343: Bool;
                    if (var292 >= (e.cx + e.xr) * 24.0 - e.radius - area.widPx * 0.5) {
                        var var318: Float;
                        if (area.relativeTo == null) {
                            var318 = area.x;
                        } else {
                            var areaRelativeTo8: Entity;
                            areaRelativeTo8 = area.relativeTo;
                            var318 = (areaRelativeTo8.cx + areaRelativeTo8.xr) * 24.0 + area.x * area.relativeTo.dir;
                        }
                        var343 = var318 < (e.cx + e.xr) * 24.0 + e.radius + area.widPx * 0.5;
                    } else {
                        var343 = false;
                    }
                    var var398: Bool;
                    if (var343) {
                        var var345: Float;
                        if (area.relativeTo == null) {
                            var345 = area.y;
                        } else {
                            if (area.relativeTo.affects[0].length > 0) {
                                var areaRelativeTo9: Entity;
                                areaRelativeTo9 = area.relativeTo;
                                var345 = (areaRelativeTo9.cy + areaRelativeTo9.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                            } else {
                                var areaRelativeTo10: Entity;
                                areaRelativeTo10 = area.relativeTo;
                                var345 = (areaRelativeTo10.cy + areaRelativeTo10.yr) * 24.0 - areaRelativeTo10.hei * 0.5 + area.y;
                            }
                        }
                        var398 = var345 >= (e.cy + e.yr) * 24.0 - e.hei * 0.5 - e.hei * 0.5 - area.heiPx * 0.5;
                    } else {
                        var398 = false;
                    }
                    if (var398) {
                        var var400: Float;
                        if (area.relativeTo == null) {
                            var400 = area.y;
                        } else {
                            if (area.relativeTo.affects[0].length > 0) {
                                var areaRelativeTo11: Entity;
                                areaRelativeTo11 = area.relativeTo;
                                var400 = (areaRelativeTo11.cy + areaRelativeTo11.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                            } else {
                                var areaRelativeTo12: Entity;
                                areaRelativeTo12 = area.relativeTo;
                                var400 = (areaRelativeTo12.cy + areaRelativeTo12.yr) * 24.0 - areaRelativeTo12.hei * 0.5 + area.y;
                            }
                        }
                        areaHits = var400 < (e.cy + e.yr) * 24.0 - e.hei * 0.5 + e.hei * 0.5 + area.heiPx * 0.5;
                    } else {
                        areaHits = false;
                    }
                }
            } else {
                if (area.isCircle) {
                    var var458: Float;
                    if (area.relativeTo == null) {
                        var458 = area.x;
                    } else {
                        var areaRelativeTo13: Entity;
                        areaRelativeTo13 = area.relativeTo;
                        var458 = (areaRelativeTo13.cx + areaRelativeTo13.xr) * 24.0 + area.x * area.relativeTo.dir;
                    }
                    var var474: Float;
                    if (area.relativeTo == null) {
                        var474 = area.y;
                    } else {
                        if (area.relativeTo.affects[0].length > 0) {
                            var areaRelativeTo14: Entity;
                            areaRelativeTo14 = area.relativeTo;
                            var474 = (areaRelativeTo14.cy + areaRelativeTo14.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                        } else {
                            var areaRelativeTo15: Entity;
                            areaRelativeTo15 = area.relativeTo;
                            var474 = (areaRelativeTo15.cy + areaRelativeTo15.yr) * 24.0 - areaRelativeTo15.hei * 0.5 + area.y;
                        }
                    }
                    var var516: Float;
                    var516 = (e.cx + e.xr) * 24.0;
                    var var526: Float;
                    var526 = (e.cy + e.yr) * 24.0 - e.hei * 0.5;
                    areaHits = (var458 - var516) * (var458 - var516) + (var474 - var526) * (var474 - var526) <= (area.widPx / 24.0 * 24.0 * 0.5 + e.radius) * (area.widPx / 24.0 * 24.0 * 0.5 + e.radius);
                } else {
                    var var554: Float;
                    if (area.relativeTo == null) {
                        var554 = area.x;
                    } else {
                        var areaRelativeTo16: Entity;
                        areaRelativeTo16 = area.relativeTo;
                        var554 = (areaRelativeTo16.cx + areaRelativeTo16.xr) * 24.0 + area.x * area.relativeTo.dir;
                    }
                    var var612: Bool;
                    if ((e.cx + e.xr) * 24.0 >= var554 - area.widPx * 0.5 - e.radius * 0.75) {
                        var var584: Float;
                        if (area.relativeTo == null) {
                            var584 = area.x;
                        } else {
                            var areaRelativeTo17: Entity;
                            areaRelativeTo17 = area.relativeTo;
                            var584 = (areaRelativeTo17.cx + areaRelativeTo17.xr) * 24.0 + area.x * area.relativeTo.dir;
                        }
                        var612 = (e.cx + e.xr) * 24.0 < var584 + area.widPx * 0.5 + e.radius * 0.75;
                    } else {
                        var612 = false;
                    }
                    var var670: Bool;
                    if (var612) {
                        var var615: Float;
                        if (area.relativeTo == null) {
                            var615 = area.y;
                        } else {
                            if (area.relativeTo.affects[0].length > 0) {
                                var areaRelativeTo18: Entity;
                                areaRelativeTo18 = area.relativeTo;
                                var615 = (areaRelativeTo18.cy + areaRelativeTo18.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                            } else {
                                var areaRelativeTo19: Entity;
                                areaRelativeTo19 = area.relativeTo;
                                var615 = (areaRelativeTo19.cy + areaRelativeTo19.yr) * 24.0 - areaRelativeTo19.hei * 0.5 + area.y;
                            }
                        }
                        var670 = (e.cy + e.yr) * 24.0 - e.hei * 0.5 >= var615 - area.heiPx * 0.5 - e.radius * 0.75;
                    } else {
                        var670 = false;
                    }
                    if (var670) {
                        var var673: Float;
                        if (area.relativeTo == null) {
                            var673 = area.y;
                        } else {
                            if (area.relativeTo.affects[0].length > 0) {
                                var areaRelativeTo20: Entity;
                                areaRelativeTo20 = area.relativeTo;
                                var673 = (areaRelativeTo20.cy + areaRelativeTo20.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                            } else {
                                var areaRelativeTo21: Entity;
                                areaRelativeTo21 = area.relativeTo;
                                var673 = (areaRelativeTo21.cy + areaRelativeTo21.yr) * 24.0 - areaRelativeTo21.hei * 0.5 + area.y;
                            }
                        }
                        areaHits = (e.cy + e.yr) * 24.0 - e.hei * 0.5 < var673 + area.heiPx * 0.5 + e.radius * 0.75;
                    } else {
                        areaHits = false;
                    }
                }
            }
        } else {
            areaHits = false;
        }
        super.setCycleLossCD();
        if (ui.Console.ME.flags.exists("area")) {
            this.owner._level.fx.debugArea(area, null);
        }
        var var740: Bool;
        if (!this.destroyed && e.life > 0 && !e.destroyed) {
            var owner2: en.Hero = this.owner;
            var740 = owner2.life > 0 && !owner2.destroyed;
        } else {
            var740 = false;
        }
        var var793: Bool;
        if (var740 && areaHits && e.canBeHit()) {
            var map2: LevelMap = this.owner._level.map;
            var eCx: Int = e.cx;
            var eCy: Int = e.cy;
            if (!(eCx < 0 || eCx >= map2.wid || eCy < 0 || eCy >= map2.hei || map2.collisions[eCx + eCy * map2.wid] & 1 != 0)) {
                var owner3: en.Hero;
                owner3 = this.owner;
                var var52: Bool;
                if (!Std.is(e, en.inter.Door) && !Std.is(e, en.active.EtheralDoorSocle)) {
                    var52 = false;
                } else {
                    var var46: LevelMap;
                    if (owner3._level == null) {
                        var46 = null;
                    } else {
                        var46 = owner3._level.map;
                    }
                    var eCx2: Int;
                    eCx2 = e.cx;
                    var eCy2: Int;
                    eCy2 = e.cy;
                    var52 = eCx2 < 0 || eCx2 >= var46.wid || eCy2 < 0 || eCy2 >= var46.hei || var46.collisions[eCx2 + eCy2 * var46.wid] & 1 != 0;
                }
                if (var52) {
                    var793 = owner3.sightCheckCase(e.cx - 1, e.cy, false, null) || owner3.sightCheckCase(e.cx + 1, e.cy, false, null);
                } else {
                    var var802: Int;
                    var802 = Std.int((owner3.cx + owner3.xr) * 24.0 / 24.0);
                    var var815: Int;
                    var815 = Std.int(((owner3.cy + owner3.yr) * 24.0 - owner3.hei * 0.5) / 24.0);
                    var var824: Int;
                    var824 = Std.int((e.cx + e.xr) * 24.0 / 24.0);
                    var var837: Int;
                    var837 = Std.int(((e.cy + e.yr) * 24.0 - e.hei * 0.5) / 24.0);
                    if (null != null) {
                        var var838: Int;
                        var838 = var802;
                        var var58: Int;
                        var58 = var815;
                        var var59: Int;
                        var59 = var824;
                        var var60: Int;
                        var60 = var837;
                        var var840: LevelMap;
                        if (owner3._level == null) {
                            var840 = null;
                        } else {
                            var840 = owner3._level.map;
                        }
                        var var54: LevelMap;
                        var var66: Bool;
                        if (var802 >= 0 && var802 < var840.wid && var815 >= 0 && var815 < var840.hei) {
                            if (var802 < 0 || var802 >= var840.wid || var815 < 0 || var815 >= var840.hei || var840.collisions[var802 + var815 * var840.wid] & 1 != 0 && var840.collisions[var802 + var815 * var840.wid] & 4 == 0) {
                                if (false) {
                                    if (owner3._level == null) {
                                        var54 = null;
                                    } else {
                                        var54 = owner3._level.map;
                                    }
                                    if (var802 >= 0 && var802 < var54.wid && var815 >= 0 && var815 < var54.hei) {
                                        if (var54.collisions[var802 + var815 * var54.wid] & 8 != 0) {
                                            if (var802 < 0 || var802 >= var54.wid || var815 + 1 < 0 || var815 + 1 >= var54.hei || var54.collisions[var802 + (var815 + 1) * var54.wid] & 1 != 0) {
                                                var66 = var802 >= 0 && var802 < var54.wid && var815 - 1 >= 0 && var815 - 1 < var54.hei && var54.collisions[var802 + (var815 - 1) * var54.wid] & 512 != 0;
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
                            if (false) {
                                if (owner3._level == null) {
                                    var54 = null;
                                } else {
                                    var54 = owner3._level.map;
                                }
                                if (var802 >= 0 && var802 < var54.wid && var815 >= 0 && var815 < var54.hei) {
                                    if (var54.collisions[var802 + var815 * var54.wid] & 8 != 0) {
                                        if (var802 < 0 || var802 >= var54.wid || var815 + 1 < 0 || var815 + 1 >= var54.hei || var54.collisions[var802 + (var815 + 1) * var54.wid] & 1 != 0) {
                                            var66 = var802 >= 0 && var802 < var54.wid && var815 - 1 >= 0 && var815 - 1 < var54.hei && var54.collisions[var802 + (var815 - 1) * var54.wid] & 512 != 0;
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
                            var var926: LevelMap;
                            if (owner3._level == null) {
                                var926 = null;
                            } else {
                                var926 = owner3._level.map;
                            }
                            var var928: Int;
                            var928 = cast(null, Int);
                            var var931: Int;
                            var931 = var802 + var815 * var926.wid;
                            if (var931 >= var926.fastSpots.length) {
                                var68 = false;
                            } else {
                                var var69: SpotFlags;
                                var69 = var926.fastSpots[var931];
                                if (var69 != null) {
                                    var var939: Int;
                                    if (var928 > 31) {
                                        var939 = var69.high;
                                    } else {
                                        var939 = var69.low;
                                    }
                                    var68 = var939 & 1 << var928 != 0;
                                } else {
                                    var68 = false;
                                }
                            }
                        } else {
                            var68 = true;
                        }
                        var var1055: Bool;
                        if (var68) {
                            var var945: LevelMap;
                            if (owner3._level == null) {
                                var945 = null;
                            } else {
                                var945 = owner3._level.map;
                            }
                            var var64: LevelMap;
                            var var70: Bool;
                            if (var824 >= 0 && var824 < var945.wid && var837 >= 0 && var837 < var945.hei) {
                                if (var824 < 0 || var824 >= var945.wid || var837 < 0 || var837 >= var945.hei || var945.collisions[var824 + var837 * var945.wid] & 1 != 0 && var945.collisions[var824 + var837 * var945.wid] & 4 == 0) {
                                    if (false) {
                                        if (owner3._level == null) {
                                            var64 = null;
                                        } else {
                                            var64 = owner3._level.map;
                                        }
                                        if (var824 >= 0 && var824 < var64.wid && var837 >= 0 && var837 < var64.hei) {
                                            if (var64.collisions[var824 + var837 * var64.wid] & 8 != 0) {
                                                if (var824 < 0 || var824 >= var64.wid || var837 + 1 < 0 || var837 + 1 >= var64.hei || var64.collisions[var824 + (var837 + 1) * var64.wid] & 1 != 0) {
                                                    var70 = var824 >= 0 && var824 < var64.wid && var837 - 1 >= 0 && var837 - 1 < var64.hei && var64.collisions[var824 + (var837 - 1) * var64.wid] & 512 != 0;
                                                } else {
                                                    var70 = true;
                                                }
                                            } else {
                                                var70 = false;
                                            }
                                        } else {
                                            var70 = false;
                                        }
                                    } else {
                                        var70 = false;
                                    }
                                } else {
                                    var70 = true;
                                }
                            } else {
                                if (false) {
                                    if (owner3._level == null) {
                                        var64 = null;
                                    } else {
                                        var64 = owner3._level.map;
                                    }
                                    if (var824 >= 0 && var824 < var64.wid && var837 >= 0 && var837 < var64.hei) {
                                        if (var64.collisions[var824 + var837 * var64.wid] & 8 != 0) {
                                            if (var824 < 0 || var824 >= var64.wid || var837 + 1 < 0 || var837 + 1 >= var64.hei || var64.collisions[var824 + (var837 + 1) * var64.wid] & 1 != 0) {
                                                var70 = var824 >= 0 && var824 < var64.wid && var837 - 1 >= 0 && var837 - 1 < var64.hei && var64.collisions[var824 + (var837 - 1) * var64.wid] & 512 != 0;
                                            } else {
                                                var70 = true;
                                            }
                                        } else {
                                            var70 = false;
                                        }
                                    } else {
                                        var70 = false;
                                    }
                                } else {
                                    var70 = false;
                                }
                            }
                            var var71: Bool;
                            if (!var70) {
                                var var1036: LevelMap;
                                if (owner3._level == null) {
                                    var1036 = null;
                                } else {
                                    var1036 = owner3._level.map;
                                }
                                var var1038: Int;
                                var1038 = cast(null, Int);
                                var var1041: Int;
                                var1041 = var824 + var837 * var1036.wid;
                                if (var1041 >= var1036.fastSpots.length) {
                                    var71 = false;
                                } else {
                                    var var1046: SpotFlags;
                                    var1046 = var1036.fastSpots[var1041];
                                    if (var1046 != null) {
                                        var var1050: Int;
                                        if (var1038 > 31) {
                                            var1050 = var1046.high;
                                        } else {
                                            var1050 = var1046.low;
                                        }
                                        var71 = var1050 & 1 << var1038 != 0;
                                    } else {
                                        var71 = false;
                                    }
                                }
                            } else {
                                var71 = true;
                            }
                            var1055 = !var71;
                        } else {
                            var1055 = true;
                        }
                        if (var1055) {
                            var793 = false;
                        } else {
                            var var1058: Int;
                            var1058 = var837 - var815;
                            var var1059: Int;
                            var1059 = var824 - var802;
                            var var1061: Int;
                            var1061 = (var1058 < 0 ? -var1058 : var1058);
                            var var1063: Int;
                            var1063 = (var1059 < 0 ? -var1059 : var1059);
                            var var1064: Bool;
                            var1064 = var1061 > var1063;
                            if (var1061 > var1063) {
                                var838 = var815;
                                var58 = var802;
                                var59 = var837;
                                var60 = var824;
                            }
                            if (var59 < var838) {
                                var var1065: Int;
                                var1065 = var838;
                                var838 = var59;
                                var59 = var1065;
                                var var1066: Int;
                                var1066 = var58;
                                var58 = var60;
                                var60 = var1066;
                            }
                            var var1067: Int;
                            var1067 = var59 - var838;
                            var var1068: Int;
                            var1068 = var60 - var58;
                            var var1070: Int;
                            var1070 = Math.floor((var60 - var58 < 0 ? -var1068 : var1068));
                            var var1074: Int;
                            var1074 = Math.floor(var1067 / 2.0);
                            var var75: Int;
                            var75 = var58;
                            var var76: Int;
                            var76 = (var58 < var60 ? 1 : -1);
                            var var1075: Bool;
                            var1075 = true;
                            if (var1064) {
                                var var78: Int;
                                var78 = var59 + 1;
                                for (var1076 in var838...var78) {
                                    var var1078: LevelMap;
                                    if (owner3._level == null) {
                                        var1078 = null;
                                    } else {
                                        var1078 = owner3._level.map;
                                    }
                                    var var1111: LevelMap;
                                    var var1117: Array<Int>;
                                    var var1118: Int;
                                    var var1120: Int;
                                    var var1122: Int;
                                    var var84: Bool;
                                    if (var75 >= 0 && var75 < var1078.wid && var1076 >= 0 && var1076 < var1078.hei) {
                                        var var1097: Bool;
                                        if (var75 >= 0 && var75 < var1078.wid && var1076 >= 0 && var1076 < var1078.hei) {
                                            var wid2: Int;
                                            wid2 = var1078.wid;
                                            var1097 = var1078.collisions[var75 + var1076 * var1078.wid] & 1 != 0;
                                        } else {
                                            var1097 = true;
                                        }
                                        if (var1097) {
                                            var wid3: Int;
                                            wid3 = var1078.wid;
                                            if (var1078.collisions[var75 + var1076 * var1078.wid] & 4 == 0) {
                                                if (false) {
                                                    if (owner3._level == null) {
                                                        var1111 = null;
                                                    } else {
                                                        var1111 = owner3._level.map;
                                                    }
                                                    if (var75 >= 0 && var75 < var1111.wid && var1076 >= 0 && var1076 < var1111.hei) {
                                                        var1117 = var1111.collisions;
                                                        var1118 = var1111.wid;
                                                        var1120 = var75 + var1076 * var1118;
                                                        var1122 = var1117[var1120];
                                                        if (var1122 & 8 != 0) {
                                                            if (var75 < 0 || var75 >= var1111.wid || var1076 + 1 < 0 || var1076 + 1 >= var1111.hei || var1111.collisions[var75 + (var1076 + 1) * var1111.wid] & 1 != 0) {
                                                                var84 = var75 >= 0 && var75 < var1111.wid && var1076 - 1 >= 0 && var1076 - 1 < var1111.hei && var1111.collisions[var75 + (var1076 - 1) * var1111.wid] & 512 != 0;
                                                            } else {
                                                                var84 = true;
                                                            }
                                                        } else {
                                                            var84 = false;
                                                        }
                                                    } else {
                                                        var84 = false;
                                                    }
                                                } else {
                                                    var84 = false;
                                                }
                                            } else {
                                                var84 = true;
                                            }
                                        } else {
                                            var84 = true;
                                        }
                                    } else {
                                        if (false) {
                                            if (owner3._level == null) {
                                                var1111 = null;
                                            } else {
                                                var1111 = owner3._level.map;
                                            }
                                            if (var75 >= 0 && var75 < var1111.wid && var1076 >= 0 && var1076 < var1111.hei) {
                                                var1117 = var1111.collisions;
                                                var1118 = var1111.wid;
                                                var1120 = var75 + var1076 * var1118;
                                                var1122 = var1117[var1120];
                                                if (var1122 & 8 != 0) {
                                                    if (var75 < 0 || var75 >= var1111.wid || var1076 + 1 < 0 || var1076 + 1 >= var1111.hei || var1111.collisions[var75 + (var1076 + 1) * var1111.wid] & 1 != 0) {
                                                        var84 = var75 >= 0 && var75 < var1111.wid && var1076 - 1 >= 0 && var1076 - 1 < var1111.hei && var1111.collisions[var75 + (var1076 - 1) * var1111.wid] & 512 != 0;
                                                    } else {
                                                        var84 = true;
                                                    }
                                                } else {
                                                    var84 = false;
                                                }
                                            } else {
                                                var84 = false;
                                            }
                                        } else {
                                            var84 = false;
                                        }
                                    }
                                    var var86: Bool;
                                    if (!var84) {
                                        var var1165: LevelMap;
                                        if (owner3._level == null) {
                                            var1165 = null;
                                        } else {
                                            var1165 = owner3._level.map;
                                        }
                                        var var1167: Int;
                                        var1167 = cast(null, Int);
                                        var wid4: Int;
                                        wid4 = var1165.wid;
                                        var var1170: Int;
                                        var1170 = var75 + var1076 * var1165.wid;
                                        if (var1170 >= var1165.fastSpots.length) {
                                            var86 = false;
                                        } else {
                                            var fastSpots2: Array<SpotFlags>;
                                            fastSpots2 = cast var1165.fastSpots;
                                            var var1175: SpotFlags;
                                            var1175 = var1165.fastSpots[var1170];
                                            if (var1175 != null) {
                                                var var1179: Int;
                                                if (var1167 > 31) {
                                                    var1179 = var1175.high;
                                                } else {
                                                    var1179 = var1175.low;
                                                }
                                                var86 = var1179 & 1 << var1167 != 0;
                                            } else {
                                                var86 = false;
                                            }
                                        }
                                    } else {
                                        var86 = true;
                                    }
                                    if (!var86) {
                                        var1075 = false;
                                        break;
                                    }
                                    var var1185: Int;
                                    var1185 = var1074 - var1070;
                                    var1074 = var1185;
                                    if (var1185 < 0) {
                                        var75 += var76;
                                        var1074 += var1067;
                                    }
                                }
                            } else {
                                var var1191: Int;
                                var1191 = var59 + 1;
                                for (var1192 in var838...var1191) {
                                    var var1194: LevelMap;
                                    if (owner3._level == null) {
                                        var1194 = null;
                                    } else {
                                        var1194 = owner3._level.map;
                                    }
                                    var var1230: LevelMap;
                                    var var1236: Array<Int>;
                                    var var1237: Int;
                                    var var1239: Int;
                                    var var1241: Int;
                                    var var1285: Bool;
                                    if (var1192 >= 0 && var1192 < var1194.wid && var75 >= 0 && var75 < var1194.hei) {
                                        var var1216: Bool;
                                        if (var1192 >= 0 && var1192 < var1194.wid && var75 >= 0 && var75 < var1194.hei) {
                                            var wid5: Int;
                                            wid5 = var1194.wid;
                                            var1216 = var1194.collisions[var1192 + var75 * var1194.wid] & 1 != 0;
                                        } else {
                                            var1216 = true;
                                        }
                                        if (var1216) {
                                            var wid6: Int;
                                            wid6 = var1194.wid;
                                            if (var1194.collisions[var1192 + var75 * var1194.wid] & 4 == 0) {
                                                if (false) {
                                                    if (owner3._level == null) {
                                                        var1230 = null;
                                                    } else {
                                                        var1230 = owner3._level.map;
                                                    }
                                                    if (var1192 >= 0 && var1192 < var1230.wid && var75 >= 0 && var75 < var1230.hei) {
                                                        var1236 = var1230.collisions;
                                                        var1237 = var1230.wid;
                                                        var1239 = var1192 + var75 * var1237;
                                                        var1241 = var1236[var1239];
                                                        if (var1241 & 8 != 0) {
                                                            if (var1192 < 0 || var1192 >= var1230.wid || var75 + 1 < 0 || var75 + 1 >= var1230.hei || var1230.collisions[var1192 + (var75 + 1) * var1230.wid] & 1 != 0) {
                                                                var1285 = var1192 >= 0 && var1192 < var1230.wid && var75 - 1 >= 0 && var75 - 1 < var1230.hei && var1230.collisions[var1192 + (var75 - 1) * var1230.wid] & 512 != 0;
                                                            } else {
                                                                var1285 = true;
                                                            }
                                                        } else {
                                                            var1285 = false;
                                                        }
                                                    } else {
                                                        var1285 = false;
                                                    }
                                                } else {
                                                    var1285 = false;
                                                }
                                            } else {
                                                var1285 = true;
                                            }
                                        } else {
                                            var1285 = true;
                                        }
                                    } else {
                                        if (false) {
                                            if (owner3._level == null) {
                                                var1230 = null;
                                            } else {
                                                var1230 = owner3._level.map;
                                            }
                                            if (var1192 >= 0 && var1192 < var1230.wid && var75 >= 0 && var75 < var1230.hei) {
                                                var1236 = var1230.collisions;
                                                var1237 = var1230.wid;
                                                var1239 = var1192 + var75 * var1237;
                                                var1241 = var1236[var1239];
                                                if (var1241 & 8 != 0) {
                                                    if (var1192 < 0 || var1192 >= var1230.wid || var75 + 1 < 0 || var75 + 1 >= var1230.hei || var1230.collisions[var1192 + (var75 + 1) * var1230.wid] & 1 != 0) {
                                                        var1285 = var1192 >= 0 && var1192 < var1230.wid && var75 - 1 >= 0 && var75 - 1 < var1230.hei && var1230.collisions[var1192 + (var75 - 1) * var1230.wid] & 512 != 0;
                                                    } else {
                                                        var1285 = true;
                                                    }
                                                } else {
                                                    var1285 = false;
                                                }
                                            } else {
                                                var1285 = false;
                                            }
                                        } else {
                                            var1285 = false;
                                        }
                                    }
                                    var var1295: Bool;
                                    if (!var1285) {
                                        var var1287: LevelMap;
                                        if (owner3._level == null) {
                                            var1287 = null;
                                        } else {
                                            var1287 = owner3._level.map;
                                        }
                                        var var1289: Int;
                                        var1289 = cast(null, Int);
                                        var wid7: Int;
                                        wid7 = var1287.wid;
                                        var var1292: Int;
                                        var1292 = var1192 + var75 * var1287.wid;
                                        if (var1292 >= var1287.fastSpots.length) {
                                            var1295 = false;
                                        } else {
                                            var fastSpots3: Array<SpotFlags>;
                                            fastSpots3 = cast var1287.fastSpots;
                                            var var1298: SpotFlags;
                                            var1298 = var1287.fastSpots[var1292];
                                            if (var1298 != null) {
                                                var var1302: Int;
                                                if (var1289 > 31) {
                                                    var1302 = var1298.high;
                                                } else {
                                                    var1302 = var1298.low;
                                                }
                                                var1295 = var1302 & 1 << var1289 != 0;
                                            } else {
                                                var1295 = false;
                                            }
                                        }
                                    } else {
                                        var1295 = true;
                                    }
                                    if (!var1295) {
                                        var1075 = false;
                                        break;
                                    }
                                    var var1308: Int;
                                    var1308 = var1074 - var1070;
                                    var1074 = var1308;
                                    if (var1308 < 0) {
                                        var75 += var76;
                                        var1074 += var1067;
                                    }
                                }
                            }
                            var793 = var1075;
                        }
                    } else {
                        var var1312: Int;
                        var1312 = var802;
                        var var1313: Int;
                        var1313 = var815;
                        var var1314: Int;
                        var1314 = var824;
                        var var1315: Int;
                        var1315 = var837;
                        var var87: ((Int, Int) -> Bool);
                        if (false) {
                            var87 = owner3.isPositionEmptyWithoutOneWay;
                        } else {
                            var87 = owner3.isPositionEmpty;
                        }
                        if (var87(var802, var815) && var87(var824, var837)) {
                            var var1319: Int;
                            var1319 = var837 - var815;
                            var var1320: Int;
                            var1320 = var824 - var802;
                            var var1322: Int;
                            var1322 = (var1319 < 0 ? -var1319 : var1319);
                            var var1324: Int;
                            var1324 = (var1320 < 0 ? -var1320 : var1320);
                            var var1325: Bool;
                            var1325 = var1322 > var1324;
                            if (var1322 > var1324) {
                                var1312 = var815;
                                var1313 = var802;
                                var1314 = var837;
                                var1315 = var824;
                            }
                            if (var1314 < var1312) {
                                var var1326: Int;
                                var1326 = var1312;
                                var1312 = var1314;
                                var1314 = var1326;
                                var var1327: Int;
                                var1327 = var1313;
                                var1313 = var1315;
                                var1315 = var1327;
                            }
                            var var1328: Int;
                            var1328 = var1314 - var1312;
                            var var1329: Int;
                            var1329 = var1315 - var1313;
                            var var1333: Int;
                            var1333 = Math.floor((var1315 - var1313 < 0 ? -var1329 : var1329));
                            var var1337: Int;
                            var1337 = Math.floor(var1328 / 2.0);
                            var var1338: Int;
                            var1338 = var1313;
                            var var1339: Int;
                            var1339 = (var1313 < var1315 ? 1 : -1);
                            var var1340: Bool;
                            var1340 = true;
                            if (var1325) {
                                var var1343: Int;
                                var1343 = var1314 + 1;
                                for (var1344 in var1312...var1343) {
                                    var var1345: Bool;
                                    var1345 = var87(var1338, var1344);
                                    if (!var1345) {
                                        var1340 = false;
                                        break;
                                    }
                                    var var1347: Int;
                                    var1347 = var1337 - var1333;
                                    var1337 = var1347;
                                    if (var1347 < 0) {
                                        var1338 += var1339;
                                        var1337 += var1328;
                                    }
                                }
                            } else {
                                var var1353: Int;
                                var1353 = var1314 + 1;
                                for (var1354 in var1312...var1353) {
                                    var var1355: Bool;
                                    var1355 = var87(var1354, var1338);
                                    if (!var1355) {
                                        var1340 = false;
                                        break;
                                    }
                                    var var1357: Int;
                                    var1357 = var1337 - var1333;
                                    var1337 = var1357;
                                    if (var1357 < 0) {
                                        var1338 += var1339;
                                        var1337 += var1328;
                                    }
                                }
                            }
                            var793 = var1340;
                        } else {
                            var793 = false;
                        }
                    }
                }
            } else {
                var793 = true;
            }
        } else {
            var793 = false;
        }
        if (var793) {
            this.hitFromWeapon(e, previousCycle);
        }
    }

    public override function dispose(): Void {
        this.removeDelayedhit();
        super.dispose();
    }

    public override function interrupt(): Void {
        super.interrupt();
        this.removeDelayedhit();
    }

    public function removeDelayedhit(): Void {
        if (this.owner != null && this.owner._level != null && this.owner._level.delayer != null && this.owner._level.delayer.delays != null) {
            for (i in 0...8) {
                if (this.owner._level.delayer.hasId("nunchuck_atk" + i)) {
                    this.owner._level.delayer.cancelById("nunchuck_atk" + i);
                }
            }
            if (this.owner._level.delayer.hasId("nunchuck_delayedhit")) {
                this.owner._level.delayer.cancelById("nunchuck_delayedhit");
            }
        }
    }

    public override function hitFromWeapon(e: Entity, _cycle: Int = -1): Void {
        super.hitFromWeapon(e, _cycle);
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        atk.setTag(2, Std.is(e, en.Mob) && !this.owner.isBehind(e) && (cast e : en.Mob).canBeBackStabbed());
        tool.atk.AttackUtils.hit(atk, e);
        if (atk.isSuccess() && Std.is(e, en.Mob)) {
            if (super.get_cycle() != 7 && super.get_cycle() != 8) {
                if (super.isLastCycle()) {
                    var item2: tool.InventItem;
                    item2 = this.item;
                    if (item2._itemData == null) {
                        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                        dataItem = Data.item;
                        var kind2: tool.InventItemKind;
                        kind2 = item2.kind;
                        var var24: String;
                        switch (kind2) {
                            case Weapon(enumParam85):
                                var24 = enumParam85;
                            case Active(enumParam86):
                                var24 = enumParam86;
                            case Talisman(enumParam87):
                                var24 = enumParam87;
                            case BagItem(enumParam88):
                                var24 = enumParam88;
                            case __D_Passive:
                                var24 = null;
                            case Consumable(enumParam89):
                                var24 = enumParam89;
                            case PreciousLoot(enumParam90):
                                var24 = enumParam90;
                            case Meta(enumParam91):
                                var24 = enumParam91;
                            case Perk(enumParam92):
                                var24 = enumParam92;
                            case Skin(enumParam93):
                                var24 = enumParam93;
                            case Head(enumParam94):
                                var24 = enumParam94;
                            case Aspect(enumParam95):
                                var24 = enumParam95;
                            case BossRushStatueUnlock(enumParam96):
                                var24 = enumParam96;
                        }
                        item2._itemData = dataItem.byId.get(var24);
                    }
                    var var27: Float;
                    var27 = Const.scaleHeroValueToTier(item2._itemData.props.power2, this.owner.getRelevantTierFor(this.item));
                    var27 *= 1.0 + this.item.getDamageBonus();
                    e.setAffectS(105, 0.66, var27, null);
                    e.bump(cast(super.get_curSkillInf().props.bump2, Float) * this.owner.dir, -0.37, null);
                }
            } else {
                e.setAffectS(8, 0.1);
            }
        }
        this.oneCrit = this.oneCrit || atk.hasTag(2);
        if (_cycle != -1) {
            super.set_cycle(_cycle + 1);
        }
    }

    public static function __anon_36233(f: __ClosureCtx_23003): Void {
        (switch (f) { case __ClosureCtx_23003.Ctx(__param, _, _): __param; })((switch (f) { case __ClosureCtx_23003.Ctx(_, __param, _): __param; }), (switch (f) { case __ClosureCtx_23003.Ctx(_, _, __param): __param; }), 0);
    }

    public static function __anon_36234(f: __ClosureCtx_23003): Void {
        (switch (f) { case __ClosureCtx_23003.Ctx(__param, _, _): __param; })((switch (f) { case __ClosureCtx_23003.Ctx(_, __param, _): __param; }), (switch (f) { case __ClosureCtx_23003.Ctx(_, _, __param): __param; }), 1);
    }

    public static function __anon_36235(f: __ClosureCtx_23003): Void {
        (switch (f) { case __ClosureCtx_23003.Ctx(__param, _, _): __param; })((switch (f) { case __ClosureCtx_23003.Ctx(_, __param, _): __param; }), (switch (f) { case __ClosureCtx_23003.Ctx(_, _, __param): __param; }), 2);
    }

    public static function __anon_36236(f: __ClosureCtx_23003): Void {
        (switch (f) { case __ClosureCtx_23003.Ctx(__param, _, _): __param; })((switch (f) { case __ClosureCtx_23003.Ctx(_, __param, _): __param; }), (switch (f) { case __ClosureCtx_23003.Ctx(_, _, __param): __param; }), 0);
    }

    public static function __anon_36237(f: __ClosureCtx_23003): Void {
        (switch (f) { case __ClosureCtx_23003.Ctx(__param, _, _): __param; })((switch (f) { case __ClosureCtx_23003.Ctx(_, __param, _): __param; }), (switch (f) { case __ClosureCtx_23003.Ctx(_, _, __param): __param; }), 1);
    }

    public static function __anon_36238(f: __ClosureCtx_23003): Void {
        (switch (f) { case __ClosureCtx_23003.Ctx(__param, _, _): __param; })((switch (f) { case __ClosureCtx_23003.Ctx(_, __param, _): __param; }), (switch (f) { case __ClosureCtx_23003.Ctx(_, _, __param): __param; }), 2);
    }

    public static function __anon_36239(f: __ClosureCtx_23003): Void {
        (switch (f) { case __ClosureCtx_23003.Ctx(__param, _, _): __param; })((switch (f) { case __ClosureCtx_23003.Ctx(_, __param, _): __param; }), (switch (f) { case __ClosureCtx_23003.Ctx(_, _, __param): __param; }), 0);
    }

    public static function __anon_36240(f: __ClosureCtx_23003): Void {
        (switch (f) { case __ClosureCtx_23003.Ctx(__param, _, _): __param; })((switch (f) { case __ClosureCtx_23003.Ctx(_, __param, _): __param; }), (switch (f) { case __ClosureCtx_23003.Ctx(_, _, __param): __param; }), null);
    }
}
