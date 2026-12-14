// This file has been completely decompiled.
package en.deco.paintings;

import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;

class MedusaPainting extends en.deco.paintings.AnimatedPaintingBase {
    public static var baseSpriteName: String = "animatedPainting/wallJunk_medusaPainting";
    public static var animSpriteName: String = "animatedPainting/wallJunk_medusa";
    public static var fadeSpriteName: String = "animatedPainting/wallJunk_medusaDissapear";
    public static var __clid: Int = hxbit.Serializer.registerClass(en.deco.paintings.MedusaPainting);
    public static var __eclids: Array<Int> = [16392, 19924, 56110, 38538];

    public var playedAnim: Bool;
    public var shouldReset: Bool;
    public var resetDistCase: Float;

    public function new(lvl: pr.Level, x: Int, y: Int, _speed: Float, _resetDistCase: Float) {
        super(lvl, x, y, en.deco.paintings.MedusaPainting.baseSpriteName, _speed);
        this.playedAnim = false;
        this.shouldReset = false;
        this.resetDistCase = _resetDistCase;
    }

    public override function initGfx(): Void {
        super.initGfx();
    }

    public override function fixedUpdate(): Void {
        var var8: Float;
        var var19: Float;
        var var26: Float;
        var var39: Float;
        var var16: Bool;
        var var47: Float;
        var var49: Float;
        var var59: Float;
        var var74: Float;
        var var17: Bool;
        super.fixedUpdate();
        var hero: en.Hero = pr.Game.ME.hero;
        if (!this.playedAnim && hero.life > 0 && !hero.destroyed) {
            if (hero == null) {
                var8 = 99999.0;
            } else {
                if (hero == null) {
                    var19 = 99999.0;
                } else {
                    var26 = this.cx + this.xr - (hero.cx + hero.xr);
                    var39 = this.cy + this.yr - 0.020833333333333332 * this.hei - (hero.cy + hero.yr - 0.020833333333333332 * hero.hei);
                    var19 = var26 * var26 + var39 * var39;
                }
                var8 = Math.sqrt(var19);
            }
            var16 = var8 < this.resetDistCase;
        } else {
            var16 = false;
        }
        if (var16) {
            this.playAnim();
        } else {
            if (this.shouldReset) {
                if (hero == null) {
                    var47 = 99999.0;
                } else {
                    if (hero == null) {
                        var49 = 99999.0;
                    } else {
                        var59 = this.cx + this.xr - (hero.cx + hero.xr);
                        var74 = this.cy + this.yr - 0.020833333333333332 * this.hei - (hero.cy + hero.yr - 0.020833333333333332 * hero.hei);
                        var49 = var59 * var59 + var74 * var74;
                    }
                    var47 = Math.sqrt(var49);
                }
                var17 = var47 > this.resetDistCase;
            } else {
                var17 = false;
            }
            if (var17) {
                this.reset();
            }
        }
    }

    public function playAnim(): Void {
        var var10: (Void -> Void);
        var stopOnLastFrame2: AnimManager = this.spr.get_anim().play(en.deco.paintings.MedusaPainting.animSpriteName, null, null).stopOnLastFrame();
        var var9: (Void -> Bool) = function(): Bool {
        this.shouldReset = true;
        return true;
    };
        var10 = var9;
        stopOnLastFrame2.onEnd(var10);
        var anim: AnimManager = this.spr.get_anim();
        if (!anim.destroyed && anim.stack.length > 0) {
            anim.stack[anim.stack.length - 1].speed = this.speed;
        }
        this.playedAnim = true;
    }

