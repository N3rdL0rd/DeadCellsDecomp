// This file has been completely decompiled.
package en.inter;

import cine.ExitToAdele;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpritePivot;

class ExitToDeathTrigger extends en.Interactive {
    public static var __eclids: Array<Int> = [16136, 47977, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.ExitToDeathTrigger);

    public var used: Bool;
    public var r: { var h: Float; var w: Float; var x: Float; var y: Float; };
    public var sprites: Array<HSprite>;

    public function new(lvl: pr.Level, ox: Float, oy: Int, w: Int, h: Int, dir: Int) {
        super(lvl, 0, 0);
        var var20: Int = (dir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var20) {
            this.onDirChange(var20);
        }
        this.dir = var20;
        super.setPosPixel((ox + w * 0.5) * 24.0, (oy + h) * 24 - 1);
        this.r = { x: ox * 24.0, y: oy * 24, w: w * 24, h: h * 24 };
        this.hei = h * 24;
        this.radius = w * 0.5 * 24.0;
        this.used = false;
        super.set_team(this._level.teamHero);
        super.disableAllPhysics();
    }

    public override function initGfx(): Void {
        var var45: h2d.col.IPoint;
        var leftColumns: HSprite;
        var var238: h2d.col.IPoint;
        super.initGfx();
        Assets.loadAtlas(DynamicLoadAtlas.FxDeath);
        this.sprites = ([] : Array<HSprite>);
        var var8: Null<Float> = 1.0;
        var var9: Null<Float> = 1.0;
        if (var9 == null) {
            var9 = 0.0;
        }
        if (var8 == null) {
            var8 = 0.0;
        }
        var exitLight: HSprite = new HSprite(this._level.slib, "transitionLight", 0, null);
        if (null != null) {
            null.addChild(exitLight);
        }
        var exitLightPivot: SpritePivot = exitLight.pivot;
        exitLightPivot.centerFactorX = cast(var8, Float);
        exitLightPivot.centerFactorY = cast(var9, Float);
        exitLightPivot.usingFactor = true;
        exitLightPivot.isUndefined = false;
        if (null != null) {
            exitLight.smooth = null;
        }
        var var66: Null<Float> = 0.0;
        var var23: Null<Float> = 1.0;
        if (var23 == null) {
            var23 = 0.0;
        }
        if (var66 == null) {
            var66 = 0.0;
        }
        var hSprite: HSprite = new HSprite(this._level.slib, "transitionColumnsRight", 0, null);
        if (null != null) {
            null.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var66, Float);
        pivot2.centerFactorY = cast(var23, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
        var rightColumns: HSprite = hSprite;
        this._level.scroller.addChildAt(exitLight, Const.DP_ROOM_BACK_DECO);
        this._level.scroller.addChildAt(rightColumns, Const.DP_ROOM_BACK_DECO);
        this.sprites.push(exitLight);
        this.sprites.push(rightColumns);
        var posX: Float = this.r.x;
        var posY: Float = this.r.y + this.r.h;
        exitLight.posChanged = true;
        exitLight.scaleX *= -1.0;
        exitLight.blendMode = h2d.BlendMode.Add;
        exitLight.posChanged = true;
        exitLight.x = posX;
        exitLight.posChanged = true;
        exitLight.y = posY;
        var var101: Float = this.r.x + this.r.w;
        if (!rightColumns.destroyed && rightColumns.lib != null && rightColumns.groupName != null && rightColumns.frameData != null) {
            var frameData2: FrameData = hSprite.frameData;
            hSprite.rawTile.setPosition(frameData2.x, frameData2.y);
            hSprite.rawTile.setSize(frameData2.wid, frameData2.hei);
            var realX2: Float = frameData2.realX;
            var realY2: Float = frameData2.realY;
            var realWid2: Float = frameData2.realWid;
            var realHei2: Float = frameData2.realHei;
            var45 = new h2d.col.IPoint();
            if (!hSprite.pivot.isUndefined && !hSprite.pivot.usingFactor) {
                var45.x = -Std.int(hSprite.pivot.coordX + realX2);
                var45.y = -Std.int(hSprite.pivot.coordY + realY2);
            } else {
                if (!hSprite.pivot.isUndefined && hSprite.pivot.usingFactor) {
                    var45.x = -Std.int(realWid2 * hSprite.pivot.centerFactorX + realX2);
                    var45.y = -Std.int(realHei2 * hSprite.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = hSprite.rawTile.width;
            var rawTileHeight: Float = hSprite.rawTile.height;
            var45 = new h2d.col.IPoint();
            if (!hSprite.pivot.isUndefined && !hSprite.pivot.usingFactor) {
                var45.x = -Std.int(hSprite.pivot.coordX);
                var45.y = -Std.int(hSprite.pivot.coordY);
            } else {
                if (!hSprite.pivot.isUndefined && hSprite.pivot.usingFactor) {
                    var45.x = -Std.int(rawTileWidth * hSprite.pivot.centerFactorX);
                    var45.y = -Std.int(rawTileHeight * hSprite.pivot.centerFactorY);
                }
            }
        }
        rightColumns.rawTile.dx = var45.x;
        rightColumns.rawTile.dy = var45.y;
        var endPosX: Float = var101 - rightColumns.rawTile.width;
        var i: Int = 0;
        while (posX < endPosX) {
            if (i % 2 == 0) {
                var var178: Null<Float> = 0.0;
                var var52: Null<Float> = 1.0;
                if (var52 == null) {
                    var52 = 0.0;
                }
                if (var178 == null) {
                    var178 = 0.0;
                }
                leftColumns = new HSprite(this._level.slib, "transitionColumnsLeft", 0, null);
                if (null != null) {
                    null.addChild(leftColumns);
                }
                var leftColumnsPivot: SpritePivot = leftColumns.pivot;
                leftColumnsPivot.centerFactorX = cast(var178, Float);
                leftColumnsPivot.centerFactorY = cast(var52, Float);
                leftColumnsPivot.usingFactor = true;
                leftColumnsPivot.isUndefined = false;
                if (null != null) {
                    leftColumns.smooth = null;
                }
            } else {
                var var194: Null<Float> = 0.0;
                var var196: Null<Float> = 1.0;
                if (var196 == null) {
                    var196 = 0.0;
                }
                if (var194 == null) {
                    var194 = 0.0;
                }
                leftColumns = new HSprite(this._level.slib, "transitionColumnsLeftBis", 0, null);
                if (null != null) {
                    null.addChild(leftColumns);
                }
                var leftColumnsPivot2: SpritePivot = leftColumns.pivot;
                leftColumnsPivot2.centerFactorX = cast(var194, Float);
                leftColumnsPivot2.centerFactorY = cast(var196, Float);
                leftColumnsPivot2.usingFactor = true;
                leftColumnsPivot2.isUndefined = false;
                if (null != null) {
                    leftColumns.smooth = null;
                }
            }
            leftColumns.posChanged = true;
            leftColumns.x = posX;
            leftColumns.posChanged = true;
            leftColumns.y = posY;
            this._level.scroller.addChildAt(leftColumns, Const.DP_ROOM_BACK_DECO);
            this.sprites.push(leftColumns);
            if (!leftColumns.destroyed && leftColumns.lib != null && leftColumns.groupName != null && leftColumns.frameData != null) {
                var leftColumnsFrameData: FrameData = leftColumns.frameData;
                leftColumns.rawTile.setPosition(leftColumnsFrameData.x, leftColumnsFrameData.y);
                leftColumns.rawTile.setSize(leftColumnsFrameData.wid, leftColumnsFrameData.hei);
                var realX3: Float = leftColumnsFrameData.realX;
                var realY3: Float = leftColumnsFrameData.realY;
                var realWid3: Float = leftColumnsFrameData.realWid;
                var realHei3: Float = leftColumnsFrameData.realHei;
                var238 = new h2d.col.IPoint();
                if (!leftColumns.pivot.isUndefined && !leftColumns.pivot.usingFactor) {
                    var238.x = -Std.int(leftColumns.pivot.coordX + realX3);
                    var238.y = -Std.int(leftColumns.pivot.coordY + realY3);
                } else {
                    if (!leftColumns.pivot.isUndefined && leftColumns.pivot.usingFactor) {
                        var238.x = -Std.int(realWid3 * leftColumns.pivot.centerFactorX + realX3);
                        var238.y = -Std.int(realHei3 * leftColumns.pivot.centerFactorY + realY3);
                    }
                }
            } else {
                var rawTileWidth2: Float = leftColumns.rawTile.width;
                var rawTileHeight2: Float = leftColumns.rawTile.height;
                var238 = new h2d.col.IPoint();
                if (!leftColumns.pivot.isUndefined && !leftColumns.pivot.usingFactor) {
                    var238.x = -Std.int(leftColumns.pivot.coordX);
                    var238.y = -Std.int(leftColumns.pivot.coordY);
                } else {
                    if (!leftColumns.pivot.isUndefined && leftColumns.pivot.usingFactor) {
                        var238.x = -Std.int(rawTileWidth2 * leftColumns.pivot.centerFactorX);
                        var238.y = -Std.int(rawTileHeight2 * leftColumns.pivot.centerFactorY);
                    }
                }
            }
            leftColumns.rawTile.dx = var238.x;
            leftColumns.rawTile.dy = var238.y;
            posX += leftColumns.rawTile.width;
            i++;
        }
        rightColumns.posChanged = true;
        rightColumns.x = posX;
        rightColumns.posChanged = true;
        rightColumns.y = posY;
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        if (k == "destroy") {
            this.destroy();
        }
    }

    public override function canBeActivated(by: en.Hero): Bool {
        return false;
    }

    public function trigger(by: Entity): Void {
        if (this._level.game.hasCinematic()) {
            return;
        }
        if (!this.used) {
            this.used = true;
            new ExitToAdele(this._level.game, this._level.game.hero, this, "DeathArena");
        }
    }

    public override function destroy(): Void {
        var sprites2: Array<HSprite>;
        var length2: Int;
        super.destroy();
        for (spr in this.sprites) {
            if (spr != null && spr.parent != null) {
                spr.parent.removeChild(spr);
            }
            sprites2 = cast this.sprites;
            length2 = sprites2.length;
            sprites2.splice(0, sprites2.length);
        }
    }

    public override function outOfGameUpdate(): Void {
        super.outOfGameUpdate();
        for (e in this._team.members) {
            if ((e.cx + e.xr) * 24.0 >= this.r.x && (e.cx + e.xr) * 24.0 < this.r.x + this.r.w && (e.cy + e.yr) * 24.0 - e.hei * 0.5 >= this.r.y && this.r.y + this.r.h >= (e.cy + e.yr) * 24.0 - e.hei * 0.5) {
                this.trigger(e);
            }
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        for (e in this._team.members) {
            if ((e.cx + e.xr) * 24.0 >= this.r.x && (e.cx + e.xr) * 24.0 < this.r.x + this.r.w && (e.cy + e.yr) * 24.0 - e.hei * 0.5 >= this.r.y && this.r.y + this.r.h >= (e.cy + e.yr) * 24.0 - e.hei * 0.5) {
                this.trigger(e);
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.ExitToDeathTrigger.__eclids;
    }

    public override function getCLID(): Int {
        return en.inter.ExitToDeathTrigger.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        var out4: haxe.io.BytesBuffer;
        var b4: hl.Bytes;
        var pos4: Int;
        var out5: haxe.io.BytesBuffer;
        var b5: hl.Bytes;
        var pos5: Int;
        var out6: haxe.io.BytesBuffer;
        var bytesAlignBuffer: hl.Bytes;
        var bytesAlignBuffer2: hl.Bytes;
        var bytesAlignBuffer3: hl.Bytes;
        var bytesAlignBuffer4: hl.Bytes;
        super.serialize(__ctx);
        var var3: Int = (this.used ? 1 : 0);
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
            (@:privateAccess out2.__expand(0));
        }
        var b2: hl.Bytes = (@:privateAccess out2.b);
        var pos2: Int = (@:privateAccess out2.pos);
        @:privateAccess out2.pos = pos2 + 1;
        b2[pos2] = var3;
        var v: { var h: Float; var w: Float; var x: Float; var y: Float; } = this.r;
        if (v == null) {
            var out3: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                (@:privateAccess out3.__expand(0));
            }
            var b3: hl.Bytes = (@:privateAccess out3.b);
            var pos3: Int = (@:privateAccess out3.pos);
            @:privateAccess out3.pos = pos3 + 1;
            b3[pos3] = 0;
        } else {
            var fbits: Int = 0;
            var var30: Int = fbits + 1;
            if (fbits + 1 >= 0 && fbits + 1 < 128) {
                out4 = __ctx.out;
                if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
                    (@:privateAccess out4.__expand(0));
                }
                b4 = (@:privateAccess out4.b);
                pos4 = (@:privateAccess out4.pos);
                @:privateAccess out4.pos = pos4 + 1;
                b4[pos4] = var30;
            } else {
                out5 = __ctx.out;
                if ((@:privateAccess out5.pos) == (@:privateAccess out5.size)) {
                    (@:privateAccess out5.__expand(0));
                }
                b5 = (@:privateAccess out5.b);
                pos5 = (@:privateAccess out5.pos);
                @:privateAccess out5.pos = pos5 + 1;
                b5[pos5] = 128;
                out6 = __ctx.out;
                if ((@:privateAccess out6.size) < (@:privateAccess out6.pos) + 4) {
                    (@:privateAccess out6.__expand(0));
                }
                (@:privateAccess out6.b).setI32((@:privateAccess out6.pos), var30);
                @:privateAccess out6.pos += 4;
            }
            var vH: Float = v.h;
            var out7: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out7.size) < (@:privateAccess out7.pos) + 4) {
                (@:privateAccess out7.__expand(0));
            }
            if ((@:privateAccess out7.pos) & 3 == 0) {
                (@:privateAccess out7.b).setF32((@:privateAccess out7.pos), vH);
            } else {
                bytesAlignBuffer = (@:privateAccess haxe.io.Bytes.alignBuffer);
                bytesAlignBuffer.setF32(0, vH);
                ((@:privateAccess out7.b)).blit((@:privateAccess out7.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
            }
            @:privateAccess out7.pos += 4;
            var vW: Float = v.w;
            var out8: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out8.size) < (@:privateAccess out8.pos) + 4) {
                (@:privateAccess out8.__expand(0));
            }
            if ((@:privateAccess out8.pos) & 3 == 0) {
                (@:privateAccess out8.b).setF32((@:privateAccess out8.pos), vW);
            } else {
                bytesAlignBuffer2 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                bytesAlignBuffer2.setF32(0, vW);
                ((@:privateAccess out8.b)).blit((@:privateAccess out8.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
            }
            @:privateAccess out8.pos += 4;
            var vX: Float = v.x;
            var out9: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out9.size) < (@:privateAccess out9.pos) + 4) {
                (@:privateAccess out9.__expand(0));
            }
            if ((@:privateAccess out9.pos) & 3 == 0) {
                (@:privateAccess out9.b).setF32((@:privateAccess out9.pos), vX);
            } else {
                bytesAlignBuffer3 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                bytesAlignBuffer3.setF32(0, vX);
                ((@:privateAccess out9.b)).blit((@:privateAccess out9.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
            }
            @:privateAccess out9.pos += 4;
            var vY: Float = v.y;
            var out10: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out10.size) < (@:privateAccess out10.pos) + 4) {
                (@:privateAccess out10.__expand(0));
            }
            if ((@:privateAccess out10.pos) & 3 == 0) {
                (@:privateAccess out10.b).setF32((@:privateAccess out10.pos), vY);
            } else {
                bytesAlignBuffer4 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                bytesAlignBuffer4.setF32(0, vY);
                ((@:privateAccess out10.b)).blit((@:privateAccess out10.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
            }
            @:privateAccess out10.pos += 4;
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("used");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("r");
        var schemaFieldsTypes: Array<hxbit.PropTypeDesc> = cast schema.fieldsTypes;
        var var7: hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }> = new hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }>(4);
        var7[0] = cast { name: "h", opt: false, type: hxbit.PropTypeDesc.PFloat };
        var7[1] = cast { name: "w", opt: false, type: hxbit.PropTypeDesc.PFloat };
        var7[2] = cast { name: "x", opt: false, type: hxbit.PropTypeDesc.PFloat };
        var7[3] = cast { name: "y", opt: false, type: hxbit.PropTypeDesc.PFloat };
        schemaFieldsTypes.push(hxbit.PropTypeDesc.PObj(cast hl.types.ArrayObj.alloc(var7)));
        schema.isFinal = hxbit.Serializer.isClassFinal(en.inter.ExitToDeathTrigger.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        __ctx.inPos = inPos2 + 1;
        this.used = input2.get(inPos2) != 0;
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos3: Int = __ctx.inPos;
        var var19: Int = inPos3;
        __ctx.inPos = inPos3 + 1;
        var var21: Int = input3.get(inPos3);
        if (var21 == 128) {
            var21 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var fbits: Int = var21;
        if (var21 == 0) {
            this.r = null;
        } else {
            fbits--;
            var h: Float = __ctx.input.getFloat(__ctx.inPos);
            __ctx.inPos += 4;
            var w: Float = __ctx.input.getFloat(__ctx.inPos);
            __ctx.inPos += 4;
            var x: Float = __ctx.input.getFloat(__ctx.inPos);
            __ctx.inPos += 4;
            var y: Float = __ctx.input.getFloat(__ctx.inPos);
            __ctx.inPos += 4;
            this.r = { h: h, w: w, x: x, y: y };
        }
    }
}
