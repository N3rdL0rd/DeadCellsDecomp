// This file has been completely decompiled.
package en;

import cine.HomunculusAnal;
import libs.data.GetText;
import libs.heaps.slib.AnimManager.SpriteLib;
import shader.ColorMap;
import ui.Tooltip;

class UsableBody extends en.Interactive {
    public static function createFromExistingHero(h: en.Hero): en.UsableBody {
        var usableBody: en.UsableBody = new en.UsableBody(h._level, h.cx, h.cy, h.dir, ((h._level == null ? null : h._level.game.user) : User).heroSkin);
        usableBody.init();
        usableBody.xr = h.xr;
        usableBody.yr = h.yr;
        return usableBody;
    }
    public static var __eclids: Array<Int> = [10111, 47977, 38538];

    public var skinId: String;
    public var skin: { var colorMap: String; var consoleCmdId: String; var glowData: Array<DynElem>; var group: Int; var head: Bool; var incompatibleHeads: Array<DynElem>; var item: String; var model: String; var onlyDefaultHead: Bool; var scarfBlendMode: Int; var scarfs: Array<DynElem>; };

    public function new(lvl: pr.Level, x: Int, y: Int, dir: Int, sk: String) {
        super(lvl, x, y);
        this.skinId = sk;
        this.skin = Cdb.getSkinInfo(this.skinId);
        var var8: Int = (dir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var8) {
            this.onDirChange(var8);
        }
        this.dir = var8;
        this.xr = 0.5;
        super.set_targetable(true);
        super.set_team(this._level.teamHero);
        super.disableAllPhysics();
    }

    public static var __clid: Int = hxbit.Serializer.registerClass(en.UsableBody);

    public override function initGfx(): Void {
        super.initGfx();
        var animGroup: String = "dead";
        var spriteLib: SpriteLib = Assets.getHeroLib(this.skin);
        var normalTexture: h3d.mat.Texture = spriteLib.getNormalMapFromGroup(animGroup);
        super.initSprite(spriteLib, animGroup, 0.5, 0.5, Const.DP_ROOM_BACK, true, null, normalTexture);
        super.setGlowColor(0, null, null, null);
        var map: h3d.mat.Texture = Assets.getHeroColorMap(this.skin);
        if (map != null) {
            (cast this.spr.addShader(new ColorMap(map)) : ColorMap);
        }
        super.createConfLight("Hero");
    }

    public override function canBeActivated(by: en.Hero): Bool {
        return false;
    }

    public override function canBeActivatedByHomunculus(by: en.Homunculus): Bool {
        return this._targetable;
    }

    public override function onActivateHomunculus(by: en.Homunculus): Void {
        super.onActivateHomunculus(by);
        super.removeLightTip();
        super.removeLargeTip();
        new HomunculusAnal(by, this, true, this.skinId);
    }

    public override function onFocusHomunculus(by: en.Homunculus): Void {
        super.onFocusHomunculus(by);
        if (this.cd.fastCheck.exists(-1503657984)) {
            return;
        }
        var e: Tooltip = super.createLargeTip(null);
        e.title(GetText.inlineL113(Lang.t, "Corps décapité", null));
        e.activate(GetText.inlineL113(Lang.t, "Pénétrer", null), null, null);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.UsableBody.__eclids;
    }

