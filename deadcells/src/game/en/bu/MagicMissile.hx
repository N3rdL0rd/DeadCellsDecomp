// This file has been completely decompiled.
package en.bu;

import level.LevelAudio;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;

class MagicMissile extends en.Bullet {
    public static var __eclids: Array<Int> = [49471, 1428, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.bu.MagicMissile);

    public var color: Int;
    public var hasLight: Bool;
    public var hasSound: Bool;

    public function new(from: Entity, atk: tool.atk.AttackData, ang: Float, spd: Float, c: Int, hasLight: Bool) {
        this.hasSound = true;
        this.hasLight = true;
        super(from, atk, ang, spd, null);
        this.hasLight = hasLight;
        this.color = c;
        this.radius = 13.200000000000001;
    }

    public override function initGfx(): Void {
        var pivot2: SpritePivot;
        var var16: LibGroup;
        var var66: LibGroup;
        var var21: FrameData;
        super.initGfx();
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
                pivot2 = spr2.pivot;
                pivot2.centerFactorX = spr2.lib.defaultCenterX;
                pivot2.centerFactorY = spr2.lib.defaultCenterY;
                pivot2.usingFactor = true;
                pivot2.isUndefined = false;
            }
        }
        if (spr2.groupName != "magicMissile") {
            spr2.groupName = "magicMissile";
        }
        if (!spr2.destroyed && spr2.lib != null && spr2.groupName != null) {
            var lib3: SpriteLib = spr2.lib;
            var groupName2: String = spr2.groupName;
            if (groupName2 == null) {
                var16 = lib3.currentGroup;
            } else {
                var16 = lib3.groups.get(groupName2);
            }
            spr2.group = var16;
            var lib2: SpriteLib = spr2.lib;
            var groupName3: String = spr2.groupName;
            if (groupName3 == null) {
                var66 = lib2.currentGroup;
            } else {
                var66 = lib2.groups.get(groupName3);
            }
            if (var66 == null) {
                var21 = null;
            } else {
                var21 = var66.frames[0];
            }
            spr2.frameData = var21;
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
        this.sprScaleX = 1.0;
        this.sprScaleY = 2.0;
        this.spr.blendMode = h2d.BlendMode.Add;
        var color2: Int = this.color;
        var var110: Float = color2 >>> 16;
        var var31: Float = var110 + ((16777215 >>> 16) - var110) * 0.7;
        var var120: Float = color2 >>> 8 & 255;
        var var128: Float = var120 + ((16777215 >>> 8 & 255) - var120) * 0.7;
        var var131: Float = color2 & 255;
        var var137: Float = var131 + ((16777215 & 255) - var131) * 0.7;
        var var160: Int = Std.int((var31 > 0.0 ? var31 + 0.5 : (var31 < 0.0 ? var31 - 0.5 : 0.0))) << 16 | Std.int((var128 > 0.0 ? var128 + 0.5 : (var128 < 0.0 ? var128 - 0.5 : 0.0))) << 8 | Std.int((var137 > 0.0 ? var137 + 0.5 : (var137 < 0.0 ? var137 - 0.5 : 0.0)));
        var sprColor: h3d.Vector = this.spr.color;
        var var40: Null<Float> = 1.0;
        if (var40 == null) {
            var40 = 1.0;
        }
        var var169: Int = Std.int(cast(var40, Float) * 255.0) << 24 | var160;
        sprColor.x = (var169 >> 16 & 255) / 255.0;
        sprColor.y = (var169 >> 8 & 255) / 255.0;
        sprColor.z = (var169 & 255) / 255.0;
        sprColor.w = (var169 >>> 24) / 255.0;
        if (this.hasLight) {
            var color3: Int = this.color;
            var var197: Null<Float> = cast 2;
            if (var197 == null) {
                var197 = 1.0;
            }
            super.removeAllLights(true);
            super.createLight(color3, 1.2 * cast(var197, Float), 5.0 * (0.9 + Math.random() * 0.20000000000000007), 0.35);
        }
    }

    public override function doTail(): Void {
        this._level.fx.tailMagicMissile(this, this.color);
    }

    public override function playBlockSound(): Void {
        var var11: Float;
        var var24: Float;
        if (this.hasSound) {
            var lAudio2: LevelAudio = this._level.lAudio;
            var loadCache2: hxd.res.Sound = (cast hxd.Res.get_loader().loadCache("sfx/env/magic_arrow_hit.wav", hxd.res.Sound) : hxd.res.Sound);
            if (this.spr != null) {
                var11 = this.spr.x;
            } else {
                var11 = (this.cx + this.xr) * 24.0;
            }
            if (this.spr != null) {
                var24 = this.spr.y;
            } else {
                var24 = (this.cy + this.yr) * 24.0;
            }
            lAudio2.playEventAt(loadCache2, var11, var24, null, null, null);
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.bu.MagicMissile.__eclids;
    }

    public override function getCLID(): Int {
        return en.bu.MagicMissile.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var var3: Int = (this.hasLight ? 1 : 0);
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
            (@:privateAccess out2.__expand(0));
        }
        var b2: hl.Bytes = (@:privateAccess out2.b);
        var pos2: Int = (@:privateAccess out2.pos);
        @:privateAccess out2.pos = pos2 + 1;
        b2[pos2] = var3;
        var var14: Int = (this.hasSound ? 1 : 0);
        var out3: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
            (@:privateAccess out3.__expand(0));
        }
        var b3: hl.Bytes = (@:privateAccess out3.b);
        var pos3: Int = (@:privateAccess out3.pos);
        @:privateAccess out3.pos = pos3 + 1;
        b3[pos3] = var14;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("hasLight");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("hasSound");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.bu.MagicMissile.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.hasLight = true;
        this.hasSound = true;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        __ctx.inPos = inPos2 + 1;
        this.hasLight = input2.get(inPos2) != 0;
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos3: Int = __ctx.inPos;
        __ctx.inPos = inPos3 + 1;
        this.hasSound = input3.get(inPos3) != 0;
    }

    public override dynamic function onBlock(byEnt: Bool): Void {
        this._level.fx.bulletHitWall((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.color);
    }
}
