// This file has been completely decompiled.
package en.inter;

import level.LevelMap;
import libs.heaps.slib.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import light.Visibility.Wall;
import shader.GlowKey;

class BreakableWall extends en.Interactive {
    public static var __eclids: Array<Int> = [13251, 47977, 38538];

    @:s public var cwid: Int;
    @:s public var chei: Int;
    public var root: h2d.Object;
    public var blocks: Array<HSprite>;
    public var canister: HSprite;
    public var lightSegment: Wall;
    public var canGlow: GlowKey;
    public var canGlowInner1: Int;
    public var canGlowInner2: Int;
    public var lastHitDir: Int;
    public var shake: Float;
    @:s public var broken: Bool = false;
    public var glowRatio: Float = 0.0;

    public function new(lvl: pr.Level, x: Int, y: Int, width: Int, height: Int) {
        super(lvl, x, y);
        super.disableAllPhysics(true);
        super.initLife(1.0, null);
        super.set_team(this._level.teamProp);
        super.set_targetable(true);
        this.hei = 24 * height;
        this.radius = (width + 0.1) * 24.0;
        this.cwid = width;
        this.chei = height;
        super.setPosPixel((x + width * 0.5) * 24.0, (y + height) * 24);
        this.setAffectS(25, 99999.0);
        this.setAffectS(76, 99999.0);
        var halfWid: Int = Std.int(this.cwid / 2.0);
        var chei: Int = this.chei;
        for (dy in 0...chei) {
            lvl.map.addSpot(20, this.cx - halfWid - 1, this.cy - this.chei + dy);
            lvl.map.addSpot(19, this.cx + halfWid, this.cy - this.chei + dy);
            var cwid: Int;
            cwid = this.cwid;
            for (dx in 0...cwid) {
                x = Std.int(this.cx + dx - this.cwid / 2.0);
                y = this.cy - this.chei + dy;
                var lvlMap2: LevelMap;
                lvlMap2 = lvl.map;
                var wid2: Int;
                wid2 = lvlMap2.wid;
                var cdat: Int;
                cdat = lvlMap2.collisions[x + y * lvlMap2.wid];
                cdat = cdat | 1;
                cdat = cdat | 128;
                var lvlMap: LevelMap;
                lvlMap = lvl.map;
                var collisions: Array<Int>;
                collisions = cast lvlMap.collisions;
                var wid3: Int;
                wid3 = lvlMap.wid;
                collisions[x + y * lvlMap.wid] = cdat;
            }
        }
    }

