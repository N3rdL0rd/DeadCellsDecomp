// This file has been completely decompiled.
package en;

import level.BiomeDisp;
import libs.heaps.HParticle.Emitter;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.HSpriteBE;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpritePivot;
import light.PointLight;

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
            var e: Emitter = new Emitter("torch", 60);
            if (varA != null) {
                e.x = cast(varA, Float);
            }
            if (varB != null) {
                e.y = cast(varB, Float);
            }
            if (varC != null) {
                e.tickS = cast(varC, Float);
            }
            e.padding = 100;
            fx.emitters.push(e);
            e.activeCond = () -> {
        var viewport: Viewport = fx.viewport;
        var x2: Float = e.x;
        var y2: Float = e.y;
        var padding: Int = e.padding;
        if (viewport.x + (viewport.wid >> 1) + padding < x2 || viewport.x - (viewport.wid >> 1) - padding > x2 + e.wid) {
            return false;
        }
        if (viewport.y + (viewport.hei >> 1) + padding < y2 || viewport.y - (viewport.hei >> 1) - padding > y2 + e.hei) {
            return false;
        }
        return true;
    };
            this.fxEmitter = e;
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
            var f: (Float, Float, Int) -> Void = fx.torchFlame;
            var x2: Float = this.fxEmitter.x;
            var y: Float = this.fxEmitter.y;
            var c: Int = bd.fxTorchEmitterColor;
            var flame2: (Void -> Void) = () -> f(x2, y, c);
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
        var legendAffixes: Array<Data.Item_legendAffixes>;
        var n: Int;
        var idx: Int;
        var affix: Data.Item_legendAffixes;
        var n3: Int;
        var idx2: Int;
        var n5: Int;
        var idx3: Int;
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
                    legendAffixes = item.getItemData().legendAffixes;
                    if (legendAffixes != null) {
                        n = 0;
                        while (true) {
                            if (n >= legendAffixes.length) {
                                break;
                            }
                            idx = n;
                            n++;
                            affix = legendAffixes[idx];
                            item.addAffix(affix.affixId.toString(), true);
                        }
                    }
                    drop = new en.inter.ItemDrop(this._level, this.cx, this.cy, item, true, false);
                    drop.init();
                    drop.onDropAsLoot();
                case "legendcross":
                    item = tool.InventItem.fromItem("RichterCross", 1);
                    item.addAffix("Colorless");
                    item.addAffix("Legendary");
                    legendAffixes = item.getItemData().legendAffixes;
                    if (legendAffixes != null) {
                        n3 = 0;
                        while (true) {
                            if (n3 >= legendAffixes.length) {
                                break;
                            }
                            idx2 = n3;
                            n3++;
                            affix = legendAffixes[idx2];
                            item.addAffix(affix.affixId.toString(), true);
                        }
                    }
                    drop = new en.inter.ItemDrop(this._level, this.cx, this.cy, item, true, false);
                    drop.init();
                    drop.onDropAsLoot();
                case "legendholywater":
                    item = tool.InventItem.fromItem("HolyWater", 1);
                    item.addAffix("Colorless");
                    item.addAffix("Legendary");
                    legendAffixes = item.getItemData().legendAffixes;
                    if (legendAffixes != null) {
                        n5 = 0;
                        while (true) {
                            if (n5 >= legendAffixes.length) {
                                break;
                            }
                            idx3 = n5;
                            n5++;
                            affix = legendAffixes[idx3];
                            item.addAffix(affix.affixId.toString(), true);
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
