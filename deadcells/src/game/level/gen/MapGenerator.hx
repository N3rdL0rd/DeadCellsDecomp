// This file has been completely decompiled.
package level.gen;

import level.LevelTypes.RoomRect;
import level.LinkConstraint;
import level.LinkDirection;
import level.RoomLinkType;
import level.RoomNode;
import level.RoomTemplate;
import level.RoomTemplate.RoomTemplateLink;
import libs.Rand;
import libs.misc.Lib;

class MapGenerator {
    public static var MAX_TRIES: Int = 2048;

    public var lastError: RoomNode;
    public var autoRetry: Int;
    public var valid: Bool;
    public var placedRooms: Array<RoomNode>;
    public var rects: haxe.ds.List<RoomRect>;
    public var tries: Int;
    public var ldat: Data.Level;
    public var root: RoomNode;
    public var rnd: Rand;
    public var res: { var maps: Array<{ var lastError: RoomNode; var placed: Array<RoomNode>; var rects: haxe.ds.List<Dynamic>; var root: RoomNode; var score: Int; var tplRepeat: Int; var valid: Bool; }>; var score: Int; var stack: Array<RoomNode>; var tplRepeat: Int; var valid: Bool; };
    public var ltick: (Void -> Void);
    public var xMin: Int;
    public var xMax: Int;
    public var yMin: Int;
    public var yMax: Int;
    public var tplUseCounts: haxe.Constraints.IMap<Dynamic, Dynamic>;
    public var allTemplates: Array<RoomTemplate>;
    public var templates: haxe.Constraints.IMap<Dynamic, Dynamic>;

    public function new(ldat: Data.Level, root: RoomNode, rnd: Rand, res: { var maps: Array<{ var lastError: RoomNode; var placed: Array<RoomNode>; var rects: haxe.ds.List<Dynamic>; var root: RoomNode; var score: Int; var tplRepeat: Int; var valid: Bool; }>; var score: Int; var stack: Array<RoomNode>; var tplRepeat: Int; var valid: Bool; }, loadingTick: (Void -> Void)) {
        this.tries = 0;
        this.rects = new haxe.ds.List<RoomRect>();
        this.placedRooms = null;
        this.valid = false;
        this.lastError = null;
        this.ltick = loadingTick;
        this.autoRetry = MapGenerator.MAX_TRIES;
        this.ldat = ldat;
        this.root = root;
        this.rnd = rnd;
        this.res = res;
        var allTemplates: Array<RoomTemplate> = ([] : Array<RoomTemplate>);
        for (item in RoomTemplate.parseAll(this.ltick)) {
            if (item.dat.id.toString() != "") {
                allTemplates.push(item);
            }
        }
        this.allTemplates = allTemplates;
        this.templates = RoomTemplate.getMap(cast this.allTemplates);
        this.tplUseCounts = new haxe.ds.StringMap<Dynamic>();
        for (t in this.allTemplates) {
            this.tplUseCounts.set(t.dat.id.toString(), 0);
        }
    }

    public function get_levelLeftToRight(): Bool {
        var n: Null<Int> = 0;
        var ldatFlagsProps: Data.Level_flagsProps = this.ldat.flagsProps;
        var hasFlag: Bool;
        if (n != null) {
            hasFlag = ldatFlagsProps.genFlags.toInt() & 1 << cast(n, Int) != 0;
        } else {
            if (null != null) {
                hasFlag = ldatFlagsProps.lootFlags.toInt() & 1 << cast(null, Int) != 0;
            } else {
                if (null != null) {
                    hasFlag = ldatFlagsProps.gameplayFlags.toInt() & 1 << cast(null, Int) != 0;
                } else {
                    if (null != null) {
                        hasFlag = ldatFlagsProps.metaFlags.toInt() & 1 << cast(null, Int) != 0;
                    } else {
                        hasFlag = null == null || ldatFlagsProps.visualFlags.toInt() & 1 << cast(null, Int) != 0;
                    }
                }
            }
        }
        var link: RoomTemplateLink;
        if (hasFlag && this.root.template.links.length <= 1) {
            link = this.root.template.links[0];
        } else {
            return true;
        }
        return link.doorX != 0;
    }

