// This file has been completely decompiled.
package en.inter;

import level.LevelMap;
import libs.heaps.slib.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import light.Visibility.Wall;

class BreakableTile extends en.Interactive {
    public static var __eclids: Array<Int> = [50144, 47977, 38538];

    @:s public var cwid: Int;
    @:s public var chei: Int;
    public var root: h2d.Object;
    public var lightSegment: Wall;
    public var lastHitDir: Int;
    public var shake: Float;
    public var tileUp: HSprite;
    public var tileDown: HSprite;
    public var tileRight: HSprite;
    public var tileLeft: HSprite;
    public var shouldKillSurroundingBlocks: Bool = true;
    public var lastReceivedAtkSource: Entity;
    @:s public var broken: Bool = false;
    @:s public var horizontal: Bool = false;
    public var glowRatio: Float = 0.0;

    public function new(lvl: pr.Level, x: Int, y: Int, width: Int, height: Int, _horizontal: Bool) {
        super(lvl, x, y);
        super.disableAllPhysics();
        super.initLife(1.0, null);
        this.horizontal = _horizontal;
        super.set_team(this._level.teamProp);
        super.set_targetable(true);
        this.hei = 24 * height;
        this.radius = (width / 2.0 + 0.1) * 24.0;
        this.cwid = 1;
        this.chei = height;
        this.setPosPixel(x * 24, y * 24);
        this.xr = 0.5;
        this.yr = 1.0;
        this.setAffectS(25, 99999.0);
        this.setAffectS(76, 99999.0);
        var halfWid: Int = Std.int(this.cwid / 2.0);
        var lvlMap: LevelMap = lvl.map;
        var cdat: Int = lvlMap.collisions[this.cx + this.cy * lvlMap.wid];
        cdat = cdat | 1;
        cdat = cdat | 128;
        cdat = cdat & -9;
        cdat = cdat | 2;
        var lvlMap2: LevelMap = lvl.map;
        lvlMap2.collisions[x + y * lvlMap2.wid] = cdat;
    }

    public override function setPosCase(x: Int, y: Int, xr: Null<Float>, yr: Null<Float>): Void {
        this.cx = x;
        this.cy = y;
        var xr2: Float = (xr == null ? 0.3 + Math.random() * 0.39999999999999997 : cast(xr, Float));
        this.xr = xr2;
        var yr2: Float = (yr == null ? 1.0 : cast(yr, Float));
        this.yr = yr2;
        super.updateLastSprPos();
    }

    public override function setPosPixel(x: Float, y: Float): Void {
        this.cx = Std.int(x / 24.0);
        this.cy = Std.int(y / 24.0);
        this.xr = (x - this.cx * 24) / 24.0;
        this.yr = (y - this.cy * 24) / 24.0;
        super.updateLastSprPos();
    }

    public override function isInQuadTree(): Bool {
        return true;
    }

    public override function isBreakableByHero(): Bool {
        return true;
    }

