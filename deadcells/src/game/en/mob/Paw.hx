// This file has been completely decompiled.
package en.mob;

import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSpriteBE;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import shader.GlowKey;

class Paw extends tool.Chain {
    public var hasClaw: Bool;
    public var hasGlow: Bool;
    public var clawSpriteName: String;

    public function new(lib: SpriteLib, nrmTex: h3d.mat.Texture, _hasGlow: Bool = false) {
        super(lib, null, nrmTex != null, nrmTex);
        this.hasGlow = _hasGlow;
        this.clawSpriteName = (this.hasGlow ? "clawGlow" : "claw");
        if (this.hasGlow) {
            (cast this.chainSpriteBatch.addShader(new GlowKey(null)) : GlowKey);
        }
    }

    public function setGlowColor(inner: Int, outer: Int): Void {
        var glowShader: GlowKey = (cast this.chainSpriteBatch.getShader(GlowKey) : GlowKey);
        if (glowShader != null) {
            var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = [{ inner: inner, outer: outer }];
            glowShader.setGlowDatas(colorsData);
        }
    }

    public override function createSegment(_lastsegmentLenght: Null<Int>): tool.Chain.ChainSegment {
        return new tool.Chain.ChainSegment(this, this.segmentLength, this.lib, "paw");
    }

    public override function init(level_: pr.Level, nbInitSegments: Int = 30, _attachedEntity: Entity, layer: Null<Int>): Void {
        super.init(level_, nbInitSegments, _attachedEntity, layer);
        level_.scroller.over(this.chainSpriteBatch);
    }

    public override function tense(): Void {
        var endX: Float = this.getEndX();
        var endY: Float = this.getEndY();
        var startX: Float = this.getStartX();
        var startY: Float = this.getStartY();
        var dist: Float = Math.sqrt((endX - startX) * (endX - startX) + (endY - startY) * (endY - startY));
        var segmentCount: Int = Std.int(dist / this.segmentLength) + 1;
        if (segmentCount < this.minSegmentCount) {
            segmentCount = this.minSegmentCount;
        }
        super.updateNbSegments(segmentCount);
    }

    public override function update(): Void {
        super.update();
        if (this.hasClaw) {
            var segment: tool.Chain.ChainSegment;
            if (this.lastSegmentIndex > 0) {
                segment = this.chainSegments[this.lastSegmentIndex];
                if (segment.sprite.groupName != this.clawSpriteName) {
                    var sprite: HSpriteBE;
                    sprite = segment.sprite;
                    var lib2: SpriteLib;
                    lib2 = this.lib;
                    var clawSpriteName: String;
                    clawSpriteName = this.clawSpriteName;
                    var frameReset:Int;
                    frameReset = 0;
                    var flag: Bool;
                    flag = false;
                    if (lib2 != null && sprite.lib != lib2) {
                        flag = true;
                        if (clawSpriteName == null) {
                            sprite.groupName = null;
                            sprite.group = null;
                            sprite.frameData = null;
                        }
                        if (sprite.allocated && sprite.lib != null) {
                            sprite.lib.removeChild(sprite);
                        }
                        sprite.lib = lib2;
                        if (sprite.allocated) {
                            sprite.lib.addChild(sprite);
                        }
                        if (sprite.pivot.isUndefined) {
                            var pivot2: SpritePivot;
                            pivot2 = sprite.pivot;
                            pivot2.centerFactorX = sprite.lib.defaultCenterX;
                            pivot2.centerFactorY = sprite.lib.defaultCenterY;
                            pivot2.usingFactor = true;
                            pivot2.isUndefined = false;
                            sprite.updateTile();
                        }
                    }
                    if (clawSpriteName != null && clawSpriteName != sprite.groupName) {
                        flag = true;
                        sprite.groupName = clawSpriteName;
                    }
                    if (sprite.frame != frameReset) {
                        flag = true;
                        sprite.frame = frameReset;
                    }
                    if (!sprite.destroyed && sprite.groupName != null && flag) {
                        var lib4: SpriteLib;
                        lib4 = sprite.lib;
                        var groupName2: String;
                        groupName2 = sprite.groupName;
                        var currentGroup: LibGroup = (groupName2 == null ? lib4.currentGroup : lib4.groups.get(groupName2));
                        sprite.group = currentGroup;
                        var lib3: SpriteLib;
                        lib3 = sprite.lib;
                        var groupName3: String;
                        groupName3 = sprite.groupName;
                        var currentGroup2: LibGroup = (groupName3 == null ? lib3.currentGroup : lib3.groups.get(groupName3));
                        var frame: FrameData = (currentGroup2 == null ? null : currentGroup2.frames[frameReset]);
                        sprite.frameData = frame;
                        if (sprite.frameData == null) {
                            throw 'Unknown frame: ${sprite.groupName}(${frameReset})';
                        }
                        sprite.updateTile();
                        if (sprite.onFrameChange != null) {
                            sprite.onFrameChange();
                        }
                    }
                    segment.flipY = Std.random(2) > 0;
                    segment.updateSprite();
                }
            }
            for (i in 0...(this.lastSegmentIndex)) {
                segment = this.chainSegments[i];
                if (segment.sprite.groupName != "paw") {
                    var sprite2: HSpriteBE;
                    sprite2 = segment.sprite;
                    var lib5: SpriteLib;
                    lib5 = this.lib;
                    var random: Int;
                    random = Std.random(5);
                    var flag2: Bool;
                    flag2 = false;
                    if (lib5 != null && sprite2.lib != lib5) {
                        flag2 = true;
                        if (sprite2.allocated && sprite2.lib != null) {
                            sprite2.lib.removeChild(sprite2);
                        }
                        sprite2.lib = lib5;
                        if (sprite2.allocated) {
                            sprite2.lib.addChild(sprite2);
                        }
                        if (sprite2.pivot.isUndefined) {
                            var pivot3: SpritePivot;
                            pivot3 = sprite2.pivot;
                            pivot3.centerFactorX = sprite2.lib.defaultCenterX;
                            pivot3.centerFactorY = sprite2.lib.defaultCenterY;
                            pivot3.usingFactor = true;
                            pivot3.isUndefined = false;
                            sprite2.updateTile();
                        }
                    }
                    if ("paw" != sprite2.groupName) {
                        flag2 = true;
                        sprite2.groupName = "paw";
                    }
                    if (random != sprite2.frame) {
                        flag2 = true;
                        sprite2.frame = random;
                    }
                    if (!sprite2.destroyed && sprite2.groupName != null && flag2) {
                        var lib6: SpriteLib;
                        lib6 = sprite2.lib;
                        var groupName4: String;
                        groupName4 = sprite2.groupName;
                        var currentGroup3: LibGroup = (groupName4 == null ? lib6.currentGroup : lib6.groups.get(groupName4));
                        sprite2.group = currentGroup3;
                        var lib7: SpriteLib;
                        lib7 = sprite2.lib;
                        var groupName5: String;
                        groupName5 = sprite2.groupName;
                        var currentGroup4: LibGroup = (groupName5 == null ? lib7.currentGroup : lib7.groups.get(groupName5));
                        var frame2: FrameData = (currentGroup4 == null ? null : currentGroup4.frames[random]);
                        sprite2.frameData = frame2;
                        if (sprite2.frameData == null) {
                            throw 'Unknown frame: ${sprite2.groupName}($random)';
                        }
                        sprite2.updateTile();
                        if (sprite2.onFrameChange != null) {
                            sprite2.onFrameChange();
                        }
                    }
                    segment.updateSprite();
                }
            }
        }
    }
}
