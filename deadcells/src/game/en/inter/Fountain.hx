// This file has been completely decompiled.
package en.inter;

import cine.HealFountain;
import level.LevelMap;
import level.Room;
import ui.HUD;
import ui.LightTip;
import libs.data.GetText;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.misc.Color;
class Fountain extends en.Interactive {
    public static var __eclids: Array<Int> = [18807, 47977, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.Fountain);

    public var used: Bool;
    public var liquidFX: HSprite;
    public var darkCol: Int;
    public var darkPow: Float;
    public var broken: Bool;

    public function new(lvl: pr.Level, x: Int, y: Int, broken: Bool) {
        var var9: Null<Float>;
        var var15: Room;
        var var16: LevelMap;
        var var32: Room;
        var var34: LevelMap;
        super(lvl, x, y);
        if (this.get_isADlcPLevel()) {
            var9 = 0.6;
        } else {
            var9 = null;
        }
        super.setPosCase(x, y, var9, cast 1);
        this.broken = broken;
        this.radius = 24.0;
        this.hei = 96.0;
        this.darkPow = 0.0;
        if (this._level == null) {
            var15 = null;
        } else {
            if (this._level == null) {
                var16 = null;
            } else {
                var16 = this._level.map;
            }
            var15 = var16.getRoomAt(this.cx, this.cy);
        }
        if (var15.genData != null) {
            if (this._level == null) {
                var32 = null;
            } else {
                if (this._level == null) {
                    var34 = null;
                } else {
                    var34 = this._level.map;
                }
                var32 = var34.getRoomAt(this.cx, this.cy);
            }
            if (cast(var32.genData.flaskRefill, Bool)) {
                (new en.inter.ItemDrop(this._level, this.cx + (2 + Std.random(3)) * (Std.random(2) * 2 - 1), this.cy, tool.InventItem.fromItem("FlaskRefill", null), false, false)).init();
            }
        }
    }

    public function get_isADlcPLevel(): Bool {
        return this._level.map.infos.dlc == "Purple" && this._level.map.infos.group == 1;
    }

