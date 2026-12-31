// This file has been completely decompiled.
package level;

import level.LevelMap;
import level.LevelTypes.Marker;
import level.LevelTypes.MerchantData;
import level.LevelTypes.Mob;
import level.LevelTypes.RoomLink;
import level.MerchantType;
import level.Platform;
import level.RoomFlag;
import level.RoomLinkType;
import level.RoomLoot;
import level.ZDoorContentClue;
import level.ZDoorType;

class Room implements hxbit.Serializable {
    public static var sanctuaryTypes: Array<String> = ["Shop", "TubeEntrance", "SpecialPauseGameTime"];

    @:s public var id: Int;
    @:s public var rType: String;
    @:s public var rGroup: Int;
    @:s public var rTemplate: String;
    @:s public var revealed: Bool;
    @:s public var x: Int;
    @:s public var y: Int;
    @:s public var wid: Int;
    @:s public var hei: Int;
    @:s public var map: LevelMap;
    @:s public var markers: Array<Marker>;
    @:s public var tplName: String;
    @:s public var name: String;
    @:s public var parent: Room;
    @:s public var children: Array<Room>;
    @:s public var links: Array<RoomLink>;
    @:s public var flags: hxbit.EnumFlagsProxy<level.RoomFlag>;
    @:s public var spawnDistance: Int;
    @:s public var metaGates: Array<String>;
    @:s public var exitLevel: String;
    @:s public var exitName: String;
    @:s public var exitColor: Null<Int>;
    @:s public var isZChild: Bool;
    @:s public var zLinks: Array<{ @:optional var contentClue: level.ZDoorContentClue; var doorId: String; var id: Int; var map: level.LevelMap; }>;
    @:s public var npcs: Array<NpcId>;
    @:s public var mobs: Array<Mob>;
    @:s public var loots: Array<RoomLoot>;
    @:s public var secretLevels: Array<tool.InventItem>;
    @:s public var merchant: MerchantData;
    @:s public var genData: { @:optional var altarItemGroup: Null<Int>; @:optional var brLegendaryMultiTreasure: Null<Bool>; @:optional var broken: Null<Bool>; @:optional var cells: Null<Int>; @:optional var doorCost: Null<Int>; @:optional var doorCurse: Null<Int>; @:optional var flaskRefill: Null<Bool>; @:optional var forcePauseTimer: Null<Bool>; @:optional var forcedMerchantType: MerchantType; @:optional var isCliffPath: Null<Bool>; @:optional var itemInWall: String; @:optional var itemLevelBonus: Null<Int>; @:optional var killsMultiTreasure: Null<Bool>; @:optional var locked: Null<Bool>; @:optional var maxPerks: Null<Int>; @:optional var mins: Null<Float>; @:optional var noHealingShop: Null<Bool>; @:optional var shouldBeFlipped: Null<Bool>; @:optional var specificBiome: String; @:optional var subTeleportTo: Null<Int>; @:optional var timedMultiTreasure: Null<Bool>; @:optional var zDoorLock: Null<Bool>; @:optional var zDoorType: ZDoorType; };
    public var platforms: Array<Platform> = ([] : Array<Platform>);

    public function new(map: LevelMap, id: Int, templateId: String, type: String, group: Int) {
        this.map = map;
        this.rTemplate = templateId;
        this.id = id;
        this.rType = type;
        this.rGroup = group;
        this.mobs = ([] : Array<Mob>);
        this.markers = ([] : Array<Marker>);
        this.links = ([] : Array<RoomLink>);
        this.loots = ([] : Array<RoomLoot>);
        this.metaGates = ([] : Array<String>);
        this.npcs = ([] : Array<NpcId>);
        this.revealed = false;
        this.exitLevel = null;
        this.exitName = null;
        this.exitColor = null;
        this.secretLevels = ([] : Array<tool.InventItem>);
        this.genData = {};
    }

    public function getShortTplName(): String {
        var r: EReg = new EReg("[a-z_-]+([0-9]+)", "gi");
        if (r.match(this.tplName)) {
            return this.tplName.charAt(0) + r.matched(1);
        }
        return this.tplName.substr(0, 2);
    }

    public function toString(): String {
        var fbuf: String = "";
        for (f in Type.allEnums(RoomFlag)) {
            if (this.flags.toInt() & 1 << Type.enumIndex(f) != 0) {
                fbuf = fbuf + Std.string(f) + ",";
            }
        }
        return '${this.tplName} #${this.id} (${this.rType}, dist=${this.spawnDistance}, flags=$fbuf, name=${this.name})';
    }

    public function getMarkersOfType(type: String): Array<Marker> {
        var var2: Array<Marker> = ([] : Array<Marker>);
        for (var9 in this.markers) {
            if (var9.kind == type) {
                var2.push(var9);
            }
        }
        return var2;
    }

    public function getMarker(type: String, customId: String, required: Bool = true): Marker {
        for (m in this.markers) {
            if (m.kind == type && (customId == null || m.customId == customId)) {
                return m;
            }
        }
        if (required) {
            var var16: String = "No marker found for " + type;
            var var12: String = (customId == null ? "" : "/" + customId);
            throw var16 + var12 + " in " + Std.string(this);
        }
        return null;
    }

