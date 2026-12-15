// This file has been completely decompiled.
package tool;

import level.LevelMap;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.HSpriteBE;
import libs.heaps.slib.HSpriteBatch;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import light.LightedLayers;
import shader.DirLighted;
import shader.NormalMap;

class Chain {
    public static var maxSegmentCount: Int = 100;

    public var chainSpriteBatch: HSpriteBatch;
    public var lMap: LevelMap;
    public var mode: tool.ChainMode;
    public var attachedEntity: Entity;
    public var offsetY: Float;
    public var segmentLength: Int;
    public var minSegmentCount: Int;
    public var offsetX: Int;
    public var gravity: Float;
    public var lib: SpriteLib;
    public var sprName: String;
    public var normalShader: NormalMap;
    public var canCollide: Bool;
    public var chainSegments: Array<tool.Chain.ChainSegment>;
    public var lastSegmentIndex: Int;

    public dynamic function getEndX(): Float {
        return 0.0;
    }

    public dynamic function getEndY(): Float {
        return 0.0;
    }

    public dynamic function getStartX(): Float {
        return 0.0;
    }

    public dynamic function getStartY(): Float {
        return 0.0;
    }

    public function new(_lib: SpriteLib, sprName: String = "anchorChain0", lighted: Bool = false, nrmTex: h3d.mat.Texture, _offsetX: Int = 0) {
        this.lastSegmentIndex = 0;
        this.canCollide = false;
        this.offsetX = 0;
        this.minSegmentCount = 0;
        this.segmentLength = 12;
        var chainMaxSegmentCount: Int = tool.Chain.maxSegmentCount;
        var var14: Array<tool.Chain.ChainSegment> = ([] : Array<tool.Chain.ChainSegment>);
        if (chainMaxSegmentCount > 0) {
            var14[chainMaxSegmentCount - 1] = cast null;
        }
        this.chainSegments = var14;
        this.lib = (_lib != null ? _lib : Assets.gameElements);
        this.sprName = sprName;
        var lib2: SpriteLib = this.lib;
        if (lib2.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.chainSpriteBatch = new HSpriteBatch(lib2.pages[0], null);
        this.normalShader = null;
        if (lighted) {
            (cast this.chainSpriteBatch.addShader(new DirLighted()) : DirLighted);
            if (nrmTex != null) {
                this.normalShader = new NormalMap(nrmTex);
                (cast this.chainSpriteBatch.addShader(this.normalShader) : NormalMap);
            }
        }
        this.offsetX = _offsetX;
        this.chainSpriteBatch.hasRotationScale = true;
        this.mode = tool.ChainMode.InverseKinematic;
        this.gravity = 0.065;
    }

    public function init(level_: pr.Level, nbInitSegments: Int = 30, _attachedEntity: Entity, layer: Null<Int>): Void {
        var chainSegments2: Array<tool.Chain.ChainSegment>;
        var createSegment2: tool.Chain.ChainSegment;
        this.resetChainSegments();
        this.changeLevel(level_, layer);
        for (i in 0...nbInitSegments) {
            chainSegments2 = cast this.chainSegments;
            createSegment2 = this.createSegment(null);
            chainSegments2[i] = createSegment2;
        }
        this.lastSegmentIndex = nbInitSegments - 1;
        this.attachedEntity = _attachedEntity;
    }

    public function changeLevel(level_: pr.Level, layer: Null<Int>): Void {
        var var7: Int;
        this.lMap = level_.map;
        var level_Scroller: LightedLayers = level_.scroller;
        var chainSpriteBatch2: HSpriteBatch = this.chainSpriteBatch;
        if (layer != null) {
            var7 = cast(layer, Int);
        } else {
            var7 = Const.DP_ROOM_MAIN_BACK;
        }
        level_Scroller.addChildAt(chainSpriteBatch2, var7);
    }

    public function createSegment(_lastSegmentLength: Null<Int>): tool.Chain.ChainSegment {
        if (_lastSegmentLength != null) {
            return new tool.Chain.ChainSegment(this, cast(_lastSegmentLength, Int), this.lib, this.sprName, this.offsetX);
        }
        return new tool.Chain.ChainSegment(this, this.segmentLength, this.lib, this.sprName, this.offsetX);
    }

    public function getNbSegments(): Int {
        return this.lastSegmentIndex + 1;
    }

    public function updateNbSegments(nbSegments: Int, lastSegmentLength: Int = 0): Void {
        var var33: Int;
        var chainSegments2: Array<tool.Chain.ChainSegment>;
        var createSegment2: tool.Chain.ChainSegment;
        var chainSegments3: Array<tool.Chain.ChainSegment>;
        var lastSegmentIndex2: Int;
        var createSegment3: tool.Chain.ChainSegment;
        if (tool.Chain.maxSegmentCount < nbSegments) {
            nbSegments = tool.Chain.maxSegmentCount;
        }
        var trueTargetLength: Int = nbSegments + (lastSegmentLength > 0 ? 1 : 0);
        var wantedLastIndex: Int = nbSegments - 1;
        var previousLastIndex: Int = this.lastSegmentIndex;
        if (wantedLastIndex < 0) {
            wantedLastIndex = 0;
        }
        if (this.lastSegmentIndex >= trueTargetLength && this.lastSegmentIndex > 0) {
            var var27: Int = this.lastSegmentIndex + 1;
            for (i in wantedLastIndex...var27) {
                this.chainSegments[i].set_visible(false);
            }
            this.lastSegmentIndex = wantedLastIndex;
        } else {
            if (this.lastSegmentIndex < trueTargetLength) {
                this.lastSegmentIndex = wantedLastIndex;
                var33 = this.lastSegmentIndex + 1;
                for (i in 0...var33) {
                    if (this.chainSegments[i] == null) {
                        chainSegments2 = cast this.chainSegments;
                        createSegment2 = this.createSegment(null);
                        chainSegments2[i] = createSegment2;
                    } else {
                        if (!this.chainSegments[i].visible) {
                            this.chainSegments[i].set_visible(true);
                        }
                    }
                }
                if (lastSegmentLength != 0) {
                    this.lastSegmentIndex++;
                    chainSegments3 = cast this.chainSegments;
                    lastSegmentIndex2 = this.lastSegmentIndex;
                    createSegment3 = this.createSegment(null);
                    chainSegments3[lastSegmentIndex2] = createSegment3;
                }
            }
        }
    }

    public function tense(): Void {
        var endX: Float = this.getEndX();
        var endY: Float = this.getEndY();
        var startX: Float = this.getStartX();
        var startY: Float = this.getStartY();
        var dist: Float = Math.sqrt((endX - startX) * (endX - startX) + (endY - startY) * (endY - startY));
        var segmentCount: Int = Std.int(dist / this.segmentLength);
        if (segmentCount < this.minSegmentCount) {
            segmentCount = this.minSegmentCount;
        }
        this.updateNbSegments(segmentCount);
    }

    public function straighten(): Void {
        var prevIndex: Int;
        var segment: tool.Chain.ChainSegment;
        var prevSegment: tool.Chain.ChainSegment;
        var ang: Float = Math.atan2(this.getEndY() - this.getStartY(), this.getEndX() - this.getStartX());
        var firstSegment: tool.Chain.ChainSegment = this.chainSegments[0];
        firstSegment.attachTo(this.getStartX(), this.getStartY());
        firstSegment.angle = ang;
        firstSegment.updateEndPosition();
        var var30: Int = this.lastSegmentIndex + 1;
        for (i in 1...var30) {
            prevIndex = i - 1;
            segment = this.chainSegments[i];
            prevSegment = this.chainSegments[prevIndex];
            segment.attachTo(prevSegment.endX, prevSegment.endY);
            segment.angle = ang;
            segment.updateEndPosition();
        }
    }

    public function resetChainSegments(): Void {
        var chainSegmentsLength: Int = this.chainSegments.length;
        for (i in 0...chainSegmentsLength) {
            if (this.chainSegments[i] != null) {
                this.chainSegments[i].dispose();
                this.chainSegments[i] = null;
            }
        }
    }

    public function dispose(): Void {
        var chainSpriteBatch2: HSpriteBatch = this.chainSpriteBatch;
        if (chainSpriteBatch2 != null && chainSpriteBatch2.parent != null) {
            chainSpriteBatch2.parent.removeChild(chainSpriteBatch2);
        }
        if (this.chainSegments != null) {
            var chainSegmentsLength: Int = this.chainSegments.length;
            for (i in 0...chainSegmentsLength) {
                if (this.chainSegments[i] != null) {
                    this.chainSegments[i].dispose();
                    this.chainSegments[i] = null;
                }
            }
            this.chainSegments = null;
        }
    }

    public function setMode(m: tool.ChainMode): Void {
        this.mode = m;
    }

    public function setVisible(visible: Bool): Void {
        this.chainSpriteBatch.set_visible(visible);
        var lastSegmentIndex2: Int = this.lastSegmentIndex;
        for (i in 0...lastSegmentIndex2) {
            this.chainSegments[i].set_visible(visible);
        }
    }

    public function update(): Void {
        var index: Int;
        var nextIndex: Int;
        var segment: tool.Chain.ChainSegment;
        var nextSegment: tool.Chain.ChainSegment;
        var nextSegmentAttachY: Float;
        var prevIndex: Int;
        var prevSegment: tool.Chain.ChainSegment;
        var prevSegmentEndY: Float;
        var lastSegment: tool.Chain.ChainSegment = this.chainSegments[this.lastSegmentIndex];
        lastSegment.follow(this.getEndX(), this.getEndY());
        if (this.mode == tool.ChainMode.ForwardKinematic) {
            lastSegment.updatePhysics();
        }
        lastSegment.updateEndPosition();
        var lastSegmentIndex2: Int = this.lastSegmentIndex;
        for (i in 0...lastSegmentIndex2) {
            index = this.lastSegmentIndex - 1 - i;
            nextIndex = index + 1;
            segment = this.chainSegments[index];
            nextSegment = this.chainSegments[nextIndex];
            nextSegmentAttachY = nextSegment.attachY;
            segment.follow(nextSegment.attachX, nextSegment.attachY);
            if (this.mode == tool.ChainMode.ForwardKinematic) {
                segment.updatePhysics();
            }
            segment.updateEndPosition();
        }
        if (this.mode == tool.ChainMode.ForwardKinematic && this.attachedEntity != null) {
            var posChainX: Float = this.chainSegments[0].endX;
            var posChainY: Float = this.chainSegments[0].endY - this.offsetY;
            var attachedEntity2: Entity = this.attachedEntity;
            this.attachedEntity.dx = (posChainX - (attachedEntity2.cx + attachedEntity2.xr) * 24.0) * 0.041666666666666664;
            var attachedEntity3: Entity = this.attachedEntity;
            this.attachedEntity.dy = (posChainY - (attachedEntity3.cy + attachedEntity3.yr) * 24.0) * 0.041666666666666664;
            var newRotation: Float = this.chainSegments[0].angle;
            if (Math.PI / 2.0 < newRotation) {
                newRotation -= Math.PI;
            } else {
                if (newRotation < -Math.PI / 2.0) {
                    newRotation += Math.PI;
                }
            }
            var attachedEntitySpr: HSprite = this.attachedEntity.spr;
            attachedEntitySpr.posChanged = true;
            attachedEntitySpr.rotation = newRotation;
        }
        if (this.mode == tool.ChainMode.InverseKinematic) {
            var firstSegment: tool.Chain.ChainSegment = this.chainSegments[0];
            firstSegment.attachTo(this.getStartX(), this.getStartY());
            firstSegment.updateEndPosition();
            firstSegment.updatePhysics();
            var var118: Int = this.lastSegmentIndex + 1;
            for (i in 1...var118) {
                prevIndex = i - 1;
                segment = this.chainSegments[i];
                prevSegment = this.chainSegments[prevIndex];
                prevSegmentEndY = prevSegment.endY;
                segment.attachTo(prevSegment.endX, prevSegment.endY);
                segment.updateEndPosition();
                segment.updatePhysics();
            }
        }
        var var133: Int = this.lastSegmentIndex + 1;
        for (i in 0...var133) {
            this.chainSegments[i].updateSprite();
        }
    }

    public function getSegmentPosX(index: Int): Float {
        if (index < 0 || this.lastSegmentIndex + 1 < index) {
            return 0.0;
        }
        return this.chainSegments[index].attachX;
    }

    public function getSegmentPosY(index: Int): Float {
        if (index < 0 || this.lastSegmentIndex + 1 < index) {
            return 0.0;
        }
        return this.chainSegments[index].attachY;
    }

    public function setWidth(ratio: Float): Void {
        var sprite2: HSpriteBE;
        var var13: Int = this.lastSegmentIndex + 1;
        for (index in 0...var13) {
            sprite2 = this.chainSegments[index].sprite;
            sprite2.scaleY *= ratio;
        }
    }

}

class ChainSegment {
    public var manager: tool.Chain;
    public var sprite: HSpriteBE;
    public var flipX: Bool;
    public var flipY: Bool;
    public var attachX: Float;
    public var attachY: Float;
    public var endX: Float;
    public var endY: Float;
    public var dx: Float;
    public var dy: Float;
    public var gravity: Float;
    public var offsetX: Int;
    public var length: Float;
    public var angle: Float;
    public var visible: Bool;

