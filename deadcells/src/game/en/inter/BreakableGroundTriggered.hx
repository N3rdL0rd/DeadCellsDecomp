// This file has been completely decompiled.
package en.inter;

import level.LevelMap;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;
import light.Visibility.Wall;

class BreakableGroundTriggered extends en.Interactive {
    public static var __eclids: Array<Int> = [2079, 47977, 38538];

    @:s public var cwid: Int;
    @:s public var chei: Int;
    public var root: h2d.Object;
    public var blocks: Array<HSprite>;
    public var lightSegment: Wall;

    public function new(lvl: pr.Level, x: Int, y: Int, w: Int, h: Int) {
        super(lvl, x, y);
        this.cwid = w;
        this.chei = h;
        super.set_team(this._level.teamHero);
        super.setPosCase(x, y, 0.0, 0.0);
        super.disableAllPhysics();
        this.onScreenPadding = Std.int(Math.max(w, h) * 24.0);
        var n: Int = y + h;
        for (cy in y...n) {
            var n2: Int;
            n2 = x + w;
            for (cx in x...n2) {
                var lvlMap: LevelMap;
                lvlMap = lvl.map;
                var wid2: Int;
                wid2 = lvlMap.wid;
                var cdat: Int;
                cdat = lvlMap.collisions[cx + cy * lvlMap.wid];
                cdat = cdat | 1 | 128 | 2;
                var lvlMap2: LevelMap;
                lvlMap2 = lvl.map;
                var collisions: Array<Int>;
                collisions = cast lvlMap2.collisions;
                var wid3: Int;
                wid3 = lvlMap2.wid;
                collisions[cx + cy * lvlMap2.wid] = cdat;
            }
        }
        var n3: Int = x + w;
        for (cx in x...n3) {
            var n4: Int;
            n4 = y + h + 3;
            for (cy in y + h...n4) {
                lvl.map.addSpot(21, cx, cy);
            }
        }
    }

    public override function initGfx(): Void {
        super.initGfx();
        this.root = new h2d.Object(null);
        var n: Int = this.cwid * this.chei;
        var blocks: Array<HSprite> = ([] : Array<HSprite>);
        if (n > 0) {
            blocks[n - 1] = cast null;
        }
        this.blocks = blocks;
        this._level.scroller.addChildAt(this.root, Const.DP_FOREGROUND_BG);
        var root2: h2d.Object = this.root;
        root2.x = this.cx * 24;
        root2.y = this.cy * 24;
        this.lightSegment = this._level.scroller.lightVisibility.createDynamicWall();
        var midY: Int = (this.cy + (this.chei >> 1)) * 24;
        this.lightSegment.setValues(this.cx * 24 + 0.1, midY, (this.cx + this.cwid) * 24 - 0.1, midY);
        var __dcNs: Null<Bool> = null;
        for (y in 0...this.chei) {
            for (x in 0...this.cwid) {
                var upper: Bool = y == 0;
                var lower: Bool = y == this.chei - 1;
                var root3: h2d.Object = this.root;
                var b: HSprite = new HSprite(this._level.slib, "dirt", 0, null);
                if (root3 != null) {
                    root3.addChild(b);
                }
                var bPivot: SpritePivot = b.pivot;
                bPivot.centerFactorX = 0.0;
                bPivot.centerFactorY = 0.0;
                bPivot.usingFactor = true;
                bPivot.isUndefined = false;
                if (__dcNs != null) {
                    b.smooth = __dcNs;
                }
                b.x = x * 24;
                b.y = y * 24;
                b.blendMode = h2d.BlendMode.None;
                this._level.lDisp.applyLayerConf(b, "MainFrontWalls");
                this.blocks[y * this.cwid + x] = b;
                if (upper) {
                    var centerFactorX: Null<Float> = 0.0;
                    var centerFactorY: Null<Float> = 1.0;
                    if (centerFactorY == null) {
                        centerFactorY = 0.0;
                    }
                    if (centerFactorX == null) {
                        centerFactorX = 0.0;
                    }
                    var e: HSprite = new HSprite(this._level.slib, "ground", 0, null);
                    if (b != null) {
                        b.addChild(e);
                    }
                    var ePivot: SpritePivot = e.pivot;
                    ePivot.centerFactorX = cast(centerFactorX, Float);
                    ePivot.centerFactorY = cast(centerFactorY, Float);
                    ePivot.usingFactor = true;
                    ePivot.isUndefined = false;
                    if (__dcNs != null) {
                        e.smooth = __dcNs;
                    }
                    e.blendMode = h2d.BlendMode.None;
                    this._level.lDisp.applyLayerConf(e, "MainFrontWalls");
                }
                if (lower) {
                    var centerFactorX2: Null<Float> = 0.0;
                    var centerFactorY2: Null<Float> = -1.0;
                    if (centerFactorY2 == null) {
                        centerFactorY2 = 0.0;
                    }
                    if (centerFactorX2 == null) {
                        centerFactorX2 = 0.0;
                    }
                    var e: HSprite = new HSprite(this._level.slib, "ceiling", 0, null);
                    if (b != null) {
                        b.addChild(e);
                    }
                    var e1Pivot: SpritePivot = e.pivot;
                    e1Pivot.centerFactorX = cast(centerFactorX2, Float);
                    e1Pivot.centerFactorY = cast(centerFactorY2, Float);
                    e1Pivot.usingFactor = true;
                    e1Pivot.isUndefined = false;
                    if (__dcNs != null) {
                        e.smooth = __dcNs;
                    }
                    e.blendMode = h2d.BlendMode.None;
                    this._level.lDisp.applyLayerConf(e, "MainFrontWalls");
                }
            }
        }
    }

    public override function onDie(): Void {
        super.onDie();
        this.visible = false;
        var n: Int = this.cy + this.chei;
        for (cy in this.cy...n) {
            var n2: Int;
            n2 = this.cx + this.cwid;
            for (cx in this.cx...n2) {
                var levelMap: LevelMap;
                levelMap = this._level.map;
                var wid2: Int;
                wid2 = levelMap.wid;
                var cdat: Int;
                cdat = levelMap.collisions[cx + cy * levelMap.wid];
                var cdat1: Int;
                cdat1 = cdat & -2 & -129 & -3;
                cdat = cdat1;
                var levelMap2: LevelMap;
                levelMap2 = this._level.map;
                var collisions: Array<Int>;
                collisions = cast levelMap2.collisions;
                var wid3: Int;
                wid3 = levelMap2.wid;
                collisions[cx + cy * levelMap2.wid] = cdat1;
                var e: en.GroundPart;
                e = new en.GroundPart(this._level, cx, cy, null, false, false);
                e.init();
            }
        }
        var n3: Int = this.cx + this.cwid;
        for (cx in this.cx...n3) {
            var n4: Int;
            n4 = this.cy + this.chei + 3;
            for (cy in this.cy + this.chei...n4) {
                this._level.map.removeSpot(21, cx, cy);
            }
        }
        this._level.fx.breakGroundLight(this.cx, this.cy, this.cwid, this.chei);
        this._level.needReparsePlatforms(null);
        this._level.scroller.lightVisibility.releaseDynamicWall(this.lightSegment);
        this._level.game.hud.minimap.invalidateMinimap();
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        this.root.set_visible(!this.isOutOfGame && this.visible);
    }

    public override function disposeGfx(): Void {
        var root: h2d.Object = this.root;
        if (root != null && root.parent != null) {
            root.parent.removeChild(root);
        }
        super.disposeGfx();
    }

    public override function postUpdate(): Void {
        super.postUpdate();
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.BreakableGroundTriggered.__eclids;
    }
}
