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
            var var9: hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = new hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>(1);
            var9[0] = cast { inner: inner, outer: outer };
            var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = cast hl.types.ArrayObj.alloc(var9);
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
        var segment: tool.Chain.ChainSegment;
        var segmentSprite: HSpriteBE;
        var lib2: SpriteLib;
        var clawSpriteName2: String;
        var var37: Bool;
        var pivot2: SpritePivot;
        var lib4: SpriteLib;
        var groupName2: String;
        var var58: LibGroup;
        var lib3: SpriteLib;
        var groupName3: String;
        var var61: LibGroup;
        var var64: FrameData;
        var segmentSprite2: HSpriteBE;
        var lib5: SpriteLib;
        var random2: Int;
        var var94: Bool;
        var pivot3: SpritePivot;
        var lib6: SpriteLib;
        var groupName4: String;
        var var122: LibGroup;
        var lib7: SpriteLib;
        var groupName5: String;
        var var127: LibGroup;
        var var130: FrameData;
        super.update();
        if (this.hasClaw) {
            if (this.lastSegmentIndex > 0) {
                segment = this.chainSegments[this.lastSegmentIndex];
                if (segment.sprite.groupName != this.clawSpriteName) {
                    segmentSprite = segment.sprite;
                    lib2 = this.lib;
                    clawSpriteName2 = this.clawSpriteName;
                    var37 = false;
                    if (lib2 != null && segmentSprite.lib != lib2) {
                        var37 = true;
                        if (clawSpriteName2 == null) {
                            segmentSprite.groupName = null;
                            segmentSprite.group = null;
                            segmentSprite.frameData = null;
                        }
                        if (segmentSprite.allocated && segmentSprite.lib != null) {
                            segmentSprite.lib.removeChild(segmentSprite);
                        }
                        segmentSprite.lib = lib2;
                        if (segmentSprite.allocated) {
                            segmentSprite.lib.addChild(segmentSprite);
                        }
                        if (segmentSprite.pivot.isUndefined) {
                            pivot2 = segmentSprite.pivot;
                            pivot2.centerFactorX = segmentSprite.lib.defaultCenterX;
                            pivot2.centerFactorY = segmentSprite.lib.defaultCenterY;
                            pivot2.usingFactor = true;
                            pivot2.isUndefined = false;
                            segmentSprite.updateTile();
                        }
                    }
                    if (clawSpriteName2 != null && clawSpriteName2 != segmentSprite.groupName) {
                        var37 = true;
                        segmentSprite.groupName = clawSpriteName2;
                    }
                    if (segmentSprite.frame != 0) {
                        var37 = true;
                        segmentSprite.frame = 0;
                    }
                    if (!segmentSprite.destroyed && segmentSprite.groupName != null && var37) {
                        lib4 = segmentSprite.lib;
                        groupName2 = segmentSprite.groupName;
                        if (groupName2 == null) {
                            var58 = lib4.currentGroup;
                        } else {
                            var58 = lib4.groups.get(groupName2);
                        }
                        segmentSprite.group = var58;
                        lib3 = segmentSprite.lib;
                        groupName3 = segmentSprite.groupName;
                        if (groupName3 == null) {
                            var61 = lib3.currentGroup;
                        } else {
                            var61 = lib3.groups.get(groupName3);
                        }
                        if (var61 == null) {
                            var64 = null;
                        } else {
                            var64 = var61.frames[0];
                        }
                        segmentSprite.frameData = var64;
                        if (segmentSprite.frameData == null) {
                            throw 'Unknown frame: ${segmentSprite.groupName}(${0})';
                        }
                        segmentSprite.updateTile();
                        if (segmentSprite.onFrameChange != null) {
                            segmentSprite.onFrameChange();
                        }
                    }
                    segment.flipY = Std.random(2) > 0;
                    segment.updateSprite();
                }
            }
            var lastSegmentIndex2: Int = this.lastSegmentIndex;
            for (i in 0...lastSegmentIndex2) {
                segment = this.chainSegments[i];
                if (segment.sprite.groupName != "paw") {
                    segmentSprite2 = segment.sprite;
                    lib5 = this.lib;
                    random2 = Std.random(5);
                    var94 = false;
                    if (lib5 != null && segmentSprite2.lib != lib5) {
                        var94 = true;
                        if (segmentSprite2.allocated && segmentSprite2.lib != null) {
                            segmentSprite2.lib.removeChild(segmentSprite2);
                        }
                        segmentSprite2.lib = lib5;
                        if (segmentSprite2.allocated) {
                            segmentSprite2.lib.addChild(segmentSprite2);
                        }
                        if (segmentSprite2.pivot.isUndefined) {
                            pivot3 = segmentSprite2.pivot;
                            pivot3.centerFactorX = segmentSprite2.lib.defaultCenterX;
                            pivot3.centerFactorY = segmentSprite2.lib.defaultCenterY;
                            pivot3.usingFactor = true;
                            pivot3.isUndefined = false;
                            segmentSprite2.updateTile();
                        }
                    }
                    if (segmentSprite2.groupName != "paw") {
                        var94 = true;
                        segmentSprite2.groupName = "paw";
                    }
                    if (random2 != segmentSprite2.frame) {
                        var94 = true;
                        segmentSprite2.frame = random2;
                    }
                    if (!segmentSprite2.destroyed && segmentSprite2.groupName != null && var94) {
                        lib6 = segmentSprite2.lib;
                        groupName4 = segmentSprite2.groupName;
                        if (groupName4 == null) {
                            var122 = lib6.currentGroup;
                        } else {
                            var122 = lib6.groups.get(groupName4);
                        }
                        segmentSprite2.group = var122;
                        lib7 = segmentSprite2.lib;
                        groupName5 = segmentSprite2.groupName;
                        if (groupName5 == null) {
                            var127 = lib7.currentGroup;
                        } else {
                            var127 = lib7.groups.get(groupName5);
                        }
                        if (var127 == null) {
                            var130 = null;
                        } else {
                            var130 = var127.frames[random2];
                        }
                        segmentSprite2.frameData = var130;
                        if (segmentSprite2.frameData == null) {
                            throw 'Unknown frame: ${segmentSprite2.groupName}($random2)';
                        }
                        segmentSprite2.updateTile();
                        if (segmentSprite2.onFrameChange != null) {
                            segmentSprite2.onFrameChange();
                        }
                    }
                    segment.updateSprite();
                }
            }
        }
    }
}
