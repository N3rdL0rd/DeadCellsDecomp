// This file has been completely decompiled.
package en;

import level.BiomeDisp;
import libs.heaps.Emitter;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.HSpriteBE;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpritePivot;
import light.PointLight;

enum __ClosureCtx_8229 {
    Ctx(arg0: ((Float, Float, Int) -> Void), arg1: Float, arg2: Float, arg3: Int);
}

class VaniaTorch extends Entity {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.VaniaTorch);
    public static var __eclids: Array<Int> = [61268, 38538];

    public var fxEmitter: Emitter;
    public var lightSpr: HSpriteBE;
    public var light: PointLight;
    public var customLoot: String;

    public function new(lvl: pr.Level, px: Int, py: Int, customId: String) {
        super(lvl, Std.int(px * 0.041666666666666664), Std.int(py * 0.041666666666666664));
        super.setPosPixel(px, py);
        this.hei = 48.0;
        this.radius = 24.0;
        super.set_team(this._level.teamMob);
        super.set_targetable(true);
        this.hasEntityTouchChecks = false;
        super.disableAllPhysics();
        super.setAffectS(25, 99999.0);
        super.setAffectS(80, 99999.0);
        super.setAffectResist(8, 1.0);
        var customIdElements: Array<String> = customId.split("_");
        if (customIdElements.length >= 2) {
            this.customLoot = customIdElements[1];
        } else {
            this.customLoot = null;
        }
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.common, "torch", 0.5, 1.0, Const.DP_ROOM_WALLS, null, null, null);
        var bd: BiomeDisp = (cast this._level.lDisp : BiomeDisp);
        var var5: Float;
        if (bd.useTorchEmitter) {
            var fx: Fx = this._level.fx;
            var emitter: Emitter = new Emitter("torch", 60);
            if (null != null) {
                emitter.x = cast(null, Float);
            }
            if (null != null) {
                emitter.y = cast(null, Float);
            }
            if (null != null) {
                emitter.tickS = cast(null, Float);
            }
            emitter.padding = 100;
            fx.emitters.push(emitter);
            emitter.activeCond = () -> {
        var var44: Float;
        var hei2: Float;
        var viewport2: Viewport = fx.viewport;
        var x2: Float = emitter.x;
        var y2: Float = emitter.y;
        var padding2: Int = emitter.padding;
        if (!(viewport2.x + (viewport2.wid >> 1) + padding2 < x2)) {
            var var25: Float = viewport2.x - (viewport2.wid >> 1) - padding2;
            var wid2: Float = emitter.wid;
            if (x2 + wid2 >= var25) {
                if (!(viewport2.y + (viewport2.hei >> 1) + padding2 < y2)) {
                    var44 = viewport2.y - (viewport2.hei >> 1) - padding2;
                    hei2 = emitter.hei;
                    if (y2 + hei2 >= var44) {
                        return true;
                    }
                }
                return false;
            }
        }
        return false;
    };
            this.fxEmitter = emitter;
            var fxEmitter2: Emitter = this.fxEmitter;
            var5 = (this.cx + this.xr) * 24.0;
            var var72: Float = this.cy + this.yr;
            var spr2: HSprite = this.spr;
            var var34: h2d.col.IPoint;
            if (!spr2.destroyed && spr2.lib != null && spr2.groupName != null && spr2.frameData != null) {
                var frameData2: FrameData;
                frameData2 = spr2.frameData;
                spr2.rawTile.setPosition(frameData2.x, frameData2.y);
                spr2.rawTile.setSize(frameData2.wid, frameData2.hei);
                var realX2: Float;
                realX2 = frameData2.realX;
                var realY2: Float;
                realY2 = frameData2.realY;
                var realWid2: Float;
                realWid2 = frameData2.realWid;
                var realHei2: Float;
                realHei2 = frameData2.realHei;
                var34 = new h2d.col.IPoint();
                if (!spr2.pivot.isUndefined && !spr2.pivot.usingFactor) {
                    var34.x = -Std.int(spr2.pivot.coordX + realX2);
                    var34.y = -Std.int(spr2.pivot.coordY + realY2);
                } else {
                    if (!spr2.pivot.isUndefined && spr2.pivot.usingFactor) {
                        var34.x = -Std.int(realWid2 * spr2.pivot.centerFactorX + realX2);
                        var34.y = -Std.int(realHei2 * spr2.pivot.centerFactorY + realY2);
                    }
                }
            } else {
                var rawTileWidth: Float;
                rawTileWidth = spr2.rawTile.width;
                var rawTileHeight: Float;
                rawTileHeight = spr2.rawTile.height;
                var34 = new h2d.col.IPoint();
                if (!spr2.pivot.isUndefined && !spr2.pivot.usingFactor) {
                    var34.x = -Std.int(spr2.pivot.coordX);
                    var34.y = -Std.int(spr2.pivot.coordY);
                } else {
                    if (!spr2.pivot.isUndefined && spr2.pivot.usingFactor) {
                        var34.x = -Std.int(rawTileWidth * spr2.pivot.centerFactorX);
                        var34.y = -Std.int(rawTileHeight * spr2.pivot.centerFactorY);
                    }
                }
            }
            spr2.rawTile.dx = var34.x;
            spr2.rawTile.dy = var34.y;
            fxEmitter2.x = var5;
            fxEmitter2.y = var72 * 24.0 - spr2.rawTile.height - 2.0;
            if (null != null) {
                fxEmitter2.wid = cast(null, Float);
            }
            if (null != null) {
                fxEmitter2.hei = cast(null, Float);
            }
            if (null == null && null != null) {
                fxEmitter2.hei = cast(null, Float);
            }
            this.fxEmitter.padding = 50;
            this.fxEmitter.tickS = 0.3;
            var var45: (Void -> Void) = () -> __anon_21583(__ClosureCtx_8229.Ctx(fx.torchFlame, this.fxEmitter.x, this.fxEmitter.y, bd.fxTorchEmitterColor));
            this.fxEmitter.onUpdate = var45;
        }
        this.lightSpr = bd.addLightFX(bd.fxTorch);
        var lightSpr2: HSpriteBE = this.lightSpr;
        var pivot2: SpritePivot = lightSpr2.pivot;
        pivot2.centerFactorX = 0.5;
        pivot2.centerFactorY = 0.5;
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        lightSpr2.updateTile();
        var lightSpr3: HSpriteBE = this.lightSpr;
        var5 = (this.cx + this.xr) * 24.0;
        var var175: Float = this.cy + this.yr;
        var spr3: HSprite = this.spr;
        var var198: h2d.col.IPoint;
        if (!spr3.destroyed && spr3.lib != null && spr3.groupName != null && spr3.frameData != null) {
            var frameData3: FrameData = spr3.frameData;
            spr3.rawTile.setPosition(frameData3.x, frameData3.y);
            spr3.rawTile.setSize(frameData3.wid, frameData3.hei);
            var realX3: Float = frameData3.realX;
            var realY3: Float = frameData3.realY;
            var realWid3: Float = frameData3.realWid;
            var realHei3: Float = frameData3.realHei;
            var198 = new h2d.col.IPoint();
            if (!spr3.pivot.isUndefined && !spr3.pivot.usingFactor) {
                var198.x = -Std.int(spr3.pivot.coordX + realX3);
                var198.y = -Std.int(spr3.pivot.coordY + realY3);
            } else {
                if (!spr3.pivot.isUndefined && spr3.pivot.usingFactor) {
                    var198.x = -Std.int(realWid3 * spr3.pivot.centerFactorX + realX3);
                    var198.y = -Std.int(realHei3 * spr3.pivot.centerFactorY + realY3);
                }
            }
        } else {
            var rawTileWidth2: Float = spr3.rawTile.width;
            var rawTileHeight2: Float = spr3.rawTile.height;
            var198 = new h2d.col.IPoint();
            if (!spr3.pivot.isUndefined && !spr3.pivot.usingFactor) {
                var198.x = -Std.int(spr3.pivot.coordX);
                var198.y = -Std.int(spr3.pivot.coordY);
            } else {
                if (!spr3.pivot.isUndefined && spr3.pivot.usingFactor) {
                    var198.x = -Std.int(rawTileWidth2 * spr3.pivot.centerFactorX);
                    var198.y = -Std.int(rawTileHeight2 * spr3.pivot.centerFactorY);
                }
            }
        }
        spr3.rawTile.dx = var198.x;
        spr3.rawTile.dy = var198.y;
        lightSpr3.x = var5;
        lightSpr3.y = var175 * 24.0 - spr3.rawTile.height;
        var lightSpr4: HSpriteBE = this.lightSpr;
        if (lightSpr4._animManager == null) {
            lightSpr4._animManager = new AnimManager(lightSpr4);
            if (lightSpr4.batch != null) {
                lightSpr4.batch.hasUpdate = true;
            }
            if (lightSpr4.onAnimManAlloc != null) {
                lightSpr4.onAnimManAlloc(lightSpr4._animManager);
            }
        }
        var var275: AnimManager = lightSpr4._animManager;
        if (!var275.destroyed && var275.stack.length > 0) {
            var275.stack[var275.stack.length - 1].speed = 0.5;
        }
        this.lightSpr.a = 0.5;
        var lightSpr5: HSpriteBE = this.lightSpr;
        if (lightSpr5._animManager == null) {
            lightSpr5._animManager = new AnimManager(lightSpr5);
            if (lightSpr5.batch != null) {
                lightSpr5.batch.hasUpdate = true;
            }
            if (lightSpr5.onAnimManAlloc != null) {
                lightSpr5.onAnimManAlloc(lightSpr5._animManager);
            }
        }
        lightSpr5._animManager.unsync();
        this.light = new PointLight(null);
        this._level.scroller.addChildAt(this.light, Const.DP_ROOM_BACK_FX);
        var light2: PointLight = this.light;
        var5 = (this.cx + this.xr) * 24.0;
        var var309: Float = this.cy + this.yr;
        var spr4: HSprite = this.spr;
        var var332: h2d.col.IPoint;
        if (!spr4.destroyed && spr4.lib != null && spr4.groupName != null && spr4.frameData != null) {
            var frameData4: FrameData = spr4.frameData;
            spr4.rawTile.setPosition(frameData4.x, frameData4.y);
            spr4.rawTile.setSize(frameData4.wid, frameData4.hei);
            var realX4: Float = frameData4.realX;
            var realY4: Float = frameData4.realY;
            var realWid4: Float = frameData4.realWid;
            var realHei4: Float = frameData4.realHei;
            var332 = new h2d.col.IPoint();
            if (!spr4.pivot.isUndefined && !spr4.pivot.usingFactor) {
                var332.x = -Std.int(spr4.pivot.coordX + realX4);
                var332.y = -Std.int(spr4.pivot.coordY + realY4);
            } else {
                if (!spr4.pivot.isUndefined && spr4.pivot.usingFactor) {
                    var332.x = -Std.int(realWid4 * spr4.pivot.centerFactorX + realX4);
                    var332.y = -Std.int(realHei4 * spr4.pivot.centerFactorY + realY4);
                }
            }
        } else {
            var rawTileWidth3: Float = spr4.rawTile.width;
            var rawTileHeight3: Float = spr4.rawTile.height;
            var332 = new h2d.col.IPoint();
            if (!spr4.pivot.isUndefined && !spr4.pivot.usingFactor) {
                var332.x = -Std.int(spr4.pivot.coordX);
                var332.y = -Std.int(spr4.pivot.coordY);
            } else {
                if (!spr4.pivot.isUndefined && spr4.pivot.usingFactor) {
                    var332.x = -Std.int(rawTileWidth3 * spr4.pivot.centerFactorX);
                    var332.y = -Std.int(rawTileHeight3 * spr4.pivot.centerFactorY);
                }
            }
        }
        spr4.rawTile.dx = var332.x;
        spr4.rawTile.dy = var332.y;
        light2.posChanged = true;
        light2.x = var5;
        light2.posChanged = true;
        light2.y = var309 * 24.0 - spr4.rawTile.height;
        this._level.lDisp.applyLightConf(this.light, "DookuCastleTorch", -1.0);
    }

    public override function onDamage(a: tool.atk.AttackData): Void {
        var item: tool.InventItem;
        var drop: en.inter.ItemDrop;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var itemKind: tool.InventItemKind;
        var var26: String = "";
        var legendAffixes: Array<{ var affix: String; }>;
        var var167: Int;
        var var169: Int;
        var affix: { var affix: String; };
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var itemKind2: tool.InventItemKind;
        var var211: Int;
        var var213: Int;
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var itemKind3: tool.InventItemKind;
        var var256: Int;
        var var258: Int;
        super.kill();
        if (this.customLoot != null) {
            var toLowerCase2: String = this.customLoot.toLowerCase();
            switch (toLowerCase2) {
                case "big":
                    en.Loot.create(LootType.Heart(true), this._level, this.cx, this.cy - 1);
                case "bouncingstone":
                    item = tool.InventItem.fromItem("BouncingStone", 1);
                    item.addAffix("Colorless");
                    drop = new en.inter.ItemDrop(this._level, this.cx, this.cy, item, true, false);
                    drop.init();
                    drop.onDropAsLoot();
                case "cross":
                    item = tool.InventItem.fromItem("RichterCross", 1);
                    item.addAffix("Colorless");
                    drop = new en.inter.ItemDrop(this._level, this.cx, this.cy, item, true, false);
                    drop.init();
                    drop.onDropAsLoot();
                case "holywater":
                    item = tool.InventItem.fromItem("HolyWater", 1);
                    item.addAffix("Colorless");
                    drop = new en.inter.ItemDrop(this._level, this.cx, this.cy, item, true, false);
                    drop.init();
                    drop.onDropAsLoot();
                case "largefood":
                    item = tool.InventItem.fromItem("LargeCastlevania", null);
                    drop = new en.inter.ItemDrop(this._level, this.cx, this.cy, item, true, false);
                    drop.init();
                    drop.onDropAsLoot();
                case "legendbouncingstone":
                    item = tool.InventItem.fromItem("BouncingStone", 1);
                    item.addAffix("Colorless");
                    item.addAffix("Legendary");
                    if (item._itemData == null) {
                        dataItem = Data.item;
                        itemKind = item.kind;
                        switch (itemKind) {
                            case Weapon(enumParam240):
                                var26 = enumParam240;
                            case Active(enumParam241):
                                var26 = enumParam241;
                            case Talisman(enumParam242):
                                var26 = enumParam242;
                            case BagItem(enumParam243):
                                var26 = enumParam243;
                            case __D_Passive:
                                var26 = null;
                            case Consumable(enumParam244):
                                var26 = enumParam244;
                            case PreciousLoot(enumParam245):
                                var26 = enumParam245;
                            case Meta(enumParam246):
                                var26 = enumParam246;
                            case Perk(enumParam247):
                                var26 = enumParam247;
                            case Skin(enumParam248):
                                var26 = enumParam248;
                            case Head(enumParam249):
                                var26 = enumParam249;
                            case Aspect(enumParam250):
                                var26 = enumParam250;
                            case BossRushStatueUnlock(enumParam251):
                                var26 = enumParam251;
                        }
                        item._itemData = dataItem.byId.get(var26);
                    }
                    legendAffixes = cast item._itemData.legendAffixes;
                    if (legendAffixes != null) {
                        var167 = 0;
                        while (true) {
                            if (var167 >= legendAffixes.length) {
                                break;
                            }
                            var169 = var167;
                            var167++;
                            affix = legendAffixes[var169];
                            item.addAffix(affix.affix, true);
                        }
                    }
                    drop = new en.inter.ItemDrop(this._level, this.cx, this.cy, item, true, false);
                    drop.init();
                    drop.onDropAsLoot();
                case "legendcross":
                    item = tool.InventItem.fromItem("RichterCross", 1);
                    item.addAffix("Colorless");
                    item.addAffix("Legendary");
                    if (item._itemData == null) {
                        dataItem2 = Data.item;
                        itemKind2 = item.kind;
                        switch (itemKind2) {
                            case Weapon(enumParam252):
                                var26 = enumParam252;
                            case Active(enumParam253):
                                var26 = enumParam253;
                            case Talisman(enumParam254):
                                var26 = enumParam254;
                            case BagItem(enumParam255):
                                var26 = enumParam255;
                            case __D_Passive:
                                var26 = null;
                            case Consumable(enumParam256):
                                var26 = enumParam256;
                            case PreciousLoot(enumParam257):
                                var26 = enumParam257;
                            case Meta(enumParam258):
                                var26 = enumParam258;
                            case Perk(enumParam259):
                                var26 = enumParam259;
                            case Skin(enumParam260):
                                var26 = enumParam260;
                            case Head(enumParam261):
                                var26 = enumParam261;
                            case Aspect(enumParam262):
                                var26 = enumParam262;
                            case BossRushStatueUnlock(enumParam263):
                                var26 = enumParam263;
                        }
                        item._itemData = dataItem2.byId.get(var26);
                    }
                    legendAffixes = cast item._itemData.legendAffixes;
                    if (legendAffixes != null) {
                        var211 = 0;
                        while (true) {
                            if (var211 >= legendAffixes.length) {
                                break;
                            }
                            var213 = var211;
                            var211++;
                            affix = legendAffixes[var213];
                            item.addAffix(affix.affix, true);
                        }
                    }
                    drop = new en.inter.ItemDrop(this._level, this.cx, this.cy, item, true, false);
                    drop.init();
                    drop.onDropAsLoot();
                case "legendholywater":
                    item = tool.InventItem.fromItem("HolyWater", 1);
                    item.addAffix("Colorless");
                    item.addAffix("Legendary");
                    if (item._itemData == null) {
                        dataItem3 = Data.item;
                        itemKind3 = item.kind;
                        switch (itemKind3) {
                            case Weapon(enumParam264):
                                var26 = enumParam264;
                            case Active(enumParam265):
                                var26 = enumParam265;
                            case Talisman(enumParam266):
                                var26 = enumParam266;
                            case BagItem(enumParam267):
                                var26 = enumParam267;
                            case __D_Passive:
                                var26 = null;
                            case Consumable(enumParam268):
                                var26 = enumParam268;
                            case PreciousLoot(enumParam269):
                                var26 = enumParam269;
                            case Meta(enumParam270):
                                var26 = enumParam270;
                            case Perk(enumParam271):
                                var26 = enumParam271;
                            case Skin(enumParam272):
                                var26 = enumParam272;
                            case Head(enumParam273):
                                var26 = enumParam273;
                            case Aspect(enumParam274):
                                var26 = enumParam274;
                            case BossRushStatueUnlock(enumParam275):
                                var26 = enumParam275;
                        }
                        item._itemData = dataItem3.byId.get(var26);
                    }
                    legendAffixes = cast item._itemData.legendAffixes;
                    if (legendAffixes != null) {
                        var256 = 0;
                        while (true) {
                            if (var256 >= legendAffixes.length) {
                                break;
                            }
                            var258 = var256;
                            var256++;
                            affix = legendAffixes[var258];
                            item.addAffix(affix.affix, true);
                        }
                    }
                    drop = new en.inter.ItemDrop(this._level, this.cx, this.cy, item, true, false);
                    drop.init();
                    drop.onDropAsLoot();
                case "smallfood":
                    item = tool.InventItem.fromItem("SmallCastlevania", null);
                    drop = new en.inter.ItemDrop(this._level, this.cx, this.cy, item, true, false);
                    drop.init();
                    drop.onDropAsLoot();
                case "throwingaxe":
                    item = tool.InventItem.fromItem("ThrowingAxe", 1);
                    item.addAffix("Colorless");
                    drop = new en.inter.ItemDrop(this._level, this.cx, this.cy, item, true, false);
                    drop.init();
                    drop.onDropAsLoot();
                default:
                    en.Loot.create(LootType.Heart(false), this._level, this.cx, this.cy - 1);
            }
        } else {
            en.Loot.create(LootType.Heart(false), this._level, this.cx, this.cy - 1);
        }
    }

    public override function disposeGfx(): Void {
        super.disposeGfx();
        for (al in this._level.lDisp.animatedLights) {
            if (al.light == this.light) {
                this._level.lDisp.animatedLights.remove(al);
                break;
            }
        }
        this.fxEmitter.dispose();
        this.lightSpr.remove();
        var light2: PointLight = this.light;
        if (light2 != null && light2.parent != null) {
            light2.parent.removeChild(light2);
        }
    }

    public override function getCLID(): Int {
        return en.VaniaTorch.__clid;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.VaniaTorch.__eclids;
    }

    public static function __anon_21583(f: __ClosureCtx_8229): Void {
        (switch (f) { case __ClosureCtx_8229.Ctx(__param, _, _, _): __param; })((switch (f) { case __ClosureCtx_8229.Ctx(_, __param, _, _): __param; }), (switch (f) { case __ClosureCtx_8229.Ctx(_, _, __param, _): __param; }), (switch (f) { case __ClosureCtx_8229.Ctx(_, _, _, __param): __param; }));
    }
}
