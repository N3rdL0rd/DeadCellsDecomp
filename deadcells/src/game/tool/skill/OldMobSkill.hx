// This file has been completely decompiled.
package tool.skill;

import tool.skill.OldSkill;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Room;
class OldMobSkill extends OldSkill {
    public var infos: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
    public var areas: Array<tool.Area>;
    public var chargeArea: tool.Area;
    public var manual: Bool;
    public var canTriggerThroughWall: Bool;
    public var ignoreGlobalCD: Bool;
    public var allowSameSkillNearby: Bool;
    public var allowInAir: Bool;
    public var canCancelOtherSkills: Bool;
    public var announced: Bool;
    public var hasAnnounceFx: Bool;
    public var interruptIfCannotUseAnymore: Bool;
    public var index: Int;

    public dynamic function canUse(): Bool {
        return true;
    }

    public dynamic function canUseOn(e: Entity): Bool {
        return true;
    }

    public dynamic function getSameSkillLockDuration(chargeF: Float, cooldownF: Float): Float {
        return (chargeF + cooldownF) * 0.6;
    }

    public var applyOnTouchOtherMobsMethod: Bool;

    public dynamic function dynOnBeforePrepare(): Void {
    }

    public dynamic function dynNeedFacing(): Bool {
        return true;
    }

    public dynamic function dynOnAnnounce(): Void {
    }

    public dynamic function dynOnChargingArea(area: tool.Area, ratio: Float): Void {
    }

    public dynamic function dynOnTouchEntity(e: Entity): Void {
    }

    public dynamic function dynOnTouchOtherMobs(e: Entity): Void {
    }

    public var interruptOnNoTarget: Bool;

    public function new(id: String, from: en.Mob) {
        this.interruptOnNoTarget = true;
        this.applyOnTouchOtherMobsMethod = false;
        this.interruptIfCannotUseAnymore = false;
        this.hasAnnounceFx = true;
        this.announced = false;
        this.canCancelOtherSkills = false;
        this.allowInAir = false;
        this.allowSameSkillNearby = false;
        this.ignoreGlobalCD = false;
        this.canTriggerThroughWall = false;
        this.manual = false;
        this.areas = ([] : Array<tool.Area>);
        super(id, from, null);
        this.owner = from;
        this.index = 0;
        while (true) {
            var index2: Int = this.index;
            if (from._infos == null) {
                from._infos = Data.mob.byId.get(from.type);
            }
            if (index2 >= from._infos.skill.length) {
                break;
            }
            if (from._infos == null) {
                from._infos = Data.mob.byId.get(from.type);
            }
            if (from._infos.skill[this.index].id == id) {
                break;
            }
            this.index++;
        }
    }

    public function _canUse(): Bool {
        return this.canUse();
    }

    public function _canUseOn(e: Entity): Bool {
        return this.canUseOn(e);
    }

