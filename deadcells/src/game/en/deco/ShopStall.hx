// This file has been completely decompiled.
package en.deco;

import level.MerchantType;
import libs.heaps.slib.AnimManager.SpriteLib;
import light.PointLight;
import shader.GlowKey;
class ShopStall extends en.Deco {
    public static var __eclids: Array<Int> = [3732, 56110, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.deco.ShopStall);

    public var type: MerchantType;
    public var lights: Array<tool.EntityLight>;
    public var lightFlickers: Array<Null<Bool>>;

    public function new(lvl: pr.Level, x: Int, y: Int, dir: Int, type: MerchantType) {
        super(lvl, x, y);
        this.type = type;
        var var7: Int = (dir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var7) {
            this.onDirChange(var7);
        }
        this.dir = var7;
        if (type == MerchantType.Heals) {
            var e: Entity = this;
            var var17: Int = (e.dir * -1 >= 0 ? 1 : -1);
            if (e.onDirChange != null && e.dir != var17) {
                e.onDirChange(var17);
            }
            e.dir = var17;
        }
        this.onScreenPadding = 300;
    }

    public override function initGfx(): Void {
        var var410: String;
        var lightDat: Array<{ var c: Int; var x: Int; var y: Int; }>;
        var el: tool.EntityLight;
        var var186: Int;
        var elL: PointLight;
        super.initGfx();
        switch (this.type) {
            case Mini:
                throw "Should not happen";
            case Actives:
                var410 = "secretShop";
            case Heals:
                var410 = "secretShopHealBack";
            case Weapons:
                var410 = "secretShopWeapon";
            case Talismans:
                var410 = "secretShopWeapon";
        }
        var slib: SpriteLib = Assets.common;
        var norm: h3d.mat.Texture = Assets.common.getNormalMapFromGroup(var410);
        super.initSprite(slib, var410, 0.5, 1.0, Const.DP_ROOM_BACK_DECO, true, 0.75, norm);
        if (this.type == MerchantType.Heals) {
            this._level.lDisp.applyLayerConf(this.spr, "MainBackWalls");
        } else {
            this._level.lDisp.applyLayerConf(this.spr, "MainBackProps");
        }
        this.spr.blendMode = h2d.BlendMode.None;
        var var70: Int = Type.enumIndex(this.type);
        switch (var70) {
            case 1:
                lightDat = ([{ x: 24, y: 174, c: 12555857 }, { x: 115, y: 162, c: 13619151 }, { x: 180, y: 147, c: 11908498 }, { x: 328, y: 142, c: 16777215 }, { x: 484, y: 175, c: 16762988 }] : Array<{ var c: Int; var x: Int; var y: Int; }>);
            case 2:
                lightDat = ([{ x: 78, y: 170, c: 16734371 }, { x: 232, y: 122, c: 16728097 }, { x: 320, y: 90, c: 6874829 }, { x: 332, y: 214, c: 16756560 }, { x: 434, y: 190, c: 6874829 }] : Array<{ var c: Int; var x: Int; var y: Int; }>);
            case 3, 4:
                lightDat = ([{ x: 192, y: 79, c: 2876666 }, { x: 8, y: 178, c: 2876666 }, { x: 405, y: 92, c: 2876666 }] : Array<{ var c: Int; var x: Int; var y: Int; }>);
            default:
                lightDat = ([] : Array<{ var c: Int; var x: Int; var y: Int; }>);
        }
        if (this.type == MerchantType.Weapons || this.type == MerchantType.Talismans) {
            var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = ([{ inner: 16725504, animationTextureMask: (cast hxd.Res.get_loader().loadCache("rgbCloud.png", hxd.res.Image) : hxd.res.Image).toTexture(), animationScale: new h3d.Vector(cast 10, cast 10) }] : Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>);
            var s: GlowKey = new GlowKey(colorsData);
            (cast this.spr.addShader(s) : GlowKey);
        }
        var wid: Int = this.spr.frameData.realWid;
        var hei: Int = this.spr.frameData.realHei;
        this.hei = hei;
        this.lights = ([] : Array<tool.EntityLight>);
        this.lightFlickers = cast ([] : Array<Bool>);
        for (l in lightDat) {
            el = super.createLight(l.c, cast 2, cast 7, 0.1);
            el.offX = (this.dir < 0 ? wid - l.x : l.x) - (wid >> 1);
            el.offY = l.y - (hei >> 1);
            el.invalidateDebug = true;
            elL = el.l;
            el.l.depth = 0.3;
            el.update(1.0);
            this.lights.push(el);
            this.lightFlickers.push(false);
        }
    }