    public override function initGfx(): Void {
        super.initGfx();
        this.root = new h2d.Object(null);
        this._level.scroller.addChildAt(this.root, Const.DP_FOREGROUND_BG);
        var root2: h2d.Object = this.root;
        root2.x = this.cx * 24;
        root2.y = this.cy * 24;
        this.lightSegment = this._level.scroller.lightVisibility.createDynamicWall();
        var midY: Int = (this.cy + (this.chei >> 1)) * 24;
        this.lightSegment.setValues(this.cx * 24 + 0.1, midY, (this.cx + this.cwid) * 24 - 0.1, midY);
        var name: String = "breakableHorizontal";
        if (!this.horizontal) {
            name = "breakableVertical";
        }
        var slib2: SpriteLib = this._level.slib;
        var rtSpriteRandom18: ((Int) -> Int) = null;
        var root3: h2d.Object = this.root;
        var rtSpriteZero18: Int = 0;
        if (name == null || rtSpriteZero18 < 0 || !slib2.groups.exists(name) || rtSpriteZero18 >= (slib2.groups.get(name) : LibGroup).frames.length) {
            throw "Unknown group " + name;
        }
        var currentGroup: LibGroup = (name == null ? slib2.currentGroup : slib2.groups.get(name));
        var n: Null<Int> = (rtSpriteRandom18 == null ? Std.random : rtSpriteRandom18)(currentGroup.frames.length);
        var rtSpriteSmooth26: Null<Bool> = null;
        if (n == null) {
            n = 0;
        }
        var tile: HSprite = new HSprite(slib2, name, n);
        if (root3 != null) {
            root3.addChild(tile);
        }
        var tilePivot: SpritePivot = tile.pivot;
        tilePivot.centerFactorX = 0.0;
        tilePivot.centerFactorY = 0.0;
        tilePivot.usingFactor = true;
        tilePivot.isUndefined = false;
        if (rtSpriteSmooth26 != null) {
            tile.smooth = rtSpriteSmooth26;
        }
        var tilePivot2: SpritePivot = tile.pivot;
        tilePivot2.centerFactorX = 0.25;
        tilePivot2.centerFactorY = 0.25;
        tilePivot2.usingFactor = true;
        tilePivot2.isUndefined = false;
        tile.x = 0.0;
        tile.y = 0.0;
        tile.blendMode = h2d.BlendMode.None;
        this._level.lDisp.applyLayerConf(tile, "MainFrontWalls");
        if (this.horizontal) {
            var slib3: SpriteLib = this._level.slib;
            var rtSpriteRandom52: ((Int) -> Int) = null;
            var root4: h2d.Object = this.root;
            var rtSpriteZero52: Int = 0;
            if (rtSpriteZero52 < 0 || !slib3.groups.exists("breakableStampRight") || rtSpriteZero52 >= (slib3.groups.get("breakableStampRight") : LibGroup).frames.length) {
                throw "Unknown group " + "breakableStampRight";
            }
            var n2: Null<Int> = (rtSpriteRandom52 == null ? Std.random : rtSpriteRandom52)((slib3.groups.get("breakableStampRight") : LibGroup).frames.length);
            var rtSpriteSmooth62: Null<Bool> = null;
            if (n2 == null) {
                n2 = 0;
            }
            var hSprite: HSprite = new HSprite(slib3, "breakableStampRight", n2);
            if (root4 != null) {
                root4.addChild(hSprite);
            }
            var pivot2: SpritePivot = hSprite.pivot;
            pivot2.centerFactorX = 0.0;
            pivot2.centerFactorY = 0.0;
            pivot2.usingFactor = true;
            pivot2.isUndefined = false;
            if (rtSpriteSmooth62 != null) {
                hSprite.smooth = rtSpriteSmooth62;
            }
            this.tileRight = hSprite;
            var slib4: SpriteLib = this._level.slib;
            var rtSpriteRandom77: ((Int) -> Int) = null;
            var root5: h2d.Object = this.root;
            var rtSpriteZero77: Int = 0;
            if (rtSpriteZero77 < 0 || !slib4.groups.exists("breakableStampLeft") || rtSpriteZero77 >= (slib4.groups.get("breakableStampLeft") : LibGroup).frames.length) {
                throw "Unknown group " + "breakableStampLeft";
            }
            var n3: Null<Int> = (rtSpriteRandom77 == null ? Std.random : rtSpriteRandom77)((slib4.groups.get("breakableStampLeft") : LibGroup).frames.length);
            var rtSpriteSmooth87: Null<Bool> = null;
            if (n3 == null) {
                n3 = 0;
            }
            var hSprite2: HSprite = new HSprite(slib4, "breakableStampLeft", n3);
            if (root5 != null) {
                root5.addChild(hSprite2);
            }
            var pivot3: SpritePivot = hSprite2.pivot;
            pivot3.centerFactorX = 0.0;
            pivot3.centerFactorY = 0.0;
            pivot3.usingFactor = true;
            pivot3.isUndefined = false;
            if (rtSpriteSmooth87 != null) {
                hSprite2.smooth = rtSpriteSmooth87;
            }
            this.tileLeft = hSprite2;
            var tileLeft: HSprite = this.tileLeft;
            tileLeft.x = -0.5;
            tileLeft.y = 0.0;
            var tileRight: HSprite = this.tileRight;
            tileRight.x = 1.0;
            tileRight.y = 0.0;
            var tileRightPivot: SpritePivot = this.tileRight.pivot;
            tileRightPivot.centerFactorX = -0.75;
            tileRightPivot.centerFactorY = 0.0;
            tileRightPivot.usingFactor = true;
            tileRightPivot.isUndefined = false;
            var tileLeftPivot: SpritePivot = this.tileLeft.pivot;
            tileLeftPivot.centerFactorX = 1.0;
            tileLeftPivot.centerFactorY = 0.0;
            tileLeftPivot.usingFactor = true;
            tileLeftPivot.isUndefined = false;
            this.tileLeft.set_visible(false);
            this.tileRight.set_visible(false);
            this.tileRight.blendMode = h2d.BlendMode.None;
            this.tileLeft.blendMode = h2d.BlendMode.None;
            this._level.lDisp.applyLayerConf(this.tileLeft, "MainFrontWalls");
            this._level.lDisp.applyLayerConf(this.tileRight, "MainFrontWalls");
        } else {
            var slib5: SpriteLib = this._level.slib;
            var root6: h2d.Object = this.root;
            var rtSpriteRandom129: ((Int) -> Int) = null;
            var rtSpriteZero129: Int = 0;
            if (rtSpriteZero129 < 0 || !slib5.groups.exists("breakableStampUp") || rtSpriteZero129 >= (slib5.groups.get("breakableStampUp") : LibGroup).frames.length) {
                throw "Unknown group " + "breakableStampUp";
            }
            var n4: Null<Int> = (rtSpriteRandom129 == null ? Std.random : rtSpriteRandom129)((slib5.groups.get("breakableStampUp") : LibGroup).frames.length);
            var rtSpriteSmooth139: Null<Bool> = null;
            if (n4 == null) {
                n4 = 0;
            }
            var hSprite3: HSprite = new HSprite(slib5, "breakableStampUp", n4);
            if (root6 != null) {
                root6.addChild(hSprite3);
            }
            var pivot4: SpritePivot = hSprite3.pivot;
            pivot4.centerFactorX = 0.0;
            pivot4.centerFactorY = 0.0;
            pivot4.usingFactor = true;
            pivot4.isUndefined = false;
            if (rtSpriteSmooth139 != null) {
                hSprite3.smooth = rtSpriteSmooth139;
            }
            this.tileUp = hSprite3;
            var slib6: SpriteLib = this._level.slib;
            var root7: h2d.Object = this.root;
            var rtSpriteRandom154: ((Int) -> Int) = null;
            var rtSpriteZero154: Int = 0;
            if (rtSpriteZero154 < 0 || !slib6.groups.exists("breakableStampDown") || rtSpriteZero154 >= (slib6.groups.get("breakableStampDown") : LibGroup).frames.length) {
                throw "Unknown group " + "breakableStampDown";
            }
            var n5: Null<Int> = (rtSpriteRandom154 == null ? Std.random : rtSpriteRandom154)((slib6.groups.get("breakableStampDown") : LibGroup).frames.length);
            var rtSpriteSmooth164: Null<Bool> = null;
            if (n5 == null) {
                n5 = 0;
            }
            var hSprite4: HSprite = new HSprite(slib6, "breakableStampDown", n5);
            if (root7 != null) {
                root7.addChild(hSprite4);
            }
            var pivot5: SpritePivot = hSprite4.pivot;
            pivot5.centerFactorX = 0.0;
            pivot5.centerFactorY = 0.0;
            pivot5.usingFactor = true;
            pivot5.isUndefined = false;
            if (rtSpriteSmooth164 != null) {
                hSprite4.smooth = rtSpriteSmooth164;
            }
            this.tileDown = hSprite4;
            var tileUp: HSprite = this.tileUp;
            tileUp.x = 0.0;
            tileUp.y = 1.0;
            var tileDown: HSprite = this.tileDown;
            tileDown.x = 0.0;
            tileDown.y = -0.5;
            var tileUpPivot: SpritePivot = this.tileUp.pivot;
            tileUpPivot.centerFactorX = 0.0;
            tileUpPivot.centerFactorY = 1.0;
            tileUpPivot.usingFactor = true;
            tileUpPivot.isUndefined = false;
            var tileDownPivot: SpritePivot = this.tileDown.pivot;
            tileDownPivot.centerFactorX = 0.0;
            tileDownPivot.centerFactorY = -0.75;
            tileDownPivot.usingFactor = true;
            tileDownPivot.isUndefined = false;
            this.tileUp.set_visible(false);
            this.tileDown.set_visible(false);
            this.tileDown.blendMode = h2d.BlendMode.None;
            this.tileUp.blendMode = h2d.BlendMode.None;
            this._level.lDisp.applyLayerConf(this.tileUp, "MainFrontWalls");
            this._level.lDisp.applyLayerConf(this.tileDown, "MainFrontWalls");
        }
    }