    public override function setAffectS(x: Int, sec: Float, val: Float = 0.0, ignoreResist: Null<Bool> = false): Void {
        switch (x) {
            case 89, 90:
            default:
                super.setAffectS(x, sec, val, ignoreResist);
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
        var mobInfo: Rows.MobRow = Data.mob.byId.get("ExplosiveBarrel");
        this.canGlowInner1 = cast(mobInfo.glowInnerColor, Int);
        this.canGlowInner2 = cast(mobInfo.flesh1, Int);
        var n2: Null<Int> = 0;
        var centerFactorX: Null<Float> = 0.5;
        var centerFactorY: Null<Float> = 0.5;
        var rtSpriteSmooth25: Null<Bool> = null;
        var rtSpriteParent: h2d.Object = null;
        if (centerFactorY == null) {
            centerFactorY = 0.0;
        }
        if (centerFactorX == null) {
            centerFactorX = 0.0;
        }
        if (n2 == null) {
            n2 = 0;
        }
        var hSprite: HSprite = new HSprite(this._level.slib, "breakableWallPipe", n2);
        if (rtSpriteParent != null) {
            rtSpriteParent.addChild(hSprite);
        }
        var pivot: SpritePivot = hSprite.pivot;
        pivot.centerFactorX = cast(centerFactorX, Float);
        pivot.centerFactorY = cast(centerFactorY, Float);
        pivot.usingFactor = true;
        pivot.isUndefined = false;
        if (rtSpriteSmooth25 != null) {
            hSprite.smooth = rtSpriteSmooth25;
        }
        this.canister = hSprite;
        this._level.scroller.addChildAt(this.canister, Const.DP_FOREGROUND);
        var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = ([{ inner: this.canGlowInner2, outer: mobInfo.glowOuterColor }] : Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>);
        this.canGlow = new GlowKey(colorsData);
        (cast this.canister.addShader(this.canGlow) : GlowKey);
        var root2: h2d.Object = this.root;
        root2.x = this.cx * 24;
        root2.y = this.cy * 24;
        this.lightSegment = this._level.scroller.lightVisibility.createDynamicWall();
        var midY: Int = (this.cy + (this.chei >> 1)) * 24;
        this.lightSegment.setValues(this.cx * 24 + 0.1, midY, (this.cx + this.cwid) * 24 - 0.1, midY);
        for (y in 0...this.chei) {
            for (x in 0...this.cwid) {
                var isSide: Bool;
                isSide = x == 0 || x == this.cwid - 1;
                var tile: HSprite;
                if (isSide) {
                    var slib: SpriteLib;
                    slib = this._level.slib;
                    var rtSpriteRandom: ((Int) -> Int) = null;
                    var root3: h2d.Object;
                    root3 = this.root;
                    var rtSpriteZero: Int = 0;
                    if (rtSpriteZero < 0 || !slib.groups.exists("stoneWall") || (slib.groups.get("stoneWall") : LibGroup).frames.length <= rtSpriteZero) {
                        throw "Unknown group " + "stoneWall";
                    }
                    var n3: Null<Int> = (rtSpriteRandom == null ? Std.random : rtSpriteRandom)((slib.groups.get("stoneWall") : LibGroup).frames.length);
                    var rtSpriteSmooth75: Null<Bool> = null;
                    if (n3 == null) {
                        n3 = 0;
                    }
                    tile = new HSprite(slib, "stoneWall", n3);
                    if (root3 != null) {
                        root3.addChild(tile);
                    }
                    var tilePivot: SpritePivot;
                    tilePivot = tile.pivot;
                    tilePivot.centerFactorX = 0.0;
                    tilePivot.centerFactorY = 0.0;
                    tilePivot.usingFactor = true;
                    tilePivot.isUndefined = false;
                    if (rtSpriteSmooth75 != null) {
                        tile.smooth = rtSpriteSmooth75;
                    }
                } else {
                    var root4: h2d.Object;
                    var rtSpriteSmooth91: Null<Bool> = null;
                    root4 = this.root;
                    tile = new HSprite(this._level.slib, "dirt", 0);
                    if (root4 != null) {
                        root4.addChild(tile);
                    }
                    var tilePivot2: SpritePivot;
                    tilePivot2 = tile.pivot;
                    tilePivot2.centerFactorX = 0.0;
                    tilePivot2.centerFactorY = 0.0;
                    tilePivot2.usingFactor = true;
                    tilePivot2.isUndefined = false;
                    if (rtSpriteSmooth91 != null) {
                        tile.smooth = rtSpriteSmooth91;
                    }
                }
                var tilePivot3: SpritePivot;
                tilePivot3 = tile.pivot;
                tilePivot3.centerFactorX = 0.5;
                tilePivot3.centerFactorY = 0.5;
                tilePivot3.usingFactor = true;
                tilePivot3.isUndefined = false;
                var px: Float;
                px = (-this.cwid * 0.5 + x + 0.5) * 24.0;
                var py: Float;
                py = (-this.chei + y + 0.5) * 24.0;
                tile.x = px;
                tile.y = py;
                tile.blendMode = h2d.BlendMode.None;
                this._level.lDisp.applyLayerConf(tile, "MainFrontWalls");
                this.blocks[y * this.cwid + x] = tile;
            }
        }
    }

    public override function disposeGfx(): Void {
        var root: h2d.Object = this.root;
        if (root != null && root.parent != null) {
            root.parent.removeChild(root);
        }
        var canister: HSprite = this.canister;
        if (canister != null && canister.parent != null) {
            canister.parent.removeChild(canister);
        }
        super.disposeGfx();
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
    }

    public override function onDie(): Void {
        super.onDie();
        this.visible = false;
        var halfWid: Int = Std.int(this.cwid / 2.0);
        var chei: Int = this.chei;
        for (dy in 0...chei) {
            this._level.map.removeSpot(20, this.cx - halfWid - 1, this.cy - this.chei + dy);
            this._level.map.removeSpot(19, this.cx + halfWid, this.cy - this.chei + dy);
            var cwid: Int;
            cwid = this.cwid;
            for (dx in 0...cwid) {
                var x: Int;
                x = Std.int(this.cx + dx - this.cwid / 2.0);
                var y: Int;
                y = this.cy - this.chei + dy;
                var levelMap: LevelMap;
                levelMap = this._level.map;
                var wid2: Int;
                wid2 = levelMap.wid;
                var cdat: Int;
                cdat = levelMap.collisions[x + y * levelMap.wid];
                cdat = cdat & -2;
                cdat = cdat & -129;
                cdat = cdat & -3;
                var levelMap2: LevelMap;
                levelMap2 = this._level.map;
                var collisions: Array<Int>;
                collisions = cast levelMap2.collisions;
                var wid3: Int;
                wid3 = levelMap2.wid;
                var cellIdx: Int;
                cellIdx = x + y * levelMap2.wid;
                collisions[cellIdx] = cdat;
                var e: en.GroundPart;
                e = new en.GroundPart(this._level, x, y, null, false, false);
                e.init();
                e.xr = 0.25;
                e.yr = 0.5;
                e.bump(this.lastHitDir, 0.0, null);
                var e2: en.GroundPart;
                e2 = new en.GroundPart(this._level, x, y, null, false, false);
                e2.init();
                e2.xr = 0.25;
                e2.yr = 1.0;
                e2.bump(this.lastHitDir, 0.0, null);
            }
        }
        this._level.needReparsePlatforms(null);
        this._level.scroller.lightVisibility.releaseDynamicWall(this.lightSegment);
        this._level.game.hud.minimap.invalidateMinimap();
        this._level.fx.breakWall(this.cx, this.cy, this.cwid, this.chei, this.lastHitDir);
        this._level.viewport.shakeS(1.0, 1.0, 1.0);
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.shake > 0.0) {
            for (i in 0...this.blocks.length) {
                var x: Float;
                x = (this.cx + this.xr) * 24.0 - this.cwid * 24 * 0.5 + (i % (this.cwid : Int) + 0.5) * 24.0 - this.root.x;
                var block: HSprite;
                block = this.blocks[i];
                var random: Float;
                random = Math.random();
                block.x = x + random * this.shake;
            }
        }
        var canister: HSprite = this.canister;
        canister.x = (this.cx + this.xr) * 24.0;
        canister.y = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        this.glowRatio += 0.02;
        if (this.glowRatio >= Math.PI) {
            this.glowRatio = 0.0;
        }
        if (!this.cd.has("refusal") && !this.cd.hasSetS("canUpdate", 0.1, false)) {
            var colorData: { @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; } = this.canGlow.getGlowData(0);
            var colorDataKey: Null<Int> = colorData.key;
            var canGlowInner22: Int = this.canGlowInner2;
            var canGlowInner12: Int = this.canGlowInner1;
            var sinVal: Float = Math.sin(this.glowRatio);
            var red: Float = ((canGlowInner22 >>> 16 : UInt));
            var mixedRed: Float = red + ((((canGlowInner12 >>> 16 : UInt))) - red) * sinVal;
            var green: Float = ((canGlowInner22 >>> 8 & 255 : UInt));
            var mixedGreen: Float = green + ((((canGlowInner12 >>> 8 & 255 : UInt))) - green) * sinVal;
            var value6: Float = (canGlowInner22 & 255 : UInt);
            var value7: Float = value6 + (((canGlowInner12 & 255 : UInt)) - value6) * sinVal;
            var nativeArray: hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = new hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>(1);
            var info: { var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; } = { key: colorDataKey, inner: Std.int((mixedRed > 0.0 ? mixedRed + 0.5 : (mixedRed < 0.0 ? mixedRed - 0.5 : 0.0))) << 16 | Std.int((mixedGreen > 0.0 ? mixedGreen + 0.5 : (mixedGreen < 0.0 ? mixedGreen - 0.5 : 0.0))) << 8 | Std.int((value7 > 0.0 ? value7 + 0.5 : (value7 < 0.0 ? value7 - 0.5 : 0.0))), outer: colorData.outer };
            nativeArray[0] = cast info;
            var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = cast hl.types.ArrayObj.alloc(nativeArray);
            this.canGlow.setGlowDatas(colorsData);
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        this.shake *= 0.97;
        if (this.shake <= 0.001) {
            this.shake = 0.0;
        }
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        this.root.set_visible(!this.isOutOfGame && this.visible);
    }

    public override function onAttackMissed(a: tool.atk.AttackData): Void {
        super.onAttackMissed(a);
        if (a.source != null && Std.is(a.source, en.Hero)) {
            this.failBreak(a.source);
        }
    }

    public override function onAttackMissedEarly(a: tool.atk.AttackData): Void {
        super.onAttackMissedEarly(a);
        if (a.source != null && Std.is(a.source, en.Hero)) {
            this.failBreak(a.source);
        }
    }

    public function failBreak(source: Entity): Void {
        var dirTo = if (source == null) this.dir else {
            (source.cx + source.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1;
        };
        this.shake = 1.5;
        this._level.fx.hitLines((this.cx + this.xr) * 24.0 + 24.0 * (this.cwid * 0.5) * dirTo, (this.cy + this.yr) * 24.0 - this.hei * 0.5, dirTo, 16777215, null);
    }

    public override function canReceiveAttack(a: tool.atk.AttackData): Bool {
        if (super.canReceiveAttack(a)) {
            return a.hasTag(21);
        }
        return false;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.BreakableWall.__eclids;
    }
}