    public function reset(): Void {
        this.spr.get_anim().play(en.deco.paintings.MedusaPainting.fadeSpriteName, null, null).onEnd(function() {
        var pivot2: SpritePivot;
        var var50: LibGroup;
        var var52: LibGroup;
        var var55: FrameData;
        var arg0Spr: HSprite = this.spr;
        var medusaPaintingBaseSpriteName: String = en.deco.paintings.MedusaPainting.baseSpriteName;
        if (null != null) {
            if (null.pages == null || null.pages.length == 0) {
                throw "sprite sheet has no backing texture, please generate one";
            }
            if (medusaPaintingBaseSpriteName == null) {
                arg0Spr.groupName = null;
                arg0Spr.group = null;
                arg0Spr.frameData = null;
            }
            if (arg0Spr.allocated && arg0Spr.lib != null) {
                arg0Spr.lib.removeChild(arg0Spr);
            }
            arg0Spr.lib = null;
            if (arg0Spr.allocated) {
                arg0Spr.lib.addChild(arg0Spr);
            }
            if (arg0Spr.pivot.isUndefined) {
                pivot2 = arg0Spr.pivot;
                pivot2.centerFactorX = arg0Spr.lib.defaultCenterX;
                pivot2.centerFactorY = arg0Spr.lib.defaultCenterY;
                pivot2.usingFactor = true;
                pivot2.isUndefined = false;
            }
        }
        if (medusaPaintingBaseSpriteName != null && medusaPaintingBaseSpriteName != arg0Spr.groupName) {
            arg0Spr.groupName = medusaPaintingBaseSpriteName;
        }
        if (!arg0Spr.destroyed && arg0Spr.lib != null && arg0Spr.groupName != null) {
            var lib3: SpriteLib = arg0Spr.lib;
            var groupName2: String = arg0Spr.groupName;
            if (groupName2 == null) {
                var50 = lib3.currentGroup;
            } else {
                var50 = lib3.groups.get(groupName2);
            }
            arg0Spr.group = var50;
            var lib2: SpriteLib = arg0Spr.lib;
            var groupName3: String = arg0Spr.groupName;
            if (groupName3 == null) {
                var52 = lib2.currentGroup;
            } else {
                var52 = lib2.groups.get(groupName3);
            }
            if (var52 == null) {
                var55 = null;
            } else {
                var55 = var52.frames[0];
            }
            arg0Spr.frameData = var55;
            if (arg0Spr.frameData == null) {
                throw 'Unknown frame: ${arg0Spr.groupName}(${0})';
            }
            if (arg0Spr.rawTile == null) {
                arg0Spr.rawTile = arg0Spr.lib.pages[arg0Spr.frameData.page].clone();
            } else {
                arg0Spr.rawTile.setTexture(arg0Spr.lib.pages[arg0Spr.frameData.page].innerTex);
            }
            if (arg0Spr.lastPage != arg0Spr.frameData.page && arg0Spr.onPageChange != null) {
                arg0Spr.onPageChange();
            }
            arg0Spr.lastPage = arg0Spr.frameData.page;
            arg0Spr.setFrame(0);
        } else {
            arg0Spr.setEmptyTexture();
        }
        this.playedAnim = false;
    });
        var anim: AnimManager = this.spr.get_anim();
        if (!anim.destroyed && anim.stack.length > 0) {
            anim.stack[anim.stack.length - 1].speed = this.speed;
        }
        this.shouldReset = false;
    }

    public override function getCLID(): Int {
        return en.deco.paintings.MedusaPainting.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var var3: Int = (this.playedAnim ? 1 : 0);
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
            (@:privateAccess out2.__expand(0));
        }
        var b2: hl.Bytes = (@:privateAccess out2.b);
        var pos2: Int = (@:privateAccess out2.pos);
        @:privateAccess out2.pos = pos2 + 1;
        b2[pos2] = var3;
        var var18: Int = (this.shouldReset ? 1 : 0);
        var out3: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
            (@:privateAccess out3.__expand(0));
        }
        var b3: hl.Bytes = (@:privateAccess out3.b);
        var pos3: Int = (@:privateAccess out3.pos);
        @:privateAccess out3.pos = pos3 + 1;
        b3[pos3] = var18;
        var resetDistCase2: Float = this.resetDistCase;
        var out4: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out4.size) < (@:privateAccess out4.pos) + 4) {
            (@:privateAccess out4.__expand(0));
        }
        if ((@:privateAccess out4.pos) & 3 == 0) {
            (@:privateAccess out4.b).setF32((@:privateAccess out4.pos), resetDistCase2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, resetDistCase2);
            ((@:privateAccess out4.b)).blit((@:privateAccess out4.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out4.pos += 4;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("playedAnim");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("shouldReset");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("resetDistCase");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.deco.paintings.MedusaPainting.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        __ctx.inPos = inPos2 + 1;
        this.playedAnim = input2.get(inPos2) != 0;
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos3: Int = __ctx.inPos;
        __ctx.inPos = inPos3 + 1;
        this.shouldReset = input3.get(inPos3) != 0;
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.resetDistCase = float;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.deco.paintings.MedusaPainting.__eclids;
    }
}
