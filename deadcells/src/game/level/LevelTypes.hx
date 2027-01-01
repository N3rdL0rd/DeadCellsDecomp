// This file has been completely decompiled.
package level;

import level.MerchantType;
import level.Room;
import level.RoomLinkType;
import level.RoomNode;

typedef LevelShopItem = {
    @:optional var cat: String;
    var i: tool.InventItem;
    @:optional var oldCat: Null<Int>;
    var p: Int;
}

typedef ShopItem = {
    @:optional var cat: String;
    @:optional var i: tool.InventItem;
    @:optional var oldCat: Null<Int>;
    var p: Int;
}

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
        var h = (@:privateAccess placed.h);
        while (h != null) {
            var p2: Dynamic = h.item;
            var p: RoomRect = h.item;
            var next = h.next;
            h = h.next;
            if (this.canOverlap && p.canOverlap) {
                continue;
            }
            var fit: Bool = this.x + dx >= p.x + p.wid - 1
                || this.y + dy >= p.y + p.hei - 1
                || p.x >= this.x + dx + this.wid - 1
                || p.y >= this.y + dy + this.hei - 1;
            if (!fit) {
                ret = false;
                break;
            }
        }
        return ret;
    }
}

class RoomLink implements hxbit.Serializable {
    @:s public var cx: Int;
    @:s public var cy: Int;
    @:s public var type: RoomLinkType;
    @:s public var dir: Direction;
    @:s public var peer: Room;

    public function new(cx: Int, cy: Int, type: RoomLinkType, peer: Room, dir: Direction) {
        this.cx = cx;
        this.cy = cy;
        this.type = type;
        this.peer = peer;
        this.dir = dir;
    }
}

class Mob implements hxbit.Serializable {
    @:s public var cx: Int;
    @:s public var cy: Int;
    @:s public var kind: String;
    @:s public var dir: Null<Int>;
    @:s public var dmgTier: Int;
    @:s public var lifeTier: Int;
    @:s public var elite: Bool;
    @:s public var disableEliteSkill: Bool;
    @:s public var boss: Bool;
    @:s public var loots: Array<LootType>;
    @:s public var inShrine: Bool;
    @:s public var inEgg: Bool;
    @:s public var inStone: Bool;
    @:s public var outOfStoneInstantly: Bool;
    @:s public var carriedInfection: Int;
    @:s public var flawlessLoots: Array<LootType>;

    public function new(kind: String, cx: Int, cy: Int, dmgTier: Int, lifeTier: Int, elite: Null<Bool> = false) {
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
}

class Marker implements hxbit.Serializable {
    @:s public var cx: Int;
    @:s public var cy: Int;
    @:s public var kind: String;
    @:s public var width: Int;
    @:s public var height: Int;
    @:s public var xr: Float;
    @:s public var yr: Float;
    @:s public var dir: Int;
    @:s public var customId: String;
    @:s public var mobId: String;
    @:s public var itemId: String;
    @:s public var lightId: String;
    @:s public var levelId: String;
    @:s public var layerId: String;
    @:s public var offset: String;
    @:s public var playMode: String;
    @:s public var playSpeed: String;
    @:s public var blendMode: String;
    @:s public var color: String;
    @:s public var color2: String;
    @:s public var ignoreTwitch: Bool;
    @:s public var rotation: String;

    public function new(kind: String, cx: Int, cy: Int, width: Int, height: Int, xr: Float, yr: Float, dir: Int, customId: String, itemId: String, lightId: String, mobId: String, levelId: String, layerId: String, offset: String, playMode: String, playSpeed: String, blendMode: String, color: String, color2: String, ignoreTwitch: Bool, rotation: String) {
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
}

class MerchantData implements hxbit.Serializable {
    @:s public var type: MerchantType;
    @:s public var items: Array<LevelShopItem>;
    @:s public var isMimic: Bool;

    public function new(type: MerchantType, items: Array<ShopItem>, isMimic: Null<Bool>) {
        this.type = type;
        this.items = items;
        if (isMimic != null) {
            this.isMimic = cast(isMimic, Bool);
        }
    }
}

class SpotFlags implements hxbit.Serializable {
    @:s public var low: Int;
    @:s public var high: Int;

    public function new(h: Int = 0, l: Int = 0) {
        this.high = h;
        this.low = l;
    }
}
