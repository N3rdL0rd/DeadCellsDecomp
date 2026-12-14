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
import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import ui.sel.BossSelector;

class BossRushDoor extends en.Interactive {
    public static var __eclids: Array<Int> = [64105, 47977, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.door.BossRushDoor);

    public var glowSprite: HSprite;
    public var gadd: HSpriteBE;
    public var glowColor: Int;
    public var bossRushType: String;
    public var typeIdx: Int;
    public var locked: Bool;
    public var lockFactor: Float;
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
        var var15: String;
        var spriteName: String;
        super.initGfx();
        var layer: Int = Const.DP_ROOM_WALLS;
        if (Main.ME.options.backgroundDarkenerShow && Main.ME.options.backgroundDarkenerAlpha > 0.0) {
            layer = Const.DP_ROOM_BACK;
        }
        this.fxLockFactor = this.lockFactor;
        var bossRushType2: String = this.bossRushType;
        switch (bossRushType2) {
            case "custom":
                var15 = "bossRushDoorCustom";
                spriteName = "bossRushDoorCustom";
            case "longHard":
                var15 = "bossRushDoorLongHard";
                spriteName = "bossRushDoorLongHard";
            case "longSimple":
                var15 = "bossRushDoorLongSimple";
                spriteName = "bossRushDoorLongSimple";
            case "shortHard":
                var15 = "bossRushDoorShortHard";
                spriteName = "bossRushDoorShortHard";
            case "shortSimple":
                var15 = "bossRushDoorShortSimple";
                spriteName = "bossRushDoorShortSimple";
            default:
                var15 = "smallDoorMetaBack";
                spriteName = "smallDoorMetaBack";
        }
        super.initSprite(this._level.slib, var15, 0.5, cast 1, layer, true, 0.85, this._level.norm);
        this.spr.blendMode = h2d.BlendMode.None;
        this._level.lDisp.applyLayerConf(this.spr, "MainBackWalls");
        var glowSpriteName: String = spriteName + "_glow";
        var slib2: SpriteLib = this._level.slib;
        if (glowSpriteName != null && 0 >= 0 && slib2.groups.exists(glowSpriteName) && (slib2.groups.get(glowSpriteName) : LibGroup).frames.length > 0) {
            var var107: Null<Int> = 0;
            var var109: Null<Float> = 0.5;
            var var111: Null<Float> = cast 1;
            var spr2: h2d.Object<Dynamic> = this.spr;
            if (var111 == null) {
                var111 = 0.0;
            }
            if (var109 == null) {
                var109 = 0.0;
            }
            if (var107 == null) {
                var107 = 0;
            }
            var hSprite: HSprite = new HSprite(this._level.slib, glowSpriteName, var107, null);
            if (spr2 != null) {
                spr2.addChild(hSprite);
            }
            var pivot2: SpritePivot = hSprite.pivot;
            pivot2.centerFactorX = cast(var109, Float);
            pivot2.centerFactorY = cast(var111, Float);
            pivot2.usingFactor = true;
            pivot2.isUndefined = false;
            if (null != null) {
                hSprite.smooth = null;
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
        var var153: Null<Int> = 0;
        var var155: Null<Float> = 0.5;
        var var157: Null<Float> = 1.0;
        if (var157 == null) {
            var157 = 0.0;
        }
        if (var155 == null) {
            var155 = 0.0;
        }
        if (var153 == null) {
            var153 = 0;
        }
        if (lDispSbAddProps.tile.isDisposed() && assetsFx.pages.length == 1) {
            lDispSbAddProps.tile.setTexture(assetsFx.pages[0].innerTex);
        }
        var hSpriteBE: HSpriteBE = new HSpriteBE(lDispSbAddProps, assetsFx, "exitDoorLight", var153);
        var pivot3: SpritePivot = hSpriteBE.pivot;
        pivot3.centerFactorX = cast(var155, Float);
        pivot3.centerFactorY = cast(var157, Float);
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        hSpriteBE.updateTile();
        this.gadd = hSpriteBE;
        var gadd2: HSpriteBE = this.gadd;
        gadd2.x = (this.cx + this.xr) * 24.0;
        gadd2.y = (this.cy + this.yr) * 24.0;
        var gadd3: HSpriteBE = this.gadd;
        var glowColor2: Int = this.glowColor;
        var var189: Float = 16777215 >>> 16;
        var var58: Float = var189 + ((glowColor2 >>> 16) - var189) * 1.0;
        gadd3.r = Std.int((var58 > 0.0 ? var58 + 0.5 : (var58 < 0.0 ? var58 - 0.5 : 0.0))) / 255.0;
        var var207: Float = 16777215 >>> 8 & 255;
        var var214: Float = var207 + ((glowColor2 >>> 8 & 255) - var207) * 1.0;
        gadd3.g = Std.int((var214 > 0.0 ? var214 + 0.5 : (var214 < 0.0 ? var214 - 0.5 : 0.0))) / 255.0;
        var var226: Float = 16777215 & 255;
        var var231: Float = var226 + ((glowColor2 & 255) - var226) * 1.0;
        gadd3.b = Std.int((var231 > 0.0 ? var231 + 0.5 : (var231 < 0.0 ? var231 - 0.5 : 0.0))) / 255.0;
        this.gadd.a = 1.0;
        var var243: Null<Float> = 0.5;
        var var65: Null<Float> = cast 1;
        if (var65 == null) {
            var65 = 0.0;
        }
        if (var243 == null) {
            var243 = 0.0;
        }
        var hSprite2: HSprite = new HSprite(Assets.common, "exitGrid", 0, null);
        if (null != null) {
            null.addChild(hSprite2);
        }
        var pivot4: SpritePivot = hSprite2.pivot;
        pivot4.centerFactorX = cast(var243, Float);
        pivot4.centerFactorY = cast(var65, Float);
        pivot4.usingFactor = true;
        pivot4.isUndefined = false;
        if (null != null) {
            hSprite2.smooth = null;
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
            var glowSprite2: HSprite = this.glowSprite;
            if (glowSprite2 != null && glowSprite2.parent != null) {
                glowSprite2.parent.removeChild(glowSprite2);
            }
        }
        if (this.grid != null) {
            var grid2: HSprite = this.grid;
            if (grid2 != null && grid2.parent != null) {
                grid2.parent.removeChild(grid2);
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
            var grid2: HSprite = this.grid;
            if (grid2 != null && grid2.parent != null) {
                grid2.parent.removeChild(grid2);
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
        var f: Int;
        super.postUpdate();
        if (this.grid != null) {
            var grid2: HSprite = this.grid;
            grid2.posChanged = true;
            grid2.x = this.spr.x;
            grid2.posChanged = true;
            grid2.y = this.spr.y;
            var l: Int = this.grid.group.anim.length;
            var var9: Int = Math.round(l * (1.0 - this.fxLockFactor));
            var var12: Int = l - 1;
            if (var9 < 0) {
                f = 0;
            } else {
                if (var12 < var9) {
                    f = var12;
                } else {
                    f = var9;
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
        var viewport2: Viewport;
        var tw2: Tweenie;
        var var13: (Void -> Float);
        var var15: ((Float) -> Void);
        var var83: (Void -> Float);
        var var85: ((Float) -> Void);
        var var94: (Void -> Float);
        var var96: ((Float) -> Void);
        var var128: CdInst;
        super.onActivate(by, longPress);
        if (this.locked) {
            this.launchClosedDoorCine(by);
            return;
        }
        if (this.isCustomBossRushUIOpen) {
            return;
        }
        if (this.bossRushType == "custom") {
            viewport2 = this._level.viewport;
            tw2 = viewport2.tw;
            var var12: (Void -> Dynamic) = () -> viewport2.zoom;
            if (var12 == null) {
                var13 = null;
            } else {
                var13 = () -> cast(var12(), Float);
            }
        } else {
            Audio.ME.stopMusic(cast 1);
            (new UseBRDoor(by, this, __anon_25113)).onDisposeCb = function() {
        Main.ME.writeSave();
        var length: tool.bossRush.BossRushModeLength = tool.bossRush.BossRushModeLength.Short;
        var difficulty: tool.bossRush.BossRushModeDifficulty = tool.bossRush.BossRushModeDifficulty.Simple;
        var arg0BossRushType: String = this.bossRushType;
        switch (arg0BossRushType) {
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
            return;
        }
        var var14: ((Dynamic) -> Void) = (var1) -> viewport2.set_zoom(cast(var1, Float));
        var15 = var14;
        tw2.create_(var13, var15, null, 1.25, null, 250.0).update(viewport2.updateSizes);
        this._level.viewport.showFocus((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5 - 120.0);
        var viewport3: Viewport = this._level.viewport;
        var var68: Float = (this.cx + this.xr) * 24.0;
        var var80: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5 - 120.0;
        var tw3: Tweenie = viewport3.tw;
        var var82: (Void -> Dynamic) = () -> viewport3.realX;
        if (var82 == null) {
            var83 = null;
        } else {
            var83 = () -> cast(var82(), Float);
        }
        var var84: ((Dynamic) -> Void) = (var1) -> viewport3.realX = cast(var1, Float);
        var85 = var84;
        tw3.create_(var83, var85, null, var68, null, 500.0);
        var tw4: Tweenie = viewport3.tw;
        var var93: (Void -> Dynamic) = () -> viewport3.realY;
        if (var93 == null) {
            var94 = null;
        } else {
            var94 = () -> cast(var93(), Float);
        }
        var var95: ((Dynamic) -> Void) = (var1) -> viewport3.realY = cast(var1, Float);
        var96 = var95;
        tw4.create_(var94, var96, null, var80, null, 500.0);
        var cd2: Cooldown = viewport3.cd;
        var var110: Float = Math.ffloor(0.5 * viewport3.cd.baseFps * 1000.0) / 1000.0;
        var var31: CdInst = cd2._getCdObject(155189248);
        if (var31 == null || var110 >= var31.frames || !false) {
            if (var110 <= 0.0) {
                if (var31 != null) {
                    cd2.cdList.remove(var31);
                    var31.frames = 0.0;
                    var31.cb = null;
                    cd2.fastCheck.remove(var31.k);
                }
            } else {
                cd2.fastCheck.set(155189248, true);
                if (var31 != null) {
                    var31.frames = var110;
                } else {
                    cd2.cdList.push(new CdInst(155189248, var110));
                }
            }
            if (null != null) {
                if (var110 <= 0.0) {
                    (null : () -> Dynamic)();
                } else {
                    var128 = cd2._getCdObject(155189248);
                    if (var128 == null) {
                        throw 'cannot bind onComplete(${155189248}): cooldown ${155189248} isn\'t running';
                    }
                    var128.cb = null;
                }
            }
        }
        viewport3.goTo(var68, var80, true);
        this.delayer.addS(null, () -> (new BossSelector(this)).setOnCloseCallback(this.onBossSelectorUIClose), 0.25);
        this.isCustomBossRushUIOpen = true;
    }

    public function launchClosedDoorCine(by: en.Hero): Void {
        new ClassicDiscreetDoor(by, this, null);
    }

    public override function fixedUpdate(): Void {
        var var10: Float;
        var var28: Float;
        var var35: Float;
        var var48: Float;
        var var18: Bool;
        var var21: Bool;
        var var64: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var81: Bool;
        super.fixedUpdate();
        var test: Array<Dynamic> = pr.Level.inlineL41(this._level.entitiesByClass, 64105);
        if (this.locked) {
            var gameHero: en.Hero = this._level.game.hero;
            if (gameHero == null) {
                var10 = 99999.0;
            } else {
                if (gameHero == null) {
                    var28 = 99999.0;
                } else {
                    var35 = this.cx + this.xr - (gameHero.cx + gameHero.xr);
                    var48 = this.cy + this.yr - 0.020833333333333332 * this.hei - (gameHero.cy + gameHero.yr - 0.020833333333333332 * gameHero.hei);
                    var28 = var35 * var35 + var48 * var48;
                }
                var10 = Math.sqrt(var28);
            }
            var18 = var10 <= 10.0;
        } else {
            var18 = false;
        }
        if (var18) {
            var cd2: tool.Cooldown = this.cd;
            var var56: Float = 99999.0 * this.cd.baseFps;
            if (cd2.fastCheck.exists(901775360)) {
                var21 = true;
            } else {
                var64 = Math.ffloor(var56 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(901775360);
                if (get2 == null || var64 >= get2.frames || !false) {
                    if (var64 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var64;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(901775360, var64);
                            cd2.fastCheck.set(901775360, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var21 = false;
            }
            var81 = !var21;
        } else {
            var81 = false;
        }
        if (var81 && this.fxLockFactor != 1.0) {
            this.close();
        }
    }

    public function open(delayMs: Int = 600): Void {
        var var15: (Void -> Float);
        var var17: ((Float) -> Void);
        if (!this._level.game.user.userStats.bossRushData.isAvailable(this.typeIdx)) {
            return;
        }
        this.locked = false;
        this.lockFactor = 0.0;
        var tw2: Tweenie = this.tw;
        var var14: (Void -> Dynamic) = () -> this.fxLockFactor;
        if (var14 == null) {
            var15 = null;
        } else {
            var15 = () -> cast(var14(), Float);
        }
        var var16: ((Dynamic) -> Void) = (_setV) -> this.fxLockFactor = cast(_setV, Float);
        var17 = var16;
        var _tween: Tween = tw2.create_(var15, var17, null, this.lockFactor, TType.TLinear, (delayMs : Float));
    }

    public function close(delayMs: Int = 1200): Void {
        var var9: (Void -> Float);
        var var11: ((Float) -> Void);
        this.locked = true;
        this.lockFactor = 1.0;
        var tw2: Tweenie = this.tw;
        var var8: (Void -> Dynamic) = () -> this.fxLockFactor;
        if (var8 == null) {
            var9 = null;
        } else {
            var9 = () -> cast(var8(), Float);
        }
        var var10: ((Dynamic) -> Void) = (_setV) -> this.fxLockFactor = cast(_setV, Float);
        var11 = var10;
        var _tween: Tween = tw2.create_(var9, var11, null, this.lockFactor, TType.TElasticEnd, (delayMs : Float));
        var closeTw: Tween = _tween;
        this._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/inter/door_fence_close.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 0.75, null, null);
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
        var var8: (Void -> Float);
        var var10: ((Float) -> Void);
        this.isCustomBossRushUIOpen = false;
        var viewport2: Viewport = this._level.viewport;
        var tw2: Tweenie = viewport2.tw;
        var var7: (Void -> Dynamic) = () -> viewport2.zoom;
        if (var7 == null) {
            var8 = null;
        } else {
            var8 = () -> cast(var7(), Float);
        }
        var var9: ((Dynamic) -> Void) = (var1) -> viewport2.set_zoom(cast(var1, Float));
        var10 = var9;
        tw2.create_(var8, var10, null, 1.0, null, 500.0).update(viewport2.updateSizes);
        this._level.viewport.closeFocus();
        this._level.viewport.track(this._level.game.hero, null);
        this._level.game.hud.show(null);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.door.BossRushDoor.__eclids;
    }

    public override function getCLID(): Int {
        return en.inter.door.BossRushDoor.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        var out3: haxe.io.BytesBuffer;
        var b3: hl.Bytes;
        var pos3: Int;
        var out4: haxe.io.BytesBuffer;
        var b4: hl.Bytes;
        var pos4: Int;
        var out5: haxe.io.BytesBuffer;
        super.serialize(__ctx);
        var bossRushType2: String = this.bossRushType;
        if (bossRushType2 == null) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = 0;
        } else {
            var ofString2: haxe.io.Bytes = haxe.io.Bytes.ofString(bossRushType2, null);
            var var23: Int = ofString2.length + 1;
            if (var23 >= 0 && var23 < 128) {
                out3 = __ctx.out;
                if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                    (@:privateAccess out3.__expand(0));
                }
                b3 = (@:privateAccess out3.b);
                pos3 = (@:privateAccess out3.pos);
                @:privateAccess out3.pos = pos3 + 1;
                b3[pos3] = var23;
            } else {
                out4 = __ctx.out;
                if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
                    (@:privateAccess out4.__expand(0));
                }
                b4 = (@:privateAccess out4.b);
                pos4 = (@:privateAccess out4.pos);
                @:privateAccess out4.pos = pos4 + 1;
                b4[pos4] = 128;
                out5 = __ctx.out;
                if ((@:privateAccess out5.size) < (@:privateAccess out5.pos) + 4) {
                    (@:privateAccess out5.__expand(0));
                }
                (@:privateAccess out5.b).setI32((@:privateAccess out5.pos), var23);
                @:privateAccess out5.pos += 4;
            }
            (@:privateAccess __ctx.out.__add((@:privateAccess ofString2.b), 0, ofString2.length));
        }
        var typeIdx2: Int = this.typeIdx;
        if (typeIdx2 >= 0 && typeIdx2 < 128) {
            var out6: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
                (@:privateAccess out6.__expand(0));
            }
            var b5: hl.Bytes = (@:privateAccess out6.b);
            var pos5: Int = (@:privateAccess out6.pos);
            @:privateAccess out6.pos = pos5 + 1;
            b5[pos5] = typeIdx2;
        } else {
            var out7: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out7.pos) == (@:privateAccess out7.size)) {
                (@:privateAccess out7.__expand(0));
            }
            var b6: hl.Bytes = (@:privateAccess out7.b);
            var pos6: Int = (@:privateAccess out7.pos);
            @:privateAccess out7.pos = pos6 + 1;
            b6[pos6] = 128;
            var out8: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out8.size) < (@:privateAccess out8.pos) + 4) {
                (@:privateAccess out8.__expand(0));
            }
            (@:privateAccess out8.b).setI32((@:privateAccess out8.pos), typeIdx2);
            @:privateAccess out8.pos += 4;
        }
        var var88: Int = (this.locked ? 1 : 0);
        var out9: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out9.pos) == (@:privateAccess out9.size)) {
            (@:privateAccess out9.__expand(0));
        }
        var b7: hl.Bytes = (@:privateAccess out9.b);
        var pos7: Int = (@:privateAccess out9.pos);
        @:privateAccess out9.pos = pos7 + 1;
        b7[pos7] = var88;
        var lockFactor2: Float = this.lockFactor;
        var out10: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out10.size) < (@:privateAccess out10.pos) + 4) {
            (@:privateAccess out10.__expand(0));
        }
        if ((@:privateAccess out10.pos) & 3 == 0) {
            (@:privateAccess out10.b).setF32((@:privateAccess out10.pos), lockFactor2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, lockFactor2);
            ((@:privateAccess out10.b)).blit((@:privateAccess out10.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out10.pos += 4;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("bossRushType");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PString);
        schema.fieldsNames.push("typeIdx");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("locked");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("lockFactor");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.inter.door.BossRushDoor.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        var var8: String;
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var5: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var14: Int = input2.get(inPos2);
        if (var14 == 128) {
            var14 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var14 == 0) {
            var8 = null;
        } else {
            var8 = __ctx.input.getString(__ctx.inPos, var14 - 1, null);
            __ctx.inPos += var14 - 1;
        }
        this.bossRushType = var8;
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos3: Int = __ctx.inPos;
        var var29: Int = inPos3;
        __ctx.inPos = inPos3 + 1;
        var var31: Int = input3.get(inPos3);
        if (var31 == 128) {
            var31 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.typeIdx = var31;
        var input4: haxe.io.Bytes = __ctx.input;
        var inPos4: Int = __ctx.inPos;
        __ctx.inPos = inPos4 + 1;
        this.locked = input4.get(inPos4) != 0;
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.lockFactor = float;
    }

    public static function __anon_25113(): Void {
    }
}
