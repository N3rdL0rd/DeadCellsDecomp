// This file has been completely decompiled.
package en.bu;

import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
class PoisonSpit extends en.Bullet {
    public static var __eclids: Array<Int> = [48860, 1428, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.bu.PoisonSpit);

    public var mainColor: Int;
    public var tailColor: Int;
    public var secondaryColor: Int;
    public var lightColor: Int;
    public var dirtColor: Int;
    public var fxColor: Int;
    public var lightPow: Float;
    public var r: Float;
    public var rSec: Float;
    public var sec: HSprite;

    public function new(from: Entity, atk: tool.atk.AttackData, ang: Float, mainColor: Int = 7503382, tailColor: Int = 3329342, secondaryColor: Int = 10662943, lightColor: Int = 9237234, dirtColor: Int = 2583863, fxColor: Int = 6451747) {
        this.rSec = 0.0;
        this.r = 0.0;
        this.fxColor = 6451747;
        this.dirtColor = 2583863;
        this.lightColor = 9237234;
        this.secondaryColor = 10662943;
        this.tailColor = 3329342;
        this.mainColor = 7503382;
        super(from, atk, ang, 0.5, null);
        this.radius = 6.0;
        this.mainColor = mainColor;
        this.tailColor = tailColor;
        this.secondaryColor = secondaryColor;
        this.lightColor = lightColor;
        this.dirtColor = dirtColor;
        this.fxColor = fxColor;
    }

