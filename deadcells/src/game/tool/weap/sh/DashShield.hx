// This file has been completely decompiled.
package tool.weap.sh;

import level.LevelAudio;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
class DashShield extends tool.weap.BaseShield {
    public var dashingF: Float;
    public var frontArea: tool.Area;
    public var dashMul: Float;
    public var hasDashCharged: Bool;
    public var fxColor: Int;

    public function new(o: en.Hero, i: tool.InventItem) {
        this.fxColor = 5202096;
        this.hasDashCharged = false;
        this.dashMul = 1.0;
        super(o, i);
        this.holdAnimId = "blockDashShield";
        this.parryAnimId = "blockEndDashShield";
        this.dashingF = 0.0;
        this.frontArea = new tool.Area(26.400000000000002, null);
        this.frontArea.setRelativePos(this.owner, this.frontArea.widPx / 24.0 * 24.0 * 0.5, 0.0);
    }

    public override function onShieldStartParry(): Void {
        var var36: Float;
        super.onShieldStartParry();
        this.owner.spr.get_anim().play(this.holdAnimId, null, null).stopOnLastFrame();
        var owner2: en.Hero = this.owner;
        var ownerDir: Int = this.owner.dir;
        var propsBump: Float = cast(super.get_curSkillInf().props.bump, Float);
        owner2.bump(ownerDir * propsBump * this.dashMul, 0.0, null);
        this.owner.ignoreGround = null;
        this.owner.unlockControls();
        this.owner.lockControlsS(0.3);
        if (this.owner.moveBlocked()) {
            var36 = 0.0;
        } else {
            var36 = 60.0 * cast(super.get_curSkillInf().props.duration, Float);
        }
        this.dashingF = var36;
        this.owner._level.fx.dash(this.owner, this.owner.dir, this.fxColor);
        this.dashMul = 1.0;
        this.hasDashCharged = false;
        this.fxColor = 5202096;
    }

    public override function onShieldBlock(sourceAtk: tool.atk.AttackData, fullParry: Bool): Void {
        super.onShieldBlock(sourceAtk, fullParry);
        if (fullParry && sourceAtk != null && (sourceAtk.hasTag(18) || sourceAtk.source != null && sourceAtk.carrier == null && !sourceAtk.hasTag(14) && !sourceAtk.hasTag(29))) {
            this.push(sourceAtk.source);
        }
    }

    public function push(e: Entity): Void {
        e.setAffectS(17, 3.0, 0.0, null);
        e.cancelVelocities();
        var ownerDir: Int = this.owner.dir;
        var propsBump: Float = cast(super.get_curSkillInf().props.bump, Float);
        e.bump(ownerDir * propsBump * 0.7, 0.0, null);
    }

    public function cancelDash(): Void {
        this.dashingF = 0.0;
        this.owner.removeAllAffects(96);
    }

