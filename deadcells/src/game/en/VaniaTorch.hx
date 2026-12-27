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
        var varY: Float;
        var spr: HSprite;
        var frameData: FrameData;
        var offset: h2d.col.IPoint;
        var realX: Float;
        var realY: Float;
        var realWid: Float;
        var realHei: Float;
        var rawTileWidth: Float;
        var rawTileHeight: Float;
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
        var viewport2: Viewport = fx.viewport;
        var x2: Float = emitter.x;
        var y2: Float = emitter.y;
        var padding2: Int = emitter.padding;
        if (viewport2.x + (viewport2.wid >> 1) + padding2 < x2) {
            return false;
        }
        if (x2 + emitter.wid < viewport2.x - (viewport2.wid >> 1) - padding2) {
            return false;
        }
        if (viewport2.y + (viewport2.hei >> 1) + padding2 < y2) {
            return false;
        }
        if (y2 + emitter.hei < viewport2.y - (viewport2.hei >> 1) - padding2) {
            return false;
        }
        return true;
    };
            this.fxEmitter = emitter;
            var fxEmitter2: Emitter = this.fxEmitter;
            var5 = (this.cx + this.xr) * 24.0;
            varY = (this.cy + this.yr) * 24.0;
            spr = this.spr;
            if (!spr.destroyed && spr.lib != null && spr.groupName != null && spr.frameData != null) {
                frameData = spr.frameData;
                spr.rawTile.setPosition(frameData.x, frameData.y);
                spr.rawTile.setSize(frameData.wid, frameData.hei);
                realX = frameData.realX;
                realY = frameData.realY;
                realWid = frameData.realWid;
                realHei = frameData.realHei;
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
                rawTileWidth = spr.rawTile.width;
                rawTileHeight = spr.rawTile.height;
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
            fxEmitter2.x = var5;
            fxEmitter2.y = varY - spr.rawTile.height - 2.0;
            if (varW != null) {
                fxEmitter2.wid = cast(varW, Float);
            }
            if (varH != null) {
                fxEmitter2.hei = cast(varH, Float);
            }
            if (varH == null && varW != null) {
                fxEmitter2.hei = cast(varW, Float);
            }
            this.fxEmitter.padding = 50;
            this.fxEmitter.tickS = 0.3;
            var flame: (Float, Float, Int) -> Void = fx.torchFlame;
            var ex: Float = this.fxEmitter.x;
            var ey: Float = this.fxEmitter.y;
            var ec: Int = bd.fxTorchEmitterColor;
            var var45: (Void -> Void) = () -> flame(ex, ey, ec);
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
        varY = (this.cy + this.yr) * 24.0;
        spr = this.spr;
        if (!spr.destroyed && spr.lib != null && spr.groupName != null && spr.frameData != null) {
            frameData = spr.frameData;
            spr.rawTile.setPosition(frameData.x, frameData.y);
            spr.rawTile.setSize(frameData.wid, frameData.hei);
            realX = frameData.realX;
            realY = frameData.realY;
            realWid = frameData.realWid;
            realHei = frameData.realHei;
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
            rawTileWidth = spr.rawTile.width;
            rawTileHeight = spr.rawTile.height;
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
        lightSpr3.x = var5;
        lightSpr3.y = varY - spr.rawTile.height;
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
        varY = (this.cy + this.yr) * 24.0;
        spr = this.spr;
        if (!spr.destroyed && spr.lib != null && spr.groupName != null && spr.frameData != null) {
            frameData = spr.frameData;
            spr.rawTile.setPosition(frameData.x, frameData.y);
            spr.rawTile.setSize(frameData.wid, frameData.hei);
            realX = frameData.realX;
            realY = frameData.realY;
            realWid = frameData.realWid;
            realHei = frameData.realHei;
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
            rawTileWidth = spr.rawTile.width;
            rawTileHeight = spr.rawTile.height;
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
        light2.posChanged = true;
        light2.x = var5;
        light2.posChanged = true;
        light2.y = varY - spr.rawTile.height;
        this._level.lDisp.applyLightConf(this.light, "DookuCastleTorch", -1.0);
    }

    public override function onDamage(a: tool.atk.AttackData): Void {
        var item: tool.InventItem;
        var drop: en.inter.ItemDrop;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var itemKind: tool.InventItemKind;
        var var26: String;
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
