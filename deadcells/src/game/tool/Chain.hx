// This file has been completely decompiled.
package tool;

import level.LevelMap;
import libs.heaps.slib.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.HSpriteBE;
import libs.heaps.slib.HSpriteBatch;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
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
        var chainSegments: Array<tool.Chain.ChainSegment> = ([] : Array<tool.Chain.ChainSegment>);
        if (chainMaxSegmentCount > 0) {
            chainSegments[chainMaxSegmentCount - 1] = cast null;
        }
        this.chainSegments = chainSegments;
        this.lib = (_lib != null ? _lib : Assets.gameElements);
        this.sprName = sprName;
        var lib: SpriteLib = this.lib;
        if (lib.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.chainSpriteBatch = new HSpriteBatch(lib.pages[0], null);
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
        this.gravity = Const.value0("Gravity");
    }

    public function init(level: pr.Level, nbInitSegments: Int = 30, _attachedEntity: Entity, layer: Null<Int>): Void {
        this.resetChainSegments();
        this.changeLevel(level, layer);
        for (i in 0...nbInitSegments) {
            this.chainSegments[i] = this.createSegment(null);
        }
        this.lastSegmentIndex = nbInitSegments - 1;
        this.attachedEntity = _attachedEntity;
    }

    public function changeLevel(level: pr.Level, layer: Null<Int>): Void {
        this.lMap = level.map;
        level.scroller.addChildAt(this.chainSpriteBatch, layer != null ? cast(layer, Int) : Const.DP_ROOM_MAIN_BACK);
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
        var previousLastIndex: Int = this.lastSegmentIndex;
        if (tool.Chain.maxSegmentCount < nbSegments) {
            nbSegments = tool.Chain.maxSegmentCount;
        }
        var trueTargetLength: Int = nbSegments + (lastSegmentLength > 0 ? 1 : 0);
        var wantedLastIndex: Int = nbSegments - 1;
        if (wantedLastIndex < 0) {
            wantedLastIndex = 0;
        }
        if (this.lastSegmentIndex >= trueTargetLength && this.lastSegmentIndex > 0) {
            for (i in wantedLastIndex...this.lastSegmentIndex + 1) {
                this.chainSegments[i].set_visible(false);
            }
            this.lastSegmentIndex = wantedLastIndex;
        } else {
            if (this.lastSegmentIndex < trueTargetLength) {
                this.lastSegmentIndex = wantedLastIndex;
                for (i in 0...this.lastSegmentIndex + 1) {
                    if (this.chainSegments[i] == null) {
                        this.chainSegments[i] = this.createSegment(null);
                    } else {
                        if (!this.chainSegments[i].visible) {
                            this.chainSegments[i].set_visible(true);
                        }
                    }
                }
                if (lastSegmentLength != 0) {
                    this.lastSegmentIndex++;
                    this.chainSegments[this.lastSegmentIndex] = this.createSegment(null);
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
        var ang: Float = Math.atan2(this.getEndY() - this.getStartY(), this.getEndX() - this.getStartX());
        var firstSegment: tool.Chain.ChainSegment = this.chainSegments[0];
        firstSegment.attachTo(this.getStartX(), this.getStartY());
        firstSegment.angle = ang;
        firstSegment.updateEndPosition();
        var nextLastSegmentIndex: Int = this.lastSegmentIndex + 1;
        for (i in 1...nextLastSegmentIndex) {
            var prevIndex: Int;
            prevIndex = i - 1;
            var segment: tool.Chain.ChainSegment;
            segment = this.chainSegments[i];
            var prevSegment: tool.Chain.ChainSegment;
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
        var chainSpriteBatch: HSpriteBatch = this.chainSpriteBatch;
        if (chainSpriteBatch != null && chainSpriteBatch.parent != null) {
            chainSpriteBatch.parent.removeChild(chainSpriteBatch);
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
        var lastSegmentIndex: Int = this.lastSegmentIndex;
        for (i in 0...lastSegmentIndex) {
            this.chainSegments[i].set_visible(visible);
        }
    }

    public function update(): Void {
        var lastSegment: tool.Chain.ChainSegment = this.chainSegments[this.lastSegmentIndex];
        lastSegment.follow(this.getEndX(), this.getEndY());
        if (this.mode == tool.ChainMode.ForwardKinematic) {
            lastSegment.updatePhysics();
        }
        lastSegment.updateEndPosition();
        var lastSegmentIndex: Int = this.lastSegmentIndex;
        var segment: tool.Chain.ChainSegment;
        for (i in 0...lastSegmentIndex) {
            var index: Int;
            index = this.lastSegmentIndex - 1 - i;
            var nextIndex: Int;
            nextIndex = index + 1;
            segment = this.chainSegments[index];
            var nextSegment: tool.Chain.ChainSegment;
            nextSegment = this.chainSegments[nextIndex];
            var nextSegmentAttachY: Float;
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
            attachedEntitySpr.rotation = newRotation;
        }
        if (this.mode == tool.ChainMode.InverseKinematic) {
            var firstSegment: tool.Chain.ChainSegment = this.chainSegments[0];
            firstSegment.attachTo(this.getStartX(), this.getStartY());
            firstSegment.updateEndPosition();
            firstSegment.updatePhysics();
            var nextLastSegmentIndex: Int = this.lastSegmentIndex + 1;
            for (i in 1...nextLastSegmentIndex) {
                var prevIndex: Int;
                prevIndex = i - 1;
                segment = this.chainSegments[i];
                var prevSegment: tool.Chain.ChainSegment;
                prevSegment = this.chainSegments[prevIndex];
                var prevSegmentEndY: Float;
                prevSegmentEndY = prevSegment.endY;
                segment.attachTo(prevSegment.endX, prevSegment.endY);
                segment.updateEndPosition();
                segment.updatePhysics();
            }
        }
        var nextLastSegmentIndex: Int = this.lastSegmentIndex + 1;
        for (i in 0...nextLastSegmentIndex) {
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
        var nextLastSegmentIndex: Int = this.lastSegmentIndex + 1;
        for (index in 0...nextLastSegmentIndex) {
            var sprite: HSpriteBE;
            sprite = this.chainSegments[index].sprite;
            sprite.scaleY *= ratio;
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
        this.manager = m;
        if (lib == null) {
            lib = Assets.gameElements;
        }
        this.offsetX = _offsetX;
        var managerChainSpriteBatch: HSpriteBatch = this.manager.chainSpriteBatch;
        var rnd: Int->Int = null;
        var frame: Int = 0;
        if (group == null || frame < 0 || !lib.groups.exists(group) || (lib.groups.get(group) : LibGroup).frames.length <= frame) {
            throw "Unknown group " + group;
        }
        var currentGroup: LibGroup = (group == null ? lib.currentGroup : lib.groups.get(group));
        var n: Int = (rnd == null ? Std.random : rnd)(currentGroup.frames.length);
        var n2: Null<Int> = n;
        if (n2 == null) {
            n = 0;
            var n3: Null<Int> = n;
            n2 = n3;
        }
        if (managerChainSpriteBatch.tile.isDisposed() && lib.pages.length == 1) {
            managerChainSpriteBatch.tile.setTexture(lib.pages[0].innerTex);
        }
        var hSpriteBE: HSpriteBE = new HSpriteBE(managerChainSpriteBatch, lib, group, n2);
        var pivot2: SpritePivot = hSpriteBE.pivot;
        pivot2.centerFactorX = 0.0;
        pivot2.centerFactorY = 0.0;
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        hSpriteBE.updateTile();
        this.sprite = hSpriteBE;
        var sprite: HSpriteBE = this.sprite;
        var pivot3: SpritePivot = sprite.pivot;
        pivot3.centerFactorX = _offsetX / 20.0;
        pivot3.centerFactorY = 0.5;
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        sprite.updateTile();
        this.endX = 0.0;
        this.endY = 0.0;
        this.angle = 0.0;
        this.dx = 0.0;
        this.dy = 0.0;
        this.gravity = Const.value0("Gravity");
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
this.dy += this.manager.gravity;
var useInverseKinematic:Bool = this.manager.mode == tool.ChainMode.InverseKinematic;
var x:Float = useInverseKinematic ? this.endX : this.attachX;
var y:Float = useInverseKinematic ? this.endY : this.attachY;
if (this.manager.canCollide) {
var cx:Int = Std.int(x * 0.041666666666666664);
var cy:Int = Std.int(y * 0.041666666666666664);
var yr:Float = y * 0.041666666666666664 - cy;
var collFound:Bool = false;
if (this.dy > 0.0) {
if (this.manager.getEndY() < y || this.manager.getStartY() < y) {
var step:Int = Std.int(Math.min(this.dy - (1.0 - yr), 0.0));
for (i in 0...(step + 1)) {
var managerLMap:LevelMap = this.manager.lMap;
var row:Int = cy + i;
var hit:Bool = cx < 0 || cx >= managerLMap.wid || row < 0 || row >= managerLMap.hei || managerLMap.collisions[cx + row * managerLMap.wid] & 1 != 0;
if (hit) {
y = (cy + i) * 24;
collFound = true;
}
}
}
} else {
if (this.dy < 0.0 && (y < this.manager.getEndY() || y < this.manager.getStartY())) {
var step:Int = Std.int(-this.dy - yr);
for (i in 0...(step + 1)) {
var managerLMap2:LevelMap = this.manager.lMap;
var row2:Int = cy - i - 1;
var hit2:Bool = cx < 0 || cx >= managerLMap2.wid || row2 < 0 || row2 >= managerLMap2.hei || managerLMap2.collisions[cx + row2 * managerLMap2.wid] & 1 != 0;
if (hit2) {
y = (cy - i) * 24;
collFound = true;
}
}
}
}
if (collFound) {
} else {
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
