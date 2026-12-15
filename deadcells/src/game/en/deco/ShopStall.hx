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
            var var17: Int = (this.dir * -1 >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != var17) {
                this.onDirChange(var17);
            }
            this.dir = var17;
        }
        this.onScreenPadding = 300;
    }

    public override function initGfx(): Void {
        var var410: String;
        var var4: String = "";
        var lightDat: Array<{ var c: Int; var x: Int; var y: Int; }>;
        var el: tool.EntityLight;
        var var186: Int;
        var elL: PointLight;
        super.initGfx();
        var var2: Int = Type.enumIndex(this.type);
        switch (var2) {
            case 0:
                throw "Should not happen";
            case 1:
                var410 = "secretShop";
            case 2:
                var410 = "secretShopHealBack";
            case 3:
                var410 = "secretShopWeapon";
            case 4:
                var410 = "secretShopWeapon";
            default:
                var410 = var4;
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
                var var74: hl.NativeArray<{ var c: Int; var x: Int; var y: Int; }> = new hl.NativeArray<{ var c: Int; var x: Int; var y: Int; }>(5);
                var74[0] = cast { x: 24, y: 174, c: 12555857 };
                var74[1] = cast { x: 115, y: 162, c: 13619151 };
                var74[2] = cast { x: 180, y: 147, c: 11908498 };
                var74[3] = cast { x: 328, y: 142, c: 16777215 };
                var74[4] = cast { x: 484, y: 175, c: 16762988 };
                lightDat = cast hl.types.ArrayObj.alloc(var74);
            case 2:
                var var102: hl.NativeArray<{ var c: Int; var x: Int; var y: Int; }> = new hl.NativeArray<{ var c: Int; var x: Int; var y: Int; }>(5);
                var102[0] = cast { x: 78, y: 170, c: 16734371 };
                var102[1] = cast { x: 232, y: 122, c: 16728097 };
                var102[2] = cast { x: 320, y: 90, c: 6874829 };
                var102[3] = cast { x: 332, y: 214, c: 16756560 };
                var102[4] = cast { x: 434, y: 190, c: 6874829 };
                lightDat = cast hl.types.ArrayObj.alloc(var102);
            case 3, 4:
                var var131: hl.NativeArray<{ var c: Int; var x: Int; var y: Int; }> = new hl.NativeArray<{ var c: Int; var x: Int; var y: Int; }>(3);
                var131[0] = cast { x: 192, y: 79, c: 2876666 };
                var131[1] = cast { x: 8, y: 178, c: 2876666 };
                var131[2] = cast { x: 405, y: 92, c: 2876666 };
                lightDat = cast hl.types.ArrayObj.alloc(var131);
            default:
                lightDat = ([] : Array<{ var c: Int; var x: Int; var y: Int; }>);
        }
        if (this.type == MerchantType.Weapons || this.type == MerchantType.Talismans) {
            var var154: hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = new hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>(1);
            var154[0] = cast { inner: 16725504, animationTextureMask: (cast hxd.Res.get_loader().loadCache("rgbCloud.png", hxd.res.Image) : hxd.res.Image).toTexture(), animationScale: new h3d.Vector(cast 10, cast 10) };
            var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = cast hl.types.ArrayObj.alloc(var154);
            var s: GlowKey = new GlowKey(colorsData);
            (cast this.spr.addShader(s) : GlowKey);
        }
        var wid: Int = this.spr.frameData.realWid;
        var hei: Int = this.spr.frameData.realHei;
        this.hei = hei;
        this.lights = ([] : Array<tool.EntityLight>);
        this.lightFlickers = [];
        for (l in lightDat) {
            el = super.createLight(l.c, cast 2, cast 7, 0.1);
            if (this.dir < 0) {
                var186 = wid - l.x;
            } else {
                var186 = l.x;
            }
            el.offX = var186 - (wid >> 1);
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
        var cd2: tool.Cooldown;
        var var37: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var l: tool.EntityLight;
        var offset: Int;
        var var22: pr.Game;
        var ftime2: Float;
        var var64: Float;
        var var71: pr.Game;
        var ftime3: Float;
        var intensity: Float;
        var lightFlickers2: Array<Null<Bool>>;
        var random2: Float;
        var var97: Float;
        var var112: pr.Game;
        var ftime4: Float;
        var var117: Float;
        var var124: pr.Game;
        var ftime5: Float;
        var cd3: tool.Cooldown;
        var var158: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var var190: pr.Game;
        var ftime6: Float;
        var var195: Float;
        var var202: pr.Game;
        var ftime7: Float;
        var lightFlickers3: Array<Null<Bool>>;
        var random3: Float;
        var var230: Float;
        super.postUpdate();
        var var2: Int = Type.enumIndex(this.type);
        switch (var2) {
            case 1:
                updateFlicker = false;
                if (!this.cd.fastCheck.exists(866123776)) {
                    cd2 = this.cd;
                    var37 = Math.ffloor(120.0 / (1000.0 / this.cd.baseFps) * 1000.0) / 1000.0;
                    get2 = cd2.fastCheck.get(866123776);
                    if (get2 == null || !(var37 < get2.frames) || !false) {
                        if (var37 <= 0.0 && get2 != null) {
                            if (get2 != null) {
                                cd2.cdList.remove(get2);
                                get2.frames = 0.0;
                                cd2.fastCheck.remove(get2.k);
                            }
                        } else {
                            if (get2 != null) {
                                get2.frames = var37;
                            } else {
                                cdInst = new tool.Cooldown.CdInst(866123776, var37);
                                cd2.fastCheck.set(866123776, cdInst);
                                cd2.cdList.push(cdInst);
                            }
                        }
                    }
                    updateFlicker = true;
                }
                var lightsLength: Int = this.lights.length;
                for (i in 0...lightsLength) {
                    l = this.lights[i];
                    offset = i * 256;
                    var22 = pr.Game.ME;
                    ftime2 = var22.ftime;
                    var64 = Math.cos(offset + var22.ftime * 0.05);
                    var71 = pr.Game.ME;
                    ftime3 = var71.ftime;
                    intensity = (0.5 + var64 * 0.5) * (0.5 + Math.sin(offset + var71.ftime * 0.033) * 0.5);
                    intensity = (0.75 + intensity * 0.25) * 2.0;
                    if (updateFlicker) {
                        lightFlickers2 = cast this.lightFlickers;
                        random2 = Math.random();
                        lightFlickers2[i] = random2 > 0.5;
                    }
                    var97 = intensity * (this.lightFlickers[i] ? 0.95 : 1.0);
                    intensity = var97;
                    l.invalidateDebug = true;
                    l.l.shader.intensity__ = var97 * l.globalAlpha;
                    l.intensity = intensity;
                }
            case 2:
                var lightsLength2: Int = this.lights.length;
                for (i in 0...lightsLength2) {
                    l = this.lights[i];
                    offset = i * 256;
                    var112 = pr.Game.ME;
                    ftime4 = var112.ftime;
                    var117 = Math.cos(offset + var112.ftime * 0.05);
                    var124 = pr.Game.ME;
                    ftime5 = var124.ftime;
                    intensity = (0.5 + var117 * 0.5) * (0.5 + Math.sin(offset + var124.ftime * 0.033) * 0.5);
                    intensity = (0.75 + intensity * 0.25) * 3.0;
                    l.invalidateDebug = true;
                    l.l.shader.intensity__ = intensity * l.globalAlpha;
                    l.intensity = intensity;
                }
            case 3, 4:
                updateFlicker = false;
                if (!this.cd.fastCheck.exists(866123776)) {
                    cd3 = this.cd;
                    var158 = Math.ffloor(120.0 / (1000.0 / this.cd.baseFps) * 1000.0) / 1000.0;
                    get3 = cd3.fastCheck.get(866123776);
                    if (get3 == null || !(var158 < get3.frames) || !false) {
                        if (var158 <= 0.0 && get3 != null) {
                            if (get3 != null) {
                                cd3.cdList.remove(get3);
                                get3.frames = 0.0;
                                cd3.fastCheck.remove(get3.k);
                            }
                        } else {
                            if (get3 != null) {
                                get3.frames = var158;
                            } else {
                                cdInst2 = new tool.Cooldown.CdInst(866123776, var158);
                                cd3.fastCheck.set(866123776, cdInst2);
                                cd3.cdList.push(cdInst2);
                            }
                        }
                    }
                    updateFlicker = true;
                }
                var lightsLength3: Int = this.lights.length;
                for (i in 0...lightsLength3) {
                    l = this.lights[i];
                    offset = i * 256;
                    var190 = pr.Game.ME;
                    ftime6 = var190.ftime;
                    var195 = Math.cos(offset + var190.ftime * 0.05);
                    var202 = pr.Game.ME;
                    ftime7 = var202.ftime;
                    intensity = (0.5 + var195 * 0.5) * (0.5 + Math.sin(offset + var202.ftime * 0.033) * 0.5);
                    intensity = (0.75 + intensity * 0.25) * 3.0;
                    if (updateFlicker) {
                        lightFlickers3 = cast this.lightFlickers;
                        random3 = Math.random();
                        lightFlickers3[i] = random3 > 0.5;
                    }
                    var230 = intensity * (this.lightFlickers[i] ? 0.95 : 1.0);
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