    public override function postUpdate(): Void {
        var updateFlicker: Bool;
        var l: tool.EntityLight;
        var offset: Int;
        var intensity: Float;
        var var97: Float;
        var var230: Float;
        super.postUpdate();
        var var2: Int = Type.enumIndex(this.type);
        switch (var2) {
            case 1:
                updateFlicker = false;
                if (!this.cd.fastCheck.exists(866123776)) {
                    this.cd._setF(866123776, 120.0 / (1000.0 / this.cd.baseFps), false);
                    updateFlicker = true;
                }
                for (i in 0...this.lights.length) {
                    l = this.lights[i];
                    offset = i * 256;
                    intensity = (0.5 + Math.cos(offset + pr.Game.ME.ftime * 0.05) * 0.5) * (0.5 + Math.sin(offset + pr.Game.ME.ftime * 0.033) * 0.5);
                    intensity = (0.75 + intensity * 0.25) * 2.0;
                    if (updateFlicker) {
                        (cast this.lightFlickers : Array<Bool>)[i] = Math.random() > 0.5;
                    }
                    var97 = intensity * ((cast this.lightFlickers : Array<Bool>)[i] ? 0.95 : 1.0);
                    intensity = var97;
                    l.invalidateDebug = true;
                    l.l.shader.intensity__ = var97 * l.globalAlpha;
                    l.intensity = intensity;
                }
            case 2:
                for (i in 0...this.lights.length) {
                    l = this.lights[i];
                    offset = i * 256;
                    intensity = (0.5 + Math.cos(offset + pr.Game.ME.ftime * 0.05) * 0.5) * (0.5 + Math.sin(offset + pr.Game.ME.ftime * 0.033) * 0.5);
                    intensity = (0.75 + intensity * 0.25) * 3.0;
                    l.invalidateDebug = true;
                    l.l.shader.intensity__ = intensity * l.globalAlpha;
                    l.intensity = intensity;
                }
            case 3, 4:
                updateFlicker = false;
                if (!this.cd.fastCheck.exists(866123776)) {
                    this.cd._setF(866123776, 120.0 / (1000.0 / this.cd.baseFps), false);
                    updateFlicker = true;
                }
                for (i in 0...this.lights.length) {
                    l = this.lights[i];
                    offset = i * 256;
                    intensity = (0.5 + Math.cos(offset + pr.Game.ME.ftime * 0.05) * 0.5) * (0.5 + Math.sin(offset + pr.Game.ME.ftime * 0.033) * 0.5);
                    intensity = (0.75 + intensity * 0.25) * 3.0;
                    if (updateFlicker) {
                        (cast this.lightFlickers : Array<Bool>)[i] = Math.random() > 0.5;
                    }
                    var230 = intensity * ((cast this.lightFlickers : Array<Bool>)[i] ? 0.95 : 1.0);
                    intensity = var230;
                    l.invalidateDebug = true;
                    l.l.shader.intensity__ = var230 * l.globalAlpha;
                    l.intensity = intensity;
                }
        }
    }

    public override function shouldSave(): Bool {
        return true;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.deco.ShopStall.__eclids;
    }

    public override function getCLID(): Int {
        return en.deco.ShopStall.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        hxbit.enumSer.Macros.Level_MerchantType.doSerialize(__ctx, this.type);
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("type");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PEnum("level.MerchantType"));
        schema.isFinal = hxbit.Serializer.isClassFinal(en.deco.ShopStall.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var __e: MerchantType = hxbit.enumSer.Macros.Level_MerchantType.doUnserialize(__ctx);
        this.type = __e;
    }
}
