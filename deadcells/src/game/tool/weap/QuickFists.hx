// This file has been completely decompiled.
package tool.weap;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Platform;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.AnimInstance;
class QuickFists extends tool.Cooldown.Weapon {
    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
    }

    public override function dynOnFxFrame(s: tool.Weapon.WeaponSkill, cinf: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; }): Void {
        super.dynOnFxFrame(s, cinf);
        var p: HSprite = this.owner._level.fx.playWeaponAnim(this.owner, cinf, super.get_curSkill().getCastSpeed(), null, null, null);
        var cycle: Int = super.get_cycle();
        switch (cycle) {
            case 0:
                p.posChanged = true;
                p.x += 16.0;
            case 1:
                p.posChanged = true;
                p.x += 19.0;
        }
    }

    public override function dynOnAttackAnim(s: tool.Weapon.WeaponSkill, cinf: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; }): Void {
        if (cinf.animId != null) {
            var cinfAnimId: String = cinf.animId;
            var a: AnimManager;
            if (cinfAnimId == null) {
                a = this.owner.spr.get_anim().play(cinf.animId, null, null);
            } else {
                a = switch (cinfAnimId) {
                    case "atkPunchA": this.owner.spr.get_anim().playCustomSequence(cinf.animId, 0, 7, null);
                    case "atkPunchB": this.owner.spr.get_anim().playCustomSequence(cinf.animId, 0, 5, null);
                    default: this.owner.spr.get_anim().play(cinf.animId, null, null);
                }
            }
            var stopOnLastFrame2: AnimManager = a.stopOnLastFrame();
            if (!stopOnLastFrame2.destroyed && stopOnLastFrame2.stack.length > 0) {
                var var19: AnimInstance;
                var19 = stopOnLastFrame2.stack[stopOnLastFrame2.stack.length - 1];
                var19.speed = (cinf.animSpd != null ? cast(cinf.animSpd, Float) : 1.0);
            }
        }
    }

    public override function onExecute(): Bool {
        super.onExecute();
        var e: tool.Team.TeamIterator;
        if (super.get_cycle() <= 1) {
            var cinf: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; } = super.get_curSkillInf();
            var cachedCurSkill: tool.Weapon.WeaponSkill = super.get_curSkill();
            this.owner.delayer.addS(null, () -> {
        var fx2: Fx = this.owner._level.fx;
        var owner2: en.Hero = this.owner;
        var castSpeed: Float = cachedCurSkill.getCastSpeed();
        var e: HSprite = fx2.playWeaponAnim(owner2, cinf, castSpeed, null, null, null);
        e.alpha = 0.5;
        var var31: Float = e.x + 10 + Std.random(4) * (Std.random(2) * 2 - 1);
        e.posChanged = true;
        e.x = var31;
        var eY: Float = e.y;
        var var36: Int = 4 + Std.random(3);
        e.posChanged = true;
        e.y = eY - var36;
        return;
    }, 0.03);
            this.owner.delayer.addS(null, () -> {
        var fx2: Fx = this.owner._level.fx;
        var owner2: en.Hero = this.owner;
        var castSpeed: Float = cachedCurSkill.getCastSpeed();
        var e: HSprite = fx2.playWeaponAnim(owner2, cinf, castSpeed, null, null, null);
        e.alpha = 0.25;
        var var31: Float = e.x + 5 + Std.random(4) * (Std.random(2) * 2 - 1);
        e.posChanged = true;
        e.x = var31;
        var eY: Float = e.y;
        var var36: Int = 4 + Std.random(3);
        e.posChanged = true;
        e.y = eY + var36;
        return;
    }, 0.06);
        }
        this.owner._level.viewport.bumpDir(this.owner.dir, 0.3);
        var props2: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; } = super.get_curSkillInf().props;
        if (props2.bump != null) {
            var owner3: en.Hero = this.owner;
            var ownerDir: Int = this.owner.dir;
            var propsBump: Float = cast(super.get_curSkillInf().props.bump, Float);
            var var55: Float = ownerDir * propsBump * (super.isLastCycle() ? 0.8 : 1.0);
            if (owner3.life > 0 && !owner3.destroyed) {
                var var59: Int;
                var59 = (var55 > 0.0 ? 1 : -1);
                var var67: Float;
                var67 = 0.5 + (owner3.dx + owner3.bdx + (var55 < 0.0 ? -var55 : var55)) * 5.0;
                var var69: Float;
                if (owner3.get_pf() == null) {
                    var69 = 0.0;
                } else {
                    var var73: Float;
                    var73 = owner3.cx + owner3.xr;
                    var var75: Int;
                    if (var59 == -1) {
                        var75 = owner3.get_pf().left;
                    } else {
                        var pf: Platform;
                        pf = owner3.get_pf();
                        var75 = pf.left + pf.wid - 1 + 1;
                    }
                    var var82: Float;
                    var82 = var73 - var75;
                    var69 = (var82 < 0.0 ? -var82 : var82);
                }
                if (var67 < var69) {
                    owner3.bump(var55, 0.0, true);
                }
            }
        }
        var anyHit: Bool = false;
        var owner4: en.Hero = this.owner;
        if (owner4._team == null) {
            e = null;
        } else {
            var var87: tool.Team = owner4._team;
            e = var87.opponentsIterator.reset(var87);
        }
        while (e.hasNext()) {
            var e1: Entity;
            e1 = e.next();
            if (super.canHit(e1, null)) {
                this.hitFromWeapon(e1);
                anyHit = true;
            }
        }
        return anyHit;
    }

    public override function hitFromWeapon(e: Entity, _cycle: Int = -1): Void {
        super.hitFromWeapon(e, _cycle);
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        var var22: Bool;
        if (super.get_curSkillInf().canCrit) {
            var lifeRatio: Float = e.getLifeRatio();
            var22 = cast(this.itemInf.props.prct, Float) >= lifeRatio;
        } else {
            var22 = false;
        }
        atk.setTag(2, var22);
        tool.atk.AttackUtils.hit(atk, e);
        if (this.item.hasAffix("OmaeWaMou") && atk.isSuccess() && e.life <= 0) {
            this.explode(e);
        }
        if (atk.isSuccess() && super.isLastCycle() && super.get_curSkillInf().props.bump != null) {
            var ownerDir: Int = this.owner.dir;
            var propsBump: Float = cast(super.get_curSkillInf().props.bump, Float);
            e.bump(ownerDir * propsBump, 0.0, null);
        }
    }

    public function explode(e: Entity): Void {
        var affInf: { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; } = Data.affix.byId.get("OmaeWaMou");
        var range: Null<Float> = affInf.props.radius;
        this.owner._level.fx.minorDeflagration((e.cx + e.xr) * 24.0, (e.cy + e.yr) * 24.0 - e.hei * 0.5, cast(range, Float) * 24.0, 16777215, 0.5);
        this.owner._level.viewport.shakeS(0.6, 0.6, 0.2);
        this.owner._level.fx.dispShockWave((e.cx + e.xr) * 24.0, (e.cy + e.yr) * 24.0 - e.hei * 0.5, 1.0, null, null);
        var entitiesToHit: Array<Entity> = ([] : Array<Entity>);
        var typeof2: Type.ValueType;
        var var256: Float;
        var canHitEntity: ((Entity) -> Bool) = (this_) -> {
        var var5: Float;
        var var68: Float;
        var var74: Float;
        var var87: Float;
        var var25: Bool;
        var var22: LevelMap;
        var sightCheck: Bool;
        var var166: Int;
        var var35: Int;
        var var36: Int;
        var var37: Int;
        var var168: LevelMap;
        var var28: LevelMap;
        var var43: Bool;
        var var254: LevelMap;
        var var256: Int;
        var var259: Int;
        var typeof2: Bool;
        var var47: SpotFlags;
        var var264: Int;
        var var270: LevelMap;
        var var41: LevelMap;
        var var50: Bool;
        var var361: LevelMap;
        var var363: Int;
        var var366: Int;
        var var51: Bool;
        var var371: SpotFlags;
        var var375: Int;
        var var380: Bool;
        var var383: Int;
        var var384: Int;
        var var386: Int;
        var var388: Int;
        var var389: Bool;
        var var390: Int;
        var var391: Int;
        var var392: Int;
        var var393: Int;
        var var395: Int;
        var var399: Int;
        var var55: Int;
        var var56: Int;
        var var400: Bool;
        var var58: Int;
        var var403: LevelMap;
        var wid2: Int;
        var var422: Bool;
        var wid3: Int;
        var var436: LevelMap;
        var var64: Bool;
        var var490: LevelMap;
        var var492: Int;
        var wid4: Int;
        var var495: Int;
        var var66: Bool;
        var var500: SpotFlags;
        var var504: Int;
        var var510: Int;
        var var516: Int;
        var var519: LevelMap;
        var wid5: Int;
        var var541: Bool;
        var wid6: Int;
        var var555: LevelMap;
        var var610: Bool;
        var var612: LevelMap;
        var var614: Int;
        var wid7: Int;
        var var617: Int;
        var var620: Bool;
        var var623: SpotFlags;
        var var627: Int;
        var var633: Int;
        var var637: Int;
        var var638: Int;
        var var639: Int;
        var var640: Int;
        var isPositionEmptyWithoutOneWay2: ((Int, Int) -> Bool);
        var var644: Int;
        var var645: Int;
        var var647: Int;
        var var649: Int;
        var var650: Bool;
        var var651: Int;
        var var652: Int;
        var var653: Int;
        var var654: Int;
        var var658: Int;
        var var662: Int;
        var var663: Int;
        var var664: Int;
        var var665: Bool;
        var var668: Int;
        var var672: Int;
        var var678: Int;
        var var682: Int;
        var owner2: en.Hero = this.owner;
        if (this_ == null) {
            var5 = 99999.0;
        } else {
            if (this_ == null) {
                var68 = 99999.0;
            } else {
                var74 = owner2.cx + owner2.xr - (this_.cx + this_.xr);
                var87 = owner2.cy + owner2.yr - 0.020833333333333332 * owner2.hei - (this_.cy + this_.yr - 0.020833333333333332 * this_.hei);
                var68 = var74 * var74 + var87 * var87;
            }
            var5 = Math.sqrt(var68);
        }
        var closeEnough: Bool = var5 <= cast(range, Float);
        var canHit: Bool = this_.canBeHitBy(this.owner);
        var owner3: en.Hero = this.owner;
        if (!Std.is(this_, en.inter.Door) && !Std.is(this_, en.active.EtheralDoorSocle)) {
            var25 = false;
        } else {
            if (owner3._level == null) {
                var22 = null;
            } else {
                var22 = owner3._level.map;
            }
            var this_Cx: Int = this_.cx;
            var this_Cy: Int = this_.cy;
            var25 = this_Cx < 0 || this_Cx >= var22.wid || this_Cy < 0 || this_Cy >= var22.hei || var22.collisions[this_Cx + this_Cy * var22.wid] & 1 != 0;
        }
        if (var25) {
            sightCheck = owner3.sightCheckCase(this_.cx - 1, this_.cy, false, null) || owner3.sightCheckCase(this_.cx + 1, this_.cy, false, null);
        } else {
            var var130: Int = Std.int((owner3.cx + owner3.xr) * 24.0 / 24.0);
            var var143: Int = Std.int(((owner3.cy + owner3.yr) * 24.0 - owner3.hei * 0.5) / 24.0);
            var var152: Int = Std.int((this_.cx + this_.xr) * 24.0 / 24.0);
            var var165: Int = Std.int(((this_.cy + this_.yr) * 24.0 - this_.hei * 0.5) / 24.0);
            if (null != null) {
                var166 = var130;
                var35 = var143;
                var36 = var152;
                var37 = var165;
                if (owner3._level == null) {
                    var168 = null;
                } else {
                    var168 = owner3._level.map;
                }
                if (var130 >= 0 && var130 < var168.wid && var143 >= 0 && var143 < var168.hei) {
                    if (var130 < 0 || var130 >= var168.wid || var143 < 0 || var143 >= var168.hei || var168.collisions[var130 + var143 * var168.wid] & 1 != 0 && var168.collisions[var130 + var143 * var168.wid] & 4 == 0) {
                        if (owner3._level == null) {
                            var28 = null;
                        } else {
                            var28 = owner3._level.map;
                        }
                        if (var130 >= 0 && var130 < var28.wid && var143 >= 0 && var143 < var28.hei) {
                            if (var28.collisions[var130 + var143 * var28.wid] & 8 != 0) {
                                if (var130 < 0 || var130 >= var28.wid || var143 + 1 < 0 || var143 + 1 >= var28.hei || var28.collisions[var130 + (var143 + 1) * var28.wid] & 1 != 0) {
                                    var43 = var130 >= 0 && var130 < var28.wid && var143 - 1 >= 0 && var143 - 1 < var28.hei && var28.collisions[var130 + (var143 - 1) * var28.wid] & 512 != 0;
                                } else {
                                    var43 = true;
                                }
                            } else {
                                var43 = false;
                            }
                        } else {
                            var43 = false;
                        }
                    } else {
                        var43 = true;
                    }
                } else {
                    if (owner3._level == null) {
                        var28 = null;
                    } else {
                        var28 = owner3._level.map;
                    }
                    if (var130 >= 0 && var130 < var28.wid && var143 >= 0 && var143 < var28.hei) {
                        if (var28.collisions[var130 + var143 * var28.wid] & 8 != 0) {
                            if (var130 < 0 || var130 >= var28.wid || var143 + 1 < 0 || var143 + 1 >= var28.hei || var28.collisions[var130 + (var143 + 1) * var28.wid] & 1 != 0) {
                                var43 = var130 >= 0 && var130 < var28.wid && var143 - 1 >= 0 && var143 - 1 < var28.hei && var28.collisions[var130 + (var143 - 1) * var28.wid] & 512 != 0;
                            } else {
                                var43 = true;
                            }
                        } else {
                            var43 = false;
                        }
                    } else {
                        var43 = false;
                    }
                }
                if (!var43) {
                    if (owner3._level == null) {
                        var254 = null;
                    } else {
                        var254 = owner3._level.map;
                    }
                    var256 = cast(null, Int);
                    var259 = var130 + var143 * var254.wid;
                    if (var259 >= var254.fastSpots.length) {
                        typeof2 = false;
                    } else {
                        var47 = var254.fastSpots[var259];
                        if (var47 != null) {
                            if (var256 > 31) {
                                var264 = var47.high;
                            } else {
                                var264 = var47.low;
                            }
                            typeof2 = var264 & 1 << var256 != 0;
                        } else {
                            typeof2 = false;
                        }
                    }
                } else {
                    typeof2 = true;
                }
                if (typeof2) {
                    if (owner3._level == null) {
                        var270 = null;
                    } else {
                        var270 = owner3._level.map;
                    }
                    if (var152 >= 0 && var152 < var270.wid && var165 >= 0 && var165 < var270.hei) {
                        if (var152 < 0 || var152 >= var270.wid || var165 < 0 || var165 >= var270.hei || var270.collisions[var152 + var165 * var270.wid] & 1 != 0 && var270.collisions[var152 + var165 * var270.wid] & 4 == 0) {
                            if (owner3._level == null) {
                                var41 = null;
                            } else {
                                var41 = owner3._level.map;
                            }
                            if (var152 >= 0 && var152 < var41.wid && var165 >= 0 && var165 < var41.hei) {
                                if (var41.collisions[var152 + var165 * var41.wid] & 8 != 0) {
                                    if (var152 < 0 || var152 >= var41.wid || var165 + 1 < 0 || var165 + 1 >= var41.hei || var41.collisions[var152 + (var165 + 1) * var41.wid] & 1 != 0) {
                                        var50 = var152 >= 0 && var152 < var41.wid && var165 - 1 >= 0 && var165 - 1 < var41.hei && var41.collisions[var152 + (var165 - 1) * var41.wid] & 512 != 0;
                                    } else {
                                        var50 = true;
                                    }
                                } else {
                                    var50 = false;
                                }
                            } else {
                                var50 = false;
                            }
                        } else {
                            var50 = true;
                        }
                    } else {
                        if (owner3._level == null) {
                            var41 = null;
                        } else {
                            var41 = owner3._level.map;
                        }
                        if (var152 >= 0 && var152 < var41.wid && var165 >= 0 && var165 < var41.hei) {
                            if (var41.collisions[var152 + var165 * var41.wid] & 8 != 0) {
                                if (var152 < 0 || var152 >= var41.wid || var165 + 1 < 0 || var165 + 1 >= var41.hei || var41.collisions[var152 + (var165 + 1) * var41.wid] & 1 != 0) {
                                    var50 = var152 >= 0 && var152 < var41.wid && var165 - 1 >= 0 && var165 - 1 < var41.hei && var41.collisions[var152 + (var165 - 1) * var41.wid] & 512 != 0;
                                } else {
                                    var50 = true;
                                }
                            } else {
                                var50 = false;
                            }
                        } else {
                            var50 = false;
                        }
                    }
                    if (!var50) {
                        if (owner3._level == null) {
                            var361 = null;
                        } else {
                            var361 = owner3._level.map;
                        }
                        var363 = cast(null, Int);
                        var366 = var152 + var165 * var361.wid;
                        if (var366 >= var361.fastSpots.length) {
                            var51 = false;
                        } else {
                            var371 = var361.fastSpots[var366];
                            if (var371 != null) {
                                if (var363 > 31) {
                                    var375 = var371.high;
                                } else {
                                    var375 = var371.low;
                                }
                                var51 = var375 & 1 << var363 != 0;
                            } else {
                                var51 = false;
                            }
                        }
                    } else {
                        var51 = true;
                    }
                    var380 = !var51;
                } else {
                    var380 = true;
                }
                if (var380) {
                    sightCheck = false;
                } else {
                    var383 = var165 - var143;
                    var384 = var152 - var130;
                    var386 = (var383 < 0 ? -var383 : var383);
                    var388 = (var384 < 0 ? -var384 : var384);
                    var389 = var386 > var388;
                    if (var386 > var388) {
                        var166 = var143;
                        var35 = var130;
                        var36 = var165;
                        var37 = var152;
                    }
                    if (var36 < var166) {
                        var390 = var166;
                        var166 = var36;
                        var36 = var390;
                        var391 = var35;
                        var35 = var37;
                        var37 = var391;
                    }
                    var392 = var36 - var166;
                    var393 = var37 - var35;
                    var395 = Math.floor((var37 - var35 < 0 ? -var393 : var393));
                    var399 = Math.floor(var392 / 2.0);
                    var55 = var35;
                    var56 = (var35 < var37 ? 1 : -1);
                    var400 = true;
                    if (var389) {
                        var58 = var36 + 1;
                        for (var401 in var166...var58) {
                            if (owner3._level == null) {
                                var403 = null;
                            } else {
                                var403 = owner3._level.map;
                            }
                            if (var55 >= 0 && var55 < var403.wid && var401 >= 0 && var401 < var403.hei) {
                                if (var55 >= 0 && var55 < var403.wid && var401 >= 0 && var401 < var403.hei) {
                                    wid2 = var403.wid;
                                    var422 = var403.collisions[var55 + var401 * var403.wid] & 1 != 0;
                                } else {
                                    var422 = true;
                                }
                                if (var422) {
                                    wid3 = var403.wid;
                                    if (var403.collisions[var55 + var401 * var403.wid] & 4 == 0) {
                                        if (owner3._level == null) {
                                            var436 = null;
                                        } else {
                                            var436 = owner3._level.map;
                                        }
                                        if (var55 >= 0 && var55 < var436.wid && var401 >= 0 && var401 < var436.hei) {
                                            if (var436.collisions[var55 + var401 * var436.wid] & 8 != 0) {
                                                if (var55 < 0 || var55 >= var436.wid || var401 + 1 < 0 || var401 + 1 >= var436.hei || var436.collisions[var55 + (var401 + 1) * var436.wid] & 1 != 0) {
                                                    var64 = var55 >= 0 && var55 < var436.wid && var401 - 1 >= 0 && var401 - 1 < var436.hei && var436.collisions[var55 + (var401 - 1) * var436.wid] & 512 != 0;
                                                } else {
                                                    var64 = true;
                                                }
                                            } else {
                                                var64 = false;
                                            }
                                        } else {
                                            var64 = false;
                                        }
                                    } else {
                                        var64 = true;
                                    }
                                } else {
                                    var64 = true;
                                }
                            } else {
                                if (owner3._level == null) {
                                    var436 = null;
                                } else {
                                    var436 = owner3._level.map;
                                }
                                if (var55 >= 0 && var55 < var436.wid && var401 >= 0 && var401 < var436.hei) {
                                    if (var436.collisions[var55 + var401 * var436.wid] & 8 != 0) {
                                        if (var55 < 0 || var55 >= var436.wid || var401 + 1 < 0 || var401 + 1 >= var436.hei || var436.collisions[var55 + (var401 + 1) * var436.wid] & 1 != 0) {
                                            var64 = var55 >= 0 && var55 < var436.wid && var401 - 1 >= 0 && var401 - 1 < var436.hei && var436.collisions[var55 + (var401 - 1) * var436.wid] & 512 != 0;
                                        } else {
                                            var64 = true;
                                        }
                                    } else {
                                        var64 = false;
                                    }
                                } else {
                                    var64 = false;
                                }
                            }
                            if (!var64) {
                                if (owner3._level == null) {
                                    var490 = null;
                                } else {
                                    var490 = owner3._level.map;
                                }
                                var492 = cast(null, Int);
                                wid4 = var490.wid;
                                var495 = var55 + var401 * var490.wid;
                                if (var495 >= var490.fastSpots.length) {
                                    var66 = false;
                                } else {
                                    var500 = var490.fastSpots[var495];
                                    if (var500 != null) {
                                        if (var492 > 31) {
                                            var504 = var500.high;
                                        } else {
                                            var504 = var500.low;
                                        }
                                        var66 = var504 & 1 << var492 != 0;
                                    } else {
                                        var66 = false;
                                    }
                                }
                            } else {
                                var66 = true;
                            }
                            if (!var66) {
                                var400 = false;
                                break;
                            }
                            var510 = var399 - var395;
                            var399 = var510;
                            if (var510 < 0) {
                                var55 += var56;
                                var399 += var392;
                            }
                        }
                    } else {
                        var516 = var36 + 1;
                        for (var517 in var166...var516) {
                            if (owner3._level == null) {
                                var519 = null;
                            } else {
                                var519 = owner3._level.map;
                            }
                            if (var517 >= 0 && var517 < var519.wid && var55 >= 0 && var55 < var519.hei) {
                                if (var517 >= 0 && var517 < var519.wid && var55 >= 0 && var55 < var519.hei) {
                                    wid5 = var519.wid;
                                    var541 = var519.collisions[var517 + var55 * var519.wid] & 1 != 0;
                                } else {
                                    var541 = true;
                                }
                                if (var541) {
                                    wid6 = var519.wid;
                                    if (var519.collisions[var517 + var55 * var519.wid] & 4 == 0) {
                                        if (owner3._level == null) {
                                            var555 = null;
                                        } else {
                                            var555 = owner3._level.map;
                                        }
                                        if (var517 >= 0 && var517 < var555.wid && var55 >= 0 && var55 < var555.hei) {
                                            if (var555.collisions[var517 + var55 * var555.wid] & 8 != 0) {
                                                if (var517 < 0 || var517 >= var555.wid || var55 + 1 < 0 || var55 + 1 >= var555.hei || var555.collisions[var517 + (var55 + 1) * var555.wid] & 1 != 0) {
                                                    var610 = var517 >= 0 && var517 < var555.wid && var55 - 1 >= 0 && var55 - 1 < var555.hei && var555.collisions[var517 + (var55 - 1) * var555.wid] & 512 != 0;
                                                } else {
                                                    var610 = true;
                                                }
                                            } else {
                                                var610 = false;
                                            }
                                        } else {
                                            var610 = false;
                                        }
                                    } else {
                                        var610 = true;
                                    }
                                } else {
                                    var610 = true;
                                }
                            } else {
                                if (owner3._level == null) {
                                    var555 = null;
                                } else {
                                    var555 = owner3._level.map;
                                }
                                if (var517 >= 0 && var517 < var555.wid && var55 >= 0 && var55 < var555.hei) {
                                    if (var555.collisions[var517 + var55 * var555.wid] & 8 != 0) {
                                        if (var517 < 0 || var517 >= var555.wid || var55 + 1 < 0 || var55 + 1 >= var555.hei || var555.collisions[var517 + (var55 + 1) * var555.wid] & 1 != 0) {
                                            var610 = var517 >= 0 && var517 < var555.wid && var55 - 1 >= 0 && var55 - 1 < var555.hei && var555.collisions[var517 + (var55 - 1) * var555.wid] & 512 != 0;
                                        } else {
                                            var610 = true;
                                        }
                                    } else {
                                        var610 = false;
                                    }
                                } else {
                                    var610 = false;
                                }
                            }
                            if (!var610) {
                                if (owner3._level == null) {
                                    var612 = null;
                                } else {
                                    var612 = owner3._level.map;
                                }
                                var614 = cast(null, Int);
                                wid7 = var612.wid;
                                var617 = var517 + var55 * var612.wid;
                                if (var617 >= var612.fastSpots.length) {
                                    var620 = false;
                                } else {
                                    var623 = var612.fastSpots[var617];
                                    if (var623 != null) {
                                        if (var614 > 31) {
                                            var627 = var623.high;
                                        } else {
                                            var627 = var623.low;
                                        }
                                        var620 = var627 & 1 << var614 != 0;
                                    } else {
                                        var620 = false;
                                    }
                                }
                            } else {
                                var620 = true;
                            }
                            if (!var620) {
                                var400 = false;
                                break;
                            }
                            var633 = var399 - var395;
                            var399 = var633;
                            if (var633 < 0) {
                                var55 += var56;
                                var399 += var392;
                            }
                        }
                    }
                    sightCheck = var400;
                }
            } else {
                var637 = var130;
                var638 = var143;
                var639 = var152;
                var640 = var165;
                isPositionEmptyWithoutOneWay2 = owner3.isPositionEmptyWithoutOneWay;
                if (isPositionEmptyWithoutOneWay2(var130, var143) && isPositionEmptyWithoutOneWay2(var152, var165)) {
                    var644 = var165 - var143;
                    var645 = var152 - var130;
                    var647 = (var644 < 0 ? -var644 : var644);
                    var649 = (var645 < 0 ? -var645 : var645);
                    var650 = var647 > var649;
                    if (var647 > var649) {
                        var637 = var143;
                        var638 = var130;
                        var639 = var165;
                        var640 = var152;
                    }
                    if (var639 < var637) {
                        var651 = var637;
                        var637 = var639;
                        var639 = var651;
                        var652 = var638;
                        var638 = var640;
                        var640 = var652;
                    }
                    var653 = var639 - var637;
                    var654 = var640 - var638;
                    var658 = Math.floor((var640 - var638 < 0 ? -var654 : var654));
                    var662 = Math.floor(var653 / 2.0);
                    var663 = var638;
                    var664 = (var638 < var640 ? 1 : -1);
                    var665 = true;
                    if (var650) {
                        var668 = var639 + 1;
                        for (var669 in var637...var668) {
                            if (!isPositionEmptyWithoutOneWay2(var663, var669)) {
                                var665 = false;
                                break;
                            }
                            var672 = var662 - var658;
                            var662 = var672;
                            if (var672 < 0) {
                                var663 += var664;
                                var662 += var653;
                            }
                        }
                    } else {
                        var678 = var639 + 1;
                        for (var679 in var637...var678) {
                            if (!isPositionEmptyWithoutOneWay2(var679, var663)) {
                                var665 = false;
                                break;
                            }
                            var682 = var662 - var658;
                            var662 = var682;
                            if (var682 < 0) {
                                var663 += var664;
                                var662 += var653;
                            }
                        }
                    }
                    sightCheck = var665;
                } else {
                    sightCheck = false;
                }
            }
        }
        return (closeEnough && canHit ? sightCheck : false);
    };
        var owner4: en.Hero = this.owner;
        var opponent: tool.Team.TeamIterator;
        if (owner4._team == null) {
            opponent = null;
        } else {
            var var107: tool.Team = owner4._team;
            opponent = var107.opponentsIterator.reset(var107);
        }
        while (opponent.hasNext()) {
            var opponent1: Entity;
            opponent1 = opponent.next();
            if (canHitEntity(opponent1)) {
                entitiesToHit.push(opponent1);
            }
        }
        var var35: Null<Int> = 5;
        var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = this.owner._level.map.infos.flagsProps;
        var var119: Bool;
        if (null != null) {
            var119 = infosFlagsProps.genFlags & 1 << cast(null, Int) != 0;
        } else {
            if (null != null) {
                var119 = infosFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
            } else {
                if (var35 != null) {
                    var119 = infosFlagsProps.gameplayFlags & 1 << cast(var35, Int) != 0;
                } else {
                    if (null != null) {
                        var119 = infosFlagsProps.metaFlags & 1 << cast(null, Int) != 0;
                    } else {
                        var119 = null == null || infosFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                    }
                }
            }
        }
        if (var119) {
            for (entity in this.owner._level.listCurrentQuadElements) {
                if (canHitEntity(entity)) {
                    entitiesToHit.push(entity);
                }
            }
        }
        for (target in entitiesToHit) {
            var propsPower: Dynamic;
            propsPower = affInf.props.power;
            var dmg: Float;
            if (propsPower == null) {
                dmg = 0.0;
            } else {
                typeof2 = Type.typeof(propsPower);
                switch (typeof2) {
                    case TInt, TFloat:
                        dmg = cast(propsPower, Float);
                    case TBool:
                        dmg = (cast(propsPower, Bool) == true ? 1.0 : 0.0);
                    case TClass(var50):
                        if (var50 != hl.types.ArrayBase) {
                            if (var50 != String) {
                                dmg = 0.0;
                            } else {
                                var var60: String;
                                if (propsPower == null) {
                                    var60 = null;
                                } else {
                                    var60 = Std.string(propsPower);
                                }
                                dmg = cast(Std.parseInt("0x" + var60.substr(1, 999)), Int);
                            }
                        } else {
                            var var53: Array<Float>;
                            var53 = propsPower;
                            if (var53.length == 1) {
                                if (!false && !Cdb.NO_RANDOM) {
                                    var var177: Float;
                                    var177 = var53[0];
                                    var var184: Float;
                                    if (null == null) {
                                        var184 = 0.9 + Math.random() * 0.20000000000000007;
                                    } else {
                                        var var189: Float;
                                        var189 = (null.seed * 16807.0) % 2147483647.0;
                                        null.seed = var189;
                                        var184 = 0.9 + ((Std.int(var189) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                    }
                                    var var201: Float;
                                    var201 = var177 * var184;
                                    var var214: Float;
                                    if (Type.typeof(var53[0]) == Type.ValueType.TInt) {
                                        var214 = Std.int((var201 > 0.0 ? var201 + 0.5 : (var201 < 0.0 ? var201 - 0.5 : 0.0)));
                                    } else {
                                        var214 = var201;
                                    }
                                    dmg = var214;
                                } else {
                                    dmg = var53[0];
                                }
                            } else {
                                if (false) {
                                    dmg = (var53[0] + var53[1]) * 0.5;
                                } else {
                                    if (null == null) {
                                        var var232: Float;
                                        var232 = var53[0];
                                        dmg = var232 + Math.random() * (var53[1] - var232);
                                    } else {
                                        var var248: Float;
                                        var248 = var53[0];
                                        var256 = (null.seed * 16807.0) % 2147483647.0;
                                        null.seed = var256;
                                        dmg = var248 + ((Std.int(var256) & 1073741823) : Int) % 10007 / 10007.0 * (var53[1] - var248);
                                    }
                                }
                            }
                        }
                    default:
                        dmg = 0.0;
                }
            }
            var atk: tool.atk.AttackData;
            atk = tool.atk.AttackUtils.createFromHeroItem(this.owner, this.item, dmg);
            atk.addTag(14);
            atk.addTag(2);
            tool.atk.AttackUtils.hit(atk, target);
        }
    }
}