    public function generate(): Void {
        var resStack: Array<RoomNode> = cast this.res.stack;
        var sortChildrenAndGetZRoots: Array<RoomNode> = this.sortChildrenAndGetZRoots();
        this.res.stack = resStack.concat(sortChildrenAndGetZRoots);
        var xMin: Int = 0;
        var xMax: Int = 0;
        var yMin: Int = 0;
        var yMax: Int = 0;
        while (!this.valid) {
            this.tries++;
            this.valid = this.tryGenerateMap();
            if (!this.valid) {
                this.autoRetry--;
                if ((this.autoRetry : Int) % 25 == 0) {
                    this.ltick();
                }
                if (this.autoRetry == 0) {
                    break;
                }
            }
        }
        var w: Int = xMax - xMin;
        var h: Int = yMax - yMin;
        var size: Int = w * w + h * h;
        var repeat: Int = 0;
        var k: { function hasNext(): Bool; function next(): String; } = this.tplUseCounts.keys();
        while (k.hasNext()) {
            var k2: String;
            k2 = k.next();
            if ((Data.room.byId.get(k2) : Data.Room) != null && (Data.room.byId.get(k2) : Data.Room).type != null) {
                var id2: String = (Data.room.byId.get(k2) : Data.Room).type.id.toString();
                                switch (id2) {
                    case "BasicKeyDoor", "Combat", "Corridor", "Teleport":
                        var v: Null<Int> = (cast this.tplUseCounts : haxe.Constraints.IMap<Dynamic, Null<Int>>).get(k2);
                        if (v > 1) {
                            repeat += v - 1;
                        }
                    default:
                        continue;
                }
            }
        }
        var score: Int = 0;
        var score2: Int = score - repeat * 25000;
        score = score2;
        if (this.ldat.id == Data.LevelKind.ClockTower) {
            score = score2 - w * w;
        } else {
            var n2: Null<Int> = 0;
            var lootFlag: Null<Int> = null;
            var gameplayFlag: Null<Int> = null;
            var metaFlag: Null<Int> = null;
            var visualFlag: Null<Int> = null;
            var ldatFlagsProps: Data.Level_flagsProps = this.ldat.flagsProps;
            var hasFlag: Bool;
            if (n2 != null) {
                hasFlag = ldatFlagsProps.genFlags.toInt() & 1 << cast(n2, Int) != 0;
            } else {
                if (lootFlag != null) {
                    hasFlag = ldatFlagsProps.lootFlags.toInt() & 1 << cast(lootFlag, Int) != 0;
                } else {
                    if (gameplayFlag != null) {
                        hasFlag = ldatFlagsProps.gameplayFlags.toInt() & 1 << cast(gameplayFlag, Int) != 0;
                    } else {
                        if (metaFlag != null) {
                            hasFlag = ldatFlagsProps.metaFlags.toInt() & 1 << cast(metaFlag, Int) != 0;
                        } else {
                            hasFlag = visualFlag == null || ldatFlagsProps.visualFlags.toInt() & 1 << cast(visualFlag, Int) != 0;
                        }
                    }
                }
            }
            if (!hasFlag && this.ldat.group != Data.Level_group.Challenge) {
                score -= size;
            }
        }
        var ret: { var lastError: RoomNode; var placed: Array<RoomNode>; var rects: haxe.ds.List<Dynamic>; var root: RoomNode; var score: Int; var tplRepeat: Int; var valid: Bool; } = cast { valid: this.valid, placed: this.placedRooms, root: this.root, score: score, tplRepeat: repeat };
        if (!this.valid) {
            ret.lastError = this.lastError;
            ret.rects = this.rects;
        }
        this.res.maps.push(ret);
    }

