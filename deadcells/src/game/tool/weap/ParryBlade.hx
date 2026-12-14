// This file has been completely decompiled.
package tool.weap;

import level.Platform;
import tool.Cooldown.Weapon;
import en.Active;
class ParryBlade extends tool.Cooldown.Weapon {
    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
    }

    public override function onExecute(): Bool {
        var var45: Float;
        var var49: Float;
        var var51: Int;
        var pf: Platform;
        var var58: Float;
        var e: tool.Team.TeamIterator;
        var e1: Entity;
        super.onExecute();
        var owner2: en.Hero = this.owner;
        var ownerDir: Int = this.owner.dir;
        var propsBump: Float = cast(super.get_curSkillInf().props.bump, Float);
        var var32: Float = ownerDir * propsBump;
        if (owner2.life > 0 && !owner2.destroyed) {
            var var35: Int = (var32 > 0.0 ? 1 : -1);
            var var43: Float = 0.5 + (owner2.dx + owner2.bdx + (var32 < 0.0 ? -var32 : var32)) * 5.0;
            if (owner2.get_pf() == null) {
                var45 = 0.0;
            } else {
                var49 = owner2.cx + owner2.xr;
                if (var35 == -1) {
                    var51 = owner2.get_pf().left;
                } else {
                    pf = owner2.get_pf();
                    var51 = pf.left + pf.wid - 1 + 1;
                }
                var58 = var49 - var51;
                var45 = (var58 < 0.0 ? -var58 : var58);
            }
            if (var43 < var45) {
                owner2.bump(var32, 0.0, true);
            }
        }
        this.owner._level.viewport.bumpDir(this.owner.dir, this.itemInf.props.bump);
        var anyHit: Bool = false;
        var owner3: en.Hero = this.owner;
        if (owner3._team == null) {
            e = null;
        } else {
            var var67: tool.Team = owner3._team;
            e = var67.opponentsIterator.reset(var67);
        }
        while (e.hasNext()) {
            e1 = e.next();
            if (super.canHit(e1, null)) {
                this.hitFromWeapon(e1);
                anyHit = true;
            }
        }
        return anyHit;
    }

    public override function doAreaEffect(area: tool.Area): Void {
        var var18: Float;
        var areaRelativeTo2: Entity;
        var cx2: Int;
        var cx3: Float;
        var xr2: Float;
        var var54: Float;
        var areaRelativeTo: Entity;
        var eCx: Int;
        var eCx2: Float;
        var eXr: Float;
        var var63: Float;
        var eRadius: Float;
        var var65: Float;
        var areaWidPx: Float;
        var var76: Float;
        var areaRelativeTo3: Entity;
        var cx4: Int;
        var cx5: Float;
        var xr3: Float;
        var var83: Float;
        var areaRelativeTo4: Entity;
        var eCx3: Int;
        var eCx4: Float;
        var eXr2: Float;
        var var94: Float;
        var eRadius2: Float;
        var var96: Float;
        var areaWidPx2: Float;
        var var23: Bool;
        var var107: Float;
        var areaRelativeTo5: Entity;
        var areaRelativeTo6: Entity;
        var cy2: Int;
        var cy3: Float;
        var yr2: Float;
        var var122: Float;
        var areaRelativeTo7: Entity;
        var areaRelativeTo8: Entity;
        var cy4: Int;
        var cy5: Float;
        var yr3: Float;
        var var135: Float;
        var hei2: Float;
        var eCy: Int;
        var eCy2: Float;
        var eYr: Float;
        var var146: Float;
        var eHei: Float;
        var var150: Float;
        var eHei2: Float;
        var var154: Float;
        var areaWidPx3: Float;
        var var25: Bool;
        var var166: Float;
        var areaRelativeTo9: Entity;
        var areaRelativeTo10: Entity;
        var cy6: Int;
        var cy7: Float;
        var yr4: Float;
        var var182: Float;
        var areaRelativeTo11: Entity;
        var areaRelativeTo12: Entity;
        var cy8: Int;
        var cy9: Float;
        var yr5: Float;
        var var195: Float;
        var hei3: Float;
        var eCy3: Int;
        var eCy4: Float;
        var eYr2: Float;
        var var206: Float;
        var eHei3: Float;
        var var210: Float;
        var eHei4: Float;
        var var214: Float;
        var areaWidPx4: Float;
        var var45: Bool;
        var var228: Float;
        var areaRelativeTo13: Entity;
        var cx6: Int;
        var cx7: Float;
        var xr4: Float;
        var var235: Float;
        var areaRelativeTo14: Entity;
        var eCx5: Int;
        var eCx6: Float;
        var eXr3: Float;
        var var246: Float;
        var eRadius3: Float;
        var var248: Float;
        var areaWidPx5: Float;
        var var254: Float;
        var areaRelativeTo15: Entity;
        var cx8: Int;
        var cx9: Float;
        var xr5: Float;
        var var261: Float;
        var areaRelativeTo16: Entity;
        var eCx7: Int;
        var eCx8: Float;
        var eXr4: Float;
        var var272: Float;
        var eRadius4: Float;
        var var274: Float;
        var areaWidPx6: Float;
        var var279: Bool;
        var var281: Float;
        var areaRelativeTo17: Entity;
        var areaRelativeTo18: Entity;
        var cy10: Int;
        var cy11: Float;
        var yr6: Float;
        var var297: Float;
        var areaRelativeTo19: Entity;
        var areaRelativeTo20: Entity;
        var cy12: Int;
        var cy13: Float;
        var yr7: Float;
        var var310: Float;
        var hei4: Float;
        var eCy5: Int;
        var eCy6: Float;
        var eYr3: Float;
        var var321: Float;
        var eHei5: Float;
        var var325: Float;
        var eHei6: Float;
        var var329: Float;
        var areaHeiPx: Float;
        var var334: Bool;
        var var336: Float;
        var areaRelativeTo21: Entity;
        var areaRelativeTo22: Entity;
        var cy14: Int;
        var cy15: Float;
        var yr8: Float;
        var var352: Float;
        var areaRelativeTo23: Entity;
        var areaRelativeTo24: Entity;
        var cy16: Int;
        var cy17: Float;
        var yr9: Float;
        var var365: Float;
        var hei5: Float;
        var eCy7: Int;
        var eCy8: Float;
        var eYr4: Float;
        var var376: Float;
        var eHei7: Float;
        var var380: Float;
        var eHei8: Float;
        var var384: Float;
        var areaHeiPx2: Float;
        var var17: Float;
        var areaRelativeTo25: Entity;
        var cx10: Int;
        var cx11: Float;
        var xr6: Float;
        var var398: Float;
        var areaRelativeTo26: Entity;
        var var409: Float;
        var areaRelativeTo27: Entity;
        var areaRelativeTo28: Entity;
        var cy18: Int;
        var cy19: Float;
        var yr10: Float;
        var var423: Float;
        var areaRelativeTo29: Entity;
        var areaRelativeTo30: Entity;
        var cy20: Int;
        var cy21: Float;
        var yr11: Float;
        var var437: Float;
        var hei6: Float;
        var eCx9: Int;
        var eCx10: Float;
        var eXr5: Float;
        var var451: Float;
        var eCy9: Int;
        var eCy10: Float;
        var eYr5: Float;
        var var457: Float;
        var eHei9: Float;
        var var461: Float;
        var areaWidPx7: Float;
        var var474: Float;
        var eRadius5: Float;
        var var476: Float;
        var areaWidPx8: Float;
        var var478: Float;
        var eRadius6: Float;
        var var489: Float;
        var areaRelativeTo31: Entity;
        var cx12: Int;
        var cx13: Float;
        var xr7: Float;
        var var494: Float;
        var areaRelativeTo32: Entity;
        var eCx11: Int;
        var eCx12: Float;
        var eXr6: Float;
        var var508: Float;
        var areaWidPx9: Float;
        var var512: Float;
        var eRadius7: Float;
        var var519: Float;
        var areaRelativeTo33: Entity;
        var cx14: Int;
        var cx15: Float;
        var xr8: Float;
        var var524: Float;
        var areaRelativeTo34: Entity;
        var eCx13: Int;
        var eCx14: Float;
        var eXr7: Float;
        var var536: Float;
        var areaWidPx10: Float;
        var var542: Float;
        var eRadius8: Float;
        var var547: Bool;
        var var550: Float;
        var areaRelativeTo35: Entity;
        var areaRelativeTo36: Entity;
        var cy22: Int;
        var cy23: Float;
        var yr12: Float;
        var var564: Float;
        var areaRelativeTo37: Entity;
        var areaRelativeTo38: Entity;
        var cy24: Int;
        var cy25: Float;
        var yr13: Float;
        var var578: Float;
        var hei7: Float;
        var eCy11: Int;
        var eCy12: Float;
        var eYr6: Float;
        var var592: Float;
        var eHei10: Float;
        var var596: Float;
        var areaHeiPx3: Float;
        var var600: Float;
        var eRadius9: Float;
        var var605: Bool;
        var var608: Float;
        var areaRelativeTo39: Entity;
        var areaRelativeTo40: Entity;
        var cy26: Int;
        var cy27: Float;
        var yr14: Float;
        var var622: Float;
        var areaRelativeTo41: Entity;
        var areaRelativeTo42: Entity;
        var cy28: Int;
        var cy29: Float;
        var yr15: Float;
        var var636: Float;
        var hei8: Float;
        var eCy13: Int;
        var eCy14: Float;
        var eYr7: Float;
        var var650: Float;
        var eHei11: Float;
        var var654: Float;
        var areaHeiPx4: Float;
        var var658: Float;
        var eRadius10: Float;
        var item2: tool.InventItem;
        var itemKind: tool.InventItemKind;
        var var31: String = "";
        var var682: Bool;
        var var705: Float;
        var areaRelativeTo43: Entity;
        var cx16: Int;
        var cx17: Float;
        var xr9: Float;
        var var712: Float;
        var areaRelativeTo44: Entity;
        var bCx: Int;
        var bCx2: Float;
        var bXr: Float;
        var var723: Float;
        var bRadius: Float;
        var var725: Float;
        var areaWidPx11: Float;
        var var737: Float;
        var areaRelativeTo45: Entity;
        var cx18: Int;
        var cx19: Float;
        var xr10: Float;
        var var744: Float;
        var areaRelativeTo46: Entity;
        var bCx3: Int;
        var bCx4: Float;
        var bXr2: Float;
        var var755: Float;
        var bRadius2: Float;
        var var757: Float;
        var areaWidPx12: Float;
        var var768: Bool;
        var var770: Float;
        var areaRelativeTo47: Entity;
        var areaRelativeTo48: Entity;
        var cy30: Int;
        var cy31: Float;
        var yr16: Float;
        var var786: Float;
        var areaRelativeTo49: Entity;
        var areaRelativeTo50: Entity;
        var cy32: Int;
        var cy33: Float;
        var yr17: Float;
        var var799: Float;
        var hei9: Float;
        var bCy: Int;
        var bCy2: Float;
        var bYr: Float;
        var var810: Float;
        var bHei: Float;
        var var814: Float;
        var bHei2: Float;
        var var818: Float;
        var areaWidPx13: Float;
        var var829: Bool;
        var var831: Float;
        var areaRelativeTo51: Entity;
        var areaRelativeTo52: Entity;
        var cy34: Int;
        var cy35: Float;
        var yr18: Float;
        var var847: Float;
        var areaRelativeTo53: Entity;
        var areaRelativeTo54: Entity;
        var cy36: Int;
        var cy37: Float;
        var yr19: Float;
        var var860: Float;
        var hei10: Float;
        var bCy3: Int;
        var bCy4: Float;
        var bYr2: Float;
        var var871: Float;
        var bHei3: Float;
        var var875: Float;
        var bHei4: Float;
        var var879: Float;
        var areaWidPx14: Float;
        var var701: Bool;
        var var893: Float;
        var areaRelativeTo55: Entity;
        var cx20: Int;
        var cx21: Float;
        var xr11: Float;
        var var900: Float;
        var areaRelativeTo56: Entity;
        var bCx5: Int;
        var bCx6: Float;
        var bXr3: Float;
        var var911: Float;
        var bRadius3: Float;
        var var913: Float;
        var areaWidPx15: Float;
        var var919: Float;
        var areaRelativeTo57: Entity;
        var cx22: Int;
        var cx23: Float;
        var xr12: Float;
        var var926: Float;
        var areaRelativeTo58: Entity;
        var bCx7: Int;
        var bCx8: Float;
        var bXr4: Float;
        var var937: Float;
        var bRadius4: Float;
        var var939: Float;
        var areaWidPx16: Float;
        var var944: Bool;
        var var946: Float;
        var areaRelativeTo59: Entity;
        var areaRelativeTo60: Entity;
        var cy38: Int;
        var cy39: Float;
        var yr20: Float;
        var var962: Float;
        var areaRelativeTo61: Entity;
        var areaRelativeTo62: Entity;
        var cy40: Int;
        var cy41: Float;
        var yr21: Float;
        var var975: Float;
        var hei11: Float;
        var bCy5: Int;
        var bCy6: Float;
        var bYr3: Float;
        var var986: Float;
        var bHei5: Float;
        var var990: Float;
        var bHei6: Float;
        var var994: Float;
        var areaHeiPx5: Float;
        var var999: Bool;
        var var1001: Float;
        var areaRelativeTo63: Entity;
        var areaRelativeTo64: Entity;
        var cy42: Int;
        var cy43: Float;
        var yr22: Float;
        var var1017: Float;
        var areaRelativeTo65: Entity;
        var areaRelativeTo66: Entity;
        var cy44: Int;
        var cy45: Float;
        var yr23: Float;
        var var1030: Float;
        var hei12: Float;
        var bCy7: Int;
        var bCy8: Float;
        var bYr4: Float;
        var var1041: Float;
        var bHei7: Float;
        var var1045: Float;
        var bHei8: Float;
        var var1049: Float;
        var areaHeiPx6: Float;
        var var1059: Float;
        var areaRelativeTo67: Entity;
        var cx24: Int;
        var cx25: Float;
        var xr13: Float;
        var var1064: Float;
        var areaRelativeTo68: Entity;
        var var1075: Float;
        var areaRelativeTo69: Entity;
        var areaRelativeTo70: Entity;
        var cy46: Int;
        var cy47: Float;
        var yr24: Float;
        var var1089: Float;
        var areaRelativeTo71: Entity;
        var areaRelativeTo72: Entity;
        var cy48: Int;
        var cy49: Float;
        var yr25: Float;
        var var1103: Float;
        var hei13: Float;
        var bCx9: Int;
        var bCx10: Float;
        var bXr5: Float;
        var var1117: Float;
        var bCy9: Int;
        var bCy10: Float;
        var bYr5: Float;
        var var1123: Float;
        var bHei9: Float;
        var var1127: Float;
        var areaWidPx17: Float;
        var var1141: Float;
        var bRadius5: Float;
        var var1143: Float;
        var areaWidPx18: Float;
        var var1146: Float;
        var bRadius6: Float;
        var var1157: Float;
        var areaRelativeTo73: Entity;
        var cx26: Int;
        var cx27: Float;
        var xr14: Float;
        var var1162: Float;
        var areaRelativeTo74: Entity;
        var bCx11: Int;
        var bCx12: Float;
        var bXr6: Float;
        var var1176: Float;
        var areaWidPx19: Float;
        var var1180: Float;
        var bRadius7: Float;
        var var1187: Float;
        var areaRelativeTo75: Entity;
        var cx28: Int;
        var cx29: Float;
        var xr15: Float;
        var var1192: Float;
        var areaRelativeTo76: Entity;
        var bCx13: Int;
        var bCx14: Float;
        var bXr7: Float;
        var var1204: Float;
        var areaWidPx20: Float;
        var var1210: Float;
        var bRadius8: Float;
        var var1215: Bool;
        var var1218: Float;
        var areaRelativeTo77: Entity;
        var areaRelativeTo78: Entity;
        var cy50: Int;
        var cy51: Float;
        var yr26: Float;
        var var1232: Float;
        var areaRelativeTo79: Entity;
        var areaRelativeTo80: Entity;
        var cy52: Int;
        var cy53: Float;
        var yr27: Float;
        var var1246: Float;
        var hei14: Float;
        var bCy11: Int;
        var bCy12: Float;
        var bYr6: Float;
        var var1260: Float;
        var bHei10: Float;
        var var1264: Float;
        var areaHeiPx7: Float;
        var var1268: Float;
        var bRadius9: Float;
        var var1273: Bool;
        var var1276: Float;
        var areaRelativeTo81: Entity;
        var areaRelativeTo82: Entity;
        var cy54: Int;
        var cy55: Float;
        var yr28: Float;
        var var1290: Float;
        var areaRelativeTo83: Entity;
        var areaRelativeTo84: Entity;
        var cy56: Int;
        var cy57: Float;
        var yr29: Float;
        var var1304: Float;
        var hei15: Float;
        var bCy13: Int;
        var bCy14: Float;
        var bYr7: Float;
        var var1318: Float;
        var bHei11: Float;
        var var1322: Float;
        var areaHeiPx8: Float;
        var var1326: Float;
        var bRadius10: Float;
        var var1355: Float;
        var areaRelativeTo85: Entity;
        var cx30: Int;
        var cx31: Float;
        var xr16: Float;
        var var1362: Float;
        var areaRelativeTo86: Entity;
        var fCx: Int;
        var fCx2: Float;
        var fXr: Float;
        var var1373: Float;
        var fRadius: Float;
        var var1375: Float;
        var areaWidPx21: Float;
        var var1387: Float;
        var areaRelativeTo87: Entity;
        var cx32: Int;
        var cx33: Float;
        var xr17: Float;
        var var1394: Float;
        var areaRelativeTo88: Entity;
        var fCx3: Int;
        var fCx4: Float;
        var fXr2: Float;
        var var1405: Float;
        var fRadius2: Float;
        var var1407: Float;
        var areaWidPx22: Float;
        var var1418: Bool;
        var var1420: Float;
        var areaRelativeTo89: Entity;
        var areaRelativeTo90: Entity;
        var cy58: Int;
        var cy59: Float;
        var yr30: Float;
        var var1436: Float;
        var areaRelativeTo91: Entity;
        var areaRelativeTo92: Entity;
        var cy60: Int;
        var cy61: Float;
        var yr31: Float;
        var var1449: Float;
        var hei16: Float;
        var fCy: Int;
        var fCy2: Float;
        var fYr: Float;
        var var1460: Float;
        var fHei: Float;
        var var1464: Float;
        var fHei2: Float;
        var var1468: Float;
        var areaWidPx23: Float;
        var var1479: Bool;
        var var1481: Float;
        var areaRelativeTo93: Entity;
        var areaRelativeTo94: Entity;
        var cy62: Int;
        var cy63: Float;
        var yr32: Float;
        var var1497: Float;
        var areaRelativeTo95: Entity;
        var areaRelativeTo96: Entity;
        var cy64: Int;
        var cy65: Float;
        var yr33: Float;
        var var1510: Float;
        var hei17: Float;
        var fCy3: Int;
        var fCy4: Float;
        var fYr2: Float;
        var var1521: Float;
        var fHei3: Float;
        var var1525: Float;
        var fHei4: Float;
        var var1529: Float;
        var areaWidPx24: Float;
        var var1351: Bool;
        var var1543: Float;
        var areaRelativeTo97: Entity;
        var cx34: Int;
        var cx35: Float;
        var xr18: Float;
        var var1550: Float;
        var areaRelativeTo98: Entity;
        var fCx5: Int;
        var fCx6: Float;
        var fXr3: Float;
        var var1561: Float;
        var fRadius3: Float;
        var var1563: Float;
        var areaWidPx25: Float;
        var var1569: Float;
        var areaRelativeTo99: Entity;
        var cx36: Int;
        var cx37: Float;
        var xr19: Float;
        var var1576: Float;
        var areaRelativeTo100: Entity;
        var fCx7: Int;
        var fCx8: Float;
        var fXr4: Float;
        var var1587: Float;
        var fRadius4: Float;
        var var1589: Float;
        var areaWidPx26: Float;
        var var1594: Bool;
        var var1596: Float;
        var areaRelativeTo101: Entity;
        var areaRelativeTo102: Entity;
        var cy66: Int;
        var cy67: Float;
        var yr34: Float;
        var var1612: Float;
        var areaRelativeTo103: Entity;
        var areaRelativeTo104: Entity;
        var cy68: Int;
        var cy69: Float;
        var yr35: Float;
        var var1625: Float;
        var hei18: Float;
        var fCy5: Int;
        var fCy6: Float;
        var fYr3: Float;
        var var1636: Float;
        var fHei5: Float;
        var var1640: Float;
        var fHei6: Float;
        var var1644: Float;
        var areaHeiPx9: Float;
        var var1649: Bool;
        var var1651: Float;
        var areaRelativeTo105: Entity;
        var areaRelativeTo106: Entity;
        var cy70: Int;
        var cy71: Float;
        var yr36: Float;
        var var1667: Float;
        var areaRelativeTo107: Entity;
        var areaRelativeTo108: Entity;
        var cy72: Int;
        var cy73: Float;
        var yr37: Float;
        var var1680: Float;
        var hei19: Float;
        var fCy7: Int;
        var fCy8: Float;
        var fYr4: Float;
        var var1691: Float;
        var fHei7: Float;
        var var1695: Float;
        var fHei8: Float;
        var var1699: Float;
        var areaHeiPx10: Float;
        var var1709: Float;
        var areaRelativeTo109: Entity;
        var cx38: Int;
        var cx39: Float;
        var xr20: Float;
        var var1714: Float;
        var areaRelativeTo110: Entity;
        var var1725: Float;
        var areaRelativeTo111: Entity;
        var areaRelativeTo112: Entity;
        var cy74: Int;
        var cy75: Float;
        var yr38: Float;
        var var1739: Float;
        var areaRelativeTo113: Entity;
        var areaRelativeTo114: Entity;
        var cy76: Int;
        var cy77: Float;
        var yr39: Float;
        var var1753: Float;
        var hei20: Float;
        var fCx9: Int;
        var fCx10: Float;
        var fXr5: Float;
        var var1767: Float;
        var fCy9: Int;
        var fCy10: Float;
        var fYr5: Float;
        var var1773: Float;
        var fHei9: Float;
        var var1777: Float;
        var areaWidPx27: Float;
        var var1791: Float;
        var fRadius5: Float;
        var var1793: Float;
        var areaWidPx28: Float;
        var var1796: Float;
        var fRadius6: Float;
        var var1807: Float;
        var areaRelativeTo115: Entity;
        var cx40: Int;
        var cx41: Float;
        var xr21: Float;
        var var1812: Float;
        var areaRelativeTo116: Entity;
        var fCx11: Int;
        var fCx12: Float;
        var fXr6: Float;
        var var1826: Float;
        var areaWidPx29: Float;
        var var1830: Float;
        var fRadius7: Float;
        var var1837: Float;
        var areaRelativeTo117: Entity;
        var cx42: Int;
        var cx43: Float;
        var xr22: Float;
        var var1842: Float;
        var areaRelativeTo118: Entity;
        var fCx13: Int;
        var fCx14: Float;
        var fXr7: Float;
        var var1854: Float;
        var areaWidPx30: Float;
        var var1860: Float;
        var fRadius8: Float;
        var var1865: Bool;
        var var1868: Float;
        var areaRelativeTo119: Entity;
        var areaRelativeTo120: Entity;
        var cy78: Int;
        var cy79: Float;
        var yr40: Float;
        var var1882: Float;
        var areaRelativeTo121: Entity;
        var areaRelativeTo122: Entity;
        var cy80: Int;
        var cy81: Float;
        var yr41: Float;
        var var1896: Float;
        var hei21: Float;
        var fCy11: Int;
        var fCy12: Float;
        var fYr6: Float;
        var var1910: Float;
        var fHei10: Float;
        var var1914: Float;
        var areaHeiPx11: Float;
        var var1918: Float;
        var fRadius9: Float;
        var var1923: Bool;
        var var1926: Float;
        var areaRelativeTo123: Entity;
        var areaRelativeTo124: Entity;
        var cy82: Int;
        var cy83: Float;
        var yr42: Float;
        var var1940: Float;
        var areaRelativeTo125: Entity;
        var areaRelativeTo126: Entity;
        var cy84: Int;
        var cy85: Float;
        var yr43: Float;
        var var1954: Float;
        var hei22: Float;
        var fCy13: Int;
        var fCy14: Float;
        var fYr7: Float;
        var var1968: Float;
        var fHei11: Float;
        var var1972: Float;
        var areaHeiPx12: Float;
        var var1976: Float;
        var fRadius10: Float;
        var owner2: en.Hero;
        for (e in (cast pr.Level.inlineL41(this.owner._level.entitiesByClass, 27931) : Array<en.Grenade>)) {
            if (e.parent != null && e.life > 0 && !e.destroyed) {
                if (e.life > 0 && !e.destroyed) {
                    if (e.useRectHitbox) {
                        if (area.isCircle) {
                            if (area.relativeTo == null) {
                                var18 = area.x;
                            } else {
                                areaRelativeTo2 = area.relativeTo;
                                cx2 = areaRelativeTo2.cx;
                                cx3 = areaRelativeTo2.cx;
                                xr2 = areaRelativeTo2.xr;
                                var54 = (cx3 + areaRelativeTo2.xr) * 24.0;
                                areaRelativeTo = area.relativeTo;
                                var18 = var54 + area.x * area.relativeTo.dir;
                            }
                            eCx = e.cx;
                            eCx2 = e.cx;
                            eXr = e.xr;
                            var63 = (eCx2 + e.xr) * 24.0;
                            eRadius = e.radius;
                            var65 = var63 - e.radius;
                            areaWidPx = area.widPx;
                            if (var18 >= var65 - area.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                if (area.relativeTo == null) {
                                    var76 = area.x;
                                } else {
                                    areaRelativeTo3 = area.relativeTo;
                                    cx4 = areaRelativeTo3.cx;
                                    cx5 = areaRelativeTo3.cx;
                                    xr3 = areaRelativeTo3.xr;
                                    var83 = (cx5 + areaRelativeTo3.xr) * 24.0;
                                    areaRelativeTo4 = area.relativeTo;
                                    var76 = var83 + area.x * area.relativeTo.dir;
                                }
                                eCx3 = e.cx;
                                eCx4 = e.cx;
                                eXr2 = e.xr;
                                var94 = (eCx4 + e.xr) * 24.0;
                                eRadius2 = e.radius;
                                var96 = var94 + e.radius;
                                areaWidPx2 = area.widPx;
                                var23 = var76 < var96 + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var23 = false;
                            }
                            if (var23) {
                                if (area.relativeTo == null) {
                                    var107 = area.y;
                                } else {
                                    areaRelativeTo5 = area.relativeTo;
                                    if (area.relativeTo.affects[0].length > 0) {
                                        areaRelativeTo6 = area.relativeTo;
                                        cy2 = areaRelativeTo6.cy;
                                        cy3 = areaRelativeTo6.cy;
                                        yr2 = areaRelativeTo6.yr;
                                        var122 = (cy3 + areaRelativeTo6.yr) * 24.0;
                                        areaRelativeTo7 = area.relativeTo;
                                        var107 = var122 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        areaRelativeTo8 = area.relativeTo;
                                        cy4 = areaRelativeTo8.cy;
                                        cy5 = areaRelativeTo8.cy;
                                        yr3 = areaRelativeTo8.yr;
                                        var135 = (cy5 + areaRelativeTo8.yr) * 24.0;
                                        hei2 = areaRelativeTo8.hei;
                                        var107 = var135 - areaRelativeTo8.hei * 0.5 + area.y;
                                    }
                                }
                                eCy = e.cy;
                                eCy2 = e.cy;
                                eYr = e.yr;
                                var146 = (eCy2 + e.yr) * 24.0;
                                eHei = e.hei;
                                var150 = var146 - e.hei * 0.5;
                                eHei2 = e.hei;
                                var154 = var150 - e.hei * 0.5;
                                areaWidPx3 = area.widPx;
                                var25 = var107 >= var154 - area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var25 = false;
                            }
                            if (var25) {
                                if (area.relativeTo == null) {
                                    var166 = area.y;
                                } else {
                                    areaRelativeTo9 = area.relativeTo;
                                    if (area.relativeTo.affects[0].length > 0) {
                                        areaRelativeTo10 = area.relativeTo;
                                        cy6 = areaRelativeTo10.cy;
                                        cy7 = areaRelativeTo10.cy;
                                        yr4 = areaRelativeTo10.yr;
                                        var182 = (cy7 + areaRelativeTo10.yr) * 24.0;
                                        areaRelativeTo11 = area.relativeTo;
                                        var166 = var182 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        areaRelativeTo12 = area.relativeTo;
                                        cy8 = areaRelativeTo12.cy;
                                        cy9 = areaRelativeTo12.cy;
                                        yr5 = areaRelativeTo12.yr;
                                        var195 = (cy9 + areaRelativeTo12.yr) * 24.0;
                                        hei3 = areaRelativeTo12.hei;
                                        var166 = var195 - areaRelativeTo12.hei * 0.5 + area.y;
                                    }
                                }
                                eCy3 = e.cy;
                                eCy4 = e.cy;
                                eYr2 = e.yr;
                                var206 = (eCy4 + e.yr) * 24.0;
                                eHei3 = e.hei;
                                var210 = var206 - e.hei * 0.5;
                                eHei4 = e.hei;
                                var214 = var210 + e.hei * 0.5;
                                areaWidPx4 = area.widPx;
                                var45 = var166 < var214 + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var45 = false;
                            }
                        } else {
                            if (area.relativeTo == null) {
                                var228 = area.x;
                            } else {
                                areaRelativeTo13 = area.relativeTo;
                                cx6 = areaRelativeTo13.cx;
                                cx7 = areaRelativeTo13.cx;
                                xr4 = areaRelativeTo13.xr;
                                var235 = (cx7 + areaRelativeTo13.xr) * 24.0;
                                areaRelativeTo14 = area.relativeTo;
                                var228 = var235 + area.x * area.relativeTo.dir;
                            }
                            eCx5 = e.cx;
                            eCx6 = e.cx;
                            eXr3 = e.xr;
                            var246 = (eCx6 + e.xr) * 24.0;
                            eRadius3 = e.radius;
                            var248 = var246 - e.radius;
                            areaWidPx5 = area.widPx;
                            if (var228 >= var248 - area.widPx * 0.5) {
                                if (area.relativeTo == null) {
                                    var254 = area.x;
                                } else {
                                    areaRelativeTo15 = area.relativeTo;
                                    cx8 = areaRelativeTo15.cx;
                                    cx9 = areaRelativeTo15.cx;
                                    xr5 = areaRelativeTo15.xr;
                                    var261 = (cx9 + areaRelativeTo15.xr) * 24.0;
                                    areaRelativeTo16 = area.relativeTo;
                                    var254 = var261 + area.x * area.relativeTo.dir;
                                }
                                eCx7 = e.cx;
                                eCx8 = e.cx;
                                eXr4 = e.xr;
                                var272 = (eCx8 + e.xr) * 24.0;
                                eRadius4 = e.radius;
                                var274 = var272 + e.radius;
                                areaWidPx6 = area.widPx;
                                var279 = var254 < var274 + area.widPx * 0.5;
                            } else {
                                var279 = false;
                            }
                            if (var279) {
                                if (area.relativeTo == null) {
                                    var281 = area.y;
                                } else {
                                    areaRelativeTo17 = area.relativeTo;
                                    if (area.relativeTo.affects[0].length > 0) {
                                        areaRelativeTo18 = area.relativeTo;
                                        cy10 = areaRelativeTo18.cy;
                                        cy11 = areaRelativeTo18.cy;
                                        yr6 = areaRelativeTo18.yr;
                                        var297 = (cy11 + areaRelativeTo18.yr) * 24.0;
                                        areaRelativeTo19 = area.relativeTo;
                                        var281 = var297 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        areaRelativeTo20 = area.relativeTo;
                                        cy12 = areaRelativeTo20.cy;
                                        cy13 = areaRelativeTo20.cy;
                                        yr7 = areaRelativeTo20.yr;
                                        var310 = (cy13 + areaRelativeTo20.yr) * 24.0;
                                        hei4 = areaRelativeTo20.hei;
                                        var281 = var310 - areaRelativeTo20.hei * 0.5 + area.y;
                                    }
                                }
                                eCy5 = e.cy;
                                eCy6 = e.cy;
                                eYr3 = e.yr;
                                var321 = (eCy6 + e.yr) * 24.0;
                                eHei5 = e.hei;
                                var325 = var321 - e.hei * 0.5;
                                eHei6 = e.hei;
                                var329 = var325 - e.hei * 0.5;
                                areaHeiPx = area.heiPx;
                                var334 = var281 >= var329 - area.heiPx * 0.5;
                            } else {
                                var334 = false;
                            }
                            if (var334) {
                                if (area.relativeTo == null) {
                                    var336 = area.y;
                                } else {
                                    areaRelativeTo21 = area.relativeTo;
                                    if (area.relativeTo.affects[0].length > 0) {
                                        areaRelativeTo22 = area.relativeTo;
                                        cy14 = areaRelativeTo22.cy;
                                        cy15 = areaRelativeTo22.cy;
                                        yr8 = areaRelativeTo22.yr;
                                        var352 = (cy15 + areaRelativeTo22.yr) * 24.0;
                                        areaRelativeTo23 = area.relativeTo;
                                        var336 = var352 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        areaRelativeTo24 = area.relativeTo;
                                        cy16 = areaRelativeTo24.cy;
                                        cy17 = areaRelativeTo24.cy;
                                        yr9 = areaRelativeTo24.yr;
                                        var365 = (cy17 + areaRelativeTo24.yr) * 24.0;
                                        hei5 = areaRelativeTo24.hei;
                                        var336 = var365 - areaRelativeTo24.hei * 0.5 + area.y;
                                    }
                                }
                                eCy7 = e.cy;
                                eCy8 = e.cy;
                                eYr4 = e.yr;
                                var376 = (eCy8 + e.yr) * 24.0;
                                eHei7 = e.hei;
                                var380 = var376 - e.hei * 0.5;
                                eHei8 = e.hei;
                                var384 = var380 + e.hei * 0.5;
                                areaHeiPx2 = area.heiPx;
                                var45 = var336 < var384 + area.heiPx * 0.5;
                            } else {
                                var45 = false;
                            }
                        }
                    } else {
                        if (area.isCircle) {
                            if (area.relativeTo == null) {
                                var17 = area.x;
                            } else {
                                areaRelativeTo25 = area.relativeTo;
                                cx10 = areaRelativeTo25.cx;
                                cx11 = areaRelativeTo25.cx;
                                xr6 = areaRelativeTo25.xr;
                                var398 = cx11 + areaRelativeTo25.xr;
                                areaRelativeTo26 = area.relativeTo;
                                var17 = var398 * 24.0 + area.x * area.relativeTo.dir;
                            }
                            if (area.relativeTo == null) {
                                var409 = area.y;
                            } else {
                                areaRelativeTo27 = area.relativeTo;
                                if (area.relativeTo.affects[0].length > 0) {
                                    areaRelativeTo28 = area.relativeTo;
                                    cy18 = areaRelativeTo28.cy;
                                    cy19 = areaRelativeTo28.cy;
                                    yr10 = areaRelativeTo28.yr;
                                    var423 = cy19 + areaRelativeTo28.yr;
                                    areaRelativeTo29 = area.relativeTo;
                                    var409 = var423 * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    areaRelativeTo30 = area.relativeTo;
                                    cy20 = areaRelativeTo30.cy;
                                    cy21 = areaRelativeTo30.cy;
                                    yr11 = areaRelativeTo30.yr;
                                    var437 = cy21 + areaRelativeTo30.yr;
                                    hei6 = areaRelativeTo30.hei;
                                    var409 = var437 * 24.0 - areaRelativeTo30.hei * 0.5 + area.y;
                                }
                            }
                            eCx9 = e.cx;
                            eCx10 = e.cx;
                            eXr5 = e.xr;
                            var451 = (eCx10 + e.xr) * 24.0;
                            eCy9 = e.cy;
                            eCy10 = e.cy;
                            eYr5 = e.yr;
                            var457 = (eCy10 + e.yr) * 24.0;
                            eHei9 = e.hei;
                            var461 = var457 - e.hei * 0.5;
                            areaWidPx7 = area.widPx;
                            var474 = area.widPx / 24.0 * 24.0 * 0.5;
                            eRadius5 = e.radius;
                            var476 = var474 + e.radius;
                            areaWidPx8 = area.widPx;
                            var478 = area.widPx / 24.0;
                            eRadius6 = e.radius;
                            var45 = (var17 - var451) * (var17 - var451) + (var409 - var461) * (var409 - var461) <= var476 * (var478 * 24.0 * 0.5 + e.radius);
                        } else {
                            if (area.relativeTo == null) {
                                var489 = area.x;
                            } else {
                                areaRelativeTo31 = area.relativeTo;
                                cx12 = areaRelativeTo31.cx;
                                cx13 = areaRelativeTo31.cx;
                                xr7 = areaRelativeTo31.xr;
                                var494 = cx13 + areaRelativeTo31.xr;
                                areaRelativeTo32 = area.relativeTo;
                                var489 = var494 * 24.0 + area.x * area.relativeTo.dir;
                            }
                            eCx11 = e.cx;
                            eCx12 = e.cx;
                            eXr6 = e.xr;
                            var508 = (eCx12 + e.xr) * 24.0;
                            areaWidPx9 = area.widPx;
                            var512 = var489 - area.widPx * 0.5;
                            eRadius7 = e.radius;
                            if (var508 >= var512 - e.radius * 0.75) {
                                if (area.relativeTo == null) {
                                    var519 = area.x;
                                } else {
                                    areaRelativeTo33 = area.relativeTo;
                                    cx14 = areaRelativeTo33.cx;
                                    cx15 = areaRelativeTo33.cx;
                                    xr8 = areaRelativeTo33.xr;
                                    var524 = cx15 + areaRelativeTo33.xr;
                                    areaRelativeTo34 = area.relativeTo;
                                    var519 = var524 * 24.0 + area.x * area.relativeTo.dir;
                                }
                                eCx13 = e.cx;
                                eCx14 = e.cx;
                                eXr7 = e.xr;
                                var536 = eCx14 + e.xr;
                                areaWidPx10 = area.widPx;
                                var542 = var519 + area.widPx * 0.5;
                                eRadius8 = e.radius;
                                var547 = var536 * 24.0 < var542 + e.radius * 0.75;
                            } else {
                                var547 = false;
                            }
                            if (var547) {
                                if (area.relativeTo == null) {
                                    var550 = area.y;
                                } else {
                                    areaRelativeTo35 = area.relativeTo;
                                    if (area.relativeTo.affects[0].length > 0) {
                                        areaRelativeTo36 = area.relativeTo;
                                        cy22 = areaRelativeTo36.cy;
                                        cy23 = areaRelativeTo36.cy;
                                        yr12 = areaRelativeTo36.yr;
                                        var564 = cy23 + areaRelativeTo36.yr;
                                        areaRelativeTo37 = area.relativeTo;
                                        var550 = var564 * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        areaRelativeTo38 = area.relativeTo;
                                        cy24 = areaRelativeTo38.cy;
                                        cy25 = areaRelativeTo38.cy;
                                        yr13 = areaRelativeTo38.yr;
                                        var578 = cy25 + areaRelativeTo38.yr;
                                        hei7 = areaRelativeTo38.hei;
                                        var550 = var578 * 24.0 - areaRelativeTo38.hei * 0.5 + area.y;
                                    }
                                }
                                eCy11 = e.cy;
                                eCy12 = e.cy;
                                eYr6 = e.yr;
                                var592 = (eCy12 + e.yr) * 24.0;
                                eHei10 = e.hei;
                                var596 = var592 - e.hei * 0.5;
                                areaHeiPx3 = area.heiPx;
                                var600 = var550 - area.heiPx * 0.5;
                                eRadius9 = e.radius;
                                var605 = var596 >= var600 - e.radius * 0.75;
                            } else {
                                var605 = false;
                            }
                            if (var605) {
                                if (area.relativeTo == null) {
                                    var608 = area.y;
                                } else {
                                    areaRelativeTo39 = area.relativeTo;
                                    if (area.relativeTo.affects[0].length > 0) {
                                        areaRelativeTo40 = area.relativeTo;
                                        cy26 = areaRelativeTo40.cy;
                                        cy27 = areaRelativeTo40.cy;
                                        yr14 = areaRelativeTo40.yr;
                                        var622 = cy27 + areaRelativeTo40.yr;
                                        areaRelativeTo41 = area.relativeTo;
                                        var608 = var622 * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        areaRelativeTo42 = area.relativeTo;
                                        cy28 = areaRelativeTo42.cy;
                                        cy29 = areaRelativeTo42.cy;
                                        yr15 = areaRelativeTo42.yr;
                                        var636 = cy29 + areaRelativeTo42.yr;
                                        hei8 = areaRelativeTo42.hei;
                                        var608 = var636 * 24.0 - areaRelativeTo42.hei * 0.5 + area.y;
                                    }
                                }
                                eCy13 = e.cy;
                                eCy14 = e.cy;
                                eYr7 = e.yr;
                                var650 = (eCy14 + e.yr) * 24.0;
                                eHei11 = e.hei;
                                var654 = var650 - e.hei * 0.5;
                                areaHeiPx4 = area.heiPx;
                                var658 = var608 + area.heiPx * 0.5;
                                eRadius10 = e.radius;
                                var45 = var654 < var658 + e.radius * 0.75;
                            } else {
                                var45 = false;
                            }
                        }
                    }
                } else {
                    var45 = false;
                }
                if (var45) {
                    item2 = this.item;
                    itemKind = this.item.kind;
                    switch (itemKind) {
                        case Weapon(enumParam1987):
                            var31 = enumParam1987;
                        case Active(enumParam1988):
                            var31 = enumParam1988;
                        case Talisman(enumParam1989):
                            var31 = enumParam1989;
                        case BagItem(enumParam1990):
                            var31 = enumParam1990;
                        case __D_Passive:
                            var31 = null;
                        case Consumable(enumParam1991):
                            var31 = enumParam1991;
                        case PreciousLoot(enumParam1992):
                            var31 = enumParam1992;
                        case Meta(enumParam1993):
                            var31 = enumParam1993;
                        case Perk(enumParam1994):
                            var31 = enumParam1994;
                        case Skin(enumParam1995):
                            var31 = enumParam1995;
                        case Head(enumParam1996):
                            var31 = enumParam1996;
                        case Aspect(enumParam1997):
                            var31 = enumParam1997;
                        case BossRushStatueUnlock(enumParam1998):
                            var31 = enumParam1998;
                    }
                    var682 = var31 == "Shovel" || !this.owner.cd.fastCheck.exists(362807296);
                } else {
                    var682 = false;
                }
                if (var682 && Std.is(e.parent, en.Mob)) {
                    this.activateCrits();
                }
            }
        }
        super.doAreaEffect(area);
        for (b in (cast pr.Level.inlineL41(this.owner._level.entitiesByClass, 1428) : Array<en.Bullet>)) {
            if (!b.noCounterBullet) {
                if (b.life > 0 && !b.destroyed) {
                    if (b.useRectHitbox) {
                        if (area.isCircle) {
                            if (area.relativeTo == null) {
                                var705 = area.x;
                            } else {
                                areaRelativeTo43 = area.relativeTo;
                                cx16 = areaRelativeTo43.cx;
                                cx17 = areaRelativeTo43.cx;
                                xr9 = areaRelativeTo43.xr;
                                var712 = (cx17 + areaRelativeTo43.xr) * 24.0;
                                areaRelativeTo44 = area.relativeTo;
                                var705 = var712 + area.x * area.relativeTo.dir;
                            }
                            bCx = b.cx;
                            bCx2 = b.cx;
                            bXr = b.xr;
                            var723 = (bCx2 + b.xr) * 24.0;
                            bRadius = b.radius;
                            var725 = var723 - b.radius;
                            areaWidPx11 = area.widPx;
                            if (var705 >= var725 - area.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                if (area.relativeTo == null) {
                                    var737 = area.x;
                                } else {
                                    areaRelativeTo45 = area.relativeTo;
                                    cx18 = areaRelativeTo45.cx;
                                    cx19 = areaRelativeTo45.cx;
                                    xr10 = areaRelativeTo45.xr;
                                    var744 = (cx19 + areaRelativeTo45.xr) * 24.0;
                                    areaRelativeTo46 = area.relativeTo;
                                    var737 = var744 + area.x * area.relativeTo.dir;
                                }
                                bCx3 = b.cx;
                                bCx4 = b.cx;
                                bXr2 = b.xr;
                                var755 = (bCx4 + b.xr) * 24.0;
                                bRadius2 = b.radius;
                                var757 = var755 + b.radius;
                                areaWidPx12 = area.widPx;
                                var768 = var737 < var757 + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var768 = false;
                            }
                            if (var768) {
                                if (area.relativeTo == null) {
                                    var770 = area.y;
                                } else {
                                    areaRelativeTo47 = area.relativeTo;
                                    if (area.relativeTo.affects[0].length > 0) {
                                        areaRelativeTo48 = area.relativeTo;
                                        cy30 = areaRelativeTo48.cy;
                                        cy31 = areaRelativeTo48.cy;
                                        yr16 = areaRelativeTo48.yr;
                                        var786 = (cy31 + areaRelativeTo48.yr) * 24.0;
                                        areaRelativeTo49 = area.relativeTo;
                                        var770 = var786 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        areaRelativeTo50 = area.relativeTo;
                                        cy32 = areaRelativeTo50.cy;
                                        cy33 = areaRelativeTo50.cy;
                                        yr17 = areaRelativeTo50.yr;
                                        var799 = (cy33 + areaRelativeTo50.yr) * 24.0;
                                        hei9 = areaRelativeTo50.hei;
                                        var770 = var799 - areaRelativeTo50.hei * 0.5 + area.y;
                                    }
                                }
                                bCy = b.cy;
                                bCy2 = b.cy;
                                bYr = b.yr;
                                var810 = (bCy2 + b.yr) * 24.0;
                                bHei = b.hei;
                                var814 = var810 - b.hei * 0.5;
                                bHei2 = b.hei;
                                var818 = var814 - b.hei * 0.5;
                                areaWidPx13 = area.widPx;
                                var829 = var770 >= var818 - area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var829 = false;
                            }
                            if (var829) {
                                if (area.relativeTo == null) {
                                    var831 = area.y;
                                } else {
                                    areaRelativeTo51 = area.relativeTo;
                                    if (area.relativeTo.affects[0].length > 0) {
                                        areaRelativeTo52 = area.relativeTo;
                                        cy34 = areaRelativeTo52.cy;
                                        cy35 = areaRelativeTo52.cy;
                                        yr18 = areaRelativeTo52.yr;
                                        var847 = (cy35 + areaRelativeTo52.yr) * 24.0;
                                        areaRelativeTo53 = area.relativeTo;
                                        var831 = var847 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        areaRelativeTo54 = area.relativeTo;
                                        cy36 = areaRelativeTo54.cy;
                                        cy37 = areaRelativeTo54.cy;
                                        yr19 = areaRelativeTo54.yr;
                                        var860 = (cy37 + areaRelativeTo54.yr) * 24.0;
                                        hei10 = areaRelativeTo54.hei;
                                        var831 = var860 - areaRelativeTo54.hei * 0.5 + area.y;
                                    }
                                }
                                bCy3 = b.cy;
                                bCy4 = b.cy;
                                bYr2 = b.yr;
                                var871 = (bCy4 + b.yr) * 24.0;
                                bHei3 = b.hei;
                                var875 = var871 - b.hei * 0.5;
                                bHei4 = b.hei;
                                var879 = var875 + b.hei * 0.5;
                                areaWidPx14 = area.widPx;
                                var701 = var831 < var879 + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var701 = false;
                            }
                        } else {
                            if (area.relativeTo == null) {
                                var893 = area.x;
                            } else {
                                areaRelativeTo55 = area.relativeTo;
                                cx20 = areaRelativeTo55.cx;
                                cx21 = areaRelativeTo55.cx;
                                xr11 = areaRelativeTo55.xr;
                                var900 = (cx21 + areaRelativeTo55.xr) * 24.0;
                                areaRelativeTo56 = area.relativeTo;
                                var893 = var900 + area.x * area.relativeTo.dir;
                            }
                            bCx5 = b.cx;
                            bCx6 = b.cx;
                            bXr3 = b.xr;
                            var911 = (bCx6 + b.xr) * 24.0;
                            bRadius3 = b.radius;
                            var913 = var911 - b.radius;
                            areaWidPx15 = area.widPx;
                            if (var893 >= var913 - area.widPx * 0.5) {
                                if (area.relativeTo == null) {
                                    var919 = area.x;
                                } else {
                                    areaRelativeTo57 = area.relativeTo;
                                    cx22 = areaRelativeTo57.cx;
                                    cx23 = areaRelativeTo57.cx;
                                    xr12 = areaRelativeTo57.xr;
                                    var926 = (cx23 + areaRelativeTo57.xr) * 24.0;
                                    areaRelativeTo58 = area.relativeTo;
                                    var919 = var926 + area.x * area.relativeTo.dir;
                                }
                                bCx7 = b.cx;
                                bCx8 = b.cx;
                                bXr4 = b.xr;
                                var937 = (bCx8 + b.xr) * 24.0;
                                bRadius4 = b.radius;
                                var939 = var937 + b.radius;
                                areaWidPx16 = area.widPx;
                                var944 = var919 < var939 + area.widPx * 0.5;
                            } else {
                                var944 = false;
                            }
                            if (var944) {
                                if (area.relativeTo == null) {
                                    var946 = area.y;
                                } else {
                                    areaRelativeTo59 = area.relativeTo;
                                    if (area.relativeTo.affects[0].length > 0) {
                                        areaRelativeTo60 = area.relativeTo;
                                        cy38 = areaRelativeTo60.cy;
                                        cy39 = areaRelativeTo60.cy;
                                        yr20 = areaRelativeTo60.yr;
                                        var962 = (cy39 + areaRelativeTo60.yr) * 24.0;
                                        areaRelativeTo61 = area.relativeTo;
                                        var946 = var962 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        areaRelativeTo62 = area.relativeTo;
                                        cy40 = areaRelativeTo62.cy;
                                        cy41 = areaRelativeTo62.cy;
                                        yr21 = areaRelativeTo62.yr;
                                        var975 = (cy41 + areaRelativeTo62.yr) * 24.0;
                                        hei11 = areaRelativeTo62.hei;
                                        var946 = var975 - areaRelativeTo62.hei * 0.5 + area.y;
                                    }
                                }
                                bCy5 = b.cy;
                                bCy6 = b.cy;
                                bYr3 = b.yr;
                                var986 = (bCy6 + b.yr) * 24.0;
                                bHei5 = b.hei;
                                var990 = var986 - b.hei * 0.5;
                                bHei6 = b.hei;
                                var994 = var990 - b.hei * 0.5;
                                areaHeiPx5 = area.heiPx;
                                var999 = var946 >= var994 - area.heiPx * 0.5;
                            } else {
                                var999 = false;
                            }
                            if (var999) {
                                if (area.relativeTo == null) {
                                    var1001 = area.y;
                                } else {
                                    areaRelativeTo63 = area.relativeTo;
                                    if (area.relativeTo.affects[0].length > 0) {
                                        areaRelativeTo64 = area.relativeTo;
                                        cy42 = areaRelativeTo64.cy;
                                        cy43 = areaRelativeTo64.cy;
                                        yr22 = areaRelativeTo64.yr;
                                        var1017 = (cy43 + areaRelativeTo64.yr) * 24.0;
                                        areaRelativeTo65 = area.relativeTo;
                                        var1001 = var1017 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        areaRelativeTo66 = area.relativeTo;
                                        cy44 = areaRelativeTo66.cy;
                                        cy45 = areaRelativeTo66.cy;
                                        yr23 = areaRelativeTo66.yr;
                                        var1030 = (cy45 + areaRelativeTo66.yr) * 24.0;
                                        hei12 = areaRelativeTo66.hei;
                                        var1001 = var1030 - areaRelativeTo66.hei * 0.5 + area.y;
                                    }
                                }
                                bCy7 = b.cy;
                                bCy8 = b.cy;
                                bYr4 = b.yr;
                                var1041 = (bCy8 + b.yr) * 24.0;
                                bHei7 = b.hei;
                                var1045 = var1041 - b.hei * 0.5;
                                bHei8 = b.hei;
                                var1049 = var1045 + b.hei * 0.5;
                                areaHeiPx6 = area.heiPx;
                                var701 = var1001 < var1049 + area.heiPx * 0.5;
                            } else {
                                var701 = false;
                            }
                        }
                    } else {
                        if (area.isCircle) {
                            if (area.relativeTo == null) {
                                var1059 = area.x;
                            } else {
                                areaRelativeTo67 = area.relativeTo;
                                cx24 = areaRelativeTo67.cx;
                                cx25 = areaRelativeTo67.cx;
                                xr13 = areaRelativeTo67.xr;
                                var1064 = cx25 + areaRelativeTo67.xr;
                                areaRelativeTo68 = area.relativeTo;
                                var1059 = var1064 * 24.0 + area.x * area.relativeTo.dir;
                            }
                            if (area.relativeTo == null) {
                                var1075 = area.y;
                            } else {
                                areaRelativeTo69 = area.relativeTo;
                                if (area.relativeTo.affects[0].length > 0) {
                                    areaRelativeTo70 = area.relativeTo;
                                    cy46 = areaRelativeTo70.cy;
                                    cy47 = areaRelativeTo70.cy;
                                    yr24 = areaRelativeTo70.yr;
                                    var1089 = cy47 + areaRelativeTo70.yr;
                                    areaRelativeTo71 = area.relativeTo;
                                    var1075 = var1089 * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    areaRelativeTo72 = area.relativeTo;
                                    cy48 = areaRelativeTo72.cy;
                                    cy49 = areaRelativeTo72.cy;
                                    yr25 = areaRelativeTo72.yr;
                                    var1103 = cy49 + areaRelativeTo72.yr;
                                    hei13 = areaRelativeTo72.hei;
                                    var1075 = var1103 * 24.0 - areaRelativeTo72.hei * 0.5 + area.y;
                                }
                            }
                            bCx9 = b.cx;
                            bCx10 = b.cx;
                            bXr5 = b.xr;
                            var1117 = (bCx10 + b.xr) * 24.0;
                            bCy9 = b.cy;
                            bCy10 = b.cy;
                            bYr5 = b.yr;
                            var1123 = (bCy10 + b.yr) * 24.0;
                            bHei9 = b.hei;
                            var1127 = var1123 - b.hei * 0.5;
                            areaWidPx17 = area.widPx;
                            var1141 = area.widPx / 24.0 * 24.0 * 0.5;
                            bRadius5 = b.radius;
                            var1143 = var1141 + b.radius;
                            areaWidPx18 = area.widPx;
                            var1146 = area.widPx / 24.0;
                            bRadius6 = b.radius;
                            var701 = (var1059 - var1117) * (var1059 - var1117) + (var1075 - var1127) * (var1075 - var1127) <= var1143 * (var1146 * 24.0 * 0.5 + b.radius);
                        } else {
                            if (area.relativeTo == null) {
                                var1157 = area.x;
                            } else {
                                areaRelativeTo73 = area.relativeTo;
                                cx26 = areaRelativeTo73.cx;
                                cx27 = areaRelativeTo73.cx;
                                xr14 = areaRelativeTo73.xr;
                                var1162 = cx27 + areaRelativeTo73.xr;
                                areaRelativeTo74 = area.relativeTo;
                                var1157 = var1162 * 24.0 + area.x * area.relativeTo.dir;
                            }
                            bCx11 = b.cx;
                            bCx12 = b.cx;
                            bXr6 = b.xr;
                            var1176 = (bCx12 + b.xr) * 24.0;
                            areaWidPx19 = area.widPx;
                            var1180 = var1157 - area.widPx * 0.5;
                            bRadius7 = b.radius;
                            if (var1176 >= var1180 - b.radius * 0.75) {
                                if (area.relativeTo == null) {
                                    var1187 = area.x;
                                } else {
                                    areaRelativeTo75 = area.relativeTo;
                                    cx28 = areaRelativeTo75.cx;
                                    cx29 = areaRelativeTo75.cx;
                                    xr15 = areaRelativeTo75.xr;
                                    var1192 = cx29 + areaRelativeTo75.xr;
                                    areaRelativeTo76 = area.relativeTo;
                                    var1187 = var1192 * 24.0 + area.x * area.relativeTo.dir;
                                }
                                bCx13 = b.cx;
                                bCx14 = b.cx;
                                bXr7 = b.xr;
                                var1204 = bCx14 + b.xr;
                                areaWidPx20 = area.widPx;
                                var1210 = var1187 + area.widPx * 0.5;
                                bRadius8 = b.radius;
                                var1215 = var1204 * 24.0 < var1210 + b.radius * 0.75;
                            } else {
                                var1215 = false;
                            }
                            if (var1215) {
                                if (area.relativeTo == null) {
                                    var1218 = area.y;
                                } else {
                                    areaRelativeTo77 = area.relativeTo;
                                    if (area.relativeTo.affects[0].length > 0) {
                                        areaRelativeTo78 = area.relativeTo;
                                        cy50 = areaRelativeTo78.cy;
                                        cy51 = areaRelativeTo78.cy;
                                        yr26 = areaRelativeTo78.yr;
                                        var1232 = cy51 + areaRelativeTo78.yr;
                                        areaRelativeTo79 = area.relativeTo;
                                        var1218 = var1232 * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        areaRelativeTo80 = area.relativeTo;
                                        cy52 = areaRelativeTo80.cy;
                                        cy53 = areaRelativeTo80.cy;
                                        yr27 = areaRelativeTo80.yr;
                                        var1246 = cy53 + areaRelativeTo80.yr;
                                        hei14 = areaRelativeTo80.hei;
                                        var1218 = var1246 * 24.0 - areaRelativeTo80.hei * 0.5 + area.y;
                                    }
                                }
                                bCy11 = b.cy;
                                bCy12 = b.cy;
                                bYr6 = b.yr;
                                var1260 = (bCy12 + b.yr) * 24.0;
                                bHei10 = b.hei;
                                var1264 = var1260 - b.hei * 0.5;
                                areaHeiPx7 = area.heiPx;
                                var1268 = var1218 - area.heiPx * 0.5;
                                bRadius9 = b.radius;
                                var1273 = var1264 >= var1268 - b.radius * 0.75;
                            } else {
                                var1273 = false;
                            }
                            if (var1273) {
                                if (area.relativeTo == null) {
                                    var1276 = area.y;
                                } else {
                                    areaRelativeTo81 = area.relativeTo;
                                    if (area.relativeTo.affects[0].length > 0) {
                                        areaRelativeTo82 = area.relativeTo;
                                        cy54 = areaRelativeTo82.cy;
                                        cy55 = areaRelativeTo82.cy;
                                        yr28 = areaRelativeTo82.yr;
                                        var1290 = cy55 + areaRelativeTo82.yr;
                                        areaRelativeTo83 = area.relativeTo;
                                        var1276 = var1290 * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        areaRelativeTo84 = area.relativeTo;
                                        cy56 = areaRelativeTo84.cy;
                                        cy57 = areaRelativeTo84.cy;
                                        yr29 = areaRelativeTo84.yr;
                                        var1304 = cy57 + areaRelativeTo84.yr;
                                        hei15 = areaRelativeTo84.hei;
                                        var1276 = var1304 * 24.0 - areaRelativeTo84.hei * 0.5 + area.y;
                                    }
                                }
                                bCy13 = b.cy;
                                bCy14 = b.cy;
                                bYr7 = b.yr;
                                var1318 = (bCy14 + b.yr) * 24.0;
                                bHei11 = b.hei;
                                var1322 = var1318 - b.hei * 0.5;
                                areaHeiPx8 = area.heiPx;
                                var1326 = var1276 + area.heiPx * 0.5;
                                bRadius10 = b.radius;
                                var701 = var1322 < var1326 + b.radius * 0.75;
                            } else {
                                var701 = false;
                            }
                        }
                    }
                } else {
                    var701 = false;
                }
            } else {
                var701 = false;
            }
            if (var701 && this.owner.isOpponent(b)) {
                super.areaCounterBullet(b);
                this.activateCrits();
            }
        }
        for (f in (cast pr.Level.inlineL41(this.owner._level.entitiesByClass, 940) : Array<en.bu.Flail>)) {
            if (f.life > 0 && !f.destroyed) {
                if (f.useRectHitbox) {
                    if (area.isCircle) {
                        if (area.relativeTo == null) {
                            var1355 = area.x;
                        } else {
                            areaRelativeTo85 = area.relativeTo;
                            cx30 = areaRelativeTo85.cx;
                            cx31 = areaRelativeTo85.cx;
                            xr16 = areaRelativeTo85.xr;
                            var1362 = (cx31 + areaRelativeTo85.xr) * 24.0;
                            areaRelativeTo86 = area.relativeTo;
                            var1355 = var1362 + area.x * area.relativeTo.dir;
                        }
                        fCx = f.cx;
                        fCx2 = f.cx;
                        fXr = f.xr;
                        var1373 = (fCx2 + f.xr) * 24.0;
                        fRadius = f.radius;
                        var1375 = var1373 - f.radius;
                        areaWidPx21 = area.widPx;
                        if (var1355 >= var1375 - area.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                            if (area.relativeTo == null) {
                                var1387 = area.x;
                            } else {
                                areaRelativeTo87 = area.relativeTo;
                                cx32 = areaRelativeTo87.cx;
                                cx33 = areaRelativeTo87.cx;
                                xr17 = areaRelativeTo87.xr;
                                var1394 = (cx33 + areaRelativeTo87.xr) * 24.0;
                                areaRelativeTo88 = area.relativeTo;
                                var1387 = var1394 + area.x * area.relativeTo.dir;
                            }
                            fCx3 = f.cx;
                            fCx4 = f.cx;
                            fXr2 = f.xr;
                            var1405 = (fCx4 + f.xr) * 24.0;
                            fRadius2 = f.radius;
                            var1407 = var1405 + f.radius;
                            areaWidPx22 = area.widPx;
                            var1418 = var1387 < var1407 + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var1418 = false;
                        }
                        if (var1418) {
                            if (area.relativeTo == null) {
                                var1420 = area.y;
                            } else {
                                areaRelativeTo89 = area.relativeTo;
                                if (area.relativeTo.affects[0].length > 0) {
                                    areaRelativeTo90 = area.relativeTo;
                                    cy58 = areaRelativeTo90.cy;
                                    cy59 = areaRelativeTo90.cy;
                                    yr30 = areaRelativeTo90.yr;
                                    var1436 = (cy59 + areaRelativeTo90.yr) * 24.0;
                                    areaRelativeTo91 = area.relativeTo;
                                    var1420 = var1436 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    areaRelativeTo92 = area.relativeTo;
                                    cy60 = areaRelativeTo92.cy;
                                    cy61 = areaRelativeTo92.cy;
                                    yr31 = areaRelativeTo92.yr;
                                    var1449 = (cy61 + areaRelativeTo92.yr) * 24.0;
                                    hei16 = areaRelativeTo92.hei;
                                    var1420 = var1449 - areaRelativeTo92.hei * 0.5 + area.y;
                                }
                            }
                            fCy = f.cy;
                            fCy2 = f.cy;
                            fYr = f.yr;
                            var1460 = (fCy2 + f.yr) * 24.0;
                            fHei = f.hei;
                            var1464 = var1460 - f.hei * 0.5;
                            fHei2 = f.hei;
                            var1468 = var1464 - f.hei * 0.5;
                            areaWidPx23 = area.widPx;
                            var1479 = var1420 >= var1468 - area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var1479 = false;
                        }
                        if (var1479) {
                            if (area.relativeTo == null) {
                                var1481 = area.y;
                            } else {
                                areaRelativeTo93 = area.relativeTo;
                                if (area.relativeTo.affects[0].length > 0) {
                                    areaRelativeTo94 = area.relativeTo;
                                    cy62 = areaRelativeTo94.cy;
                                    cy63 = areaRelativeTo94.cy;
                                    yr32 = areaRelativeTo94.yr;
                                    var1497 = (cy63 + areaRelativeTo94.yr) * 24.0;
                                    areaRelativeTo95 = area.relativeTo;
                                    var1481 = var1497 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    areaRelativeTo96 = area.relativeTo;
                                    cy64 = areaRelativeTo96.cy;
                                    cy65 = areaRelativeTo96.cy;
                                    yr33 = areaRelativeTo96.yr;
                                    var1510 = (cy65 + areaRelativeTo96.yr) * 24.0;
                                    hei17 = areaRelativeTo96.hei;
                                    var1481 = var1510 - areaRelativeTo96.hei * 0.5 + area.y;
                                }
                            }
                            fCy3 = f.cy;
                            fCy4 = f.cy;
                            fYr2 = f.yr;
                            var1521 = (fCy4 + f.yr) * 24.0;
                            fHei3 = f.hei;
                            var1525 = var1521 - f.hei * 0.5;
                            fHei4 = f.hei;
                            var1529 = var1525 + f.hei * 0.5;
                            areaWidPx24 = area.widPx;
                            var1351 = var1481 < var1529 + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var1351 = false;
                        }
                    } else {
                        if (area.relativeTo == null) {
                            var1543 = area.x;
                        } else {
                            areaRelativeTo97 = area.relativeTo;
                            cx34 = areaRelativeTo97.cx;
                            cx35 = areaRelativeTo97.cx;
                            xr18 = areaRelativeTo97.xr;
                            var1550 = (cx35 + areaRelativeTo97.xr) * 24.0;
                            areaRelativeTo98 = area.relativeTo;
                            var1543 = var1550 + area.x * area.relativeTo.dir;
                        }
                        fCx5 = f.cx;
                        fCx6 = f.cx;
                        fXr3 = f.xr;
                        var1561 = (fCx6 + f.xr) * 24.0;
                        fRadius3 = f.radius;
                        var1563 = var1561 - f.radius;
                        areaWidPx25 = area.widPx;
                        if (var1543 >= var1563 - area.widPx * 0.5) {
                            if (area.relativeTo == null) {
                                var1569 = area.x;
                            } else {
                                areaRelativeTo99 = area.relativeTo;
                                cx36 = areaRelativeTo99.cx;
                                cx37 = areaRelativeTo99.cx;
                                xr19 = areaRelativeTo99.xr;
                                var1576 = (cx37 + areaRelativeTo99.xr) * 24.0;
                                areaRelativeTo100 = area.relativeTo;
                                var1569 = var1576 + area.x * area.relativeTo.dir;
                            }
                            fCx7 = f.cx;
                            fCx8 = f.cx;
                            fXr4 = f.xr;
                            var1587 = (fCx8 + f.xr) * 24.0;
                            fRadius4 = f.radius;
                            var1589 = var1587 + f.radius;
                            areaWidPx26 = area.widPx;
                            var1594 = var1569 < var1589 + area.widPx * 0.5;
                        } else {
                            var1594 = false;
                        }
                        if (var1594) {
                            if (area.relativeTo == null) {
                                var1596 = area.y;
                            } else {
                                areaRelativeTo101 = area.relativeTo;
                                if (area.relativeTo.affects[0].length > 0) {
                                    areaRelativeTo102 = area.relativeTo;
                                    cy66 = areaRelativeTo102.cy;
                                    cy67 = areaRelativeTo102.cy;
                                    yr34 = areaRelativeTo102.yr;
                                    var1612 = (cy67 + areaRelativeTo102.yr) * 24.0;
                                    areaRelativeTo103 = area.relativeTo;
                                    var1596 = var1612 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    areaRelativeTo104 = area.relativeTo;
                                    cy68 = areaRelativeTo104.cy;
                                    cy69 = areaRelativeTo104.cy;
                                    yr35 = areaRelativeTo104.yr;
                                    var1625 = (cy69 + areaRelativeTo104.yr) * 24.0;
                                    hei18 = areaRelativeTo104.hei;
                                    var1596 = var1625 - areaRelativeTo104.hei * 0.5 + area.y;
                                }
                            }
                            fCy5 = f.cy;
                            fCy6 = f.cy;
                            fYr3 = f.yr;
                            var1636 = (fCy6 + f.yr) * 24.0;
                            fHei5 = f.hei;
                            var1640 = var1636 - f.hei * 0.5;
                            fHei6 = f.hei;
                            var1644 = var1640 - f.hei * 0.5;
                            areaHeiPx9 = area.heiPx;
                            var1649 = var1596 >= var1644 - area.heiPx * 0.5;
                        } else {
                            var1649 = false;
                        }
                        if (var1649) {
                            if (area.relativeTo == null) {
                                var1651 = area.y;
                            } else {
                                areaRelativeTo105 = area.relativeTo;
                                if (area.relativeTo.affects[0].length > 0) {
                                    areaRelativeTo106 = area.relativeTo;
                                    cy70 = areaRelativeTo106.cy;
                                    cy71 = areaRelativeTo106.cy;
                                    yr36 = areaRelativeTo106.yr;
                                    var1667 = (cy71 + areaRelativeTo106.yr) * 24.0;
                                    areaRelativeTo107 = area.relativeTo;
                                    var1651 = var1667 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    areaRelativeTo108 = area.relativeTo;
                                    cy72 = areaRelativeTo108.cy;
                                    cy73 = areaRelativeTo108.cy;
                                    yr37 = areaRelativeTo108.yr;
                                    var1680 = (cy73 + areaRelativeTo108.yr) * 24.0;
                                    hei19 = areaRelativeTo108.hei;
                                    var1651 = var1680 - areaRelativeTo108.hei * 0.5 + area.y;
                                }
                            }
                            fCy7 = f.cy;
                            fCy8 = f.cy;
                            fYr4 = f.yr;
                            var1691 = (fCy8 + f.yr) * 24.0;
                            fHei7 = f.hei;
                            var1695 = var1691 - f.hei * 0.5;
                            fHei8 = f.hei;
                            var1699 = var1695 + f.hei * 0.5;
                            areaHeiPx10 = area.heiPx;
                            var1351 = var1651 < var1699 + area.heiPx * 0.5;
                        } else {
                            var1351 = false;
                        }
                    }
                } else {
                    if (area.isCircle) {
                        if (area.relativeTo == null) {
                            var1709 = area.x;
                        } else {
                            areaRelativeTo109 = area.relativeTo;
                            cx38 = areaRelativeTo109.cx;
                            cx39 = areaRelativeTo109.cx;
                            xr20 = areaRelativeTo109.xr;
                            var1714 = cx39 + areaRelativeTo109.xr;
                            areaRelativeTo110 = area.relativeTo;
                            var1709 = var1714 * 24.0 + area.x * area.relativeTo.dir;
                        }
                        if (area.relativeTo == null) {
                            var1725 = area.y;
                        } else {
                            areaRelativeTo111 = area.relativeTo;
                            if (area.relativeTo.affects[0].length > 0) {
                                areaRelativeTo112 = area.relativeTo;
                                cy74 = areaRelativeTo112.cy;
                                cy75 = areaRelativeTo112.cy;
                                yr38 = areaRelativeTo112.yr;
                                var1739 = cy75 + areaRelativeTo112.yr;
                                areaRelativeTo113 = area.relativeTo;
                                var1725 = var1739 * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                            } else {
                                areaRelativeTo114 = area.relativeTo;
                                cy76 = areaRelativeTo114.cy;
                                cy77 = areaRelativeTo114.cy;
                                yr39 = areaRelativeTo114.yr;
                                var1753 = cy77 + areaRelativeTo114.yr;
                                hei20 = areaRelativeTo114.hei;
                                var1725 = var1753 * 24.0 - areaRelativeTo114.hei * 0.5 + area.y;
                            }
                        }
                        fCx9 = f.cx;
                        fCx10 = f.cx;
                        fXr5 = f.xr;
                        var1767 = (fCx10 + f.xr) * 24.0;
                        fCy9 = f.cy;
                        fCy10 = f.cy;
                        fYr5 = f.yr;
                        var1773 = (fCy10 + f.yr) * 24.0;
                        fHei9 = f.hei;
                        var1777 = var1773 - f.hei * 0.5;
                        areaWidPx27 = area.widPx;
                        var1791 = area.widPx / 24.0 * 24.0 * 0.5;
                        fRadius5 = f.radius;
                        var1793 = var1791 + f.radius;
                        areaWidPx28 = area.widPx;
                        var1796 = area.widPx / 24.0;
                        fRadius6 = f.radius;
                        var1351 = (var1709 - var1767) * (var1709 - var1767) + (var1725 - var1777) * (var1725 - var1777) <= var1793 * (var1796 * 24.0 * 0.5 + f.radius);
                    } else {
                        if (area.relativeTo == null) {
                            var1807 = area.x;
                        } else {
                            areaRelativeTo115 = area.relativeTo;
                            cx40 = areaRelativeTo115.cx;
                            cx41 = areaRelativeTo115.cx;
                            xr21 = areaRelativeTo115.xr;
                            var1812 = cx41 + areaRelativeTo115.xr;
                            areaRelativeTo116 = area.relativeTo;
                            var1807 = var1812 * 24.0 + area.x * area.relativeTo.dir;
                        }
                        fCx11 = f.cx;
                        fCx12 = f.cx;
                        fXr6 = f.xr;
                        var1826 = (fCx12 + f.xr) * 24.0;
                        areaWidPx29 = area.widPx;
                        var1830 = var1807 - area.widPx * 0.5;
                        fRadius7 = f.radius;
                        if (var1826 >= var1830 - f.radius * 0.75) {
                            if (area.relativeTo == null) {
                                var1837 = area.x;
                            } else {
                                areaRelativeTo117 = area.relativeTo;
                                cx42 = areaRelativeTo117.cx;
                                cx43 = areaRelativeTo117.cx;
                                xr22 = areaRelativeTo117.xr;
                                var1842 = cx43 + areaRelativeTo117.xr;
                                areaRelativeTo118 = area.relativeTo;
                                var1837 = var1842 * 24.0 + area.x * area.relativeTo.dir;
                            }
                            fCx13 = f.cx;
                            fCx14 = f.cx;
                            fXr7 = f.xr;
                            var1854 = fCx14 + f.xr;
                            areaWidPx30 = area.widPx;
                            var1860 = var1837 + area.widPx * 0.5;
                            fRadius8 = f.radius;
                            var1865 = var1854 * 24.0 < var1860 + f.radius * 0.75;
                        } else {
                            var1865 = false;
                        }
                        if (var1865) {
                            if (area.relativeTo == null) {
                                var1868 = area.y;
                            } else {
                                areaRelativeTo119 = area.relativeTo;
                                if (area.relativeTo.affects[0].length > 0) {
                                    areaRelativeTo120 = area.relativeTo;
                                    cy78 = areaRelativeTo120.cy;
                                    cy79 = areaRelativeTo120.cy;
                                    yr40 = areaRelativeTo120.yr;
                                    var1882 = cy79 + areaRelativeTo120.yr;
                                    areaRelativeTo121 = area.relativeTo;
                                    var1868 = var1882 * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    areaRelativeTo122 = area.relativeTo;
                                    cy80 = areaRelativeTo122.cy;
                                    cy81 = areaRelativeTo122.cy;
                                    yr41 = areaRelativeTo122.yr;
                                    var1896 = cy81 + areaRelativeTo122.yr;
                                    hei21 = areaRelativeTo122.hei;
                                    var1868 = var1896 * 24.0 - areaRelativeTo122.hei * 0.5 + area.y;
                                }
                            }
                            fCy11 = f.cy;
                            fCy12 = f.cy;
                            fYr6 = f.yr;
                            var1910 = (fCy12 + f.yr) * 24.0;
                            fHei10 = f.hei;
                            var1914 = var1910 - f.hei * 0.5;
                            areaHeiPx11 = area.heiPx;
                            var1918 = var1868 - area.heiPx * 0.5;
                            fRadius9 = f.radius;
                            var1923 = var1914 >= var1918 - f.radius * 0.75;
                        } else {
                            var1923 = false;
                        }
                        if (var1923) {
                            if (area.relativeTo == null) {
                                var1926 = area.y;
                            } else {
                                areaRelativeTo123 = area.relativeTo;
                                if (area.relativeTo.affects[0].length > 0) {
                                    areaRelativeTo124 = area.relativeTo;
                                    cy82 = areaRelativeTo124.cy;
                                    cy83 = areaRelativeTo124.cy;
                                    yr42 = areaRelativeTo124.yr;
                                    var1940 = cy83 + areaRelativeTo124.yr;
                                    areaRelativeTo125 = area.relativeTo;
                                    var1926 = var1940 * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    areaRelativeTo126 = area.relativeTo;
                                    cy84 = areaRelativeTo126.cy;
                                    cy85 = areaRelativeTo126.cy;
                                    yr43 = areaRelativeTo126.yr;
                                    var1954 = cy85 + areaRelativeTo126.yr;
                                    hei22 = areaRelativeTo126.hei;
                                    var1926 = var1954 * 24.0 - areaRelativeTo126.hei * 0.5 + area.y;
                                }
                            }
                            fCy13 = f.cy;
                            fCy14 = f.cy;
                            fYr7 = f.yr;
                            var1968 = (fCy14 + f.yr) * 24.0;
                            fHei11 = f.hei;
                            var1972 = var1968 - f.hei * 0.5;
                            areaHeiPx12 = area.heiPx;
                            var1976 = var1926 + area.heiPx * 0.5;
                            fRadius10 = f.radius;
                            var1351 = var1972 < var1976 + f.radius * 0.75;
                        } else {
                            var1351 = false;
                        }
                    }
                }
            } else {
                var1351 = false;
            }
            if (var1351 && this.owner.isOpponent(f)) {
                owner2 = this.owner;
                f.hitByHero(this.owner);
                this.activateCrits();
            }
        }
    }

    public override function hitFromWeapon(e: Entity, _cycle: Int = -1): Void {
        super.hitFromWeapon(e, _cycle);
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        atk.setTag(2, this.owner.cd.fastCheck.exists(1453326336 | (this.item.permanentId & 2097151)));
        tool.atk.AttackUtils.hit(atk, e);
        if (atk.isSuccess()) {
            var ownerDir: Int = this.owner.dir;
            var propsDuration: Float = cast(super.get_curSkillInf().props.duration, Float);
            e.bump(ownerDir * propsDuration, 0.0, null);
        }
    }

    public function activateCrits(): Void {
        var cdInst: tool.Cooldown.CdInst;
        var ownerCd: tool.Cooldown = this.owner.cd;
        var var22: Int = 1453326336 | (this.item.permanentId & 2097151);
        var var28: Float = Math.ffloor(cast(this.itemInf.props.duration, Float) * this.owner.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = ownerCd.fastCheck.get(var22);
        if (get2 == null || var28 >= get2.frames || !false) {
            if (var28 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    ownerCd.cdList.remove(get2);
                    get2.frames = 0.0;
                    ownerCd.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var28;
                } else {
                    cdInst = new tool.Cooldown.CdInst(var22, var28);
                    ownerCd.fastCheck.set(var22, cdInst);
                    ownerCd.cdList.push(cdInst);
                }
            }
        }
        super.setCritFeedback(this.itemInf.props.duration);
    }
}
