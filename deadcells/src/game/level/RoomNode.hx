// This file has been completely decompiled.
package level;

import level.LinkConstraint;
import level.MerchantType;
import level.RoomFlag;
import level.RoomTemplate;
import level.RoomTemplate.RoomTemplateLink;
import level.ZDoorContentClue;
import level.ZDoorType;
import libs.Rand;

class RoomNode {
    public var struct: level.LevelStruct;
    public var uid: String;
    public var forcedTemplate: { var active: Bool; var flags: Int; var group: Int; var id: String; var type: String; };
    public var rType: String;
    public var template: RoomTemplate;
    public var flags: Int;
    public var exitLevel: String;
    public var exitName: String;
    public var exitColor: Null<Int>;
    public var group: Int;
    public var children: Array<RoomNode>;
    public var zChildren: Array<RoomNode>;
    public var parent: RoomNode;
    public var parentLinkConstraint: LinkConstraint;
    public var isZRoot: Bool;
    public var zLinks: Array<{ var contentClue: ZDoorContentClue; var dest: RoomNode; var doorId: String; var id: Int; }>;
    public var subTeleportTo: RoomNode;
    public var childPriority: Int;
    public var fillerWeight: Float;
    public var genData: { @:optional var altarItemGroup: Null<Int>; @:optional var brLegendaryMultiTreasure: Null<Bool>; @:optional var broken: Null<Bool>; @:optional var cells: Null<Int>; @:optional var doorCost: Null<Int>; @:optional var doorCurse: Null<Int>; @:optional var flaskRefill: Null<Bool>; @:optional var forcePauseTimer: Null<Bool>; @:optional var forcedMerchantType: MerchantType; @:optional var isCliffPath: Null<Bool>; @:optional var itemInWall: String; @:optional var itemLevelBonus: Null<Int>; @:optional var killsMultiTreasure: Null<Bool>; @:optional var locked: Null<Bool>; @:optional var maxPerks: Null<Int>; @:optional var mins: Null<Float>; @:optional var noHealingShop: Null<Bool>; @:optional var shouldBeFlipped: Null<Bool>; @:optional var specificBiome: String; @:optional var subTeleportTo: Null<Int>; @:optional var timedMultiTreasure: Null<Bool>; @:optional var zDoorLock: Null<Bool>; @:optional var zDoorType: ZDoorType; };
    public var npcs: Array<NpcId>;
    public var id: Int;
    public var spawnDistance: Int;
    public var parentLink: RoomTemplateLink;
    public var childrenLinks: Array<RoomTemplateLink>;
    public var x: Int;
    public var y: Int;
    public var errors: Int;

    public function new(type: String, group: Int = 1, struct: level.LevelStruct, uid: String) {
        this.set_isZRoot(false);
        this.children = ([] : Array<RoomNode>);
        this.childrenLinks = ([] : Array<RoomTemplateLink>);
        this.zChildren = ([] : Array<RoomNode>);
        this.zLinks = ([] : Array<{ var contentClue: ZDoorContentClue; var dest: RoomNode; var doorId: String; var id: Int; }>);
        this.errors = 0;
        this.childPriority = 0;
        this.flags = 0;
        this.parentLinkConstraint = LinkConstraint.All;
        this.fillerWeight = 1.0;
        this.npcs = ([] : Array<NpcId>);
        this.genData = {};
        this.x = this.y = 0;
        this.group = group;
        this.struct = struct;
        this.rType = type;
        this.setUID(uid);
    }

    public static function copyRec(root: RoomNode): RoomNode {
        var k1: RoomNode;
        var map: haxe.ds.ObjectMap<Dynamic,RoomNode> = new haxe.ds.ObjectMap<Dynamic,RoomNode>();
        var rootCopy: RoomNode = root.copy(null, null, map);
        var k: { function hasNext(): Bool; function next(): RoomNode; } = map.keys();
        while (k.hasNext()) {
            k1 = k.next();
            if (k1.subTeleportTo != null) {
                var get2: RoomNode = map.get(k1.subTeleportTo);
                (map.get(k1) : RoomNode).subTeleportTo = get2;
            }
        }
        return rootCopy;
    }

    public function setUID(_uid: String): Void {
        var i: Int;
        var buid: String;
        if (_uid != this.uid || this.uid == null) {
            if (this.struct != null) {
                if (_uid == null) {
                    _uid = this.rType;
                }
                i = 0;
                buid = _uid;
                if (this.uid != null && this.uid != "") {
                    this.struct.nodes.remove(this.uid);
                }
                while (this.struct.nodes.exists(_uid)) {
                    i++;
                    _uid = buid + i;
                }
                if (_uid != null) {
                    this.struct.nodes.set(_uid, this);
                }
                this.struct.all.push(this);
            }
            this.uid = _uid;
        }
    }