    public function sortChildrenAndGetZRoots(): Array<RoomNode> {
        var stack: Array<RoomNode> = [this.root];
        var resStack: Array<RoomNode> = ([] : Array<RoomNode>);
        while (stack.length > 0) {
            var r: RoomNode = stack.pop();
            r.children.sort((a, b) -> -Reflect.compare(a.childPriority, b.childPriority));
            var c: RoomNode = null;
            for (c2 in r.children) {
                c = c2;
                stack.push(c);
            }
            for (c in r.zChildren) {
                resStack.push(c);
            }
        }
        return resStack;
    }

    public function tryGenerateMap(): Bool {
        var stack: Array<RoomNode> = [this.root];
        var k: Iterator<String> = this.tplUseCounts.keys();
        for (k in k) {
            this.tplUseCounts.set(k, 0);
        }
        var rootTemplates: Array<RoomTemplate> = cast this.getTemplates(this.root, "Corridor");
        var rnd: Rand = this.rnd;
        this.root.template = rootTemplates[rnd.random(rootTemplates.length)];
        this.placedRooms = [this.root];
        this.rects = new haxe.ds.List<RoomRect>();
        this.addRects(this.root, this.rects);
        this.xMin = 0;
        this.xMax = this.root.template.wid;
        this.yMin = 0;
        this.yMax = this.root.template.hei;
        while (stack.length > 0) {
            var parentRoom: RoomNode = stack.shift();
            var exitCombos: Array<Array<RoomTemplateLink>>;
            exitCombos = (parentRoom.children.length > 2 ? this.getAllValidExitCombos(parentRoom) : parentRoom.template.getExitLinkCombos(parentRoom.children.length, ((parentRoom.parentLink != null ? [parentRoom.parentLink] : ([] : Array<RoomTemplateLink>)))));
            Lib.shuffleArray(exitCombos, this.rnd.random);
            var validCombo: Bool;
            validCombo = false;
            for (ec in exitCombos) {
                if (this.tryExitCombo(parentRoom, ec)) {
                    validCombo = true;
                    break;
                }
            }
            if (!validCombo) {
                this.valid = false;
                parentRoom.errors++;
                this.lastError = parentRoom;
                return false;
            }
            for (c in parentRoom.children) {
                stack.push(c);
            }
        }
        return true;
    }

    public function getAllValidExitCombos(parentRoom: RoomNode): Array<Array<RoomTemplateLink>> {
        var filter: Array<RoomTemplateLink> = (parentRoom.parentLink != null ? [parentRoom.parentLink] : ([] : Array<RoomTemplateLink>));
        var exitLinks: Array<RoomTemplateLink> = ([] : Array<RoomTemplateLink>);
        for (lnk in parentRoom.template.links) {
            if (lnk.type == RoomLinkType.Enter) {
                continue;
            }
            if (filter != null && filter.indexOf(lnk, null) >= 0) {
                continue;
            }
            exitLinks.push(lnk);
        }
        var exitCount: Int = exitLinks.length;
        if (exitCount < parentRoom.children.length) {
            throw 'not enough exits for template ${parentRoom.template.name} ($exitCount instead of  ${parentRoom.children.length})';
        }
        var validLinks: Array<Array<RoomTemplateLink>> = [];
        for (childRoom in parentRoom.children) {
            var links: Array<RoomTemplateLink> = ([] : Array<RoomTemplateLink>);
            for (link in exitLinks) {
                if (this.checkLinkConstraint(childRoom, link)) {
                    links.push(link);
                }
            }
            if (links.length == 0) {
                return [];
            }
            validLinks.push(links);
        }
        return this.getAllLinkSwaps(validLinks, null);
    }

    public function getAllLinkSwaps(links: Array<Array<RoomTemplateLink>>, filter: Array<RoomTemplateLink>): Array<Array<RoomTemplateLink>> {
        var toIterate: Array<RoomTemplateLink> = links[0];
        if (filter != null) {
            var roomTemplateLinks: Array<RoomTemplateLink> = ([] : Array<RoomTemplateLink>);
            for (item in toIterate) {
                if (filter.indexOf(item, null) == -1) {
                    roomTemplateLinks.push(item);
                }
            }
            toIterate = roomTemplateLinks;
        }
        var ret: Array<Array<RoomTemplateLink>> = [];
        if (links.length == 1) {
            for (link in toIterate) {
                ret.push([link]);
            }
        } else {
            for (link in toIterate) {
                var beginning: Array<RoomTemplateLink>;
                beginning = [link];
                var slice: Array<Array<RoomTemplateLink>>;
                slice = links.slice(1, null);
                var beginning2: Array<RoomTemplateLink> = (filter == null ? beginning : cast filter.concat(beginning));
                var ends: Array<Array<RoomTemplateLink>>;
                ends = this.getAllLinkSwaps(slice, beginning2);
                for (end in ends) {
                    ret.push(beginning.concat(end));
                }
            }
        }
        return ret;
    }

