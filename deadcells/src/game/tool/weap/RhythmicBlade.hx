// This file has been completely decompiled.
package tool.weap;

import level.Platform;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.misc.Tweenie.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import light.LightedLayers;
import shader.GradientHiLo;

class RhythmicBlade extends tool.Cooldown.Weapon {
    public var shouldCrit: Bool;
    public var shouldCritNext: Bool;
    public var hasMashedButton: Bool;
    public var prevSkillInf: Rows.StrikeRow;
    public var beatFx: HSprite;
    public var currentFxScroller: LightedLayers;
    public var tw: Tweenie;
    public var beatFxActivated: Bool;
    public var beatFxY: Float;
    public var beatFxAlpha: Float;

    public function new(o: en.Hero, i: tool.InventItem) {
        this.beatFxAlpha = 1.0;
        this.beatFxY = 0.0;
        this.beatFxActivated = false;
        super(o, i);
        this.prevSkillInf = null;
        var centerFactorX: Null<Float> = 0.5;
        var centerFactorY: Null<Float> = 0.5;
        if (centerFactorY == null) {
            centerFactorY = 0.0;
        }
        if (centerFactorX == null) {
            centerFactorX = 0.0;
        }
        var hSprite: libs.heaps.slib.HSprite = new libs.heaps.slib.HSprite(Assets.fx, "fxOudeNoteWhite", 0, null);
        if (null != null) {
            null.addChild(hSprite);
        }
        var pivot: libs.heaps.slib.SpritePivot = hSprite.pivot;
        pivot.centerFactorX = cast(centerFactorX, Float);
        pivot.centerFactorY = cast(centerFactorY, Float);
        pivot.usingFactor = true;
        pivot.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
        this.beatFx = hSprite;
        this.currentFxScroller = this.owner._level.scroller;
        this.currentFxScroller.addChildAt(this.beatFx, Const.DP_FOREGROUND_FX);
        this.beatFx.set_visible(false);
        this.tw = new libs.misc.Tweenie(60.0);
    }

    public override function dispose(): Void {
        super.dispose();
        var beatFx: HSprite = this.beatFx;
        if (beatFx != null && beatFx.parent != null) {
            beatFx.parent.removeChild(beatFx);
        }
        this.tw.destroy();
    }

    public override function dynOnFxFrame(s: tool.Weapon.WeaponSkill, cinf: Rows.StrikeRow): Void {
        var currentFxScroller: LightedLayers = this.currentFxScroller;
        if (currentFxScroller != this.owner._level.scroller) {
            this.currentFxScroller = this.owner._level.scroller;
            this.owner._level.scroller.addChildAt(this.beatFx, Const.DP_FOREGROUND_FX);
        }
        if (!this.disableSounds && !this.customSoundManagement) {
            super.playReleaseSfx(null, null);
        }
        if (cinf.fxId != null) {
            if (this.shouldCrit) {
                var str: String;
                str = cinf.fxId + "2";
                var n: Null<Int>;
                n = 1;
                var flag: Null<Bool>;
                flag = true;
                var ownerSpr: h2d.Object;
                ownerSpr = this.owner.spr;
                var smooth: Null<Bool> = null;
                if (flag == null) {
                    flag = false;
                }
                if (n == null) {
                    n = 99999;
                }
                var p: HSprite;
                p = new HSprite(Assets.fxWeapon, str, 0);
                if (ownerSpr != null) {
                    ownerSpr.addChild(p);
                }
                var pPivot: SpritePivot;
                pPivot = p.pivot;
                pPivot.centerFactorX = 0.0;
                pPivot.centerFactorY = 0.0;
                pPivot.usingFactor = true;
                pPivot.isUndefined = false;
                if (smooth != null) {
                    p.smooth = smooth;
                }
                p.get_anim().play(str, n, null);
                if (cast(flag, Bool)) {
                    p.get_anim().killAfterPlay();
                }
                if (cinf.fxProps.fxOffset != null) {
                    var x: Float;
                    x = p.x + cast(cinf.fxProps.fxOffset[0], Float);
                    p.x = x;
                    var y: Float;
                    y = p.y + cast(cinf.fxProps.fxOffset[1], Float);
                    p.y = y;
                }
                var anim: AnimManager;
                anim = p.get_anim();
                var cinfAnimSpd2: Float;
                if (cinf.animSpd == null) {
                    cinfAnimSpd2 = 1.0;
                } else {
                    var cinfAnimSpd: Float;
                    cinfAnimSpd = cast(cinf.animSpd, Float);
                    cinfAnimSpd2 = (cinfAnimSpd < 0.0 ? -cinfAnimSpd : cinfAnimSpd);
                }
                if (!anim.destroyed && anim.stack.length > 0) {
                    anim.stack[anim.stack.length - 1].speed = 0.5 * cinfAnimSpd2;
                }
                var pPivot2: SpritePivot;
                pPivot2 = p.pivot;
                pPivot2.centerFactorX = 0.5;
                pPivot2.centerFactorY = 0.5;
                pPivot2.usingFactor = true;
                pPivot2.isUndefined = false;
                if (cinf.fxProps.fxScale != null) {
                    var dyn: Float;
                    dyn = cast(cinf.fxProps.fxScale[0], Float);
                    p.scaleX = dyn;
                    var dyn2: Float;
                    dyn2 = cast(cinf.fxProps.fxScale[1], Float);
                    p.scaleY = dyn2;
                }
                if (cinf.fxProps.fxInnerColor != null) {
                    var outerColor: Null<Int> = (cinf.fxProps.fxOuterColor != null ? cinf.fxProps.fxOuterColor : cinf.fxProps.fxInnerColor);
                    (cast p.addShader(new GradientHiLo(cast(outerColor, Int), cast(cinf.fxProps.fxInnerColor, Int), null)) : GradientHiLo);
                }
            } else {
                this.lastFx = this.owner._level.fx.playWeaponAnim(this.owner, cinf, super.get_curSkill().getCastSpeed(), null, null, null);
            }
        }
    }

