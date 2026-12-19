// This file has been completely decompiled.
package cine;

import cine.HeroDeathBase;
import libs.Process;
import libs.data.GetText;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import ui.GameOver;
import libs.Cooldown;
import pr.ts.DlcPTitleScreenBg;
import libs.Cooldown.CdInst;
class HeroDeathDLCP extends HeroDeathBase {
    public var wrapper: h2d.Object<Dynamic>;
    public var titleMask: h2d.Bitmap;
    public var titleScreenBg: DlcPTitleScreenBg;

    public function new(e: en.Hero, lostBody: Bool) {
        super(e, lostBody);
        super.createRootInLayers(Main.ME.root, Const.ROOT_DP_MAIN);
        this.wrapper = new h2d.Object<Dynamic>(this.root);
        this.titleMask = new h2d.Bitmap(h2d.Tile.fromColor(0, 1, 1, null, null), this.root);
        this.wrapper.alpha = 0.0;
        this.titleMask.alpha = 0.0;
        super.sendDeathStats();
        for (e1 in this.hero._level.entities) {
            e1.hideUI();
        }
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
        var _tween: Tween = arg0Tw.create_(var4, var6, cast 0, 1.0, null, 500.0);
    }, 0, null);
            this.cm.__add(function(): Void {

    
        }, 1500, null);
            this.cm.__add(function(): Void {
        this.titleScreenBg = new DlcPTitleScreenBg(this.wrapper, Assets.lib.get("atlas/titleScreen.atlas"), true);
    }, 0, null);
            this.cm.__add(function() {
        var var4: (Void -> Float);
        var var6: ((Float) -> Void);
        var arg0Tw: Tweenie = this.tw;
        var var3: (Void -> Dynamic) = () -> this.wrapper.alpha;
        if (var3 == null) {
            var4 = null;
        } else {
            var4 = () -> cast(var3(), Float);
        }
        var var5: ((Dynamic) -> Void) = (_setV) -> this.wrapper.alpha = cast(_setV, Float);
        var6 = var5;
        var _tween: Tween = arg0Tw.create_(var4, var6, cast 0, 1.0, null, 1300.0);
    }, 0, null);
            this.cm.__add(function() {
        var var4: (Void -> Float);
        var var6: ((Float) -> Void);
        var arg0Tw: Tweenie = this.tw;
        var var3: (Void -> Dynamic) = () -> this.titleMask.alpha;
        if (var3 == null) {
            var4 = null;
        } else {
            var4 = () -> cast(var3(), Float);
        }
        var var5: ((Dynamic) -> Void) = (_setV) -> this.titleMask.alpha = cast(_setV, Float);
        var6 = var5;
        var _tween: Tween = arg0Tw.create_(var4, var6, cast 0, 0.5, null, 1300.0);
    }, 0, null);
            this.cm.__add(function(): Void {

    
        }, 500, null);
            this.cm.__add(function(): Void {
        this.gameOverTitle();
    }, 0, null);
        } else {
            this.cm.__add(function(): Void {
        this.corpse.startLethalFall();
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
        var _tween: Tween = arg0Tw.create_(var4, var6, cast 0, 1.0, null, 500.0);
    }, 0, null);
            this.cm.__add(function(): Void {

    
        }, 1500, null);
            this.cm.__add(function(): Void {
        this.titleScreenBg = new DlcPTitleScreenBg(this.wrapper, Assets.lib.get("atlas/titleScreen.atlas"), true);
    }, 0, null);
            this.cm.__add(function() {
        var var4: (Void -> Float);
        var var6: ((Float) -> Void);
        var arg0Tw: Tweenie = this.tw;
        var var3: (Void -> Dynamic) = () -> this.wrapper.alpha;
        if (var3 == null) {
            var4 = null;
        } else {
            var4 = () -> cast(var3(), Float);
        }
        var var5: ((Dynamic) -> Void) = (_setV) -> this.wrapper.alpha = cast(_setV, Float);
        var6 = var5;
        var _tween: Tween = arg0Tw.create_(var4, var6, cast 0, 1.0, null, 1300.0);
    }, 0, null);
            this.cm.__add(function() {
        var var4: (Void -> Float);
        var var6: ((Float) -> Void);
        var arg0Tw: Tweenie = this.tw;
        var var3: (Void -> Dynamic) = () -> this.titleMask.alpha;
        if (var3 == null) {
            var4 = null;
        } else {
            var4 = () -> cast(var3(), Float);
        }
        var var5: ((Dynamic) -> Void) = (_setV) -> this.titleMask.alpha = cast(_setV, Float);
        var6 = var5;
        var _tween: Tween = arg0Tw.create_(var4, var6, cast 0, 0.4, null, 1300.0);
    }, 0, null);
            this.cm.__add(function(): Void {
        this.cm.__addParallel(() -> this.gameOverTitle(), 1200, null);
    }, 0, null);
            this.cm.__add(function(): Void {

    
        }, 0, "corpseStabilized");
            this.cm.__add(function(): Void {
        this.delayer.cancelById("inCaseOfLongFall");
    }, 0, null);
        }
        this.cm.__add(function(): Void {

    
        }, 1000, null);
        this.cm.__add(function(): Void {
        this.titleScreenBg.doBatWave();
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 2000, null);
        this.cm.__add(function() {
        var var4: (Void -> Float);
        var var6: ((Float) -> Void);
        var arg0Tw: Tweenie = this.tw;
        var var3: (Void -> Dynamic) = () -> this.titleMask.alpha;
        if (var3 == null) {
            var4 = null;
        } else {
            var4 = () -> cast(var3(), Float);
        }
        var var5: ((Dynamic) -> Void) = (_setV) -> this.titleMask.alpha = cast(_setV, Float);
        var6 = var5;
        var _tween: Tween = arg0Tw.create_(var4, var6, 0.4, 1.0, null, cast 1000);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 2000, null);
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

    public override function onResize(): Void {
        super.onResize();
        if (this.titleScreenBg != null) {
            this.titleScreenBg.onResize();
        }
    }

    public override function gameOverTitle(): Void {
        if (!ui.Console.ME.flags.exists(ui.Console.HIDE_UI)) {
            var hero2: en.Hero = this.hero;
            var t: String;
            if (hero2._level.game.data.heroInfection >= hero2.getInfectionMax()) {
                t = GetText.inlineL113(Lang.t, "Mort par infection", null);
            } else {
                var hero3: en.Hero;
                hero3 = this.hero;
                if (hero3.affects[32].length <= 0 && !hero3.hasWeaponEquipped("EvilSword") && !hero3.hasWeaponEquippedInBackpack("EvilSword") || this.hero.inventory.hasItem("ASP_Damned")) {
                    if (this.hero.inventory.hasEquipedAffix("QuadDamage")) {
                        t = GetText.inlineL113(Lang.t, "Corps détruit (dégâts x4)", null);
                    } else {
                        if (!this.hero.inventory.hasEquipedAffix("DoubleDamage") && !this.hero.inventory.hasEquipedAffix("DoubleDamage")) {
                            t = GetText.inlineL113(Lang.t, "Corps détruit", null);
                        } else {
                            t = GetText.inlineL113(Lang.t, "Corps détruit (dégâts x2)", null);
                        }
                    }
                } else {
                    t = GetText.inlineL113(Lang.t, "Mort par malédiction", null);
                }
            }
            this.gameOver = new GameOver(t, true, { chars: "latin", font: "avril" });
        }
    }

    public override function onDispose(): Void {
        super.onDispose();
        this.corpse.destroy();
        var mask2: h2d.Bitmap = this.mask;
        if (mask2 != null && mask2.parent != null) {
            mask2.parent.removeChild(mask2);
        }
        var titleMask2: h2d.Bitmap = this.titleMask;
        if (titleMask2 != null && titleMask2.parent != null) {
            titleMask2.parent.removeChild(titleMask2);
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var wrapper2: h2d.Object<Dynamic> = this.wrapper;
        wrapper2.posChanged = true;
        wrapper2.x = 0.0;
        var wrapper3: h2d.Object<Dynamic> = this.wrapper;
        wrapper3.posChanged = true;
        wrapper3.y = 0.0;
        var titleMask2: h2d.Bitmap = this.titleMask;
        titleMask2.posChanged = true;
        titleMask2.x = 0.0;
        var titleMask3: h2d.Bitmap = this.titleMask;
        titleMask3.posChanged = true;
        titleMask3.y = 0.0;
        if (this.titleScreenBg != null) {
            var wrapper4: h2d.Object<Dynamic> = this.wrapper;
            var var39: Int;
            if (Process.CUSTOM_STAGE_WIDTH > 0) {
                var39 = Process.CUSTOM_STAGE_WIDTH;
            } else {
                var39 = hxd.Window.getInstance().get_width();
            }
            var titleScreenBgBg: HSprite = this.titleScreenBg.bg;
            var var20: h2d.col.IPoint;
            if (!titleScreenBgBg.destroyed && titleScreenBgBg.lib != null && titleScreenBgBg.groupName != null && titleScreenBgBg.frameData != null) {
                var frameData2: FrameData;
                frameData2 = titleScreenBgBg.frameData;
                titleScreenBgBg.rawTile.setPosition(frameData2.x, frameData2.y);
                titleScreenBgBg.rawTile.setSize(frameData2.wid, frameData2.hei);
                var realX2: Float;
                realX2 = frameData2.realX;
                var realY2: Float;
                realY2 = frameData2.realY;
                var realWid2: Float;
                realWid2 = frameData2.realWid;
                var realHei2: Float;
                realHei2 = frameData2.realHei;
                var20 = new h2d.col.IPoint();
                if (!titleScreenBgBg.pivot.isUndefined && !titleScreenBgBg.pivot.usingFactor) {
                    var20.x = -Std.int(titleScreenBgBg.pivot.coordX + realX2);
                    var20.y = -Std.int(titleScreenBgBg.pivot.coordY + realY2);
                } else {
                    if (!titleScreenBgBg.pivot.isUndefined && titleScreenBgBg.pivot.usingFactor) {
                        var20.x = -Std.int(realWid2 * titleScreenBgBg.pivot.centerFactorX + realX2);
                        var20.y = -Std.int(realHei2 * titleScreenBgBg.pivot.centerFactorY + realY2);
                    }
                }
            } else {
                var rawTileWidth: Float;
                rawTileWidth = titleScreenBgBg.rawTile.width;
                var rawTileHeight: Float;
                rawTileHeight = titleScreenBgBg.rawTile.height;
                var20 = new h2d.col.IPoint();
                if (!titleScreenBgBg.pivot.isUndefined && !titleScreenBgBg.pivot.usingFactor) {
                    var20.x = -Std.int(titleScreenBgBg.pivot.coordX);
                    var20.y = -Std.int(titleScreenBgBg.pivot.coordY);
                } else {
                    if (!titleScreenBgBg.pivot.isUndefined && titleScreenBgBg.pivot.usingFactor) {
                        var20.x = -Std.int(rawTileWidth * titleScreenBgBg.pivot.centerFactorX);
                        var20.y = -Std.int(rawTileHeight * titleScreenBgBg.pivot.centerFactorY);
                    }
                }
            }
            titleScreenBgBg.rawTile.dx = var20.x;
            titleScreenBgBg.rawTile.dy = var20.y;
            wrapper4.posChanged = true;
            wrapper4.scaleX = var39 / titleScreenBgBg.rawTile.width;
            var wrapper5: h2d.Object<Dynamic> = this.wrapper;
            var var121: Int;
            if (Process.CUSTOM_STAGE_HEIGHT > 0) {
                var121 = Process.CUSTOM_STAGE_HEIGHT;
            } else {
                var121 = hxd.Window.getInstance().get_height();
            }
            var titleScreenBgBg2: HSprite = this.titleScreenBg.bg;
            var var144: h2d.col.IPoint;
            if (!titleScreenBgBg2.destroyed && titleScreenBgBg2.lib != null && titleScreenBgBg2.groupName != null && titleScreenBgBg2.frameData != null) {
                var frameData3: FrameData;
                frameData3 = titleScreenBgBg2.frameData;
                titleScreenBgBg2.rawTile.setPosition(frameData3.x, frameData3.y);
                titleScreenBgBg2.rawTile.setSize(frameData3.wid, frameData3.hei);
                var realX3: Float;
                realX3 = frameData3.realX;
                var realY3: Float;
                realY3 = frameData3.realY;
                var realWid3: Float;
                realWid3 = frameData3.realWid;
                var realHei3: Float;
                realHei3 = frameData3.realHei;
                var144 = new h2d.col.IPoint();
                if (!titleScreenBgBg2.pivot.isUndefined && !titleScreenBgBg2.pivot.usingFactor) {
                    var144.x = -Std.int(titleScreenBgBg2.pivot.coordX + realX3);
                    var144.y = -Std.int(titleScreenBgBg2.pivot.coordY + realY3);
                } else {
                    if (!titleScreenBgBg2.pivot.isUndefined && titleScreenBgBg2.pivot.usingFactor) {
                        var144.x = -Std.int(realWid3 * titleScreenBgBg2.pivot.centerFactorX + realX3);
                        var144.y = -Std.int(realHei3 * titleScreenBgBg2.pivot.centerFactorY + realY3);
                    }
                }
            } else {
                var rawTileWidth2: Float;
                rawTileWidth2 = titleScreenBgBg2.rawTile.width;
                var rawTileHeight2: Float;
                rawTileHeight2 = titleScreenBgBg2.rawTile.height;
                var144 = new h2d.col.IPoint();
                if (!titleScreenBgBg2.pivot.isUndefined && !titleScreenBgBg2.pivot.usingFactor) {
                    var144.x = -Std.int(titleScreenBgBg2.pivot.coordX);
                    var144.y = -Std.int(titleScreenBgBg2.pivot.coordY);
                } else {
                    if (!titleScreenBgBg2.pivot.isUndefined && titleScreenBgBg2.pivot.usingFactor) {
                        var144.x = -Std.int(rawTileWidth2 * titleScreenBgBg2.pivot.centerFactorX);
                        var144.y = -Std.int(rawTileHeight2 * titleScreenBgBg2.pivot.centerFactorY);
                    }
                }
            }
            titleScreenBgBg2.rawTile.dx = var144.x;
            titleScreenBgBg2.rawTile.dy = var144.y;
            wrapper5.posChanged = true;
            wrapper5.scaleY = var121 / titleScreenBgBg2.rawTile.height;
            var titleMaskTile: h2d.Tile = this.titleMask.tile;
            var var223: Int;
            if (Process.CUSTOM_STAGE_WIDTH > 0) {
                var223 = Process.CUSTOM_STAGE_WIDTH;
            } else {
                var223 = hxd.Window.getInstance().get_width();
            }
            var var225: Float = var223;
            var var226: Int = Std.int(var225);
            var var231: Int;
            if (Process.CUSTOM_STAGE_HEIGHT > 0) {
                var231 = Process.CUSTOM_STAGE_HEIGHT;
            } else {
                var231 = hxd.Window.getInstance().get_height();
            }
            titleMaskTile.setSize(var226, Std.int(var231));
            this.titleScreenBg.updateTitleScreen();
        }
    }








}
