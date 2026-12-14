// This file has been completely decompiled.
package en.inter;

import level.LevelMap;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import light.Visibility.Wall;
class BreakableTile extends en.Interactive {
    public static var __eclids: Array<Int> = [50144, 47977, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.BreakableTile);

    public var cwid: Int;
    public var chei: Int;
    public var root: h2d.Object<Dynamic>;
    public var lightSegment: Wall;
    public var lastHitDir: Int;
    public var shake: Float;
    public var tileUp: HSprite;
    public var tileDown: HSprite;
    public var tileRight: HSprite;
    public var tileLeft: HSprite;
    public var shouldKillSurroundingBlocks: Bool;
    public var lastReceivedAtkSource: Entity;
    public var broken: Bool;
    public var horizontal: Bool;
    public var glowRatio: Float;

    public function new(lvl: pr.Level, x: Int, y: Int, width: Int, height: Int, _horizontal: Bool) {
        this.glowRatio = 0.0;
        this.horizontal = false;
        this.broken = false;
        this.shouldKillSurroundingBlocks = true;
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
        this.setAffectS(25, 99999.0, 0.0, null);
        this.setAffectS(76, 99999.0, 0.0, null);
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
        var var10: Float;
        var var11: Float;
        this.cx = x;
        this.cy = y;
        if (xr == null) {
            var10 = 0.3 + Math.random() * 0.39999999999999997;
        } else {
            var10 = cast(xr, Float);
        }
        this.xr = var10;
        if (yr == null) {
            var11 = 1.0;
        } else {
            var11 = cast(yr, Float);
        }
        this.yr = var11;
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
        var var93: LibGroup;
        super.initGfx();
        this.root = new h2d.Object<Dynamic>(null);
        this._level.scroller.addChildAt(this.root, Const.DP_FOREGROUND_BG);
        var root2: h2d.Object<Dynamic> = this.root;
        root2.posChanged = true;
        root2.x = this.cx * 24;
        root2.posChanged = true;
        root2.y = this.cy * 24;
        this.lightSegment = this._level.scroller.lightVisibility.createDynamicWall();
        var midY: Int = (this.cy + (this.chei >> 1)) * 24;
        this.lightSegment.setValues(this.cx * 24 + 0.1, midY, (this.cx + this.cwid) * 24 - 0.1, midY);
        var name: String = "breakableHorizontal";
        if (!this.horizontal) {
            name = "breakableVertical";
        }
        var slib2: SpriteLib = this._level.slib;
        var root3: h2d.Object<Dynamic> = this.root;
        if (name == null || 0 < 0 || !slib2.groups.exists(name) || (slib2.groups.get(name) : LibGroup).frames.length <= 0) {
            throw "Unknown group " + name;
        }
        if (name == null) {
            var93 = slib2.currentGroup;
        } else {
            var93 = slib2.groups.get(name);
        }
        var var31: Null<Int> = (null == null ? Std.random : null)(var93.frames.length);
        if (var31 == null) {
            var31 = 0;
        }
        var tile: HSprite = new HSprite(slib2, name, var31, null);
        if (root3 != null) {
            root3.addChild(tile);
        }
        var tilePivot: SpritePivot = tile.pivot;
        tilePivot.centerFactorX = 0.0;
        tilePivot.centerFactorY = 0.0;
        tilePivot.usingFactor = true;
        tilePivot.isUndefined = false;
        if (null != null) {
            tile.smooth = null;
        }
        var tilePivot2: SpritePivot = tile.pivot;
        tilePivot2.centerFactorX = 0.25;
        tilePivot2.centerFactorY = 0.25;
        tilePivot2.usingFactor = true;
        tilePivot2.isUndefined = false;
        tile.posChanged = true;
        tile.x = 0.0;
        tile.posChanged = true;
        tile.y = 0.0;
        tile.blendMode = h2d.BlendMode.None;
        this._level.lDisp.applyLayerConf(tile, "MainFrontWalls");
        if (this.horizontal) {
            var slib3: SpriteLib = this._level.slib;
            var root4: h2d.Object<Dynamic> = this.root;
            if (0 < 0 || !slib3.groups.exists("breakableStampRight") || (slib3.groups.get("breakableStampRight") : LibGroup).frames.length <= 0) {
                throw "Unknown group " + "breakableStampRight";
            }
            var var45: ((Int) -> Int) = (null == null ? Std.random : null);
            var var42: Int = (slib3.groups.get("breakableStampRight") : LibGroup).frames.length;
            var42 = var45(var42);
            var var133: Null<Int> = var42;
            if (var133 == null) {
                var133 = 0;
            }
            var hSprite: HSprite = new HSprite(slib3, "breakableStampRight", var133, null);
            if (root4 != null) {
                root4.addChild(hSprite);
            }
            var pivot2: SpritePivot = hSprite.pivot;
            pivot2.centerFactorX = 0.0;
            pivot2.centerFactorY = 0.0;
            pivot2.usingFactor = true;
            pivot2.isUndefined = false;
            if (null != null) {
                hSprite.smooth = null;
            }
            this.tileRight = hSprite;
            var slib4: SpriteLib = this._level.slib;
            var root5: h2d.Object<Dynamic> = this.root;
            if (0 < 0 || !slib4.groups.exists("breakableStampLeft") || (slib4.groups.get("breakableStampLeft") : LibGroup).frames.length <= 0) {
                throw "Unknown group " + "breakableStampLeft";
            }
            var var52: ((Int) -> Int) = (null == null ? Std.random : null);
            var var50: Int = (slib4.groups.get("breakableStampLeft") : LibGroup).frames.length;
            var50 = var52(var50);
            var var160: Null<Int> = var50;
            if (var160 == null) {
                var160 = 0;
            }
            var hSprite2: HSprite = new HSprite(slib4, "breakableStampLeft", var160, null);
            if (root5 != null) {
                root5.addChild(hSprite2);
            }
            var pivot3: SpritePivot = hSprite2.pivot;
            pivot3.centerFactorX = 0.0;
            pivot3.centerFactorY = 0.0;
            pivot3.usingFactor = true;
            pivot3.isUndefined = false;
            if (null != null) {
                hSprite2.smooth = null;
            }
            this.tileLeft = hSprite2;
            var tileLeft2: HSprite = this.tileLeft;
            tileLeft2.posChanged = true;
            tileLeft2.x = -0.5;
            tileLeft2.posChanged = true;
            tileLeft2.y = 0.0;
            var tileRight2: HSprite = this.tileRight;
            tileRight2.posChanged = true;
            tileRight2.x = 1.0;
            tileRight2.posChanged = true;
            tileRight2.y = 0.0;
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
            var root6: h2d.Object<Dynamic> = this.root;
            if (0 < 0 || !slib5.groups.exists("breakableStampUp") || (slib5.groups.get("breakableStampUp") : LibGroup).frames.length <= 0) {
                throw "Unknown group " + "breakableStampUp";
            }
            var var228: ((Int) -> Int) = (null == null ? Std.random : null);
            var var43: Int = (slib5.groups.get("breakableStampUp") : LibGroup).frames.length;
            var43 = var228(var43);
            var var234: Null<Int> = var43;
            if (var234 == null) {
                var234 = 0;
            }
            var hSprite3: HSprite = new HSprite(slib5, "breakableStampUp", var234, null);
            if (root6 != null) {
                root6.addChild(hSprite3);
            }
            var pivot4: SpritePivot = hSprite3.pivot;
            pivot4.centerFactorX = 0.0;
            pivot4.centerFactorY = 0.0;
            pivot4.usingFactor = true;
            pivot4.isUndefined = false;
            if (null != null) {
                hSprite3.smooth = null;
            }
            this.tileUp = hSprite3;
            var slib6: SpriteLib = this._level.slib;
            var root7: h2d.Object<Dynamic> = this.root;
            if (0 < 0 || !slib6.groups.exists("breakableStampDown") || (slib6.groups.get("breakableStampDown") : LibGroup).frames.length <= 0) {
                throw "Unknown group " + "breakableStampDown";
            }
            var var262: ((Int) -> Int) = (null == null ? Std.random : null);
            var var56: Int = (slib6.groups.get("breakableStampDown") : LibGroup).frames.length;
            var56 = var262(var56);
            var var268: Null<Int> = var56;
            if (var268 == null) {
                var268 = 0;
            }
            var hSprite4: HSprite = new HSprite(slib6, "breakableStampDown", var268, null);
            if (root7 != null) {
                root7.addChild(hSprite4);
            }
            var pivot5: SpritePivot = hSprite4.pivot;
            pivot5.centerFactorX = 0.0;
            pivot5.centerFactorY = 0.0;
            pivot5.usingFactor = true;
            pivot5.isUndefined = false;
            if (null != null) {
                hSprite4.smooth = null;
            }
            this.tileDown = hSprite4;
            var tileUp2: HSprite = this.tileUp;
            tileUp2.posChanged = true;
            tileUp2.x = 0.0;
            tileUp2.posChanged = true;
            tileUp2.y = 1.0;
            var tileDown2: HSprite = this.tileDown;
            tileDown2.posChanged = true;
            tileDown2.x = 0.0;
            tileDown2.posChanged = true;
            tileDown2.y = -0.5;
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
        var root2: h2d.Object<Dynamic> = this.root;
        if (root2 != null && root2.parent != null) {
            root2.parent.removeChild(root2);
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

    public override function bump(dx: Float, dy: Float, ignoreResist: Null<Bool> = false): Void {
    }

    public override function onDamage(a: tool.atk.AttackData): Void {
        var var6: Entity;
        var var3: Int;
        super.onDamage(a);
        if (a.carrier != null) {
            if (a.carrier != null) {
                var6 = a.carrier;
            } else {
                var6 = a.source;
            }
            var3 = var6.dir;
        } else {
            var3 = a.dirSourceToTarget();
        }
        this.lastHitDir = var3;
        this.lastReceivedAtkSource = a.source;
    }

    public override function applyAttackResult(a: tool.atk.AttackData): Void {
        var dirTo: Int;
        super.applyAttackResult(a);
        var aSource: Entity = a.source;
        if (aSource == null) {
            dirTo = this.dir;
        } else {
            dirTo = ((aSource.cx + aSource.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
        }
        this.shake = 1.5;
        this._level.fx.hitLines((this.cx + this.xr) * 24.0 + 24.0 * (this.cwid * 0.5) * dirTo, (this.cy + this.yr) * 24.0 - this.hei * 0.5, dirTo, 16777215, null, 5, 7);
        var var58: Null<Bool> = true;
        if (var58 == null) {
            var58 = false;
        }
        var e: en.GroundPart = new en.GroundPart(this._level, this.cx, this.cy, a.source, var58, true);
        e.init();
        e.xr = 0.25;
        e.yr = 0.5;
        var var68: Int = this.lastHitDir * 2;
        var var73: Float = Math.random() * 0.4;
        e.bump(var68 + (-0.2 + var73), -0.2 + Math.random() * 0.4, null);
        var var82: Null<Bool> = true;
        if (var82 == null) {
            var82 = false;
        }
        var e1: en.GroundPart = new en.GroundPart(this._level, this.cx, this.cy, a.source, var82, true);
        e1.init();
        e1.xr = 0.5;
        e1.yr = 0.5;
        var var95: Int = this.lastHitDir * 2;
        var var100: Float = Math.random() * 0.4;
        e1.bump(var95 + (-0.2 + var100), -0.2 + Math.random() * 0.4, null);
        var var109: Null<Bool> = true;
        if (var109 == null) {
            var109 = false;
        }
        var e11: en.GroundPart = new en.GroundPart(this._level, this.cx, this.cy, a.source, var109, true);
        e11.init();
        e11.xr = 0.25;
        e11.yr = 1.0;
        var var122: Int = this.lastHitDir * 2;
        var var127: Float = Math.random() * 0.4;
        e11.bump(var122 + (-0.2 + var127), -0.2 + Math.random() * 0.4, null);
        var var136: Null<Bool> = true;
        if (var136 == null) {
            var136 = false;
        }
        e = new en.GroundPart(this._level, this.cx, this.cy, a.source, var136, true);
        e.init();
        e.xr = 0.5;
        e.yr = 1.0;
        var var149: Int = this.lastHitDir * 2;
        var var154: Float = Math.random() * 0.4;
        e.bump(var149 + (-0.2 + var154), -0.2 + Math.random() * 0.4, null);
    }

    public override function onDie(): Void {
        var deco: en.LoreDeco;
        var var197: Bool;
        var var207: Bool;
        var var216: Bool;
        var var227: Bool;
        super.onDie();
        this.visible = false;
        this.removeSpotLogic(this.cx, this.cy);
        this._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/inter/door_break.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        var x: Int = Std.int(this.cx);
        var y: Int = Std.int(this.cy);
        var map2: LevelMap = this._level.map;
        var cdat: Int = map2.collisions[x + y * map2.wid];
        cdat = cdat & -2;
        cdat = cdat & -129;
        cdat = cdat & -3;
        var map3: LevelMap = this._level.map;
        map3.collisions[x + y * map3.wid] = cdat;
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
            deco = this._level.lDisp.customDecos[decoCounter];
            if (deco.cx == this.cx && deco.cy == this.cy) {
                this._level.lDisp.customDecos.remove(deco);
                deco.dispose();
            } else {
                decoCounter++;
            }
        }
        var map7: LevelMap = this._level.map;
        var var193: Int = this.cx - 1;
        var cy2: Int = this.cy;
        if (var193 >= 0 && var193 < map7.wid && cy2 >= 0 && cy2 < map7.hei) {
            var197 = map7.collisions[var193 + cy2 * map7.wid] & 1 != 0;
        } else {
            var197 = true;
        }
        if (var197) {
            this.removeSpotLogic(this.cx - 1, this.cy);
            this.setColSpotLogic(this._level, this.cx - 1, this.cy);
        }
        var map4: LevelMap = this._level.map;
        var var203: Int = this.cx + 1;
        var cy3: Int = this.cy;
        if (var203 >= 0 && var203 < map4.wid && cy3 >= 0 && cy3 < map4.hei) {
            var207 = map4.collisions[var203 + cy3 * map4.wid] & 1 != 0;
        } else {
            var207 = true;
        }
        if (var207) {
            this.removeSpotLogic(this.cx + 1, this.cy);
            this.setColSpotLogic(this._level, this.cx + 1, this.cy);
        }
        var map5: LevelMap = this._level.map;
        var cx2: Int = this.cx;
        var var213: Int = this.cy - 1;
        if (cx2 >= 0 && cx2 < map5.wid && var213 >= 0 && var213 < map5.hei) {
            var216 = map5.collisions[cx2 + var213 * map5.wid] & 1 != 0;
        } else {
            var216 = true;
        }
        if (var216) {
            this.removeSpotLogic(this.cx, this.cy - 1);
            this.setColSpotLogic(this._level, this.cx, this.cy - 1);
        }
        var map6: LevelMap = this._level.map;
        var cx3: Int = this.cx;
        var var224: Int = this.cy + 1;
        if (cx3 >= 0 && cx3 < map6.wid && var224 >= 0 && var224 < map6.hei) {
            var227 = map6.collisions[cx3 + var224 * map6.wid] & 1 != 0;
        } else {
            var227 = true;
        }
        if (var227) {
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
        var var111: Bool;
        var var129: Bool;
        var var175: Bool;
        var var193: Bool;
        var var238: Bool;
        var var258: Bool;
        var var318: Bool;
        var var338: Bool;
        var lvlMap: LevelMap = lvl.map;
        if (!(cx + 1 < 0 || cx + 1 >= lvlMap.wid || cy < 0 || cy >= lvlMap.hei || lvlMap.collisions[cx + 1 + cy * lvlMap.wid] & 1 != 0)) {
            lvl.map.addSpot(19, cx + 1, cy);
        }
        var lvlMap6: LevelMap = lvl.map;
        if (!(cx - 1 < 0 || cx - 1 >= lvlMap6.wid || cy < 0 || cy >= lvlMap6.hei || lvlMap6.collisions[cx - 1 + cy * lvlMap6.wid] & 1 != 0)) {
            lvl.map.addSpot(20, cx - 1, cy);
        }
        var lvlMap7: LevelMap = lvl.map;
        if (!(cx - 1 < 0 || cx - 1 >= lvlMap7.wid || cy < 0 || cy >= lvlMap7.hei || lvlMap7.collisions[cx - 1 + cy * lvlMap7.wid] & 1 != 0)) {
            var lvlMap2: LevelMap = lvl.map;
            var var94: Int = cx - 1;
            var111 = !(var94 < 0 || var94 >= lvlMap2.wid || cy - 1 < 0 || cy - 1 >= lvlMap2.hei || lvlMap2.collisions[var94 + (cy - 1) * lvlMap2.wid] & 1 != 0);
        } else {
            var111 = false;
        }
        if (var111) {
            var lvlMap8: LevelMap = lvl.map;
            var129 = !(cx >= 0 && cx < lvlMap8.wid && cy >= 0 && cy < lvlMap8.hei && lvlMap8.collisions[cx + cy * lvlMap8.wid] & 512 != 0);
        } else {
            var129 = false;
        }
        if (var129) {
            lvl.map.addSpot(10, cx - 1, cy);
        }
        var lvlMap9: LevelMap = lvl.map;
        if (!(cx + 1 < 0 || cx + 1 >= lvlMap9.wid || cy < 0 || cy >= lvlMap9.hei || lvlMap9.collisions[cx + 1 + cy * lvlMap9.wid] & 1 != 0)) {
            var lvlMap3: LevelMap = lvl.map;
            var var157: Int = cx + 1;
            var175 = !(var157 < 0 || var157 >= lvlMap3.wid || cy - 1 < 0 || cy - 1 >= lvlMap3.hei || lvlMap3.collisions[var157 + (cy - 1) * lvlMap3.wid] & 1 != 0);
        } else {
            var175 = false;
        }
        if (var175) {
            var lvlMap10: LevelMap = lvl.map;
            var193 = !(cx >= 0 && cx < lvlMap10.wid && cy >= 0 && cy < lvlMap10.hei && lvlMap10.collisions[cx + cy * lvlMap10.wid] & 512 != 0);
        } else {
            var193 = false;
        }
        if (var193) {
            lvl.map.addSpot(9, cx + 1, cy);
        }
        var lvlMap11: LevelMap = lvl.map;
        if (!(cx - 1 < 0 || cx - 1 >= lvlMap11.wid || cy < 0 || cy >= lvlMap11.hei || lvlMap11.collisions[cx - 1 + cy * lvlMap11.wid] & 1 != 0)) {
            var lvlMap4: LevelMap = lvl.map;
            var238 = !(cx < 0 || cx >= lvlMap4.wid || cy - 1 < 0 || cy - 1 >= lvlMap4.hei || lvlMap4.collisions[cx + (cy - 1) * lvlMap4.wid] & 1 != 0);
        } else {
            var238 = false;
        }
        if (var238) {
            var lvlMap12: LevelMap = lvl.map;
            var258 = !(cx < 0 || cx >= lvlMap12.wid || cy - 2 < 0 || cy - 2 >= lvlMap12.hei || lvlMap12.collisions[cx + (cy - 2) * lvlMap12.wid] & 1 != 0);
        } else {
            var258 = false;
        }
        if (var258) {
            lvl.map.addSpot(15, cx - 1, cy);
            lvl.map.addSpot(15, cx - 1, cy + 1);
            lvl.map.addSpot(15, cx - 1, cy + 2);
        }
        var lvlMap13: LevelMap = lvl.map;
        if (!(cx + 1 < 0 || cx + 1 >= lvlMap13.wid || cy < 0 || cy >= lvlMap13.hei || lvlMap13.collisions[cx + 1 + cy * lvlMap13.wid] & 1 != 0)) {
            var lvlMap5: LevelMap = lvl.map;
            var318 = !(cx < 0 || cx >= lvlMap5.wid || cy - 1 < 0 || cy - 1 >= lvlMap5.hei || lvlMap5.collisions[cx + (cy - 1) * lvlMap5.wid] & 1 != 0);
        } else {
            var318 = false;
        }
        if (var318) {
            var lvlMap14: LevelMap = lvl.map;
            var338 = !(cx < 0 || cx >= lvlMap14.wid || cy - 2 < 0 || cy - 2 >= lvlMap14.hei || lvlMap14.collisions[cx + (cy - 2) * lvlMap14.wid] & 1 != 0);
        } else {
            var338 = false;
        }
        if (var338) {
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
        var var43: Float;
        var cd2: tool.Cooldown;
        var cdBaseFps: Float;
        var var14: Bool;
        var var52: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var68: Bool;
        super.fixedUpdate();
        if (this.visible) {
            var h: en.Hero = this._level.game.hero;
            if (h.life > 0 && !h.destroyed && h.canBreakTiles()) {
                if (h.dir == ((this.cx + this.xr) * 24.0 < (h.cx + h.xr) * 24.0 ? -1 : 1) && h.cy == this.cy) {
                    var43 = h.cx - this.cx;
                    if ((var43 < 0.0 ? -var43 : var43) <= 2.0) {
                        cd2 = this.cd;
                        cdBaseFps = this.cd.baseFps;
                        if (cd2.fastCheck.exists(421527552)) {
                            var14 = true;
                        } else {
                            var52 = Math.ffloor(cdBaseFps * 1000.0) / 1000.0;
                            get2 = cd2.fastCheck.get(421527552);
                            if (get2 == null || var52 >= get2.frames || !false) {
                                if (var52 <= 0.0 && get2 != null) {
                                    if (get2 != null) {
                                        cd2.cdList.remove(get2);
                                        get2.frames = 0.0;
                                        cd2.fastCheck.remove(get2.k);
                                    }
                                } else {
                                    if (get2 != null) {
                                        get2.frames = var52;
                                    } else {
                                        cdInst = new tool.Cooldown.CdInst(421527552, var52);
                                        cd2.fastCheck.set(421527552, cdInst);
                                        cd2.cdList.push(cdInst);
                                    }
                                }
                            }
                            var14 = false;
                        }
                        var68 = !var14;
                    } else {
                        var68 = false;
                    }
                    if (var68) {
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
        var attackTile: ((Entity) -> Void) = (this_) -> {
        var var31: Int;
        var var17: en.Hero;
        var var43: Float;
        (cast this_ : en.inter.BreakableTile).shouldKillSurroundingBlocks = false;
        if (_source != null) {
            var var6: tool.Team = _source._team;
            var var8: pr.Level = this._level;
            if (var6 == var8.teamMob) {
                if (Std.is(_source, en.Mob)) {
                    var31 = Std.int((_source.brutalityTier + _source.survivalTier + _source.tacticTier) / 3.0);
                    tool.atk.AttackUtils.createFromMobAndHit(_source, 1, var31, this_);
                } else {
                    var17 = this._level.game.hero;
                    var43 = (var17.brutalityTier + var17.survivalTier + var17.tacticTier) / 3.0;
                    tool.atk.AttackUtils.createFromHeroAndHit(this._level.game.hero, 1, Std.int(var43), this_);
                }
            } else {
                var17 = this._level.game.hero;
                var43 = (var17.brutalityTier + var17.survivalTier + var17.tacticTier) / 3.0;
                tool.atk.AttackUtils.createFromHeroAndHit(this._level.game.hero, 1, Std.int(var43), this_);
            }
        } else {
            var17 = this._level.game.hero;
            var43 = (var17.brutalityTier + var17.survivalTier + var17.tacticTier) / 3.0;
            tool.atk.AttackUtils.createFromHeroAndHit(this._level.game.hero, 1, Std.int(var43), this_);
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

    public override function getCLID(): Int {
        return en.inter.BreakableTile.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var cwid2: Int = this.cwid;
        if (cwid2 >= 0 && cwid2 < 128) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = cwid2;
        } else {
            var out3: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                (@:privateAccess out3.__expand(0));
            }
            var b3: hl.Bytes = (@:privateAccess out3.b);
            var pos3: Int = (@:privateAccess out3.pos);
            @:privateAccess out3.pos = pos3 + 1;
            b3[pos3] = 128;
            var out4: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out4.size) < (@:privateAccess out4.pos) + 4) {
                (@:privateAccess out4.__expand(0));
            }
            (@:privateAccess out4.b).setI32((@:privateAccess out4.pos), cwid2);
            @:privateAccess out4.pos += 4;
        }
        var chei2: Int = this.chei;
        if (chei2 >= 0 && chei2 < 128) {
            var out5: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out5.pos) == (@:privateAccess out5.size)) {
                (@:privateAccess out5.__expand(0));
            }
            var b4: hl.Bytes = (@:privateAccess out5.b);
            var pos4: Int = (@:privateAccess out5.pos);
            @:privateAccess out5.pos = pos4 + 1;
            b4[pos4] = chei2;
        } else {
            var out6: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
                (@:privateAccess out6.__expand(0));
            }
            var b5: hl.Bytes = (@:privateAccess out6.b);
            var pos5: Int = (@:privateAccess out6.pos);
            @:privateAccess out6.pos = pos5 + 1;
            b5[pos5] = 128;
            var out7: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out7.size) < (@:privateAccess out7.pos) + 4) {
                (@:privateAccess out7.__expand(0));
            }
            (@:privateAccess out7.b).setI32((@:privateAccess out7.pos), chei2);
            @:privateAccess out7.pos += 4;
        }
        var var66: Int = (this.broken ? 1 : 0);
        var out8: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out8.pos) == (@:privateAccess out8.size)) {
            (@:privateAccess out8.__expand(0));
        }
        var b6: hl.Bytes = (@:privateAccess out8.b);
        var pos6: Int = (@:privateAccess out8.pos);
        @:privateAccess out8.pos = pos6 + 1;
        b6[pos6] = var66;
        var var76: Int = (this.horizontal ? 1 : 0);
        var out9: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out9.pos) == (@:privateAccess out9.size)) {
            (@:privateAccess out9.__expand(0));
        }
        var b7: hl.Bytes = (@:privateAccess out9.b);
        var pos7: Int = (@:privateAccess out9.pos);
        @:privateAccess out9.pos = pos7 + 1;
        b7[pos7] = var76;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("cwid");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("chei");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("broken");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("horizontal");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.inter.BreakableTile.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.shouldKillSurroundingBlocks = true;
        this.broken = false;
        this.horizontal = false;
        this.glowRatio = 0.0;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var5: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var10: Int = input2.get(inPos2);
        if (var10 == 128) {
            var10 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.cwid = var10;
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos3: Int = __ctx.inPos;
        var var19: Int = inPos3;
        __ctx.inPos = inPos3 + 1;
        var var21: Int = input3.get(inPos3);
        if (var21 == 128) {
            var21 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.chei = var21;
        var input4: haxe.io.Bytes = __ctx.input;
        var inPos4: Int = __ctx.inPos;
        __ctx.inPos = inPos4 + 1;
        this.broken = input4.get(inPos4) != 0;
        var input5: haxe.io.Bytes = __ctx.input;
        var inPos5: Int = __ctx.inPos;
        __ctx.inPos = inPos5 + 1;
        this.horizontal = input5.get(inPos5) != 0;
    }
}
