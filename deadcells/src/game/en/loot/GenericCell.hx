// This file has been completely decompiled.
package en.loot;

import level.LevelMap;
import libs.Cooldown;
import libs.Cooldown.CdInst;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;
import ui.UpgradeCell;

class GenericCell extends en.Loot {
    public static var __eclids: Array<Int> = [58390, 35645, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.loot.GenericCell);

    public var stuckToHead: Bool;
    public var scale: Float;
    public var cell: UpgradeCell;
    public var smokeColor: Int;
    public var hasLight: Bool;
    public var disableStats: Bool;
    public var value: Int;
    public var colorOverride: Null<Int>;

    public function new(lvl: pr.Level, x: Int, y: Int, hasLight: Bool = true, scale: Float = 1.0, colorOverride: Null<Int>) {
        var var23: LevelMap;
        this.scale = 1.0;
        this.stuckToHead = false;
        super(lvl, x, y);
        if (hasLight && (pr.Level.inlineL41(this._level.entitiesByClass, 58390) : Array<Dynamic>).length > 3) {
            hasLight = false;
        }
        this.colorOverride = colorOverride;
        this.sprScaleY = scale;
        this.sprScaleX = scale;
        this.hasLight = hasLight;
        this.hei = 24.0;
        this.radius = this.hei * 0.6;
        this.lifeTimer = -1.0;
        this.magnetDist = cast 7;
        if (this.spr != null) {
            var sprPivot: SpritePivot = this.spr.pivot;
            sprPivot.centerFactorX = 0.5;
            sprPivot.centerFactorY = 1.0;
            sprPivot.usingFactor = true;
            sprPivot.isUndefined = false;
        }
        this.floating = false;
        this.activationPriority = 10.0;
        this.magnetMaxDurationS = 1.0;
        this.gravity = 0.065 * (0.8 + Math.random() * 0.3999999999999999);
        super.lockFor(0.7);
        this.disableStats = false;
        this.value = 1;
        if (this._level == null) {
            var23 = null;
        } else {
            var23 = this._level.map;
        }
        var cx2: Int = this.cx;
        var cy2: Int = this.cy;
        if (cx2 < 0 || cx2 >= var23.wid || cy2 < 0 || cy2 >= var23.hei || var23.collisions[cx2 + cy2 * var23.wid] & 1 != 0) {
            var th: tool.TargetHelper = new tool.TargetHelper(pr.Level.inlineL41(this._level.entitiesByClass, 60929));
            th.init(this);
            th.closestTo(th.owner, 100.0, 1.0);
            if (th.hasRemaining()) {
                super.startMagnet((cast th.getBest() : en.Hero));
            }
        }
    }

    public static function create(lvl: pr.Level, x: Int, y: Int, hasLight: Bool = true, scale: Float = 1.0, colorOverride: Null<Int>): en.loot.GenericCell {
        var e: en.loot.GenericCell = new en.loot.GenericCell(lvl, x, y, hasLight, scale, colorOverride);
        e.init();
        return e;
    }

