// This file has been completely decompiled.
package tool.weap;

import level.Platform;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import light.LightedLayers;
import shader.GradientHiLo;

class RhythmicBlade extends tool.Cooldown.Weapon {
    public var shouldCrit: Bool;
    public var shouldCritNext: Bool;
    public var hasMashedButton: Bool;
    public var prevSkillInf: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; };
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
        var var8: Null<Float> = 0.5;
        var var9: Null<Float> = 0.5;
        if (var9 == null) {
            var9 = 0.0;
        }
        if (var8 == null) {
            var8 = 0.0;
        }
        var hSprite: HSprite = new HSprite(Assets.fx, "fxOudeNoteWhite", 0, null);
        if (null != null) {
            null.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var8, Float);
        pivot2.centerFactorY = cast(var9, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
        this.beatFx = hSprite;
        this.currentFxScroller = this.owner._level.scroller;
        this.currentFxScroller.addChildAt(this.beatFx, Const.DP_FOREGROUND_FX);
        this.beatFx.set_visible(false);
        this.tw = new Tweenie(60.0);
    }

    public override function dispose(): Void {
        super.dispose();
        var beatFx2: HSprite = this.beatFx;
        if (beatFx2 != null && beatFx2.parent != null) {
            beatFx2.parent.removeChild(beatFx2);
        }
        this.tw.destroy();
    }

    public override function dynOnFxFrame(s: tool.Weapon.WeaponSkill, cinf: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; }): Void {
        var currentFxScroller2: LightedLayers = this.currentFxScroller;
        if (currentFxScroller2 != this.owner._level.scroller) {
            this.currentFxScroller = this.owner._level.scroller;
            this.owner._level.scroller.addChildAt(this.beatFx, Const.DP_FOREGROUND_FX);
        }
        if (!this.disableSounds && !this.customSoundManagement) {
            super.playReleaseSfx(null, null, false, null, null);
        }
        if (cinf.fxId != null) {
            if (this.shouldCrit) {
                var var58: String;
                var58 = cinf.fxId + "2";
                var var20: Null<Int>;
                var20 = 1;
                var var21: Null<Bool>;
                var21 = true;
                var ownerSpr: h2d.Object<Dynamic>;
                ownerSpr = this.owner.spr;
                if (var21 == null) {
                    var21 = false;
                }
                if (var20 == null) {
                    var20 = 99999;
                }
                var p: HSprite;
                p = new HSprite(Assets.fxWeapon, var58, 0, null);
                if (ownerSpr != null) {
                    ownerSpr.addChild(p);
                }
                var pPivot: SpritePivot;
                pPivot = p.pivot;
                pPivot.centerFactorX = 0.0;
                pPivot.centerFactorY = 0.0;
                pPivot.usingFactor = true;
                pPivot.isUndefined = false;
                if (null != null) {
                    p.smooth = null;
                }
                p.get_anim().play(var58, var20, null);
                if (cast(var21, Bool)) {
                    p.get_anim().killAfterPlay();
                }
                if (cinf.fxProps.fxOffset != null) {
                    var var75: Float;
                    var75 = p.x + cast(cinf.fxProps.fxOffset[0], Float);
                    p.posChanged = true;
                    p.x = var75;
                    var var84: Float;
                    var84 = p.y + cast(cinf.fxProps.fxOffset[1], Float);
                    p.posChanged = true;
                    p.y = var84;
                }
                var anim: AnimManager;
                anim = p.get_anim();
                var var89: Float;
                if (cinf.animSpd == null) {
                    var89 = 1.0;
                } else {
                    var cinfAnimSpd: Float;
                    cinfAnimSpd = cast(cinf.animSpd, Float);
                    var89 = (cinfAnimSpd < 0.0 ? -cinfAnimSpd : cinfAnimSpd);
                }
                if (!anim.destroyed && anim.stack.length > 0) {
                    anim.stack[anim.stack.length - 1].speed = 0.5 * var89;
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
                    p.posChanged = true;
                    p.scaleX = dyn;
                    var dyn2: Float;
                    dyn2 = cast(cinf.fxProps.fxScale[1], Float);
                    p.posChanged = true;
                    p.scaleY = dyn2;
                }
                if (cinf.fxProps.fxInnerColor != null) {
                    var outerColor: Null<Int>;
                    if (cinf.fxProps.fxOuterColor != null) {
                        outerColor = cinf.fxProps.fxOuterColor;
                    } else {
                        outerColor = cinf.fxProps.fxInnerColor;
                    }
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
        var var11: Bool;
        if (this.shouldCritNext && !ctrlOk) {
            var11 = true;
        } else {
            if (ctrlOk && !this.hasMashedButton) {
                var chargeF2: Float;
                chargeF2 = super.get_curSkill().chargeF;
                var var8: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; };
                if (chargeF2 > 0.0) {
                    var8 = super.get_curSkillInf();
                } else {
                    var8 = this.prevSkillInf;
                }
                if (var8 == null) {
                    var11 = false;
                } else {
                    var propsCount: Null<Int>;
                    propsCount = var8.props.count;
                    var propsRange: Null<Float>;
                    propsRange = var8.props.range;
                    var anim: AnimManager;
                    anim = this.owner.spr.get_anim();
                    if (!anim.destroyed && anim.stack.length > 0) {
                        if (anim.stack[0].group == var8.animId) {
                            var var38: Float;
                            var38 = Math.abs(this.owner.spr.frame - cast(propsCount, Int));
                            var11 = cast(propsRange, Float) >= var38;
                        } else {
                            var11 = false;
                        }
                    } else {
                        var11 = false;
                    }
                }
            } else {
                var11 = false;
            }
        }
        this.shouldCrit = var11;
        if (ctrlOk && super.get_cycle() > 0 && this.shouldCrit) {
            this.updateBeatFx(true);
        }
        this.hasMashedButton = false;
        this.shouldCritNext = false;
    }

    public override function onAnticipate(): Void {
        var var7: Bool;
        if (!this.hasMashedButton) {
            var chargeF2: Float = super.get_curSkill().chargeF;
            var var3: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; };
            if (chargeF2 > 0.0) {
                var3 = super.get_curSkillInf();
            } else {
                var3 = this.prevSkillInf;
            }
            if (var3 == null) {
                var7 = false;
            } else {
                var propsCount: Null<Int>;
                propsCount = var3.props.count;
                var propsRange: Null<Float>;
                propsRange = var3.props.range;
                var anim: AnimManager;
                anim = this.owner.spr.get_anim();
                if (!anim.destroyed && anim.stack.length > 0) {
                    if (anim.stack[0].group == var3.animId) {
                        var var33: Float;
                        var33 = Math.abs(this.owner.spr.frame - cast(propsCount, Int));
                        var7 = cast(propsRange, Float) >= var33;
                    } else {
                        var7 = false;
                    }
                } else {
                    var7 = false;
                }
            }
        } else {
            var7 = false;
        }
        this.shouldCritNext = var7;
        this.hasMashedButton = true;
        this.updateBeatFx(this.shouldCritNext);
    }

    public function updateBeatFx(correct: Bool): Void {
        if (this.beatFxActivated && (correct || this.beatFx.groupName == "fxOudeNoteRed")) {
            return;
        }
        this.beatFxActivated = true;
        this.beatFx.set_visible(true);
        var beatFx2: HSprite = this.beatFx;
        var var55: String = (correct ? "fxOudeNoteGreen" : "fxOudeNoteRed");
        if (null != null) {
            if (null.pages == null || null.pages.length == 0) {
                throw "sprite sheet has no backing texture, please generate one";
            }
            if (var55 == null) {
                beatFx2.groupName = null;
                beatFx2.group = null;
                beatFx2.frameData = null;
            }
            if (beatFx2.allocated && beatFx2.lib != null) {
                beatFx2.lib.removeChild(beatFx2);
            }
            beatFx2.lib = null;
            if (beatFx2.allocated) {
                beatFx2.lib.addChild(beatFx2);
            }
            if (beatFx2.pivot.isUndefined) {
                var pivot2: SpritePivot;
                pivot2 = beatFx2.pivot;
                pivot2.centerFactorX = beatFx2.lib.defaultCenterX;
                pivot2.centerFactorY = beatFx2.lib.defaultCenterY;
                pivot2.usingFactor = true;
                pivot2.isUndefined = false;
            }
        }
        if (var55 != null && var55 != beatFx2.groupName) {
            beatFx2.groupName = var55;
        }
        if (!beatFx2.destroyed && beatFx2.lib != null && beatFx2.groupName != null) {
            var lib3: SpriteLib = beatFx2.lib;
            var groupName2: String = beatFx2.groupName;
            var var76: LibGroup;
            if (groupName2 == null) {
                var76 = lib3.currentGroup;
            } else {
                var76 = lib3.groups.get(groupName2);
            }
            beatFx2.group = var76;
            var lib2: SpriteLib = beatFx2.lib;
            var groupName3: String = beatFx2.groupName;
            var var78: LibGroup;
            if (groupName3 == null) {
                var78 = lib2.currentGroup;
            } else {
                var78 = lib2.groups.get(groupName3);
            }
            var var81: FrameData;
            if (var78 == null) {
                var81 = null;
            } else {
                var81 = var78.frames[0];
            }
            beatFx2.frameData = var81;
            if (beatFx2.frameData == null) {
                throw 'Unknown frame: ${beatFx2.groupName}(${0})';
            }
            if (beatFx2.rawTile == null) {
                beatFx2.rawTile = beatFx2.lib.pages[beatFx2.frameData.page].clone();
            } else {
                beatFx2.rawTile.setTexture(beatFx2.lib.pages[beatFx2.frameData.page].innerTex);
            }
            if (beatFx2.lastPage != beatFx2.frameData.page && beatFx2.onPageChange != null) {
                beatFx2.onPageChange();
            }
            beatFx2.lastPage = beatFx2.frameData.page;
            beatFx2.setFrame(0);
        } else {
            beatFx2.setEmptyTexture();
        }
        if (correct) {
            this.owner._level.fx.wakeUpFree(this.beatFx.x, this.beatFx.y, 7864216, 2.0);
        }
        this.beatFxY = this.beatFx.y;
        this.beatFxAlpha = 1.0;
        var target: Float = this.beatFx.y + (cast -24);
        var tw2: Tweenie = this.tw;
        var var40: (Void -> Dynamic) = () -> this.beatFxY;
        var var41: (Void -> Float);
        if (var40 == null) {
            var41 = null;
        } else {
            var41 = () -> cast(var40(), Float);
        }
        var var42: ((Dynamic) -> Void) = (_setV) -> this.beatFxY = cast(_setV, Float);
        var var43: ((Float) -> Void);
        var43 = var42;
        var _tween: Tween = tw2.create_(var41, var43, null, target, TType.TBurnIn, 500.0);
        _tween.end(this.resetBeatFx);
        var tw3: Tweenie = this.tw;
        var var123: (Void -> Dynamic) = () -> this.beatFxAlpha;
        var var124: (Void -> Float);
        if (var123 == null) {
            var124 = null;
        } else {
            var124 = () -> cast(var123(), Float);
        }
        var var125: ((Dynamic) -> Void) = (_setV) -> this.beatFxAlpha = cast(_setV, Float);
        var var126: ((Float) -> Void);
        var126 = var125;
        _tween = tw3.create_(var124, var126, null, 0.0, TType.TBurnOut, 500.0);
    }

    public function resetBeatFx(): Void {
        this.beatFx.set_visible(false);
        this.beatFx.alpha = 1.0;
        var beatFx2: HSprite = this.beatFx;
        if (null != null) {
            if (null.pages == null || null.pages.length == 0) {
                throw "sprite sheet has no backing texture, please generate one";
            }
            if (beatFx2.allocated && beatFx2.lib != null) {
                beatFx2.lib.removeChild(beatFx2);
            }
            beatFx2.lib = null;
            if (beatFx2.allocated) {
                beatFx2.lib.addChild(beatFx2);
            }
            if (beatFx2.pivot.isUndefined) {
                var pivot2: SpritePivot;
                pivot2 = beatFx2.pivot;
                pivot2.centerFactorX = beatFx2.lib.defaultCenterX;
                pivot2.centerFactorY = beatFx2.lib.defaultCenterY;
                pivot2.usingFactor = true;
                pivot2.isUndefined = false;
            }
        }
        if (beatFx2.groupName != "fxOudeNoteWhite") {
            beatFx2.groupName = "fxOudeNoteWhite";
        }
        if (!beatFx2.destroyed && beatFx2.lib != null && beatFx2.groupName != null) {
            var lib3: SpriteLib = beatFx2.lib;
            var groupName2: String = beatFx2.groupName;
            var var16: LibGroup;
            if (groupName2 == null) {
                var16 = lib3.currentGroup;
            } else {
                var16 = lib3.groups.get(groupName2);
            }
            beatFx2.group = var16;
            var lib2: SpriteLib = beatFx2.lib;
            var groupName3: String = beatFx2.groupName;
            var var55: LibGroup;
            if (groupName3 == null) {
                var55 = lib2.currentGroup;
            } else {
                var55 = lib2.groups.get(groupName3);
            }
            var var21: FrameData;
            if (var55 == null) {
                var21 = null;
            } else {
                var21 = var55.frames[0];
            }
            beatFx2.frameData = var21;
            if (beatFx2.frameData == null) {
                throw 'Unknown frame: ${beatFx2.groupName}(${0})';
            }
            if (beatFx2.rawTile == null) {
                beatFx2.rawTile = beatFx2.lib.pages[beatFx2.frameData.page].clone();
            } else {
                beatFx2.rawTile.setTexture(beatFx2.lib.pages[beatFx2.frameData.page].innerTex);
            }
            if (beatFx2.lastPage != beatFx2.frameData.page && beatFx2.onPageChange != null) {
                beatFx2.onPageChange();
            }
            beatFx2.lastPage = beatFx2.frameData.page;
            beatFx2.setFrame(0);
        } else {
            beatFx2.setEmptyTexture();
        }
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
            var owner2: en.Hero = this.owner;
            var ownerDir: Int = this.owner.dir;
            var propsBump: Float = cast(super.get_curSkillInf().props.bump, Float);
            var var44: Float = ownerDir * propsBump;
            if (owner2.life > 0 && !owner2.destroyed) {
                var var48: Int;
                var48 = (var44 > 0.0 ? 1 : -1);
                var var56: Float;
                var56 = 0.5 + (owner2.dx + owner2.bdx + (var44 < 0.0 ? -var44 : var44)) * 5.0;
                var var58: Float;
                if (owner2.get_pf() == null) {
                    var58 = 0.0;
                } else {
                    var var62: Float;
                    var62 = owner2.cx + owner2.xr;
                    var var64: Int;
                    if (var48 == -1) {
                        var64 = owner2.get_pf().left;
                    } else {
                        var pf: Platform;
                        pf = owner2.get_pf();
                        var64 = pf.left + pf.wid - 1 + 1;
                    }
                    var var71: Float;
                    var71 = var62 - var64;
                    var58 = (var71 < 0.0 ? -var71 : var71);
                }
                if (var56 < var58) {
                    owner2.bump(var44, 0.0, true);
                }
            }
            var viewport2: Viewport = this.owner._level.viewport;
            var ownerDir2: Int = this.owner.dir;
            var var80: Null<Float>;
            if (this.shouldCrit) {
                var80 = 2.5;
            } else {
                var80 = cast 1;
            }
            viewport2.bumpDir(ownerDir2, var80);
        } else {
            if (super.get_cycle() == 1) {
                var owner3: en.Hero;
                owner3 = this.owner;
                var ownerDir3: Int;
                ownerDir3 = this.owner.dir;
                var propsBump2: Float;
                propsBump2 = cast(super.get_curSkillInf().props.bump, Float);
                var var93: Float;
                var93 = ownerDir3 * propsBump2;
                if (owner3.life > 0 && !owner3.destroyed) {
                    var var98: Int;
                    var98 = (var93 > 0.0 ? 1 : -1);
                    var var108: Float;
                    var108 = 0.5 + (owner3.dx + owner3.bdx + (var93 < 0.0 ? -var93 : var93)) * 5.0;
                    var var111: Float;
                    if (owner3.get_pf() == null) {
                        var111 = 0.0;
                    } else {
                        var var115: Float;
                        var115 = owner3.cx + owner3.xr;
                        var var118: Int;
                        if (var98 == -1) {
                            var118 = owner3.get_pf().left;
                        } else {
                            var pf2: Platform;
                            pf2 = owner3.get_pf();
                            var118 = pf2.left + pf2.wid - 1 + 1;
                        }
                        var var127: Float;
                        var127 = var115 - var118;
                        var111 = (var127 < 0.0 ? -var127 : var127);
                    }
                    if (var108 < var111) {
                        owner3.bump(var93, 0.0, true);
                    }
                }
                var viewport3: Viewport;
                viewport3 = this.owner._level.viewport;
                var var148: Float;
                var148 = Math.PI / 2.0 + Math.PI / 4.0 * -this.owner.dir;
                var var152: Null<Float>;
                if (this.shouldCrit) {
                    var152 = cast 3;
                } else {
                    var152 = cast 1;
                }
                viewport3.bumpAng(var148, var152);
            } else {
                if (super.get_cycle() == 2) {
                    var viewport4: Viewport;
                    viewport4 = this.owner._level.viewport;
                    var var173: Float;
                    var173 = Math.PI / 2.0 + Math.PI / 4.0 * -this.owner.dir;
                    var var177: Null<Float>;
                    if (this.shouldCrit) {
                        var177 = cast 2;
                    } else {
                        var177 = 0.5;
                    }
                    viewport4.bumpAng(var173, var177);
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
            var var203: tool.Team = owner6._team;
            e = var203.opponentsIterator.reset(var203);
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
        var var213: tool.Area;
        if (this.areas != null) {
            var213 = this.areas[super.get_cycle()];
        } else {
            var213 = null;
        }
        if (var213 != null && ui.Console.ME.flags.exists("area")) {
            this.owner._level.fx.debugArea(this.getRealCurArea(), null);
        }
        if (this.shouldCrit && super.get_cycle() == 2) {
            super.set_cycle(super.get_cycle() - 1);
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
            beatFx2.posChanged = true;
            beatFx2.x = this.beatFx.x;
            beatFx2.posChanged = true;
            beatFx2.y = this.beatFxY;
            this.beatFx.alpha = this.beatFxAlpha;
        } else {
            var beatFx3: HSprite = this.beatFx;
            var headX: Float = this.owner.get_headX();
            var var37: Float = this.owner.get_headY() - 24.0;
            beatFx3.posChanged = true;
            beatFx3.x = headX;
            beatFx3.posChanged = true;
            beatFx3.y = var37;
        }
        var chargeF2: Float = super.get_curSkill().chargeF;
        var var13: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; };
        if (chargeF2 > 0.0) {
            var13 = super.get_curSkillInf();
        } else {
            var13 = this.prevSkillInf;
        }
        var var15: Bool;
        if (var13 == null) {
            var15 = false;
        } else {
            var propsCount: Null<Int> = var13.props.count;
            var propsRange: Null<Float> = var13.props.range;
            var anim: AnimManager = this.owner.spr.get_anim();
            if (!anim.destroyed && anim.stack.length > 0) {
                if (anim.stack[0].group == var13.animId) {
                    var var55: Float;
                    var55 = Math.abs(this.owner.spr.frame - cast(propsCount, Int));
                    var15 = cast(propsRange, Float) >= var55;
                } else {
                    var15 = false;
                }
            } else {
                var15 = false;
            }
        }
        if (var15) {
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
        var var1: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; };
        if (chargeF2 > 0.0) {
            var1 = super.get_curSkillInf();
        } else {
            var1 = this.prevSkillInf;
        }
        var var7: Bool;
        if (var1 == null) {
            var7 = false;
        } else {
            var propsCount: Null<Int> = var1.props.count;
            var propsRange: Null<Float> = var1.props.range;
            var anim: AnimManager = this.owner.spr.get_anim();
            if (!anim.destroyed && anim.stack.length > 0) {
                if (anim.stack[0].group == var1.animId) {
                    var var35: Float;
                    var35 = Math.abs(this.owner.spr.frame - cast(propsCount, Int));
                    var7 = cast(propsRange, Float) >= var35;
                } else {
                    var7 = false;
                }
            } else {
                var7 = false;
            }
        }
        if (var7) {
            var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = this.owner.getGlowColorsData();
            colorsData.push({ key: tool.Cooldown.Weapon.WEAPON_GLOW_KEY, inner: cast(super.get_curSkillInf().props.color2, Int) });
            this.owner.setGlowDatas(colorsData, null);
        } else {
            super.setWeaponGlow();
        }
    }
}
