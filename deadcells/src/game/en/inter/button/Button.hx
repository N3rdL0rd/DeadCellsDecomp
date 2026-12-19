// This file has been completely decompiled.
package en.inter.button;

import ui.LightTip;
import libs.data.GetText;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;

class Button extends en.Interactive {
    public static var __eclids: Array<Int> = [62836, 47977, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.button.Button);

    public var activated: Bool;
    public var spriteReady: String;
    public var spriteActivated: String;
    public var activationFxColor: Int;

    public function new(lvl: pr.Level, x: Int, y: Int) {
        super(lvl, x, y);
        this.activated = false;
        this.spriteReady = "empty";
        this.spriteActivated = "empty";
        this.activationFxColor = 16711935;
    }

    public function getSpriteLib(): SpriteLib {
        return Assets.gameElements;
    }

    public function getLightTipStr(): String {
        return GetText.inlineL113(Lang.t, "Activer", null);
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(this.getSpriteLib(), this.spriteReady, null, null, null, null, null, null);
        if (this.activated) {
            var spr2: HSprite = this.spr;
            var spriteActivated2: String = this.spriteActivated;
            if (null != null) {
                if (null.pages == null || null.pages.length == 0) {
                    throw "sprite sheet has no backing texture, please generate one";
                }
                if (spriteActivated2 == null) {
                    spr2.groupName = null;
                    spr2.group = null;
                    spr2.frameData = null;
                }
                if (spr2.allocated && spr2.lib != null) {
                    spr2.lib.removeChild(spr2);
                }
                spr2.lib = null;
                if (spr2.allocated) {
                    spr2.lib.addChild(spr2);
                }
                if (spr2.pivot.isUndefined) {
                    var pivot2: SpritePivot;
                    pivot2 = spr2.pivot;
                    pivot2.centerFactorX = spr2.lib.defaultCenterX;
                    pivot2.centerFactorY = spr2.lib.defaultCenterY;
                    pivot2.usingFactor = true;
                    pivot2.isUndefined = false;
                }
            }
            if (spriteActivated2 != null && spriteActivated2 != spr2.groupName) {
                spr2.groupName = spriteActivated2;
            }
            if (!spr2.destroyed && spr2.lib != null && spr2.groupName != null) {
                var lib3: SpriteLib;
                lib3 = spr2.lib;
                var groupName2: String;
                groupName2 = spr2.groupName;
                var var57: LibGroup;
                if (groupName2 == null) {
                    var57 = lib3.currentGroup;
                } else {
                    var57 = lib3.groups.get(groupName2);
                }
                spr2.group = var57;
                var lib2: SpriteLib;
                lib2 = spr2.lib;
                var groupName3: String;
                groupName3 = spr2.groupName;
                var var59: LibGroup;
                if (groupName3 == null) {
                    var59 = lib2.currentGroup;
                } else {
                    var59 = lib2.groups.get(groupName3);
                }
                var var62: FrameData;
                if (var59 == null) {
                    var62 = null;
                } else {
                    var62 = var59.frames[0];
                }
                spr2.frameData = var62;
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
        }
    }

    public override function canBeActivated(by: en.Hero): Bool {
        if (super.canBeActivated(by)) {
            return !this.activated;
        }
        return false;
    }

    public override function onFocus(): Void {
        super.onFocus();
        var e: LightTip = super.createLightTip(null);
        e.distance = 24.0;
        e.addActivate(this.getLightTipStr(), null, null);
    }

    public function canActivate(by: en.Hero): Bool {
        return true;
    }

    public function onActivationFail(by: en.Hero): Void {
    }

    public function onActivationSuccess(by: en.Hero): Void {
    }

    public function setActivated(): Void {
        this.activated = true;
        var spr2: HSprite = this.spr;
        var spriteActivated2: String = this.spriteActivated;
        if (null != null) {
            if (null.pages == null || null.pages.length == 0) {
                throw "sprite sheet has no backing texture, please generate one";
            }
            if (spriteActivated2 == null) {
                spr2.groupName = null;
                spr2.group = null;
                spr2.frameData = null;
            }
            if (spr2.allocated && spr2.lib != null) {
                spr2.lib.removeChild(spr2);
            }
            spr2.lib = null;
            if (spr2.allocated) {
                spr2.lib.addChild(spr2);
            }
            if (spr2.pivot.isUndefined) {
                var pivot2: SpritePivot;
                pivot2 = spr2.pivot;
                pivot2.centerFactorX = spr2.lib.defaultCenterX;
                pivot2.centerFactorY = spr2.lib.defaultCenterY;
                pivot2.usingFactor = true;
                pivot2.isUndefined = false;
            }
        }
        if (spriteActivated2 != null && spriteActivated2 != spr2.groupName) {
            spr2.groupName = spriteActivated2;
        }
        if (!spr2.destroyed && spr2.lib != null && spr2.groupName != null) {
            var lib3: SpriteLib = spr2.lib;
            var groupName2: String = spr2.groupName;
            var var50: LibGroup;
            if (groupName2 == null) {
                var50 = lib3.currentGroup;
            } else {
                var50 = lib3.groups.get(groupName2);
            }
            spr2.group = var50;
            var lib2: SpriteLib = spr2.lib;
            var groupName3: String = spr2.groupName;
            var var52: LibGroup;
            if (groupName3 == null) {
                var52 = lib2.currentGroup;
            } else {
                var52 = lib2.groups.get(groupName3);
            }
            var var55: FrameData;
            if (var52 == null) {
                var55 = null;
            } else {
                var55 = var52.frames[0];
            }
            spr2.frameData = var55;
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
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        super.onActivate(by, lp);
        if (!this.canActivate(by)) {
            this.onActivationFail(by);
            return;
        }
        var audioRecv = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        audioRecv.playEventAt((cast loader.loadCache("sfx/inter/temple_switch.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, null, null, null);
        this.setActivated();
        this._level.fx.activateATSwitch(this, this.activationFxColor);
        this._level.fx.radiusATSwitch(super.get_headX(), super.get_headY(), this.activationFxColor);
        this.onActivationSuccess(by);
    }

    public function isActivated(): Bool {
        return this.activated;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.button.Button.__eclids;
    }

    public override function getCLID(): Int {
        return en.inter.button.Button.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var var3: Int = (this.activated ? 1 : 0);
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
            (@:privateAccess out2.__expand(0));
        }
        var b2: hl.Bytes = (@:privateAccess out2.b);
        var pos2: Int = (@:privateAccess out2.pos);
        @:privateAccess out2.pos = pos2 + 1;
        b2[pos2] = var3;
        var spriteReady2: String = this.spriteReady;
        if (spriteReady2 == null) {
            var out3: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                (@:privateAccess out3.__expand(0));
            }
            var b3: hl.Bytes = (@:privateAccess out3.b);
            var pos3: Int = (@:privateAccess out3.pos);
            @:privateAccess out3.pos = pos3 + 1;
            b3[pos3] = 0;
        } else {
            var ofString2: haxe.io.Bytes = haxe.io.Bytes.ofString(spriteReady2, null);
            var var28: Int = ofString2.length + 1;
            if (var28 >= 0 && var28 < 128) {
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
                b4[pos4] = var28;
            } else {
                var out5: haxe.io.BytesBuffer;
                out5 = __ctx.out;
                if ((@:privateAccess out5.pos) == (@:privateAccess out5.size)) {
                    (@:privateAccess out5.__expand(0));
                }
                var b5: hl.Bytes;
                b5 = (@:privateAccess out5.b);
                var pos5: Int;
                pos5 = (@:privateAccess out5.pos);
                @:privateAccess out5.pos = pos5 + 1;
                b5[pos5] = 128;
                var out6: haxe.io.BytesBuffer;
                out6 = __ctx.out;
                if ((@:privateAccess out6.size) < (@:privateAccess out6.pos) + 4) {
                    (@:privateAccess out6.__expand(0));
                }
                (@:privateAccess out6.b).setI32((@:privateAccess out6.pos), var28);
                @:privateAccess out6.pos += 4;
            }
            (@:privateAccess __ctx.out.__add((@:privateAccess ofString2.b), 0, ofString2.length));
        }
        var spriteActivated2: String = this.spriteActivated;
        if (spriteActivated2 == null) {
            var out7: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out7.pos) == (@:privateAccess out7.size)) {
                (@:privateAccess out7.__expand(0));
            }
            var b6: hl.Bytes = (@:privateAccess out7.b);
            var pos6: Int = (@:privateAccess out7.pos);
            @:privateAccess out7.pos = pos6 + 1;
            b6[pos6] = 0;
        } else {
            var ofString3: haxe.io.Bytes = haxe.io.Bytes.ofString(spriteActivated2, null);
            var var76: Int = ofString3.length + 1;
            if (var76 >= 0 && var76 < 128) {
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
                b7[pos7] = var76;
            } else {
                var out9: haxe.io.BytesBuffer;
                out9 = __ctx.out;
                if ((@:privateAccess out9.pos) == (@:privateAccess out9.size)) {
                    (@:privateAccess out9.__expand(0));
                }
                var b8: hl.Bytes;
                b8 = (@:privateAccess out9.b);
                var pos8: Int;
                pos8 = (@:privateAccess out9.pos);
                @:privateAccess out9.pos = pos8 + 1;
                b8[pos8] = 128;
                var out10: haxe.io.BytesBuffer;
                out10 = __ctx.out;
                if ((@:privateAccess out10.size) < (@:privateAccess out10.pos) + 4) {
                    (@:privateAccess out10.__expand(0));
                }
                (@:privateAccess out10.b).setI32((@:privateAccess out10.pos), var76);
                @:privateAccess out10.pos += 4;
            }
            (@:privateAccess __ctx.out.__add((@:privateAccess ofString3.b), 0, ofString3.length));
        }
        var activationFxColor2: Int = this.activationFxColor;
        if (activationFxColor2 >= 0 && activationFxColor2 < 128) {
            var out11: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out11.pos) == (@:privateAccess out11.size)) {
                (@:privateAccess out11.__expand(0));
            }
            var b9: hl.Bytes = (@:privateAccess out11.b);
            var pos9: Int = (@:privateAccess out11.pos);
            @:privateAccess out11.pos = pos9 + 1;
            b9[pos9] = activationFxColor2;
        } else {
            var out12: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out12.pos) == (@:privateAccess out12.size)) {
                (@:privateAccess out12.__expand(0));
            }
            var b10: hl.Bytes = (@:privateAccess out12.b);
            var pos10: Int = (@:privateAccess out12.pos);
            @:privateAccess out12.pos = pos10 + 1;
            b10[pos10] = 128;
            var out13: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out13.size) < (@:privateAccess out13.pos) + 4) {
                (@:privateAccess out13.__expand(0));
            }
            (@:privateAccess out13.b).setI32((@:privateAccess out13.pos), activationFxColor2);
            @:privateAccess out13.pos += 4;
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("activated");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("spriteReady");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PString);
        schema.fieldsNames.push("spriteActivated");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PString);
        schema.fieldsNames.push("activationFxColor");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.inter.button.Button.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        this.activated = __ctx.input.get(__ctx.inPos++) != 0;
        var var22: Int = __ctx.input.get(__ctx.inPos++);
        if (var22 == 128) {
            var22 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var var9: String;
        if (var22 == 0) {
            var9 = null;
        } else {
            var9 = __ctx.input.getString(__ctx.inPos, var22 - 1, null);
            __ctx.inPos += var22 - 1;
        }
        this.spriteReady = var9;
        var var39: Int = __ctx.input.get(__ctx.inPos++);
        if (var39 == 128) {
            var39 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var var11: String;
        if (var39 == 0) {
            var11 = null;
        } else {
            var11 = __ctx.input.getString(__ctx.inPos, var39 - 1, null);
            __ctx.inPos += var39 - 1;
        }
        this.spriteActivated = var11;
        var var57: Int = __ctx.input.get(__ctx.inPos++);
        if (var57 == 128) {
            var57 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.activationFxColor = var57;
    }
}