    public function tryExitCombo(parentRoom: RoomNode, ec: Array<RoomTemplateLink>): Bool {
        for (c in parentRoom.children) {
            if (this.placedRooms.remove(c)) {
                for (r in this.rects) {
                    if (r.room == c) {
                        this.rects.remove(r);
                    }
                }
                if (c.template != null) {
                    var datId: String;
                    datId = c.template.dat.id.toString();
                    var used: Int = (cast this.tplUseCounts : haxe.Constraints.IMap<String, Int>).get(datId) - 1;
                    this.tplUseCounts.set(datId, used);
                }
            }
            c.template = null;
        }
        for (i in 0...parentRoom.children.length) {
            var context: { var childRoom: RoomNode; var indexChild: Int; var parentLink: RoomTemplateLink; var parentRoom: RoomNode; };
            context = { parentRoom: parentRoom, indexChild: i, childRoom: parentRoom.children[i], parentLink: ec[i] };
            if (!this.tryPlaceChildren(context)) {
                return false;
            }
        }
        return true;
    }

    public function tryPlaceChildren(context: { var childRoom: RoomNode; var indexChild: Int; var parentLink: RoomTemplateLink; var parentRoom: RoomNode; }): Bool {
        var self = this;
        if (!this.checkLinkConstraint(context.childRoom, context.parentLink)) {
            return false;
        }
        var validTemplates: Array<{ var cx: Int; var cy: Int; @:optional var lnk: RoomTemplateLink; var score: Int; @:optional var tpl: RoomTemplate; @:optional var useCount: Null<Int>; }> = this.getValidTemplates(context, this.rects);
        if (validTemplates.length == 0) {
            return false;
        }
        var chosenTemplate: { var cx: Int; var cy: Int; var lnk: RoomTemplateLink; var score: Int; var tpl: RoomTemplate; var useCount: Int; } = this.chooseTemplate(validTemplates, context);
        context.childRoom.x = chosenTemplate.cx;
        context.childRoom.y = chosenTemplate.cy;
        context.childRoom.template = chosenTemplate.tpl;
        context.childRoom.parentLink = chosenTemplate.lnk;
        context.parentRoom.childrenLinks[context.indexChild] = context.parentLink;
        var datId: String = chosenTemplate.tpl.dat.id.toString();
        var useCount: Int = (cast this.tplUseCounts : haxe.Constraints.IMap<Dynamic, Null<Int>>).get(datId) + 1;
        this.tplUseCounts.set(datId, useCount);
        if (context.childRoom.x < this.xMin) {
            this.xMin = context.childRoom.x;
        }
        if (context.childRoom.y < this.yMin) {
            this.yMin = context.childRoom.y;
        }
        if (context.childRoom.x + context.childRoom.template.wid > this.xMax) {
            this.xMax = context.childRoom.x + context.childRoom.template.wid;
        }
        if (context.childRoom.y + context.childRoom.template.hei > this.yMax) {
            this.yMax = context.childRoom.y + context.childRoom.template.hei;
        }
        this.placedRooms.push(context.childRoom);
        this.addRects(context.childRoom, this.rects);
        return true;
    }