    public function toString(): String {
        var var30: String;
        var var28: String = '${this.uid}(id=${this.id},rType=${this.rType},g=${Data.Room_group.NAMES[this.group]},forced=';
        if (this.forcedTemplate != null) {
            var30 = this.forcedTemplate.id;
        } else {
            var30 = "";
        }
        return var28 + var30 + ",d=" + this.spawnDistance + ")";
    }

    public function forceTemplate(templateId: String): RoomNode {
        var t: { var active: Bool; var flags: Int; var group: Int; var id: String; var type: String; } = Data.room.byId.get(templateId);
        this.rType = t.type;
        this.group = t.group;
        this.forcedTemplate = t;
        return this;
    }

    public function set_spawnDistance(d: Int): Int {
        this.spawnDistance = d;
        for (c in this.children) {
            c.set_spawnDistance(d + 1);
        }
        return d;
    }

    public function isInZBranch(): Bool {
        if (this.isZRoot) {
            return true;
        }
        var p: RoomNode = this.parent;
        while (p != null) {
            if (p.isZRoot) {
                return true;
            }
            p = p.parent;
        }
        return false;
    }

    public function set_isZRoot(v: Bool): Bool {
        if (this.parent != null && v != this.isZRoot) {
            if (v) {
                this.parent.children.remove(this);
                this.parent.zChildren.push(this);
            } else {
                this.parent.zChildren.remove(this);
                this.parent.children.push(this);
            }
        }
        this.isZRoot = v;
        return v;
    }

    public function set_parent(p: RoomNode): RoomNode {
        if (p == this) {
            throw "RoomNode cannot be its own parent";
        }
        if (this.parent != null) {
            if (this.isZRoot) {
                this.parent.zChildren.remove(this);
            } else {
                this.parent.children.remove(this);
            }
        }
        if (p != null) {
            if (this.isChild(p)) {
                throw 'RoomNode error: ${Std.string(p)} is a child of ${Std.string(this)}';
            }
            if (this.isZRoot) {
                p.zChildren.push(this);
            } else {
                p.children.push(this);
            }
            this.set_spawnDistance(p.spawnDistance + 1);
        } else {
            this.set_spawnDistance(0);
        }
        this.parent = p;
        return p;
    }

    public function isChild(n: RoomNode): Bool {
        var c: RoomNode = null;
        for (c_it in this.children) {
            c = c_it;
            if (c == n) {
                return true;
            }
            if (c.isChild(n)) {
                return true;
            }
        }
        for (c in this.zChildren) {
            if (c == n) {
                return true;
            }
            if (c.isChild(n)) {
                return true;
            }
        }
        return false;
    }

    public function addZChild(c: RoomNode, clue: ZDoorContentClue): RoomNode {
        c.set_isZRoot(true);
        c.set_parent(this);
        var id2: RoomNode = this.struct.getId(c.uid);
        var struct2: level.LevelStruct = this.struct;
        var zLinkId2: Int = struct2.zLinkId;
        struct2.zLinkId = zLinkId2 + 1;
        this.zLinks.push(cast { id: zLinkId2, dest: id2, doorId: null, contentClue: clue });
        id2.zLinks.push(cast { id: zLinkId2, dest: this, doorId: null, contentClue: clue });
        return this;
    }

    public function copy(s: level.LevelStruct, p: RoomNode, map: haxe.ds.ObjectMap<Dynamic,RoomNode>): RoomNode {
        if (s == null && map == null) {
            s = this.struct;
        }
        var nr: RoomNode = new RoomNode(this.rType, this.group, s, null);
        nr.set_isZRoot(this.isZRoot);
        nr.zLinks = this.zLinks.copy();
        if (p != null) {
            nr.set_parent(p);
        }
        nr.id = this.id;
        nr.uid = this.uid;
        nr.template = this.template;
        nr.x = this.x;
        nr.y = this.y;
        nr.flags = this.flags;
        nr.forcedTemplate = this.forcedTemplate;
        nr.exitLevel = this.exitLevel;
        nr.exitName = this.exitName;
        nr.exitColor = this.exitColor;
        nr.parentLinkConstraint = this.parentLinkConstraint;
        nr.genData = this.genData;
        nr.childPriority = this.childPriority;
        nr.npcs = this.npcs.copy();
        var c: RoomNode = null;
        for (c_it in this.children) {
            c = c_it;
            c.copy(s, nr, map);
        }
        for (c in this.zChildren) {
            c.copy(s, nr, map);
        }
        if (map != null) {
            map.set(this, nr);
        }
        return nr;
    }

