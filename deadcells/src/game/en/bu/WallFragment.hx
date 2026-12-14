// This file has been completely decompiled.
package en.bu;

import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
class WallFragment extends en.Bullet {
    public static var __eclids: Array<Int> = [25325, 1428, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.bu.WallFragment);

    public var color: Int;
    public var dr: Float;

    public function new(from: Entity, atk: tool.atk.AttackData, ang: Float, spd: Float, c: Int) {
        super(from, atk, ang, spd, null);
        this.color = c;
        this.radius = 6.0;
    }

    public override function initGfx(): Void {
        var pivot2: SpritePivot;
        var var71: LibGroup;
        var var75: LibGroup;
        var var25: FrameData;
        super.initGfx();
        var spr2: HSprite = this.spr;
        var lib2: SpriteLib = spr2.lib;
        if (0 < 0 || !lib2.groups.exists("rockStomper") || (lib2.groups.get("rockStomper") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "rockStomper";
        }
        var var46: Int = (Std.random == null ? Std.random : Std.random)((lib2.groups.get("rockStomper") : LibGroup).frames.length);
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
        if (spr2.groupName != "rockStomper") {
            spr2.groupName = "rockStomper";
        }
        if (!spr2.destroyed && spr2.lib != null && spr2.groupName != null) {
            var lib4: SpriteLib = spr2.lib;
            var groupName2: String = spr2.groupName;
            if (groupName2 == null) {
                var71 = lib4.currentGroup;
            } else {
                var71 = lib4.groups.get(groupName2);
            }
            spr2.group = var71;
            var lib3: SpriteLib = spr2.lib;
            var groupName3: String = spr2.groupName;
            if (groupName3 == null) {
                var75 = lib3.currentGroup;
            } else {
                var75 = lib3.groups.get(groupName3);
            }
            if (var75 == null) {
                var25 = null;
            } else {
                var25 = var75.frames[var46];
            }
            spr2.frameData = var25;
            if (spr2.frameData == null) {
                throw 'Unknown frame: ${spr2.groupName}($var46)';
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
            spr2.setFrame(var46);
        } else {
            spr2.setEmptyTexture();
        }
        this.bulletRotation = Math.random() * 6.28;
        var var116: Float = Math.random() * 0.30000000000000004;
        this.sprScaleX = this.sprScaleY = 1.2 + var116;
        this.dr = (0.03 + Math.random() * 0.04000000000000001) * (Std.random(2) * 2 - 1);
    }

    public override function vanish(): Void {
        super.destroy();
    }

    public override function postUpdate(): Void {
        var var9: Bool;
        var cdInst: tool.Cooldown.CdInst;
        super.postUpdate();
        var cd2: tool.Cooldown = this.cd;
        var var19: Float = 0.06 * this.cd.baseFps;
        if (cd2.fastCheck.exists(2092957696)) {
            var9 = true;
        } else {
            var var22: Float = Math.ffloor(var19 * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(2092957696);
            if (get2 == null || var22 >= get2.frames || !false) {
                if (var22 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var22;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(2092957696, var22);
                        cd2.fastCheck.set(2092957696, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            var9 = false;
        }
        if (!var9) {
            this._level.fx.wallFragmentTail((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.color);
        }
        this.bulletRotation += this.dr * super.get_tmod();
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.bu.WallFragment.__eclids;
    }

    public override function getCLID(): Int {
        return en.bu.WallFragment.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var color2: Int = this.color;
        if (color2 >= 0 && color2 < 128) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = color2;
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
            (@:privateAccess out4.b).setI32((@:privateAccess out4.pos), color2);
            @:privateAccess out4.pos += 4;
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("color");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.bu.WallFragment.__clid);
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
        this.color = var8;
    }

    public override dynamic function onBlock(byEnt: Bool): Void {
        this._level.fx.wallFragmentExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, (this.cy + this.yr) * 24.0 - this.hei * 0.5 + 15.0, this.color);
    }
}
