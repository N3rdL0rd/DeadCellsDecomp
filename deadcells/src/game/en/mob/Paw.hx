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
                    var segmentSprite: HSpriteBE;
                    segmentSprite = segment.sprite;
                    var lib2: SpriteLib;
                    lib2 = this.lib;
                    var clawSpriteName2: String;
                    clawSpriteName2 = this.clawSpriteName;
                    var var37: Bool;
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
                            var pivot2: SpritePivot;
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
                        var lib4: SpriteLib;
                        lib4 = segmentSprite.lib;
                        var groupName2: String;
                        groupName2 = segmentSprite.groupName;
                        var var58: LibGroup;
                        if (groupName2 == null) {
                            var58 = lib4.currentGroup;
                        } else {
                            var58 = lib4.groups.get(groupName2);
                        }
                        segmentSprite.group = var58;
                        var lib3: SpriteLib;
                        lib3 = segmentSprite.lib;
                        var groupName3: String;
                        groupName3 = segmentSprite.groupName;
                        var var61: LibGroup;
                        if (groupName3 == null) {
                            var61 = lib3.currentGroup;
                        } else {
                            var61 = lib3.groups.get(groupName3);
                        }
                        var var64: FrameData;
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
            for (i in 0...(this.lastSegmentIndex)) {
                segment = this.chainSegments[i];
                if (segment.sprite.groupName != "paw") {
                    var segmentSprite2: HSpriteBE;
                    segmentSprite2 = segment.sprite;
                    var lib5: SpriteLib;
                    lib5 = this.lib;
                    var random2: Int;
                    random2 = Std.random(5);
                    var var94: Bool;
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
                            var pivot3: SpritePivot;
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
                        var lib6: SpriteLib;
                        lib6 = segmentSprite2.lib;
                        var groupName4: String;
                        groupName4 = segmentSprite2.groupName;
                        var var122: LibGroup;
                        if (groupName4 == null) {
                            var122 = lib6.currentGroup;
                        } else {
                            var122 = lib6.groups.get(groupName4);
                        }
                        segmentSprite2.group = var122;
                        var lib7: SpriteLib;
                        lib7 = segmentSprite2.lib;
                        var groupName5: String;
                        groupName5 = segmentSprite2.groupName;
                        var var127: LibGroup;
                        if (groupName5 == null) {
                            var127 = lib7.currentGroup;
                        } else {
                            var127 = lib7.groups.get(groupName5);
                        }
                        var var130: FrameData;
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