    public override function prepare(attackSpeed: Float): Void {
        super.prepare(attackSpeed);
        var ctrlOk: Bool = this.owner.weaponsManager.hasButtonPressedForWeapon(this);
        var shouldCrit: Bool;
        if (this.shouldCritNext && !ctrlOk) {
            shouldCrit = true;
        } else {
            if (ctrlOk && !this.hasMashedButton) {
                var chargeF2: Float;
                chargeF2 = super.get_curSkill().chargeF;
                var curSkillInf: Rows.StrikeRow = (chargeF2 > 0.0 ? super.get_curSkillInf() : this.prevSkillInf);
                if (curSkillInf == null) {
                    shouldCrit = false;
                } else {
                    var propsCount: Null<Int>;
                    propsCount = curSkillInf.props.count;
                    var propsRange: Null<Float>;
                    propsRange = curSkillInf.props.range;
                    var anim: AnimManager;
                    anim = this.owner.spr.get_anim();
                    if (!anim.destroyed && anim.stack.length > 0) {
                        if (anim.stack[0].group == curSkillInf.animId) {
                            var value: Float;
                            value = Math.abs(this.owner.spr.frame - cast(propsCount, Int));
                            shouldCrit = cast(propsRange, Float) >= value;
                        } else {
                            shouldCrit = false;
                        }
                    } else {
                        shouldCrit = false;
                    }
                }
            } else {
                shouldCrit = false;
            }
        }
        this.shouldCrit = shouldCrit;
        if (ctrlOk && super.get_cycle() > 0 && this.shouldCrit) {
            this.updateBeatFx(true);
        }
        this.hasMashedButton = false;
        this.shouldCritNext = false;
    }

    public override function onAnticipate(): Void {
        var shouldCritNext: Bool;
        if (!this.hasMashedButton) {
            var chargeF2: Float = super.get_curSkill().chargeF;
            var curSkillInf: Rows.StrikeRow = (chargeF2 > 0.0 ? super.get_curSkillInf() : this.prevSkillInf);
            if (curSkillInf == null) {
                shouldCritNext = false;
            } else {
                var propsCount: Null<Int>;
                propsCount = curSkillInf.props.count;
                var propsRange: Null<Float>;
                propsRange = curSkillInf.props.range;
                var anim: AnimManager;
                anim = this.owner.spr.get_anim();
                if (!anim.destroyed && anim.stack.length > 0) {
                    if (anim.stack[0].group == curSkillInf.animId) {
                        var value: Float;
                        value = Math.abs(this.owner.spr.frame - cast(propsCount, Int));
                        shouldCritNext = cast(propsRange, Float) >= value;
                    } else {
                        shouldCritNext = false;
                    }
                } else {
                    shouldCritNext = false;
                }
            }
        } else {
            shouldCritNext = false;
        }
        this.shouldCritNext = shouldCritNext;
        this.hasMashedButton = true;
        this.updateBeatFx(this.shouldCritNext);
    }