    public override function initGfx(): Void {
        var pivot2: SpritePivot;
        var var88: LibGroup;
        var var92: LibGroup;
        var var27: FrameData;
        super.initGfx();
        var spr2: HSprite = this.spr;
        var assetsGameElements: SpriteLib = Assets.gameElements;
        var lib2: SpriteLib = spr2.lib;
        if (0 < 0 || !lib2.groups.exists("bodyPart") || (lib2.groups.get("bodyPart") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "bodyPart";
        }
        var var19: ((Int) -> Int) = (Std.random == null ? Std.random : Std.random);
        var var9: Int = (lib2.groups.get("bodyPart") : LibGroup).frames.length;
        var9 = var19(var9);
        if (assetsGameElements != null) {
            if (assetsGameElements.pages == null || assetsGameElements.pages.length == 0) {
                throw "sprite sheet has no backing texture, please generate one";
            }
            if (spr2.allocated && spr2.lib != null) {
                spr2.lib.removeChild(spr2);
            }
            spr2.lib = assetsGameElements;
            if (spr2.allocated) {
                spr2.lib.addChild(spr2);
            }
            if (spr2.pivot.isUndefined) {
                pivot2 = spr2.pivot;
                pivot2.centerFactorX = spr2.lib.defaultCenterX;
                pivot2.centerFactorY = spr2.lib.defaultCenterY;
                pivot2.usingFactor = true;
                pivot2.isUndefined = false;
            }
        }
        if (spr2.groupName != "bodyPart") {
            spr2.groupName = "bodyPart";
        }
        if (!spr2.destroyed && spr2.lib != null && spr2.groupName != null) {
            var lib4: SpriteLib = spr2.lib;
            var groupName2: String = spr2.groupName;
            if (groupName2 == null) {
                var88 = lib4.currentGroup;
            } else {
                var88 = lib4.groups.get(groupName2);
            }
            spr2.group = var88;
            var lib3: SpriteLib = spr2.lib;
            var groupName3: String = spr2.groupName;
            if (groupName3 == null) {
                var92 = lib3.currentGroup;
            } else {
                var92 = lib3.groups.get(groupName3);
            }
            if (var92 == null) {
                var27 = null;
            } else {
                var27 = var92.frames[var9];
            }
            spr2.frameData = var27;
            if (spr2.frameData == null) {
                throw 'Unknown frame: ${spr2.groupName}($var9)';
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
            spr2.setFrame(var9);
        } else {
            spr2.setEmptyTexture();
        }
        super.colorize(this.mainColor, null);
        this.sprScaleX = this.sprScaleY = 1.5;
        super.set_sprAlpha(0.9);
        this.tail = en.BulletTail.Line(this.tailColor, 2.0, null);
        var assetsGameElements2: SpriteLib = Assets.gameElements;
        if (0 < 0 || !assetsGameElements2.groups.exists("bodyPart") || (assetsGameElements2.groups.get("bodyPart") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "bodyPart";
        }
        var var146: ((Int) -> Int) = (Std.random == null ? Std.random : Std.random);
        var9 = (assetsGameElements2.groups.get("bodyPart") : LibGroup).frames.length;
        var9 = var146(var9);
        var var39: Null<Int> = var9;
        if (var39 == null) {
            var39 = 0;
        }
        var hSprite: HSprite = new HSprite(assetsGameElements2, "bodyPart", var39, null);
        if (null != null) {
            null.addChild(hSprite);
        }
        var pivot3: SpritePivot = hSprite.pivot;
        pivot3.centerFactorX = 0.0;
        pivot3.centerFactorY = 0.0;
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
        this.sec = hSprite;
        var secPivot: SpritePivot = this.sec.pivot;
        secPivot.centerFactorX = 0.5;
        secPivot.centerFactorY = 0.5;
        secPivot.usingFactor = true;
        secPivot.isUndefined = false;
        this._level.scroller.addChildAt(this.sec, Const.DP_ROOM_BACK);
        var var10: Int = this.secondaryColor;
        var secColor: h3d.Vector = this.sec.color;
        var var168: Null<Float> = 1.0;
        if (var168 == null) {
            var168 = 1.0;
        }
        var var174: Int = Std.int(cast(var168, Float) * 255.0) << 24 | var10;
        secColor.x = (var174 >> 16 & 255) / 255.0;
        secColor.y = (var174 >> 8 & 255) / 255.0;
        secColor.z = (var174 & 255) / 255.0;
        secColor.w = (var174 >>> 24) / 255.0;
        var sec2: HSprite = this.sec;
        sec2.posChanged = true;
        sec2.scaleX = 1.5;
        sec2.posChanged = true;
        sec2.scaleY = 1.5;
        this.sec.alpha = 0.66;
        var10 = this.lightColor;
        var var206: Null<Float> = this.lightPow;
        if (var206 == null) {
            var206 = 1.0;
        }
        super.removeAllLights(true);
        super.createLight(var10, 1.2 * cast(var206, Float), 5.0 * (0.9 + Math.random() * 0.20000000000000007), 0.35);
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        if (this.sec != null) {
            this.sec.set_visible(!this.isOutOfGame && this.visible);
        }
    }

    public override function dispose(): Void {
        super.dispose();
        var sec2: HSprite = this.sec;
        if (sec2 != null && sec2.parent != null) {
            sec2.parent.removeChild(sec2);
        }
        this.sec = null;
    }

    public override function postUpdate(): Void {
        var var11: Bool;
        var cdInst: tool.Cooldown.CdInst;
        var var79: Float;
        var var88: Float;
        super.postUpdate();
        this.r += (this.dx + this.bdx) * 0.8 * super.get_tmod();
        var spr2: HSprite = this.spr;
        spr2.posChanged = true;
        spr2.rotation = this.r;
        var cd2: tool.Cooldown = this.cd;
        var var30: Float = 0.03 * this.cd.baseFps;
        if (cd2.fastCheck.exists(1811939328)) {
            var11 = true;
        } else {
            var var35: Float = Math.ffloor(var30 * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1811939328);
            if (get2 == null || var35 >= get2.frames || !false) {
                if (var35 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var35;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(1811939328, var35);
                        cd2.fastCheck.set(1811939328, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            var11 = false;
        }
        if (!var11) {
            this._level.fx.tailPoison((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.fxColor);
        }
        this.rSec += (this.dx + this.bdx) * 0.57 * super.get_tmod();
        var sec2: HSprite = this.sec;
        sec2.posChanged = true;
        if (this.spr != null) {
            var79 = this.spr.x;
        } else {
            var79 = (this.cx + this.xr) * 24.0;
        }
        sec2.x = var79;
        sec2.posChanged = true;
        if (this.spr != null) {
            var88 = this.spr.y;
        } else {
            var88 = (this.cy + this.yr) * 24.0;
        }
        sec2.y = var88;
        var sec3: HSprite = this.sec;
        sec3.posChanged = true;
        sec3.rotation = this.rSec + 3.0;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.bu.PoisonSpit.__eclids;
    }

    public override function getCLID(): Int {
        return en.bu.PoisonSpit.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var mainColor2: Int = this.mainColor;
        if (mainColor2 >= 0 && mainColor2 < 128) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = mainColor2;
        } else {
            var out3: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                (@:privateAccess out3.__expand(0));
            }
            var b3: hl.Bytes = (@:privateAccess out3.b);
            var pos3: Int = (@:privateAccess out3.pos);
            @:privateAccess out3.pos = pos3 + 1;
            b3[pos3] = 128;
            var out4: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out4.size) < (@:privateAccess out4.pos) + 4) {
                (@:privateAccess out4.__expand(0));
            }
            (@:privateAccess out4.b).setI32((@:privateAccess out4.pos), mainColor2);
            @:privateAccess out4.pos += 4;
        }
        var tailColor2: Int = this.tailColor;
        if (tailColor2 >= 0 && tailColor2 < 128) {
            var out5: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out5.pos) == (@:privateAccess out5.size)) {
                (@:privateAccess out5.__expand(0));
            }
            var b4: hl.Bytes = (@:privateAccess out5.b);
            var pos4: Int = (@:privateAccess out5.pos);
            @:privateAccess out5.pos = pos4 + 1;
            b4[pos4] = tailColor2;
        } else {
            var out6: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
                (@:privateAccess out6.__expand(0));
            }
            var b5: hl.Bytes = (@:privateAccess out6.b);
            var pos5: Int = (@:privateAccess out6.pos);
            @:privateAccess out6.pos = pos5 + 1;
            b5[pos5] = 128;
            var out7: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out7.size) < (@:privateAccess out7.pos) + 4) {
                (@:privateAccess out7.__expand(0));
            }
            (@:privateAccess out7.b).setI32((@:privateAccess out7.pos), tailColor2);
            @:privateAccess out7.pos += 4;
        }
        var secondaryColor2: Int = this.secondaryColor;
        if (secondaryColor2 >= 0 && secondaryColor2 < 128) {
            var out8: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out8.pos) == (@:privateAccess out8.size)) {
                (@:privateAccess out8.__expand(0));
            }
            var b6: hl.Bytes = (@:privateAccess out8.b);
            var pos6: Int = (@:privateAccess out8.pos);
            @:privateAccess out8.pos = pos6 + 1;
            b6[pos6] = secondaryColor2;
        } else {
            var out9: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out9.pos) == (@:privateAccess out9.size)) {
                (@:privateAccess out9.__expand(0));
            }
            var b7: hl.Bytes = (@:privateAccess out9.b);
            var pos7: Int = (@:privateAccess out9.pos);
            @:privateAccess out9.pos = pos7 + 1;
            b7[pos7] = 128;
            var out10: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out10.size) < (@:privateAccess out10.pos) + 4) {
                (@:privateAccess out10.__expand(0));
            }
            (@:privateAccess out10.b).setI32((@:privateAccess out10.pos), secondaryColor2);
            @:privateAccess out10.pos += 4;
        }
        var lightColor2: Int = this.lightColor;
        if (lightColor2 >= 0 && lightColor2 < 128) {
            var out11: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out11.pos) == (@:privateAccess out11.size)) {
                (@:privateAccess out11.__expand(0));
            }
            var b8: hl.Bytes = (@:privateAccess out11.b);
            var pos8: Int = (@:privateAccess out11.pos);
            @:privateAccess out11.pos = pos8 + 1;
            b8[pos8] = lightColor2;
        } else {
            var out12: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out12.pos) == (@:privateAccess out12.size)) {
                (@:privateAccess out12.__expand(0));
            }
            var b9: hl.Bytes = (@:privateAccess out12.b);
            var pos9: Int = (@:privateAccess out12.pos);
            @:privateAccess out12.pos = pos9 + 1;
            b9[pos9] = 128;
            var out13: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out13.size) < (@:privateAccess out13.pos) + 4) {
                (@:privateAccess out13.__expand(0));
            }
            (@:privateAccess out13.b).setI32((@:privateAccess out13.pos), lightColor2);
            @:privateAccess out13.pos += 4;
        }
        var dirtColor2: Int = this.dirtColor;
        if (dirtColor2 >= 0 && dirtColor2 < 128) {
            var out14: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out14.pos) == (@:privateAccess out14.size)) {
                (@:privateAccess out14.__expand(0));
            }
            var b10: hl.Bytes = (@:privateAccess out14.b);
            var pos10: Int = (@:privateAccess out14.pos);
            @:privateAccess out14.pos = pos10 + 1;
            b10[pos10] = dirtColor2;
        } else {
            var out15: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out15.pos) == (@:privateAccess out15.size)) {
                (@:privateAccess out15.__expand(0));
            }
            var b11: hl.Bytes = (@:privateAccess out15.b);
            var pos11: Int = (@:privateAccess out15.pos);
            @:privateAccess out15.pos = pos11 + 1;
            b11[pos11] = 128;
            var out16: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out16.size) < (@:privateAccess out16.pos) + 4) {
                (@:privateAccess out16.__expand(0));
            }
            (@:privateAccess out16.b).setI32((@:privateAccess out16.pos), dirtColor2);
            @:privateAccess out16.pos += 4;
        }
        var fxColor2: Int = this.fxColor;
        if (fxColor2 >= 0 && fxColor2 < 128) {
            var out17: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out17.pos) == (@:privateAccess out17.size)) {
                (@:privateAccess out17.__expand(0));
            }
            var b12: hl.Bytes = (@:privateAccess out17.b);
            var pos12: Int = (@:privateAccess out17.pos);
            @:privateAccess out17.pos = pos12 + 1;
            b12[pos12] = fxColor2;
        } else {
            var out18: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out18.pos) == (@:privateAccess out18.size)) {
                (@:privateAccess out18.__expand(0));
            }
            var b13: hl.Bytes = (@:privateAccess out18.b);
            var pos13: Int = (@:privateAccess out18.pos);
            @:privateAccess out18.pos = pos13 + 1;
            b13[pos13] = 128;
            var out19: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out19.size) < (@:privateAccess out19.pos) + 4) {
                (@:privateAccess out19.__expand(0));
            }
            (@:privateAccess out19.b).setI32((@:privateAccess out19.pos), fxColor2);
            @:privateAccess out19.pos += 4;
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("mainColor");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("tailColor");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("secondaryColor");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("lightColor");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("dirtColor");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("fxColor");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.bu.PoisonSpit.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.mainColor = 7503382;
        this.tailColor = 3329342;
        this.secondaryColor = 10662943;
        this.lightColor = 9237234;
        this.dirtColor = 2583863;
        this.fxColor = 6451747;
        this.r = 0.0;
        this.rSec = 0.0;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var5: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var13: Int = input2.get(inPos2);
        if (var13 == 128) {
            var13 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.mainColor = var13;
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos3: Int = __ctx.inPos;
        var var22: Int = inPos3;
        __ctx.inPos = inPos3 + 1;
        var var24: Int = input3.get(inPos3);
        if (var24 == 128) {
            var24 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.tailColor = var24;
        var input4: haxe.io.Bytes = __ctx.input;
        var inPos4: Int = __ctx.inPos;
        var var33: Int = inPos4;
        __ctx.inPos = inPos4 + 1;
        var var35: Int = input4.get(inPos4);
        if (var35 == 128) {
            var35 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.secondaryColor = var35;
        var input5: haxe.io.Bytes = __ctx.input;
        var inPos5: Int = __ctx.inPos;
        var var44: Int = inPos5;
        __ctx.inPos = inPos5 + 1;
        var var46: Int = input5.get(inPos5);
        if (var46 == 128) {
            var46 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.lightColor = var46;
        var input6: haxe.io.Bytes = __ctx.input;
        var inPos6: Int = __ctx.inPos;
        var var55: Int = inPos6;
        __ctx.inPos = inPos6 + 1;
        var var57: Int = input6.get(inPos6);
        if (var57 == 128) {
            var57 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.dirtColor = var57;
        var input7: haxe.io.Bytes = __ctx.input;
        var inPos7: Int = __ctx.inPos;
        var var66: Int = inPos7;
        __ctx.inPos = inPos7 + 1;
        var var68: Int = input7.get(inPos7);
        if (var68 == 128) {
            var68 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.fxColor = var68;
    }

    public override dynamic function onBlock(byEnt: Bool): Void {
        this._level.fx.dirtExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 10.0, this.mainColor, this.dirtColor);
    }
}
