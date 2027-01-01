// This file has been completely decompiled.
package en.mob;

import libs.heaps.slib.SpriteLib;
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

    public override function init(level: pr.Level, nbInitSegments: Int = 30, _attachedEntity: Entity, layer: Null<Int>): Void {
        super.init(level, nbInitSegments, _attachedEntity, layer);
        level.scroller.over(this.chainSpriteBatch);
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

class AnimatedPaw {
    public var paw: en.mob.Paw;
    public var anchoredPoint: tool.FPoint;
    public var mode: en.mob.PawMode;
    public var parentMob: en.Mob;
    public var comfortAng: Float;
    public var lastParentPos: tool.FPoint;
    public var relativeToParent: Bool;
    public var cd: tool.Cooldown;
    public var fixedCD: Float;
    public var moveCD: Float;
    public var yStepOffset: Float;
    public var moveFrom: tool.FPoint;
    public var moveTo: tool.FPoint;
    public var moveRatio: Float;
    public var state: en.mob.PawState;

    public function new(mob: en.Mob, lib: SpriteLib, nrmTex: h3d.mat.Texture, _hasGlow: Bool = false) {
        this.paw = new en.mob.Paw(lib, nrmTex, _hasGlow);
        this.anchoredPoint = new tool.FPoint(0.0, 0.0);
        this.parentMob = mob;
        this.cd = new tool.Cooldown(60.0, null);
        this.moveFrom = new tool.FPoint(0.0, 0.0);
        this.moveTo = new tool.FPoint(0.0, 0.0);
        this.moveRatio = -1.0;
        this.state = en.mob.PawState.Fixed;
    }

    public function set_hasClaw(v: Bool): Bool {
        this.paw.hasClaw = v;
        return v;
    }

    public function set_segmentLength(v: Int): Int {
        this.paw.segmentLength = v;
        return v;
    }

    public function setGlowColor(inner: Int, outer: Int): Void {
        this.paw.setGlowColor(inner, outer);
    }

    public function setMode(m: en.mob.PawMode): Void {
        this.mode = m;
        var enumIndex: Int = Type.enumIndex(this.mode);
        switch (enumIndex) {
            case 0:
                this.paw.gravity = 0.065;
            case 1:
                this.paw.gravity = -0.065;
        }
    }

    public function setVisible(visible: Bool): Void {
        this.paw.setVisible(visible);
    }

    public function init(level: pr.Level, minSegmentCount: Int, pawRadius: Int, m: en.mob.PawMode, startingCD: Float, ang: Float): Void {
        this.setMode(m);
        this.comfortAng = ang;
        this.anchoredPoint = this.parentMob.chooseRandomAnchoredPoint(pawRadius);
        var cd2: tool.Cooldown = this.cd;
        cd2.setF("fixedCD", startingCD * this.cd.baseFps, false);
        this.lastParentPos = new tool.FPoint(0.0, 0.0);
        this.relativeToParent = false;
        this.paw.init(level, minSegmentCount, null, Const.DP_ROOM_MAIN);
        this.paw.minSegmentCount = minSegmentCount;
        this.paw.getEndX = () -> this.anchoredPoint.x;
        this.paw.getEndY = () -> this.anchoredPoint.y;
        this.paw.getStartX = function(): Float {
        var arg0ParentMob: en.Mob = this.parentMob;
        if (arg0ParentMob.spr != null) {
            return arg0ParentMob.spr.x;
        }
        return (arg0ParentMob.cx + arg0ParentMob.xr) * 24.0;
    };
        this.paw.getStartY = function(): Float {
        var arg0ParentMob: en.Mob = this.parentMob;
        if (arg0ParentMob.spr != null) {
            return arg0ParentMob.spr.y;
        }
        return (arg0ParentMob.cy + arg0ParentMob.yr) * 24.0;
    };
    }

    public function setRelativeToParent(): Void {
        this.relativeToParent = true;
        var lastParentPos: tool.FPoint = this.lastParentPos;
        var parentMob2: en.Mob = this.parentMob;
        var parentMob3: en.Mob = this.parentMob;
        lastParentPos.x = (parentMob2.cx + parentMob2.xr) * 24.0;
        lastParentPos.y = (parentMob3.cy + parentMob3.yr) * 24.0 - parentMob3.hei * 0.5;
    }

    public function unsetRelativeToParent(): Void {
        this.relativeToParent = false;
    }

    public function dispose(): Void {
        this.paw.dispose();
        this.paw = null;
    }

    public function update(currentMobSpeed: Float): Void {
        if (this.relativeToParent) {
            var parentMob2: en.Mob = this.parentMob;
            var offsetX: Float = (parentMob2.cx + parentMob2.xr) * 24.0 - this.lastParentPos.x;
            var parentMob3: en.Mob = this.parentMob;
            var offsetY: Float = (parentMob3.cy + parentMob3.yr) * 24.0 - parentMob3.hei * 0.5 - this.lastParentPos.y;
            var anchoredPoint2: tool.FPoint = this.anchoredPoint;
            anchoredPoint2.x += offsetX;
            var anchoredPoint3: tool.FPoint = this.anchoredPoint;
            anchoredPoint3.y += offsetY;
            var lastParentPos: tool.FPoint = this.lastParentPos;
            var parentMob4: en.Mob = this.parentMob;
            var parentMob5: en.Mob = this.parentMob;
            lastParentPos.x = (parentMob4.cx + parentMob4.xr) * 24.0;
            lastParentPos.y = (parentMob5.cy + parentMob5.yr) * 24.0 - parentMob5.hei * 0.5;
        } else {
            if (this.cd.has("movingCD") || this.parentMob.canMovePaws()) {
                this.cd.update(pr.Game.ME.tmod);
            }
            var enumIndex: Int = Type.enumIndex(this.state);
            switch (enumIndex) {
                case 0, 2:
                case 1:
                    if (this.cd.has("movingCD")) {
                        var ratio: Float;
                        ratio = this.cd._getRatio(this.cd.key("movingCD"));
                        var moveToX: Float;
                        moveToX = this.moveTo.x;
                        var anchoredPoint4: tool.FPoint;
                        anchoredPoint4 = this.anchoredPoint;
                        var value: Float;
                        value = (this.moveFrom.x - moveToX) * ratio;
                        anchoredPoint4.x = moveToX + value;
                        var moveToY: Float;
                        moveToY = this.moveTo.y;
                        var anchoredPoint5: tool.FPoint;
                        anchoredPoint5 = this.anchoredPoint;
                        var value2: Float;
                        value2 = (this.moveFrom.y - moveToY) * ratio;
                        anchoredPoint5.y = moveToY + value2;
                        var offset: Float;
                        if (ratio > 0.5) {
                            var yStepOffset: Float;
                            yStepOffset = this.yStepOffset;
                            offset = yStepOffset + (0.0 - yStepOffset) * (ratio * 2.0 - 1.0);
                        } else {
                            offset = this.yStepOffset * ratio;
                        }
                        var enumIndex2: Int;
                        enumIndex2 = Type.enumIndex(this.mode);
                        var anchoredPoint6: tool.FPoint;
                        var anchoredPoint7: tool.FPoint;
                        switch (enumIndex2) {
                            case 0:
                                anchoredPoint6 = this.anchoredPoint;
                                anchoredPoint6.y += offset;
                            case 1:
                                anchoredPoint7 = this.anchoredPoint;
                                anchoredPoint7.y -= offset;
                        }
                    } else {
                        this.state = en.mob.PawState.Fixed;
                        var cd2: tool.Cooldown;
                        cd2 = this.cd;
                        cd2.setF("fixedCD", this.fixedCD / currentMobSpeed * this.cd.baseFps, false);
                    }
            }
        }
        var enumIndex3: Int = Type.enumIndex(this.mode);
        switch (enumIndex3) {
            case 0:
                var parentMob6: en.Mob = this.parentMob;
                if ((parentMob6.cy + parentMob6.yr) * 24.0 - parentMob6.hei * 0.5 < this.anchoredPoint.y) {
                    this.setMode(en.mob.PawMode.Ground);
                }
            case 1:
                var parentMob7: en.Mob = this.parentMob;
                if (this.anchoredPoint.y < (parentMob7.cy + parentMob7.yr) * 24.0 - parentMob7.hei * 0.5) {
                    this.setMode(en.mob.PawMode.Ceiling);
                }
        }
        this.paw.tense();
        this.paw.update();
    }
}