    public function setConstraint(c: LinkConstraint): RoomNode {
        this.parentLinkConstraint = c;
        return this;
    }

    public function setChildPriority(p: Int): RoomNode {
        this.childPriority = p;
        return this;
    }

    public function addFlag(f: RoomFlag): RoomNode {
        this.flags = this.flags | 1 << Type.enumIndex(f);
        return this;
    }

    public function addNpc(id: NpcId): RoomNode {
        this.npcs.remove(id);
        this.npcs.push(id);
        return this;
    }

    public function setExit(e: String): RoomNode {
        this.exitLevel = e;
        return this;
    }

    public function calcDistanceCond(f: ((RoomNode) -> Bool), checkThis: Bool): Int {
        var eParent: RoomNode;
        if (checkThis && f(this)) {
            return 0;
        }
        var stack: Array<RoomNode> = [this];
        var done: haxe.ds.StringMap<Bool> = new haxe.ds.StringMap<Bool>();
        var l: Int = 0;
        while (stack.length > 0) {
            var nstack: Array<RoomNode> = ([] : Array<RoomNode>);
            for (e in stack) {
                if ((e != this || checkThis) && f(e)) {
                    return l;
                }
                eParent = e.parent;
                if (eParent != null && !done.exists(eParent.uid)) {
                    done.set(eParent.uid, true);
                    nstack.push(eParent);
                }
                for (c in e.children) {
                    if (c != null && !done.exists(c.uid)) {
                        done.set(c.uid, true);
                        nstack.push(c);
                    }
                }
            }
            stack = nstack;
            l++;
        }
        return 999;
    }

    public function calcTypeDistance(type: String, checkThis: Bool): Int {
        return this.calcDistanceCond((r) -> r.rType == type, checkThis);
    }

    public function parentDistanceType(type: String, checkThis: Bool): Int {
        if (this.rType == type && checkThis) {
            return 0;
        }
        var d: Int = 1;
        var r: RoomNode = this.parent;
        while (r != null) {
            if (r.rType == type) {
                return d;
            }
            var rParent: RoomNode = r.parent;
            r = r.parent;
            d++;
        }
        return 999;
    }

    public function addBefore(e: RoomNode, id: String): RoomNode {
        if (e == null && id != null) {
            e = this.struct.getId(id);
        }
        if (e == null) {
            throw "AddBefore target is null";
        }
        this.set_parent(e.parent);
        e.set_parent(this);
        return this;
    }

    public function branchTo(e: RoomNode, id: String): RoomNode {
        if (e == null && id != null) {
            e = this.struct.getId(id);
        }
        this.set_parent(e);
        return this;
    }

    public function addAfter(e: RoomNode, id: String): RoomNode {
        if (e == null && id != null) {
            e = this.struct.getId(id);
        }
        if (e.children.length > 0) {
            var c: RoomNode = e.children[0];
            c.set_parent(null);
            this.set_parent(e);
            c.set_parent(this);
        } else {
            this.set_parent(e);
        }
        return this;
    }

    public function addBetween(start: String, ends: Dynamic, minSpawnDist: Null<Int> = 0): RoomNode {
        var var23: String;
        var var11: String;
        var var28: String;
        var a: Array<RoomNode> = this.struct.listBetween(start, ends, minSpawnDist);
        if (a.length == 0) {
            var var22: String = "No node between " + start + " and ";
            if (ends == null) {
                var23 = null;
            } else {
                var23 = Std.string(ends);
            }
            var var24: String = var22 + var23;
            if (cast(minSpawnDist, Int) > 0) {
                if (minSpawnDist == null) {
                    var11 = null;
                } else {
                    var11 = Std.string(minSpawnDist);
                }
                var28 = " with minDist=" + var11;
            } else {
                var28 = "";
            }
            throw var24 + var28;
        }
        var structRng: Rand = this.struct.rng;
        var aLength: Int = a.length;
        var var34: Float = (structRng.seed * 16807.0) % 2147483647.0;
        structRng.seed = var34;
        var t: RoomNode = a[((Std.int(var34) & 1073741823) : Int) % aLength];
        var p: RoomNode = t.parent;
        t.set_parent(this);
        this.set_parent(p);
        return this;
    }

    public function branchBetween(start: String, ends: Dynamic, minSpawnDist: Null<Int> = 0, crossName: String): RoomNode {
        if (crossName == null) {
            crossName = "cross_" + this.uid;
        }
        var cross: RoomNode = this.struct.createCross(crossName);
        cross.addBetween(start, ends, minSpawnDist);
        this.set_parent(cross);
        return this;
    }

    public function addToList(an: Array<RoomNode>, as: Array<String>): RoomNode {
        if (an != null) {
            an.push(this);
        }
        if (as != null) {
            as.push(this.uid);
        }
        return this;
    }

