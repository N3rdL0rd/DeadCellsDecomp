// This file has been completely decompiled.
package en.mob.boss.giant;

import libs.heaps.slib.AnimManager;
import libs.heaps.slib.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpritePivot;
import shader.GlowKey;

class Arm {
    public static var UPPER_LEN: Int = 300;

    public var upper: HSprite;
    public var lower: HSprite;
    public var bracelet: HSprite;
    public var angleLeft: Float;
    public var angleMid: Float;
    public var angleRight: Float;
    public var giant: en.mob.boss.Giant;
    public var hand: en.mob.boss.giant.HandBase;
    public var time: Float;
    public var upperGlow: HSprite;
    public var lowerGlow: HSprite;
    public var braceletGlow: HSprite;
    public var upperMaskShader: h3d.shader.AlphaMap;
    public var lowerMaskShader: h3d.shader.AlphaMap;
    public var braceletMaskShader: h3d.shader.AlphaMap;
    public var glowShader: GlowKey;
    public var impulseDir: Int;

    public function new(giant: en.mob.boss.Giant, hand: en.mob.boss.giant.HandBase) {
        this.giant = giant;
        this.hand = hand;
        var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = [{ inner: 15554833, outer: 15026451 }];
        this.glowShader = new GlowKey(colorsData);
        var lib: SpriteLib = Assets.lib.get("atlas/giant.atlas");
        var hSprite: HSprite = lib.h_get((hand.right ? "rightArm" : "leftArm"), 0.5, 0.1);
        this.upper = hSprite;
        var lib2: SpriteLib = Assets.lib.get("atlas/giant.atlas");
        var hSprite2: HSprite = lib2.h_get((hand.right ? "rightForeArm" : "leftForeArm"), 0.5, 0.9);
        this.lower = hSprite2;
        var lib3: SpriteLib = Assets.lib.get("atlas/giant.atlas");
        var hSprite3: HSprite = lib3.h_get((hand.right ? "rightHandBracelet" : "leftHandBracelet"), 0.5, 0.66);
        this.bracelet = hSprite3;
        var lib4: SpriteLib = Assets.lib.get("atlas/giant.atlas");
        var hSprite4: HSprite = lib4.h_get((hand.right ? "rightArmGlow" : "leftArmGlow"), 0.5, 0.1);
        this.upperGlow = hSprite4;
        var lib5: SpriteLib = Assets.lib.get("atlas/giant.atlas");
        var hSprite5: HSprite = lib5.h_get((hand.right ? "rightForeArmGlow" : "leftForeArmGlow"), 0.5, 0.9);
        this.lowerGlow = hSprite5;
        var lib6: SpriteLib = Assets.lib.get("atlas/giant.atlas");
        var hSprite6: HSprite = lib6.h_get((hand.right ? "rightHandBraceletGlow" : "leftHandBraceletGlow"), 0.5, 0.66);
        this.braceletGlow = hSprite6;
        (cast this.upperGlow.addShader(this.glowShader) : GlowKey);
        (cast this.lowerGlow.addShader(this.glowShader) : GlowKey);
        (cast this.braceletGlow.addShader(this.glowShader) : GlowKey);
        this.time = 0.0;
        var t: h3d.mat.Texture = hxd.Res.textures.impulse.toTexture();
        t.set_wrap(h3d.mat.Data.Wrap.Repeat);
        this.upperMaskShader = new h3d.shader.AlphaMap(t);
        var upperMaskShaderUvScale__: h3d.Vector = this.upperMaskShader.uvScale;
        var upper: HSprite = this.upper;
        var iPoint: h2d.col.IPoint;
        if (!upper.destroyed && upper.lib != null && upper.groupName != null && upper.frameData != null) {
            var frameData2: FrameData = upper.frameData;
            upper.rawTile.setPosition(frameData2.x, frameData2.y);
            upper.rawTile.setSize(frameData2.wid, frameData2.hei);
            var realX2: Float = frameData2.realX;
            var realY2: Float = frameData2.realY;
            var realWid2: Float = frameData2.realWid;
            var realHei2: Float = frameData2.realHei;
            iPoint = new h2d.col.IPoint();
            var owner6639 = upper.pivot;
            if (!owner6639.isUndefined && !owner6639.usingFactor) {
                iPoint.x = -Std.int(upper.pivot.coordX + realX2);
                iPoint.y = -Std.int(upper.pivot.coordY + realY2);
            } else {
                var owner6964 = upper.pivot;
                if (!owner6964.isUndefined && owner6964.usingFactor) {
                    iPoint.x = -Std.int(realWid2 * upper.pivot.centerFactorX + realX2);
                    iPoint.y = -Std.int(realHei2 * upper.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = upper.rawTile.width;
            var rawTileHeight: Float = upper.rawTile.height;
            iPoint = new h2d.col.IPoint();
            var pv1 = upper.pivot;
            if (!pv1.isUndefined && !pv1.usingFactor) {
                iPoint.x = -Std.int(upper.pivot.coordX);
                iPoint.y = -Std.int(upper.pivot.coordY);
            } else {
                var pv2 = upper.pivot;
                if (!pv2.isUndefined && pv2.usingFactor) {
                    iPoint.x = -Std.int(rawTileWidth * upper.pivot.centerFactorX);
                    iPoint.y = -Std.int(rawTileHeight * upper.pivot.centerFactorY);
                }
            }
        }
        upper.rawTile.dx = iPoint.x;
        upper.rawTile.dy = iPoint.y;
        upperMaskShaderUvScale__.x = 1.0;
        upperMaskShaderUvScale__.y = upper.rawTile.height / t.height * 2.0;
        upperMaskShaderUvScale__.z = 0.0;
        upperMaskShaderUvScale__.w = 1.0;
        this.lowerMaskShader = new h3d.shader.AlphaMap(t);
        var lowerMaskShaderUvScale__: h3d.Vector = this.lowerMaskShader.uvScale;
        var lower: HSprite = this.lower;
        var iPoint2: h2d.col.IPoint;
        if (!lower.destroyed && lower.lib != null && lower.groupName != null && lower.frameData != null) {
            var frameData3: FrameData = lower.frameData;
            lower.rawTile.setPosition(frameData3.x, frameData3.y);
            lower.rawTile.setSize(frameData3.wid, frameData3.hei);
            var realX3: Float = frameData3.realX;
            var realY3: Float = frameData3.realY;
            var realWid3: Float = frameData3.realWid;
            var realHei3: Float = frameData3.realHei;
            iPoint2 = new h2d.col.IPoint();
            var owner8916 = lower.pivot;
            if (!owner8916.isUndefined && !owner8916.usingFactor) {
                iPoint2.x = -Std.int(lower.pivot.coordX + realX3);
                iPoint2.y = -Std.int(lower.pivot.coordY + realY3);
            } else {
                var owner9367 = lower.pivot;
                if (!owner9367.isUndefined && owner9367.usingFactor) {
                    iPoint2.x = -Std.int(realWid3 * lower.pivot.centerFactorX + realX3);
                    iPoint2.y = -Std.int(realHei3 * lower.pivot.centerFactorY + realY3);
                }
            }
        } else {
            var rawTileWidth2: Float = lower.rawTile.width;
            var rawTileHeight2: Float = lower.rawTile.height;
            iPoint2 = new h2d.col.IPoint();
            var pv3 = lower.pivot;
            if (!pv3.isUndefined && !pv3.usingFactor) {
                iPoint2.x = -Std.int(lower.pivot.coordX);
                iPoint2.y = -Std.int(lower.pivot.coordY);
            } else {
                var pv4 = lower.pivot;
                if (!pv4.isUndefined && pv4.usingFactor) {
                    iPoint2.x = -Std.int(rawTileWidth2 * lower.pivot.centerFactorX);
                    iPoint2.y = -Std.int(rawTileHeight2 * lower.pivot.centerFactorY);
                }
            }
        }
        lower.rawTile.dx = iPoint2.x;
        lower.rawTile.dy = iPoint2.y;
        lowerMaskShaderUvScale__.x = 1.0;
        lowerMaskShaderUvScale__.y = lower.rawTile.height / t.height * 2.0;
        lowerMaskShaderUvScale__.z = 0.0;
        lowerMaskShaderUvScale__.w = 1.0;
        this.braceletMaskShader = new h3d.shader.AlphaMap(t);
        var braceletMaskShaderUvScale__: h3d.Vector = this.braceletMaskShader.uvScale;
        var bracelet: HSprite = this.bracelet;
        var iPoint3: h2d.col.IPoint;
        if (!bracelet.destroyed && bracelet.lib != null && bracelet.groupName != null && bracelet.frameData != null) {
            var frameData4: FrameData = bracelet.frameData;
            bracelet.rawTile.setPosition(frameData4.x, frameData4.y);
            bracelet.rawTile.setSize(frameData4.wid, frameData4.hei);
            var realX4: Float = frameData4.realX;
            var realY4: Float = frameData4.realY;
            var realWid4: Float = frameData4.realWid;
            var realHei4: Float = frameData4.realHei;
            iPoint3 = new h2d.col.IPoint();
            var owner11244 = bracelet.pivot;
            if (!owner11244.isUndefined && !owner11244.usingFactor) {
                iPoint3.x = -Std.int(bracelet.pivot.coordX + realX4);
                iPoint3.y = -Std.int(bracelet.pivot.coordY + realY4);
            } else {
                var owner11751 = bracelet.pivot;
                if (!owner11751.isUndefined && owner11751.usingFactor) {
                    iPoint3.x = -Std.int(realWid4 * bracelet.pivot.centerFactorX + realX4);
                    iPoint3.y = -Std.int(realHei4 * bracelet.pivot.centerFactorY + realY4);
                }
            }
        } else {
            var rawTileWidth3: Float = bracelet.rawTile.width;
            var rawTileHeight3: Float = bracelet.rawTile.height;
            iPoint3 = new h2d.col.IPoint();
            var pv5 = bracelet.pivot;
            if (!pv5.isUndefined && !pv5.usingFactor) {
                iPoint3.x = -Std.int(bracelet.pivot.coordX);
                iPoint3.y = -Std.int(bracelet.pivot.coordY);
            } else {
                var pv6 = bracelet.pivot;
                if (!pv6.isUndefined && pv6.usingFactor) {
                    iPoint3.x = -Std.int(rawTileWidth3 * bracelet.pivot.centerFactorX);
                    iPoint3.y = -Std.int(rawTileHeight3 * bracelet.pivot.centerFactorY);
                }
            }
        }
        bracelet.rawTile.dx = iPoint3.x;
        bracelet.rawTile.dy = iPoint3.y;
        braceletMaskShaderUvScale__.x = 1.0;
        braceletMaskShaderUvScale__.y = bracelet.rawTile.height / t.height * 2.0;
        braceletMaskShaderUvScale__.z = 0.0;
        braceletMaskShaderUvScale__.w = 1.0;
        (cast this.upperGlow.addShader(this.upperMaskShader) : h3d.shader.AlphaMap);
        (cast this.lowerGlow.addShader(this.lowerMaskShader) : h3d.shader.AlphaMap);
        (cast this.braceletGlow.addShader(this.braceletMaskShader) : h3d.shader.AlphaMap);
        this.angleLeft = (hand.right ? 0.66 : 0.7) * Math.PI;
        this.angleMid = (hand.right ? 0.33 : 0.66) * Math.PI;
        this.angleRight = (hand.right ? 0.3 : 0.33) * Math.PI;
        this.setGlowAlpha(0.0, 1);
    }

    public function setVisibility(v: Bool): Bool {
        this.upper.set_visible(v);
        this.lower.set_visible(v);
        this.bracelet.set_visible(v);
        this.upperGlow.set_visible(v);
        this.lowerGlow.set_visible(v);
        this.braceletGlow.set_visible(v);
        return v;
    }

    public function show(): Void {
        this.setVisibility(true);
    }

    public function hide(): Void {
        this.setVisibility(false);
    }

    public function setGlowAlpha(v: Float, dir: Int): Void {
        this.upperGlow.alpha = v;
        this.lowerGlow.alpha = v;
        this.braceletGlow.alpha = v;
        this.impulseDir = dir;
    }

    public function postUpdate(dt: Float): Void {
        this.time += dt;
        var upperMaskShaderUvDelta__: h3d.Vector = this.upperMaskShader.uvDelta;
        upperMaskShaderUvDelta__.x = 0.0;
        upperMaskShaderUvDelta__.y = this.time * 0.015;
        upperMaskShaderUvDelta__.z = 0.0;
        upperMaskShaderUvDelta__.w = 1.0;
        var lowerMaskShaderUvDelta__: h3d.Vector = this.lowerMaskShader.uvDelta;
        lowerMaskShaderUvDelta__.x = 0.0;
        lowerMaskShaderUvDelta__.y = this.time * 0.015;
        lowerMaskShaderUvDelta__.z = 0.0;
        lowerMaskShaderUvDelta__.w = 1.0;
        var braceletMaskShaderUvDelta__: h3d.Vector = this.braceletMaskShader.uvDelta;
        braceletMaskShaderUvDelta__.x = 0.0;
        braceletMaskShaderUvDelta__.y = this.time * 0.015;
        braceletMaskShaderUvDelta__.z = 0.0;
        braceletMaskShaderUvDelta__.w = 1.0;
        var upperMaskShaderUvScale__: h3d.Vector = this.upperMaskShader.uvScale;
        upperMaskShaderUvScale__.x = 0.0;
        upperMaskShaderUvScale__.y = this.impulseDir;
        upperMaskShaderUvScale__.z = 0.0;
        upperMaskShaderUvScale__.w = 1.0;
        var lowerMaskShaderUvScale__: h3d.Vector = this.lowerMaskShader.uvScale;
        lowerMaskShaderUvScale__.x = 0.0;
        lowerMaskShaderUvScale__.y = this.impulseDir;
        lowerMaskShaderUvScale__.z = 0.0;
        lowerMaskShaderUvScale__.w = 1.0;
        var braceletMaskShaderUvScale__: h3d.Vector = this.braceletMaskShader.uvScale;
        braceletMaskShaderUvScale__.x = 0.0;
        braceletMaskShaderUvScale__.y = this.impulseDir;
        braceletMaskShaderUvScale__.z = 0.0;
        braceletMaskShaderUvScale__.w = 1.0;
        var hand2: en.mob.boss.giant.HandBase = this.hand;
        var handX: Float = hand2.spr.x + (hand2.right ? -11 : 11);
        if (hand2.spr.get_anim() != null) {
            var anim: AnimManager = hand2.spr.get_anim();
            var group: String = (!anim.destroyed && anim.stack.length > 0 ? anim.stack[0].group : null);
            if (group != "leftHandClosed" && group != "rightHandClosed") {
                if (group == "leftOpenToClose" || group == "rightOpenToClose") {
                    var sprX: Float;
                    sprX = hand2.spr.x;
                    var n: Int;
                    n = (hand2.right ? 30 : -30);
                    var playRatio: Float;
                    playRatio = hand2.spr.get_anim().getPlayRatio();
                    handX = sprX + n * playRatio;
                }
            } else {
                handX = hand2.spr.x + (hand2.right ? 30 : -30);
            }
        }
        var hand3: en.mob.boss.giant.HandBase = this.hand;
        var handY: Float = hand3.spr.y + 22.0;
        if (hand3.isChargingSkill("chargeSuper") || hand3.cd.has("superCharged")) {
            handY += 12.0;
        }
        var leftWid: Float = this.hand.getArmAttachPoint().x - this.giant.combatZoneCXMin * 24;
        var rightWid: Float = this.giant.combatZoneCWid * 24 - leftWid;
        var upperQX: Float = (handX < this.hand.getArmAttachPoint().x ? (handX - this.hand.getArmAttachPoint().x) / leftWid : (handX - this.hand.getArmAttachPoint().x) / rightWid);
        var value: Float = (handX < this.hand.getArmAttachPoint().x ? -1.0 : 0.0);
        var value2: Float = (handX < this.hand.getArmAttachPoint().x ? 0.0 : 1.0);
        var value3: Float;
        if (upperQX < value) {
            value3 = value;
        } else {
            if (value2 < upperQX) {
                value3 = value2;
            } else {
                value3 = upperQX;
            }
        }
        upperQX = value3;
        var upperA: Float;
        if (upperQX < 0.0) {
            var angleLeft: Float = this.angleLeft;
            upperA = (this.angleMid - angleLeft) * (upperQX + 1.0) + angleLeft;
        } else {
            var angleMid: Float = this.angleMid;
            upperA = (this.angleRight - angleMid) * upperQX + angleMid;
        }
        var value4: Float = this.hand.get_idleY() - this.hand.spr.y;
        var nextPrevCombatZoneCYMaxPx: Int = (this.hand.giant.combatZoneCYMax - 1 + 1) * 24;
        var idleY: Float = this.hand.get_idleY();
        var upperQY: Float = value4 / (nextPrevCombatZoneCYMaxPx - idleY);
        upperA += upperQY * 0.07 * (this.hand.right ? -1 : 1);
        var upper2: HSprite = this.upper;
        var x2: Float = this.hand.getArmAttachPoint().x;
        var y2: Float = this.hand.getArmAttachPoint().y;
        upper2.x = x2;
        upper2.y = y2;
        var upper3: HSprite = this.upper;
        upper3.rotation = upperA - Math.PI / 2.0;
        var lower2: HSprite = this.lower;
        lower2.x = handX;
        lower2.y = handY;
        var lowerTargetX: Float = this.hand.getArmAttachPoint().x + Math.cos(upperA) * en.mob.boss.giant.Arm.UPPER_LEN;
        var lowerTargetY: Float = this.hand.getArmAttachPoint().y + Math.sin(upperA) * en.mob.boss.giant.Arm.UPPER_LEN;
        var lowerDX: Float = handX - lowerTargetX;
        var lowerDY: Float = handY - lowerTargetY;
        var lower3: HSprite = this.lower;
        var ang: Float = Math.atan2(lowerDY, lowerDX);
        lower3.rotation = ang - Math.PI / 2.0;
        var bracelet2: HSprite = this.bracelet;
        bracelet2.x = handX;
        bracelet2.y = handY;
        var bracelet3: HSprite = this.bracelet;
        bracelet3.rotation = this.lower.rotation;
        var upperGlow2: HSprite = this.upperGlow;
        upperGlow2.x = this.upper.x;
        upperGlow2.y = this.upper.y;
        var lowerGlow2: HSprite = this.lowerGlow;
        lowerGlow2.x = this.lower.x;
        lowerGlow2.y = this.lower.y;
        var braceletGlow2: HSprite = this.braceletGlow;
        braceletGlow2.x = this.bracelet.x;
        braceletGlow2.y = this.bracelet.y;
        var upperGlow3: HSprite = this.upperGlow;
        upperGlow3.rotation = this.upper.rotation;
        var lowerGlow3: HSprite = this.lowerGlow;
        lowerGlow3.rotation = this.lower.rotation;
        var braceletGlow3: HSprite = this.braceletGlow;
        braceletGlow3.rotation = this.bracelet.rotation;
    }

    public function addToBody(body: h2d.Layers, isBehind: Bool = false): Void {
        body.addChildAt(this.upper, (isBehind ? 0 : 10));
        body.addChildAt(this.upperGlow, (isBehind ? 0 : 10));
        body.addChildAt(this.lower, (isBehind ? 17 : 22));
        body.addChildAt(this.lowerGlow, (isBehind ? 17 : 22));
        body.addChildAt(this.bracelet, (isBehind ? 19 : 24));
        body.addChildAt(this.braceletGlow, (isBehind ? 19 : 24));
    }
}