    public function new(m: tool.Chain, length: Float, lib: SpriteLib, group: String = "anchorChain0", _offsetX: Int = 0) {
        var var39: LibGroup;
        this.manager = m;
        if (lib == null) {
            lib = Assets.gameElements;
        }
        this.offsetX = _offsetX;
        var managerChainSpriteBatch: HSpriteBatch = this.manager.chainSpriteBatch;
        if (group == null || 0 < 0 || !lib.groups.exists(group) || (lib.groups.get(group) : LibGroup).frames.length <= 0) {
            throw "Unknown group " + group;
        }
        if (group == null) {
            var39 = lib.currentGroup;
        } else {
            var39 = lib.groups.get(group);
        }
        var var22: ((Int) -> Int) = (null == null ? Std.random : null);
        var var15: Int = var39.frames.length;
        var15 = var22(var15);
        var var23: Null<Int> = var15;
        if (var23 == null) {
            var15 = 0;
            var var24: Null<Int> = var15;
            var23 = var24;
        }
        if (managerChainSpriteBatch.tile.isDisposed() && lib.pages.length == 1) {
            var tile2: h2d.Tile = managerChainSpriteBatch.tile;
            var libPages: Array<h2d.Tile> = cast lib.pages;
            var15 = 0;
            var var27: h2d.Tile = libPages[var15];
            tile2.setTexture(var27.innerTex);
        }
        if (var23 != null) {
            var15 = cast(var23, Int);
            new hl.Ref(var15);
        }
        var hSpriteBE: HSpriteBE = new HSpriteBE(managerChainSpriteBatch, lib, group);
        var pivot2: SpritePivot = hSpriteBE.pivot;
        pivot2.centerFactorX = 0.0;
        pivot2.centerFactorY = 0.0;
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        hSpriteBE.updateTile();
        this.sprite = hSpriteBE;
        var sprite2: HSpriteBE = this.sprite;
        var pivot3: SpritePivot = sprite2.pivot;
        pivot3.centerFactorX = _offsetX / 20.0;
        pivot3.centerFactorY = 0.5;
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        sprite2.updateTile();
        this.endX = 0.0;
        this.endY = 0.0;
        this.angle = 0.0;
        this.dx = 0.0;
        this.dy = 0.0;
        this.gravity = 0.065;
        this.flipX = false;
        this.flipY = false;
        this.length = length;
        this.sprite.scaleX = (this.flipX ? -1 : 1) * length / (this.sprite.t.width - this.offsetX);
        this.sprite.scaleY = (this.flipY ? -1 : 1) * this.sprite.scaleX;
        this.set_visible(true);
    }

