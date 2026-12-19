// This file has been completely decompiled.
package tool.weap;

import level.LevelMap;
import level.Platform;

class GiantStaff extends tool.Cooldown.Weapon {
    public var shouldCrit: Bool;

    public function new(o: en.Hero, i: tool.InventItem) {
        this.shouldCrit = false;
        super(o, i);
        this.owner.heroSignals.attackReceivedSignal.add(this.onOwnerAttackResultReceived, null, null, null);
    }

    public override function dispose(): Void {
        super.dispose();
        this.owner.heroSignals.attackReceivedSignal.remove(this.onOwnerAttackResultReceived);
    }

    public override function set_cycle(v: Int): Int {
        var newCycle: Int = super.set_cycle(v);
        if (newCycle == 0) {
            this.shouldCrit = false;
            super.stopCritFeedback();
        }
        return newCycle;
    }

    public override function initSkill(idx: Int, chainInf: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; }, s: tool.Weapon.WeaponSkill): Void {
        if (idx == 0) {
            s.dynOnChargeStart = () -> {
        this.owner.setAffectS(100, cast(chainInf.props.duration2, Float), this.item.permanentId, null);
        this.owner._level.fx.shieldParryStart(this.owner, 4488542, null);
        return;
    };
            s.dynOnInterrupt = function(ratio): Void { this.owner.removeAllAffects(100); };
        }
    }

    public function onOwnerAttackResultReceived(a: tool.atk.AttackData): Void {
        var blockAffect: { var a: Int; var t: Float; var uniqId: Int; var val: Float; } = this.owner.getAffect(100, (this.item.permanentId : Float));
        if (a.hitResult == HitResult.Block && !a.hasTag(7) && blockAffect != null) {
            if (a.hasTag(18) || a.source != null && a.carrier == null && !a.hasTag(14) && !a.hasTag(29)) {
                var aSource: Entity;
                aSource = a.source;
                aSource.dx *= 0.5;
                var aSource2: Entity;
                aSource2 = a.source;
                aSource2.dy *= 0.5;
                a.source.bump(this.owner.dir * 0.05, 0.0, null);
                if (!a.hasTag(22)) {
                    a.source.setAffectS(8, cast(super.get_curSkillInf().props.duration, Float));
                }
            }
            this.owner._level.fx.frontShieldHit(this.owner, 6921449);
            var owner3: en.Hero = this.owner;
            var owner2: en.Hero = this.owner;
            this.owner._level.fx.hitLines((owner3.cx + owner3.xr) * 24.0, (owner2.cy + owner2.yr) * 24.0 - owner2.hei * 0.5, this.owner.dir, 16777215, null);
            super.playHitSfx(null, null, false, null, null);
            this.owner.recoil(a.dirSourceToTarget() * 7);
            this.shouldCrit = true;
            super.setCritFeedback((cast 1) * this.skills.length - 1.0);
            var owner4: en.Hero = this.owner;
            var e: tool.Team.TeamIterator;
            if (owner4._team == null) {
                e = null;
            } else {
                var var110: tool.Team;
                var110 = owner4._team;
                e = var110.opponentsIterator.reset(var110);
            }
            while (e.hasNext()) {
                var e1: Entity;
                e1 = e.next();
                if (super.canHit(e1, null)) {
                    var atk: tool.atk.AttackData;
                    atk = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
                    atk.addTag(13);
                    atk.setTag(25, true);
                    tool.atk.AttackUtils.hit(atk, e1);
                }
            }
            this.owner.setAffectS(9, cast(this.itemInf.props.frict, Float));
            this.owner.addTimeToAffect(blockAffect, cast(this.itemInf.props.frict, Float));
            var var135: Float = 60.0 * cast(this.itemInf.props.frict, Float);
            this.owner.spr.get_anim().suspendForF(var135);
        }
    }

    public override function onExecute(): Bool {
        super.onExecute();
        this.owner._level.viewport.bumpDir(this.owner.dir, 0.2 * super.get_cycle());
        this.owner._level.viewport.shakeS(0.15 * super.get_cycle(), 0.25 * super.get_cycle(), 0.15 * super.get_cycle());
        var owner2: en.Hero = this.owner;
        var var58: Float = (super.isLastCycle() ? 0.25 : 0.1) * this.owner.dir;
        var var9: Float;
        if (owner2.life > 0 && !owner2.destroyed) {
            var var63: Int = (var58 > 0.0 ? 1 : -1);
            var9 = 0.5 + (owner2.dx + owner2.bdx + (var58 < 0.0 ? -var58 : var58)) * 5.0;
            var var72: Float;
            if (owner2.get_pf() == null) {
                var72 = 0.0;
            } else {
                var var76: Float;
                var76 = owner2.cx + owner2.xr;
                var var78: Int;
                if (var63 == -1) {
                    var78 = owner2.get_pf().left;
                } else {
                    var pf: Platform;
                    pf = owner2.get_pf();
                    var78 = pf.left + pf.wid - 1 + 1;
                }
                var var85: Float;
                var85 = var76 - var78;
                var72 = (var85 < 0.0 ? -var85 : var85);
            }
            if (var9 < var72) {
                owner2.bump(var58, 0.0, true);
            }
        }
        if (super.get_cycle() == 2) {
            var owner3: en.Hero = this.owner;
            var var28: Bool;
            if (owner3._level != null) {
                var var21: LevelMap;
                if (owner3._level == null) {
                    var21 = null;
                } else {
                    var21 = owner3._level.map;
                }
                if (var21 != null) {
                    var var96: LevelMap;
                    if (owner3._level == null) {
                        var96 = null;
                    } else {
                        var96 = owner3._level.map;
                    }
                    var cx2: Int;
                    cx2 = owner3.cx;
                    var var101: Int;
                    var101 = owner3.cy + 1;
                    var var129: LevelMap;
                    var var131: Int;
                    var var132: Int;
                    if (cx2 < 0 || cx2 >= var96.wid || var101 < 0 || var101 >= var96.hei || var96.collisions[cx2 + var101 * var96.wid] & 1 != 0) {
                        var yr2: Float;
                        yr2 = owner3.yr;
                        var var22: LevelMap;
                        if (owner3._level == null) {
                            var22 = null;
                        } else {
                            var22 = owner3._level.map;
                        }
                        var9 = var22.getGroundYr(owner3.cx, owner3.cy, owner3.xr, owner3.yr);
                        if (yr2 >= var9 && owner3.dy == 0.0) {
                            var28 = true;
                        } else {
                            if (!owner3.ignoreSlopes && Math.abs(owner3.dy) < 0.1) {
                                if (owner3._level == null) {
                                    var129 = null;
                                } else {
                                    var129 = owner3._level.map;
                                }
                                var131 = owner3.cx;
                                var132 = owner3.cy;
                                var28 = var131 >= 0 && var131 < var129.wid && var132 >= 0 && var132 < var129.hei && var129.collisions[var131 + var132 * var129.wid] & 512 != 0;
                            } else {
                                var28 = false;
                            }
                        }
                    } else {
                        if (!owner3.ignoreSlopes && Math.abs(owner3.dy) < 0.1) {
                            if (owner3._level == null) {
                                var129 = null;
                            } else {
                                var129 = owner3._level.map;
                            }
                            var131 = owner3.cx;
                            var132 = owner3.cy;
                            var28 = var131 >= 0 && var131 < var129.wid && var132 >= 0 && var132 < var129.hei && var129.collisions[var131 + var132 * var129.wid] & 512 != 0;
                        } else {
                            var28 = false;
                        }
                    }
                } else {
                    var28 = false;
                }
            } else {
                var28 = false;
            }
            if (var28 && this.owner.sightCheckCase(this.owner.cx + this.owner.dir * 3, this.owner.cy, false, null)) {
                var owner4: en.Hero;
                owner4 = this.owner;
                var owner5: en.Hero;
                owner5 = this.owner;
                this.owner._level.fx.groundStones((owner4.cx + owner4.xr) * 24.0 + this.owner.dir * 24 * 5, (owner5.cy + owner5.yr) * 24.0, null, 0.7);
            }
        }
        var anyHit: Bool = false;
        var owner6: en.Hero = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner6._team == null) {
            e = null;
        } else {
            var var184: tool.Team = owner6._team;
            e = var184.opponentsIterator.reset(var184);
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
        atk.setTag(2, this.shouldCrit);
        tool.atk.AttackUtils.hit(atk, e);
        if (super.isLastCycle()) {
            e.bump(this.owner.dir * 0.1, -0.15, null);
        }
    }
}
