// This file has been completely decompiled.
package en.bu;

import level.LevelMap;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
class Stalactite extends en.Bullet {
    public static var __eclids: Array<Int> = [23388, 1428, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.bu.Stalactite);

    public var speed: Float;
    public var groundY: Float;

    public function new(from: Entity, atk: tool.atk.AttackData) {
        var var12: LevelMap;
        super(from, atk, Math.PI * 0.5, 0.8, null);
        this.pierceCount += 999;
        this.radius = 6.0;
        this.maxDist = 864.0;
        this.ignoreWalls = true;
        super.set_easeSpritePos(true);
        this.isAlwaysUpdated = true;
        if (this._level == null) {
            var12 = null;
        } else {
            var12 = this._level.map;
        }
        this.groundY = (var12.getGroundY(this.cx, this.cy) + 1) * 24;
    }

    public override function initGfx(): Void {
        var pivot2: SpritePivot;
        var var85: LibGroup;
        var var89: LibGroup;
        var var25: FrameData;
        var var45: (Void -> Float);
        var var47: ((Float) -> Void);
        super.initGfx();
        var spr2: HSprite = this.spr;
        var lib2: SpriteLib = spr2.lib;
        if (0 < 0 || !lib2.groups.exists("stalactite") || (lib2.groups.get("stalactite") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "stalactite";
        }
        var var60: Int = (Std.random == null ? Std.random : Std.random)((lib2.groups.get("stalactite") : LibGroup).frames.length);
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
        if (spr2.groupName != "stalactite") {
            spr2.groupName = "stalactite";
        }
        if (!spr2.destroyed && spr2.lib != null && spr2.groupName != null) {
            var lib4: SpriteLib = spr2.lib;
            var groupName2: String = spr2.groupName;
            if (groupName2 == null) {
                var85 = lib4.currentGroup;
            } else {
                var85 = lib4.groups.get(groupName2);
            }
            spr2.group = var85;
            var lib3: SpriteLib = spr2.lib;
            var groupName3: String = spr2.groupName;
            if (groupName3 == null) {
                var89 = lib3.currentGroup;
            } else {
                var89 = lib3.groups.get(groupName3);
            }
            if (var89 == null) {
                var25 = null;
            } else {
                var25 = var89.frames[var60];
            }
            spr2.frameData = var25;
            if (spr2.frameData == null) {
                throw 'Unknown frame: ${spr2.groupName}($var60)';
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
            spr2.setFrame(var60);
        } else {
            spr2.setEmptyTexture();
        }
        var var34: Null<Float> = 0.5;
        if (var34 == null) {
            var34 = 1.0;
        }
        super.removeAllLights(true);
        super.createLight(9237234, 1.2 * cast(var34, Float), 5.0 * (0.9 + Math.random() * 0.20000000000000007), 0.35);
        var tw2: Tweenie = this.tw;
        var var44: (Void -> Dynamic) = () -> this.sprAlpha;
        if (var44 == null) {
            var45 = null;
        } else {
            var45 = () -> cast(var44(), Float);
        }
        var var46: ((Dynamic) -> Void) = (_setV) -> this.set_sprAlpha(cast(_setV, Float));
        var47 = var46;
        var _tween: Tween = Tweenie.inlineL357(tw2, var45, var47, cast 0, 1.0, 250.0);
    }

    public override function setAffectS(x: Int, sec: Float, val: Float = 0.0, ignoreResist: Null<Bool> = false): Void {
        switch (x) {
            case 8, 23:
            default:
                super.setAffectS(x, sec, val, ignoreResist);
        }
    }

    public override function onCooldownEnd(k: String, idx: Int): Void {
        super.onCooldownEnd(k, idx);
    }

    public override function postUpdate(): Void {
        var var10: Bool;
        var cdInst: tool.Cooldown.CdInst;
        var var70: Float;
        var var30: LevelMap;
        super.postUpdate();
        var spr2: HSprite = this.spr;
        spr2.posChanged = true;
        spr2.rotation = 0.0;
        var cd2: tool.Cooldown = this.cd;
        var var34: Float = 0.03 * this.cd.baseFps;
        if (cd2.fastCheck.exists(1648361472)) {
            var10 = true;
        } else {
            var var11: Float = Math.ffloor(var34 * 1000.0);
            var11 /= 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1648361472);
            if (get2 == null || !(var11 < get2.frames) || !false) {
                if (var11 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var11;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(1648361472, var11);
                        cd2.fastCheck.set(1648361472, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            var10 = false;
        }
        if (!var10) {
            tool.OnionSkin.fromEntity(this, null, 16737860, 0.3, 0.3);
        }
        var q: Float = ((this.cy + this.yr) * 24.0 - this.hei * 0.5 - this.oy) * 2.0 / (this.groundY - this.oy);
        if (q < 1.0) {
            var fx2: Fx = this._level.fx;
            if (this.spr != null) {
                var70 = this.spr.x;
            } else {
                var70 = (this.cx + this.xr) * 24.0;
            }
            var oy2: Float = this.oy;
            if (this._level == null) {
                var30 = null;
            } else {
                var30 = this._level.map;
            }
            fx2.warnGiantStalactite(q, var70, oy2, (var30.getGroundY(this.cx, this.cy) + 1) * 24, 15229200);
        }
    }

    public override function onOutOfGameChange(): Void {
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.bu.Stalactite.__eclids;
    }

    public override function getCLID(): Int {
        return en.bu.Stalactite.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var speed2: Float = this.speed;
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.size) < (@:privateAccess out2.pos) + 4) {
            (@:privateAccess out2.__expand(0));
        }
        if ((@:privateAccess out2.pos) & 3 == 0) {
            (@:privateAccess out2.b).setF32((@:privateAccess out2.pos), speed2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, speed2);
            ((@:privateAccess out2.b)).blit((@:privateAccess out2.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out2.pos += 4;
        var groundY2: Float = this.groundY;
        var out3: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out3.size) < (@:privateAccess out3.pos) + 4) {
            (@:privateAccess out3.__expand(0));
        }
        if ((@:privateAccess out3.pos) & 3 == 0) {
            (@:privateAccess out3.b).setF32((@:privateAccess out3.pos), groundY2);
        } else {
            var bytesAlignBuffer2: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer2.setF32(0, groundY2);
            ((@:privateAccess out3.b)).blit((@:privateAccess out3.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out3.pos += 4;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("speed");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("groundY");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.bu.Stalactite.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.speed = float;
        var float2: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.groundY = float2;
    }
}