    public function chooseTemplate(validTemplates: Array<{ var cx: Int; var cy: Int; var lnk: RoomTemplateLink; var score: Int; var tpl: RoomTemplate; var useCount: Int; }>, context: { var childRoom: RoomNode; var indexChild: Int; var parentLink: RoomTemplateLink; var parentRoom: RoomNode; }): { var cx: Int; var cy: Int; var lnk: RoomTemplateLink; var score: Int; var tpl: RoomTemplate; var useCount: Int; } {
        this.setTemplatesScore(validTemplates, context);
        var fn: ((Dynamic, Dynamic) -> Int) = (((a: { var cx: Int; var cy: Int; var lnk: RoomTemplateLink; var score: Int; var tpl: RoomTemplate; var useCount: Int; }, b: { var cx: Int; var cy: Int; var lnk: RoomTemplateLink; var score: Int; var tpl: RoomTemplate; var useCount: Int; }) -> b.score - a.score) == null ? null : (a: { var cx: Int; var cy: Int; var lnk: RoomTemplateLink; var score: Int; var tpl: RoomTemplate; var useCount: Int; }, b: { var cx: Int; var cy: Int; var lnk: RoomTemplateLink; var score: Int; var tpl: RoomTemplate; var useCount: Int; }) -> b.score - a.score);
        validTemplates.sort(fn);
        var list: Array<{ var cx: Int; var cy: Int; var lnk: RoomTemplateLink; var score: Int; var tpl: RoomTemplate; var useCount: Int; }> = ([] : Array<{ var cx: Int; var cy: Int; var lnk: RoomTemplateLink; var score: Int; var tpl: RoomTemplate; var useCount: Int; }>);
        var i: Int = 0;
        var arr: Array<{ var cx: Int; var cy: Int; var lnk: RoomTemplateLink; var score: Int; var tpl: RoomTemplate; var useCount: Int; }> = validTemplates;
        while (i < arr.length) {
            var arr2: { var cx: Int; var cy: Int; var lnk: RoomTemplateLink; var score: Int; var tpl: RoomTemplate; var useCount: Int; } = arr[i];
            i++;
            if (arr2.useCount == 0) {
                list.push(arr2);
            }
        }
        var withoutRepeat: Int = list.length;
        var b: Int = 3 + Std.int(this.tries / 50.0);
        if (this.tries < MapGenerator.MAX_TRIES * 0.25 && withoutRepeat < b && withoutRepeat > 0) {
            b = withoutRepeat;
        }
        var rnd: Rand = this.rnd;
        var validTemplatesLength: Int = validTemplates.length;
        var seed: Float = (rnd.seed * 16807.0) % 2147483647.0;
        rnd.seed = seed;
        return cast validTemplates[((Std.int(seed) & 1073741823) : Int) % (b < validTemplatesLength ? b : validTemplatesLength)];
    }

    public function setTemplatesScore(validTemplates: Array<{ var cx: Int; var cy: Int; var lnk: RoomTemplateLink; var score: Int; var tpl: RoomTemplate; var useCount: Int; }>, context: { var childRoom: RoomNode; var indexChild: Int; var parentLink: RoomTemplateLink; var parentRoom: RoomNode; }): Void {
        Lib.shuffleArray((cast validTemplates : Array<Dynamic>), this.rnd.random);
        for (vtpl in validTemplates) {
            var n: Null<Int>;
            n = 0;
            var ldatFlagsProps: Data.Level_flagsProps;
            ldatFlagsProps = this.ldat.flagsProps;
            var hasFlag: Bool;
            if (n != null) {
                hasFlag = ldatFlagsProps.genFlags.toInt() & 1 << cast(n, Int) != 0;
            } else {
                if (null != null) {
                    hasFlag = ldatFlagsProps.lootFlags.toInt() & 1 << cast(null, Int) != 0;
                } else {
                    if (null != null) {
                        hasFlag = ldatFlagsProps.gameplayFlags.toInt() & 1 << cast(null, Int) != 0;
                    } else {
                        if (null != null) {
                            hasFlag = ldatFlagsProps.metaFlags.toInt() & 1 << cast(null, Int) != 0;
                        } else {
                            hasFlag = null == null || ldatFlagsProps.visualFlags.toInt() & 1 << cast(null, Int) != 0;
                        }
                    }
                }
            }
            if (!hasFlag && this.ldat.group != Data.Level_group.Challenge && this.placedRooms.length > 5) {
                var xMin: Int;
                xMin = this.xMin;
                var vtplCx: Int;
                vtplCx = vtpl.cx;
                var vxMin: Int = (xMin < vtplCx ? xMin : vtplCx);
                var xMax: Int;
                xMax = this.xMax;
                var n2: Int;
                n2 = vtpl.cx + vtpl.tpl.wid;
                var vxMax: Int = (n2 < xMax ? xMax : n2);
                var yMin: Int;
                yMin = this.yMin;
                var vtplCy: Int;
                vtplCy = vtpl.cy;
                var vyMin: Int = (yMin < vtplCy ? yMin : vtplCy);
                var yMax: Int;
                yMax = this.yMax;
                var n3: Int;
                n3 = vtpl.cy + vtpl.tpl.hei;
                var vyMax: Int = (n3 < yMax ? yMax : n3);
                var w: Int;
                w = (vxMax - vxMin > 90 ? vxMax - vxMin : 90);
                var h: Int;
                h = (vyMax - vyMin > 90 ? vyMax - vyMin : 90);
                vtpl.score -= Std.int(Math.sqrt(w * w + h * h) / 10.0);
            }
            vtpl.score -= (vtpl.useCount : Int) * 200;
        }
    }

