// This file has been completely decompiled.
package en.inter;

import cine.HealFountain;
import level.LevelMap;
import level.Room;
import ui.HUD;
import ui.LightTip;
import libs.data.GetText;
import libs.heaps.slib.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.misc.Color;

class Fountain extends en.Interactive {
    public static var __eclids: Array<Int> = [18807, 47977, 38538];

    @:s public var used: Bool;
    public var liquidFX: HSprite;
    public var darkCol: Int;
    @:s public var darkPow: Float;
    @:s public var broken: Bool;

    public function new(lvl: pr.Level, x: Int, y: Int, broken: Bool) {
        super(lvl, x, y);
        var xr: Null<Float> = (this.get_isADlcPLevel() ? 0.6 : null);
        super.setPosCase(x, y, xr, cast 1);
        this.broken = broken;
        this.radius = 24.0;
        this.hei = 96.0;
        this.darkPow = 0.0;
        var roomAt: Room;
        if (this._level == null) {
            roomAt = null;
        } else {
            var levelMap: LevelMap = (this._level == null ? null : this._level.map);
            roomAt = levelMap.getRoomAt(this.cx, this.cy);
        }
        if (roomAt.genData != null) {
            var roomAt2: Room;
            if (this._level == null) {
                roomAt2 = null;
            } else {
                var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
                roomAt2 = levelMap2.getRoomAt(this.cx, this.cy);
            }
            if (cast(roomAt2.genData.flaskRefill, Bool)) {
                (new en.inter.ItemDrop(this._level, this.cx + (2 + Std.random(3)) * (Std.random(2) * 2 - 1), this.cy, tool.InventItem.fromItem("FlaskRefill", null), false, false)).init();
            }
        }
    }

