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
        var arg0Tw: Tweenie = this.tw;

        var _tween: Tween = arg0Tw.create_(function(): Dynamic { return this.mask.alpha; }, function(_setV: Dynamic): Void { this.mask.alpha = cast(_setV, Float); }, cast 0, 1.0, null, cast 2000);
    }, 0, null);
            this.cm.__add(function(): Void {
        }, 500, null);
            this.cm.__add(function(): Void {
        this.gameOverTitle();
    }, 0, null);
        } else {
            this.cm.__add(function() {
        var arg0Tw: Tweenie = this.tw;

        var _tween: Tween = arg0Tw.create_(function(): Dynamic { return this.mask.alpha; }, function(_setV: Dynamic): Void { this.mask.alpha = cast(_setV, Float); }, cast 0, 0.6, null, 500.0);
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
        var arg0Tw: Tweenie = this.tw;

        var _tween: Tween = arg0Tw.create_(function(): Dynamic { return this.mask.alpha; }, function(_setV: Dynamic): Void { this.mask.alpha = cast(_setV, Float); }, null, 1.0, null, 500.0);
    }, 0, null);
            if (this.attacker != null && !this.attacker.destroyed) {
                this.cm.__add(function() {
        var arg0Tw: Tweenie = this.tw;

        var _tween: Tween = arg0Tw.create_(function(): Dynamic { return this.attacker.sprAlpha; }, function(_setV: Dynamic): Void { this.attacker.set_sprAlpha(cast(_setV, Float)); }, null, 0.0, null, cast 700);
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
        var cdInst: CdInst;
        var cd2: Cooldown = Main.ME.cd;
        cd2._setCd(243269632, 25.0 * Main.ME.cd.baseFps, false, null);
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
        var n: Int = this.hom.cx - 2;
        var n2: Int = this.hom.cx + 3;
        var cy: Int;
        for (cx in n...n2) {
            cy = this.hom.cy - 1;
            var n3: Int;
            n3 = this.hom.cy + 1;
            while (cy < n3) {
                cy++;
                var map2: LevelMap;
                map2 = this.hom._level.map;
                var c: Int;
                c = map2.collisions[cx + this.hom.cy * map2.wid];
                c = c & -3;
                c = c & -2;
                c = c | 4;
                var map3: LevelMap;
                map3 = this.hom._level.map;
                map3.collisions[cx + this.hom.cy * map3.wid] = c;
            }
        }
        var tw2: Tweenie = this.tw;
        var _tween: Tween = Tweenie.inlineL357(tw2, function(): Dynamic { return this.hom.yr; }, function(_setV: Dynamic): Void { this.hom.yr = cast(_setV, Float); }, null, 1.0, cast 2000);
        super.repeat(function(r: Float) { this.hom.dx = this.hom.dir * 0.02; }, 1.5, 0.1);
        var tw3: Tweenie = this.tw;
        _tween = tw3.create_(function(): Dynamic { return this.hom.bodyScale; }, function(_setV: Dynamic): Void { this.hom.bodyScale = cast(_setV, Float); }, 0.1, 0.8, TType.TEaseIn, 1100.0);
        this.repeat(function(_arg: Float) {
        var arg0Corpse: en.HeroDeadCorpse = this.corpse;
        var value: Float = (arg0Corpse.cx + arg0Corpse.xr) * 24.0 - this.corpse.dir * 22;
        var arg0Corpse3: en.HeroDeadCorpse = this.corpse;
        var value2: Float = arg0Corpse3.cy + arg0Corpse3.yr;
        var arg0Corpse2: en.HeroDeadCorpse = this.corpse;
        this.fxHomunculusExit(value, value2 * 24.0 - 6.0, (arg0Corpse2.cy + arg0Corpse2.yr) * 24.0, this.hom.dir, Color.brightnessInt(this.hom.color, -0.3));
    }, 0.9, 0.1);
    }

    public function _fxHomunculusExit(p: HParticle): Void {
        p.dy = 0.0;
        p.gy = 0.0;
        p.frictX = p.frictY = 0.85;
    }

    public function fxHomunculusExit(x: Float, y: Float, groundY: Float, dir: Int, c: Int): Void {
        var i: Int = 0;
        var n: Int = 2 + Std.random(9);
        while (i < n) {
            i++;
            var assetsFxTile: tool.FxTileCache = Assets.fxTile;
            var p: HParticle = this.pool.alloc(this.fxSb, assetsFxTile._fxDirt[Std.random(assetsFxTile._fxDirt.length)], x + Math.random() * 8.0 * (Std.random(2) * 2 - 1), y - Math.random() * 3.0, (null : { var __alloc: Int; }), null);
            var value: Float = Math.random() * 0.5;
            var value2: Float = ((c >>> 16) : UInt);
            var value3: Float = value2 + ((((0 : UInt) >>> 16) : UInt) - value2) * value;
            var value4: Float = ((c >>> 8 & 255) : UInt);
            var value5: Float = value4 + ((((0 : UInt) >>> 8 & 255) : UInt) - value4) * value;
            var value6: Float = ((c & 255) : UInt);
            var value7: Float = value6 + ((((0 : UInt) & 255) : UInt) - value6) * value;
            var n2: Int = Std.int((value3 > 0.0 ? value3 + 0.5 : (value3 < 0.0 ? value3 - 0.5 : 0.0))) << 16 | Std.int((value5 > 0.0 ? value5 + 0.5 : (value5 < 0.0 ? value5 - 0.5 : 0.0))) << 8 | Std.int((value7 > 0.0 ? value7 + 0.5 : (value7 < 0.0 ? value7 - 0.5 : 0.0)));
            var rtChannelWeight20: Float = 1.0;
            var value8: Float = (((16777215 : UInt) >>> 16) : UInt);
            var value9: Float = ((n2 >>> 16) : UInt);
            var value10: Float = value8 + (value9 - value8) * rtChannelWeight20;
            p.r = Std.int((value10 > 0.0 ? value10 + 0.5 : (value10 < 0.0 ? value10 - 0.5 : 0.0))) / 255.0;
            var value11: Float = (((16777215 : UInt) >>> 8 & 255) : UInt);
            var value12: Float = ((n2 >>> 8 & 255) : UInt);
            var value13: Float = value11 + (value12 - value11) * rtChannelWeight20;
            p.g = Std.int((value13 > 0.0 ? value13 + 0.5 : (value13 < 0.0 ? value13 - 0.5 : 0.0))) / 255.0;
            var value14: Float = (((16777215 : UInt) & 255) : UInt);
            var value15: Float = ((n2 & 255) : UInt);
            var value16: Float = value14 + (value15 - value14) * rtChannelWeight20;
            p.b = Std.int((value16 > 0.0 ? value16 + 0.5 : (value16 < 0.0 ? value16 - 0.5 : 0.0))) / 255.0;
            p.setFadeS(1.0, 0.1, 1.5);
            p.scaleX = p.scaleY = 0.35 + Math.random() * 0.4;
            p.rotation = Math.random() * 6.28;
            var value17: Float = 0.6 + Math.random() * 1.4;
            var pY: Float = p.y;
            var value18: Float = y - p.y;
            var pX: Float = p.x;
            var value19: Float = Math.atan2(value18, x - p.x);
            var value20: Float = Math.cos(value19);
            p.dx = -value20 * value17;
            var value21: Float = Math.sin(value19);
            p.dy = -value21 * value17;
            p.dx = dir * (0.5 + Math.random() * 2.5);
            p.dy = -(0.5 + Math.random() * 2.0);
            p.gy = 0.3;
            p.dr = Math.random() * 0.1 * (Std.random(2) * 2 - 1);
            p.frictX = p.frictY = 0.95;
            p.scaleMul = 0.985;
            p.set_lifeS(1.0 + Math.random() * 2.0);
            p.groundY = groundY;
            var value22: Float = Math.random() * 0.2 * (Std.random(2) * 2 - 1);
            var pFps: Int = p.fps;
            var pFps2: Float = p.fps;
            var value23: Float = value22 * pFps2;
            var value24: Float = (value22 * pFps2 < 0.0 ? 0.0 : value23);
            p.visible = !p.killed && value24 <= 0.0;
            p.delayF = value24;
            p.onBounce = this._fxHomunculusExit.bind(p);
        }
        var assetsFxTile2: tool.FxTileCache = Assets.fxTile;
        var p1: HParticle = this.pool.alloc(this.fxSb, assetsFxTile2._fxSmokeWhite[Std.random(assetsFxTile2._fxSmokeWhite.length)], x + Math.random() * 3.0 * (Std.random(2) * 2 - 1), y + Math.random() * 2.0 * (Std.random(2) * 2 - 1), (null : { var __alloc: Int; }), null);
        var rtChannelWeight64: Float = 1.0;
        var value25: Float = (((16777215 : UInt) >>> 16) : UInt);
        var value26: Float = value25 + (((c >>> 16) : UInt) - value25) * rtChannelWeight64;
        p1.r = Std.int((value26 > 0.0 ? value26 + 0.5 : (value26 < 0.0 ? value26 - 0.5 : 0.0))) / 255.0;
        var value27: Float = (((16777215 : UInt) >>> 8 & 255) : UInt);
        var value28: Float = value27 + (((c >>> 8 & 255) : UInt) - value27) * rtChannelWeight64;
        p1.g = Std.int((value28 > 0.0 ? value28 + 0.5 : (value28 < 0.0 ? value28 - 0.5 : 0.0))) / 255.0;
        var value29: Float = (((16777215 : UInt) & 255) : UInt);
        var value30: Float = value29 + (((c & 255) : UInt) - value29) * rtChannelWeight64;
        p1.b = Std.int((value30 > 0.0 ? value30 + 0.5 : (value30 < 0.0 ? value30 - 0.5 : 0.0))) / 255.0;
        p1.scaleX = p1.scaleY = 0.1 + Math.random() * 0.15;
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
        p1 = this.pool.alloc(this.fxSb, assetsFxTile3._fxSmokeWhite[Std.random(assetsFxTile3._fxSmokeWhite.length)], x + Math.random() * 3.0 * (Std.random(2) * 2 - 1), y + Math.random() * 2.0 * (Std.random(2) * 2 - 1), (null : { var __alloc: Int; }), null);
        var rtChannelWeight88: Float = 1.0;
        var value31: Float = (((16777215 : UInt) >>> 16) : UInt);
        var value32: Float = value31 + (((c >>> 16) : UInt) - value31) * rtChannelWeight88;
        p1.r = Std.int((value32 > 0.0 ? value32 + 0.5 : (value32 < 0.0 ? value32 - 0.5 : 0.0))) / 255.0;
        var value33: Float = (((16777215 : UInt) >>> 8 & 255) : UInt);
        var value34: Float = value33 + (((c >>> 8 & 255) : UInt) - value33) * rtChannelWeight88;
        p1.g = Std.int((value34 > 0.0 ? value34 + 0.5 : (value34 < 0.0 ? value34 - 0.5 : 0.0))) / 255.0;
        var value35: Float = (((16777215 : UInt) & 255) : UInt);
        var value36: Float = value35 + (((c & 255) : UInt) - value35) * rtChannelWeight88;
        p1.b = Std.int((value36 > 0.0 ? value36 + 0.5 : (value36 < 0.0 ? value36 - 0.5 : 0.0))) / 255.0;
        p1.scaleX = p1.scaleY = 0.1 + Math.random() * 0.15;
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
        var fxSb: HSpriteBatch = this.fxSb;
        if (fxSb != null && fxSb.parent != null) {
            fxSb.parent.removeChild(fxSb);
        }
        this.corpse.destroy();
        this.hom.destroy();
        var mask: h2d.Bitmap = this.mask;
        if (mask != null && mask.parent != null) {
            mask.parent.removeChild(mask);
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        this.pool.update(this.tmod * 0.5, null);
    }
}