    public override function initGfx(): Void {
        var var75: Float;
        var var25: Float;
        var var114: Int;
        var var115: Int;
        var var116: Int;
        var var131: Float;
        var var132: Float;
        var var133: Float;
        super.initGfx();
        super.set_easeSpritePos(true);
        super.initSprite(Assets.gameElements, "empty", 0.5, cast 1, Const.DP_ROOM_FRONT, null, null, null);
        this.cell = new UpgradeCell(this._level.game, null, (this.sprScaleX + this.sprScaleY) * 0.5, this.colorOverride);
        var cellOutColor: Int = this.cell.outColor;
        var var70: Float = (cellOutColor >> 16 & 255) / 255.0;
        var var72: Float = (cellOutColor >> 8 & 255) / 255.0;
        var var74: Float = (cellOutColor & 255) / 255.0;
        if (var72 >= var70 && var74 >= var70) {
            var75 = var70;
        } else {
            if (var74 >= var72) {
                var75 = var72;
            } else {
                var75 = var74;
            }
        }
        if (var70 >= var72 && var70 >= var74) {
            var25 = var70;
        } else {
            if (var72 >= var74) {
                var25 = var72;
            } else {
                var25 = var74;
            }
        }
        var var26: Float = var25 - var75;
        var var27: Float = 0.0;
        var var28: Float = 0.0;
        if (var26 != 0.0) {
            var28 = var26 / var25;
            var var81: Float = ((var25 - var70) / 6.0 + var26 / 2.0) / var26;
            var var87: Float = ((var25 - var72) / 6.0 + var26 / 2.0) / var26;
            var var93: Float = ((var25 - var74) / 6.0 + var26 / 2.0) / var26;
            if (var70 == var25) {
                var27 = var93 - var87;
            } else {
                if (var72 == var25) {
                    var27 = 0.3333333333333333 + var81 - var93;
                } else {
                    if (var74 == var25) {
                        var27 = 0.6666666666666666 + var87 - var81;
                    }
                }
            }
            if (var27 < 0.0) {
                var27 += 1.0;
            }
            if (var27 > 1.0) {
                var27 -= 1.0;
            }
        }
        if (var28 == 0.0) {
            var var37: Int = Math.round(0.08 * 255.0);
            var114 = var37;
            var115 = var37;
            var116 = var37;
        } else {
            var var118: Float = var27 * 6.0;
            var var119: Int = Math.floor(var27 * 6.0);
            var var121: Float = 0.08 * (1.0 - var28);
            var var123: Float = 0.08 * (1.0 - var28 * (var118 - var119));
            var var129: Float = 0.08 * (1.0 - var28 * (1.0 - (var118 - var119)));
            if (var119 != 0 && var119 != 6) {
                switch (var119) {
                    case 1:
                        var131 = var123;
                        var132 = 0.08;
                        var133 = var121;
                    case 2:
                        var131 = var121;
                        var132 = 0.08;
                        var133 = var129;
                    case 3:
                        var131 = var121;
                        var132 = var123;
                        var133 = 0.08;
                    case 4:
                        var131 = var129;
                        var132 = var121;
                        var133 = 0.08;
                    default:
                        var131 = 0.08;
                        var132 = var121;
                        var133 = var123;
                }
            } else {
                var131 = 0.08;
                var132 = var129;
                var133 = var121;
            }
            var116 = Math.round(var131 * 255.0);
            var115 = Math.round(var132 * 255.0);
            var114 = Math.round(var133 * 255.0);
        }
        this.smokeColor = var116 << 16 | var115 << 8 | var114;
        this._level.scroller.addChildAt(this.cell, Const.DP_ROOM_FRONT);
        if (this.hasLight) {
            var l: tool.EntityLight = super.createConfLight("Cell");
            var cellOutColor2: Int = this.cell.outColor;
            l.invalidateDebug = true;
            l.l.setColor(cellOutColor2);
        }
    }

    public override function dispose(): Void {
        super.dispose();
        var cell2: UpgradeCell = this.cell;
        if (cell2 != null && cell2.parent != null) {
            cell2.parent.removeChild(cell2);
        }
    }

    public override function onFatalFallStart(delay: Float = 1.0): Void {
    }

    public override function onFatalFallDamage(): Void {
    }

