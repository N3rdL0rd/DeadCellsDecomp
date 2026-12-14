// This file has been completely decompiled.
package en.bu;

import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import shader.GlowKey;
import level.LevelAudio;
import level.LevelAudio.Event;
class BleedAxeBullet extends en.Bullet {
    public static var __eclids: Array<Int> = [32330, 1428, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(BleedAxeBullet);

    public var rot: Float;
    public var rotDir: Int;
    public var retinas: Array<HSprite>;
    public var glowColIn: Int;
    public var glowColOut: Int;

    public function new(from: en.Hero, atk: tool.atk.AttackData, ang: Float, spd: Float, colIn: Int, colOut: Int) {
        super(from, atk, ang, spd, null);
        this.glowColIn = colIn;
        this.glowColOut = colOut;
        this.radius = 19.200000000000003;
        this.frict = 0.94;
        this.rotDir = from.dir;
        super.initOrigin(from.get_shootX(), from.get_shootY());
    }

    public override function playBlockSound(): Void {
        var var10: Float;
        var var23: Float;
        var lAudio2: LevelAudio = this._level.lAudio;
        var loadCache2: hxd.res.Sound = (cast hxd.Res.get_loader().loadCache("sfx/weapon/weapon_shield_block.wav", hxd.res.Sound) : hxd.res.Sound);
        if (this.spr != null) {
            var10 = this.spr.x;
        } else {
            var10 = (this.cx + this.xr) * 24.0;
        }
        if (this.spr != null) {
            var23 = this.spr.y;
        } else {
            var23 = (this.cy + this.yr) * 24.0;
        }
        lAudio2.playEventAt(loadCache2, var10, var23, null, null, null);
    }

    public override function init(): Void {
        super.init();
        var e: Event = this._level.lAudio.playEventOn((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_axe_loop.wav", hxd.res.Sound) : hxd.res.Sound), this, null, null, null);
        e.holdWhile(this.isAlive, true, 0.1, null);
    }

    public override function initAmmo(a: en.loot.Ammo): Void {
        super.initAmmo(a);
        a.sprScaleX = this.sprScaleX;
        var dir2: Float = this.dir;
        var sprScaleY2: Float = this.sprScaleY;
        a.sprScaleY = dir2 * sprScaleY2;
        a.baseAng += this.dir * 0.25;
        a.setGlowColor(this.glowColIn, this.glowColOut, null, null);
        var sprPivot: SpritePivot = a.spr.pivot;
        sprPivot.centerFactorX = 0.68;
        sprPivot.centerFactorY = 0.2;
        sprPivot.usingFactor = true;
        sprPivot.isUndefined = false;
    }

    public override function initGfx(): Void {
        var pivot2: SpritePivot;
        var var28: LibGroup;
        var var88: LibGroup;
        var var33: FrameData;
        var var135: Null<Int>;
        var var137: Null<Float>;
        var var139: Null<Float>;
        var e: HSprite;
        var ePivot: SpritePivot;
        var var167: hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>;
        var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>;
        var s: GlowKey;
        super.initGfx();
        var assetsGameElements: SpriteLib = Assets.gameElements;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(assetsGameElements, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/gameElements_n.png", hxd.res.Image) : hxd.res.Image)));
        this.sprScaleX = this.sprScaleY = 1.0;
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
        if (spr2.groupName != "bleedAxe") {
            spr2.groupName = "bleedAxe";
        }
        if (!spr2.destroyed && spr2.lib != null && spr2.groupName != null) {
            var lib3: SpriteLib = spr2.lib;
            var groupName2: String = spr2.groupName;
            if (groupName2 == null) {
                var28 = lib3.currentGroup;
            } else {
                var28 = lib3.groups.get(groupName2);
            }
            spr2.group = var28;
            var lib2: SpriteLib = spr2.lib;
            var groupName3: String = spr2.groupName;
            if (groupName3 == null) {
                var88 = lib2.currentGroup;
            } else {
                var88 = lib2.groups.get(groupName3);
            }
            if (var88 == null) {
                var33 = null;
            } else {
                var33 = var88.frames[0];
            }
            spr2.frameData = var33;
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
        this.rot = this.spr.rotation;
        super.setGlowColor(this.glowColIn, this.glowColOut, null, null);
        var var129: Array<HSprite> = ([] : Array<HSprite>);
        var129[2] = cast null;
        this.retinas = var129;
        var retinasLength: Int = this.retinas.length;
        for (i in 0...retinasLength) {
            var135 = 0;
            var137 = 0.5;
            var139 = 0.5;
            if (var139 == null) {
                var139 = 0.0;
            }
            if (var137 == null) {
                var137 = 0.0;
            }
            if (var135 == null) {
                var135 = 0;
            }
            e = new HSprite(Assets.gameElements, "bleedAxe", var135, null);
            if (null != null) {
                null.addChild(e);
            }
            ePivot = e.pivot;
            ePivot.centerFactorX = cast(var137, Float);
            ePivot.centerFactorY = cast(var139, Float);
            ePivot.usingFactor = true;
            ePivot.isUndefined = false;
            if (null != null) {
                e.smooth = null;
            }
            this._level.scroller.addChildAt(e, Const.DP_ROOM_BACK);
            this.retinas[i] = e;
            e.alpha = 0.2 + 0.35 * (1.0 - i / (this.retinas.length - 1));
            e.blendMode = h2d.BlendMode.Alpha;
            var167 = new hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>(1);
            var167[0] = cast { inner: this.glowColIn, outer: this.glowColOut };
            colorsData = cast hl.types.ArrayObj.alloc(var167);
            s = new GlowKey(colorsData);
            (cast e.addShader(s) : GlowKey);
        }
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        for (s in this.retinas) {
            s.set_visible(!this.isOutOfGame && this.visible);
        }
    }

    public override function dispose(): Void {
        super.dispose();
        for (e in this.retinas) {
            if (e != null && e.parent != null) {
                e.parent.removeChild(e);
            }
        }
        this.retinas = null;
    }

    public override function postUpdate(): Void {
        var var31: HSprite;
        var var34: Float;
        var var42: Float;
        var var50: HSprite;
        var var69: HSprite;
        var var83: HSprite;
        super.postUpdate();
        var spr2: HSprite = this.spr;
        spr2.posChanged = true;
        spr2.scaleX = this.rotDir * ((this.sprScaleX + this.sprScaleY) * 0.5);
        this.rot += 0.45 * this.rotDir * super.get_tmod();
        var retinasLength: Int = this.retinas.length;
        for (i in 0...retinasLength) {
            var31 = this.retinas[i];
            var31.posChanged = true;
            if (this.spr != null) {
                var34 = this.spr.x;
            } else {
                var34 = (this.cx + this.xr) * 24.0;
            }
            var31.x = var34;
            var31.posChanged = true;
            if (this.spr != null) {
                var42 = this.spr.y;
            } else {
                var42 = (this.cy + this.yr) * 24.0;
            }
            var31.y = var42;
            var50 = this.retinas[i];
            var50.posChanged = true;
            var50.rotation = this.rot - 3 * (i + 1) / this.retinas.length * this.rotDir;
            var69 = this.retinas[i];
            var69.posChanged = true;
            var69.scaleX = this.rotDir * ((this.sprScaleX + this.sprScaleY) * 0.5);
            var83 = this.retinas[i];
            var83.posChanged = true;
            var83.scaleY = (this.sprScaleX + this.sprScaleY) * 0.5;
        }
        var spr3: HSprite = this.spr;
        spr3.posChanged = true;
        spr3.rotation = this.rot;
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
    }

    public override function getEntityCLIDS(): Array<Int> {
        return BleedAxeBullet.__eclids;
    }

    public override function getCLID(): Int {
        return BleedAxeBullet.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var rotDir2: Int = this.rotDir;
        if (rotDir2 >= 0 && rotDir2 < 128) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = rotDir2;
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
            (@:privateAccess out4.b).setI32((@:privateAccess out4.pos), rotDir2);
            @:privateAccess out4.pos += 4;
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("rotDir");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.isFinal = hxbit.Serializer.isClassFinal(BleedAxeBullet.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var5: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var8: Int = input2.get(inPos2);
        if (var8 == 128) {
            var8 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.rotDir = var8;
    }

    public override dynamic function onBlock(byEnt: Bool): Void {
        this._level.fx.dirtExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 24.0, 6507316, 6451334);
    }
}
