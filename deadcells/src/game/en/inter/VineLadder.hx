// This file has been completely decompiled.
package en.inter;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import ui.HUD;
import ui.LightTip;
import libs.data.GetText;
import libs.heaps.ImageExtender;
import libs.heaps.slib.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import shader.GlowKey;
import shader.NormalMap;

class VineLadder extends en.Interactive {
    public static var __eclids: Array<Int> = [35400, 47977, 38538];

    @:s public var used: Bool = false;
    public var parts: Array<HSprite>;
    @:s public var ladderHei: Int = 0;
    @:s public var distort: Float = 0.0;
    public var color: Int = 10800485;
    @:s public var goingUp: Bool;
    public var triggerSpot: tool.CPoint;

    public function new(lvl: pr.Level, x: Int, y: Int, goUp: Bool) {
        super(lvl, x, y);
        this.xr = 0.5;
        this.goingUp = goUp;
        this.radius = 16.799999999999997;
        this.hei = this.radius * 2.0;
        super.set_targetable(false);
        super.setAffectS(31, 99999.0);
        super.disableAllPhysics();
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "wormEgg", 0.5, cast 1, Const.DP_ROOM_MAIN, null, null, null);
        this.sprScaleX = this.sprScaleY = 0.75;
        this.parts = ([] : Array<HSprite>);
        if (this.used) {
            this.renderLadder();
        }
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        if (this.parts != null) {
            for (s in this.parts) {
                s.set_visible(!this.isOutOfGame && this.visible);
            }
        }
    }

    public override function _isOutOfGame(): Bool {
        var viewport: Viewport;
        var n: Int;
        var value: Float;
        if (this._level.viewport != null && this.triggerSpot != null) {
            viewport = this._level.viewport;
            n = 100;
            var value2: Float = (this.triggerSpot.cx + 0.5) * 24.0 - viewport.x;
            value = (value2 < 0.0 ? -value2 : value2);
        } else {
            return super._isOutOfGame();
        }
        var flag: Bool;
        if ((viewport.wid >> 1) + n >= value) {
            var value3: Float = (this.triggerSpot.cy + 0.5) * 24.0 - viewport.y;
            flag = (value3 < 0.0 ? -value3 : value3) <= ((viewport.hei >> 1) + n : Float);
        } else {
            flag = false;
        }
        if (!flag) {
            return super._isOutOfGame();
        }
        return false;
    }

    public override function minimapTracking(): Void {
        super.minimapTracking();
        HUD.ME.minimap.stopTracking(this);
        var user: User = this.getUser();
        if (user.itemMeta.hasPermanentItem("LadderKey")) {
            HUD.ME.minimap.track(this, 61719, "minimapVine", null, null, null, null, null);
        }
    }

    public override function init(): Void {
        if (this.used) {
            this.buildLadder();
        }
        super.init();
        if (!this.used) {
            this.triggerSpot = new tool.CPoint(this.cx, this._level.map.getCeilY(this.cx, this.cy, null, null) - 2);
        }
    }

    public override function dispose(): Void {
        super.dispose();
        for (e in this.parts) {
            if (e != null && e.parent != null) {
                e.parent.removeChild(e);
            }
        }
        this.parts = null;
    }

    public override function canBeActivated(by: en.Hero): Bool {
        if (!this.used && super.canBeActivated(by)) {
            return this.sightCheck(by);
        }
        return false;
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        super.onActivate(by, lp);
        if (!this._level.game.hero.inventory.hasItem("LadderKey")) {
            var cd2: tool.Cooldown = this.cd;
            cd2.setF("shake", 0.5 * this.cd.baseFps, false);
        } else {
            this.activate();
            return;
        }
        this._level.fx.vineLadderReact((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 3047732);
        this._level.lAudio.playEventAt(hxd.Res.sfx.inter.intro_slime_move2, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, null, null, null);
    }

    public function activate(): Void {
        this.used = true;
        this.buildLadder();
        this.renderLadder();
        var ladderHei: Int = this.ladderHei;
        for (d in 0...ladderHei) {
            if (this.goingUp) {
                this._level.fx.vegetalExplosion((this.cx + this.xr) * 24.0, (this.cy - (d + 0.5)) * 24.0, 3710533);
            } else {
                this._level.fx.vegetalExplosion((this.cx + this.xr) * 24.0, (this.cy + 1 + (d + 0.5)) * 24.0, 3710533);
            }
        }
        this._level.fx.groundExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, 3710533, null);
        this._level.lAudio.playEvent(hxd.Res.sfx.inter.rune_grow, null, null, null);
    }

    public function buildLadder(): Void {
        this.ladderHei = 1;
        var y: Int;
        if (this.goingUp) {
            y = this.cy;
            while (true) {
                var levelMap: LevelMap = this.getLevelMap();
                var cx2: Int = this.cx;
                if (levelMap.hasColl(cx2, y)) {
                    break;
                }
                if (y == this.cy) {
                    var levelMap2: LevelMap = this.getLevelMap();
                    levelMap2.addSpot(2, this.cx, y);
                }
                var levelMap3: LevelMap = this.getLevelMap();
                var cx3: Float = this.cx;
                var cy: Float = y;
                levelMap3.addSpot(0, cx3, cy);
                var levelMap4: LevelMap = this.getLevelMap();
                var cx4: Float = this.cx;
                var cy2: Float = y;
                levelMap4.addSpot(18, cx4, cy2);
                y--;
                this.ladderHei++;
            }
            var levelMap5: LevelMap = this.getLevelMap();
            levelMap5.addSpot(1, this.cx, y - 1);
            var levelMap6: LevelMap = this.getLevelMap();
            levelMap6.addSpot(18, this.cx, y - 1);
        } else {
            var foundHole: Bool = false;
            var levelMap7: LevelMap = this.getLevelMap();
            levelMap7.addSpot(1, this.cx, this.cy);
            y = this.cy + 1;
            while (true) {
                if (!(!foundHole || !(this.getLevelMap().hasColl(this.cx, y)))) {
                    break;
                }
                var levelMap9: LevelMap = this.getLevelMap();
                var cx6: Int = this.cx;
                if (levelMap9.hasColl(cx6, y)) {
                    foundHole = true;
                }
                var levelMap10: LevelMap = this.getLevelMap();
                var cx7: Float = this.cx;
                var cy: Float = y;
                levelMap10.addSpot(0, cx7, cy);
                var levelMap11: LevelMap = this.getLevelMap();
                var cx8: Float = this.cx;
                var cy2: Float = y;
                levelMap11.addSpot(18, cx8, cy2);
                y++;
                this.ladderHei++;
            }
            var levelMap12: LevelMap = this.getLevelMap();
            levelMap12.addSpot(2, this.cx, y);
            var levelMap13: LevelMap = this.getLevelMap();
            levelMap13.addSpot(18, this.cx, y);
        }
        var onScreenPadding: Int = this.onScreenPadding;
        var ladderHeiPx: Int = this.ladderHei * 24;
        var onScreenPadding3: Int = (onScreenPadding < ladderHeiPx ? ladderHeiPx : onScreenPadding);
        this.onScreenPadding = onScreenPadding3;
    }

    public function renderLadder(): Void {
        var nrmShader: NormalMap = new NormalMap(ImageExtender.toNormalMap(hxd.Res.atlas.gameElements_n));
        var nativeArray: hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = new hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>(1);
        nativeArray[0] = cast { inner: 13496691, outer: (7972425 : Null<Int>), animationTextureMask: hxd.Res.rgbCloud.toTexture() };
        var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = cast hl.types.ArrayObj.alloc(nativeArray);
        var glowShader: GlowKey = new GlowKey(colorsData);
        var e: HSprite;
        if (this.goingUp) {
            var y = this.cy;
            while (true) {
                var levelMap: LevelMap = this.getLevelMap();
                var spotK = 1;
                var rpvar70 = this.cx + Std.int(y) * levelMap.wid;
                var flag: Bool;
                if (rpvar70 >= levelMap.fastSpots.length) {
                    flag = false;
                } else {
                    var fastSpot: SpotFlags = levelMap.fastSpots[rpvar70];
                    flag = fastSpot != null && (spotK > 31 ? fastSpot.high : fastSpot.low) & 1 << spotK != 0;
                }
                if (flag) {
                    break;
                }
                var levelMap2: LevelMap = this.getLevelMap();
                var spotK2 = 1;
                var rpvar26 = this.cx + (y - 1) * levelMap2.wid;
                var isLast: Bool;
                if (rpvar26 >= levelMap2.fastSpots.length) {
                    isLast = false;
                } else {
                    var fastSpot2: SpotFlags = levelMap2.fastSpots[rpvar26];
                    isLast = fastSpot2 != null && (spotK2 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << spotK2 != 0;
                }
                var assetsGameElements: SpriteLib = Assets.gameElements;
                var str: String = (isLast ? "vineTopOn" : "vine");
                var rpRng2: Int -> Int = null;
                var rpParent2: h2d.Object = null;
                var rpFrame2: Int = 0;
                if (str == null || rpFrame2 < 0 || !assetsGameElements.groups.exists(str) || (assetsGameElements.groups.get(str) : LibGroup).frames.length <= rpFrame2) {
                    throw "Unknown group " + str;
                }
                var currentGroup: LibGroup = (str == null ? assetsGameElements.currentGroup : assetsGameElements.groups.get(str));
                var rpRng3: ((Int) -> Int) = (rpRng2 == null ? Std.random : rpRng2);
                e = assetsGameElements.h_get(str, rpRng3(currentGroup.frames.length), rpParent2);
                e.blendMode = h2d.BlendMode.None;
                this._level.lDisp.applyLayerConf(e, "MainProps");
                var addShader2: hxsl.Shader = e.addShader(nrmShader);
                (cast addShader2 : NormalMap);
                var addShader3: hxsl.Shader = e.addShader(glowShader);
                (cast addShader3 : GlowKey);
                var ePivot2: SpritePivot = e.pivot;
                ePivot2.centerFactorX = 0.5;
                ePivot2.centerFactorY = 0.5;
                ePivot2.usingFactor = true;
                ePivot2.isUndefined = false;
                this._level.scroller.addChildAt(e, Const.DP_ROOM_BACK);
                e.x = (this.cx + this.xr) * 24.0;
                e.y = (y + 0.5) * 24.0;
                this.parts.push(e);
                y--;
            }
        } else {
            var y = this.cy;
            var first: Bool = true;
            while (true) {
                var levelMap3: LevelMap = this.getLevelMap();
                var spotK3 = 2;
                var rpvar132 = this.cx + Std.int(y) * levelMap3.wid;
                var flag2: Bool;
                if (rpvar132 >= levelMap3.fastSpots.length) {
                    flag2 = false;
                } else {
                    var fastSpot3: SpotFlags = levelMap3.fastSpots[rpvar132];
                    flag2 = fastSpot3 != null && (spotK3 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << spotK3 != 0;
                }
                if (flag2) {
                    break;
                }
                var assetsGameElements2: SpriteLib = Assets.gameElements;
                var str2: String = (first ? "vineTopOn" : "vine");
                var rpRng: Int -> Int = null;
                var rpParent: h2d.Object = null;
                var rpFrame: Int = 0;
                if (str2 == null || rpFrame < 0 || !assetsGameElements2.groups.exists(str2) || (assetsGameElements2.groups.get(str2) : LibGroup).frames.length <= rpFrame) {
                    throw "Unknown group " + str2;
                }
                var currentGroup2: LibGroup = (str2 == null ? assetsGameElements2.currentGroup : assetsGameElements2.groups.get(str2));
                var rpRng4: ((Int) -> Int) = (rpRng == null ? Std.random : rpRng);
                e = assetsGameElements2.h_get(str2, rpRng4(currentGroup2.frames.length), rpParent);
                first = false;
                e.blendMode = h2d.BlendMode.None;
                this._level.lDisp.applyLayerConf(e, "MainProps");
                var addShader4: hxsl.Shader = e.addShader(nrmShader);
                (cast addShader4 : NormalMap);
                var addShader5: hxsl.Shader = e.addShader(glowShader);
                (cast addShader5 : GlowKey);
                var ePivot4: SpritePivot = e.pivot;
                ePivot4.centerFactorX = 0.5;
                ePivot4.centerFactorY = 0.5;
                ePivot4.usingFactor = true;
                ePivot4.isUndefined = false;
                this._level.scroller.addChildAt(e, Const.DP_ROOM_BACK);
                e.x = (this.cx + this.xr) * 24.0;
                e.y = (y + 0.5) * 24.0;
                this.parts.push(e);
                y++;
            }
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var i: Int = 0;
        for (e in this.parts) {
            var sinVal: Float = Math.sin(1.57 * i / (this.ladderHei * 0.5 - 1.0));
            var d: Float = 2.0 * sinVal;
            var cellX: Float = this.cx + this.xr;
            var me: pr.Game = pr.Game.ME;
            var ftime: Float;
            ftime = me.ftime;
            var cosVal: Float = Math.cos(me.ftime * 0.1 + i * 0.3);
            e.x = cellX * 24.0 + d * cosVal;
            i++;
        }
        this.distort += super.get_tmod() * 0.1 * (this.cd.has("shake") ? 3 : 1) * (this.cd.has("excited") ? 2 : 1);
        var spr2: HSprite = this.spr;
        var scaleX: Float = spr2.scaleX * (0.92 + 0.08 * Math.cos(this.distort));
        spr2.scaleX = scaleX;
        var spr3: HSprite = this.spr;
        var scaleY: Float = spr3.scaleY * (0.92 + 0.08 * Math.sin(this.distort));
        spr3.scaleY = scaleY;
        if (this.used) {
            var p: HSprite = this.parts[Std.random(this.parts.length)];
            this._level.fx.vineLadderPart(p.x, p.y, 3234098);
        }
        if (!this.cd.hasSetS("smoke", 0.07, false)) {
            this._level.fx.smellSmoke(this, this.color, null);
        }
    }

    public override function onFocus(): Void {
        super.onFocus();
        var e: LightTip;
        if (!this._level.game.hero.inventory.hasItem("LadderKey")) {
            e = super.createLightTip(null);
            e.setDelayS(1.0);
            e.addActivate(Lang.t._("Chatouiller"), null, 16767232);
        } else {
            e = super.createLightTip(null);
            e.addActivate(Lang.t._("Utiliser"), null, null);
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var gameHero: en.Hero = this._level.game.hero;
        var distSq: Float;
        if (gameHero == null) {
            distSq = 99999.0;
        } else {
            var dx: Float = this.cx + this.xr - (gameHero.cx + gameHero.xr);
            var centerY: Float = this.cy + this.yr - 0.020833333333333332 * this.hei - (gameHero.cy + gameHero.yr - 0.020833333333333332 * gameHero.hei);
            distSq = dx * dx + centerY * centerY;
        }
        if (distSq <= 9.0) {
            var cd2: tool.Cooldown = this.cd;
            cd2.setF("excited", this.cd.baseFps, false);
        }
        var flag: Bool;
        if (!this.used) {
            var heroCx: Float = this._level.game.hero.cx;
            var heroCy: Float = this._level.game.hero.cy;
            var triggerSpotCx: Float = this.triggerSpot.cx;
            var triggerSpotCy: Float = this.triggerSpot.cy;
            flag = Math.sqrt((heroCx - triggerSpotCx) * (heroCx - triggerSpotCx) + (heroCy - triggerSpotCy) * (heroCy - triggerSpotCy)) <= 1.0;
        } else {
            flag = false;
        }
        if (flag) {
            this.activate();
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.VineLadder.__eclids;
    }
}