    public override function getCLID(): Int {
        return en.UsableBody.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var skinId2: String = this.skinId;
        if (skinId2 == null) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = 0;
        } else {
            var ofString2: haxe.io.Bytes = haxe.io.Bytes.ofString(skinId2, null);
            var var38: Int = ofString2.length + 1;
            if (var38 >= 0 && var38 < 128) {
                var out3: haxe.io.BytesBuffer;
                out3 = __ctx.out;
                if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                    (@:privateAccess out3.__expand(0));
                }
                var b3: hl.Bytes;
                b3 = (@:privateAccess out3.b);
                var pos3: Int;
                pos3 = (@:privateAccess out3.pos);
                @:privateAccess out3.pos = pos3 + 1;
                b3[pos3] = var38;
            } else {
                var out4: haxe.io.BytesBuffer;
                out4 = __ctx.out;
                if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
                    (@:privateAccess out4.__expand(0));
                }
                var b4: hl.Bytes;
                b4 = (@:privateAccess out4.b);
                var pos4: Int;
                pos4 = (@:privateAccess out4.pos);
                @:privateAccess out4.pos = pos4 + 1;
                b4[pos4] = 128;
                var out5: haxe.io.BytesBuffer;
                out5 = __ctx.out;
                if ((@:privateAccess out5.size) < (@:privateAccess out5.pos) + 4) {
                    (@:privateAccess out5.__expand(0));
                }
                (@:privateAccess out5.b).setI32((@:privateAccess out5.pos), var38);
                @:privateAccess out5.pos += 4;
            }
            (@:privateAccess __ctx.out.__add((@:privateAccess ofString2.b), 0, ofString2.length));
        }
        var v: { var colorMap: String; var consoleCmdId: String; var glowData: Array<DynElem>; var group: Int; var head: Bool; var incompatibleHeads: Array<DynElem>; var item: String; var model: String; var onlyDefaultHead: Bool; var scarfBlendMode: Int; var scarfs: Array<DynElem>; } = this.skin;
        if (v == null) {
            var out6: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
                (@:privateAccess out6.__expand(0));
            }
            var b5: hl.Bytes = (@:privateAccess out6.b);
            var pos5: Int = (@:privateAccess out6.pos);
            @:privateAccess out6.pos = pos5 + 1;
            b5[pos5] = 0;
        } else {
            var fbits: Int = 0;
            if (v.colorMap != null) {
                fbits = fbits | 1;
            }
            if (v.consoleCmdId != null) {
                fbits = fbits | 2;
            }
            if (v.glowData != null) {
                fbits = fbits | 4;
            }
            if (v.incompatibleHeads != null) {
                fbits = fbits | 8;
            }
            if (v.item != null) {
                fbits = fbits | 16;
            }
            if (v.model != null) {
                fbits = fbits | 32;
            }
            if (v.scarfs != null) {
                fbits = fbits | 64;
            }
            var var102: Int = fbits + 1;
            if (fbits + 1 >= 0 && fbits + 1 < 128) {
                var out7: haxe.io.BytesBuffer;
                out7 = __ctx.out;
                if ((@:privateAccess out7.pos) == (@:privateAccess out7.size)) {
                    (@:privateAccess out7.__expand(0));
                }
                var b6: hl.Bytes;
                b6 = (@:privateAccess out7.b);
                var pos6: Int;
                pos6 = (@:privateAccess out7.pos);
                @:privateAccess out7.pos = pos6 + 1;
                b6[pos6] = var102;
            } else {
                var out8: haxe.io.BytesBuffer;
                out8 = __ctx.out;
                if ((@:privateAccess out8.pos) == (@:privateAccess out8.size)) {
                    (@:privateAccess out8.__expand(0));
                }
                var b7: hl.Bytes;
                b7 = (@:privateAccess out8.b);
                var pos7: Int;
                pos7 = (@:privateAccess out8.pos);
                @:privateAccess out8.pos = pos7 + 1;
                b7[pos7] = 128;
                var out9: haxe.io.BytesBuffer;
                out9 = __ctx.out;
                if ((@:privateAccess out9.size) < (@:privateAccess out9.pos) + 4) {
                    (@:privateAccess out9.__expand(0));
                }
                (@:privateAccess out9.b).setI32((@:privateAccess out9.pos), var102);
                @:privateAccess out9.pos += 4;
            }
            if (fbits & 1 != 0) {
                var vColorMap: String;
                vColorMap = v.colorMap;
                if (vColorMap == null) {
                    var out10: haxe.io.BytesBuffer;
                    out10 = __ctx.out;
                    if ((@:privateAccess out10.pos) == (@:privateAccess out10.size)) {
                        (@:privateAccess out10.__expand(0));
                    }
                    var b8: hl.Bytes;
                    b8 = (@:privateAccess out10.b);
                    var pos8: Int;
                    pos8 = (@:privateAccess out10.pos);
                    @:privateAccess out10.pos = pos8 + 1;
                    b8[pos8] = 0;
                } else {
                    var ofString3: haxe.io.Bytes;
                    ofString3 = haxe.io.Bytes.ofString(vColorMap, null);
                    var var149: Int;
                    var149 = ofString3.length + 1;
                    if (var149 >= 0 && var149 < 128) {
                        var out11: haxe.io.BytesBuffer;
                        out11 = __ctx.out;
                        if ((@:privateAccess out11.pos) == (@:privateAccess out11.size)) {
                            (@:privateAccess out11.__expand(0));
                        }
                        var b9: hl.Bytes;
                        b9 = (@:privateAccess out11.b);
                        var pos9: Int;
                        pos9 = (@:privateAccess out11.pos);
                        @:privateAccess out11.pos = pos9 + 1;
                        b9[pos9] = var149;
                    } else {
                        var out12: haxe.io.BytesBuffer;
                        out12 = __ctx.out;
                        if ((@:privateAccess out12.pos) == (@:privateAccess out12.size)) {
                            (@:privateAccess out12.__expand(0));
                        }
                        var b10: hl.Bytes;
                        b10 = (@:privateAccess out12.b);
                        var pos10: Int;
                        pos10 = (@:privateAccess out12.pos);
                        @:privateAccess out12.pos = pos10 + 1;
                        b10[pos10] = 128;
                        var out13: haxe.io.BytesBuffer;
                        out13 = __ctx.out;
                        if ((@:privateAccess out13.size) < (@:privateAccess out13.pos) + 4) {
                            (@:privateAccess out13.__expand(0));
                        }
                        (@:privateAccess out13.b).setI32((@:privateAccess out13.pos), var149);
                        @:privateAccess out13.pos += 4;
                    }
                    (@:privateAccess __ctx.out.__add((@:privateAccess ofString3.b), 0, ofString3.length));
                }
            }
            if (fbits & 2 != 0) {
                var vConsoleCmdId: String;
                vConsoleCmdId = v.consoleCmdId;
                if (vConsoleCmdId == null) {
                    var out14: haxe.io.BytesBuffer;
                    out14 = __ctx.out;
                    if ((@:privateAccess out14.pos) == (@:privateAccess out14.size)) {
                        (@:privateAccess out14.__expand(0));
                    }
                    var b11: hl.Bytes;
                    b11 = (@:privateAccess out14.b);
                    var pos11: Int;
                    pos11 = (@:privateAccess out14.pos);
                    @:privateAccess out14.pos = pos11 + 1;
                    b11[pos11] = 0;
                } else {
                    var ofString4: haxe.io.Bytes;
                    ofString4 = haxe.io.Bytes.ofString(vConsoleCmdId, null);
                    var var201: Int;
                    var201 = ofString4.length + 1;
                    if (var201 >= 0 && var201 < 128) {
                        var out15: haxe.io.BytesBuffer;
                        out15 = __ctx.out;
                        if ((@:privateAccess out15.pos) == (@:privateAccess out15.size)) {
                            (@:privateAccess out15.__expand(0));
                        }
                        var b12: hl.Bytes;
                        b12 = (@:privateAccess out15.b);
                        var pos12: Int;
                        pos12 = (@:privateAccess out15.pos);
                        @:privateAccess out15.pos = pos12 + 1;
                        b12[pos12] = var201;
                    } else {
                        var out16: haxe.io.BytesBuffer;
                        out16 = __ctx.out;
                        if ((@:privateAccess out16.pos) == (@:privateAccess out16.size)) {
                            (@:privateAccess out16.__expand(0));
                        }
                        var b13: hl.Bytes;
                        b13 = (@:privateAccess out16.b);
                        var pos13: Int;
                        pos13 = (@:privateAccess out16.pos);
                        @:privateAccess out16.pos = pos13 + 1;
                        b13[pos13] = 128;
                        var out17: haxe.io.BytesBuffer;
                        out17 = __ctx.out;
                        if ((@:privateAccess out17.size) < (@:privateAccess out17.pos) + 4) {
                            (@:privateAccess out17.__expand(0));
                        }
                        (@:privateAccess out17.b).setI32((@:privateAccess out17.pos), var201);
                        @:privateAccess out17.pos += 4;
                    }
                    (@:privateAccess __ctx.out.__add((@:privateAccess ofString4.b), 0, ofString4.length));
                }
            }
            if (fbits & 4 != 0) {
                var vGlowData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationMask: Null<Int>; @:optional var animationSpeed: Null<Float>; var glowInner: Int; var glowKey: Int; @:optional var glowOuter: Null<Int>; @:optional var isAnimated: Null<Bool>; }>;
                vGlowData = cast v.glowData;
                if (vGlowData == null) {
                    var out18: haxe.io.BytesBuffer;
                    out18 = __ctx.out;
                    if ((@:privateAccess out18.pos) == (@:privateAccess out18.size)) {
                        (@:privateAccess out18.__expand(0));
                    }
                    var b14: hl.Bytes;
                    b14 = (@:privateAccess out18.b);
                    var pos14: Int;
                    pos14 = (@:privateAccess out18.pos);
                    @:privateAccess out18.pos = pos14 + 1;
                    b14[pos14] = 0;
                } else {
                    var var251: Int;
                    var251 = vGlowData.length + 1;
                    if (var251 >= 0 && var251 < 128) {
                        var out19: haxe.io.BytesBuffer;
                        out19 = __ctx.out;
                        if ((@:privateAccess out19.pos) == (@:privateAccess out19.size)) {
                            (@:privateAccess out19.__expand(0));
                        }
                        var b15: hl.Bytes;
                        b15 = (@:privateAccess out19.b);
                        var pos15: Int;
                        pos15 = (@:privateAccess out19.pos);
                        @:privateAccess out19.pos = pos15 + 1;
                        b15[pos15] = var251;
                    } else {
                        var out20: haxe.io.BytesBuffer;
                        out20 = __ctx.out;
                        if ((@:privateAccess out20.pos) == (@:privateAccess out20.size)) {
                            (@:privateAccess out20.__expand(0));
                        }
                        var b16: hl.Bytes;
                        b16 = (@:privateAccess out20.b);
                        var pos16: Int;
                        pos16 = (@:privateAccess out20.pos);
                        @:privateAccess out20.pos = pos16 + 1;
                        b16[pos16] = 128;
                        var out21: haxe.io.BytesBuffer;
                        out21 = __ctx.out;
                        if ((@:privateAccess out21.size) < (@:privateAccess out21.pos) + 4) {
                            (@:privateAccess out21.__expand(0));
                        }
                        (@:privateAccess out21.b).setI32((@:privateAccess out21.pos), var251);
                        @:privateAccess out21.pos += 4;
                    }
                    for (var16 in vGlowData) {
                        if (var16 == null) {
                            var out22: haxe.io.BytesBuffer;
                            out22 = __ctx.out;
                            if ((@:privateAccess out22.pos) == (@:privateAccess out22.size)) {
                                (@:privateAccess out22.__expand(0));
                            }
                            var b17: hl.Bytes;
                            b17 = (@:privateAccess out22.b);
                            var pos17: Int;
                            pos17 = (@:privateAccess out22.pos);
                            @:privateAccess out22.pos = pos17 + 1;
                            b17[pos17] = 0;
                        } else {
                            var var294: Int;
                            var294 = 0;
                            if (var16.animationIntensity != null) {
                                var294 = var294 | 1;
                            }
                            if (var16.animationMask != null) {
                                var294 = var294 | 2;
                            }
                            if (var16.animationSpeed != null) {
                                var294 = var294 | 4;
                            }
                            if (var16.glowOuter != null) {
                                var294 = var294 | 8;
                            }
                            if (var16.isAnimated != null) {
                                var294 = var294 | 16;
                            }
                            var var308: Int;
                            var308 = var294 + 1;
                            if (var294 + 1 >= 0 && var294 + 1 < 128) {
                                var out23: haxe.io.BytesBuffer;
                                out23 = __ctx.out;
                                if ((@:privateAccess out23.pos) == (@:privateAccess out23.size)) {
                                    (@:privateAccess out23.__expand(0));
                                }
                                var b18: hl.Bytes;
                                b18 = (@:privateAccess out23.b);
                                var pos18: Int;
                                pos18 = (@:privateAccess out23.pos);
                                @:privateAccess out23.pos = pos18 + 1;
                                b18[pos18] = var308;
                            } else {
                                var out24: haxe.io.BytesBuffer;
                                out24 = __ctx.out;
                                if ((@:privateAccess out24.pos) == (@:privateAccess out24.size)) {
                                    (@:privateAccess out24.__expand(0));
                                }
                                var b19: hl.Bytes;
                                b19 = (@:privateAccess out24.b);
                                var pos19: Int;
                                pos19 = (@:privateAccess out24.pos);
                                @:privateAccess out24.pos = pos19 + 1;
                                b19[pos19] = 128;
                                var out25: haxe.io.BytesBuffer;
                                out25 = __ctx.out;
                                var pos20: Int;
                                pos20 = (@:privateAccess out25.pos);
                                if ((@:privateAccess out25.size) < (@:privateAccess out25.pos) + 4) {
                                    (@:privateAccess out25.__expand(0));
                                }
                                var b20: hl.Bytes;
                                b20 = (@:privateAccess out25.b);
                                var pos21: Int;
                                pos21 = (@:privateAccess out25.pos);
                                b20.setI32((@:privateAccess out25.pos), var308);
                                var pos22: Int;
                                pos22 = (@:privateAccess out25.pos);
                                @:privateAccess out25.pos += 4;
                            }
                            if (var294 & 1 != 0) {
                                if (var16.animationIntensity == null) {
                                    var out26: haxe.io.BytesBuffer;
                                    out26 = __ctx.out;
                                    if ((@:privateAccess out26.pos) == (@:privateAccess out26.size)) {
                                        (@:privateAccess out26.__expand(0));
                                    }
                                    var b21: hl.Bytes;
                                    b21 = (@:privateAccess out26.b);
                                    var pos23: Int;
                                    pos23 = (@:privateAccess out26.pos);
                                    @:privateAccess out26.pos = pos23 + 1;
                                    b21[pos23] = 0;
                                } else {
                                    var out27: haxe.io.BytesBuffer;
                                    out27 = __ctx.out;
                                    if ((@:privateAccess out27.pos) == (@:privateAccess out27.size)) {
                                        (@:privateAccess out27.__expand(0));
                                    }
                                    var b22: hl.Bytes;
                                    b22 = (@:privateAccess out27.b);
                                    var pos24: Int;
                                    pos24 = (@:privateAccess out27.pos);
                                    @:privateAccess out27.pos = pos24 + 1;
                                    b22[pos24] = 1;
                                    var animationIntensity3: Null<Float>;
                                    animationIntensity3 = var16.animationIntensity;
                                    var animationIntensity2: Float;
                                    animationIntensity2 = cast(var16.animationIntensity, Float);
                                    var out28: haxe.io.BytesBuffer;
                                    out28 = __ctx.out;
                                    var pos25: Int;
                                    pos25 = (@:privateAccess out28.pos);
                                    if ((@:privateAccess out28.size) < (@:privateAccess out28.pos) + 4) {
                                        (@:privateAccess out28.__expand(0));
                                    }
                                    var pos26: Int;
                                    pos26 = (@:privateAccess out28.pos);
                                    if ((@:privateAccess out28.pos) & 3 == 0) {
                                        (@:privateAccess out28.b).setF32((@:privateAccess out28.pos), animationIntensity2);
                                    } else {
                                        var bytesAlignBuffer: hl.Bytes;
                                        bytesAlignBuffer = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                        var var374: Single;
                                        var374 = animationIntensity2;
                                        bytesAlignBuffer.setF32(0, var374);
                                        ((@:privateAccess out28.b)).blit((@:privateAccess out28.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                                    }
                                    var pos27: Int;
                                    pos27 = (@:privateAccess out28.pos);
                                    @:privateAccess out28.pos += 4;
                                }
                            }
                            if (var294 & 2 != 0) {
                                if (var16.animationMask == null) {
                                    var out29: haxe.io.BytesBuffer;
                                    out29 = __ctx.out;
                                    if ((@:privateAccess out29.pos) == (@:privateAccess out29.size)) {
                                        (@:privateAccess out29.__expand(0));
                                    }
                                    var b23: hl.Bytes;
                                    b23 = (@:privateAccess out29.b);
                                    var pos28: Int;
                                    pos28 = (@:privateAccess out29.pos);
                                    @:privateAccess out29.pos = pos28 + 1;
                                    b23[pos28] = 0;
                                } else {
                                    var out30: haxe.io.BytesBuffer;
                                    out30 = __ctx.out;
                                    if ((@:privateAccess out30.pos) == (@:privateAccess out30.size)) {
                                        (@:privateAccess out30.__expand(0));
                                    }
                                    var b24: hl.Bytes;
                                    b24 = (@:privateAccess out30.b);
                                    var pos29: Int;
                                    pos29 = (@:privateAccess out30.pos);
                                    @:privateAccess out30.pos = pos29 + 1;
                                    b24[pos29] = 1;
                                    var animationMask2: Null<Int>;
                                    animationMask2 = var16.animationMask;
                                    var animationMask3: Int;
                                    animationMask3 = cast(var16.animationMask, Int);
                                    if (animationMask3 >= 0 && animationMask3 < 128) {
                                        var out31: haxe.io.BytesBuffer;
                                        out31 = __ctx.out;
                                        if ((@:privateAccess out31.pos) == (@:privateAccess out31.size)) {
                                            (@:privateAccess out31.__expand(0));
                                        }
                                        var b25: hl.Bytes;
                                        b25 = (@:privateAccess out31.b);
                                        var pos30: Int;
                                        pos30 = (@:privateAccess out31.pos);
                                        @:privateAccess out31.pos = pos30 + 1;
                                        b25[pos30] = animationMask3;
                                    } else {
                                        var out32: haxe.io.BytesBuffer;
                                        out32 = __ctx.out;
                                        if ((@:privateAccess out32.pos) == (@:privateAccess out32.size)) {
                                            (@:privateAccess out32.__expand(0));
                                        }
                                        var b26: hl.Bytes;
                                        b26 = (@:privateAccess out32.b);
                                        var pos31: Int;
                                        pos31 = (@:privateAccess out32.pos);
                                        @:privateAccess out32.pos = pos31 + 1;
                                        b26[pos31] = 128;
                                        var out33: haxe.io.BytesBuffer;
                                        out33 = __ctx.out;
                                        var pos32: Int;
                                        pos32 = (@:privateAccess out33.pos);
                                        if ((@:privateAccess out33.size) < (@:privateAccess out33.pos) + 4) {
                                            (@:privateAccess out33.__expand(0));
                                        }
                                        var b27: hl.Bytes;
                                        b27 = (@:privateAccess out33.b);
                                        var pos33: Int;
                                        pos33 = (@:privateAccess out33.pos);
                                        b27.setI32((@:privateAccess out33.pos), animationMask3);
                                        var pos34: Int;
                                        pos34 = (@:privateAccess out33.pos);
                                        @:privateAccess out33.pos += 4;
                                    }
                                }
                            }
                            if (var294 & 4 != 0) {
                                if (var16.animationSpeed == null) {
                                    var out34: haxe.io.BytesBuffer;
                                    out34 = __ctx.out;
                                    if ((@:privateAccess out34.pos) == (@:privateAccess out34.size)) {
                                        (@:privateAccess out34.__expand(0));
                                    }
                                    var b28: hl.Bytes;
                                    b28 = (@:privateAccess out34.b);
                                    var pos35: Int;
                                    pos35 = (@:privateAccess out34.pos);
                                    @:privateAccess out34.pos = pos35 + 1;
                                    b28[pos35] = 0;
                                } else {
                                    var out35: haxe.io.BytesBuffer;
                                    out35 = __ctx.out;
                                    if ((@:privateAccess out35.pos) == (@:privateAccess out35.size)) {
                                        (@:privateAccess out35.__expand(0));
                                    }
                                    var b29: hl.Bytes;
                                    b29 = (@:privateAccess out35.b);
                                    var pos36: Int;
                                    pos36 = (@:privateAccess out35.pos);
                                    @:privateAccess out35.pos = pos36 + 1;
                                    b29[pos36] = 1;
                                    var animationSpeed2: Null<Float>;
                                    animationSpeed2 = var16.animationSpeed;
                                    var animationSpeed3: Float;
                                    animationSpeed3 = cast(var16.animationSpeed, Float);
                                    var out36: haxe.io.BytesBuffer;
                                    out36 = __ctx.out;
                                    var pos37: Int;
                                    pos37 = (@:privateAccess out36.pos);
                                    if ((@:privateAccess out36.size) < (@:privateAccess out36.pos) + 4) {
                                        (@:privateAccess out36.__expand(0));
                                    }
                                    var pos38: Int;
                                    pos38 = (@:privateAccess out36.pos);
                                    if ((@:privateAccess out36.pos) & 3 == 0) {
                                        (@:privateAccess out36.b).setF32((@:privateAccess out36.pos), animationSpeed3);
                                    } else {
                                        var bytesAlignBuffer2: hl.Bytes;
                                        bytesAlignBuffer2 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                        var var477: Single;
                                        var477 = animationSpeed3;
                                        bytesAlignBuffer2.setF32(0, var477);
                                        ((@:privateAccess out36.b)).blit((@:privateAccess out36.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                                    }
                                    var pos39: Int;
                                    pos39 = (@:privateAccess out36.pos);
                                    @:privateAccess out36.pos += 4;
                                }
                            }
                            var glowInner2: Int;
                            glowInner2 = var16.glowInner;
                            if (glowInner2 >= 0 && glowInner2 < 128) {
                                var out37: haxe.io.BytesBuffer;
                                out37 = __ctx.out;
                                if ((@:privateAccess out37.pos) == (@:privateAccess out37.size)) {
                                    (@:privateAccess out37.__expand(0));
                                }
                                var b30: hl.Bytes;
                                b30 = (@:privateAccess out37.b);
                                var pos40: Int;
                                pos40 = (@:privateAccess out37.pos);
                                @:privateAccess out37.pos = pos40 + 1;
                                b30[pos40] = glowInner2;
                            } else {
                                var out38: haxe.io.BytesBuffer;
                                out38 = __ctx.out;
                                if ((@:privateAccess out38.pos) == (@:privateAccess out38.size)) {
                                    (@:privateAccess out38.__expand(0));
                                }
                                var b31: hl.Bytes;
                                b31 = (@:privateAccess out38.b);
                                var pos41: Int;
                                pos41 = (@:privateAccess out38.pos);
                                @:privateAccess out38.pos = pos41 + 1;
                                b31[pos41] = 128;
                                var out39: haxe.io.BytesBuffer;
                                out39 = __ctx.out;
                                var pos42: Int;
                                pos42 = (@:privateAccess out39.pos);
                                if ((@:privateAccess out39.size) < (@:privateAccess out39.pos) + 4) {
                                    (@:privateAccess out39.__expand(0));
                                }
                                var b32: hl.Bytes;
                                b32 = (@:privateAccess out39.b);
                                var pos43: Int;
                                pos43 = (@:privateAccess out39.pos);
                                b32.setI32((@:privateAccess out39.pos), glowInner2);
                                var pos44: Int;
                                pos44 = (@:privateAccess out39.pos);
                                @:privateAccess out39.pos += 4;
                            }
                            var glowKey2: Int;
                            glowKey2 = var16.glowKey;
                            if (glowKey2 >= 0 && glowKey2 < 128) {
                                var out40: haxe.io.BytesBuffer;
                                out40 = __ctx.out;
                                if ((@:privateAccess out40.pos) == (@:privateAccess out40.size)) {
                                    (@:privateAccess out40.__expand(0));
                                }
                                var b33: hl.Bytes;
                                b33 = (@:privateAccess out40.b);
                                var pos45: Int;
                                pos45 = (@:privateAccess out40.pos);
                                @:privateAccess out40.pos = pos45 + 1;
                                b33[pos45] = glowKey2;
                            } else {
                                var out41: haxe.io.BytesBuffer;
                                out41 = __ctx.out;
                                if ((@:privateAccess out41.pos) == (@:privateAccess out41.size)) {
                                    (@:privateAccess out41.__expand(0));
                                }
                                var b34: hl.Bytes;
                                b34 = (@:privateAccess out41.b);
                                var pos46: Int;
                                pos46 = (@:privateAccess out41.pos);
                                @:privateAccess out41.pos = pos46 + 1;
                                b34[pos46] = 128;
                                var out42: haxe.io.BytesBuffer;
                                out42 = __ctx.out;
                                var pos47: Int;
                                pos47 = (@:privateAccess out42.pos);
                                if ((@:privateAccess out42.size) < (@:privateAccess out42.pos) + 4) {
                                    (@:privateAccess out42.__expand(0));
                                }
                                var b35: hl.Bytes;
                                b35 = (@:privateAccess out42.b);
                                var pos48: Int;
                                pos48 = (@:privateAccess out42.pos);
                                b35.setI32((@:privateAccess out42.pos), glowKey2);
                                var pos49: Int;
                                pos49 = (@:privateAccess out42.pos);
                                @:privateAccess out42.pos += 4;
                            }
                            if (var294 & 8 != 0) {
                                if (var16.glowOuter == null) {
                                    var out43: haxe.io.BytesBuffer;
                                    out43 = __ctx.out;
                                    if ((@:privateAccess out43.pos) == (@:privateAccess out43.size)) {
                                        (@:privateAccess out43.__expand(0));
                                    }
                                    var b36: hl.Bytes;
                                    b36 = (@:privateAccess out43.b);
                                    var pos50: Int;
                                    pos50 = (@:privateAccess out43.pos);
                                    @:privateAccess out43.pos = pos50 + 1;
                                    b36[pos50] = 0;
                                } else {
                                    var out44: haxe.io.BytesBuffer;
                                    out44 = __ctx.out;
                                    if ((@:privateAccess out44.pos) == (@:privateAccess out44.size)) {
                                        (@:privateAccess out44.__expand(0));
                                    }
                                    var b37: hl.Bytes;
                                    b37 = (@:privateAccess out44.b);
                                    var pos51: Int;
                                    pos51 = (@:privateAccess out44.pos);
                                    @:privateAccess out44.pos = pos51 + 1;
                                    b37[pos51] = 1;
                                    var glowOuter2: Null<Int>;
                                    glowOuter2 = var16.glowOuter;
                                    var glowOuter3: Int;
                                    glowOuter3 = cast(var16.glowOuter, Int);
                                    if (glowOuter3 >= 0 && glowOuter3 < 128) {
                                        var out45: haxe.io.BytesBuffer;
                                        out45 = __ctx.out;
                                        if ((@:privateAccess out45.pos) == (@:privateAccess out45.size)) {
                                            (@:privateAccess out45.__expand(0));
                                        }
                                        var b38: hl.Bytes;
                                        b38 = (@:privateAccess out45.b);
                                        var pos52: Int;
                                        pos52 = (@:privateAccess out45.pos);
                                        @:privateAccess out45.pos = pos52 + 1;
                                        b38[pos52] = glowOuter3;
                                    } else {
                                        var out46: haxe.io.BytesBuffer;
                                        out46 = __ctx.out;
                                        if ((@:privateAccess out46.pos) == (@:privateAccess out46.size)) {
                                            (@:privateAccess out46.__expand(0));
                                        }
                                        var b39: hl.Bytes;
                                        b39 = (@:privateAccess out46.b);
                                        var pos53: Int;
                                        pos53 = (@:privateAccess out46.pos);
                                        @:privateAccess out46.pos = pos53 + 1;
                                        b39[pos53] = 128;
                                        var out47: haxe.io.BytesBuffer;
                                        out47 = __ctx.out;
                                        var pos54: Int;
                                        pos54 = (@:privateAccess out47.pos);
                                        if ((@:privateAccess out47.size) < (@:privateAccess out47.pos) + 4) {
                                            (@:privateAccess out47.__expand(0));
                                        }
                                        var b40: hl.Bytes;
                                        b40 = (@:privateAccess out47.b);
                                        var pos55: Int;
                                        pos55 = (@:privateAccess out47.pos);
                                        b40.setI32((@:privateAccess out47.pos), glowOuter3);
                                        var pos56: Int;
                                        pos56 = (@:privateAccess out47.pos);
                                        @:privateAccess out47.pos += 4;
                                    }
                                }
                            }
                            if (var294 & 16 != 0) {
                                if (var16.isAnimated == null) {
                                    var out48: haxe.io.BytesBuffer;
                                    out48 = __ctx.out;
                                    if ((@:privateAccess out48.pos) == (@:privateAccess out48.size)) {
                                        (@:privateAccess out48.__expand(0));
                                    }
                                    var b41: hl.Bytes;
                                    b41 = (@:privateAccess out48.b);
                                    var pos57: Int;
                                    pos57 = (@:privateAccess out48.pos);
                                    @:privateAccess out48.pos = pos57 + 1;
                                    b41[pos57] = 0;
                                } else {
                                    var out49: haxe.io.BytesBuffer;
                                    out49 = __ctx.out;
                                    if ((@:privateAccess out49.pos) == (@:privateAccess out49.size)) {
                                        (@:privateAccess out49.__expand(0));
                                    }
                                    var b42: hl.Bytes;
                                    b42 = (@:privateAccess out49.b);
                                    var pos58: Int;
                                    pos58 = (@:privateAccess out49.pos);
                                    @:privateAccess out49.pos = pos58 + 1;
                                    b42[pos58] = 1;
                                    var isAnimated2: Null<Bool>;
                                    isAnimated2 = var16.isAnimated;
                                    var var626: Int;
                                    var626 = (cast(var16.isAnimated, Bool) ? 1 : 0);
                                    var out50: haxe.io.BytesBuffer;
                                    out50 = __ctx.out;
                                    if ((@:privateAccess out50.pos) == (@:privateAccess out50.size)) {
                                        (@:privateAccess out50.__expand(0));
                                    }
                                    var b43: hl.Bytes;
                                    b43 = (@:privateAccess out50.b);
                                    var pos59: Int;
                                    pos59 = (@:privateAccess out50.pos);
                                    @:privateAccess out50.pos = pos59 + 1;
                                    b43[pos59] = var626;
                                }
                            }
                        }
                    }
                }
            }
            var vGroup: Int = v.group;
            if (vGroup >= 0 && vGroup < 128) {
                var out51: haxe.io.BytesBuffer;
                out51 = __ctx.out;
                if ((@:privateAccess out51.pos) == (@:privateAccess out51.size)) {
                    (@:privateAccess out51.__expand(0));
                }
                var b44: hl.Bytes;
                b44 = (@:privateAccess out51.b);
                var pos60: Int;
                pos60 = (@:privateAccess out51.pos);
                @:privateAccess out51.pos = pos60 + 1;
                b44[pos60] = vGroup;
            } else {
                var out52: haxe.io.BytesBuffer;
                out52 = __ctx.out;
                if ((@:privateAccess out52.pos) == (@:privateAccess out52.size)) {
                    (@:privateAccess out52.__expand(0));
                }
                var b45: hl.Bytes;
                b45 = (@:privateAccess out52.b);
                var pos61: Int;
                pos61 = (@:privateAccess out52.pos);
                @:privateAccess out52.pos = pos61 + 1;
                b45[pos61] = 128;
                var out53: haxe.io.BytesBuffer;
                out53 = __ctx.out;
                if ((@:privateAccess out53.size) < (@:privateAccess out53.pos) + 4) {
                    (@:privateAccess out53.__expand(0));
                }
                (@:privateAccess out53.b).setI32((@:privateAccess out53.pos), vGroup);
                @:privateAccess out53.pos += 4;
            }
            var var667: Int = (v.head ? 1 : 0);
            var out54: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out54.pos) == (@:privateAccess out54.size)) {
                (@:privateAccess out54.__expand(0));
            }
            var b46: hl.Bytes = (@:privateAccess out54.b);
            var pos62: Int = (@:privateAccess out54.pos);
            @:privateAccess out54.pos = pos62 + 1;
            b46[pos62] = var667;
            if (fbits & 8 != 0) {
                var vIncompatibleHeads: Array<{ var head: String; }>;
                vIncompatibleHeads = cast v.incompatibleHeads;
                if (vIncompatibleHeads == null) {
                    var out55: haxe.io.BytesBuffer;
                    out55 = __ctx.out;
                    if ((@:privateAccess out55.pos) == (@:privateAccess out55.size)) {
                        (@:privateAccess out55.__expand(0));
                    }
                    var b47: hl.Bytes;
                    b47 = (@:privateAccess out55.b);
                    var pos63: Int;
                    pos63 = (@:privateAccess out55.pos);
                    @:privateAccess out55.pos = pos63 + 1;
                    b47[pos63] = 0;
                } else {
                    var var691: Int;
                    var691 = vIncompatibleHeads.length + 1;
                    if (var691 >= 0 && var691 < 128) {
                        var out56: haxe.io.BytesBuffer;
                        out56 = __ctx.out;
                        if ((@:privateAccess out56.pos) == (@:privateAccess out56.size)) {
                            (@:privateAccess out56.__expand(0));
                        }
                        var b48: hl.Bytes;
                        b48 = (@:privateAccess out56.b);
                        var pos64: Int;
                        pos64 = (@:privateAccess out56.pos);
                        @:privateAccess out56.pos = pos64 + 1;
                        b48[pos64] = var691;
                    } else {
                        var out57: haxe.io.BytesBuffer;
                        out57 = __ctx.out;
                        if ((@:privateAccess out57.pos) == (@:privateAccess out57.size)) {
                            (@:privateAccess out57.__expand(0));
                        }
                        var b49: hl.Bytes;
                        b49 = (@:privateAccess out57.b);
                        var pos65: Int;
                        pos65 = (@:privateAccess out57.pos);
                        @:privateAccess out57.pos = pos65 + 1;
                        b49[pos65] = 128;
                        var out58: haxe.io.BytesBuffer;
                        out58 = __ctx.out;
                        if ((@:privateAccess out58.size) < (@:privateAccess out58.pos) + 4) {
                            (@:privateAccess out58.__expand(0));
                        }
                        (@:privateAccess out58.b).setI32((@:privateAccess out58.pos), var691);
                        @:privateAccess out58.pos += 4;
                    }
                    for (var28 in vIncompatibleHeads) {
                        if (var28 == null) {
                            var out59: haxe.io.BytesBuffer;
                            out59 = __ctx.out;
                            if ((@:privateAccess out59.pos) == (@:privateAccess out59.size)) {
                                (@:privateAccess out59.__expand(0));
                            }
                            var b50: hl.Bytes;
                            b50 = (@:privateAccess out59.b);
                            var pos66: Int;
                            pos66 = (@:privateAccess out59.pos);
                            @:privateAccess out59.pos = pos66 + 1;
                            b50[pos66] = 0;
                        } else {
                            var var736: Int;
                            var736 = 0;
                            if (var28.head != null) {
                                var736 = var736 | 1;
                            }
                            var var741: Int;
                            var741 = var736 + 1;
                            if (var736 + 1 >= 0 && var736 + 1 < 128) {
                                var out60: haxe.io.BytesBuffer;
                                out60 = __ctx.out;
                                if ((@:privateAccess out60.pos) == (@:privateAccess out60.size)) {
                                    (@:privateAccess out60.__expand(0));
                                }
                                var b51: hl.Bytes;
                                b51 = (@:privateAccess out60.b);
                                var pos67: Int;
                                pos67 = (@:privateAccess out60.pos);
                                @:privateAccess out60.pos = pos67 + 1;
                                b51[pos67] = var741;
                            } else {
                                var out61: haxe.io.BytesBuffer;
                                out61 = __ctx.out;
                                if ((@:privateAccess out61.pos) == (@:privateAccess out61.size)) {
                                    (@:privateAccess out61.__expand(0));
                                }
                                var b52: hl.Bytes;
                                b52 = (@:privateAccess out61.b);
                                var pos68: Int;
                                pos68 = (@:privateAccess out61.pos);
                                @:privateAccess out61.pos = pos68 + 1;
                                b52[pos68] = 128;
                                var out62: haxe.io.BytesBuffer;
                                out62 = __ctx.out;
                                var pos69: Int;
                                pos69 = (@:privateAccess out62.pos);
                                if ((@:privateAccess out62.size) < (@:privateAccess out62.pos) + 4) {
                                    (@:privateAccess out62.__expand(0));
                                }
                                var b53: hl.Bytes;
                                b53 = (@:privateAccess out62.b);
                                var pos70: Int;
                                pos70 = (@:privateAccess out62.pos);
                                b53.setI32((@:privateAccess out62.pos), var741);
                                var pos71: Int;
                                pos71 = (@:privateAccess out62.pos);
                                @:privateAccess out62.pos += 4;
                            }
                            if (var736 & 1 != 0) {
                                var head2: String;
                                head2 = var28.head;
                                if (head2 == null) {
                                    var out63: haxe.io.BytesBuffer;
                                    out63 = __ctx.out;
                                    if ((@:privateAccess out63.pos) == (@:privateAccess out63.size)) {
                                        (@:privateAccess out63.__expand(0));
                                    }
                                    var b54: hl.Bytes;
                                    b54 = (@:privateAccess out63.b);
                                    var pos72: Int;
                                    pos72 = (@:privateAccess out63.pos);
                                    @:privateAccess out63.pos = pos72 + 1;
                                    b54[pos72] = 0;
                                } else {
                                    var ofString5: haxe.io.Bytes;
                                    ofString5 = haxe.io.Bytes.ofString(head2, null);
                                    var length2: Int;
                                    length2 = ofString5.length;
                                    var var789: Int;
                                    var789 = ofString5.length + 1;
                                    if (var789 >= 0 && var789 < 128) {
                                        var out64: haxe.io.BytesBuffer;
                                        out64 = __ctx.out;
                                        if ((@:privateAccess out64.pos) == (@:privateAccess out64.size)) {
                                            (@:privateAccess out64.__expand(0));
                                        }
                                        var b55: hl.Bytes;
                                        b55 = (@:privateAccess out64.b);
                                        var pos73: Int;
                                        pos73 = (@:privateAccess out64.pos);
                                        @:privateAccess out64.pos = pos73 + 1;
                                        b55[pos73] = var789;
                                    } else {
                                        var out65: haxe.io.BytesBuffer;
                                        out65 = __ctx.out;
                                        if ((@:privateAccess out65.pos) == (@:privateAccess out65.size)) {
                                            (@:privateAccess out65.__expand(0));
                                        }
                                        var b56: hl.Bytes;
                                        b56 = (@:privateAccess out65.b);
                                        var pos74: Int;
                                        pos74 = (@:privateAccess out65.pos);
                                        @:privateAccess out65.pos = pos74 + 1;
                                        b56[pos74] = 128;
                                        var out66: haxe.io.BytesBuffer;
                                        out66 = __ctx.out;
                                        var pos75: Int;
                                        pos75 = (@:privateAccess out66.pos);
                                        if ((@:privateAccess out66.size) < (@:privateAccess out66.pos) + 4) {
                                            (@:privateAccess out66.__expand(0));
                                        }
                                        var b57: hl.Bytes;
                                        b57 = (@:privateAccess out66.b);
                                        var pos76: Int;
                                        pos76 = (@:privateAccess out66.pos);
                                        b57.setI32((@:privateAccess out66.pos), var789);
                                        var pos77: Int;
                                        pos77 = (@:privateAccess out66.pos);
                                        @:privateAccess out66.pos += 4;
                                    }
                                    (@:privateAccess __ctx.out.__add((@:privateAccess ofString5.b), 0, ofString5.length));
                                }
                            }
                        }
                    }
                }
            }
            if (fbits & 16 != 0) {
                var vItem: String;
                vItem = v.item;
                if (vItem == null) {
                    var out67: haxe.io.BytesBuffer;
                    out67 = __ctx.out;
                    if ((@:privateAccess out67.pos) == (@:privateAccess out67.size)) {
                        (@:privateAccess out67.__expand(0));
                    }
                    var b58: hl.Bytes;
                    b58 = (@:privateAccess out67.b);
                    var pos78: Int;
                    pos78 = (@:privateAccess out67.pos);
                    @:privateAccess out67.pos = pos78 + 1;
                    b58[pos78] = 0;
                } else {
                    var ofString6: haxe.io.Bytes;
                    ofString6 = haxe.io.Bytes.ofString(vItem, null);
                    var var841: Int;
                    var841 = ofString6.length + 1;
                    if (var841 >= 0 && var841 < 128) {
                        var out68: haxe.io.BytesBuffer;
                        out68 = __ctx.out;
                        if ((@:privateAccess out68.pos) == (@:privateAccess out68.size)) {
                            (@:privateAccess out68.__expand(0));
                        }
                        var b59: hl.Bytes;
                        b59 = (@:privateAccess out68.b);
                        var pos79: Int;
                        pos79 = (@:privateAccess out68.pos);
                        @:privateAccess out68.pos = pos79 + 1;
                        b59[pos79] = var841;
                    } else {
                        var out69: haxe.io.BytesBuffer;
                        out69 = __ctx.out;
                        if ((@:privateAccess out69.pos) == (@:privateAccess out69.size)) {
                            (@:privateAccess out69.__expand(0));
                        }
                        var b60: hl.Bytes;
                        b60 = (@:privateAccess out69.b);
                        var pos80: Int;
                        pos80 = (@:privateAccess out69.pos);
                        @:privateAccess out69.pos = pos80 + 1;
                        b60[pos80] = 128;
                        var out70: haxe.io.BytesBuffer;
                        out70 = __ctx.out;
                        if ((@:privateAccess out70.size) < (@:privateAccess out70.pos) + 4) {
                            (@:privateAccess out70.__expand(0));
                        }
                        (@:privateAccess out70.b).setI32((@:privateAccess out70.pos), var841);
                        @:privateAccess out70.pos += 4;
                    }
                    (@:privateAccess __ctx.out.__add((@:privateAccess ofString6.b), 0, ofString6.length));
                }
            }
            if (fbits & 32 != 0) {
                var vModel: String;
                vModel = v.model;
                if (vModel == null) {
                    var out71: haxe.io.BytesBuffer;
                    out71 = __ctx.out;
                    if ((@:privateAccess out71.pos) == (@:privateAccess out71.size)) {
                        (@:privateAccess out71.__expand(0));
                    }
                    var b61: hl.Bytes;
                    b61 = (@:privateAccess out71.b);
                    var pos81: Int;
                    pos81 = (@:privateAccess out71.pos);
                    @:privateAccess out71.pos = pos81 + 1;
                    b61[pos81] = 0;
                } else {
                    var ofString7: haxe.io.Bytes;
                    ofString7 = haxe.io.Bytes.ofString(vModel, null);
                    var var893: Int;
                    var893 = ofString7.length + 1;
                    if (var893 >= 0 && var893 < 128) {
                        var out72: haxe.io.BytesBuffer;
                        out72 = __ctx.out;
                        if ((@:privateAccess out72.pos) == (@:privateAccess out72.size)) {
                            (@:privateAccess out72.__expand(0));
                        }
                        var b62: hl.Bytes;
                        b62 = (@:privateAccess out72.b);
                        var pos82: Int;
                        pos82 = (@:privateAccess out72.pos);
                        @:privateAccess out72.pos = pos82 + 1;
                        b62[pos82] = var893;
                    } else {
                        var out73: haxe.io.BytesBuffer;
                        out73 = __ctx.out;
                        if ((@:privateAccess out73.pos) == (@:privateAccess out73.size)) {
                            (@:privateAccess out73.__expand(0));
                        }
                        var b63: hl.Bytes;
                        b63 = (@:privateAccess out73.b);
                        var pos83: Int;
                        pos83 = (@:privateAccess out73.pos);
                        @:privateAccess out73.pos = pos83 + 1;
                        b63[pos83] = 128;
                        var out74: haxe.io.BytesBuffer;
                        out74 = __ctx.out;
                        if ((@:privateAccess out74.size) < (@:privateAccess out74.pos) + 4) {
                            (@:privateAccess out74.__expand(0));
                        }
                        (@:privateAccess out74.b).setI32((@:privateAccess out74.pos), var893);
                        @:privateAccess out74.pos += 4;
                    }
                    (@:privateAccess __ctx.out.__add((@:privateAccess ofString7.b), 0, ofString7.length));
                }
            }
            var var929: Int = (v.onlyDefaultHead ? 1 : 0);
            var out75: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out75.pos) == (@:privateAccess out75.size)) {
                (@:privateAccess out75.__expand(0));
            }
            var b64: hl.Bytes = (@:privateAccess out75.b);
            var pos84: Int = (@:privateAccess out75.pos);
            @:privateAccess out75.pos = pos84 + 1;
            b64[pos84] = var929;
            var vScarfBlendMode: Int = v.scarfBlendMode;
            if (vScarfBlendMode >= 0 && vScarfBlendMode < 128) {
                var out76: haxe.io.BytesBuffer;
                out76 = __ctx.out;
                if ((@:privateAccess out76.pos) == (@:privateAccess out76.size)) {
                    (@:privateAccess out76.__expand(0));
                }
                var b65: hl.Bytes;
                b65 = (@:privateAccess out76.b);
                var pos85: Int;
                pos85 = (@:privateAccess out76.pos);
                @:privateAccess out76.pos = pos85 + 1;
                b65[pos85] = vScarfBlendMode;
            } else {
                var out77: haxe.io.BytesBuffer;
                out77 = __ctx.out;
                if ((@:privateAccess out77.pos) == (@:privateAccess out77.size)) {
                    (@:privateAccess out77.__expand(0));
                }
                var b66: hl.Bytes;
                b66 = (@:privateAccess out77.b);
                var pos86: Int;
                pos86 = (@:privateAccess out77.pos);
                @:privateAccess out77.pos = pos86 + 1;
                b66[pos86] = 128;
                var out78: haxe.io.BytesBuffer;
                out78 = __ctx.out;
                if ((@:privateAccess out78.size) < (@:privateAccess out78.pos) + 4) {
                    (@:privateAccess out78.__expand(0));
                }
                (@:privateAccess out78.b).setI32((@:privateAccess out78.pos), vScarfBlendMode);
                @:privateAccess out78.pos += 4;
            }
            if (fbits & 64 != 0) {
                var vScarfs: Array<{ var attachOffX: Float; var attachOffY: Float; @:optional var color: Null<Int>; var cosOffset: Float; var count: Int; @:optional var extraSprLength: Null<Int>; var friction: Float; var gravity: Float; var maxLength: Float; var minLength: Float; var onFront: Bool; @:optional var props: { @:optional var backColor: Null<Int>; @:optional var customAttach: String; @:optional var depthScaleFactor: Null<Float>; @:optional var isCape: Null<Bool>; @:optional var linkTo: Null<Int>; @:optional var lockBehind: Null<Bool>; @:optional var oscilFactor: Null<Float>; @:optional var rotScale: Null<Float>; }; @:optional var sprId: String; var thickness: Float; }>;
                vScarfs = cast v.scarfs;
                if (vScarfs == null) {
                    var out79: haxe.io.BytesBuffer;
                    out79 = __ctx.out;
                    if ((@:privateAccess out79.pos) == (@:privateAccess out79.size)) {
                        (@:privateAccess out79.__expand(0));
                    }
                    var b67: hl.Bytes;
                    b67 = (@:privateAccess out79.b);
                    var pos87: Int;
                    pos87 = (@:privateAccess out79.pos);
                    @:privateAccess out79.pos = pos87 + 1;
                    b67[pos87] = 0;
                } else {
                    var var984: Int;
                    var984 = vScarfs.length + 1;
                    if (var984 >= 0 && var984 < 128) {
                        var out80: haxe.io.BytesBuffer;
                        out80 = __ctx.out;
                        if ((@:privateAccess out80.pos) == (@:privateAccess out80.size)) {
                            (@:privateAccess out80.__expand(0));
                        }
                        var b68: hl.Bytes;
                        b68 = (@:privateAccess out80.b);
                        var pos88: Int;
                        pos88 = (@:privateAccess out80.pos);
                        @:privateAccess out80.pos = pos88 + 1;
                        b68[pos88] = var984;
                    } else {
                        var out81: haxe.io.BytesBuffer;
                        out81 = __ctx.out;
                        if ((@:privateAccess out81.pos) == (@:privateAccess out81.size)) {
                            (@:privateAccess out81.__expand(0));
                        }
                        var b69: hl.Bytes;
                        b69 = (@:privateAccess out81.b);
                        var pos89: Int;
                        pos89 = (@:privateAccess out81.pos);
                        @:privateAccess out81.pos = pos89 + 1;
                        b69[pos89] = 128;
                        var out82: haxe.io.BytesBuffer;
                        out82 = __ctx.out;
                        if ((@:privateAccess out82.size) < (@:privateAccess out82.pos) + 4) {
                            (@:privateAccess out82.__expand(0));
                        }
                        (@:privateAccess out82.b).setI32((@:privateAccess out82.pos), var984);
                        @:privateAccess out82.pos += 4;
                    }
                    for (var29 in vScarfs) {
                        if (var29 == null) {
                            var out83: haxe.io.BytesBuffer;
                            out83 = __ctx.out;
                            if ((@:privateAccess out83.pos) == (@:privateAccess out83.size)) {
                                (@:privateAccess out83.__expand(0));
                            }
                            var b70: hl.Bytes;
                            b70 = (@:privateAccess out83.b);
                            var pos90: Int;
                            pos90 = (@:privateAccess out83.pos);
                            @:privateAccess out83.pos = pos90 + 1;
                            b70[pos90] = 0;
                        } else {
                            var var1029: Int;
                            var1029 = 0;
                            if (var29.color != null) {
                                var1029 = var1029 | 1;
                            }
                            if (var29.extraSprLength != null) {
                                var1029 = var1029 | 2;
                            }
                            if (var29.props != null) {
                                var1029 = var1029 | 4;
                            }
                            if (var29.sprId != null) {
                                var1029 = var1029 | 8;
                            }
                            var var1042: Int;
                            var1042 = var1029 + 1;
                            if (var1029 + 1 >= 0 && var1029 + 1 < 128) {
                                var out84: haxe.io.BytesBuffer;
                                out84 = __ctx.out;
                                if ((@:privateAccess out84.pos) == (@:privateAccess out84.size)) {
                                    (@:privateAccess out84.__expand(0));
                                }
                                var b71: hl.Bytes;
                                b71 = (@:privateAccess out84.b);
                                var pos91: Int;
                                pos91 = (@:privateAccess out84.pos);
                                @:privateAccess out84.pos = pos91 + 1;
                                b71[pos91] = var1042;
                            } else {
                                var out85: haxe.io.BytesBuffer;
                                out85 = __ctx.out;
                                if ((@:privateAccess out85.pos) == (@:privateAccess out85.size)) {
                                    (@:privateAccess out85.__expand(0));
                                }
                                var b72: hl.Bytes;
                                b72 = (@:privateAccess out85.b);
                                var pos92: Int;
                                pos92 = (@:privateAccess out85.pos);
                                @:privateAccess out85.pos = pos92 + 1;
                                b72[pos92] = 128;
                                var out86: haxe.io.BytesBuffer;
                                out86 = __ctx.out;
                                var pos93: Int;
                                pos93 = (@:privateAccess out86.pos);
                                if ((@:privateAccess out86.size) < (@:privateAccess out86.pos) + 4) {
                                    (@:privateAccess out86.__expand(0));
                                }
                                var b73: hl.Bytes;
                                b73 = (@:privateAccess out86.b);
                                var pos94: Int;
                                pos94 = (@:privateAccess out86.pos);
                                b73.setI32((@:privateAccess out86.pos), var1042);
                                var pos95: Int;
                                pos95 = (@:privateAccess out86.pos);
                                @:privateAccess out86.pos += 4;
                            }
                            var attachOffX2: Float;
                            attachOffX2 = var29.attachOffX;
                            var out87: haxe.io.BytesBuffer;
                            out87 = __ctx.out;
                            var pos96: Int;
                            pos96 = (@:privateAccess out87.pos);
                            if ((@:privateAccess out87.size) < (@:privateAccess out87.pos) + 4) {
                                (@:privateAccess out87.__expand(0));
                            }
                            var pos97: Int;
                            pos97 = (@:privateAccess out87.pos);
                            if ((@:privateAccess out87.pos) & 3 == 0) {
                                (@:privateAccess out87.b).setF32((@:privateAccess out87.pos), attachOffX2);
                            } else {
                                var bytesAlignBuffer3: hl.Bytes;
                                bytesAlignBuffer3 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                var var1090: Single;
                                var1090 = attachOffX2;
                                bytesAlignBuffer3.setF32(0, var1090);
                                ((@:privateAccess out87.b)).blit((@:privateAccess out87.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            var pos98: Int;
                            pos98 = (@:privateAccess out87.pos);
                            var var1099: Int;
                            var1099 = (@:privateAccess out87.pos) + 4;
                            @:privateAccess out87.pos = var1099;
                            var attachOffY2: Float;
                            attachOffY2 = var29.attachOffY;
                            var out88: haxe.io.BytesBuffer;
                            out88 = __ctx.out;
                            var pos99: Int;
                            pos99 = (@:privateAccess out88.pos);
                            if ((@:privateAccess out88.size) < (@:privateAccess out88.pos) + 4) {
                                (@:privateAccess out88.__expand(0));
                            }
                            var pos100: Int;
                            pos100 = (@:privateAccess out88.pos);
                            if ((@:privateAccess out88.pos) & 3 == 0) {
                                (@:privateAccess out88.b).setF32((@:privateAccess out88.pos), attachOffY2);
                            } else {
                                var bytesAlignBuffer4: hl.Bytes;
                                bytesAlignBuffer4 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                var var1117: Single;
                                var1117 = attachOffY2;
                                bytesAlignBuffer4.setF32(0, var1117);
                                ((@:privateAccess out88.b)).blit((@:privateAccess out88.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            var pos101: Int;
                            pos101 = (@:privateAccess out88.pos);
                            var var1126: Int;
                            var1126 = (@:privateAccess out88.pos) + 4;
                            @:privateAccess out88.pos = var1126;
                            if (var1029 & 1 != 0) {
                                if (var29.color == null) {
                                    var out89: haxe.io.BytesBuffer;
                                    out89 = __ctx.out;
                                    if ((@:privateAccess out89.pos) == (@:privateAccess out89.size)) {
                                        (@:privateAccess out89.__expand(0));
                                    }
                                    var b74: hl.Bytes;
                                    b74 = (@:privateAccess out89.b);
                                    var pos102: Int;
                                    pos102 = (@:privateAccess out89.pos);
                                    @:privateAccess out89.pos = pos102 + 1;
                                    b74[pos102] = 0;
                                } else {
                                    var out90: haxe.io.BytesBuffer;
                                    out90 = __ctx.out;
                                    if ((@:privateAccess out90.pos) == (@:privateAccess out90.size)) {
                                        (@:privateAccess out90.__expand(0));
                                    }
                                    var b75: hl.Bytes;
                                    b75 = (@:privateAccess out90.b);
                                    var pos103: Int;
                                    pos103 = (@:privateAccess out90.pos);
                                    @:privateAccess out90.pos = pos103 + 1;
                                    b75[pos103] = 1;
                                    var color2: Null<Int>;
                                    color2 = var29.color;
                                    var color3: Int;
                                    color3 = cast(var29.color, Int);
                                    if (color3 >= 0 && color3 < 128) {
                                        var out91: haxe.io.BytesBuffer;
                                        out91 = __ctx.out;
                                        if ((@:privateAccess out91.pos) == (@:privateAccess out91.size)) {
                                            (@:privateAccess out91.__expand(0));
                                        }
                                        var b76: hl.Bytes;
                                        b76 = (@:privateAccess out91.b);
                                        var pos104: Int;
                                        pos104 = (@:privateAccess out91.pos);
                                        @:privateAccess out91.pos = pos104 + 1;
                                        b76[pos104] = color3;
                                    } else {
                                        var out92: haxe.io.BytesBuffer;
                                        out92 = __ctx.out;
                                        if ((@:privateAccess out92.pos) == (@:privateAccess out92.size)) {
                                            (@:privateAccess out92.__expand(0));
                                        }
                                        var b77: hl.Bytes;
                                        b77 = (@:privateAccess out92.b);
                                        var pos105: Int;
                                        pos105 = (@:privateAccess out92.pos);
                                        @:privateAccess out92.pos = pos105 + 1;
                                        b77[pos105] = 128;
                                        var out93: haxe.io.BytesBuffer;
                                        out93 = __ctx.out;
                                        var pos106: Int;
                                        pos106 = (@:privateAccess out93.pos);
                                        if ((@:privateAccess out93.size) < (@:privateAccess out93.pos) + 4) {
                                            (@:privateAccess out93.__expand(0));
                                        }
                                        var b78: hl.Bytes;
                                        b78 = (@:privateAccess out93.b);
                                        var pos107: Int;
                                        pos107 = (@:privateAccess out93.pos);
                                        b78.setI32((@:privateAccess out93.pos), color3);
                                        var pos108: Int;
                                        pos108 = (@:privateAccess out93.pos);
                                        @:privateAccess out93.pos += 4;
                                    }
                                }
                            }
                            var cosOffset2: Float;
                            cosOffset2 = var29.cosOffset;
                            var out94: haxe.io.BytesBuffer;
                            out94 = __ctx.out;
                            var pos109: Int;
                            pos109 = (@:privateAccess out94.pos);
                            if ((@:privateAccess out94.size) < (@:privateAccess out94.pos) + 4) {
                                (@:privateAccess out94.__expand(0));
                            }
                            var pos110: Int;
                            pos110 = (@:privateAccess out94.pos);
                            if ((@:privateAccess out94.pos) & 3 == 0) {
                                (@:privateAccess out94.b).setF32((@:privateAccess out94.pos), cosOffset2);
                            } else {
                                var bytesAlignBuffer5: hl.Bytes;
                                bytesAlignBuffer5 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                var var1198: Single;
                                var1198 = cosOffset2;
                                bytesAlignBuffer5.setF32(0, var1198);
                                ((@:privateAccess out94.b)).blit((@:privateAccess out94.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            var pos111: Int;
                            pos111 = (@:privateAccess out94.pos);
                            var var1207: Int;
                            var1207 = (@:privateAccess out94.pos) + 4;
                            @:privateAccess out94.pos = var1207;
                            var count2: Int;
                            count2 = var29.count;
                            if (count2 >= 0 && count2 < 128) {
                                var out95: haxe.io.BytesBuffer;
                                out95 = __ctx.out;
                                if ((@:privateAccess out95.pos) == (@:privateAccess out95.size)) {
                                    (@:privateAccess out95.__expand(0));
                                }
                                var b79: hl.Bytes;
                                b79 = (@:privateAccess out95.b);
                                var pos112: Int;
                                pos112 = (@:privateAccess out95.pos);
                                @:privateAccess out95.pos = pos112 + 1;
                                b79[pos112] = count2;
                            } else {
                                var out96: haxe.io.BytesBuffer;
                                out96 = __ctx.out;
                                if ((@:privateAccess out96.pos) == (@:privateAccess out96.size)) {
                                    (@:privateAccess out96.__expand(0));
                                }
                                var b80: hl.Bytes;
                                b80 = (@:privateAccess out96.b);
                                var pos113: Int;
                                pos113 = (@:privateAccess out96.pos);
                                @:privateAccess out96.pos = pos113 + 1;
                                b80[pos113] = 128;
                                var out97: haxe.io.BytesBuffer;
                                out97 = __ctx.out;
                                var pos114: Int;
                                pos114 = (@:privateAccess out97.pos);
                                if ((@:privateAccess out97.size) < (@:privateAccess out97.pos) + 4) {
                                    (@:privateAccess out97.__expand(0));
                                }
                                var b81: hl.Bytes;
                                b81 = (@:privateAccess out97.b);
                                var pos115: Int;
                                pos115 = (@:privateAccess out97.pos);
                                b81.setI32((@:privateAccess out97.pos), count2);
                                var pos116: Int;
                                pos116 = (@:privateAccess out97.pos);
                                @:privateAccess out97.pos += 4;
                            }
                            if (var1029 & 2 != 0) {
                                if (var29.extraSprLength == null) {
                                    var out98: haxe.io.BytesBuffer;
                                    out98 = __ctx.out;
                                    if ((@:privateAccess out98.pos) == (@:privateAccess out98.size)) {
                                        (@:privateAccess out98.__expand(0));
                                    }
                                    var b82: hl.Bytes;
                                    b82 = (@:privateAccess out98.b);
                                    var pos117: Int;
                                    pos117 = (@:privateAccess out98.pos);
                                    @:privateAccess out98.pos = pos117 + 1;
                                    b82[pos117] = 0;
                                } else {
                                    var out99: haxe.io.BytesBuffer;
                                    out99 = __ctx.out;
                                    if ((@:privateAccess out99.pos) == (@:privateAccess out99.size)) {
                                        (@:privateAccess out99.__expand(0));
                                    }
                                    var b83: hl.Bytes;
                                    b83 = (@:privateAccess out99.b);
                                    var pos118: Int;
                                    pos118 = (@:privateAccess out99.pos);
                                    @:privateAccess out99.pos = pos118 + 1;
                                    b83[pos118] = 1;
                                    var extraSprLength2: Null<Int>;
                                    extraSprLength2 = var29.extraSprLength;
                                    var extraSprLength3: Int;
                                    extraSprLength3 = cast(var29.extraSprLength, Int);
                                    if (extraSprLength3 >= 0 && extraSprLength3 < 128) {
                                        var out100: haxe.io.BytesBuffer;
                                        out100 = __ctx.out;
                                        if ((@:privateAccess out100.pos) == (@:privateAccess out100.size)) {
                                            (@:privateAccess out100.__expand(0));
                                        }
                                        var b84: hl.Bytes;
                                        b84 = (@:privateAccess out100.b);
                                        var pos119: Int;
                                        pos119 = (@:privateAccess out100.pos);
                                        @:privateAccess out100.pos = pos119 + 1;
                                        b84[pos119] = extraSprLength3;
                                    } else {
                                        var out101: haxe.io.BytesBuffer;
                                        out101 = __ctx.out;
                                        if ((@:privateAccess out101.pos) == (@:privateAccess out101.size)) {
                                            (@:privateAccess out101.__expand(0));
                                        }
                                        var b85: hl.Bytes;
                                        b85 = (@:privateAccess out101.b);
                                        var pos120: Int;
                                        pos120 = (@:privateAccess out101.pos);
                                        @:privateAccess out101.pos = pos120 + 1;
                                        b85[pos120] = 128;
                                        var out102: haxe.io.BytesBuffer;
                                        out102 = __ctx.out;
                                        var pos121: Int;
                                        pos121 = (@:privateAccess out102.pos);
                                        if ((@:privateAccess out102.size) < (@:privateAccess out102.pos) + 4) {
                                            (@:privateAccess out102.__expand(0));
                                        }
                                        var b86: hl.Bytes;
                                        b86 = (@:privateAccess out102.b);
                                        var pos122: Int;
                                        pos122 = (@:privateAccess out102.pos);
                                        b86.setI32((@:privateAccess out102.pos), extraSprLength3);
                                        var pos123: Int;
                                        pos123 = (@:privateAccess out102.pos);
                                        @:privateAccess out102.pos += 4;
                                    }
                                }
                            }
                            var friction2: Float;
                            friction2 = var29.friction;
                            var out103: haxe.io.BytesBuffer;
                            out103 = __ctx.out;
                            var pos124: Int;
                            pos124 = (@:privateAccess out103.pos);
                            if ((@:privateAccess out103.size) < (@:privateAccess out103.pos) + 4) {
                                (@:privateAccess out103.__expand(0));
                            }
                            var pos125: Int;
                            pos125 = (@:privateAccess out103.pos);
                            if ((@:privateAccess out103.pos) & 3 == 0) {
                                (@:privateAccess out103.b).setF32((@:privateAccess out103.pos), friction2);
                            } else {
                                var bytesAlignBuffer6: hl.Bytes;
                                bytesAlignBuffer6 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                var var1310: Single;
                                var1310 = friction2;
                                bytesAlignBuffer6.setF32(0, var1310);
                                ((@:privateAccess out103.b)).blit((@:privateAccess out103.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            var pos126: Int;
                            pos126 = (@:privateAccess out103.pos);
                            var var1319: Int;
                            var1319 = (@:privateAccess out103.pos) + 4;
                            @:privateAccess out103.pos = var1319;
                            var gravity2: Float;
                            gravity2 = var29.gravity;
                            var out104: haxe.io.BytesBuffer;
                            out104 = __ctx.out;
                            var pos127: Int;
                            pos127 = (@:privateAccess out104.pos);
                            if ((@:privateAccess out104.size) < (@:privateAccess out104.pos) + 4) {
                                (@:privateAccess out104.__expand(0));
                            }
                            var pos128: Int;
                            pos128 = (@:privateAccess out104.pos);
                            if ((@:privateAccess out104.pos) & 3 == 0) {
                                (@:privateAccess out104.b).setF32((@:privateAccess out104.pos), gravity2);
                            } else {
                                var bytesAlignBuffer7: hl.Bytes;
                                bytesAlignBuffer7 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                var var1337: Single;
                                var1337 = gravity2;
                                bytesAlignBuffer7.setF32(0, var1337);
                                ((@:privateAccess out104.b)).blit((@:privateAccess out104.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            var pos129: Int;
                            pos129 = (@:privateAccess out104.pos);
                            var var1346: Int;
                            var1346 = (@:privateAccess out104.pos) + 4;
                            @:privateAccess out104.pos = var1346;
                            var maxLength2: Float;
                            maxLength2 = var29.maxLength;
                            var out105: haxe.io.BytesBuffer;
                            out105 = __ctx.out;
                            var pos130: Int;
                            pos130 = (@:privateAccess out105.pos);
                            if ((@:privateAccess out105.size) < (@:privateAccess out105.pos) + 4) {
                                (@:privateAccess out105.__expand(0));
                            }
                            var pos131: Int;
                            pos131 = (@:privateAccess out105.pos);
                            if ((@:privateAccess out105.pos) & 3 == 0) {
                                (@:privateAccess out105.b).setF32((@:privateAccess out105.pos), maxLength2);
                            } else {
                                var bytesAlignBuffer8: hl.Bytes;
                                bytesAlignBuffer8 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                var var1364: Single;
                                var1364 = maxLength2;
                                bytesAlignBuffer8.setF32(0, var1364);
                                ((@:privateAccess out105.b)).blit((@:privateAccess out105.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            var pos132: Int;
                            pos132 = (@:privateAccess out105.pos);
                            var var1373: Int;
                            var1373 = (@:privateAccess out105.pos) + 4;
                            @:privateAccess out105.pos = var1373;
                            var minLength2: Float;
                            minLength2 = var29.minLength;
                            var out106: haxe.io.BytesBuffer;
                            out106 = __ctx.out;
                            var pos133: Int;
                            pos133 = (@:privateAccess out106.pos);
                            if ((@:privateAccess out106.size) < (@:privateAccess out106.pos) + 4) {
                                (@:privateAccess out106.__expand(0));
                            }
                            var pos134: Int;
                            pos134 = (@:privateAccess out106.pos);
                            if ((@:privateAccess out106.pos) & 3 == 0) {
                                (@:privateAccess out106.b).setF32((@:privateAccess out106.pos), minLength2);
                            } else {
                                var bytesAlignBuffer9: hl.Bytes;
                                bytesAlignBuffer9 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                var var1391: Single;
                                var1391 = minLength2;
                                bytesAlignBuffer9.setF32(0, var1391);
                                ((@:privateAccess out106.b)).blit((@:privateAccess out106.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            var pos135: Int;
                            pos135 = (@:privateAccess out106.pos);
                            var var1400: Int;
                            var1400 = (@:privateAccess out106.pos) + 4;
                            @:privateAccess out106.pos = var1400;
                            var var1402: Int;
                            var1402 = (var29.onFront ? 1 : 0);
                            var out107: haxe.io.BytesBuffer;
                            out107 = __ctx.out;
                            if ((@:privateAccess out107.pos) == (@:privateAccess out107.size)) {
                                (@:privateAccess out107.__expand(0));
                            }
                            var b87: hl.Bytes;
                            b87 = (@:privateAccess out107.b);
                            var pos136: Int;
                            pos136 = (@:privateAccess out107.pos);
                            @:privateAccess out107.pos = pos136 + 1;
                            b87[pos136] = var1402;
                            if (var1029 & 4 != 0) {
                                var props2: { @:optional var backColor: Null<Int>; @:optional var customAttach: String; @:optional var depthScaleFactor: Null<Float>; @:optional var isCape: Null<Bool>; @:optional var linkTo: Null<Int>; @:optional var lockBehind: Null<Bool>; @:optional var oscilFactor: Null<Float>; @:optional var rotScale: Null<Float>; };
                                props2 = var29.props;
                                if (props2 == null) {
                                    var out108: haxe.io.BytesBuffer;
                                    out108 = __ctx.out;
                                    if ((@:privateAccess out108.pos) == (@:privateAccess out108.size)) {
                                        (@:privateAccess out108.__expand(0));
                                    }
                                    var b88: hl.Bytes;
                                    b88 = (@:privateAccess out108.b);
                                    var pos137: Int;
                                    pos137 = (@:privateAccess out108.pos);
                                    @:privateAccess out108.pos = pos137 + 1;
                                    b88[pos137] = 0;
                                } else {
                                    var var1424: Int;
                                    var1424 = 0;
                                    if (props2.backColor != null) {
                                        var1424 = var1424 | 1;
                                    }
                                    if (props2.customAttach != null) {
                                        var1424 = var1424 | 2;
                                    }
                                    if (props2.depthScaleFactor != null) {
                                        var1424 = var1424 | 4;
                                    }
                                    if (props2.isCape != null) {
                                        var1424 = var1424 | 8;
                                    }
                                    if (props2.linkTo != null) {
                                        var1424 = var1424 | 16;
                                    }
                                    if (props2.lockBehind != null) {
                                        var1424 = var1424 | 32;
                                    }
                                    if (props2.oscilFactor != null) {
                                        var1424 = var1424 | 64;
                                    }
                                    if (props2.rotScale != null) {
                                        var1424 = var1424 | 128;
                                    }
                                    var var1450: Int;
                                    var1450 = var1424 + 1;
                                    if (var1424 + 1 >= 0 && var1424 + 1 < 128) {
                                        var out109: haxe.io.BytesBuffer;
                                        out109 = __ctx.out;
                                        if ((@:privateAccess out109.pos) == (@:privateAccess out109.size)) {
                                            (@:privateAccess out109.__expand(0));
                                        }
                                        var b89: hl.Bytes;
                                        b89 = (@:privateAccess out109.b);
                                        var pos138: Int;
                                        pos138 = (@:privateAccess out109.pos);
                                        @:privateAccess out109.pos = pos138 + 1;
                                        b89[pos138] = var1450;
                                    } else {
                                        var out110: haxe.io.BytesBuffer;
                                        out110 = __ctx.out;
                                        if ((@:privateAccess out110.pos) == (@:privateAccess out110.size)) {
                                            (@:privateAccess out110.__expand(0));
                                        }
                                        var b90: hl.Bytes;
                                        b90 = (@:privateAccess out110.b);
                                        var pos139: Int;
                                        pos139 = (@:privateAccess out110.pos);
                                        @:privateAccess out110.pos = pos139 + 1;
                                        b90[pos139] = 128;
                                        var out111: haxe.io.BytesBuffer;
                                        out111 = __ctx.out;
                                        var pos140: Int;
                                        pos140 = (@:privateAccess out111.pos);
                                        if ((@:privateAccess out111.size) < (@:privateAccess out111.pos) + 4) {
                                            (@:privateAccess out111.__expand(0));
                                        }
                                        var b91: hl.Bytes;
                                        b91 = (@:privateAccess out111.b);
                                        var pos141: Int;
                                        pos141 = (@:privateAccess out111.pos);
                                        b91.setI32((@:privateAccess out111.pos), var1450);
                                        var pos142: Int;
                                        pos142 = (@:privateAccess out111.pos);
                                        @:privateAccess out111.pos += 4;
                                    }
                                    if (var1424 & 1 != 0) {
                                        if (props2.backColor == null) {
                                            var out112: haxe.io.BytesBuffer;
                                            out112 = __ctx.out;
                                            if ((@:privateAccess out112.pos) == (@:privateAccess out112.size)) {
                                                (@:privateAccess out112.__expand(0));
                                            }
                                            var b92: hl.Bytes;
                                            b92 = (@:privateAccess out112.b);
                                            var pos143: Int;
                                            pos143 = (@:privateAccess out112.pos);
                                            @:privateAccess out112.pos = pos143 + 1;
                                            b92[pos143] = 0;
                                        } else {
                                            var out113: haxe.io.BytesBuffer;
                                            out113 = __ctx.out;
                                            if ((@:privateAccess out113.pos) == (@:privateAccess out113.size)) {
                                                (@:privateAccess out113.__expand(0));
                                            }
                                            var b93: hl.Bytes;
                                            b93 = (@:privateAccess out113.b);
                                            var pos144: Int;
                                            pos144 = (@:privateAccess out113.pos);
                                            @:privateAccess out113.pos = pos144 + 1;
                                            b93[pos144] = 1;
                                            var backColor2: Null<Int>;
                                            backColor2 = props2.backColor;
                                            var backColor3: Int;
                                            backColor3 = cast(props2.backColor, Int);
                                            if (backColor3 >= 0 && backColor3 < 128) {
                                                var out114: haxe.io.BytesBuffer;
                                                out114 = __ctx.out;
                                                if ((@:privateAccess out114.pos) == (@:privateAccess out114.size)) {
                                                    (@:privateAccess out114.__expand(0));
                                                }
                                                var b94: hl.Bytes;
                                                b94 = (@:privateAccess out114.b);
                                                var pos145: Int;
                                                pos145 = (@:privateAccess out114.pos);
                                                @:privateAccess out114.pos = pos145 + 1;
                                                b94[pos145] = backColor3;
                                            } else {
                                                var out115: haxe.io.BytesBuffer;
                                                out115 = __ctx.out;
                                                if ((@:privateAccess out115.pos) == (@:privateAccess out115.size)) {
                                                    (@:privateAccess out115.__expand(0));
                                                }
                                                var b95: hl.Bytes;
                                                b95 = (@:privateAccess out115.b);
                                                var pos146: Int;
                                                pos146 = (@:privateAccess out115.pos);
                                                @:privateAccess out115.pos = pos146 + 1;
                                                b95[pos146] = 128;
                                                var out116: haxe.io.BytesBuffer;
                                                out116 = __ctx.out;
                                                var pos147: Int;
                                                pos147 = (@:privateAccess out116.pos);
                                                if ((@:privateAccess out116.size) < (@:privateAccess out116.pos) + 4) {
                                                    (@:privateAccess out116.__expand(0));
                                                }
                                                var b96: hl.Bytes;
                                                b96 = (@:privateAccess out116.b);
                                                var pos148: Int;
                                                pos148 = (@:privateAccess out116.pos);
                                                b96.setI32((@:privateAccess out116.pos), backColor3);
                                                var pos149: Int;
                                                pos149 = (@:privateAccess out116.pos);
                                                @:privateAccess out116.pos += 4;
                                            }
                                        }
                                    }
                                    if (var1424 & 2 != 0) {
                                        var customAttach2: String;
                                        customAttach2 = props2.customAttach;
                                        if (customAttach2 == null) {
                                            var out117: haxe.io.BytesBuffer;
                                            out117 = __ctx.out;
                                            if ((@:privateAccess out117.pos) == (@:privateAccess out117.size)) {
                                                (@:privateAccess out117.__expand(0));
                                            }
                                            var b97: hl.Bytes;
                                            b97 = (@:privateAccess out117.b);
                                            var pos150: Int;
                                            pos150 = (@:privateAccess out117.pos);
                                            @:privateAccess out117.pos = pos150 + 1;
                                            b97[pos150] = 0;
                                        } else {
                                            var ofString8: haxe.io.Bytes;
                                            ofString8 = haxe.io.Bytes.ofString(customAttach2, null);
                                            var length3: Int;
                                            length3 = ofString8.length;
                                            var var1551: Int;
                                            var1551 = ofString8.length + 1;
                                            if (var1551 >= 0 && var1551 < 128) {
                                                var out118: haxe.io.BytesBuffer;
                                                out118 = __ctx.out;
                                                if ((@:privateAccess out118.pos) == (@:privateAccess out118.size)) {
                                                    (@:privateAccess out118.__expand(0));
                                                }
                                                var b98: hl.Bytes;
                                                b98 = (@:privateAccess out118.b);
                                                var pos151: Int;
                                                pos151 = (@:privateAccess out118.pos);
                                                @:privateAccess out118.pos = pos151 + 1;
                                                b98[pos151] = var1551;
                                            } else {
                                                var out119: haxe.io.BytesBuffer;
                                                out119 = __ctx.out;
                                                if ((@:privateAccess out119.pos) == (@:privateAccess out119.size)) {
                                                    (@:privateAccess out119.__expand(0));
                                                }
                                                var b99: hl.Bytes;
                                                b99 = (@:privateAccess out119.b);
                                                var pos152: Int;
                                                pos152 = (@:privateAccess out119.pos);
                                                @:privateAccess out119.pos = pos152 + 1;
                                                b99[pos152] = 128;
                                                var out120: haxe.io.BytesBuffer;
                                                out120 = __ctx.out;
                                                var pos153: Int;
                                                pos153 = (@:privateAccess out120.pos);
                                                if ((@:privateAccess out120.size) < (@:privateAccess out120.pos) + 4) {
                                                    (@:privateAccess out120.__expand(0));
                                                }
                                                var b100: hl.Bytes;
                                                b100 = (@:privateAccess out120.b);
                                                var pos154: Int;
                                                pos154 = (@:privateAccess out120.pos);
                                                b100.setI32((@:privateAccess out120.pos), var1551);
                                                var pos155: Int;
                                                pos155 = (@:privateAccess out120.pos);
                                                @:privateAccess out120.pos += 4;
                                            }
                                            (@:privateAccess __ctx.out.__add((@:privateAccess ofString8.b), 0, ofString8.length));
                                        }
                                    }
                                    if (var1424 & 4 != 0) {
                                        if (props2.depthScaleFactor == null) {
                                            var out121: haxe.io.BytesBuffer;
                                            out121 = __ctx.out;
                                            if ((@:privateAccess out121.pos) == (@:privateAccess out121.size)) {
                                                (@:privateAccess out121.__expand(0));
                                            }
                                            var b101: hl.Bytes;
                                            b101 = (@:privateAccess out121.b);
                                            var pos156: Int;
                                            pos156 = (@:privateAccess out121.pos);
                                            @:privateAccess out121.pos = pos156 + 1;
                                            b101[pos156] = 0;
                                        } else {
                                            var out122: haxe.io.BytesBuffer;
                                            out122 = __ctx.out;
                                            if ((@:privateAccess out122.pos) == (@:privateAccess out122.size)) {
                                                (@:privateAccess out122.__expand(0));
                                            }
                                            var b102: hl.Bytes;
                                            b102 = (@:privateAccess out122.b);
                                            var pos157: Int;
                                            pos157 = (@:privateAccess out122.pos);
                                            @:privateAccess out122.pos = pos157 + 1;
                                            b102[pos157] = 1;
                                            var depthScaleFactor2: Null<Float>;
                                            depthScaleFactor2 = props2.depthScaleFactor;
                                            var depthScaleFactor3: Float;
                                            depthScaleFactor3 = cast(props2.depthScaleFactor, Float);
                                            var out123: haxe.io.BytesBuffer;
                                            out123 = __ctx.out;
                                            var pos158: Int;
                                            pos158 = (@:privateAccess out123.pos);
                                            if ((@:privateAccess out123.size) < (@:privateAccess out123.pos) + 4) {
                                                (@:privateAccess out123.__expand(0));
                                            }
                                            var pos159: Int;
                                            pos159 = (@:privateAccess out123.pos);
                                            if ((@:privateAccess out123.pos) & 3 == 0) {
                                                (@:privateAccess out123.b).setF32((@:privateAccess out123.pos), depthScaleFactor3);
                                            } else {
                                                var bytesAlignBuffer10: hl.Bytes;
                                                bytesAlignBuffer10 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                                var var1626: Single;
                                                var1626 = depthScaleFactor3;
                                                bytesAlignBuffer10.setF32(0, var1626);
                                                ((@:privateAccess out123.b)).blit((@:privateAccess out123.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                                            }
                                            var pos160: Int;
                                            pos160 = (@:privateAccess out123.pos);
                                            @:privateAccess out123.pos += 4;
                                        }
                                    }
                                    if (var1424 & 8 != 0) {
                                        if (props2.isCape == null) {
                                            var out124: haxe.io.BytesBuffer;
                                            out124 = __ctx.out;
                                            if ((@:privateAccess out124.pos) == (@:privateAccess out124.size)) {
                                                (@:privateAccess out124.__expand(0));
                                            }
                                            var b103: hl.Bytes;
                                            b103 = (@:privateAccess out124.b);
                                            var pos161: Int;
                                            pos161 = (@:privateAccess out124.pos);
                                            @:privateAccess out124.pos = pos161 + 1;
                                            b103[pos161] = 0;
                                        } else {
                                            var out125: haxe.io.BytesBuffer;
                                            out125 = __ctx.out;
                                            if ((@:privateAccess out125.pos) == (@:privateAccess out125.size)) {
                                                (@:privateAccess out125.__expand(0));
                                            }
                                            var b104: hl.Bytes;
                                            b104 = (@:privateAccess out125.b);
                                            var pos162: Int;
                                            pos162 = (@:privateAccess out125.pos);
                                            @:privateAccess out125.pos = pos162 + 1;
                                            b104[pos162] = 1;
                                            var isCape2: Null<Bool>;
                                            isCape2 = props2.isCape;
                                            var var1660: Int;
                                            var1660 = (cast(props2.isCape, Bool) ? 1 : 0);
                                            var out126: haxe.io.BytesBuffer;
                                            out126 = __ctx.out;
                                            if ((@:privateAccess out126.pos) == (@:privateAccess out126.size)) {
                                                (@:privateAccess out126.__expand(0));
                                            }
                                            var b105: hl.Bytes;
                                            b105 = (@:privateAccess out126.b);
                                            var pos163: Int;
                                            pos163 = (@:privateAccess out126.pos);
                                            @:privateAccess out126.pos = pos163 + 1;
                                            b105[pos163] = var1660;
                                        }
                                    }
                                    if (var1424 & 16 != 0) {
                                        if (props2.linkTo == null) {
                                            var out127: haxe.io.BytesBuffer;
                                            out127 = __ctx.out;
                                            if ((@:privateAccess out127.pos) == (@:privateAccess out127.size)) {
                                                (@:privateAccess out127.__expand(0));
                                            }
                                            var b106: hl.Bytes;
                                            b106 = (@:privateAccess out127.b);
                                            var pos164: Int;
                                            pos164 = (@:privateAccess out127.pos);
                                            @:privateAccess out127.pos = pos164 + 1;
                                            b106[pos164] = 0;
                                        } else {
                                            var out128: haxe.io.BytesBuffer;
                                            out128 = __ctx.out;
                                            if ((@:privateAccess out128.pos) == (@:privateAccess out128.size)) {
                                                (@:privateAccess out128.__expand(0));
                                            }
                                            var b107: hl.Bytes;
                                            b107 = (@:privateAccess out128.b);
                                            var pos165: Int;
                                            pos165 = (@:privateAccess out128.pos);
                                            @:privateAccess out128.pos = pos165 + 1;
                                            b107[pos165] = 1;
                                            var linkTo2: Null<Int>;
                                            linkTo2 = props2.linkTo;
                                            var linkTo3: Int;
                                            linkTo3 = cast(props2.linkTo, Int);
                                            if (linkTo3 >= 0 && linkTo3 < 128) {
                                                var out129: haxe.io.BytesBuffer;
                                                out129 = __ctx.out;
                                                if ((@:privateAccess out129.pos) == (@:privateAccess out129.size)) {
                                                    (@:privateAccess out129.__expand(0));
                                                }
                                                var b108: hl.Bytes;
                                                b108 = (@:privateAccess out129.b);
                                                var pos166: Int;
                                                pos166 = (@:privateAccess out129.pos);
                                                @:privateAccess out129.pos = pos166 + 1;
                                                b108[pos166] = linkTo3;
                                            } else {
                                                var out130: haxe.io.BytesBuffer;
                                                out130 = __ctx.out;
                                                if ((@:privateAccess out130.pos) == (@:privateAccess out130.size)) {
                                                    (@:privateAccess out130.__expand(0));
                                                }
                                                var b109: hl.Bytes;
                                                b109 = (@:privateAccess out130.b);
                                                var pos167: Int;
                                                pos167 = (@:privateAccess out130.pos);
                                                @:privateAccess out130.pos = pos167 + 1;
                                                b109[pos167] = 128;
                                                var out131: haxe.io.BytesBuffer;
                                                out131 = __ctx.out;
                                                var pos168: Int;
                                                pos168 = (@:privateAccess out131.pos);
                                                if ((@:privateAccess out131.size) < (@:privateAccess out131.pos) + 4) {
                                                    (@:privateAccess out131.__expand(0));
                                                }
                                                var b110: hl.Bytes;
                                                b110 = (@:privateAccess out131.b);
                                                var pos169: Int;
                                                pos169 = (@:privateAccess out131.pos);
                                                b110.setI32((@:privateAccess out131.pos), linkTo3);
                                                var pos170: Int;
                                                pos170 = (@:privateAccess out131.pos);
                                                @:privateAccess out131.pos += 4;
                                            }
                                        }
                                    }
                                    if (var1424 & 32 != 0) {
                                        if (props2.lockBehind == null) {
                                            var out132: haxe.io.BytesBuffer;
                                            out132 = __ctx.out;
                                            if ((@:privateAccess out132.pos) == (@:privateAccess out132.size)) {
                                                (@:privateAccess out132.__expand(0));
                                            }
                                            var b111: hl.Bytes;
                                            b111 = (@:privateAccess out132.b);
                                            var pos171: Int;
                                            pos171 = (@:privateAccess out132.pos);
                                            @:privateAccess out132.pos = pos171 + 1;
                                            b111[pos171] = 0;
                                        } else {
                                            var out133: haxe.io.BytesBuffer;
                                            out133 = __ctx.out;
                                            if ((@:privateAccess out133.pos) == (@:privateAccess out133.size)) {
                                                (@:privateAccess out133.__expand(0));
                                            }
                                            var b112: hl.Bytes;
                                            b112 = (@:privateAccess out133.b);
                                            var pos172: Int;
                                            pos172 = (@:privateAccess out133.pos);
                                            @:privateAccess out133.pos = pos172 + 1;
                                            b112[pos172] = 1;
                                            var lockBehind2: Null<Bool>;
                                            lockBehind2 = props2.lockBehind;
                                            var var1747: Int;
                                            var1747 = (cast(props2.lockBehind, Bool) ? 1 : 0);
                                            var out134: haxe.io.BytesBuffer;
                                            out134 = __ctx.out;
                                            if ((@:privateAccess out134.pos) == (@:privateAccess out134.size)) {
                                                (@:privateAccess out134.__expand(0));
                                            }
                                            var b113: hl.Bytes;
                                            b113 = (@:privateAccess out134.b);
                                            var pos173: Int;
                                            pos173 = (@:privateAccess out134.pos);
                                            @:privateAccess out134.pos = pos173 + 1;
                                            b113[pos173] = var1747;
                                        }
                                    }
                                    if (var1424 & 64 != 0) {
                                        if (props2.oscilFactor == null) {
                                            var out135: haxe.io.BytesBuffer;
                                            out135 = __ctx.out;
                                            if ((@:privateAccess out135.pos) == (@:privateAccess out135.size)) {
                                                (@:privateAccess out135.__expand(0));
                                            }
                                            var b114: hl.Bytes;
                                            b114 = (@:privateAccess out135.b);
                                            var pos174: Int;
                                            pos174 = (@:privateAccess out135.pos);
                                            @:privateAccess out135.pos = pos174 + 1;
                                            b114[pos174] = 0;
                                        } else {
                                            var out136: haxe.io.BytesBuffer;
                                            out136 = __ctx.out;
                                            if ((@:privateAccess out136.pos) == (@:privateAccess out136.size)) {
                                                (@:privateAccess out136.__expand(0));
                                            }
                                            var b115: hl.Bytes;
                                            b115 = (@:privateAccess out136.b);
                                            var pos175: Int;
                                            pos175 = (@:privateAccess out136.pos);
                                            @:privateAccess out136.pos = pos175 + 1;
                                            b115[pos175] = 1;
                                            var oscilFactor2: Null<Float>;
                                            oscilFactor2 = props2.oscilFactor;
                                            var oscilFactor3: Float;
                                            oscilFactor3 = cast(props2.oscilFactor, Float);
                                            var out137: haxe.io.BytesBuffer;
                                            out137 = __ctx.out;
                                            var pos176: Int;
                                            pos176 = (@:privateAccess out137.pos);
                                            if ((@:privateAccess out137.size) < (@:privateAccess out137.pos) + 4) {
                                                (@:privateAccess out137.__expand(0));
                                            }
                                            var pos177: Int;
                                            pos177 = (@:privateAccess out137.pos);
                                            if ((@:privateAccess out137.pos) & 3 == 0) {
                                                (@:privateAccess out137.b).setF32((@:privateAccess out137.pos), oscilFactor3);
                                            } else {
                                                var bytesAlignBuffer11: hl.Bytes;
                                                bytesAlignBuffer11 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                                var var1796: Single;
                                                var1796 = oscilFactor3;
                                                bytesAlignBuffer11.setF32(0, var1796);
                                                ((@:privateAccess out137.b)).blit((@:privateAccess out137.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                                            }
                                            var pos178: Int;
                                            pos178 = (@:privateAccess out137.pos);
                                            @:privateAccess out137.pos += 4;
                                        }
                                    }
                                    if (var1424 & 128 != 0) {
                                        if (props2.rotScale == null) {
                                            var out138: haxe.io.BytesBuffer;
                                            out138 = __ctx.out;
                                            if ((@:privateAccess out138.pos) == (@:privateAccess out138.size)) {
                                                (@:privateAccess out138.__expand(0));
                                            }
                                            var b116: hl.Bytes;
                                            b116 = (@:privateAccess out138.b);
                                            var pos179: Int;
                                            pos179 = (@:privateAccess out138.pos);
                                            @:privateAccess out138.pos = pos179 + 1;
                                            b116[pos179] = 0;
                                        } else {
                                            var out139: haxe.io.BytesBuffer;
                                            out139 = __ctx.out;
                                            if ((@:privateAccess out139.pos) == (@:privateAccess out139.size)) {
                                                (@:privateAccess out139.__expand(0));
                                            }
                                            var b117: hl.Bytes;
                                            b117 = (@:privateAccess out139.b);
                                            var pos180: Int;
                                            pos180 = (@:privateAccess out139.pos);
                                            @:privateAccess out139.pos = pos180 + 1;
                                            b117[pos180] = 1;
                                            var rotScale2: Null<Float>;
                                            rotScale2 = props2.rotScale;
                                            var rotScale3: Float;
                                            rotScale3 = cast(props2.rotScale, Float);
                                            var out140: haxe.io.BytesBuffer;
                                            out140 = __ctx.out;
                                            var pos181: Int;
                                            pos181 = (@:privateAccess out140.pos);
                                            if ((@:privateAccess out140.size) < (@:privateAccess out140.pos) + 4) {
                                                (@:privateAccess out140.__expand(0));
                                            }
                                            var pos182: Int;
                                            pos182 = (@:privateAccess out140.pos);
                                            if ((@:privateAccess out140.pos) & 3 == 0) {
                                                (@:privateAccess out140.b).setF32((@:privateAccess out140.pos), rotScale3);
                                            } else {
                                                var bytesAlignBuffer12: hl.Bytes;
                                                bytesAlignBuffer12 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                                var var1846: Single;
                                                var1846 = rotScale3;
                                                bytesAlignBuffer12.setF32(0, var1846);
                                                ((@:privateAccess out140.b)).blit((@:privateAccess out140.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                                            }
                                            var pos183: Int;
                                            pos183 = (@:privateAccess out140.pos);
                                            @:privateAccess out140.pos += 4;
                                        }
                                    }
                                }
                            }
                            if (var1029 & 8 != 0) {
                                var sprId2: String;
                                sprId2 = var29.sprId;
                                if (sprId2 == null) {
                                    var out141: haxe.io.BytesBuffer;
                                    out141 = __ctx.out;
                                    if ((@:privateAccess out141.pos) == (@:privateAccess out141.size)) {
                                        (@:privateAccess out141.__expand(0));
                                    }
                                    var b118: hl.Bytes;
                                    b118 = (@:privateAccess out141.b);
                                    var pos184: Int;
                                    pos184 = (@:privateAccess out141.pos);
                                    @:privateAccess out141.pos = pos184 + 1;
                                    b118[pos184] = 0;
                                } else {
                                    var ofString9: haxe.io.Bytes;
                                    ofString9 = haxe.io.Bytes.ofString(sprId2, null);
                                    var length4: Int;
                                    length4 = ofString9.length;
                                    var var1873: Int;
                                    var1873 = ofString9.length + 1;
                                    if (var1873 >= 0 && var1873 < 128) {
                                        var out142: haxe.io.BytesBuffer;
                                        out142 = __ctx.out;
                                        if ((@:privateAccess out142.pos) == (@:privateAccess out142.size)) {
                                            (@:privateAccess out142.__expand(0));
                                        }
                                        var b119: hl.Bytes;
                                        b119 = (@:privateAccess out142.b);
                                        var pos185: Int;
                                        pos185 = (@:privateAccess out142.pos);
                                        @:privateAccess out142.pos = pos185 + 1;
                                        b119[pos185] = var1873;
                                    } else {
                                        var out143: haxe.io.BytesBuffer;
                                        out143 = __ctx.out;
                                        if ((@:privateAccess out143.pos) == (@:privateAccess out143.size)) {
                                            (@:privateAccess out143.__expand(0));
                                        }
                                        var b120: hl.Bytes;
                                        b120 = (@:privateAccess out143.b);
                                        var pos186: Int;
                                        pos186 = (@:privateAccess out143.pos);
                                        @:privateAccess out143.pos = pos186 + 1;
                                        b120[pos186] = 128;
                                        var out144: haxe.io.BytesBuffer;
                                        out144 = __ctx.out;
                                        var pos187: Int;
                                        pos187 = (@:privateAccess out144.pos);
                                        if ((@:privateAccess out144.size) < (@:privateAccess out144.pos) + 4) {
                                            (@:privateAccess out144.__expand(0));
                                        }
                                        var b121: hl.Bytes;
                                        b121 = (@:privateAccess out144.b);
                                        var pos188: Int;
                                        pos188 = (@:privateAccess out144.pos);
                                        b121.setI32((@:privateAccess out144.pos), var1873);
                                        var pos189: Int;
                                        pos189 = (@:privateAccess out144.pos);
                                        @:privateAccess out144.pos += 4;
                                    }
                                    (@:privateAccess __ctx.out.__add((@:privateAccess ofString9.b), 0, ofString9.length));
                                }
                            }
                            var thickness2: Float;
                            thickness2 = var29.thickness;
                            var out145: haxe.io.BytesBuffer;
                            out145 = __ctx.out;
                            var pos190: Int;
                            pos190 = (@:privateAccess out145.pos);
                            if ((@:privateAccess out145.size) < (@:privateAccess out145.pos) + 4) {
                                (@:privateAccess out145.__expand(0));
                            }
                            var pos191: Int;
                            pos191 = (@:privateAccess out145.pos);
                            if ((@:privateAccess out145.pos) & 3 == 0) {
                                (@:privateAccess out145.b).setF32((@:privateAccess out145.pos), thickness2);
                            } else {
                                var bytesAlignBuffer13: hl.Bytes;
                                bytesAlignBuffer13 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                var var1925: Single;
                                var1925 = thickness2;
                                bytesAlignBuffer13.setF32(0, var1925);
                                ((@:privateAccess out145.b)).blit((@:privateAccess out145.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            var pos192: Int;
                            pos192 = (@:privateAccess out145.pos);
                            @:privateAccess out145.pos += 4;
                        }
                    }
                }
            }
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("skinId");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PString);
        schema.fieldsNames.push("skin");
        var schemaFieldsTypes: Array<hxbit.PropTypeDesc> = cast schema.fieldsTypes;
        var var7: hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }> = new hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }>(11);
        var7[0] = cast { name: "colorMap", opt: false, type: hxbit.PropTypeDesc.PString };
        var7[1] = cast { name: "consoleCmdId", opt: false, type: hxbit.PropTypeDesc.PString };
        var var31: { var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; } = cast {};
        var31.name = "glowData";
        var31.opt = false;
        var var11: hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }> = new hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }>(7);
        var11[0] = cast { name: "animationIntensity", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PFloat : Dynamic)) };
        var11[1] = cast { name: "animationMask", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PInt : Dynamic)) };
        var11[2] = cast { name: "animationSpeed", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PFloat : Dynamic)) };
        var11[3] = cast { name: "glowInner", opt: false, type: hxbit.PropTypeDesc.PInt };
        var11[4] = cast { name: "glowKey", opt: false, type: hxbit.PropTypeDesc.PInt };
        var11[5] = cast { name: "glowOuter", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PInt : Dynamic)) };
        var11[6] = cast { name: "isAnimated", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PBool : Dynamic)) };
        var31.type = hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PObj(cast hl.types.ArrayObj.alloc(var11)) : Dynamic));
        var7[2] = var31;
        var7[3] = cast { name: "group", opt: false, type: hxbit.PropTypeDesc.PInt };
        var7[4] = cast { name: "head", opt: false, type: hxbit.PropTypeDesc.PBool };
        var var88: { var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; } = cast {};
        var88.name = "incompatibleHeads";
        var88.opt = false;
        var var93: hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }> = new hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }>(1);
        var93[0] = cast { name: "head", opt: false, type: hxbit.PropTypeDesc.PString };
        var88.type = hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PObj(cast hl.types.ArrayObj.alloc(var93)) : Dynamic));
        var7[5] = var88;
        var7[6] = cast { name: "item", opt: false, type: hxbit.PropTypeDesc.PString };
        var7[7] = cast { name: "model", opt: false, type: hxbit.PropTypeDesc.PString };
        var7[8] = cast { name: "onlyDefaultHead", opt: false, type: hxbit.PropTypeDesc.PBool };
        var7[9] = cast { name: "scarfBlendMode", opt: false, type: hxbit.PropTypeDesc.PInt };
        var var123: { var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; } = cast {};
        var123.name = "scarfs";
        var123.opt = false;
        var var128: hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }> = new hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }>(14);
        var128[0] = cast { name: "attachOffX", opt: false, type: hxbit.PropTypeDesc.PFloat };
        var128[1] = cast { name: "attachOffY", opt: false, type: hxbit.PropTypeDesc.PFloat };
        var128[2] = cast { name: "color", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PInt : Dynamic)) };
        var128[3] = cast { name: "cosOffset", opt: false, type: hxbit.PropTypeDesc.PFloat };
        var128[4] = cast { name: "count", opt: false, type: hxbit.PropTypeDesc.PInt };
        var128[5] = cast { name: "extraSprLength", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PInt : Dynamic)) };
        var128[6] = cast { name: "friction", opt: false, type: hxbit.PropTypeDesc.PFloat };
        var128[7] = cast { name: "gravity", opt: false, type: hxbit.PropTypeDesc.PFloat };
        var128[8] = cast { name: "maxLength", opt: false, type: hxbit.PropTypeDesc.PFloat };
        var128[9] = cast { name: "minLength", opt: false, type: hxbit.PropTypeDesc.PFloat };
        var128[10] = cast { name: "onFront", opt: false, type: hxbit.PropTypeDesc.PBool };
        var var186: { var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; } = cast {};
        var186.name = "props";
        var186.opt = false;
        var var13: hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }> = new hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }>(8);
        var13[0] = cast { name: "backColor", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PInt : Dynamic)) };
        var13[1] = cast { name: "customAttach", opt: false, type: hxbit.PropTypeDesc.PString };
        var13[2] = cast { name: "depthScaleFactor", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PFloat : Dynamic)) };
        var13[3] = cast { name: "isCape", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PBool : Dynamic)) };
        var13[4] = cast { name: "linkTo", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PInt : Dynamic)) };
        var13[5] = cast { name: "lockBehind", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PBool : Dynamic)) };
        var13[6] = cast { name: "oscilFactor", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PFloat : Dynamic)) };
        var13[7] = cast { name: "rotScale", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PFloat : Dynamic)) };
        var186.type = hxbit.PropTypeDesc.PObj(cast hl.types.ArrayObj.alloc(var13));
        var128[11] = var186;
        var128[12] = cast { name: "sprId", opt: false, type: hxbit.PropTypeDesc.PString };
        var128[13] = cast { name: "thickness", opt: false, type: hxbit.PropTypeDesc.PFloat };
        var123.type = hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PObj(cast hl.types.ArrayObj.alloc(var128)) : Dynamic));
        var7[10] = var123;
        schemaFieldsTypes.push(hxbit.PropTypeDesc.PObj(cast hl.types.ArrayObj.alloc(var7)));
        schema.isFinal = hxbit.Serializer.isClassFinal(en.UsableBody.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var var71: Int = __ctx.input.get(__ctx.inPos++);
        if (var71 == 128) {
            var71 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var v01: String;
        if (var71 == 0) {
            v01 = null;
        } else {
            v01 = __ctx.input.getString(__ctx.inPos, var71 - 1, null);
            __ctx.inPos += var71 - 1;
        }
        this.skinId = v01;
        var var88: Int = __ctx.input.get(__ctx.inPos++);
        if (var88 == 128) {
            var88 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var fbits: Int = var88;
        var var12: { var colorMap: String; var consoleCmdId: String; var glowData: Array<DynElem>; var group: Int; var head: Bool; var incompatibleHeads: Array<DynElem>; var item: String; var model: String; var onlyDefaultHead: Bool; var scarfBlendMode: Int; var scarfs: Array<DynElem>; };
        if (var88 == 0) {
            var12 = null;
        } else {
            fbits--;
            var scarfs: Array<{ var attachOffX: Float; var attachOffY: Float; @:optional var color: Null<Int>; var cosOffset: Float; var count: Int; @:optional var extraSprLength: Null<Int>; var friction: Float; var gravity: Float; var maxLength: Float; var minLength: Float; var onFront: Bool; @:optional var props: { @:optional var backColor: Null<Int>; @:optional var customAttach: String; @:optional var depthScaleFactor: Null<Float>; @:optional var isCape: Null<Bool>; @:optional var linkTo: Null<Int>; @:optional var lockBehind: Null<Bool>; @:optional var oscilFactor: Null<Float>; @:optional var rotScale: Null<Float>; }; @:optional var sprId: String; var thickness: Float; }> = null;
            var model: String = null;
            var item: String = null;
            var incompatibleHeads: Array<{ var head: String; }> = null;
            var glowData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationMask: Null<Int>; @:optional var animationSpeed: Null<Float>; var glowInner: Int; var glowKey: Int; @:optional var glowOuter: Null<Int>; @:optional var isAnimated: Null<Bool>; }> = null;
            var consoleCmdId: String = null;
            var colorMap: String = null;
            if (fbits & 1 != 0) {
                var var104: Int;
                var104 = __ctx.input.get(__ctx.inPos++);
                if (var104 == 128) {
                    var104 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                var var20: String;
                if (var104 == 0) {
                    var20 = null;
                } else {
                    var20 = __ctx.input.getString(__ctx.inPos, var104 - 1, null);
                    __ctx.inPos += var104 - 1;
                }
                colorMap = var20;
            }
            if (fbits & 2 != 0) {
                var var125: Int;
                var125 = __ctx.input.get(__ctx.inPos++);
                if (var125 == 128) {
                    var125 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                var var135: String;
                if (var125 == 0) {
                    var135 = null;
                } else {
                    var135 = __ctx.input.getString(__ctx.inPos, var125 - 1, null);
                    __ctx.inPos += var125 - 1;
                }
                consoleCmdId = var135;
            }
            if (fbits & 4 != 0) {
                var var149: Int;
                var149 = __ctx.input.get(__ctx.inPos++);
                if (var149 == 128) {
                    var149 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                var var22: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationMask: Null<Int>; @:optional var animationSpeed: Null<Float>; var glowInner: Int; var glowKey: Int; @:optional var glowOuter: Null<Int>; @:optional var isAnimated: Null<Bool>; }>;
                if (var149 == 0) {
                    var22 = null;
                } else {
                    var22 = ([] : Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationMask: Null<Int>; @:optional var animationSpeed: Null<Float>; var glowInner: Int; var glowKey: Int; @:optional var glowOuter: Null<Int>; @:optional var isAnimated: Null<Bool>; }>);
                    var var162: Int;
                    var162 = var149 - 1;
                    for (var25 in 0...var162) {
                        var var165: Int;
                        var165 = __ctx.input.get(__ctx.inPos++);
                        if (var165 == 128) {
                            var165 = __ctx.input.getInt32(__ctx.inPos);
                            __ctx.inPos += 4;
                        }
                        var e2: { @:optional var animationIntensity: Null<Float>; @:optional var animationMask: Null<Int>; @:optional var animationSpeed: Null<Float>; var glowInner: Int; var glowKey: Int; @:optional var glowOuter: Null<Int>; @:optional var isAnimated: Null<Bool>; };
                        if (var165 == 0) {
                            e2 = null;
                        } else {
                            var var173: Int;
                            var173 = var165 - 1;
                            var var31: Null<Bool>;
                            var31 = null;
                            var var32: Null<Int>;
                            var32 = null;
                            var var33: Null<Float>;
                            var33 = null;
                            var var34: Null<Int>;
                            var34 = null;
                            var var35: Null<Float>;
                            var35 = null;
                            if (var173 & 1 != 0) {
                                if (__ctx.input.get(__ctx.inPos++) == 0) {
                                    var35 = null;
                                } else {
                                    var float: Float;
                                    float = __ctx.input.getFloat(__ctx.inPos);
                                    __ctx.inPos += 4;
                                    var35 = float;
                                }
                            }
                            if (var173 & 2 != 0) {
                                var get2: Int;
                                get2 = __ctx.input.get(__ctx.inPos++);
                                if (get2 == 0) {
                                    var34 = null;
                                } else {
                                    var var202: Int;
                                    var202 = __ctx.input.get(__ctx.inPos++);
                                    if (var202 == 128) {
                                        var202 = __ctx.input.getInt32(__ctx.inPos);
                                        __ctx.inPos += 4;
                                    }
                                    var34 = var202;
                                }
                            }
                            if (var173 & 4 != 0) {
                                if (__ctx.input.get(__ctx.inPos++) == 0) {
                                    var33 = null;
                                } else {
                                    var float9: Float;
                                    float9 = __ctx.input.getFloat(__ctx.inPos);
                                    __ctx.inPos += 4;
                                    var33 = float9;
                                }
                            }
                            var var231: Int;
                            var231 = __ctx.input.get(__ctx.inPos++);
                            if (var231 == 128) {
                                var231 = __ctx.input.getInt32(__ctx.inPos);
                                __ctx.inPos += 4;
                            }
                            var var242: Int;
                            var242 = __ctx.input.get(__ctx.inPos++);
                            if (var242 == 128) {
                                var242 = __ctx.input.getInt32(__ctx.inPos);
                                __ctx.inPos += 4;
                            }
                            if (var173 & 8 != 0) {
                                var get3: Int;
                                get3 = __ctx.input.get(__ctx.inPos++);
                                if (get3 == 0) {
                                    var32 = null;
                                } else {
                                    var var262: Int;
                                    var262 = __ctx.input.get(__ctx.inPos++);
                                    if (var262 == 128) {
                                        var262 = __ctx.input.getInt32(__ctx.inPos);
                                        __ctx.inPos += 4;
                                    }
                                    var32 = var262;
                                }
                            }
                            if (var173 & 16 != 0) {
                                var get4: Int;
                                get4 = __ctx.input.get(__ctx.inPos++);
                                if (get4 == 0) {
                                    var31 = null;
                                } else {
                                    var31 = __ctx.input.get(__ctx.inPos++) != 0;
                                }
                            }
                            e2 = { animationIntensity: var35, animationMask: var34, animationSpeed: var33, glowInner: var231, glowKey: var242, glowOuter: var32, isAnimated: var31 };
                        }
                        var22[var25] = e2;
                    }
                }
                glowData = var22;
            }
            var var292: Int = __ctx.input.get(__ctx.inPos++);
            if (var292 == 128) {
                var292 = __ctx.input.getInt32(__ctx.inPos);
                __ctx.inPos += 4;
            }
            var group: Int = var292;
            var head: Bool = __ctx.input.get(__ctx.inPos++) != 0;
            if (fbits & 8 != 0) {
                var var313: Int;
                var313 = __ctx.input.get(__ctx.inPos++);
                if (var313 == 128) {
                    var313 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                var var323: Array<{ var head: String; }>;
                if (var313 == 0) {
                    var323 = null;
                } else {
                    var323 = ([] : Array<{ var head: String; }>);
                    var var329: Int;
                    var329 = var313 - 1;
                    for (var330 in 0...var329) {
                        var var335: Int;
                        var335 = __ctx.input.get(__ctx.inPos++);
                        if (var335 == 128) {
                            var335 = __ctx.input.getInt32(__ctx.inPos);
                            __ctx.inPos += 4;
                        }
                        var e21: { var head: String; };
                        if (var335 == 0) {
                            e21 = null;
                        } else {
                            var var19: String;
                            var19 = null;
                            if (var335 - 1 & 1 != 0) {
                                var var353: Int;
                                var353 = __ctx.input.get(__ctx.inPos++);
                                if (var353 == 128) {
                                    var353 = __ctx.input.getInt32(__ctx.inPos);
                                    __ctx.inPos += 4;
                                }
                                var var21: String;
                                if (var353 == 0) {
                                    var21 = null;
                                } else {
                                    var21 = __ctx.input.getString(__ctx.inPos, var353 - 1, null);
                                    __ctx.inPos += var353 - 1;
                                }
                                var19 = var21;
                            }
                            e21 = { head: var19 };
                        }
                        var323[var330] = e21;
                    }
                }
                incompatibleHeads = var323;
            }
            if (fbits & 16 != 0) {
                var var378: Int;
                var378 = __ctx.input.get(__ctx.inPos++);
                if (var378 == 128) {
                    var378 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                var var388: String;
                if (var378 == 0) {
                    var388 = null;
                } else {
                    var388 = __ctx.input.getString(__ctx.inPos, var378 - 1, null);
                    __ctx.inPos += var378 - 1;
                }
                item = var388;
            }
            if (fbits & 32 != 0) {
                var var402: Int;
                var402 = __ctx.input.get(__ctx.inPos++);
                if (var402 == 128) {
                    var402 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                var var412: String;
                if (var402 == 0) {
                    var412 = null;
                } else {
                    var412 = __ctx.input.getString(__ctx.inPos, var402 - 1, null);
                    __ctx.inPos += var402 - 1;
                }
                model = var412;
            }
            var onlyDefaultHead: Bool = __ctx.input.get(__ctx.inPos++) != 0;
            var var429: Int = __ctx.input.get(__ctx.inPos++);
            if (var429 == 128) {
                var429 = __ctx.input.getInt32(__ctx.inPos);
                __ctx.inPos += 4;
            }
            var scarfBlendMode: Int = var429;
            if (fbits & 64 != 0) {
                var var444: Int;
                var444 = __ctx.input.get(__ctx.inPos++);
                if (var444 == 128) {
                    var444 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                var var454: Array<{ var attachOffX: Float; var attachOffY: Float; @:optional var color: Null<Int>; var cosOffset: Float; var count: Int; @:optional var extraSprLength: Null<Int>; var friction: Float; var gravity: Float; var maxLength: Float; var minLength: Float; var onFront: Bool; @:optional var props: { @:optional var backColor: Null<Int>; @:optional var customAttach: String; @:optional var depthScaleFactor: Null<Float>; @:optional var isCape: Null<Bool>; @:optional var linkTo: Null<Int>; @:optional var lockBehind: Null<Bool>; @:optional var oscilFactor: Null<Float>; @:optional var rotScale: Null<Float>; }; @:optional var sprId: String; var thickness: Float; }>;
                if (var444 == 0) {
                    var454 = null;
                } else {
                    var454 = ([] : Array<{ var attachOffX: Float; var attachOffY: Float; @:optional var color: Null<Int>; var cosOffset: Float; var count: Int; @:optional var extraSprLength: Null<Int>; var friction: Float; var gravity: Float; var maxLength: Float; var minLength: Float; var onFront: Bool; @:optional var props: { @:optional var backColor: Null<Int>; @:optional var customAttach: String; @:optional var depthScaleFactor: Null<Float>; @:optional var isCape: Null<Bool>; @:optional var linkTo: Null<Int>; @:optional var lockBehind: Null<Bool>; @:optional var oscilFactor: Null<Float>; @:optional var rotScale: Null<Float>; }; @:optional var sprId: String; var thickness: Float; }>);
                    var var460: Int;
                    var460 = var444 - 1;
                    for (var461 in 0...var460) {
                        var var466: Int;
                        var466 = __ctx.input.get(__ctx.inPos++);
                        if (var466 == 128) {
                            var466 = __ctx.input.getInt32(__ctx.inPos);
                            __ctx.inPos += 4;
                        }
                        var e22: { var attachOffX: Float; var attachOffY: Float; @:optional var color: Null<Int>; var cosOffset: Float; var count: Int; @:optional var extraSprLength: Null<Int>; var friction: Float; var gravity: Float; var maxLength: Float; var minLength: Float; var onFront: Bool; @:optional var props: { @:optional var backColor: Null<Int>; @:optional var customAttach: String; @:optional var depthScaleFactor: Null<Float>; @:optional var isCape: Null<Bool>; @:optional var linkTo: Null<Int>; @:optional var lockBehind: Null<Bool>; @:optional var oscilFactor: Null<Float>; @:optional var rotScale: Null<Float>; }; @:optional var sprId: String; var thickness: Float; };
                        if (var466 == 0) {
                            e22 = null;
                        } else {
                            var var476: Int;
                            var476 = var466 - 1;
                            var var477: String;
                            var477 = null;
                            var var50: { @:optional var backColor: Null<Int>; @:optional var customAttach: String; @:optional var depthScaleFactor: Null<Float>; @:optional var isCape: Null<Bool>; @:optional var linkTo: Null<Int>; @:optional var lockBehind: Null<Bool>; @:optional var oscilFactor: Null<Float>; @:optional var rotScale: Null<Float>; };
                            var50 = null;
                            var var478: Null<Int>;
                            var478 = null;
                            var var479: Null<Int>;
                            var479 = null;
                            var float10: Float;
                            float10 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            var float2: Float;
                            float2 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            if (var476 & 1 != 0) {
                                var get5: Int;
                                get5 = __ctx.input.get(__ctx.inPos++);
                                if (get5 == 0) {
                                    var479 = null;
                                } else {
                                    var var505: Int;
                                    var505 = __ctx.input.get(__ctx.inPos++);
                                    if (var505 == 128) {
                                        var505 = __ctx.input.getInt32(__ctx.inPos);
                                        __ctx.inPos += 4;
                                    }
                                    var479 = var505;
                                }
                            }
                            var float3: Float;
                            float3 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            var var523: Int;
                            var523 = __ctx.input.get(__ctx.inPos++);
                            if (var523 == 128) {
                                var523 = __ctx.input.getInt32(__ctx.inPos);
                                __ctx.inPos += 4;
                            }
                            if (var476 & 2 != 0) {
                                var get6: Int;
                                get6 = __ctx.input.get(__ctx.inPos++);
                                if (get6 == 0) {
                                    var478 = null;
                                } else {
                                    var var544: Int;
                                    var544 = __ctx.input.get(__ctx.inPos++);
                                    if (var544 == 128) {
                                        var544 = __ctx.input.getInt32(__ctx.inPos);
                                        __ctx.inPos += 4;
                                    }
                                    var478 = var544;
                                }
                            }
                            var float4: Float;
                            float4 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            var float5: Float;
                            float5 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            var float6: Float;
                            float6 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            var float7: Float;
                            float7 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            var var59: Bool;
                            var59 = __ctx.input.get(__ctx.inPos++) != 0;
                            if (var476 & 4 != 0) {
                                var var585: Int;
                                var585 = __ctx.input.get(__ctx.inPos++);
                                if (var585 == 128) {
                                    var585 = __ctx.input.getInt32(__ctx.inPos);
                                    __ctx.inPos += 4;
                                }
                                if (var585 == 0) {
                                    var50 = null;
                                } else {
                                    var var594: Int;
                                    var594 = var585 - 1;
                                    var var595: Null<Float>;
                                    var595 = null;
                                    var var596: Null<Float>;
                                    var596 = null;
                                    var var597: Null<Bool>;
                                    var597 = null;
                                    var var598: Null<Int>;
                                    var598 = null;
                                    var var599: Null<Bool>;
                                    var599 = null;
                                    var var600: Null<Float>;
                                    var600 = null;
                                    var var601: String;
                                    var601 = null;
                                    var var62: Null<Int>;
                                    var62 = null;
                                    if (var594 & 1 != 0) {
                                        var get7: Int;
                                        get7 = __ctx.input.get(__ctx.inPos++);
                                        if (get7 == 0) {
                                            var62 = null;
                                        } else {
                                            var var615: Int;
                                            var615 = __ctx.input.get(__ctx.inPos++);
                                            if (var615 == 128) {
                                                var615 = __ctx.input.getInt32(__ctx.inPos);
                                                __ctx.inPos += 4;
                                            }
                                            var62 = var615;
                                        }
                                    }
                                    if (var594 & 2 != 0) {
                                        var var630: Int;
                                        var630 = __ctx.input.get(__ctx.inPos++);
                                        if (var630 == 128) {
                                            var630 = __ctx.input.getInt32(__ctx.inPos);
                                            __ctx.inPos += 4;
                                        }
                                        var var47: String;
                                        if (var630 == 0) {
                                            var47 = null;
                                        } else {
                                            var47 = __ctx.input.getString(__ctx.inPos, var630 - 1, null);
                                            __ctx.inPos += var630 - 1;
                                        }
                                        var601 = var47;
                                    }
                                    if (var594 & 4 != 0) {
                                        if (__ctx.input.get(__ctx.inPos++) == 0) {
                                            var600 = null;
                                        } else {
                                            var float8: Float;
                                            float8 = __ctx.input.getFloat(__ctx.inPos);
                                            __ctx.inPos += 4;
                                            var600 = float8;
                                        }
                                    }
                                    if (var594 & 8 != 0) {
                                        var get8: Int;
                                        get8 = __ctx.input.get(__ctx.inPos++);
                                        if (get8 == 0) {
                                            var599 = null;
                                        } else {
                                            var599 = __ctx.input.get(__ctx.inPos++) != 0;
                                        }
                                    }
                                    if (var594 & 16 != 0) {
                                        var get9: Int;
                                        get9 = __ctx.input.get(__ctx.inPos++);
                                        if (get9 == 0) {
                                            var598 = null;
                                        } else {
                                            var var690: Int;
                                            var690 = __ctx.input.get(__ctx.inPos++);
                                            if (var690 == 128) {
                                                var690 = __ctx.input.getInt32(__ctx.inPos);
                                                __ctx.inPos += 4;
                                            }
                                            var598 = var690;
                                        }
                                    }
                                    if (var594 & 32 != 0) {
                                        var get10: Int;
                                        get10 = __ctx.input.get(__ctx.inPos++);
                                        if (get10 == 0) {
                                            var597 = null;
                                        } else {
                                            var597 = __ctx.input.get(__ctx.inPos++) != 0;
                                        }
                                    }
                                    if (var594 & 64 != 0) {
                                        if (__ctx.input.get(__ctx.inPos++) == 0) {
                                            var596 = null;
                                        } else {
                                            var float11: Float;
                                            float11 = __ctx.input.getFloat(__ctx.inPos);
                                            __ctx.inPos += 4;
                                            var596 = float11;
                                        }
                                    }
                                    if (var594 & 128 != 0) {
                                        if (__ctx.input.get(__ctx.inPos++) == 0) {
                                            var595 = null;
                                        } else {
                                            var float12: Float;
                                            float12 = __ctx.input.getFloat(__ctx.inPos);
                                            __ctx.inPos += 4;
                                            var595 = float12;
                                        }
                                    }
                                    var50 = { backColor: var62, customAttach: var601, depthScaleFactor: var600, isCape: var599, linkTo: var598, lockBehind: var597, oscilFactor: var596, rotScale: var595 };
                                }
                            }
                            if (var476 & 8 != 0) {
                                var var759: Int;
                                var759 = __ctx.input.get(__ctx.inPos++);
                                if (var759 == 128) {
                                    var759 = __ctx.input.getInt32(__ctx.inPos);
                                    __ctx.inPos += 4;
                                }
                                var var769: String;
                                if (var759 == 0) {
                                    var769 = null;
                                } else {
                                    var769 = __ctx.input.getString(__ctx.inPos, var759 - 1, null);
                                    __ctx.inPos += var759 - 1;
                                }
                                var477 = var769;
                            }
                            var float13: Float;
                            float13 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            e22 = { attachOffX: float10, attachOffY: float2, color: var479, cosOffset: float3, count: var523, extraSprLength: var478, friction: float4, gravity: float5, maxLength: float6, minLength: float7, onFront: var59, props: var50, sprId: var477, thickness: float13 };
                        }
                        var454[var461] = e22;
                    }
                }
                scarfs = var454;
            }
            var v0: { var colorMap: String; var consoleCmdId: String; var glowData: Array<DynElem>; var group: Int; var head: Bool; var incompatibleHeads: Array<DynElem>; var item: String; var model: String; var onlyDefaultHead: Bool; var scarfBlendMode: Int; var scarfs: Array<DynElem>; } = { colorMap: colorMap, consoleCmdId: consoleCmdId, glowData: (cast glowData), group: group, head: head, incompatibleHeads: (cast incompatibleHeads), item: item, model: model, onlyDefaultHead: onlyDefaultHead, scarfBlendMode: scarfBlendMode, scarfs: (cast scarfs) };
            var12 = v0;
        }
        this.skin = var12;
    }
}
