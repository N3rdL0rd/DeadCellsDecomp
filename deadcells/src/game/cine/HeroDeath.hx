// This file has been completely decompiled.
package cine;

import cine.HeroDeathBase;
import level.LevelMap;
import libs.heaps.HParticle;
import libs.heaps.HParticle.ParticlePool;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSpriteBatch;
import libs.misc.Color;
import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import libs.Cooldown;
import libs.Cooldown.CdInst;
class HeroDeath extends HeroDeathBase {
    public var pool: ParticlePool;
    public var fxSb: HSpriteBatch;

    public function new(e: en.Hero, lostBody: Bool) {
        super(e, lostBody);
        super.sendDeathStats();
        for (e1 in this.hero._level.entities) {
            e1.hideUI();
        }
        super.createHomunculus();
        var assetsFx: SpriteLib = Assets.fx;
        if (assetsFx.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.pool = new ParticlePool(assetsFx.pages[0], 200, 30);
        var assetsFx2: SpriteLib = Assets.fx;
        if (assetsFx2.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.fxSb = new HSpriteBatch(assetsFx2.pages[0], null);
        this.fxSb.hasRotationScale = true;
        this.container.addChild(this.fxSb);
        Audio.ME.stopMusic(cast 4);
        this.cm.__beginNewQueue();
        if (lostBody) {
            this.cm.__add(function() {
        var var4: (Void -> Float);
        var var6: ((Float) -> Void);
        var arg0Tw: Tweenie = this.tw;
        var var3: (Void -> Dynamic) = () -> this.mask.alpha;
        if (var3 == null) {
            var4 = null;
        } else {
            var4 = () -> cast(var3(), Float);
        }
        var var5: ((Dynamic) -> Void) = (_setV) -> this.mask.alpha = cast(_setV, Float);
        var6 = var5;
        var _tween: Tween = arg0Tw.create_(var4, var6, cast 0, 1.0, null, cast 2000);
    }, 0, null);
            this.cm.__add(function(): Void {

    
        }, 500, null);
            this.cm.__add(function(): Void {
        this.gameOverTitle();
    }, 0, null);
        } else {
            this.cm.__add(function() {
        var var4: (Void -> Float);
        var var6: ((Float) -> Void);
        var arg0Tw: Tweenie = this.tw;
        var var3: (Void -> Dynamic) = () -> this.mask.alpha;
        if (var3 == null) {
            var4 = null;
        } else {
            var4 = () -> cast(var3(), Float);
        }
        var var5: ((Dynamic) -> Void) = (_setV) -> this.mask.alpha = cast(_setV, Float);
        var6 = var5;
        var _tween: Tween = arg0Tw.create_(var4, var6, cast 0, 0.6, null, 500.0);
    }, 0, null);
            this.cm.__add(function(): Void {
        Boot.ME.slowMo(0.8, 0.25, true, false);
    }, 0, null);
            this.cm.__add(function() {
        var arg0Corpse: en.HeroDeadCorpse = this.corpse;
        var arg0Corpse2: en.HeroDeadCorpse = this.corpse;
        pr.Game.ME.curLevel.fx.dispShockWave((arg0Corpse.cx + arg0Corpse.xr) * 24.0, (arg0Corpse2.cy + arg0Corpse2.yr) * 24.0 - arg0Corpse2.hei * 0.5, 10.0, null, null);
    }, 0, null);
            this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.fx.customMask(12976128, 0.35, 0.04, 0.1, 0.15000000000000002, null);
    }, 0, null);
            this.cm.__add(function() {
        var arg0Corpse: en.HeroDeadCorpse = this.corpse;
        var arg0Corpse2: en.HeroDeadCorpse = this.corpse;
        pr.Game.ME.curLevel.fx.bleeding((arg0Corpse.cx + arg0Corpse.xr) * 24.0, (arg0Corpse2.cy + arg0Corpse2.yr) * 24.0 - arg0Corpse2.hei * 0.5, this.corpse.dir);
    }, 0, null);
            this.cm.__add(function(): Void {
        this.corpse.startLethalFall();
    }, 0, null);
            this.cm.__add(function(): Void {
        this.cm.__addParallel(() -> this.gameOverTitle(), 1000, null);
    }, 0, null);
            this.cm.__add(function(): Void {

    
        }, 0, "corpseStabilized");
            this.cm.__add(function(): Void {
        this.delayer.cancelById("inCaseOfLongFall");
    }, 0, null);
            this.cm.__add(function() {
        var var4: (Void -> Float);
        var var6: ((Float) -> Void);
        var arg0Tw: Tweenie = this.tw;
        var var3: (Void -> Dynamic) = () -> this.mask.alpha;
        if (var3 == null) {
            var4 = null;
        } else {
            var4 = () -> cast(var3(), Float);
        }
        var var5: ((Dynamic) -> Void) = (_setV) -> this.mask.alpha = cast(_setV, Float);
        var6 = var5;
        var _tween: Tween = arg0Tw.create_(var4, var6, null, 1.0, null, 500.0);
    }, 0, null);
            if (this.attacker != null && !this.attacker.destroyed) {
                this.cm.__add(function() {
        var var4: (Void -> Float);
        var var6: ((Float) -> Void);
        var arg0Tw: Tweenie = this.tw;
        var var3: (Void -> Dynamic) = () -> this.attacker.sprAlpha;
        if (var3 == null) {
            var4 = null;
        } else {
            var4 = () -> cast(var3(), Float);
        }
        var var5: ((Dynamic) -> Void) = (_setV) -> this.attacker.set_sprAlpha(cast(_setV, Float));
        var6 = var5;
        var _tween: Tween = arg0Tw.create_(var4, var6, null, 0.0, null, cast 700);
    }, 0, null);
            }
            this.cm.__add(function(): Void {
        this.homunculusExit();
    }, 0, null);
            this.cm.__add(function(): Void {
        this.cm.__addParallel(() -> this.corpse.consume(), 800, null);
    }, 0, null);
        }
        this.cm.__add(function(): Void {

    
        }, 2500, null);
        if (pr.Game.ME.isScoring()) {
            this.cm.__add(function(): Void {
        this.endScoreMode();
    }, 0, null);
        } else {
            this.cm.__add(function(): Void {
        pr.Game.ME.user.endMainGame();
    }, 0, null);
            this.cm.__add(function(): Void {
        Main.ME.writeSave();
    }, 0, null);
            this.cm.__add(function(): Void {

        var var43: CdInst;
        var cd2: Cooldown = Main.ME.cd;
        var var27: Float = Math.ffloor(25.0 * Main.ME.cd.baseFps * 1000.0) / 1000.0;
        var var9: CdInst = cd2._getCdObject(243269632);
        if (var9 != null && var27 < var9.frames && false) {
        } else {
            if (var27 <= 0.0) {
                if (var9 != null) {
                    cd2.cdList.remove(var9);
                    var9.frames = 0.0;
                    var9.cb = null;
                    cd2.fastCheck.remove(var9.k);
                }
            } else {
                cd2.fastCheck.set(243269632, true);
                if (var9 != null) {
                    var9.frames = var27;
                } else {
                    cd2.cdList.push(new CdInst(243269632, var27));
                }
            }
            if (null != null) {
                if (var27 <= 0.0) {
                    (null : () -> Dynamic)();
                } else {
                    var43 = cd2._getCdObject(243269632);
                    if (var43 == null) {
                        throw 'cannot bind onComplete(${243269632}): cooldown ${243269632} isn\'t running';
                    }
                    var43.cb = null;
                }
            }
        }
    
        }, 0, null);
            this.cm.__add(function(): Void {
        Main.ME.launchGame(LaunchMode.NewGame(pr.Game.ME.data.cgData != null, pr.Game.ME.data._twitchMode), true, 1.5);
    }, 0, null);
        }
        this.delayer.addS("inCaseOfLongFall", function() {
        if (this.corpse.hasGravity) {
            this.cm.signal("corpseStabilized");
            pr.Game.ME.curLevel.viewport.stopTracking();
        }
    }, 3.0);
    }

