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
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.BreakableWall);

    public var cwid: Int;
    public var chei: Int;
    public var root: h2d.Object<Dynamic>;
    public var blocks: Array<HSprite>;
    public var canister: HSprite;
    public var lightSegment: Wall;
    public var canGlow: GlowKey;
    public var canGlowInner1: Int;
    public var canGlowInner2: Int;
    public var lastHitDir: Int;
    public var shake: Float;
    public var broken: Bool;
    public var glowRatio: Float;

    public function new(lvl: pr.Level, x: Int, y: Int, width: Int, height: Int) {
        var cwid2: Int;
        var lvlMap2: LevelMap;
        var wid2: Int;
        var cdat: Int;
        var lvlMap: LevelMap;
        var collisions2: Array<Int>;
        var wid3: Int;
        this.glowRatio = 0.0;
        this.broken = false;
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
        this.setAffectS(25, 99999.0, 0.0, null);
        this.setAffectS(76, 99999.0, 0.0, null);
        var halfWid: Int = Std.int(this.cwid / 2.0);
        var chei2: Int = this.chei;
        for (dy in 0...chei2) {
            lvl.map.addSpot(20, this.cx - halfWid - 1, this.cy - this.chei + dy);
            lvl.map.addSpot(19, this.cx + halfWid, this.cy - this.chei + dy);
            cwid2 = this.cwid;
            for (dx in 0...cwid2) {
                x = Std.int(this.cx + dx - this.cwid / 2.0);
                y = this.cy - this.chei + dy;
                lvlMap2 = lvl.map;
                wid2 = lvlMap2.wid;
                cdat = lvlMap2.collisions[x + y * lvlMap2.wid];
                cdat = cdat | 1;
                cdat = cdat | 128;
                lvlMap = lvl.map;
                collisions2 = lvlMap.collisions;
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
        var cwid2: Int;
        var isSide: Bool;
        var slib2: SpriteLib;
        var root3: h2d.Object<Dynamic>;
        var var58: ((Int) -> Int);
        var var52: Int;
        var var148: Null<Int>;
        var tile: HSprite;
        var tilePivot: SpritePivot;
        var root4: h2d.Object<Dynamic>;
        var tilePivot2: SpritePivot;
        var tilePivot3: SpritePivot;
        var px: Float;
        var py: Float;
        var blocks2: Array<HSprite>;
        var var196: Int;
        super.initGfx();
        this.root = new h2d.Object<Dynamic>(null);
        var var65: Int = this.cwid * this.chei;
        var var6: Array<HSprite> = ([] : Array<HSprite>);
        if (var65 > 0) {
            var6[var65 - 1] = cast null;
        }
        this.blocks = var6;
        this._level.scroller.addChildAt(this.root, Const.DP_FOREGROUND_BG);
        var mobInfo: { var active: Bool; @:optional var blueprints: Array<Dynamic>; var canBeElite: Bool; @:optional var colorSwaps: Array<Dynamic>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<Dynamic>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<Dynamic>; @:optional var name: String; @:optional var newSkill: Array<Dynamic>; @:optional var particles: Array<Dynamic>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<Dynamic>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; } = Data.mob.byId.get("ExplosiveBarrel");
        this.canGlowInner1 = cast(mobInfo.glowInnerColor, Int);
        this.canGlowInner2 = cast(mobInfo.flesh1, Int);
        var var72: Null<Int> = 0;
        var var23: Null<Float> = 0.5;
        var var24: Null<Float> = 0.5;
        if (var24 == null) {
            var24 = 0.0;
        }
        if (var23 == null) {
            var23 = 0.0;
        }
        if (var72 == null) {
            var72 = 0;
        }
        var hSprite: HSprite = new HSprite(this._level.slib, "breakableWallPipe", var72, null);
        if (null != null) {
            null.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var23, Float);
        pivot2.centerFactorY = cast(var24, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
        this.canister = hSprite;
        this._level.scroller.addChildAt(this.canister, Const.DP_FOREGROUND);
        var var91: hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = new hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>(1);
        var91[0] = cast { inner: this.canGlowInner2, outer: mobInfo.glowOuterColor };
        var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = cast hl.types.ArrayObj.alloc(var91);
        this.canGlow = new GlowKey(colorsData);
        (cast this.canister.addShader(this.canGlow) : GlowKey);
        var root2: h2d.Object<Dynamic> = this.root;
        root2.posChanged = true;
        root2.x = this.cx * 24;
        root2.posChanged = true;
        root2.y = this.cy * 24;
        this.lightSegment = this._level.scroller.lightVisibility.createDynamicWall();
        var midY: Int = (this.cy + (this.chei >> 1)) * 24;
        this.lightSegment.setValues(this.cx * 24 + 0.1, midY, (this.cx + this.cwid) * 24 - 0.1, midY);
        var chei2: Int = this.chei;
        for (y in 0...chei2) {
            cwid2 = this.cwid;
            for (x in 0...cwid2) {
                isSide = x == 0 || x == this.cwid - 1;
                if (isSide) {
                    slib2 = this._level.slib;
                    root3 = this.root;
                    if (0 < 0 || !slib2.groups.exists("stoneWall") || (slib2.groups.get("stoneWall") : LibGroup).frames.length <= 0) {
                        throw "Unknown group " + "stoneWall";
                    }
                    var58 = (null == null ? Std.random : null);
                    var52 = (slib2.groups.get("stoneWall") : LibGroup).frames.length;
                    var52 = var58(var52);
                    var148 = var52;
                    if (var148 == null) {
                        var148 = 0;
                    }
                    tile = new HSprite(slib2, "stoneWall", var148, null);
                    if (root3 != null) {
                        root3.addChild(tile);
                    }
                    tilePivot = tile.pivot;
                    tilePivot.centerFactorX = 0.0;
                    tilePivot.centerFactorY = 0.0;
                    tilePivot.usingFactor = true;
                    tilePivot.isUndefined = false;
                    if (null != null) {
                        tile.smooth = null;
                    }
                } else {
                    root4 = this.root;
                    tile = new HSprite(this._level.slib, "dirt", 0, null);
                    if (root4 != null) {
                        root4.addChild(tile);
                    }
                    tilePivot2 = tile.pivot;
                    tilePivot2.centerFactorX = 0.0;
                    tilePivot2.centerFactorY = 0.0;
                    tilePivot2.usingFactor = true;
                    tilePivot2.isUndefined = false;
                    if (null != null) {
                        tile.smooth = null;
                    }
                }
                tilePivot3 = tile.pivot;
                tilePivot3.centerFactorX = 0.5;
                tilePivot3.centerFactorY = 0.5;
                tilePivot3.usingFactor = true;
                tilePivot3.isUndefined = false;
                px = (-this.cwid * 0.5 + x + 0.5) * 24.0;
                py = (-this.chei + y + 0.5) * 24.0;
                tile.posChanged = true;
                tile.x = px;
                tile.posChanged = true;
                tile.y = py;
                tile.blendMode = h2d.BlendMode.None;
                this._level.lDisp.applyLayerConf(tile, "MainFrontWalls");
                blocks2 = cast this.blocks;
                var196 = y * this.cwid + x;
                blocks2[var196] = tile;
            }
        }
    }

    public override function disposeGfx(): Void {
        var root2: h2d.Object<Dynamic> = this.root;
        if (root2 != null && root2.parent != null) {
            root2.parent.removeChild(root2);
        }
        var canister2: HSprite = this.canister;
        if (canister2 != null && canister2.parent != null) {
            canister2.parent.removeChild(canister2);
        }
        super.disposeGfx();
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
    }

    public override function onDie(): Void {
        var cwid2: Int;
        var x: Int;
        var y: Int;
        var map3: LevelMap;
        var wid2: Int;
        var cdat: Int;
        var map2: LevelMap;
        var collisions2: Array<Int>;
        var wid3: Int;
        var var75: Int;
        var e: en.GroundPart;
        var e1: en.GroundPart;
        super.onDie();
        this.visible = false;
        var halfWid: Int = Std.int(this.cwid / 2.0);
        var chei2: Int = this.chei;
        for (dy in 0...chei2) {
            this._level.map.removeSpot(20, this.cx - halfWid - 1, this.cy - this.chei + dy);
            this._level.map.removeSpot(19, this.cx + halfWid, this.cy - this.chei + dy);
            cwid2 = this.cwid;
            for (dx in 0...cwid2) {
                x = Std.int(this.cx + dx - this.cwid / 2.0);
                y = this.cy - this.chei + dy;
                map3 = this._level.map;
                wid2 = map3.wid;
                cdat = map3.collisions[x + y * map3.wid];
                cdat = cdat & -2;
                cdat = cdat & -129;
                cdat = cdat & -3;
                map2 = this._level.map;
                collisions2 = map2.collisions;
                wid3 = map2.wid;
                var75 = x + y * map2.wid;
                collisions2[var75] = cdat;
                e = new en.GroundPart(this._level, x, y, null, false, false);
                e.init();
                e.xr = 0.25;
                e.yr = 0.5;
                e.bump(this.lastHitDir, 0.0, null);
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
        var x: Float;
        var var12: HSprite;
        var random2: Float;
        var var22: Bool;
        var var98: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var116: Bool;
        super.postUpdate();
        if (this.shake > 0.0) {
            var blocksLength: Int = this.blocks.length;
            for (i in 0...blocksLength) {
                x = (this.cx + this.xr) * 24.0 - this.cwid * 24 * 0.5 + (i % (this.cwid : Int) + 0.5) * 24.0 - this.root.x;
                var12 = this.blocks[i];
                random2 = Math.random();
                var12.posChanged = true;
                var12.x = x + random2 * this.shake;
            }
        }
        var canister2: HSprite = this.canister;
        canister2.posChanged = true;
        canister2.x = (this.cx + this.xr) * 24.0;
        canister2.posChanged = true;
        canister2.y = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        this.glowRatio += 0.02;
        if (this.glowRatio >= Math.PI) {
            this.glowRatio = 0.0;
        }
        if (!this.cd.fastCheck.exists(394264576)) {
            var cd2: tool.Cooldown = this.cd;
            var var90: Float = 0.1 * this.cd.baseFps;
            if (cd2.fastCheck.exists(408944640)) {
                var22 = true;
            } else {
                var98 = Math.ffloor(var90 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(408944640);
                if (get2 == null || var98 >= get2.frames || !false) {
                    if (var98 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var98;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(408944640, var98);
                            cd2.fastCheck.set(408944640, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var22 = false;
            }
            var116 = !var22;
        } else {
            var116 = false;
        }
        if (var116) {
            var colorData: { @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; } = this.canGlow.getGlowData(0);
            var colorDataKey: Null<Int> = colorData.key;
            var canGlowInner22: Int = this.canGlowInner2;
            var canGlowInner12: Int = this.canGlowInner1;
            var var122: Float = Math.sin(this.glowRatio);
            var var124: Float = canGlowInner22 >>> 16;
            var var130: Float = var124 + ((canGlowInner12 >>> 16) - var124) * var122;
            var var135: Float = canGlowInner22 >>> 8 & 255;
            var var142: Float = var135 + ((canGlowInner12 >>> 8 & 255) - var135) * var122;
            var var145: Float = canGlowInner22 & 255;
            var var31: Float = var145 + ((canGlowInner12 & 255) - var145) * var122;
            var var151: hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = new hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>(1);
            var var35: { var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; } = cast {};
            var35.key = colorDataKey;
            var35.inner = Std.int((var130 > 0.0 ? var130 + 0.5 : (var130 < 0.0 ? var130 - 0.5 : 0.0))) << 16 | Std.int((var142 > 0.0 ? var142 + 0.5 : (var142 < 0.0 ? var142 - 0.5 : 0.0))) << 8 | Std.int((var31 > 0.0 ? var31 + 0.5 : (var31 < 0.0 ? var31 - 0.5 : 0.0)));
            var35.outer = colorData.outer;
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
        var dirTo: Int;
        if (source == null) {
            dirTo = this.dir;
        } else {
            dirTo = ((source.cx + source.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
        }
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

    public override function getCLID(): Int {
        return en.inter.BreakableWall.__clid;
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
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("cwid");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("chei");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("broken");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.inter.BreakableWall.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.broken = false;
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
    }
}
