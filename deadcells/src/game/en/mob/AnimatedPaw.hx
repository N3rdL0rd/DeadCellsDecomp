// This file has been completely decompiled.
package en.mob;

import libs.heaps.slib.AnimManager.SpriteLib;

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

    public function init(level_: pr.Level, minSegmentCount: Int, pawRadius: Int, m: en.mob.PawMode, startingCD: Float, ang: Float): Void {
        this.setMode(m);
        this.comfortAng = ang;
        this.anchoredPoint = this.parentMob.chooseRandomAnchoredPoint(pawRadius);
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(148897792, startingCD * this.cd.baseFps, false);
        this.lastParentPos = new tool.FPoint(0.0, 0.0);
        this.relativeToParent = false;
        this.paw.init(level_, minSegmentCount, null, Const.DP_ROOM_MAIN);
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
            if (this.cd.fastCheck.exists(945815552) || this.parentMob.canMovePaws()) {
                this.cd.update(pr.Game.ME.tmod);
            }
            var enumIndex: Int = Type.enumIndex(this.state);
            switch (enumIndex) {
                case 0, 2:
                case 1:
                    if (this.cd.fastCheck.exists(945815552)) {
                        var ratio: Float;
                        ratio = this.cd._getRatio(945815552);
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
                        cd2._setF(148897792, this.fixedCD / currentMobSpeed * this.cd.baseFps, false);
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