    public function homunculusExit(): Void {
        if (this.corpse.destroyed || this.corpse.cd.fastCheck.exists(264241152) || pr.Game.ME.curLevel.viewport.tracked != this.corpse) {
            return;
        }
        this.hom.setPosPixel(this.corpse.spr.x - this.corpse.dir * 22, this.corpse.spr.y - 8.0);
        var var57: Int = this.hom.cx - 2;
        var var60: Int = this.hom.cx + 3;
        var cy: Int;
        for (cx in var57...var60) {
            cy = this.hom.cy - 1;
            var var64: Int;
            var64 = this.hom.cy + 1;
            while (cy < var64) {
                cy++;
                var map2: LevelMap;
                map2 = this.hom._level.map;
                var homCy: Int;
                homCy = this.hom.cy;
                var wid2: Int;
                wid2 = map2.wid;
                var c: Int;
                c = map2.collisions[cx + homCy * map2.wid];
                c = c & -3;
                c = c & -2;
                c = c | 4;
                var map3: LevelMap;
                map3 = this.hom._level.map;
                var collisions2: Array<Int>;
                collisions2 = map3.collisions;
                var homCy2: Int;
                homCy2 = this.hom.cy;
                var wid3: Int;
                wid3 = map3.wid;
                collisions2[cx + homCy2 * map3.wid] = c;
            }
        }
        var tw2: Tweenie = this.tw;
        var var33: (Void -> Dynamic) = () -> this.hom.yr;
        var var34: (Void -> Float);
        if (var33 == null) {
            var34 = null;
        } else {
            var34 = () -> cast(var33(), Float);
        }
        var var35: ((Dynamic) -> Void) = (_setV) -> this.hom.yr = cast(_setV, Float);
        var var36: ((Float) -> Void);
        var36 = var35;
        var _tween: Tween = Tweenie.inlineL357(tw2, var34, var36, null, 1.0, cast 2000);
        super.repeat((r) -> this.hom.dx = this.hom.dir * 0.02, 1.5, 0.1);
        var tw3: Tweenie = this.tw;
        var var93: (Void -> Dynamic) = () -> this.hom.bodyScale;
        var var94: (Void -> Float);
        if (var93 == null) {
            var94 = null;
        } else {
            var94 = () -> cast(var93(), Float);
        }
        var var95: ((Dynamic) -> Void) = (_setV) -> this.hom.bodyScale = cast(_setV, Float);
        var var96: ((Float) -> Void);
        var96 = var95;
        _tween = tw3.create_(var94, var96, 0.1, 0.8, TType.TEaseIn, 1100.0);
        super.repeat(function(_arg: Float) {
        var arg0Corpse: en.HeroDeadCorpse = this.corpse;
        var var19: Float = (arg0Corpse.cx + arg0Corpse.xr) * 24.0 - this.corpse.dir * 22;
        var arg0Corpse3: en.HeroDeadCorpse = this.corpse;
        var var23: Float = arg0Corpse3.cy + arg0Corpse3.yr;
        var arg0Corpse2: en.HeroDeadCorpse = this.corpse;
        this.fxHomunculusExit(var19, var23 * 24.0 - 6.0, (arg0Corpse2.cy + arg0Corpse2.yr) * 24.0, this.hom.dir, Color.brightnessInt(this.hom.color, -0.3));
    }, 0.9, 0.1);
    }