    public function checkLinkConstraint(childRoom: RoomNode, parentLink: RoomTemplateLink): Bool {
        switch (childRoom.parentLinkConstraint) {
            case All:
                return true;
            case NeverDown:
                return parentLink.dir != LinkDirection.Down;
            case NeverUp:
                return parentLink.dir != LinkDirection.Up;
            case NeverRight:
                return parentLink.dir != LinkDirection.Right;
            case NeverLeft:
                return parentLink.dir != LinkDirection.Left;
            case HorizontalOnly:
                return !parentLink.vert;
            case VerticalOnly:
                return parentLink.vert;
            case HorizontalLevelDirOnly:
                return !parentLink.vert && parentLink.doorX > 0 == this.get_levelLeftToRight();
            case RightOnly:
                return parentLink.dir == LinkDirection.Right;
            case LeftOnly:
                return parentLink.dir == LinkDirection.Left;
            case UpOnly:
                return parentLink.dir == LinkDirection.Up;
            case DownOnly:
                return parentLink.dir == LinkDirection.Down;
            default:
                return false;
        }
    }

    public function addRects(room: RoomNode, rects: haxe.ds.List<RoomRect>): Void {
        for (rect in room.template.rects) {
            rects.push(new RoomRect(room, room.x + rect.x, room.y + rect.y, rect.wid, rect.hei, rect.canOverlap));
        }
    }