    public override function pickUp(h: en.Hero): Void {
        var var48: Null<Int>;
        var var82: CdInst;
        super.pickUp(h);
        h.addCells(this.value, this.disableStats);
        (cast this.magnetedTo : en.Hero).setHeadMode(tool.HeadMode.Electric(this.cell.coreColor, this.cell.outColor), 0.5, null);
        var fx2: Fx = this._level.fx;
        var cellOutColor: Int = this.cell.outColor;
        var length2: Int = (pr.Level.inlineL41(this._level.entitiesByClass, 58390) : Array<Dynamic>).length;
        if (length2 >= 4) {
            var48 = 7;
        } else {
            var48 = 50;
        }
        fx2.pickUpUpgrade(h, cellOutColor, var48);
        super.destroy();
        if (!this._level.cd.fastCheck.exists(130023424)) {
            var cd2: Cooldown = this._level.cd;
            var var61: Float = Math.ffloor(0.1 * this._level.cd.baseFps * 1000.0) / 1000.0;
            var var25: CdInst = cd2._getCdObject(130023424);
            if (var25 == null || var61 >= var25.frames || !false) {
                if (var61 <= 0.0) {
                    if (var25 != null) {
                        cd2.cdList.remove(var25);
                        var25.frames = 0.0;
                        var25.cb = null;
                        cd2.fastCheck.remove(var25.k);
                    }
                } else {
                    cd2.fastCheck.set(130023424, true);
                    if (var25 != null) {
                        var25.frames = var61;
                    } else {
                        cd2.cdList.push(new CdInst(130023424, var61));
                    }
                }
                if (null != null) {
                    if (var61 <= 0.0) {
                        (null : () -> Dynamic)();
                    } else {
                        var82 = cd2._getCdObject(130023424);
                        if (var82 == null) {
                            throw 'cannot bind onComplete(${130023424}): cooldown ${130023424} isn\'t running';
                        }
                        var82.cb = null;
                    }
                }
            }
            Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/inter/absorb.wav", hxd.res.Sound) : hxd.res.Sound), null);
        }
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        super.onActivate(by, lp);
        super.startMagnet(by);
    }