    public function _fxHomunculusExit(p: HParticle): Void {
        p.dy = 0.0;
        p.gy = 0.0;
        p.frictX = p.frictY = 0.85;
    }

    public function fxHomunculusExit(x: Float, y: Float, groundY: Float, dir: Int, c: Int): Void {
        var i: Int = 0;
        var var49: Int = 2 + Std.random(9);
        while (i < var49) {
            i++;
            var assetsFxTile: tool.FxTileCache = Assets.fxTile;
            var pool2: ParticlePool = this.pool;
            var fxSb2: HSpriteBatch = this.fxSb;
            var var16: Array<Dynamic> = assetsFxTile._fxDirt;
            var var17: Array<Dynamic> = assetsFxTile._fxDirt;
            var random2: Int = Std.random(assetsFxTile._fxDirt.length);
            var p: HParticle = pool2.alloc(fxSb2, var16[random2], x + Math.random() * 8.0 * (Std.random(2) * 2 - 1), y - Math.random() * 3.0, false, null, null);
            var var65: Float = Math.random() * 0.5;
            var var68: Float = c >>> 16;
            var var75: Float = var68 + ((0 >>> 16) - var68) * var65;
            var var80: Float = c >>> 8 & 255;
            var var31: Float = var80 + ((0 >>> 8 & 255) - var80) * var65;
            var var90: Float = c & 255;
            var var33: Float = var90 + ((0 & 255) - var90) * var65;
            var var117: Int = Std.int((var75 > 0.0 ? var75 + 0.5 : (var75 < 0.0 ? var75 - 0.5 : 0.0))) << 16 | Std.int((var31 > 0.0 ? var31 + 0.5 : (var31 < 0.0 ? var31 - 0.5 : 0.0))) << 8 | Std.int((var33 > 0.0 ? var33 + 0.5 : (var33 < 0.0 ? var33 - 0.5 : 0.0)));
            var var122: Float = 16777215 >>> 16;
            var var38: Float = var117 >>> 16;
            var var37: Float = var122 + (var38 - var122) * 1.0;
            p.r = Std.int((var122 + (var38 - var122) * 1.0 > 0.0 ? var37 + 0.5 : (var37 < 0.0 ? var37 - 0.5 : 0.0))) / 255.0;
            var var140: Float = 16777215 >>> 8 & 255;
            var var40: Float = var117 >>> 8 & 255;
            var var147: Float = var140 + (var40 - var140) * 1.0;
            p.g = Std.int((var140 + (var40 - var140) * 1.0 > 0.0 ? var147 + 0.5 : (var147 < 0.0 ? var147 - 0.5 : 0.0))) / 255.0;
            var var159: Float = 16777215 & 255;
            var var42: Float = var117 & 255;
            var var164: Float = var159 + (var42 - var159) * 1.0;
            p.b = Std.int((var159 + (var42 - var159) * 1.0 > 0.0 ? var164 + 0.5 : (var164 < 0.0 ? var164 - 0.5 : 0.0))) / 255.0;
            p.setFadeS(1.0, 0.1, 1.5);
            var var179: Float = Math.random() * 0.4;
            p.scaleX = p.scaleY = 0.35 + var179;
            p.rotation = Math.random() * 6.28;
            var var188: Float = 0.6 + Math.random() * 1.4;
            var pY: Float = p.y;
            var var190: Float = y - p.y;
            var pX: Float = p.x;
            var var193: Float = Math.atan2(var190, x - p.x);
            var var194: Float = Math.cos(var193);
            p.dx = -var194 * var188;
            var var197: Float = Math.sin(var193);
            p.dy = -var197 * var188;
            p.dx = dir * (0.5 + Math.random() * 2.5);
            p.dy = -(0.5 + Math.random() * 2.0);
            p.gy = 0.3;
            p.dr = Math.random() * 0.1 * (Std.random(2) * 2 - 1);
            p.frictX = p.frictY = 0.95;
            p.scaleMul = 0.985;
            p.set_lifeS(1.0 + Math.random() * 2.0);
            p.groundY = groundY;
            var var243: Float = Math.random() * 0.2 * (Std.random(2) * 2 - 1);
            var pFps: Int = p.fps;
            var pFps2: Float = p.fps;
            var var246: Float = var243 * pFps2;
            var var248: Float = (var243 * pFps2 < 0.0 ? 0.0 : var246);
            p.visible = !p.killed && var248 <= 0.0;
            p.delayF = var248;
            p.onBounce = this._fxHomunculusExit.bind(p);
        }
        var assetsFxTile2: tool.FxTileCache = Assets.fxTile;
        var p1: HParticle = this.pool.alloc(this.fxSb, assetsFxTile2._fxSmokeWhite[Std.random(assetsFxTile2._fxSmokeWhite.length)], x + Math.random() * 3.0 * (Std.random(2) * 2 - 1), y + Math.random() * 2.0 * (Std.random(2) * 2 - 1), false, null, null);
        var var295: Float = 16777215 >>> 16;
        var var301: Float = var295 + ((c >>> 16) - var295) * 1.0;
        p1.r = Std.int((var301 > 0.0 ? var301 + 0.5 : (var301 < 0.0 ? var301 - 0.5 : 0.0))) / 255.0;
        var var316: Float = 16777215 >>> 8 & 255;
        var var324: Float = var316 + ((c >>> 8 & 255) - var316) * 1.0;
        p1.g = Std.int((var324 > 0.0 ? var324 + 0.5 : (var324 < 0.0 ? var324 - 0.5 : 0.0))) / 255.0;
        var var337: Float = 16777215 & 255;
        var var343: Float = var337 + ((c & 255) - var337) * 1.0;
        p1.b = Std.int((var343 > 0.0 ? var343 + 0.5 : (var343 < 0.0 ? var343 - 0.5 : 0.0))) / 255.0;
        var var356: Float = Math.random() * 0.15;
        p1.scaleX = p1.scaleY = 0.1 + var356;
        p1.setFadeS(0.1 + Math.random() * 0.1, 0.1, 1.5);
        p1.ds = 0.1;
        p1.dsFrict = 0.6;
        p1.scaleMul = 0.95;
        var random3: Float = Math.random();
        p1.dx = dir * random3;
        p1.gy = -(0.01 + Math.random() * 0.04);
        p1.frictX = p1.frictY = 0.92;
        p1.rotation = Math.random() * 6.28;
        p1.dr = 0.03 + Math.random() * 0.03;
        p1.set_lifeS(0.3 + Math.random() * 0.2);
        var assetsFxTile3: tool.FxTileCache = Assets.fxTile;
        p1 = this.pool.alloc(this.fxSb, assetsFxTile3._fxSmokeWhite[Std.random(assetsFxTile3._fxSmokeWhite.length)], x + Math.random() * 3.0 * (Std.random(2) * 2 - 1), y + Math.random() * 2.0 * (Std.random(2) * 2 - 1), false, null, null);
        var var437: Float = 16777215 >>> 16;
        var var443: Float = var437 + ((c >>> 16) - var437) * 1.0;
        p1.r = Std.int((var443 > 0.0 ? var443 + 0.5 : (var443 < 0.0 ? var443 - 0.5 : 0.0))) / 255.0;
        var var458: Float = 16777215 >>> 8 & 255;
        var var466: Float = var458 + ((c >>> 8 & 255) - var458) * 1.0;
        p1.g = Std.int((var466 > 0.0 ? var466 + 0.5 : (var466 < 0.0 ? var466 - 0.5 : 0.0))) / 255.0;
        var var479: Float = 16777215 & 255;
        var var485: Float = var479 + ((c & 255) - var479) * 1.0;
        p1.b = Std.int((var485 > 0.0 ? var485 + 0.5 : (var485 < 0.0 ? var485 - 0.5 : 0.0))) / 255.0;
        var var498: Float = Math.random() * 0.15;
        p1.scaleX = p1.scaleY = 0.1 + var498;
        p1.setFadeS(0.1 + Math.random() * 0.1, 0.1, 1.5);
        p1.ds = 0.1;
        p1.dsFrict = 0.6;
        p1.scaleMul = 0.95;
        var random4: Float = Math.random();
        p1.dx = dir * random4;
        p1.gy = -(0.01 + Math.random() * 0.04);
        p1.frictX = p1.frictY = 0.92;
        p1.rotation = Math.random() * 6.28;
        p1.dr = 0.03 + Math.random() * 0.03;
        p1.set_lifeS(0.3 + Math.random() * 0.2);
    }

    public override function onDispose(): Void {
        super.onDispose();
        this.pool.dispose();
        var fxSb2: HSpriteBatch = this.fxSb;
        if (fxSb2 != null && fxSb2.parent != null) {
            fxSb2.parent.removeChild(fxSb2);
        }
        this.corpse.destroy();
        this.hom.destroy();
        var mask2: h2d.Bitmap = this.mask;
        if (mask2 != null && mask2.parent != null) {
            mask2.parent.removeChild(mask2);
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        this.pool.update(this.tmod * 0.5, null);
    }




}
