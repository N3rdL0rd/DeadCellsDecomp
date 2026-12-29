// This file has been completely decompiled.
package en.mob.boss.giant;

import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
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
        var get2: SpriteLib = Assets.lib.get("atlas/giant.atlas");
        var var17: Null<Float> = 0.5;
        var var18: Null<Float> = 0.1;
        var smooth1: Null<Bool> = null;
        var parent1: h2d.Object<Dynamic> = null;
if (var18 == null) {
            var18 = 0.0;
        }
        if (var17 == null) {
            var17 = 0.0;
        }
        var hSprite: HSprite = new HSprite(get2, (hand.right ? "rightArm" : "leftArm"), 0);
        if (parent1 != null) {
            parent1.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var17, Float);
        pivot2.centerFactorY = cast(var18, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (smooth1 != null) {
            hSprite.smooth = smooth1;
        }
        this.upper = hSprite;
        var get3: SpriteLib = Assets.lib.get("atlas/giant.atlas");
        var var101: Null<Float> = 0.5;
        var var31: Null<Float> = 0.9;
        var smooth2: Null<Bool> = null;
        var parent2: h2d.Object<Dynamic> = null;
if (var31 == null) {
            var31 = 0.0;
        }
        if (var101 == null) {
            var101 = 0.0;
        }
        var hSprite2: HSprite = new HSprite(get3, (hand.right ? "rightForeArm" : "leftForeArm"), 0);
        if (parent2 != null) {
            parent2.addChild(hSprite2);
        }
        var pivot3: SpritePivot = hSprite2.pivot;
        pivot3.centerFactorX = cast(var101, Float);
        pivot3.centerFactorY = cast(var31, Float);
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        if (smooth2 != null) {
            hSprite2.smooth = smooth2;
        }
        this.lower = hSprite2;
        var get4: SpriteLib = Assets.lib.get("atlas/giant.atlas");
        var var119: Null<Float> = 0.5;
        var var38: Null<Float> = 0.66;
        var smooth3: Null<Bool> = null;
        var parent3: h2d.Object<Dynamic> = null;
if (var38 == null) {
            var38 = 0.0;
        }
        if (var119 == null) {
            var119 = 0.0;
        }
        var hSprite3: HSprite = new HSprite(get4, (hand.right ? "rightHandBracelet" : "leftHandBracelet"), 0);
        if (parent3 != null) {
            parent3.addChild(hSprite3);
        }
        var pivot4: SpritePivot = hSprite3.pivot;
        pivot4.centerFactorX = cast(var119, Float);
        pivot4.centerFactorY = cast(var38, Float);
        pivot4.usingFactor = true;
        pivot4.isUndefined = false;
        if (smooth3 != null) {
            hSprite3.smooth = smooth3;
        }
        this.bracelet = hSprite3;
        var get5: SpriteLib = Assets.lib.get("atlas/giant.atlas");
        var var137: Null<Float> = 0.5;
        var var45: Null<Float> = 0.1;
        var smooth4: Null<Bool> = null;
        var parent4: h2d.Object<Dynamic> = null;
if (var45 == null) {
            var45 = 0.0;
        }
        if (var137 == null) {
            var137 = 0.0;
        }
        var hSprite4: HSprite = new HSprite(get5, (hand.right ? "rightArmGlow" : "leftArmGlow"), 0);
        if (parent4 != null) {
            parent4.addChild(hSprite4);
        }
        var pivot5: SpritePivot = hSprite4.pivot;
        pivot5.centerFactorX = cast(var137, Float);
        pivot5.centerFactorY = cast(var45, Float);
        pivot5.usingFactor = true;
        pivot5.isUndefined = false;
        if (smooth4 != null) {
            hSprite4.smooth = smooth4;
        }
        this.upperGlow = hSprite4;
        var get6: SpriteLib = Assets.lib.get("atlas/giant.atlas");
        var var155: Null<Float> = 0.5;
        var var52: Null<Float> = 0.9;
        var smooth5: Null<Bool> = null;
        var parent5: h2d.Object<Dynamic> = null;
if (var52 == null) {
            var52 = 0.0;
        }
        if (var155 == null) {
            var155 = 0.0;
        }
        var hSprite5: HSprite = new HSprite(get6, (hand.right ? "rightForeArmGlow" : "leftForeArmGlow"), 0);
        if (parent5 != null) {
            parent5.addChild(hSprite5);
        }
        var pivot6: SpritePivot = hSprite5.pivot;
        pivot6.centerFactorX = cast(var155, Float);
        pivot6.centerFactorY = cast(var52, Float);
        pivot6.usingFactor = true;
        pivot6.isUndefined = false;
        if (smooth5 != null) {
            hSprite5.smooth = smooth5;
        }
        this.lowerGlow = hSprite5;
        var get7: SpriteLib = Assets.lib.get("atlas/giant.atlas");
        var var173: Null<Float> = 0.5;
        var var59: Null<Float> = 0.66;
        var smooth6: Null<Bool> = null;
        var parent6: h2d.Object<Dynamic> = null;
if (var59 == null) {
            var59 = 0.0;
        }
        if (var173 == null) {
            var173 = 0.0;
        }
        var hSprite6: HSprite = new HSprite(get7, (hand.right ? "rightHandBraceletGlow" : "leftHandBraceletGlow"), 0);
        if (parent6 != null) {
            parent6.addChild(hSprite6);
        }
        var pivot7: SpritePivot = hSprite6.pivot;
        pivot7.centerFactorX = cast(var173, Float);
        pivot7.centerFactorY = cast(var59, Float);
        pivot7.usingFactor = true;
        pivot7.isUndefined = false;
        if (smooth6 != null) {
            hSprite6.smooth = smooth6;
        }
        this.braceletGlow = hSprite6;
        (cast this.upperGlow.addShader(this.glowShader) : GlowKey);
        (cast this.lowerGlow.addShader(this.glowShader) : GlowKey);
        (cast this.braceletGlow.addShader(this.glowShader) : GlowKey);
        this.time = 0.0;
        var t: h3d.mat.Texture = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("textures/impulse.png", hxd.res.Image); }) : hxd.res.Image).toTexture();
        t.set_wrap(h3d.mat.Wrap.Repeat);
        this.upperMaskShader = new h3d.shader.AlphaMap(t);
        var upperMaskShaderUvScale__: h3d.Vector = this.upperMaskShader.uvScale__;
        var upper2: HSprite = this.upper;
        var var81: h2d.col.IPoint;
        if (!upper2.destroyed && upper2.lib != null && upper2.groupName != null && upper2.frameData != null) {
            var frameData2: FrameData = upper2.frameData;
            upper2.rawTile.setPosition(frameData2.x, frameData2.y);
            upper2.rawTile.setSize(frameData2.wid, frameData2.hei);
            var realX2: Float = frameData2.realX;
            var realY2: Float = frameData2.realY;
            var realWid2: Float = frameData2.realWid;
            var realHei2: Float = frameData2.realHei;
            var81 = new h2d.col.IPoint();
            var owner6639 = upper2.pivot;
            if (!owner6639.isUndefined && !owner6639.usingFactor) {
                var81.x = -Std.int(upper2.pivot.coordX + realX2);
                var81.y = -Std.int(upper2.pivot.coordY + realY2);
            } else {
                var owner6964 = upper2.pivot;
                if (!owner6964.isUndefined && owner6964.usingFactor) {
                    var81.x = -Std.int(realWid2 * upper2.pivot.centerFactorX + realX2);
                    var81.y = -Std.int(realHei2 * upper2.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = upper2.rawTile.width;
            var rawTileHeight: Float = upper2.rawTile.height;
            var81 = new h2d.col.IPoint();
            var pv1 = upper2.pivot;
            if (!pv1.isUndefined && !pv1.usingFactor) {
                var81.x = -Std.int(upper2.pivot.coordX);
                var81.y = -Std.int(upper2.pivot.coordY);
            } else {
                var pv2 = upper2.pivot;
                if (!pv2.isUndefined && pv2.usingFactor) {
                    var81.x = -Std.int(rawTileWidth * upper2.pivot.centerFactorX);
                    var81.y = -Std.int(rawTileHeight * upper2.pivot.centerFactorY);
                }
            }
        }
        upper2.rawTile.dx = var81.x;
        upper2.rawTile.dy = var81.y;
        upperMaskShaderUvScale__.x = 1.0;
        upperMaskShaderUvScale__.y = upper2.rawTile.height / t.height * 2.0;
        upperMaskShaderUvScale__.z = 0.0;
        upperMaskShaderUvScale__.w = 1.0;
        this.lowerMaskShader = new h3d.shader.AlphaMap(t);
        var lowerMaskShaderUvScale__: h3d.Vector = this.lowerMaskShader.uvScale__;
        var lower2: HSprite = this.lower;
        var var307: h2d.col.IPoint;
        if (!lower2.destroyed && lower2.lib != null && lower2.groupName != null && lower2.frameData != null) {
            var frameData3: FrameData = lower2.frameData;
            lower2.rawTile.setPosition(frameData3.x, frameData3.y);
            lower2.rawTile.setSize(frameData3.wid, frameData3.hei);
            var realX3: Float = frameData3.realX;
            var realY3: Float = frameData3.realY;
            var realWid3: Float = frameData3.realWid;
            var realHei3: Float = frameData3.realHei;
            var307 = new h2d.col.IPoint();
            var owner8916 = lower2.pivot;
            if (!owner8916.isUndefined && !owner8916.usingFactor) {
                var307.x = -Std.int(lower2.pivot.coordX + realX3);
                var307.y = -Std.int(lower2.pivot.coordY + realY3);
            } else {
                var owner9367 = lower2.pivot;
                if (!owner9367.isUndefined && owner9367.usingFactor) {
                    var307.x = -Std.int(realWid3 * lower2.pivot.centerFactorX + realX3);
                    var307.y = -Std.int(realHei3 * lower2.pivot.centerFactorY + realY3);
                }
            }
        } else {
            var rawTileWidth2: Float = lower2.rawTile.width;
            var rawTileHeight2: Float = lower2.rawTile.height;
            var307 = new h2d.col.IPoint();
            var pv3 = lower2.pivot;
            if (!pv3.isUndefined && !pv3.usingFactor) {
                var307.x = -Std.int(lower2.pivot.coordX);
                var307.y = -Std.int(lower2.pivot.coordY);
            } else {
                var pv4 = lower2.pivot;
                if (!pv4.isUndefined && pv4.usingFactor) {
                    var307.x = -Std.int(rawTileWidth2 * lower2.pivot.centerFactorX);
                    var307.y = -Std.int(rawTileHeight2 * lower2.pivot.centerFactorY);
                }
            }
        }
        lower2.rawTile.dx = var307.x;
        lower2.rawTile.dy = var307.y;
        lowerMaskShaderUvScale__.x = 1.0;
        lowerMaskShaderUvScale__.y = lower2.rawTile.height / t.height * 2.0;
        lowerMaskShaderUvScale__.z = 0.0;
        lowerMaskShaderUvScale__.w = 1.0;
        this.braceletMaskShader = new h3d.shader.AlphaMap(t);
        var braceletMaskShaderUvScale__: h3d.Vector = this.braceletMaskShader.uvScale__;
        var bracelet2: HSprite = this.bracelet;
        var var408: h2d.col.IPoint;
        if (!bracelet2.destroyed && bracelet2.lib != null && bracelet2.groupName != null && bracelet2.frameData != null) {
            var frameData4: FrameData = bracelet2.frameData;
            bracelet2.rawTile.setPosition(frameData4.x, frameData4.y);
            bracelet2.rawTile.setSize(frameData4.wid, frameData4.hei);
            var realX4: Float = frameData4.realX;
            var realY4: Float = frameData4.realY;
            var realWid4: Float = frameData4.realWid;
            var realHei4: Float = frameData4.realHei;
            var408 = new h2d.col.IPoint();
            var owner11244 = bracelet2.pivot;
            if (!owner11244.isUndefined && !owner11244.usingFactor) {
                var408.x = -Std.int(bracelet2.pivot.coordX + realX4);
                var408.y = -Std.int(bracelet2.pivot.coordY + realY4);
            } else {
                var owner11751 = bracelet2.pivot;
                if (!owner11751.isUndefined && owner11751.usingFactor) {
                    var408.x = -Std.int(realWid4 * bracelet2.pivot.centerFactorX + realX4);
                    var408.y = -Std.int(realHei4 * bracelet2.pivot.centerFactorY + realY4);
                }
            }
        } else {
            var rawTileWidth3: Float = bracelet2.rawTile.width;
            var rawTileHeight3: Float = bracelet2.rawTile.height;
            var408 = new h2d.col.IPoint();
            var pv5 = bracelet2.pivot;
            if (!pv5.isUndefined && !pv5.usingFactor) {
                var408.x = -Std.int(bracelet2.pivot.coordX);
                var408.y = -Std.int(bracelet2.pivot.coordY);
            } else {
                var pv6 = bracelet2.pivot;
                if (!pv6.isUndefined && pv6.usingFactor) {
                    var408.x = -Std.int(rawTileWidth3 * bracelet2.pivot.centerFactorX);
                    var408.y = -Std.int(rawTileHeight3 * bracelet2.pivot.centerFactorY);
                }
            }
        }
        bracelet2.rawTile.dx = var408.x;
        bracelet2.rawTile.dy = var408.y;
        braceletMaskShaderUvScale__.x = 1.0;
        braceletMaskShaderUvScale__.y = bracelet2.rawTile.height / t.height * 2.0;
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
        var upperMaskShaderUvDelta__: h3d.Vector = this.upperMaskShader.uvDelta__;
        upperMaskShaderUvDelta__.x = 0.0;
        upperMaskShaderUvDelta__.y = this.time * 0.015;
        upperMaskShaderUvDelta__.z = 0.0;
        upperMaskShaderUvDelta__.w = 1.0;
        var lowerMaskShaderUvDelta__: h3d.Vector = this.lowerMaskShader.uvDelta__;
        lowerMaskShaderUvDelta__.x = 0.0;
        lowerMaskShaderUvDelta__.y = this.time * 0.015;
        lowerMaskShaderUvDelta__.z = 0.0;
        lowerMaskShaderUvDelta__.w = 1.0;
        var braceletMaskShaderUvDelta__: h3d.Vector = this.braceletMaskShader.uvDelta__;
        braceletMaskShaderUvDelta__.x = 0.0;
        braceletMaskShaderUvDelta__.y = this.time * 0.015;
        braceletMaskShaderUvDelta__.z = 0.0;
        braceletMaskShaderUvDelta__.w = 1.0;
        var upperMaskShaderUvScale__: h3d.Vector = this.upperMaskShader.uvScale__;
        upperMaskShaderUvScale__.x = 0.0;
        upperMaskShaderUvScale__.y = this.impulseDir;
        upperMaskShaderUvScale__.z = 0.0;
        upperMaskShaderUvScale__.w = 1.0;
        var lowerMaskShaderUvScale__: h3d.Vector = this.lowerMaskShader.uvScale__;
        lowerMaskShaderUvScale__.x = 0.0;
        lowerMaskShaderUvScale__.y = this.impulseDir;
        lowerMaskShaderUvScale__.z = 0.0;
        lowerMaskShaderUvScale__.w = 1.0;
        var braceletMaskShaderUvScale__: h3d.Vector = this.braceletMaskShader.uvScale__;
        braceletMaskShaderUvScale__.x = 0.0;
        braceletMaskShaderUvScale__.y = this.impulseDir;
        braceletMaskShaderUvScale__.z = 0.0;
        braceletMaskShaderUvScale__.w = 1.0;
        var hand2: en.mob.boss.giant.HandBase = this.hand;
        var handX: Float = hand2.spr.x + (hand2.right ? -11 : 11);
        if (hand2.spr.get_anim() != null) {
            var anim: AnimManager = hand2.spr.get_anim();
            var var13: String = (!anim.destroyed && anim.stack.length > 0 ? anim.stack[0].group : null);
            if (var13 != "leftHandClosed" && var13 != "rightHandClosed") {
                if (var13 == "leftOpenToClose" || var13 == "rightOpenToClose") {
                    var sprX: Float;
                    sprX = hand2.spr.x;
                    var var110: Int;
                    var110 = (hand2.right ? 30 : -30);
                    var playRatio: Float;
                    playRatio = hand2.spr.get_anim().getPlayRatio();
                    handX = sprX + var110 * playRatio;
                }
            } else {
                handX = hand2.spr.x + (hand2.right ? 30 : -30);
            }
        }
        var hand3: en.mob.boss.giant.HandBase = this.hand;
        var handY: Float = hand3.spr.y + 22.0;
        if (hand3.isChargingSkill("chargeSuper") || hand3.cd.fastCheck.exists(20971520)) {
            handY += 12.0;
        }
        var leftWid: Float = this.hand.getArmAttachPoint().x - this.giant.combatZoneCXMin * 24;
        var rightWid: Float = this.giant.combatZoneCWid * 24 - leftWid;
        var upperQX: Float = (handX < this.hand.getArmAttachPoint().x ? (handX - this.hand.getArmAttachPoint().x) / leftWid : (handX - this.hand.getArmAttachPoint().x) / rightWid);
        var var143: Float = (handX < this.hand.getArmAttachPoint().x ? -1.0 : 0.0);
        var var146: Float = (handX < this.hand.getArmAttachPoint().x ? 0.0 : 1.0);
        var var147: Float;
        if (upperQX < var143) {
            var147 = var143;
        } else {
            if (var146 < upperQX) {
                var147 = var146;
            } else {
                var147 = upperQX;
            }
        }
        upperQX = var147;
        var upperA: Float;
        if (upperQX < 0.0) {
            var angleLeft2: Float = this.angleLeft;
            upperA = (this.angleMid - angleLeft2) * (upperQX + 1.0) + angleLeft2;
        } else {
            var angleMid2: Float = this.angleMid;
            upperA = (this.angleRight - angleMid2) * upperQX + angleMid2;
        }
        var var162: Float = this.hand.get_idleY() - this.hand.spr.y;
        var var171: Int = (this.hand.giant.combatZoneCYMax - 1 + 1) * 24;
        var idleY: Float = this.hand.get_idleY();
        var upperQY: Float = var162 / (var171 - idleY);
        upperA += upperQY * 0.07 * (this.hand.right ? -1 : 1);
        var upper2: HSprite = this.upper;
        var x2: Float = this.hand.getArmAttachPoint().x;
        var y2: Float = this.hand.getArmAttachPoint().y;
        upper2.posChanged = true;
        upper2.x = x2;
        upper2.posChanged = true;
        upper2.y = y2;
        var upper3: HSprite = this.upper;
        upper3.posChanged = true;
        upper3.rotation = upperA - Math.PI / 2.0;
        var lower2: HSprite = this.lower;
        lower2.posChanged = true;
        lower2.x = handX;
        lower2.posChanged = true;
        lower2.y = handY;
        var lowerTargetX: Float = this.hand.getArmAttachPoint().x + Math.cos(upperA) * en.mob.boss.giant.Arm.UPPER_LEN;
        var lowerTargetY: Float = this.hand.getArmAttachPoint().y + Math.sin(upperA) * en.mob.boss.giant.Arm.UPPER_LEN;
        var lowerDX: Float = handX - lowerTargetX;
        var lowerDY: Float = handY - lowerTargetY;
        var lower3: HSprite = this.lower;
        var var41: Float = Math.atan2(lowerDY, lowerDX);
        lower3.posChanged = true;
        lower3.rotation = var41 - Math.PI / 2.0;
        var bracelet2: HSprite = this.bracelet;
        bracelet2.posChanged = true;
        bracelet2.x = handX;
        bracelet2.posChanged = true;
        bracelet2.y = handY;
        var bracelet3: HSprite = this.bracelet;
        bracelet3.posChanged = true;
        bracelet3.rotation = this.lower.rotation;
        var upperGlow2: HSprite = this.upperGlow;
        upperGlow2.posChanged = true;
        upperGlow2.x = this.upper.x;
        upperGlow2.posChanged = true;
        upperGlow2.y = this.upper.y;
        var lowerGlow2: HSprite = this.lowerGlow;
        lowerGlow2.posChanged = true;
        lowerGlow2.x = this.lower.x;
        lowerGlow2.posChanged = true;
        lowerGlow2.y = this.lower.y;
        var braceletGlow2: HSprite = this.braceletGlow;
        braceletGlow2.posChanged = true;
        braceletGlow2.x = this.bracelet.x;
        braceletGlow2.posChanged = true;
        braceletGlow2.y = this.bracelet.y;
        var upperGlow3: HSprite = this.upperGlow;
        upperGlow3.posChanged = true;
        upperGlow3.rotation = this.upper.rotation;
        var lowerGlow3: HSprite = this.lowerGlow;
        lowerGlow3.posChanged = true;
        lowerGlow3.rotation = this.lower.rotation;
        var braceletGlow3: HSprite = this.braceletGlow;
        braceletGlow3.posChanged = true;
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
