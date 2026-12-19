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
    public var ldat: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<Dynamic>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<Dynamic>; var name: String; var nextLevels: Array<Dynamic>; var parallax: Array<Dynamic>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<Dynamic>; var specificSubBiome: Array<Dynamic>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; };
    public var root: RoomNode;
    public var rnd: Rand;
    public var res: { var maps: Array<{ var lastError: RoomNode; var placed: Array<Dynamic>; var rects: haxe.ds.List<Dynamic>; var root: RoomNode; var score: Int; var tplRepeat: Int; var valid: Bool; }>; var score: Int; var stack: Array<RoomNode>; var tplRepeat: Int; var valid: Bool; };
    public var ltick: (Void -> Void);
    public var xMin: Int;
    public var xMax: Int;
    public var yMin: Int;
    public var yMax: Int;
    public var tplUseCounts: haxe.Constraints.IMap<Dynamic, Dynamic>;
    public var allTemplates: Array<RoomTemplate>;
    public var templates: haxe.Constraints.IMap<Dynamic, Dynamic>;

    public function new(ldat: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<Dynamic>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<Dynamic>; var name: String; var nextLevels: Array<Dynamic>; var parallax: Array<Dynamic>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<Dynamic>; var specificSubBiome: Array<Dynamic>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }, root: RoomNode, rnd: Rand, res: { var maps: Array<{ var lastError: RoomNode; var placed: Array<Dynamic>; var rects: haxe.ds.List<Dynamic>; var root: RoomNode; var score: Int; var tplRepeat: Int; var valid: Bool; }>; var score: Int; var stack: Array<RoomNode>; var tplRepeat: Int; var valid: Bool; }, loadingTick: (Void -> Void)) {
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
        var var29: Array<RoomTemplate> = ([] : Array<RoomTemplate>);
        for (var19 in RoomTemplate.parseAll(this.ltick)) {
            if (var19.dat.id != "") {
                var29.push(var19);
            }
        }
        this.allTemplates = var29;
        this.templates = RoomTemplate.getMap(cast this.allTemplates);
        this.tplUseCounts = new haxe.ds.StringMap<Dynamic>();
        for (t in this.allTemplates) {
            this.tplUseCounts.set(t.dat.id, 0);
        }
    }

    public function get_levelLeftToRight(): Bool {
        var var2: Null<Int> = 0;
        var ldatFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = this.ldat.flagsProps;
        var var9: Bool;
        if (var2 != null) {
            var9 = ldatFlagsProps.genFlags & 1 << cast(var2, Int) != 0;
        } else {
            if (null != null) {
                var9 = ldatFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
            } else {
                if (null != null) {
                    var9 = ldatFlagsProps.gameplayFlags & 1 << cast(null, Int) != 0;
                } else {
                    if (null != null) {
                        var9 = ldatFlagsProps.metaFlags & 1 << cast(null, Int) != 0;
                    } else {
                        var9 = null == null || ldatFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                    }
                }
            }
        }
        var var15: RoomTemplateLink;
        if (var9 && this.root.template.links.length <= 1) {
            var15 = this.root.template.links[0];
        } else {
            return true;
        }
        return var15.doorX != 0;
    }

    public function generate(): Void {
        var resStack: Array<RoomNode> = cast this.res.stack;
        var sortChildrenAndGetZRoots2: Array<RoomNode> = this.sortChildrenAndGetZRoots();
        this.res.stack = resStack.concat(sortChildrenAndGetZRoots2);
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
            var k1: String;
            k1 = k.next();
            if (Data.room.byId.get(k1) != null && (Data.room.byId.get(k1) : Data.Room).type != null) {
                var id2: String = (Data.room.byId.get(k1) : Data.Room).type.id;
                var v: Null<Int>;
                switch (id2) {
                    case "BasicKeyDoor", "Combat", "Corridor", "Teleport":
                        v = this.tplUseCounts.get(k1);
                        if (cast(v, Int) <= 1) {
                            continue;
                        }
                        repeat += cast(v, Int) - 1;
                    default:
                        continue;
                }
            }
        }
        var score: Int = 0;
        var var95: Int = score - repeat * 25000;
        score = var95;
        if (this.ldat.id == "ClockTower") {
            score = var95 - w * w;
        } else {
            var var31: Null<Int> = 0;
            var ldatFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = this.ldat.flagsProps;
            var var107: Bool;
            if (var31 != null) {
                var107 = ldatFlagsProps.genFlags & 1 << cast(var31, Int) != 0;
            } else {
                if (null != null) {
                    var107 = ldatFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
                } else {
                    if (null != null) {
                        var107 = ldatFlagsProps.gameplayFlags & 1 << cast(null, Int) != 0;
                    } else {
                        if (null != null) {
                            var107 = ldatFlagsProps.metaFlags & 1 << cast(null, Int) != 0;
                        } else {
                            var107 = null == null || ldatFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                        }
                    }
                }
            }
            if (!var107 && this.ldat.group != 3) {
                score -= size;
            }
        }
        var ret: { var lastError: RoomNode; var placed: Array<Dynamic>; var rects: haxe.ds.List<Dynamic>; var root: RoomNode; var score: Int; var tplRepeat: Int; var valid: Bool; } = cast { valid: this.valid, placed: this.placedRooms, root: this.root, score: score, tplRepeat: repeat };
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
            var rChildren: Array<RoomNode> = cast r.children;
            var var13: ((Dynamic, Dynamic) -> Int);
            if (((a, b) -> -Reflect.compare(a.childPriority, b.childPriority)) == null) {
                var13 = null;
            } else {
                var13 = (a, b) -> -Reflect.compare(a.childPriority, b.childPriority);
            }
            rChildren.sort(var13);
            var c: RoomNode = null;
            for (c_it in r.children) {
                c = c_it;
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
        var k: { function hasNext(): Bool; function next(): String; } = this.tplUseCounts.keys();
        while (k.hasNext()) {
            var k1: String = k.next();
            this.tplUseCounts.set(k1, 0);
        }
        var rootTemplates: Array<RoomTemplate> = cast this.getTemplates(this.root, "Corridor");
        var rnd2: Rand = this.rnd;
        var rootTemplatesLength: Int = rootTemplates.length;
        var var39: Float = (rnd2.seed * 16807.0) % 2147483647.0;
        rnd2.seed = var39;
        this.root.template = rootTemplates[((Std.int(var39) & 1073741823) : Int) % rootTemplatesLength];
        this.placedRooms = [this.root];
        this.rects = new haxe.ds.List<RoomRect>();
        this.addRects(this.root, this.rects);
        this.xMin = 0;
        this.xMax = this.root.template.wid;
        this.yMin = 0;
        this.yMax = this.root.template.hei;
        while (stack.length > 0) {
            var parentRoom: RoomNode = stack.shift();
            var exitCombos: Array<Dynamic>;
            if (parentRoom.children.length > 2) {
                exitCombos = this.getAllValidExitCombos(parentRoom);
            } else {
                var parentRoomTemplate: RoomTemplate = parentRoom.template;
                var childrenLength: Int = parentRoom.children.length;
                var var73: Array<RoomTemplateLink>;
                if (parentRoom.parentLink != null) {
                    var73 = [parentRoom.parentLink];
                } else {
                    var73 = ([] : Array<RoomTemplateLink>);
                }
                exitCombos = parentRoomTemplate.getExitLinkCombos(childrenLength, var73);
            }
            Lib.shuffleArray((cast exitCombos : Array<Dynamic>), this.rnd.random);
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

    public function getAllValidExitCombos(parentRoom: RoomNode): Array<Dynamic> {
        var filter: Array<RoomTemplateLink>;
        if (parentRoom.parentLink != null) {
            filter = [parentRoom.parentLink];
        } else {
            filter = ([] : Array<RoomTemplateLink>);
        }
        var exitLinks: Array<RoomTemplateLink> = ([] : Array<RoomTemplateLink>);
        var links: Array<RoomTemplateLink>;
        for (lnk in parentRoom.template.links) {
            if (lnk.type == RoomLinkType.Enter || filter != null && filter.indexOf(lnk, null) >= 0) {
                continue;
            }
            exitLinks.push(lnk);
        }
        var exitCount: Int = exitLinks.length;
        if (exitCount < parentRoom.children.length) {
            throw 'not enough exits for template ${parentRoom.template.name} ($exitCount instead of  ${parentRoom.children.length})';
        }
        var validLinks: Array<Array<Dynamic>> = [];
        for (childRoom in parentRoom.children) {
            links = ([] : Array<RoomTemplateLink>);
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

    public function getAllLinkSwaps(links: Array<Array<Dynamic>>, filter: Array<RoomTemplateLink>): Array<Dynamic> {
        var toIterate: Array<RoomTemplateLink> = cast links[0];
        if (filter != null) {
            var var8: Array<RoomTemplateLink> = ([] : Array<RoomTemplateLink>);
            for (var13 in toIterate) {
                if (filter.indexOf(var13, null) == -1) {
                    var8.push(var13);
                }
            }
            toIterate = var8;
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
                var slice2: Array<Array<Dynamic>>;
                slice2 = links.slice(1, null);
                var var16: Array<RoomTemplateLink>;
                if (filter == null) {
                    var16 = beginning;
                } else {
                    var16 = cast filter.concat(beginning);
                }
                var ends: Array<Dynamic>;
                ends = this.getAllLinkSwaps(slice2, var16);
                for (end in ends) {
                    ret.push(beginning.concat(cast end));
                }
            }
        }
        return ret;
    }

    public function tryExitCombo(parentRoom: RoomNode, ec: Array<Dynamic>): Bool {
        for (c in parentRoom.children) {
            if (this.placedRooms.remove(c)) {
                var var14: Dynamic;
                var14 = (@:privateAccess this.rects.h);
                while (var14 != null) {
                    var item2: Dynamic;
                    item2 = var14.item;
                    var r: RoomRect;
                    r = var14.item;
                    var next2: Dynamic;
                    next2 = var14.next;
                    var14 = var14.next;
                    if (r.room == c) {
                        this.rects.remove(r);
                    }
                }
                if (c.template != null) {
                    var datId: String;
                    datId = c.template.dat.id;
                    this.tplUseCounts.set(datId, (cast(this.tplUseCounts.get(datId), Int) : Int) - 1);
                }
            }
            c.template = null;
        }
        var childrenLength: Int = parentRoom.children.length;
        for (i in 0...childrenLength) {
            var var23: { var childRoom: RoomNode; var indexChild: Int; var parentLink: RoomTemplateLink; var parentRoom: RoomNode; };
            var23 = { parentRoom: parentRoom, indexChild: i, childRoom: parentRoom.children[i], parentLink: ec[i] };
            if (!this.tryPlaceChildren(var23)) {
                return false;
            }
        }
        return true;
    }

    public function tryPlaceChildren(context: { var childRoom: RoomNode; var indexChild: Int; var parentLink: RoomTemplateLink; var parentRoom: RoomNode; }): Bool {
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
        var datId: String = chosenTemplate.tpl.dat.id;
        this.tplUseCounts.set(datId, (cast(this.tplUseCounts.get(datId) : Int)) + 1);
        if (context.childRoom.x < this.xMin) {
            this.xMin = context.childRoom.x;
        }
        if (context.childRoom.y < this.yMin) {
            this.yMin = context.childRoom.y;
        }
        if (this.xMax < context.childRoom.x + context.childRoom.template.wid) {
            this.xMax = context.childRoom.x + context.childRoom.template.wid;
        }
        if (this.yMax < context.childRoom.y + context.childRoom.template.hei) {
            this.yMax = context.childRoom.y + context.childRoom.template.hei;
        }
        this.placedRooms.push(context.childRoom);
        this.addRects(context.childRoom, this.rects);
        return true;
    }

    public function chooseTemplate(validTemplates: Array<{ var cx: Int; var cy: Int; var lnk: RoomTemplateLink; var score: Int; var tpl: RoomTemplate; var useCount: Int; }>, context: { var childRoom: RoomNode; var indexChild: Int; var parentLink: RoomTemplateLink; var parentRoom: RoomNode; }): { var cx: Int; var cy: Int; var lnk: RoomTemplateLink; var score: Int; var tpl: RoomTemplate; var useCount: Int; } {
        this.setTemplatesScore(validTemplates, context);
        var var6: ((Dynamic, Dynamic) -> Int);
        if (((a, b) -> b.score - a.score) == null) {
            var6 = null;
        } else {
            var6 = (a, b) -> b.score - a.score;
        }
        validTemplates.sort(var6);
        var var4: Array<{ var cx: Int; var cy: Int; var lnk: RoomTemplateLink; var score: Int; var tpl: RoomTemplate; var useCount: Int; }> = ([] : Array<{ var cx: Int; var cy: Int; var lnk: RoomTemplateLink; var score: Int; var tpl: RoomTemplate; var useCount: Int; }>);
        for (var13 in validTemplates) {
            if (var13.useCount == 0) {
                var4.push(var13);
            }
        }
        var withoutRepeat: Int = var4.length;
        var b: Int = 3 + Std.int(this.tries / 50.0);
        if (this.tries < MapGenerator.MAX_TRIES * 0.25 && withoutRepeat < b && withoutRepeat > 0) {
            b = withoutRepeat;
        }
        var rnd2: Rand = this.rnd;
        var validTemplatesLength: Int = validTemplates.length;
        var var41: Float = (rnd2.seed * 16807.0) % 2147483647.0;
        rnd2.seed = var41;
        var var43: Int = Std.int(var41) & 1073741823;
        var var44: Int;
        if (b < validTemplatesLength) {
            var44 = b;
        } else {
            var44 = validTemplatesLength;
        }
        return cast validTemplates[var43 % var44];
    }

    public function setTemplatesScore(validTemplates: Array<Dynamic>, context: { var childRoom: RoomNode; var indexChild: Int; var parentLink: RoomTemplateLink; var parentRoom: RoomNode; }): Void {
        Lib.shuffleArray((cast validTemplates : Array<Dynamic>), this.rnd.random);
        for (vtpl in validTemplates) {
            var var14: Null<Int>;
            var14 = 0;
            var ldatFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; };
            ldatFlagsProps = this.ldat.flagsProps;
            var var21: Bool;
            if (var14 != null) {
                var21 = ldatFlagsProps.genFlags & 1 << cast(var14, Int) != 0;
            } else {
                if (null != null) {
                    var21 = ldatFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
                } else {
                    if (null != null) {
                        var21 = ldatFlagsProps.gameplayFlags & 1 << cast(null, Int) != 0;
                    } else {
                        if (null != null) {
                            var21 = ldatFlagsProps.metaFlags & 1 << cast(null, Int) != 0;
                        } else {
                            var21 = null == null || ldatFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                        }
                    }
                }
            }
            if (!var21 && this.ldat.group != 3 && this.placedRooms.length > 5) {
                var xMin2: Int;
                xMin2 = this.xMin;
                var vtplCx: Int;
                vtplCx = vtpl.cx;
                var vxMin: Int;
                if (xMin2 < vtplCx) {
                    vxMin = xMin2;
                } else {
                    vxMin = vtplCx;
                }
                var xMax2: Int;
                xMax2 = this.xMax;
                var var79: Int;
                var79 = vtpl.cx + vtpl.tpl.wid;
                var vxMax: Int;
                if (var79 < xMax2) {
                    vxMax = xMax2;
                } else {
                    vxMax = var79;
                }
                var yMin2: Int;
                yMin2 = this.yMin;
                var vtplCy: Int;
                vtplCy = vtpl.cy;
                var vyMin: Int;
                if (yMin2 < vtplCy) {
                    vyMin = yMin2;
                } else {
                    vyMin = vtplCy;
                }
                var yMax2: Int;
                yMax2 = this.yMax;
                var var81: Int;
                var81 = vtpl.cy + vtpl.tpl.hei;
                var vyMax: Int;
                if (var81 < yMax2) {
                    vyMax = yMax2;
                } else {
                    vyMax = var81;
                }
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
        var var3: Int = Type.enumIndex(childRoom.parentLinkConstraint);
        var var25: Bool;
        switch (var3) {
            case 0:
                return true;
            case 1:
                return parentLink.dir != LinkDirection.Down;
            case 2:
                return parentLink.dir != LinkDirection.Up;
            case 3:
                return parentLink.dir != LinkDirection.Right;
            case 4:
                return parentLink.dir != LinkDirection.Left;
            case 5:
                return !parentLink.vert;
            case 6:
                return parentLink.vert;
            case 7:
                if (!parentLink.vert) {
                    var25 = parentLink.doorX > 0;
                } else {
                    return false;
                }
                return var25 == this.get_levelLeftToRight();
            case 8:
                return parentLink.dir == LinkDirection.Right;
            case 9:
                return parentLink.dir == LinkDirection.Left;
            case 10:
                return parentLink.dir == LinkDirection.Up;
            case 11:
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
        var cx: Int;
        var cy: Int;
        var ret: Array<{ var cx: Int; var cy: Int; @:optional var lnk: RoomTemplateLink; var score: Int; @:optional var tpl: RoomTemplate; @:optional var useCount: Null<Int>; }> = ([] : Array<{ var cx: Int; var cy: Int; @:optional var lnk: RoomTemplateLink; var score: Int; @:optional var tpl: RoomTemplate; @:optional var useCount: Null<Int>; }>);
        var validTemplates: Array<RoomTemplate> = cast this.getTemplates(room, null);
        var validTemplatesLength: Int = validTemplates.length;
        var var46: Int = 0;
        var var47: Int = 0;
        for (tpl in validTemplates) {
            if (tpl.links.length < room.children.length + 1) {
                continue;
            }
            var46++;
            var gotOne: Bool;
            gotOne = false;
            for (lnk in tpl.links) {
                cx = on.x + at.doorX - (lnk.doorX : Int);
                cy = on.y + at.doorY - (lnk.doorY : Int);
                if (lnk.type == RoomLinkType.Exit || lnk.vert != at.vert || lnk.dir == at.dir) {
                    continue;
                }
                var exitCount: Int;
                exitCount = 0;
                for (e in tpl.links) {
                    if (e != lnk && e.type != RoomLinkType.Enter) {
                        if (e.vert) {
                            tmpRect.x = e.doorX;
                            var var75: Int;
                            if (e.doorY > 0) {
                                var75 = e.doorY;
                            } else {
                                var75 = -24;
                            }
                            tmpRect.y = var75;
                        } else {
                            var var78: Int;
                            if (e.doorX > 0) {
                                var78 = e.doorX;
                            } else {
                                var78 = -24;
                            }
                            tmpRect.x = var78;
                            tmpRect.y = (e.doorY : Int) - (e.size : Int) + 1;
                        }
                        var var85: Int;
                        if (e.vert) {
                            var85 = e.size;
                        } else {
                            var85 = 24;
                        }
                        tmpRect.wid = var85;
                        var var87: Int;
                        if (e.vert) {
                            var87 = 24;
                        } else {
                            var87 = e.size;
                        }
                        tmpRect.hei = var87;
                        if (room.flags & 256 == 0 && !tmpRect.checkFit(placedRects, cx, cy)) {
                            continue;
                        }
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
                ret.push({ tpl: tpl, lnk: lnk, cx: cx, cy: cy, score: 0, useCount: this.tplUseCounts.get(tpl.dat.id) });
                gotOne = true;
            }
            if (gotOne) {
                var47++;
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
                throw "Template not found: " + node.forcedTemplate.id;
            }
        } else {
            var m: { function toString(): String; function set(a0: Dynamic, a1: Dynamic): Void; function remove(a0: Dynamic): Bool; function keys(): { function hasNext(): Bool; function next(): Dynamic; }; function iterator(): { function hasNext(): Bool; function next(): Dynamic; }; function get(a0: Dynamic): Dynamic; function exists(a0: Dynamic): Bool; } = this.templates.get(node.group);
            if (m != null) {
                var var41: Array<RoomTemplate>;
                var41 = m.get(node.rType);
                validTemplates = var41;
                if (altKind != null && (var41 == null || var41.length == 0)) {
                    var41 = m.get(altKind);
                    validTemplates = var41;
                }
                if (var41 != null) {
                    validTemplates = cast var41.copy();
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
                var var51: String;
                var51 = s + " ## Constraints: ";
                s = var51;
                if (node.forcedTemplate != null) {
                    var51 = var51 + "forceTpl=" + node.forcedTemplate.id + "; ";
                    s = var51;
                }
                if (node.parent != null && !node.isZRoot) {
                    var51 = var51 + "parent=1; ";
                    s = var51;
                }
                if (node.children.length > 0) {
                    s = var51 + "children=" + node.children.length + "; ";
                }
                var var74: String;
                if (node.zLinks.length == 0) {
                    var74 = "-none-";
                } else {
                    var var78: Array<String>;
                    var78 = ([] : Array<String>);
                    for (var26 in node.zLinks) {
                        var78.push(var26.doorId);
                    }
                    var74 = var78.join(",");
                }
                s = s + "zDoors=" + var74 + "; ";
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