    public function dispose(): Void {
        this.sprite.remove();
    }

    public function follow(targetX: Float, targetY: Float): Void {
        var dirX: Float = targetX - this.attachX;
        var dirY: Float = targetY - this.attachY;
        this.angle = Math.atan2(dirY, dirX);
        var dirMagnitude: Float = Math.sqrt(dirX * dirX + dirY * dirY);
        dirX /= -dirMagnitude;
        dirY /= -dirMagnitude;
        this.attachX = targetX + this.length * dirX;
        this.attachY = targetY + this.length * dirY;
    }

    public function attachTo(targetX: Float, targetY: Float): Void {
        this.attachX = targetX;
        this.attachY = targetY;
        var dirX: Float = this.endX - this.attachX;
        var dirY: Float = this.endY - this.attachY;
        this.angle = Math.atan2(dirY, dirX);
    }

    public function updatePhysics(): Void {
        var x: Float;
        var y: Float;
        var step: Int;
        var var17: Int;
        var managerLMap: LevelMap;
        var var77: Int;
        var managerLMap2: LevelMap;
        var var82: Int;
        this.dy += this.manager.gravity;
        var useInverseKinematic: Bool = this.manager.mode == tool.ChainMode.InverseKinematic;
        if (useInverseKinematic) {
            x = this.endX;
        } else {
            x = this.attachX;
        }
        if (useInverseKinematic) {
            y = this.endY;
        } else {
            y = this.attachY;
        }
        if (this.manager.canCollide) {
            var cx: Int = Std.int(x * 0.041666666666666664);
            var cy: Int = Std.int(y * 0.041666666666666664);
            var yr: Float = y * 0.041666666666666664 - cy;
            var collFound: Bool = false;
            if (this.dy > 0.0) {
                if (this.manager.getEndY() < y || this.manager.getStartY() < y) {
                    step = Std.int(Math.min(this.dy - (1.0 - yr), 0.0));
                    var17 = step + 1;
                    for (i in 0...var17) {
                        managerLMap = this.manager.lMap;
                        if (cx < 0 || cx >= managerLMap.wid || cy + i < 0 || cy + i >= managerLMap.hei || managerLMap.collisions[cx + (cy + i) * managerLMap.wid] & 1 != 0) {
                            y = (cy + i) * 24;
                            collFound = true;
                        }
                    }
                }
            } else {
                if (this.dy < 0.0 && (y < this.manager.getEndY() || y < this.manager.getStartY())) {
                    step = Std.int(-this.dy - yr);
                    var77 = step + 1;
                    for (i in 0...var77) {
                        managerLMap2 = this.manager.lMap;
                        var82 = cy - i - 1;
                        if (cx < 0 || cx >= managerLMap2.wid || cy - i - 1 < 0 || cy - i - 1 >= managerLMap2.hei || managerLMap2.collisions[cx + var82 * managerLMap2.wid] & 1 != 0) {
                            y = (cy - i) * 24;
                            collFound = true;
                        }
                    }
                }
            }
            if (!collFound) {
                y += this.dy;
            }
        } else {
            y += this.dy;
        }
        if (useInverseKinematic) {
            this.endY = y;
        } else {
            this.attachY = y;
        }
        this.dy *= 0.9;
    }

    public function updateEndPosition(): Void {
        this.endX = this.attachX + Math.cos(this.angle) * this.length;
        this.endY = this.attachY + Math.sin(this.angle) * this.length;
    }

    public function updateSprite(): Void {
        this.sprite.x = this.attachX;
        this.sprite.y = this.attachY;
        this.sprite.rotation = this.angle;
    }

    public function set_visible(v: Bool): Bool {
        if (v != this.visible) {
            this.visible = v;
            this.onVisibleChanged();
        }
        return v;
    }

    public function onVisibleChanged(): Void {
        this.sprite.visible = this.visible;
    }
}