    public function updateBeatFx(correct: Bool): Void {
        if (this.beatFxActivated && (correct || this.beatFx.groupName == "fxOudeNoteRed")) {
            return;
        }
        this.beatFxActivated = true;
        this.beatFx.set_visible(true);
        var beatFx: HSprite = this.beatFx;
        beatFx.set(null, correct ? "fxOudeNoteGreen" : "fxOudeNoteRed");
        if (correct) {
            this.owner._level.fx.wakeUpFree(this.beatFx.x, this.beatFx.y, 7864216, 2.0);
        }
        this.beatFxY = this.beatFx.y;
        this.beatFxAlpha = 1.0;
        var target: Float = this.beatFx.y + (cast -24);
        var tw2: Tweenie = this.tw;
        var _tween: Tween = tw2.create_(function(): Dynamic { return this.beatFxY; }, function(_setV: Dynamic): Void { this.beatFxY = cast(_setV, Float); }, null, target, TType.TBurnIn, 500.0);
        _tween.end(this.resetBeatFx);
        var tw3: Tweenie = this.tw;
        _tween = tw3.create_(function(): Dynamic { return this.beatFxAlpha; }, function(_setV: Dynamic): Void { this.beatFxAlpha = cast(_setV, Float); }, null, 0.0, TType.TBurnOut, 500.0);
    }

    public function resetBeatFx(): Void {
        this.beatFx.set_visible(false);
        this.beatFx.alpha = 1.0;
        var beatFx: HSprite = this.beatFx;
                beatFx.set(null, "fxOudeNoteWhite");
        this.beatFxActivated = false;
    }

    public function getRealCurArea(): tool.Area {
        var area = this.areas != null ? this.areas[super.get_cycle()] : null;
        var a: tool.Area;
        if (this.shouldCrit) {
            if (super.get_cycle() == 1) {
                a = new tool.Area(144.0, cast 120);
                a.setRelativePos(this.owner, a.widPx * 0.5, -24.0);
                area = a;
            } else {
                if (super.get_cycle() == 2) {
                    a = new tool.Area(144.0, null);
                    a.setRelativePos(this.owner, a.widPx * 0.5 - 120.0, -4.800000000000001);
                    area = a;
                }
            }
        }
        return area;
    }

