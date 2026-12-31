// This file has been completely decompiled.
package en.inter.door;

import cine.ClassicDiscreetDoor;
import cine.UseBRDoor;
import libs.Cooldown;
import libs.Cooldown.CdInst;
import ui.HUD;
import ui.LightTip;
import libs.data.GetText;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.HSpriteBE;
import libs.heaps.slib.HSpriteBatch;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.misc.Tweenie.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import ui.sel.BossSelector;

class BossRushDoor extends en.Interactive {
    public static var __eclids: Array<Int> = [64105, 47977, 38538];

    public var glowSprite: HSprite;
    public var gadd: HSpriteBE;
    public var glowColor: Int;
    @:s public var bossRushType: String;
    @:s public var typeIdx: Int;
    @:s public var locked: Bool;
    @:s public var lockFactor: Float;
    public var fxLockFactor: Float;
    public var grid: HSprite;
    public var isCustomBossRushUIOpen: Bool;

    public function new(lvl: pr.Level, x: Int, y: Int, type: String) {
        super(lvl, x, y);
        this.xr = 0.5;
        this.fxLockFactor = this.lockFactor = 0.0;
        this.hei = 96.0;
        this.bossRushType = type;
        this.isCustomBossRushUIOpen = false;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var layer: Int = Const.DP_ROOM_WALLS;
        if (Main.ME.options.backgroundDarkenerShow && Main.ME.options.backgroundDarkenerAlpha > 0.0) {
            layer = Const.DP_ROOM_BACK;
        }
        this.fxLockFactor = this.lockFactor;
        var bossRushType2: String = this.bossRushType;
        var spriteName: String;
        switch (bossRushType2) {
            case "custom":
                spriteName = "bossRushDoorCustom";
            case "longHard":
                spriteName = "bossRushDoorLongHard";
            case "longSimple":
                spriteName = "bossRushDoorLongSimple";
            case "shortHard":
                spriteName = "bossRushDoorShortHard";
            case "shortSimple":
                spriteName = "bossRushDoorShortSimple";
            default:
                spriteName = "smallDoorMetaBack";
        }
        super.initSprite(this._level.slib, spriteName, 0.5, cast 1, layer, true, 0.85, this._level.norm);
        this.spr.blendMode = h2d.BlendMode.None;
        this._level.lDisp.applyLayerConf(this.spr, "MainBackWalls");
        var glowSpriteName: String = spriteName + "_glow";
        var slib: SpriteLib = this._level.slib;
        var zero: Int = 0;
        if (glowSpriteName != null && zero >= 0 && slib.groups.exists(glowSpriteName) && (slib.groups.get(glowSpriteName) : LibGroup).frames.length > zero) {
            var n: Null<Int> = 0;
            var centerFactorX: Null<Float> = 0.5;
            var centerFactorY: Null<Float> = cast 1;
            var rtSpriteSmooth49: Null<Bool> = null;
            var spr: h2d.Object = this.spr;
            if (centerFactorY == null) {
                centerFactorY = 0.0;
            }
            if (centerFactorX == null) {
                centerFactorX = 0.0;
            }
            if (n == null) {
                n = 0;
            }
            var hSprite: HSprite = new HSprite(this._level.slib, glowSpriteName, n);
            if (spr != null) {
                spr.addChild(hSprite);
            }
            var pivot2: SpritePivot = hSprite.pivot;
            pivot2.centerFactorX = cast(centerFactorX, Float);
            pivot2.centerFactorY = cast(centerFactorY, Float);
            pivot2.usingFactor = true;
            pivot2.isUndefined = false;
            if (rtSpriteSmooth49 != null) {
                hSprite.smooth = rtSpriteSmooth49;
            }
            this.glowSprite = hSprite;
        }
        var bossRushType3: String = this.bossRushType;
        switch (bossRushType3) {
            case "custom":
                this.glowColor = 11908533;
                this.typeIdx = tool.bossRush.BossRushData.CUSTOM_BR_IDX;
            case "longHard":
                this.glowColor = 3522116;
                this.typeIdx = 3;
            case "longSimple":
                this.glowColor = 9844513;
                this.typeIdx = 2;
            case "shortHard":
                this.glowColor = 6991698;
                this.typeIdx = 1;
            case "shortSimple":
                this.glowColor = 10124144;
                this.typeIdx = 0;
            default:
                this.glowColor = 0;
                this.typeIdx = 0;
        }
        if (this.typeIdx == tool.bossRush.BossRushData.CUSTOM_BR_IDX) {
            this.locked = (!this._level.game.user.userStats.bossRushData.isAvailable(this.typeIdx) || this._level.game.user.userStats.bossRushData.unlockCustomMode) && this.isBrLocked(3);
        } else {
            this.locked = this.isBrLocked(this.typeIdx);
        }
        super.setGlowColor(this.glowColor, null, null, null);
        var assetsFx: SpriteLib = Assets.fx;
        var lDispSbAddProps: HSpriteBatch = this._level.lDisp.sbAddProps;
        var n2: Null<Int> = 0;
        var centerFactorX2: Null<Float> = 0.5;
        var centerFactorY2: Null<Float> = 1.0;
        if (centerFactorY2 == null) {
            centerFactorY2 = 0.0;
        }
        if (centerFactorX2 == null) {
            centerFactorX2 = 0.0;
        }
        if (n2 == null) {
            n2 = 0;
        }
        if (lDispSbAddProps.tile.isDisposed() && assetsFx.pages.length == 1) {
            lDispSbAddProps.tile.setTexture(assetsFx.pages[0].innerTex);
        }
        var hSpriteBE: HSpriteBE = new HSpriteBE(lDispSbAddProps, assetsFx, "exitDoorLight", n2);
        var pivot3: SpritePivot = hSpriteBE.pivot;
        pivot3.centerFactorX = cast(centerFactorX2, Float);
        pivot3.centerFactorY = cast(centerFactorY2, Float);
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        hSpriteBE.updateTile();
        this.gadd = hSpriteBE;
        var gadd2: HSpriteBE = this.gadd;
        gadd2.x = (this.cx + this.xr) * 24.0;
        gadd2.y = (this.cy + this.yr) * 24.0;
        {
            var gadd3: HSpriteBE = this.gadd;
            var glowColor: Int = this.glowColor;
            var rtChannelWeight: Float = 1.0;
            var value: Float = (((16777215 : UInt) >>> 16) : UInt);
            gadd3.r = libs.MLib.round(value + (((glowColor >>> 16) : UInt) - value) * rtChannelWeight) / 255.0;
            var value2: Float = (((16777215 : UInt) >>> 8 & 255) : UInt);
            gadd3.g = libs.MLib.round(value2 + (((glowColor >>> 8 & 255) : UInt) - value2) * rtChannelWeight) / 255.0;
            var value3: Float = (((16777215 : UInt) & 255) : UInt);
            gadd3.b = libs.MLib.round(value3 + (((glowColor & 255) : UInt) - value3) * rtChannelWeight) / 255.0;
        }
        this.gadd.a = 1.0;
        var centerFactorX3: Null<Float> = 0.5;
        var centerFactorY3: Null<Float> = cast 1;
        var rtSpriteSmooth138: Null<Bool> = null;
        var rtSpriteParent: h2d.Object = null;
        if (centerFactorY3 == null) {
            centerFactorY3 = 0.0;
        }
        if (centerFactorX3 == null) {
            centerFactorX3 = 0.0;
        }
        var hSprite2: HSprite = new HSprite(Assets.common, "exitGrid", 0);
        if (rtSpriteParent != null) {
            rtSpriteParent.addChild(hSprite2);
        }
        var pivot4: SpritePivot = hSprite2.pivot;
        pivot4.centerFactorX = cast(centerFactorX3, Float);
        pivot4.centerFactorY = cast(centerFactorY3, Float);
        pivot4.usingFactor = true;
        pivot4.isUndefined = false;
        if (rtSpriteSmooth138 != null) {
            hSprite2.smooth = rtSpriteSmooth138;
        }
        this.grid = hSprite2;
        this._level.scroller.addChildAt(this.grid, layer);
        this.grid.blendMode = h2d.BlendMode.None;
        this._level.lDisp.applyLayerConf(this.grid, "MainBackWalls");
        if (this.locked) {
            this.grid.setFrame(this.grid.group.anim.length - 1);
            this.lockFactor = this.fxLockFactor = 1.0;
        } else {
            this.grid.setFrame(0);
            this.lockFactor = this.fxLockFactor = 0.0;
        }
    }

