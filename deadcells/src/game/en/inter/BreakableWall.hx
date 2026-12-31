// This file has been completely decompiled.
package en.inter;

import level.LevelMap;
import libs.heaps.slib.AnimManager.SpriteLib;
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
        var chei2: Int = this.chei;
        for (dy in 0...chei2) {
            lvl.map.addSpot(20, this.cx - halfWid - 1, this.cy - this.chei + dy);
            lvl.map.addSpot(19, this.cx + halfWid, this.cy - this.chei + dy);
            var cwid2: Int;
            cwid2 = this.cwid;
            for (dx in 0...cwid2) {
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
                var collisions2: Array<Int>;
                collisions2 = cast lvlMap.collisions;
                var wid3: Int;
                wid3 = lvlMap.wid;
                collisions2[x + y * lvlMap.wid] = cdat;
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
        var var65: Int = this.cwid * this.chei;
        var var6: Array<HSprite> = ([] : Array<HSprite>);
        if (var65 > 0) {
            var6[var65 - 1] = cast null;
        }
        this.blocks = var6;
        this._level.scroller.addChildAt(this.root, Const.DP_FOREGROUND_BG);
        var mobInfo: Rows.MobRow = Data.mob.byId.get("ExplosiveBarrel");
        this.canGlowInner1 = cast(mobInfo.glowInnerColor, Int);
        this.canGlowInner2 = cast(mobInfo.flesh1, Int);
        var var72: Null<Int> = 0;
        var var23: Null<Float> = 0.5;
        var var24: Null<Float> = 0.5;
        var rtSpriteSmooth25: Null<Bool> = null;
        var rtSpriteParent25: h2d.Object = null;
        if (var24 == null) {
            var24 = 0.0;
        }
        if (var23 == null) {
            var23 = 0.0;
        }
        if (var72 == null) {
            var72 = 0;
        }
        var hSprite: HSprite = new HSprite(this._level.slib, "breakableWallPipe", var72);
        if (rtSpriteParent25 != null) {
            rtSpriteParent25.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var23, Float);
        pivot2.centerFactorY = cast(var24, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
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
                    var slib2: SpriteLib;
                    slib2 = this._level.slib;
                    var rtSpriteRandom62: ((Int) -> Int) = null;
                    var root3: h2d.Object;
                    root3 = this.root;
                    var rtSpriteZero62: Int = 0;
                    if (rtSpriteZero62 < 0 || !slib2.groups.exists("stoneWall") || (slib2.groups.get("stoneWall") : LibGroup).frames.length <= rtSpriteZero62) {
                        throw "Unknown group " + "stoneWall";
                    }
                    var var148: Null<Int> = (rtSpriteRandom62 == null ? Std.random : rtSpriteRandom62)((slib2.groups.get("stoneWall") : LibGroup).frames.length);
                    var rtSpriteSmooth75: Null<Bool> = null;
                    if (var148 == null) {
                        var148 = 0;
                    }
                    tile = new HSprite(slib2, "stoneWall", var148);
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
        var root2: h2d.Object = this.root;
        if (root2 != null && root2.parent != null) {
            root2.parent.removeChild(root2);
        }
        var canister2: HSprite = this.canister;
        if (canister2 != null && canister2.parent != null) {
            canister2.parent.removeChild(canister2);
        }
        super.disposeGfx();
    }

    public override function bump(dx: Float, dy: Float, ignoreResist: Null<Bool> = null): Void {
    }

    public override function onDamage(a: tool.atk.AttackData): Void {
        super.onDamage(a);
        var var3: Int;
        if (a.carrier != null) {
            var var6: Entity = (a.carrier != null ? a.carrier : a.source);
            var3 = var6.dir;
        } else {
            var3 = a.dirSourceToTarget();
        }
        this.lastHitDir = var3;
    }

    public override function onDie(): Void {
        super.onDie();
        this.visible = false;
        var halfWid: Int = Std.int(this.cwid / 2.0);
        var chei2: Int = this.chei;
        for (dy in 0...chei2) {
            this._level.map.removeSpot(20, this.cx - halfWid - 1, this.cy - this.chei + dy);
            this._level.map.removeSpot(19, this.cx + halfWid, this.cy - this.chei + dy);
            var cwid2: Int;
            cwid2 = this.cwid;
            for (dx in 0...cwid2) {
                var x: Int;
                x = Std.int(this.cx + dx - this.cwid / 2.0);
                var y: Int;
                y = this.cy - this.chei + dy;
                var map3: LevelMap;
                map3 = this._level.map;
                var wid2: Int;
                wid2 = map3.wid;
                var cdat: Int;
                cdat = map3.collisions[x + y * map3.wid];
                cdat = cdat & -2;
                cdat = cdat & -129;
                cdat = cdat & -3;
                var map2: LevelMap;
                map2 = this._level.map;
                var collisions2: Array<Int>;
                collisions2 = cast map2.collisions;
                var wid3: Int;
                wid3 = map2.wid;
                var var75: Int;
                var75 = x + y * map2.wid;
                collisions2[var75] = cdat;
                var e: en.GroundPart;
                e = new en.GroundPart(this._level, x, y, null, false, false);
                e.init();
                e.xr = 0.25;
                e.yr = 0.5;
                e.bump(this.lastHitDir, 0.0, null);
                var e1: en.GroundPart;
                e1 = new en.GroundPart(this._level, x, y, null, false, false);
                e1.init();
                e1.xr = 0.25;
                e1.yr = 1.0;
                e1.bump(this.lastHitDir, 0.0, null);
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
                var var12: HSprite;
                var12 = this.blocks[i];
                var random2: Float;
                random2 = Math.random();
                var12.x = x + random2 * this.shake;
            }
        }
        var canister2: HSprite = this.canister;
        canister2.x = (this.cx + this.xr) * 24.0;
        canister2.y = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        this.glowRatio += 0.02;
        if (this.glowRatio >= Math.PI) {
            this.glowRatio = 0.0;
        }
        if (!this.cd.fastCheck.exists(394264576) && !this.cd._hasSetF(408944640, 0.1 * this.cd.baseFps, false)) {
            var colorData: { @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; } = this.canGlow.getGlowData(0);
            var colorDataKey: Null<Int> = colorData.key;
            var canGlowInner22: Int = this.canGlowInner2;
            var canGlowInner12: Int = this.canGlowInner1;
            var var122: Float = Math.sin(this.glowRatio);
            var var124: Float = ((canGlowInner22 >>> 16 : UInt));
            var var130: Float = var124 + ((((canGlowInner12 >>> 16 : UInt))) - var124) * var122;
            var var135: Float = ((canGlowInner22 >>> 8 & 255 : UInt));
            var var142: Float = var135 + ((((canGlowInner12 >>> 8 & 255 : UInt))) - var135) * var122;
            var var145: Float = (canGlowInner22 & 255 : UInt);
            var var31: Float = var145 + (((canGlowInner12 & 255 : UInt)) - var145) * var122;
            var var151: hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = new hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>(1);
            var var35: { var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; } = { key: colorDataKey, inner: Std.int((var130 > 0.0 ? var130 + 0.5 : (var130 < 0.0 ? var130 - 0.5 : 0.0))) << 16 | Std.int((var142 > 0.0 ? var142 + 0.5 : (var142 < 0.0 ? var142 - 0.5 : 0.0))) << 8 | Std.int((var31 > 0.0 ? var31 + 0.5 : (var31 < 0.0 ? var31 - 0.5 : 0.0))), outer: colorData.outer };
            var151[0] = cast var35;
            var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = cast hl.types.ArrayObj.alloc(var151);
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