    public override function onExecute(): Bool {
        super.onExecute();
        if (super.get_cycle() == 0) {
            {
            var owner2: en.Hero = this.owner;
            var value: Float = (this.owner.dir : Float) * (cast(super.get_curSkillInf().props.bump, Float));
            if (owner2.life > 0 && !owner2.destroyed) {
                var n: Int;
                n = (value > 0.0 ? 1 : -1);
                var value2: Float;
                value2 = 0.5 + (owner2.dx + owner2.bdx + (value < 0.0 ? -value : value)) * 5.0;
                var value3: Float;
                if (owner2.get_pf() == null) {
                    value3 = 0.0;
                } else {
                    var value4: Float;
                    value4 = owner2.cx + owner2.xr;
                    var left: Int;
                    if (n == -1) {
                        left = owner2.get_pf().left;
                    } else {
                        var pf: Platform;
                        pf = owner2.get_pf();
                        left = pf.left + pf.wid - 1 + 1;
                    }
                    var value5: Float;
                    value5 = value4 - left;
                    value3 = (value5 < 0.0 ? -value5 : value5);
                }
                if (value2 < value3) {
                    (cast owner2 : Entity).bump(value, 0.0, true);
                }
            }
            }
            this.owner._level.viewport.bumpDir(this.owner.dir, (this.shouldCrit ? 2.5 : cast 1));
        } else {
            if (super.get_cycle() == 1) {
                {
                var owner3: en.Hero;
                owner3 = this.owner;
                var value6: Float = (this.owner.dir : Float) * (cast(super.get_curSkillInf().props.bump, Float));
                if (owner3.life > 0 && !owner3.destroyed) {
                    var n2: Int;
                    n2 = (value6 > 0.0 ? 1 : -1);
                    var value7: Float;
                    value7 = 0.5 + (owner3.dx + owner3.bdx + (value6 < 0.0 ? -value6 : value6)) * 5.0;
                    var value8: Float;
                    if (owner3.get_pf() == null) {
                        value8 = 0.0;
                    } else {
                        var value9: Float;
                        value9 = owner3.cx + owner3.xr;
                        var left2: Int;
                        if (n2 == -1) {
                            left2 = owner3.get_pf().left;
                        } else {
                            var pf2: Platform;
                            pf2 = owner3.get_pf();
                            left2 = pf2.left + pf2.wid - 1 + 1;
                        }
                        var value10: Float;
                        value10 = value9 - left2;
                        value8 = (value10 < 0.0 ? -value10 : value10);
                    }
                    if (value7 < value8) {
                        (cast owner3 : Entity).bump(value6, 0.0, true);
                    }
                }
                }
                this.owner._level.viewport.bumpAng(Math.PI / 2.0 + Math.PI / 4.0 * -this.owner.dir, (this.shouldCrit ? 3 : 1));
            } else {
                if (super.get_cycle() == 2) {
                    this.owner._level.viewport.bumpAng(Math.PI / 2.0 + Math.PI / 4.0 * -this.owner.dir, (this.shouldCrit ? 2 : 0.5));
                }
            }
        }
        if (this.shouldCrit) {
            var owner4: en.Hero = this.owner;
            var owner5: en.Hero = this.owner;
                        this.owner._level.fx.dispShockWave((owner4.cx + owner4.xr) * 24.0, (owner5.cy + owner5.yr) * 24.0 - owner5.hei * 0.5, 0.2, 0.3, null);
        }
        var anyHit: Bool = false;
        var owner6: en.Hero = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner6._team == null) {
            e = null;
        } else {
            var team: tool.Team = owner6._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            var e1: Entity;
            e1 = e.next();
            if (!super.canHit(e1, this.getRealCurArea())) {
                continue;
            }
            anyHit = true;
            this.hitFromWeapon(e1);
            if (!Std.is(e1, en.inter.ExplosiveBarrel)) {
                e1.cancelVelocities();
            }
        }
        this.prevSkillInf = super.get_curSkillInf();
        var area: tool.Area = (this.areas != null ? this.areas[super.get_cycle()] : null);
        if (area != null && ui.Console.ME.flags.exists("area")) {
            this.owner._level.fx.debugArea(this.getRealCurArea(), null);
        }
        if (this.shouldCrit && super.get_cycle() == 2) {
            var weapon: tool.weap.RhythmicBlade = this;
            weapon.set_cycle(weapon.get_cycle() - 1);
        }
        return anyHit;
    }

    public override function hitFromWeapon(e: Entity, _cycle: Int = -1): Void {
        super.hitFromWeapon(e, _cycle);
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        atk.setTag(2, this.shouldCrit);
        atk.setTag(14, super.get_cycle() == 2);
        tool.atk.AttackUtils.hit(atk, e);
    }

    public override function cancelChain(): Void {
        super.cancelChain();
        this.prevSkillInf = null;
    }

    public override function postUpdate(): Void {
        this.tw.update(this.owner._level.tmod);
        if (this.beatFxActivated) {
            var beatFx2: HSprite = this.beatFx;
            beatFx2.x = this.beatFx.x;
            beatFx2.y = this.beatFxY;
            this.beatFx.alpha = this.beatFxAlpha;
        } else {
            var beatFx3: HSprite = this.beatFx;
            var headX: Float = this.owner.get_headX();
            var y: Float = this.owner.get_headY() - 24.0;
            beatFx3.x = headX;
            beatFx3.y = y;
        }
        var chargeF2: Float = super.get_curSkill().chargeF;
        var curSkillInf: Rows.StrikeRow = (chargeF2 > 0.0 ? super.get_curSkillInf() : this.prevSkillInf);
        var flag: Bool;
        if (curSkillInf == null) {
            flag = false;
        } else {
            var propsCount: Null<Int> = curSkillInf.props.count;
            var propsRange: Null<Float> = curSkillInf.props.range;
            var anim: AnimManager = this.owner.spr.get_anim();
            if (!anim.destroyed && anim.stack.length > 0) {
                if (anim.stack[0].group == curSkillInf.animId) {
                    var value: Float;
                    value = Math.abs(this.owner.spr.frame - cast(propsCount, Int));
                    flag = cast(propsRange, Float) >= value;
                } else {
                    flag = false;
                }
            } else {
                flag = false;
            }
        }
        if (flag) {
            this.beatFx.set_visible(true);
        } else {
            if (this.beatFx.visible && !this.beatFxActivated) {
                this.updateBeatFx(false);
            }
        }
        this.setWeaponGlow();
    }

    public override function isLastCycle(): Bool {
        if (super.isLastCycle()) {
            return !this.shouldCrit;
        }
        return false;
    }

    public override function setWeaponGlow(): Void {
        var chargeF2: Float = super.get_curSkill().chargeF;
        var curSkillInf: Rows.StrikeRow = (chargeF2 > 0.0 ? super.get_curSkillInf() : this.prevSkillInf);
        var flag: Bool;
        if (curSkillInf == null) {
            flag = false;
        } else {
            var propsCount: Null<Int> = curSkillInf.props.count;
            var propsRange: Null<Float> = curSkillInf.props.range;
            var anim: AnimManager = this.owner.spr.get_anim();
            if (!anim.destroyed && anim.stack.length > 0) {
                if (anim.stack[0].group == curSkillInf.animId) {
                    var value: Float;
                    value = Math.abs(this.owner.spr.frame - cast(propsCount, Int));
                    flag = cast(propsRange, Float) >= value;
                } else {
                    flag = false;
                }
            } else {
                flag = false;
            }
        }
        if (flag) {
            var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = this.owner.getGlowColorsData();
            colorsData.push({ key: tool.Cooldown.Weapon.WEAPON_GLOW_KEY, inner: cast(super.get_curSkillInf().props.color2, Int) });
            this.owner.setGlowDatas(colorsData, null);
        } else {
            super.setWeaponGlow();
        }
    }
}