    public function initWithInfo(inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }): Void {
        this.infos = inf;
    }

    public override function useMobSkillInfos(inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }, speedMul: Float): Void {
        super.useMobSkillInfos(inf, speedMul);
        this.allowSameSkillNearby = inf.allowSameSkillNearby;
        this.ignoreGlobalCD = inf.ignoreGlobalCD;
        this.allowInAir = inf.allowInAir;
        var propsCanCancelOtherSkills: Null<Bool> = inf.props.canCancelOtherSkills;
        this.canCancelOtherSkills = cast(propsCanCancelOtherSkills, Bool);
        this.hasAnnounceFx = !inf.disableAnnounceFx;
        this.manual = inf.manual;
        if (inf.props.canTriggerThroughWall != null) {
            var propsCanTriggerThroughWall: Null<Bool> = inf.props.canTriggerThroughWall;
            this.canTriggerThroughWall = cast(propsCanTriggerThroughWall, Bool);
        }
        super.useSoundsFromMob(inf);
    }

    public function addFrontCircle(radiusCase: Float, symetrical: Null<Bool> = true, distCase: Null<Float> = 0.0): Void {
        var r: Float = radiusCase * 24.0;
        var dist: Float = cast(distCase, Float) * 24.0;
        var a: tool.Area = new tool.Area(r, null);
        a.setRelativePos(this.owner, r + dist, 0.0);
        this.areas.push(a);
        if (cast(symetrical, Bool)) {
            a = new tool.Area(r, null);
            a.setRelativePos(this.owner, -r - dist, 0.0);
            this.areas.push(a);
        }
    }

    public function addSurroundingCircle(radiusCase: Float, rx: Float = 0.0, ry: Float = 0.0): Void {
        var a: tool.Area = new tool.Area(radiusCase * 24.0, null);
        a.setRelativePos(this.owner, rx, ry);
        this.areas.push(a);
    }

    public function addFrontRect(widCase: Float, heiCase: Float, distCase: Null<Float> = 0.0, heightDistCase: Null<Float> = 0.0, symetrical: Null<Bool> = false): Void {
        var w: Float = widCase * 24.0;
        var h: Float = heiCase * 24.0;
        var dist: Float = cast(distCase, Float) * 24.0;
        var heightDist: Float = cast(heightDistCase, Float) * 24.0;
        var a: tool.Area = new tool.Area(w, h);
        a.setRelativePos(this.owner, w * 0.5 + dist, heightDist);
        this.areas.push(a);
        if (cast(symetrical, Bool)) {
            a = new tool.Area(w, h);
            a.setRelativePos(this.owner, -w * 0.5 - dist, heightDist);
            this.areas.push(a);
        }
    }

    public function addAboveRect(widCase: Float, heiCase: Float, distCase: Null<Float> = 0.0, symetrical: Null<Bool> = false): Void {
        var w: Float = widCase * 24.0;
        var h: Float = heiCase * 24.0;
        var dist: Float = cast(distCase, Float) * 24.0;
        var a: tool.Area = new tool.Area(w, h);
        a.setRelativePos(this.owner, 0.0, -h * 0.5 + dist);
        this.areas.push(a);
        if (cast(symetrical, Bool)) {
            a = new tool.Area(w, h);
            a.setRelativePos(this.owner, 0.0, h * 0.5 - dist);
            this.areas.push(a);
        }
    }

    public function addBelowRect(widCase: Float, heiCase: Float, distCaseX: Null<Float> = 0.0, distCaseY: Null<Float> = 0.0, symetrical: Null<Bool> = false): Void {
        var w: Float = widCase * 24.0;
        var h: Float = heiCase * 24.0;
        var distY: Float = cast(distCaseY, Float) * 24.0;
        var distX: Float = cast(distCaseX, Float) * 24.0;
        var a: tool.Area = new tool.Area(w, h);
        a.setRelativePos(this.owner, distX, h * 0.5 + distY);
        this.areas.push(a);
        if (cast(symetrical, Bool)) {
            a = new tool.Area(w, h);
            a.setRelativePos(this.owner, distX, -h * 0.5 - distY);
            this.areas.push(a);
        }
    }

    public function removeAllAreas(): Void {
        this.areas = ([] : Array<tool.Area>);
    }

    public function getArea(index: Int): tool.Area {
        return this.areas[index];
    }

    public function getTouchingAreaFor(e: Entity): tool.Area {
        var var75: Bool;
        var var15: Bool;
        var var13: LevelMap;
        var eCx: Int;
        var eCy: Int;
        var var109: Bool;
        var var116: Int;
        var var127: Int;
        var var136: Int;
        var var147: Int;
        var var148: Int;
        var var31: Int;
        var var32: Int;
        var var33: Int;
        var var150: LevelMap;
        var var18: LevelMap;
        var var39: Bool;
        var var236: LevelMap;
        var var238: Int;
        var var241: Int;
        var var42: Bool;
        var var43: SpotFlags;
        var var246: Int;
        var var252: LevelMap;
        var var37: LevelMap;
        var var45: Bool;
        var var343: LevelMap;
        var var345: Int;
        var var348: Int;
        var var46: Bool;
        var var353: SpotFlags;
        var var357: Int;
        var var362: Bool;
        var var365: Int;
        var var366: Int;
        var var368: Int;
        var var370: Int;
        var var371: Bool;
        var var372: Int;
        var var373: Int;
        var var374: Int;
        var var375: Int;
        var var377: Int;
        var var381: Int;
        var var50: Int;
        var var51: Int;
        var var382: Bool;
        var var53: Int;
        var var385: LevelMap;
        var wid2: Int;
        var var404: Bool;
        var wid3: Int;
        var var418: LevelMap;
        var var424: Array<Int>;
        var var425: Int;
        var var427: Int;
        var var429: Int;
        var var59: Bool;
        var var472: LevelMap;
        var var474: Int;
        var wid4: Int;
        var var477: Int;
        var var61: Bool;
        var fastSpots2: Array<SpotFlags>;
        var var482: SpotFlags;
        var var486: Int;
        var var492: Int;
        var var498: Int;
        var var501: LevelMap;
        var wid5: Int;
        var var523: Bool;
        var wid6: Int;
        var var537: LevelMap;
        var var543: Array<Int>;
        var var544: Int;
        var var546: Int;
        var var548: Int;
        var var592: Bool;
        var var594: LevelMap;
        var var596: Int;
        var wid7: Int;
        var var599: Int;
        var var602: Bool;
        var fastSpots3: Array<SpotFlags>;
        var var605: SpotFlags;
        var var609: Int;
        var var615: Int;
        var var619: Int;
        var var620: Int;
        var var621: Int;
        var var622: Int;
        var var62: ((Int, Int) -> Bool);
        var var626: Int;
        var var627: Int;
        var var629: Int;
        var var631: Int;
        var var632: Bool;
        var var633: Int;
        var var634: Int;
        var var635: Int;
        var var636: Int;
        var var640: Int;
        var var644: Int;
        var var645: Int;
        var var646: Int;
        var var647: Bool;
        var var650: Int;
        var var652: Bool;
        var var654: Int;
        var var660: Int;
        var var662: Bool;
        var var664: Int;
        var var669: Bool;
        var var686: Float;
        var aRelativeTo: Entity;
        var cx2: Int;
        var cx3: Float;
        var xr2: Float;
        var var693: Float;
        var aRelativeTo2: Entity;
        var eCx2: Int;
        var eCx3: Float;
        var eXr: Float;
        var var704: Float;
        var eRadius: Float;
        var var706: Float;
        var aWidPx: Float;
        var var718: Float;
        var aRelativeTo3: Entity;
        var cx4: Int;
        var cx5: Float;
        var xr3: Float;
        var var725: Float;
        var aRelativeTo4: Entity;
        var eCx4: Int;
        var eCx5: Float;
        var eXr2: Float;
        var var736: Float;
        var eRadius2: Float;
        var var738: Float;
        var aWidPx2: Float;
        var var749: Bool;
        var var751: Float;
        var aRelativeTo5: Entity;
        var aRelativeTo6: Entity;
        var cy2: Int;
        var cy3: Float;
        var yr2: Float;
        var var766: Float;
        var aRelativeTo7: Entity;
        var aRelativeTo8: Entity;
        var cy4: Int;
        var cy5: Float;
        var yr3: Float;
        var var779: Float;
        var hei2: Float;
        var eCy2: Int;
        var eCy3: Float;
        var eYr: Float;
        var var790: Float;
        var eHei: Float;
        var var794: Float;
        var eHei2: Float;
        var var798: Float;
        var aWidPx3: Float;
        var var809: Bool;
        var var811: Float;
        var aRelativeTo9: Entity;
        var aRelativeTo10: Entity;
        var cy6: Int;
        var cy7: Float;
        var yr4: Float;
        var var827: Float;
        var aRelativeTo11: Entity;
        var aRelativeTo12: Entity;
        var cy8: Int;
        var cy9: Float;
        var yr5: Float;
        var var840: Float;
        var hei3: Float;
        var eCy4: Int;
        var eCy5: Float;
        var eYr2: Float;
        var var851: Float;
        var eHei3: Float;
        var var855: Float;
        var eHei4: Float;
        var var859: Float;
        var aWidPx4: Float;
        var var682: Bool;
        var var873: Float;
        var aRelativeTo13: Entity;
        var cx6: Int;
        var cx7: Float;
        var xr4: Float;
        var var880: Float;
        var aRelativeTo14: Entity;
        var eCx6: Int;
        var eCx7: Float;
        var eXr3: Float;
        var var891: Float;
        var eRadius3: Float;
        var var893: Float;
        var aWidPx5: Float;
        var var899: Float;
        var aRelativeTo15: Entity;
        var cx8: Int;
        var cx9: Float;
        var xr5: Float;
        var var906: Float;
        var aRelativeTo16: Entity;
        var eCx8: Int;
        var eCx9: Float;
        var eXr4: Float;
        var var917: Float;
        var eRadius4: Float;
        var var919: Float;
        var aWidPx6: Float;
        var var924: Bool;
        var var926: Float;
        var aRelativeTo17: Entity;
        var aRelativeTo18: Entity;
        var cy10: Int;
        var cy11: Float;
        var yr6: Float;
        var var942: Float;
        var aRelativeTo19: Entity;
        var aRelativeTo20: Entity;
        var cy12: Int;
        var cy13: Float;
        var yr7: Float;
        var var955: Float;
        var hei4: Float;
        var eCy6: Int;
        var eCy7: Float;
        var eYr3: Float;
        var var966: Float;
        var eHei5: Float;
        var var970: Float;
        var eHei6: Float;
        var var974: Float;
        var aHeiPx: Float;
        var var979: Bool;
        var var981: Float;
        var aRelativeTo21: Entity;
        var aRelativeTo22: Entity;
        var cy14: Int;
        var cy15: Float;
        var yr8: Float;
        var var997: Float;
        var aRelativeTo23: Entity;
        var aRelativeTo24: Entity;
        var cy16: Int;
        var cy17: Float;
        var yr9: Float;
        var var1010: Float;
        var hei5: Float;
        var eCy8: Int;
        var eCy9: Float;
        var eYr4: Float;
        var var1021: Float;
        var eHei7: Float;
        var var1025: Float;
        var eHei8: Float;
        var var1029: Float;
        var aHeiPx2: Float;
        var var1039: Float;
        var aRelativeTo25: Entity;
        var cx10: Int;
        var cx11: Float;
        var xr6: Float;
        var var1044: Float;
        var aRelativeTo26: Entity;
        var var1055: Float;
        var aRelativeTo27: Entity;
        var aRelativeTo28: Entity;
        var cy18: Int;
        var cy19: Float;
        var yr10: Float;
        var var1069: Float;
        var aRelativeTo29: Entity;
        var aRelativeTo30: Entity;
        var cy20: Int;
        var cy21: Float;
        var yr11: Float;
        var var1083: Float;
        var hei6: Float;
        var eCx10: Int;
        var eCx11: Float;
        var eXr5: Float;
        var var1097: Float;
        var eCy10: Int;
        var eCy11: Float;
        var eYr5: Float;
        var var1103: Float;
        var eHei9: Float;
        var var1107: Float;
        var aWidPx7: Float;
        var var1120: Float;
        var eRadius5: Float;
        var var1122: Float;
        var aWidPx8: Float;
        var var1124: Float;
        var eRadius6: Float;
        var var1135: Float;
        var aRelativeTo31: Entity;
        var cx12: Int;
        var cx13: Float;
        var xr7: Float;
        var var1140: Float;
        var aRelativeTo32: Entity;
        var eCx12: Int;
        var eCx13: Float;
        var eXr6: Float;
        var var1154: Float;
        var aWidPx9: Float;
        var var1158: Float;
        var eRadius7: Float;
        var var1165: Float;
        var aRelativeTo33: Entity;
        var cx14: Int;
        var cx15: Float;
        var xr8: Float;
        var var1170: Float;
        var aRelativeTo34: Entity;
        var eCx14: Int;
        var eCx15: Float;
        var eXr7: Float;
        var var1182: Float;
        var aWidPx10: Float;
        var var1188: Float;
        var eRadius8: Float;
        var var1193: Bool;
        var var1196: Float;
        var aRelativeTo35: Entity;
        var aRelativeTo36: Entity;
        var cy22: Int;
        var cy23: Float;
        var yr12: Float;
        var var1210: Float;
        var aRelativeTo37: Entity;
        var aRelativeTo38: Entity;
        var cy24: Int;
        var cy25: Float;
        var yr13: Float;
        var var1224: Float;
        var hei7: Float;
        var eCy12: Int;
        var eCy13: Float;
        var eYr6: Float;
        var var1238: Float;
        var eHei10: Float;
        var var1242: Float;
        var aHeiPx3: Float;
        var var1246: Float;
        var eRadius9: Float;
        var var1251: Bool;
        var var1254: Float;
        var aRelativeTo39: Entity;
        var aRelativeTo40: Entity;
        var cy26: Int;
        var cy27: Float;
        var yr14: Float;
        var var1268: Float;
        var aRelativeTo41: Entity;
        var aRelativeTo42: Entity;
        var cy28: Int;
        var cy29: Float;
        var yr15: Float;
        var var1282: Float;
        var hei8: Float;
        var eCy14: Int;
        var eCy15: Float;
        var eYr7: Float;
        var var1296: Float;
        var eHei11: Float;
        var var1300: Float;
        var aHeiPx4: Float;
        var var1304: Float;
        var eRadius10: Float;
        var eAffects: Array<Dynamic>;
        var owner5: Entity;
        var owner6: Entity;
        var owner2: en.Mob;
        var mobById: haxe.ds.StringMap<Dynamic>;
        var type2: String;
        var var1325: { var active: Bool; @:optional var blueprints: Array<Dynamic>; var canBeElite: Bool; @:optional var colorSwaps: Array<Dynamic>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<Dynamic>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<Dynamic>; @:optional var name: String; @:optional var newSkill: Array<Dynamic>; @:optional var particles: Array<Dynamic>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<Dynamic>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; };
        var var1332: Bool;
        if (this.owner != null) {
            var owner3: Entity = this.owner;
            var75 = !(owner3.life > 0 && !owner3.destroyed);
        } else {
            var75 = true;
        }
        if (var75 || e == null || e.life <= 0 || e.destroyed) {
            return null;
        }
        if (!this.canTriggerThroughWall) {
            var owner4: Entity = this.owner;
            if (!Std.is(e, en.inter.Door) && !Std.is(e, en.active.EtheralDoorSocle)) {
                var15 = false;
            } else {
                if (owner4._level == null) {
                    var13 = null;
                } else {
                    var13 = owner4._level.map;
                }
                eCx = e.cx;
                eCy = e.cy;
                var15 = eCx < 0 || eCx >= var13.wid || eCy < 0 || eCy >= var13.hei || var13.collisions[eCx + eCy * var13.wid] & 1 != 0;
            }
            if (var15) {
                var109 = owner4.sightCheckCase(e.cx - 1, e.cy, false, null) || owner4.sightCheckCase(e.cx + 1, e.cy, false, null);
            } else {
                var116 = Std.int((owner4.cx + owner4.xr) * 24.0 / 24.0);
                var127 = Std.int(((owner4.cy + owner4.yr) * 24.0 - owner4.hei * 0.5) / 24.0);
                var136 = Std.int((e.cx + e.xr) * 24.0 / 24.0);
                var147 = Std.int(((e.cy + e.yr) * 24.0 - e.hei * 0.5) / 24.0);
                if (null != null) {
                    var148 = var116;
                    var31 = var127;
                    var32 = var136;
                    var33 = var147;
                    if (owner4._level == null) {
                        var150 = null;
                    } else {
                        var150 = owner4._level.map;
                    }
                    if (var116 >= 0 && var116 < var150.wid && var127 >= 0 && var127 < var150.hei) {
                        if (var116 < 0 || var116 >= var150.wid || var127 < 0 || var127 >= var150.hei || var150.collisions[var116 + var127 * var150.wid] & 1 != 0 && var150.collisions[var116 + var127 * var150.wid] & 4 == 0) {
                            if (false) {
                                if (owner4._level == null) {
                                    var18 = null;
                                } else {
                                    var18 = owner4._level.map;
                                }
                                if (var116 >= 0 && var116 < var18.wid && var127 >= 0 && var127 < var18.hei) {
                                    if (var18.collisions[var116 + var127 * var18.wid] & 8 != 0) {
                                        if (var116 < 0 || var116 >= var18.wid || var127 + 1 < 0 || var127 + 1 >= var18.hei || var18.collisions[var116 + (var127 + 1) * var18.wid] & 1 != 0) {
                                            var39 = var116 >= 0 && var116 < var18.wid && var127 - 1 >= 0 && var127 - 1 < var18.hei && var18.collisions[var116 + (var127 - 1) * var18.wid] & 512 != 0;
                                        } else {
                                            var39 = true;
                                        }
                                    } else {
                                        var39 = false;
                                    }
                                } else {
                                    var39 = false;
                                }
                            } else {
                                var39 = false;
                            }
                        } else {
                            var39 = true;
                        }
                    } else {
                        if (false) {
                            if (owner4._level == null) {
                                var18 = null;
                            } else {
                                var18 = owner4._level.map;
                            }
                            if (var116 >= 0 && var116 < var18.wid && var127 >= 0 && var127 < var18.hei) {
                                if (var18.collisions[var116 + var127 * var18.wid] & 8 != 0) {
                                    if (var116 < 0 || var116 >= var18.wid || var127 + 1 < 0 || var127 + 1 >= var18.hei || var18.collisions[var116 + (var127 + 1) * var18.wid] & 1 != 0) {
                                        var39 = var116 >= 0 && var116 < var18.wid && var127 - 1 >= 0 && var127 - 1 < var18.hei && var18.collisions[var116 + (var127 - 1) * var18.wid] & 512 != 0;
                                    } else {
                                        var39 = true;
                                    }
                                } else {
                                    var39 = false;
                                }
                            } else {
                                var39 = false;
                            }
                        } else {
                            var39 = false;
                        }
                    }
                    if (!var39) {
                        if (owner4._level == null) {
                            var236 = null;
                        } else {
                            var236 = owner4._level.map;
                        }
                        var238 = cast(null, Int);
                        var241 = var116 + var127 * var236.wid;
                        if (var241 >= var236.fastSpots.length) {
                            var42 = false;
                        } else {
                            var43 = var236.fastSpots[var241];
                            if (var43 != null) {
                                if (var238 > 31) {
                                    var246 = var43.high;
                                } else {
                                    var246 = var43.low;
                                }
                                var42 = var246 & 1 << var238 != 0;
                            } else {
                                var42 = false;
                            }
                        }
                    } else {
                        var42 = true;
                    }
                    if (var42) {
                        if (owner4._level == null) {
                            var252 = null;
                        } else {
                            var252 = owner4._level.map;
                        }
                        if (var136 >= 0 && var136 < var252.wid && var147 >= 0 && var147 < var252.hei) {
                            if (var136 < 0 || var136 >= var252.wid || var147 < 0 || var147 >= var252.hei || var252.collisions[var136 + var147 * var252.wid] & 1 != 0 && var252.collisions[var136 + var147 * var252.wid] & 4 == 0) {
                                if (false) {
                                    if (owner4._level == null) {
                                        var37 = null;
                                    } else {
                                        var37 = owner4._level.map;
                                    }
                                    if (var136 >= 0 && var136 < var37.wid && var147 >= 0 && var147 < var37.hei) {
                                        if (var37.collisions[var136 + var147 * var37.wid] & 8 != 0) {
                                            if (var136 < 0 || var136 >= var37.wid || var147 + 1 < 0 || var147 + 1 >= var37.hei || var37.collisions[var136 + (var147 + 1) * var37.wid] & 1 != 0) {
                                                var45 = var136 >= 0 && var136 < var37.wid && var147 - 1 >= 0 && var147 - 1 < var37.hei && var37.collisions[var136 + (var147 - 1) * var37.wid] & 512 != 0;
                                            } else {
                                                var45 = true;
                                            }
                                        } else {
                                            var45 = false;
                                        }
                                    } else {
                                        var45 = false;
                                    }
                                } else {
                                    var45 = false;
                                }
                            } else {
                                var45 = true;
                            }
                        } else {
                            if (false) {
                                if (owner4._level == null) {
                                    var37 = null;
                                } else {
                                    var37 = owner4._level.map;
                                }
                                if (var136 >= 0 && var136 < var37.wid && var147 >= 0 && var147 < var37.hei) {
                                    if (var37.collisions[var136 + var147 * var37.wid] & 8 != 0) {
                                        if (var136 < 0 || var136 >= var37.wid || var147 + 1 < 0 || var147 + 1 >= var37.hei || var37.collisions[var136 + (var147 + 1) * var37.wid] & 1 != 0) {
                                            var45 = var136 >= 0 && var136 < var37.wid && var147 - 1 >= 0 && var147 - 1 < var37.hei && var37.collisions[var136 + (var147 - 1) * var37.wid] & 512 != 0;
                                        } else {
                                            var45 = true;
                                        }
                                    } else {
                                        var45 = false;
                                    }
                                } else {
                                    var45 = false;
                                }
                            } else {
                                var45 = false;
                            }
                        }
                        if (!var45) {
                            if (owner4._level == null) {
                                var343 = null;
                            } else {
                                var343 = owner4._level.map;
                            }
                            var345 = cast(null, Int);
                            var348 = var136 + var147 * var343.wid;
                            if (var348 >= var343.fastSpots.length) {
                                var46 = false;
                            } else {
                                var353 = var343.fastSpots[var348];
                                if (var353 != null) {
                                    if (var345 > 31) {
                                        var357 = var353.high;
                                    } else {
                                        var357 = var353.low;
                                    }
                                    var46 = var357 & 1 << var345 != 0;
                                } else {
                                    var46 = false;
                                }
                            }
                        } else {
                            var46 = true;
                        }
                        var362 = !var46;
                    } else {
                        var362 = true;
                    }
                    if (var362) {
                        var109 = false;
                    } else {
                        var365 = var147 - var127;
                        var366 = var136 - var116;
                        var368 = (var365 < 0 ? -var365 : var365);
                        var370 = (var366 < 0 ? -var366 : var366);
                        var371 = var368 > var370;
                        if (var368 > var370) {
                            var148 = var127;
                            var31 = var116;
                            var32 = var147;
                            var33 = var136;
                        }
                        if (var32 < var148) {
                            var372 = var148;
                            var148 = var32;
                            var32 = var372;
                            var373 = var31;
                            var31 = var33;
                            var33 = var373;
                        }
                        var374 = var32 - var148;
                        var375 = var33 - var31;
                        var377 = Math.floor((var33 - var31 < 0 ? -var375 : var375));
                        var381 = Math.floor(var374 / 2.0);
                        var50 = var31;
                        var51 = (var31 < var33 ? 1 : -1);
                        var382 = true;
                        if (var371) {
                            var53 = var32 + 1;
                            for (var383 in var148...var53) {
                                if (owner4._level == null) {
                                    var385 = null;
                                } else {
                                    var385 = owner4._level.map;
                                }
                                if (var50 >= 0 && var50 < var385.wid && var383 >= 0 && var383 < var385.hei) {
                                    if (var50 >= 0 && var50 < var385.wid && var383 >= 0 && var383 < var385.hei) {
                                        wid2 = var385.wid;
                                        var404 = var385.collisions[var50 + var383 * var385.wid] & 1 != 0;
                                    } else {
                                        var404 = true;
                                    }
                                    if (var404) {
                                        wid3 = var385.wid;
                                        if (var385.collisions[var50 + var383 * var385.wid] & 4 == 0) {
                                            if (false) {
                                                if (owner4._level == null) {
                                                    var418 = null;
                                                } else {
                                                    var418 = owner4._level.map;
                                                }
                                                if (var50 >= 0 && var50 < var418.wid && var383 >= 0 && var383 < var418.hei) {
                                                    var424 = var418.collisions;
                                                    var425 = var418.wid;
                                                    var427 = var50 + var383 * var425;
                                                    var429 = var424[var427];
                                                    if (var429 & 8 != 0) {
                                                        if (var50 < 0 || var50 >= var418.wid || var383 + 1 < 0 || var383 + 1 >= var418.hei || var418.collisions[var50 + (var383 + 1) * var418.wid] & 1 != 0) {
                                                            var59 = var50 >= 0 && var50 < var418.wid && var383 - 1 >= 0 && var383 - 1 < var418.hei && var418.collisions[var50 + (var383 - 1) * var418.wid] & 512 != 0;
                                                        } else {
                                                            var59 = true;
                                                        }
                                                    } else {
                                                        var59 = false;
                                                    }
                                                } else {
                                                    var59 = false;
                                                }
                                            } else {
                                                var59 = false;
                                            }
                                        } else {
                                            var59 = true;
                                        }
                                    } else {
                                        var59 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (owner4._level == null) {
                                            var418 = null;
                                        } else {
                                            var418 = owner4._level.map;
                                        }
                                        if (var50 >= 0 && var50 < var418.wid && var383 >= 0 && var383 < var418.hei) {
                                            var424 = var418.collisions;
                                            var425 = var418.wid;
                                            var427 = var50 + var383 * var425;
                                            var429 = var424[var427];
                                            if (var429 & 8 != 0) {
                                                if (var50 < 0 || var50 >= var418.wid || var383 + 1 < 0 || var383 + 1 >= var418.hei || var418.collisions[var50 + (var383 + 1) * var418.wid] & 1 != 0) {
                                                    var59 = var50 >= 0 && var50 < var418.wid && var383 - 1 >= 0 && var383 - 1 < var418.hei && var418.collisions[var50 + (var383 - 1) * var418.wid] & 512 != 0;
                                                } else {
                                                    var59 = true;
                                                }
                                            } else {
                                                var59 = false;
                                            }
                                        } else {
                                            var59 = false;
                                        }
                                    } else {
                                        var59 = false;
                                    }
                                }
                                if (!var59) {
                                    if (owner4._level == null) {
                                        var472 = null;
                                    } else {
                                        var472 = owner4._level.map;
                                    }
                                    var474 = cast(null, Int);
                                    wid4 = var472.wid;
                                    var477 = var50 + var383 * var472.wid;
                                    if (var477 >= var472.fastSpots.length) {
                                        var61 = false;
                                    } else {
                                        fastSpots2 = cast var472.fastSpots;
                                        var482 = var472.fastSpots[var477];
                                        if (var482 != null) {
                                            if (var474 > 31) {
                                                var486 = var482.high;
                                            } else {
                                                var486 = var482.low;
                                            }
                                            var61 = var486 & 1 << var474 != 0;
                                        } else {
                                            var61 = false;
                                        }
                                    }
                                } else {
                                    var61 = true;
                                }
                                if (!var61) {
                                    var382 = false;
                                    break;
                                }
                                var492 = var381 - var377;
                                var381 = var492;
                                if (var492 < 0) {
                                    var50 += var51;
                                    var381 += var374;
                                }
                            }
                        } else {
                            var498 = var32 + 1;
                            for (var499 in var148...var498) {
                                if (owner4._level == null) {
                                    var501 = null;
                                } else {
                                    var501 = owner4._level.map;
                                }
                                if (var499 >= 0 && var499 < var501.wid && var50 >= 0 && var50 < var501.hei) {
                                    if (var499 >= 0 && var499 < var501.wid && var50 >= 0 && var50 < var501.hei) {
                                        wid5 = var501.wid;
                                        var523 = var501.collisions[var499 + var50 * var501.wid] & 1 != 0;
                                    } else {
                                        var523 = true;
                                    }
                                    if (var523) {
                                        wid6 = var501.wid;
                                        if (var501.collisions[var499 + var50 * var501.wid] & 4 == 0) {
                                            if (false) {
                                                if (owner4._level == null) {
                                                    var537 = null;
                                                } else {
                                                    var537 = owner4._level.map;
                                                }
                                                if (var499 >= 0 && var499 < var537.wid && var50 >= 0 && var50 < var537.hei) {
                                                    var543 = var537.collisions;
                                                    var544 = var537.wid;
                                                    var546 = var499 + var50 * var544;
                                                    var548 = var543[var546];
                                                    if (var548 & 8 != 0) {
                                                        if (var499 < 0 || var499 >= var537.wid || var50 + 1 < 0 || var50 + 1 >= var537.hei || var537.collisions[var499 + (var50 + 1) * var537.wid] & 1 != 0) {
                                                            var592 = var499 >= 0 && var499 < var537.wid && var50 - 1 >= 0 && var50 - 1 < var537.hei && var537.collisions[var499 + (var50 - 1) * var537.wid] & 512 != 0;
                                                        } else {
                                                            var592 = true;
                                                        }
                                                    } else {
                                                        var592 = false;
                                                    }
                                                } else {
                                                    var592 = false;
                                                }
                                            } else {
                                                var592 = false;
                                            }
                                        } else {
                                            var592 = true;
                                        }
                                    } else {
                                        var592 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (owner4._level == null) {
                                            var537 = null;
                                        } else {
                                            var537 = owner4._level.map;
                                        }
                                        if (var499 >= 0 && var499 < var537.wid && var50 >= 0 && var50 < var537.hei) {
                                            var543 = var537.collisions;
                                            var544 = var537.wid;
                                            var546 = var499 + var50 * var544;
                                            var548 = var543[var546];
                                            if (var548 & 8 != 0) {
                                                if (var499 < 0 || var499 >= var537.wid || var50 + 1 < 0 || var50 + 1 >= var537.hei || var537.collisions[var499 + (var50 + 1) * var537.wid] & 1 != 0) {
                                                    var592 = var499 >= 0 && var499 < var537.wid && var50 - 1 >= 0 && var50 - 1 < var537.hei && var537.collisions[var499 + (var50 - 1) * var537.wid] & 512 != 0;
                                                } else {
                                                    var592 = true;
                                                }
                                            } else {
                                                var592 = false;
                                            }
                                        } else {
                                            var592 = false;
                                        }
                                    } else {
                                        var592 = false;
                                    }
                                }
                                if (!var592) {
                                    if (owner4._level == null) {
                                        var594 = null;
                                    } else {
                                        var594 = owner4._level.map;
                                    }
                                    var596 = cast(null, Int);
                                    wid7 = var594.wid;
                                    var599 = var499 + var50 * var594.wid;
                                    if (var599 >= var594.fastSpots.length) {
                                        var602 = false;
                                    } else {
                                        fastSpots3 = cast var594.fastSpots;
                                        var605 = var594.fastSpots[var599];
                                        if (var605 != null) {
                                            if (var596 > 31) {
                                                var609 = var605.high;
                                            } else {
                                                var609 = var605.low;
                                            }
                                            var602 = var609 & 1 << var596 != 0;
                                        } else {
                                            var602 = false;
                                        }
                                    }
                                } else {
                                    var602 = true;
                                }
                                if (!var602) {
                                    var382 = false;
                                    break;
                                }
                                var615 = var381 - var377;
                                var381 = var615;
                                if (var615 < 0) {
                                    var50 += var51;
                                    var381 += var374;
                                }
                            }
                        }
                        var109 = var382;
                    }
                } else {
                    var619 = var116;
                    var620 = var127;
                    var621 = var136;
                    var622 = var147;
                    if (false) {
                        var62 = owner4.isPositionEmptyWithoutOneWay;
                    } else {
                        var62 = owner4.isPositionEmpty;
                    }
                    if (var62(var116, var127) && var62(var136, var147)) {
                        var626 = var147 - var127;
                        var627 = var136 - var116;
                        var629 = (var626 < 0 ? -var626 : var626);
                        var631 = (var627 < 0 ? -var627 : var627);
                        var632 = var629 > var631;
                        if (var629 > var631) {
                            var619 = var127;
                            var620 = var116;
                            var621 = var147;
                            var622 = var136;
                        }
                        if (var621 < var619) {
                            var633 = var619;
                            var619 = var621;
                            var621 = var633;
                            var634 = var620;
                            var620 = var622;
                            var622 = var634;
                        }
                        var635 = var621 - var619;
                        var636 = var622 - var620;
                        var640 = Math.floor((var622 - var620 < 0 ? -var636 : var636));
                        var644 = Math.floor(var635 / 2.0);
                        var645 = var620;
                        var646 = (var620 < var622 ? 1 : -1);
                        var647 = true;
                        if (var632) {
                            var650 = var621 + 1;
                            for (var651 in var619...var650) {
                                var652 = var62(var645, var651);
                                if (!var652) {
                                    var647 = false;
                                    break;
                                }
                                var654 = var644 - var640;
                                var644 = var654;
                                if (var654 < 0) {
                                    var645 += var646;
                                    var644 += var635;
                                }
                            }
                        } else {
                            var660 = var621 + 1;
                            for (var661 in var619...var660) {
                                var662 = var62(var661, var645);
                                if (!var662) {
                                    var647 = false;
                                    break;
                                }
                                var664 = var644 - var640;
                                var644 = var664;
                                if (var664 < 0) {
                                    var645 += var646;
                                    var644 += var635;
                                }
                            }
                        }
                        var109 = var647;
                    } else {
                        var109 = false;
                    }
                }
            }
            var669 = !var109;
        } else {
            var669 = false;
        }
        if (var669) {
            return null;
        }
        for (a in this.areas) {
            if (e.life > 0 && !e.destroyed) {
                if (e.useRectHitbox) {
                    if (a.isCircle) {
                        if (a.relativeTo == null) {
                            var686 = a.x;
                        } else {
                            aRelativeTo = a.relativeTo;
                            cx2 = aRelativeTo.cx;
                            cx3 = aRelativeTo.cx;
                            xr2 = aRelativeTo.xr;
                            var693 = (cx3 + aRelativeTo.xr) * 24.0;
                            aRelativeTo2 = a.relativeTo;
                            var686 = var693 + a.x * a.relativeTo.dir;
                        }
                        eCx2 = e.cx;
                        eCx3 = e.cx;
                        eXr = e.xr;
                        var704 = (eCx3 + e.xr) * 24.0;
                        eRadius = e.radius;
                        var706 = var704 - e.radius;
                        aWidPx = a.widPx;
                        if (var686 >= var706 - a.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                            if (a.relativeTo == null) {
                                var718 = a.x;
                            } else {
                                aRelativeTo3 = a.relativeTo;
                                cx4 = aRelativeTo3.cx;
                                cx5 = aRelativeTo3.cx;
                                xr3 = aRelativeTo3.xr;
                                var725 = (cx5 + aRelativeTo3.xr) * 24.0;
                                aRelativeTo4 = a.relativeTo;
                                var718 = var725 + a.x * a.relativeTo.dir;
                            }
                            eCx4 = e.cx;
                            eCx5 = e.cx;
                            eXr2 = e.xr;
                            var736 = (eCx5 + e.xr) * 24.0;
                            eRadius2 = e.radius;
                            var738 = var736 + e.radius;
                            aWidPx2 = a.widPx;
                            var749 = var718 < var738 + a.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var749 = false;
                        }
                        if (var749) {
                            if (a.relativeTo == null) {
                                var751 = a.y;
                            } else {
                                aRelativeTo5 = a.relativeTo;
                                if (a.relativeTo.affects[0].length > 0) {
                                    aRelativeTo6 = a.relativeTo;
                                    cy2 = aRelativeTo6.cy;
                                    cy3 = aRelativeTo6.cy;
                                    yr2 = aRelativeTo6.yr;
                                    var766 = (cy3 + aRelativeTo6.yr) * 24.0;
                                    aRelativeTo7 = a.relativeTo;
                                    var751 = var766 - a.relativeTo.hei * 0.5 + a.y;
                                } else {
                                    aRelativeTo8 = a.relativeTo;
                                    cy4 = aRelativeTo8.cy;
                                    cy5 = aRelativeTo8.cy;
                                    yr3 = aRelativeTo8.yr;
                                    var779 = (cy5 + aRelativeTo8.yr) * 24.0;
                                    hei2 = aRelativeTo8.hei;
                                    var751 = var779 - aRelativeTo8.hei * 0.5 + a.y;
                                }
                            }
                            eCy2 = e.cy;
                            eCy3 = e.cy;
                            eYr = e.yr;
                            var790 = (eCy3 + e.yr) * 24.0;
                            eHei = e.hei;
                            var794 = var790 - e.hei * 0.5;
                            eHei2 = e.hei;
                            var798 = var794 - e.hei * 0.5;
                            aWidPx3 = a.widPx;
                            var809 = var751 >= var798 - a.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var809 = false;
                        }
                        if (var809) {
                            if (a.relativeTo == null) {
                                var811 = a.y;
                            } else {
                                aRelativeTo9 = a.relativeTo;
                                if (a.relativeTo.affects[0].length > 0) {
                                    aRelativeTo10 = a.relativeTo;
                                    cy6 = aRelativeTo10.cy;
                                    cy7 = aRelativeTo10.cy;
                                    yr4 = aRelativeTo10.yr;
                                    var827 = (cy7 + aRelativeTo10.yr) * 24.0;
                                    aRelativeTo11 = a.relativeTo;
                                    var811 = var827 - a.relativeTo.hei * 0.5 + a.y;
                                } else {
                                    aRelativeTo12 = a.relativeTo;
                                    cy8 = aRelativeTo12.cy;
                                    cy9 = aRelativeTo12.cy;
                                    yr5 = aRelativeTo12.yr;
                                    var840 = (cy9 + aRelativeTo12.yr) * 24.0;
                                    hei3 = aRelativeTo12.hei;
                                    var811 = var840 - aRelativeTo12.hei * 0.5 + a.y;
                                }
                            }
                            eCy4 = e.cy;
                            eCy5 = e.cy;
                            eYr2 = e.yr;
                            var851 = (eCy5 + e.yr) * 24.0;
                            eHei3 = e.hei;
                            var855 = var851 - e.hei * 0.5;
                            eHei4 = e.hei;
                            var859 = var855 + e.hei * 0.5;
                            aWidPx4 = a.widPx;
                            var682 = var811 < var859 + a.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var682 = false;
                        }
                    } else {
                        if (a.relativeTo == null) {
                            var873 = a.x;
                        } else {
                            aRelativeTo13 = a.relativeTo;
                            cx6 = aRelativeTo13.cx;
                            cx7 = aRelativeTo13.cx;
                            xr4 = aRelativeTo13.xr;
                            var880 = (cx7 + aRelativeTo13.xr) * 24.0;
                            aRelativeTo14 = a.relativeTo;
                            var873 = var880 + a.x * a.relativeTo.dir;
                        }
                        eCx6 = e.cx;
                        eCx7 = e.cx;
                        eXr3 = e.xr;
                        var891 = (eCx7 + e.xr) * 24.0;
                        eRadius3 = e.radius;
                        var893 = var891 - e.radius;
                        aWidPx5 = a.widPx;
                        if (var873 >= var893 - a.widPx * 0.5) {
                            if (a.relativeTo == null) {
                                var899 = a.x;
                            } else {
                                aRelativeTo15 = a.relativeTo;
                                cx8 = aRelativeTo15.cx;
                                cx9 = aRelativeTo15.cx;
                                xr5 = aRelativeTo15.xr;
                                var906 = (cx9 + aRelativeTo15.xr) * 24.0;
                                aRelativeTo16 = a.relativeTo;
                                var899 = var906 + a.x * a.relativeTo.dir;
                            }
                            eCx8 = e.cx;
                            eCx9 = e.cx;
                            eXr4 = e.xr;
                            var917 = (eCx9 + e.xr) * 24.0;
                            eRadius4 = e.radius;
                            var919 = var917 + e.radius;
                            aWidPx6 = a.widPx;
                            var924 = var899 < var919 + a.widPx * 0.5;
                        } else {
                            var924 = false;
                        }
                        if (var924) {
                            if (a.relativeTo == null) {
                                var926 = a.y;
                            } else {
                                aRelativeTo17 = a.relativeTo;
                                if (a.relativeTo.affects[0].length > 0) {
                                    aRelativeTo18 = a.relativeTo;
                                    cy10 = aRelativeTo18.cy;
                                    cy11 = aRelativeTo18.cy;
                                    yr6 = aRelativeTo18.yr;
                                    var942 = (cy11 + aRelativeTo18.yr) * 24.0;
                                    aRelativeTo19 = a.relativeTo;
                                    var926 = var942 - a.relativeTo.hei * 0.5 + a.y;
                                } else {
                                    aRelativeTo20 = a.relativeTo;
                                    cy12 = aRelativeTo20.cy;
                                    cy13 = aRelativeTo20.cy;
                                    yr7 = aRelativeTo20.yr;
                                    var955 = (cy13 + aRelativeTo20.yr) * 24.0;
                                    hei4 = aRelativeTo20.hei;
                                    var926 = var955 - aRelativeTo20.hei * 0.5 + a.y;
                                }
                            }
                            eCy6 = e.cy;
                            eCy7 = e.cy;
                            eYr3 = e.yr;
                            var966 = (eCy7 + e.yr) * 24.0;
                            eHei5 = e.hei;
                            var970 = var966 - e.hei * 0.5;
                            eHei6 = e.hei;
                            var974 = var970 - e.hei * 0.5;
                            aHeiPx = a.heiPx;
                            var979 = var926 >= var974 - a.heiPx * 0.5;
                        } else {
                            var979 = false;
                        }
                        if (var979) {
                            if (a.relativeTo == null) {
                                var981 = a.y;
                            } else {
                                aRelativeTo21 = a.relativeTo;
                                if (a.relativeTo.affects[0].length > 0) {
                                    aRelativeTo22 = a.relativeTo;
                                    cy14 = aRelativeTo22.cy;
                                    cy15 = aRelativeTo22.cy;
                                    yr8 = aRelativeTo22.yr;
                                    var997 = (cy15 + aRelativeTo22.yr) * 24.0;
                                    aRelativeTo23 = a.relativeTo;
                                    var981 = var997 - a.relativeTo.hei * 0.5 + a.y;
                                } else {
                                    aRelativeTo24 = a.relativeTo;
                                    cy16 = aRelativeTo24.cy;
                                    cy17 = aRelativeTo24.cy;
                                    yr9 = aRelativeTo24.yr;
                                    var1010 = (cy17 + aRelativeTo24.yr) * 24.0;
                                    hei5 = aRelativeTo24.hei;
                                    var981 = var1010 - aRelativeTo24.hei * 0.5 + a.y;
                                }
                            }
                            eCy8 = e.cy;
                            eCy9 = e.cy;
                            eYr4 = e.yr;
                            var1021 = (eCy9 + e.yr) * 24.0;
                            eHei7 = e.hei;
                            var1025 = var1021 - e.hei * 0.5;
                            eHei8 = e.hei;
                            var1029 = var1025 + e.hei * 0.5;
                            aHeiPx2 = a.heiPx;
                            var682 = var981 < var1029 + a.heiPx * 0.5;
                        } else {
                            var682 = false;
                        }
                    }
                } else {
                    if (a.isCircle) {
                        if (a.relativeTo == null) {
                            var1039 = a.x;
                        } else {
                            aRelativeTo25 = a.relativeTo;
                            cx10 = aRelativeTo25.cx;
                            cx11 = aRelativeTo25.cx;
                            xr6 = aRelativeTo25.xr;
                            var1044 = cx11 + aRelativeTo25.xr;
                            aRelativeTo26 = a.relativeTo;
                            var1039 = var1044 * 24.0 + a.x * a.relativeTo.dir;
                        }
                        if (a.relativeTo == null) {
                            var1055 = a.y;
                        } else {
                            aRelativeTo27 = a.relativeTo;
                            if (a.relativeTo.affects[0].length > 0) {
                                aRelativeTo28 = a.relativeTo;
                                cy18 = aRelativeTo28.cy;
                                cy19 = aRelativeTo28.cy;
                                yr10 = aRelativeTo28.yr;
                                var1069 = cy19 + aRelativeTo28.yr;
                                aRelativeTo29 = a.relativeTo;
                                var1055 = var1069 * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                            } else {
                                aRelativeTo30 = a.relativeTo;
                                cy20 = aRelativeTo30.cy;
                                cy21 = aRelativeTo30.cy;
                                yr11 = aRelativeTo30.yr;
                                var1083 = cy21 + aRelativeTo30.yr;
                                hei6 = aRelativeTo30.hei;
                                var1055 = var1083 * 24.0 - aRelativeTo30.hei * 0.5 + a.y;
                            }
                        }
                        eCx10 = e.cx;
                        eCx11 = e.cx;
                        eXr5 = e.xr;
                        var1097 = (eCx11 + e.xr) * 24.0;
                        eCy10 = e.cy;
                        eCy11 = e.cy;
                        eYr5 = e.yr;
                        var1103 = (eCy11 + e.yr) * 24.0;
                        eHei9 = e.hei;
                        var1107 = var1103 - e.hei * 0.5;
                        aWidPx7 = a.widPx;
                        var1120 = a.widPx / 24.0 * 24.0 * 0.5;
                        eRadius5 = e.radius;
                        var1122 = var1120 + e.radius;
                        aWidPx8 = a.widPx;
                        var1124 = a.widPx / 24.0;
                        eRadius6 = e.radius;
                        var682 = (var1039 - var1097) * (var1039 - var1097) + (var1055 - var1107) * (var1055 - var1107) <= var1122 * (var1124 * 24.0 * 0.5 + e.radius);
                    } else {
                        if (a.relativeTo == null) {
                            var1135 = a.x;
                        } else {
                            aRelativeTo31 = a.relativeTo;
                            cx12 = aRelativeTo31.cx;
                            cx13 = aRelativeTo31.cx;
                            xr7 = aRelativeTo31.xr;
                            var1140 = cx13 + aRelativeTo31.xr;
                            aRelativeTo32 = a.relativeTo;
                            var1135 = var1140 * 24.0 + a.x * a.relativeTo.dir;
                        }
                        eCx12 = e.cx;
                        eCx13 = e.cx;
                        eXr6 = e.xr;
                        var1154 = (eCx13 + e.xr) * 24.0;
                        aWidPx9 = a.widPx;
                        var1158 = var1135 - a.widPx * 0.5;
                        eRadius7 = e.radius;
                        if (var1154 >= var1158 - e.radius * 0.75) {
                            if (a.relativeTo == null) {
                                var1165 = a.x;
                            } else {
                                aRelativeTo33 = a.relativeTo;
                                cx14 = aRelativeTo33.cx;
                                cx15 = aRelativeTo33.cx;
                                xr8 = aRelativeTo33.xr;
                                var1170 = cx15 + aRelativeTo33.xr;
                                aRelativeTo34 = a.relativeTo;
                                var1165 = var1170 * 24.0 + a.x * a.relativeTo.dir;
                            }
                            eCx14 = e.cx;
                            eCx15 = e.cx;
                            eXr7 = e.xr;
                            var1182 = eCx15 + e.xr;
                            aWidPx10 = a.widPx;
                            var1188 = var1165 + a.widPx * 0.5;
                            eRadius8 = e.radius;
                            var1193 = var1182 * 24.0 < var1188 + e.radius * 0.75;
                        } else {
                            var1193 = false;
                        }
                        if (var1193) {
                            if (a.relativeTo == null) {
                                var1196 = a.y;
                            } else {
                                aRelativeTo35 = a.relativeTo;
                                if (a.relativeTo.affects[0].length > 0) {
                                    aRelativeTo36 = a.relativeTo;
                                    cy22 = aRelativeTo36.cy;
                                    cy23 = aRelativeTo36.cy;
                                    yr12 = aRelativeTo36.yr;
                                    var1210 = cy23 + aRelativeTo36.yr;
                                    aRelativeTo37 = a.relativeTo;
                                    var1196 = var1210 * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                } else {
                                    aRelativeTo38 = a.relativeTo;
                                    cy24 = aRelativeTo38.cy;
                                    cy25 = aRelativeTo38.cy;
                                    yr13 = aRelativeTo38.yr;
                                    var1224 = cy25 + aRelativeTo38.yr;
                                    hei7 = aRelativeTo38.hei;
                                    var1196 = var1224 * 24.0 - aRelativeTo38.hei * 0.5 + a.y;
                                }
                            }
                            eCy12 = e.cy;
                            eCy13 = e.cy;
                            eYr6 = e.yr;
                            var1238 = (eCy13 + e.yr) * 24.0;
                            eHei10 = e.hei;
                            var1242 = var1238 - e.hei * 0.5;
                            aHeiPx3 = a.heiPx;
                            var1246 = var1196 - a.heiPx * 0.5;
                            eRadius9 = e.radius;
                            var1251 = var1242 >= var1246 - e.radius * 0.75;
                        } else {
                            var1251 = false;
                        }
                        if (var1251) {
                            if (a.relativeTo == null) {
                                var1254 = a.y;
                            } else {
                                aRelativeTo39 = a.relativeTo;
                                if (a.relativeTo.affects[0].length > 0) {
                                    aRelativeTo40 = a.relativeTo;
                                    cy26 = aRelativeTo40.cy;
                                    cy27 = aRelativeTo40.cy;
                                    yr14 = aRelativeTo40.yr;
                                    var1268 = cy27 + aRelativeTo40.yr;
                                    aRelativeTo41 = a.relativeTo;
                                    var1254 = var1268 * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                } else {
                                    aRelativeTo42 = a.relativeTo;
                                    cy28 = aRelativeTo42.cy;
                                    cy29 = aRelativeTo42.cy;
                                    yr15 = aRelativeTo42.yr;
                                    var1282 = cy29 + aRelativeTo42.yr;
                                    hei8 = aRelativeTo42.hei;
                                    var1254 = var1282 * 24.0 - aRelativeTo42.hei * 0.5 + a.y;
                                }
                            }
                            eCy14 = e.cy;
                            eCy15 = e.cy;
                            eYr7 = e.yr;
                            var1296 = (eCy15 + e.yr) * 24.0;
                            eHei11 = e.hei;
                            var1300 = var1296 - e.hei * 0.5;
                            aHeiPx4 = a.heiPx;
                            var1304 = var1254 + a.heiPx * 0.5;
                            eRadius10 = e.radius;
                            var682 = var1300 < var1304 + e.radius * 0.75;
                        } else {
                            var682 = false;
                        }
                    }
                }
            } else {
                var682 = false;
            }
            if (var682) {
                eAffects = e.affects;
                if (e.affects[48].length > 0 && !e.invisibilitySuspended()) {
                    owner5 = this.owner;
                    if (Std.is(this.owner, en.Mob)) {
                        owner6 = this.owner;
                        owner2 = (cast this.owner : en.Mob);
                        if (owner2._infos == null) {
                            mobById = Data.mob.byId;
                            type2 = owner2.type;
                            owner2._infos = mobById.get(owner2.type);
                        }
                        var1325 = owner2._infos;
                        var1332 = owner2._infos.genTags & 1 << 2 != 0;
                    } else {
                        var1332 = false;
                    }
                } else {
                    var1332 = true;
                }
            } else {
                var1332 = false;
            }
            if (var1332) {
                return a;
            }
        }
        return null;
    }

    public override function prepare(d: Null<Int>): Bool {
        this.announced = false;
        return super.prepare(d);
    }

    public function prepareOnOwnerTarget(forceArea: Null<Bool> = false, data: Null<Int>): Bool {
        var var50: Bool;
        var owner3: Entity;
        var var19: Float;
        var var76: Float;
        var var89: Float;
        var var27: Bool;
        var aTarget2: Entity;
        var var137: Float;
        var a1RelativeTo: Entity;
        var var168: Float;
        var a1RelativeTo2: Entity;
        var var38: Bool;
        var var200: Float;
        var a1RelativeTo3: Entity;
        var a1RelativeTo4: Entity;
        var var39: Bool;
        var var260: Float;
        var a1RelativeTo5: Entity;
        var a1RelativeTo6: Entity;
        var var134: Bool;
        var var322: Float;
        var a1RelativeTo7: Entity;
        var var348: Float;
        var a1RelativeTo8: Entity;
        var var373: Bool;
        var var375: Float;
        var a1RelativeTo9: Entity;
        var a1RelativeTo10: Entity;
        var var428: Bool;
        var var430: Float;
        var a1RelativeTo11: Entity;
        var a1RelativeTo12: Entity;
        var var488: Float;
        var a1RelativeTo13: Entity;
        var var504: Float;
        var a1RelativeTo14: Entity;
        var a1RelativeTo15: Entity;
        var var546: Float;
        var var556: Float;
        var var585: Float;
        var a1RelativeTo16: Entity;
        var var615: Float;
        var a1RelativeTo17: Entity;
        var var643: Bool;
        var var646: Float;
        var a1RelativeTo18: Entity;
        var a1RelativeTo19: Entity;
        var var701: Bool;
        var var704: Float;
        var a1RelativeTo20: Entity;
        var a1RelativeTo21: Entity;
        var var43: pr.Game;
        var curLevel2: pr.Level;
        var curLevelFx: Fx;
        var var45: Null<Int>;
        if ((cast this.owner : en.Mob) != null) {
            var owner2: en.Mob = (cast this.owner : en.Mob);
            var50 = !(owner2.life > 0 && !owner2.destroyed);
        } else {
            var50 = true;
        }
        if (var50 || (cast this.owner : en.Mob).aTarget == null) {
            return false;
        }
        this.onBeforePrepare();
        if (this.canCancelOtherSkills && (cast this.owner : en.Mob).hasSkillCharging()) {
            (cast this.owner : en.Mob).interruptSkills();
        }
        if (!this.allowSameSkillNearby) {
            for (e in this.owner._team.asMobs) {
                if (e != this.owner && e.type == (cast this.owner : en.Mob).type && e.life > 0) {
                    owner3 = this.owner;
                    if (e == null) {
                        var19 = 99999.0;
                    } else {
                        var76 = owner3.cx + owner3.xr - (e.cx + e.xr);
                        var89 = owner3.cy + owner3.yr - 0.020833333333333332 * owner3.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                        var19 = var76 * var76 + var89 * var89;
                    }
                    var27 = var19 <= 25.0;
                } else {
                    var27 = false;
                }
                if (var27) {
                    for (a in (cast e.oldSkills : Array<OldSkill>)) {
                        if (a.id == this.id && !(0.0 < a.chargeF)) {
                            a.coolDownF = this.getSameSkillLockDuration(a.chargeMaxF, a.coolDownMaxF);
                        }
                    }
                }
            }
        }
        var owner4: en.Mob = (cast this.owner : en.Mob);
        if (owner4.delayedVolte != null) {
            owner4.onDelayedVolteCancel();
            owner4.delayedVolte = null;
        }
        this.chargeArea = this.getTouchingAreaFor((cast this.owner : en.Mob).aTarget);
        if (this.chargeArea == null && cast(forceArea, Bool)) {
            this.chargeArea = this.areas[0];
        }
        if (ui.Console.ME.flags.exists("area")) {
            for (a1 in this.areas) {
                if (a1 != this.chargeArea) {
                    aTarget2 = (cast this.owner : en.Mob).aTarget;
                    if (aTarget2.life > 0 && !aTarget2.destroyed) {
                        if (aTarget2.useRectHitbox) {
                            if (a1.isCircle) {
                                if (a1.relativeTo == null) {
                                    var137 = a1.x;
                                } else {
                                    a1RelativeTo = a1.relativeTo;
                                    var137 = (a1RelativeTo.cx + a1RelativeTo.xr) * 24.0 + a1.x * a1.relativeTo.dir;
                                }
                                if (var137 >= (aTarget2.cx + aTarget2.xr) * 24.0 - aTarget2.radius - a1.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                    if (a1.relativeTo == null) {
                                        var168 = a1.x;
                                    } else {
                                        a1RelativeTo2 = a1.relativeTo;
                                        var168 = (a1RelativeTo2.cx + a1RelativeTo2.xr) * 24.0 + a1.x * a1.relativeTo.dir;
                                    }
                                    var38 = var168 < (aTarget2.cx + aTarget2.xr) * 24.0 + aTarget2.radius + a1.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var38 = false;
                                }
                                if (var38) {
                                    if (a1.relativeTo == null) {
                                        var200 = a1.y;
                                    } else {
                                        if (a1.relativeTo.affects[0].length > 0) {
                                            a1RelativeTo3 = a1.relativeTo;
                                            var200 = (a1RelativeTo3.cy + a1RelativeTo3.yr) * 24.0 - a1.relativeTo.hei * 0.5 + a1.y;
                                        } else {
                                            a1RelativeTo4 = a1.relativeTo;
                                            var200 = (a1RelativeTo4.cy + a1RelativeTo4.yr) * 24.0 - a1RelativeTo4.hei * 0.5 + a1.y;
                                        }
                                    }
                                    var39 = var200 >= (aTarget2.cy + aTarget2.yr) * 24.0 - aTarget2.hei * 0.5 - aTarget2.hei * 0.5 - a1.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var39 = false;
                                }
                                if (var39) {
                                    if (a1.relativeTo == null) {
                                        var260 = a1.y;
                                    } else {
                                        if (a1.relativeTo.affects[0].length > 0) {
                                            a1RelativeTo5 = a1.relativeTo;
                                            var260 = (a1RelativeTo5.cy + a1RelativeTo5.yr) * 24.0 - a1.relativeTo.hei * 0.5 + a1.y;
                                        } else {
                                            a1RelativeTo6 = a1.relativeTo;
                                            var260 = (a1RelativeTo6.cy + a1RelativeTo6.yr) * 24.0 - a1RelativeTo6.hei * 0.5 + a1.y;
                                        }
                                    }
                                    var134 = var260 < (aTarget2.cy + aTarget2.yr) * 24.0 - aTarget2.hei * 0.5 + aTarget2.hei * 0.5 + a1.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var134 = false;
                                }
                            } else {
                                if (a1.relativeTo == null) {
                                    var322 = a1.x;
                                } else {
                                    a1RelativeTo7 = a1.relativeTo;
                                    var322 = (a1RelativeTo7.cx + a1RelativeTo7.xr) * 24.0 + a1.x * a1.relativeTo.dir;
                                }
                                if (var322 >= (aTarget2.cx + aTarget2.xr) * 24.0 - aTarget2.radius - a1.widPx * 0.5) {
                                    if (a1.relativeTo == null) {
                                        var348 = a1.x;
                                    } else {
                                        a1RelativeTo8 = a1.relativeTo;
                                        var348 = (a1RelativeTo8.cx + a1RelativeTo8.xr) * 24.0 + a1.x * a1.relativeTo.dir;
                                    }
                                    var373 = var348 < (aTarget2.cx + aTarget2.xr) * 24.0 + aTarget2.radius + a1.widPx * 0.5;
                                } else {
                                    var373 = false;
                                }
                                if (var373) {
                                    if (a1.relativeTo == null) {
                                        var375 = a1.y;
                                    } else {
                                        if (a1.relativeTo.affects[0].length > 0) {
                                            a1RelativeTo9 = a1.relativeTo;
                                            var375 = (a1RelativeTo9.cy + a1RelativeTo9.yr) * 24.0 - a1.relativeTo.hei * 0.5 + a1.y;
                                        } else {
                                            a1RelativeTo10 = a1.relativeTo;
                                            var375 = (a1RelativeTo10.cy + a1RelativeTo10.yr) * 24.0 - a1RelativeTo10.hei * 0.5 + a1.y;
                                        }
                                    }
                                    var428 = var375 >= (aTarget2.cy + aTarget2.yr) * 24.0 - aTarget2.hei * 0.5 - aTarget2.hei * 0.5 - a1.heiPx * 0.5;
                                } else {
                                    var428 = false;
                                }
                                if (var428) {
                                    if (a1.relativeTo == null) {
                                        var430 = a1.y;
                                    } else {
                                        if (a1.relativeTo.affects[0].length > 0) {
                                            a1RelativeTo11 = a1.relativeTo;
                                            var430 = (a1RelativeTo11.cy + a1RelativeTo11.yr) * 24.0 - a1.relativeTo.hei * 0.5 + a1.y;
                                        } else {
                                            a1RelativeTo12 = a1.relativeTo;
                                            var430 = (a1RelativeTo12.cy + a1RelativeTo12.yr) * 24.0 - a1RelativeTo12.hei * 0.5 + a1.y;
                                        }
                                    }
                                    var134 = var430 < (aTarget2.cy + aTarget2.yr) * 24.0 - aTarget2.hei * 0.5 + aTarget2.hei * 0.5 + a1.heiPx * 0.5;
                                } else {
                                    var134 = false;
                                }
                            }
                        } else {
                            if (a1.isCircle) {
                                if (a1.relativeTo == null) {
                                    var488 = a1.x;
                                } else {
                                    a1RelativeTo13 = a1.relativeTo;
                                    var488 = (a1RelativeTo13.cx + a1RelativeTo13.xr) * 24.0 + a1.x * a1.relativeTo.dir;
                                }
                                if (a1.relativeTo == null) {
                                    var504 = a1.y;
                                } else {
                                    if (a1.relativeTo.affects[0].length > 0) {
                                        a1RelativeTo14 = a1.relativeTo;
                                        var504 = (a1RelativeTo14.cy + a1RelativeTo14.yr) * 24.0 - a1.relativeTo.hei * 0.5 + a1.y;
                                    } else {
                                        a1RelativeTo15 = a1.relativeTo;
                                        var504 = (a1RelativeTo15.cy + a1RelativeTo15.yr) * 24.0 - a1RelativeTo15.hei * 0.5 + a1.y;
                                    }
                                }
                                var546 = (aTarget2.cx + aTarget2.xr) * 24.0;
                                var556 = (aTarget2.cy + aTarget2.yr) * 24.0 - aTarget2.hei * 0.5;
                                var134 = (var488 - var546) * (var488 - var546) + (var504 - var556) * (var504 - var556) <= (a1.widPx / 24.0 * 24.0 * 0.5 + aTarget2.radius) * (a1.widPx / 24.0 * 24.0 * 0.5 + aTarget2.radius);
                            } else {
                                if (a1.relativeTo == null) {
                                    var585 = a1.x;
                                } else {
                                    a1RelativeTo16 = a1.relativeTo;
                                    var585 = (a1RelativeTo16.cx + a1RelativeTo16.xr) * 24.0 + a1.x * a1.relativeTo.dir;
                                }
                                if ((aTarget2.cx + aTarget2.xr) * 24.0 >= var585 - a1.widPx * 0.5 - aTarget2.radius * 0.75) {
                                    if (a1.relativeTo == null) {
                                        var615 = a1.x;
                                    } else {
                                        a1RelativeTo17 = a1.relativeTo;
                                        var615 = (a1RelativeTo17.cx + a1RelativeTo17.xr) * 24.0 + a1.x * a1.relativeTo.dir;
                                    }
                                    var643 = (aTarget2.cx + aTarget2.xr) * 24.0 < var615 + a1.widPx * 0.5 + aTarget2.radius * 0.75;
                                } else {
                                    var643 = false;
                                }
                                if (var643) {
                                    if (a1.relativeTo == null) {
                                        var646 = a1.y;
                                    } else {
                                        if (a1.relativeTo.affects[0].length > 0) {
                                            a1RelativeTo18 = a1.relativeTo;
                                            var646 = (a1RelativeTo18.cy + a1RelativeTo18.yr) * 24.0 - a1.relativeTo.hei * 0.5 + a1.y;
                                        } else {
                                            a1RelativeTo19 = a1.relativeTo;
                                            var646 = (a1RelativeTo19.cy + a1RelativeTo19.yr) * 24.0 - a1RelativeTo19.hei * 0.5 + a1.y;
                                        }
                                    }
                                    var701 = (aTarget2.cy + aTarget2.yr) * 24.0 - aTarget2.hei * 0.5 >= var646 - a1.heiPx * 0.5 - aTarget2.radius * 0.75;
                                } else {
                                    var701 = false;
                                }
                                if (var701) {
                                    if (a1.relativeTo == null) {
                                        var704 = a1.y;
                                    } else {
                                        if (a1.relativeTo.affects[0].length > 0) {
                                            a1RelativeTo20 = a1.relativeTo;
                                            var704 = (a1RelativeTo20.cy + a1RelativeTo20.yr) * 24.0 - a1.relativeTo.hei * 0.5 + a1.y;
                                        } else {
                                            a1RelativeTo21 = a1.relativeTo;
                                            var704 = (a1RelativeTo21.cy + a1RelativeTo21.yr) * 24.0 - a1RelativeTo21.hei * 0.5 + a1.y;
                                        }
                                    }
                                    var134 = (aTarget2.cy + aTarget2.yr) * 24.0 - aTarget2.hei * 0.5 < var704 + a1.heiPx * 0.5 + aTarget2.radius * 0.75;
                                } else {
                                    var134 = false;
                                }
                            }
                        }
                    } else {
                        var134 = false;
                    }
                } else {
                    var134 = true;
                }
                var43 = pr.Game.ME;
                curLevel2 = var43.curLevel;
                curLevelFx = var43.curLevel.fx;
                if (var134) {
                    var45 = 65280;
                } else {
                    var45 = 16711680;
                }
                curLevelFx.debugArea(a1, var45);
            }
        }
        if (this.chargeMaxF <= 0.0) {
            if (data != null) {
                this.data = data;
            }
        } else {
            return this.prepare(data);
        }
        this.execute(null);
        return true;
    }

    public override function resetCharge(): Void {
        super.resetCharge();
        this.chargeArea = null;
    }

    public function executeOnArea(a: tool.Area): Void {
        var e: tool.Team.TeamIterator;
        var e1: Entity;
        var var25: Float;
        var aRelativeTo: Entity;
        var cx2: Int;
        var cx3: Float;
        var xr2: Float;
        var var69: Float;
        var aRelativeTo2: Entity;
        var e1Cx: Int;
        var e1Cx2: Float;
        var e1Xr: Float;
        var var79: Float;
        var e1Radius: Float;
        var var81: Float;
        var aWidPx: Float;
        var var92: Float;
        var aRelativeTo3: Entity;
        var cx4: Int;
        var cx5: Float;
        var xr3: Float;
        var var99: Float;
        var aRelativeTo4: Entity;
        var e1Cx3: Int;
        var e1Cx4: Float;
        var e1Xr2: Float;
        var var110: Float;
        var e1Radius2: Float;
        var var112: Float;
        var aWidPx2: Float;
        var var29: Bool;
        var var123: Float;
        var aRelativeTo5: Entity;
        var aRelativeTo6: Entity;
        var cy2: Int;
        var cy3: Float;
        var yr2: Float;
        var var136: Float;
        var aRelativeTo7: Entity;
        var aRelativeTo8: Entity;
        var cy4: Int;
        var cy5: Float;
        var yr3: Float;
        var var149: Float;
        var hei2: Float;
        var e1Cy: Int;
        var e1Cy2: Float;
        var e1Yr: Float;
        var var160: Float;
        var e1Hei: Float;
        var var164: Float;
        var e1Hei2: Float;
        var var168: Float;
        var aWidPx3: Float;
        var var34: Bool;
        var var180: Float;
        var aRelativeTo9: Entity;
        var aRelativeTo10: Entity;
        var cy6: Int;
        var cy7: Float;
        var yr4: Float;
        var var196: Float;
        var aRelativeTo11: Entity;
        var aRelativeTo12: Entity;
        var cy8: Int;
        var cy9: Float;
        var yr5: Float;
        var var209: Float;
        var hei3: Float;
        var e1Cy3: Int;
        var e1Cy4: Float;
        var e1Yr2: Float;
        var var220: Float;
        var e1Hei3: Float;
        var var224: Float;
        var e1Hei4: Float;
        var var228: Float;
        var aWidPx4: Float;
        var var61: Bool;
        var var242: Float;
        var aRelativeTo13: Entity;
        var cx6: Int;
        var cx7: Float;
        var xr4: Float;
        var var249: Float;
        var aRelativeTo14: Entity;
        var e1Cx5: Int;
        var e1Cx6: Float;
        var e1Xr3: Float;
        var var260: Float;
        var e1Radius3: Float;
        var var262: Float;
        var aWidPx5: Float;
        var var268: Float;
        var aRelativeTo15: Entity;
        var cx8: Int;
        var cx9: Float;
        var xr5: Float;
        var var275: Float;
        var aRelativeTo16: Entity;
        var e1Cx7: Int;
        var e1Cx8: Float;
        var e1Xr4: Float;
        var var286: Float;
        var e1Radius4: Float;
        var var288: Float;
        var aWidPx6: Float;
        var var293: Bool;
        var var295: Float;
        var aRelativeTo17: Entity;
        var aRelativeTo18: Entity;
        var cy10: Int;
        var cy11: Float;
        var yr6: Float;
        var var311: Float;
        var aRelativeTo19: Entity;
        var aRelativeTo20: Entity;
        var cy12: Int;
        var cy13: Float;
        var yr7: Float;
        var var324: Float;
        var hei4: Float;
        var e1Cy5: Int;
        var e1Cy6: Float;
        var e1Yr3: Float;
        var var335: Float;
        var e1Hei5: Float;
        var var339: Float;
        var e1Hei6: Float;
        var var343: Float;
        var aHeiPx: Float;
        var var348: Bool;
        var var350: Float;
        var aRelativeTo21: Entity;
        var aRelativeTo22: Entity;
        var cy14: Int;
        var cy15: Float;
        var yr8: Float;
        var var366: Float;
        var aRelativeTo23: Entity;
        var aRelativeTo24: Entity;
        var cy16: Int;
        var cy17: Float;
        var yr9: Float;
        var var379: Float;
        var hei5: Float;
        var e1Cy7: Int;
        var e1Cy8: Float;
        var e1Yr4: Float;
        var var390: Float;
        var e1Hei7: Float;
        var var394: Float;
        var e1Hei8: Float;
        var var398: Float;
        var aHeiPx2: Float;
        var var24: Float;
        var aRelativeTo25: Entity;
        var cx10: Int;
        var cx11: Float;
        var xr6: Float;
        var var412: Float;
        var aRelativeTo26: Entity;
        var var423: Float;
        var aRelativeTo27: Entity;
        var aRelativeTo28: Entity;
        var cy18: Int;
        var cy19: Float;
        var yr10: Float;
        var var437: Float;
        var aRelativeTo29: Entity;
        var aRelativeTo30: Entity;
        var cy20: Int;
        var cy21: Float;
        var yr11: Float;
        var var451: Float;
        var hei6: Float;
        var e1Cx9: Int;
        var e1Cx10: Float;
        var e1Xr5: Float;
        var var465: Float;
        var e1Cy9: Int;
        var e1Cy10: Float;
        var e1Yr5: Float;
        var var471: Float;
        var e1Hei9: Float;
        var var475: Float;
        var aWidPx7: Float;
        var var488: Float;
        var e1Radius5: Float;
        var var490: Float;
        var aWidPx8: Float;
        var var492: Float;
        var e1Radius6: Float;
        var var503: Float;
        var aRelativeTo31: Entity;
        var cx12: Int;
        var cx13: Float;
        var xr7: Float;
        var var508: Float;
        var aRelativeTo32: Entity;
        var e1Cx11: Int;
        var e1Cx12: Float;
        var e1Xr6: Float;
        var var522: Float;
        var aWidPx9: Float;
        var var526: Float;
        var e1Radius7: Float;
        var var533: Float;
        var aRelativeTo33: Entity;
        var cx14: Int;
        var cx15: Float;
        var xr8: Float;
        var var538: Float;
        var aRelativeTo34: Entity;
        var e1Cx13: Int;
        var e1Cx14: Float;
        var e1Xr7: Float;
        var var550: Float;
        var aWidPx10: Float;
        var var556: Float;
        var e1Radius8: Float;
        var var561: Bool;
        var var564: Float;
        var aRelativeTo35: Entity;
        var aRelativeTo36: Entity;
        var cy22: Int;
        var cy23: Float;
        var yr12: Float;
        var var578: Float;
        var aRelativeTo37: Entity;
        var aRelativeTo38: Entity;
        var cy24: Int;
        var cy25: Float;
        var yr13: Float;
        var var592: Float;
        var hei7: Float;
        var e1Cy11: Int;
        var e1Cy12: Float;
        var e1Yr6: Float;
        var var606: Float;
        var e1Hei10: Float;
        var var610: Float;
        var aHeiPx3: Float;
        var var614: Float;
        var e1Radius9: Float;
        var var619: Bool;
        var var622: Float;
        var aRelativeTo39: Entity;
        var aRelativeTo40: Entity;
        var cy26: Int;
        var cy27: Float;
        var yr14: Float;
        var var636: Float;
        var aRelativeTo41: Entity;
        var aRelativeTo42: Entity;
        var cy28: Int;
        var cy29: Float;
        var yr15: Float;
        var var650: Float;
        var hei8: Float;
        var e1Cy13: Int;
        var e1Cy14: Float;
        var e1Yr7: Float;
        var var664: Float;
        var e1Hei11: Float;
        var var668: Float;
        var aHeiPx4: Float;
        var var672: Float;
        var e1Radius10: Float;
        var var689: Bool;
        var var734: Float;
        var aRelativeTo43: Entity;
        var cx16: Int;
        var cx17: Float;
        var xr9: Float;
        var var741: Float;
        var aRelativeTo44: Entity;
        var entityCx: Int;
        var entityCx2: Float;
        var entityXr: Float;
        var var752: Float;
        var entityRadius: Float;
        var var754: Float;
        var aWidPx11: Float;
        var var766: Float;
        var aRelativeTo45: Entity;
        var cx18: Int;
        var cx19: Float;
        var xr10: Float;
        var var773: Float;
        var aRelativeTo46: Entity;
        var entityCx3: Int;
        var entityCx4: Float;
        var entityXr2: Float;
        var var784: Float;
        var entityRadius2: Float;
        var var786: Float;
        var aWidPx12: Float;
        var var797: Bool;
        var var799: Float;
        var aRelativeTo47: Entity;
        var aRelativeTo48: Entity;
        var cy30: Int;
        var cy31: Float;
        var yr16: Float;
        var var814: Float;
        var aRelativeTo49: Entity;
        var aRelativeTo50: Entity;
        var cy32: Int;
        var cy33: Float;
        var yr17: Float;
        var var827: Float;
        var hei9: Float;
        var entityCy: Int;
        var entityCy2: Float;
        var entityYr: Float;
        var var838: Float;
        var entityHei: Float;
        var var842: Float;
        var entityHei2: Float;
        var var846: Float;
        var aWidPx13: Float;
        var var857: Bool;
        var var859: Float;
        var aRelativeTo51: Entity;
        var aRelativeTo52: Entity;
        var cy34: Int;
        var cy35: Float;
        var yr18: Float;
        var var875: Float;
        var aRelativeTo53: Entity;
        var aRelativeTo54: Entity;
        var cy36: Int;
        var cy37: Float;
        var yr19: Float;
        var var888: Float;
        var hei10: Float;
        var entityCy3: Int;
        var entityCy4: Float;
        var entityYr2: Float;
        var var899: Float;
        var entityHei3: Float;
        var var903: Float;
        var entityHei4: Float;
        var var907: Float;
        var aWidPx14: Float;
        var var730: Bool;
        var var921: Float;
        var aRelativeTo55: Entity;
        var cx20: Int;
        var cx21: Float;
        var xr11: Float;
        var var928: Float;
        var aRelativeTo56: Entity;
        var entityCx5: Int;
        var entityCx6: Float;
        var entityXr3: Float;
        var var939: Float;
        var entityRadius3: Float;
        var var941: Float;
        var aWidPx15: Float;
        var var947: Float;
        var aRelativeTo57: Entity;
        var cx22: Int;
        var cx23: Float;
        var xr12: Float;
        var var954: Float;
        var aRelativeTo58: Entity;
        var entityCx7: Int;
        var entityCx8: Float;
        var entityXr4: Float;
        var var965: Float;
        var entityRadius4: Float;
        var var967: Float;
        var aWidPx16: Float;
        var var972: Bool;
        var var974: Float;
        var aRelativeTo59: Entity;
        var aRelativeTo60: Entity;
        var cy38: Int;
        var cy39: Float;
        var yr20: Float;
        var var990: Float;
        var aRelativeTo61: Entity;
        var aRelativeTo62: Entity;
        var cy40: Int;
        var cy41: Float;
        var yr21: Float;
        var var1003: Float;
        var hei11: Float;
        var entityCy5: Int;
        var entityCy6: Float;
        var entityYr3: Float;
        var var1014: Float;
        var entityHei5: Float;
        var var1018: Float;
        var entityHei6: Float;
        var var1022: Float;
        var aHeiPx5: Float;
        var var1027: Bool;
        var var1029: Float;
        var aRelativeTo63: Entity;
        var aRelativeTo64: Entity;
        var cy42: Int;
        var cy43: Float;
        var yr22: Float;
        var var1045: Float;
        var aRelativeTo65: Entity;
        var aRelativeTo66: Entity;
        var cy44: Int;
        var cy45: Float;
        var yr23: Float;
        var var1058: Float;
        var hei12: Float;
        var entityCy7: Int;
        var entityCy8: Float;
        var entityYr4: Float;
        var var1069: Float;
        var entityHei7: Float;
        var var1073: Float;
        var entityHei8: Float;
        var var1077: Float;
        var aHeiPx6: Float;
        var var1087: Float;
        var aRelativeTo67: Entity;
        var cx24: Int;
        var cx25: Float;
        var xr13: Float;
        var var1092: Float;
        var aRelativeTo68: Entity;
        var var1103: Float;
        var aRelativeTo69: Entity;
        var aRelativeTo70: Entity;
        var cy46: Int;
        var cy47: Float;
        var yr24: Float;
        var var1117: Float;
        var aRelativeTo71: Entity;
        var aRelativeTo72: Entity;
        var cy48: Int;
        var cy49: Float;
        var yr25: Float;
        var var1131: Float;
        var hei13: Float;
        var entityCx9: Int;
        var entityCx10: Float;
        var entityXr5: Float;
        var var1145: Float;
        var entityCy9: Int;
        var entityCy10: Float;
        var entityYr5: Float;
        var var1151: Float;
        var entityHei9: Float;
        var var1155: Float;
        var aWidPx17: Float;
        var var1169: Float;
        var entityRadius5: Float;
        var var1171: Float;
        var aWidPx18: Float;
        var var1174: Float;
        var entityRadius6: Float;
        var var1185: Float;
        var aRelativeTo73: Entity;
        var cx26: Int;
        var cx27: Float;
        var xr14: Float;
        var var1190: Float;
        var aRelativeTo74: Entity;
        var entityCx11: Int;
        var entityCx12: Float;
        var entityXr6: Float;
        var var1204: Float;
        var aWidPx19: Float;
        var var1208: Float;
        var entityRadius7: Float;
        var var1215: Float;
        var aRelativeTo75: Entity;
        var cx28: Int;
        var cx29: Float;
        var xr15: Float;
        var var1220: Float;
        var aRelativeTo76: Entity;
        var entityCx13: Int;
        var entityCx14: Float;
        var entityXr7: Float;
        var var1232: Float;
        var aWidPx20: Float;
        var var1238: Float;
        var entityRadius8: Float;
        var var1243: Bool;
        var var1246: Float;
        var aRelativeTo77: Entity;
        var aRelativeTo78: Entity;
        var cy50: Int;
        var cy51: Float;
        var yr26: Float;
        var var1260: Float;
        var aRelativeTo79: Entity;
        var aRelativeTo80: Entity;
        var cy52: Int;
        var cy53: Float;
        var yr27: Float;
        var var1274: Float;
        var hei14: Float;
        var entityCy11: Int;
        var entityCy12: Float;
        var entityYr6: Float;
        var var1288: Float;
        var entityHei10: Float;
        var var1292: Float;
        var aHeiPx7: Float;
        var var1296: Float;
        var entityRadius9: Float;
        var var1301: Bool;
        var var1304: Float;
        var aRelativeTo81: Entity;
        var aRelativeTo82: Entity;
        var cy54: Int;
        var cy55: Float;
        var yr28: Float;
        var var1318: Float;
        var aRelativeTo83: Entity;
        var aRelativeTo84: Entity;
        var cy56: Int;
        var cy57: Float;
        var yr29: Float;
        var var1332: Float;
        var hei15: Float;
        var entityCy13: Int;
        var entityCy14: Float;
        var entityYr7: Float;
        var var1346: Float;
        var entityHei11: Float;
        var var1350: Float;
        var aHeiPx8: Float;
        var var1354: Float;
        var entityRadius10: Float;
        var owner3: Entity;
        var var1386: Float;
        var aRelativeTo85: Entity;
        var cx30: Int;
        var cx31: Float;
        var xr16: Float;
        var var1393: Float;
        var aRelativeTo86: Entity;
        var e1Cx15: Int;
        var e1Cx16: Float;
        var e1Xr8: Float;
        var var1404: Float;
        var e1Radius11: Float;
        var var1406: Float;
        var aWidPx21: Float;
        var var1418: Float;
        var aRelativeTo87: Entity;
        var cx32: Int;
        var cx33: Float;
        var xr17: Float;
        var var1425: Float;
        var aRelativeTo88: Entity;
        var e1Cx17: Int;
        var e1Cx18: Float;
        var e1Xr9: Float;
        var var1436: Float;
        var e1Radius12: Float;
        var var1438: Float;
        var aWidPx22: Float;
        var var1449: Bool;
        var var1451: Float;
        var aRelativeTo89: Entity;
        var aRelativeTo90: Entity;
        var cy58: Int;
        var cy59: Float;
        var yr30: Float;
        var var1467: Float;
        var aRelativeTo91: Entity;
        var aRelativeTo92: Entity;
        var cy60: Int;
        var cy61: Float;
        var yr31: Float;
        var var1480: Float;
        var hei16: Float;
        var e1Cy15: Int;
        var e1Cy16: Float;
        var e1Yr8: Float;
        var var1491: Float;
        var e1Hei12: Float;
        var var1495: Float;
        var e1Hei13: Float;
        var var1499: Float;
        var aWidPx23: Float;
        var var1510: Bool;
        var var1512: Float;
        var aRelativeTo93: Entity;
        var aRelativeTo94: Entity;
        var cy62: Int;
        var cy63: Float;
        var yr32: Float;
        var var1528: Float;
        var aRelativeTo95: Entity;
        var aRelativeTo96: Entity;
        var cy64: Int;
        var cy65: Float;
        var yr33: Float;
        var var1541: Float;
        var hei17: Float;
        var e1Cy17: Int;
        var e1Cy18: Float;
        var e1Yr9: Float;
        var var1552: Float;
        var e1Hei14: Float;
        var var1556: Float;
        var e1Hei15: Float;
        var var1560: Float;
        var aWidPx24: Float;
        var var1382: Bool;
        var var1574: Float;
        var aRelativeTo97: Entity;
        var cx34: Int;
        var cx35: Float;
        var xr18: Float;
        var var1581: Float;
        var aRelativeTo98: Entity;
        var e1Cx19: Int;
        var e1Cx20: Float;
        var e1Xr10: Float;
        var var1592: Float;
        var e1Radius13: Float;
        var var1594: Float;
        var aWidPx25: Float;
        var var1600: Float;
        var aRelativeTo99: Entity;
        var cx36: Int;
        var cx37: Float;
        var xr19: Float;
        var var1607: Float;
        var aRelativeTo100: Entity;
        var e1Cx21: Int;
        var e1Cx22: Float;
        var e1Xr11: Float;
        var var1618: Float;
        var e1Radius14: Float;
        var var1620: Float;
        var aWidPx26: Float;
        var var1625: Bool;
        var var1627: Float;
        var aRelativeTo101: Entity;
        var aRelativeTo102: Entity;
        var cy66: Int;
        var cy67: Float;
        var yr34: Float;
        var var1643: Float;
        var aRelativeTo103: Entity;
        var aRelativeTo104: Entity;
        var cy68: Int;
        var cy69: Float;
        var yr35: Float;
        var var1656: Float;
        var hei18: Float;
        var e1Cy19: Int;
        var e1Cy20: Float;
        var e1Yr10: Float;
        var var1667: Float;
        var e1Hei16: Float;
        var var1671: Float;
        var e1Hei17: Float;
        var var1675: Float;
        var aHeiPx9: Float;
        var var1680: Bool;
        var var1682: Float;
        var aRelativeTo105: Entity;
        var aRelativeTo106: Entity;
        var cy70: Int;
        var cy71: Float;
        var yr36: Float;
        var var1698: Float;
        var aRelativeTo107: Entity;
        var aRelativeTo108: Entity;
        var cy72: Int;
        var cy73: Float;
        var yr37: Float;
        var var1711: Float;
        var hei19: Float;
        var e1Cy21: Int;
        var e1Cy22: Float;
        var e1Yr11: Float;
        var var1722: Float;
        var e1Hei18: Float;
        var var1726: Float;
        var e1Hei19: Float;
        var var1730: Float;
        var aHeiPx10: Float;
        var var1740: Float;
        var aRelativeTo109: Entity;
        var cx38: Int;
        var cx39: Float;
        var xr20: Float;
        var var1745: Float;
        var aRelativeTo110: Entity;
        var var1756: Float;
        var aRelativeTo111: Entity;
        var aRelativeTo112: Entity;
        var cy74: Int;
        var cy75: Float;
        var yr38: Float;
        var var1770: Float;
        var aRelativeTo113: Entity;
        var aRelativeTo114: Entity;
        var cy76: Int;
        var cy77: Float;
        var yr39: Float;
        var var1784: Float;
        var hei20: Float;
        var e1Cx23: Int;
        var e1Cx24: Float;
        var e1Xr12: Float;
        var var1798: Float;
        var e1Cy23: Int;
        var e1Cy24: Float;
        var e1Yr12: Float;
        var var1804: Float;
        var e1Hei20: Float;
        var var1808: Float;
        var aWidPx27: Float;
        var var1822: Float;
        var e1Radius15: Float;
        var var1824: Float;
        var aWidPx28: Float;
        var var1827: Float;
        var e1Radius16: Float;
        var var1838: Float;
        var aRelativeTo115: Entity;
        var cx40: Int;
        var cx41: Float;
        var xr21: Float;
        var var1843: Float;
        var aRelativeTo116: Entity;
        var e1Cx25: Int;
        var e1Cx26: Float;
        var e1Xr13: Float;
        var var1857: Float;
        var aWidPx29: Float;
        var var1861: Float;
        var e1Radius17: Float;
        var var1868: Float;
        var aRelativeTo117: Entity;
        var cx42: Int;
        var cx43: Float;
        var xr22: Float;
        var var1873: Float;
        var aRelativeTo118: Entity;
        var e1Cx27: Int;
        var e1Cx28: Float;
        var e1Xr14: Float;
        var var1885: Float;
        var aWidPx30: Float;
        var var1891: Float;
        var e1Radius18: Float;
        var var1896: Bool;
        var var1899: Float;
        var aRelativeTo119: Entity;
        var aRelativeTo120: Entity;
        var cy78: Int;
        var cy79: Float;
        var yr40: Float;
        var var1913: Float;
        var aRelativeTo121: Entity;
        var aRelativeTo122: Entity;
        var cy80: Int;
        var cy81: Float;
        var yr41: Float;
        var var1927: Float;
        var hei21: Float;
        var e1Cy25: Int;
        var e1Cy26: Float;
        var e1Yr13: Float;
        var var1941: Float;
        var e1Hei21: Float;
        var var1945: Float;
        var aHeiPx11: Float;
        var var1949: Float;
        var e1Radius19: Float;
        var var1954: Bool;
        var var1957: Float;
        var aRelativeTo123: Entity;
        var aRelativeTo124: Entity;
        var cy82: Int;
        var cy83: Float;
        var yr42: Float;
        var var1971: Float;
        var aRelativeTo125: Entity;
        var aRelativeTo126: Entity;
        var cy84: Int;
        var cy85: Float;
        var yr43: Float;
        var var1985: Float;
        var hei22: Float;
        var e1Cy27: Int;
        var e1Cy28: Float;
        var e1Yr14: Float;
        var var1999: Float;
        var e1Hei22: Float;
        var var2003: Float;
        var aHeiPx12: Float;
        var var2007: Float;
        var e1Radius20: Float;
        if (!this.attackAnimDone) {
            this.attackAnimDone = true;
            this.dynOnAttackAnim();
        }
        this.resetCharge();
        if (ui.Console.ME.flags.exists("area") && pr.Game.ME != null && pr.Game.ME.curLevel != null) {
            pr.Game.ME.curLevel.fx.debugArea(a, 16742656);
        }
        var owner2: en.Mob = (cast this.owner : en.Mob);
        if (owner2._team == null) {
            e = null;
        } else {
            var var53: tool.Team = owner2._team;
            e = var53.opponentsIterator.reset(var53);
        }
        while (e.hasNext()) {
            e1 = e.next();
            if (e1 != this.owner && e1.life > 0 && a != null) {
                if (e1.life > 0 && !e1.destroyed) {
                    if (e1.useRectHitbox) {
                        if (a.isCircle) {
                            if (a.relativeTo == null) {
                                var25 = a.x;
                            } else {
                                aRelativeTo = a.relativeTo;
                                cx2 = aRelativeTo.cx;
                                cx3 = aRelativeTo.cx;
                                xr2 = aRelativeTo.xr;
                                var69 = (cx3 + aRelativeTo.xr) * 24.0;
                                aRelativeTo2 = a.relativeTo;
                                var25 = var69 + a.x * a.relativeTo.dir;
                            }
                            e1Cx = e1.cx;
                            e1Cx2 = e1.cx;
                            e1Xr = e1.xr;
                            var79 = (e1Cx2 + e1.xr) * 24.0;
                            e1Radius = e1.radius;
                            var81 = var79 - e1.radius;
                            aWidPx = a.widPx;
                            if (var25 >= var81 - a.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                if (a.relativeTo == null) {
                                    var92 = a.x;
                                } else {
                                    aRelativeTo3 = a.relativeTo;
                                    cx4 = aRelativeTo3.cx;
                                    cx5 = aRelativeTo3.cx;
                                    xr3 = aRelativeTo3.xr;
                                    var99 = (cx5 + aRelativeTo3.xr) * 24.0;
                                    aRelativeTo4 = a.relativeTo;
                                    var92 = var99 + a.x * a.relativeTo.dir;
                                }
                                e1Cx3 = e1.cx;
                                e1Cx4 = e1.cx;
                                e1Xr2 = e1.xr;
                                var110 = (e1Cx4 + e1.xr) * 24.0;
                                e1Radius2 = e1.radius;
                                var112 = var110 + e1.radius;
                                aWidPx2 = a.widPx;
                                var29 = var92 < var112 + a.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var29 = false;
                            }
                            if (var29) {
                                if (a.relativeTo == null) {
                                    var123 = a.y;
                                } else {
                                    aRelativeTo5 = a.relativeTo;
                                    if (a.relativeTo.affects[0].length > 0) {
                                        aRelativeTo6 = a.relativeTo;
                                        cy2 = aRelativeTo6.cy;
                                        cy3 = aRelativeTo6.cy;
                                        yr2 = aRelativeTo6.yr;
                                        var136 = (cy3 + aRelativeTo6.yr) * 24.0;
                                        aRelativeTo7 = a.relativeTo;
                                        var123 = var136 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        aRelativeTo8 = a.relativeTo;
                                        cy4 = aRelativeTo8.cy;
                                        cy5 = aRelativeTo8.cy;
                                        yr3 = aRelativeTo8.yr;
                                        var149 = (cy5 + aRelativeTo8.yr) * 24.0;
                                        hei2 = aRelativeTo8.hei;
                                        var123 = var149 - aRelativeTo8.hei * 0.5 + a.y;
                                    }
                                }
                                e1Cy = e1.cy;
                                e1Cy2 = e1.cy;
                                e1Yr = e1.yr;
                                var160 = (e1Cy2 + e1.yr) * 24.0;
                                e1Hei = e1.hei;
                                var164 = var160 - e1.hei * 0.5;
                                e1Hei2 = e1.hei;
                                var168 = var164 - e1.hei * 0.5;
                                aWidPx3 = a.widPx;
                                var34 = var123 >= var168 - a.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var34 = false;
                            }
                            if (var34) {
                                if (a.relativeTo == null) {
                                    var180 = a.y;
                                } else {
                                    aRelativeTo9 = a.relativeTo;
                                    if (a.relativeTo.affects[0].length > 0) {
                                        aRelativeTo10 = a.relativeTo;
                                        cy6 = aRelativeTo10.cy;
                                        cy7 = aRelativeTo10.cy;
                                        yr4 = aRelativeTo10.yr;
                                        var196 = (cy7 + aRelativeTo10.yr) * 24.0;
                                        aRelativeTo11 = a.relativeTo;
                                        var180 = var196 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        aRelativeTo12 = a.relativeTo;
                                        cy8 = aRelativeTo12.cy;
                                        cy9 = aRelativeTo12.cy;
                                        yr5 = aRelativeTo12.yr;
                                        var209 = (cy9 + aRelativeTo12.yr) * 24.0;
                                        hei3 = aRelativeTo12.hei;
                                        var180 = var209 - aRelativeTo12.hei * 0.5 + a.y;
                                    }
                                }
                                e1Cy3 = e1.cy;
                                e1Cy4 = e1.cy;
                                e1Yr2 = e1.yr;
                                var220 = (e1Cy4 + e1.yr) * 24.0;
                                e1Hei3 = e1.hei;
                                var224 = var220 - e1.hei * 0.5;
                                e1Hei4 = e1.hei;
                                var228 = var224 + e1.hei * 0.5;
                                aWidPx4 = a.widPx;
                                var61 = var180 < var228 + a.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var61 = false;
                            }
                        } else {
                            if (a.relativeTo == null) {
                                var242 = a.x;
                            } else {
                                aRelativeTo13 = a.relativeTo;
                                cx6 = aRelativeTo13.cx;
                                cx7 = aRelativeTo13.cx;
                                xr4 = aRelativeTo13.xr;
                                var249 = (cx7 + aRelativeTo13.xr) * 24.0;
                                aRelativeTo14 = a.relativeTo;
                                var242 = var249 + a.x * a.relativeTo.dir;
                            }
                            e1Cx5 = e1.cx;
                            e1Cx6 = e1.cx;
                            e1Xr3 = e1.xr;
                            var260 = (e1Cx6 + e1.xr) * 24.0;
                            e1Radius3 = e1.radius;
                            var262 = var260 - e1.radius;
                            aWidPx5 = a.widPx;
                            if (var242 >= var262 - a.widPx * 0.5) {
                                if (a.relativeTo == null) {
                                    var268 = a.x;
                                } else {
                                    aRelativeTo15 = a.relativeTo;
                                    cx8 = aRelativeTo15.cx;
                                    cx9 = aRelativeTo15.cx;
                                    xr5 = aRelativeTo15.xr;
                                    var275 = (cx9 + aRelativeTo15.xr) * 24.0;
                                    aRelativeTo16 = a.relativeTo;
                                    var268 = var275 + a.x * a.relativeTo.dir;
                                }
                                e1Cx7 = e1.cx;
                                e1Cx8 = e1.cx;
                                e1Xr4 = e1.xr;
                                var286 = (e1Cx8 + e1.xr) * 24.0;
                                e1Radius4 = e1.radius;
                                var288 = var286 + e1.radius;
                                aWidPx6 = a.widPx;
                                var293 = var268 < var288 + a.widPx * 0.5;
                            } else {
                                var293 = false;
                            }
                            if (var293) {
                                if (a.relativeTo == null) {
                                    var295 = a.y;
                                } else {
                                    aRelativeTo17 = a.relativeTo;
                                    if (a.relativeTo.affects[0].length > 0) {
                                        aRelativeTo18 = a.relativeTo;
                                        cy10 = aRelativeTo18.cy;
                                        cy11 = aRelativeTo18.cy;
                                        yr6 = aRelativeTo18.yr;
                                        var311 = (cy11 + aRelativeTo18.yr) * 24.0;
                                        aRelativeTo19 = a.relativeTo;
                                        var295 = var311 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        aRelativeTo20 = a.relativeTo;
                                        cy12 = aRelativeTo20.cy;
                                        cy13 = aRelativeTo20.cy;
                                        yr7 = aRelativeTo20.yr;
                                        var324 = (cy13 + aRelativeTo20.yr) * 24.0;
                                        hei4 = aRelativeTo20.hei;
                                        var295 = var324 - aRelativeTo20.hei * 0.5 + a.y;
                                    }
                                }
                                e1Cy5 = e1.cy;
                                e1Cy6 = e1.cy;
                                e1Yr3 = e1.yr;
                                var335 = (e1Cy6 + e1.yr) * 24.0;
                                e1Hei5 = e1.hei;
                                var339 = var335 - e1.hei * 0.5;
                                e1Hei6 = e1.hei;
                                var343 = var339 - e1.hei * 0.5;
                                aHeiPx = a.heiPx;
                                var348 = var295 >= var343 - a.heiPx * 0.5;
                            } else {
                                var348 = false;
                            }
                            if (var348) {
                                if (a.relativeTo == null) {
                                    var350 = a.y;
                                } else {
                                    aRelativeTo21 = a.relativeTo;
                                    if (a.relativeTo.affects[0].length > 0) {
                                        aRelativeTo22 = a.relativeTo;
                                        cy14 = aRelativeTo22.cy;
                                        cy15 = aRelativeTo22.cy;
                                        yr8 = aRelativeTo22.yr;
                                        var366 = (cy15 + aRelativeTo22.yr) * 24.0;
                                        aRelativeTo23 = a.relativeTo;
                                        var350 = var366 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        aRelativeTo24 = a.relativeTo;
                                        cy16 = aRelativeTo24.cy;
                                        cy17 = aRelativeTo24.cy;
                                        yr9 = aRelativeTo24.yr;
                                        var379 = (cy17 + aRelativeTo24.yr) * 24.0;
                                        hei5 = aRelativeTo24.hei;
                                        var350 = var379 - aRelativeTo24.hei * 0.5 + a.y;
                                    }
                                }
                                e1Cy7 = e1.cy;
                                e1Cy8 = e1.cy;
                                e1Yr4 = e1.yr;
                                var390 = (e1Cy8 + e1.yr) * 24.0;
                                e1Hei7 = e1.hei;
                                var394 = var390 - e1.hei * 0.5;
                                e1Hei8 = e1.hei;
                                var398 = var394 + e1.hei * 0.5;
                                aHeiPx2 = a.heiPx;
                                var61 = var350 < var398 + a.heiPx * 0.5;
                            } else {
                                var61 = false;
                            }
                        }
                    } else {
                        if (a.isCircle) {
                            if (a.relativeTo == null) {
                                var24 = a.x;
                            } else {
                                aRelativeTo25 = a.relativeTo;
                                cx10 = aRelativeTo25.cx;
                                cx11 = aRelativeTo25.cx;
                                xr6 = aRelativeTo25.xr;
                                var412 = cx11 + aRelativeTo25.xr;
                                aRelativeTo26 = a.relativeTo;
                                var24 = var412 * 24.0 + a.x * a.relativeTo.dir;
                            }
                            if (a.relativeTo == null) {
                                var423 = a.y;
                            } else {
                                aRelativeTo27 = a.relativeTo;
                                if (a.relativeTo.affects[0].length > 0) {
                                    aRelativeTo28 = a.relativeTo;
                                    cy18 = aRelativeTo28.cy;
                                    cy19 = aRelativeTo28.cy;
                                    yr10 = aRelativeTo28.yr;
                                    var437 = cy19 + aRelativeTo28.yr;
                                    aRelativeTo29 = a.relativeTo;
                                    var423 = var437 * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                } else {
                                    aRelativeTo30 = a.relativeTo;
                                    cy20 = aRelativeTo30.cy;
                                    cy21 = aRelativeTo30.cy;
                                    yr11 = aRelativeTo30.yr;
                                    var451 = cy21 + aRelativeTo30.yr;
                                    hei6 = aRelativeTo30.hei;
                                    var423 = var451 * 24.0 - aRelativeTo30.hei * 0.5 + a.y;
                                }
                            }
                            e1Cx9 = e1.cx;
                            e1Cx10 = e1.cx;
                            e1Xr5 = e1.xr;
                            var465 = (e1Cx10 + e1.xr) * 24.0;
                            e1Cy9 = e1.cy;
                            e1Cy10 = e1.cy;
                            e1Yr5 = e1.yr;
                            var471 = (e1Cy10 + e1.yr) * 24.0;
                            e1Hei9 = e1.hei;
                            var475 = var471 - e1.hei * 0.5;
                            aWidPx7 = a.widPx;
                            var488 = a.widPx / 24.0 * 24.0 * 0.5;
                            e1Radius5 = e1.radius;
                            var490 = var488 + e1.radius;
                            aWidPx8 = a.widPx;
                            var492 = a.widPx / 24.0;
                            e1Radius6 = e1.radius;
                            var61 = (var24 - var465) * (var24 - var465) + (var423 - var475) * (var423 - var475) <= var490 * (var492 * 24.0 * 0.5 + e1.radius);
                        } else {
                            if (a.relativeTo == null) {
                                var503 = a.x;
                            } else {
                                aRelativeTo31 = a.relativeTo;
                                cx12 = aRelativeTo31.cx;
                                cx13 = aRelativeTo31.cx;
                                xr7 = aRelativeTo31.xr;
                                var508 = cx13 + aRelativeTo31.xr;
                                aRelativeTo32 = a.relativeTo;
                                var503 = var508 * 24.0 + a.x * a.relativeTo.dir;
                            }
                            e1Cx11 = e1.cx;
                            e1Cx12 = e1.cx;
                            e1Xr6 = e1.xr;
                            var522 = (e1Cx12 + e1.xr) * 24.0;
                            aWidPx9 = a.widPx;
                            var526 = var503 - a.widPx * 0.5;
                            e1Radius7 = e1.radius;
                            if (var522 >= var526 - e1.radius * 0.75) {
                                if (a.relativeTo == null) {
                                    var533 = a.x;
                                } else {
                                    aRelativeTo33 = a.relativeTo;
                                    cx14 = aRelativeTo33.cx;
                                    cx15 = aRelativeTo33.cx;
                                    xr8 = aRelativeTo33.xr;
                                    var538 = cx15 + aRelativeTo33.xr;
                                    aRelativeTo34 = a.relativeTo;
                                    var533 = var538 * 24.0 + a.x * a.relativeTo.dir;
                                }
                                e1Cx13 = e1.cx;
                                e1Cx14 = e1.cx;
                                e1Xr7 = e1.xr;
                                var550 = e1Cx14 + e1.xr;
                                aWidPx10 = a.widPx;
                                var556 = var533 + a.widPx * 0.5;
                                e1Radius8 = e1.radius;
                                var561 = var550 * 24.0 < var556 + e1.radius * 0.75;
                            } else {
                                var561 = false;
                            }
                            if (var561) {
                                if (a.relativeTo == null) {
                                    var564 = a.y;
                                } else {
                                    aRelativeTo35 = a.relativeTo;
                                    if (a.relativeTo.affects[0].length > 0) {
                                        aRelativeTo36 = a.relativeTo;
                                        cy22 = aRelativeTo36.cy;
                                        cy23 = aRelativeTo36.cy;
                                        yr12 = aRelativeTo36.yr;
                                        var578 = cy23 + aRelativeTo36.yr;
                                        aRelativeTo37 = a.relativeTo;
                                        var564 = var578 * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        aRelativeTo38 = a.relativeTo;
                                        cy24 = aRelativeTo38.cy;
                                        cy25 = aRelativeTo38.cy;
                                        yr13 = aRelativeTo38.yr;
                                        var592 = cy25 + aRelativeTo38.yr;
                                        hei7 = aRelativeTo38.hei;
                                        var564 = var592 * 24.0 - aRelativeTo38.hei * 0.5 + a.y;
                                    }
                                }
                                e1Cy11 = e1.cy;
                                e1Cy12 = e1.cy;
                                e1Yr6 = e1.yr;
                                var606 = (e1Cy12 + e1.yr) * 24.0;
                                e1Hei10 = e1.hei;
                                var610 = var606 - e1.hei * 0.5;
                                aHeiPx3 = a.heiPx;
                                var614 = var564 - a.heiPx * 0.5;
                                e1Radius9 = e1.radius;
                                var619 = var610 >= var614 - e1.radius * 0.75;
                            } else {
                                var619 = false;
                            }
                            if (var619) {
                                if (a.relativeTo == null) {
                                    var622 = a.y;
                                } else {
                                    aRelativeTo39 = a.relativeTo;
                                    if (a.relativeTo.affects[0].length > 0) {
                                        aRelativeTo40 = a.relativeTo;
                                        cy26 = aRelativeTo40.cy;
                                        cy27 = aRelativeTo40.cy;
                                        yr14 = aRelativeTo40.yr;
                                        var636 = cy27 + aRelativeTo40.yr;
                                        aRelativeTo41 = a.relativeTo;
                                        var622 = var636 * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        aRelativeTo42 = a.relativeTo;
                                        cy28 = aRelativeTo42.cy;
                                        cy29 = aRelativeTo42.cy;
                                        yr15 = aRelativeTo42.yr;
                                        var650 = cy29 + aRelativeTo42.yr;
                                        hei8 = aRelativeTo42.hei;
                                        var622 = var650 * 24.0 - aRelativeTo42.hei * 0.5 + a.y;
                                    }
                                }
                                e1Cy13 = e1.cy;
                                e1Cy14 = e1.cy;
                                e1Yr7 = e1.yr;
                                var664 = (e1Cy14 + e1.yr) * 24.0;
                                e1Hei11 = e1.hei;
                                var668 = var664 - e1.hei * 0.5;
                                aHeiPx4 = a.heiPx;
                                var672 = var622 + a.heiPx * 0.5;
                                e1Radius10 = e1.radius;
                                var61 = var668 < var672 + e1.radius * 0.75;
                            } else {
                                var61 = false;
                            }
                        }
                    }
                } else {
                    var61 = false;
                }
            } else {
                var61 = false;
            }
            if (var61) {
                this.onTouchEntity(e1);
            }
        }
        var var38: Null<Int> = 5;
        var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = this.owner._level.map.infos.flagsProps;
        if (null != null) {
            var689 = infosFlagsProps.genFlags & 1 << cast(null, Int) != 0;
        } else {
            if (null != null) {
                var689 = infosFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
            } else {
                if (var38 != null) {
                    var689 = infosFlagsProps.gameplayFlags & 1 << cast(var38, Int) != 0;
                } else {
                    if (null != null) {
                        var689 = infosFlagsProps.metaFlags & 1 << cast(null, Int) != 0;
                    } else {
                        var689 = null == null || infosFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                    }
                }
            }
        }
        if (var689) {
            for (entity in (cast (cast this.owner : en.Mob)._level.listCurrentQuadElements : Array<Entity>)) {
                if (entity != this.owner && entity.life > 0 && a != null) {
                    if (entity.life > 0 && !entity.destroyed) {
                        if (entity.useRectHitbox) {
                            if (a.isCircle) {
                                if (a.relativeTo == null) {
                                    var734 = a.x;
                                } else {
                                    aRelativeTo43 = a.relativeTo;
                                    cx16 = aRelativeTo43.cx;
                                    cx17 = aRelativeTo43.cx;
                                    xr9 = aRelativeTo43.xr;
                                    var741 = (cx17 + aRelativeTo43.xr) * 24.0;
                                    aRelativeTo44 = a.relativeTo;
                                    var734 = var741 + a.x * a.relativeTo.dir;
                                }
                                entityCx = entity.cx;
                                entityCx2 = entity.cx;
                                entityXr = entity.xr;
                                var752 = (entityCx2 + entity.xr) * 24.0;
                                entityRadius = entity.radius;
                                var754 = var752 - entity.radius;
                                aWidPx11 = a.widPx;
                                if (var734 >= var754 - a.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                    if (a.relativeTo == null) {
                                        var766 = a.x;
                                    } else {
                                        aRelativeTo45 = a.relativeTo;
                                        cx18 = aRelativeTo45.cx;
                                        cx19 = aRelativeTo45.cx;
                                        xr10 = aRelativeTo45.xr;
                                        var773 = (cx19 + aRelativeTo45.xr) * 24.0;
                                        aRelativeTo46 = a.relativeTo;
                                        var766 = var773 + a.x * a.relativeTo.dir;
                                    }
                                    entityCx3 = entity.cx;
                                    entityCx4 = entity.cx;
                                    entityXr2 = entity.xr;
                                    var784 = (entityCx4 + entity.xr) * 24.0;
                                    entityRadius2 = entity.radius;
                                    var786 = var784 + entity.radius;
                                    aWidPx12 = a.widPx;
                                    var797 = var766 < var786 + a.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var797 = false;
                                }
                                if (var797) {
                                    if (a.relativeTo == null) {
                                        var799 = a.y;
                                    } else {
                                        aRelativeTo47 = a.relativeTo;
                                        if (a.relativeTo.affects[0].length > 0) {
                                            aRelativeTo48 = a.relativeTo;
                                            cy30 = aRelativeTo48.cy;
                                            cy31 = aRelativeTo48.cy;
                                            yr16 = aRelativeTo48.yr;
                                            var814 = (cy31 + aRelativeTo48.yr) * 24.0;
                                            aRelativeTo49 = a.relativeTo;
                                            var799 = var814 - a.relativeTo.hei * 0.5 + a.y;
                                        } else {
                                            aRelativeTo50 = a.relativeTo;
                                            cy32 = aRelativeTo50.cy;
                                            cy33 = aRelativeTo50.cy;
                                            yr17 = aRelativeTo50.yr;
                                            var827 = (cy33 + aRelativeTo50.yr) * 24.0;
                                            hei9 = aRelativeTo50.hei;
                                            var799 = var827 - aRelativeTo50.hei * 0.5 + a.y;
                                        }
                                    }
                                    entityCy = entity.cy;
                                    entityCy2 = entity.cy;
                                    entityYr = entity.yr;
                                    var838 = (entityCy2 + entity.yr) * 24.0;
                                    entityHei = entity.hei;
                                    var842 = var838 - entity.hei * 0.5;
                                    entityHei2 = entity.hei;
                                    var846 = var842 - entity.hei * 0.5;
                                    aWidPx13 = a.widPx;
                                    var857 = var799 >= var846 - a.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var857 = false;
                                }
                                if (var857) {
                                    if (a.relativeTo == null) {
                                        var859 = a.y;
                                    } else {
                                        aRelativeTo51 = a.relativeTo;
                                        if (a.relativeTo.affects[0].length > 0) {
                                            aRelativeTo52 = a.relativeTo;
                                            cy34 = aRelativeTo52.cy;
                                            cy35 = aRelativeTo52.cy;
                                            yr18 = aRelativeTo52.yr;
                                            var875 = (cy35 + aRelativeTo52.yr) * 24.0;
                                            aRelativeTo53 = a.relativeTo;
                                            var859 = var875 - a.relativeTo.hei * 0.5 + a.y;
                                        } else {
                                            aRelativeTo54 = a.relativeTo;
                                            cy36 = aRelativeTo54.cy;
                                            cy37 = aRelativeTo54.cy;
                                            yr19 = aRelativeTo54.yr;
                                            var888 = (cy37 + aRelativeTo54.yr) * 24.0;
                                            hei10 = aRelativeTo54.hei;
                                            var859 = var888 - aRelativeTo54.hei * 0.5 + a.y;
                                        }
                                    }
                                    entityCy3 = entity.cy;
                                    entityCy4 = entity.cy;
                                    entityYr2 = entity.yr;
                                    var899 = (entityCy4 + entity.yr) * 24.0;
                                    entityHei3 = entity.hei;
                                    var903 = var899 - entity.hei * 0.5;
                                    entityHei4 = entity.hei;
                                    var907 = var903 + entity.hei * 0.5;
                                    aWidPx14 = a.widPx;
                                    var730 = var859 < var907 + a.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var730 = false;
                                }
                            } else {
                                if (a.relativeTo == null) {
                                    var921 = a.x;
                                } else {
                                    aRelativeTo55 = a.relativeTo;
                                    cx20 = aRelativeTo55.cx;
                                    cx21 = aRelativeTo55.cx;
                                    xr11 = aRelativeTo55.xr;
                                    var928 = (cx21 + aRelativeTo55.xr) * 24.0;
                                    aRelativeTo56 = a.relativeTo;
                                    var921 = var928 + a.x * a.relativeTo.dir;
                                }
                                entityCx5 = entity.cx;
                                entityCx6 = entity.cx;
                                entityXr3 = entity.xr;
                                var939 = (entityCx6 + entity.xr) * 24.0;
                                entityRadius3 = entity.radius;
                                var941 = var939 - entity.radius;
                                aWidPx15 = a.widPx;
                                if (var921 >= var941 - a.widPx * 0.5) {
                                    if (a.relativeTo == null) {
                                        var947 = a.x;
                                    } else {
                                        aRelativeTo57 = a.relativeTo;
                                        cx22 = aRelativeTo57.cx;
                                        cx23 = aRelativeTo57.cx;
                                        xr12 = aRelativeTo57.xr;
                                        var954 = (cx23 + aRelativeTo57.xr) * 24.0;
                                        aRelativeTo58 = a.relativeTo;
                                        var947 = var954 + a.x * a.relativeTo.dir;
                                    }
                                    entityCx7 = entity.cx;
                                    entityCx8 = entity.cx;
                                    entityXr4 = entity.xr;
                                    var965 = (entityCx8 + entity.xr) * 24.0;
                                    entityRadius4 = entity.radius;
                                    var967 = var965 + entity.radius;
                                    aWidPx16 = a.widPx;
                                    var972 = var947 < var967 + a.widPx * 0.5;
                                } else {
                                    var972 = false;
                                }
                                if (var972) {
                                    if (a.relativeTo == null) {
                                        var974 = a.y;
                                    } else {
                                        aRelativeTo59 = a.relativeTo;
                                        if (a.relativeTo.affects[0].length > 0) {
                                            aRelativeTo60 = a.relativeTo;
                                            cy38 = aRelativeTo60.cy;
                                            cy39 = aRelativeTo60.cy;
                                            yr20 = aRelativeTo60.yr;
                                            var990 = (cy39 + aRelativeTo60.yr) * 24.0;
                                            aRelativeTo61 = a.relativeTo;
                                            var974 = var990 - a.relativeTo.hei * 0.5 + a.y;
                                        } else {
                                            aRelativeTo62 = a.relativeTo;
                                            cy40 = aRelativeTo62.cy;
                                            cy41 = aRelativeTo62.cy;
                                            yr21 = aRelativeTo62.yr;
                                            var1003 = (cy41 + aRelativeTo62.yr) * 24.0;
                                            hei11 = aRelativeTo62.hei;
                                            var974 = var1003 - aRelativeTo62.hei * 0.5 + a.y;
                                        }
                                    }
                                    entityCy5 = entity.cy;
                                    entityCy6 = entity.cy;
                                    entityYr3 = entity.yr;
                                    var1014 = (entityCy6 + entity.yr) * 24.0;
                                    entityHei5 = entity.hei;
                                    var1018 = var1014 - entity.hei * 0.5;
                                    entityHei6 = entity.hei;
                                    var1022 = var1018 - entity.hei * 0.5;
                                    aHeiPx5 = a.heiPx;
                                    var1027 = var974 >= var1022 - a.heiPx * 0.5;
                                } else {
                                    var1027 = false;
                                }
                                if (var1027) {
                                    if (a.relativeTo == null) {
                                        var1029 = a.y;
                                    } else {
                                        aRelativeTo63 = a.relativeTo;
                                        if (a.relativeTo.affects[0].length > 0) {
                                            aRelativeTo64 = a.relativeTo;
                                            cy42 = aRelativeTo64.cy;
                                            cy43 = aRelativeTo64.cy;
                                            yr22 = aRelativeTo64.yr;
                                            var1045 = (cy43 + aRelativeTo64.yr) * 24.0;
                                            aRelativeTo65 = a.relativeTo;
                                            var1029 = var1045 - a.relativeTo.hei * 0.5 + a.y;
                                        } else {
                                            aRelativeTo66 = a.relativeTo;
                                            cy44 = aRelativeTo66.cy;
                                            cy45 = aRelativeTo66.cy;
                                            yr23 = aRelativeTo66.yr;
                                            var1058 = (cy45 + aRelativeTo66.yr) * 24.0;
                                            hei12 = aRelativeTo66.hei;
                                            var1029 = var1058 - aRelativeTo66.hei * 0.5 + a.y;
                                        }
                                    }
                                    entityCy7 = entity.cy;
                                    entityCy8 = entity.cy;
                                    entityYr4 = entity.yr;
                                    var1069 = (entityCy8 + entity.yr) * 24.0;
                                    entityHei7 = entity.hei;
                                    var1073 = var1069 - entity.hei * 0.5;
                                    entityHei8 = entity.hei;
                                    var1077 = var1073 + entity.hei * 0.5;
                                    aHeiPx6 = a.heiPx;
                                    var730 = var1029 < var1077 + a.heiPx * 0.5;
                                } else {
                                    var730 = false;
                                }
                            }
                        } else {
                            if (a.isCircle) {
                                if (a.relativeTo == null) {
                                    var1087 = a.x;
                                } else {
                                    aRelativeTo67 = a.relativeTo;
                                    cx24 = aRelativeTo67.cx;
                                    cx25 = aRelativeTo67.cx;
                                    xr13 = aRelativeTo67.xr;
                                    var1092 = cx25 + aRelativeTo67.xr;
                                    aRelativeTo68 = a.relativeTo;
                                    var1087 = var1092 * 24.0 + a.x * a.relativeTo.dir;
                                }
                                if (a.relativeTo == null) {
                                    var1103 = a.y;
                                } else {
                                    aRelativeTo69 = a.relativeTo;
                                    if (a.relativeTo.affects[0].length > 0) {
                                        aRelativeTo70 = a.relativeTo;
                                        cy46 = aRelativeTo70.cy;
                                        cy47 = aRelativeTo70.cy;
                                        yr24 = aRelativeTo70.yr;
                                        var1117 = cy47 + aRelativeTo70.yr;
                                        aRelativeTo71 = a.relativeTo;
                                        var1103 = var1117 * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        aRelativeTo72 = a.relativeTo;
                                        cy48 = aRelativeTo72.cy;
                                        cy49 = aRelativeTo72.cy;
                                        yr25 = aRelativeTo72.yr;
                                        var1131 = cy49 + aRelativeTo72.yr;
                                        hei13 = aRelativeTo72.hei;
                                        var1103 = var1131 * 24.0 - aRelativeTo72.hei * 0.5 + a.y;
                                    }
                                }
                                entityCx9 = entity.cx;
                                entityCx10 = entity.cx;
                                entityXr5 = entity.xr;
                                var1145 = (entityCx10 + entity.xr) * 24.0;
                                entityCy9 = entity.cy;
                                entityCy10 = entity.cy;
                                entityYr5 = entity.yr;
                                var1151 = (entityCy10 + entity.yr) * 24.0;
                                entityHei9 = entity.hei;
                                var1155 = var1151 - entity.hei * 0.5;
                                aWidPx17 = a.widPx;
                                var1169 = a.widPx / 24.0 * 24.0 * 0.5;
                                entityRadius5 = entity.radius;
                                var1171 = var1169 + entity.radius;
                                aWidPx18 = a.widPx;
                                var1174 = a.widPx / 24.0;
                                entityRadius6 = entity.radius;
                                var730 = (var1087 - var1145) * (var1087 - var1145) + (var1103 - var1155) * (var1103 - var1155) <= var1171 * (var1174 * 24.0 * 0.5 + entity.radius);
                            } else {
                                if (a.relativeTo == null) {
                                    var1185 = a.x;
                                } else {
                                    aRelativeTo73 = a.relativeTo;
                                    cx26 = aRelativeTo73.cx;
                                    cx27 = aRelativeTo73.cx;
                                    xr14 = aRelativeTo73.xr;
                                    var1190 = cx27 + aRelativeTo73.xr;
                                    aRelativeTo74 = a.relativeTo;
                                    var1185 = var1190 * 24.0 + a.x * a.relativeTo.dir;
                                }
                                entityCx11 = entity.cx;
                                entityCx12 = entity.cx;
                                entityXr6 = entity.xr;
                                var1204 = (entityCx12 + entity.xr) * 24.0;
                                aWidPx19 = a.widPx;
                                var1208 = var1185 - a.widPx * 0.5;
                                entityRadius7 = entity.radius;
                                if (var1204 >= var1208 - entity.radius * 0.75) {
                                    if (a.relativeTo == null) {
                                        var1215 = a.x;
                                    } else {
                                        aRelativeTo75 = a.relativeTo;
                                        cx28 = aRelativeTo75.cx;
                                        cx29 = aRelativeTo75.cx;
                                        xr15 = aRelativeTo75.xr;
                                        var1220 = cx29 + aRelativeTo75.xr;
                                        aRelativeTo76 = a.relativeTo;
                                        var1215 = var1220 * 24.0 + a.x * a.relativeTo.dir;
                                    }
                                    entityCx13 = entity.cx;
                                    entityCx14 = entity.cx;
                                    entityXr7 = entity.xr;
                                    var1232 = entityCx14 + entity.xr;
                                    aWidPx20 = a.widPx;
                                    var1238 = var1215 + a.widPx * 0.5;
                                    entityRadius8 = entity.radius;
                                    var1243 = var1232 * 24.0 < var1238 + entity.radius * 0.75;
                                } else {
                                    var1243 = false;
                                }
                                if (var1243) {
                                    if (a.relativeTo == null) {
                                        var1246 = a.y;
                                    } else {
                                        aRelativeTo77 = a.relativeTo;
                                        if (a.relativeTo.affects[0].length > 0) {
                                            aRelativeTo78 = a.relativeTo;
                                            cy50 = aRelativeTo78.cy;
                                            cy51 = aRelativeTo78.cy;
                                            yr26 = aRelativeTo78.yr;
                                            var1260 = cy51 + aRelativeTo78.yr;
                                            aRelativeTo79 = a.relativeTo;
                                            var1246 = var1260 * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                        } else {
                                            aRelativeTo80 = a.relativeTo;
                                            cy52 = aRelativeTo80.cy;
                                            cy53 = aRelativeTo80.cy;
                                            yr27 = aRelativeTo80.yr;
                                            var1274 = cy53 + aRelativeTo80.yr;
                                            hei14 = aRelativeTo80.hei;
                                            var1246 = var1274 * 24.0 - aRelativeTo80.hei * 0.5 + a.y;
                                        }
                                    }
                                    entityCy11 = entity.cy;
                                    entityCy12 = entity.cy;
                                    entityYr6 = entity.yr;
                                    var1288 = (entityCy12 + entity.yr) * 24.0;
                                    entityHei10 = entity.hei;
                                    var1292 = var1288 - entity.hei * 0.5;
                                    aHeiPx7 = a.heiPx;
                                    var1296 = var1246 - a.heiPx * 0.5;
                                    entityRadius9 = entity.radius;
                                    var1301 = var1292 >= var1296 - entity.radius * 0.75;
                                } else {
                                    var1301 = false;
                                }
                                if (var1301) {
                                    if (a.relativeTo == null) {
                                        var1304 = a.y;
                                    } else {
                                        aRelativeTo81 = a.relativeTo;
                                        if (a.relativeTo.affects[0].length > 0) {
                                            aRelativeTo82 = a.relativeTo;
                                            cy54 = aRelativeTo82.cy;
                                            cy55 = aRelativeTo82.cy;
                                            yr28 = aRelativeTo82.yr;
                                            var1318 = cy55 + aRelativeTo82.yr;
                                            aRelativeTo83 = a.relativeTo;
                                            var1304 = var1318 * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                        } else {
                                            aRelativeTo84 = a.relativeTo;
                                            cy56 = aRelativeTo84.cy;
                                            cy57 = aRelativeTo84.cy;
                                            yr29 = aRelativeTo84.yr;
                                            var1332 = cy57 + aRelativeTo84.yr;
                                            hei15 = aRelativeTo84.hei;
                                            var1304 = var1332 * 24.0 - aRelativeTo84.hei * 0.5 + a.y;
                                        }
                                    }
                                    entityCy13 = entity.cy;
                                    entityCy14 = entity.cy;
                                    entityYr7 = entity.yr;
                                    var1346 = (entityCy14 + entity.yr) * 24.0;
                                    entityHei11 = entity.hei;
                                    var1350 = var1346 - entity.hei * 0.5;
                                    aHeiPx8 = a.heiPx;
                                    var1354 = var1304 + a.heiPx * 0.5;
                                    entityRadius10 = entity.radius;
                                    var730 = var1350 < var1354 + entity.radius * 0.75;
                                } else {
                                    var730 = false;
                                }
                            }
                        }
                    } else {
                        var730 = false;
                    }
                } else {
                    var730 = false;
                }
                if (var730) {
                    this.onTouchEntity(entity);
                }
            }
        }
        if (this.applyOnTouchOtherMobsMethod) {
            for (e1 in pr.Game.ME.curLevel.teamMob.members) {
                owner3 = this.owner;
                if (e1 != (cast this.owner : en.Mob)) {
                    if (e1 != this.owner && e1.life > 0 && a != null) {
                        if (e1.life > 0 && !e1.destroyed) {
                            if (e1.useRectHitbox) {
                                if (a.isCircle) {
                                    if (a.relativeTo == null) {
                                        var1386 = a.x;
                                    } else {
                                        aRelativeTo85 = a.relativeTo;
                                        cx30 = aRelativeTo85.cx;
                                        cx31 = aRelativeTo85.cx;
                                        xr16 = aRelativeTo85.xr;
                                        var1393 = (cx31 + aRelativeTo85.xr) * 24.0;
                                        aRelativeTo86 = a.relativeTo;
                                        var1386 = var1393 + a.x * a.relativeTo.dir;
                                    }
                                    e1Cx15 = e1.cx;
                                    e1Cx16 = e1.cx;
                                    e1Xr8 = e1.xr;
                                    var1404 = (e1Cx16 + e1.xr) * 24.0;
                                    e1Radius11 = e1.radius;
                                    var1406 = var1404 - e1.radius;
                                    aWidPx21 = a.widPx;
                                    if (var1386 >= var1406 - a.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                        if (a.relativeTo == null) {
                                            var1418 = a.x;
                                        } else {
                                            aRelativeTo87 = a.relativeTo;
                                            cx32 = aRelativeTo87.cx;
                                            cx33 = aRelativeTo87.cx;
                                            xr17 = aRelativeTo87.xr;
                                            var1425 = (cx33 + aRelativeTo87.xr) * 24.0;
                                            aRelativeTo88 = a.relativeTo;
                                            var1418 = var1425 + a.x * a.relativeTo.dir;
                                        }
                                        e1Cx17 = e1.cx;
                                        e1Cx18 = e1.cx;
                                        e1Xr9 = e1.xr;
                                        var1436 = (e1Cx18 + e1.xr) * 24.0;
                                        e1Radius12 = e1.radius;
                                        var1438 = var1436 + e1.radius;
                                        aWidPx22 = a.widPx;
                                        var1449 = var1418 < var1438 + a.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                    } else {
                                        var1449 = false;
                                    }
                                    if (var1449) {
                                        if (a.relativeTo == null) {
                                            var1451 = a.y;
                                        } else {
                                            aRelativeTo89 = a.relativeTo;
                                            if (a.relativeTo.affects[0].length > 0) {
                                                aRelativeTo90 = a.relativeTo;
                                                cy58 = aRelativeTo90.cy;
                                                cy59 = aRelativeTo90.cy;
                                                yr30 = aRelativeTo90.yr;
                                                var1467 = (cy59 + aRelativeTo90.yr) * 24.0;
                                                aRelativeTo91 = a.relativeTo;
                                                var1451 = var1467 - a.relativeTo.hei * 0.5 + a.y;
                                            } else {
                                                aRelativeTo92 = a.relativeTo;
                                                cy60 = aRelativeTo92.cy;
                                                cy61 = aRelativeTo92.cy;
                                                yr31 = aRelativeTo92.yr;
                                                var1480 = (cy61 + aRelativeTo92.yr) * 24.0;
                                                hei16 = aRelativeTo92.hei;
                                                var1451 = var1480 - aRelativeTo92.hei * 0.5 + a.y;
                                            }
                                        }
                                        e1Cy15 = e1.cy;
                                        e1Cy16 = e1.cy;
                                        e1Yr8 = e1.yr;
                                        var1491 = (e1Cy16 + e1.yr) * 24.0;
                                        e1Hei12 = e1.hei;
                                        var1495 = var1491 - e1.hei * 0.5;
                                        e1Hei13 = e1.hei;
                                        var1499 = var1495 - e1.hei * 0.5;
                                        aWidPx23 = a.widPx;
                                        var1510 = var1451 >= var1499 - a.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                    } else {
                                        var1510 = false;
                                    }
                                    if (var1510) {
                                        if (a.relativeTo == null) {
                                            var1512 = a.y;
                                        } else {
                                            aRelativeTo93 = a.relativeTo;
                                            if (a.relativeTo.affects[0].length > 0) {
                                                aRelativeTo94 = a.relativeTo;
                                                cy62 = aRelativeTo94.cy;
                                                cy63 = aRelativeTo94.cy;
                                                yr32 = aRelativeTo94.yr;
                                                var1528 = (cy63 + aRelativeTo94.yr) * 24.0;
                                                aRelativeTo95 = a.relativeTo;
                                                var1512 = var1528 - a.relativeTo.hei * 0.5 + a.y;
                                            } else {
                                                aRelativeTo96 = a.relativeTo;
                                                cy64 = aRelativeTo96.cy;
                                                cy65 = aRelativeTo96.cy;
                                                yr33 = aRelativeTo96.yr;
                                                var1541 = (cy65 + aRelativeTo96.yr) * 24.0;
                                                hei17 = aRelativeTo96.hei;
                                                var1512 = var1541 - aRelativeTo96.hei * 0.5 + a.y;
                                            }
                                        }
                                        e1Cy17 = e1.cy;
                                        e1Cy18 = e1.cy;
                                        e1Yr9 = e1.yr;
                                        var1552 = (e1Cy18 + e1.yr) * 24.0;
                                        e1Hei14 = e1.hei;
                                        var1556 = var1552 - e1.hei * 0.5;
                                        e1Hei15 = e1.hei;
                                        var1560 = var1556 + e1.hei * 0.5;
                                        aWidPx24 = a.widPx;
                                        var1382 = var1512 < var1560 + a.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                    } else {
                                        var1382 = false;
                                    }
                                } else {
                                    if (a.relativeTo == null) {
                                        var1574 = a.x;
                                    } else {
                                        aRelativeTo97 = a.relativeTo;
                                        cx34 = aRelativeTo97.cx;
                                        cx35 = aRelativeTo97.cx;
                                        xr18 = aRelativeTo97.xr;
                                        var1581 = (cx35 + aRelativeTo97.xr) * 24.0;
                                        aRelativeTo98 = a.relativeTo;
                                        var1574 = var1581 + a.x * a.relativeTo.dir;
                                    }
                                    e1Cx19 = e1.cx;
                                    e1Cx20 = e1.cx;
                                    e1Xr10 = e1.xr;
                                    var1592 = (e1Cx20 + e1.xr) * 24.0;
                                    e1Radius13 = e1.radius;
                                    var1594 = var1592 - e1.radius;
                                    aWidPx25 = a.widPx;
                                    if (var1574 >= var1594 - a.widPx * 0.5) {
                                        if (a.relativeTo == null) {
                                            var1600 = a.x;
                                        } else {
                                            aRelativeTo99 = a.relativeTo;
                                            cx36 = aRelativeTo99.cx;
                                            cx37 = aRelativeTo99.cx;
                                            xr19 = aRelativeTo99.xr;
                                            var1607 = (cx37 + aRelativeTo99.xr) * 24.0;
                                            aRelativeTo100 = a.relativeTo;
                                            var1600 = var1607 + a.x * a.relativeTo.dir;
                                        }
                                        e1Cx21 = e1.cx;
                                        e1Cx22 = e1.cx;
                                        e1Xr11 = e1.xr;
                                        var1618 = (e1Cx22 + e1.xr) * 24.0;
                                        e1Radius14 = e1.radius;
                                        var1620 = var1618 + e1.radius;
                                        aWidPx26 = a.widPx;
                                        var1625 = var1600 < var1620 + a.widPx * 0.5;
                                    } else {
                                        var1625 = false;
                                    }
                                    if (var1625) {
                                        if (a.relativeTo == null) {
                                            var1627 = a.y;
                                        } else {
                                            aRelativeTo101 = a.relativeTo;
                                            if (a.relativeTo.affects[0].length > 0) {
                                                aRelativeTo102 = a.relativeTo;
                                                cy66 = aRelativeTo102.cy;
                                                cy67 = aRelativeTo102.cy;
                                                yr34 = aRelativeTo102.yr;
                                                var1643 = (cy67 + aRelativeTo102.yr) * 24.0;
                                                aRelativeTo103 = a.relativeTo;
                                                var1627 = var1643 - a.relativeTo.hei * 0.5 + a.y;
                                            } else {
                                                aRelativeTo104 = a.relativeTo;
                                                cy68 = aRelativeTo104.cy;
                                                cy69 = aRelativeTo104.cy;
                                                yr35 = aRelativeTo104.yr;
                                                var1656 = (cy69 + aRelativeTo104.yr) * 24.0;
                                                hei18 = aRelativeTo104.hei;
                                                var1627 = var1656 - aRelativeTo104.hei * 0.5 + a.y;
                                            }
                                        }
                                        e1Cy19 = e1.cy;
                                        e1Cy20 = e1.cy;
                                        e1Yr10 = e1.yr;
                                        var1667 = (e1Cy20 + e1.yr) * 24.0;
                                        e1Hei16 = e1.hei;
                                        var1671 = var1667 - e1.hei * 0.5;
                                        e1Hei17 = e1.hei;
                                        var1675 = var1671 - e1.hei * 0.5;
                                        aHeiPx9 = a.heiPx;
                                        var1680 = var1627 >= var1675 - a.heiPx * 0.5;
                                    } else {
                                        var1680 = false;
                                    }
                                    if (var1680) {
                                        if (a.relativeTo == null) {
                                            var1682 = a.y;
                                        } else {
                                            aRelativeTo105 = a.relativeTo;
                                            if (a.relativeTo.affects[0].length > 0) {
                                                aRelativeTo106 = a.relativeTo;
                                                cy70 = aRelativeTo106.cy;
                                                cy71 = aRelativeTo106.cy;
                                                yr36 = aRelativeTo106.yr;
                                                var1698 = (cy71 + aRelativeTo106.yr) * 24.0;
                                                aRelativeTo107 = a.relativeTo;
                                                var1682 = var1698 - a.relativeTo.hei * 0.5 + a.y;
                                            } else {
                                                aRelativeTo108 = a.relativeTo;
                                                cy72 = aRelativeTo108.cy;
                                                cy73 = aRelativeTo108.cy;
                                                yr37 = aRelativeTo108.yr;
                                                var1711 = (cy73 + aRelativeTo108.yr) * 24.0;
                                                hei19 = aRelativeTo108.hei;
                                                var1682 = var1711 - aRelativeTo108.hei * 0.5 + a.y;
                                            }
                                        }
                                        e1Cy21 = e1.cy;
                                        e1Cy22 = e1.cy;
                                        e1Yr11 = e1.yr;
                                        var1722 = (e1Cy22 + e1.yr) * 24.0;
                                        e1Hei18 = e1.hei;
                                        var1726 = var1722 - e1.hei * 0.5;
                                        e1Hei19 = e1.hei;
                                        var1730 = var1726 + e1.hei * 0.5;
                                        aHeiPx10 = a.heiPx;
                                        var1382 = var1682 < var1730 + a.heiPx * 0.5;
                                    } else {
                                        var1382 = false;
                                    }
                                }
                            } else {
                                if (a.isCircle) {
                                    if (a.relativeTo == null) {
                                        var1740 = a.x;
                                    } else {
                                        aRelativeTo109 = a.relativeTo;
                                        cx38 = aRelativeTo109.cx;
                                        cx39 = aRelativeTo109.cx;
                                        xr20 = aRelativeTo109.xr;
                                        var1745 = cx39 + aRelativeTo109.xr;
                                        aRelativeTo110 = a.relativeTo;
                                        var1740 = var1745 * 24.0 + a.x * a.relativeTo.dir;
                                    }
                                    if (a.relativeTo == null) {
                                        var1756 = a.y;
                                    } else {
                                        aRelativeTo111 = a.relativeTo;
                                        if (a.relativeTo.affects[0].length > 0) {
                                            aRelativeTo112 = a.relativeTo;
                                            cy74 = aRelativeTo112.cy;
                                            cy75 = aRelativeTo112.cy;
                                            yr38 = aRelativeTo112.yr;
                                            var1770 = cy75 + aRelativeTo112.yr;
                                            aRelativeTo113 = a.relativeTo;
                                            var1756 = var1770 * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                        } else {
                                            aRelativeTo114 = a.relativeTo;
                                            cy76 = aRelativeTo114.cy;
                                            cy77 = aRelativeTo114.cy;
                                            yr39 = aRelativeTo114.yr;
                                            var1784 = cy77 + aRelativeTo114.yr;
                                            hei20 = aRelativeTo114.hei;
                                            var1756 = var1784 * 24.0 - aRelativeTo114.hei * 0.5 + a.y;
                                        }
                                    }
                                    e1Cx23 = e1.cx;
                                    e1Cx24 = e1.cx;
                                    e1Xr12 = e1.xr;
                                    var1798 = (e1Cx24 + e1.xr) * 24.0;
                                    e1Cy23 = e1.cy;
                                    e1Cy24 = e1.cy;
                                    e1Yr12 = e1.yr;
                                    var1804 = (e1Cy24 + e1.yr) * 24.0;
                                    e1Hei20 = e1.hei;
                                    var1808 = var1804 - e1.hei * 0.5;
                                    aWidPx27 = a.widPx;
                                    var1822 = a.widPx / 24.0 * 24.0 * 0.5;
                                    e1Radius15 = e1.radius;
                                    var1824 = var1822 + e1.radius;
                                    aWidPx28 = a.widPx;
                                    var1827 = a.widPx / 24.0;
                                    e1Radius16 = e1.radius;
                                    var1382 = (var1740 - var1798) * (var1740 - var1798) + (var1756 - var1808) * (var1756 - var1808) <= var1824 * (var1827 * 24.0 * 0.5 + e1.radius);
                                } else {
                                    if (a.relativeTo == null) {
                                        var1838 = a.x;
                                    } else {
                                        aRelativeTo115 = a.relativeTo;
                                        cx40 = aRelativeTo115.cx;
                                        cx41 = aRelativeTo115.cx;
                                        xr21 = aRelativeTo115.xr;
                                        var1843 = cx41 + aRelativeTo115.xr;
                                        aRelativeTo116 = a.relativeTo;
                                        var1838 = var1843 * 24.0 + a.x * a.relativeTo.dir;
                                    }
                                    e1Cx25 = e1.cx;
                                    e1Cx26 = e1.cx;
                                    e1Xr13 = e1.xr;
                                    var1857 = (e1Cx26 + e1.xr) * 24.0;
                                    aWidPx29 = a.widPx;
                                    var1861 = var1838 - a.widPx * 0.5;
                                    e1Radius17 = e1.radius;
                                    if (var1857 >= var1861 - e1.radius * 0.75) {
                                        if (a.relativeTo == null) {
                                            var1868 = a.x;
                                        } else {
                                            aRelativeTo117 = a.relativeTo;
                                            cx42 = aRelativeTo117.cx;
                                            cx43 = aRelativeTo117.cx;
                                            xr22 = aRelativeTo117.xr;
                                            var1873 = cx43 + aRelativeTo117.xr;
                                            aRelativeTo118 = a.relativeTo;
                                            var1868 = var1873 * 24.0 + a.x * a.relativeTo.dir;
                                        }
                                        e1Cx27 = e1.cx;
                                        e1Cx28 = e1.cx;
                                        e1Xr14 = e1.xr;
                                        var1885 = e1Cx28 + e1.xr;
                                        aWidPx30 = a.widPx;
                                        var1891 = var1868 + a.widPx * 0.5;
                                        e1Radius18 = e1.radius;
                                        var1896 = var1885 * 24.0 < var1891 + e1.radius * 0.75;
                                    } else {
                                        var1896 = false;
                                    }
                                    if (var1896) {
                                        if (a.relativeTo == null) {
                                            var1899 = a.y;
                                        } else {
                                            aRelativeTo119 = a.relativeTo;
                                            if (a.relativeTo.affects[0].length > 0) {
                                                aRelativeTo120 = a.relativeTo;
                                                cy78 = aRelativeTo120.cy;
                                                cy79 = aRelativeTo120.cy;
                                                yr40 = aRelativeTo120.yr;
                                                var1913 = cy79 + aRelativeTo120.yr;
                                                aRelativeTo121 = a.relativeTo;
                                                var1899 = var1913 * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                            } else {
                                                aRelativeTo122 = a.relativeTo;
                                                cy80 = aRelativeTo122.cy;
                                                cy81 = aRelativeTo122.cy;
                                                yr41 = aRelativeTo122.yr;
                                                var1927 = cy81 + aRelativeTo122.yr;
                                                hei21 = aRelativeTo122.hei;
                                                var1899 = var1927 * 24.0 - aRelativeTo122.hei * 0.5 + a.y;
                                            }
                                        }
                                        e1Cy25 = e1.cy;
                                        e1Cy26 = e1.cy;
                                        e1Yr13 = e1.yr;
                                        var1941 = (e1Cy26 + e1.yr) * 24.0;
                                        e1Hei21 = e1.hei;
                                        var1945 = var1941 - e1.hei * 0.5;
                                        aHeiPx11 = a.heiPx;
                                        var1949 = var1899 - a.heiPx * 0.5;
                                        e1Radius19 = e1.radius;
                                        var1954 = var1945 >= var1949 - e1.radius * 0.75;
                                    } else {
                                        var1954 = false;
                                    }
                                    if (var1954) {
                                        if (a.relativeTo == null) {
                                            var1957 = a.y;
                                        } else {
                                            aRelativeTo123 = a.relativeTo;
                                            if (a.relativeTo.affects[0].length > 0) {
                                                aRelativeTo124 = a.relativeTo;
                                                cy82 = aRelativeTo124.cy;
                                                cy83 = aRelativeTo124.cy;
                                                yr42 = aRelativeTo124.yr;
                                                var1971 = cy83 + aRelativeTo124.yr;
                                                aRelativeTo125 = a.relativeTo;
                                                var1957 = var1971 * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                            } else {
                                                aRelativeTo126 = a.relativeTo;
                                                cy84 = aRelativeTo126.cy;
                                                cy85 = aRelativeTo126.cy;
                                                yr43 = aRelativeTo126.yr;
                                                var1985 = cy85 + aRelativeTo126.yr;
                                                hei22 = aRelativeTo126.hei;
                                                var1957 = var1985 * 24.0 - aRelativeTo126.hei * 0.5 + a.y;
                                            }
                                        }
                                        e1Cy27 = e1.cy;
                                        e1Cy28 = e1.cy;
                                        e1Yr14 = e1.yr;
                                        var1999 = (e1Cy28 + e1.yr) * 24.0;
                                        e1Hei22 = e1.hei;
                                        var2003 = var1999 - e1.hei * 0.5;
                                        aHeiPx12 = a.heiPx;
                                        var2007 = var1957 + a.heiPx * 0.5;
                                        e1Radius20 = e1.radius;
                                        var1382 = var2003 < var2007 + e1.radius * 0.75;
                                    } else {
                                        var1382 = false;
                                    }
                                }
                            }
                        } else {
                            var1382 = false;
                        }
                    } else {
                        var1382 = false;
                    }
                    if (var1382) {
                        this.onTouchOtherMobs(e1);
                    }
                }
            }
        }
    }

    public override function execute(ratio: Null<Float> = 1.0): Void {
        var cdInst: tool.Cooldown.CdInst;
        if (this.interruptIfCannotUseAnymore && (!this._canUse() || !this._canUseOn((cast this.owner : en.Mob).aTarget))) {
            return;
        }
        var a: tool.Area = this.chargeArea;
        super.execute(ratio);
        this.announced = false;
        this.onChargingArea(a, 1.0);
        this.executeOnArea(a);
        if (!this.ignoreGlobalCD) {
            var ownerCd: tool.Cooldown = this.owner.cd;
            var var35: Float = Math.ffloor((cast 1) * (cast this.owner : en.Mob).multGlobalCD * this.owner.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = ownerCd.fastCheck.get(329252864);
            if (get2 == null || !(var35 < get2.frames) || !false) {
                if (var35 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        ownerCd.cdList.remove(get2);
                        get2.frames = 0.0;
                        ownerCd.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var35;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(329252864, var35);
                        ownerCd.fastCheck.set(329252864, cdInst);
                        ownerCd.cdList.push(cdInst);
                    }
                }
            }
        }
    }

    public function announce(): Void {
        var viewport2: Viewport;
        var headX: Float;
        var headY: Float;
        var var8: Float;
        var var31: Float;
        var var13: Bool;
        this.announced = true;
        if (this.hasAnnounceFx) {
            if (this.owner._level.viewport != null) {
                viewport2 = this.owner._level.viewport;
                headX = this.owner.get_headX();
                headY = this.owner.get_headY();
                var8 = headX - viewport2.x;
                if (((viewport2.wid >> 1) + -25 : Float) >= (var8 < 0.0 ? -var8 : var8)) {
                    var31 = headY - viewport2.y;
                    var13 = (var31 < 0.0 ? -var31 : var31) <= ((viewport2.hei >> 1) + -25 : Float);
                } else {
                    var13 = false;
                }
            } else {
                var13 = true;
            }
            if (var13) {
                this.owner._level.fx.attackAnnounce(this.owner);
            } else {
                this.owner._level.fx.attackAnnounceOutOfScreen(this.owner, null, null, this.owner._level.viewport);
            }
        }
        this.onAnnounce();
    }

    public function onBeforePrepare(): Void {
        this.dynOnBeforePrepare();
    }

    public function needFacing(): Bool {
        return this.dynNeedFacing();
    }

    public function onAnnounce(): Void {
        this.dynOnAnnounce();
    }

    public function onChargingArea(area: tool.Area, ratio: Float): Void {
        this.dynOnChargingArea(area, ratio);
    }

    public function onTouchEntity(e: Entity): Void {
        this.dynOnTouchEntity(e);
    }

    public function onTouchOtherMobs(e: Entity): Void {
        this.dynOnTouchOtherMobs(e);
    }

    public override function update(): Void {
        var owner2: Entity;
        var aTarget2: Entity;
        var dir2: Int;
        var var114: Int;
        var var17: Bool;
        var var138: Float;
        var var145: Float;
        var ownerCd2: tool.Cooldown;
        var ownerCd: tool.Cooldown;
        var var155: Float;
        var var164: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var185: Float;
        var var190: Float;
        if (this.owner.life <= 0) {
            return;
        }
        if (this.chargeF > 0.0 && this.interruptOnNoTarget && (cast this.owner : en.Mob).aTarget == null) {
            super.interrupt();
        }
        if (this.chargeF > 0.0 && !this.allowInAir && !this.owner.cd.fastCheck.exists(39845888)) {
            super.interrupt();
        }
        if (this.chargeF > 0.0 && !this.owner.canUpdate()) {
            super.interrupt();
        }
        super.update();
        if (super.isReady() && !this.manual && this.owner.canUpdate() && (this.allowInAir || this.owner.cd.fastCheck.exists(39845888)) && !this.owner.cd.fastCheck.exists(715128832) && (cast this.owner : en.Mob).aTarget != null && !(cast this.owner : en.Mob).aTarget.destroyed && (cast this.owner : en.Mob).queuedOldSkill == null && this._canUse() && (!(cast this.owner : en.Mob).hasSkillCharging() || this.canCancelOtherSkills) && (!(cast this.owner : en.Mob).aiLocked() || (cast this.owner : en.Mob).hasSkillCharging() && this.canCancelOtherSkills) && (!this.owner.cd.fastCheck.exists(329252864) || this.ignoreGlobalCD) && !this.owner.isUnconscious()) {
            if (this.owner.affects[23].length <= 0) {
                if (this.owner.affects[9].length <= 0 && this.getTouchingAreaFor((cast this.owner : en.Mob).aTarget) != null && this._canUseOn((cast this.owner : en.Mob).aTarget) && !this.hasSanctuaryProtection((cast this.owner : en.Mob).aTarget)) {
                    if (this.needFacing()) {
                        owner2 = this.owner;
                        aTarget2 = (cast this.owner : en.Mob).aTarget;
                        dir2 = owner2.dir;
                        if (aTarget2 == null) {
                            var114 = owner2.dir;
                        } else {
                            var114 = ((aTarget2.cx + aTarget2.xr) * 24.0 < (owner2.cx + owner2.xr) * 24.0 ? -1 : 1);
                        }
                        var17 = dir2 != var114;
                    } else {
                        var17 = false;
                    }
                    if (var17) {
                        (cast this.owner : en.Mob).lookAtDelayed((cast this.owner : en.Mob).aTarget);
                    } else {
                        this.prepareOnOwnerTarget(null, null);
                    }
                }
            }
        }
        if (this.chargeF > 0.0) {
            if (!this.announced) {
                if (this.chargeF > 0.0) {
                    var138 = super.framesToSec(this.chargeF);
                } else {
                    var138 = 0.0;
                }
                if (0.32 * super.getCastSpeed() >= var138) {
                    this.announce();
                }
            }
            if (this.chargeF > 0.0) {
                var145 = super.framesToSec(this.chargeF);
            } else {
                var145 = 0.0;
            }
            if (0.32 + 0.2 >= var145) {
                ownerCd2 = this.owner.cd;
                ownerCd = this.owner.cd;
                if (this.chargeF > 0.0) {
                    var155 = super.framesToSec(this.chargeF);
                } else {
                    var155 = 0.0;
                }
                var164 = Math.ffloor((var155 + 0.2) * ownerCd.baseFps * 1000.0) / 1000.0;
                get2 = ownerCd2.fastCheck.get(580911104);
                if (get2 == null || !(var164 < get2.frames) || !false) {
                    if (var164 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            ownerCd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            ownerCd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var164;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(580911104, var164);
                            ownerCd2.fastCheck.set(580911104, cdInst);
                            ownerCd2.cdList.push(cdInst);
                        }
                    }
                }
            }
            if (this.chargeF <= 0.01) {
                var185 = 1.0;
            } else {
                var190 = 1.0 - this.chargeF / (this.chargeMaxF * this.chargeMul);
                var185 = (var190 < 0.0 ? 0.0 : (var190 > 1.0 ? 1.0 : var190));
            }
            this.onChargingArea(this.chargeArea, var185);
        }
    }

    public function hasSanctuaryProtection(e: Entity): Bool {
        var var6: Room;
        var var8: LevelMap;
        var var11: Room;
        var var17: LevelMap;
        if (e.inSanctuaryRoom((cast this.owner : en.Mob))) {
            var owner2: en.Mob = (cast this.owner : en.Mob);
            if (owner2._level == null) {
                var6 = null;
            } else {
                if (owner2._level == null) {
                    var8 = null;
                } else {
                    var8 = owner2._level.map;
                }
                var6 = var8.getRoomAt(owner2.cx, owner2.cy);
            }
        } else {
            return false;
        }
        if (e._level == null) {
            var11 = null;
        } else {
            if (e._level == null) {
                var17 = null;
            } else {
                var17 = e._level.map;
            }
            var11 = var17.getRoomAt(e.cx, e.cy);
        }
        return var6 != var11;
    }

}
