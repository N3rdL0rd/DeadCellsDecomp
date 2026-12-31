// This file has been completely decompiled.
package en.inter;

import ui.LightTip;
import libs.Rand;
import libs.data.GetText;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;

class Mirror extends en.Interactive {
    public static var __eclids: Array<Int> = [32675, 47977, 38538];

    public var root: h2d.Object;
    public var alphaMap: h3d.shader.AlphaMap;
    public var alphaMapSU: Float;
    public var alphaMapSV: Float;
    public var alphaMapDU: Float;
    public var alphaMapDV: Float;
    public var floatingY: Float;
    public var varDX: Float;
    public var varDY: Float;
    public var mirrorOff: HSprite;
    public var libMonsters: SpriteLib;
    @:s public var mobId: String;
    public var mobSprite: HSprite;
    public var fdAlpha: FrameData;
    public var fdSprite: FrameData;

    public function new(level_: pr.Level, x: Int, y: Int) {
        super(level_, x, y);
        this.hei = 120.0;
    }

    public override function initGfx(): Void {
        var __dcNp: Null<h2d.Object> = null;
        var __dcNs: Null<Bool> = null;
        super.initGfx();
        this.libMonsters = Assets.lib.get("atlas/monsters.atlas");
        var assetsGameElements: SpriteLib = Assets.gameElements;
        var dpRoomBack: Int = Const.DP_ROOM_BACK;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(assetsGameElements, "miroir", 0.5, cast 1, dpRoomBack, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/gameElements_n.png", hxd.res.Image) : hxd.res.Image)));
        var centerFactorX: Null<Float> = 0.5;
        var centerFactorY: Null<Float> = cast 1;
        if (centerFactorY == null) {
            centerFactorY = 0.0;
        }
        if (centerFactorX == null) {
            centerFactorX = 0.0;
        }
        var hSprite: HSprite = new HSprite(Assets.gameElements, "miroir_off", 0, null);
        if (__dcNp != null) {
            __dcNp.addChild(hSprite);
        }
        var pivot: SpritePivot = hSprite.pivot;
        pivot.centerFactorX = cast(centerFactorX, Float);
        pivot.centerFactorY = cast(centerFactorY, Float);
        pivot.usingFactor = true;
        pivot.isUndefined = false;
        if (__dcNs != null) {
            hSprite.smooth = __dcNs;
        }
        this.mirrorOff = hSprite;
        this._level.scroller.addChildAt(this.mirrorOff, this.curLayer - 1);
        this.root = new h2d.Object(null);
        this._level.scroller.addChildAt(this.root, this.curLayer - 1);
        if (this.mobId != null) {
            this.showMob(true);
        }
    }

    public function showMob(instant: Bool = false): Void {
        this.root.removeChildren();
        try {
            var centerFactorX: Null<Float> = 0.5;
            var centerFactorY: Null<Float> = 0.5;
            if (centerFactorY == null) {
                centerFactorY = 0.0;
            }
            if (centerFactorX == null) {
                centerFactorX = 0.0;
            }
            var hSprite: HSprite = new HSprite(this.libMonsters, this.mobId, 0);
            if (null != null) {
                null.addChild(hSprite);
            }
            var pivot: SpritePivot = hSprite.pivot;
            pivot.centerFactorX = cast(centerFactorX, Float);
            pivot.centerFactorY = cast(centerFactorY, Float);
            pivot.usingFactor = true;
            pivot.isUndefined = false;
            if (null != null) {
                hSprite.smooth = null;
            }
            this.mobSprite = hSprite;
        } catch (var5:Dynamic) {
        }
        if (this.mobSprite != null) {
            var get4: LibGroup = Assets.gameElements.groups.get("miroir_a");
            var frame: FrameData = (get4 == null ? null : get4.frames[0]);
            this.fdAlpha = frame;
            this.fdSprite = this.mobSprite.frameData;
            var assetsGameElements: SpriteLib = Assets.gameElements;
            if (assetsGameElements.pages.length > 1) {
                throw "Cannot access tile when there is multiple pages";
            }
            this.alphaMap = new h3d.shader.AlphaMap(assetsGameElements.pages[0].innerTex);
            (cast this.mobSprite.addShader(this.alphaMap) : h3d.shader.AlphaMap);
            var mobSpriteColor: h3d.Vector = this.mobSprite.color;
            var value: Null<Float> = 1.0;
            if (value == null) {
                value = 1.0;
            }
            var n: Int = Std.int(cast(value, Float) * 255.0) << 24 | 8702694;
            mobSpriteColor.x = (n >> 16 & 255) / 255.0;
            mobSpriteColor.y = (n >> 8 & 255) / 255.0;
            mobSpriteColor.z = (n & 255) / 255.0;
            mobSpriteColor.w = (n >>> 24) / 255.0;
            if (instant) {
                this.mobSprite.alpha = 1.0;
            } else {
                var tw2: Tweenie;
                tw2 = this.tw;

                var _tween: Tween;
                _tween = Tweenie.inlineL357(tw2, function(): Dynamic { return this.mobSprite.alpha; }, function(_setV: Dynamic): Void { this.mobSprite.alpha = cast(_setV, Float); }, cast 0, 1.0, cast 1000);
                _tween.onEnd = function() {
        var cd2: tool.Cooldown;
        var cd3: tool.Cooldown;
        var get2: tool.Cooldown.ToolCdInst;
        var frames: Float;
        var value2: Float;
        var gameHero: en.Hero = this._level.game.hero;
        var inlineL113: String = GetText.inlineL113(Lang.t, "C'est comme si je devais encore faire quelque chose avec cette créature...", null);
        if (gameHero.life > 0 && !gameHero.destroyed) {
            gameHero.say(inlineL113, null, null, null);
            if (gameHero.lastSay != null) {
                cd2 = gameHero.cd;
                cd3 = gameHero.cd;
                get2 = gameHero.cd.fastCheck.get(226492416);
                if (get2 == null) {
                    frames = 0.0;
                } else {
                    frames = get2.frames;
                }
                cd2._setF(226492416, frames / gameHero.cd.baseFps * 0.7 * cd3.baseFps, false);
                gameHero.lastSay.hideBg();
                gameHero.lastSay.tf.set_textColor(16777215);
            }
        }
    };
            }
            this.root.addChild(this.mobSprite);
            var libMonsters2: SpriteLib = this.libMonsters;
            if (libMonsters2.pages.length > 1) {
                throw "Cannot access tile when there is multiple pages";
            }
            var assetsGameElements2: SpriteLib = Assets.gameElements;
            if (assetsGameElements2.pages.length > 1) {
                throw "Cannot access tile when there is multiple pages";
            }
            this.alphaMapSU = libMonsters2.pages[0].width / assetsGameElements2.pages[0].width;
            var libMonsters3: SpriteLib = this.libMonsters;
            if (libMonsters3.pages.length > 1) {
                throw "Cannot access tile when there is multiple pages";
            }
            var assetsGameElements3: SpriteLib = Assets.gameElements;
            if (assetsGameElements3.pages.length > 1) {
                throw "Cannot access tile when there is multiple pages";
            }
            this.alphaMapSV = libMonsters3.pages[0].height / assetsGameElements3.pages[0].height;
            var assetsGameElements4: SpriteLib = Assets.gameElements;
            if (assetsGameElements4.pages.length > 1) {
                throw "Cannot access tile when there is multiple pages";
            }
            var assetsGameElements5: SpriteLib = Assets.gameElements;
            if (assetsGameElements5.pages.length > 1) {
                throw "Cannot access tile when there is multiple pages";
            }
            var value3: Float = assetsGameElements4.pages[0].height / assetsGameElements5.pages[0].width;
            var gameElementScaleOffsetX: Int = Std.int((value3 > 0.0 ? value3 + 0.5 : (value3 < 0.0 ? value3 - 0.5 : 0.0)));
            var assetsGameElements6: SpriteLib = Assets.gameElements;
            if (assetsGameElements6.pages.length > 1) {
                throw "Cannot access tile when there is multiple pages";
            }
            var assetsGameElements7: SpriteLib = Assets.gameElements;
            if (assetsGameElements7.pages.length > 1) {
                throw "Cannot access tile when there is multiple pages";
            }
            var value4: Float = assetsGameElements6.pages[0].width / assetsGameElements7.pages[0].height;
            var gameElementScaleOffsetY: Int = Std.int((value4 > 0.0 ? value4 + 0.5 : (value4 < 0.0 ? value4 - 0.5 : 0.0)));
            var libMonsters4: SpriteLib = this.libMonsters;
            if (libMonsters4.pages.length > 1) {
                throw "Cannot access tile when there is multiple pages";
            }
            var mobSpriteOffsetX: Float = this.fdSprite.x / libMonsters4.pages[0].width;
            var libMonsters5: SpriteLib = this.libMonsters;
            if (libMonsters5.pages.length > 1) {
                throw "Cannot access tile when there is multiple pages";
            }
            var mobSpriteOffsetY: Float = this.fdSprite.y / libMonsters5.pages[0].height;
            var assetsGameElements8: SpriteLib = Assets.gameElements;
            if (assetsGameElements8.pages.length > 1) {
                throw "Cannot access tile when there is multiple pages";
            }
            var mirrorAlphaMaskOffsetX: Float = (this.fdAlpha.wid - this.fdSprite.wid) / (assetsGameElements8.pages[0].width * gameElementScaleOffsetX);
            var assetsGameElements9: SpriteLib = Assets.gameElements;
            if (assetsGameElements9.pages.length > 1) {
                throw "Cannot access tile when there is multiple pages";
            }
            var mirrorAlphaMaskOffsetY: Float = (this.fdAlpha.hei - this.fdSprite.hei) / (assetsGameElements9.pages[0].height * gameElementScaleOffsetY);
            var assetsGameElements10: SpriteLib = Assets.gameElements;
            if (assetsGameElements10.pages.length > 1) {
                throw "Cannot access tile when there is multiple pages";
            }
            this.alphaMapDU = this.fdAlpha.x / assetsGameElements10.pages[0].width - (mobSpriteOffsetX - mirrorAlphaMaskOffsetX) * this.alphaMapSU;
            var assetsGameElements11: SpriteLib = Assets.gameElements;
            if (assetsGameElements11.pages.length > 1) {
                throw "Cannot access tile when there is multiple pages";
            }
            this.alphaMapDV = this.fdAlpha.y / assetsGameElements11.pages[0].height - (mobSpriteOffsetY - mirrorAlphaMaskOffsetY) * this.alphaMapSV;
            this.varDX = 0.0;
            this.varDY = 0.0;
            this.floatingY = 0.0;
        }
    }

    public override function onFocus(): Void {
        super.onFocus();
        var t: LightTip = super.createLightTip(null);
        t.addActivate(GetText.inlineL113(Lang.t, "Utiliser", null), null, null);
    }

    public override function onActivate(by: en.Hero, longPress: Bool): Void {
        super.onActivate(by, longPress);
        var mobs: Array<String> = this._level.game.user.listLootableMonstersOnDifficulty((this._level == null ? null : this._level.game.user).br_numActivated(), by.blueprints);
        var rseed: Rand = new Rand(this._level.game.user.userId);
        this.mobId = rseed.arrayPick((cast mobs : Array<Dynamic>));
        if (this.mobId != null) {
            this.showMob();
        } else {
            var inlineL113: String = GetText.inlineL113(Lang.t, "On dirait que ce miroir n'a plus rien à me montrer...", null);
            if (by.life > 0 && !by.destroyed) {
                by.say(inlineL113, null, null, null);
                if (by.lastSay != null) {
                    var byCd: tool.Cooldown = by.cd;
                    var byCd2: tool.Cooldown = by.cd;
                    var get2: tool.Cooldown.ToolCdInst = by.cd.fastCheck.get(226492416);
                    var frames: Float = (get2 == null ? 0.0 : get2.frames);
                    byCd._setF(226492416, frames / by.cd.baseFps * 0.7 * byCd2.baseFps, false);
                    by.lastSay.hideBg();
                    by.lastSay.tf.set_textColor(16777215);
                }
            }
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var mirrorOff: HSprite = this.mirrorOff;
        mirrorOff.x = (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0);
        mirrorOff.y = (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0);
        if (this.mobSprite != null) {
            this.floatingY = Math.cos(Std.int(pr.Game.ME.ftime) / 60.0) * 3.0;
            this.varDX = ((this.cx + this.xr) * 24.0 - this._level.viewport.x) / 20.0;
            this.varDY = ((this.cy + this.yr) * 24.0 - this.hei * 0.5 - this._level.viewport.y) / 20.0;
            var mobSprite: HSprite = this.mobSprite;
            mobSprite.x = -this.varDX;
            mobSprite.y = -this.varDY - this.floatingY;
            var assetsGameElements: SpriteLib = Assets.gameElements;
            if (assetsGameElements.pages.length > 1) {
                throw "Cannot access tile when there is multiple pages";
            }
            this.varDX /= assetsGameElements.pages[0].width;
            this.varDY += this.floatingY;
            var assetsGameElements2: SpriteLib = Assets.gameElements;
            if (assetsGameElements2.pages.length > 1) {
                throw "Cannot access tile when there is multiple pages";
            }
            this.varDY /= assetsGameElements2.pages[0].height;
            var alphaMapUvDelta__: h3d.Vector = this.alphaMap.uvDelta;
            alphaMapUvDelta__.x = this.alphaMapDU - this.varDX;
            alphaMapUvDelta__.y = this.alphaMapDV - this.varDY;
            alphaMapUvDelta__.z = 0.0;
            alphaMapUvDelta__.w = 1.0;
            var alphaMapUvScale__: h3d.Vector = this.alphaMap.uvScale;
            alphaMapUvScale__.x = this.alphaMapSU;
            alphaMapUvScale__.y = this.alphaMapSV;
            alphaMapUvScale__.z = 0.0;
            alphaMapUvScale__.w = 1.0;
            var root: h2d.Object = this.root;
            root.x = (this.cx + this.xr) * 24.0;
            root.y = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.Mirror.__eclids;
    }
}
