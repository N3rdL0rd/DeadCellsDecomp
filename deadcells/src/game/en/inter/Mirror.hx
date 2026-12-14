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
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.Mirror);

    public var root: h2d.Object<Dynamic>;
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
    public var mobId: String;
    public var mobSprite: HSprite;
    public var fdAlpha: FrameData;
    public var fdSprite: FrameData;

    public function new(level_: pr.Level, x: Int, y: Int) {
        super(level_, x, y);
        this.hei = 120.0;
    }

    public override function initGfx(): Void {
        super.initGfx();
        this.libMonsters = Assets.lib.get("atlas/monsters.atlas");
        var assetsGameElements: SpriteLib = Assets.gameElements;
        var var6: Int = Const.DP_ROOM_BACK;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(assetsGameElements, "miroir", 0.5, cast 1, var6, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/gameElements_n.png", hxd.res.Image) : hxd.res.Image)));
        var var40: Null<Float> = 0.5;
        var var42: Null<Float> = cast 1;
        if (var42 == null) {
            var42 = 0.0;
        }
        if (var40 == null) {
            var40 = 0.0;
        }
        var hSprite: HSprite = new HSprite(Assets.gameElements, "miroir_off", 0, null);
        if (null != null) {
            null.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var40, Float);
        pivot2.centerFactorY = cast(var42, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
        this.mirrorOff = hSprite;
        this._level.scroller.addChildAt(this.mirrorOff, this.curLayer - 1);
        this.root = new h2d.Object<Dynamic>(null);
        this._level.scroller.addChildAt(this.root, this.curLayer - 1);
        if (this.mobId != null) {
            this.showMob(true);
        }
    }

    public function showMob(instant: Bool = false): Void {
        var var24: FrameData;
        var tw2: Tweenie;
        var var39: (Void -> Dynamic);
        var var40: (Void -> Float);
        var var41: ((Dynamic) -> Void);
        var var42: ((Float) -> Void);
        var _tween: Tween;
        this.root.removeChildren();
        try {
            var var7: Null<Float> = 0.5;
            var var8: Null<Float> = 0.5;
            if (var8 == null) {
                var8 = 0.0;
            }
            if (var7 == null) {
                var7 = 0.0;
            }
            var hSprite: HSprite = new HSprite(this.libMonsters, this.mobId, 0, null);
            if (null != null) {
                null.addChild(hSprite);
            }
            var pivot2: SpritePivot = hSprite.pivot;
            pivot2.centerFactorX = cast(var7, Float);
            pivot2.centerFactorY = cast(var8, Float);
            pivot2.usingFactor = true;
            pivot2.isUndefined = false;
            if (null != null) {
                hSprite.smooth = null;
            }
            this.mobSprite = hSprite;
        } catch (var5:Dynamic) {
        }
        if (this.mobSprite != null) {
            var get4: LibGroup = Assets.gameElements.groups.get("miroir_a");
            if (get4 == null) {
                var24 = null;
            } else {
                var24 = get4.frames[0];
            }
            this.fdAlpha = var24;
            this.fdSprite = this.mobSprite.frameData;
            var assetsGameElements: SpriteLib = Assets.gameElements;
            if (assetsGameElements.pages.length > 1) {
                throw "Cannot access tile when there is multiple pages";
            }
            this.alphaMap = new h3d.shader.AlphaMap(assetsGameElements.pages[0].innerTex);
            (cast this.mobSprite.addShader(this.alphaMap) : h3d.shader.AlphaMap);
            var mobSpriteColor: h3d.Vector = this.mobSprite.color;
            var var95: Null<Float> = 1.0;
            if (var95 == null) {
                var95 = 1.0;
            }
            var var104: Int = Std.int(cast(var95, Float) * 255.0) << 24 | 8702694;
            mobSpriteColor.x = (var104 >> 16 & 255) / 255.0;
            mobSpriteColor.y = (var104 >> 8 & 255) / 255.0;
            mobSpriteColor.z = (var104 & 255) / 255.0;
            mobSpriteColor.w = (var104 >>> 24) / 255.0;
            if (instant) {
                this.mobSprite.alpha = 1.0;
            } else {
                tw2 = this.tw;
                var39 = () -> this.mobSprite.alpha;
                if (var39 == null) {
                    var40 = null;
                } else {
                    var40 = () -> cast(var39(), Float);
                }
                var41 = (_setV) -> this.mobSprite.alpha = cast(_setV, Float);
                var42 = var41;
                _tween = Tweenie.inlineL357(tw2, var40, var42, cast 0, 1.0, cast 1000);
                _tween.onEnd = function() {
        var cd2: tool.Cooldown;
        var cd3: tool.Cooldown;
        var get2: tool.Cooldown.CdInst;
        var var21: Float;
        var var40: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var gameHero: en.Hero = this._level.game.hero;
        var var28: String = GetText.inlineL113(Lang.t, "C'est comme si je devais encore faire quelque chose avec cette créature...", null);
        if (gameHero.life > 0 && !gameHero.destroyed) {
            gameHero.say(var28, null, null, null);
            if (gameHero.lastSay != null) {
                cd2 = gameHero.cd;
                cd3 = gameHero.cd;
                get2 = gameHero.cd.fastCheck.get(226492416);
                if (get2 == null) {
                    var21 = 0.0;
                } else {
                    var21 = get2.frames;
                }
                var40 = Math.ffloor(var21 / gameHero.cd.baseFps * 0.7 * cd3.baseFps * 1000.0) / 1000.0;
                get3 = cd2.fastCheck.get(226492416);
                if (get3 == null || var40 >= get3.frames || !false) {
                    if (var40 <= 0.0 && get3 != null) {
                        if (get3 != null) {
                            cd2.cdList.remove(get3);
                            get3.frames = 0.0;
                            cd2.fastCheck.remove(get3.k);
                        }
                    } else {
                        if (get3 != null) {
                            get3.frames = var40;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(226492416, var40);
                            cd2.fastCheck.set(226492416, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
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
            var var217: Float = assetsGameElements4.pages[0].height / assetsGameElements5.pages[0].width;
            var gameElementScaleOffsetX: Int = Std.int((var217 > 0.0 ? var217 + 0.5 : (var217 < 0.0 ? var217 - 0.5 : 0.0)));
            var assetsGameElements6: SpriteLib = Assets.gameElements;
            if (assetsGameElements6.pages.length > 1) {
                throw "Cannot access tile when there is multiple pages";
            }
            var assetsGameElements7: SpriteLib = Assets.gameElements;
            if (assetsGameElements7.pages.length > 1) {
                throw "Cannot access tile when there is multiple pages";
            }
            var var248: Float = assetsGameElements6.pages[0].width / assetsGameElements7.pages[0].height;
            var gameElementScaleOffsetY: Int = Std.int((var248 > 0.0 ? var248 + 0.5 : (var248 < 0.0 ? var248 - 0.5 : 0.0)));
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
        var var10: User;
        var byCd: tool.Cooldown;
        var byCd2: tool.Cooldown;
        var get2: tool.Cooldown.CdInst;
        var var29: Float;
        var var58: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        super.onActivate(by, longPress);
        var gameUser: User = this._level.game.user;
        if (this._level == null) {
            var10 = null;
        } else {
            var10 = this._level.game.user;
        }
        var mobs: Array<String> = gameUser.listLootableMonstersOnDifficulty(var10.br_numActivated(), cast by.blueprints);
        var rseed: Rand = new Rand(this._level.game.user.userId);
        this.mobId = rseed.arrayPick((cast mobs : Array<Dynamic>));
        if (this.mobId != null) {
            this.showMob();
        } else {
            var var45: String = GetText.inlineL113(Lang.t, "On dirait que ce miroir n'a plus rien à me montrer...", null);
            if (by.life > 0 && !by.destroyed) {
                by.say(var45, null, null, null);
                if (by.lastSay != null) {
                    byCd = by.cd;
                    byCd2 = by.cd;
                    get2 = by.cd.fastCheck.get(226492416);
                    if (get2 == null) {
                        var29 = 0.0;
                    } else {
                        var29 = get2.frames;
                    }
                    var58 = Math.ffloor(var29 / by.cd.baseFps * 0.7 * byCd2.baseFps * 1000.0) / 1000.0;
                    get3 = byCd.fastCheck.get(226492416);
                    if (get3 == null || var58 >= get3.frames || !false) {
                        if (var58 <= 0.0 && get3 != null) {
                            if (get3 != null) {
                                byCd.cdList.remove(get3);
                                get3.frames = 0.0;
                                byCd.fastCheck.remove(get3.k);
                            }
                        } else {
                            if (get3 != null) {
                                get3.frames = var58;
                            } else {
                                cdInst = new tool.Cooldown.CdInst(226492416, var58);
                                byCd.fastCheck.set(226492416, cdInst);
                                byCd.cdList.push(cdInst);
                            }
                        }
                    }
                    by.lastSay.hideBg();
                    by.lastSay.tf.set_textColor(16777215);
                }
            }
        }
    }

    public override function postUpdate(): Void {
        var var4: Float;
        var var33: Float;
        super.postUpdate();
        var mirrorOff2: HSprite = this.mirrorOff;
        mirrorOff2.posChanged = true;
        if (this.spr != null) {
            var4 = this.spr.x;
        } else {
            var4 = (this.cx + this.xr) * 24.0;
        }
        mirrorOff2.x = var4;
        mirrorOff2.posChanged = true;
        if (this.spr != null) {
            var33 = this.spr.y;
        } else {
            var33 = (this.cy + this.yr) * 24.0;
        }
        mirrorOff2.y = var33;
        if (this.mobSprite != null) {
            this.floatingY = Math.cos(Std.int(pr.Game.ME.ftime) / 60.0) * 3.0;
            this.varDX = ((this.cx + this.xr) * 24.0 - this._level.viewport.x) / 20.0;
            this.varDY = ((this.cy + this.yr) * 24.0 - this.hei * 0.5 - this._level.viewport.y) / 20.0;
            var mobSprite2: HSprite = this.mobSprite;
            mobSprite2.posChanged = true;
            mobSprite2.x = -this.varDX;
            mobSprite2.posChanged = true;
            mobSprite2.y = -this.varDY - this.floatingY;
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
            var alphaMapUvDelta__: h3d.Vector = this.alphaMap.uvDelta__;
            alphaMapUvDelta__.x = this.alphaMapDU - this.varDX;
            alphaMapUvDelta__.y = this.alphaMapDV - this.varDY;
            alphaMapUvDelta__.z = 0.0;
            alphaMapUvDelta__.w = 1.0;
            var alphaMapUvScale__: h3d.Vector = this.alphaMap.uvScale__;
            alphaMapUvScale__.x = this.alphaMapSU;
            alphaMapUvScale__.y = this.alphaMapSV;
            alphaMapUvScale__.z = 0.0;
            alphaMapUvScale__.w = 1.0;
            var root2: h2d.Object<Dynamic> = this.root;
            root2.posChanged = true;
            root2.x = (this.cx + this.xr) * 24.0;
            root2.posChanged = true;
            root2.y = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.Mirror.__eclids;
    }

    public override function getCLID(): Int {
        return en.inter.Mirror.__clid;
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
        var mobId2: String = this.mobId;
        if (mobId2 == null) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = 0;
        } else {
            var ofString2: haxe.io.Bytes = haxe.io.Bytes.ofString(mobId2, null);
            var var18: Int = ofString2.length + 1;
            if (var18 >= 0 && var18 < 128) {
                out3 = __ctx.out;
                if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                    (@:privateAccess out3.__expand(0));
                }
                b3 = (@:privateAccess out3.b);
                pos3 = (@:privateAccess out3.pos);
                @:privateAccess out3.pos = pos3 + 1;
                b3[pos3] = var18;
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
                (@:privateAccess out5.b).setI32((@:privateAccess out5.pos), var18);
                @:privateAccess out5.pos += 4;
            }
            (@:privateAccess __ctx.out.__add((@:privateAccess ofString2.b), 0, ofString2.length));
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("mobId");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PString);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.inter.Mirror.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        var v0: String;
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var5: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var11: Int = input2.get(inPos2);
        if (var11 == 128) {
            var11 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var11 == 0) {
            v0 = null;
        } else {
            v0 = __ctx.input.getString(__ctx.inPos, var11 - 1, null);
            __ctx.inPos += var11 - 1;
        }
        this.mobId = v0;
    }
}
