// This file has been completely decompiled.
package level;

import level.MerchantType;
import level.Room;
import level.RoomLinkType;
import level.RoomNode;

class RoomRect {
    public var room: RoomNode;
    public var x: Int;
    public var y: Int;
    public var wid: Int;
    public var hei: Int;
    public var canOverlap: Bool;

    public function new(room: RoomNode, x: Int, y: Int, wid: Int, hei: Int, canOverlap: Bool = false) {
        this.room = room;
        this.x = x;
        this.y = y;
        this.wid = wid;
        this.hei = hei;
        this.canOverlap = canOverlap;
    }

    public function checkFit(placed: haxe.ds.List<RoomRect>, dx: Int, dy: Int): Bool {
        var ret: Bool = true;
        var var5 = (@:privateAccess placed.h);
        while (var5 != null) {
            var item2: Dynamic = var5.item;
            var p: RoomRect = var5.item;
            var next2 = var5.next;
            var5 = var5.next;
            if (this.canOverlap && p.canOverlap) {
                continue;
            }
            var fit: Bool;
            fit = this.x + dx >= p.x + p.wid - 1 || this.y + dy >= p.y + p.hei - 1 || p.x >= this.x + dx + this.wid - 1 || p.y >= this.y + dy + this.hei - 1;
            if (!fit) {
                ret = false;
                break;
            }
        }
        return ret;
    }
}

class RoomLink implements hxbit.Serializable {
    public static var __clid: Int = hxbit.Serializer.registerClass(RoomLink);

    public var cx: Int;
    public var cy: Int;
    public var type: RoomLinkType;
    public var dir: Direction;
    public var peer: Room;
    public var __uid: Int;

    public function new(cx: Int, cy: Int, type: RoomLinkType, peer: Room, dir: Direction) {
        var var10: Int = hxbit.Serializer.SEQ << 24;
        var var13: Int = hxbit.Serializer.UID + 1;
        hxbit.Serializer.UID = var13;
        this.__uid = var10 | var13;
        this.cx = cx;
        this.cy = cy;
        this.type = type;
        this.peer = peer;
        this.dir = dir;
    }

    public function getCLID(): Int {
        return RoomLink.__clid;
    }