    public override function initGfx(): Void {
        var var24: Null<Int>;
        var var41: Float;
        var var45: Float;
        var var51: Float;
        var var56: Float;
        var var204: Float;
        var var64: Float;
        var var243: Int;
        var var244: Int;
        var var245: Int;
        var var260: Float;
        var var261: Float;
        var var262: Float;
        var pivot3: SpritePivot;
        var lib3: SpriteLib;
        var groupName2: String;
        var var306: LibGroup;
        var lib2: SpriteLib;
        var groupName3: String;
        var var310: LibGroup;
        var var90: FrameData;
        super.initGfx();
        super.initSprite(Assets.common, "alambic", 0.5, 1.0, Const.DP_ROOM_BACK, false, null, null);
        var assetsFx2: SpriteLib = Assets.fx;
        if (this.used) {
            var assetsFx: SpriteLib = Assets.fx;
            if (0 < 0 || !assetsFx.groups.exists("fxAlambic") || (assetsFx.groups.get("fxAlambic") : LibGroup).frames.length <= 0) {
                throw "Unknown group " + "fxAlambic";
            }
            var24 = (assetsFx.groups.get("fxAlambic") : LibGroup).frames.length - 1;
        } else {
            var24 = 0;
        }
        var var118: Null<Float> = 0.238;
        var var120: Null<Float> = 1.0;
        if (var120 == null) {
            var120 = 0.0;
        }
        if (var118 == null) {
            var118 = 0.0;
        }
        if (var24 == null) {
            var24 = 0;
        }
        var hSprite: HSprite = new HSprite(assetsFx2, "fxAlambic", var24, null);
        if (null != null) {
            null.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var118, Float);
        pivot2.centerFactorY = cast(var120, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
        this.liquidFX = hSprite;
        this._level.scroller.addChildAt(this.liquidFX, Const.DP_ROOM_BACK);
        var liquidFX2: HSprite = this.liquidFX;
        var var141: Int = Std.int((this.cx + this.xr) * 24.0 - 38.0);
        liquidFX2.posChanged = true;
        liquidFX2.x = var141;
        var liquidFX3: HSprite = this.liquidFX;
        var var151: Int = Std.int((this.cy + this.yr) * 24.0);
        liquidFX3.posChanged = true;
        liquidFX3.y = var151;
        this.liquidFX.blendMode = h2d.BlendMode.Add;
        this.liquidFX.get_anim().genSpeed = 0.25;
        var l: tool.EntityLight = super.createConfLight((this.used ? "FountainEmpty" : "FountainFull"));
        var scrollerFogColor: h3d.Vector = this._level.lDisp.level.scroller.fogColor;
        var w2: Float = scrollerFogColor.w;
        if (w2 < 0.0) {
            var41 = 0.0;
        } else {
            if (w2 > 1.0) {
                var41 = 1.0;
            } else {
                var41 = w2;
            }
        }
        var var169: Int = Std.int(var41 * 255.0 + 0.499) << 24;
        var x2: Float = scrollerFogColor.x;
        if (x2 < 0.0) {
            var45 = 0.0;
        } else {
            if (x2 > 1.0) {
                var45 = 1.0;
            } else {
                var45 = x2;
            }
        }
        var var175: Int = var169 | Std.int(var45 * 255.0 + 0.499) << 16;
        var y2: Float = scrollerFogColor.y;
        if (y2 < 0.0) {
            var51 = 0.0;
        } else {
            if (y2 > 1.0) {
                var51 = 1.0;
            } else {
                var51 = y2;
            }
        }
        var var182: Int = var175 | Std.int(var51 * 255.0 + 0.499) << 8;
        var z2: Float = scrollerFogColor.z;
        if (z2 < 0.0) {
            var56 = 0.0;
        } else {
            if (z2 > 1.0) {
                var56 = 1.0;
            } else {
                var56 = z2;
            }
        }
        var var190: Int = var182 | Std.int(var56 * 255.0 + 0.499) & 16777215;
        var var199: Float = (var190 >> 16 & 255) / 255.0;
        var var201: Float = (var190 >> 8 & 255) / 255.0;
        var var203: Float = (var190 & 255) / 255.0;
        if (var201 >= var199 && var203 >= var199) {
            var204 = var199;
        } else {
            if (var203 >= var201) {
                var204 = var201;
            } else {
                var204 = var203;
            }
        }
        if (var199 >= var201 && var199 >= var203) {
            var64 = var199;
        } else {
            if (var201 >= var203) {
                var64 = var201;
            } else {
                var64 = var203;
            }
        }
        var var65: Float = var64 - var204;
        var var66: Float = 0.0;
        var var67: Float = 0.0;
        if (var65 != 0.0) {
            var67 = var65 / var64;
            var var210: Float = ((var64 - var199) / 6.0 + var65 / 2.0) / var65;
            var var216: Float = ((var64 - var201) / 6.0 + var65 / 2.0) / var65;
            var var222: Float = ((var64 - var203) / 6.0 + var65 / 2.0) / var65;
            if (var199 == var64) {
                var66 = var222 - var216;
            } else {
                if (var201 == var64) {
                    var66 = 0.3333333333333333 + var210 - var222;
                } else {
                    if (var203 == var64) {
                        var66 = 0.6666666666666666 + var216 - var210;
                    }
                }
            }
            if (var66 < 0.0) {
                var66 += 1.0;
            }
            if (var66 > 1.0) {
                var66 -= 1.0;
            }
        }
        if (var67 == 0.0) {
            var var76: Int = Math.round(0.2 * 255.0);
            var243 = var76;
            var244 = var76;
            var245 = var76;
        } else {
            var var247: Float = var66 * 6.0;
            var var248: Int = Math.floor(var66 * 6.0);
            var var250: Float = 0.2 * (1.0 - var67);
            var var252: Float = 0.2 * (1.0 - var67 * (var247 - var248));
            var var258: Float = 0.2 * (1.0 - var67 * (1.0 - (var247 - var248)));
            if (var248 != 0 && var248 != 6) {
                switch (var248) {
                    case 1:
                        var260 = var252;
                        var261 = 0.2;
                        var262 = var250;
                    case 2:
                        var260 = var250;
                        var261 = 0.2;
                        var262 = var258;
                    case 3:
                        var260 = var250;
                        var261 = var252;
                        var262 = 0.2;
                    case 4:
                        var260 = var258;
                        var261 = var250;
                        var262 = 0.2;
                    default:
                        var260 = 0.2;
                        var261 = var250;
                        var262 = var252;
                }
            } else {
                var260 = 0.2;
                var261 = var258;
                var262 = var250;
            }
            var245 = Math.round(var260 * 255.0);
            var244 = Math.round(var261 * 255.0);
            var243 = Math.round(var262 * 255.0);
        }
        this.darkCol = var245 << 16 | var244 << 8 | var243;
        if (this.broken) {
            var spr2: HSprite = this.spr;
            if (null != null) {
                if (null.pages == null || null.pages.length == 0) {
                    throw "sprite sheet has no backing texture, please generate one";
                }
                if (spr2.allocated && spr2.lib != null) {
                    spr2.lib.removeChild(spr2);
                }
                spr2.lib = null;
                if (spr2.allocated) {
                    spr2.lib.addChild(spr2);
                }
                if (spr2.pivot.isUndefined) {
                    pivot3 = spr2.pivot;
                    pivot3.centerFactorX = spr2.lib.defaultCenterX;
                    pivot3.centerFactorY = spr2.lib.defaultCenterY;
                    pivot3.usingFactor = true;
                    pivot3.isUndefined = false;
                }
            }
            if (spr2.groupName != "alambicBroken") {
                spr2.groupName = "alambicBroken";
            }
            if (!spr2.destroyed && spr2.lib != null && spr2.groupName != null) {
                lib3 = spr2.lib;
                groupName2 = spr2.groupName;
                if (groupName2 == null) {
                    var306 = lib3.currentGroup;
                } else {
                    var306 = lib3.groups.get(groupName2);
                }
                spr2.group = var306;
                lib2 = spr2.lib;
                groupName3 = spr2.groupName;
                if (groupName3 == null) {
                    var310 = lib2.currentGroup;
                } else {
                    var310 = lib2.groups.get(groupName3);
                }
                if (var310 == null) {
                    var90 = null;
                } else {
                    var90 = var310.frames[0];
                }
                spr2.frameData = var90;
                if (spr2.frameData == null) {
                    throw 'Unknown frame: ${spr2.groupName}(${0})';
                }
                if (spr2.rawTile == null) {
                    spr2.rawTile = spr2.lib.pages[spr2.frameData.page].clone();
                } else {
                    spr2.rawTile.setTexture(spr2.lib.pages[spr2.frameData.page].innerTex);
                }
                if (spr2.lastPage != spr2.frameData.page && spr2.onPageChange != null) {
                    spr2.onPageChange();
                }
                spr2.lastPage = spr2.frameData.page;
                spr2.setFrame(0);
            } else {
                spr2.setEmptyTexture();
            }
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
        if (super.canBeActivated(by) && !this.cd.fastCheck.exists(903872512) && !this.used) {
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
        var var8: Bool;
        var byCd: tool.Cooldown;
        var byCd2: tool.Cooldown;
        var get2: tool.Cooldown.CdInst;
        var var48: Float;
        var var59: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        super.onActivate(by, lp);
        if (!this._level.game.hero.canUseInteractive(this)) {
            var gameHero: en.Hero = this._level.game.hero;
            var8 = gameHero.life < gameHero.maxLife;
        } else {
            var8 = true;
        }
        if (!var8 && !(0.0 < this._level.game.hero._level.game.data.heroInfection)) {
            var var42: String = GetText.inlineL113(Lang.t, "Je n'en ai pas besoin.", null);
            if (by.life > 0 && !by.destroyed) {
                by.say(var42, null, null, null);
                if (by.lastSay != null) {
                    byCd = by.cd;
                    byCd2 = by.cd;
                    get2 = by.cd.fastCheck.get(226492416);
                    if (get2 == null) {
                        var48 = 0.0;
                    } else {
                        var48 = get2.frames;
                    }
                    var59 = Math.ffloor(var48 / by.cd.baseFps * 0.7 * byCd2.baseFps * 1000.0) / 1000.0;
                    get3 = byCd.fastCheck.get(226492416);
                    if (get3 == null || var59 >= get3.frames || !false) {
                        if (var59 <= 0.0 && get3 != null) {
                            if (get3 != null) {
                                byCd.cdList.remove(get3);
                                get3.frames = 0.0;
                                byCd.fastCheck.remove(get3.k);
                            }
                        } else {
                            if (get3 != null) {
                                get3.frames = var59;
                            } else {
                                cdInst = new tool.Cooldown.CdInst(226492416, var59);
                                byCd.fastCheck.set(226492416, cdInst);
                                byCd.cdList.push(cdInst);
                            }
                        }
                    }
                    by.lastSay.hideBg();
                    by.lastSay.tf.set_textColor(16777215);
                }
            }
            return;
        }
        if (!this.used) {
            this.used = true;
            new HealFountain(by, this);
            var cd2: tool.Cooldown = this.cd;
            var var91: Float = Math.ffloor(4.0 * this.cd.baseFps * 1000.0) / 1000.0;
            var get4: tool.Cooldown.CdInst = cd2.fastCheck.get(903872512);
            if (get4 == null || var91 >= get4.frames || !false) {
                if (var91 <= 0.0 && get4 != null) {
                    if (get4 != null) {
                        cd2.cdList.remove(get4);
                        get4.frames = 0.0;
                        cd2.fastCheck.remove(get4.k);
                    }
                } else {
                    if (get4 != null) {
                        get4.frames = var91;
                    } else {
                        cdInst2 = new tool.Cooldown.CdInst(903872512, var91);
                        cd2.fastCheck.set(903872512, cdInst2);
                        cd2.cdList.push(cdInst2);
                    }
                }
            }
            var l: tool.EntityLight = super.createConfLight("FountainEmpty");
            l.offX = -96.0;
        } else {
            by.popError(GetText.inlineL113(Lang.t, "La fontaine est vide", null), null);
        }
    }

    public function applyEffect(hero: en.Hero): Void {
        HUD.ME.minimap.stopTracking(this);
        hero.setInfection(0.0, true);
        var hue2: { var b: Int; var g: Int; var r: Int; } = Color.hue({ r: 35, g: 171, b: 83 }, 0.2);
        hero.setHeadMode(tool.HeadMode.Fire(2337619, hue2.r << 16 | hue2.g << 8 | hue2.b), 0.75, null);
        hero.heal(hero.maxLife);
        hero.onUseInteractive(this);
    }

    public override function onFocus(): Void {
        var gameHero: en.Hero;
        var var6: Bool;
        var var31: Bool;
        super.onFocus();
        if (!this.used && !this.broken) {
            if (!this._level.game.hero.canUseInteractive(this)) {
                gameHero = this._level.game.hero;
                var6 = gameHero.life < gameHero.maxLife;
            } else {
                var6 = true;
            }
            var31 = var6 || this._level.game.hero._level.game.data.heroInfection > 0.0;
        } else {
            var31 = false;
        }
        if (var31) {
            var e: LightTip = super.createLightTip(null);
            e.addActivate(GetText.inlineL113(Lang.t, "Utiliser", null), null, null);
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

    public override function getCLID(): Int {
        return en.inter.Fountain.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var var3: Int = (this.used ? 1 : 0);
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
            (@:privateAccess out2.__expand(0));
        }
        var b2: hl.Bytes = (@:privateAccess out2.b);
        var pos2: Int = (@:privateAccess out2.pos);
        @:privateAccess out2.pos = pos2 + 1;
        b2[pos2] = var3;
        var darkPow2: Float = this.darkPow;
        var out3: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out3.size) < (@:privateAccess out3.pos) + 4) {
            (@:privateAccess out3.__expand(0));
        }
        if ((@:privateAccess out3.pos) & 3 == 0) {
            (@:privateAccess out3.b).setF32((@:privateAccess out3.pos), darkPow2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, darkPow2);
            ((@:privateAccess out3.b)).blit((@:privateAccess out3.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out3.pos += 4;
        var var41: Int = (this.broken ? 1 : 0);
        var out4: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
            (@:privateAccess out4.__expand(0));
        }
        var b3: hl.Bytes = (@:privateAccess out4.b);
        var pos3: Int = (@:privateAccess out4.pos);
        @:privateAccess out4.pos = pos3 + 1;
        b3[pos3] = var41;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("used");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("darkPow");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("broken");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.inter.Fountain.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        __ctx.inPos = inPos2 + 1;
        this.used = input2.get(inPos2) != 0;
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.darkPow = float;
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos3: Int = __ctx.inPos;
        __ctx.inPos = inPos3 + 1;
        this.broken = input3.get(inPos3) != 0;
    }
}