    public function get_isADlcPLevel(): Bool {
        return this._level.map.infos.dlc == "Purple" && this._level.map.infos.group == 1;
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.common, "alambic", 0.5, 1.0, Const.DP_ROOM_BACK, false, null, null);
        var assetsFx2: SpriteLib = Assets.fx;
        var prevFrameCount: Null<Int>;
        if (this.used) {
            var assetsFx: SpriteLib = Assets.fx;
            var frame: Int = 0;
            if (frame < 0 || !assetsFx.groups.exists("fxAlambic") || (assetsFx.groups.get("fxAlambic") : LibGroup).frames.length <= frame) {
                throw "Unknown group " + "fxAlambic";
            }
            prevFrameCount = (assetsFx.groups.get("fxAlambic") : LibGroup).frames.length - 1;
        } else {
            prevFrameCount = 0;
        }
        var centerFactorX: Null<Float> = 0.238;
        var centerFactorY: Null<Float> = 1.0;
        var rtSpriteSmooth: Null<Bool> = null;
        var rtSpriteParent: h2d.Object = null;
        if (centerFactorY == null) {
            centerFactorY = 0.0;
        }
        if (centerFactorX == null) {
            centerFactorX = 0.0;
        }
        if (prevFrameCount == null) {
            prevFrameCount = 0;
        }
        var hSprite: HSprite = new HSprite(assetsFx2, "fxAlambic", prevFrameCount);
        if (rtSpriteParent != null) {
            rtSpriteParent.addChild(hSprite);
        }
        var pivot: SpritePivot = hSprite.pivot;
        pivot.centerFactorX = cast(centerFactorX, Float);
        pivot.centerFactorY = cast(centerFactorY, Float);
        pivot.usingFactor = true;
        pivot.isUndefined = false;
        if (rtSpriteSmooth != null) {
            hSprite.smooth = rtSpriteSmooth;
        }
        this.liquidFX = hSprite;
        this._level.scroller.addChildAt(this.liquidFX, Const.DP_ROOM_BACK);
        var liquidFX2: HSprite = this.liquidFX;
        var x: Float = Std.int((this.cx + this.xr) * 24.0 - 38.0);
        liquidFX2.x = x;
        var liquidFX3: HSprite = this.liquidFX;
        var y: Float = Std.int((this.cy + this.yr) * 24.0);
        liquidFX3.y = y;
        this.liquidFX.blendMode = h2d.BlendMode.Add;
        this.liquidFX.get_anim().genSpeed = 0.25;
        var l: tool.EntityLight = super.createConfLight((this.used ? "FountainEmpty" : "FountainFull"));
        var scrollerFogColor: h3d.Vector = this._level.lDisp.level.scroller.fogColor;
        var w2: Float = scrollerFogColor.w;
        var w2_2: Float;
        if (!(w2 < 0.0)) {
            if (w2 > 1.0) {
                w2_2 = 1.0;
            } else {
                w2_2 = w2;
            }
        } else {
            w2_2 = 0.0;
        }
        var n2: Int = Std.int(w2_2 * 255.0 + 0.499) << 24;
        var x2: Float = scrollerFogColor.x;
        var x2_2: Float;
        if (x2 < 0.0) {
            x2_2 = 0.0;
        } else {
            if (x2 > 1.0) {
                x2_2 = 1.0;
            } else {
                x2_2 = x2;
            }
        }
        var color: Int = n2 | Std.int(x2_2 * 255.0 + 0.499) << 16;
        var y2: Float = scrollerFogColor.y;
        var y2_2: Float;
        if (y2 < 0.0) {
            y2_2 = 0.0;
        } else {
            if (y2 > 1.0) {
                y2_2 = 1.0;
            } else {
                y2_2 = y2;
            }
        }
        var n4: Int = color | Std.int(y2_2 * 255.0 + 0.499) << 8;
        var z2: Float = scrollerFogColor.z;
        var z2_2: Float;
        if (z2 < 0.0) {
            z2_2 = 0.0;
        } else {
            if (z2 > 1.0) {
                z2_2 = 1.0;
            } else {
                z2_2 = z2;
            }
        }
        var n5: Int = n4 | Std.int(z2_2 * 255.0 + 0.499) & 16777215;
        var value: Float = (n5 >> 16 & 255) / 255.0;
        var value2: Float = (n5 >> 8 & 255) / 255.0;
        var value3: Float = (n5 & 255) / 255.0;
        var value4: Float;
        if (value2 >= value && value3 >= value) {
            value4 = value;
        } else {
            if (value3 >= value2) {
                value4 = value2;
            } else {
                value4 = value3;
            }
        }
        var value5: Float;
        if (value >= value2 && value >= value3) {
            value5 = value;
        } else {
            if (value2 >= value3) {
                value5 = value2;
            } else {
                value5 = value3;
            }
        }
        var diff: Float = value5 - value4;
        var value7: Float = 0.0;
        var value8: Float = 0.0;
        if (diff != 0.0) {
            value8 = diff / value5;
            var value9: Float = ((value5 - value) / 6.0 + diff / 2.0) / diff;
            var value10: Float = ((value5 - value2) / 6.0 + diff / 2.0) / diff;
            var value11: Float = ((value5 - value3) / 6.0 + diff / 2.0) / diff;
            if (value == value5) {
                value7 = value11 - value10;
            } else {
                if (value2 == value5) {
                    value7 = 0.3333333333333333 + value9 - value11;
                } else {
                    if (value3 == value5) {
                        value7 = 0.6666666666666666 + value10 - value9;
                    }
                }
            }
            if (value7 < 0.0) {
                value7 += 1.0;
            }
            if (value7 > 1.0) {
                value7 -= 1.0;
            }
        }
        var n6: Int;
        var n7: Int;
        var n8: Int;
        if (value8 == 0.0) {
            var n9: Int = Math.round(0.2 * 255.0);
            n6 = n9;
            n7 = n9;
            n8 = n9;
        } else {
            var value12: Float = value7 * 6.0;
            var n10: Int = Math.floor(value7 * 6.0);
            var value13: Float = 0.2 * (1.0 - value8);
            var value14: Float = 0.2 * (1.0 - value8 * (value12 - n10));
            var value15: Float = 0.2 * (1.0 - value8 * (1.0 - (value12 - n10)));
            var value16: Float;
            var value17: Float;
            var value18: Float;
            if (n10 == 0 || n10 == 6) {
                value16 = 0.2;
                value17 = value15;
                value18 = value13;
            } else if (n10 == 1) {
                value16 = value14;
                value17 = 0.2;
                value18 = value13;
            } else if (n10 == 2) {
                value16 = value13;
                value17 = 0.2;
                value18 = value15;
            } else if (n10 == 3) {
                value16 = value13;
                value17 = value14;
                value18 = 0.2;
            } else if (n10 == 4) {
                value16 = value15;
                value17 = value13;
                value18 = 0.2;
            } else {
                value16 = 0.2;
                value17 = value13;
                value18 = value14;
            }
            n8 = Math.round(value16 * 255.0);
            n7 = Math.round(value17 * 255.0);
            n6 = Math.round(value18 * 255.0);
        }
        this.darkCol = n8 << 16 | n7 << 8 | n6;
        if (this.broken) {
            var spr: HSprite = this.spr;
                        spr.set(null, "alambicBroken");
            var liquidFX4: HSprite = this.liquidFX;
            if (liquidFX4 != null && liquidFX4.parent != null) {
                liquidFX4.parent.removeChild(liquidFX4);
            }
            this.darkPow = 1.0;
            this.cachedLights[0].dispose();
            super.colorize(this.darkCol, 0.6 * this.darkPow);
        }
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        if (this.liquidFX != null) {
            this.liquidFX.set_visible(!this.isOutOfGame && this.visible);
        }
    }

    public override function minimapTracking(): Void {
        super.minimapTracking();
        if (!this.used && !this.broken) {
            HUD.ME.minimap.track(this, 2488513, "minimapFountain", null, false, null, null, null);
        }
    }

    public override function canBeActivated(by: en.Hero): Bool {
        if (super.canBeActivated(by) && !this.cd.has("using") && !this.used) {
            return !this.broken;
        }
        return false;
    }

    public override function dispose(): Void {
        super.dispose();
        var liquidFX2: HSprite = this.liquidFX;
        if (liquidFX2 != null && liquidFX2.parent != null) {
            liquidFX2.parent.removeChild(liquidFX2);
        }
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        super.onActivate(by, lp);
        var flag: Bool;
        if (!this._level.game.hero.canUseInteractive(this)) {
            var gameHero: en.Hero = this._level.game.hero;
            flag = gameHero.life < gameHero.maxLife;
        } else {
            flag = true;
        }
        if (!flag && !(0.0 < this._level.game.hero._level.game.data.heroInfection)) {
            var text: String = Lang.t.get("Je n'en ai pas besoin.",null);
            if (by.life > 0 && !by.destroyed) {
                by.say(text, null, null, null);
                if (by.lastSay != null) {
                    var byCd: tool.Cooldown;
                    byCd = by.cd;
                    var byCd2: tool.Cooldown;
                    byCd2 = by.cd;
                    var toolCdInst: tool.Cooldown.ToolCdInst;
                    toolCdInst = by.cd.fastCheck.get(by.cd.key("keepSaying"));
                    var frames: Float = (toolCdInst == null ? 0.0 : toolCdInst.frames);
                    byCd.setF("keepSaying", frames / by.cd.baseFps * 0.7 * byCd2.baseFps, false);
                    by.lastSay.hideBg();
                    by.lastSay.tf.set_textColor(16777215);
                }
            }
            return;
        }
        if (!this.used) {
            this.used = true;
            new HealFountain(by, this);
            this.cd.setS("using", 4.0, false);
            var l: tool.EntityLight = super.createConfLight("FountainEmpty");
            l.offX = -96.0;
        } else {
            by.popError(Lang.t.get("La fontaine est vide",null), null);
        }
    }

    public function applyEffect(hero: en.Hero): Void {
        HUD.ME.minimap.stopTracking(this);
        hero.setInfection(0.0, true);
        var hue: { var b: Int; var g: Int; var r: Int; } = Color.hue({ r: 35, g: 171, b: 83 }, 0.2);
        hero.setHeadMode(tool.HeadMode.Fire(2337619, hue.r << 16 | hue.g << 8 | hue.b), 0.75, null);
        hero.heal(hero.maxLife);
        hero.onUseInteractive(this);
    }

    public override function onFocus(): Void {
        super.onFocus();
        var flag: Bool;
        if (!(!this.used && !this.broken)) {
            flag = false;
        } else {
            var flag2: Bool;
            if (!this._level.game.hero.canUseInteractive(this)) {
                var gameHero: en.Hero;
                gameHero = this._level.game.hero;
                flag2 = gameHero.life < gameHero.maxLife;
            } else {
                flag2 = true;
            }
            flag = flag2 || this._level.game.hero._level.game.data.heroInfection > 0.0;
        }
        if (flag) {
            var e: LightTip = super.createLightTip(null);
            e.addActivate(Lang.t.get("Utiliser",null), null, null);
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.used && this.darkPow < 1.0) {
            this.cachedLights[0].globalAlpha = 1.0 - this.darkPow;
            super.colorize(this.darkCol, 0.6 * this.darkPow);
            this.darkPow += 0.01;
            if (this.darkPow >= 1.0) {
                this.cachedLights[0].dispose();
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.Fountain.__eclids;
    }
}