    public override function fixedUpdate(): Void {
        var frontArea2: tool.Area;
        var var134: Float;
        var relativeTo4: Entity;
        var cx2: Int;
        var cx3: Float;
        var xr2: Float;
        var var140: Float;
        var relativeTo2: Entity;
        var eCx: Int;
        var eCx2: Float;
        var eXr: Float;
        var var149: Float;
        var eRadius: Float;
        var var151: Float;
        var widPx2: Float;
        var var162: Float;
        var relativeTo5: Entity;
        var cx4: Int;
        var cx5: Float;
        var xr3: Float;
        var var169: Float;
        var relativeTo6: Entity;
        var eCx3: Int;
        var eCx4: Float;
        var eXr2: Float;
        var var180: Float;
        var eRadius2: Float;
        var var182: Float;
        var widPx3: Float;
        var var32: Bool;
        var var193: Float;
        var relativeTo7: Entity;
        var relativeTo8: Entity;
        var cy2: Int;
        var cy3: Float;
        var yr2: Float;
        var var208: Float;
        var relativeTo9: Entity;
        var relativeTo10: Entity;
        var cy4: Int;
        var cy5: Float;
        var yr3: Float;
        var var221: Float;
        var hei2: Float;
        var eCy: Int;
        var eCy2: Float;
        var eYr: Float;
        var var232: Float;
        var eHei: Float;
        var var236: Float;
        var eHei2: Float;
        var var240: Float;
        var widPx4: Float;
        var var34: Bool;
        var var252: Float;
        var relativeTo11: Entity;
        var relativeTo12: Entity;
        var cy6: Int;
        var cy7: Float;
        var yr4: Float;
        var var268: Float;
        var relativeTo13: Entity;
        var relativeTo14: Entity;
        var cy8: Int;
        var cy9: Float;
        var yr5: Float;
        var var281: Float;
        var hei3: Float;
        var eCy3: Int;
        var eCy4: Float;
        var eYr2: Float;
        var var292: Float;
        var eHei3: Float;
        var var296: Float;
        var eHei4: Float;
        var var300: Float;
        var widPx5: Float;
        var var130: Bool;
        var var314: Float;
        var relativeTo15: Entity;
        var cx6: Int;
        var cx7: Float;
        var xr4: Float;
        var var321: Float;
        var relativeTo16: Entity;
        var eCx5: Int;
        var eCx6: Float;
        var eXr3: Float;
        var var332: Float;
        var eRadius3: Float;
        var var334: Float;
        var widPx6: Float;
        var var340: Float;
        var relativeTo17: Entity;
        var cx8: Int;
        var cx9: Float;
        var xr5: Float;
        var var347: Float;
        var relativeTo18: Entity;
        var eCx7: Int;
        var eCx8: Float;
        var eXr4: Float;
        var var358: Float;
        var eRadius4: Float;
        var var360: Float;
        var widPx7: Float;
        var var365: Bool;
        var var367: Float;
        var relativeTo19: Entity;
        var relativeTo20: Entity;
        var cy10: Int;
        var cy11: Float;
        var yr6: Float;
        var var383: Float;
        var relativeTo21: Entity;
        var relativeTo22: Entity;
        var cy12: Int;
        var cy13: Float;
        var yr7: Float;
        var var396: Float;
        var hei4: Float;
        var eCy5: Int;
        var eCy6: Float;
        var eYr3: Float;
        var var407: Float;
        var eHei5: Float;
        var var411: Float;
        var eHei6: Float;
        var var415: Float;
        var heiPx2: Float;
        var var420: Bool;
        var var422: Float;
        var relativeTo23: Entity;
        var relativeTo24: Entity;
        var cy14: Int;
        var cy15: Float;
        var yr8: Float;
        var var438: Float;
        var relativeTo25: Entity;
        var relativeTo26: Entity;
        var cy16: Int;
        var cy17: Float;
        var yr9: Float;
        var var451: Float;
        var hei5: Float;
        var eCy7: Int;
        var eCy8: Float;
        var eYr4: Float;
        var var462: Float;
        var eHei7: Float;
        var var466: Float;
        var eHei8: Float;
        var var470: Float;
        var heiPx3: Float;
        var var480: Float;
        var relativeTo27: Entity;
        var cx10: Int;
        var cx11: Float;
        var xr6: Float;
        var var485: Float;
        var relativeTo28: Entity;
        var var496: Float;
        var relativeTo29: Entity;
        var relativeTo30: Entity;
        var cy18: Int;
        var cy19: Float;
        var yr10: Float;
        var var510: Float;
        var relativeTo31: Entity;
        var relativeTo32: Entity;
        var cy20: Int;
        var cy21: Float;
        var yr11: Float;
        var var524: Float;
        var hei6: Float;
        var eCx9: Int;
        var eCx10: Float;
        var eXr5: Float;
        var var538: Float;
        var eCy9: Int;
        var eCy10: Float;
        var eYr5: Float;
        var var544: Float;
        var eHei9: Float;
        var var548: Float;
        var widPx8: Float;
        var var561: Float;
        var eRadius5: Float;
        var var563: Float;
        var widPx9: Float;
        var var565: Float;
        var eRadius6: Float;
        var var576: Float;
        var relativeTo33: Entity;
        var cx12: Int;
        var cx13: Float;
        var xr7: Float;
        var var581: Float;
        var relativeTo34: Entity;
        var eCx11: Int;
        var eCx12: Float;
        var eXr6: Float;
        var var595: Float;
        var widPx10: Float;
        var var599: Float;
        var eRadius7: Float;
        var var606: Float;
        var relativeTo35: Entity;
        var cx14: Int;
        var cx15: Float;
        var xr8: Float;
        var var611: Float;
        var relativeTo36: Entity;
        var eCx13: Int;
        var eCx14: Float;
        var eXr7: Float;
        var var623: Float;
        var widPx11: Float;
        var var629: Float;
        var eRadius8: Float;
        var var634: Bool;
        var var637: Float;
        var relativeTo37: Entity;
        var relativeTo38: Entity;
        var cy22: Int;
        var cy23: Float;
        var yr12: Float;
        var var651: Float;
        var relativeTo39: Entity;
        var relativeTo40: Entity;
        var cy24: Int;
        var cy25: Float;
        var yr13: Float;
        var var665: Float;
        var hei7: Float;
        var eCy11: Int;
        var eCy12: Float;
        var eYr6: Float;
        var var679: Float;
        var eHei10: Float;
        var var683: Float;
        var heiPx4: Float;
        var var687: Float;
        var eRadius9: Float;
        var var692: Bool;
        var var695: Float;
        var relativeTo41: Entity;
        var relativeTo42: Entity;
        var cy26: Int;
        var cy27: Float;
        var yr14: Float;
        var var709: Float;
        var relativeTo43: Entity;
        var relativeTo44: Entity;
        var cy28: Int;
        var cy29: Float;
        var yr15: Float;
        var var723: Float;
        var hei8: Float;
        var eCy13: Int;
        var eCy14: Float;
        var eYr7: Float;
        var var737: Float;
        var eHei11: Float;
        var var741: Float;
        var heiPx5: Float;
        var var745: Float;
        var eRadius10: Float;
        var item2: tool.InventItem;
        var item3: tool.InventItem;
        var relevantTierFor: Int;
        var e1: tool.Team.TeamIterator;
        var var757: tool.Team;
        var e2: Entity;
        var e2CanBeHit: Bool;
        var owner2: en.Hero;
        var var762: Int;
        var cx16: Int;
        var cx17: Float;
        var xr9: Float;
        var var766: Float;
        var e2Cx: Int;
        var e2Cx2: Float;
        var e2Xr: Float;
        var var776: Bool;
        var owner5: en.Hero;
        var var778: Bool;
        var var780: Float;
        var cx18: Int;
        var cx19: Float;
        var xr10: Float;
        var var786: Float;
        var cy30: Int;
        var cy31: Float;
        var yr16: Float;
        var var792: Float;
        var hei9: Float;
        var var796: Float;
        var e2Cx3: Int;
        var e2Cx4: Float;
        var e2Xr2: Float;
        var var802: Float;
        var e2Cy: Int;
        var e2Cy2: Float;
        var e2Yr: Float;
        var var808: Float;
        var e2Hei: Float;
        var var811: Float;
        var e2Radius: Float;
        var var822: Float;
        var e2Radius2: Float;
        var e2Affects: Array<Dynamic>;
        var owner6: en.Hero;
        var e2Dir: Int;
        var var837: Int;
        var e2Cx5: Int;
        var e2Cx6: Float;
        var e2Xr3: Float;
        var var841: Float;
        var cx20: Int;
        var cx21: Float;
        var xr11: Float;
        var var850: Bool;
        var owner7: en.Hero;
        var is2: Bool;
        var var49: Bool;
        var var48: LevelMap;
        var e2Cx7: Int;
        var e2Cy3: Int;
        var wid2: Int;
        var e2Cx8: Int;
        var var874: Int;
        var e2Cy4: Int;
        var var885: Bool;
        var cx22: Int;
        var cx23: Float;
        var xr12: Float;
        var var894: Int;
        var cy32: Int;
        var cy33: Float;
        var yr17: Float;
        var var900: Float;
        var hei10: Float;
        var var907: Int;
        var e2Cx9: Int;
        var e2Cx10: Float;
        var e2Xr4: Float;
        var var916: Int;
        var e2Cy5: Int;
        var e2Cy6: Float;
        var e2Yr2: Float;
        var var922: Float;
        var e2Hei2: Float;
        var var929: Int;
        var var930: Int;
        var var57: Int;
        var var58: Int;
        var var59: Int;
        var var932: LevelMap;
        var wid3: Int;
        var var951: Bool;
        var wid5: Int;
        var var51: LevelMap;
        var var970: Array<Int>;
        var var971: Int;
        var var973: Int;
        var var975: Int;
        var var65: Bool;
        var var1018: LevelMap;
        var var1020: Int;
        var wid6: Int;
        var var1023: Int;
        var var67: Bool;
        var fastSpots2: Array<SpotFlags>;
        var var68: SpotFlags;
        var var1031: Int;
        var var1037: LevelMap;
        var wid7: Int;
        var var1059: Bool;
        var wid8: Int;
        var var63: LevelMap;
        var var1078: Array<Int>;
        var var1079: Int;
        var var1081: Int;
        var var1083: Int;
        var var69: Bool;
        var var1128: LevelMap;
        var var1130: Int;
        var wid9: Int;
        var var1133: Int;
        var var70: Bool;
        var fastSpots3: Array<SpotFlags>;
        var var1138: SpotFlags;
        var var1142: Int;
        var var1147: Bool;
        var var1150: Int;
        var var1151: Int;
        var var1153: Int;
        var var1155: Int;
        var var1156: Bool;
        var var1157: Int;
        var var1158: Int;
        var var1159: Int;
        var var1160: Int;
        var var1162: Int;
        var var1166: Int;
        var var74: Int;
        var var75: Int;
        var var1167: Bool;
        var var77: Int;
        var var1170: LevelMap;
        var wid4: Int;
        var var1189: Bool;
        var wid10: Int;
        var var1203: LevelMap;
        var var1209: Array<Int>;
        var var1210: Int;
        var var1212: Int;
        var var1214: Int;
        var var83: Bool;
        var var1257: LevelMap;
        var var1259: Int;
        var wid11: Int;
        var var1262: Int;
        var var85: Bool;
        var fastSpots4: Array<SpotFlags>;
        var var1267: SpotFlags;
        var var1271: Int;
        var var1277: Int;
        var var1283: Int;
        var var1286: LevelMap;
        var wid12: Int;
        var var1308: Bool;
        var wid13: Int;
        var var1322: LevelMap;
        var var1328: Array<Int>;
        var var1329: Int;
        var var1331: Int;
        var var1333: Int;
        var var1377: Bool;
        var var1379: LevelMap;
        var var1381: Int;
        var wid14: Int;
        var var1384: Int;
        var var1387: Bool;
        var fastSpots5: Array<SpotFlags>;
        var var1390: SpotFlags;
        var var1394: Int;
        var var1400: Int;
        var var1404: Int;
        var var1405: Int;
        var var1406: Int;
        var var1407: Int;
        var var86: ((Int, Int) -> Bool);
        var var1411: Int;
        var var1412: Int;
        var var1414: Int;
        var var1416: Int;
        var var1417: Bool;
        var var1418: Int;
        var var1419: Int;
        var var1420: Int;
        var var1421: Int;
        var var1425: Int;
        var var1429: Int;
        var var1430: Int;
        var var1431: Int;
        var var1432: Bool;
        var var1435: Int;
        var var1437: Bool;
        var var1439: Int;
        var var1445: Int;
        var var1447: Bool;
        var var1449: Int;
        var owner8: en.Hero;
        var ownerCd2: tool.Cooldown;
        var var1457: Int;
        var var1460: Int;
        var owner9: en.Hero;
        var ownerCd: tool.Cooldown;
        var baseFps2: Float;
        var var1464: Float;
        var fastCheck2: haxe.ds.IntMap<Dynamic>;
        var exists2: Bool;
        var var1467: Bool;
        var var1470: Float;
        var var1472: Float;
        var fastCheck3: haxe.ds.IntMap<Dynamic>;
        var get2: Dynamic;
        var var88: tool.Cooldown.CdInst;
        var cdList2: Array<tool.Cooldown.CdInst>;
        var cdInst: tool.Cooldown.CdInst;
        var fastCheck4: haxe.ds.IntMap<Dynamic>;
        var a: tool.atk.AttackData;
        var owner10: en.Hero;
        var lAudio2: LevelAudio;
        var loader: hxd.res.Loader;
        var loadCache2: hxd.res.Resource;
        var owner11: en.Hero;
        var owner12: en.Hero;
        var owner3: en.Hero;
        var fx2: Fx;
        var cx24: Int;
        var cx25: Float;
        var xr13: Float;
        var var1500: Float;
        var cy34: Int;
        var cy35: Float;
        var yr18: Float;
        var var1506: Float;
        var hei11: Float;
        var var1511: Float;
        var owner13: en.Hero;
        var diminishingFactor: Float;
        var dashingF2: Float;
        var var1528: Float;
        var owner14: en.Hero;
        var bdx2: Float;
        var var106: Null<Int>;
        var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; };
        var var1547: Bool;
        var frontArea3: tool.Area;
        var var1589: Float;
        var relativeTo45: Entity;
        var cx26: Int;
        var cx27: Float;
        var xr14: Float;
        var var1596: Float;
        var relativeTo3: Entity;
        var entityCx: Int;
        var entityCx2: Float;
        var entityXr: Float;
        var var1606: Float;
        var entityRadius: Float;
        var var1608: Float;
        var widPx12: Float;
        var var1620: Float;
        var relativeTo46: Entity;
        var cx28: Int;
        var cx29: Float;
        var xr15: Float;
        var var1627: Float;
        var relativeTo47: Entity;
        var entityCx3: Int;
        var entityCx4: Float;
        var entityXr2: Float;
        var var1638: Float;
        var entityRadius2: Float;
        var var1640: Float;
        var widPx13: Float;
        var var1651: Bool;
        var var1653: Float;
        var relativeTo48: Entity;
        var relativeTo49: Entity;
        var cy36: Int;
        var cy37: Float;
        var yr19: Float;
        var var1669: Float;
        var relativeTo50: Entity;
        var relativeTo51: Entity;
        var cy38: Int;
        var cy39: Float;
        var yr20: Float;
        var var1682: Float;
        var hei12: Float;
        var entityCy: Int;
        var entityCy2: Float;
        var entityYr: Float;
        var var1693: Float;
        var entityHei: Float;
        var var1697: Float;
        var entityHei2: Float;
        var var1701: Float;
        var widPx14: Float;
        var var1712: Bool;
        var var1714: Float;
        var relativeTo52: Entity;
        var relativeTo53: Entity;
        var cy40: Int;
        var cy41: Float;
        var yr21: Float;
        var var1730: Float;
        var relativeTo54: Entity;
        var relativeTo55: Entity;
        var cy42: Int;
        var cy43: Float;
        var yr22: Float;
        var var1743: Float;
        var hei13: Float;
        var entityCy3: Int;
        var entityCy4: Float;
        var entityYr2: Float;
        var var1754: Float;
        var entityHei3: Float;
        var var1758: Float;
        var entityHei4: Float;
        var var1762: Float;
        var widPx15: Float;
        var var1585: Bool;
        var var1776: Float;
        var relativeTo56: Entity;
        var cx30: Int;
        var cx31: Float;
        var xr16: Float;
        var var1783: Float;
        var relativeTo57: Entity;
        var entityCx5: Int;
        var entityCx6: Float;
        var entityXr3: Float;
        var var1794: Float;
        var entityRadius3: Float;
        var var1796: Float;
        var widPx16: Float;
        var var1802: Float;
        var relativeTo58: Entity;
        var cx32: Int;
        var cx33: Float;
        var xr17: Float;
        var var1809: Float;
        var relativeTo59: Entity;
        var entityCx7: Int;
        var entityCx8: Float;
        var entityXr4: Float;
        var var1820: Float;
        var entityRadius4: Float;
        var var1822: Float;
        var widPx17: Float;
        var var1827: Bool;
        var var1829: Float;
        var relativeTo60: Entity;
        var relativeTo61: Entity;
        var cy44: Int;
        var cy45: Float;
        var yr23: Float;
        var var1845: Float;
        var relativeTo62: Entity;
        var relativeTo63: Entity;
        var cy46: Int;
        var cy47: Float;
        var yr24: Float;
        var var1858: Float;
        var hei14: Float;
        var entityCy5: Int;
        var entityCy6: Float;
        var entityYr3: Float;
        var var1869: Float;
        var entityHei5: Float;
        var var1873: Float;
        var entityHei6: Float;
        var var1877: Float;
        var heiPx6: Float;
        var var1882: Bool;
        var var1884: Float;
        var relativeTo64: Entity;
        var relativeTo65: Entity;
        var cy48: Int;
        var cy49: Float;
        var yr25: Float;
        var var1900: Float;
        var relativeTo66: Entity;
        var relativeTo67: Entity;
        var cy50: Int;
        var cy51: Float;
        var yr26: Float;
        var var1913: Float;
        var hei15: Float;
        var entityCy7: Int;
        var entityCy8: Float;
        var entityYr4: Float;
        var var1924: Float;
        var entityHei7: Float;
        var var1928: Float;
        var entityHei8: Float;
        var var1932: Float;
        var heiPx7: Float;
        var var1942: Float;
        var relativeTo68: Entity;
        var cx34: Int;
        var cx35: Float;
        var xr18: Float;
        var var1947: Float;
        var relativeTo69: Entity;
        var var1958: Float;
        var relativeTo70: Entity;
        var relativeTo71: Entity;
        var cy52: Int;
        var cy53: Float;
        var yr27: Float;
        var var1972: Float;
        var relativeTo72: Entity;
        var relativeTo73: Entity;
        var cy54: Int;
        var cy55: Float;
        var yr28: Float;
        var var1986: Float;
        var hei16: Float;
        var entityCx9: Int;
        var entityCx10: Float;
        var entityXr5: Float;
        var var2000: Float;
        var entityCy9: Int;
        var entityCy10: Float;
        var entityYr5: Float;
        var var2006: Float;
        var entityHei9: Float;
        var var2010: Float;
        var widPx18: Float;
        var var2024: Float;
        var entityRadius5: Float;
        var var2026: Float;
        var widPx19: Float;
        var var2029: Float;
        var entityRadius6: Float;
        var var2040: Float;
        var relativeTo74: Entity;
        var cx36: Int;
        var cx37: Float;
        var xr19: Float;
        var var2045: Float;
        var relativeTo75: Entity;
        var entityCx11: Int;
        var entityCx12: Float;
        var entityXr6: Float;
        var var2059: Float;
        var widPx20: Float;
        var var2063: Float;
        var entityRadius7: Float;
        var var2070: Float;
        var relativeTo76: Entity;
        var cx38: Int;
        var cx39: Float;
        var xr20: Float;
        var var2075: Float;
        var relativeTo77: Entity;
        var entityCx13: Int;
        var entityCx14: Float;
        var entityXr7: Float;
        var var2087: Float;
        var widPx21: Float;
        var var2093: Float;
        var entityRadius8: Float;
        var var2098: Bool;
        var var2101: Float;
        var relativeTo78: Entity;
        var relativeTo79: Entity;
        var cy56: Int;
        var cy57: Float;
        var yr29: Float;
        var var2115: Float;
        var relativeTo80: Entity;
        var relativeTo81: Entity;
        var cy58: Int;
        var cy59: Float;
        var yr30: Float;
        var var2129: Float;
        var hei17: Float;
        var entityCy11: Int;
        var entityCy12: Float;
        var entityYr6: Float;
        var var2143: Float;
        var entityHei10: Float;
        var var2147: Float;
        var heiPx8: Float;
        var var2151: Float;
        var entityRadius9: Float;
        var var2156: Bool;
        var var2159: Float;
        var relativeTo82: Entity;
        var relativeTo83: Entity;
        var cy60: Int;
        var cy61: Float;
        var yr31: Float;
        var var2173: Float;
        var relativeTo84: Entity;
        var relativeTo85: Entity;
        var cy62: Int;
        var cy63: Float;
        var yr32: Float;
        var var2187: Float;
        var hei18: Float;
        var entityCy13: Int;
        var entityCy14: Float;
        var entityYr7: Float;
        var var2201: Float;
        var entityHei11: Float;
        var var2205: Float;
        var heiPx9: Float;
        var var2209: Float;
        var entityRadius10: Float;
        super.fixedUpdate();
        if (pr.Game.ME != null && pr.Game.ME.hasCinematic()) {
            this.cancelDash();
        }
        if (this.owner.cd.fastCheck.exists(1373634560)) {
            this.cancelDash();
        }
        if (this.dashingF > 0.0) {
            if (!this.owner.isChargingSkill()) {
                this.owner.spr.get_anim().play(this.holdAnimId, null, null).stopOnLastFrame();
            }
            for (e in (cast pr.Level.inlineL41(this.owner._level.entitiesByClass, 27931) : Array<en.Grenade>)) {
                if (!e.destroyed && e.parent != null && this.owner.isOpponent(e)) {
                    frontArea2 = this.frontArea;
                    if (e.life > 0 && !e.destroyed) {
                        if (e.useRectHitbox) {
                            if (frontArea2.isCircle) {
                                if (frontArea2.relativeTo == null) {
                                    var134 = frontArea2.x;
                                } else {
                                    relativeTo4 = frontArea2.relativeTo;
                                    cx2 = relativeTo4.cx;
                                    cx3 = relativeTo4.cx;
                                    xr2 = relativeTo4.xr;
                                    var140 = (cx3 + relativeTo4.xr) * 24.0;
                                    relativeTo2 = frontArea2.relativeTo;
                                    var134 = var140 + frontArea2.x * frontArea2.relativeTo.dir;
                                }
                                eCx = e.cx;
                                eCx2 = e.cx;
                                eXr = e.xr;
                                var149 = (eCx2 + e.xr) * 24.0;
                                eRadius = e.radius;
                                var151 = var149 - e.radius;
                                widPx2 = frontArea2.widPx;
                                if (var134 >= var151 - frontArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                    if (frontArea2.relativeTo == null) {
                                        var162 = frontArea2.x;
                                    } else {
                                        relativeTo5 = frontArea2.relativeTo;
                                        cx4 = relativeTo5.cx;
                                        cx5 = relativeTo5.cx;
                                        xr3 = relativeTo5.xr;
                                        var169 = (cx5 + relativeTo5.xr) * 24.0;
                                        relativeTo6 = frontArea2.relativeTo;
                                        var162 = var169 + frontArea2.x * frontArea2.relativeTo.dir;
                                    }
                                    eCx3 = e.cx;
                                    eCx4 = e.cx;
                                    eXr2 = e.xr;
                                    var180 = (eCx4 + e.xr) * 24.0;
                                    eRadius2 = e.radius;
                                    var182 = var180 + e.radius;
                                    widPx3 = frontArea2.widPx;
                                    var32 = var162 < var182 + frontArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var32 = false;
                                }
                                if (var32) {
                                    if (frontArea2.relativeTo == null) {
                                        var193 = frontArea2.y;
                                    } else {
                                        relativeTo7 = frontArea2.relativeTo;
                                        if (frontArea2.relativeTo.affects[0].length > 0) {
                                            relativeTo8 = frontArea2.relativeTo;
                                            cy2 = relativeTo8.cy;
                                            cy3 = relativeTo8.cy;
                                            yr2 = relativeTo8.yr;
                                            var208 = (cy3 + relativeTo8.yr) * 24.0;
                                            relativeTo9 = frontArea2.relativeTo;
                                            var193 = var208 - frontArea2.relativeTo.hei * 0.5 + frontArea2.y;
                                        } else {
                                            relativeTo10 = frontArea2.relativeTo;
                                            cy4 = relativeTo10.cy;
                                            cy5 = relativeTo10.cy;
                                            yr3 = relativeTo10.yr;
                                            var221 = (cy5 + relativeTo10.yr) * 24.0;
                                            hei2 = relativeTo10.hei;
                                            var193 = var221 - relativeTo10.hei * 0.5 + frontArea2.y;
                                        }
                                    }
                                    eCy = e.cy;
                                    eCy2 = e.cy;
                                    eYr = e.yr;
                                    var232 = (eCy2 + e.yr) * 24.0;
                                    eHei = e.hei;
                                    var236 = var232 - e.hei * 0.5;
                                    eHei2 = e.hei;
                                    var240 = var236 - e.hei * 0.5;
                                    widPx4 = frontArea2.widPx;
                                    var34 = var193 >= var240 - frontArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var34 = false;
                                }
                                if (var34) {
                                    if (frontArea2.relativeTo == null) {
                                        var252 = frontArea2.y;
                                    } else {
                                        relativeTo11 = frontArea2.relativeTo;
                                        if (frontArea2.relativeTo.affects[0].length > 0) {
                                            relativeTo12 = frontArea2.relativeTo;
                                            cy6 = relativeTo12.cy;
                                            cy7 = relativeTo12.cy;
                                            yr4 = relativeTo12.yr;
                                            var268 = (cy7 + relativeTo12.yr) * 24.0;
                                            relativeTo13 = frontArea2.relativeTo;
                                            var252 = var268 - frontArea2.relativeTo.hei * 0.5 + frontArea2.y;
                                        } else {
                                            relativeTo14 = frontArea2.relativeTo;
                                            cy8 = relativeTo14.cy;
                                            cy9 = relativeTo14.cy;
                                            yr5 = relativeTo14.yr;
                                            var281 = (cy9 + relativeTo14.yr) * 24.0;
                                            hei3 = relativeTo14.hei;
                                            var252 = var281 - relativeTo14.hei * 0.5 + frontArea2.y;
                                        }
                                    }
                                    eCy3 = e.cy;
                                    eCy4 = e.cy;
                                    eYr2 = e.yr;
                                    var292 = (eCy4 + e.yr) * 24.0;
                                    eHei3 = e.hei;
                                    var296 = var292 - e.hei * 0.5;
                                    eHei4 = e.hei;
                                    var300 = var296 + e.hei * 0.5;
                                    widPx5 = frontArea2.widPx;
                                    var130 = var252 < var300 + frontArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var130 = false;
                                }
                            } else {
                                if (frontArea2.relativeTo == null) {
                                    var314 = frontArea2.x;
                                } else {
                                    relativeTo15 = frontArea2.relativeTo;
                                    cx6 = relativeTo15.cx;
                                    cx7 = relativeTo15.cx;
                                    xr4 = relativeTo15.xr;
                                    var321 = (cx7 + relativeTo15.xr) * 24.0;
                                    relativeTo16 = frontArea2.relativeTo;
                                    var314 = var321 + frontArea2.x * frontArea2.relativeTo.dir;
                                }
                                eCx5 = e.cx;
                                eCx6 = e.cx;
                                eXr3 = e.xr;
                                var332 = (eCx6 + e.xr) * 24.0;
                                eRadius3 = e.radius;
                                var334 = var332 - e.radius;
                                widPx6 = frontArea2.widPx;
                                if (var314 >= var334 - frontArea2.widPx * 0.5) {
                                    if (frontArea2.relativeTo == null) {
                                        var340 = frontArea2.x;
                                    } else {
                                        relativeTo17 = frontArea2.relativeTo;
                                        cx8 = relativeTo17.cx;
                                        cx9 = relativeTo17.cx;
                                        xr5 = relativeTo17.xr;
                                        var347 = (cx9 + relativeTo17.xr) * 24.0;
                                        relativeTo18 = frontArea2.relativeTo;
                                        var340 = var347 + frontArea2.x * frontArea2.relativeTo.dir;
                                    }
                                    eCx7 = e.cx;
                                    eCx8 = e.cx;
                                    eXr4 = e.xr;
                                    var358 = (eCx8 + e.xr) * 24.0;
                                    eRadius4 = e.radius;
                                    var360 = var358 + e.radius;
                                    widPx7 = frontArea2.widPx;
                                    var365 = var340 < var360 + frontArea2.widPx * 0.5;
                                } else {
                                    var365 = false;
                                }
                                if (var365) {
                                    if (frontArea2.relativeTo == null) {
                                        var367 = frontArea2.y;
                                    } else {
                                        relativeTo19 = frontArea2.relativeTo;
                                        if (frontArea2.relativeTo.affects[0].length > 0) {
                                            relativeTo20 = frontArea2.relativeTo;
                                            cy10 = relativeTo20.cy;
                                            cy11 = relativeTo20.cy;
                                            yr6 = relativeTo20.yr;
                                            var383 = (cy11 + relativeTo20.yr) * 24.0;
                                            relativeTo21 = frontArea2.relativeTo;
                                            var367 = var383 - frontArea2.relativeTo.hei * 0.5 + frontArea2.y;
                                        } else {
                                            relativeTo22 = frontArea2.relativeTo;
                                            cy12 = relativeTo22.cy;
                                            cy13 = relativeTo22.cy;
                                            yr7 = relativeTo22.yr;
                                            var396 = (cy13 + relativeTo22.yr) * 24.0;
                                            hei4 = relativeTo22.hei;
                                            var367 = var396 - relativeTo22.hei * 0.5 + frontArea2.y;
                                        }
                                    }
                                    eCy5 = e.cy;
                                    eCy6 = e.cy;
                                    eYr3 = e.yr;
                                    var407 = (eCy6 + e.yr) * 24.0;
                                    eHei5 = e.hei;
                                    var411 = var407 - e.hei * 0.5;
                                    eHei6 = e.hei;
                                    var415 = var411 - e.hei * 0.5;
                                    heiPx2 = frontArea2.heiPx;
                                    var420 = var367 >= var415 - frontArea2.heiPx * 0.5;
                                } else {
                                    var420 = false;
                                }
                                if (var420) {
                                    if (frontArea2.relativeTo == null) {
                                        var422 = frontArea2.y;
                                    } else {
                                        relativeTo23 = frontArea2.relativeTo;
                                        if (frontArea2.relativeTo.affects[0].length > 0) {
                                            relativeTo24 = frontArea2.relativeTo;
                                            cy14 = relativeTo24.cy;
                                            cy15 = relativeTo24.cy;
                                            yr8 = relativeTo24.yr;
                                            var438 = (cy15 + relativeTo24.yr) * 24.0;
                                            relativeTo25 = frontArea2.relativeTo;
                                            var422 = var438 - frontArea2.relativeTo.hei * 0.5 + frontArea2.y;
                                        } else {
                                            relativeTo26 = frontArea2.relativeTo;
                                            cy16 = relativeTo26.cy;
                                            cy17 = relativeTo26.cy;
                                            yr9 = relativeTo26.yr;
                                            var451 = (cy17 + relativeTo26.yr) * 24.0;
                                            hei5 = relativeTo26.hei;
                                            var422 = var451 - relativeTo26.hei * 0.5 + frontArea2.y;
                                        }
                                    }
                                    eCy7 = e.cy;
                                    eCy8 = e.cy;
                                    eYr4 = e.yr;
                                    var462 = (eCy8 + e.yr) * 24.0;
                                    eHei7 = e.hei;
                                    var466 = var462 - e.hei * 0.5;
                                    eHei8 = e.hei;
                                    var470 = var466 + e.hei * 0.5;
                                    heiPx3 = frontArea2.heiPx;
                                    var130 = var422 < var470 + frontArea2.heiPx * 0.5;
                                } else {
                                    var130 = false;
                                }
                            }
                        } else {
                            if (frontArea2.isCircle) {
                                if (frontArea2.relativeTo == null) {
                                    var480 = frontArea2.x;
                                } else {
                                    relativeTo27 = frontArea2.relativeTo;
                                    cx10 = relativeTo27.cx;
                                    cx11 = relativeTo27.cx;
                                    xr6 = relativeTo27.xr;
                                    var485 = cx11 + relativeTo27.xr;
                                    relativeTo28 = frontArea2.relativeTo;
                                    var480 = var485 * 24.0 + frontArea2.x * frontArea2.relativeTo.dir;
                                }
                                if (frontArea2.relativeTo == null) {
                                    var496 = frontArea2.y;
                                } else {
                                    relativeTo29 = frontArea2.relativeTo;
                                    if (frontArea2.relativeTo.affects[0].length > 0) {
                                        relativeTo30 = frontArea2.relativeTo;
                                        cy18 = relativeTo30.cy;
                                        cy19 = relativeTo30.cy;
                                        yr10 = relativeTo30.yr;
                                        var510 = cy19 + relativeTo30.yr;
                                        relativeTo31 = frontArea2.relativeTo;
                                        var496 = var510 * 24.0 - frontArea2.relativeTo.hei * 0.5 + frontArea2.y;
                                    } else {
                                        relativeTo32 = frontArea2.relativeTo;
                                        cy20 = relativeTo32.cy;
                                        cy21 = relativeTo32.cy;
                                        yr11 = relativeTo32.yr;
                                        var524 = cy21 + relativeTo32.yr;
                                        hei6 = relativeTo32.hei;
                                        var496 = var524 * 24.0 - relativeTo32.hei * 0.5 + frontArea2.y;
                                    }
                                }
                                eCx9 = e.cx;
                                eCx10 = e.cx;
                                eXr5 = e.xr;
                                var538 = (eCx10 + e.xr) * 24.0;
                                eCy9 = e.cy;
                                eCy10 = e.cy;
                                eYr5 = e.yr;
                                var544 = (eCy10 + e.yr) * 24.0;
                                eHei9 = e.hei;
                                var548 = var544 - e.hei * 0.5;
                                widPx8 = frontArea2.widPx;
                                var561 = frontArea2.widPx / 24.0 * 24.0 * 0.5;
                                eRadius5 = e.radius;
                                var563 = var561 + e.radius;
                                widPx9 = frontArea2.widPx;
                                var565 = frontArea2.widPx / 24.0;
                                eRadius6 = e.radius;
                                var130 = (var480 - var538) * (var480 - var538) + (var496 - var548) * (var496 - var548) <= var563 * (var565 * 24.0 * 0.5 + e.radius);
                            } else {
                                if (frontArea2.relativeTo == null) {
                                    var576 = frontArea2.x;
                                } else {
                                    relativeTo33 = frontArea2.relativeTo;
                                    cx12 = relativeTo33.cx;
                                    cx13 = relativeTo33.cx;
                                    xr7 = relativeTo33.xr;
                                    var581 = cx13 + relativeTo33.xr;
                                    relativeTo34 = frontArea2.relativeTo;
                                    var576 = var581 * 24.0 + frontArea2.x * frontArea2.relativeTo.dir;
                                }
                                eCx11 = e.cx;
                                eCx12 = e.cx;
                                eXr6 = e.xr;
                                var595 = (eCx12 + e.xr) * 24.0;
                                widPx10 = frontArea2.widPx;
                                var599 = var576 - frontArea2.widPx * 0.5;
                                eRadius7 = e.radius;
                                if (var595 >= var599 - e.radius * 0.75) {
                                    if (frontArea2.relativeTo == null) {
                                        var606 = frontArea2.x;
                                    } else {
                                        relativeTo35 = frontArea2.relativeTo;
                                        cx14 = relativeTo35.cx;
                                        cx15 = relativeTo35.cx;
                                        xr8 = relativeTo35.xr;
                                        var611 = cx15 + relativeTo35.xr;
                                        relativeTo36 = frontArea2.relativeTo;
                                        var606 = var611 * 24.0 + frontArea2.x * frontArea2.relativeTo.dir;
                                    }
                                    eCx13 = e.cx;
                                    eCx14 = e.cx;
                                    eXr7 = e.xr;
                                    var623 = eCx14 + e.xr;
                                    widPx11 = frontArea2.widPx;
                                    var629 = var606 + frontArea2.widPx * 0.5;
                                    eRadius8 = e.radius;
                                    var634 = var623 * 24.0 < var629 + e.radius * 0.75;
                                } else {
                                    var634 = false;
                                }
                                if (var634) {
                                    if (frontArea2.relativeTo == null) {
                                        var637 = frontArea2.y;
                                    } else {
                                        relativeTo37 = frontArea2.relativeTo;
                                        if (frontArea2.relativeTo.affects[0].length > 0) {
                                            relativeTo38 = frontArea2.relativeTo;
                                            cy22 = relativeTo38.cy;
                                            cy23 = relativeTo38.cy;
                                            yr12 = relativeTo38.yr;
                                            var651 = cy23 + relativeTo38.yr;
                                            relativeTo39 = frontArea2.relativeTo;
                                            var637 = var651 * 24.0 - frontArea2.relativeTo.hei * 0.5 + frontArea2.y;
                                        } else {
                                            relativeTo40 = frontArea2.relativeTo;
                                            cy24 = relativeTo40.cy;
                                            cy25 = relativeTo40.cy;
                                            yr13 = relativeTo40.yr;
                                            var665 = cy25 + relativeTo40.yr;
                                            hei7 = relativeTo40.hei;
                                            var637 = var665 * 24.0 - relativeTo40.hei * 0.5 + frontArea2.y;
                                        }
                                    }
                                    eCy11 = e.cy;
                                    eCy12 = e.cy;
                                    eYr6 = e.yr;
                                    var679 = (eCy12 + e.yr) * 24.0;
                                    eHei10 = e.hei;
                                    var683 = var679 - e.hei * 0.5;
                                    heiPx4 = frontArea2.heiPx;
                                    var687 = var637 - frontArea2.heiPx * 0.5;
                                    eRadius9 = e.radius;
                                    var692 = var683 >= var687 - e.radius * 0.75;
                                } else {
                                    var692 = false;
                                }
                                if (var692) {
                                    if (frontArea2.relativeTo == null) {
                                        var695 = frontArea2.y;
                                    } else {
                                        relativeTo41 = frontArea2.relativeTo;
                                        if (frontArea2.relativeTo.affects[0].length > 0) {
                                            relativeTo42 = frontArea2.relativeTo;
                                            cy26 = relativeTo42.cy;
                                            cy27 = relativeTo42.cy;
                                            yr14 = relativeTo42.yr;
                                            var709 = cy27 + relativeTo42.yr;
                                            relativeTo43 = frontArea2.relativeTo;
                                            var695 = var709 * 24.0 - frontArea2.relativeTo.hei * 0.5 + frontArea2.y;
                                        } else {
                                            relativeTo44 = frontArea2.relativeTo;
                                            cy28 = relativeTo44.cy;
                                            cy29 = relativeTo44.cy;
                                            yr15 = relativeTo44.yr;
                                            var723 = cy29 + relativeTo44.yr;
                                            hei8 = relativeTo44.hei;
                                            var695 = var723 * 24.0 - relativeTo44.hei * 0.5 + frontArea2.y;
                                        }
                                    }
                                    eCy13 = e.cy;
                                    eCy14 = e.cy;
                                    eYr7 = e.yr;
                                    var737 = (eCy14 + e.yr) * 24.0;
                                    eHei11 = e.hei;
                                    var741 = var737 - e.hei * 0.5;
                                    heiPx5 = frontArea2.heiPx;
                                    var745 = var695 + frontArea2.heiPx * 0.5;
                                    eRadius10 = e.radius;
                                    var130 = var741 < var745 + e.radius * 0.75;
                                } else {
                                    var130 = false;
                                }
                            }
                        }
                    } else {
                        var130 = false;
                    }
                    if (var130) {
                        item2 = this.item;
                        item3 = this.item;
                        relevantTierFor = this.owner.getRelevantTierFor(this.item);
                        e.counter(item2, relevantTierFor);
                    }
                }
            }
            var owner4: en.Hero = this.owner;
            if (owner4._team == null) {
                e1 = null;
            } else {
                var757 = owner4._team;
                e1 = var757.opponentsIterator.reset(var757);
            }
            while (e1.hasNext()) {
                e2 = e1.next();
                e2CanBeHit = e2.canBeHit();
                if (e2CanBeHit) {
                    owner2 = this.owner;
                    if (e2 == null) {
                        var762 = owner2.dir;
                    } else {
                        cx16 = owner2.cx;
                        cx17 = owner2.cx;
                        xr9 = owner2.xr;
                        var766 = cx17 + owner2.xr;
                        e2Cx = e2.cx;
                        e2Cx2 = e2.cx;
                        e2Xr = e2.xr;
                        var762 = ((e2Cx2 + e2.xr) * 24.0 < var766 * 24.0 ? -1 : 1);
                    }
                    var776 = var762 == this.owner.dir;
                } else {
                    var776 = false;
                }
                if (var776) {
                    owner5 = this.owner;
                    if (e2 == null) {
                        var778 = false;
                    } else {
                        if (e2 == null) {
                            var780 = 99999.0;
                        } else {
                            cx18 = owner5.cx;
                            cx19 = owner5.cx;
                            xr10 = owner5.xr;
                            var786 = (cx19 + owner5.xr) * 24.0;
                            cy30 = owner5.cy;
                            cy31 = owner5.cy;
                            yr16 = owner5.yr;
                            var792 = (cy31 + owner5.yr) * 24.0;
                            hei9 = owner5.hei;
                            var796 = var792 - owner5.hei * 0.5;
                            e2Cx3 = e2.cx;
                            e2Cx4 = e2.cx;
                            e2Xr2 = e2.xr;
                            var802 = (e2Cx4 + e2.xr) * 24.0;
                            e2Cy = e2.cy;
                            e2Cy2 = e2.cy;
                            e2Yr = e2.yr;
                            var808 = (e2Cy2 + e2.yr) * 24.0;
                            e2Hei = e2.hei;
                            var811 = e2.hei * 0.5;
                            var780 = (var786 - var802) * (var786 - var802) + (var796 - (var808 - var811)) * (var796 - (var808 - var811));
                        }
                        e2Radius = e2.radius;
                        var822 = owner5.radius + e2.radius;
                        e2Radius2 = e2.radius;
                        var778 = var780 <= var822 * (owner5.radius + e2.radius);
                    }
                } else {
                    var778 = false;
                }
                if (var778) {
                    e2Affects = e2.affects;
                    if (e2.affects[96].length > 0) {
                        owner6 = this.owner;
                        e2Dir = e2.dir;
                        if (owner6 == null) {
                            var837 = e2.dir;
                        } else {
                            e2Cx5 = e2.cx;
                            e2Cx6 = e2.cx;
                            e2Xr3 = e2.xr;
                            var841 = e2Cx6 + e2.xr;
                            cx20 = owner6.cx;
                            cx21 = owner6.cx;
                            xr11 = owner6.xr;
                            var837 = ((cx21 + owner6.xr) * 24.0 < var841 * 24.0 ? -1 : 1);
                        }
                        var850 = e2Dir != var837;
                    } else {
                        var850 = true;
                    }
                } else {
                    var850 = false;
                }
                if (var850) {
                    owner7 = this.owner;
                    is2 = Std.is(e2, en.inter.Door);
                    if (!is2 && !Std.is(e2, en.active.EtheralDoorSocle)) {
                        var49 = false;
                    } else {
                        if (owner7._level == null) {
                            var48 = null;
                        } else {
                            var48 = owner7._level.map;
                        }
                        e2Cx7 = e2.cx;
                        e2Cy3 = e2.cy;
                        if (e2Cx7 >= 0 && e2Cx7 < var48.wid && e2Cy3 >= 0 && e2Cy3 < var48.hei) {
                            wid2 = var48.wid;
                            var49 = var48.collisions[e2Cx7 + e2Cy3 * var48.wid] & 1 != 0;
                        } else {
                            var49 = true;
                        }
                    }
                    if (var49) {
                        e2Cx8 = e2.cx;
                        var874 = e2.cx - 1;
                        e2Cy4 = e2.cy;
                        var885 = owner7.sightCheckCase(var874, e2.cy, false, null) || owner7.sightCheckCase(e2.cx + 1, e2.cy, false, null);
                    } else {
                        cx22 = owner7.cx;
                        cx23 = owner7.cx;
                        xr12 = owner7.xr;
                        var894 = Std.int((cx23 + owner7.xr) * 24.0 / 24.0);
                        cy32 = owner7.cy;
                        cy33 = owner7.cy;
                        yr17 = owner7.yr;
                        var900 = (cy33 + owner7.yr) * 24.0;
                        hei10 = owner7.hei;
                        var907 = Std.int((var900 - owner7.hei * 0.5) / 24.0);
                        e2Cx9 = e2.cx;
                        e2Cx10 = e2.cx;
                        e2Xr4 = e2.xr;
                        var916 = Std.int((e2Cx10 + e2.xr) * 24.0 / 24.0);
                        e2Cy5 = e2.cy;
                        e2Cy6 = e2.cy;
                        e2Yr2 = e2.yr;
                        var922 = (e2Cy6 + e2.yr) * 24.0;
                        e2Hei2 = e2.hei;
                        var929 = Std.int((var922 - e2.hei * 0.5) / 24.0);
                        if (null != null) {
                            var930 = var894;
                            var57 = var907;
                            var58 = var916;
                            var59 = var929;
                            if (owner7._level == null) {
                                var932 = null;
                            } else {
                                var932 = owner7._level.map;
                            }
                            if (var894 >= 0 && var894 < var932.wid && var907 >= 0 && var907 < var932.hei) {
                                if (var894 >= 0 && var894 < var932.wid && var907 >= 0 && var907 < var932.hei) {
                                    wid3 = var932.wid;
                                    var951 = var932.collisions[var894 + var907 * var932.wid] & 1 != 0;
                                } else {
                                    var951 = true;
                                }
                                if (var951) {
                                    wid5 = var932.wid;
                                    if (var932.collisions[var894 + var907 * var932.wid] & 4 == 0) {
                                        if (false) {
                                            if (owner7._level == null) {
                                                var51 = null;
                                            } else {
                                                var51 = owner7._level.map;
                                            }
                                            if (var894 >= 0 && var894 < var51.wid && var907 >= 0 && var907 < var51.hei) {
                                                var970 = var51.collisions;
                                                var971 = var51.wid;
                                                var973 = var894 + var907 * var971;
                                                var975 = var970[var973];
                                                if (var975 & 8 != 0) {
                                                    if (var894 < 0 || var894 >= var51.wid || var907 + 1 < 0 || var907 + 1 >= var51.hei || var51.collisions[var894 + (var907 + 1) * var51.wid] & 1 != 0) {
                                                        var65 = var894 >= 0 && var894 < var51.wid && var907 - 1 >= 0 && var907 - 1 < var51.hei && var51.collisions[var894 + (var907 - 1) * var51.wid] & 512 != 0;
                                                    } else {
                                                        var65 = true;
                                                    }
                                                } else {
                                                    var65 = false;
                                                }
                                            } else {
                                                var65 = false;
                                            }
                                        } else {
                                            var65 = false;
                                        }
                                    } else {
                                        var65 = true;
                                    }
                                } else {
                                    var65 = true;
                                }
                            } else {
                                if (false) {
                                    if (owner7._level == null) {
                                        var51 = null;
                                    } else {
                                        var51 = owner7._level.map;
                                    }
                                    if (var894 >= 0 && var894 < var51.wid && var907 >= 0 && var907 < var51.hei) {
                                        var970 = var51.collisions;
                                        var971 = var51.wid;
                                        var973 = var894 + var907 * var971;
                                        var975 = var970[var973];
                                        if (var975 & 8 != 0) {
                                            if (var894 < 0 || var894 >= var51.wid || var907 + 1 < 0 || var907 + 1 >= var51.hei || var51.collisions[var894 + (var907 + 1) * var51.wid] & 1 != 0) {
                                                var65 = var894 >= 0 && var894 < var51.wid && var907 - 1 >= 0 && var907 - 1 < var51.hei && var51.collisions[var894 + (var907 - 1) * var51.wid] & 512 != 0;
                                            } else {
                                                var65 = true;
                                            }
                                        } else {
                                            var65 = false;
                                        }
                                    } else {
                                        var65 = false;
                                    }
                                } else {
                                    var65 = false;
                                }
                            }
                            if (!var65) {
                                if (owner7._level == null) {
                                    var1018 = null;
                                } else {
                                    var1018 = owner7._level.map;
                                }
                                var1020 = cast(null, Int);
                                wid6 = var1018.wid;
                                var1023 = var894 + var907 * var1018.wid;
                                if (var1023 >= var1018.fastSpots.length) {
                                    var67 = false;
                                } else {
                                    fastSpots2 = cast var1018.fastSpots;
                                    var68 = var1018.fastSpots[var1023];
                                    if (var68 != null) {
                                        if (var1020 > 31) {
                                            var1031 = var68.high;
                                        } else {
                                            var1031 = var68.low;
                                        }
                                        var67 = var1031 & 1 << var1020 != 0;
                                    } else {
                                        var67 = false;
                                    }
                                }
                            } else {
                                var67 = true;
                            }
                            if (var67) {
                                if (owner7._level == null) {
                                    var1037 = null;
                                } else {
                                    var1037 = owner7._level.map;
                                }
                                if (var916 >= 0 && var916 < var1037.wid && var929 >= 0 && var929 < var1037.hei) {
                                    if (var916 >= 0 && var916 < var1037.wid && var929 >= 0 && var929 < var1037.hei) {
                                        wid7 = var1037.wid;
                                        var1059 = var1037.collisions[var916 + var929 * var1037.wid] & 1 != 0;
                                    } else {
                                        var1059 = true;
                                    }
                                    if (var1059) {
                                        wid8 = var1037.wid;
                                        if (var1037.collisions[var916 + var929 * var1037.wid] & 4 == 0) {
                                            if (false) {
                                                if (owner7._level == null) {
                                                    var63 = null;
                                                } else {
                                                    var63 = owner7._level.map;
                                                }
                                                if (var916 >= 0 && var916 < var63.wid && var929 >= 0 && var929 < var63.hei) {
                                                    var1078 = var63.collisions;
                                                    var1079 = var63.wid;
                                                    var1081 = var916 + var929 * var1079;
                                                    var1083 = var1078[var1081];
                                                    if (var1083 & 8 != 0) {
                                                        if (var916 < 0 || var916 >= var63.wid || var929 + 1 < 0 || var929 + 1 >= var63.hei || var63.collisions[var916 + (var929 + 1) * var63.wid] & 1 != 0) {
                                                            var69 = var916 >= 0 && var916 < var63.wid && var929 - 1 >= 0 && var929 - 1 < var63.hei && var63.collisions[var916 + (var929 - 1) * var63.wid] & 512 != 0;
                                                        } else {
                                                            var69 = true;
                                                        }
                                                    } else {
                                                        var69 = false;
                                                    }
                                                } else {
                                                    var69 = false;
                                                }
                                            } else {
                                                var69 = false;
                                            }
                                        } else {
                                            var69 = true;
                                        }
                                    } else {
                                        var69 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (owner7._level == null) {
                                            var63 = null;
                                        } else {
                                            var63 = owner7._level.map;
                                        }
                                        if (var916 >= 0 && var916 < var63.wid && var929 >= 0 && var929 < var63.hei) {
                                            var1078 = var63.collisions;
                                            var1079 = var63.wid;
                                            var1081 = var916 + var929 * var1079;
                                            var1083 = var1078[var1081];
                                            if (var1083 & 8 != 0) {
                                                if (var916 < 0 || var916 >= var63.wid || var929 + 1 < 0 || var929 + 1 >= var63.hei || var63.collisions[var916 + (var929 + 1) * var63.wid] & 1 != 0) {
                                                    var69 = var916 >= 0 && var916 < var63.wid && var929 - 1 >= 0 && var929 - 1 < var63.hei && var63.collisions[var916 + (var929 - 1) * var63.wid] & 512 != 0;
                                                } else {
                                                    var69 = true;
                                                }
                                            } else {
                                                var69 = false;
                                            }
                                        } else {
                                            var69 = false;
                                        }
                                    } else {
                                        var69 = false;
                                    }
                                }
                                if (!var69) {
                                    if (owner7._level == null) {
                                        var1128 = null;
                                    } else {
                                        var1128 = owner7._level.map;
                                    }
                                    var1130 = cast(null, Int);
                                    wid9 = var1128.wid;
                                    var1133 = var916 + var929 * var1128.wid;
                                    if (var1133 >= var1128.fastSpots.length) {
                                        var70 = false;
                                    } else {
                                        fastSpots3 = cast var1128.fastSpots;
                                        var1138 = var1128.fastSpots[var1133];
                                        if (var1138 != null) {
                                            if (var1130 > 31) {
                                                var1142 = var1138.high;
                                            } else {
                                                var1142 = var1138.low;
                                            }
                                            var70 = var1142 & 1 << var1130 != 0;
                                        } else {
                                            var70 = false;
                                        }
                                    }
                                } else {
                                    var70 = true;
                                }
                                var1147 = !var70;
                            } else {
                                var1147 = true;
                            }
                            if (var1147) {
                                var885 = false;
                            } else {
                                var1150 = var929 - var907;
                                var1151 = var916 - var894;
                                var1153 = (var1150 < 0 ? -var1150 : var1150);
                                var1155 = (var1151 < 0 ? -var1151 : var1151);
                                var1156 = var1153 > var1155;
                                if (var1153 > var1155) {
                                    var930 = var907;
                                    var57 = var894;
                                    var58 = var929;
                                    var59 = var916;
                                }
                                if (var58 < var930) {
                                    var1157 = var930;
                                    var930 = var58;
                                    var58 = var1157;
                                    var1158 = var57;
                                    var57 = var59;
                                    var59 = var1158;
                                }
                                var1159 = var58 - var930;
                                var1160 = var59 - var57;
                                var1162 = Math.floor((var59 - var57 < 0 ? -var1160 : var1160));
                                var1166 = Math.floor(var1159 / 2.0);
                                var74 = var57;
                                var75 = (var57 < var59 ? 1 : -1);
                                var1167 = true;
                                if (var1156) {
                                    var77 = var58 + 1;
                                    for (var1168 in var930...var77) {
                                        if (owner7._level == null) {
                                            var1170 = null;
                                        } else {
                                            var1170 = owner7._level.map;
                                        }
                                        if (var74 >= 0 && var74 < var1170.wid && var1168 >= 0 && var1168 < var1170.hei) {
                                            if (var74 >= 0 && var74 < var1170.wid && var1168 >= 0 && var1168 < var1170.hei) {
                                                wid4 = var1170.wid;
                                                var1189 = var1170.collisions[var74 + var1168 * var1170.wid] & 1 != 0;
                                            } else {
                                                var1189 = true;
                                            }
                                            if (var1189) {
                                                wid10 = var1170.wid;
                                                if (var1170.collisions[var74 + var1168 * var1170.wid] & 4 == 0) {
                                                    if (false) {
                                                        if (owner7._level == null) {
                                                            var1203 = null;
                                                        } else {
                                                            var1203 = owner7._level.map;
                                                        }
                                                        if (var74 >= 0 && var74 < var1203.wid && var1168 >= 0 && var1168 < var1203.hei) {
                                                            var1209 = var1203.collisions;
                                                            var1210 = var1203.wid;
                                                            var1212 = var74 + var1168 * var1210;
                                                            var1214 = var1209[var1212];
                                                            if (var1214 & 8 != 0) {
                                                                if (var74 < 0 || var74 >= var1203.wid || var1168 + 1 < 0 || var1168 + 1 >= var1203.hei || var1203.collisions[var74 + (var1168 + 1) * var1203.wid] & 1 != 0) {
                                                                    var83 = var74 >= 0 && var74 < var1203.wid && var1168 - 1 >= 0 && var1168 - 1 < var1203.hei && var1203.collisions[var74 + (var1168 - 1) * var1203.wid] & 512 != 0;
                                                                } else {
                                                                    var83 = true;
                                                                }
                                                            } else {
                                                                var83 = false;
                                                            }
                                                        } else {
                                                            var83 = false;
                                                        }
                                                    } else {
                                                        var83 = false;
                                                    }
                                                } else {
                                                    var83 = true;
                                                }
                                            } else {
                                                var83 = true;
                                            }
                                        } else {
                                            if (false) {
                                                if (owner7._level == null) {
                                                    var1203 = null;
                                                } else {
                                                    var1203 = owner7._level.map;
                                                }
                                                if (var74 >= 0 && var74 < var1203.wid && var1168 >= 0 && var1168 < var1203.hei) {
                                                    var1209 = var1203.collisions;
                                                    var1210 = var1203.wid;
                                                    var1212 = var74 + var1168 * var1210;
                                                    var1214 = var1209[var1212];
                                                    if (var1214 & 8 != 0) {
                                                        if (var74 < 0 || var74 >= var1203.wid || var1168 + 1 < 0 || var1168 + 1 >= var1203.hei || var1203.collisions[var74 + (var1168 + 1) * var1203.wid] & 1 != 0) {
                                                            var83 = var74 >= 0 && var74 < var1203.wid && var1168 - 1 >= 0 && var1168 - 1 < var1203.hei && var1203.collisions[var74 + (var1168 - 1) * var1203.wid] & 512 != 0;
                                                        } else {
                                                            var83 = true;
                                                        }
                                                    } else {
                                                        var83 = false;
                                                    }
                                                } else {
                                                    var83 = false;
                                                }
                                            } else {
                                                var83 = false;
                                            }
                                        }
                                        if (!var83) {
                                            if (owner7._level == null) {
                                                var1257 = null;
                                            } else {
                                                var1257 = owner7._level.map;
                                            }
                                            var1259 = cast(null, Int);
                                            wid11 = var1257.wid;
                                            var1262 = var74 + var1168 * var1257.wid;
                                            if (var1262 >= var1257.fastSpots.length) {
                                                var85 = false;
                                            } else {
                                                fastSpots4 = cast var1257.fastSpots;
                                                var1267 = var1257.fastSpots[var1262];
                                                if (var1267 != null) {
                                                    if (var1259 > 31) {
                                                        var1271 = var1267.high;
                                                    } else {
                                                        var1271 = var1267.low;
                                                    }
                                                    var85 = var1271 & 1 << var1259 != 0;
                                                } else {
                                                    var85 = false;
                                                }
                                            }
                                        } else {
                                            var85 = true;
                                        }
                                        if (!var85) {
                                            var1167 = false;
                                            break;
                                        }
                                        var1277 = var1166 - var1162;
                                        var1166 = var1277;
                                        if (var1277 < 0) {
                                            var74 += var75;
                                            var1166 += var1159;
                                        }
                                    }
                                } else {
                                    var1283 = var58 + 1;
                                    for (var1284 in var930...var1283) {
                                        if (owner7._level == null) {
                                            var1286 = null;
                                        } else {
                                            var1286 = owner7._level.map;
                                        }
                                        if (var1284 >= 0 && var1284 < var1286.wid && var74 >= 0 && var74 < var1286.hei) {
                                            if (var1284 >= 0 && var1284 < var1286.wid && var74 >= 0 && var74 < var1286.hei) {
                                                wid12 = var1286.wid;
                                                var1308 = var1286.collisions[var1284 + var74 * var1286.wid] & 1 != 0;
                                            } else {
                                                var1308 = true;
                                            }
                                            if (var1308) {
                                                wid13 = var1286.wid;
                                                if (var1286.collisions[var1284 + var74 * var1286.wid] & 4 == 0) {
                                                    if (false) {
                                                        if (owner7._level == null) {
                                                            var1322 = null;
                                                        } else {
                                                            var1322 = owner7._level.map;
                                                        }
                                                        if (var1284 >= 0 && var1284 < var1322.wid && var74 >= 0 && var74 < var1322.hei) {
                                                            var1328 = var1322.collisions;
                                                            var1329 = var1322.wid;
                                                            var1331 = var1284 + var74 * var1329;
                                                            var1333 = var1328[var1331];
                                                            if (var1333 & 8 != 0) {
                                                                if (var1284 < 0 || var1284 >= var1322.wid || var74 + 1 < 0 || var74 + 1 >= var1322.hei || var1322.collisions[var1284 + (var74 + 1) * var1322.wid] & 1 != 0) {
                                                                    var1377 = var1284 >= 0 && var1284 < var1322.wid && var74 - 1 >= 0 && var74 - 1 < var1322.hei && var1322.collisions[var1284 + (var74 - 1) * var1322.wid] & 512 != 0;
                                                                } else {
                                                                    var1377 = true;
                                                                }
                                                            } else {
                                                                var1377 = false;
                                                            }
                                                        } else {
                                                            var1377 = false;
                                                        }
                                                    } else {
                                                        var1377 = false;
                                                    }
                                                } else {
                                                    var1377 = true;
                                                }
                                            } else {
                                                var1377 = true;
                                            }
                                        } else {
                                            if (false) {
                                                if (owner7._level == null) {
                                                    var1322 = null;
                                                } else {
                                                    var1322 = owner7._level.map;
                                                }
                                                if (var1284 >= 0 && var1284 < var1322.wid && var74 >= 0 && var74 < var1322.hei) {
                                                    var1328 = var1322.collisions;
                                                    var1329 = var1322.wid;
                                                    var1331 = var1284 + var74 * var1329;
                                                    var1333 = var1328[var1331];
                                                    if (var1333 & 8 != 0) {
                                                        if (var1284 < 0 || var1284 >= var1322.wid || var74 + 1 < 0 || var74 + 1 >= var1322.hei || var1322.collisions[var1284 + (var74 + 1) * var1322.wid] & 1 != 0) {
                                                            var1377 = var1284 >= 0 && var1284 < var1322.wid && var74 - 1 >= 0 && var74 - 1 < var1322.hei && var1322.collisions[var1284 + (var74 - 1) * var1322.wid] & 512 != 0;
                                                        } else {
                                                            var1377 = true;
                                                        }
                                                    } else {
                                                        var1377 = false;
                                                    }
                                                } else {
                                                    var1377 = false;
                                                }
                                            } else {
                                                var1377 = false;
                                            }
                                        }
                                        if (!var1377) {
                                            if (owner7._level == null) {
                                                var1379 = null;
                                            } else {
                                                var1379 = owner7._level.map;
                                            }
                                            var1381 = cast(null, Int);
                                            wid14 = var1379.wid;
                                            var1384 = var1284 + var74 * var1379.wid;
                                            if (var1384 >= var1379.fastSpots.length) {
                                                var1387 = false;
                                            } else {
                                                fastSpots5 = cast var1379.fastSpots;
                                                var1390 = var1379.fastSpots[var1384];
                                                if (var1390 != null) {
                                                    if (var1381 > 31) {
                                                        var1394 = var1390.high;
                                                    } else {
                                                        var1394 = var1390.low;
                                                    }
                                                    var1387 = var1394 & 1 << var1381 != 0;
                                                } else {
                                                    var1387 = false;
                                                }
                                            }
                                        } else {
                                            var1387 = true;
                                        }
                                        if (!var1387) {
                                            var1167 = false;
                                            break;
                                        }
                                        var1400 = var1166 - var1162;
                                        var1166 = var1400;
                                        if (var1400 < 0) {
                                            var74 += var75;
                                            var1166 += var1159;
                                        }
                                    }
                                }
                                var885 = var1167;
                            }
                        } else {
                            var1404 = var894;
                            var1405 = var907;
                            var1406 = var916;
                            var1407 = var929;
                            if (false) {
                                var86 = owner7.isPositionEmptyWithoutOneWay;
                            } else {
                                var86 = owner7.isPositionEmpty;
                            }
                            if (var86(var894, var907) && var86(var916, var929)) {
                                var1411 = var929 - var907;
                                var1412 = var916 - var894;
                                var1414 = (var1411 < 0 ? -var1411 : var1411);
                                var1416 = (var1412 < 0 ? -var1412 : var1412);
                                var1417 = var1414 > var1416;
                                if (var1414 > var1416) {
                                    var1404 = var907;
                                    var1405 = var894;
                                    var1406 = var929;
                                    var1407 = var916;
                                }
                                if (var1406 < var1404) {
                                    var1418 = var1404;
                                    var1404 = var1406;
                                    var1406 = var1418;
                                    var1419 = var1405;
                                    var1405 = var1407;
                                    var1407 = var1419;
                                }
                                var1420 = var1406 - var1404;
                                var1421 = var1407 - var1405;
                                var1425 = Math.floor((var1407 - var1405 < 0 ? -var1421 : var1421));
                                var1429 = Math.floor(var1420 / 2.0);
                                var1430 = var1405;
                                var1431 = (var1405 < var1407 ? 1 : -1);
                                var1432 = true;
                                if (var1417) {
                                    var1435 = var1406 + 1;
                                    for (var1436 in var1404...var1435) {
                                        var1437 = var86(var1430, var1436);
                                        if (!var1437) {
                                            var1432 = false;
                                            break;
                                        }
                                        var1439 = var1429 - var1425;
                                        var1429 = var1439;
                                        if (var1439 < 0) {
                                            var1430 += var1431;
                                            var1429 += var1420;
                                        }
                                    }
                                } else {
                                    var1445 = var1406 + 1;
                                    for (var1446 in var1404...var1445) {
                                        var1447 = var86(var1446, var1430);
                                        if (!var1447) {
                                            var1432 = false;
                                            break;
                                        }
                                        var1449 = var1429 - var1425;
                                        var1429 = var1449;
                                        if (var1449 < 0) {
                                            var1430 += var1431;
                                            var1429 += var1420;
                                        }
                                    }
                                }
                                var885 = var1432;
                            } else {
                                var885 = false;
                            }
                        }
                    }
                } else {
                    var885 = false;
                }
                if (var885) {
                    this.push(e2);
                    owner8 = this.owner;
                    ownerCd2 = this.owner.cd;
                    var1457 = e2.__uid;
                    var1460 = 1505755136 | (e2.__uid & 2097151);
                    owner9 = this.owner;
                    ownerCd = this.owner.cd;
                    baseFps2 = ownerCd.baseFps;
                    var1464 = 0.6 * ownerCd.baseFps;
                    fastCheck2 = ownerCd2.fastCheck;
                    exists2 = ownerCd2.fastCheck.exists(var1460);
                    if (exists2) {
                        var1467 = true;
                    } else {
                        var1470 = Math.ffloor(var1464 * 1000.0);
                        var1472 = var1470 / 1000.0;
                        fastCheck3 = ownerCd2.fastCheck;
                        get2 = ownerCd2.fastCheck.get(var1460);
                        var88 = get2;
                        if (var88 == null || var1472 >= var88.frames || !false) {
                            if (var1472 <= 0.0 && var88 != null) {
                                if (var88 != null) {
                                    cdList2 = cast ownerCd2.cdList;
                                    ownerCd2.cdList.remove(var88);
                                    var88.frames = 0.0;
                                    ownerCd2.fastCheck.remove(var88.k);
                                }
                            } else {
                                if (var88 != null) {
                                    var88.frames = var1472;
                                } else {
                                    cdInst = new tool.Cooldown.CdInst(var1460, var1472);
                                    fastCheck4 = ownerCd2.fastCheck;
                                    ownerCd2.fastCheck.set(var1460, cdInst);
                                    ownerCd2.cdList.push(cdInst);
                                }
                            }
                        }
                        var1467 = false;
                    }
                    if (!var1467) {
                        a = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
                        tool.atk.AttackUtils.hit(a, e2);
                        if (!Std.is(e2, en.inter.BreakableProp)) {
                            owner10 = this.owner;
                            lAudio2 = this.owner._level.lAudio;
                            loader = hxd.Res.get_loader();
                            loadCache2 = loader.loadCache("sfx/weapon/weapon_shovel_hit.wav", hxd.res.Sound);
                            lAudio2.playEventOn((cast loadCache2 : hxd.res.Sound), this.owner, 0.4, null, null);
                            owner11 = this.owner;
                            owner12 = this.owner;
                            owner3 = this.owner;
                            fx2 = this.owner._level.fx;
                            cx24 = owner11.cx;
                            cx25 = owner11.cx;
                            xr13 = owner11.xr;
                            var1500 = cx25 + owner11.xr;
                            cy34 = owner12.cy;
                            cy35 = owner12.cy;
                            yr18 = owner12.yr;
                            var1506 = cy35 + owner12.yr;
                            hei11 = owner12.hei;
                            var1511 = owner12.hei * 0.5;
                            owner13 = this.owner;
                            fx2.hitLines(var1500 * 24.0, var1506 * 24.0 - var1511, this.owner.dir, 8283087, null);
                            diminishingFactor = e2.getDiminishingFactor(45, 3, 10, null);
                            e2.setAffectS(8, 0.1 * diminishingFactor, 0.0, null);
                            dashingF2 = this.dashingF;
                            var1528 = this.dashingF * 0.7;
                            this.dashingF = var1528;
                            owner14 = this.owner;
                            bdx2 = owner14.bdx;
                            owner14.bdx *= 0.7;
                        }
                    }
                }
            }
            if (this.owner._level != null) {
                var106 = 5;
                infosFlagsProps = this.owner._level.map.infos.flagsProps;
                if (null != null) {
                    var1547 = infosFlagsProps.genFlags & 1 << cast(null, Int) != 0;
                } else {
                    if (null != null) {
                        var1547 = infosFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
                    } else {
                        if (var106 != null) {
                            var1547 = infosFlagsProps.gameplayFlags & 1 << cast(var106, Int) != 0;
                        } else {
                            if (null != null) {
                                var1547 = infosFlagsProps.metaFlags & 1 << cast(null, Int) != 0;
                            } else {
                                var1547 = null == null || infosFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                            }
                        }
                    }
                }
            } else {
                var1547 = false;
            }
            if (var1547) {
                for (entity in this.owner._level.listCurrentQuadElements) {
                    frontArea3 = this.frontArea;
                    if (entity.life > 0 && !entity.destroyed) {
                        if (entity.useRectHitbox) {
                            if (frontArea3.isCircle) {
                                if (frontArea3.relativeTo == null) {
                                    var1589 = frontArea3.x;
                                } else {
                                    relativeTo45 = frontArea3.relativeTo;
                                    cx26 = relativeTo45.cx;
                                    cx27 = relativeTo45.cx;
                                    xr14 = relativeTo45.xr;
                                    var1596 = (cx27 + relativeTo45.xr) * 24.0;
                                    relativeTo3 = frontArea3.relativeTo;
                                    var1589 = var1596 + frontArea3.x * frontArea3.relativeTo.dir;
                                }
                                entityCx = entity.cx;
                                entityCx2 = entity.cx;
                                entityXr = entity.xr;
                                var1606 = (entityCx2 + entity.xr) * 24.0;
                                entityRadius = entity.radius;
                                var1608 = var1606 - entity.radius;
                                widPx12 = frontArea3.widPx;
                                if (var1589 >= var1608 - frontArea3.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                    if (frontArea3.relativeTo == null) {
                                        var1620 = frontArea3.x;
                                    } else {
                                        relativeTo46 = frontArea3.relativeTo;
                                        cx28 = relativeTo46.cx;
                                        cx29 = relativeTo46.cx;
                                        xr15 = relativeTo46.xr;
                                        var1627 = (cx29 + relativeTo46.xr) * 24.0;
                                        relativeTo47 = frontArea3.relativeTo;
                                        var1620 = var1627 + frontArea3.x * frontArea3.relativeTo.dir;
                                    }
                                    entityCx3 = entity.cx;
                                    entityCx4 = entity.cx;
                                    entityXr2 = entity.xr;
                                    var1638 = (entityCx4 + entity.xr) * 24.0;
                                    entityRadius2 = entity.radius;
                                    var1640 = var1638 + entity.radius;
                                    widPx13 = frontArea3.widPx;
                                    var1651 = var1620 < var1640 + frontArea3.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var1651 = false;
                                }
                                if (var1651) {
                                    if (frontArea3.relativeTo == null) {
                                        var1653 = frontArea3.y;
                                    } else {
                                        relativeTo48 = frontArea3.relativeTo;
                                        if (frontArea3.relativeTo.affects[0].length > 0) {
                                            relativeTo49 = frontArea3.relativeTo;
                                            cy36 = relativeTo49.cy;
                                            cy37 = relativeTo49.cy;
                                            yr19 = relativeTo49.yr;
                                            var1669 = (cy37 + relativeTo49.yr) * 24.0;
                                            relativeTo50 = frontArea3.relativeTo;
                                            var1653 = var1669 - frontArea3.relativeTo.hei * 0.5 + frontArea3.y;
                                        } else {
                                            relativeTo51 = frontArea3.relativeTo;
                                            cy38 = relativeTo51.cy;
                                            cy39 = relativeTo51.cy;
                                            yr20 = relativeTo51.yr;
                                            var1682 = (cy39 + relativeTo51.yr) * 24.0;
                                            hei12 = relativeTo51.hei;
                                            var1653 = var1682 - relativeTo51.hei * 0.5 + frontArea3.y;
                                        }
                                    }
                                    entityCy = entity.cy;
                                    entityCy2 = entity.cy;
                                    entityYr = entity.yr;
                                    var1693 = (entityCy2 + entity.yr) * 24.0;
                                    entityHei = entity.hei;
                                    var1697 = var1693 - entity.hei * 0.5;
                                    entityHei2 = entity.hei;
                                    var1701 = var1697 - entity.hei * 0.5;
                                    widPx14 = frontArea3.widPx;
                                    var1712 = var1653 >= var1701 - frontArea3.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var1712 = false;
                                }
                                if (var1712) {
                                    if (frontArea3.relativeTo == null) {
                                        var1714 = frontArea3.y;
                                    } else {
                                        relativeTo52 = frontArea3.relativeTo;
                                        if (frontArea3.relativeTo.affects[0].length > 0) {
                                            relativeTo53 = frontArea3.relativeTo;
                                            cy40 = relativeTo53.cy;
                                            cy41 = relativeTo53.cy;
                                            yr21 = relativeTo53.yr;
                                            var1730 = (cy41 + relativeTo53.yr) * 24.0;
                                            relativeTo54 = frontArea3.relativeTo;
                                            var1714 = var1730 - frontArea3.relativeTo.hei * 0.5 + frontArea3.y;
                                        } else {
                                            relativeTo55 = frontArea3.relativeTo;
                                            cy42 = relativeTo55.cy;
                                            cy43 = relativeTo55.cy;
                                            yr22 = relativeTo55.yr;
                                            var1743 = (cy43 + relativeTo55.yr) * 24.0;
                                            hei13 = relativeTo55.hei;
                                            var1714 = var1743 - relativeTo55.hei * 0.5 + frontArea3.y;
                                        }
                                    }
                                    entityCy3 = entity.cy;
                                    entityCy4 = entity.cy;
                                    entityYr2 = entity.yr;
                                    var1754 = (entityCy4 + entity.yr) * 24.0;
                                    entityHei3 = entity.hei;
                                    var1758 = var1754 - entity.hei * 0.5;
                                    entityHei4 = entity.hei;
                                    var1762 = var1758 + entity.hei * 0.5;
                                    widPx15 = frontArea3.widPx;
                                    var1585 = var1714 < var1762 + frontArea3.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var1585 = false;
                                }
                            } else {
                                if (frontArea3.relativeTo == null) {
                                    var1776 = frontArea3.x;
                                } else {
                                    relativeTo56 = frontArea3.relativeTo;
                                    cx30 = relativeTo56.cx;
                                    cx31 = relativeTo56.cx;
                                    xr16 = relativeTo56.xr;
                                    var1783 = (cx31 + relativeTo56.xr) * 24.0;
                                    relativeTo57 = frontArea3.relativeTo;
                                    var1776 = var1783 + frontArea3.x * frontArea3.relativeTo.dir;
                                }
                                entityCx5 = entity.cx;
                                entityCx6 = entity.cx;
                                entityXr3 = entity.xr;
                                var1794 = (entityCx6 + entity.xr) * 24.0;
                                entityRadius3 = entity.radius;
                                var1796 = var1794 - entity.radius;
                                widPx16 = frontArea3.widPx;
                                if (var1776 >= var1796 - frontArea3.widPx * 0.5) {
                                    if (frontArea3.relativeTo == null) {
                                        var1802 = frontArea3.x;
                                    } else {
                                        relativeTo58 = frontArea3.relativeTo;
                                        cx32 = relativeTo58.cx;
                                        cx33 = relativeTo58.cx;
                                        xr17 = relativeTo58.xr;
                                        var1809 = (cx33 + relativeTo58.xr) * 24.0;
                                        relativeTo59 = frontArea3.relativeTo;
                                        var1802 = var1809 + frontArea3.x * frontArea3.relativeTo.dir;
                                    }
                                    entityCx7 = entity.cx;
                                    entityCx8 = entity.cx;
                                    entityXr4 = entity.xr;
                                    var1820 = (entityCx8 + entity.xr) * 24.0;
                                    entityRadius4 = entity.radius;
                                    var1822 = var1820 + entity.radius;
                                    widPx17 = frontArea3.widPx;
                                    var1827 = var1802 < var1822 + frontArea3.widPx * 0.5;
                                } else {
                                    var1827 = false;
                                }
                                if (var1827) {
                                    if (frontArea3.relativeTo == null) {
                                        var1829 = frontArea3.y;
                                    } else {
                                        relativeTo60 = frontArea3.relativeTo;
                                        if (frontArea3.relativeTo.affects[0].length > 0) {
                                            relativeTo61 = frontArea3.relativeTo;
                                            cy44 = relativeTo61.cy;
                                            cy45 = relativeTo61.cy;
                                            yr23 = relativeTo61.yr;
                                            var1845 = (cy45 + relativeTo61.yr) * 24.0;
                                            relativeTo62 = frontArea3.relativeTo;
                                            var1829 = var1845 - frontArea3.relativeTo.hei * 0.5 + frontArea3.y;
                                        } else {
                                            relativeTo63 = frontArea3.relativeTo;
                                            cy46 = relativeTo63.cy;
                                            cy47 = relativeTo63.cy;
                                            yr24 = relativeTo63.yr;
                                            var1858 = (cy47 + relativeTo63.yr) * 24.0;
                                            hei14 = relativeTo63.hei;
                                            var1829 = var1858 - relativeTo63.hei * 0.5 + frontArea3.y;
                                        }
                                    }
                                    entityCy5 = entity.cy;
                                    entityCy6 = entity.cy;
                                    entityYr3 = entity.yr;
                                    var1869 = (entityCy6 + entity.yr) * 24.0;
                                    entityHei5 = entity.hei;
                                    var1873 = var1869 - entity.hei * 0.5;
                                    entityHei6 = entity.hei;
                                    var1877 = var1873 - entity.hei * 0.5;
                                    heiPx6 = frontArea3.heiPx;
                                    var1882 = var1829 >= var1877 - frontArea3.heiPx * 0.5;
                                } else {
                                    var1882 = false;
                                }
                                if (var1882) {
                                    if (frontArea3.relativeTo == null) {
                                        var1884 = frontArea3.y;
                                    } else {
                                        relativeTo64 = frontArea3.relativeTo;
                                        if (frontArea3.relativeTo.affects[0].length > 0) {
                                            relativeTo65 = frontArea3.relativeTo;
                                            cy48 = relativeTo65.cy;
                                            cy49 = relativeTo65.cy;
                                            yr25 = relativeTo65.yr;
                                            var1900 = (cy49 + relativeTo65.yr) * 24.0;
                                            relativeTo66 = frontArea3.relativeTo;
                                            var1884 = var1900 - frontArea3.relativeTo.hei * 0.5 + frontArea3.y;
                                        } else {
                                            relativeTo67 = frontArea3.relativeTo;
                                            cy50 = relativeTo67.cy;
                                            cy51 = relativeTo67.cy;
                                            yr26 = relativeTo67.yr;
                                            var1913 = (cy51 + relativeTo67.yr) * 24.0;
                                            hei15 = relativeTo67.hei;
                                            var1884 = var1913 - relativeTo67.hei * 0.5 + frontArea3.y;
                                        }
                                    }
                                    entityCy7 = entity.cy;
                                    entityCy8 = entity.cy;
                                    entityYr4 = entity.yr;
                                    var1924 = (entityCy8 + entity.yr) * 24.0;
                                    entityHei7 = entity.hei;
                                    var1928 = var1924 - entity.hei * 0.5;
                                    entityHei8 = entity.hei;
                                    var1932 = var1928 + entity.hei * 0.5;
                                    heiPx7 = frontArea3.heiPx;
                                    var1585 = var1884 < var1932 + frontArea3.heiPx * 0.5;
                                } else {
                                    var1585 = false;
                                }
                            }
                        } else {
                            if (frontArea3.isCircle) {
                                if (frontArea3.relativeTo == null) {
                                    var1942 = frontArea3.x;
                                } else {
                                    relativeTo68 = frontArea3.relativeTo;
                                    cx34 = relativeTo68.cx;
                                    cx35 = relativeTo68.cx;
                                    xr18 = relativeTo68.xr;
                                    var1947 = cx35 + relativeTo68.xr;
                                    relativeTo69 = frontArea3.relativeTo;
                                    var1942 = var1947 * 24.0 + frontArea3.x * frontArea3.relativeTo.dir;
                                }
                                if (frontArea3.relativeTo == null) {
                                    var1958 = frontArea3.y;
                                } else {
                                    relativeTo70 = frontArea3.relativeTo;
                                    if (frontArea3.relativeTo.affects[0].length > 0) {
                                        relativeTo71 = frontArea3.relativeTo;
                                        cy52 = relativeTo71.cy;
                                        cy53 = relativeTo71.cy;
                                        yr27 = relativeTo71.yr;
                                        var1972 = cy53 + relativeTo71.yr;
                                        relativeTo72 = frontArea3.relativeTo;
                                        var1958 = var1972 * 24.0 - frontArea3.relativeTo.hei * 0.5 + frontArea3.y;
                                    } else {
                                        relativeTo73 = frontArea3.relativeTo;
                                        cy54 = relativeTo73.cy;
                                        cy55 = relativeTo73.cy;
                                        yr28 = relativeTo73.yr;
                                        var1986 = cy55 + relativeTo73.yr;
                                        hei16 = relativeTo73.hei;
                                        var1958 = var1986 * 24.0 - relativeTo73.hei * 0.5 + frontArea3.y;
                                    }
                                }
                                entityCx9 = entity.cx;
                                entityCx10 = entity.cx;
                                entityXr5 = entity.xr;
                                var2000 = (entityCx10 + entity.xr) * 24.0;
                                entityCy9 = entity.cy;
                                entityCy10 = entity.cy;
                                entityYr5 = entity.yr;
                                var2006 = (entityCy10 + entity.yr) * 24.0;
                                entityHei9 = entity.hei;
                                var2010 = var2006 - entity.hei * 0.5;
                                widPx18 = frontArea3.widPx;
                                var2024 = frontArea3.widPx / 24.0 * 24.0 * 0.5;
                                entityRadius5 = entity.radius;
                                var2026 = var2024 + entity.radius;
                                widPx19 = frontArea3.widPx;
                                var2029 = frontArea3.widPx / 24.0;
                                entityRadius6 = entity.radius;
                                var1585 = (var1942 - var2000) * (var1942 - var2000) + (var1958 - var2010) * (var1958 - var2010) <= var2026 * (var2029 * 24.0 * 0.5 + entity.radius);
                            } else {
                                if (frontArea3.relativeTo == null) {
                                    var2040 = frontArea3.x;
                                } else {
                                    relativeTo74 = frontArea3.relativeTo;
                                    cx36 = relativeTo74.cx;
                                    cx37 = relativeTo74.cx;
                                    xr19 = relativeTo74.xr;
                                    var2045 = cx37 + relativeTo74.xr;
                                    relativeTo75 = frontArea3.relativeTo;
                                    var2040 = var2045 * 24.0 + frontArea3.x * frontArea3.relativeTo.dir;
                                }
                                entityCx11 = entity.cx;
                                entityCx12 = entity.cx;
                                entityXr6 = entity.xr;
                                var2059 = (entityCx12 + entity.xr) * 24.0;
                                widPx20 = frontArea3.widPx;
                                var2063 = var2040 - frontArea3.widPx * 0.5;
                                entityRadius7 = entity.radius;
                                if (var2059 >= var2063 - entity.radius * 0.75) {
                                    if (frontArea3.relativeTo == null) {
                                        var2070 = frontArea3.x;
                                    } else {
                                        relativeTo76 = frontArea3.relativeTo;
                                        cx38 = relativeTo76.cx;
                                        cx39 = relativeTo76.cx;
                                        xr20 = relativeTo76.xr;
                                        var2075 = cx39 + relativeTo76.xr;
                                        relativeTo77 = frontArea3.relativeTo;
                                        var2070 = var2075 * 24.0 + frontArea3.x * frontArea3.relativeTo.dir;
                                    }
                                    entityCx13 = entity.cx;
                                    entityCx14 = entity.cx;
                                    entityXr7 = entity.xr;
                                    var2087 = entityCx14 + entity.xr;
                                    widPx21 = frontArea3.widPx;
                                    var2093 = var2070 + frontArea3.widPx * 0.5;
                                    entityRadius8 = entity.radius;
                                    var2098 = var2087 * 24.0 < var2093 + entity.radius * 0.75;
                                } else {
                                    var2098 = false;
                                }
                                if (var2098) {
                                    if (frontArea3.relativeTo == null) {
                                        var2101 = frontArea3.y;
                                    } else {
                                        relativeTo78 = frontArea3.relativeTo;
                                        if (frontArea3.relativeTo.affects[0].length > 0) {
                                            relativeTo79 = frontArea3.relativeTo;
                                            cy56 = relativeTo79.cy;
                                            cy57 = relativeTo79.cy;
                                            yr29 = relativeTo79.yr;
                                            var2115 = cy57 + relativeTo79.yr;
                                            relativeTo80 = frontArea3.relativeTo;
                                            var2101 = var2115 * 24.0 - frontArea3.relativeTo.hei * 0.5 + frontArea3.y;
                                        } else {
                                            relativeTo81 = frontArea3.relativeTo;
                                            cy58 = relativeTo81.cy;
                                            cy59 = relativeTo81.cy;
                                            yr30 = relativeTo81.yr;
                                            var2129 = cy59 + relativeTo81.yr;
                                            hei17 = relativeTo81.hei;
                                            var2101 = var2129 * 24.0 - relativeTo81.hei * 0.5 + frontArea3.y;
                                        }
                                    }
                                    entityCy11 = entity.cy;
                                    entityCy12 = entity.cy;
                                    entityYr6 = entity.yr;
                                    var2143 = (entityCy12 + entity.yr) * 24.0;
                                    entityHei10 = entity.hei;
                                    var2147 = var2143 - entity.hei * 0.5;
                                    heiPx8 = frontArea3.heiPx;
                                    var2151 = var2101 - frontArea3.heiPx * 0.5;
                                    entityRadius9 = entity.radius;
                                    var2156 = var2147 >= var2151 - entity.radius * 0.75;
                                } else {
                                    var2156 = false;
                                }
                                if (var2156) {
                                    if (frontArea3.relativeTo == null) {
                                        var2159 = frontArea3.y;
                                    } else {
                                        relativeTo82 = frontArea3.relativeTo;
                                        if (frontArea3.relativeTo.affects[0].length > 0) {
                                            relativeTo83 = frontArea3.relativeTo;
                                            cy60 = relativeTo83.cy;
                                            cy61 = relativeTo83.cy;
                                            yr31 = relativeTo83.yr;
                                            var2173 = cy61 + relativeTo83.yr;
                                            relativeTo84 = frontArea3.relativeTo;
                                            var2159 = var2173 * 24.0 - frontArea3.relativeTo.hei * 0.5 + frontArea3.y;
                                        } else {
                                            relativeTo85 = frontArea3.relativeTo;
                                            cy62 = relativeTo85.cy;
                                            cy63 = relativeTo85.cy;
                                            yr32 = relativeTo85.yr;
                                            var2187 = cy63 + relativeTo85.yr;
                                            hei18 = relativeTo85.hei;
                                            var2159 = var2187 * 24.0 - relativeTo85.hei * 0.5 + frontArea3.y;
                                        }
                                    }
                                    entityCy13 = entity.cy;
                                    entityCy14 = entity.cy;
                                    entityYr7 = entity.yr;
                                    var2201 = (entityCy14 + entity.yr) * 24.0;
                                    entityHei11 = entity.hei;
                                    var2205 = var2201 - entity.hei * 0.5;
                                    heiPx9 = frontArea3.heiPx;
                                    var2209 = var2159 + frontArea3.heiPx * 0.5;
                                    entityRadius10 = entity.radius;
                                    var1585 = var2205 < var2209 + entity.radius * 0.75;
                                } else {
                                    var1585 = false;
                                }
                            }
                        }
                    } else {
                        var1585 = false;
                    }
                    if (var1585) {
                        a = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
                        tool.atk.AttackUtils.hit(a, entity);
                    }
                }
            }
            this.dashingF -= 1.0;
            if (this.owner.moveBlocked()) {
                this.cancelDash();
            }
            if (this.dashingF <= 0.0) {
                this.cancelDash();
                if (!this.owner.isChargingSkill()) {
                    this.owner.spr.get_anim().stopWithStateAnims();
                }
            }
        }
    }

    public override function onShieldHolding(ratio: Float): Void {
        var owner3: en.Hero;
        var owner2: en.Hero;
        if (this.item.hasAffix("ChargedDash") && !this.hasDashCharged) {
            this.owner._level.fx.chargeCaster(this.owner, ratio, 16411901);
            if (ratio >= 1.0) {
                this.hasDashCharged = true;
                this.dashMul = cast((cast Data.affix.byId.get("ChargedDash") : { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; }).props.multiplier, Float);
                this.fxColor = 16411901;
                owner3 = this.owner;
                owner2 = this.owner;
                this.owner._level.fx.radiusFlask((owner3.cx + owner3.xr) * 24.0, (owner2.cy + owner2.yr) * 24.0 - owner2.hei * 0.5, 16411901);
            }
        }
    }

    public override function onShieldReleased(): Void {
        if (this.hasDashCharged) {
            super.startParry();
        }
    }
}
