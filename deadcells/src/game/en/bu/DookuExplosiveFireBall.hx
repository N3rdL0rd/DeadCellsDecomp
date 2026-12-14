// This file has been completely decompiled.
package en.bu;

import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
class DookuExplosiveFireBall extends en.Bullet {
    public static var __eclids: Array<Int> = [57391, 1428, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.bu.DookuExplosiveFireBall);

    public var color: Int;
    public var scaleM: Float;
    public var explosionRadius: Float;

    public function new(from: Entity, atk: tool.atk.AttackData, ang: Float, spd: Float, delay: Float, c: Int, scaleMultiplier: Float = 0.0) {
        var cdInst: tool.Cooldown.CdInst;
        super(from, atk, ang, spd, null);
        this.color = c;
        this.scaleM = scaleMultiplier;
        this.radius = 6.0;
        this.explosionRadius = 2.9;
        var cd2: tool.Cooldown = this.cd;
        var var33: Float = Math.ffloor(delay * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1551892480);
        if (get2 == null || var33 >= get2.frames || !false) {
            if (var33 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var33;
                } else {
                    cdInst = new tool.Cooldown.CdInst(1551892480, var33);
                    cd2.fastCheck.set(1551892480, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
    }

    public override function init(): Void {
        super.init();
    }

    public override function initGfx(): Void {
        var pivot2: SpritePivot;
        var var16: LibGroup;
        var var61: LibGroup;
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
        if (spr2.groupName != "nucleus") {
            spr2.groupName = "nucleus";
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
                var61 = lib2.currentGroup;
            } else {
                var61 = lib2.groups.get(groupName3);
            }
            if (var61 == null) {
                var21 = null;
            } else {
                var21 = var61.frames[0];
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
        this.sprScaleX = this.sprScaleY = 0.7;
        this.spr.blendMode = h2d.BlendMode.Add;
        var color2: Int = this.color;
        var sprColor: h3d.Vector = this.spr.color;
        var var32: Null<Float> = 1.0;
        if (var32 == null) {
            var32 = 1.0;
        }
        var var109: Int = Std.int(cast(var32, Float) * 255.0) << 24 | color2;
        sprColor.x = (var109 >> 16 & 255) / 255.0;
        sprColor.y = (var109 >> 8 & 255) / 255.0;
        sprColor.z = (var109 & 255) / 255.0;
        sprColor.w = (var109 >>> 24) / 255.0;
        var color3: Int = this.color;
        var var136: Null<Float> = cast 2;
        if (var136 == null) {
            var136 = 1.0;
        }
        super.removeAllLights(true);
        super.createLight(color3, 1.2 * cast(var136, Float), 5.0 * (0.9 + Math.random() * 0.20000000000000007), 0.35);
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        super.onCooldownEnd(k, subIndex);
        if (k == "explode") {
            this.explode();
        }
    }

    public function explode(): Void {
        var e: tool.Team.TeamIterator;
        var e1: Entity;
        var var86: Float;
        var var92: Float;
        var var101: Float;
        var var107: Float;
        var var115: Float;
        var var30: Bool;
        var var127: Int;
        var r: Float = this.explosionRadius * 24.0;
        this._level.fx.deflagration((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, r, 16711680, 10027008);
        this._level.fx.magicBallVanish((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.color);
        var gameController: tool.Controller.ControllerAccess = this._level.game.controller;
        if (gameController.parent.mode & tool.Controller.ENABLE_PAD != 0 && Main.ME != null && Main.ME.options != null && Main.ME.options.gamepadRumble && gameController.parent.gc != null) {
            gameController.parent.gc.rumble(0.1, 0.1);
        }
        if (this._team == null) {
            e = null;
        } else {
            var var80: tool.Team = this._team;
            e = var80.opponentsIterator.reset(var80);
        }
        while (e.hasNext()) {
            e1 = e.next();
            if (e1.canBeHitBy(this)) {
                if (e1 == null) {
                    var86 = 99999.0;
                } else {
                    var92 = (this.cx + this.xr) * 24.0;
                    var101 = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                    var107 = (e1.cx + e1.xr) * 24.0;
                    var115 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5;
                    var86 = (var92 - var107) * (var92 - var107) + (var101 - var115) * (var101 - var115);
                }
                var30 = var86 <= r * r;
            } else {
                var30 = false;
            }
            if (var30) {
                this.atk.addTag(9);
                tool.atk.AttackUtils.hit(this.atk, e1);
                if (this.atk.isSuccess()) {
                    if (e1 == null) {
                        var127 = this.dir;
                    } else {
                        var127 = ((e1.cx + e1.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                    }
                    e1.bump(var127 * 0.3, -0.2, null);
                }
            }
        }
        super.destroy();
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var var6: Float = (this.sprScaleX + this.sprScaleY) * 0.5;
        this.sprScaleX = this.sprScaleY = var6 + this.scaleM;
    }

    public override function postUpdate(): Void {
        var var9: Bool;
        var cdInst: tool.Cooldown.CdInst;
        super.postUpdate();
        var cd2: tool.Cooldown = this.cd;
        var var19: Float = 0.03 * this.cd.baseFps;
        if (cd2.fastCheck.exists(423624704)) {
            var9 = true;
        } else {
            var var22: Float = Math.ffloor(var19 * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(423624704);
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
                        cdInst = new tool.Cooldown.CdInst(423624704, var22);
                        cd2.fastCheck.set(423624704, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            var9 = false;
        }
        if (!var9) {
            this._level.fx.dookuMagicBall(this, Math.atan2(this.dy + this.bdy, this.dx + this.bdx), this.color, false, (this.sprScaleX + this.sprScaleY) * 0.5);
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.bu.DookuExplosiveFireBall.__eclids;
    }

    public override function getCLID(): Int {
        return en.bu.DookuExplosiveFireBall.__clid;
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
        var scaleM2: Float = this.scaleM;
        var out5: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out5.size) < (@:privateAccess out5.pos) + 4) {
            (@:privateAccess out5.__expand(0));
        }
        if ((@:privateAccess out5.pos) & 3 == 0) {
            (@:privateAccess out5.b).setF32((@:privateAccess out5.pos), scaleM2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, scaleM2);
            ((@:privateAccess out5.b)).blit((@:privateAccess out5.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out5.pos += 4;
        var explosionRadius2: Float = this.explosionRadius;
        var out6: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out6.size) < (@:privateAccess out6.pos) + 4) {
            (@:privateAccess out6.__expand(0));
        }
        if ((@:privateAccess out6.pos) & 3 == 0) {
            (@:privateAccess out6.b).setF32((@:privateAccess out6.pos), explosionRadius2);
        } else {
            var bytesAlignBuffer2: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer2.setF32(0, explosionRadius2);
            ((@:privateAccess out6.b)).blit((@:privateAccess out6.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out6.pos += 4;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("color");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("scaleM");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("explosionRadius");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.bu.DookuExplosiveFireBall.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var5: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var10: Int = input2.get(inPos2);
        if (var10 == 128) {
            var10 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.color = var10;
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.scaleM = float;
        var float2: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.explosionRadius = float2;
    }

    public override dynamic function onBlock(byEnt: Bool): Void {
        this._level.fx.dotsExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 24.0, this.color);
    }

    public override dynamic function beforeHit(e: Entity, atk: tool.atk.AttackData): Void {
        e.setAffectS(6, 0.1, 0.0, null);
    }
}