    public function isBrLocked(typeIdx: Int): Bool {
        return !this._level.game.user.userStats.bossRushData.isAvailable(typeIdx) || this._level.game.user.userStats.bossRushData.newGameMode == typeIdx;
    }

    public override function disposeGfx(): Void {
        super.disposeGfx();
        if (this.glowSprite != null) {
            var glowSprite: HSprite = this.glowSprite;
            if (glowSprite != null && glowSprite.parent != null) {
                glowSprite.parent.removeChild(glowSprite);
            }
        }
        if (this.grid != null) {
            var grid: HSprite = this.grid;
            if (grid != null && grid.parent != null) {
                grid.parent.removeChild(grid);
            }
            this.grid = null;
        }
        if (this.gadd != null) {
            this.gadd.remove();
        }
    }

    public override function dispose(): Void {
        super.dispose();
        if (this.grid != null) {
            var grid: HSprite = this.grid;
            if (grid != null && grid.parent != null) {
                grid.parent.removeChild(grid);
            }
        }
    }

    public override function setPosCase(x: Int, y: Int, xr: Null<Float>, yr: Null<Float>): Void {
        super.setPosCase(x, y, xr, yr);
    }

    public override function setPosPixel(x: Float, y: Float): Void {
        super.setPosPixel(x, y);
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.grid != null) {
            var grid: HSprite = this.grid;
            grid.x = this.spr.x;
            grid.y = this.spr.y;
            var l: Int = this.grid.group.anim.length;
            var n: Int = Math.round(l * (1.0 - this.fxLockFactor));
            var n2: Int = l - 1;
            var f: Int;
            if (n < 0) {
                f = 0;
            } else {
                if (n2 < n) {
                    f = n2;
                } else {
                    f = n;
                }
            }
            if (f != this.grid.frame) {
                this.grid.setFrame(f);
            }
        }
        if (!this.locked) {
            this._level.fx.exitDust((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.glowColor);
        }
    }

