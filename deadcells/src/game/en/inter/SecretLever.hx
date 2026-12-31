// This file has been completely decompiled.
package en.inter;

import cine.SecretExitOpening;
import ui.LightTip;
import libs.data.GetText;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpritePivot;
import shader.Outline;

class SecretLever extends en.Interactive {
    public static var __eclids: Array<Int> = [48324, 47977, 38538];

    @:s public var portal: en.inter.Portal;
    @:s public var isUsed: Bool;
    public var runeScale: Float = 1.0;
    public var runeShake: Float = 0.0;
    public var rune: HSprite;
    public var int: Float = 0.0;

    public function new(lvl: pr.Level, x: Int, y: Int, portal: en.inter.Portal) {
        super(lvl, x, y);
        this.portal = portal;
        this.isUsed = false;
        this.activationPriority = 2.0;
        super.set_team(this._level.teamHero);
        super.disableAllPhysics();
    }

    public override function init(): Void {
        super.init();
    }

    public override function initGfx(): Void {
        var __dcNp: Null<h2d.Object> = null;
        var __dcNs: Null<Bool> = null;
        super.initGfx();
        var n: Null<Int> = 0;
        var centerFactorX: Null<Float> = 0.5;
        var centerFactorY: Null<Float> = 0.5;
        if (centerFactorY == null) {
            centerFactorY = 0.0;
        }
        if (centerFactorX == null) {
            centerFactorX = 0.0;
        }
        if (n == null) {
            n = 0;
        }
        var hSprite: HSprite = new HSprite(Assets.gameElements, "portalRune", n);
        if (__dcNp != null) {
            __dcNp.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(centerFactorX, Float);
        pivot2.centerFactorY = cast(centerFactorY, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (__dcNs != null) {
            hSprite.smooth = __dcNs;
        }
        this.rune = hSprite;
        this._level.scroller.addChildAt(this.rune, Const.DP_FOREGROUND);
        this.rune.blendMode = h2d.BlendMode.Add;
        var n2: Null<Int> = 0;
        var centerFactorX2: Null<Float> = 0.5;
        var centerFactorY2: Null<Float> = 0.5;
        if (centerFactorY2 == null) {
            centerFactorY2 = 0.0;
        }
        if (centerFactorX2 == null) {
            centerFactorX2 = 0.0;
        }
        if (n2 == null) {
            n2 = 0;
        }
        var hSprite2: HSprite = new HSprite(Assets.common, "wallSecret", n2);
        if (__dcNp != null) {
            __dcNp.addChild(hSprite2);
        }
        var pivot3: SpritePivot = hSprite2.pivot;
        pivot3.centerFactorX = cast(centerFactorX2, Float);
        pivot3.centerFactorY = cast(centerFactorY2, Float);
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        if (__dcNs != null) {
            hSprite2.smooth = __dcNs;
        }
        this.outlineDummy = hSprite2;
        this.outlineDummy.alpha = 0.0;
        var outlineDummy: HSprite = this.outlineDummy;
        outlineDummy.x = (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0);
        outlineDummy.y = (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0) + 12.0;
        this._level.scroller.addChildAt(this.outlineDummy, Const.DP_FOREGROUND);
        this.outlineColor = Main.ME.options.outlineSecretsColor;
        if (Main.ME.options.outlineSecrets) {
            this.enableOutline();
        }
    }

    public override function enableOutline(): Void {
        this.disableOutline();
        var outlineDummy: HSprite = this.outlineDummy;
        var iPoint: h2d.col.IPoint;
        if (!outlineDummy.destroyed && outlineDummy.lib != null && outlineDummy.groupName != null && outlineDummy.frameData != null) {
            var frameData: FrameData = outlineDummy.frameData;
            outlineDummy.rawTile.setPosition(frameData.x, frameData.y);
            outlineDummy.rawTile.setSize(frameData.wid, frameData.hei);
            var realX2: Float = frameData.realX;
            var realY2: Float = frameData.realY;
            var realWid: Float = frameData.realWid;
            var realHei: Float = frameData.realHei;
            iPoint = new h2d.col.IPoint();
            var pivot: SpritePivot = outlineDummy.pivot;
            if (!pivot.isUndefined && !pivot.usingFactor) {
                iPoint.x = -Std.int(outlineDummy.pivot.coordX + realX2);
                iPoint.y = -Std.int(outlineDummy.pivot.coordY + realY2);
            } else {
                var pivot2: SpritePivot = outlineDummy.pivot;
                if (!pivot2.isUndefined && pivot2.usingFactor) {
                    iPoint.x = -Std.int(realWid * outlineDummy.pivot.centerFactorX + realX2);
                    iPoint.y = -Std.int(realHei * outlineDummy.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = outlineDummy.rawTile.width;
            var rawTileHeight: Float = outlineDummy.rawTile.height;
            iPoint = new h2d.col.IPoint();
            var pivot3: SpritePivot = outlineDummy.pivot;
            if (!pivot3.isUndefined && !pivot3.usingFactor) {
                iPoint.x = -Std.int(outlineDummy.pivot.coordX);
                iPoint.y = -Std.int(outlineDummy.pivot.coordY);
            } else {
                var pivot4: SpritePivot = outlineDummy.pivot;
                if (!pivot4.isUndefined && pivot4.usingFactor) {
                    iPoint.x = -Std.int(rawTileWidth * outlineDummy.pivot.centerFactorX);
                    iPoint.y = -Std.int(rawTileHeight * outlineDummy.pivot.centerFactorY);
                }
            }
        }
        outlineDummy.rawTile.dx = iPoint.x;
        outlineDummy.rawTile.dy = iPoint.y;
        var curTex: h3d.mat.Texture = outlineDummy.rawTile.innerTex;
        this.outlineShader = new Outline(curTex, this.outlineColor);
        (cast this.outlineDummy.addShader(this.outlineShader) : Outline);
    }

    public override function disableOutline(): Void {
        if (this.outlineShader != null) {
            this.outlineDummy.removeShader(this.outlineShader);
            this.outlineShader = null;
        }
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        if (this.rune != null) {
            this.rune.set_visible(!this.isUsed && !this.isOutOfGame && this.visible);
        }
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        super.onActivate(by, lp);
        if (!this.isUsed) {
            var flag: Bool;
            if (this._level.game.hero != null) {
                var gameHero: en.Hero;
                gameHero = this._level.game.hero;
                flag = gameHero.life > 0 && !gameHero.destroyed;
            } else {
                flag = false;
            }
            if (flag) {
                var heroCd: tool.Cooldown;
                heroCd = this._level.game.hero.cd;
                heroCd._unsetK(427819008);
            }
            new SecretExitOpening(by, this, this.portal);
        }
    }

    public override function disposeGfx(): Void {
        var rune: HSprite = this.rune;
        if (rune != null && rune.parent != null) {
            rune.parent.removeChild(rune);
        }
        var outlineDummy: HSprite = this.outlineDummy;
        if (outlineDummy != null && outlineDummy.parent != null) {
            outlineDummy.parent.removeChild(outlineDummy);
        }
        super.disposeGfx();
    }

    public override function onFocus(): Void {
        super.onFocus();
        if (!this.isUsed) {
            var e: LightTip = super.createLightTip(null);
            e.setDelayS(1.5);
            e.distance = 24.0;
            e.addActivate(GetText.inlineL113(Lang.t, "Utiliser la rune", null), null, 16767232);
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        this.rune.set_visible(!this.isUsed);
        var rune2: HSprite = this.rune;
        var runeScale: Float = this.runeScale;
        rune2.scaleX = runeScale;
        rune2.scaleY = runeScale;
        var rune3: HSprite = this.rune;
        var value: Float = (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0);
        var x: Float = value + Math.sin(0.8 + pr.Game.ME.ftime * 1.2) * this.runeShake;
        var value2: Float = (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0);
        var value3: Float = value2 + Math.cos(pr.Game.ME.ftime * 1.5) * 2.0 * this.runeShake;
        rune3.x = x;
        rune3.y = value3 + 12.0;
        if (!this.isUsed && !this.cd._hasSetF(396361728, 0.1 * this.cd.baseFps, false)) {
            var max: Int = 9;
            this.int = 0.0;
            for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 60929) : Array<en.Hero>)) {
                var value4: Float;
                if (e == null) {
                    value4 = 99999.0;
                } else {
                    var value5: Float;
                    value5 = this.cx + this.xr - (e.cx + e.xr);
                    var value6: Float;
                    value6 = this.cy + this.yr - 0.020833333333333332 * this.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                    value4 = value5 * value5 + value6 * value6;
                }
                if (max * max >= value4) {
                    var int2: Float;
                    int2 = this.int;
                    var value7: Float;
                    if (e == null) {
                        value7 = 99999.0;
                    } else {
                        var value8: Float;
                        if (e == null) {
                            value8 = 99999.0;
                        } else {
                            var value9: Float;
                            value9 = this.cx + this.xr - (e.cx + e.xr);
                            var value10: Float;
                            value10 = this.cy + this.yr - 0.020833333333333332 * this.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                            value8 = value9 * value9 + value10 * value10;
                        }
                        value7 = Math.sqrt(value8);
                    }
                    var value11: Float;
                    value11 = 1.0 - value7 / max;
                    var int: Float = (value11 < int2 ? int2 : value11);
                    this.int = int;
                }
            }
            var value12: Float = 0.6 * this.int + this.int * 0.1 * Math.cos(pr.Game.ME.ftime * 0.12 * this.int) + (this.runeScale - 1.0);
            this.rune.alpha = (value12 < 0.0 ? 0.0 : (value12 > 1.0 ? 1.0 : value12));
            var int3: Float = this.int;
            var value13: Float = 16711680 >>> 16;
            var value14: Float = value13 + ((3458418 >>> 16) - value13) * int3;
            var value15: Float = 16711680 >>> 8 & 255;
            var value16: Float = value15 + ((3458418 >>> 8 & 255) - value15) * int3;
            var value17: Float = 16711680 & 255;
            var value18: Float = value17 + ((3458418 & 255) - value17) * int3;
            var n: Int = Std.int((value14 > 0.0 ? value14 + 0.5 : (value14 < 0.0 ? value14 - 0.5 : 0.0))) << 16 | Std.int((value16 > 0.0 ? value16 + 0.5 : (value16 < 0.0 ? value16 - 0.5 : 0.0))) << 8 | Std.int((value18 > 0.0 ? value18 + 0.5 : (value18 < 0.0 ? value18 - 0.5 : 0.0)));
            var runeColor: h3d.Vector = this.rune.color;
            var value19: Null<Float> = 1.0;
            if (value19 == null) {
                value19 = 1.0;
            }
            var n2: Int = Std.int(cast(value19, Float) * 255.0) << 24 | n;
            runeColor.x = (n2 >> 16 & 255) / 255.0;
            runeColor.y = (n2 >> 8 & 255) / 255.0;
            runeColor.z = (n2 & 255) / 255.0;
            runeColor.w = (n2 >>> 24) / 255.0;
            var flag: Bool;
            if (this._level.game.hero != null) {
                var gameHero: en.Hero;
                gameHero = this._level.game.hero;
                flag = gameHero.life > 0 && !gameHero.destroyed;
            } else {
                flag = false;
            }
            if (flag && this.int >= 0.1) {
                var heroCd: tool.Cooldown;
                heroCd = this._level.game.hero.cd;
                heroCd._setF(427819008, (cast 25) * this._level.game.hero.cd.baseFps, false);
            }
            if (this.outlineShader != null) {
                this.outlineShader.color.w = this.int;
            }
        }
        if (!this.isUsed && !this.cd._hasSetF(423624704, 0.06 * this.cd.baseFps, false)) {
            this._level.fx.secretGlow((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, 33023, this.int);
        }
        if (!this.isUsed && this._level.game.hero.inventory.hasEquipedAffix("SecretHint")) {
            var gameHero2: en.Hero = this._level.game.hero;
            var value20: Float;
            if (gameHero2 == null) {
                value20 = 99999.0;
            } else {
                var value21: Float;
                if (gameHero2 == null) {
                    value21 = 99999.0;
                } else {
                    var value22: Float;
                    value22 = this.cx + this.xr - (gameHero2.cx + gameHero2.xr);
                    var value23: Float;
                    value23 = this.cy + this.yr - 0.020833333333333332 * this.hei - (gameHero2.cy + gameHero2.yr - 0.020833333333333332 * gameHero2.hei);
                    value21 = value22 * value22 + value23 * value23;
                }
                value20 = Math.sqrt(value21);
            }
            if (value20 <= 4.0 && !this.cd._hasSetF(398458880, 2.0 * this.cd.baseFps, false)) {
                this._level.fx.secretHint(this.rune.x, this.rune.y, 33023, 1.0);
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.SecretLever.__eclids;
    }
}