    public function branchOrAddBetween(rseed: Rand, start: String, ends: Dynamic, minSpawnDist: Null<Int> = 0): RoomNode {
        var var13: Float = (rseed.seed * 16807.0) % 2147483647.0;
        rseed.seed = var13;
        if (((Std.int(var13) & 1073741823) : Int) % 3 == 0) {
            return this.branchBetween(start, ends, minSpawnDist, null);
        }
        return this.addBetween(start, ends, minSpawnDist);
    }

    public function hasParent(n: RoomNode, includeSelf: Null<Bool> = false): Bool {
        if (n == null) {
            return false;
        }
        if (cast(includeSelf, Bool) && this == n) {
            return true;
        }
        var p: RoomNode = this.parent;
        while (p != null) {
            if (p == n) {
                return true;
            }
            p = p.parent;
        }
        return false;
    }

    public function hasParentMetaGate(includeSelf: Bool): Bool {
        if (includeSelf && (this.rType == "LadderGate" || this.rType == "TeleportGate" || this.rType == "BreakableGroundGate" || this.rType == "WallJumpGate" || this.rType == "TimedDoor")) {
            return true;
        }
        var p: RoomNode = this.parent;
        while (p != null) {
            if (p.rType == "LadderGate" || p.rType == "TeleportGate" || p.rType == "BreakableGroundGate" || p.rType == "WallJumpGate" || p.rType == "TimedDoor") {
                return true;
            }
            p = p.parent;
        }
        return false;
    }

    public function hasParentType(type: String): Bool {
        var p: RoomNode = this.parent;
        while (p != null) {
            if (p.rType == type) {
                return true;
            }
            p = p.parent;
        }
        return false;
    }

    public function isParentOf(n: RoomNode, includeSelf: Null<Bool> = false): Bool {
        return n.hasParent(this, includeSelf);
    }

    public function getRoot(): RoomNode {
        var n: RoomNode = this;
        while (n.parent != null) {
            n = n.parent;
        }
        return n;
    }

    public function searchChildren(type: String): RoomNode {
        var r: RoomNode;
        if (this.rType == type) {
            return this;
        }
        for (n in this.children) {
            r = n.searchChildren(type);
            if (r != null) {
                return r;
            }
        }
        return null;
    }

    public function searchParent(check: ((RoomNode) -> Bool)): RoomNode {
        var var5: Bool;
        if (check(this)) {
            return this;
        }
        var n: RoomNode = this.parent;
        while (n != null) {
            var5 = check(n);
            if (var5) {
                return n;
            }
            n = n.parent;
        }
        return null;
    }

    public function countParents(): Int {
        var n: Int = 0;
        var p: RoomNode = this.parent;
        while (p != null) {
            var pParent: RoomNode = p.parent;
            p = p.parent;
            n++;
        }
        return n;
    }

    public function countChildrenRec(cond: ((RoomNode) -> Bool)): Int {
        if (this.children.length == 0) {
            return 0;
        }
        var n: Int = 0;
        for (r in this.children) {
            if (cond != null && !cond(r)) {
                continue;
            }
            n += 1 + r.countChildrenRec(null);
        }
        return n;
    }

    public function addGenData(v: { @:optional var altarItemGroup: Null<Int>; @:optional var brLegendaryMultiTreasure: Null<Bool>; @:optional var broken: Null<Bool>; @:optional var cells: Null<Int>; @:optional var doorCost: Null<Int>; @:optional var doorCurse: Null<Int>; @:optional var flaskRefill: Null<Bool>; @:optional var forcePauseTimer: Null<Bool>; @:optional var forcedMerchantType: MerchantType; @:optional var isCliffPath: Null<Bool>; @:optional var itemInWall: String; @:optional var itemLevelBonus: Null<Int>; @:optional var killsMultiTreasure: Null<Bool>; @:optional var locked: Null<Bool>; @:optional var maxPerks: Null<Int>; @:optional var mins: Null<Float>; @:optional var noHealingShop: Null<Bool>; @:optional var shouldBeFlipped: Null<Bool>; @:optional var specificBiome: String; @:optional var subTeleportTo: Null<Int>; @:optional var timedMultiTreasure: Null<Bool>; @:optional var zDoorLock: Null<Bool>; @:optional var zDoorType: ZDoorType; }): RoomNode {
        if (this.genData == null) {
            this.genData = v;
        } else {
            for (f in Reflect.fields(v)) {
                Reflect.setField(this.genData, f, Reflect.field(v, f));
            }
        }
        return this;
    }

    public function __string(): hl.Bytes {
        return (@:privateAccess this.toString().bytes);
    }
}