    public function getValidTemplates(context: { var childRoom: RoomNode; var indexChild: Int; var parentLink: RoomTemplateLink; var parentRoom: RoomNode; }, placedRects: haxe.ds.List<RoomRect>): Array<{ var cx: Int; var cy: Int; @:optional var lnk: RoomTemplateLink; var score: Int; @:optional var tpl: RoomTemplate; @:optional var useCount: Null<Int>; }> {
        var room: RoomNode = context.childRoom;
        var on: RoomNode = context.parentRoom;
        var at: RoomTemplateLink = context.parentLink;
        var tmpRect: RoomRect = new RoomRect(null, -1, -1, -1, -1);
        var ret: Array<{ var cx: Int; var cy: Int; @:optional var lnk: RoomTemplateLink; var score: Int; @:optional var tpl: RoomTemplate; @:optional var useCount: Null<Int>; }> = ([] : Array<{ var cx: Int; var cy: Int; @:optional var lnk: RoomTemplateLink; var score: Int; @:optional var tpl: RoomTemplate; @:optional var useCount: Null<Int>; }>);
        var validTemplates: Array<RoomTemplate> = cast this.getTemplates(room, null);
        var validTemplatesLength: Int = validTemplates.length;
        var n: Int = 0;
        var n2: Int = 0;
        for (tpl in validTemplates) {
            if (tpl.links.length < room.children.length + 1) {
                continue;
            }
            n++;
            var gotOne: Bool;
            gotOne = false;
            for (lnk in tpl.links) {
                var cx: Int = on.x + at.doorX - (lnk.doorX : Int);
                var cy: Int = on.y + at.doorY - (lnk.doorY : Int);
                if (lnk.type == RoomLinkType.Exit) {
                    continue;
                }
                if (lnk.vert != at.vert) {
                    continue;
                }
                if (lnk.dir == at.dir) {
                    continue;
                }
                var exitCount: Int;
                exitCount = 0;
                for (e in tpl.links) {
                    if (e == lnk || e.type == RoomLinkType.Enter) {
                        continue;
                    }
                        if (e.vert) {
                            tmpRect.x = e.doorX;
                            tmpRect.y = ((e.doorY > 0 ? e.doorY : -24));
                        } else {
                            tmpRect.x = ((e.doorX > 0 ? e.doorX : -24));
                            tmpRect.y = (e.doorY : Int) - (e.size : Int) + 1;
                        }
                        tmpRect.wid = ((e.vert ? e.size : 24));
                        tmpRect.hei = ((e.vert ? 24 : e.size));
                        if (room.flags & 256 != 0 || tmpRect.checkFit(placedRects, cx, cy)) {
                            exitCount++;
                        }
                }
                if (exitCount < room.children.length) {
                    continue;
                }
                var valid: Bool;
                valid = true;
                for (r in tpl.rects) {
                    valid = r.checkFit(placedRects, cx, cy);
                    if (!valid) {
                        break;
                    }
                }
                if (!valid) {
                    continue;
                }
                ret.push({ tpl: tpl, lnk: lnk, cx: cx, cy: cy, score: 0, useCount: (cast this.tplUseCounts : haxe.Constraints.IMap<Dynamic, Null<Int>>).get(tpl.dat.id.toString()) });
                gotOne = true;
            }
            if (gotOne) {
                n2++;
            }
        }
        return ret;
    }

    public function getTemplates(node: RoomNode, altKind: String): Array<RoomTemplate> {
        var validTemplates: Array<RoomTemplate> = null;
        if (node.forcedTemplate != null) {
            validTemplates = ([] : Array<RoomTemplate>);
            for (t in this.allTemplates) {
                if (t.dat == node.forcedTemplate) {
                    validTemplates.push(t);
                }
            }
            if (validTemplates.length == 0) {
                throw "Template not found: " + node.forcedTemplate.id.toString();
            }
        } else {
            var m: { function toString(): String; function set(a0: Dynamic, a1: Dynamic): Void; function remove(a0: Dynamic): Bool; function keys(): { function hasNext(): Bool; function next(): Dynamic; }; function iterator(): { function hasNext(): Bool; function next(): Dynamic; }; function get(a0: Dynamic): Dynamic; function exists(a0: Dynamic): Bool; } = this.templates.get(node.group);
            if (m != null) {
                var validTemplates2: Array<RoomTemplate>;
                validTemplates2 = m.get(node.rType);
                validTemplates = validTemplates2;
                if (altKind != null && (validTemplates2 == null || validTemplates2.length == 0)) {
                    validTemplates2 = m.get(altKind);
                    validTemplates = validTemplates2;
                }
                if (validTemplates2 != null) {
                    validTemplates = cast validTemplates2.copy();
                }
            }
        }
        if (validTemplates != null) {
            this.filterByNumberExit(validTemplates, node, null);
        }
        if (validTemplates != null) {
            this.filterByChildrenConstraints(validTemplates, node, null);
        }
        if (validTemplates == null || validTemplates.length == 0) {
            var s: String = "No valid template for " + Std.string(node);
            if (node != null) {
                var s2: String;
                s2 = s + " ## Constraints: ";
                s = s2;
                if (node.forcedTemplate != null) {
                    s2 = s2 + "forceTpl=" + node.forcedTemplate.id.toString() + "; ";
                    s = s2;
                }
                if (node.parent != null && !node.isZRoot) {
                    s2 = s2 + "parent=1; ";
                    s = s2;
                }
                if (node.children.length > 0) {
                    s = s2 + "children=" + node.children.length + "; ";
                }
                var join: String;
                if (node.zLinks.length == 0) {
                    join = "-none-";
                } else {
                    var list: Array<String>;
                    list = ([] : Array<String>);
                    for (zLink in node.zLinks) {
                        list.push(zLink.doorId);
                    }
                    join = list.join(",");
                }
                s = s + "zDoors=" + join + "; ";
            }
            throw s;
        }
        return validTemplates;
    }

