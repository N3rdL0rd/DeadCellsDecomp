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
    @:generated public static var __eclids: Array<Int> = [61268, 38538];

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
        if (bd.useTorchEmitter) {
            var fx: Fx = this._level.fx;
            var varA: Null<Float> = null;
            var varB: Null<Float> = null;
            var varC: Null<Float> = null;
            var emitter: Emitter = new Emitter("torch", 60);
            if (varA != null) {
                emitter.x = cast(varA, Float);
            }
            if (varB != null) {
                emitter.y = cast(varB, Float);
            }
            if (varC != null) {
                emitter.tickS = cast(varC, Float);
            }
            emitter.padding = 100;
            fx.emitters.push(emitter);
            emitter.activeCond = () -> {
        var viewport: Viewport = fx.viewport;
        var x2: Float = emitter.x;
        var y2: Float = emitter.y;
        var padding: Int = emitter.padding;
        if (viewport.x + (viewport.wid >> 1) + padding < x2 || viewport.x - (viewport.wid >> 1) - padding > x2 + emitter.wid) {
            return false;
        }
        if (viewport.y + (viewport.hei >> 1) + padding < y2 || viewport.y - (viewport.hei >> 1) - padding > y2 + emitter.hei) {
            return false;
        }
        return true;
    };
            this.fxEmitter = emitter;
            var fxEmitter: Emitter = this.fxEmitter;
            var x = (this.cx + this.xr) * 24.0;
            var varY = (this.cy + this.yr) * 24.0;
            var spr = this.spr;
            var offset: h2d.col.IPoint;
            if (!spr.destroyed && spr.lib != null && spr.groupName != null && spr.frameData != null) {
                var frameData = spr.frameData;
                spr.rawTile.setPosition(frameData.x, frameData.y);
                spr.rawTile.setSize(frameData.wid, frameData.hei);
                var realX: Float = frameData.realX;
                var realY: Float = frameData.realY;
                var realWid: Float = frameData.realWid;
                var realHei: Float = frameData.realHei;
                offset = new h2d.col.IPoint();
                if (spr.pivot.isUsingCoord()) {
                    offset.x = -Std.int(spr.pivot.coordX + realX);
                    offset.y = -Std.int(spr.pivot.coordY + realY);
                } else {
                    if (spr.pivot.isUsingFactor()) {
                        offset.x = -Std.int(realWid * spr.pivot.centerFactorX + realX);
                        offset.y = -Std.int(realHei * spr.pivot.centerFactorY + realY);
                    }
                }
            } else {
                var rawTileWidth: Float = spr.rawTile.width;
                var rawTileHeight: Float = spr.rawTile.height;
                offset = new h2d.col.IPoint();
                if (spr.pivot.isUsingCoord()) {
                    offset.x = -Std.int(spr.pivot.coordX);
                    offset.y = -Std.int(spr.pivot.coordY);
                } else {
                    if (spr.pivot.isUsingFactor()) {
                        offset.x = -Std.int(rawTileWidth * spr.pivot.centerFactorX);
                        offset.y = -Std.int(rawTileHeight * spr.pivot.centerFactorY);
                    }
                }
            }
            spr.rawTile.dx = offset.x;
            spr.rawTile.dy = offset.y;
            var varW: Null<Float> = null;
            var varH: Null<Float> = null;
            fxEmitter.x = x;
            fxEmitter.y = varY - spr.rawTile.height - 2.0;
            if (varW != null) {
                fxEmitter.wid = cast(varW, Float);
            }
            if (varH != null) {
                fxEmitter.hei = cast(varH, Float);
            }
            if (varH == null && varW != null) {
                fxEmitter.hei = cast(varW, Float);
            }
            this.fxEmitter.padding = 50;
            this.fxEmitter.tickS = 0.3;
            var flame: (Float, Float, Int) -> Void = fx.torchFlame;
            var ex: Float = this.fxEmitter.x;
            var ey: Float = this.fxEmitter.y;
            var ec: Int = bd.fxTorchEmitterColor;
            var flame2: (Void -> Void) = () -> flame(ex, ey, ec);
            this.fxEmitter.onUpdate = flame2;
        }
        this.lightSpr = bd.addLightFX(bd.fxTorch);
        var lightSpr2: HSpriteBE = this.lightSpr;
        var pivot: SpritePivot = lightSpr2.pivot;
        pivot.centerFactorX = 0.5;
        pivot.centerFactorY = 0.5;
        pivot.usingFactor = true;
        pivot.isUndefined = false;
        lightSpr2.updateTile();
        {
        var lightSpr3: HSpriteBE = this.lightSpr;
        var x = (this.cx + this.xr) * 24.0;
        var varY = (this.cy + this.yr) * 24.0;
        var spr = this.spr;
        var offset: h2d.col.IPoint;
        if (!spr.destroyed && spr.lib != null && spr.groupName != null && spr.frameData != null) {
            var frameData = spr.frameData;
            spr.rawTile.setPosition(frameData.x, frameData.y);
            spr.rawTile.setSize(frameData.wid, frameData.hei);
            var realX: Float = frameData.realX;
            var realY: Float = frameData.realY;
            var realWid: Float = frameData.realWid;
            var realHei: Float = frameData.realHei;
            offset = new h2d.col.IPoint();
            if (spr.pivot.isUsingCoord()) {
                offset.x = -Std.int(spr.pivot.coordX + realX);
                offset.y = -Std.int(spr.pivot.coordY + realY);
            } else {
                if (spr.pivot.isUsingFactor()) {
                    offset.x = -Std.int(realWid * spr.pivot.centerFactorX + realX);
                    offset.y = -Std.int(realHei * spr.pivot.centerFactorY + realY);
                }
            }
        } else {
            var rawTileWidth: Float = spr.rawTile.width;
            var rawTileHeight: Float = spr.rawTile.height;
            offset = new h2d.col.IPoint();
            if (spr.pivot.isUsingCoord()) {
                offset.x = -Std.int(spr.pivot.coordX);
                offset.y = -Std.int(spr.pivot.coordY);
            } else {
                if (spr.pivot.isUsingFactor()) {
                    offset.x = -Std.int(rawTileWidth * spr.pivot.centerFactorX);
                    offset.y = -Std.int(rawTileHeight * spr.pivot.centerFactorY);
                }
            }
        }
        spr.rawTile.dx = offset.x;
        spr.rawTile.dy = offset.y;
        lightSpr3.x = x;
        lightSpr3.y = varY - spr.rawTile.height;
        }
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
        var animManager: AnimManager = lightSpr4._animManager;
        if (!animManager.destroyed && animManager.stack.length > 0) {
            animManager.stack[animManager.stack.length - 1].speed = 0.5;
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
        {
        var light2: PointLight = this.light;
        var x = (this.cx + this.xr) * 24.0;
        var varY = (this.cy + this.yr) * 24.0;
        var spr = this.spr;
        var offset: h2d.col.IPoint;
        if (!spr.destroyed && spr.lib != null && spr.groupName != null && spr.frameData != null) {
            var frameData = spr.frameData;
            spr.rawTile.setPosition(frameData.x, frameData.y);
            spr.rawTile.setSize(frameData.wid, frameData.hei);
            var realX: Float = frameData.realX;
            var realY: Float = frameData.realY;
            var realWid: Float = frameData.realWid;
            var realHei: Float = frameData.realHei;
            offset = new h2d.col.IPoint();
            if (spr.pivot.isUsingCoord()) {
                offset.x = -Std.int(spr.pivot.coordX + realX);
                offset.y = -Std.int(spr.pivot.coordY + realY);
            } else {
                if (spr.pivot.isUsingFactor()) {
                    offset.x = -Std.int(realWid * spr.pivot.centerFactorX + realX);
                    offset.y = -Std.int(realHei * spr.pivot.centerFactorY + realY);
                }
            }
        } else {
            var rawTileWidth: Float = spr.rawTile.width;
            var rawTileHeight: Float = spr.rawTile.height;
            offset = new h2d.col.IPoint();
            if (spr.pivot.isUsingCoord()) {
                offset.x = -Std.int(spr.pivot.coordX);
                offset.y = -Std.int(spr.pivot.coordY);
            } else {
                if (spr.pivot.isUsingFactor()) {
                    offset.x = -Std.int(rawTileWidth * spr.pivot.centerFactorX);
                    offset.y = -Std.int(rawTileHeight * spr.pivot.centerFactorY);
                }
            }
        }
        spr.rawTile.dx = offset.x;
        spr.rawTile.dy = offset.y;
        light2.x = x;
        light2.y = varY - spr.rawTile.height;
        }
        this._level.lDisp.applyLightConf(this.light, "DookuCastleTorch", -1.0);
    }

    public override function onDamage(a: tool.atk.AttackData): Void {
        var item: tool.InventItem;
        var drop: en.inter.ItemDrop;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var itemKind: tool.InventItemKind;
        var enumParam: String;
        var legendAffixes: Array<{ var affix: String; }>;
        var n: Int;
        var n2: Int;
        var affix: { var affix: String; };
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var itemKind2: tool.InventItemKind;
        var n3: Int;
        var n4: Int;
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var itemKind3: tool.InventItemKind;
        var n5: Int;
        var n6: Int;
        super.kill();
        if (this.customLoot != null) {
            var toLowerCase: String = this.customLoot.toLowerCase();
            switch (toLowerCase) {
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
                                enumParam = enumParam240;
                            case Active(enumParam241):
                                enumParam = enumParam241;
                            case Talisman(enumParam242):
                                enumParam = enumParam242;
                            case BagItem(enumParam243):
                                enumParam = enumParam243;
                            case __D_Passive:
                                enumParam = null;
                            case Consumable(enumParam244):
                                enumParam = enumParam244;
                            case PreciousLoot(enumParam245):
                                enumParam = enumParam245;
                            case Meta(enumParam246):
                                enumParam = enumParam246;
                            case Perk(enumParam247):
                                enumParam = enumParam247;
                            case Skin(enumParam248):
                                enumParam = enumParam248;
                            case Head(enumParam249):
                                enumParam = enumParam249;
                            case Aspect(enumParam250):
                                enumParam = enumParam250;
                            case BossRushStatueUnlock(enumParam251):
                                enumParam = enumParam251;
                        }
                        item._itemData = dataItem.byId.get(enumParam);
                    }
                    legendAffixes = cast item._itemData.legendAffixes;
                    if (legendAffixes != null) {
                        n = 0;
                        while (true) {
                            if (n >= legendAffixes.length) {
                                break;
                            }
                            n2 = n;
                            n++;
                            affix = legendAffixes[n2];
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
                                enumParam = enumParam252;
                            case Active(enumParam253):
                                enumParam = enumParam253;
                            case Talisman(enumParam254):
                                enumParam = enumParam254;
                            case BagItem(enumParam255):
                                enumParam = enumParam255;
                            case __D_Passive:
                                enumParam = null;
                            case Consumable(enumParam256):
                                enumParam = enumParam256;
                            case PreciousLoot(enumParam257):
                                enumParam = enumParam257;
                            case Meta(enumParam258):
                                enumParam = enumParam258;
                            case Perk(enumParam259):
                                enumParam = enumParam259;
                            case Skin(enumParam260):
                                enumParam = enumParam260;
                            case Head(enumParam261):
                                enumParam = enumParam261;
                            case Aspect(enumParam262):
                                enumParam = enumParam262;
                            case BossRushStatueUnlock(enumParam263):
                                enumParam = enumParam263;
                        }
                        item._itemData = dataItem2.byId.get(enumParam);
                    }
                    legendAffixes = cast item._itemData.legendAffixes;
                    if (legendAffixes != null) {
                        n3 = 0;
                        while (true) {
                            if (n3 >= legendAffixes.length) {
                                break;
                            }
                            n4 = n3;
                            n3++;
                            affix = legendAffixes[n4];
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
                                enumParam = enumParam264;
                            case Active(enumParam265):
                                enumParam = enumParam265;
                            case Talisman(enumParam266):
                                enumParam = enumParam266;
                            case BagItem(enumParam267):
                                enumParam = enumParam267;
                            case __D_Passive:
                                enumParam = null;
                            case Consumable(enumParam268):
                                enumParam = enumParam268;
                            case PreciousLoot(enumParam269):
                                enumParam = enumParam269;
                            case Meta(enumParam270):
                                enumParam = enumParam270;
                            case Perk(enumParam271):
                                enumParam = enumParam271;
                            case Skin(enumParam272):
                                enumParam = enumParam272;
                            case Head(enumParam273):
                                enumParam = enumParam273;
                            case Aspect(enumParam274):
                                enumParam = enumParam274;
                            case BossRushStatueUnlock(enumParam275):
                                enumParam = enumParam275;
                        }
                        item._itemData = dataItem3.byId.get(enumParam);
                    }
                    legendAffixes = cast item._itemData.legendAffixes;
                    if (legendAffixes != null) {
                        n5 = 0;
                        while (true) {
                            if (n5 >= legendAffixes.length) {
                                break;
                            }
                            n6 = n5;
                            n5++;
                            affix = legendAffixes[n6];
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

    public override function getEntityCLIDS(): Array<Int> {
        return en.VaniaTorch.__eclids;
    }
}
