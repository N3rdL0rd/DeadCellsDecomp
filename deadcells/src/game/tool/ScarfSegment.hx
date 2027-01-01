// This file has been completely decompiled.
package tool;

import libs.heaps.slib.SpriteLib;
import libs.heaps.slib.HSpriteBatch;
import libs.heaps.slib.HSpriteBE;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;

class ScarfManager {
    public var sbFront: HSpriteBatch;
    public var sbBack: HSpriteBatch;
    public var owner: Entity;
    public var scarfs: Array<tool.ScarfSegment.Scarf>;
    public var blendMode: h2d.BlendMode;

    public function new(e: Entity) {
        this.owner = e;
        this.scarfs = ([] : Array<tool.ScarfSegment.Scarf>);
        var assetsGameElements: SpriteLib = Assets.gameElements;
        if (assetsGameElements.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.sbFront = new HSpriteBatch(assetsGameElements.pages[0], null);
        this.sbFront.hasRotationScale = true;
        this.owner._level.scroller.addChildAt(this.sbFront, e.curLayer);
        var assetsGameElements2: SpriteLib = Assets.gameElements;
        if (assetsGameElements2.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.sbBack = new HSpriteBatch(assetsGameElements2.pages[0], null);
        this.sbBack.hasRotationScale = true;
        this.owner._level.scroller.addChildAt(this.sbBack, e.curLayer);
        this.owner._level.scroller.under(this.sbBack);
        this.blendMode = h2d.BlendMode.Alpha;
    }

    public static function create(e: Entity, id: String): tool.ScarfSegment.ScarfManager {
        var blend: h2d.BlendMode;
        var inf: { var attachOffX: Float; var attachOffY: Float; @:optional var color: Null<Int>; var cosOffset: Float; var count: Int; @:optional var extraSprLength: Null<Int>; var friction: Float; var gravity: Float; var maxLength: Float; var minLength: Float; var onFront: Bool; @:optional var props: { @:optional var backColor: Null<Int>; @:optional var customAttach: String; @:optional var depthScaleFactor: Null<Float>; @:optional var isCape: Null<Bool>; @:optional var linkTo: Null<Int>; @:optional var lockBehind: Null<Bool>; @:optional var oscilFactor: Null<Float>; @:optional var rotScale: Null<Float>; }; @:optional var sprId: String; var thickness: Float; };
        var s: tool.ScarfSegment.Scarf;
        var scarf: tool.ScarfSegment.ScarfManager = new tool.ScarfSegment.ScarfManager(e);
        var skinInfos: Rows.SkinRow = Cdb.getSkinInfo(id);
        var skinItemInfos: Rows.ItemRow2 = (cast skinInfos : Data.Skin).item;
        var skinInfosScarfBlendMode: Int = skinInfos.scarfBlendMode;
        switch ((skinInfosScarfBlendMode : SwitchCases.ScarfBlendModeCase)) {
            case 0:
                blend = h2d.BlendMode.Alpha;
            case 1:
                blend = h2d.BlendMode.Add;
        }
        scarf.blendMode = blend;
        scarf.sbFront.blendMode = blend;
        scarf.sbBack.blendMode = blend;
        for (sid in 0...skinInfos.scarfs.length) {
            inf = (cast skinInfos.scarfs : Array<{ var attachOffX: Float; var attachOffY: Float; @:optional var color: Null<Int>; var cosOffset: Float; var count: Int; @:optional var extraSprLength: Null<Int>; var friction: Float; var gravity: Float; var maxLength: Float; var minLength: Float; var onFront: Bool; @:optional var props: { @:optional var backColor: Null<Int>; @:optional var customAttach: String; @:optional var depthScaleFactor: Null<Float>; @:optional var isCape: Null<Bool>; @:optional var linkTo: Null<Int>; @:optional var lockBehind: Null<Bool>; @:optional var oscilFactor: Null<Float>; @:optional var rotScale: Null<Float>; }; @:optional var sprId: String; var thickness: Float; }>)[sid];
            s = new tool.ScarfSegment.Scarf(scarf, inf);
            scarf.scarfs.push(s);
        }
        for (s in scarf.scarfs) {
            s.init();
        }
        return scarf;
    }

    public function dispose(): Void {
        var sbFront: HSpriteBatch = this.sbFront;
        if (sbFront != null && sbFront.parent != null) {
            sbFront.parent.removeChild(sbFront);
        }
        var sbBack: HSpriteBatch = this.sbBack;
        if (sbBack != null && sbBack.parent != null) {
            sbBack.parent.removeChild(sbBack);
        }
        for (s in this.scarfs) {
            s.dispose();
        }
        this.scarfs = null;
    }

    public function postUpdate(): Void {
        for (e in this.scarfs) {
            e.postUpdate();
        }
    }

    public function push(pow: Float, forRigid: Bool = false): Void {
        for (e in this.scarfs) {
            e.push(pow);
        }
    }

    public function overrideBlendMode(blendMode: h2d.BlendMode): Void {
        if (this.sbFront.blendMode == blendMode && this.sbBack.blendMode == blendMode) {
            return;
        }
        this.sbFront.blendMode = blendMode;
        this.sbBack.blendMode = blendMode;
    }

    public function restoreBlendMode(): Void {
        if (this.sbFront.blendMode == this.blendMode && this.sbBack.blendMode == this.blendMode) {
            return;
        }
        this.sbFront.blendMode = this.blendMode;
        this.sbBack.blendMode = this.blendMode;
    }
}

class Scarf {
    public var manager: tool.ScarfSegment.ScarfManager;
    public var segs: Array<tool.ScarfSegment>;
    public var infos: { var attachOffX: Float; var attachOffY: Float; @:optional var color: Null<Int>; var cosOffset: Float; var count: Int; @:optional var extraSprLength: Null<Int>; var friction: Float; var gravity: Float; var maxLength: Float; var minLength: Float; var onFront: Bool; @:optional var props: { @:optional var backColor: Null<Int>; @:optional var customAttach: String; @:optional var depthScaleFactor: Null<Float>; @:optional var isCape: Null<Bool>; @:optional var linkTo: Null<Int>; @:optional var lockBehind: Null<Bool>; @:optional var oscilFactor: Null<Float>; @:optional var rotScale: Null<Float>; }; @:optional var sprId: String; var thickness: Float; };
    public var owner: Entity;
    public var linkedScarf: tool.ScarfSegment.Scarf;
    public var lastOwnerDir: Int;
    public var customAttach: String;
    public var isRigidScarf: Bool;
    public var isCape: Bool;

    public function new(m: tool.ScarfSegment.ScarfManager, scarfInf: { var attachOffX: Float; var attachOffY: Float; @:optional var color: Null<Int>; var cosOffset: Float; var count: Int; @:optional var extraSprLength: Null<Int>; var friction: Float; var gravity: Float; var maxLength: Float; var minLength: Float; var onFront: Bool; @:optional var props: { @:optional var backColor: Null<Int>; @:optional var customAttach: String; @:optional var depthScaleFactor: Null<Float>; @:optional var isCape: Null<Bool>; @:optional var linkTo: Null<Int>; @:optional var lockBehind: Null<Bool>; @:optional var oscilFactor: Null<Float>; @:optional var rotScale: Null<Float>; }; @:optional var sprId: String; var thickness: Float; }) {
        this.isCape = false;
        this.isRigidScarf = false;
        this.customAttach = null;
        this.lastOwnerDir = 0;
        this.infos = scarfInf;
        this.manager = m;
        this.owner = m.owner;
        this.lastOwnerDir = this.owner.dir;
        this.isRigidScarf = cast(this.infos.props.lockBehind, Bool);
        this.isCape = cast(this.infos.props.isCape, Bool);
        if (this.infos.props.customAttach != null && this.infos.props.customAttach.length > 0) {
            this.customAttach = this.infos.props.customAttach;
        }
        this.segs = ([] : Array<tool.ScarfSegment>);
        for (i in 0...this.infos.count) {
            var s: tool.ScarfSegment = new tool.ScarfSegment(this.manager, this, (i > 0 ? this.segs[this.segs.length - 1] : null), i / (this.infos.count - 1), this.infos);
            if (this.linkedScarf != null) {
                s.linkedSeg = this.linkedScarf.segs[i];
            }
            this.segs.push(s);
        }
    }

    public function init(): Void {
        var scarf: tool.ScarfSegment.Scarf = (this.infos.props.linkTo != null ? this.manager.scarfs[cast(this.infos.props.linkTo, Int)] : null);
        this.linkedScarf = scarf;
        var infosCount: Int = this.infos.count;
        for (i in 0...infosCount) {
            if (this.linkedScarf != null) {
                this.segs[i].linkedSeg = this.linkedScarf.segs[i];
            }
        }
    }

    public function dispose(): Void {
        for (s in this.segs) {
            s.dispose();
        }
        this.segs = null;
    }

    public function postUpdate(): Void {
        if (this.isRigidScarf) {
            var changedDir: Bool = this.lastOwnerDir != this.owner.dir;
            if (changedDir) {
                this.instantTurnScarfDirection();
                this.lastOwnerDir = this.owner.dir;
            }
        }
        var lookingBackward: Bool = Assets.checkBackFrames(this.owner.spr, 0);
        for (e in this.segs) {
            if (lookingBackward) {
                e.gotoFrontLayer();
            } else {
                e.gotoBackLayer();
            }
            e.postUpdate(this.owner._level.tmod);
        }
    }

    public function push(pow: Float, forRigid: Bool = false): Void {
        if (this.isRigidScarf && !forRigid) {
            return;
        }
        for (e in this.segs) {
            e.push(pow);
        }
    }

    public function instantTurnScarfDirection(): Void {
        for (e in this.segs) {
            e.instantTurnScarfDirection();
        }
    }
}

class ScarfSegment {
    public var manager: tool.ScarfSegment.ScarfManager;
    public var scarf: tool.ScarfSegment.Scarf;
    public var infos: { var attachOffX: Float; var attachOffY: Float; @:optional var color: Null<Int>; var cosOffset: Float; var count: Int; @:optional var extraSprLength: Null<Int>; var friction: Float; var gravity: Float; var maxLength: Float; var minLength: Float; var onFront: Bool; @:optional var props: { @:optional var backColor: Null<Int>; @:optional var customAttach: String; @:optional var depthScaleFactor: Null<Float>; @:optional var isCape: Null<Bool>; @:optional var linkTo: Null<Int>; @:optional var lockBehind: Null<Bool>; @:optional var oscilFactor: Null<Float>; @:optional var rotScale: Null<Float>; }; @:optional var sprId: String; var thickness: Float; };
    public var owner: Entity;
    public var spr: HSpriteBE;
    public var parent: tool.ScarfSegment;
    public var linkedSeg: tool.ScarfSegment;
    public var isFront: Bool;
    public var depth: Float;
    public var maxLength: Float;
    public var runFactor: Float;
    public var oscilFactor: Float;
    public var extraSprLength: Int;
    public var invertFront: Bool;
    public var needLayerUpdate: Bool;
    public var dt: Float;
    public var endX: Float;
    public var endY: Float;
    public var dx: Float;
    public var dy: Float;
    public var thickMovement: Float;
    public var defaultScaleFactor: Float;
    public var infDepthScaleFactor: Float;
    public var infRotScale: Float;
    public var infBackColor: Null<Int>;

    public function new(m: tool.ScarfSegment.ScarfManager, s: tool.ScarfSegment.Scarf, p: tool.ScarfSegment, depth: Float, scarfInf: { var attachOffX: Float; var attachOffY: Float; @:optional var color: Null<Int>; var cosOffset: Float; var count: Int; @:optional var extraSprLength: Null<Int>; var friction: Float; var gravity: Float; var maxLength: Float; var minLength: Float; var onFront: Bool; @:optional var props: { @:optional var backColor: Null<Int>; @:optional var customAttach: String; @:optional var depthScaleFactor: Null<Float>; @:optional var isCape: Null<Bool>; @:optional var linkTo: Null<Int>; @:optional var lockBehind: Null<Bool>; @:optional var oscilFactor: Null<Float>; @:optional var rotScale: Null<Float>; }; @:optional var sprId: String; var thickness: Float; }) {
        this.defaultScaleFactor = 0.7;
        this.thickMovement = 0.0;
        this.dy = 0.0;
        this.dx = 0.0;
        this.dt = 1.0;
        this.needLayerUpdate = false;
        this.invertFront = false;
        this.extraSprLength = 3;
        this.oscilFactor = 1.0;
        this.runFactor = 0.0;
        this.maxLength = 0.0;
        this.depth = 0.0;
        this.isFront = false;
        this.infos = scarfInf;
        this.manager = m;
        this.scarf = s;
        this.owner = m.owner;
        this.parent = p;
        this.depth = depth;
        if (this.infos.extraSprLength != null) {
            this.extraSprLength = cast(this.infos.extraSprLength, Int);
        }
        var assetsGameElements: SpriteLib = Assets.gameElements;
        var managerSbBack: HSpriteBatch = this.manager.sbBack;
        var infosSprId: String = this.infos.sprId;
        var rnd: Int->Int = null;
        var frame: Int = 0;
        if (infosSprId == null || frame < 0 || !assetsGameElements.groups.exists(infosSprId) || (assetsGameElements.groups.get(infosSprId) : LibGroup).frames.length <= frame) {
            throw "Unknown group " + infosSprId;
        }
        var n: Null<Int> = (rnd == null ? Std.random : rnd)(((infosSprId == null ? assetsGameElements.currentGroup : assetsGameElements.groups.get(infosSprId))).frames.length);
        if (n == null) {
            n = 0;
        }
        if (managerSbBack.tile.isDisposed() && assetsGameElements.pages.length == 1) {
            managerSbBack.tile.setTexture(assetsGameElements.pages[0].innerTex);
        }
        var hSpriteBE: HSpriteBE = new HSpriteBE(managerSbBack, assetsGameElements, infosSprId, n);
        var pivot2: SpritePivot = hSpriteBE.pivot;
        pivot2.centerFactorX = 0.0;
        pivot2.centerFactorY = 0.0;
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        hSpriteBE.updateTile();
        this.spr = hSpriteBE;
        var spr2: HSpriteBE = this.spr;
        var pivot3: SpritePivot = spr2.pivot;
        pivot3.centerFactorX = 0.1;
        pivot3.centerFactorY = 0.5;
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        spr2.updateTile();
        if (this.infos.color != null) {
            var spr3: HSpriteBE = this.spr;
            var infosColor: Int = cast(this.infos.color, Int);
            var ratio: Float = 1.0;
            var red: Float = cast(16777215, UInt) >>> 16;
            var mixedRed: Float = red + (((infosColor >>> 16 : UInt) : Float) - red) * ratio;
            spr3.r = Std.int((mixedRed > 0.0 ? mixedRed + 0.5 : (mixedRed < 0.0 ? mixedRed - 0.5 : 0.0))) / 255.0;
            var green: Float = ((cast(16777215, Int) >>> 8 & 255) : UInt);
            var mixedGreen: Float = green + ((((infosColor >>> 8 & 255) : UInt) : Float) - green) * ratio;
            spr3.g = Std.int((mixedGreen > 0.0 ? mixedGreen + 0.5 : (mixedGreen < 0.0 ? mixedGreen - 0.5 : 0.0))) / 255.0;
            var blue: Float = ((cast(16777215, Int) & 255) : UInt);
            var mixedBlue: Float = blue + ((((infosColor & 255) : UInt) : Float) - blue) * ratio;
            spr3.b = Std.int((mixedBlue > 0.0 ? mixedBlue + 0.5 : (mixedBlue < 0.0 ? mixedBlue - 0.5 : 0.0))) / 255.0;
        }
        this.endX = 0.0;
        this.endY = 0.0;
        if (this.infos.onFront) {
            this.invertFrontAndBack();
        }
        if (this.infos.props.oscilFactor != null) {
            this.oscilFactor = cast(this.infos.props.oscilFactor, Float);
        }
        this.infDepthScaleFactor = cast(this.infos.props.depthScaleFactor, Float);
        this.infRotScale = cast(this.infos.props.rotScale, Float);
        this.infBackColor = this.infos.props.backColor;
    }

    public function invertFrontAndBack(): Void {
        this.invertFront = true;
        this.needLayerUpdate = true;
    }

    public function dispose(): Void {
        this.spr.remove();
        this.spr = null;
        this.owner = null;
        this.parent = null;
    }

    public function push(pow: Float): Void {
        var ownerCd: tool.Cooldown = this.owner.cd;
        ownerCd.setF("recentScarfPush", 0.4 * this.owner.cd.baseFps, false);
        var owner: Entity = this.owner;
        var cond: Null<Bool> = null;
        this.dx = this.dx + (cast(cond, Bool) ? (8.0 + Math.random() * 2.0) * (Std.random(2) * 2 - 1) : 8.0 + Math.random() * 2.0) * pow * (0.3 + 0.7 * (1.0 - this.depth));
    }

    public function gotoFrontLayer(): Void {
        if (!this.isFront || this.needLayerUpdate) {
            this.isFront = true;
            this.needLayerUpdate = false;
            this.spr.remove();
            var sbBack: HSpriteBatch = (this.invertFront ? this.manager.sbBack : this.manager.sbFront);
            sbBack.add(this.spr);
        }
    }

    public function gotoBackLayer(): Void {
        if (this.isFront || this.needLayerUpdate) {
            this.isFront = false;
            this.needLayerUpdate = false;
            this.spr.remove();
            var sbFront: HSpriteBatch = (this.invertFront ? this.manager.sbFront : this.manager.sbBack);
            sbFront.add(this.spr);
        }
    }

    public function postUpdate(dt: Float): Void {
        this.dt = dt;
        var value: Float = (this.owner.cd.has("recentScarfPush") ? 0.6 : 0.0);
        var owner4: Entity = this.owner;
        var value2: Float = owner4.dx + owner4.bdx;
        var owner2: Entity = this.owner;
        var value3: Float = owner2.dy + owner2.bdy;
        var value4: Float = ((value2 < 0.0 ? -value2 : value2) + (value3 < 0.0 ? -value3 : value3)) / 0.28;
        var value5: Float = (value4 < 0.0 ? 0.0 : (value4 > 1.0 ? 1.0 : value4));
        var s: Float = (value5 < value ? value : value5);
        var value6: Float = s * (0.85 + 0.15 * Math.cos(pr.Game.ME.ftime * 0.07 + this.infos.cosOffset * 2.0));
        s = value6;
        if (value6 > 0.3) {
            this.runFactor += (s - this.runFactor) * 0.09 * dt;
        } else {
            this.runFactor += (s - this.runFactor) * 0.3 * dt;
        }
        var len: Float;
        if (this.linkedSeg != null) {
            var thickness: Float = this.spr.t.height * this.spr.scaleY;
            var linkedThickness: Float = this.linkedSeg.spr.t.height * this.linkedSeg.spr.scaleY;
            var ownerDir: Int = this.owner.dir;
            var sinVal: Float = Math.sin(this.linkedSeg.spr.rotation);
            var offsetX: Float = -ownerDir * sinVal * linkedThickness * 0.5;
            var ownerDir2: Int = this.owner.dir;
            var cosVal: Float = Math.cos(this.linkedSeg.spr.rotation);
            var offsetY: Float = ownerDir2 * cosVal * linkedThickness * 0.5;
            this.endX = this.linkedSeg.endX + offsetX;
            this.endY = this.linkedSeg.endY + offsetY;
            this.spr.x = this.linkedSeg.spr.x + offsetX;
            this.spr.y = this.linkedSeg.spr.y + offsetY;
            this.spr.rotation = this.linkedSeg.spr.rotation;
            var sprX: Float = this.spr.x;
            var sprY: Float = this.spr.y;
            var endX2: Float = this.endX;
            var endY2: Float = this.endY;
            len = Math.sqrt((sprX - endX2) * (sprX - endX2) + (sprY - endY2) * (sprY - endY2));
        } else {
            this.dy += (1.0 - this.runFactor) * this.infos.gravity * (0.4 + 0.6 * (1.0 - this.depth)) * dt;
            this.dy += this.runFactor * this.oscilFactor * Math.cos(pr.Game.ME.ftime * 0.25 + this.infos.cosOffset * 2.0) * 0.4 * (1.0 - this.depth) * dt;
            this.dy += this.runFactor * this.oscilFactor * Math.cos(pr.Game.ME.ftime * 0.04 + this.infos.cosOffset * 2.0 + this.depth * 6.28) * 0.1 * dt;
            this.dy += this.runFactor * this.oscilFactor * Math.cos(pr.Game.ME.ftime * 0.21 + this.infos.cosOffset * 2.0 + this.depth * 12.0) * 0.25 * this.depth * dt;
            this.endX += this.dx * dt;
            this.endY += this.dy * dt;
            var f: Float = Math.pow(this.infos.friction, dt);
            this.dx *= f;
            this.dy *= f;
            var endX: Float;
            if (this.parent == null) {
                if (this.scarf.customAttach != null && this.scarf.customAttach.length != 0 && Std.is(this.owner, en.Hero)) {
                    endX = (cast this.owner : en.Hero).getTrackerPositionX(this.scarf.customAttach) + this.owner.dir * this.infos.attachOffX;
                } else {
                    endX = this.owner.get_headX() - this.owner.dir * 3 * (this.isFront ? 0 : 1) + this.owner.dir * this.infos.attachOffX;
                }
            } else {
                endX = this.parent.endX;
            }
            var endY: Float;
            if (this.parent == null) {
                if (this.scarf.customAttach != null && this.scarf.customAttach.length != 0 && Std.is(this.owner, en.Hero)) {
                    endY = (cast this.owner : en.Hero).getTrackerPositionY(this.scarf.customAttach) + this.infos.attachOffY;
                } else {
                    endY = this.owner.get_headY() + 1.0 + this.infos.attachOffY;
                }
            } else {
                endY = this.parent.endY;
            }
            var endX3: Float = this.endX;
            var endY3: Float = this.endY;
            len = Math.sqrt((endX - endX3) * (endX - endX3) + (endY - endY3) * (endY - endY3));
            var endY7: Float;
            if (this.parent == null) {
                if (this.scarf.customAttach != null && this.scarf.customAttach.length != 0 && Std.is(this.owner, en.Hero)) {
                    endY7 = (cast this.owner : en.Hero).getTrackerPositionY(this.scarf.customAttach) + this.infos.attachOffY;
                } else {
                    endY7 = this.owner.get_headY() + 1.0 + this.infos.attachOffY;
                }
            } else {
                endY7 = this.parent.endY;
            }
            var dy: Float = endY7 - this.endY;
            var endX5: Float;
            if (this.parent == null) {
                if (this.scarf.customAttach != null && this.scarf.customAttach.length != 0 && Std.is(this.owner, en.Hero)) {
                    endX5 = (cast this.owner : en.Hero).getTrackerPositionX(this.scarf.customAttach) + this.owner.dir * this.infos.attachOffX;
                } else {
                    endX5 = this.owner.get_headX() - this.owner.dir * 3 * (this.isFront ? 0 : 1) + this.owner.dir * this.infos.attachOffX;
                }
            } else {
                endX5 = this.parent.endX;
            }
            var a: Float = Math.atan2(dy, endX5 - this.endX);
            if (this.scarf.isCape) {
                this.maxLength = this.infos.maxLength;
            } else {
                var infosMinLength: Float;
                infosMinLength = this.infos.minLength;
                var tMax: Float;
                tMax = (infosMinLength + (this.infos.maxLength - infosMinLength) * this.runFactor) * (0.94 + 0.06 * Math.cos(pr.Game.ME.ftime * 0.05 + this.infos.cosOffset * 2.0));
                this.maxLength += (tMax - this.maxLength) * 0.15 * dt;
            }
            if (this.maxLength < len) {
                var endX6: Float;
                if (this.parent == null) {
                    if (this.scarf.customAttach != null && this.scarf.customAttach.length != 0 && Std.is(this.owner, en.Hero)) {
                        endX6 = (cast this.owner : en.Hero).getTrackerPositionX(this.scarf.customAttach) + this.owner.dir * this.infos.attachOffX;
                    } else {
                        endX6 = this.owner.get_headX() - this.owner.dir * 3 * (this.isFront ? 0 : 1) + this.owner.dir * this.infos.attachOffX;
                    }
                } else {
                    endX6 = this.parent.endX;
                }
                this.endX = endX6 - Math.cos(a) * this.maxLength;
                var endY8: Float;
                if (this.parent == null) {
                    if (this.scarf.customAttach != null && this.scarf.customAttach.length != 0 && Std.is(this.owner, en.Hero)) {
                        endY8 = (cast this.owner : en.Hero).getTrackerPositionY(this.scarf.customAttach) + this.infos.attachOffY;
                    } else {
                        endY8 = this.owner.get_headY() + 1.0 + this.infos.attachOffY;
                    }
                } else {
                    endY8 = this.parent.endY;
                }
                this.endY = endY8 - Math.sin(a) * this.maxLength;
                len = this.maxLength;
            }
            this.endY += this.runFactor * this.oscilFactor * 0.5 * Math.sin(pr.Game.ME.ftime * 0.15 + this.infos.cosOffset + this.depth * 2.5) * (1.0 - this.depth) * dt;
            var endX7: Float;
            if (this.parent == null) {
                if (this.scarf.customAttach != null && this.scarf.customAttach.length != 0 && Std.is(this.owner, en.Hero)) {
                    endX7 = (cast this.owner : en.Hero).getTrackerPositionX(this.scarf.customAttach) + this.owner.dir * this.infos.attachOffX;
                } else {
                    endX7 = this.owner.get_headX() - this.owner.dir * 3 * (this.isFront ? 0 : 1) + this.owner.dir * this.infos.attachOffX;
                }
            } else {
                endX7 = this.parent.endX;
            }
            this.spr.x = endX7;
            var endY9: Float;
            if (this.parent == null) {
                if (this.scarf.customAttach != null && this.scarf.customAttach.length != 0 && Std.is(this.owner, en.Hero)) {
                    endY9 = (cast this.owner : en.Hero).getTrackerPositionY(this.scarf.customAttach) + this.infos.attachOffY;
                } else {
                    endY9 = this.owner.get_headY() + 1.0 + this.infos.attachOffY;
                }
            } else {
                endY9 = this.parent.endY;
            }
            this.spr.y = endY9;
            var endY4: Float = this.endY;
            var endY10: Float;
            if (this.parent == null) {
                if (this.scarf.customAttach != null && this.scarf.customAttach.length != 0 && Std.is(this.owner, en.Hero)) {
                    endY10 = (cast this.owner : en.Hero).getTrackerPositionY(this.scarf.customAttach) + this.infos.attachOffY;
                } else {
                    endY10 = this.owner.get_headY() + 1.0 + this.infos.attachOffY;
                }
            } else {
                endY10 = this.parent.endY;
            }
            var endX4: Float = this.endX;
            var endX8: Float;
            if (this.parent == null) {
                if (this.scarf.customAttach != null && this.scarf.customAttach.length != 0 && Std.is(this.owner, en.Hero)) {
                    endX8 = (cast this.owner : en.Hero).getTrackerPositionX(this.scarf.customAttach) + this.owner.dir * this.infos.attachOffX;
                } else {
                    endX8 = this.owner.get_headX() - this.owner.dir * 3 * (this.isFront ? 0 : 1) + this.owner.dir * this.infos.attachOffX;
                }
            } else {
                endX8 = this.parent.endX;
            }
            this.spr.rotation = Math.atan2(endY4 - endY10, endX4 - endX8);
            if (this.scarf.isCape && this.parent != null && this.depth > 0.2) {
                var angThreshold: Float;
                angThreshold = Math.PI / 6.0;
                var diff: Float;
                diff = Math.abs(this.spr.rotation - this.parent.spr.rotation);
                if (Math.PI < diff) {
                    diff = 2.0 * Math.PI - diff;
                }
                if (angThreshold < diff) {
                    var rotOffset: Float;
                    rotOffset = diff - angThreshold;
                    if (this.spr.rotation < this.parent.spr.rotation) {
                        var absDiff: Float;
                        absDiff = Math.abs(this.spr.rotation - this.parent.spr.rotation);
                        if (Math.PI < absDiff) {
                            rotOffset *= -1.0;
                        }
                    } else {
                        var ctlDelta: Float = Math.abs(this.spr.rotation - this.parent.spr.rotation);
                    if (ctlDelta < Math.PI) {
                            rotOffset *= -1.0;
                        }
                    }
                    var spr2: HSpriteBE;
                    spr2 = this.spr;
                    spr2.rotation += rotOffset;
                    for (seg in this.scarf.segs) {
                        if (this.depth < seg.depth) {
                            var segSpr: HSpriteBE;
                            segSpr = seg.spr;
                            segSpr.rotation += rotOffset * 0.5;
                            var segSpr2: HSpriteBE;
                            segSpr2 = seg.spr;
                            var sprScaleX: Float;
                            sprScaleX = seg.spr.scaleX;
                            var segSpr3: HSpriteBE;
                            segSpr3 = seg.spr;
                            var sprT: h2d.Tile;
                            sprT = seg.spr.t;
                            var width: Int;
                            width = sprT.width;
                            var value11: Float;
                            value11 = sprScaleX * sprT.width;
                            var segExtraSprLength: Int;
                            segExtraSprLength = seg.extraSprLength;
                            var len: Float;
                            len = value11 - seg.extraSprLength;
                            var endX9: Float;
                            if (seg.parent == null) {
                                if (seg.scarf.customAttach != null && seg.scarf.customAttach.length != 0 && Std.is(seg.owner, en.Hero)) {
                                    var segOwner: Entity;
                                    segOwner = seg.owner;
                                    var segOwner2: en.Hero;
                                    segOwner2 = (cast seg.owner : en.Hero);
                                    var segScarf: tool.ScarfSegment.Scarf;
                                    segScarf = seg.scarf;
                                    var trackerPositionX: Float;
                                    trackerPositionX = segOwner2.getTrackerPositionX(seg.scarf.customAttach);
                                    var segOwner3: Entity;
                                    segOwner3 = seg.owner;
                                    var ownerDir3: Float;
                                    ownerDir3 = seg.owner.dir;
                                    var segInfos: { var attachOffX: Float; var attachOffY: Float; @:optional var color: Null<Int>; var cosOffset: Float; var count: Int; @:optional var extraSprLength: Null<Int>; var friction: Float; var gravity: Float; var maxLength: Float; var minLength: Float; var onFront: Bool; @:optional var props: { @:optional var backColor: Null<Int>; @:optional var customAttach: String; @:optional var depthScaleFactor: Null<Float>; @:optional var isCape: Null<Bool>; @:optional var linkTo: Null<Int>; @:optional var lockBehind: Null<Bool>; @:optional var oscilFactor: Null<Float>; @:optional var rotScale: Null<Float>; }; @:optional var sprId: String; var thickness: Float; };
                                    segInfos = seg.infos;
                                    endX9 = trackerPositionX + ownerDir3 * seg.infos.attachOffX;
                                } else {
                                    var segOwner4: Entity;
                                    segOwner4 = seg.owner;
                                    var headX: Float;
                                    headX = seg.owner.get_headX();
                                    var segOwner5: Entity;
                                    segOwner5 = seg.owner;
                                    var value12: Float;
                                    value12 = headX - (seg.owner.dir : Int) * 3 * (seg.isFront ? 0 : 1);
                                    var segOwner6: Entity;
                                    segOwner6 = seg.owner;
                                    var ownerDir4: Float;
                                    ownerDir4 = seg.owner.dir;
                                    var segInfos2: { var attachOffX: Float; var attachOffY: Float; @:optional var color: Null<Int>; var cosOffset: Float; var count: Int; @:optional var extraSprLength: Null<Int>; var friction: Float; var gravity: Float; var maxLength: Float; var minLength: Float; var onFront: Bool; @:optional var props: { @:optional var backColor: Null<Int>; @:optional var customAttach: String; @:optional var depthScaleFactor: Null<Float>; @:optional var isCape: Null<Bool>; @:optional var linkTo: Null<Int>; @:optional var lockBehind: Null<Bool>; @:optional var oscilFactor: Null<Float>; @:optional var rotScale: Null<Float>; }; @:optional var sprId: String; var thickness: Float; };
                                    segInfos2 = seg.infos;
                                    endX9 = value12 + ownerDir4 * seg.infos.attachOffX;
                                }
                            } else {
                                endX9 = seg.parent.endX;
                            }
                            var segSpr4: HSpriteBE;
                            segSpr4 = seg.spr;
                            seg.endX = endX9 + Math.cos(seg.spr.rotation) * len;
                            var endY11: Float;
                            if (seg.parent == null) {
                                if (seg.scarf.customAttach != null && seg.scarf.customAttach.length != 0 && Std.is(seg.owner, en.Hero)) {
                                    var segOwner7: Entity;
                                    segOwner7 = seg.owner;
                                    var segOwner8: en.Hero;
                                    segOwner8 = (cast seg.owner : en.Hero);
                                    var segScarf2: tool.ScarfSegment.Scarf;
                                    segScarf2 = seg.scarf;
                                    var trackerPositionY: Float;
                                    trackerPositionY = segOwner8.getTrackerPositionY(seg.scarf.customAttach);
                                    var segInfos3: { var attachOffX: Float; var attachOffY: Float; @:optional var color: Null<Int>; var cosOffset: Float; var count: Int; @:optional var extraSprLength: Null<Int>; var friction: Float; var gravity: Float; var maxLength: Float; var minLength: Float; var onFront: Bool; @:optional var props: { @:optional var backColor: Null<Int>; @:optional var customAttach: String; @:optional var depthScaleFactor: Null<Float>; @:optional var isCape: Null<Bool>; @:optional var linkTo: Null<Int>; @:optional var lockBehind: Null<Bool>; @:optional var oscilFactor: Null<Float>; @:optional var rotScale: Null<Float>; }; @:optional var sprId: String; var thickness: Float; };
                                    segInfos3 = seg.infos;
                                    endY11 = trackerPositionY + seg.infos.attachOffY;
                                } else {
                                    var segOwner9: Entity;
                                    segOwner9 = seg.owner;
                                    var belowOwnerHeadY: Float;
                                    belowOwnerHeadY = seg.owner.get_headY() + 1.0;
                                    var segInfos4: { var attachOffX: Float; var attachOffY: Float; @:optional var color: Null<Int>; var cosOffset: Float; var count: Int; @:optional var extraSprLength: Null<Int>; var friction: Float; var gravity: Float; var maxLength: Float; var minLength: Float; var onFront: Bool; @:optional var props: { @:optional var backColor: Null<Int>; @:optional var customAttach: String; @:optional var depthScaleFactor: Null<Float>; @:optional var isCape: Null<Bool>; @:optional var linkTo: Null<Int>; @:optional var lockBehind: Null<Bool>; @:optional var oscilFactor: Null<Float>; @:optional var rotScale: Null<Float>; }; @:optional var sprId: String; var thickness: Float; };
                                    segInfos4 = seg.infos;
                                    endY11 = belowOwnerHeadY + seg.infos.attachOffY;
                                }
                            } else {
                                endY11 = seg.parent.endY;
                            }
                            var segSpr5: HSpriteBE;
                            segSpr5 = seg.spr;
                            seg.endY = endY11 + Math.sin(seg.spr.rotation) * len;
                        }
                    }
                    var endX10: Float;
                    if (this.parent == null) {
                        if (this.scarf.customAttach != null && this.scarf.customAttach.length != 0 && Std.is(this.owner, en.Hero)) {
                            endX10 = (cast this.owner : en.Hero).getTrackerPositionX(this.scarf.customAttach) + this.owner.dir * this.infos.attachOffX;
                        } else {
                            endX10 = this.owner.get_headX() - this.owner.dir * 3 * (this.isFront ? 0 : 1) + this.owner.dir * this.infos.attachOffX;
                        }
                    } else {
                        endX10 = this.parent.endX;
                    }
                    this.endX = endX10 + Math.cos(this.spr.rotation) * len;
                    var endY12: Float;
                    if (this.parent == null) {
                        if (this.scarf.customAttach != null && this.scarf.customAttach.length != 0 && Std.is(this.owner, en.Hero)) {
                            endY12 = (cast this.owner : en.Hero).getTrackerPositionY(this.scarf.customAttach) + this.infos.attachOffY;
                        } else {
                            endY12 = this.owner.get_headY() + 1.0 + this.infos.attachOffY;
                        }
                    } else {
                        endY12 = this.parent.endY;
                    }
                    this.endY = endY12 + Math.sin(this.spr.rotation) * len;
                }
            }
        }
        this.spr.scaleX = (len + this.extraSprLength) / this.spr.t.width;
        var sprRotation: Float = this.spr.rotation;
        var value14: Float = (sprRotation < 0.0 ? -sprRotation : sprRotation) - Math.PI / 2.0;
        var rotRatio: Float = (value14 < 0.0 ? -value14 : value14) / (Math.PI / 2.0);
        var depthScaleFactor: Float = (this.infDepthScaleFactor != 0.0 ? this.infDepthScaleFactor : this.defaultScaleFactor);
        if (this.scarf.isCape) {
            this.spr.scaleY = 0.1 + 0.6 * (0.2 + depthScaleFactor * this.depth);
            if (this.infRotScale > 0.0) {
                var scaleYFactor: Float;
                scaleYFactor = 1.0 - rotRatio * this.infRotScale;
                var spr3: HSpriteBE;
                spr3 = this.spr;
                spr3.scaleY *= scaleYFactor;
            }
        } else {
            var cosVal: Float = Math.cos(this.thickMovement + this.depth * 3.14 + this.infos.cosOffset * 2.9);
            this.spr.scaleY = 0.1 + 0.6 * (cosVal < 0.0 ? -cosVal : cosVal) * (0.3 + depthScaleFactor * (1.0 - this.depth));
            this.thickMovement += {
                var value17: Float = (this.owner.cd.has("recentScarfPush") ? 0.6 : 0.0);
                var owner5: Entity = this.owner;
                var value18: Float = owner5.dx + owner5.bdx;
                var owner3: Entity = this.owner;
                var value19: Float = owner3.dy + owner3.bdy;
                var value20: Float = ((value18 < 0.0 ? -value18 : value18) + (value19 < 0.0 ? -value19 : value19)) / 0.28;
                var value21: Float = (value20 < 0.0 ? 0.0 : (value20 > 1.0 ? 1.0 : value20));
                var value22: Float = (value21 < value17 ? value17 : value21);
                0.07 * value22;
            };
        }
        var spr4: HSpriteBE = this.spr;
        spr4.scaleY *= this.infos.thickness;
        if (this.dx < 0.0) {
            var spr5: HSpriteBE = this.spr;
            spr5.scaleY *= -1.0;
        }
        this.spr.a = this.owner.spr.alpha * this.owner.spr.alpha * this.owner.spr.alpha * (this.depth == 0.0 ? 0.75 : 1.0);
        this.spr.visible = this.owner.visible;
        if (this.infBackColor != null) {
            if (this.isFront) {
                var spr6: HSpriteBE;
                spr6 = this.spr;
                var endY5: Float;
                endY5 = this.endY;
                var endY13: Float;
                if (this.parent == null) {
                    if (this.scarf.customAttach != null && this.scarf.customAttach.length != 0 && Std.is(this.owner, en.Hero)) {
                        endY13 = (cast this.owner : en.Hero).getTrackerPositionY(this.scarf.customAttach) + this.infos.attachOffY;
                    } else {
                        endY13 = this.owner.get_headY() + 1.0 + this.infos.attachOffY;
                    }
                } else {
                    endY13 = this.parent.endY;
                }
                var color2: Int = (endY5 < endY13 && rotRatio < 0.33 ? cast(this.infos.color, Int) : cast(this.infBackColor, Int));
                var red: Float;
                var rtChannelWeight369: Float = 1.0;
                red = (((16777215 : UInt) >>> 16) : UInt);
                var mixedRed: Float;
                mixedRed = red + (((color2 >>> 16) : UInt) - red) * rtChannelWeight369;
                spr6.r = Std.int((mixedRed > 0.0 ? mixedRed + 0.5 : (mixedRed < 0.0 ? mixedRed - 0.5 : 0.0))) / 255.0;
                var green: Float;
                green = (((16777215 : UInt) >>> 8 & 255) : UInt);
                var mixedGreen: Float;
                mixedGreen = green + (((color2 >>> 8 & 255) : UInt) - green) * rtChannelWeight369;
                spr6.g = Std.int((mixedGreen > 0.0 ? mixedGreen + 0.5 : (mixedGreen < 0.0 ? mixedGreen - 0.5 : 0.0))) / 255.0;
                var blue: Float;
                blue = (((16777215 : UInt) & 255) : UInt);
                var mixedBlue: Float;
                mixedBlue = blue + (((color2 & 255) : UInt) - blue) * rtChannelWeight369;
                spr6.b = Std.int((mixedBlue > 0.0 ? mixedBlue + 0.5 : (mixedBlue < 0.0 ? mixedBlue - 0.5 : 0.0))) / 255.0;
            } else {
                var spr7: HSpriteBE;
                spr7 = this.spr;
                var endY6: Float;
                endY6 = this.endY;
                var endY14: Float;
                if (this.parent == null) {
                    if (this.scarf.customAttach != null && this.scarf.customAttach.length != 0 && Std.is(this.owner, en.Hero)) {
                        endY14 = (cast this.owner : en.Hero).getTrackerPositionY(this.scarf.customAttach) + this.infos.attachOffY;
                    } else {
                        endY14 = this.owner.get_headY() + 1.0 + this.infos.attachOffY;
                    }
                } else {
                    endY14 = this.parent.endY;
                }
                var infBackColor: Int = (endY6 < endY14 && rotRatio < 0.33 ? cast(this.infBackColor, Int) : cast(this.infos.color, Int));
                var red: Float;
                var rtChannelWeight400: Float = 1.0;
                red = (((16777215 : UInt) >>> 16) : UInt);
                var mixedRed: Float;
                mixedRed = red + (((infBackColor >>> 16) : UInt) - red) * rtChannelWeight400;
                spr7.r = Std.int((mixedRed > 0.0 ? mixedRed + 0.5 : (mixedRed < 0.0 ? mixedRed - 0.5 : 0.0))) / 255.0;
                var green: Float;
                green = (((16777215 : UInt) >>> 8 & 255) : UInt);
                var mixedGreen: Float;
                mixedGreen = green + (((infBackColor >>> 8 & 255) : UInt) - green) * rtChannelWeight400;
                spr7.g = Std.int((mixedGreen > 0.0 ? mixedGreen + 0.5 : (mixedGreen < 0.0 ? mixedGreen - 0.5 : 0.0))) / 255.0;
                var blue: Float;
                blue = (((16777215 : UInt) & 255) : UInt);
                var mixedBlue: Float;
                mixedBlue = blue + (((infBackColor & 255) : UInt) - blue) * rtChannelWeight400;
                spr7.b = Std.int((mixedBlue > 0.0 ? mixedBlue + 0.5 : (mixedBlue < 0.0 ? mixedBlue - 0.5 : 0.0))) / 255.0;
            }
        }
    }

    public function instantTurnScarfDirection(): Void {
        this.dx = -this.dx;
        this.endX = this.endX + 2.0 * ((this.parent == null ? (this.scarf.customAttach != null && this.scarf.customAttach.length != 0 && Std.is(this.owner, en.Hero) ? (cast this.owner : en.Hero).getTrackerPositionX(this.scarf.customAttach) + this.owner.dir * this.infos.attachOffX : this.owner.get_headX() - this.owner.dir * 3 * (this.isFront ? 0 : 1) + this.owner.dir * this.infos.attachOffX) : this.parent.endX) - this.endX);
    }
}