    public override function updateMagnet(pow_: Float): Void {
        var cell2: UpgradeCell;
        var headX: Float = (cast this.magnetedTo : en.Hero).get_headX();
        var magnetedTo2: en.Hero = (cast this.magnetedTo : en.Hero);
        var tx: Float = headX + (magnetedTo2.dx + magnetedTo2.bdx) * 24.0 * 2.0;
        var headY: Float = (cast this.magnetedTo : en.Hero).get_headY();
        var magnetedTo3: en.Hero = (cast this.magnetedTo : en.Hero);
        var ty: Float = headY + (magnetedTo3.dy + magnetedTo3.bdy) * 24.0 * 2.0;
        if (!this.stuckToHead) {
            this.frict = 0.92 - 0.6 * pow_;
            var a: Float = Math.atan2(ty - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), tx - (this.cx + this.xr) * 24.0);
            var s: Float = 0.1 + 0.4 * pow_;
            this.dx += Math.cos(a) * s;
            this.dy += Math.sin(a) * s;
            this.scale *= 0.98;
            var var80: Float = (this.cx + this.xr) * 24.0;
            var var88: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
            if (Math.sqrt((var80 - tx) * (var80 - tx) + (var88 - ty) * (var88 - ty)) <= 4.0) {
                this.cell.setBlendMode(h2d.BlendMode.Add);
                cell2 = this.cell;
                cell2.alpha *= 0.5;
                this.stuckToHead = true;
            }
        } else {
            this.dx = this.dy = 0.0;
            super.setPosPixel(this.spr.x + (tx - this.spr.x) * 0.4, this.spr.y + (ty + this.hei * this.scale * 0.5 - this.spr.y) * 0.4);
            this.scale *= 0.92;
            (cast this.magnetedTo : en.Hero).setHeadMode(tool.HeadMode.Fire(this.cell.outColor, this.cell.outColor), 0.3, null);
            if (this.scale <= 0.5) {
                this.pickUp((cast this.magnetedTo : en.Hero));
            }
        }
    }

    public override function postUpdate(): Void {
        var var16: Bool;
        var cdInst: tool.Cooldown.CdInst;
        super.postUpdate();
        if (!this.magneting) {
            var spr2: HSprite = this.spr;
            var var33: Float = spr2.x + Math.cos(this.__uid + pr.Game.ME.ftime * 0.01) * 2.0;
            spr2.posChanged = true;
            spr2.x = var33;
            var spr3: HSprite = this.spr;
            var var49: Float = spr3.y - (3.0 + Math.sin(this.__uid + pr.Game.ME.ftime * 0.04) * 3.0);
            spr3.posChanged = true;
            spr3.y = var49;
        }
        var cell2: UpgradeCell = this.cell;
        cell2.posChanged = true;
        cell2.x = this.spr.x;
        var cell3: UpgradeCell = this.cell;
        cell3.posChanged = true;
        cell3.y = this.spr.y - this.hei * 0.5;
        var cd2: tool.Cooldown = this.cd;
        var var64: Float = 0.06 * this.cd.baseFps;
        if (cd2.fastCheck.exists(417333248)) {
            var16 = true;
        } else {
            var var71: Float = Math.ffloor(var64 * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(417333248);
            if (get2 == null || var71 >= get2.frames || !false) {
                if (var71 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var71;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(417333248, var71);
                        cd2.fastCheck.set(417333248, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            var16 = false;
        }
        if (!var16) {
            var var89: Float = this.dx + this.bdx;
            var var92: Float = this.dy + this.bdy;
            this._level.fx.cell(this.cell.x, this.cell.y, (var89 < 0.0 ? -var89 : var89) + (var92 < 0.0 ? -var92 : var92), this.smokeColor, (pr.Level.inlineL41(this._level.entitiesByClass, 58390) : Array<Dynamic>).length >= 4);
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.loot.GenericCell.__eclids;
    }

    public override function getCLID(): Int {
        return en.loot.GenericCell.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        var out11: haxe.io.BytesBuffer;
        var b9: hl.Bytes;
        var pos9: Int;
        var out12: haxe.io.BytesBuffer;
        var b10: hl.Bytes;
        var pos10: Int;
        var out13: haxe.io.BytesBuffer;
        super.serialize(__ctx);
        var var3: Int = (this.stuckToHead ? 1 : 0);
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
            (@:privateAccess out2.__expand(0));
        }
        var b2: hl.Bytes = (@:privateAccess out2.b);
        var pos2: Int = (@:privateAccess out2.pos);
        @:privateAccess out2.pos = pos2 + 1;
        b2[pos2] = var3;
        var scale2: Float = this.scale;
        var out3: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out3.size) < (@:privateAccess out3.pos) + 4) {
            (@:privateAccess out3.__expand(0));
        }
        if ((@:privateAccess out3.pos) & 3 == 0) {
            (@:privateAccess out3.b).setF32((@:privateAccess out3.pos), scale2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, scale2);
            ((@:privateAccess out3.b)).blit((@:privateAccess out3.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out3.pos += 4;
        var var44: Int = (this.hasLight ? 1 : 0);
        var out4: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
            (@:privateAccess out4.__expand(0));
        }
        var b3: hl.Bytes = (@:privateAccess out4.b);
        var pos3: Int = (@:privateAccess out4.pos);
        @:privateAccess out4.pos = pos3 + 1;
        b3[pos3] = var44;
        var var54: Int = (this.disableStats ? 1 : 0);
        var out5: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out5.pos) == (@:privateAccess out5.size)) {
            (@:privateAccess out5.__expand(0));
        }
        var b4: hl.Bytes = (@:privateAccess out5.b);
        var pos4: Int = (@:privateAccess out5.pos);
        @:privateAccess out5.pos = pos4 + 1;
        b4[pos4] = var54;
        var value2: Int = this.value;
        if (value2 >= 0 && value2 < 128) {
            var out6: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
                (@:privateAccess out6.__expand(0));
            }
            var b5: hl.Bytes = (@:privateAccess out6.b);
            var pos5: Int = (@:privateAccess out6.pos);
            @:privateAccess out6.pos = pos5 + 1;
            b5[pos5] = value2;
        } else {
            var out7: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out7.pos) == (@:privateAccess out7.size)) {
                (@:privateAccess out7.__expand(0));
            }
            var b6: hl.Bytes = (@:privateAccess out7.b);
            var pos6: Int = (@:privateAccess out7.pos);
            @:privateAccess out7.pos = pos6 + 1;
            b6[pos6] = 128;
            var out8: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out8.size) < (@:privateAccess out8.pos) + 4) {
                (@:privateAccess out8.__expand(0));
            }
            (@:privateAccess out8.b).setI32((@:privateAccess out8.pos), value2);
            @:privateAccess out8.pos += 4;
        }
        if (this.colorOverride == null) {
            var out9: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out9.pos) == (@:privateAccess out9.size)) {
                (@:privateAccess out9.__expand(0));
            }
            var b7: hl.Bytes = (@:privateAccess out9.b);
            var pos7: Int = (@:privateAccess out9.pos);
            @:privateAccess out9.pos = pos7 + 1;
            b7[pos7] = 0;
        } else {
            var out10: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out10.pos) == (@:privateAccess out10.size)) {
                (@:privateAccess out10.__expand(0));
            }
            var b8: hl.Bytes = (@:privateAccess out10.b);
            var pos8: Int = (@:privateAccess out10.pos);
            @:privateAccess out10.pos = pos8 + 1;
            b8[pos8] = 1;
            var colorOverride2: Int = cast(this.colorOverride, Int);
            if (colorOverride2 >= 0 && colorOverride2 < 128) {
                out11 = __ctx.out;
                if ((@:privateAccess out11.pos) == (@:privateAccess out11.size)) {
                    (@:privateAccess out11.__expand(0));
                }
                b9 = (@:privateAccess out11.b);
                pos9 = (@:privateAccess out11.pos);
                @:privateAccess out11.pos = pos9 + 1;
                b9[pos9] = colorOverride2;
            } else {
                out12 = __ctx.out;
                if ((@:privateAccess out12.pos) == (@:privateAccess out12.size)) {
                    (@:privateAccess out12.__expand(0));
                }
                b10 = (@:privateAccess out12.b);
                pos10 = (@:privateAccess out12.pos);
                @:privateAccess out12.pos = pos10 + 1;
                b10[pos10] = 128;
                out13 = __ctx.out;
                if ((@:privateAccess out13.size) < (@:privateAccess out13.pos) + 4) {
                    (@:privateAccess out13.__expand(0));
                }
                (@:privateAccess out13.b).setI32((@:privateAccess out13.pos), colorOverride2);
                @:privateAccess out13.pos += 4;
            }
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("stuckToHead");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("scale");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("hasLight");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("disableStats");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("value");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("colorOverride");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PInt : Dynamic)));
        schema.isFinal = hxbit.Serializer.isClassFinal(en.loot.GenericCell.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.stuckToHead = false;
        this.scale = 1.0;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        __ctx.inPos = inPos2 + 1;
        this.stuckToHead = input2.get(inPos2) != 0;
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.scale = float;
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos3: Int = __ctx.inPos;
        __ctx.inPos = inPos3 + 1;
        this.hasLight = input3.get(inPos3) != 0;
        var input4: haxe.io.Bytes = __ctx.input;
        var inPos4: Int = __ctx.inPos;
        __ctx.inPos = inPos4 + 1;
        this.disableStats = input4.get(inPos4) != 0;
        var input5: haxe.io.Bytes = __ctx.input;
        var inPos5: Int = __ctx.inPos;
        var var35: Int = inPos5;
        __ctx.inPos = inPos5 + 1;
        var var37: Int = input5.get(inPos5);
        if (var37 == 128) {
            var37 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.value = var37;
        var input6: haxe.io.Bytes = __ctx.input;
        var inPos6: Int = __ctx.inPos;
        var var46: Int = inPos6;
        __ctx.inPos = inPos6 + 1;
        var get2: Int = input6.get(inPos6);
        if (get2 == 0) {
            this.colorOverride = null;
        } else {
            var input7: haxe.io.Bytes = __ctx.input;
            var inPos7: Int = __ctx.inPos;
            var var52: Int = inPos7;
            __ctx.inPos = inPos7 + 1;
            var var54: Int = input7.get(inPos7);
            if (var54 == 128) {
                var54 = __ctx.input.getInt32(__ctx.inPos);
                __ctx.inPos += 4;
            }
            this.colorOverride = var54;
        }
    }
}