    public override function disposeGfx(): Void {
        var root: h2d.Object = this.root;
        if (root != null && root.parent != null) {
            root.parent.removeChild(root);
        }
        super.disposeGfx();
    }

    public function updateEdgeVisual(side: String): Void {
        if (this.horizontal) {
            if (side == "left") {
                this.tileLeft.set_visible(true);
            } else {
                if (side == "right") {
                    this.tileRight.set_visible(true);
                }
            }
        } else {
            if (side == "up") {
                this.tileUp.set_visible(true);
            } else {
                if (side == "down") {
                    this.tileDown.set_visible(true);
                }
            }
        }
    }

    public override function bump(dx: Float, dy: Float, ignoreResist: Null<Bool> = null): Void {
    }

    public override function onDamage(a: tool.atk.AttackData): Void {
        super.onDamage(a);
        var dir: Int;
        if (a.carrier != null) {
            var carrier: Entity = (a.carrier != null ? a.carrier : a.source);
            dir = carrier.dir;
        } else {
            dir = a.dirSourceToTarget();
        }
        this.lastHitDir = dir;
        this.lastReceivedAtkSource = a.source;
    }

    public override function applyAttackResult(a: tool.atk.AttackData): Void {
        super.applyAttackResult(a);
        var aSource: Entity = a.source;
        var dirTo: Int = (aSource == null ? this.dir : ((aSource.cx + aSource.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
        this.shake = 1.5;
        this._level.fx.hitLines((this.cx + this.xr) * 24.0 + 24.0 * (this.cwid * 0.5) * dirTo, (this.cy + this.yr) * 24.0 - this.hei * 0.5, dirTo, 16777215, null, 5, 7);
        var fastDestroy: Null<Bool> = true;
        if (fastDestroy == null) {
            fastDestroy = false;
        }
        var e: en.GroundPart = new en.GroundPart(this._level, this.cx, this.cy, a.source, fastDestroy, true);
        e.init();
        e.xr = 0.25;
        e.yr = 0.5;
        var n: Int = this.lastHitDir * 2;
        var value: Float = Math.random() * 0.4;
        e.bump(n + (-0.2 + value), -0.2 + Math.random() * 0.4, null);
        var fastDestroy2: Null<Bool> = true;
        if (fastDestroy2 == null) {
            fastDestroy2 = false;
        }
        var e2: en.GroundPart = new en.GroundPart(this._level, this.cx, this.cy, a.source, fastDestroy2, true);
        e2.init();
        e2.xr = 0.5;
        e2.yr = 0.5;
        var n2: Int = this.lastHitDir * 2;
        var value2: Float = Math.random() * 0.4;
        e2.bump(n2 + (-0.2 + value2), -0.2 + Math.random() * 0.4, null);
        var fastDestroy3: Null<Bool> = true;
        if (fastDestroy3 == null) {
            fastDestroy3 = false;
        }
        var e3: en.GroundPart = new en.GroundPart(this._level, this.cx, this.cy, a.source, fastDestroy3, true);
        e3.init();
        e3.xr = 0.25;
        e3.yr = 1.0;
        var n3: Int = this.lastHitDir * 2;
        var value3: Float = Math.random() * 0.4;
        e3.bump(n3 + (-0.2 + value3), -0.2 + Math.random() * 0.4, null);
        var fastDestroy4: Null<Bool> = true;
        if (fastDestroy4 == null) {
            fastDestroy4 = false;
        }
        e = new en.GroundPart(this._level, this.cx, this.cy, a.source, fastDestroy4, true);
        e.init();
        e.xr = 0.5;
        e.yr = 1.0;
        var n4: Int = this.lastHitDir * 2;
        var value4: Float = Math.random() * 0.4;
        e.bump(n4 + (-0.2 + value4), -0.2 + Math.random() * 0.4, null);
    }

    public override function onDie(): Void {
        super.onDie();
        this.visible = false;
        this.removeSpotLogic(this.cx, this.cy);
        this._level.lAudio.playEventAt(hxd.Res.sfx.inter.door_break, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        var x: Int = Std.int(this.cx);
        var y: Int = Std.int(this.cy);
        var levelMap: LevelMap = this._level.map;
        var cdat: Int = levelMap.collisions[x + y * levelMap.wid];
        cdat = cdat & -2;
        cdat = cdat & -129;
        cdat = cdat & -3;
        var levelMap2: LevelMap = this._level.map;
        levelMap2.collisions[x + y * levelMap2.wid] = cdat;
        this._level.needReparsePlatforms(null);
        for (entity in this._level.listCurrentQuadElements) {
            if (Std.is(entity, en.inter.BreakableTile)) {
                if (this.horizontal) {
                    if (entity.cx == this.cx - 1 && entity.cy == this.cy || entity.cx == this.cx + 1 && entity.cy == this.cy) {
                        if (entity.cx == this.cx - 1) {
                            (cast entity : en.inter.BreakableTile).updateEdgeVisual("right");
                        } else {
                            if (entity.cx == this.cx + 1) {
                                (cast entity : en.inter.BreakableTile).updateEdgeVisual("left");
                            }
                        }
                    }
                } else {
                    if (!this.horizontal && (entity.cx == this.cx && entity.cy == this.cy - 1 || entity.cx == this.cx && entity.cy == this.cy + 1)) {
                        if (entity.cy == this.cy - 1) {
                            (cast entity : en.inter.BreakableTile).updateEdgeVisual("down");
                        } else {
                            if (entity.cy == this.cy + 1) {
                                (cast entity : en.inter.BreakableTile).updateEdgeVisual("up");
                            }
                        }
                    }
                }
                if ((entity.cx == this.cx - 1 && entity.cy == this.cy || entity.cx == this.cx + 1 && entity.cy == this.cy || entity.cx == this.cx && entity.cy == this.cy - 1 || entity.cx == this.cx && entity.cy == this.cy + 1) && entity.destroyed == false) {
                    this.removeSpotLogic(entity.cx, entity.cy);
                    (cast entity : en.inter.BreakableTile).setColSpotLogic(this._level);
                }
            }
        }
        if (this.shouldKillSurroundingBlocks) {
            this.destroyBreakableAbove(this.lastReceivedAtkSource);
        }
        var decoCounter: Int = 0;
        while (decoCounter < this._level.lDisp.customDecos.length) {
            var deco: en.LoreDeco;
            deco = this._level.lDisp.customDecos[decoCounter];
            if (deco.cx == this.cx && deco.cy == this.cy) {
                this._level.lDisp.customDecos.remove(deco);
                deco.dispose();
            } else {
                decoCounter++;
            }
        }
        var levelMap3: LevelMap = this._level.map;
        var leftCx: Int = this.cx - 1;
        var cy2: Int = this.cy;
        var hasCollBit: Bool = (leftCx >= 0 && leftCx < levelMap3.wid && cy2 >= 0 && cy2 < levelMap3.hei ? levelMap3.collisions[leftCx + cy2 * levelMap3.wid] & 1 != 0 : true);
        if (hasCollBit) {
            this.removeSpotLogic(this.cx - 1, this.cy);
            this.setColSpotLogic(this._level, this.cx - 1, this.cy);
        }
        var levelMap4: LevelMap = this._level.map;
        var rightCx: Int = this.cx + 1;
        var cy3: Int = this.cy;
        var hasCollBit2: Bool = (rightCx >= 0 && rightCx < levelMap4.wid && cy3 >= 0 && cy3 < levelMap4.hei ? levelMap4.collisions[rightCx + cy3 * levelMap4.wid] & 1 != 0 : true);
        if (hasCollBit2) {
            this.removeSpotLogic(this.cx + 1, this.cy);
            this.setColSpotLogic(this._level, this.cx + 1, this.cy);
        }
        var levelMap5: LevelMap = this._level.map;
        var cx2: Int = this.cx;
        var aboveCy: Int = this.cy - 1;
        var hasCollBit3: Bool = (cx2 >= 0 && cx2 < levelMap5.wid && aboveCy >= 0 && aboveCy < levelMap5.hei ? levelMap5.collisions[cx2 + aboveCy * levelMap5.wid] & 1 != 0 : true);
        if (hasCollBit3) {
            this.removeSpotLogic(this.cx, this.cy - 1);
            this.setColSpotLogic(this._level, this.cx, this.cy - 1);
        }
        var levelMap6: LevelMap = this._level.map;
        var cx3: Int = this.cx;
        var belowCy: Int = this.cy + 1;
        var hasCollBit4: Bool = (cx3 >= 0 && cx3 < levelMap6.wid && belowCy >= 0 && belowCy < levelMap6.hei ? levelMap6.collisions[cx3 + belowCy * levelMap6.wid] & 1 != 0 : true);
        if (hasCollBit4) {
            this.removeSpotLogic(this.cx, this.cy + 1);
            this.setColSpotLogic(this._level, this.cx, this.cy + 1);
        }
        this._level.scroller.lightVisibility.releaseDynamicWall(this.lightSegment);
        this._level.game.hud.minimap.invalidateMinimap();
        this._level.qTree.remove(this.cx, this.cy, this);
        this._level.viewport.shakeS(0.5, 0.5, 0.3);
    }

    public function setColSpotLogic(lvl: pr.Level, _cx: Int = -1, _cy: Int = -1): Void {
        if (_cx != -1) {
            this.spotLogic(lvl, _cx, _cy);
        } else {
            this.spotLogic(lvl, this.cx, this.cy);
        }
    }

    public function spotLogic(lvl: pr.Level, cx: Int, cy: Int): Void {
        var lvlMap: LevelMap = lvl.map;
        if (!(lvlMap.hasColl(cx + 1, cy))) {
            lvl.map.addSpot(19, cx + 1, cy);
        }
        var lvlMap6: LevelMap = lvl.map;
        if (!(lvlMap6.hasColl(cx - 1, cy))) {
            lvl.map.addSpot(20, cx - 1, cy);
        }
        var lvlMap7: LevelMap = lvl.map;
        var noColl: Bool;
        if (!(lvlMap7.hasColl(cx - 1, cy))) {
            var lvlMap2: LevelMap = lvl.map;
            var leftCx: Int = cx - 1;
            noColl = !(lvlMap2.hasColl(leftCx, cy - 1));
        } else {
            noColl = false;
        }
        var flag2: Bool;
        if (noColl) {
            var lvlMap8: LevelMap = lvl.map;
            flag2 = !(cx >= 0 && cx < lvlMap8.wid && cy >= 0 && cy < lvlMap8.hei && lvlMap8.collisions[cx + cy * lvlMap8.wid] & 512 != 0);
        } else {
            flag2 = false;
        }
        if (flag2) {
            lvl.map.addSpot(10, cx - 1, cy);
        }
        var lvlMap9: LevelMap = lvl.map;
        var noColl2: Bool;
        if (!(lvlMap9.hasColl(cx + 1, cy))) {
            var lvlMap3: LevelMap = lvl.map;
            var rightCx: Int = cx + 1;
            noColl2 = !(lvlMap3.hasColl(rightCx, cy - 1));
        } else {
            noColl2 = false;
        }
        var flag4: Bool;
        if (noColl2) {
            var lvlMap10: LevelMap = lvl.map;
            flag4 = !(cx >= 0 && cx < lvlMap10.wid && cy >= 0 && cy < lvlMap10.hei && lvlMap10.collisions[cx + cy * lvlMap10.wid] & 512 != 0);
        } else {
            flag4 = false;
        }
        if (flag4) {
            lvl.map.addSpot(9, cx + 1, cy);
        }
        var lvlMap11: LevelMap = lvl.map;
        var noColl3: Bool;
        if (!(lvlMap11.hasColl(cx - 1, cy))) {
            var lvlMap4: LevelMap = lvl.map;
            noColl3 = !(lvlMap4.hasColl(cx, cy - 1));
        } else {
            noColl3 = false;
        }
        var flag6: Bool;
        if (noColl3) {
            var lvlMap12: LevelMap = lvl.map;
            flag6 = !(lvlMap12.hasColl(cx, cy - 2));
        } else {
            flag6 = false;
        }
        if (flag6) {
            lvl.map.addSpot(15, cx - 1, cy);
            lvl.map.addSpot(15, cx - 1, cy + 1);
            lvl.map.addSpot(15, cx - 1, cy + 2);
        }
        var lvlMap13: LevelMap = lvl.map;
        var noColl4: Bool;
        if (!(lvlMap13.hasColl(cx + 1, cy))) {
            var lvlMap5: LevelMap = lvl.map;
            noColl4 = !(lvlMap5.hasColl(cx, cy - 1));
        } else {
            noColl4 = false;
        }
        var flag8: Bool;
        if (noColl4) {
            var lvlMap14: LevelMap = lvl.map;
            flag8 = !(lvlMap14.hasColl(cx, cy - 2));
        } else {
            flag8 = false;
        }
        if (flag8) {
            lvl.map.addSpot(14, cx + 1, cy);
            lvl.map.addSpot(14, cx + 1, cy + 1);
            lvl.map.addSpot(14, cx + 1, cy + 2);
        }
    }

    public override function setAffectS(x: Int, sec: Float, val: Float = 0.0, ignoreResist: Null<Bool> = false): Void {
        switch (x) {
            case 89, 90:
            default:
                super.setAffectS(x, sec, val, ignoreResist);
        }
    }

    public function removeSpotLogic(posX: Int, posY: Int): Void {
        this._level.map.removeSpot(19, posX + 1, posY);
        this._level.map.removeSpot(20, posX - 1, posY);
        this._level.map.removeSpot(15, posX - 1, posY);
        this._level.map.removeSpot(15, posX - 1, posY + 1);
        this._level.map.removeSpot(15, posX - 1, posY + 2);
        this._level.map.removeSpot(14, posX + 1, posY);
        this._level.map.removeSpot(14, posX + 1, posY + 1);
        this._level.map.removeSpot(14, posX + 1, posY + 2);
        this._level.map.removeSpot(9, posX + 1, posY);
        this._level.map.removeSpot(10, posX - 1, posY);
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.visible) {
            var h: en.Hero = this._level.game.hero;
            if (h.life > 0 && !h.destroyed && h.canBreakTiles()) {
                if (h.dir == ((this.cx + this.xr) * 24.0 < (h.cx + h.xr) * 24.0 ? -1 : 1) && h.cy == this.cy) {
                    var dx: Float;
                    dx = h.cx - this.cx;
                    if ((dx < 0.0 ? -dx : dx) <= 2.0 && !this.cd.hasSetF("rollHit", this.cd.baseFps, false)) {
                        tool.atk.AttackUtils.createFromHeroAndHit(h, 1, Std.int((h.brutalityTier + h.survivalTier + h.tacticTier) / 3.0), this);
                        this.destroyBreakableAbove(null);
                    }
                }
            }
        }
    }

    public function destroyBreakableAbove(_source: Entity): Void {
        var attackedSecond: Bool = false;
        var waitingThirdToAttack: Entity = null;
        var attackTile: ((Entity) -> Void) = (tileToBreak: Entity) -> {
            (cast tileToBreak : en.inter.BreakableTile).shouldKillSurroundingBlocks = false;
            if (_source != null && _source._team == this._level.teamMob && Std.is(_source, en.Mob)) {
                tool.atk.AttackUtils.createFromMobAndHit(_source, 1, Std.int((_source.brutalityTier + _source.survivalTier + _source.tacticTier) / 3.0), tileToBreak);
            } else {
                var hero: en.Hero = this._level.game.hero;
                var tier: Float = (hero.brutalityTier + hero.survivalTier + hero.tacticTier) / 3.0;
                tool.atk.AttackUtils.createFromHeroAndHit(this._level.game.hero, 1, Std.int(tier), tileToBreak);
            }
            return;
        };
        for (entity in this._level.listCurrentQuadElements) {
            if (Std.is(entity, en.inter.BreakableTile)) {
                if (entity.cx == this.cx && entity.cy == this.cy - 1) {
                    attackTile(entity);
                    attackedSecond = true;
                    if (waitingThirdToAttack != null) {
                        attackTile(waitingThirdToAttack);
                        waitingThirdToAttack = null;
                    }
                } else {
                    if (entity.cx == this.cx && entity.cy == this.cy - 2) {
                        if (attackedSecond) {
                            attackTile(entity);
                        } else {
                            waitingThirdToAttack = entity;
                        }
                    }
                }
            }
        }
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        this.root.set_visible(!this.isOutOfGame && this.visible);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.BreakableTile.__eclids;
    }
}