    public function filterByNumberExit(validTemplates: Array<RoomTemplate>, node: RoomNode, culled: Array<RoomTemplate>): Void {
        var i: Int = 0;
        while (i < validTemplates.length) {
            var tpl: RoomTemplate;
            tpl = validTemplates[i];
            var hasParent: Bool;
            hasParent = node.parent != null && !node.isZRoot;
            if (tpl.hasLinks((hasParent ? 1 : 0), node.children.length) && tpl.hasZDoors(cast node.zLinks)) {
                i++;
            } else {
                if (culled == null) {
                    validTemplates.splice(i, 1);
                } else {
                    culled.push(validTemplates.splice(i, 1)[0]);
                }
            }
        }
    }

    public function filterByChildrenConstraints(validTemplates: Array<RoomTemplate>, node: RoomNode, culled: Array<RoomTemplate>): Void {
        var nHorizontals: Int = 0;
        var nRight: Int = 0;
        var nLeft: Int = 0;
        var nVerticals: Int = 0;
        var nUps: Int = 0;
        var nDowns: Int = 0;
        var nNotRights: Int = 0;
        var nNotLefts: Int = 0;
        var nNotUps: Int = 0;
        var nNotDowns: Int = 0;
        for (r in node.children) {
            var rParentLinkConstraint: LinkConstraint;
            rParentLinkConstraint = r.parentLinkConstraint;
            if (rParentLinkConstraint == null) {
                continue;
            }
            switch (rParentLinkConstraint) {
                case All:
                case NeverDown:
                    nNotDowns++;
                case NeverUp:
                    nNotUps++;
                case NeverRight:
                    nNotRights++;
                case NeverLeft:
                    nNotLefts++;
                case HorizontalOnly:
                    nHorizontals++;
                case VerticalOnly:
                    nVerticals++;
                case HorizontalLevelDirOnly:
                    nHorizontals++;
                case RightOnly:
                    nHorizontals++;
                    nRight++;
                case LeftOnly:
                    nHorizontals++;
                    nLeft++;
                case UpOnly:
                    nVerticals++;
                    nUps++;
                case DownOnly:
                    nVerticals++;
                    nDowns++;
            }
        }
        var i: Int = 0;
        while (i < validTemplates.length) {
            var tpl: RoomTemplate = validTemplates[i];
            var tplHorizontals: Int;
            tplHorizontals = 0;
            var tplRight: Int;
            tplRight = 0;
            var tplLeft: Int;
            tplLeft = 0;
            var tplVerticals: Int;
            tplVerticals = 0;
            var tplUps: Int;
            tplUps = 0;
            var tplDowns: Int;
            tplDowns = 0;
            for (lnk in tpl.links) {
                if (lnk.vert) {
                    tplVerticals++;
                    if (lnk.doorY == 0) {
                        tplUps++;
                    } else {
                        tplDowns++;
                    }
                } else {
                    tplHorizontals++;
                    if (lnk.doorX == 0) {
                        tplLeft++;
                    } else {
                        tplRight++;
                    }
                }
            }
            if (tplHorizontals >= nHorizontals && tplVerticals >= nVerticals && tplUps >= nUps && tplDowns >= nDowns && tplRight >= nRight && tplLeft >= nLeft && tplLeft + tplVerticals >= nNotRights && tplRight + tplVerticals >= nNotLefts && tplDowns + tplHorizontals >= nNotUps && tplUps + tplHorizontals >= nNotDowns) {
                i++;
            } else {
                if (culled == null) {
                    validTemplates.splice(i, 1);
                } else {
                    culled.push(validTemplates.splice(i, 1)[0]);
                }
            }
        }
    }
}