    public function serialize(__ctx: hxbit.Serializer): Void {
        var cx2: Int = this.cx;
        if (cx2 >= 0 && cx2 < 128) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = cx2;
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
            (@:privateAccess out4.b).setI32((@:privateAccess out4.pos), cx2);
            @:privateAccess out4.pos += 4;
        }
        var cy2: Int = this.cy;
        if (cy2 >= 0 && cy2 < 128) {
            var out5: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out5.pos) == (@:privateAccess out5.size)) {
                (@:privateAccess out5.__expand(0));
            }
            var b4: hl.Bytes = (@:privateAccess out5.b);
            var pos4: Int = (@:privateAccess out5.pos);
            @:privateAccess out5.pos = pos4 + 1;
            b4[pos4] = cy2;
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
            (@:privateAccess out7.b).setI32((@:privateAccess out7.pos), cy2);
            @:privateAccess out7.pos += 4;
        }
        hxbit.enumSer.Macros.Level_RoomLinkType.doSerialize(__ctx, this.type);
        hxbit.enumSer.Macros.Direction.doSerialize(__ctx, this.dir);
        __ctx.addKnownRef(this.peer);
    }

    public function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = new hxbit.Schema();
        schema.fieldsNames.push("cx");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("cy");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("type");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PEnum("level.RoomLinkType"));
        schema.fieldsNames.push("dir");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PEnum("Direction"));
        schema.fieldsNames.push("peer");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("level.Room"));
        schema.isFinal = hxbit.Serializer.isClassFinal(RoomLink.__clid);
        return schema;
    }

    public function unserializeInit(): Void {
    }

    public function unserialize(__ctx: hxbit.Serializer): Void {
        var var15: Int = __ctx.input.get(__ctx.inPos++);
        if (var15 == 128) {
            var15 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.cx = var15;
        var var26: Int = __ctx.input.get(__ctx.inPos++);
        if (var26 == 128) {
            var26 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.cy = var26;
        var __e: RoomLinkType = hxbit.enumSer.Macros.Level_RoomLinkType.doUnserialize(__ctx);
        this.type = __e;
        var __e1: Direction = hxbit.enumSer.Macros.Direction.doUnserialize(__ctx);
        this.dir = __e1;
        this.peer = (cast __ctx.getRef(Room, Room.__clid) : Room);
    }
}

class Mob implements hxbit.Serializable {
    public static var __clid: Int = hxbit.Serializer.registerClass(Mob);

    public var cx: Int;
    public var cy: Int;
    public var kind: String;
    public var dir: Null<Int>;
    public var dmgTier: Int;
    public var lifeTier: Int;
    public var elite: Bool;
    public var disableEliteSkill: Bool;
    public var boss: Bool;
    public var loots: Array<LootType>;
    public var inShrine: Bool;
    public var inEgg: Bool;
    public var inStone: Bool;
    public var outOfStoneInstantly: Bool;
    public var carriedInfection: Int;
    public var flawlessLoots: Array<LootType>;
    public var __uid: Int;

    public function new(kind: String, cx: Int, cy: Int, dmgTier: Int, lifeTier: Int, elite: Null<Bool> = false) {
        var var15: Int = hxbit.Serializer.SEQ << 24;
        var var18: Int = hxbit.Serializer.UID + 1;
        hxbit.Serializer.UID = var18;
        this.__uid = var15 | var18;
        this.kind = kind;
        this.cx = cx;
        this.cy = cy;
        this.dmgTier = dmgTier;
        this.lifeTier = lifeTier;
        this.elite = cast(elite, Bool);
        this.boss = false;
        this.inShrine = false;
        this.inStone = false;
        this.inEgg = false;
        this.disableEliteSkill = false;
        this.carriedInfection = 0;
        this.outOfStoneInstantly = false;
        this.loots = ([] : Array<LootType>);
        this.flawlessLoots = ([] : Array<LootType>);
    }

    public function toString(): String {
        return '${this.kind}@${this.cx},${this.cy}(elite=${Std.string(this.elite)})';
    }

    public function getCLID(): Int {
        return Mob.__clid;
    }

    public function serialize(__ctx: hxbit.Serializer): Void {
        var cx2: Int = this.cx;
        if (cx2 >= 0 && cx2 < 128) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = cx2;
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
            (@:privateAccess out4.b).setI32((@:privateAccess out4.pos), cx2);
            @:privateAccess out4.pos += 4;
        }
        var cy2: Int = this.cy;
        if (cy2 >= 0 && cy2 < 128) {
            var out5: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out5.pos) == (@:privateAccess out5.size)) {
                (@:privateAccess out5.__expand(0));
            }
            var b4: hl.Bytes = (@:privateAccess out5.b);
            var pos4: Int = (@:privateAccess out5.pos);
            @:privateAccess out5.pos = pos4 + 1;
            b4[pos4] = cy2;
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
            (@:privateAccess out7.b).setI32((@:privateAccess out7.pos), cy2);
            @:privateAccess out7.pos += 4;
        }
        var kind2: String = this.kind;
        if (kind2 == null) {
            var out8: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out8.pos) == (@:privateAccess out8.size)) {
                (@:privateAccess out8.__expand(0));
            }
            var b6: hl.Bytes = (@:privateAccess out8.b);
            var pos6: Int = (@:privateAccess out8.pos);
            @:privateAccess out8.pos = pos6 + 1;
            b6[pos6] = 0;
        } else {
            var ofString2: haxe.io.Bytes = haxe.io.Bytes.ofString(kind2, null);
            var var85: Int = ofString2.length + 1;
            if (var85 >= 0 && var85 < 128) {
                var out9: haxe.io.BytesBuffer;
                out9 = __ctx.out;
                if ((@:privateAccess out9.pos) == (@:privateAccess out9.size)) {
                    (@:privateAccess out9.__expand(0));
                }
                var b7: hl.Bytes;
                b7 = (@:privateAccess out9.b);
                var pos7: Int;
                pos7 = (@:privateAccess out9.pos);
                @:privateAccess out9.pos = pos7 + 1;
                b7[pos7] = var85;
            } else {
                var out10: haxe.io.BytesBuffer;
                out10 = __ctx.out;
                if ((@:privateAccess out10.pos) == (@:privateAccess out10.size)) {
                    (@:privateAccess out10.__expand(0));
                }
                var b8: hl.Bytes;
                b8 = (@:privateAccess out10.b);
                var pos8: Int;
                pos8 = (@:privateAccess out10.pos);
                @:privateAccess out10.pos = pos8 + 1;
                b8[pos8] = 128;
                var out11: haxe.io.BytesBuffer;
                out11 = __ctx.out;
                if ((@:privateAccess out11.size) < (@:privateAccess out11.pos) + 4) {
                    (@:privateAccess out11.__expand(0));
                }
                (@:privateAccess out11.b).setI32((@:privateAccess out11.pos), var85);
                @:privateAccess out11.pos += 4;
            }
            (@:privateAccess __ctx.out.__add((@:privateAccess ofString2.b), 0, ofString2.length));
        }
        if (this.dir == null) {
            var out12: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out12.pos) == (@:privateAccess out12.size)) {
                (@:privateAccess out12.__expand(0));
            }
            var b9: hl.Bytes = (@:privateAccess out12.b);
            var pos9: Int = (@:privateAccess out12.pos);
            @:privateAccess out12.pos = pos9 + 1;
            b9[pos9] = 0;
        } else {
            var out13: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out13.pos) == (@:privateAccess out13.size)) {
                (@:privateAccess out13.__expand(0));
            }
            var b10: hl.Bytes = (@:privateAccess out13.b);
            var pos10: Int = (@:privateAccess out13.pos);
            @:privateAccess out13.pos = pos10 + 1;
            b10[pos10] = 1;
            var dir2: Int = cast(this.dir, Int);
            if (dir2 >= 0 && dir2 < 128) {
                var out14: haxe.io.BytesBuffer;
                out14 = __ctx.out;
                if ((@:privateAccess out14.pos) == (@:privateAccess out14.size)) {
                    (@:privateAccess out14.__expand(0));
                }
                var b11: hl.Bytes;
                b11 = (@:privateAccess out14.b);
                var pos11: Int;
                pos11 = (@:privateAccess out14.pos);
                @:privateAccess out14.pos = pos11 + 1;
                b11[pos11] = dir2;
            } else {
                var out15: haxe.io.BytesBuffer;
                out15 = __ctx.out;
                if ((@:privateAccess out15.pos) == (@:privateAccess out15.size)) {
                    (@:privateAccess out15.__expand(0));
                }
                var b12: hl.Bytes;
                b12 = (@:privateAccess out15.b);
                var pos12: Int;
                pos12 = (@:privateAccess out15.pos);
                @:privateAccess out15.pos = pos12 + 1;
                b12[pos12] = 128;
                var out16: haxe.io.BytesBuffer;
                out16 = __ctx.out;
                if ((@:privateAccess out16.size) < (@:privateAccess out16.pos) + 4) {
                    (@:privateAccess out16.__expand(0));
                }
                (@:privateAccess out16.b).setI32((@:privateAccess out16.pos), dir2);
                @:privateAccess out16.pos += 4;
            }
        }
        var dmgTier2: Int = this.dmgTier;
        if (dmgTier2 >= 0 && dmgTier2 < 128) {
            var out17: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out17.pos) == (@:privateAccess out17.size)) {
                (@:privateAccess out17.__expand(0));
            }
            var b13: hl.Bytes = (@:privateAccess out17.b);
            var pos13: Int = (@:privateAccess out17.pos);
            @:privateAccess out17.pos = pos13 + 1;
            b13[pos13] = dmgTier2;
        } else {
            var out18: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out18.pos) == (@:privateAccess out18.size)) {
                (@:privateAccess out18.__expand(0));
            }
            var b14: hl.Bytes = (@:privateAccess out18.b);
            var pos14: Int = (@:privateAccess out18.pos);
            @:privateAccess out18.pos = pos14 + 1;
            b14[pos14] = 128;
            var out19: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out19.size) < (@:privateAccess out19.pos) + 4) {
                (@:privateAccess out19.__expand(0));
            }
            (@:privateAccess out19.b).setI32((@:privateAccess out19.pos), dmgTier2);
            @:privateAccess out19.pos += 4;
        }
        var lifeTier2: Int = this.lifeTier;
        if (lifeTier2 >= 0 && lifeTier2 < 128) {
            var out20: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out20.pos) == (@:privateAccess out20.size)) {
                (@:privateAccess out20.__expand(0));
            }
            var b15: hl.Bytes = (@:privateAccess out20.b);
            var pos15: Int = (@:privateAccess out20.pos);
            @:privateAccess out20.pos = pos15 + 1;
            b15[pos15] = lifeTier2;
        } else {
            var out21: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out21.pos) == (@:privateAccess out21.size)) {
                (@:privateAccess out21.__expand(0));
            }
            var b16: hl.Bytes = (@:privateAccess out21.b);
            var pos16: Int = (@:privateAccess out21.pos);
            @:privateAccess out21.pos = pos16 + 1;
            b16[pos16] = 128;
            var out22: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out22.size) < (@:privateAccess out22.pos) + 4) {
                (@:privateAccess out22.__expand(0));
            }
            (@:privateAccess out22.b).setI32((@:privateAccess out22.pos), lifeTier2);
            @:privateAccess out22.pos += 4;
        }
        var var232: Int = (this.elite ? 1 : 0);
        var out23: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out23.pos) == (@:privateAccess out23.size)) {
            (@:privateAccess out23.__expand(0));
        }
        var b17: hl.Bytes = (@:privateAccess out23.b);
        var pos17: Int = (@:privateAccess out23.pos);
        @:privateAccess out23.pos = pos17 + 1;
        b17[pos17] = var232;
        var var242: Int = (this.disableEliteSkill ? 1 : 0);
        var out24: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out24.pos) == (@:privateAccess out24.size)) {
            (@:privateAccess out24.__expand(0));
        }
        var b18: hl.Bytes = (@:privateAccess out24.b);
        var pos18: Int = (@:privateAccess out24.pos);
        @:privateAccess out24.pos = pos18 + 1;
        b18[pos18] = var242;
        var var252: Int = (this.boss ? 1 : 0);
        var out25: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out25.pos) == (@:privateAccess out25.size)) {
            (@:privateAccess out25.__expand(0));
        }
        var b19: hl.Bytes = (@:privateAccess out25.b);
        var pos19: Int = (@:privateAccess out25.pos);
        @:privateAccess out25.pos = pos19 + 1;
        b19[pos19] = var252;
        var loots2: Array<LootType> = cast this.loots;
        if (loots2 == null) {
            var out26: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out26.pos) == (@:privateAccess out26.size)) {
                (@:privateAccess out26.__expand(0));
            }
            var b20: hl.Bytes = (@:privateAccess out26.b);
            var pos20: Int = (@:privateAccess out26.pos);
            @:privateAccess out26.pos = pos20 + 1;
            b20[pos20] = 0;
        } else {
            var var272: Int = loots2.length + 1;
            if (var272 >= 0 && var272 < 128) {
                var out27: haxe.io.BytesBuffer;
                out27 = __ctx.out;
                if ((@:privateAccess out27.pos) == (@:privateAccess out27.size)) {
                    (@:privateAccess out27.__expand(0));
                }
                var b21: hl.Bytes;
                b21 = (@:privateAccess out27.b);
                var pos21: Int;
                pos21 = (@:privateAccess out27.pos);
                @:privateAccess out27.pos = pos21 + 1;
                b21[pos21] = var272;
            } else {
                var out28: haxe.io.BytesBuffer;
                out28 = __ctx.out;
                if ((@:privateAccess out28.pos) == (@:privateAccess out28.size)) {
                    (@:privateAccess out28.__expand(0));
                }
                var b22: hl.Bytes;
                b22 = (@:privateAccess out28.b);
                var pos22: Int;
                pos22 = (@:privateAccess out28.pos);
                @:privateAccess out28.pos = pos22 + 1;
                b22[pos22] = 128;
                var out29: haxe.io.BytesBuffer;
                out29 = __ctx.out;
                if ((@:privateAccess out29.size) < (@:privateAccess out29.pos) + 4) {
                    (@:privateAccess out29.__expand(0));
                }
                (@:privateAccess out29.b).setI32((@:privateAccess out29.pos), var272);
                @:privateAccess out29.pos += 4;
            }
            for (var15 in loots2) {
                hxbit.enumSer.Macros.LootType.doSerialize(__ctx, var15);
            }
        }
        var var307: Int = (this.inShrine ? 1 : 0);
        var out30: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out30.pos) == (@:privateAccess out30.size)) {
            (@:privateAccess out30.__expand(0));
        }
        var b23: hl.Bytes = (@:privateAccess out30.b);
        var pos23: Int = (@:privateAccess out30.pos);
        @:privateAccess out30.pos = pos23 + 1;
        b23[pos23] = var307;
        var var317: Int = (this.inEgg ? 1 : 0);
        var out31: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out31.pos) == (@:privateAccess out31.size)) {
            (@:privateAccess out31.__expand(0));
        }
        var b24: hl.Bytes = (@:privateAccess out31.b);
        var pos24: Int = (@:privateAccess out31.pos);
        @:privateAccess out31.pos = pos24 + 1;
        b24[pos24] = var317;
        var var327: Int = (this.inStone ? 1 : 0);
        var out32: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out32.pos) == (@:privateAccess out32.size)) {
            (@:privateAccess out32.__expand(0));
        }
        var b25: hl.Bytes = (@:privateAccess out32.b);
        var pos25: Int = (@:privateAccess out32.pos);
        @:privateAccess out32.pos = pos25 + 1;
        b25[pos25] = var327;
        var var337: Int = (this.outOfStoneInstantly ? 1 : 0);
        var out33: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out33.pos) == (@:privateAccess out33.size)) {
            (@:privateAccess out33.__expand(0));
        }
        var b26: hl.Bytes = (@:privateAccess out33.b);
        var pos26: Int = (@:privateAccess out33.pos);
        @:privateAccess out33.pos = pos26 + 1;
        b26[pos26] = var337;
        var carriedInfection2: Int = this.carriedInfection;
        if (carriedInfection2 >= 0 && carriedInfection2 < 128) {
            var out34: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out34.pos) == (@:privateAccess out34.size)) {
                (@:privateAccess out34.__expand(0));
            }
            var b27: hl.Bytes = (@:privateAccess out34.b);
            var pos27: Int = (@:privateAccess out34.pos);
            @:privateAccess out34.pos = pos27 + 1;
            b27[pos27] = carriedInfection2;
        } else {
            var out35: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out35.pos) == (@:privateAccess out35.size)) {
                (@:privateAccess out35.__expand(0));
            }
            var b28: hl.Bytes = (@:privateAccess out35.b);
            var pos28: Int = (@:privateAccess out35.pos);
            @:privateAccess out35.pos = pos28 + 1;
            b28[pos28] = 128;
            var out36: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out36.size) < (@:privateAccess out36.pos) + 4) {
                (@:privateAccess out36.__expand(0));
            }
            (@:privateAccess out36.b).setI32((@:privateAccess out36.pos), carriedInfection2);
            @:privateAccess out36.pos += 4;
        }
        var flawlessLoots2: Array<LootType> = cast this.flawlessLoots;
        if (flawlessLoots2 == null) {
            var out37: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out37.pos) == (@:privateAccess out37.size)) {
                (@:privateAccess out37.__expand(0));
            }
            var b29: hl.Bytes = (@:privateAccess out37.b);
            var pos29: Int = (@:privateAccess out37.pos);
            @:privateAccess out37.pos = pos29 + 1;
            b29[pos29] = 0;
        } else {
            var var389: Int = flawlessLoots2.length + 1;
            if (var389 >= 0 && var389 < 128) {
                var out38: haxe.io.BytesBuffer;
                out38 = __ctx.out;
                if ((@:privateAccess out38.pos) == (@:privateAccess out38.size)) {
                    (@:privateAccess out38.__expand(0));
                }
                var b30: hl.Bytes;
                b30 = (@:privateAccess out38.b);
                var pos30: Int;
                pos30 = (@:privateAccess out38.pos);
                @:privateAccess out38.pos = pos30 + 1;
                b30[pos30] = var389;
            } else {
                var out39: haxe.io.BytesBuffer;
                out39 = __ctx.out;
                if ((@:privateAccess out39.pos) == (@:privateAccess out39.size)) {
                    (@:privateAccess out39.__expand(0));
                }
                var b31: hl.Bytes;
                b31 = (@:privateAccess out39.b);
                var pos31: Int;
                pos31 = (@:privateAccess out39.pos);
                @:privateAccess out39.pos = pos31 + 1;
                b31[pos31] = 128;
                var out40: haxe.io.BytesBuffer;
                out40 = __ctx.out;
                if ((@:privateAccess out40.size) < (@:privateAccess out40.pos) + 4) {
                    (@:privateAccess out40.__expand(0));
                }
                (@:privateAccess out40.b).setI32((@:privateAccess out40.pos), var389);
                @:privateAccess out40.pos += 4;
            }
            for (var423 in flawlessLoots2) {
                hxbit.enumSer.Macros.LootType.doSerialize(__ctx, var423);
            }
        }
    }

    public function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = new hxbit.Schema();
        schema.fieldsNames.push("cx");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("cy");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("kind");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PString);
        schema.fieldsNames.push("dir");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PInt : Dynamic)));
        schema.fieldsNames.push("dmgTier");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("lifeTier");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("elite");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("disableEliteSkill");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("boss");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("loots");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PEnum("LootType") : Dynamic)));
        schema.fieldsNames.push("inShrine");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("inEgg");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("inStone");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("outOfStoneInstantly");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("carriedInfection");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("flawlessLoots");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PEnum("LootType") : Dynamic)));
        schema.isFinal = hxbit.Serializer.isClassFinal(Mob.__clid);
        return schema;
    }

    public function unserializeInit(): Void {
    }

    public function unserialize(__ctx: hxbit.Serializer): Void {
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var4: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var25: Int = input2.get(inPos2);
        if (var25 == 128) {
            var25 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.cx = var25;
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos3: Int = __ctx.inPos;
        var var34: Int = inPos3;
        __ctx.inPos = inPos3 + 1;
        var var36: Int = input3.get(inPos3);
        if (var36 == 128) {
            var36 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.cy = var36;
        var input4: haxe.io.Bytes = __ctx.input;
        var inPos4: Int = __ctx.inPos;
        var var45: Int = inPos4;
        __ctx.inPos = inPos4 + 1;
        var var47: Int = input4.get(inPos4);
        if (var47 == 128) {
            var47 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var v0: String;
        if (var47 == 0) {
            v0 = null;
        } else {
            v0 = __ctx.input.getString(__ctx.inPos, var47 - 1, null);
            __ctx.inPos += var47 - 1;
        }
        this.kind = v0;
        var input5: haxe.io.Bytes = __ctx.input;
        var inPos5: Int = __ctx.inPos;
        var var62: Int = inPos5;
        __ctx.inPos = inPos5 + 1;
        var get2: Int = input5.get(inPos5);
        if (get2 == 0) {
            this.dir = null;
        } else {
            var input6: haxe.io.Bytes = __ctx.input;
            var inPos6: Int = __ctx.inPos;
            var var68: Int = inPos6;
            __ctx.inPos = inPos6 + 1;
            var var70: Int = input6.get(inPos6);
            if (var70 == 128) {
                var70 = __ctx.input.getInt32(__ctx.inPos);
                __ctx.inPos += 4;
            }
            this.dir = var70;
        }
        var input7: haxe.io.Bytes = __ctx.input;
        var inPos7: Int = __ctx.inPos;
        var var81: Int = inPos7;
        __ctx.inPos = inPos7 + 1;
        var var83: Int = input7.get(inPos7);
        if (var83 == 128) {
            var83 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.dmgTier = var83;
        var input8: haxe.io.Bytes = __ctx.input;
        var inPos8: Int = __ctx.inPos;
        var var93: Int = inPos8;
        __ctx.inPos = inPos8 + 1;
        var var95: Int = input8.get(inPos8);
        if (var95 == 128) {
            var95 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.lifeTier = var95;
        var input9: haxe.io.Bytes = __ctx.input;
        var inPos9: Int = __ctx.inPos++;
        this.elite = input9.get(inPos9) != 0;
        var input10: haxe.io.Bytes = __ctx.input;
        var inPos10: Int = __ctx.inPos++;
        this.disableEliteSkill = input10.get(inPos10) != 0;
        var input11: haxe.io.Bytes = __ctx.input;
        var inPos11: Int = __ctx.inPos++;
        this.boss = input11.get(inPos11) != 0;
        var input12: haxe.io.Bytes = __ctx.input;
        var inPos12: Int = __ctx.inPos;
        var var125: Int = inPos12;
        __ctx.inPos = inPos12 + 1;
        var var127: Int = input12.get(inPos12);
        if (var127 == 128) {
            var127 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var var16: Array<LootType>;
        var e0: LootType;
        if (var127 == 0) {
            var16 = null;
        } else {
            var16 = ([] : Array<LootType>);
            var var138: Int = var127 - 1;
            for (var19 in 0...var138) {
                e0 = hxbit.enumSer.Macros.LootType.doUnserialize(__ctx);
                var16[var19] = e0;
            }
        }
        this.loots = var16;
        var input13: haxe.io.Bytes = __ctx.input;
        var inPos13: Int = __ctx.inPos++;
        this.inShrine = input13.get(inPos13) != 0;
        var input14: haxe.io.Bytes = __ctx.input;
        var inPos14: Int = __ctx.inPos++;
        this.inEgg = input14.get(inPos14) != 0;
        var input15: haxe.io.Bytes = __ctx.input;
        var inPos15: Int = __ctx.inPos++;
        this.inStone = input15.get(inPos15) != 0;
        var input16: haxe.io.Bytes = __ctx.input;
        var inPos16: Int = __ctx.inPos++;
        this.outOfStoneInstantly = input16.get(inPos16) != 0;
        var input17: haxe.io.Bytes = __ctx.input;
        var inPos17: Int = __ctx.inPos;
        var var170: Int = inPos17;
        __ctx.inPos = inPos17 + 1;
        var var172: Int = input17.get(inPos17);
        if (var172 == 128) {
            var172 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.carriedInfection = var172;
        var input18: haxe.io.Bytes = __ctx.input;
        var inPos18: Int = __ctx.inPos;
        var var182: Int = inPos18;
        __ctx.inPos = inPos18 + 1;
        var var184: Int = input18.get(inPos18);
        if (var184 == 128) {
            var184 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var var194: Array<LootType>;
        if (var184 == 0) {
            var194 = null;
        } else {
            var194 = ([] : Array<LootType>);
            var var200: Int = var184 - 1;
            for (var20 in 0...var200) {
                e0 = hxbit.enumSer.Macros.LootType.doUnserialize(__ctx);
                var194[var20] = e0;
            }
        }
        this.flawlessLoots = var194;
    }

    public function __string(): hl.Bytes {
        return (@:privateAccess this.toString().bytes);
    }
}

class Marker implements hxbit.Serializable {
    public static var __clid: Int = hxbit.Serializer.registerClass(Marker);

    public var cx: Int;
    public var cy: Int;
    public var kind: String;
    public var width: Int;
    public var height: Int;
    public var xr: Float;
    public var yr: Float;
    public var dir: Int;
    public var customId: String;
    public var mobId: String;
    public var itemId: String;
    public var lightId: String;
    public var levelId: String;
    public var layerId: String;
    public var offset: String;
    public var playMode: String;
    public var playSpeed: String;
    public var blendMode: String;
    public var color: String;
    public var color2: String;
    public var ignoreTwitch: Bool;
    public var rotation: String;
    public var __uid: Int;

    public function new(kind: String, cx: Int, cy: Int, width: Int, height: Int, xr: Float, yr: Float, dir: Int, customId: String, itemId: String, lightId: String, mobId: String, levelId: String, layerId: String, offset: String, playMode: String, playSpeed: String, blendMode: String, color: String, color2: String, ignoreTwitch: Bool, rotation: String) {
        var var27: Int = hxbit.Serializer.SEQ << 24;
        var var30: Int = hxbit.Serializer.UID + 1;
        hxbit.Serializer.UID = var30;
        this.__uid = var27 | var30;
        this.kind = kind;
        this.cx = cx;
        this.cy = cy;
        this.width = width;
        this.height = height;
        this.xr = xr;
        this.yr = yr;
        this.dir = dir;
        this.customId = customId;
        this.itemId = itemId;
        this.lightId = lightId;
        this.mobId = mobId;
        this.levelId = levelId;
        this.layerId = layerId;
        this.offset = offset;
        this.playMode = playMode;
        this.playSpeed = playSpeed;
        this.blendMode = blendMode;
        this.color = color;
        this.color2 = color2;
        this.ignoreTwitch = ignoreTwitch;
        this.rotation = rotation;
    }

    public function getCLID(): Int {
        return Marker.__clid;
    }

    public function serialize(__ctx: hxbit.Serializer): Void {
        var cx2: Int = this.cx;
        if (cx2 >= 0 && cx2 < 128) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = cx2;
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
            (@:privateAccess out4.b).setI32((@:privateAccess out4.pos), cx2);
            @:privateAccess out4.pos += 4;
        }
        var cy2: Int = this.cy;
        if (cy2 >= 0 && cy2 < 128) {
            var out5: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out5.pos) == (@:privateAccess out5.size)) {
                (@:privateAccess out5.__expand(0));
            }
            var b4: hl.Bytes = (@:privateAccess out5.b);
            var pos4: Int = (@:privateAccess out5.pos);
            @:privateAccess out5.pos = pos4 + 1;
            b4[pos4] = cy2;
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
            (@:privateAccess out7.b).setI32((@:privateAccess out7.pos), cy2);
            @:privateAccess out7.pos += 4;
        }
        var kind2: String = this.kind;
        if (kind2 == null) {
            var out8: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out8.pos) == (@:privateAccess out8.size)) {
                (@:privateAccess out8.__expand(0));
            }
            var b6: hl.Bytes = (@:privateAccess out8.b);
            var pos6: Int = (@:privateAccess out8.pos);
            @:privateAccess out8.pos = pos6 + 1;
            b6[pos6] = 0;
        } else {
            var ofString2: haxe.io.Bytes = haxe.io.Bytes.ofString(kind2, null);
            var var84: Int = ofString2.length + 1;
            if (var84 >= 0 && var84 < 128) {
                var out9: haxe.io.BytesBuffer;
                out9 = __ctx.out;
                if ((@:privateAccess out9.pos) == (@:privateAccess out9.size)) {
                    (@:privateAccess out9.__expand(0));
                }
                var b7: hl.Bytes;
                b7 = (@:privateAccess out9.b);
                var pos7: Int;
                pos7 = (@:privateAccess out9.pos);
                @:privateAccess out9.pos = pos7 + 1;
                b7[pos7] = var84;
            } else {
                var out10: haxe.io.BytesBuffer;
                out10 = __ctx.out;
                if ((@:privateAccess out10.pos) == (@:privateAccess out10.size)) {
                    (@:privateAccess out10.__expand(0));
                }
                var b8: hl.Bytes;
                b8 = (@:privateAccess out10.b);
                var pos8: Int;
                pos8 = (@:privateAccess out10.pos);
                @:privateAccess out10.pos = pos8 + 1;
                b8[pos8] = 128;
                var out11: haxe.io.BytesBuffer;
                out11 = __ctx.out;
                if ((@:privateAccess out11.size) < (@:privateAccess out11.pos) + 4) {
                    (@:privateAccess out11.__expand(0));
                }
                (@:privateAccess out11.b).setI32((@:privateAccess out11.pos), var84);
                @:privateAccess out11.pos += 4;
            }
            (@:privateAccess __ctx.out.__add((@:privateAccess ofString2.b), 0, ofString2.length));
        }
        var width2: Int = this.width;
        if (width2 >= 0 && width2 < 128) {
            var out12: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out12.pos) == (@:privateAccess out12.size)) {
                (@:privateAccess out12.__expand(0));
            }
            var b9: hl.Bytes = (@:privateAccess out12.b);
            var pos9: Int = (@:privateAccess out12.pos);
            @:privateAccess out12.pos = pos9 + 1;
            b9[pos9] = width2;
        } else {
            var out13: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out13.pos) == (@:privateAccess out13.size)) {
                (@:privateAccess out13.__expand(0));
            }
            var b10: hl.Bytes = (@:privateAccess out13.b);
            var pos10: Int = (@:privateAccess out13.pos);
            @:privateAccess out13.pos = pos10 + 1;
            b10[pos10] = 128;
            var out14: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out14.size) < (@:privateAccess out14.pos) + 4) {
                (@:privateAccess out14.__expand(0));
            }
            (@:privateAccess out14.b).setI32((@:privateAccess out14.pos), width2);
            @:privateAccess out14.pos += 4;
        }
        var height2: Int = this.height;
        if (height2 >= 0 && height2 < 128) {
            var out15: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out15.pos) == (@:privateAccess out15.size)) {
                (@:privateAccess out15.__expand(0));
            }
            var b11: hl.Bytes = (@:privateAccess out15.b);
            var pos11: Int = (@:privateAccess out15.pos);
            @:privateAccess out15.pos = pos11 + 1;
            b11[pos11] = height2;
        } else {
            var out16: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out16.pos) == (@:privateAccess out16.size)) {
                (@:privateAccess out16.__expand(0));
            }
            var b12: hl.Bytes = (@:privateAccess out16.b);
            var pos12: Int = (@:privateAccess out16.pos);
            @:privateAccess out16.pos = pos12 + 1;
            b12[pos12] = 128;
            var out17: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out17.size) < (@:privateAccess out17.pos) + 4) {
                (@:privateAccess out17.__expand(0));
            }
            (@:privateAccess out17.b).setI32((@:privateAccess out17.pos), height2);
            @:privateAccess out17.pos += 4;
        }
        var xr2: Float = this.xr;
        var out18: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out18.size) < (@:privateAccess out18.pos) + 4) {
            (@:privateAccess out18.__expand(0));
        }
        if ((@:privateAccess out18.pos) & 3 == 0) {
            (@:privateAccess out18.b).setF32((@:privateAccess out18.pos), xr2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, xr2);
            ((@:privateAccess out18.b)).blit((@:privateAccess out18.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out18.pos += 4;
        var yr2: Float = this.yr;
        var out19: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out19.size) < (@:privateAccess out19.pos) + 4) {
            (@:privateAccess out19.__expand(0));
        }
        if ((@:privateAccess out19.pos) & 3 == 0) {
            (@:privateAccess out19.b).setF32((@:privateAccess out19.pos), yr2);
        } else {
            var bytesAlignBuffer2: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer2.setF32(0, yr2);
            ((@:privateAccess out19.b)).blit((@:privateAccess out19.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out19.pos += 4;
        var dir2: Int = this.dir;
        if (dir2 >= 0 && dir2 < 128) {
            var out20: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out20.pos) == (@:privateAccess out20.size)) {
                (@:privateAccess out20.__expand(0));
            }
            var b13: hl.Bytes = (@:privateAccess out20.b);
            var pos13: Int = (@:privateAccess out20.pos);
            @:privateAccess out20.pos = pos13 + 1;
            b13[pos13] = dir2;
        } else {
            var out21: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out21.pos) == (@:privateAccess out21.size)) {
                (@:privateAccess out21.__expand(0));
            }
            var b14: hl.Bytes = (@:privateAccess out21.b);
            var pos14: Int = (@:privateAccess out21.pos);
            @:privateAccess out21.pos = pos14 + 1;
            b14[pos14] = 128;
            var out22: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out22.size) < (@:privateAccess out22.pos) + 4) {
                (@:privateAccess out22.__expand(0));
            }
            (@:privateAccess out22.b).setI32((@:privateAccess out22.pos), dir2);
            @:privateAccess out22.pos += 4;
        }
        var customId2: String = this.customId;
        if (customId2 == null) {
            var out23: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out23.pos) == (@:privateAccess out23.size)) {
                (@:privateAccess out23.__expand(0));
            }
            var b15: hl.Bytes = (@:privateAccess out23.b);
            var pos15: Int = (@:privateAccess out23.pos);
            @:privateAccess out23.pos = pos15 + 1;
            b15[pos15] = 0;
        } else {
            var ofString3: haxe.io.Bytes = haxe.io.Bytes.ofString(customId2, null);
            var var276: Int = ofString3.length + 1;
            if (var276 >= 0 && var276 < 128) {
                var out24: haxe.io.BytesBuffer;
                out24 = __ctx.out;
                if ((@:privateAccess out24.pos) == (@:privateAccess out24.size)) {
                    (@:privateAccess out24.__expand(0));
                }
                var b16: hl.Bytes;
                b16 = (@:privateAccess out24.b);
                var pos16: Int;
                pos16 = (@:privateAccess out24.pos);
                @:privateAccess out24.pos = pos16 + 1;
                b16[pos16] = var276;
            } else {
                var out25: haxe.io.BytesBuffer;
                out25 = __ctx.out;
                if ((@:privateAccess out25.pos) == (@:privateAccess out25.size)) {
                    (@:privateAccess out25.__expand(0));
                }
                var b17: hl.Bytes;
                b17 = (@:privateAccess out25.b);
                var pos17: Int;
                pos17 = (@:privateAccess out25.pos);
                @:privateAccess out25.pos = pos17 + 1;
                b17[pos17] = 128;
                var out26: haxe.io.BytesBuffer;
                out26 = __ctx.out;
                if ((@:privateAccess out26.size) < (@:privateAccess out26.pos) + 4) {
                    (@:privateAccess out26.__expand(0));
                }
                (@:privateAccess out26.b).setI32((@:privateAccess out26.pos), var276);
                @:privateAccess out26.pos += 4;
            }
            (@:privateAccess __ctx.out.__add((@:privateAccess ofString3.b), 0, ofString3.length));
        }
        var mobId2: String = this.mobId;
        if (mobId2 == null) {
            var out27: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out27.pos) == (@:privateAccess out27.size)) {
                (@:privateAccess out27.__expand(0));
            }
            var b18: hl.Bytes = (@:privateAccess out27.b);
            var pos18: Int = (@:privateAccess out27.pos);
            @:privateAccess out27.pos = pos18 + 1;
            b18[pos18] = 0;
        } else {
            var ofString4: haxe.io.Bytes = haxe.io.Bytes.ofString(mobId2, null);
            var var325: Int = ofString4.length + 1;
            if (var325 >= 0 && var325 < 128) {
                var out28: haxe.io.BytesBuffer;
                out28 = __ctx.out;
                if ((@:privateAccess out28.pos) == (@:privateAccess out28.size)) {
                    (@:privateAccess out28.__expand(0));
                }
                var b19: hl.Bytes;
                b19 = (@:privateAccess out28.b);
                var pos19: Int;
                pos19 = (@:privateAccess out28.pos);
                @:privateAccess out28.pos = pos19 + 1;
                b19[pos19] = var325;
            } else {
                var out29: haxe.io.BytesBuffer;
                out29 = __ctx.out;
                if ((@:privateAccess out29.pos) == (@:privateAccess out29.size)) {
                    (@:privateAccess out29.__expand(0));
                }
                var b20: hl.Bytes;
                b20 = (@:privateAccess out29.b);
                var pos20: Int;
                pos20 = (@:privateAccess out29.pos);
                @:privateAccess out29.pos = pos20 + 1;
                b20[pos20] = 128;
                var out30: haxe.io.BytesBuffer;
                out30 = __ctx.out;
                if ((@:privateAccess out30.size) < (@:privateAccess out30.pos) + 4) {
                    (@:privateAccess out30.__expand(0));
                }
                (@:privateAccess out30.b).setI32((@:privateAccess out30.pos), var325);
                @:privateAccess out30.pos += 4;
            }
            (@:privateAccess __ctx.out.__add((@:privateAccess ofString4.b), 0, ofString4.length));
        }
        var itemId2: String = this.itemId;
        if (itemId2 == null) {
            var out31: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out31.pos) == (@:privateAccess out31.size)) {
                (@:privateAccess out31.__expand(0));
            }
            var b21: hl.Bytes = (@:privateAccess out31.b);
            var pos21: Int = (@:privateAccess out31.pos);
            @:privateAccess out31.pos = pos21 + 1;
            b21[pos21] = 0;
        } else {
            var ofString5: haxe.io.Bytes = haxe.io.Bytes.ofString(itemId2, null);
            var var374: Int = ofString5.length + 1;
            if (var374 >= 0 && var374 < 128) {
                var out32: haxe.io.BytesBuffer;
                out32 = __ctx.out;
                if ((@:privateAccess out32.pos) == (@:privateAccess out32.size)) {
                    (@:privateAccess out32.__expand(0));
                }
                var b22: hl.Bytes;
                b22 = (@:privateAccess out32.b);
                var pos22: Int;
                pos22 = (@:privateAccess out32.pos);
                @:privateAccess out32.pos = pos22 + 1;
                b22[pos22] = var374;
            } else {
                var out33: haxe.io.BytesBuffer;
                out33 = __ctx.out;
                if ((@:privateAccess out33.pos) == (@:privateAccess out33.size)) {
                    (@:privateAccess out33.__expand(0));
                }
                var b23: hl.Bytes;
                b23 = (@:privateAccess out33.b);
                var pos23: Int;
                pos23 = (@:privateAccess out33.pos);
                @:privateAccess out33.pos = pos23 + 1;
                b23[pos23] = 128;
                var out34: haxe.io.BytesBuffer;
                out34 = __ctx.out;
                if ((@:privateAccess out34.size) < (@:privateAccess out34.pos) + 4) {
                    (@:privateAccess out34.__expand(0));
                }
                (@:privateAccess out34.b).setI32((@:privateAccess out34.pos), var374);
                @:privateAccess out34.pos += 4;
            }
            (@:privateAccess __ctx.out.__add((@:privateAccess ofString5.b), 0, ofString5.length));
        }
        var lightId2: String = this.lightId;
        if (lightId2 == null) {
            var out35: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out35.pos) == (@:privateAccess out35.size)) {
                (@:privateAccess out35.__expand(0));
            }
            var b24: hl.Bytes = (@:privateAccess out35.b);
            var pos24: Int = (@:privateAccess out35.pos);
            @:privateAccess out35.pos = pos24 + 1;
            b24[pos24] = 0;
        } else {
            var ofString6: haxe.io.Bytes = haxe.io.Bytes.ofString(lightId2, null);
            var var423: Int = ofString6.length + 1;
            if (var423 >= 0 && var423 < 128) {
                var out36: haxe.io.BytesBuffer;
                out36 = __ctx.out;
                if ((@:privateAccess out36.pos) == (@:privateAccess out36.size)) {
                    (@:privateAccess out36.__expand(0));
                }
                var b25: hl.Bytes;
                b25 = (@:privateAccess out36.b);
                var pos25: Int;
                pos25 = (@:privateAccess out36.pos);
                @:privateAccess out36.pos = pos25 + 1;
                b25[pos25] = var423;
            } else {
                var out37: haxe.io.BytesBuffer;
                out37 = __ctx.out;
                if ((@:privateAccess out37.pos) == (@:privateAccess out37.size)) {
                    (@:privateAccess out37.__expand(0));
                }
                var b26: hl.Bytes;
                b26 = (@:privateAccess out37.b);
                var pos26: Int;
                pos26 = (@:privateAccess out37.pos);
                @:privateAccess out37.pos = pos26 + 1;
                b26[pos26] = 128;
                var out38: haxe.io.BytesBuffer;
                out38 = __ctx.out;
                if ((@:privateAccess out38.size) < (@:privateAccess out38.pos) + 4) {
                    (@:privateAccess out38.__expand(0));
                }
                (@:privateAccess out38.b).setI32((@:privateAccess out38.pos), var423);
                @:privateAccess out38.pos += 4;
            }
            (@:privateAccess __ctx.out.__add((@:privateAccess ofString6.b), 0, ofString6.length));
        }
        var levelId2: String = this.levelId;
        if (levelId2 == null) {
            var out39: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out39.pos) == (@:privateAccess out39.size)) {
                (@:privateAccess out39.__expand(0));
            }
            var b27: hl.Bytes = (@:privateAccess out39.b);
            var pos27: Int = (@:privateAccess out39.pos);
            @:privateAccess out39.pos = pos27 + 1;
            b27[pos27] = 0;
        } else {
            var ofString7: haxe.io.Bytes = haxe.io.Bytes.ofString(levelId2, null);
            var var472: Int = ofString7.length + 1;
            if (var472 >= 0 && var472 < 128) {
                var out40: haxe.io.BytesBuffer;
                out40 = __ctx.out;
                if ((@:privateAccess out40.pos) == (@:privateAccess out40.size)) {
                    (@:privateAccess out40.__expand(0));
                }
                var b28: hl.Bytes;
                b28 = (@:privateAccess out40.b);
                var pos28: Int;
                pos28 = (@:privateAccess out40.pos);
                @:privateAccess out40.pos = pos28 + 1;
                b28[pos28] = var472;
            } else {
                var out41: haxe.io.BytesBuffer;
                out41 = __ctx.out;
                if ((@:privateAccess out41.pos) == (@:privateAccess out41.size)) {
                    (@:privateAccess out41.__expand(0));
                }
                var b29: hl.Bytes;
                b29 = (@:privateAccess out41.b);
                var pos29: Int;
                pos29 = (@:privateAccess out41.pos);
                @:privateAccess out41.pos = pos29 + 1;
                b29[pos29] = 128;
                var out42: haxe.io.BytesBuffer;
                out42 = __ctx.out;
                if ((@:privateAccess out42.size) < (@:privateAccess out42.pos) + 4) {
                    (@:privateAccess out42.__expand(0));
                }
                (@:privateAccess out42.b).setI32((@:privateAccess out42.pos), var472);
                @:privateAccess out42.pos += 4;
            }
            (@:privateAccess __ctx.out.__add((@:privateAccess ofString7.b), 0, ofString7.length));
        }
        var layerId2: String = this.layerId;
        if (layerId2 == null) {
            var out43: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out43.pos) == (@:privateAccess out43.size)) {
                (@:privateAccess out43.__expand(0));
            }
            var b30: hl.Bytes = (@:privateAccess out43.b);
            var pos30: Int = (@:privateAccess out43.pos);
            @:privateAccess out43.pos = pos30 + 1;
            b30[pos30] = 0;
        } else {
            var ofString8: haxe.io.Bytes = haxe.io.Bytes.ofString(layerId2, null);
            var var521: Int = ofString8.length + 1;
            if (var521 >= 0 && var521 < 128) {
                var out44: haxe.io.BytesBuffer;
                out44 = __ctx.out;
                if ((@:privateAccess out44.pos) == (@:privateAccess out44.size)) {
                    (@:privateAccess out44.__expand(0));
                }
                var b31: hl.Bytes;
                b31 = (@:privateAccess out44.b);
                var pos31: Int;
                pos31 = (@:privateAccess out44.pos);
                @:privateAccess out44.pos = pos31 + 1;
                b31[pos31] = var521;
            } else {
                var out45: haxe.io.BytesBuffer;
                out45 = __ctx.out;
                if ((@:privateAccess out45.pos) == (@:privateAccess out45.size)) {
                    (@:privateAccess out45.__expand(0));
                }
                var b32: hl.Bytes;
                b32 = (@:privateAccess out45.b);
                var pos32: Int;
                pos32 = (@:privateAccess out45.pos);
                @:privateAccess out45.pos = pos32 + 1;
                b32[pos32] = 128;
                var out46: haxe.io.BytesBuffer;
                out46 = __ctx.out;
                if ((@:privateAccess out46.size) < (@:privateAccess out46.pos) + 4) {
                    (@:privateAccess out46.__expand(0));
                }
                (@:privateAccess out46.b).setI32((@:privateAccess out46.pos), var521);
                @:privateAccess out46.pos += 4;
            }
            (@:privateAccess __ctx.out.__add((@:privateAccess ofString8.b), 0, ofString8.length));
        }
        var offset2: String = this.offset;
        if (offset2 == null) {
            var out47: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out47.pos) == (@:privateAccess out47.size)) {
                (@:privateAccess out47.__expand(0));
            }
            var b33: hl.Bytes = (@:privateAccess out47.b);
            var pos33: Int = (@:privateAccess out47.pos);
            @:privateAccess out47.pos = pos33 + 1;
            b33[pos33] = 0;
        } else {
            var ofString9: haxe.io.Bytes = haxe.io.Bytes.ofString(offset2, null);
            var var570: Int = ofString9.length + 1;
            if (var570 >= 0 && var570 < 128) {
                var out48: haxe.io.BytesBuffer;
                out48 = __ctx.out;
                if ((@:privateAccess out48.pos) == (@:privateAccess out48.size)) {
                    (@:privateAccess out48.__expand(0));
                }
                var b34: hl.Bytes;
                b34 = (@:privateAccess out48.b);
                var pos34: Int;
                pos34 = (@:privateAccess out48.pos);
                @:privateAccess out48.pos = pos34 + 1;
                b34[pos34] = var570;
            } else {
                var out49: haxe.io.BytesBuffer;
                out49 = __ctx.out;
                if ((@:privateAccess out49.pos) == (@:privateAccess out49.size)) {
                    (@:privateAccess out49.__expand(0));
                }
                var b35: hl.Bytes;
                b35 = (@:privateAccess out49.b);
                var pos35: Int;
                pos35 = (@:privateAccess out49.pos);
                @:privateAccess out49.pos = pos35 + 1;
                b35[pos35] = 128;
                var out50: haxe.io.BytesBuffer;
                out50 = __ctx.out;
                if ((@:privateAccess out50.size) < (@:privateAccess out50.pos) + 4) {
                    (@:privateAccess out50.__expand(0));
                }
                (@:privateAccess out50.b).setI32((@:privateAccess out50.pos), var570);
                @:privateAccess out50.pos += 4;
            }
            (@:privateAccess __ctx.out.__add((@:privateAccess ofString9.b), 0, ofString9.length));
        }
        var playMode2: String = this.playMode;
        if (playMode2 == null) {
            var out51: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out51.pos) == (@:privateAccess out51.size)) {
                (@:privateAccess out51.__expand(0));
            }
            var b36: hl.Bytes = (@:privateAccess out51.b);
            var pos36: Int = (@:privateAccess out51.pos);
            @:privateAccess out51.pos = pos36 + 1;
            b36[pos36] = 0;
        } else {
            var ofString10: haxe.io.Bytes = haxe.io.Bytes.ofString(playMode2, null);
            var var619: Int = ofString10.length + 1;
            if (var619 >= 0 && var619 < 128) {
                var out52: haxe.io.BytesBuffer;
                out52 = __ctx.out;
                if ((@:privateAccess out52.pos) == (@:privateAccess out52.size)) {
                    (@:privateAccess out52.__expand(0));
                }
                var b37: hl.Bytes;
                b37 = (@:privateAccess out52.b);
                var pos37: Int;
                pos37 = (@:privateAccess out52.pos);
                @:privateAccess out52.pos = pos37 + 1;
                b37[pos37] = var619;
            } else {
                var out53: haxe.io.BytesBuffer;
                out53 = __ctx.out;
                if ((@:privateAccess out53.pos) == (@:privateAccess out53.size)) {
                    (@:privateAccess out53.__expand(0));
                }
                var b38: hl.Bytes;
                b38 = (@:privateAccess out53.b);
                var pos38: Int;
                pos38 = (@:privateAccess out53.pos);
                @:privateAccess out53.pos = pos38 + 1;
                b38[pos38] = 128;
                var out54: haxe.io.BytesBuffer;
                out54 = __ctx.out;
                if ((@:privateAccess out54.size) < (@:privateAccess out54.pos) + 4) {
                    (@:privateAccess out54.__expand(0));
                }
                (@:privateAccess out54.b).setI32((@:privateAccess out54.pos), var619);
                @:privateAccess out54.pos += 4;
            }
            (@:privateAccess __ctx.out.__add((@:privateAccess ofString10.b), 0, ofString10.length));
        }
        var playSpeed2: String = this.playSpeed;
        if (playSpeed2 == null) {
            var out55: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out55.pos) == (@:privateAccess out55.size)) {
                (@:privateAccess out55.__expand(0));
            }
            var b39: hl.Bytes = (@:privateAccess out55.b);
            var pos39: Int = (@:privateAccess out55.pos);
            @:privateAccess out55.pos = pos39 + 1;
            b39[pos39] = 0;
        } else {
            var ofString11: haxe.io.Bytes = haxe.io.Bytes.ofString(playSpeed2, null);
            var var668: Int = ofString11.length + 1;
            if (var668 >= 0 && var668 < 128) {
                var out56: haxe.io.BytesBuffer;
                out56 = __ctx.out;
                if ((@:privateAccess out56.pos) == (@:privateAccess out56.size)) {
                    (@:privateAccess out56.__expand(0));
                }
                var b40: hl.Bytes;
                b40 = (@:privateAccess out56.b);
                var pos40: Int;
                pos40 = (@:privateAccess out56.pos);
                @:privateAccess out56.pos = pos40 + 1;
                b40[pos40] = var668;
            } else {
                var out57: haxe.io.BytesBuffer;
                out57 = __ctx.out;
                if ((@:privateAccess out57.pos) == (@:privateAccess out57.size)) {
                    (@:privateAccess out57.__expand(0));
                }
                var b41: hl.Bytes;
                b41 = (@:privateAccess out57.b);
                var pos41: Int;
                pos41 = (@:privateAccess out57.pos);
                @:privateAccess out57.pos = pos41 + 1;
                b41[pos41] = 128;
                var out58: haxe.io.BytesBuffer;
                out58 = __ctx.out;
                if ((@:privateAccess out58.size) < (@:privateAccess out58.pos) + 4) {
                    (@:privateAccess out58.__expand(0));
                }
                (@:privateAccess out58.b).setI32((@:privateAccess out58.pos), var668);
                @:privateAccess out58.pos += 4;
            }
            (@:privateAccess __ctx.out.__add((@:privateAccess ofString11.b), 0, ofString11.length));
        }
        var blendMode2: String = this.blendMode;
        if (blendMode2 == null) {
            var out59: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out59.pos) == (@:privateAccess out59.size)) {
                (@:privateAccess out59.__expand(0));
            }
            var b42: hl.Bytes = (@:privateAccess out59.b);
            var pos42: Int = (@:privateAccess out59.pos);
            @:privateAccess out59.pos = pos42 + 1;
            b42[pos42] = 0;
        } else {
            var ofString12: haxe.io.Bytes = haxe.io.Bytes.ofString(blendMode2, null);
            var var717: Int = ofString12.length + 1;
            if (var717 >= 0 && var717 < 128) {
                var out60: haxe.io.BytesBuffer;
                out60 = __ctx.out;
                if ((@:privateAccess out60.pos) == (@:privateAccess out60.size)) {
                    (@:privateAccess out60.__expand(0));
                }
                var b43: hl.Bytes;
                b43 = (@:privateAccess out60.b);
                var pos43: Int;
                pos43 = (@:privateAccess out60.pos);
                @:privateAccess out60.pos = pos43 + 1;
                b43[pos43] = var717;
            } else {
                var out61: haxe.io.BytesBuffer;
                out61 = __ctx.out;
                if ((@:privateAccess out61.pos) == (@:privateAccess out61.size)) {
                    (@:privateAccess out61.__expand(0));
                }
                var b44: hl.Bytes;
                b44 = (@:privateAccess out61.b);
                var pos44: Int;
                pos44 = (@:privateAccess out61.pos);
                @:privateAccess out61.pos = pos44 + 1;
                b44[pos44] = 128;
                var out62: haxe.io.BytesBuffer;
                out62 = __ctx.out;
                if ((@:privateAccess out62.size) < (@:privateAccess out62.pos) + 4) {
                    (@:privateAccess out62.__expand(0));
                }
                (@:privateAccess out62.b).setI32((@:privateAccess out62.pos), var717);
                @:privateAccess out62.pos += 4;
            }
            (@:privateAccess __ctx.out.__add((@:privateAccess ofString12.b), 0, ofString12.length));
        }
        var color3: String = this.color;
        if (color3 == null) {
            var out63: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out63.pos) == (@:privateAccess out63.size)) {
                (@:privateAccess out63.__expand(0));
            }
            var b45: hl.Bytes = (@:privateAccess out63.b);
            var pos45: Int = (@:privateAccess out63.pos);
            @:privateAccess out63.pos = pos45 + 1;
            b45[pos45] = 0;
        } else {
            var ofString13: haxe.io.Bytes = haxe.io.Bytes.ofString(color3, null);
            var var766: Int = ofString13.length + 1;
            if (var766 >= 0 && var766 < 128) {
                var out64: haxe.io.BytesBuffer;
                out64 = __ctx.out;
                if ((@:privateAccess out64.pos) == (@:privateAccess out64.size)) {
                    (@:privateAccess out64.__expand(0));
                }
                var b46: hl.Bytes;
                b46 = (@:privateAccess out64.b);
                var pos46: Int;
                pos46 = (@:privateAccess out64.pos);
                @:privateAccess out64.pos = pos46 + 1;
                b46[pos46] = var766;
            } else {
                var out65: haxe.io.BytesBuffer;
                out65 = __ctx.out;
                if ((@:privateAccess out65.pos) == (@:privateAccess out65.size)) {
                    (@:privateAccess out65.__expand(0));
                }
                var b47: hl.Bytes;
                b47 = (@:privateAccess out65.b);
                var pos47: Int;
                pos47 = (@:privateAccess out65.pos);
                @:privateAccess out65.pos = pos47 + 1;
                b47[pos47] = 128;
                var out66: haxe.io.BytesBuffer;
                out66 = __ctx.out;
                if ((@:privateAccess out66.size) < (@:privateAccess out66.pos) + 4) {
                    (@:privateAccess out66.__expand(0));
                }
                (@:privateAccess out66.b).setI32((@:privateAccess out66.pos), var766);
                @:privateAccess out66.pos += 4;
            }
            (@:privateAccess __ctx.out.__add((@:privateAccess ofString13.b), 0, ofString13.length));
        }
        var color22: String = this.color2;
        if (color22 == null) {
            var out67: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out67.pos) == (@:privateAccess out67.size)) {
                (@:privateAccess out67.__expand(0));
            }
            var b48: hl.Bytes = (@:privateAccess out67.b);
            var pos48: Int = (@:privateAccess out67.pos);
            @:privateAccess out67.pos = pos48 + 1;
            b48[pos48] = 0;
        } else {
            var ofString14: haxe.io.Bytes = haxe.io.Bytes.ofString(color22, null);
            var var815: Int = ofString14.length + 1;
            if (var815 >= 0 && var815 < 128) {
                var out68: haxe.io.BytesBuffer;
                out68 = __ctx.out;
                if ((@:privateAccess out68.pos) == (@:privateAccess out68.size)) {
                    (@:privateAccess out68.__expand(0));
                }
                var b49: hl.Bytes;
                b49 = (@:privateAccess out68.b);
                var pos49: Int;
                pos49 = (@:privateAccess out68.pos);
                @:privateAccess out68.pos = pos49 + 1;
                b49[pos49] = var815;
            } else {
                var out69: haxe.io.BytesBuffer;
                out69 = __ctx.out;
                if ((@:privateAccess out69.pos) == (@:privateAccess out69.size)) {
                    (@:privateAccess out69.__expand(0));
                }
                var b50: hl.Bytes;
                b50 = (@:privateAccess out69.b);
                var pos50: Int;
                pos50 = (@:privateAccess out69.pos);
                @:privateAccess out69.pos = pos50 + 1;
                b50[pos50] = 128;
                var out70: haxe.io.BytesBuffer;
                out70 = __ctx.out;
                if ((@:privateAccess out70.size) < (@:privateAccess out70.pos) + 4) {
                    (@:privateAccess out70.__expand(0));
                }
                (@:privateAccess out70.b).setI32((@:privateAccess out70.pos), var815);
                @:privateAccess out70.pos += 4;
            }
            (@:privateAccess __ctx.out.__add((@:privateAccess ofString14.b), 0, ofString14.length));
        }
        var var850: Int = (this.ignoreTwitch ? 1 : 0);
        var out71: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out71.pos) == (@:privateAccess out71.size)) {
            (@:privateAccess out71.__expand(0));
        }
        var b51: hl.Bytes = (@:privateAccess out71.b);
        var pos51: Int = (@:privateAccess out71.pos);
        @:privateAccess out71.pos = pos51 + 1;
        b51[pos51] = var850;
        var rotation2: String = this.rotation;
        if (rotation2 == null) {
            var out72: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out72.pos) == (@:privateAccess out72.size)) {
                (@:privateAccess out72.__expand(0));
            }
            var b52: hl.Bytes = (@:privateAccess out72.b);
            var pos52: Int = (@:privateAccess out72.pos);
            @:privateAccess out72.pos = pos52 + 1;
            b52[pos52] = 0;
        } else {
            var ofString15: haxe.io.Bytes = haxe.io.Bytes.ofString(rotation2, null);
            var var873: Int = ofString15.length + 1;
            if (var873 >= 0 && var873 < 128) {
                var out73: haxe.io.BytesBuffer;
                out73 = __ctx.out;
                if ((@:privateAccess out73.pos) == (@:privateAccess out73.size)) {
                    (@:privateAccess out73.__expand(0));
                }
                var b53: hl.Bytes;
                b53 = (@:privateAccess out73.b);
                var pos53: Int;
                pos53 = (@:privateAccess out73.pos);
                @:privateAccess out73.pos = pos53 + 1;
                b53[pos53] = var873;
            } else {
                var out74: haxe.io.BytesBuffer;
                out74 = __ctx.out;
                if ((@:privateAccess out74.pos) == (@:privateAccess out74.size)) {
                    (@:privateAccess out74.__expand(0));
                }
                var b54: hl.Bytes;
                b54 = (@:privateAccess out74.b);
                var pos54: Int;
                pos54 = (@:privateAccess out74.pos);
                @:privateAccess out74.pos = pos54 + 1;
                b54[pos54] = 128;
                var out75: haxe.io.BytesBuffer;
                out75 = __ctx.out;
                if ((@:privateAccess out75.size) < (@:privateAccess out75.pos) + 4) {
                    (@:privateAccess out75.__expand(0));
                }
                (@:privateAccess out75.b).setI32((@:privateAccess out75.pos), var873);
                @:privateAccess out75.pos += 4;
            }
            (@:privateAccess __ctx.out.__add((@:privateAccess ofString15.b), 0, ofString15.length));
        }
    }

    public function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = new hxbit.Schema();
        schema.fieldsNames.push("cx");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("cy");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("kind");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PString);
        schema.fieldsNames.push("width");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("height");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("xr");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("yr");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("dir");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("customId");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PString);
        schema.fieldsNames.push("mobId");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PString);
        schema.fieldsNames.push("itemId");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PString);
        schema.fieldsNames.push("lightId");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PString);
        schema.fieldsNames.push("levelId");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PString);
        schema.fieldsNames.push("layerId");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PString);
        schema.fieldsNames.push("offset");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PString);
        schema.fieldsNames.push("playMode");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PString);
        schema.fieldsNames.push("playSpeed");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PString);
        schema.fieldsNames.push("blendMode");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PString);
        schema.fieldsNames.push("color");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PString);
        schema.fieldsNames.push("color2");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PString);
        schema.fieldsNames.push("ignoreTwitch");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("rotation");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PString);
        schema.isFinal = hxbit.Serializer.isClassFinal(Marker.__clid);
        return schema;
    }

    public function unserializeInit(): Void {
    }

    public function unserialize(__ctx: hxbit.Serializer): Void {
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var4: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var40: Int = input2.get(inPos2);
        if (var40 == 128) {
            var40 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.cx = var40;
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos3: Int = __ctx.inPos;
        var var49: Int = inPos3;
        __ctx.inPos = inPos3 + 1;
        var var51: Int = input3.get(inPos3);
        if (var51 == 128) {
            var51 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.cy = var51;
        var input4: haxe.io.Bytes = __ctx.input;
        var inPos4: Int = __ctx.inPos;
        var var60: Int = inPos4;
        __ctx.inPos = inPos4 + 1;
        var var62: Int = input4.get(inPos4);
        if (var62 == 128) {
            var62 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var v0: String;
        if (var62 == 0) {
            v0 = null;
        } else {
            v0 = __ctx.input.getString(__ctx.inPos, var62 - 1, null);
            __ctx.inPos += var62 - 1;
        }
        this.kind = v0;
        var input5: haxe.io.Bytes = __ctx.input;
        var inPos5: Int = __ctx.inPos;
        var var77: Int = inPos5;
        __ctx.inPos = inPos5 + 1;
        var var79: Int = input5.get(inPos5);
        if (var79 == 128) {
            var79 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.width = var79;
        var input6: haxe.io.Bytes = __ctx.input;
        var inPos6: Int = __ctx.inPos;
        var var89: Int = inPos6;
        __ctx.inPos = inPos6 + 1;
        var var91: Int = input6.get(inPos6);
        if (var91 == 128) {
            var91 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.height = var91;
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.xr = float;
        var float2: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.yr = float2;
        var input7: haxe.io.Bytes = __ctx.input;
        var inPos7: Int = __ctx.inPos;
        var var111: Int = inPos7;
        __ctx.inPos = inPos7 + 1;
        var var113: Int = input7.get(inPos7);
        if (var113 == 128) {
            var113 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.dir = var113;
        var input8: haxe.io.Bytes = __ctx.input;
        var inPos8: Int = __ctx.inPos;
        var var122: Int = inPos8;
        __ctx.inPos = inPos8 + 1;
        var var124: Int = input8.get(inPos8);
        if (var124 == 128) {
            var124 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var var10: String;
        if (var124 == 0) {
            var10 = null;
        } else {
            var10 = __ctx.input.getString(__ctx.inPos, var124 - 1, null);
            __ctx.inPos += var124 - 1;
        }
        this.customId = var10;
        var input9: haxe.io.Bytes = __ctx.input;
        var inPos9: Int = __ctx.inPos;
        var var140: Int = inPos9;
        __ctx.inPos = inPos9 + 1;
        var var142: Int = input9.get(inPos9);
        if (var142 == 128) {
            var142 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var142 == 0) {
            v0 = null;
        } else {
            v0 = __ctx.input.getString(__ctx.inPos, var142 - 1, null);
            __ctx.inPos += var142 - 1;
        }
        this.mobId = v0;
        var input10: haxe.io.Bytes = __ctx.input;
        var inPos10: Int = __ctx.inPos;
        var var158: Int = inPos10;
        __ctx.inPos = inPos10 + 1;
        var var160: Int = input10.get(inPos10);
        if (var160 == 128) {
            var160 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var160 == 0) {
            v0 = null;
        } else {
            v0 = __ctx.input.getString(__ctx.inPos, var160 - 1, null);
            __ctx.inPos += var160 - 1;
        }
        this.itemId = v0;
        var input11: haxe.io.Bytes = __ctx.input;
        var inPos11: Int = __ctx.inPos;
        var var178: Int = inPos11;
        __ctx.inPos = inPos11 + 1;
        var var180: Int = input11.get(inPos11);
        if (var180 == 128) {
            var180 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var180 == 0) {
            v0 = null;
        } else {
            v0 = __ctx.input.getString(__ctx.inPos, var180 - 1, null);
            __ctx.inPos += var180 - 1;
        }
        this.lightId = v0;
        var input12: haxe.io.Bytes = __ctx.input;
        var inPos12: Int = __ctx.inPos;
        var var198: Int = inPos12;
        __ctx.inPos = inPos12 + 1;
        var var200: Int = input12.get(inPos12);
        if (var200 == 128) {
            var200 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var200 == 0) {
            v0 = null;
        } else {
            v0 = __ctx.input.getString(__ctx.inPos, var200 - 1, null);
            __ctx.inPos += var200 - 1;
        }
        this.levelId = v0;
        var input13: haxe.io.Bytes = __ctx.input;
        var inPos13: Int = __ctx.inPos;
        var var218: Int = inPos13;
        __ctx.inPos = inPos13 + 1;
        var var220: Int = input13.get(inPos13);
        if (var220 == 128) {
            var220 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var220 == 0) {
            v0 = null;
        } else {
            v0 = __ctx.input.getString(__ctx.inPos, var220 - 1, null);
            __ctx.inPos += var220 - 1;
        }
        this.layerId = v0;
        var input14: haxe.io.Bytes = __ctx.input;
        var inPos14: Int = __ctx.inPos;
        var var238: Int = inPos14;
        __ctx.inPos = inPos14 + 1;
        var var240: Int = input14.get(inPos14);
        if (var240 == 128) {
            var240 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var var12: String;
        if (var240 == 0) {
            var12 = null;
        } else {
            var12 = __ctx.input.getString(__ctx.inPos, var240 - 1, null);
            __ctx.inPos += var240 - 1;
        }
        this.offset = var12;
        var input15: haxe.io.Bytes = __ctx.input;
        var inPos15: Int = __ctx.inPos;
        var var258: Int = inPos15;
        __ctx.inPos = inPos15 + 1;
        var var260: Int = input15.get(inPos15);
        if (var260 == 128) {
            var260 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var var20: String;
        if (var260 == 0) {
            var20 = null;
        } else {
            var20 = __ctx.input.getString(__ctx.inPos, var260 - 1, null);
            __ctx.inPos += var260 - 1;
        }
        this.playMode = var20;
        var input16: haxe.io.Bytes = __ctx.input;
        var inPos16: Int = __ctx.inPos;
        var var276: Int = inPos16;
        __ctx.inPos = inPos16 + 1;
        var var278: Int = input16.get(inPos16);
        if (var278 == 128) {
            var278 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var var23: String;
        if (var278 == 0) {
            var23 = null;
        } else {
            var23 = __ctx.input.getString(__ctx.inPos, var278 - 1, null);
            __ctx.inPos += var278 - 1;
        }
        this.playSpeed = var23;
        var input17: haxe.io.Bytes = __ctx.input;
        var inPos17: Int = __ctx.inPos;
        var var294: Int = inPos17;
        __ctx.inPos = inPos17 + 1;
        var var296: Int = input17.get(inPos17);
        if (var296 == 128) {
            var296 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var var26: String;
        if (var296 == 0) {
            var26 = null;
        } else {
            var26 = __ctx.input.getString(__ctx.inPos, var296 - 1, null);
            __ctx.inPos += var296 - 1;
        }
        this.blendMode = var26;
        var input18: haxe.io.Bytes = __ctx.input;
        var inPos18: Int = __ctx.inPos;
        var var312: Int = inPos18;
        __ctx.inPos = inPos18 + 1;
        var var314: Int = input18.get(inPos18);
        if (var314 == 128) {
            var314 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var var29: String;
        if (var314 == 0) {
            var29 = null;
        } else {
            var29 = __ctx.input.getString(__ctx.inPos, var314 - 1, null);
            __ctx.inPos += var314 - 1;
        }
        this.color = var29;
        var input19: haxe.io.Bytes = __ctx.input;
        var inPos19: Int = __ctx.inPos;
        var var330: Int = inPos19;
        __ctx.inPos = inPos19 + 1;
        var var332: Int = input19.get(inPos19);
        if (var332 == 128) {
            var332 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var var32: String;
        if (var332 == 0) {
            var32 = null;
        } else {
            var32 = __ctx.input.getString(__ctx.inPos, var332 - 1, null);
            __ctx.inPos += var332 - 1;
        }
        this.color2 = var32;
        var input20: haxe.io.Bytes = __ctx.input;
        var inPos20: Int = __ctx.inPos++;
        this.ignoreTwitch = input20.get(inPos20) != 0;
        var input21: haxe.io.Bytes = __ctx.input;
        var inPos21: Int = __ctx.inPos;
        var var354: Int = inPos21;
        __ctx.inPos = inPos21 + 1;
        var var356: Int = input21.get(inPos21);
        if (var356 == 128) {
            var356 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var var35: String;
        if (var356 == 0) {
            var35 = null;
        } else {
            var35 = __ctx.input.getString(__ctx.inPos, var356 - 1, null);
            __ctx.inPos += var356 - 1;
        }
        this.rotation = var35;
    }
}

class MerchantData implements hxbit.Serializable {
    public static var __clid: Int = hxbit.Serializer.registerClass(MerchantData);

    public var type: MerchantType;
    public var items: Array<{ @:optional var cat: String; @:optional var i: tool.InventItem; @:optional var oldCat: Null<Int>; var p: Int; }>;
    public var isMimic: Bool;
    public var __uid: Int;

    public function new(type: MerchantType, items: Array<{ @:optional var cat: String; @:optional var i: tool.InventItem; @:optional var oldCat: Null<Int>; var p: Int; }>, isMimic: Null<Bool>) {
        var var9: Int = hxbit.Serializer.SEQ << 24;
        var var12: Int = hxbit.Serializer.UID + 1;
        hxbit.Serializer.UID = var12;
        this.__uid = var9 | var12;
        this.type = type;
        this.items = items;
        if (isMimic != null) {
            this.isMimic = cast(isMimic, Bool);
        }
    }

    public function getCLID(): Int {
        return MerchantData.__clid;
    }

    public function serialize(__ctx: hxbit.Serializer): Void {
        hxbit.enumSer.Macros.Level_MerchantType.doSerialize(__ctx, this.type);
        var items2: Array<{ @:optional var cat: String; @:optional var i: tool.InventItem; @:optional var oldCat: Null<Int>; var p: Int; }> = cast this.items;
        if (items2 == null) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = 0;
        } else {
            var var29: Int = items2.length + 1;
            if (var29 >= 0 && var29 < 128) {
                var out3: haxe.io.BytesBuffer;
                out3 = __ctx.out;
                if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                    (@:privateAccess out3.__expand(0));
                }
                var b3: hl.Bytes;
                b3 = (@:privateAccess out3.b);
                var pos3: Int;
                pos3 = (@:privateAccess out3.pos);
                @:privateAccess out3.pos = pos3 + 1;
                b3[pos3] = var29;
            } else {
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
                b4[pos4] = 128;
                var out5: haxe.io.BytesBuffer;
                out5 = __ctx.out;
                if ((@:privateAccess out5.size) < (@:privateAccess out5.pos) + 4) {
                    (@:privateAccess out5.__expand(0));
                }
                (@:privateAccess out5.b).setI32((@:privateAccess out5.pos), var29);
                @:privateAccess out5.pos += 4;
            }
            for (var11 in items2) {
                if (var11 == null) {
                    var out6: haxe.io.BytesBuffer;
                    out6 = __ctx.out;
                    if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
                        (@:privateAccess out6.__expand(0));
                    }
                    var b5: hl.Bytes;
                    b5 = (@:privateAccess out6.b);
                    var pos5: Int;
                    pos5 = (@:privateAccess out6.pos);
                    @:privateAccess out6.pos = pos5 + 1;
                    b5[pos5] = 0;
                } else {
                    var var71: Int;
                    var71 = 0;
                    if (var11.cat != null) {
                        var71 = var71 | 1;
                    }
                    if (var11.i != null) {
                        var71 = var71 | 2;
                    }
                    if (var11.oldCat != null) {
                        var71 = var71 | 4;
                    }
                    var var79: Int;
                    var79 = var71 + 1;
                    if (var71 + 1 >= 0 && var71 + 1 < 128) {
                        var out7: haxe.io.BytesBuffer;
                        out7 = __ctx.out;
                        if ((@:privateAccess out7.pos) == (@:privateAccess out7.size)) {
                            (@:privateAccess out7.__expand(0));
                        }
                        var b6: hl.Bytes;
                        b6 = (@:privateAccess out7.b);
                        var pos6: Int;
                        pos6 = (@:privateAccess out7.pos);
                        @:privateAccess out7.pos = pos6 + 1;
                        b6[pos6] = var79;
                    } else {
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
                        b7[pos7] = 128;
                        var out9: haxe.io.BytesBuffer;
                        out9 = __ctx.out;
                        if ((@:privateAccess out9.size) < (@:privateAccess out9.pos) + 4) {
                            (@:privateAccess out9.__expand(0));
                        }
                        (@:privateAccess out9.b).setI32((@:privateAccess out9.pos), var79);
                        @:privateAccess out9.pos += 4;
                    }
                    if (var71 & 1 != 0) {
                        var cat2: String;
                        cat2 = var11.cat;
                        if (cat2 == null) {
                            var out10: haxe.io.BytesBuffer;
                            out10 = __ctx.out;
                            if ((@:privateAccess out10.pos) == (@:privateAccess out10.size)) {
                                (@:privateAccess out10.__expand(0));
                            }
                            var b8: hl.Bytes;
                            b8 = (@:privateAccess out10.b);
                            var pos8: Int;
                            pos8 = (@:privateAccess out10.pos);
                            @:privateAccess out10.pos = pos8 + 1;
                            b8[pos8] = 0;
                        } else {
                            var ofString2: haxe.io.Bytes;
                            ofString2 = haxe.io.Bytes.ofString(cat2, null);
                            var var123: Int;
                            var123 = ofString2.length + 1;
                            if (var123 >= 0 && var123 < 128) {
                                var out11: haxe.io.BytesBuffer;
                                out11 = __ctx.out;
                                if ((@:privateAccess out11.pos) == (@:privateAccess out11.size)) {
                                    (@:privateAccess out11.__expand(0));
                                }
                                var b9: hl.Bytes;
                                b9 = (@:privateAccess out11.b);
                                var pos9: Int;
                                pos9 = (@:privateAccess out11.pos);
                                @:privateAccess out11.pos = pos9 + 1;
                                b9[pos9] = var123;
                            } else {
                                var out12: haxe.io.BytesBuffer;
                                out12 = __ctx.out;
                                if ((@:privateAccess out12.pos) == (@:privateAccess out12.size)) {
                                    (@:privateAccess out12.__expand(0));
                                }
                                var b10: hl.Bytes;
                                b10 = (@:privateAccess out12.b);
                                var pos10: Int;
                                pos10 = (@:privateAccess out12.pos);
                                @:privateAccess out12.pos = pos10 + 1;
                                b10[pos10] = 128;
                                var out13: haxe.io.BytesBuffer;
                                out13 = __ctx.out;
                                if ((@:privateAccess out13.size) < (@:privateAccess out13.pos) + 4) {
                                    (@:privateAccess out13.__expand(0));
                                }
                                (@:privateAccess out13.b).setI32((@:privateAccess out13.pos), var123);
                                @:privateAccess out13.pos += 4;
                            }
                            (@:privateAccess __ctx.out.__add((@:privateAccess ofString2.b), 0, ofString2.length));
                        }
                    }
                    if (var71 & 2 != 0) {
                        __ctx.addKnownRef(var11.i);
                    }
                    if (var71 & 4 != 0) {
                        if (var11.oldCat == null) {
                            var out14: haxe.io.BytesBuffer;
                            out14 = __ctx.out;
                            if ((@:privateAccess out14.pos) == (@:privateAccess out14.size)) {
                                (@:privateAccess out14.__expand(0));
                            }
                            var b11: hl.Bytes;
                            b11 = (@:privateAccess out14.b);
                            var pos11: Int;
                            pos11 = (@:privateAccess out14.pos);
                            @:privateAccess out14.pos = pos11 + 1;
                            b11[pos11] = 0;
                        } else {
                            var out15: haxe.io.BytesBuffer;
                            out15 = __ctx.out;
                            if ((@:privateAccess out15.pos) == (@:privateAccess out15.size)) {
                                (@:privateAccess out15.__expand(0));
                            }
                            var b12: hl.Bytes;
                            b12 = (@:privateAccess out15.b);
                            var pos12: Int;
                            pos12 = (@:privateAccess out15.pos);
                            @:privateAccess out15.pos = pos12 + 1;
                            b12[pos12] = 1;
                            var oldCat2: Int;
                            oldCat2 = cast(var11.oldCat, Int);
                            if (oldCat2 >= 0 && oldCat2 < 128) {
                                var out16: haxe.io.BytesBuffer;
                                out16 = __ctx.out;
                                if ((@:privateAccess out16.pos) == (@:privateAccess out16.size)) {
                                    (@:privateAccess out16.__expand(0));
                                }
                                var b13: hl.Bytes;
                                b13 = (@:privateAccess out16.b);
                                var pos13: Int;
                                pos13 = (@:privateAccess out16.pos);
                                @:privateAccess out16.pos = pos13 + 1;
                                b13[pos13] = oldCat2;
                            } else {
                                var out17: haxe.io.BytesBuffer;
                                out17 = __ctx.out;
                                if ((@:privateAccess out17.pos) == (@:privateAccess out17.size)) {
                                    (@:privateAccess out17.__expand(0));
                                }
                                var b14: hl.Bytes;
                                b14 = (@:privateAccess out17.b);
                                var pos14: Int;
                                pos14 = (@:privateAccess out17.pos);
                                @:privateAccess out17.pos = pos14 + 1;
                                b14[pos14] = 128;
                                var out18: haxe.io.BytesBuffer;
                                out18 = __ctx.out;
                                if ((@:privateAccess out18.size) < (@:privateAccess out18.pos) + 4) {
                                    (@:privateAccess out18.__expand(0));
                                }
                                (@:privateAccess out18.b).setI32((@:privateAccess out18.pos), oldCat2);
                                @:privateAccess out18.pos += 4;
                            }
                        }
                    }
                    var p2: Int;
                    p2 = var11.p;
                    if (p2 >= 0 && p2 < 128) {
                        var out19: haxe.io.BytesBuffer;
                        out19 = __ctx.out;
                        if ((@:privateAccess out19.pos) == (@:privateAccess out19.size)) {
                            (@:privateAccess out19.__expand(0));
                        }
                        var b15: hl.Bytes;
                        b15 = (@:privateAccess out19.b);
                        var pos15: Int;
                        pos15 = (@:privateAccess out19.pos);
                        @:privateAccess out19.pos = pos15 + 1;
                        b15[pos15] = p2;
                    } else {
                        var out20: haxe.io.BytesBuffer;
                        out20 = __ctx.out;
                        if ((@:privateAccess out20.pos) == (@:privateAccess out20.size)) {
                            (@:privateAccess out20.__expand(0));
                        }
                        var b16: hl.Bytes;
                        b16 = (@:privateAccess out20.b);
                        var pos16: Int;
                        pos16 = (@:privateAccess out20.pos);
                        @:privateAccess out20.pos = pos16 + 1;
                        b16[pos16] = 128;
                        var out21: haxe.io.BytesBuffer;
                        out21 = __ctx.out;
                        if ((@:privateAccess out21.size) < (@:privateAccess out21.pos) + 4) {
                            (@:privateAccess out21.__expand(0));
                        }
                        (@:privateAccess out21.b).setI32((@:privateAccess out21.pos), p2);
                        @:privateAccess out21.pos += 4;
                    }
                }
            }
        }
        var var247: Int = (this.isMimic ? 1 : 0);
        var out22: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out22.pos) == (@:privateAccess out22.size)) {
            (@:privateAccess out22.__expand(0));
        }
        var b17: hl.Bytes = (@:privateAccess out22.b);
        var pos17: Int = (@:privateAccess out22.pos);
        @:privateAccess out22.pos = pos17 + 1;
        b17[pos17] = var247;
    }

    public function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = new hxbit.Schema();
        schema.fieldsNames.push("type");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PEnum("level.MerchantType"));
        schema.fieldsNames.push("items");
        var schemaFieldsTypes: Array<hxbit.PropTypeDesc> = cast schema.fieldsTypes;
        var var8: hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }> = new hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }>(4);
        var8[0] = cast { name: "cat", opt: true, type: hxbit.PropTypeDesc.PString };
        var8[1] = cast { name: "i", opt: false, type: hxbit.PropTypeDesc.PSerializable("tool.InventItem") };
        var8[2] = cast { name: "oldCat", opt: true, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PInt : Dynamic)) };
        var8[3] = cast { name: "p", opt: false, type: hxbit.PropTypeDesc.PInt };
        schemaFieldsTypes.push(hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PObj(cast hl.types.ArrayObj.alloc(var8)) : Dynamic)));
        schema.fieldsNames.push("isMimic");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.isFinal = hxbit.Serializer.isClassFinal(MerchantData.__clid);
        return schema;
    }

    public function unserializeInit(): Void {
    }

    public function unserialize(__ctx: hxbit.Serializer): Void {
        var __e: MerchantType = hxbit.enumSer.Macros.Level_MerchantType.doUnserialize(__ctx);
        this.type = __e;
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var6: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var32: Int = input2.get(inPos2);
        if (var32 == 128) {
            var32 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var var9: Array<{ @:optional var cat: String; @:optional var i: tool.InventItem; @:optional var oldCat: Null<Int>; var p: Int; }>;
        if (var32 == 0) {
            var9 = null;
        } else {
            var9 = ([] : Array<{ @:optional var cat: String; @:optional var i: tool.InventItem; @:optional var oldCat: Null<Int>; var p: Int; }>);
            var var43: Int = var32 - 1;
            for (var12 in 0...var43) {
                var input3: haxe.io.Bytes;
                input3 = __ctx.input;
                var inPos3: Int;
                inPos3 = __ctx.inPos;
                var var14: Int;
                var14 = inPos3;
                __ctx.inPos = inPos3 + 1;
                var var46: Int;
                var46 = input3.get(inPos3);
                if (var46 == 128) {
                    var46 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                var e0: { @:optional var cat: String; @:optional var i: tool.InventItem; @:optional var oldCat: Null<Int>; var p: Int; };
                if (var46 == 0) {
                    e0 = null;
                } else {
                    var var54: Int;
                    var54 = var46 - 1;
                    var var18: Null<Int>;
                    var18 = null;
                    var var19: tool.InventItem;
                    var19 = null;
                    var var20: String;
                    var20 = null;
                    if (var54 & 1 != 0) {
                        var input4: haxe.io.Bytes;
                        input4 = __ctx.input;
                        var inPos4: Int;
                        inPos4 = __ctx.inPos;
                        var var60: Int;
                        var60 = inPos4;
                        __ctx.inPos = inPos4 + 1;
                        var var62: Int;
                        var62 = input4.get(inPos4);
                        if (var62 == 128) {
                            var62 = __ctx.input.getInt32(__ctx.inPos);
                            __ctx.inPos += 4;
                        }
                        var var23: String;
                        if (var62 == 0) {
                            var23 = null;
                        } else {
                            var23 = __ctx.input.getString(__ctx.inPos, var62 - 1, null);
                            __ctx.inPos += var62 - 1;
                        }
                        var20 = var23;
                    }
                    if (var54 & 2 != 0) {
                        var19 = (cast __ctx.getRef(tool.InventItem, tool.InventItem.__clid) : tool.InventItem);
                    }
                    if (var54 & 4 != 0) {
                        var input5: haxe.io.Bytes;
                        input5 = __ctx.input;
                        var inPos5: Int;
                        inPos5 = __ctx.inPos;
                        var var84: Int;
                        var84 = inPos5;
                        __ctx.inPos = inPos5 + 1;
                        var get2: Int;
                        get2 = input5.get(inPos5);
                        if (get2 == 0) {
                            var18 = null;
                        } else {
                            var input6: haxe.io.Bytes;
                            input6 = __ctx.input;
                            var inPos6: Int;
                            inPos6 = __ctx.inPos;
                            var var90: Int;
                            var90 = inPos6;
                            __ctx.inPos = inPos6 + 1;
                            var var92: Int;
                            var92 = input6.get(inPos6);
                            if (var92 == 128) {
                                var92 = __ctx.input.getInt32(__ctx.inPos);
                                __ctx.inPos += 4;
                            }
                            var18 = var92;
                        }
                    }
                    var input7: haxe.io.Bytes;
                    input7 = __ctx.input;
                    var inPos7: Int;
                    inPos7 = __ctx.inPos;
                    var var103: Int;
                    var103 = inPos7;
                    __ctx.inPos = inPos7 + 1;
                    var var105: Int;
                    var105 = input7.get(inPos7);
                    if (var105 == 128) {
                        var105 = __ctx.input.getInt32(__ctx.inPos);
                        __ctx.inPos += 4;
                    }
                    e0 = { cat: var20, i: var19, oldCat: var18, p: var105 };
                }
                var9[var12] = e0;
            }
        }
        this.items = var9;
        var input8: haxe.io.Bytes = __ctx.input;
        var inPos8: Int = __ctx.inPos++;
        this.isMimic = input8.get(inPos8) != 0;
    }
}

class SpotFlags implements hxbit.Serializable {
    public static var __clid: Int = hxbit.Serializer.registerClass(SpotFlags);

    public var low: Int;
    public var high: Int;
    public var __uid: Int;

    public function new(h: Int = 0, l: Int = 0) {
        var var9: Int = hxbit.Serializer.SEQ << 24;
        var var12: Int = hxbit.Serializer.UID + 1;
        hxbit.Serializer.UID = var12;
        this.__uid = var9 | var12;
        this.high = h;
        this.low = l;
    }

    public function getCLID(): Int {
        return SpotFlags.__clid;
    }

    public function serialize(__ctx: hxbit.Serializer): Void {
        var low2: Int = this.low;
        if (low2 >= 0 && low2 < 128) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = low2;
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
            (@:privateAccess out4.b).setI32((@:privateAccess out4.pos), low2);
            @:privateAccess out4.pos += 4;
        }
        var high2: Int = this.high;
        if (high2 >= 0 && high2 < 128) {
            var out5: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out5.pos) == (@:privateAccess out5.size)) {
                (@:privateAccess out5.__expand(0));
            }
            var b4: hl.Bytes = (@:privateAccess out5.b);
            var pos4: Int = (@:privateAccess out5.pos);
            @:privateAccess out5.pos = pos4 + 1;
            b4[pos4] = high2;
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
            (@:privateAccess out7.b).setI32((@:privateAccess out7.pos), high2);
            @:privateAccess out7.pos += 4;
        }
    }

    public function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = new hxbit.Schema();
        schema.fieldsNames.push("low");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("high");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.isFinal = hxbit.Serializer.isClassFinal(SpotFlags.__clid);
        return schema;
    }

    public function unserializeInit(): Void {
    }

    public function unserialize(__ctx: hxbit.Serializer): Void {
        var var9: Int = __ctx.input.get(__ctx.inPos++);
        if (var9 == 128) {
            var9 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.low = var9;
        var var20: Int = __ctx.input.get(__ctx.inPos++);
        if (var20 == 128) {
            var20 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.high = var20;
    }
}