    public override function onApplyOptions(): Void {
        super.onApplyOptions();
        this.disposeGfx();
        this.initGfx();
    }

    public override function onFocus(): Void {
        super.onFocus();
        var e: LightTip = super.createLightTip(null);
        e.addActivate(GetText.inlineL113(Lang.t, "Ouvrir", null), null, null);
    }

    public override function onActivate(by: en.Hero, longPress: Bool): Void {
        super.onActivate(by, longPress);
        if (this.locked) {
            this.launchClosedDoorCine(by);
            return;
        }
        if (this.isCustomBossRushUIOpen) {
            return;
        }
        if (this.bossRushType == "custom") {
            var viewport: Viewport = this._level.viewport;
            var tw: Tweenie = viewport.tw;
            tw.create_(function(): Dynamic { return viewport.zoom; }, function(value: Dynamic): Void { viewport.set_zoom(cast(value, Float)); }, null, 1.25, null, 250.0).update(viewport.updateSizes);
            this._level.viewport.showFocus((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5 - 120.0);
            var viewport2: Viewport = this._level.viewport;
            var value2: Float = (this.cx + this.xr) * 24.0;
            var value3: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5 - 120.0;
            viewport2.tw.create_(function(): Dynamic { return viewport2.realX; }, function(value: Dynamic): Void { viewport2.realX = cast(value, Float); }, null, value2, null, 500.0);
            viewport2.tw.create_(function(): Dynamic { return viewport2.realY; }, function(value: Dynamic): Void { viewport2.realY = cast(value, Float); }, null, value3, null, 500.0);
            viewport2.cd._setF(155189248, 0.5 * viewport2.cd.baseFps, true, null);
            viewport2.goTo(value2, value3, true);
            this.delayer.addS(null, () -> (new BossSelector(this)).setOnCloseCallback(this.onBossSelectorUIClose), 0.25);
            this.isCustomBossRushUIOpen = true;
            return;
        }
        Audio.ME.stopMusic(cast 1);
        (new UseBRDoor(by, this, function() {})).onDisposeCb = function() {
            Main.ME.writeSave();
            var length: tool.bossRush.BossRushModeLength = tool.bossRush.BossRushModeLength.Short;
            var difficulty: tool.bossRush.BossRushModeDifficulty = tool.bossRush.BossRushModeDifficulty.Simple;
            switch (this.bossRushType) {
                case "longHard":
                    length = tool.bossRush.BossRushModeLength.Long;
                    difficulty = tool.bossRush.BossRushModeDifficulty.Hard;
                case "longSimple":
                    length = tool.bossRush.BossRushModeLength.Long;
                case "shortHard":
                    difficulty = tool.bossRush.BossRushModeDifficulty.Hard;
            }
            tool.log.LogUtils.logInformation("Launch boss rush from door " + this.bossRushType, cast { fileName: "src/en/inter/door/BossRushDoor.hx", lineNumber: 220, className: "en.inter.door.BossRushDoor", methodName: "onActivate" });
            Main.ME.launchGame(LaunchMode.NewBossRushGame(this._level.game.data.cgData != null, length, difficulty, null), null, null);
        };
    }

    public function launchClosedDoorCine(by: en.Hero): Void {
        new ClassicDiscreetDoor(by, this, null);
    }

    public override function fixedUpdate(): Void {
        var value: Float;
        var value2: Float;
        var value3: Float;
        var value4: Float;
        var flag: Bool;
        super.fixedUpdate();
        var test: Array<en.inter.door.BossRushDoor> = pr.Level.inlineL41(this._level.entitiesByClass, 64105);
        if (this.locked) {
            var gameHero: en.Hero = this._level.game.hero;
            if (gameHero == null) {
                value = 99999.0;
            } else {
                if (gameHero == null) {
                    value2 = 99999.0;
                } else {
                    value3 = this.cx + this.xr - (gameHero.cx + gameHero.xr);
                    value4 = this.cy + this.yr - 0.020833333333333332 * this.hei - (gameHero.cy + gameHero.yr - 0.020833333333333332 * gameHero.hei);
                    value2 = value3 * value3 + value4 * value4;
                }
                value = Math.sqrt(value2);
            }
            flag = value <= 10.0;
        } else {
            flag = false;
        }
        if (flag && !this.cd._hasSetF(901775360, 99999.0 * this.cd.baseFps, false) && this.fxLockFactor != 1.0) {
            this.close();
        }
    }

    public function open(delayMs: Int = 600): Void {
        if (!this._level.game.user.userStats.bossRushData.isAvailable(this.typeIdx)) {
            return;
        }
        this.locked = false;
        this.lockFactor = 0.0;
        this.tw.create_(
            function(): Dynamic { return this.fxLockFactor; },
            function(value: Dynamic): Void { this.fxLockFactor = cast(value, Float); },
            null, this.lockFactor, TType.TLinear, (delayMs : Float)
        );
    }

    public function close(delayMs: Int = 1200): Void {
        this.locked = true;
        this.lockFactor = 1.0;
        this.tw.create_(
            function(): Dynamic { return this.fxLockFactor; },
            function(value: Dynamic): Void { this.fxLockFactor = cast(value, Float); },
            null, this.lockFactor, TType.TElasticEnd, (delayMs : Float)
        );
        var audioRecv = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        audioRecv.playEventAt((cast loader.loadCache("sfx/inter/door_fence_close.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 0.75, null, null);
    }

    public override function minimapTracking(): Void {
        super.minimapTracking();
        HUD.ME.minimap.track(this, 16744448, "minimapExitVisited", null, null, null, null, null);
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        if (this.grid != null) {
            this.grid.set_visible(!this.isOutOfGame && this.visible);
        }
        if (this.gadd != null) {
            this.gadd.visible = !this.isOutOfGame && this.visible;
        }
    }

    public function onBossSelectorUIClose(): Void {
        this.isCustomBossRushUIOpen = false;
        var viewport: Viewport = this._level.viewport;
        viewport.tw.create_(
            function(): Dynamic { return viewport.zoom; },
            function(value: Dynamic): Void { viewport.set_zoom(cast(value, Float)); },
            null, 1.0, null, 500.0
        ).update(viewport.updateSizes);
        this._level.viewport.closeFocus();
        this._level.viewport.track(this._level.game.hero, null);
        this._level.game.hud.show(null);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.door.BossRushDoor.__eclids;
    }
}