    public function getMarkerRect(type: String, customId: String, required: Bool = true): tool.CRect {
        var m: Marker = this.getMarker(type, customId, required);
        if (m != null) {
            return new tool.CRect(this.x + m.cx, this.y + m.cy, m.width, m.height);
        }
        return null;
    }

    public function getMarkerRects(type: String, customId: String): Array<tool.CRect> {
        var out: Array<tool.CRect> = ([] : Array<tool.CRect>);
        for (m in this.markers) {
            if (m.kind == type && (customId == null || m.customId == customId)) {
                out.push(new tool.CRect(this.x + m.cx, this.y + m.cy, m.width, m.height));
            }
        }
        return out;
    }

    public function getMarkerCenterByType(type: String, customId: String): tool.CPoint {
        for (m in this.markers) {
            if (m.kind == type && (customId == null || m.customId == customId)) {
                return this.getMarkerCenter(m);
            }
        }
        var var15: String = "No marker found for " + type;
        var var10: String = (customId == null ? "" : "/" + customId);
        throw var15 + var10 + " in " + Std.string(this);
    }

    public function getMarkerCenter(m: Marker): tool.CPoint {
        if (m == null) {
            return null;
        }
        return new tool.CPoint(this.x + m.cx + (m.width >> 1), this.y + m.cy + m.height - 1);
    }

    public function getMarkerOfTypeAt(type: String, cx: Int, cy: Int): Marker {
        for (m in this.getMarkersOfType(type)) {
            if (cx >= this.x + m.cx && cx < this.x + m.cx + m.width && cy >= this.y + m.cy && cy < this.y + m.cy + m.height) {
                return m;
            }
        }
        return null;
    }

    public function hasMarkerAt(type: String, cx: Int, cy: Int): Bool {
        for (m in this.getMarkersOfType(type)) {
            if (cx >= this.x + m.cx && cx < this.x + m.cx + m.width && cy >= this.y + m.cy && cy < this.y + m.cy + m.height) {
                return true;
            }
        }
        return false;
    }

    public function hasMarker(type: String, customId: String): Bool {
        for (m in this.markers) {
            if (m.kind == type && (customId == null || m.customId == customId)) {
                return true;
            }
        }
        return false;
    }

    public function isConnected(r: Room): Bool {
        if (r != null && this.parent != null) {
            if (this.parent != r && r.parent != this) {
                return false;
            }
            return true;
        }
        return false;
    }

    public function getEnter(): RoomLink {
        for (l in this.links) {
            if (l.type == RoomLinkType.Enter) {
                return l;
            }
        }
        return null;
    }

    public function calcDistanceCond(cond: ((Room) -> Bool)): Int {
        if (cond(this)) {
            return 0;
        }
        var stack: Array<Room> = [this];
        var gstack: Array<Room> = [this];
        var l: Int = 0;
        while (stack.length > 0) {
            var nstack: Array<Room> = ([] : Array<Room>);
            for (e in stack) {
                if (cond(e)) {
                    return l;
                }
                var eParent: Room;
                eParent = e.parent;
                if (eParent != null && gstack.indexOf(eParent, null) < 0) {
                    gstack.push(eParent);
                    nstack.push(eParent);
                }
                for (c in e.children) {
                    if (c != null && gstack.indexOf(c, null) < 0) {
                        gstack.push(c);
                        nstack.push(c);
                    }
                }
            }
            stack = nstack;
            l++;
        }
        return -1;
    }

    public function hasParents(type: String, includeSelf: Bool): Bool {
        return includeSelf && this.rType == type || this.countParents(type) > 0;
    }

    public function isInZBranch(): Bool {
        var n: Room = this;
        while (n != null) {
            if (n.isZChild) {
                return true;
            }
            n = n.parent;
        }
        return false;
    }

    public function getZParent(): Room {
        if (!this.isZChild || this.zLinks.length == 0) {
            return null;
        }
        var link: { var contentClue: ZDoorContentClue; var doorId: String; var id: Int; var map: LevelMap; } = this.zLinks[0];
        var target: Room = null;
        for (r in link.map.rooms) {
            for (l in (cast r.zLinks : Array<{ var contentClue: ZDoorContentClue; var doorId: String; var id: Int; var map: LevelMap; }>)) {
                if (l.id == link.id) {
                    target = r;
                    break;
                }
            }
            if (target != null) {
                break;
            }
        }
        return target;
    }

    public function countParents(type: String): Int {
        var n: Int = 0;
        var r: Room = this.parent;
        while (r != null) {
            if (r.rType == type) {
                n++;
            }
            if (r.parent == null && r.isZChild) {
                r = r.getZParent();
            } else {
                r = r.parent;
            }
        }
        return n;
    }

    public function isSanctuary(): Bool {
        return Room.sanctuaryTypes.indexOf(this.rType, null) >= 0;
    }

    public function addPlatform(pf: Platform): Void {
        this.platforms.push(pf);
    }
}
