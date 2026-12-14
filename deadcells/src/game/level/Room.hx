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
    public static var sanctuaryTypes: Array<Dynamic> = ["Shop", "TubeEntrance", "SpecialPauseGameTime"];
    public static var __clid: Int = hxbit.Serializer.registerClass(Room);

    public var id: Int;
    public var rType: String;
    public var rGroup: Int;
    public var rTemplate: String;
    public var revealed: Bool;
    public var x: Int;
    public var y: Int;
    public var wid: Int;
    public var hei: Int;
    public var map: LevelMap;
    public var markers: Array<Marker>;
    public var tplName: String;
    public var name: String;
    public var parent: Room;
    public var children: Array<Room>;
    public var links: Array<RoomLink>;
    public var flags: hxbit.EnumFlagsProxy.EnumFlagsData;
    public var spawnDistance: Int;
    public var metaGates: Array<String>;
    public var exitLevel: String;
    public var exitName: String;
    public var exitColor: Null<Int>;
    public var isZChild: Bool;
    public var zLinks: Array<{ var contentClue: ZDoorContentClue; var doorId: String; var id: Int; var map: LevelMap; }>;
    public var npcs: Array<NpcId>;
    public var mobs: Array<Mob>;
    public var loots: Array<RoomLoot>;
    public var secretLevels: Array<tool.InventItem>;
    public var merchant: MerchantData;
    public var genData: { @:optional var altarItemGroup: Null<Int>; @:optional var brLegendaryMultiTreasure: Null<Bool>; @:optional var broken: Null<Bool>; @:optional var cells: Null<Int>; @:optional var doorCost: Null<Int>; @:optional var doorCurse: Null<Int>; @:optional var flaskRefill: Null<Bool>; @:optional var forcePauseTimer: Null<Bool>; @:optional var forcedMerchantType: MerchantType; @:optional var isCliffPath: Null<Bool>; @:optional var itemInWall: String; @:optional var itemLevelBonus: Null<Int>; @:optional var killsMultiTreasure: Null<Bool>; @:optional var locked: Null<Bool>; @:optional var maxPerks: Null<Int>; @:optional var mins: Null<Float>; @:optional var noHealingShop: Null<Bool>; @:optional var shouldBeFlipped: Null<Bool>; @:optional var specificBiome: String; @:optional var subTeleportTo: Null<Int>; @:optional var timedMultiTreasure: Null<Bool>; @:optional var zDoorLock: Null<Bool>; @:optional var zDoorType: ZDoorType; };
    public var platforms: Array<Platform>;
    public var __uid: Int;

    public function new(map: LevelMap, id: Int, templateId: String, type: String, group: Int) {
        var var18: Int = hxbit.Serializer.SEQ << 24;
        var var21: Int = hxbit.Serializer.UID + 1;
        hxbit.Serializer.UID = var21;
        this.__uid = var18 | var21;
        this.platforms = ([] : Array<Platform>);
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
            if (this.flags.value & 1 << Type.enumIndex(f) != 0) {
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
        var var12: String;
        for (m in this.markers) {
            if (m.kind == type && (customId == null || m.customId == customId)) {
                return m;
            }
        }
        if (required) {
            var var16: String = "No marker found for " + type;
            if (customId == null) {
                var12 = "";
            } else {
                var12 = "/" + customId;
            }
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
        var var10: String;
        for (m in this.markers) {
            if (m.kind == type && (customId == null || m.customId == customId)) {
                return this.getMarkerCenter(m);
            }
        }
        var var15: String = "No marker found for " + type;
        if (customId == null) {
            var10 = "";
        } else {
            var10 = "/" + customId;
        }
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
        var eParent: Room;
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

    public function getCLID(): Int {
        return Room.__clid;
    }

    public function serialize(__ctx: hxbit.Serializer): Void {
        var out6: haxe.io.BytesBuffer;
        var b5: hl.Bytes;
        var pos5: Int;
        var out7: haxe.io.BytesBuffer;
        var b6: hl.Bytes;
        var pos6: Int;
        var out8: haxe.io.BytesBuffer;
        var out13: haxe.io.BytesBuffer;
        var b10: hl.Bytes;
        var pos10: Int;
        var out14: haxe.io.BytesBuffer;
        var b11: hl.Bytes;
        var pos11: Int;
        var out15: haxe.io.BytesBuffer;
        var out30: haxe.io.BytesBuffer;
        var b22: hl.Bytes;
        var pos22: Int;
        var out31: haxe.io.BytesBuffer;
        var b23: hl.Bytes;
        var pos23: Int;
        var out32: haxe.io.BytesBuffer;
        var out34: haxe.io.BytesBuffer;
        var b25: hl.Bytes;
        var pos25: Int;
        var out35: haxe.io.BytesBuffer;
        var b26: hl.Bytes;
        var pos26: Int;
        var out36: haxe.io.BytesBuffer;
        var out38: haxe.io.BytesBuffer;
        var b28: hl.Bytes;
        var pos28: Int;
        var out39: haxe.io.BytesBuffer;
        var b29: hl.Bytes;
        var pos29: Int;
        var out40: haxe.io.BytesBuffer;
        var out42: haxe.io.BytesBuffer;
        var b31: hl.Bytes;
        var pos31: Int;
        var out43: haxe.io.BytesBuffer;
        var b32: hl.Bytes;
        var pos32: Int;
        var out44: haxe.io.BytesBuffer;
        var out46: haxe.io.BytesBuffer;
        var b34: hl.Bytes;
        var pos34: Int;
        var out47: haxe.io.BytesBuffer;
        var b35: hl.Bytes;
        var pos35: Int;
        var out48: haxe.io.BytesBuffer;
        var out56: haxe.io.BytesBuffer;
        var b41: hl.Bytes;
        var pos41: Int;
        var out57: haxe.io.BytesBuffer;
        var b42: hl.Bytes;
        var pos42: Int;
        var out58: haxe.io.BytesBuffer;
        var out59: haxe.io.BytesBuffer;
        var b43: hl.Bytes;
        var pos43: Int;
        var ofString6: haxe.io.Bytes;
        var length2: Int;
        var var693: Int;
        var out60: haxe.io.BytesBuffer;
        var b44: hl.Bytes;
        var pos44: Int;
        var out61: haxe.io.BytesBuffer;
        var b45: hl.Bytes;
        var pos45: Int;
        var out62: haxe.io.BytesBuffer;
        var pos46: Int;
        var b46: hl.Bytes;
        var pos47: Int;
        var pos48: Int;
        var out64: haxe.io.BytesBuffer;
        var b48: hl.Bytes;
        var pos50: Int;
        var out65: haxe.io.BytesBuffer;
        var b49: hl.Bytes;
        var pos51: Int;
        var out66: haxe.io.BytesBuffer;
        var out68: haxe.io.BytesBuffer;
        var b51: hl.Bytes;
        var pos53: Int;
        var out69: haxe.io.BytesBuffer;
        var b52: hl.Bytes;
        var pos54: Int;
        var out70: haxe.io.BytesBuffer;
        var out73: haxe.io.BytesBuffer;
        var b55: hl.Bytes;
        var pos57: Int;
        var out74: haxe.io.BytesBuffer;
        var b56: hl.Bytes;
        var pos58: Int;
        var out75: haxe.io.BytesBuffer;
        var out78: haxe.io.BytesBuffer;
        var b59: hl.Bytes;
        var pos61: Int;
        var out79: haxe.io.BytesBuffer;
        var b60: hl.Bytes;
        var pos62: Int;
        var out80: haxe.io.BytesBuffer;
        var out81: haxe.io.BytesBuffer;
        var b61: hl.Bytes;
        var pos63: Int;
        var var942: Int;
        var var952: Int;
        var out82: haxe.io.BytesBuffer;
        var b62: hl.Bytes;
        var pos64: Int;
        var out83: haxe.io.BytesBuffer;
        var b63: hl.Bytes;
        var pos65: Int;
        var out84: haxe.io.BytesBuffer;
        var pos66: Int;
        var b64: hl.Bytes;
        var pos67: Int;
        var pos68: Int;
        var doorId2: String;
        var out85: haxe.io.BytesBuffer;
        var b65: hl.Bytes;
        var pos69: Int;
        var ofString9: haxe.io.Bytes;
        var length3: Int;
        var var1003: Int;
        var out86: haxe.io.BytesBuffer;
        var b66: hl.Bytes;
        var pos70: Int;
        var out87: haxe.io.BytesBuffer;
        var b67: hl.Bytes;
        var pos71: Int;
        var out88: haxe.io.BytesBuffer;
        var pos72: Int;
        var b68: hl.Bytes;
        var pos73: Int;
        var pos74: Int;
        var id3: Int;
        var out89: haxe.io.BytesBuffer;
        var b69: hl.Bytes;
        var pos75: Int;
        var out90: haxe.io.BytesBuffer;
        var b70: hl.Bytes;
        var pos76: Int;
        var out91: haxe.io.BytesBuffer;
        var pos77: Int;
        var b71: hl.Bytes;
        var pos78: Int;
        var pos79: Int;
        var map2: LevelMap;
        var out93: haxe.io.BytesBuffer;
        var b73: hl.Bytes;
        var pos81: Int;
        var out94: haxe.io.BytesBuffer;
        var b74: hl.Bytes;
        var pos82: Int;
        var out95: haxe.io.BytesBuffer;
        var out97: haxe.io.BytesBuffer;
        var b76: hl.Bytes;
        var pos84: Int;
        var out98: haxe.io.BytesBuffer;
        var b77: hl.Bytes;
        var pos85: Int;
        var out99: haxe.io.BytesBuffer;
        var out101: haxe.io.BytesBuffer;
        var b79: hl.Bytes;
        var pos87: Int;
        var out102: haxe.io.BytesBuffer;
        var b80: hl.Bytes;
        var pos88: Int;
        var out103: haxe.io.BytesBuffer;
        var out105: haxe.io.BytesBuffer;
        var b82: hl.Bytes;
        var pos90: Int;
        var out106: haxe.io.BytesBuffer;
        var b83: hl.Bytes;
        var pos91: Int;
        var out107: haxe.io.BytesBuffer;
        var out109: haxe.io.BytesBuffer;
        var b85: hl.Bytes;
        var pos93: Int;
        var out110: haxe.io.BytesBuffer;
        var b86: hl.Bytes;
        var pos94: Int;
        var out111: haxe.io.BytesBuffer;
        var out112: haxe.io.BytesBuffer;
        var b87: hl.Bytes;
        var pos95: Int;
        var out113: haxe.io.BytesBuffer;
        var b88: hl.Bytes;
        var pos96: Int;
        var vAltarItemGroup: Int;
        var out114: haxe.io.BytesBuffer;
        var b89: hl.Bytes;
        var pos97: Int;
        var out115: haxe.io.BytesBuffer;
        var b90: hl.Bytes;
        var pos98: Int;
        var out116: haxe.io.BytesBuffer;
        var out117: haxe.io.BytesBuffer;
        var b91: hl.Bytes;
        var pos99: Int;
        var out118: haxe.io.BytesBuffer;
        var b92: hl.Bytes;
        var pos100: Int;
        var var1453: Int;
        var out119: haxe.io.BytesBuffer;
        var b93: hl.Bytes;
        var pos101: Int;
        var out120: haxe.io.BytesBuffer;
        var b94: hl.Bytes;
        var pos102: Int;
        var out121: haxe.io.BytesBuffer;
        var b95: hl.Bytes;
        var pos103: Int;
        var var1486: Int;
        var out122: haxe.io.BytesBuffer;
        var b96: hl.Bytes;
        var pos104: Int;
        var out123: haxe.io.BytesBuffer;
        var b97: hl.Bytes;
        var pos105: Int;
        var out124: haxe.io.BytesBuffer;
        var b98: hl.Bytes;
        var pos106: Int;
        var vCells: Int;
        var out125: haxe.io.BytesBuffer;
        var b99: hl.Bytes;
        var pos107: Int;
        var out126: haxe.io.BytesBuffer;
        var b100: hl.Bytes;
        var pos108: Int;
        var out127: haxe.io.BytesBuffer;
        var out128: haxe.io.BytesBuffer;
        var b101: hl.Bytes;
        var pos109: Int;
        var out129: haxe.io.BytesBuffer;
        var b102: hl.Bytes;
        var pos110: Int;
        var vDoorCost: Int;
        var out130: haxe.io.BytesBuffer;
        var b103: hl.Bytes;
        var pos111: Int;
        var out131: haxe.io.BytesBuffer;
        var b104: hl.Bytes;
        var pos112: Int;
        var out132: haxe.io.BytesBuffer;
        var out133: haxe.io.BytesBuffer;
        var b105: hl.Bytes;
        var pos113: Int;
        var out134: haxe.io.BytesBuffer;
        var b106: hl.Bytes;
        var pos114: Int;
        var vDoorCurse: Int;
        var out135: haxe.io.BytesBuffer;
        var b107: hl.Bytes;
        var pos115: Int;
        var out136: haxe.io.BytesBuffer;
        var b108: hl.Bytes;
        var pos116: Int;
        var out137: haxe.io.BytesBuffer;
        var out138: haxe.io.BytesBuffer;
        var b109: hl.Bytes;
        var pos117: Int;
        var out139: haxe.io.BytesBuffer;
        var b110: hl.Bytes;
        var pos118: Int;
        var var1681: Int;
        var out140: haxe.io.BytesBuffer;
        var b111: hl.Bytes;
        var pos119: Int;
        var out141: haxe.io.BytesBuffer;
        var b112: hl.Bytes;
        var pos120: Int;
        var out142: haxe.io.BytesBuffer;
        var b113: hl.Bytes;
        var pos121: Int;
        var var1714: Int;
        var out143: haxe.io.BytesBuffer;
        var b114: hl.Bytes;
        var pos122: Int;
        var out144: haxe.io.BytesBuffer;
        var b115: hl.Bytes;
        var pos123: Int;
        var out145: haxe.io.BytesBuffer;
        var b116: hl.Bytes;
        var pos124: Int;
        var var1751: Int;
        var out146: haxe.io.BytesBuffer;
        var b117: hl.Bytes;
        var pos125: Int;
        var vItemInWall: String;
        var out147: haxe.io.BytesBuffer;
        var b118: hl.Bytes;
        var pos126: Int;
        var ofString10: haxe.io.Bytes;
        var var1777: Int;
        var out148: haxe.io.BytesBuffer;
        var b119: hl.Bytes;
        var pos127: Int;
        var out149: haxe.io.BytesBuffer;
        var b120: hl.Bytes;
        var pos128: Int;
        var out150: haxe.io.BytesBuffer;
        var out151: haxe.io.BytesBuffer;
        var b121: hl.Bytes;
        var pos129: Int;
        var out152: haxe.io.BytesBuffer;
        var b122: hl.Bytes;
        var pos130: Int;
        var vItemLevelBonus: Int;
        var out153: haxe.io.BytesBuffer;
        var b123: hl.Bytes;
        var pos131: Int;
        var out154: haxe.io.BytesBuffer;
        var b124: hl.Bytes;
        var pos132: Int;
        var out155: haxe.io.BytesBuffer;
        var out156: haxe.io.BytesBuffer;
        var b125: hl.Bytes;
        var pos133: Int;
        var out157: haxe.io.BytesBuffer;
        var b126: hl.Bytes;
        var pos134: Int;
        var var1890: Int;
        var out158: haxe.io.BytesBuffer;
        var b127: hl.Bytes;
        var pos135: Int;
        var out159: haxe.io.BytesBuffer;
        var b128: hl.Bytes;
        var pos136: Int;
        var out160: haxe.io.BytesBuffer;
        var b129: hl.Bytes;
        var pos137: Int;
        var var1923: Int;
        var out161: haxe.io.BytesBuffer;
        var b130: hl.Bytes;
        var pos138: Int;
        var out162: haxe.io.BytesBuffer;
        var b131: hl.Bytes;
        var pos139: Int;
        var out163: haxe.io.BytesBuffer;
        var b132: hl.Bytes;
        var pos140: Int;
        var vMaxPerks: Int;
        var out164: haxe.io.BytesBuffer;
        var b133: hl.Bytes;
        var pos141: Int;
        var out165: haxe.io.BytesBuffer;
        var b134: hl.Bytes;
        var pos142: Int;
        var out166: haxe.io.BytesBuffer;
        var out167: haxe.io.BytesBuffer;
        var b135: hl.Bytes;
        var pos143: Int;
        var out168: haxe.io.BytesBuffer;
        var b136: hl.Bytes;
        var pos144: Int;
        var vMins: Float;
        var out169: haxe.io.BytesBuffer;
        var bytesAlignBuffer: hl.Bytes;
        var out170: haxe.io.BytesBuffer;
        var b137: hl.Bytes;
        var pos145: Int;
        var out171: haxe.io.BytesBuffer;
        var b138: hl.Bytes;
        var pos146: Int;
        var var2056: Int;
        var out172: haxe.io.BytesBuffer;
        var b139: hl.Bytes;
        var pos147: Int;
        var out173: haxe.io.BytesBuffer;
        var b140: hl.Bytes;
        var pos148: Int;
        var out174: haxe.io.BytesBuffer;
        var b141: hl.Bytes;
        var pos149: Int;
        var var2089: Int;
        var out175: haxe.io.BytesBuffer;
        var b142: hl.Bytes;
        var pos150: Int;
        var vSpecificBiome: String;
        var out176: haxe.io.BytesBuffer;
        var b143: hl.Bytes;
        var pos151: Int;
        var ofString11: haxe.io.Bytes;
        var var2115: Int;
        var out177: haxe.io.BytesBuffer;
        var b144: hl.Bytes;
        var pos152: Int;
        var out178: haxe.io.BytesBuffer;
        var b145: hl.Bytes;
        var pos153: Int;
        var out179: haxe.io.BytesBuffer;
        var out180: haxe.io.BytesBuffer;
        var b146: hl.Bytes;
        var pos154: Int;
        var out181: haxe.io.BytesBuffer;
        var b147: hl.Bytes;
        var pos155: Int;
        var vSubTeleportTo: Int;
        var out182: haxe.io.BytesBuffer;
        var b148: hl.Bytes;
        var pos156: Int;
        var out183: haxe.io.BytesBuffer;
        var b149: hl.Bytes;
        var pos157: Int;
        var out184: haxe.io.BytesBuffer;
        var out185: haxe.io.BytesBuffer;
        var b150: hl.Bytes;
        var pos158: Int;
        var out186: haxe.io.BytesBuffer;
        var b151: hl.Bytes;
        var pos159: Int;
        var var2228: Int;
        var out187: haxe.io.BytesBuffer;
        var b152: hl.Bytes;
        var pos160: Int;
        var out188: haxe.io.BytesBuffer;
        var b153: hl.Bytes;
        var pos161: Int;
        var out189: haxe.io.BytesBuffer;
        var b154: hl.Bytes;
        var pos162: Int;
        var var2261: Int;
        var out190: haxe.io.BytesBuffer;
        var b155: hl.Bytes;
        var pos163: Int;
        var id2: Int = this.id;
        if (id2 >= 0 && id2 < 128) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = id2;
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
            (@:privateAccess out4.b).setI32((@:privateAccess out4.pos), id2);
            @:privateAccess out4.pos += 4;
        }
        var rType2: String = this.rType;
        if (rType2 == null) {
            var out5: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out5.pos) == (@:privateAccess out5.size)) {
                (@:privateAccess out5.__expand(0));
            }
            var b4: hl.Bytes = (@:privateAccess out5.b);
            var pos4: Int = (@:privateAccess out5.pos);
            @:privateAccess out5.pos = pos4 + 1;
            b4[pos4] = 0;
        } else {
            var ofString2: haxe.io.Bytes = haxe.io.Bytes.ofString(rType2, null);
            var var77: Int = ofString2.length + 1;
            if (var77 >= 0 && var77 < 128) {
                out6 = __ctx.out;
                if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
                    (@:privateAccess out6.__expand(0));
                }
                b5 = (@:privateAccess out6.b);
                pos5 = (@:privateAccess out6.pos);
                @:privateAccess out6.pos = pos5 + 1;
                b5[pos5] = var77;
            } else {
                out7 = __ctx.out;
                if ((@:privateAccess out7.pos) == (@:privateAccess out7.size)) {
                    (@:privateAccess out7.__expand(0));
                }
                b6 = (@:privateAccess out7.b);
                pos6 = (@:privateAccess out7.pos);
                @:privateAccess out7.pos = pos6 + 1;
                b6[pos6] = 128;
                out8 = __ctx.out;
                if ((@:privateAccess out8.size) < (@:privateAccess out8.pos) + 4) {
                    (@:privateAccess out8.__expand(0));
                }
                (@:privateAccess out8.b).setI32((@:privateAccess out8.pos), var77);
                @:privateAccess out8.pos += 4;
            }
            (@:privateAccess __ctx.out.__add((@:privateAccess ofString2.b), 0, ofString2.length));
        }
        var rGroup2: Int = this.rGroup;
        if (rGroup2 >= 0 && rGroup2 < 128) {
            var out9: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out9.pos) == (@:privateAccess out9.size)) {
                (@:privateAccess out9.__expand(0));
            }
            var b7: hl.Bytes = (@:privateAccess out9.b);
            var pos7: Int = (@:privateAccess out9.pos);
            @:privateAccess out9.pos = pos7 + 1;
            b7[pos7] = rGroup2;
        } else {
            var out10: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out10.pos) == (@:privateAccess out10.size)) {
                (@:privateAccess out10.__expand(0));
            }
            var b8: hl.Bytes = (@:privateAccess out10.b);
            var pos8: Int = (@:privateAccess out10.pos);
            @:privateAccess out10.pos = pos8 + 1;
            b8[pos8] = 128;
            var out11: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out11.size) < (@:privateAccess out11.pos) + 4) {
                (@:privateAccess out11.__expand(0));
            }
            (@:privateAccess out11.b).setI32((@:privateAccess out11.pos), rGroup2);
            @:privateAccess out11.pos += 4;
        }
        var rTemplate2: String = this.rTemplate;
        if (rTemplate2 == null) {
            var out12: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out12.pos) == (@:privateAccess out12.size)) {
                (@:privateAccess out12.__expand(0));
            }
            var b9: hl.Bytes = (@:privateAccess out12.b);
            var pos9: Int = (@:privateAccess out12.pos);
            @:privateAccess out12.pos = pos9 + 1;
            b9[pos9] = 0;
        } else {
            var ofString3: haxe.io.Bytes = haxe.io.Bytes.ofString(rTemplate2, null);
            var var157: Int = ofString3.length + 1;
            if (var157 >= 0 && var157 < 128) {
                out13 = __ctx.out;
                if ((@:privateAccess out13.pos) == (@:privateAccess out13.size)) {
                    (@:privateAccess out13.__expand(0));
                }
                b10 = (@:privateAccess out13.b);
                pos10 = (@:privateAccess out13.pos);
                @:privateAccess out13.pos = pos10 + 1;
                b10[pos10] = var157;
            } else {
                out14 = __ctx.out;
                if ((@:privateAccess out14.pos) == (@:privateAccess out14.size)) {
                    (@:privateAccess out14.__expand(0));
                }
                b11 = (@:privateAccess out14.b);
                pos11 = (@:privateAccess out14.pos);
                @:privateAccess out14.pos = pos11 + 1;
                b11[pos11] = 128;
                out15 = __ctx.out;
                if ((@:privateAccess out15.size) < (@:privateAccess out15.pos) + 4) {
                    (@:privateAccess out15.__expand(0));
                }
                (@:privateAccess out15.b).setI32((@:privateAccess out15.pos), var157);
                @:privateAccess out15.pos += 4;
            }
            (@:privateAccess __ctx.out.__add((@:privateAccess ofString3.b), 0, ofString3.length));
        }
        var var192: Int = (this.revealed ? 1 : 0);
        var out16: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out16.pos) == (@:privateAccess out16.size)) {
            (@:privateAccess out16.__expand(0));
        }
        var b12: hl.Bytes = (@:privateAccess out16.b);
        var pos12: Int = (@:privateAccess out16.pos);
        @:privateAccess out16.pos = pos12 + 1;
        b12[pos12] = var192;
        var x2: Int = this.x;
        if (x2 >= 0 && x2 < 128) {
            var out17: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out17.pos) == (@:privateAccess out17.size)) {
                (@:privateAccess out17.__expand(0));
            }
            var b13: hl.Bytes = (@:privateAccess out17.b);
            var pos13: Int = (@:privateAccess out17.pos);
            @:privateAccess out17.pos = pos13 + 1;
            b13[pos13] = x2;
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
            (@:privateAccess out19.b).setI32((@:privateAccess out19.pos), x2);
            @:privateAccess out19.pos += 4;
        }
        var y2: Int = this.y;
        if (y2 >= 0 && y2 < 128) {
            var out20: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out20.pos) == (@:privateAccess out20.size)) {
                (@:privateAccess out20.__expand(0));
            }
            var b15: hl.Bytes = (@:privateAccess out20.b);
            var pos15: Int = (@:privateAccess out20.pos);
            @:privateAccess out20.pos = pos15 + 1;
            b15[pos15] = y2;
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
            (@:privateAccess out22.b).setI32((@:privateAccess out22.pos), y2);
            @:privateAccess out22.pos += 4;
        }
        var wid2: Int = this.wid;
        if (wid2 >= 0 && wid2 < 128) {
            var out23: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out23.pos) == (@:privateAccess out23.size)) {
                (@:privateAccess out23.__expand(0));
            }
            var b17: hl.Bytes = (@:privateAccess out23.b);
            var pos17: Int = (@:privateAccess out23.pos);
            @:privateAccess out23.pos = pos17 + 1;
            b17[pos17] = wid2;
        } else {
            var out24: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out24.pos) == (@:privateAccess out24.size)) {
                (@:privateAccess out24.__expand(0));
            }
            var b18: hl.Bytes = (@:privateAccess out24.b);
            var pos18: Int = (@:privateAccess out24.pos);
            @:privateAccess out24.pos = pos18 + 1;
            b18[pos18] = 128;
            var out25: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out25.size) < (@:privateAccess out25.pos) + 4) {
                (@:privateAccess out25.__expand(0));
            }
            (@:privateAccess out25.b).setI32((@:privateAccess out25.pos), wid2);
            @:privateAccess out25.pos += 4;
        }
        var hei2: Int = this.hei;
        if (hei2 >= 0 && hei2 < 128) {
            var out26: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out26.pos) == (@:privateAccess out26.size)) {
                (@:privateAccess out26.__expand(0));
            }
            var b19: hl.Bytes = (@:privateAccess out26.b);
            var pos19: Int = (@:privateAccess out26.pos);
            @:privateAccess out26.pos = pos19 + 1;
            b19[pos19] = hei2;
        } else {
            var out27: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out27.pos) == (@:privateAccess out27.size)) {
                (@:privateAccess out27.__expand(0));
            }
            var b20: hl.Bytes = (@:privateAccess out27.b);
            var pos20: Int = (@:privateAccess out27.pos);
            @:privateAccess out27.pos = pos20 + 1;
            b20[pos20] = 128;
            var out28: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out28.size) < (@:privateAccess out28.pos) + 4) {
                (@:privateAccess out28.__expand(0));
            }
            (@:privateAccess out28.b).setI32((@:privateAccess out28.pos), hei2);
            @:privateAccess out28.pos += 4;
        }
        __ctx.addKnownRef(this.map);
        var markers2: Array<Marker> = cast this.markers;
        if (markers2 == null) {
            var out29: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out29.pos) == (@:privateAccess out29.size)) {
                (@:privateAccess out29.__expand(0));
            }
            var b21: hl.Bytes = (@:privateAccess out29.b);
            var pos21: Int = (@:privateAccess out29.pos);
            @:privateAccess out29.pos = pos21 + 1;
            b21[pos21] = 0;
        } else {
            var var336: Int = markers2.length + 1;
            if (var336 >= 0 && var336 < 128) {
                out30 = __ctx.out;
                if ((@:privateAccess out30.pos) == (@:privateAccess out30.size)) {
                    (@:privateAccess out30.__expand(0));
                }
                b22 = (@:privateAccess out30.b);
                pos22 = (@:privateAccess out30.pos);
                @:privateAccess out30.pos = pos22 + 1;
                b22[pos22] = var336;
            } else {
                out31 = __ctx.out;
                if ((@:privateAccess out31.pos) == (@:privateAccess out31.size)) {
                    (@:privateAccess out31.__expand(0));
                }
                b23 = (@:privateAccess out31.b);
                pos23 = (@:privateAccess out31.pos);
                @:privateAccess out31.pos = pos23 + 1;
                b23[pos23] = 128;
                out32 = __ctx.out;
                if ((@:privateAccess out32.size) < (@:privateAccess out32.pos) + 4) {
                    (@:privateAccess out32.__expand(0));
                }
                (@:privateAccess out32.b).setI32((@:privateAccess out32.pos), var336);
                @:privateAccess out32.pos += 4;
            }
            for (var17 in markers2) {
                __ctx.addKnownRef(var17);
            }
        }
        var tplName2: String = this.tplName;
        if (tplName2 == null) {
            var out33: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out33.pos) == (@:privateAccess out33.size)) {
                (@:privateAccess out33.__expand(0));
            }
            var b24: hl.Bytes = (@:privateAccess out33.b);
            var pos24: Int = (@:privateAccess out33.pos);
            @:privateAccess out33.pos = pos24 + 1;
            b24[pos24] = 0;
        } else {
            var ofString4: haxe.io.Bytes = haxe.io.Bytes.ofString(tplName2, null);
            var var385: Int = ofString4.length + 1;
            if (var385 >= 0 && var385 < 128) {
                out34 = __ctx.out;
                if ((@:privateAccess out34.pos) == (@:privateAccess out34.size)) {
                    (@:privateAccess out34.__expand(0));
                }
                b25 = (@:privateAccess out34.b);
                pos25 = (@:privateAccess out34.pos);
                @:privateAccess out34.pos = pos25 + 1;
                b25[pos25] = var385;
            } else {
                out35 = __ctx.out;
                if ((@:privateAccess out35.pos) == (@:privateAccess out35.size)) {
                    (@:privateAccess out35.__expand(0));
                }
                b26 = (@:privateAccess out35.b);
                pos26 = (@:privateAccess out35.pos);
                @:privateAccess out35.pos = pos26 + 1;
                b26[pos26] = 128;
                out36 = __ctx.out;
                if ((@:privateAccess out36.size) < (@:privateAccess out36.pos) + 4) {
                    (@:privateAccess out36.__expand(0));
                }
                (@:privateAccess out36.b).setI32((@:privateAccess out36.pos), var385);
                @:privateAccess out36.pos += 4;
            }
            (@:privateAccess __ctx.out.__add((@:privateAccess ofString4.b), 0, ofString4.length));
        }
        var name2: String = this.name;
        if (name2 == null) {
            var out37: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out37.pos) == (@:privateAccess out37.size)) {
                (@:privateAccess out37.__expand(0));
            }
            var b27: hl.Bytes = (@:privateAccess out37.b);
            var pos27: Int = (@:privateAccess out37.pos);
            @:privateAccess out37.pos = pos27 + 1;
            b27[pos27] = 0;
        } else {
            var ofString5: haxe.io.Bytes = haxe.io.Bytes.ofString(name2, null);
            var var434: Int = ofString5.length + 1;
            if (var434 >= 0 && var434 < 128) {
                out38 = __ctx.out;
                if ((@:privateAccess out38.pos) == (@:privateAccess out38.size)) {
                    (@:privateAccess out38.__expand(0));
                }
                b28 = (@:privateAccess out38.b);
                pos28 = (@:privateAccess out38.pos);
                @:privateAccess out38.pos = pos28 + 1;
                b28[pos28] = var434;
            } else {
                out39 = __ctx.out;
                if ((@:privateAccess out39.pos) == (@:privateAccess out39.size)) {
                    (@:privateAccess out39.__expand(0));
                }
                b29 = (@:privateAccess out39.b);
                pos29 = (@:privateAccess out39.pos);
                @:privateAccess out39.pos = pos29 + 1;
                b29[pos29] = 128;
                out40 = __ctx.out;
                if ((@:privateAccess out40.size) < (@:privateAccess out40.pos) + 4) {
                    (@:privateAccess out40.__expand(0));
                }
                (@:privateAccess out40.b).setI32((@:privateAccess out40.pos), var434);
                @:privateAccess out40.pos += 4;
            }
            (@:privateAccess __ctx.out.__add((@:privateAccess ofString5.b), 0, ofString5.length));
        }
        __ctx.addKnownRef(this.parent);
        var children2: Array<Room> = cast this.children;
        if (children2 == null) {
            var out41: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out41.pos) == (@:privateAccess out41.size)) {
                (@:privateAccess out41.__expand(0));
            }
            var b30: hl.Bytes = (@:privateAccess out41.b);
            var pos30: Int = (@:privateAccess out41.pos);
            @:privateAccess out41.pos = pos30 + 1;
            b30[pos30] = 0;
        } else {
            var var482: Int = children2.length + 1;
            if (var482 >= 0 && var482 < 128) {
                out42 = __ctx.out;
                if ((@:privateAccess out42.pos) == (@:privateAccess out42.size)) {
                    (@:privateAccess out42.__expand(0));
                }
                b31 = (@:privateAccess out42.b);
                pos31 = (@:privateAccess out42.pos);
                @:privateAccess out42.pos = pos31 + 1;
                b31[pos31] = var482;
            } else {
                out43 = __ctx.out;
                if ((@:privateAccess out43.pos) == (@:privateAccess out43.size)) {
                    (@:privateAccess out43.__expand(0));
                }
                b32 = (@:privateAccess out43.b);
                pos32 = (@:privateAccess out43.pos);
                @:privateAccess out43.pos = pos32 + 1;
                b32[pos32] = 128;
                out44 = __ctx.out;
                if ((@:privateAccess out44.size) < (@:privateAccess out44.pos) + 4) {
                    (@:privateAccess out44.__expand(0));
                }
                (@:privateAccess out44.b).setI32((@:privateAccess out44.pos), var482);
                @:privateAccess out44.pos += 4;
            }
            for (var516 in children2) {
                __ctx.addKnownRef(var516);
            }
        }
        var links2: Array<RoomLink> = cast this.links;
        if (links2 == null) {
            var out45: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out45.pos) == (@:privateAccess out45.size)) {
                (@:privateAccess out45.__expand(0));
            }
            var b33: hl.Bytes = (@:privateAccess out45.b);
            var pos33: Int = (@:privateAccess out45.pos);
            @:privateAccess out45.pos = pos33 + 1;
            b33[pos33] = 0;
        } else {
            var var532: Int = links2.length + 1;
            if (var532 >= 0 && var532 < 128) {
                out46 = __ctx.out;
                if ((@:privateAccess out46.pos) == (@:privateAccess out46.size)) {
                    (@:privateAccess out46.__expand(0));
                }
                b34 = (@:privateAccess out46.b);
                pos34 = (@:privateAccess out46.pos);
                @:privateAccess out46.pos = pos34 + 1;
                b34[pos34] = var532;
            } else {
                out47 = __ctx.out;
                if ((@:privateAccess out47.pos) == (@:privateAccess out47.size)) {
                    (@:privateAccess out47.__expand(0));
                }
                b35 = (@:privateAccess out47.b);
                pos35 = (@:privateAccess out47.pos);
                @:privateAccess out47.pos = pos35 + 1;
                b35[pos35] = 128;
                out48 = __ctx.out;
                if ((@:privateAccess out48.size) < (@:privateAccess out48.pos) + 4) {
                    (@:privateAccess out48.__expand(0));
                }
                (@:privateAccess out48.b).setI32((@:privateAccess out48.pos), var532);
                @:privateAccess out48.pos += 4;
            }
            for (var21 in links2) {
                __ctx.addKnownRef(var21);
            }
        }
        var flagsValue: Int = this.flags.value;
        if (flagsValue >= 0 && flagsValue < 128) {
            var out49: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out49.pos) == (@:privateAccess out49.size)) {
                (@:privateAccess out49.__expand(0));
            }
            var b36: hl.Bytes = (@:privateAccess out49.b);
            var pos36: Int = (@:privateAccess out49.pos);
            @:privateAccess out49.pos = pos36 + 1;
            b36[pos36] = flagsValue;
        } else {
            var out50: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out50.pos) == (@:privateAccess out50.size)) {
                (@:privateAccess out50.__expand(0));
            }
            var b37: hl.Bytes = (@:privateAccess out50.b);
            var pos37: Int = (@:privateAccess out50.pos);
            @:privateAccess out50.pos = pos37 + 1;
            b37[pos37] = 128;
            var out51: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out51.size) < (@:privateAccess out51.pos) + 4) {
                (@:privateAccess out51.__expand(0));
            }
            (@:privateAccess out51.b).setI32((@:privateAccess out51.pos), flagsValue);
            @:privateAccess out51.pos += 4;
        }
        var spawnDistance2: Int = this.spawnDistance;
        if (spawnDistance2 >= 0 && spawnDistance2 < 128) {
            var out52: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out52.pos) == (@:privateAccess out52.size)) {
                (@:privateAccess out52.__expand(0));
            }
            var b38: hl.Bytes = (@:privateAccess out52.b);
            var pos38: Int = (@:privateAccess out52.pos);
            @:privateAccess out52.pos = pos38 + 1;
            b38[pos38] = spawnDistance2;
        } else {
            var out53: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out53.pos) == (@:privateAccess out53.size)) {
                (@:privateAccess out53.__expand(0));
            }
            var b39: hl.Bytes = (@:privateAccess out53.b);
            var pos39: Int = (@:privateAccess out53.pos);
            @:privateAccess out53.pos = pos39 + 1;
            b39[pos39] = 128;
            var out54: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out54.size) < (@:privateAccess out54.pos) + 4) {
                (@:privateAccess out54.__expand(0));
            }
            (@:privateAccess out54.b).setI32((@:privateAccess out54.pos), spawnDistance2);
            @:privateAccess out54.pos += 4;
        }
        var metaGates2: Array<String> = cast this.metaGates;
        if (metaGates2 == null) {
            var out55: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out55.pos) == (@:privateAccess out55.size)) {
                (@:privateAccess out55.__expand(0));
            }
            var b40: hl.Bytes = (@:privateAccess out55.b);
            var pos40: Int = (@:privateAccess out55.pos);
            @:privateAccess out55.pos = pos40 + 1;
            b40[pos40] = 0;
        } else {
            var var643: Int = metaGates2.length + 1;
            if (var643 >= 0 && var643 < 128) {
                out56 = __ctx.out;
                if ((@:privateAccess out56.pos) == (@:privateAccess out56.size)) {
                    (@:privateAccess out56.__expand(0));
                }
                b41 = (@:privateAccess out56.b);
                pos41 = (@:privateAccess out56.pos);
                @:privateAccess out56.pos = pos41 + 1;
                b41[pos41] = var643;
            } else {
                out57 = __ctx.out;
                if ((@:privateAccess out57.pos) == (@:privateAccess out57.size)) {
                    (@:privateAccess out57.__expand(0));
                }
                b42 = (@:privateAccess out57.b);
                pos42 = (@:privateAccess out57.pos);
                @:privateAccess out57.pos = pos42 + 1;
                b42[pos42] = 128;
                out58 = __ctx.out;
                if ((@:privateAccess out58.size) < (@:privateAccess out58.pos) + 4) {
                    (@:privateAccess out58.__expand(0));
                }
                (@:privateAccess out58.b).setI32((@:privateAccess out58.pos), var643);
                @:privateAccess out58.pos += 4;
            }
            for (var677 in metaGates2) {
                if (var677 == null) {
                    out59 = __ctx.out;
                    if ((@:privateAccess out59.pos) == (@:privateAccess out59.size)) {
                        (@:privateAccess out59.__expand(0));
                    }
                    b43 = (@:privateAccess out59.b);
                    pos43 = (@:privateAccess out59.pos);
                    @:privateAccess out59.pos = pos43 + 1;
                    b43[pos43] = 0;
                } else {
                    ofString6 = haxe.io.Bytes.ofString(var677, null);
                    length2 = ofString6.length;
                    var693 = ofString6.length + 1;
                    if (var693 >= 0 && var693 < 128) {
                        out60 = __ctx.out;
                        if ((@:privateAccess out60.pos) == (@:privateAccess out60.size)) {
                            (@:privateAccess out60.__expand(0));
                        }
                        b44 = (@:privateAccess out60.b);
                        pos44 = (@:privateAccess out60.pos);
                        @:privateAccess out60.pos = pos44 + 1;
                        b44[pos44] = var693;
                    } else {
                        out61 = __ctx.out;
                        if ((@:privateAccess out61.pos) == (@:privateAccess out61.size)) {
                            (@:privateAccess out61.__expand(0));
                        }
                        b45 = (@:privateAccess out61.b);
                        pos45 = (@:privateAccess out61.pos);
                        @:privateAccess out61.pos = pos45 + 1;
                        b45[pos45] = 128;
                        out62 = __ctx.out;
                        pos46 = (@:privateAccess out62.pos);
                        if ((@:privateAccess out62.size) < (@:privateAccess out62.pos) + 4) {
                            (@:privateAccess out62.__expand(0));
                        }
                        b46 = (@:privateAccess out62.b);
                        pos47 = (@:privateAccess out62.pos);
                        b46.setI32((@:privateAccess out62.pos), var693);
                        pos48 = (@:privateAccess out62.pos);
                        @:privateAccess out62.pos += 4;
                    }
                    (@:privateAccess __ctx.out.__add((@:privateAccess ofString6.b), 0, ofString6.length));
                }
            }
        }
        var exitLevel2: String = this.exitLevel;
        if (exitLevel2 == null) {
            var out63: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out63.pos) == (@:privateAccess out63.size)) {
                (@:privateAccess out63.__expand(0));
            }
            var b47: hl.Bytes = (@:privateAccess out63.b);
            var pos49: Int = (@:privateAccess out63.pos);
            @:privateAccess out63.pos = pos49 + 1;
            b47[pos49] = 0;
        } else {
            var ofString7: haxe.io.Bytes = haxe.io.Bytes.ofString(exitLevel2, null);
            var var741: Int = ofString7.length + 1;
            if (var741 >= 0 && var741 < 128) {
                out64 = __ctx.out;
                if ((@:privateAccess out64.pos) == (@:privateAccess out64.size)) {
                    (@:privateAccess out64.__expand(0));
                }
                b48 = (@:privateAccess out64.b);
                pos50 = (@:privateAccess out64.pos);
                @:privateAccess out64.pos = pos50 + 1;
                b48[pos50] = var741;
            } else {
                out65 = __ctx.out;
                if ((@:privateAccess out65.pos) == (@:privateAccess out65.size)) {
                    (@:privateAccess out65.__expand(0));
                }
                b49 = (@:privateAccess out65.b);
                pos51 = (@:privateAccess out65.pos);
                @:privateAccess out65.pos = pos51 + 1;
                b49[pos51] = 128;
                out66 = __ctx.out;
                if ((@:privateAccess out66.size) < (@:privateAccess out66.pos) + 4) {
                    (@:privateAccess out66.__expand(0));
                }
                (@:privateAccess out66.b).setI32((@:privateAccess out66.pos), var741);
                @:privateAccess out66.pos += 4;
            }
            (@:privateAccess __ctx.out.__add((@:privateAccess ofString7.b), 0, ofString7.length));
        }
        var exitName2: String = this.exitName;
        if (exitName2 == null) {
            var out67: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out67.pos) == (@:privateAccess out67.size)) {
                (@:privateAccess out67.__expand(0));
            }
            var b50: hl.Bytes = (@:privateAccess out67.b);
            var pos52: Int = (@:privateAccess out67.pos);
            @:privateAccess out67.pos = pos52 + 1;
            b50[pos52] = 0;
        } else {
            var ofString8: haxe.io.Bytes = haxe.io.Bytes.ofString(exitName2, null);
            var var790: Int = ofString8.length + 1;
            if (var790 >= 0 && var790 < 128) {
                out68 = __ctx.out;
                if ((@:privateAccess out68.pos) == (@:privateAccess out68.size)) {
                    (@:privateAccess out68.__expand(0));
                }
                b51 = (@:privateAccess out68.b);
                pos53 = (@:privateAccess out68.pos);
                @:privateAccess out68.pos = pos53 + 1;
                b51[pos53] = var790;
            } else {
                out69 = __ctx.out;
                if ((@:privateAccess out69.pos) == (@:privateAccess out69.size)) {
                    (@:privateAccess out69.__expand(0));
                }
                b52 = (@:privateAccess out69.b);
                pos54 = (@:privateAccess out69.pos);
                @:privateAccess out69.pos = pos54 + 1;
                b52[pos54] = 128;
                out70 = __ctx.out;
                if ((@:privateAccess out70.size) < (@:privateAccess out70.pos) + 4) {
                    (@:privateAccess out70.__expand(0));
                }
                (@:privateAccess out70.b).setI32((@:privateAccess out70.pos), var790);
                @:privateAccess out70.pos += 4;
            }
            (@:privateAccess __ctx.out.__add((@:privateAccess ofString8.b), 0, ofString8.length));
        }
        if (this.exitColor == null) {
            var out71: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out71.pos) == (@:privateAccess out71.size)) {
                (@:privateAccess out71.__expand(0));
            }
            var b53: hl.Bytes = (@:privateAccess out71.b);
            var pos55: Int = (@:privateAccess out71.pos);
            @:privateAccess out71.pos = pos55 + 1;
            b53[pos55] = 0;
        } else {
            var out72: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out72.pos) == (@:privateAccess out72.size)) {
                (@:privateAccess out72.__expand(0));
            }
            var b54: hl.Bytes = (@:privateAccess out72.b);
            var pos56: Int = (@:privateAccess out72.pos);
            @:privateAccess out72.pos = pos56 + 1;
            b54[pos56] = 1;
            var exitColor2: Int = cast(this.exitColor, Int);
            if (exitColor2 >= 0 && exitColor2 < 128) {
                out73 = __ctx.out;
                if ((@:privateAccess out73.pos) == (@:privateAccess out73.size)) {
                    (@:privateAccess out73.__expand(0));
                }
                b55 = (@:privateAccess out73.b);
                pos57 = (@:privateAccess out73.pos);
                @:privateAccess out73.pos = pos57 + 1;
                b55[pos57] = exitColor2;
            } else {
                out74 = __ctx.out;
                if ((@:privateAccess out74.pos) == (@:privateAccess out74.size)) {
                    (@:privateAccess out74.__expand(0));
                }
                b56 = (@:privateAccess out74.b);
                pos58 = (@:privateAccess out74.pos);
                @:privateAccess out74.pos = pos58 + 1;
                b56[pos58] = 128;
                out75 = __ctx.out;
                if ((@:privateAccess out75.size) < (@:privateAccess out75.pos) + 4) {
                    (@:privateAccess out75.__expand(0));
                }
                (@:privateAccess out75.b).setI32((@:privateAccess out75.pos), exitColor2);
                @:privateAccess out75.pos += 4;
            }
        }
        var var876: Int = (this.isZChild ? 1 : 0);
        var out76: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out76.pos) == (@:privateAccess out76.size)) {
            (@:privateAccess out76.__expand(0));
        }
        var b57: hl.Bytes = (@:privateAccess out76.b);
        var pos59: Int = (@:privateAccess out76.pos);
        @:privateAccess out76.pos = pos59 + 1;
        b57[pos59] = var876;
        var zLinks2: Array<{ var contentClue: ZDoorContentClue; var doorId: String; var id: Int; var map: LevelMap; }> = cast this.zLinks;
        if (zLinks2 == null) {
            var out77: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out77.pos) == (@:privateAccess out77.size)) {
                (@:privateAccess out77.__expand(0));
            }
            var b58: hl.Bytes = (@:privateAccess out77.b);
            var pos60: Int = (@:privateAccess out77.pos);
            @:privateAccess out77.pos = pos60 + 1;
            b58[pos60] = 0;
        } else {
            var var897: Int = zLinks2.length + 1;
            if (var897 >= 0 && var897 < 128) {
                out78 = __ctx.out;
                if ((@:privateAccess out78.pos) == (@:privateAccess out78.size)) {
                    (@:privateAccess out78.__expand(0));
                }
                b59 = (@:privateAccess out78.b);
                pos61 = (@:privateAccess out78.pos);
                @:privateAccess out78.pos = pos61 + 1;
                b59[pos61] = var897;
            } else {
                out79 = __ctx.out;
                if ((@:privateAccess out79.pos) == (@:privateAccess out79.size)) {
                    (@:privateAccess out79.__expand(0));
                }
                b60 = (@:privateAccess out79.b);
                pos62 = (@:privateAccess out79.pos);
                @:privateAccess out79.pos = pos62 + 1;
                b60[pos62] = 128;
                out80 = __ctx.out;
                if ((@:privateAccess out80.size) < (@:privateAccess out80.pos) + 4) {
                    (@:privateAccess out80.__expand(0));
                }
                (@:privateAccess out80.b).setI32((@:privateAccess out80.pos), var897);
                @:privateAccess out80.pos += 4;
            }
            for (var25 in zLinks2) {
                if (var25 == null) {
                    out81 = __ctx.out;
                    if ((@:privateAccess out81.pos) == (@:privateAccess out81.size)) {
                        (@:privateAccess out81.__expand(0));
                    }
                    b61 = (@:privateAccess out81.b);
                    pos63 = (@:privateAccess out81.pos);
                    @:privateAccess out81.pos = pos63 + 1;
                    b61[pos63] = 0;
                } else {
                    var942 = 0;
                    if (var25.contentClue != null) {
                        var942 = var942 | 1;
                    }
                    if (var25.doorId != null) {
                        var942 = var942 | 2;
                    }
                    if (var25.map != null) {
                        var942 = var942 | 4;
                    }
                    var952 = var942 + 1;
                    if (var942 + 1 >= 0 && var942 + 1 < 128) {
                        out82 = __ctx.out;
                        if ((@:privateAccess out82.pos) == (@:privateAccess out82.size)) {
                            (@:privateAccess out82.__expand(0));
                        }
                        b62 = (@:privateAccess out82.b);
                        pos64 = (@:privateAccess out82.pos);
                        @:privateAccess out82.pos = pos64 + 1;
                        b62[pos64] = var952;
                    } else {
                        out83 = __ctx.out;
                        if ((@:privateAccess out83.pos) == (@:privateAccess out83.size)) {
                            (@:privateAccess out83.__expand(0));
                        }
                        b63 = (@:privateAccess out83.b);
                        pos65 = (@:privateAccess out83.pos);
                        @:privateAccess out83.pos = pos65 + 1;
                        b63[pos65] = 128;
                        out84 = __ctx.out;
                        pos66 = (@:privateAccess out84.pos);
                        if ((@:privateAccess out84.size) < (@:privateAccess out84.pos) + 4) {
                            (@:privateAccess out84.__expand(0));
                        }
                        b64 = (@:privateAccess out84.b);
                        pos67 = (@:privateAccess out84.pos);
                        b64.setI32((@:privateAccess out84.pos), var952);
                        pos68 = (@:privateAccess out84.pos);
                        @:privateAccess out84.pos += 4;
                    }
                    if (var942 & 1 != 0) {
                        hxbit.enumSer.Macros.Level_ZDoorContentClue.doSerialize(__ctx, var25.contentClue);
                    }
                    if (var942 & 2 != 0) {
                        doorId2 = var25.doorId;
                        if (doorId2 == null) {
                            out85 = __ctx.out;
                            if ((@:privateAccess out85.pos) == (@:privateAccess out85.size)) {
                                (@:privateAccess out85.__expand(0));
                            }
                            b65 = (@:privateAccess out85.b);
                            pos69 = (@:privateAccess out85.pos);
                            @:privateAccess out85.pos = pos69 + 1;
                            b65[pos69] = 0;
                        } else {
                            ofString9 = haxe.io.Bytes.ofString(doorId2, null);
                            length3 = ofString9.length;
                            var1003 = ofString9.length + 1;
                            if (var1003 >= 0 && var1003 < 128) {
                                out86 = __ctx.out;
                                if ((@:privateAccess out86.pos) == (@:privateAccess out86.size)) {
                                    (@:privateAccess out86.__expand(0));
                                }
                                b66 = (@:privateAccess out86.b);
                                pos70 = (@:privateAccess out86.pos);
                                @:privateAccess out86.pos = pos70 + 1;
                                b66[pos70] = var1003;
                            } else {
                                out87 = __ctx.out;
                                if ((@:privateAccess out87.pos) == (@:privateAccess out87.size)) {
                                    (@:privateAccess out87.__expand(0));
                                }
                                b67 = (@:privateAccess out87.b);
                                pos71 = (@:privateAccess out87.pos);
                                @:privateAccess out87.pos = pos71 + 1;
                                b67[pos71] = 128;
                                out88 = __ctx.out;
                                pos72 = (@:privateAccess out88.pos);
                                if ((@:privateAccess out88.size) < (@:privateAccess out88.pos) + 4) {
                                    (@:privateAccess out88.__expand(0));
                                }
                                b68 = (@:privateAccess out88.b);
                                pos73 = (@:privateAccess out88.pos);
                                b68.setI32((@:privateAccess out88.pos), var1003);
                                pos74 = (@:privateAccess out88.pos);
                                @:privateAccess out88.pos += 4;
                            }
                            (@:privateAccess __ctx.out.__add((@:privateAccess ofString9.b), 0, ofString9.length));
                        }
                    }
                    id3 = var25.id;
                    if (id3 >= 0 && id3 < 128) {
                        out89 = __ctx.out;
                        if ((@:privateAccess out89.pos) == (@:privateAccess out89.size)) {
                            (@:privateAccess out89.__expand(0));
                        }
                        b69 = (@:privateAccess out89.b);
                        pos75 = (@:privateAccess out89.pos);
                        @:privateAccess out89.pos = pos75 + 1;
                        b69[pos75] = id3;
                    } else {
                        out90 = __ctx.out;
                        if ((@:privateAccess out90.pos) == (@:privateAccess out90.size)) {
                            (@:privateAccess out90.__expand(0));
                        }
                        b70 = (@:privateAccess out90.b);
                        pos76 = (@:privateAccess out90.pos);
                        @:privateAccess out90.pos = pos76 + 1;
                        b70[pos76] = 128;
                        out91 = __ctx.out;
                        pos77 = (@:privateAccess out91.pos);
                        if ((@:privateAccess out91.size) < (@:privateAccess out91.pos) + 4) {
                            (@:privateAccess out91.__expand(0));
                        }
                        b71 = (@:privateAccess out91.b);
                        pos78 = (@:privateAccess out91.pos);
                        b71.setI32((@:privateAccess out91.pos), id3);
                        pos79 = (@:privateAccess out91.pos);
                        @:privateAccess out91.pos += 4;
                    }
                    if (var942 & 4 != 0) {
                        map2 = var25.map;
                        __ctx.addKnownRef(var25.map);
                    }
                }
            }
        }
        var npcs2: Array<NpcId> = cast this.npcs;
        if (npcs2 == null) {
            var out92: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out92.pos) == (@:privateAccess out92.size)) {
                (@:privateAccess out92.__expand(0));
            }
            var b72: hl.Bytes = (@:privateAccess out92.b);
            var pos80: Int = (@:privateAccess out92.pos);
            @:privateAccess out92.pos = pos80 + 1;
            b72[pos80] = 0;
        } else {
            var var1086: Int = npcs2.length + 1;
            if (var1086 >= 0 && var1086 < 128) {
                out93 = __ctx.out;
                if ((@:privateAccess out93.pos) == (@:privateAccess out93.size)) {
                    (@:privateAccess out93.__expand(0));
                }
                b73 = (@:privateAccess out93.b);
                pos81 = (@:privateAccess out93.pos);
                @:privateAccess out93.pos = pos81 + 1;
                b73[pos81] = var1086;
            } else {
                out94 = __ctx.out;
                if ((@:privateAccess out94.pos) == (@:privateAccess out94.size)) {
                    (@:privateAccess out94.__expand(0));
                }
                b74 = (@:privateAccess out94.b);
                pos82 = (@:privateAccess out94.pos);
                @:privateAccess out94.pos = pos82 + 1;
                b74[pos82] = 128;
                out95 = __ctx.out;
                if ((@:privateAccess out95.size) < (@:privateAccess out95.pos) + 4) {
                    (@:privateAccess out95.__expand(0));
                }
                (@:privateAccess out95.b).setI32((@:privateAccess out95.pos), var1086);
                @:privateAccess out95.pos += 4;
            }
            for (var28 in npcs2) {
                hxbit.enumSer.Macros.NpcId.doSerialize(__ctx, var28);
            }
        }
        var mobs2: Array<Mob> = cast this.mobs;
        if (mobs2 == null) {
            var out96: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out96.pos) == (@:privateAccess out96.size)) {
                (@:privateAccess out96.__expand(0));
            }
            var b75: hl.Bytes = (@:privateAccess out96.b);
            var pos83: Int = (@:privateAccess out96.pos);
            @:privateAccess out96.pos = pos83 + 1;
            b75[pos83] = 0;
        } else {
            var var1134: Int = mobs2.length + 1;
            if (var1134 >= 0 && var1134 < 128) {
                out97 = __ctx.out;
                if ((@:privateAccess out97.pos) == (@:privateAccess out97.size)) {
                    (@:privateAccess out97.__expand(0));
                }
                b76 = (@:privateAccess out97.b);
                pos84 = (@:privateAccess out97.pos);
                @:privateAccess out97.pos = pos84 + 1;
                b76[pos84] = var1134;
            } else {
                out98 = __ctx.out;
                if ((@:privateAccess out98.pos) == (@:privateAccess out98.size)) {
                    (@:privateAccess out98.__expand(0));
                }
                b77 = (@:privateAccess out98.b);
                pos85 = (@:privateAccess out98.pos);
                @:privateAccess out98.pos = pos85 + 1;
                b77[pos85] = 128;
                out99 = __ctx.out;
                if ((@:privateAccess out99.size) < (@:privateAccess out99.pos) + 4) {
                    (@:privateAccess out99.__expand(0));
                }
                (@:privateAccess out99.b).setI32((@:privateAccess out99.pos), var1134);
                @:privateAccess out99.pos += 4;
            }
            for (var29 in mobs2) {
                __ctx.addKnownRef(var29);
            }
        }
        var loots2: Array<RoomLoot> = cast this.loots;
        if (loots2 == null) {
            var out100: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out100.pos) == (@:privateAccess out100.size)) {
                (@:privateAccess out100.__expand(0));
            }
            var b78: hl.Bytes = (@:privateAccess out100.b);
            var pos86: Int = (@:privateAccess out100.pos);
            @:privateAccess out100.pos = pos86 + 1;
            b78[pos86] = 0;
        } else {
            var var1183: Int = loots2.length + 1;
            if (var1183 >= 0 && var1183 < 128) {
                out101 = __ctx.out;
                if ((@:privateAccess out101.pos) == (@:privateAccess out101.size)) {
                    (@:privateAccess out101.__expand(0));
                }
                b79 = (@:privateAccess out101.b);
                pos87 = (@:privateAccess out101.pos);
                @:privateAccess out101.pos = pos87 + 1;
                b79[pos87] = var1183;
            } else {
                out102 = __ctx.out;
                if ((@:privateAccess out102.pos) == (@:privateAccess out102.size)) {
                    (@:privateAccess out102.__expand(0));
                }
                b80 = (@:privateAccess out102.b);
                pos88 = (@:privateAccess out102.pos);
                @:privateAccess out102.pos = pos88 + 1;
                b80[pos88] = 128;
                out103 = __ctx.out;
                if ((@:privateAccess out103.size) < (@:privateAccess out103.pos) + 4) {
                    (@:privateAccess out103.__expand(0));
                }
                (@:privateAccess out103.b).setI32((@:privateAccess out103.pos), var1183);
                @:privateAccess out103.pos += 4;
            }
            for (var30 in loots2) {
                hxbit.enumSer.Macros.Level_RoomLoot.doSerialize(__ctx, var30);
            }
        }
        var secretLevels2: Array<tool.InventItem> = cast this.secretLevels;
        if (secretLevels2 == null) {
            var out104: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out104.pos) == (@:privateAccess out104.size)) {
                (@:privateAccess out104.__expand(0));
            }
            var b81: hl.Bytes = (@:privateAccess out104.b);
            var pos89: Int = (@:privateAccess out104.pos);
            @:privateAccess out104.pos = pos89 + 1;
            b81[pos89] = 0;
        } else {
            var var1231: Int = secretLevels2.length + 1;
            if (var1231 >= 0 && var1231 < 128) {
                out105 = __ctx.out;
                if ((@:privateAccess out105.pos) == (@:privateAccess out105.size)) {
                    (@:privateAccess out105.__expand(0));
                }
                b82 = (@:privateAccess out105.b);
                pos90 = (@:privateAccess out105.pos);
                @:privateAccess out105.pos = pos90 + 1;
                b82[pos90] = var1231;
            } else {
                out106 = __ctx.out;
                if ((@:privateAccess out106.pos) == (@:privateAccess out106.size)) {
                    (@:privateAccess out106.__expand(0));
                }
                b83 = (@:privateAccess out106.b);
                pos91 = (@:privateAccess out106.pos);
                @:privateAccess out106.pos = pos91 + 1;
                b83[pos91] = 128;
                out107 = __ctx.out;
                if ((@:privateAccess out107.size) < (@:privateAccess out107.pos) + 4) {
                    (@:privateAccess out107.__expand(0));
                }
                (@:privateAccess out107.b).setI32((@:privateAccess out107.pos), var1231);
                @:privateAccess out107.pos += 4;
            }
            for (var31 in secretLevels2) {
                __ctx.addKnownRef(var31);
            }
        }
        __ctx.addKnownRef(this.merchant);
        var v: { @:optional var altarItemGroup: Null<Int>; @:optional var brLegendaryMultiTreasure: Null<Bool>; @:optional var broken: Null<Bool>; @:optional var cells: Null<Int>; @:optional var doorCost: Null<Int>; @:optional var doorCurse: Null<Int>; @:optional var flaskRefill: Null<Bool>; @:optional var forcePauseTimer: Null<Bool>; @:optional var forcedMerchantType: MerchantType; @:optional var isCliffPath: Null<Bool>; @:optional var itemInWall: String; @:optional var itemLevelBonus: Null<Int>; @:optional var killsMultiTreasure: Null<Bool>; @:optional var locked: Null<Bool>; @:optional var maxPerks: Null<Int>; @:optional var mins: Null<Float>; @:optional var noHealingShop: Null<Bool>; @:optional var shouldBeFlipped: Null<Bool>; @:optional var specificBiome: String; @:optional var subTeleportTo: Null<Int>; @:optional var timedMultiTreasure: Null<Bool>; @:optional var zDoorLock: Null<Bool>; @:optional var zDoorType: ZDoorType; } = this.genData;
        if (v == null) {
            var out108: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out108.pos) == (@:privateAccess out108.size)) {
                (@:privateAccess out108.__expand(0));
            }
            var b84: hl.Bytes = (@:privateAccess out108.b);
            var pos92: Int = (@:privateAccess out108.pos);
            @:privateAccess out108.pos = pos92 + 1;
            b84[pos92] = 0;
        } else {
            var fbits: Int = 0;
            if (v.altarItemGroup != null) {
                fbits = fbits | 1;
            }
            if (v.brLegendaryMultiTreasure != null) {
                fbits = fbits | 2;
            }
            if (v.broken != null) {
                fbits = fbits | 4;
            }
            if (v.cells != null) {
                fbits = fbits | 8;
            }
            if (v.doorCost != null) {
                fbits = fbits | 16;
            }
            if (v.doorCurse != null) {
                fbits = fbits | 32;
            }
            if (v.flaskRefill != null) {
                fbits = fbits | 64;
            }
            if (v.forcePauseTimer != null) {
                fbits = fbits | 128;
            }
            if (v.forcedMerchantType != null) {
                fbits = fbits | 256;
            }
            if (v.isCliffPath != null) {
                fbits = fbits | 512;
            }
            if (v.itemInWall != null) {
                fbits = fbits | 1024;
            }
            if (v.itemLevelBonus != null) {
                fbits = fbits | 2048;
            }
            if (v.killsMultiTreasure != null) {
                fbits = fbits | 4096;
            }
            if (v.locked != null) {
                fbits = fbits | 8192;
            }
            if (v.maxPerks != null) {
                fbits = fbits | 16384;
            }
            if (v.mins != null) {
                fbits = fbits | 32768;
            }
            if (v.noHealingShop != null) {
                fbits = fbits | 65536;
            }
            if (v.shouldBeFlipped != null) {
                fbits = fbits | 131072;
            }
            if (v.specificBiome != null) {
                fbits = fbits | 262144;
            }
            if (v.subTeleportTo != null) {
                fbits = fbits | 524288;
            }
            if (v.timedMultiTreasure != null) {
                fbits = fbits | 1048576;
            }
            if (v.zDoorLock != null) {
                fbits = fbits | 2097152;
            }
            if (v.zDoorType != null) {
                fbits = fbits | 4194304;
            }
            var var1344: Int = fbits + 1;
            if (fbits + 1 >= 0 && fbits + 1 < 128) {
                out109 = __ctx.out;
                if ((@:privateAccess out109.pos) == (@:privateAccess out109.size)) {
                    (@:privateAccess out109.__expand(0));
                }
                b85 = (@:privateAccess out109.b);
                pos93 = (@:privateAccess out109.pos);
                @:privateAccess out109.pos = pos93 + 1;
                b85[pos93] = var1344;
            } else {
                out110 = __ctx.out;
                if ((@:privateAccess out110.pos) == (@:privateAccess out110.size)) {
                    (@:privateAccess out110.__expand(0));
                }
                b86 = (@:privateAccess out110.b);
                pos94 = (@:privateAccess out110.pos);
                @:privateAccess out110.pos = pos94 + 1;
                b86[pos94] = 128;
                out111 = __ctx.out;
                if ((@:privateAccess out111.size) < (@:privateAccess out111.pos) + 4) {
                    (@:privateAccess out111.__expand(0));
                }
                (@:privateAccess out111.b).setI32((@:privateAccess out111.pos), var1344);
                @:privateAccess out111.pos += 4;
            }
            if (fbits & 1 != 0) {
                if (v.altarItemGroup == null) {
                    out112 = __ctx.out;
                    if ((@:privateAccess out112.pos) == (@:privateAccess out112.size)) {
                        (@:privateAccess out112.__expand(0));
                    }
                    b87 = (@:privateAccess out112.b);
                    pos95 = (@:privateAccess out112.pos);
                    @:privateAccess out112.pos = pos95 + 1;
                    b87[pos95] = 0;
                } else {
                    out113 = __ctx.out;
                    if ((@:privateAccess out113.pos) == (@:privateAccess out113.size)) {
                        (@:privateAccess out113.__expand(0));
                    }
                    b88 = (@:privateAccess out113.b);
                    pos96 = (@:privateAccess out113.pos);
                    @:privateAccess out113.pos = pos96 + 1;
                    b88[pos96] = 1;
                    vAltarItemGroup = cast(v.altarItemGroup, Int);
                    if (vAltarItemGroup >= 0 && vAltarItemGroup < 128) {
                        out114 = __ctx.out;
                        if ((@:privateAccess out114.pos) == (@:privateAccess out114.size)) {
                            (@:privateAccess out114.__expand(0));
                        }
                        b89 = (@:privateAccess out114.b);
                        pos97 = (@:privateAccess out114.pos);
                        @:privateAccess out114.pos = pos97 + 1;
                        b89[pos97] = vAltarItemGroup;
                    } else {
                        out115 = __ctx.out;
                        if ((@:privateAccess out115.pos) == (@:privateAccess out115.size)) {
                            (@:privateAccess out115.__expand(0));
                        }
                        b90 = (@:privateAccess out115.b);
                        pos98 = (@:privateAccess out115.pos);
                        @:privateAccess out115.pos = pos98 + 1;
                        b90[pos98] = 128;
                        out116 = __ctx.out;
                        if ((@:privateAccess out116.size) < (@:privateAccess out116.pos) + 4) {
                            (@:privateAccess out116.__expand(0));
                        }
                        (@:privateAccess out116.b).setI32((@:privateAccess out116.pos), vAltarItemGroup);
                        @:privateAccess out116.pos += 4;
                    }
                }
            }
            if (fbits & 2 != 0) {
                if (v.brLegendaryMultiTreasure == null) {
                    out117 = __ctx.out;
                    if ((@:privateAccess out117.pos) == (@:privateAccess out117.size)) {
                        (@:privateAccess out117.__expand(0));
                    }
                    b91 = (@:privateAccess out117.b);
                    pos99 = (@:privateAccess out117.pos);
                    @:privateAccess out117.pos = pos99 + 1;
                    b91[pos99] = 0;
                } else {
                    out118 = __ctx.out;
                    if ((@:privateAccess out118.pos) == (@:privateAccess out118.size)) {
                        (@:privateAccess out118.__expand(0));
                    }
                    b92 = (@:privateAccess out118.b);
                    pos100 = (@:privateAccess out118.pos);
                    @:privateAccess out118.pos = pos100 + 1;
                    b92[pos100] = 1;
                    var1453 = (cast(v.brLegendaryMultiTreasure, Bool) ? 1 : 0);
                    out119 = __ctx.out;
                    if ((@:privateAccess out119.pos) == (@:privateAccess out119.size)) {
                        (@:privateAccess out119.__expand(0));
                    }
                    b93 = (@:privateAccess out119.b);
                    pos101 = (@:privateAccess out119.pos);
                    @:privateAccess out119.pos = pos101 + 1;
                    b93[pos101] = var1453;
                }
            }
            if (fbits & 4 != 0) {
                if (v.broken == null) {
                    out120 = __ctx.out;
                    if ((@:privateAccess out120.pos) == (@:privateAccess out120.size)) {
                        (@:privateAccess out120.__expand(0));
                    }
                    b94 = (@:privateAccess out120.b);
                    pos102 = (@:privateAccess out120.pos);
                    @:privateAccess out120.pos = pos102 + 1;
                    b94[pos102] = 0;
                } else {
                    out121 = __ctx.out;
                    if ((@:privateAccess out121.pos) == (@:privateAccess out121.size)) {
                        (@:privateAccess out121.__expand(0));
                    }
                    b95 = (@:privateAccess out121.b);
                    pos103 = (@:privateAccess out121.pos);
                    @:privateAccess out121.pos = pos103 + 1;
                    b95[pos103] = 1;
                    var1486 = (cast(v.broken, Bool) ? 1 : 0);
                    out122 = __ctx.out;
                    if ((@:privateAccess out122.pos) == (@:privateAccess out122.size)) {
                        (@:privateAccess out122.__expand(0));
                    }
                    b96 = (@:privateAccess out122.b);
                    pos104 = (@:privateAccess out122.pos);
                    @:privateAccess out122.pos = pos104 + 1;
                    b96[pos104] = var1486;
                }
            }
            if (fbits & 8 != 0) {
                if (v.cells == null) {
                    out123 = __ctx.out;
                    if ((@:privateAccess out123.pos) == (@:privateAccess out123.size)) {
                        (@:privateAccess out123.__expand(0));
                    }
                    b97 = (@:privateAccess out123.b);
                    pos105 = (@:privateAccess out123.pos);
                    @:privateAccess out123.pos = pos105 + 1;
                    b97[pos105] = 0;
                } else {
                    out124 = __ctx.out;
                    if ((@:privateAccess out124.pos) == (@:privateAccess out124.size)) {
                        (@:privateAccess out124.__expand(0));
                    }
                    b98 = (@:privateAccess out124.b);
                    pos106 = (@:privateAccess out124.pos);
                    @:privateAccess out124.pos = pos106 + 1;
                    b98[pos106] = 1;
                    vCells = cast(v.cells, Int);
                    if (vCells >= 0 && vCells < 128) {
                        out125 = __ctx.out;
                        if ((@:privateAccess out125.pos) == (@:privateAccess out125.size)) {
                            (@:privateAccess out125.__expand(0));
                        }
                        b99 = (@:privateAccess out125.b);
                        pos107 = (@:privateAccess out125.pos);
                        @:privateAccess out125.pos = pos107 + 1;
                        b99[pos107] = vCells;
                    } else {
                        out126 = __ctx.out;
                        if ((@:privateAccess out126.pos) == (@:privateAccess out126.size)) {
                            (@:privateAccess out126.__expand(0));
                        }
                        b100 = (@:privateAccess out126.b);
                        pos108 = (@:privateAccess out126.pos);
                        @:privateAccess out126.pos = pos108 + 1;
                        b100[pos108] = 128;
                        out127 = __ctx.out;
                        if ((@:privateAccess out127.size) < (@:privateAccess out127.pos) + 4) {
                            (@:privateAccess out127.__expand(0));
                        }
                        (@:privateAccess out127.b).setI32((@:privateAccess out127.pos), vCells);
                        @:privateAccess out127.pos += 4;
                    }
                }
            }
            if (fbits & 16 != 0) {
                if (v.doorCost == null) {
                    out128 = __ctx.out;
                    if ((@:privateAccess out128.pos) == (@:privateAccess out128.size)) {
                        (@:privateAccess out128.__expand(0));
                    }
                    b101 = (@:privateAccess out128.b);
                    pos109 = (@:privateAccess out128.pos);
                    @:privateAccess out128.pos = pos109 + 1;
                    b101[pos109] = 0;
                } else {
                    out129 = __ctx.out;
                    if ((@:privateAccess out129.pos) == (@:privateAccess out129.size)) {
                        (@:privateAccess out129.__expand(0));
                    }
                    b102 = (@:privateAccess out129.b);
                    pos110 = (@:privateAccess out129.pos);
                    @:privateAccess out129.pos = pos110 + 1;
                    b102[pos110] = 1;
                    vDoorCost = cast(v.doorCost, Int);
                    if (vDoorCost >= 0 && vDoorCost < 128) {
                        out130 = __ctx.out;
                        if ((@:privateAccess out130.pos) == (@:privateAccess out130.size)) {
                            (@:privateAccess out130.__expand(0));
                        }
                        b103 = (@:privateAccess out130.b);
                        pos111 = (@:privateAccess out130.pos);
                        @:privateAccess out130.pos = pos111 + 1;
                        b103[pos111] = vDoorCost;
                    } else {
                        out131 = __ctx.out;
                        if ((@:privateAccess out131.pos) == (@:privateAccess out131.size)) {
                            (@:privateAccess out131.__expand(0));
                        }
                        b104 = (@:privateAccess out131.b);
                        pos112 = (@:privateAccess out131.pos);
                        @:privateAccess out131.pos = pos112 + 1;
                        b104[pos112] = 128;
                        out132 = __ctx.out;
                        if ((@:privateAccess out132.size) < (@:privateAccess out132.pos) + 4) {
                            (@:privateAccess out132.__expand(0));
                        }
                        (@:privateAccess out132.b).setI32((@:privateAccess out132.pos), vDoorCost);
                        @:privateAccess out132.pos += 4;
                    }
                }
            }
            if (fbits & 32 != 0) {
                if (v.doorCurse == null) {
                    out133 = __ctx.out;
                    if ((@:privateAccess out133.pos) == (@:privateAccess out133.size)) {
                        (@:privateAccess out133.__expand(0));
                    }
                    b105 = (@:privateAccess out133.b);
                    pos113 = (@:privateAccess out133.pos);
                    @:privateAccess out133.pos = pos113 + 1;
                    b105[pos113] = 0;
                } else {
                    out134 = __ctx.out;
                    if ((@:privateAccess out134.pos) == (@:privateAccess out134.size)) {
                        (@:privateAccess out134.__expand(0));
                    }
                    b106 = (@:privateAccess out134.b);
                    pos114 = (@:privateAccess out134.pos);
                    @:privateAccess out134.pos = pos114 + 1;
                    b106[pos114] = 1;
                    vDoorCurse = cast(v.doorCurse, Int);
                    if (vDoorCurse >= 0 && vDoorCurse < 128) {
                        out135 = __ctx.out;
                        if ((@:privateAccess out135.pos) == (@:privateAccess out135.size)) {
                            (@:privateAccess out135.__expand(0));
                        }
                        b107 = (@:privateAccess out135.b);
                        pos115 = (@:privateAccess out135.pos);
                        @:privateAccess out135.pos = pos115 + 1;
                        b107[pos115] = vDoorCurse;
                    } else {
                        out136 = __ctx.out;
                        if ((@:privateAccess out136.pos) == (@:privateAccess out136.size)) {
                            (@:privateAccess out136.__expand(0));
                        }
                        b108 = (@:privateAccess out136.b);
                        pos116 = (@:privateAccess out136.pos);
                        @:privateAccess out136.pos = pos116 + 1;
                        b108[pos116] = 128;
                        out137 = __ctx.out;
                        if ((@:privateAccess out137.size) < (@:privateAccess out137.pos) + 4) {
                            (@:privateAccess out137.__expand(0));
                        }
                        (@:privateAccess out137.b).setI32((@:privateAccess out137.pos), vDoorCurse);
                        @:privateAccess out137.pos += 4;
                    }
                }
            }
            if (fbits & 64 != 0) {
                if (v.flaskRefill == null) {
                    out138 = __ctx.out;
                    if ((@:privateAccess out138.pos) == (@:privateAccess out138.size)) {
                        (@:privateAccess out138.__expand(0));
                    }
                    b109 = (@:privateAccess out138.b);
                    pos117 = (@:privateAccess out138.pos);
                    @:privateAccess out138.pos = pos117 + 1;
                    b109[pos117] = 0;
                } else {
                    out139 = __ctx.out;
                    if ((@:privateAccess out139.pos) == (@:privateAccess out139.size)) {
                        (@:privateAccess out139.__expand(0));
                    }
                    b110 = (@:privateAccess out139.b);
                    pos118 = (@:privateAccess out139.pos);
                    @:privateAccess out139.pos = pos118 + 1;
                    b110[pos118] = 1;
                    var1681 = (cast(v.flaskRefill, Bool) ? 1 : 0);
                    out140 = __ctx.out;
                    if ((@:privateAccess out140.pos) == (@:privateAccess out140.size)) {
                        (@:privateAccess out140.__expand(0));
                    }
                    b111 = (@:privateAccess out140.b);
                    pos119 = (@:privateAccess out140.pos);
                    @:privateAccess out140.pos = pos119 + 1;
                    b111[pos119] = var1681;
                }
            }
            if (fbits & 128 != 0) {
                if (v.forcePauseTimer == null) {
                    out141 = __ctx.out;
                    if ((@:privateAccess out141.pos) == (@:privateAccess out141.size)) {
                        (@:privateAccess out141.__expand(0));
                    }
                    b112 = (@:privateAccess out141.b);
                    pos120 = (@:privateAccess out141.pos);
                    @:privateAccess out141.pos = pos120 + 1;
                    b112[pos120] = 0;
                } else {
                    out142 = __ctx.out;
                    if ((@:privateAccess out142.pos) == (@:privateAccess out142.size)) {
                        (@:privateAccess out142.__expand(0));
                    }
                    b113 = (@:privateAccess out142.b);
                    pos121 = (@:privateAccess out142.pos);
                    @:privateAccess out142.pos = pos121 + 1;
                    b113[pos121] = 1;
                    var1714 = (cast(v.forcePauseTimer, Bool) ? 1 : 0);
                    out143 = __ctx.out;
                    if ((@:privateAccess out143.pos) == (@:privateAccess out143.size)) {
                        (@:privateAccess out143.__expand(0));
                    }
                    b114 = (@:privateAccess out143.b);
                    pos122 = (@:privateAccess out143.pos);
                    @:privateAccess out143.pos = pos122 + 1;
                    b114[pos122] = var1714;
                }
            }
            if (fbits & 256 != 0) {
                hxbit.enumSer.Macros.Level_MerchantType.doSerialize(__ctx, v.forcedMerchantType);
            }
            if (fbits & 512 != 0) {
                if (v.isCliffPath == null) {
                    out144 = __ctx.out;
                    if ((@:privateAccess out144.pos) == (@:privateAccess out144.size)) {
                        (@:privateAccess out144.__expand(0));
                    }
                    b115 = (@:privateAccess out144.b);
                    pos123 = (@:privateAccess out144.pos);
                    @:privateAccess out144.pos = pos123 + 1;
                    b115[pos123] = 0;
                } else {
                    out145 = __ctx.out;
                    if ((@:privateAccess out145.pos) == (@:privateAccess out145.size)) {
                        (@:privateAccess out145.__expand(0));
                    }
                    b116 = (@:privateAccess out145.b);
                    pos124 = (@:privateAccess out145.pos);
                    @:privateAccess out145.pos = pos124 + 1;
                    b116[pos124] = 1;
                    var1751 = (cast(v.isCliffPath, Bool) ? 1 : 0);
                    out146 = __ctx.out;
                    if ((@:privateAccess out146.pos) == (@:privateAccess out146.size)) {
                        (@:privateAccess out146.__expand(0));
                    }
                    b117 = (@:privateAccess out146.b);
                    pos125 = (@:privateAccess out146.pos);
                    @:privateAccess out146.pos = pos125 + 1;
                    b117[pos125] = var1751;
                }
            }
            if (fbits & 1024 != 0) {
                vItemInWall = v.itemInWall;
                if (vItemInWall == null) {
                    out147 = __ctx.out;
                    if ((@:privateAccess out147.pos) == (@:privateAccess out147.size)) {
                        (@:privateAccess out147.__expand(0));
                    }
                    b118 = (@:privateAccess out147.b);
                    pos126 = (@:privateAccess out147.pos);
                    @:privateAccess out147.pos = pos126 + 1;
                    b118[pos126] = 0;
                } else {
                    ofString10 = haxe.io.Bytes.ofString(vItemInWall, null);
                    var1777 = ofString10.length + 1;
                    if (var1777 >= 0 && var1777 < 128) {
                        out148 = __ctx.out;
                        if ((@:privateAccess out148.pos) == (@:privateAccess out148.size)) {
                            (@:privateAccess out148.__expand(0));
                        }
                        b119 = (@:privateAccess out148.b);
                        pos127 = (@:privateAccess out148.pos);
                        @:privateAccess out148.pos = pos127 + 1;
                        b119[pos127] = var1777;
                    } else {
                        out149 = __ctx.out;
                        if ((@:privateAccess out149.pos) == (@:privateAccess out149.size)) {
                            (@:privateAccess out149.__expand(0));
                        }
                        b120 = (@:privateAccess out149.b);
                        pos128 = (@:privateAccess out149.pos);
                        @:privateAccess out149.pos = pos128 + 1;
                        b120[pos128] = 128;
                        out150 = __ctx.out;
                        if ((@:privateAccess out150.size) < (@:privateAccess out150.pos) + 4) {
                            (@:privateAccess out150.__expand(0));
                        }
                        (@:privateAccess out150.b).setI32((@:privateAccess out150.pos), var1777);
                        @:privateAccess out150.pos += 4;
                    }
                    (@:privateAccess __ctx.out.__add((@:privateAccess ofString10.b), 0, ofString10.length));
                }
            }
            if (fbits & 2048 != 0) {
                if (v.itemLevelBonus == null) {
                    out151 = __ctx.out;
                    if ((@:privateAccess out151.pos) == (@:privateAccess out151.size)) {
                        (@:privateAccess out151.__expand(0));
                    }
                    b121 = (@:privateAccess out151.b);
                    pos129 = (@:privateAccess out151.pos);
                    @:privateAccess out151.pos = pos129 + 1;
                    b121[pos129] = 0;
                } else {
                    out152 = __ctx.out;
                    if ((@:privateAccess out152.pos) == (@:privateAccess out152.size)) {
                        (@:privateAccess out152.__expand(0));
                    }
                    b122 = (@:privateAccess out152.b);
                    pos130 = (@:privateAccess out152.pos);
                    @:privateAccess out152.pos = pos130 + 1;
                    b122[pos130] = 1;
                    vItemLevelBonus = cast(v.itemLevelBonus, Int);
                    if (vItemLevelBonus >= 0 && vItemLevelBonus < 128) {
                        out153 = __ctx.out;
                        if ((@:privateAccess out153.pos) == (@:privateAccess out153.size)) {
                            (@:privateAccess out153.__expand(0));
                        }
                        b123 = (@:privateAccess out153.b);
                        pos131 = (@:privateAccess out153.pos);
                        @:privateAccess out153.pos = pos131 + 1;
                        b123[pos131] = vItemLevelBonus;
                    } else {
                        out154 = __ctx.out;
                        if ((@:privateAccess out154.pos) == (@:privateAccess out154.size)) {
                            (@:privateAccess out154.__expand(0));
                        }
                        b124 = (@:privateAccess out154.b);
                        pos132 = (@:privateAccess out154.pos);
                        @:privateAccess out154.pos = pos132 + 1;
                        b124[pos132] = 128;
                        out155 = __ctx.out;
                        if ((@:privateAccess out155.size) < (@:privateAccess out155.pos) + 4) {
                            (@:privateAccess out155.__expand(0));
                        }
                        (@:privateAccess out155.b).setI32((@:privateAccess out155.pos), vItemLevelBonus);
                        @:privateAccess out155.pos += 4;
                    }
                }
            }
            if (fbits & 4096 != 0) {
                if (v.killsMultiTreasure == null) {
                    out156 = __ctx.out;
                    if ((@:privateAccess out156.pos) == (@:privateAccess out156.size)) {
                        (@:privateAccess out156.__expand(0));
                    }
                    b125 = (@:privateAccess out156.b);
                    pos133 = (@:privateAccess out156.pos);
                    @:privateAccess out156.pos = pos133 + 1;
                    b125[pos133] = 0;
                } else {
                    out157 = __ctx.out;
                    if ((@:privateAccess out157.pos) == (@:privateAccess out157.size)) {
                        (@:privateAccess out157.__expand(0));
                    }
                    b126 = (@:privateAccess out157.b);
                    pos134 = (@:privateAccess out157.pos);
                    @:privateAccess out157.pos = pos134 + 1;
                    b126[pos134] = 1;
                    var1890 = (cast(v.killsMultiTreasure, Bool) ? 1 : 0);
                    out158 = __ctx.out;
                    if ((@:privateAccess out158.pos) == (@:privateAccess out158.size)) {
                        (@:privateAccess out158.__expand(0));
                    }
                    b127 = (@:privateAccess out158.b);
                    pos135 = (@:privateAccess out158.pos);
                    @:privateAccess out158.pos = pos135 + 1;
                    b127[pos135] = var1890;
                }
            }
            if (fbits & 8192 != 0) {
                if (v.locked == null) {
                    out159 = __ctx.out;
                    if ((@:privateAccess out159.pos) == (@:privateAccess out159.size)) {
                        (@:privateAccess out159.__expand(0));
                    }
                    b128 = (@:privateAccess out159.b);
                    pos136 = (@:privateAccess out159.pos);
                    @:privateAccess out159.pos = pos136 + 1;
                    b128[pos136] = 0;
                } else {
                    out160 = __ctx.out;
                    if ((@:privateAccess out160.pos) == (@:privateAccess out160.size)) {
                        (@:privateAccess out160.__expand(0));
                    }
                    b129 = (@:privateAccess out160.b);
                    pos137 = (@:privateAccess out160.pos);
                    @:privateAccess out160.pos = pos137 + 1;
                    b129[pos137] = 1;
                    var1923 = (cast(v.locked, Bool) ? 1 : 0);
                    out161 = __ctx.out;
                    if ((@:privateAccess out161.pos) == (@:privateAccess out161.size)) {
                        (@:privateAccess out161.__expand(0));
                    }
                    b130 = (@:privateAccess out161.b);
                    pos138 = (@:privateAccess out161.pos);
                    @:privateAccess out161.pos = pos138 + 1;
                    b130[pos138] = var1923;
                }
            }
            if (fbits & 16384 != 0) {
                if (v.maxPerks == null) {
                    out162 = __ctx.out;
                    if ((@:privateAccess out162.pos) == (@:privateAccess out162.size)) {
                        (@:privateAccess out162.__expand(0));
                    }
                    b131 = (@:privateAccess out162.b);
                    pos139 = (@:privateAccess out162.pos);
                    @:privateAccess out162.pos = pos139 + 1;
                    b131[pos139] = 0;
                } else {
                    out163 = __ctx.out;
                    if ((@:privateAccess out163.pos) == (@:privateAccess out163.size)) {
                        (@:privateAccess out163.__expand(0));
                    }
                    b132 = (@:privateAccess out163.b);
                    pos140 = (@:privateAccess out163.pos);
                    @:privateAccess out163.pos = pos140 + 1;
                    b132[pos140] = 1;
                    vMaxPerks = cast(v.maxPerks, Int);
                    if (vMaxPerks >= 0 && vMaxPerks < 128) {
                        out164 = __ctx.out;
                        if ((@:privateAccess out164.pos) == (@:privateAccess out164.size)) {
                            (@:privateAccess out164.__expand(0));
                        }
                        b133 = (@:privateAccess out164.b);
                        pos141 = (@:privateAccess out164.pos);
                        @:privateAccess out164.pos = pos141 + 1;
                        b133[pos141] = vMaxPerks;
                    } else {
                        out165 = __ctx.out;
                        if ((@:privateAccess out165.pos) == (@:privateAccess out165.size)) {
                            (@:privateAccess out165.__expand(0));
                        }
                        b134 = (@:privateAccess out165.b);
                        pos142 = (@:privateAccess out165.pos);
                        @:privateAccess out165.pos = pos142 + 1;
                        b134[pos142] = 128;
                        out166 = __ctx.out;
                        if ((@:privateAccess out166.size) < (@:privateAccess out166.pos) + 4) {
                            (@:privateAccess out166.__expand(0));
                        }
                        (@:privateAccess out166.b).setI32((@:privateAccess out166.pos), vMaxPerks);
                        @:privateAccess out166.pos += 4;
                    }
                }
            }
            if (fbits & 32768 != 0) {
                if (v.mins == null) {
                    out167 = __ctx.out;
                    if ((@:privateAccess out167.pos) == (@:privateAccess out167.size)) {
                        (@:privateAccess out167.__expand(0));
                    }
                    b135 = (@:privateAccess out167.b);
                    pos143 = (@:privateAccess out167.pos);
                    @:privateAccess out167.pos = pos143 + 1;
                    b135[pos143] = 0;
                } else {
                    out168 = __ctx.out;
                    if ((@:privateAccess out168.pos) == (@:privateAccess out168.size)) {
                        (@:privateAccess out168.__expand(0));
                    }
                    b136 = (@:privateAccess out168.b);
                    pos144 = (@:privateAccess out168.pos);
                    @:privateAccess out168.pos = pos144 + 1;
                    b136[pos144] = 1;
                    vMins = cast(v.mins, Float);
                    out169 = __ctx.out;
                    if ((@:privateAccess out169.size) < (@:privateAccess out169.pos) + 4) {
                        (@:privateAccess out169.__expand(0));
                    }
                    if ((@:privateAccess out169.pos) & 3 == 0) {
                        (@:privateAccess out169.b).setF32((@:privateAccess out169.pos), vMins);
                    } else {
                        bytesAlignBuffer = (@:privateAccess haxe.io.Bytes.alignBuffer);
                        bytesAlignBuffer.setF32(0, vMins);
                        ((@:privateAccess out169.b)).blit((@:privateAccess out169.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                    }
                    @:privateAccess out169.pos += 4;
                }
            }
            if (fbits & 65536 != 0) {
                if (v.noHealingShop == null) {
                    out170 = __ctx.out;
                    if ((@:privateAccess out170.pos) == (@:privateAccess out170.size)) {
                        (@:privateAccess out170.__expand(0));
                    }
                    b137 = (@:privateAccess out170.b);
                    pos145 = (@:privateAccess out170.pos);
                    @:privateAccess out170.pos = pos145 + 1;
                    b137[pos145] = 0;
                } else {
                    out171 = __ctx.out;
                    if ((@:privateAccess out171.pos) == (@:privateAccess out171.size)) {
                        (@:privateAccess out171.__expand(0));
                    }
                    b138 = (@:privateAccess out171.b);
                    pos146 = (@:privateAccess out171.pos);
                    @:privateAccess out171.pos = pos146 + 1;
                    b138[pos146] = 1;
                    var2056 = (cast(v.noHealingShop, Bool) ? 1 : 0);
                    out172 = __ctx.out;
                    if ((@:privateAccess out172.pos) == (@:privateAccess out172.size)) {
                        (@:privateAccess out172.__expand(0));
                    }
                    b139 = (@:privateAccess out172.b);
                    pos147 = (@:privateAccess out172.pos);
                    @:privateAccess out172.pos = pos147 + 1;
                    b139[pos147] = var2056;
                }
            }
            if (fbits & 131072 != 0) {
                if (v.shouldBeFlipped == null) {
                    out173 = __ctx.out;
                    if ((@:privateAccess out173.pos) == (@:privateAccess out173.size)) {
                        (@:privateAccess out173.__expand(0));
                    }
                    b140 = (@:privateAccess out173.b);
                    pos148 = (@:privateAccess out173.pos);
                    @:privateAccess out173.pos = pos148 + 1;
                    b140[pos148] = 0;
                } else {
                    out174 = __ctx.out;
                    if ((@:privateAccess out174.pos) == (@:privateAccess out174.size)) {
                        (@:privateAccess out174.__expand(0));
                    }
                    b141 = (@:privateAccess out174.b);
                    pos149 = (@:privateAccess out174.pos);
                    @:privateAccess out174.pos = pos149 + 1;
                    b141[pos149] = 1;
                    var2089 = (cast(v.shouldBeFlipped, Bool) ? 1 : 0);
                    out175 = __ctx.out;
                    if ((@:privateAccess out175.pos) == (@:privateAccess out175.size)) {
                        (@:privateAccess out175.__expand(0));
                    }
                    b142 = (@:privateAccess out175.b);
                    pos150 = (@:privateAccess out175.pos);
                    @:privateAccess out175.pos = pos150 + 1;
                    b142[pos150] = var2089;
                }
            }
            if (fbits & 262144 != 0) {
                vSpecificBiome = v.specificBiome;
                if (vSpecificBiome == null) {
                    out176 = __ctx.out;
                    if ((@:privateAccess out176.pos) == (@:privateAccess out176.size)) {
                        (@:privateAccess out176.__expand(0));
                    }
                    b143 = (@:privateAccess out176.b);
                    pos151 = (@:privateAccess out176.pos);
                    @:privateAccess out176.pos = pos151 + 1;
                    b143[pos151] = 0;
                } else {
                    ofString11 = haxe.io.Bytes.ofString(vSpecificBiome, null);
                    var2115 = ofString11.length + 1;
                    if (var2115 >= 0 && var2115 < 128) {
                        out177 = __ctx.out;
                        if ((@:privateAccess out177.pos) == (@:privateAccess out177.size)) {
                            (@:privateAccess out177.__expand(0));
                        }
                        b144 = (@:privateAccess out177.b);
                        pos152 = (@:privateAccess out177.pos);
                        @:privateAccess out177.pos = pos152 + 1;
                        b144[pos152] = var2115;
                    } else {
                        out178 = __ctx.out;
                        if ((@:privateAccess out178.pos) == (@:privateAccess out178.size)) {
                            (@:privateAccess out178.__expand(0));
                        }
                        b145 = (@:privateAccess out178.b);
                        pos153 = (@:privateAccess out178.pos);
                        @:privateAccess out178.pos = pos153 + 1;
                        b145[pos153] = 128;
                        out179 = __ctx.out;
                        if ((@:privateAccess out179.size) < (@:privateAccess out179.pos) + 4) {
                            (@:privateAccess out179.__expand(0));
                        }
                        (@:privateAccess out179.b).setI32((@:privateAccess out179.pos), var2115);
                        @:privateAccess out179.pos += 4;
                    }
                    (@:privateAccess __ctx.out.__add((@:privateAccess ofString11.b), 0, ofString11.length));
                }
            }
            if (fbits & 524288 != 0) {
                if (v.subTeleportTo == null) {
                    out180 = __ctx.out;
                    if ((@:privateAccess out180.pos) == (@:privateAccess out180.size)) {
                        (@:privateAccess out180.__expand(0));
                    }
                    b146 = (@:privateAccess out180.b);
                    pos154 = (@:privateAccess out180.pos);
                    @:privateAccess out180.pos = pos154 + 1;
                    b146[pos154] = 0;
                } else {
                    out181 = __ctx.out;
                    if ((@:privateAccess out181.pos) == (@:privateAccess out181.size)) {
                        (@:privateAccess out181.__expand(0));
                    }
                    b147 = (@:privateAccess out181.b);
                    pos155 = (@:privateAccess out181.pos);
                    @:privateAccess out181.pos = pos155 + 1;
                    b147[pos155] = 1;
                    vSubTeleportTo = cast(v.subTeleportTo, Int);
                    if (vSubTeleportTo >= 0 && vSubTeleportTo < 128) {
                        out182 = __ctx.out;
                        if ((@:privateAccess out182.pos) == (@:privateAccess out182.size)) {
                            (@:privateAccess out182.__expand(0));
                        }
                        b148 = (@:privateAccess out182.b);
                        pos156 = (@:privateAccess out182.pos);
                        @:privateAccess out182.pos = pos156 + 1;
                        b148[pos156] = vSubTeleportTo;
                    } else {
                        out183 = __ctx.out;
                        if ((@:privateAccess out183.pos) == (@:privateAccess out183.size)) {
                            (@:privateAccess out183.__expand(0));
                        }
                        b149 = (@:privateAccess out183.b);
                        pos157 = (@:privateAccess out183.pos);
                        @:privateAccess out183.pos = pos157 + 1;
                        b149[pos157] = 128;
                        out184 = __ctx.out;
                        if ((@:privateAccess out184.size) < (@:privateAccess out184.pos) + 4) {
                            (@:privateAccess out184.__expand(0));
                        }
                        (@:privateAccess out184.b).setI32((@:privateAccess out184.pos), vSubTeleportTo);
                        @:privateAccess out184.pos += 4;
                    }
                }
            }
            if (fbits & 1048576 != 0) {
                if (v.timedMultiTreasure == null) {
                    out185 = __ctx.out;
                    if ((@:privateAccess out185.pos) == (@:privateAccess out185.size)) {
                        (@:privateAccess out185.__expand(0));
                    }
                    b150 = (@:privateAccess out185.b);
                    pos158 = (@:privateAccess out185.pos);
                    @:privateAccess out185.pos = pos158 + 1;
                    b150[pos158] = 0;
                } else {
                    out186 = __ctx.out;
                    if ((@:privateAccess out186.pos) == (@:privateAccess out186.size)) {
                        (@:privateAccess out186.__expand(0));
                    }
                    b151 = (@:privateAccess out186.b);
                    pos159 = (@:privateAccess out186.pos);
                    @:privateAccess out186.pos = pos159 + 1;
                    b151[pos159] = 1;
                    var2228 = (cast(v.timedMultiTreasure, Bool) ? 1 : 0);
                    out187 = __ctx.out;
                    if ((@:privateAccess out187.pos) == (@:privateAccess out187.size)) {
                        (@:privateAccess out187.__expand(0));
                    }
                    b152 = (@:privateAccess out187.b);
                    pos160 = (@:privateAccess out187.pos);
                    @:privateAccess out187.pos = pos160 + 1;
                    b152[pos160] = var2228;
                }
            }
            if (fbits & 2097152 != 0) {
                if (v.zDoorLock == null) {
                    out188 = __ctx.out;
                    if ((@:privateAccess out188.pos) == (@:privateAccess out188.size)) {
                        (@:privateAccess out188.__expand(0));
                    }
                    b153 = (@:privateAccess out188.b);
                    pos161 = (@:privateAccess out188.pos);
                    @:privateAccess out188.pos = pos161 + 1;
                    b153[pos161] = 0;
                } else {
                    out189 = __ctx.out;
                    if ((@:privateAccess out189.pos) == (@:privateAccess out189.size)) {
                        (@:privateAccess out189.__expand(0));
                    }
                    b154 = (@:privateAccess out189.b);
                    pos162 = (@:privateAccess out189.pos);
                    @:privateAccess out189.pos = pos162 + 1;
                    b154[pos162] = 1;
                    var2261 = (cast(v.zDoorLock, Bool) ? 1 : 0);
                    out190 = __ctx.out;
                    if ((@:privateAccess out190.pos) == (@:privateAccess out190.size)) {
                        (@:privateAccess out190.__expand(0));
                    }
                    b155 = (@:privateAccess out190.b);
                    pos163 = (@:privateAccess out190.pos);
                    @:privateAccess out190.pos = pos163 + 1;
                    b155[pos163] = var2261;
                }
            }
            if (fbits & 4194304 != 0) {
                hxbit.enumSer.Macros.Level_ZDoorType.doSerialize(__ctx, v.zDoorType);
            }
        }
    }

    public function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = new hxbit.Schema();
        schema.fieldsNames.push("id");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("rType");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PString);
        schema.fieldsNames.push("rGroup");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("rTemplate");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PString);
        schema.fieldsNames.push("revealed");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("x");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("y");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("wid");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("hei");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("map");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("level.LevelMap"));
        schema.fieldsNames.push("markers");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PSerializable("level.Marker") : Dynamic)));
        schema.fieldsNames.push("tplName");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PString);
        schema.fieldsNames.push("name");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PString);
        schema.fieldsNames.push("parent");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("level.Room"));
        schema.fieldsNames.push("children");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PSerializable("level.Room") : Dynamic)));
        schema.fieldsNames.push("links");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PSerializable("level.RoomLink") : Dynamic)));
        schema.fieldsNames.push("flags");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFlags((hxbit.PropTypeDesc.PEnum("level.RoomFlag") : Dynamic)));
        schema.fieldsNames.push("spawnDistance");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("metaGates");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PString : Dynamic)));
        schema.fieldsNames.push("exitLevel");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PString);
        schema.fieldsNames.push("exitName");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PString);
        schema.fieldsNames.push("exitColor");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PInt : Dynamic)));
        schema.fieldsNames.push("isZChild");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("zLinks");
        var schemaFieldsTypes: Array<hxbit.PropTypeDesc> = cast schema.fieldsTypes;
        var var8: hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }> = new hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }>(4);
        var8[0] = cast { name: "contentClue", opt: true, type: hxbit.PropTypeDesc.PEnum("level.ZDoorContentClue") };
        var8[1] = cast { name: "doorId", opt: false, type: hxbit.PropTypeDesc.PString };
        var8[2] = cast { name: "id", opt: false, type: hxbit.PropTypeDesc.PInt };
        var8[3] = cast { name: "map", opt: false, type: hxbit.PropTypeDesc.PSerializable("level.LevelMap") };
        schemaFieldsTypes.push(hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PObj(cast hl.types.ArrayObj.alloc(var8)) : Dynamic)));
        schema.fieldsNames.push("npcs");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PEnum("NpcId") : Dynamic)));
        schema.fieldsNames.push("mobs");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PSerializable("level.Mob") : Dynamic)));
        schema.fieldsNames.push("loots");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PEnum("level.RoomLoot") : Dynamic)));
        schema.fieldsNames.push("secretLevels");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PSerializable("tool.InventItem") : Dynamic)));
        schema.fieldsNames.push("merchant");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("level.MerchantData"));
        schema.fieldsNames.push("genData");
        var schemaFieldsTypes2: Array<hxbit.PropTypeDesc> = cast schema.fieldsTypes;
        var var232: hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }> = new hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }>(23);
        var232[0] = cast { name: "altarItemGroup", opt: true, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PInt : Dynamic)) };
        var232[1] = cast { name: "brLegendaryMultiTreasure", opt: true, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PBool : Dynamic)) };
        var232[2] = cast { name: "broken", opt: true, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PBool : Dynamic)) };
        var232[3] = cast { name: "cells", opt: true, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PInt : Dynamic)) };
        var232[4] = cast { name: "doorCost", opt: true, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PInt : Dynamic)) };
        var232[5] = cast { name: "doorCurse", opt: true, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PInt : Dynamic)) };
        var232[6] = cast { name: "flaskRefill", opt: true, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PBool : Dynamic)) };
        var232[7] = cast { name: "forcePauseTimer", opt: true, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PBool : Dynamic)) };
        var232[8] = cast { name: "forcedMerchantType", opt: true, type: hxbit.PropTypeDesc.PEnum("level.MerchantType") };
        var232[9] = cast { name: "isCliffPath", opt: true, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PBool : Dynamic)) };
        var232[10] = cast { name: "itemInWall", opt: true, type: hxbit.PropTypeDesc.PString };
        var232[11] = cast { name: "itemLevelBonus", opt: true, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PInt : Dynamic)) };
        var232[12] = cast { name: "killsMultiTreasure", opt: true, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PBool : Dynamic)) };
        var232[13] = cast { name: "locked", opt: true, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PBool : Dynamic)) };
        var232[14] = cast { name: "maxPerks", opt: true, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PInt : Dynamic)) };
        var232[15] = cast { name: "mins", opt: true, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PFloat : Dynamic)) };
        var232[16] = cast { name: "noHealingShop", opt: true, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PBool : Dynamic)) };
        var232[17] = cast { name: "shouldBeFlipped", opt: true, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PBool : Dynamic)) };
        var232[18] = cast { name: "specificBiome", opt: true, type: hxbit.PropTypeDesc.PString };
        var232[19] = cast { name: "subTeleportTo", opt: true, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PInt : Dynamic)) };
        var232[20] = cast { name: "timedMultiTreasure", opt: true, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PBool : Dynamic)) };
        var232[21] = cast { name: "zDoorLock", opt: true, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PBool : Dynamic)) };
        var232[22] = cast { name: "zDoorType", opt: true, type: hxbit.PropTypeDesc.PEnum("level.ZDoorType") };
        schemaFieldsTypes2.push(hxbit.PropTypeDesc.PObj(cast hl.types.ArrayObj.alloc(var232)));
        schema.isFinal = hxbit.Serializer.isClassFinal(Room.__clid);
        return schema;
    }

    public function unserializeInit(): Void {
        this.platforms = ([] : Array<Platform>);
    }

    public function unserialize(__ctx: hxbit.Serializer): Void {
        var v0: String;
        var var21: Array<Marker>;
        var e0: Marker;
        var var9: String;
        var var11: String;
        var var280: Array<Room>;
        var e01: Room;
        var var305: Array<RoomLink>;
        var e02: RoomLink;
        var var355: Array<String>;
        var input19: haxe.io.Bytes;
        var inPos3: Int;
        var var45: Int;
        var var365: Int;
        var inPos20: Int;
        var inPos21: Int;
        var e035: String;
        var var373: Int;
        var inPos22: Int;
        var var30: String;
        var var461: Array<{ var contentClue: ZDoorContentClue; var doorId: String; var id: Int; var map: LevelMap; }>;
        var input26: haxe.io.Bytes;
        var inPos29: Int;
        var var471: Int;
        var var473: Int;
        var inPos30: Int;
        var inPos31: Int;
        var e034: { var contentClue: ZDoorContentClue; var doorId: String; var id: Int; var map: LevelMap; };
        var var481: Int;
        var var482: LevelMap;
        var var483: String;
        var var54: ZDoorContentClue;
        var input27: haxe.io.Bytes;
        var inPos32: Int;
        var var492: Int;
        var var494: Int;
        var inPos33: Int;
        var inPos34: Int;
        var var49: String;
        var var502: Int;
        var inPos35: Int;
        var input28: haxe.io.Bytes;
        var inPos36: Int;
        var var510: Int;
        var var512: Int;
        var inPos37: Int;
        var inPos38: Int;
        var var543: Array<NpcId>;
        var e033: NpcId;
        var var567: Array<Mob>;
        var e032: Mob;
        var var593: Array<RoomLoot>;
        var e031: RoomLoot;
        var var617: Array<tool.InventItem>;
        var e03: tool.InventItem;
        var input34: haxe.io.Bytes;
        var inPos44: Int;
        var var649: Int;
        var get3: Int;
        var input35: haxe.io.Bytes;
        var inPos45: Int;
        var var655: Int;
        var v11: Int;
        var input36: haxe.io.Bytes;
        var inPos46: Int;
        var var670: Int;
        var get4: Int;
        var input37: haxe.io.Bytes;
        var inPos47: Int;
        var input38: haxe.io.Bytes;
        var inPos48: Int;
        var var687: Int;
        var get5: Int;
        var input39: haxe.io.Bytes;
        var inPos49: Int;
        var input40: haxe.io.Bytes;
        var inPos50: Int;
        var var705: Int;
        var get6: Int;
        var input41: haxe.io.Bytes;
        var inPos51: Int;
        var var712: Int;
        var var714: Int;
        var input42: haxe.io.Bytes;
        var inPos52: Int;
        var var728: Int;
        var get7: Int;
        var input43: haxe.io.Bytes;
        var inPos53: Int;
        var var735: Int;
        var var737: Int;
        var input44: haxe.io.Bytes;
        var inPos54: Int;
        var var751: Int;
        var get8: Int;
        var input45: haxe.io.Bytes;
        var inPos55: Int;
        var var758: Int;
        var var760: Int;
        var input46: haxe.io.Bytes;
        var inPos56: Int;
        var var774: Int;
        var get9: Int;
        var input47: haxe.io.Bytes;
        var inPos57: Int;
        var input48: haxe.io.Bytes;
        var inPos58: Int;
        var var792: Int;
        var get10: Int;
        var input49: haxe.io.Bytes;
        var inPos59: Int;
        var __e: MerchantType;
        var input50: haxe.io.Bytes;
        var inPos60: Int;
        var var813: Int;
        var get11: Int;
        var input51: haxe.io.Bytes;
        var inPos61: Int;
        var input52: haxe.io.Bytes;
        var inPos62: Int;
        var var831: Int;
        var var833: Int;
        var v1: String;
        var input53: haxe.io.Bytes;
        var inPos63: Int;
        var var854: Int;
        var get12: Int;
        var input54: haxe.io.Bytes;
        var inPos64: Int;
        var var861: Int;
        var var863: Int;
        var input55: haxe.io.Bytes;
        var inPos65: Int;
        var var877: Int;
        var get13: Int;
        var input56: haxe.io.Bytes;
        var inPos66: Int;
        var input57: haxe.io.Bytes;
        var inPos67: Int;
        var var895: Int;
        var get14: Int;
        var input58: haxe.io.Bytes;
        var inPos68: Int;
        var input59: haxe.io.Bytes;
        var inPos69: Int;
        var var913: Int;
        var get15: Int;
        var input60: haxe.io.Bytes;
        var inPos70: Int;
        var var920: Int;
        var var922: Int;
        var input61: haxe.io.Bytes;
        var inPos71: Int;
        var var936: Int;
        var float: Float;
        var input62: haxe.io.Bytes;
        var inPos72: Int;
        var var951: Int;
        var get16: Int;
        var input63: haxe.io.Bytes;
        var inPos73: Int;
        var input64: haxe.io.Bytes;
        var inPos74: Int;
        var var969: Int;
        var get17: Int;
        var input65: haxe.io.Bytes;
        var inPos75: Int;
        var input66: haxe.io.Bytes;
        var inPos76: Int;
        var var987: Int;
        var var989: Int;
        var input67: haxe.io.Bytes;
        var inPos77: Int;
        var var1010: Int;
        var get18: Int;
        var input68: haxe.io.Bytes;
        var inPos78: Int;
        var var1017: Int;
        var var1019: Int;
        var input69: haxe.io.Bytes;
        var inPos79: Int;
        var var1033: Int;
        var get19: Int;
        var input70: haxe.io.Bytes;
        var inPos80: Int;
        var input71: haxe.io.Bytes;
        var inPos81: Int;
        var var1051: Int;
        var get20: Int;
        var input72: haxe.io.Bytes;
        var inPos82: Int;
        var __e1: ZDoorType;
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var4: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var99: Int = input2.get(inPos2);
        if (var99 == 128) {
            var99 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.id = var99;
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos4: Int = __ctx.inPos;
        var var108: Int = inPos4;
        __ctx.inPos = inPos4 + 1;
        var var110: Int = input3.get(inPos4);
        if (var110 == 128) {
            var110 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var110 == 0) {
            v0 = null;
        } else {
            v0 = __ctx.input.getString(__ctx.inPos, var110 - 1, null);
            __ctx.inPos += var110 - 1;
        }
        this.rType = v0;
        var input4: haxe.io.Bytes = __ctx.input;
        var inPos5: Int = __ctx.inPos;
        var var125: Int = inPos5;
        __ctx.inPos = inPos5 + 1;
        var v01: Int = input4.get(inPos5);
        if (v01 == 128) {
            v01 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.rGroup = v01;
        var input5: haxe.io.Bytes = __ctx.input;
        var inPos6: Int = __ctx.inPos;
        var var136: Int = inPos6;
        __ctx.inPos = inPos6 + 1;
        var var138: Int = input5.get(inPos6);
        if (var138 == 128) {
            var138 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var138 == 0) {
            v0 = null;
        } else {
            v0 = __ctx.input.getString(__ctx.inPos, var138 - 1, null);
            __ctx.inPos += var138 - 1;
        }
        this.rTemplate = v0;
        var input6: haxe.io.Bytes = __ctx.input;
        var inPos7: Int = __ctx.inPos;
        __ctx.inPos = inPos7 + 1;
        this.revealed = input6.get(inPos7) != 0;
        var input7: haxe.io.Bytes = __ctx.input;
        var inPos8: Int = __ctx.inPos;
        var var162: Int = inPos8;
        __ctx.inPos = inPos8 + 1;
        var var164: Int = input7.get(inPos8);
        if (var164 == 128) {
            var164 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.x = var164;
        var input8: haxe.io.Bytes = __ctx.input;
        var inPos9: Int = __ctx.inPos;
        var var174: Int = inPos9;
        __ctx.inPos = inPos9 + 1;
        var var176: Int = input8.get(inPos9);
        if (var176 == 128) {
            var176 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.y = var176;
        var input9: haxe.io.Bytes = __ctx.input;
        var inPos10: Int = __ctx.inPos;
        var var186: Int = inPos10;
        __ctx.inPos = inPos10 + 1;
        var var188: Int = input9.get(inPos10);
        if (var188 == 128) {
            var188 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.wid = var188;
        var input10: haxe.io.Bytes = __ctx.input;
        var inPos11: Int = __ctx.inPos;
        var var197: Int = inPos11;
        __ctx.inPos = inPos11 + 1;
        var var199: Int = input10.get(inPos11);
        if (var199 == 128) {
            var199 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.hei = var199;
        this.map = (cast __ctx.getRef(LevelMap, LevelMap.__clid) : LevelMap);
        var input11: haxe.io.Bytes = __ctx.input;
        var inPos12: Int = __ctx.inPos;
        var var209: Int = inPos12;
        __ctx.inPos = inPos12 + 1;
        var var211: Int = input11.get(inPos12);
        if (var211 == 128) {
            var211 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var211 == 0) {
            var21 = null;
        } else {
            var21 = ([] : Array<Marker>);
            var var222: Int = var211 - 1;
            for (var24 in 0...var222) {
                e0 = (cast __ctx.getRef(Marker, Marker.__clid) : Marker);
                var21[var24] = e0;
            }
        }
        this.markers = var21;
        var input12: haxe.io.Bytes = __ctx.input;
        var inPos13: Int = __ctx.inPos;
        var var227: Int = inPos13;
        __ctx.inPos = inPos13 + 1;
        var var229: Int = input12.get(inPos13);
        if (var229 == 128) {
            var229 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var229 == 0) {
            var9 = null;
        } else {
            var9 = __ctx.input.getString(__ctx.inPos, var229 - 1, null);
            __ctx.inPos += var229 - 1;
        }
        this.tplName = var9;
        var input13: haxe.io.Bytes = __ctx.input;
        var inPos14: Int = __ctx.inPos;
        var var247: Int = inPos14;
        __ctx.inPos = inPos14 + 1;
        var var249: Int = input13.get(inPos14);
        if (var249 == 128) {
            var249 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var249 == 0) {
            var11 = null;
        } else {
            var11 = __ctx.input.getString(__ctx.inPos, var249 - 1, null);
            __ctx.inPos += var249 - 1;
        }
        this.name = var11;
        this.parent = (cast __ctx.getRef(Room, Room.__clid) : Room);
        var input14: haxe.io.Bytes = __ctx.input;
        var inPos15: Int = __ctx.inPos;
        var var269: Int = inPos15;
        __ctx.inPos = inPos15 + 1;
        var var271: Int = input14.get(inPos15);
        if (var271 == 128) {
            var271 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var271 == 0) {
            var280 = null;
        } else {
            var280 = ([] : Array<Room>);
            var var286: Int = var271 - 1;
            for (var35 in 0...var286) {
                e01 = (cast __ctx.getRef(Room, Room.__clid) : Room);
                var280[var35] = e01;
            }
        }
        this.children = var280;
        var input15: haxe.io.Bytes = __ctx.input;
        var inPos16: Int = __ctx.inPos;
        var var293: Int = inPos16;
        __ctx.inPos = inPos16 + 1;
        var var295: Int = input15.get(inPos16);
        if (var295 == 128) {
            var295 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var295 == 0) {
            var305 = null;
        } else {
            var305 = ([] : Array<RoomLink>);
            var var311: Int = var295 - 1;
            for (var312 in 0...var311) {
                e02 = (cast __ctx.getRef(RoomLink, RoomLink.__clid) : RoomLink);
                var305[var312] = e02;
            }
        }
        this.links = var305;
        var input16: haxe.io.Bytes = __ctx.input;
        var inPos17: Int = __ctx.inPos;
        var var319: Int = inPos17;
        __ctx.inPos = inPos17 + 1;
        var v: Int = input16.get(inPos17);
        if (v == 128) {
            v = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.flags = new hxbit.EnumFlagsProxy.EnumFlagsData(v);
        var input17: haxe.io.Bytes = __ctx.input;
        var inPos18: Int = __ctx.inPos;
        var var331: Int = inPos18;
        __ctx.inPos = inPos18 + 1;
        var var333: Int = input17.get(inPos18);
        if (var333 == 128) {
            var333 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.spawnDistance = var333;
        var input18: haxe.io.Bytes = __ctx.input;
        var inPos19: Int = __ctx.inPos;
        var var343: Int = inPos19;
        __ctx.inPos = inPos19 + 1;
        var var345: Int = input18.get(inPos19);
        if (var345 == 128) {
            var345 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var345 == 0) {
            var355 = null;
        } else {
            var355 = ([] : Array<String>);
            var var361: Int = var345 - 1;
            for (var362 in 0...var361) {
                input19 = __ctx.input;
                inPos3 = __ctx.inPos;
                var45 = inPos3;
                __ctx.inPos = inPos3 + 1;
                var365 = input19.get(inPos3);
                if (var365 == 128) {
                    inPos20 = __ctx.inPos;
                    var365 = __ctx.input.getInt32(__ctx.inPos);
                    inPos21 = __ctx.inPos;
                    __ctx.inPos += 4;
                }
                if (var365 == 0) {
                    e035 = null;
                } else {
                    var373 = var365 - 1;
                    inPos22 = __ctx.inPos;
                    e035 = __ctx.input.getString(__ctx.inPos, var373, null);
                    __ctx.inPos += var373;
                }
                var355[var362] = e035;
            }
        }
        this.metaGates = var355;
        var input20: haxe.io.Bytes = __ctx.input;
        var inPos23: Int = __ctx.inPos;
        var var383: Int = inPos23;
        __ctx.inPos = inPos23 + 1;
        var var385: Int = input20.get(inPos23);
        if (var385 == 128) {
            var385 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var385 == 0) {
            v0 = null;
        } else {
            v0 = __ctx.input.getString(__ctx.inPos, var385 - 1, null);
            __ctx.inPos += var385 - 1;
        }
        this.exitLevel = v0;
        var input21: haxe.io.Bytes = __ctx.input;
        var inPos24: Int = __ctx.inPos;
        var var403: Int = inPos24;
        __ctx.inPos = inPos24 + 1;
        var var405: Int = input21.get(inPos24);
        if (var405 == 128) {
            var405 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var405 == 0) {
            var30 = null;
        } else {
            var30 = __ctx.input.getString(__ctx.inPos, var405 - 1, null);
            __ctx.inPos += var405 - 1;
        }
        this.exitName = var30;
        var input22: haxe.io.Bytes = __ctx.input;
        var inPos25: Int = __ctx.inPos;
        var var423: Int = inPos25;
        __ctx.inPos = inPos25 + 1;
        var get2: Int = input22.get(inPos25);
        if (get2 == 0) {
            this.exitColor = null;
        } else {
            var input23: haxe.io.Bytes = __ctx.input;
            var inPos26: Int = __ctx.inPos;
            var var429: Int = inPos26;
            __ctx.inPos = inPos26 + 1;
            var var431: Int = input23.get(inPos26);
            if (var431 == 128) {
                var431 = __ctx.input.getInt32(__ctx.inPos);
                __ctx.inPos += 4;
            }
            this.exitColor = var431;
        }
        var input24: haxe.io.Bytes = __ctx.input;
        var inPos27: Int = __ctx.inPos;
        __ctx.inPos = inPos27 + 1;
        this.isZChild = input24.get(inPos27) != 0;
        var input25: haxe.io.Bytes = __ctx.input;
        var inPos28: Int = __ctx.inPos;
        var var449: Int = inPos28;
        __ctx.inPos = inPos28 + 1;
        var var451: Int = input25.get(inPos28);
        if (var451 == 128) {
            var451 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var451 == 0) {
            var461 = null;
        } else {
            var461 = ([] : Array<{ var contentClue: ZDoorContentClue; var doorId: String; var id: Int; var map: LevelMap; }>);
            var var467: Int = var451 - 1;
            for (var468 in 0...var467) {
                input26 = __ctx.input;
                inPos29 = __ctx.inPos;
                var471 = inPos29;
                __ctx.inPos = inPos29 + 1;
                var473 = input26.get(inPos29);
                if (var473 == 128) {
                    inPos30 = __ctx.inPos;
                    var473 = __ctx.input.getInt32(__ctx.inPos);
                    inPos31 = __ctx.inPos;
                    __ctx.inPos += 4;
                }
                if (var473 == 0) {
                    e034 = null;
                } else {
                    var481 = var473 - 1;
                    var482 = null;
                    var483 = null;
                    var54 = null;
                    if (var481 & 1 != 0) {
                        var54 = hxbit.enumSer.Macros.Level_ZDoorContentClue.doUnserialize(__ctx);
                    }
                    if (var481 & 2 != 0) {
                        input27 = __ctx.input;
                        inPos32 = __ctx.inPos;
                        var492 = inPos32;
                        __ctx.inPos = inPos32 + 1;
                        var494 = input27.get(inPos32);
                        if (var494 == 128) {
                            inPos33 = __ctx.inPos;
                            var494 = __ctx.input.getInt32(__ctx.inPos);
                            inPos34 = __ctx.inPos;
                            __ctx.inPos += 4;
                        }
                        if (var494 == 0) {
                            var49 = null;
                        } else {
                            var502 = var494 - 1;
                            inPos35 = __ctx.inPos;
                            var49 = __ctx.input.getString(__ctx.inPos, var502, null);
                            __ctx.inPos += var502;
                        }
                        var483 = var49;
                    }
                    input28 = __ctx.input;
                    inPos36 = __ctx.inPos;
                    var510 = inPos36;
                    __ctx.inPos = inPos36 + 1;
                    var512 = input28.get(inPos36);
                    if (var512 == 128) {
                        inPos37 = __ctx.inPos;
                        var512 = __ctx.input.getInt32(__ctx.inPos);
                        inPos38 = __ctx.inPos;
                        __ctx.inPos += 4;
                    }
                    if (var481 & 4 != 0) {
                        var482 = (cast __ctx.getRef(LevelMap, LevelMap.__clid) : LevelMap);
                    }
                    e034 = { contentClue: var54, doorId: var483, id: var512, map: var482 };
                }
                var461[var468] = e034;
            }
        }
        this.zLinks = var461;
        var input29: haxe.io.Bytes = __ctx.input;
        var inPos39: Int = __ctx.inPos;
        var var531: Int = inPos39;
        __ctx.inPos = inPos39 + 1;
        var var533: Int = input29.get(inPos39);
        if (var533 == 128) {
            var533 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var533 == 0) {
            var543 = null;
        } else {
            var543 = ([] : Array<NpcId>);
            var var549: Int = var533 - 1;
            for (var550 in 0...var549) {
                e033 = hxbit.enumSer.Macros.NpcId.doUnserialize(__ctx);
                var543[var550] = e033;
            }
        }
        this.npcs = var543;
        var input30: haxe.io.Bytes = __ctx.input;
        var inPos40: Int = __ctx.inPos;
        var var555: Int = inPos40;
        __ctx.inPos = inPos40 + 1;
        var var557: Int = input30.get(inPos40);
        if (var557 == 128) {
            var557 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var557 == 0) {
            var567 = null;
        } else {
            var567 = ([] : Array<Mob>);
            var var573: Int = var557 - 1;
            for (var574 in 0...var573) {
                e032 = (cast __ctx.getRef(Mob, Mob.__clid) : Mob);
                var567[var574] = e032;
            }
        }
        this.mobs = var567;
        var input31: haxe.io.Bytes = __ctx.input;
        var inPos41: Int = __ctx.inPos;
        var var581: Int = inPos41;
        __ctx.inPos = inPos41 + 1;
        var var583: Int = input31.get(inPos41);
        if (var583 == 128) {
            var583 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var583 == 0) {
            var593 = null;
        } else {
            var593 = ([] : Array<RoomLoot>);
            var var599: Int = var583 - 1;
            for (var600 in 0...var599) {
                e031 = hxbit.enumSer.Macros.Level_RoomLoot.doUnserialize(__ctx);
                var593[var600] = e031;
            }
        }
        this.loots = var593;
        var input32: haxe.io.Bytes = __ctx.input;
        var inPos42: Int = __ctx.inPos;
        var var605: Int = inPos42;
        __ctx.inPos = inPos42 + 1;
        var var607: Int = input32.get(inPos42);
        if (var607 == 128) {
            var607 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var607 == 0) {
            var617 = null;
        } else {
            var617 = ([] : Array<tool.InventItem>);
            var var623: Int = var607 - 1;
            for (var624 in 0...var623) {
                e03 = (cast __ctx.getRef(tool.InventItem, tool.InventItem.__clid) : tool.InventItem);
                var617[var624] = e03;
            }
        }
        this.secretLevels = var617;
        this.merchant = (cast __ctx.getRef(MerchantData, MerchantData.__clid) : MerchantData);
        var input33: haxe.io.Bytes = __ctx.input;
        var inPos43: Int = __ctx.inPos;
        var var633: Int = inPos43;
        __ctx.inPos = inPos43 + 1;
        var var635: Int = input33.get(inPos43);
        if (var635 == 128) {
            var635 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var fbits: Int = var635;
        if (var635 == 0) {
            this.genData = null;
        } else {
            fbits--;
            var zDoorType: ZDoorType = null;
            var zDoorLock: Null<Bool> = null;
            var timedMultiTreasure: Null<Bool> = null;
            var subTeleportTo: Null<Int> = null;
            var specificBiome: String = null;
            var shouldBeFlipped: Null<Bool> = null;
            var noHealingShop: Null<Bool> = null;
            var mins: Null<Float> = null;
            var maxPerks: Null<Int> = null;
            var locked: Null<Bool> = null;
            var killsMultiTreasure: Null<Bool> = null;
            var itemLevelBonus: Null<Int> = null;
            var itemInWall: String = null;
            var isCliffPath: Null<Bool> = null;
            var forcedMerchantType: MerchantType = null;
            var forcePauseTimer: Null<Bool> = null;
            var flaskRefill: Null<Bool> = null;
            var doorCurse: Null<Int> = null;
            var doorCost: Null<Int> = null;
            var cells: Null<Int> = null;
            var broken: Null<Bool> = null;
            var brLegendaryMultiTreasure: Null<Bool> = null;
            var altarItemGroup: Null<Int> = null;
            if (fbits & 1 != 0) {
                input34 = __ctx.input;
                inPos44 = __ctx.inPos;
                var649 = inPos44;
                __ctx.inPos = inPos44 + 1;
                get3 = input34.get(inPos44);
                if (get3 == 0) {
                    altarItemGroup = null;
                } else {
                    input35 = __ctx.input;
                    inPos45 = __ctx.inPos;
                    var655 = inPos45;
                    __ctx.inPos = inPos45 + 1;
                    v11 = input35.get(inPos45);
                    if (v11 == 128) {
                        v11 = __ctx.input.getInt32(__ctx.inPos);
                        __ctx.inPos += 4;
                    }
                    altarItemGroup = v11;
                }
            }
            if (fbits & 2 != 0) {
                input36 = __ctx.input;
                inPos46 = __ctx.inPos;
                var670 = inPos46;
                __ctx.inPos = inPos46 + 1;
                get4 = input36.get(inPos46);
                if (get4 == 0) {
                    brLegendaryMultiTreasure = null;
                } else {
                    input37 = __ctx.input;
                    inPos47 = __ctx.inPos;
                    __ctx.inPos = inPos47 + 1;
                    brLegendaryMultiTreasure = input37.get(inPos47) != 0;
                }
            }
            if (fbits & 4 != 0) {
                input38 = __ctx.input;
                inPos48 = __ctx.inPos;
                var687 = inPos48;
                __ctx.inPos = inPos48 + 1;
                get5 = input38.get(inPos48);
                if (get5 == 0) {
                    broken = null;
                } else {
                    input39 = __ctx.input;
                    inPos49 = __ctx.inPos;
                    __ctx.inPos = inPos49 + 1;
                    broken = input39.get(inPos49) != 0;
                }
            }
            if (fbits & 8 != 0) {
                input40 = __ctx.input;
                inPos50 = __ctx.inPos;
                var705 = inPos50;
                __ctx.inPos = inPos50 + 1;
                get6 = input40.get(inPos50);
                if (get6 == 0) {
                    cells = null;
                } else {
                    input41 = __ctx.input;
                    inPos51 = __ctx.inPos;
                    var712 = inPos51;
                    __ctx.inPos = inPos51 + 1;
                    var714 = input41.get(inPos51);
                    if (var714 == 128) {
                        var714 = __ctx.input.getInt32(__ctx.inPos);
                        __ctx.inPos += 4;
                    }
                    cells = var714;
                }
            }
            if (fbits & 16 != 0) {
                input42 = __ctx.input;
                inPos52 = __ctx.inPos;
                var728 = inPos52;
                __ctx.inPos = inPos52 + 1;
                get7 = input42.get(inPos52);
                if (get7 == 0) {
                    doorCost = null;
                } else {
                    input43 = __ctx.input;
                    inPos53 = __ctx.inPos;
                    var735 = inPos53;
                    __ctx.inPos = inPos53 + 1;
                    var737 = input43.get(inPos53);
                    if (var737 == 128) {
                        var737 = __ctx.input.getInt32(__ctx.inPos);
                        __ctx.inPos += 4;
                    }
                    doorCost = var737;
                }
            }
            if (fbits & 32 != 0) {
                input44 = __ctx.input;
                inPos54 = __ctx.inPos;
                var751 = inPos54;
                __ctx.inPos = inPos54 + 1;
                get8 = input44.get(inPos54);
                if (get8 == 0) {
                    doorCurse = null;
                } else {
                    input45 = __ctx.input;
                    inPos55 = __ctx.inPos;
                    var758 = inPos55;
                    __ctx.inPos = inPos55 + 1;
                    var760 = input45.get(inPos55);
                    if (var760 == 128) {
                        var760 = __ctx.input.getInt32(__ctx.inPos);
                        __ctx.inPos += 4;
                    }
                    doorCurse = var760;
                }
            }
            if (fbits & 64 != 0) {
                input46 = __ctx.input;
                inPos56 = __ctx.inPos;
                var774 = inPos56;
                __ctx.inPos = inPos56 + 1;
                get9 = input46.get(inPos56);
                if (get9 == 0) {
                    flaskRefill = null;
                } else {
                    input47 = __ctx.input;
                    inPos57 = __ctx.inPos;
                    __ctx.inPos = inPos57 + 1;
                    flaskRefill = input47.get(inPos57) != 0;
                }
            }
            if (fbits & 128 != 0) {
                input48 = __ctx.input;
                inPos58 = __ctx.inPos;
                var792 = inPos58;
                __ctx.inPos = inPos58 + 1;
                get10 = input48.get(inPos58);
                if (get10 == 0) {
                    forcePauseTimer = null;
                } else {
                    input49 = __ctx.input;
                    inPos59 = __ctx.inPos;
                    __ctx.inPos = inPos59 + 1;
                    forcePauseTimer = input49.get(inPos59) != 0;
                }
            }
            if (fbits & 256 != 0) {
                __e = hxbit.enumSer.Macros.Level_MerchantType.doUnserialize(__ctx);
                forcedMerchantType = __e;
            }
            if (fbits & 512 != 0) {
                input50 = __ctx.input;
                inPos60 = __ctx.inPos;
                var813 = inPos60;
                __ctx.inPos = inPos60 + 1;
                get11 = input50.get(inPos60);
                if (get11 == 0) {
                    isCliffPath = null;
                } else {
                    input51 = __ctx.input;
                    inPos61 = __ctx.inPos;
                    __ctx.inPos = inPos61 + 1;
                    isCliffPath = input51.get(inPos61) != 0;
                }
            }
            if (fbits & 1024 != 0) {
                input52 = __ctx.input;
                inPos62 = __ctx.inPos;
                var831 = inPos62;
                __ctx.inPos = inPos62 + 1;
                var833 = input52.get(inPos62);
                if (var833 == 128) {
                    var833 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                if (var833 == 0) {
                    v1 = null;
                } else {
                    v1 = __ctx.input.getString(__ctx.inPos, var833 - 1, null);
                    __ctx.inPos += var833 - 1;
                }
                itemInWall = v1;
            }
            if (fbits & 2048 != 0) {
                input53 = __ctx.input;
                inPos63 = __ctx.inPos;
                var854 = inPos63;
                __ctx.inPos = inPos63 + 1;
                get12 = input53.get(inPos63);
                if (get12 == 0) {
                    itemLevelBonus = null;
                } else {
                    input54 = __ctx.input;
                    inPos64 = __ctx.inPos;
                    var861 = inPos64;
                    __ctx.inPos = inPos64 + 1;
                    var863 = input54.get(inPos64);
                    if (var863 == 128) {
                        var863 = __ctx.input.getInt32(__ctx.inPos);
                        __ctx.inPos += 4;
                    }
                    itemLevelBonus = var863;
                }
            }
            if (fbits & 4096 != 0) {
                input55 = __ctx.input;
                inPos65 = __ctx.inPos;
                var877 = inPos65;
                __ctx.inPos = inPos65 + 1;
                get13 = input55.get(inPos65);
                if (get13 == 0) {
                    killsMultiTreasure = null;
                } else {
                    input56 = __ctx.input;
                    inPos66 = __ctx.inPos;
                    __ctx.inPos = inPos66 + 1;
                    killsMultiTreasure = input56.get(inPos66) != 0;
                }
            }
            if (fbits & 8192 != 0) {
                input57 = __ctx.input;
                inPos67 = __ctx.inPos;
                var895 = inPos67;
                __ctx.inPos = inPos67 + 1;
                get14 = input57.get(inPos67);
                if (get14 == 0) {
                    locked = null;
                } else {
                    input58 = __ctx.input;
                    inPos68 = __ctx.inPos;
                    __ctx.inPos = inPos68 + 1;
                    locked = input58.get(inPos68) != 0;
                }
            }
            if (fbits & 16384 != 0) {
                input59 = __ctx.input;
                inPos69 = __ctx.inPos;
                var913 = inPos69;
                __ctx.inPos = inPos69 + 1;
                get15 = input59.get(inPos69);
                if (get15 == 0) {
                    maxPerks = null;
                } else {
                    input60 = __ctx.input;
                    inPos70 = __ctx.inPos;
                    var920 = inPos70;
                    __ctx.inPos = inPos70 + 1;
                    var922 = input60.get(inPos70);
                    if (var922 == 128) {
                        var922 = __ctx.input.getInt32(__ctx.inPos);
                        __ctx.inPos += 4;
                    }
                    maxPerks = var922;
                }
            }
            if (fbits & 32768 != 0) {
                input61 = __ctx.input;
                inPos71 = __ctx.inPos;
                var936 = inPos71;
                __ctx.inPos = inPos71 + 1;
                if (input61.get(inPos71) == 0) {
                    mins = null;
                } else {
                    float = __ctx.input.getFloat(__ctx.inPos);
                    __ctx.inPos += 4;
                    mins = float;
                }
            }
            if (fbits & 65536 != 0) {
                input62 = __ctx.input;
                inPos72 = __ctx.inPos;
                var951 = inPos72;
                __ctx.inPos = inPos72 + 1;
                get16 = input62.get(inPos72);
                if (get16 == 0) {
                    noHealingShop = null;
                } else {
                    input63 = __ctx.input;
                    inPos73 = __ctx.inPos;
                    __ctx.inPos = inPos73 + 1;
                    noHealingShop = input63.get(inPos73) != 0;
                }
            }
            if (fbits & 131072 != 0) {
                input64 = __ctx.input;
                inPos74 = __ctx.inPos;
                var969 = inPos74;
                __ctx.inPos = inPos74 + 1;
                get17 = input64.get(inPos74);
                if (get17 == 0) {
                    shouldBeFlipped = null;
                } else {
                    input65 = __ctx.input;
                    inPos75 = __ctx.inPos;
                    __ctx.inPos = inPos75 + 1;
                    shouldBeFlipped = input65.get(inPos75) != 0;
                }
            }
            if (fbits & 262144 != 0) {
                input66 = __ctx.input;
                inPos76 = __ctx.inPos;
                var987 = inPos76;
                __ctx.inPos = inPos76 + 1;
                var989 = input66.get(inPos76);
                if (var989 == 128) {
                    var989 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                if (var989 == 0) {
                    v1 = null;
                } else {
                    v1 = __ctx.input.getString(__ctx.inPos, var989 - 1, null);
                    __ctx.inPos += var989 - 1;
                }
                specificBiome = v1;
            }
            if (fbits & 524288 != 0) {
                input67 = __ctx.input;
                inPos77 = __ctx.inPos;
                var1010 = inPos77;
                __ctx.inPos = inPos77 + 1;
                get18 = input67.get(inPos77);
                if (get18 == 0) {
                    subTeleportTo = null;
                } else {
                    input68 = __ctx.input;
                    inPos78 = __ctx.inPos;
                    var1017 = inPos78;
                    __ctx.inPos = inPos78 + 1;
                    var1019 = input68.get(inPos78);
                    if (var1019 == 128) {
                        var1019 = __ctx.input.getInt32(__ctx.inPos);
                        __ctx.inPos += 4;
                    }
                    subTeleportTo = var1019;
                }
            }
            if (fbits & 1048576 != 0) {
                input69 = __ctx.input;
                inPos79 = __ctx.inPos;
                var1033 = inPos79;
                __ctx.inPos = inPos79 + 1;
                get19 = input69.get(inPos79);
                if (get19 == 0) {
                    timedMultiTreasure = null;
                } else {
                    input70 = __ctx.input;
                    inPos80 = __ctx.inPos;
                    __ctx.inPos = inPos80 + 1;
                    timedMultiTreasure = input70.get(inPos80) != 0;
                }
            }
            if (fbits & 2097152 != 0) {
                input71 = __ctx.input;
                inPos81 = __ctx.inPos;
                var1051 = inPos81;
                __ctx.inPos = inPos81 + 1;
                get20 = input71.get(inPos81);
                if (get20 == 0) {
                    zDoorLock = null;
                } else {
                    input72 = __ctx.input;
                    inPos82 = __ctx.inPos;
                    __ctx.inPos = inPos82 + 1;
                    zDoorLock = input72.get(inPos82) != 0;
                }
            }
            if (fbits & 4194304 != 0) {
                __e1 = hxbit.enumSer.Macros.Level_ZDoorType.doUnserialize(__ctx);
                zDoorType = __e1;
            }
            this.genData = { altarItemGroup: altarItemGroup, brLegendaryMultiTreasure: brLegendaryMultiTreasure, broken: broken, cells: cells, doorCost: doorCost, doorCurse: doorCurse, flaskRefill: flaskRefill, forcePauseTimer: forcePauseTimer, forcedMerchantType: forcedMerchantType, isCliffPath: isCliffPath, itemInWall: itemInWall, itemLevelBonus: itemLevelBonus, killsMultiTreasure: killsMultiTreasure, locked: locked, maxPerks: maxPerks, mins: mins, noHealingShop: noHealingShop, shouldBeFlipped: shouldBeFlipped, specificBiome: specificBiome, subTeleportTo: subTeleportTo, timedMultiTreasure: timedMultiTreasure, zDoorLock: zDoorLock, zDoorType: zDoorType };
        }
    }

    public function __string(): hl.Bytes {
        return (@:privateAccess this.toString().bytes);
    }
}
