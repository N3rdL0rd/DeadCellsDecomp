// This file has been completely decompiled.
package light;

import light.LightGraphics;
import light.LightGraphics.LightGraphicsContent;

class Visibility {
    public var walls: Array<Wall>;
    public var dynamicWalls: Array<Wall>;
    public var center: IPoint;
    public var range: Float;
    public var tmpPoint: IPoint;
    public var tmpPoint2: IPoint;
    public var tmpRay: h2d.col.Ray;

    public function new() {
        this.walls = ([] : Array<Wall>);
        this.dynamicWalls = ([] : Array<Wall>);
        this.center = new IPoint();
        this.tmpPoint = new IPoint();
        this.tmpPoint2 = new IPoint();
        this.tmpRay = new h2d.col.Ray(this.tmpPoint, this.tmpPoint);
    }

    public static function isSameDir(dBase: Int, d: Int): Bool {
        if (d != 0) {
            return dBase & 255 == d || dBase >> 8 & 255 == d;
        }
        return false;
    }

    public static function getEdgeDir(e: Edge): Int {
        return Visibility.getDir(e, e.wall) | Visibility.getDir(e, e.nextWall) << 8;
    }

    public static function getDir(p: h2d.col.Point, w: Wall): Int {
        if (w == null) {
            return 0;
        }
        if (w.dx == 0.0) {
            if (p.y == w.y) {
                return (w.dy > 0.0 ? 1 : 2);
            }
            if (p.y == w.y + w.dy) {
                return (w.dy > 0.0 ? 2 : 1);
            }
        } else {
            if (w.dy == 0.0) {
                if (p.x == w.x) {
                    return (w.dx > 0.0 ? 1 : 2);
                }
                if (p.x == w.x + w.dx) {
                    return (w.dx > 0.0 ? 2 : 1);
                }
            }
        }
        return 0;
    }

    public static function getAngleBetween(x1: Float, y1: Float, x2: Float, y2: Float): Float {
        var dot: Float = x1 * x2 + y1 * y2;
        var det: Float = x1 * y2 - y1 * x2;
        var angle: Float = Math.atan2(det, dot);
        if (angle < 0.0) {
            angle += Math.PI * 2.0;
        }
        return angle;
    }

    public static function compareEdge(a: Edge, b: Edge): Int {
        if (a.angle > b.angle) {
            return 1;
        }
        if (a.angle < b.angle) {
            return -1;
        }
        if (a.distSq < b.distSq) {
            return 1;
        }
        if (a.distSq > b.distSq) {
            return -1;
        }
        return 0;
    }

    public function addStaticWall(x1: Float, y1: Float, x2: Float, y2: Float, mask: Int = -1): Void {
        var w: Wall = new Wall(this.tmpPoint, this.tmpPoint);
        w.mask = mask;
        w.setValues(x1, y1, x2, y2);
        this.walls.push(w);
    }

    public function createDynamicWall(mask: Int = -1): Wall {
        var w: Wall = new Wall(this.tmpPoint, this.tmpPoint);
        w.mask = mask;
        this.walls.push(w);
        this.dynamicWalls.push(w);
        return w;
    }

    public function clear(): Void {
        this.walls = ([] : Array<Wall>);
        this.dynamicWalls = ([] : Array<Wall>);
    }

    public function releaseDynamicWall(w: Wall): Void {
        if (this.dynamicWalls.indexOf(w, null) < 0) {
            throw "this wall is not a a dynamic wall";
        }
        this.walls.remove(w);
        w.changed = true;
        w.deleted = true;
    }

    public function postUpdate(): Void {
        for (w in this.dynamicWalls) {
            if (w.deleted) {
                this.dynamicWalls.remove(w);
            } else {
                w.changed = false;
            }
        }
    }

    public function drawPolygon(g: LightGraphics, x: Float, y: Float, range: Float, absolute: Bool = false, group: Int = -1): Void {
        var wMask: Int;
        var center5: IPoint;
        var wX: Float;
        var var60: Float;
        var wY: Float;
        var var62: Float;
        var wDx: Float;
        var var63: Float;
        var wDy: Float;
        var var65: Float;
        var var69: Float;
        var wDx2: Float;
        var var74: Float;
        var wDy2: Float;
        var var78: Float;
        var wInvLenSq: Float;
        var var83: Float;
        var wDx3: Float;
        var var87: Float;
        var x2: Float;
        var var89: Float;
        var wDy3: Float;
        var var92: Float;
        var y2: Float;
        var var94: Float;
        var wE2: Edge;
        var wE1: Edge;
        var wE22: Edge;
        var wE12: Edge;
        var gContent3: LightGraphicsContent;
        var gCol: h3d.Vector;
        var tmp2: Array<Single>;
        var var105: Int;
        var var39: Single;
        var tmp3: Array<Single>;
        var pos2: Int;
        var tmp4: Array<Single>;
        var pos3: Int;
        var tmp5: Array<Single>;
        var pos4: Int;
        var tmp6: Array<Single>;
        var pos5: Int;
        var tmp7: Array<Single>;
        var pos6: Int;
        var tmp8: Array<Single>;
        var pos7: Int;
        var tmp9: Array<Single>;
        var pos8: Int;
        var tmp10: Array<Single>;
        var pos9: Int;
        var gContent4: LightGraphicsContent;
        var gCol3: h3d.Vector;
        var tmp11: Array<Single>;
        var var188: Int;
        var var193: Single;
        var tmp12: Array<Single>;
        var pos10: Int;
        var tmp13: Array<Single>;
        var pos11: Int;
        var tmp14: Array<Single>;
        var pos12: Int;
        var tmp15: Array<Single>;
        var pos13: Int;
        var tmp16: Array<Single>;
        var pos14: Int;
        var tmp17: Array<Single>;
        var pos15: Int;
        var tmp18: Array<Single>;
        var pos16: Int;
        var tmp19: Array<Single>;
        var pos17: Int;
        var var272: Int;
        var gContent: LightGraphicsContent;
        var index2: Array<hl.UI16>;
        var ipos2: Int;
        var var46: Int;
        var var47: hl.UI16;
        var gContent5: LightGraphicsContent;
        var index3: Array<hl.UI16>;
        var ipos3: Int;
        var var284: Int;
        var var286: hl.UI16;
        var var299: Float;
        var var309: Float;
        var gContent6: LightGraphicsContent;
        var gCol2: h3d.Vector;
        var tmp20: Array<Single>;
        var pos18: Int;
        var var316: Int;
        var var321: Single;
        var tmp21: Array<Single>;
        var pos19: Int;
        var var333: Single;
        var tmp22: Array<Single>;
        var pos20: Int;
        var var341: Single;
        var tmp23: Array<Single>;
        var pos21: Int;
        var tmp24: Array<Single>;
        var pos22: Int;
        var tmp25: Array<Single>;
        var pos23: Int;
        var x3: Float;
        var x4: Single;
        var tmp26: Array<Single>;
        var pos24: Int;
        var y3: Float;
        var y4: Single;
        var tmp27: Array<Single>;
        var pos25: Int;
        var z2: Float;
        var z3: Single;
        var tmp28: Array<Single>;
        var pos26: Int;
        var w2: Float;
        var w3: Single;
        var pos27: Int;
        var gContent2: LightGraphicsContent;
        var index4: Array<hl.UI16>;
        var ipos4: Int;
        var var405: hl.UI16;
        var gContent7: LightGraphicsContent;
        var gCol4: h3d.Vector;
        var tmp29: Array<Single>;
        var var418: Int;
        var var423: Single;
        var tmp30: Array<Single>;
        var pos28: Int;
        var tmp31: Array<Single>;
        var pos29: Int;
        var tmp32: Array<Single>;
        var pos30: Int;
        var tmp33: Array<Single>;
        var pos31: Int;
        var tmp34: Array<Single>;
        var pos32: Int;
        var tmp35: Array<Single>;
        var pos33: Int;
        var tmp36: Array<Single>;
        var pos34: Int;
        var tmp37: Array<Single>;
        var pos35: Int;
        var gContent8: LightGraphicsContent;
        var gCol5: h3d.Vector;
        var tmp38: Array<Single>;
        var var505: Int;
        var var510: Single;
        var tmp39: Array<Single>;
        var pos36: Int;
        var tmp40: Array<Single>;
        var pos37: Int;
        var tmp41: Array<Single>;
        var pos38: Int;
        var tmp42: Array<Single>;
        var pos39: Int;
        var tmp43: Array<Single>;
        var pos40: Int;
        var tmp44: Array<Single>;
        var pos41: Int;
        var tmp45: Array<Single>;
        var pos42: Int;
        var tmp46: Array<Single>;
        var pos43: Int;
        var var590: Int;
        var gContent9: LightGraphicsContent;
        var index5: Array<hl.UI16>;
        var ipos5: Int;
        var var597: Int;
        var var600: hl.UI16;
        var gContent10: LightGraphicsContent;
        var index6: Array<hl.UI16>;
        var ipos6: Int;
        var var609: Int;
        var var611: hl.UI16;
        var var624: Float;
        var var633: Float;
        var gContent11: LightGraphicsContent;
        var gCol6: h3d.Vector;
        var tmp47: Array<Single>;
        var pos44: Int;
        var var640: Int;
        var var645: Single;
        var tmp48: Array<Single>;
        var pos45: Int;
        var var657: Single;
        var tmp49: Array<Single>;
        var pos46: Int;
        var var665: Single;
        var tmp50: Array<Single>;
        var pos47: Int;
        var tmp51: Array<Single>;
        var pos48: Int;
        var tmp52: Array<Single>;
        var pos49: Int;
        var x5: Float;
        var x6: Single;
        var tmp53: Array<Single>;
        var pos50: Int;
        var y5: Float;
        var y6: Single;
        var tmp54: Array<Single>;
        var pos51: Int;
        var z4: Float;
        var z5: Single;
        var tmp55: Array<Single>;
        var pos52: Int;
        var w4: Float;
        var w5: Single;
        var pos53: Int;
        var gContent12: LightGraphicsContent;
        var index7: Array<hl.UI16>;
        var ipos7: Int;
        var var730: hl.UI16;
        var center6: IPoint;
        var var755: Float;
        var center3: IPoint;
        var var758: Float;
        var center7: IPoint;
        var gContent13: LightGraphicsContent;
        var gCol7: h3d.Vector;
        var tmp56: Array<Single>;
        var pos54: Int;
        var var767: Int;
        var var772: Single;
        var tmp57: Array<Single>;
        var pos55: Int;
        var var784: Single;
        var tmp58: Array<Single>;
        var pos56: Int;
        var var792: Single;
        var tmp59: Array<Single>;
        var pos57: Int;
        var tmp60: Array<Single>;
        var pos58: Int;
        var tmp61: Array<Single>;
        var pos59: Int;
        var x7: Float;
        var x8: Single;
        var tmp62: Array<Single>;
        var pos60: Int;
        var y7: Float;
        var y8: Single;
        var tmp63: Array<Single>;
        var pos61: Int;
        var z6: Float;
        var z7: Single;
        var tmp64: Array<Single>;
        var pos62: Int;
        var w6: Float;
        var w7: Single;
        var pos63: Int;
        var gContent14: LightGraphicsContent;
        var index8: Array<hl.UI16>;
        var ipos8: Int;
        var var855: Int;
        var index9: Int;
        var index10: hl.UI16;
        var var866: Float;
        var center8: IPoint;
        var var870: Float;
        var center9: IPoint;
        var gContent15: LightGraphicsContent;
        var gCol8: h3d.Vector;
        var tmp65: Array<Single>;
        var pos64: Int;
        var var879: Int;
        var var884: Single;
        var tmp66: Array<Single>;
        var pos65: Int;
        var var896: Single;
        var tmp67: Array<Single>;
        var pos66: Int;
        var var904: Single;
        var tmp68: Array<Single>;
        var pos67: Int;
        var tmp69: Array<Single>;
        var pos68: Int;
        var tmp70: Array<Single>;
        var pos69: Int;
        var x9: Float;
        var x10: Single;
        var tmp71: Array<Single>;
        var pos70: Int;
        var y9: Float;
        var y10: Single;
        var tmp72: Array<Single>;
        var pos71: Int;
        var z8: Float;
        var z9: Single;
        var tmp73: Array<Single>;
        var pos72: Int;
        var w8: Float;
        var w9: Single;
        var pos73: Int;
        var gContent16: LightGraphicsContent;
        var index11: Array<hl.UI16>;
        var ipos9: Int;
        var var967: Int;
        var peIndex: Int;
        var peIndex2: hl.UI16;
        var var978: Float;
        var center10: IPoint;
        var var982: Float;
        var center11: IPoint;
        var gContent17: LightGraphicsContent;
        var gCol9: h3d.Vector;
        var tmp74: Array<Single>;
        var pos74: Int;
        var var991: Int;
        var var996: Single;
        var tmp75: Array<Single>;
        var pos75: Int;
        var var1008: Single;
        var tmp76: Array<Single>;
        var pos76: Int;
        var var1016: Single;
        var tmp77: Array<Single>;
        var pos77: Int;
        var tmp78: Array<Single>;
        var pos78: Int;
        var tmp79: Array<Single>;
        var pos79: Int;
        var x11: Float;
        var x12: Single;
        var tmp80: Array<Single>;
        var pos80: Int;
        var y11: Float;
        var y12: Single;
        var tmp81: Array<Single>;
        var pos81: Int;
        var z10: Float;
        var z11: Single;
        var tmp82: Array<Single>;
        var pos82: Int;
        var w10: Float;
        var w11: Single;
        var pos83: Int;
        var gContent18: LightGraphicsContent;
        var index12: Array<hl.UI16>;
        var ipos10: Int;
        var var1079: Int;
        var eIndex: Int;
        var eIndex2: hl.UI16;
        var peProj: Proj;
        var peProj2: IPoint;
        var eProj: Proj;
        var var1093: Float;
        var center4: IPoint;
        var var1096: Float;
        var center12: IPoint;
        var gContent19: LightGraphicsContent;
        var gCol10: h3d.Vector;
        var tmp83: Array<Single>;
        var pos84: Int;
        var var1105: Int;
        var var1110: Single;
        var tmp84: Array<Single>;
        var pos85: Int;
        var var1122: Single;
        var tmp85: Array<Single>;
        var pos86: Int;
        var var1130: Single;
        var tmp86: Array<Single>;
        var pos87: Int;
        var tmp87: Array<Single>;
        var pos88: Int;
        var tmp88: Array<Single>;
        var pos89: Int;
        var x13: Float;
        var x14: Single;
        var tmp89: Array<Single>;
        var pos90: Int;
        var y13: Float;
        var y14: Single;
        var tmp90: Array<Single>;
        var pos91: Int;
        var z12: Float;
        var z13: Single;
        var tmp91: Array<Single>;
        var pos92: Int;
        var w12: Float;
        var w13: Single;
        var pos93: Int;
        var gContent20: LightGraphicsContent;
        var index13: Array<hl.UI16>;
        var ipos11: Int;
        var var1193: Int;
        var peIndex3: Int;
        var peIndex4: hl.UI16;
        var var1204: Float;
        var center13: IPoint;
        var var1208: Float;
        var center14: IPoint;
        var gContent21: LightGraphicsContent;
        var gCol11: h3d.Vector;
        var tmp92: Array<Single>;
        var pos94: Int;
        var var1217: Int;
        var var1222: Single;
        var tmp93: Array<Single>;
        var pos95: Int;
        var var1234: Single;
        var tmp94: Array<Single>;
        var pos96: Int;
        var var1242: Single;
        var tmp95: Array<Single>;
        var pos97: Int;
        var tmp96: Array<Single>;
        var pos98: Int;
        var tmp97: Array<Single>;
        var pos99: Int;
        var x15: Float;
        var x16: Single;
        var tmp98: Array<Single>;
        var pos100: Int;
        var y15: Float;
        var y16: Single;
        var tmp99: Array<Single>;
        var pos101: Int;
        var z14: Float;
        var z15: Single;
        var tmp100: Array<Single>;
        var pos102: Int;
        var w14: Float;
        var w15: Single;
        var pos103: Int;
        var gContent22: LightGraphicsContent;
        var index14: Array<hl.UI16>;
        var ipos12: Int;
        var var1305: Int;
        var index15: Int;
        var index16: hl.UI16;
        var var1316: Float;
        var center15: IPoint;
        var var1320: Float;
        var center16: IPoint;
        var gContent23: LightGraphicsContent;
        var gCol12: h3d.Vector;
        var tmp101: Array<Single>;
        var pos104: Int;
        var var1329: Int;
        var var1334: Single;
        var tmp102: Array<Single>;
        var pos105: Int;
        var var1346: Single;
        var tmp103: Array<Single>;
        var pos106: Int;
        var var1354: Single;
        var tmp104: Array<Single>;
        var pos107: Int;
        var tmp105: Array<Single>;
        var pos108: Int;
        var tmp106: Array<Single>;
        var pos109: Int;
        var x17: Float;
        var x18: Single;
        var tmp107: Array<Single>;
        var pos110: Int;
        var y17: Float;
        var y18: Single;
        var tmp108: Array<Single>;
        var pos111: Int;
        var z16: Float;
        var z17: Single;
        var tmp109: Array<Single>;
        var pos112: Int;
        var w16: Float;
        var w17: Single;
        var pos113: Int;
        var gContent24: LightGraphicsContent;
        var index17: Array<hl.UI16>;
        var ipos13: Int;
        var var1417: Int;
        var index18: Int;
        var index19: hl.UI16;
        var eProj2: Proj;
        var var1429: Float;
        var center17: IPoint;
        var var1433: Float;
        var center18: IPoint;
        var gContent25: LightGraphicsContent;
        var gCol13: h3d.Vector;
        var tmp110: Array<Single>;
        var pos114: Int;
        var var1442: Int;
        var var1447: Single;
        var tmp111: Array<Single>;
        var pos115: Int;
        var var1459: Single;
        var tmp112: Array<Single>;
        var pos116: Int;
        var var1467: Single;
        var tmp113: Array<Single>;
        var pos117: Int;
        var tmp114: Array<Single>;
        var pos118: Int;
        var tmp115: Array<Single>;
        var pos119: Int;
        var x19: Float;
        var x20: Single;
        var tmp116: Array<Single>;
        var pos120: Int;
        var y19: Float;
        var y20: Single;
        var tmp117: Array<Single>;
        var pos121: Int;
        var z18: Float;
        var z19: Single;
        var tmp118: Array<Single>;
        var pos122: Int;
        var w18: Float;
        var w19: Single;
        var pos123: Int;
        var gContent26: LightGraphicsContent;
        var index20: Array<hl.UI16>;
        var ipos14: Int;
        var var1530: Int;
        var peIndex5: Int;
        var peIndex6: hl.UI16;
        var var1541: Float;
        var center19: IPoint;
        var var1545: Float;
        var center20: IPoint;
        var gContent27: LightGraphicsContent;
        var gCol14: h3d.Vector;
        var tmp119: Array<Single>;
        var pos124: Int;
        var var1554: Int;
        var var1559: Single;
        var tmp120: Array<Single>;
        var pos125: Int;
        var var1571: Single;
        var tmp121: Array<Single>;
        var pos126: Int;
        var var1579: Single;
        var tmp122: Array<Single>;
        var pos127: Int;
        var tmp123: Array<Single>;
        var pos128: Int;
        var tmp124: Array<Single>;
        var pos129: Int;
        var x21: Float;
        var x22: Single;
        var tmp125: Array<Single>;
        var pos130: Int;
        var y21: Float;
        var y22: Single;
        var tmp126: Array<Single>;
        var pos131: Int;
        var z20: Float;
        var z21: Single;
        var tmp127: Array<Single>;
        var pos132: Int;
        var w20: Float;
        var w21: Single;
        var pos133: Int;
        var gContent28: LightGraphicsContent;
        var index21: Array<hl.UI16>;
        var ipos15: Int;
        var var1642: Int;
        var index22: Int;
        var index23: hl.UI16;
        var var1653: Float;
        var center21: IPoint;
        var var1657: Float;
        var center22: IPoint;
        var gContent29: LightGraphicsContent;
        var gCol15: h3d.Vector;
        var tmp128: Array<Single>;
        var pos134: Int;
        var var1666: Int;
        var var1671: Single;
        var tmp129: Array<Single>;
        var pos135: Int;
        var var1683: Single;
        var tmp130: Array<Single>;
        var pos136: Int;
        var var1691: Single;
        var tmp131: Array<Single>;
        var pos137: Int;
        var tmp132: Array<Single>;
        var pos138: Int;
        var tmp133: Array<Single>;
        var pos139: Int;
        var x23: Float;
        var x24: Single;
        var tmp134: Array<Single>;
        var pos140: Int;
        var y23: Float;
        var y24: Single;
        var tmp135: Array<Single>;
        var pos141: Int;
        var z22: Float;
        var z23: Single;
        var tmp136: Array<Single>;
        var pos142: Int;
        var w22: Float;
        var w23: Single;
        var pos143: Int;
        var gContent30: LightGraphicsContent;
        var index24: Array<hl.UI16>;
        var ipos16: Int;
        var var1754: Int;
        var eIndex3: Int;
        var eIndex4: hl.UI16;
        var center23: IPoint;
        var var1768: Float;
        var center24: IPoint;
        var var1772: Float;
        var center25: IPoint;
        var gContent31: LightGraphicsContent;
        var gCol16: h3d.Vector;
        var tmp137: Array<Single>;
        var pos144: Int;
        var var1781: Int;
        var var1786: Single;
        var tmp138: Array<Single>;
        var pos145: Int;
        var var1798: Single;
        var tmp139: Array<Single>;
        var pos146: Int;
        var var1806: Single;
        var tmp140: Array<Single>;
        var pos147: Int;
        var tmp141: Array<Single>;
        var pos148: Int;
        var tmp142: Array<Single>;
        var pos149: Int;
        var x25: Float;
        var x26: Single;
        var tmp143: Array<Single>;
        var pos150: Int;
        var y25: Float;
        var y26: Single;
        var tmp144: Array<Single>;
        var pos151: Int;
        var z24: Float;
        var z25: Single;
        var tmp145: Array<Single>;
        var pos152: Int;
        var w24: Float;
        var w25: Single;
        var pos153: Int;
        var gContent32: LightGraphicsContent;
        var index25: Array<hl.UI16>;
        var ipos17: Int;
        var var1869: Int;
        var index26: Int;
        var index27: hl.UI16;
        var var1880: Float;
        var center26: IPoint;
        var var1884: Float;
        var center27: IPoint;
        var gContent33: LightGraphicsContent;
        var gCol17: h3d.Vector;
        var tmp146: Array<Single>;
        var pos154: Int;
        var var1893: Int;
        var var1898: Single;
        var tmp147: Array<Single>;
        var pos155: Int;
        var var1910: Single;
        var tmp148: Array<Single>;
        var pos156: Int;
        var var1918: Single;
        var tmp149: Array<Single>;
        var pos157: Int;
        var tmp150: Array<Single>;
        var pos158: Int;
        var tmp151: Array<Single>;
        var pos159: Int;
        var x27: Float;
        var x28: Single;
        var tmp152: Array<Single>;
        var pos160: Int;
        var y27: Float;
        var y28: Single;
        var tmp153: Array<Single>;
        var pos161: Int;
        var z26: Float;
        var z27: Single;
        var tmp154: Array<Single>;
        var pos162: Int;
        var w26: Float;
        var w27: Single;
        var pos163: Int;
        var gContent34: LightGraphicsContent;
        var index28: Array<hl.UI16>;
        var ipos18: Int;
        var var1981: Int;
        var peIndex7: Int;
        var peIndex8: hl.UI16;
        var var1992: Float;
        var center28: IPoint;
        var var1996: Float;
        var center29: IPoint;
        var gContent35: LightGraphicsContent;
        var gCol18: h3d.Vector;
        var tmp155: Array<Single>;
        var pos164: Int;
        var var2005: Int;
        var var2010: Single;
        var tmp156: Array<Single>;
        var pos165: Int;
        var var2022: Single;
        var tmp157: Array<Single>;
        var pos166: Int;
        var var2030: Single;
        var tmp158: Array<Single>;
        var pos167: Int;
        var tmp159: Array<Single>;
        var pos168: Int;
        var tmp160: Array<Single>;
        var pos169: Int;
        var x29: Float;
        var x30: Single;
        var tmp161: Array<Single>;
        var pos170: Int;
        var y29: Float;
        var y30: Single;
        var tmp162: Array<Single>;
        var pos171: Int;
        var z28: Float;
        var z29: Single;
        var tmp163: Array<Single>;
        var pos172: Int;
        var w28: Float;
        var w29: Single;
        var pos173: Int;
        var gContent36: LightGraphicsContent;
        var index29: Array<hl.UI16>;
        var ipos19: Int;
        var var2093: Int;
        var eIndex5: Int;
        var eIndex6: hl.UI16;
        var peProj3: Proj;
        var var2105: Float;
        var center30: IPoint;
        var var2109: Float;
        var center31: IPoint;
        var gContent37: LightGraphicsContent;
        var gCol19: h3d.Vector;
        var tmp164: Array<Single>;
        var pos174: Int;
        var var2118: Int;
        var var2123: Single;
        var tmp165: Array<Single>;
        var pos175: Int;
        var var2135: Single;
        var tmp166: Array<Single>;
        var pos176: Int;
        var var2143: Single;
        var tmp167: Array<Single>;
        var pos177: Int;
        var tmp168: Array<Single>;
        var pos178: Int;
        var tmp169: Array<Single>;
        var pos179: Int;
        var x31: Float;
        var x32: Single;
        var tmp170: Array<Single>;
        var pos180: Int;
        var y31: Float;
        var y32: Single;
        var tmp171: Array<Single>;
        var pos181: Int;
        var z30: Float;
        var z31: Single;
        var tmp172: Array<Single>;
        var pos182: Int;
        var w30: Float;
        var w31: Single;
        var pos183: Int;
        var gContent38: LightGraphicsContent;
        var index30: Array<hl.UI16>;
        var ipos20: Int;
        var var2206: Int;
        var peIndex9: Int;
        var peIndex10: hl.UI16;
        var var2217: Float;
        var center32: IPoint;
        var var2221: Float;
        var center33: IPoint;
        var gContent39: LightGraphicsContent;
        var gCol20: h3d.Vector;
        var tmp173: Array<Single>;
        var pos184: Int;
        var var2230: Int;
        var var2235: Single;
        var tmp174: Array<Single>;
        var pos185: Int;
        var var2247: Single;
        var tmp175: Array<Single>;
        var pos186: Int;
        var var2255: Single;
        var tmp176: Array<Single>;
        var pos187: Int;
        var tmp177: Array<Single>;
        var pos188: Int;
        var tmp178: Array<Single>;
        var pos189: Int;
        var x33: Float;
        var x34: Single;
        var tmp179: Array<Single>;
        var pos190: Int;
        var y33: Float;
        var y34: Single;
        var tmp180: Array<Single>;
        var pos191: Int;
        var z32: Float;
        var z33: Single;
        var tmp181: Array<Single>;
        var pos192: Int;
        var w32: Float;
        var w33: Single;
        var pos193: Int;
        var gContent40: LightGraphicsContent;
        var index31: Array<hl.UI16>;
        var ipos21: Int;
        var var2318: Int;
        var index32: Int;
        var index33: hl.UI16;
        var var2329: Float;
        var center34: IPoint;
        var var2333: Float;
        var center35: IPoint;
        var gContent41: LightGraphicsContent;
        var gCol21: h3d.Vector;
        var tmp182: Array<Single>;
        var pos194: Int;
        var var2342: Int;
        var var2347: Single;
        var tmp183: Array<Single>;
        var pos195: Int;
        var var2359: Single;
        var tmp184: Array<Single>;
        var pos196: Int;
        var var2367: Single;
        var tmp185: Array<Single>;
        var pos197: Int;
        var tmp186: Array<Single>;
        var pos198: Int;
        var tmp187: Array<Single>;
        var pos199: Int;
        var x35: Float;
        var x36: Single;
        var tmp188: Array<Single>;
        var pos200: Int;
        var y35: Float;
        var y36: Single;
        var tmp189: Array<Single>;
        var pos201: Int;
        var z34: Float;
        var z35: Single;
        var tmp190: Array<Single>;
        var pos202: Int;
        var w34: Float;
        var w35: Single;
        var pos203: Int;
        var gContent42: LightGraphicsContent;
        var index34: Array<hl.UI16>;
        var ipos22: Int;
        var var2430: Int;
        var eIndex7: Int;
        var eIndex8: hl.UI16;
        var center36: IPoint;
        var var2444: Float;
        var center37: IPoint;
        var var2448: Float;
        var center38: IPoint;
        var gContent43: LightGraphicsContent;
        var gCol22: h3d.Vector;
        var tmp191: Array<Single>;
        var pos204: Int;
        var var2457: Int;
        var var2462: Single;
        var tmp192: Array<Single>;
        var pos205: Int;
        var var2474: Single;
        var tmp193: Array<Single>;
        var pos206: Int;
        var var2482: Single;
        var tmp194: Array<Single>;
        var pos207: Int;
        var tmp195: Array<Single>;
        var pos208: Int;
        var tmp196: Array<Single>;
        var pos209: Int;
        var x37: Float;
        var x38: Single;
        var tmp197: Array<Single>;
        var pos210: Int;
        var y37: Float;
        var y38: Single;
        var tmp198: Array<Single>;
        var pos211: Int;
        var z36: Float;
        var z37: Single;
        var tmp199: Array<Single>;
        var pos212: Int;
        var w36: Float;
        var w37: Single;
        var pos213: Int;
        var gContent44: LightGraphicsContent;
        var index35: Array<hl.UI16>;
        var ipos23: Int;
        var var2545: Int;
        var index36: Int;
        var index37: hl.UI16;
        var var2556: Float;
        var center39: IPoint;
        var var2560: Float;
        var center40: IPoint;
        var gContent45: LightGraphicsContent;
        var gCol23: h3d.Vector;
        var tmp200: Array<Single>;
        var pos214: Int;
        var var2569: Int;
        var var2574: Single;
        var tmp201: Array<Single>;
        var pos215: Int;
        var var2586: Single;
        var tmp202: Array<Single>;
        var pos216: Int;
        var var2594: Single;
        var tmp203: Array<Single>;
        var pos217: Int;
        var tmp204: Array<Single>;
        var pos218: Int;
        var tmp205: Array<Single>;
        var pos219: Int;
        var x39: Float;
        var x40: Single;
        var tmp206: Array<Single>;
        var pos220: Int;
        var y39: Float;
        var y40: Single;
        var tmp207: Array<Single>;
        var pos221: Int;
        var z38: Float;
        var z39: Single;
        var tmp208: Array<Single>;
        var pos222: Int;
        var w38: Float;
        var w39: Single;
        var pos223: Int;
        var gContent46: LightGraphicsContent;
        var index38: Array<hl.UI16>;
        var ipos24: Int;
        var var2657: Int;
        var peIndex11: Int;
        var peIndex12: hl.UI16;
        var var2668: Float;
        var center41: IPoint;
        var var2672: Float;
        var center42: IPoint;
        var gContent47: LightGraphicsContent;
        var gCol24: h3d.Vector;
        var tmp209: Array<Single>;
        var pos224: Int;
        var var2681: Int;
        var var2686: Single;
        var tmp210: Array<Single>;
        var pos225: Int;
        var var2698: Single;
        var tmp211: Array<Single>;
        var pos226: Int;
        var var2706: Single;
        var tmp212: Array<Single>;
        var pos227: Int;
        var tmp213: Array<Single>;
        var pos228: Int;
        var tmp214: Array<Single>;
        var pos229: Int;
        var x41: Float;
        var x42: Single;
        var tmp215: Array<Single>;
        var pos230: Int;
        var y41: Float;
        var y42: Single;
        var tmp216: Array<Single>;
        var pos231: Int;
        var z40: Float;
        var z41: Single;
        var tmp217: Array<Single>;
        var pos232: Int;
        var w40: Float;
        var w41: Single;
        var pos233: Int;
        var gContent48: LightGraphicsContent;
        var index39: Array<hl.UI16>;
        var ipos25: Int;
        var var2769: Int;
        var eIndex9: Int;
        var eIndex10: hl.UI16;
        var eProj3: Proj;
        var var2781: Float;
        var center43: IPoint;
        var var2785: Float;
        var center44: IPoint;
        var gContent49: LightGraphicsContent;
        var gCol25: h3d.Vector;
        var tmp218: Array<Single>;
        var pos234: Int;
        var var2794: Int;
        var var2799: Single;
        var tmp219: Array<Single>;
        var pos235: Int;
        var var2811: Single;
        var tmp220: Array<Single>;
        var pos236: Int;
        var var2819: Single;
        var tmp221: Array<Single>;
        var pos237: Int;
        var tmp222: Array<Single>;
        var pos238: Int;
        var tmp223: Array<Single>;
        var pos239: Int;
        var x43: Float;
        var x44: Single;
        var tmp224: Array<Single>;
        var pos240: Int;
        var y43: Float;
        var y44: Single;
        var tmp225: Array<Single>;
        var pos241: Int;
        var z42: Float;
        var z43: Single;
        var tmp226: Array<Single>;
        var pos242: Int;
        var w42: Float;
        var w43: Single;
        var pos243: Int;
        var gContent50: LightGraphicsContent;
        var index40: Array<hl.UI16>;
        var ipos26: Int;
        var var2882: Int;
        var peIndex13: Int;
        var peIndex14: hl.UI16;
        var var2893: Float;
        var center45: IPoint;
        var var2897: Float;
        var center46: IPoint;
        var gContent51: LightGraphicsContent;
        var gCol26: h3d.Vector;
        var tmp227: Array<Single>;
        var pos244: Int;
        var var2906: Int;
        var var2911: Single;
        var tmp228: Array<Single>;
        var pos245: Int;
        var var2923: Single;
        var tmp229: Array<Single>;
        var pos246: Int;
        var var2931: Single;
        var tmp230: Array<Single>;
        var pos247: Int;
        var tmp231: Array<Single>;
        var pos248: Int;
        var tmp232: Array<Single>;
        var pos249: Int;
        var x45: Float;
        var x46: Single;
        var tmp233: Array<Single>;
        var pos250: Int;
        var y45: Float;
        var y46: Single;
        var tmp234: Array<Single>;
        var pos251: Int;
        var z44: Float;
        var z45: Single;
        var tmp235: Array<Single>;
        var pos252: Int;
        var w44: Float;
        var w45: Single;
        var pos253: Int;
        var gContent52: LightGraphicsContent;
        var index41: Array<hl.UI16>;
        var ipos27: Int;
        var var2994: Int;
        var index42: Int;
        var index43: hl.UI16;
        var var3005: Float;
        var center47: IPoint;
        var var3009: Float;
        var center48: IPoint;
        var gContent53: LightGraphicsContent;
        var gCol27: h3d.Vector;
        var tmp236: Array<Single>;
        var pos254: Int;
        var var3018: Int;
        var var3023: Single;
        var tmp237: Array<Single>;
        var pos255: Int;
        var var3035: Single;
        var tmp238: Array<Single>;
        var pos256: Int;
        var var3043: Single;
        var tmp239: Array<Single>;
        var pos257: Int;
        var tmp240: Array<Single>;
        var pos258: Int;
        var tmp241: Array<Single>;
        var pos259: Int;
        var x47: Float;
        var x48: Single;
        var tmp242: Array<Single>;
        var pos260: Int;
        var y47: Float;
        var y48: Single;
        var tmp243: Array<Single>;
        var pos261: Int;
        var z46: Float;
        var z47: Single;
        var tmp244: Array<Single>;
        var pos262: Int;
        var w46: Float;
        var w47: Single;
        var pos263: Int;
        var gContent54: LightGraphicsContent;
        var index44: Array<hl.UI16>;
        var ipos28: Int;
        var var3106: Int;
        var eIndex11: Int;
        var eIndex12: hl.UI16;
        var center49: IPoint;
        var var3118: Float;
        var center50: IPoint;
        var var3122: Float;
        var center51: IPoint;
        var gContent55: LightGraphicsContent;
        var gCol28: h3d.Vector;
        var tmp245: Array<Single>;
        var pos264: Int;
        var var3131: Int;
        var var3136: Single;
        var tmp246: Array<Single>;
        var pos265: Int;
        var var3148: Single;
        var tmp247: Array<Single>;
        var pos266: Int;
        var var3156: Single;
        var tmp248: Array<Single>;
        var pos267: Int;
        var tmp249: Array<Single>;
        var pos268: Int;
        var tmp250: Array<Single>;
        var pos269: Int;
        var x49: Float;
        var x50: Single;
        var tmp251: Array<Single>;
        var pos270: Int;
        var y49: Float;
        var y50: Single;
        var tmp252: Array<Single>;
        var pos271: Int;
        var z48: Float;
        var z49: Single;
        var tmp253: Array<Single>;
        var pos272: Int;
        var w48: Float;
        var w49: Single;
        var pos273: Int;
        var gContent56: LightGraphicsContent;
        var index45: Array<hl.UI16>;
        var ipos29: Int;
        var var3219: Int;
        var index46: Int;
        var index47: hl.UI16;
        var var3230: Float;
        var center52: IPoint;
        var var3234: Float;
        var center53: IPoint;
        var gContent57: LightGraphicsContent;
        var gCol29: h3d.Vector;
        var tmp254: Array<Single>;
        var pos274: Int;
        var var3243: Int;
        var var3248: Single;
        var tmp255: Array<Single>;
        var pos275: Int;
        var var3260: Single;
        var tmp256: Array<Single>;
        var pos276: Int;
        var var3268: Single;
        var tmp257: Array<Single>;
        var pos277: Int;
        var tmp258: Array<Single>;
        var pos278: Int;
        var tmp259: Array<Single>;
        var pos279: Int;
        var x51: Float;
        var x52: Single;
        var tmp260: Array<Single>;
        var pos280: Int;
        var y51: Float;
        var y52: Single;
        var tmp261: Array<Single>;
        var pos281: Int;
        var z50: Float;
        var z51: Single;
        var tmp262: Array<Single>;
        var pos282: Int;
        var w50: Float;
        var w51: Single;
        var pos283: Int;
        var gContent58: LightGraphicsContent;
        var index48: Array<hl.UI16>;
        var ipos30: Int;
        var var3331: Int;
        var peIndex15: Int;
        var peIndex16: hl.UI16;
        var var3342: Float;
        var center54: IPoint;
        var var3346: Float;
        var center55: IPoint;
        var gContent59: LightGraphicsContent;
        var gCol30: h3d.Vector;
        var tmp263: Array<Single>;
        var pos284: Int;
        var var3355: Int;
        var var3360: Single;
        var tmp264: Array<Single>;
        var pos285: Int;
        var var3372: Single;
        var tmp265: Array<Single>;
        var pos286: Int;
        var var3380: Single;
        var tmp266: Array<Single>;
        var pos287: Int;
        var tmp267: Array<Single>;
        var pos288: Int;
        var tmp268: Array<Single>;
        var pos289: Int;
        var x53: Float;
        var x54: Single;
        var tmp269: Array<Single>;
        var pos290: Int;
        var y53: Float;
        var y54: Single;
        var tmp270: Array<Single>;
        var pos291: Int;
        var z52: Float;
        var z53: Single;
        var tmp271: Array<Single>;
        var pos292: Int;
        var w52: Float;
        var w53: Single;
        var pos293: Int;
        var gContent60: LightGraphicsContent;
        var index49: Array<hl.UI16>;
        var ipos31: Int;
        var var3443: Int;
        var eIndex13: Int;
        var eIndex14: hl.UI16;
        this.range = range;
        var center2: IPoint = this.center;
        center2.x = x;
        center2.y = y;
        this.center.index = -1;
        var closeWalls: Wall = null;
        var edges: Edge = null;
        var rangeSq: Float = range * range;
        for (w in this.walls) {
            wMask = w.mask;
            if (group & w.mask == 0) {
                continue;
            }
            center5 = this.center;
            wX = w.x;
            var60 = center5.x - w.x;
            wY = w.y;
            var62 = center5.y - w.y;
            wDx = w.dx;
            var63 = var60 * w.dx;
            wDy = w.dy;
            var65 = var63 + var62 * w.dy;
            if (var65 < 0.0) {
                var69 = var60 * var60 + var62 * var62;
            } else {
                if (w.lenSq < var65) {
                    wDx2 = w.dx;
                    var74 = center5.x - (w.x + w.dx);
                    wDy2 = w.dy;
                    var78 = center5.y - (w.y + w.dy);
                    var69 = var74 * var74 + var78 * var78;
                } else {
                    wInvLenSq = w.invLenSq;
                    var83 = var65 * w.invLenSq;
                    wDx3 = w.dx;
                    var87 = w.x + var83 * w.dx;
                    x2 = center5.x;
                    var89 = var87 - center5.x;
                    wDy3 = w.dy;
                    var92 = w.y + var83 * w.dy;
                    y2 = center5.y;
                    var94 = var92 - center5.y;
                    var69 = var89 * var89 + var94 * var94;
                }
            }
            if (var69 >= rangeSq || !w.updateEdges(this.center, range)) {
                continue;
            }
            wE2 = w.e2;
            w.e2.next = edges;
            wE1 = w.e1;
            wE22 = w.e2;
            wE1.next = w.e2;
            wE12 = w.e1;
            edges = w.e1;
            w.next = closeWalls;
            closeWalls = w;
        }
        edges = this.sortAndRemoveDuplicateEdges(edges);
        edges = this.projectAndRemoveOccludedEdges(edges, closeWalls);
        var e: Edge = edges;
        if (edges == null) {
            if (absolute) {
                g.content.reset();
                gContent3 = g.content;
                gCol = g.col;
                tmp2 = gContent3.tmp;
                var105 = gContent3.pos + 8;
                if (tmp2.length < var105) {
                    var39 = 0.0;
                    tmp2[var105 - 1] = var39;
                }
                tmp3 = gContent3.tmp;
                pos2 = gContent3.pos;
                gContent3.pos = pos2 + 1;
                tmp3[pos2] = x;
                tmp4 = gContent3.tmp;
                pos3 = gContent3.pos;
                gContent3.pos = pos3 + 1;
                tmp4[pos3] = y;
                tmp5 = gContent3.tmp;
                pos4 = gContent3.pos;
                gContent3.pos = pos4 + 1;
                tmp5[pos4] = (1 : Single);
                tmp6 = gContent3.tmp;
                pos5 = gContent3.pos;
                gContent3.pos = pos5 + 1;
                tmp6[pos5] = (1 : Single);
                tmp7 = gContent3.tmp;
                pos6 = gContent3.pos;
                gContent3.pos = pos6 + 1;
                tmp7[pos6] = gCol.x;
                tmp8 = gContent3.tmp;
                pos7 = gContent3.pos;
                gContent3.pos = pos7 + 1;
                tmp8[pos7] = gCol.y;
                tmp9 = gContent3.tmp;
                pos8 = gContent3.pos;
                gContent3.pos = pos8 + 1;
                tmp9[pos8] = gCol.z;
                tmp10 = gContent3.tmp;
                pos9 = gContent3.pos;
                gContent3.pos = pos9 + 1;
                tmp10[pos9] = gCol.w;
                gContent4 = g.content;
                gCol3 = g.col;
                tmp11 = gContent4.tmp;
                var188 = gContent4.pos + 8;
                if (tmp11.length < var188) {
                    var193 = 0.0;
                    tmp11[var188 - 1] = var193;
                }
                tmp12 = gContent4.tmp;
                pos10 = gContent4.pos;
                gContent4.pos = pos10 + 1;
                tmp12[pos10] = x + range;
                tmp13 = gContent4.tmp;
                pos11 = gContent4.pos;
                gContent4.pos = pos11 + 1;
                tmp13[pos11] = y;
                tmp14 = gContent4.tmp;
                pos12 = gContent4.pos;
                gContent4.pos = pos12 + 1;
                tmp14[pos12] = (1 : Single);
                tmp15 = gContent4.tmp;
                pos13 = gContent4.pos;
                gContent4.pos = pos13 + 1;
                tmp15[pos13] = (1 : Single);
                tmp16 = gContent4.tmp;
                pos14 = gContent4.pos;
                gContent4.pos = pos14 + 1;
                tmp16[pos14] = gCol3.x;
                tmp17 = gContent4.tmp;
                pos15 = gContent4.pos;
                gContent4.pos = pos15 + 1;
                tmp17[pos15] = gCol3.y;
                tmp18 = gContent4.tmp;
                pos16 = gContent4.pos;
                gContent4.pos = pos16 + 1;
                tmp18[pos16] = gCol3.z;
                tmp19 = gContent4.tmp;
                pos17 = gContent4.pos;
                gContent4.pos = pos17 + 1;
                tmp19[pos17] = gCol3.w;
                var272 = (gContent4.pos >> 3) - 1;
                for (var42 in 0...32) {
                    gContent = g.content;
                    index2 = gContent.index;
                    ipos2 = gContent.ipos;
                    var46 = ipos2;
                    gContent.ipos = ipos2 + 1;
                    var47 = 0;
                    index2[ipos2] = var47;
                    gContent5 = g.content;
                    index3 = gContent5.index;
                    ipos3 = gContent5.ipos;
                    var284 = ipos3;
                    gContent5.ipos = ipos3 + 1;
                    var286 = var272;
                    index3[ipos3] = var286;
                    var299 = Math.cos(6.283 * (var42 + 1) / (cast 32));
                    var309 = Math.sin(6.283 * (var42 + 1) / (cast 32));
                    gContent6 = g.content;
                    gCol2 = g.col;
                    tmp20 = gContent6.tmp;
                    pos18 = gContent6.pos;
                    var316 = gContent6.pos + 8;
                    if (tmp20.length < var316) {
                        var321 = 0.0;
                        tmp20[var316 - 1] = var321;
                    }
                    tmp21 = gContent6.tmp;
                    pos19 = gContent6.pos;
                    gContent6.pos = pos19 + 1;
                    var333 = x + var299 * range;
                    tmp21[pos19] = var333;
                    tmp22 = gContent6.tmp;
                    pos20 = gContent6.pos;
                    gContent6.pos = pos20 + 1;
                    var341 = y + var309 * range;
                    tmp22[pos20] = var341;
                    tmp23 = gContent6.tmp;
                    pos21 = gContent6.pos;
                    gContent6.pos = pos21 + 1;
                    tmp23[pos21] = (1 : Single);
                    tmp24 = gContent6.tmp;
                    pos22 = gContent6.pos;
                    gContent6.pos = pos22 + 1;
                    tmp24[pos22] = (1 : Single);
                    tmp25 = gContent6.tmp;
                    pos23 = gContent6.pos;
                    gContent6.pos = pos23 + 1;
                    x3 = gCol2.x;
                    x4 = gCol2.x;
                    tmp25[pos23] = x4;
                    tmp26 = gContent6.tmp;
                    pos24 = gContent6.pos;
                    gContent6.pos = pos24 + 1;
                    y3 = gCol2.y;
                    y4 = gCol2.y;
                    tmp26[pos24] = y4;
                    tmp27 = gContent6.tmp;
                    pos25 = gContent6.pos;
                    gContent6.pos = pos25 + 1;
                    z2 = gCol2.z;
                    z3 = gCol2.z;
                    tmp27[pos25] = z3;
                    tmp28 = gContent6.tmp;
                    pos26 = gContent6.pos;
                    gContent6.pos = pos26 + 1;
                    w2 = gCol2.w;
                    w3 = gCol2.w;
                    tmp28[pos26] = w3;
                    pos27 = gContent6.pos;
                    var272 = (gContent6.pos >> 3) - 1;
                    gContent2 = g.content;
                    index4 = gContent2.index;
                    ipos4 = gContent2.ipos;
                    gContent2.ipos = ipos4 + 1;
                    var405 = var272;
                    index4[ipos4] = var405;
                }
            } else {
                g.content.reset();
                gContent7 = g.content;
                gCol4 = g.col;
                tmp29 = gContent7.tmp;
                var418 = gContent7.pos + 8;
                if (tmp29.length < var418) {
                    var423 = 0.0;
                    tmp29[var418 - 1] = var423;
                }
                tmp30 = gContent7.tmp;
                pos28 = gContent7.pos;
                gContent7.pos = pos28 + 1;
                tmp30[pos28] = (0 : Single);
                tmp31 = gContent7.tmp;
                pos29 = gContent7.pos;
                gContent7.pos = pos29 + 1;
                tmp31[pos29] = (0 : Single);
                tmp32 = gContent7.tmp;
                pos30 = gContent7.pos;
                gContent7.pos = pos30 + 1;
                tmp32[pos30] = (1 : Single);
                tmp33 = gContent7.tmp;
                pos31 = gContent7.pos;
                gContent7.pos = pos31 + 1;
                tmp33[pos31] = (1 : Single);
                tmp34 = gContent7.tmp;
                pos32 = gContent7.pos;
                gContent7.pos = pos32 + 1;
                tmp34[pos32] = gCol4.x;
                tmp35 = gContent7.tmp;
                pos33 = gContent7.pos;
                gContent7.pos = pos33 + 1;
                tmp35[pos33] = gCol4.y;
                tmp36 = gContent7.tmp;
                pos34 = gContent7.pos;
                gContent7.pos = pos34 + 1;
                tmp36[pos34] = gCol4.z;
                tmp37 = gContent7.tmp;
                pos35 = gContent7.pos;
                gContent7.pos = pos35 + 1;
                tmp37[pos35] = gCol4.w;
                gContent8 = g.content;
                gCol5 = g.col;
                tmp38 = gContent8.tmp;
                var505 = gContent8.pos + 8;
                if (tmp38.length < var505) {
                    var510 = 0.0;
                    tmp38[var505 - 1] = var510;
                }
                tmp39 = gContent8.tmp;
                pos36 = gContent8.pos;
                gContent8.pos = pos36 + 1;
                tmp39[pos36] = range;
                tmp40 = gContent8.tmp;
                pos37 = gContent8.pos;
                gContent8.pos = pos37 + 1;
                tmp40[pos37] = (0 : Single);
                tmp41 = gContent8.tmp;
                pos38 = gContent8.pos;
                gContent8.pos = pos38 + 1;
                tmp41[pos38] = (1 : Single);
                tmp42 = gContent8.tmp;
                pos39 = gContent8.pos;
                gContent8.pos = pos39 + 1;
                tmp42[pos39] = (1 : Single);
                tmp43 = gContent8.tmp;
                pos40 = gContent8.pos;
                gContent8.pos = pos40 + 1;
                tmp43[pos40] = gCol5.x;
                tmp44 = gContent8.tmp;
                pos41 = gContent8.pos;
                gContent8.pos = pos41 + 1;
                tmp44[pos41] = gCol5.y;
                tmp45 = gContent8.tmp;
                pos42 = gContent8.pos;
                gContent8.pos = pos42 + 1;
                tmp45[pos42] = gCol5.z;
                tmp46 = gContent8.tmp;
                pos43 = gContent8.pos;
                gContent8.pos = pos43 + 1;
                tmp46[pos43] = gCol5.w;
                var590 = (gContent8.pos >> 3) - 1;
                for (var593 in 0...32) {
                    gContent9 = g.content;
                    index5 = gContent9.index;
                    ipos5 = gContent9.ipos;
                    var597 = ipos5;
                    gContent9.ipos = ipos5 + 1;
                    var600 = 0;
                    index5[ipos5] = var600;
                    gContent10 = g.content;
                    index6 = gContent10.index;
                    ipos6 = gContent10.ipos;
                    var609 = ipos6;
                    gContent10.ipos = ipos6 + 1;
                    var611 = var590;
                    index6[ipos6] = var611;
                    var624 = Math.cos(6.283 * (var593 + 1) / (cast 32));
                    var633 = Math.sin(6.283 * (var593 + 1) / (cast 32));
                    gContent11 = g.content;
                    gCol6 = g.col;
                    tmp47 = gContent11.tmp;
                    pos44 = gContent11.pos;
                    var640 = gContent11.pos + 8;
                    if (tmp47.length < var640) {
                        var645 = 0.0;
                        tmp47[var640 - 1] = var645;
                    }
                    tmp48 = gContent11.tmp;
                    pos45 = gContent11.pos;
                    gContent11.pos = pos45 + 1;
                    var657 = var624 * range;
                    tmp48[pos45] = var657;
                    tmp49 = gContent11.tmp;
                    pos46 = gContent11.pos;
                    gContent11.pos = pos46 + 1;
                    var665 = var633 * range;
                    tmp49[pos46] = var665;
                    tmp50 = gContent11.tmp;
                    pos47 = gContent11.pos;
                    gContent11.pos = pos47 + 1;
                    tmp50[pos47] = (1 : Single);
                    tmp51 = gContent11.tmp;
                    pos48 = gContent11.pos;
                    gContent11.pos = pos48 + 1;
                    tmp51[pos48] = (1 : Single);
                    tmp52 = gContent11.tmp;
                    pos49 = gContent11.pos;
                    gContent11.pos = pos49 + 1;
                    x5 = gCol6.x;
                    x6 = gCol6.x;
                    tmp52[pos49] = x6;
                    tmp53 = gContent11.tmp;
                    pos50 = gContent11.pos;
                    gContent11.pos = pos50 + 1;
                    y5 = gCol6.y;
                    y6 = gCol6.y;
                    tmp53[pos50] = y6;
                    tmp54 = gContent11.tmp;
                    pos51 = gContent11.pos;
                    gContent11.pos = pos51 + 1;
                    z4 = gCol6.z;
                    z5 = gCol6.z;
                    tmp54[pos51] = z5;
                    tmp55 = gContent11.tmp;
                    pos52 = gContent11.pos;
                    gContent11.pos = pos52 + 1;
                    w4 = gCol6.w;
                    w5 = gCol6.w;
                    tmp55[pos52] = w5;
                    pos53 = gContent11.pos;
                    var590 = (gContent11.pos >> 3) - 1;
                    gContent12 = g.content;
                    index7 = gContent12.index;
                    ipos7 = gContent12.ipos;
                    gContent12.ipos = ipos7 + 1;
                    var730 = var590;
                    index7[ipos7] = var730;
                }
            }
            return;
        }
        var pe: Edge = e;
        while (pe.next != null) {
            pe = pe.next;
        }
        g.content.reset();
        while (e != null) {
            var pOnCircle: Bool = !pe.hasProj && pe.onCircle || pe.hasProj && !pe.begin && pe.proj.wall == null;
            var onCircle: Bool = !e.hasProj && e.onCircle || e.hasProj && e.begin && e.proj.wall == null;
            if (!pOnCircle || !onCircle || pe.begin || !this.drawPie(g, pe, e, absolute)) {
                if (pe.hasProj && !pe.begin && e.hasProj && e.begin) {
                    center6 = this.center;
                    if (center6.index < 0) {
                        if (absolute) {
                            var755 = center6.x;
                        } else {
                            center3 = this.center;
                            var755 = center6.x - this.center.x;
                        }
                        if (absolute) {
                            var758 = center6.y;
                        } else {
                            center7 = this.center;
                            var758 = center6.y - this.center.y;
                        }
                        gContent13 = g.content;
                        gCol7 = g.col;
                        tmp56 = gContent13.tmp;
                        pos54 = gContent13.pos;
                        var767 = gContent13.pos + 8;
                        if (tmp56.length < var767) {
                            var772 = 0.0;
                            tmp56[var767 - 1] = var772;
                        }
                        tmp57 = gContent13.tmp;
                        pos55 = gContent13.pos;
                        gContent13.pos = pos55 + 1;
                        var784 = var755;
                        tmp57[pos55] = var784;
                        tmp58 = gContent13.tmp;
                        pos56 = gContent13.pos;
                        gContent13.pos = pos56 + 1;
                        var792 = var758;
                        tmp58[pos56] = var792;
                        tmp59 = gContent13.tmp;
                        pos57 = gContent13.pos;
                        gContent13.pos = pos57 + 1;
                        tmp59[pos57] = (1 : Single);
                        tmp60 = gContent13.tmp;
                        pos58 = gContent13.pos;
                        gContent13.pos = pos58 + 1;
                        tmp60[pos58] = (1 : Single);
                        tmp61 = gContent13.tmp;
                        pos59 = gContent13.pos;
                        gContent13.pos = pos59 + 1;
                        x7 = gCol7.x;
                        x8 = gCol7.x;
                        tmp61[pos59] = x8;
                        tmp62 = gContent13.tmp;
                        pos60 = gContent13.pos;
                        gContent13.pos = pos60 + 1;
                        y7 = gCol7.y;
                        y8 = gCol7.y;
                        tmp62[pos60] = y8;
                        tmp63 = gContent13.tmp;
                        pos61 = gContent13.pos;
                        gContent13.pos = pos61 + 1;
                        z6 = gCol7.z;
                        z7 = gCol7.z;
                        tmp63[pos61] = z7;
                        tmp64 = gContent13.tmp;
                        pos62 = gContent13.pos;
                        gContent13.pos = pos62 + 1;
                        w6 = gCol7.w;
                        w7 = gCol7.w;
                        tmp64[pos62] = w7;
                        pos63 = gContent13.pos;
                        center6.index = (gContent13.pos >> 3) - 1;
                    }
                    gContent14 = g.content;
                    index8 = gContent14.index;
                    ipos8 = gContent14.ipos;
                    var855 = ipos8;
                    gContent14.ipos = ipos8 + 1;
                    index9 = center6.index;
                    index10 = center6.index;
                    index8[ipos8] = index10;
                    if (pe.index < 0) {
                        if (absolute) {
                            var866 = pe.x;
                        } else {
                            center8 = this.center;
                            var866 = pe.x - this.center.x;
                        }
                        if (absolute) {
                            var870 = pe.y;
                        } else {
                            center9 = this.center;
                            var870 = pe.y - this.center.y;
                        }
                        gContent15 = g.content;
                        gCol8 = g.col;
                        tmp65 = gContent15.tmp;
                        pos64 = gContent15.pos;
                        var879 = gContent15.pos + 8;
                        if (tmp65.length < var879) {
                            var884 = 0.0;
                            tmp65[var879 - 1] = var884;
                        }
                        tmp66 = gContent15.tmp;
                        pos65 = gContent15.pos;
                        gContent15.pos = pos65 + 1;
                        var896 = var866;
                        tmp66[pos65] = var896;
                        tmp67 = gContent15.tmp;
                        pos66 = gContent15.pos;
                        gContent15.pos = pos66 + 1;
                        var904 = var870;
                        tmp67[pos66] = var904;
                        tmp68 = gContent15.tmp;
                        pos67 = gContent15.pos;
                        gContent15.pos = pos67 + 1;
                        tmp68[pos67] = (1 : Single);
                        tmp69 = gContent15.tmp;
                        pos68 = gContent15.pos;
                        gContent15.pos = pos68 + 1;
                        tmp69[pos68] = (1 : Single);
                        tmp70 = gContent15.tmp;
                        pos69 = gContent15.pos;
                        gContent15.pos = pos69 + 1;
                        x9 = gCol8.x;
                        x10 = gCol8.x;
                        tmp70[pos69] = x10;
                        tmp71 = gContent15.tmp;
                        pos70 = gContent15.pos;
                        gContent15.pos = pos70 + 1;
                        y9 = gCol8.y;
                        y10 = gCol8.y;
                        tmp71[pos70] = y10;
                        tmp72 = gContent15.tmp;
                        pos71 = gContent15.pos;
                        gContent15.pos = pos71 + 1;
                        z8 = gCol8.z;
                        z9 = gCol8.z;
                        tmp72[pos71] = z9;
                        tmp73 = gContent15.tmp;
                        pos72 = gContent15.pos;
                        gContent15.pos = pos72 + 1;
                        w8 = gCol8.w;
                        w9 = gCol8.w;
                        tmp73[pos72] = w9;
                        pos73 = gContent15.pos;
                        pe.index = (gContent15.pos >> 3) - 1;
                    }
                    gContent16 = g.content;
                    index11 = gContent16.index;
                    ipos9 = gContent16.ipos;
                    var967 = ipos9;
                    gContent16.ipos = ipos9 + 1;
                    peIndex = pe.index;
                    peIndex2 = pe.index;
                    index11[ipos9] = peIndex2;
                    if (e.index < 0) {
                        if (absolute) {
                            var978 = e.x;
                        } else {
                            center10 = this.center;
                            var978 = e.x - this.center.x;
                        }
                        if (absolute) {
                            var982 = e.y;
                        } else {
                            center11 = this.center;
                            var982 = e.y - this.center.y;
                        }
                        gContent17 = g.content;
                        gCol9 = g.col;
                        tmp74 = gContent17.tmp;
                        pos74 = gContent17.pos;
                        var991 = gContent17.pos + 8;
                        if (tmp74.length < var991) {
                            var996 = 0.0;
                            tmp74[var991 - 1] = var996;
                        }
                        tmp75 = gContent17.tmp;
                        pos75 = gContent17.pos;
                        gContent17.pos = pos75 + 1;
                        var1008 = var978;
                        tmp75[pos75] = var1008;
                        tmp76 = gContent17.tmp;
                        pos76 = gContent17.pos;
                        gContent17.pos = pos76 + 1;
                        var1016 = var982;
                        tmp76[pos76] = var1016;
                        tmp77 = gContent17.tmp;
                        pos77 = gContent17.pos;
                        gContent17.pos = pos77 + 1;
                        tmp77[pos77] = (1 : Single);
                        tmp78 = gContent17.tmp;
                        pos78 = gContent17.pos;
                        gContent17.pos = pos78 + 1;
                        tmp78[pos78] = (1 : Single);
                        tmp79 = gContent17.tmp;
                        pos79 = gContent17.pos;
                        gContent17.pos = pos79 + 1;
                        x11 = gCol9.x;
                        x12 = gCol9.x;
                        tmp79[pos79] = x12;
                        tmp80 = gContent17.tmp;
                        pos80 = gContent17.pos;
                        gContent17.pos = pos80 + 1;
                        y11 = gCol9.y;
                        y12 = gCol9.y;
                        tmp80[pos80] = y12;
                        tmp81 = gContent17.tmp;
                        pos81 = gContent17.pos;
                        gContent17.pos = pos81 + 1;
                        z10 = gCol9.z;
                        z11 = gCol9.z;
                        tmp81[pos81] = z11;
                        tmp82 = gContent17.tmp;
                        pos82 = gContent17.pos;
                        gContent17.pos = pos82 + 1;
                        w10 = gCol9.w;
                        w11 = gCol9.w;
                        tmp82[pos82] = w11;
                        pos83 = gContent17.pos;
                        e.index = (gContent17.pos >> 3) - 1;
                    }
                    gContent18 = g.content;
                    index12 = gContent18.index;
                    ipos10 = gContent18.ipos;
                    var1079 = ipos10;
                    gContent18.ipos = ipos10 + 1;
                    eIndex = e.index;
                    eIndex2 = e.index;
                    index12[ipos10] = eIndex2;
                    peProj = pe.proj;
                    peProj2 = pe.proj;
                    eProj = e.proj;
                    if (pe.index < 0) {
                        if (absolute) {
                            var1093 = pe.x;
                        } else {
                            center4 = this.center;
                            var1093 = pe.x - this.center.x;
                        }
                        if (absolute) {
                            var1096 = pe.y;
                        } else {
                            center12 = this.center;
                            var1096 = pe.y - this.center.y;
                        }
                        gContent19 = g.content;
                        gCol10 = g.col;
                        tmp83 = gContent19.tmp;
                        pos84 = gContent19.pos;
                        var1105 = gContent19.pos + 8;
                        if (tmp83.length < var1105) {
                            var1110 = 0.0;
                            tmp83[var1105 - 1] = var1110;
                        }
                        tmp84 = gContent19.tmp;
                        pos85 = gContent19.pos;
                        gContent19.pos = pos85 + 1;
                        var1122 = var1093;
                        tmp84[pos85] = var1122;
                        tmp85 = gContent19.tmp;
                        pos86 = gContent19.pos;
                        gContent19.pos = pos86 + 1;
                        var1130 = var1096;
                        tmp85[pos86] = var1130;
                        tmp86 = gContent19.tmp;
                        pos87 = gContent19.pos;
                        gContent19.pos = pos87 + 1;
                        tmp86[pos87] = (1 : Single);
                        tmp87 = gContent19.tmp;
                        pos88 = gContent19.pos;
                        gContent19.pos = pos88 + 1;
                        tmp87[pos88] = (1 : Single);
                        tmp88 = gContent19.tmp;
                        pos89 = gContent19.pos;
                        gContent19.pos = pos89 + 1;
                        x13 = gCol10.x;
                        x14 = gCol10.x;
                        tmp88[pos89] = x14;
                        tmp89 = gContent19.tmp;
                        pos90 = gContent19.pos;
                        gContent19.pos = pos90 + 1;
                        y13 = gCol10.y;
                        y14 = gCol10.y;
                        tmp89[pos90] = y14;
                        tmp90 = gContent19.tmp;
                        pos91 = gContent19.pos;
                        gContent19.pos = pos91 + 1;
                        z12 = gCol10.z;
                        z13 = gCol10.z;
                        tmp90[pos91] = z13;
                        tmp91 = gContent19.tmp;
                        pos92 = gContent19.pos;
                        gContent19.pos = pos92 + 1;
                        w12 = gCol10.w;
                        w13 = gCol10.w;
                        tmp91[pos92] = w13;
                        pos93 = gContent19.pos;
                        pe.index = (gContent19.pos >> 3) - 1;
                    }
                    gContent20 = g.content;
                    index13 = gContent20.index;
                    ipos11 = gContent20.ipos;
                    var1193 = ipos11;
                    gContent20.ipos = ipos11 + 1;
                    peIndex3 = pe.index;
                    peIndex4 = pe.index;
                    index13[ipos11] = peIndex4;
                    if (peProj2.index < 0) {
                        if (absolute) {
                            var1204 = peProj2.x;
                        } else {
                            center13 = this.center;
                            var1204 = peProj2.x - this.center.x;
                        }
                        if (absolute) {
                            var1208 = peProj2.y;
                        } else {
                            center14 = this.center;
                            var1208 = peProj2.y - this.center.y;
                        }
                        gContent21 = g.content;
                        gCol11 = g.col;
                        tmp92 = gContent21.tmp;
                        pos94 = gContent21.pos;
                        var1217 = gContent21.pos + 8;
                        if (tmp92.length < var1217) {
                            var1222 = 0.0;
                            tmp92[var1217 - 1] = var1222;
                        }
                        tmp93 = gContent21.tmp;
                        pos95 = gContent21.pos;
                        gContent21.pos = pos95 + 1;
                        var1234 = var1204;
                        tmp93[pos95] = var1234;
                        tmp94 = gContent21.tmp;
                        pos96 = gContent21.pos;
                        gContent21.pos = pos96 + 1;
                        var1242 = var1208;
                        tmp94[pos96] = var1242;
                        tmp95 = gContent21.tmp;
                        pos97 = gContent21.pos;
                        gContent21.pos = pos97 + 1;
                        tmp95[pos97] = (1 : Single);
                        tmp96 = gContent21.tmp;
                        pos98 = gContent21.pos;
                        gContent21.pos = pos98 + 1;
                        tmp96[pos98] = (1 : Single);
                        tmp97 = gContent21.tmp;
                        pos99 = gContent21.pos;
                        gContent21.pos = pos99 + 1;
                        x15 = gCol11.x;
                        x16 = gCol11.x;
                        tmp97[pos99] = x16;
                        tmp98 = gContent21.tmp;
                        pos100 = gContent21.pos;
                        gContent21.pos = pos100 + 1;
                        y15 = gCol11.y;
                        y16 = gCol11.y;
                        tmp98[pos100] = y16;
                        tmp99 = gContent21.tmp;
                        pos101 = gContent21.pos;
                        gContent21.pos = pos101 + 1;
                        z14 = gCol11.z;
                        z15 = gCol11.z;
                        tmp99[pos101] = z15;
                        tmp100 = gContent21.tmp;
                        pos102 = gContent21.pos;
                        gContent21.pos = pos102 + 1;
                        w14 = gCol11.w;
                        w15 = gCol11.w;
                        tmp100[pos102] = w15;
                        pos103 = gContent21.pos;
                        peProj2.index = (gContent21.pos >> 3) - 1;
                    }
                    gContent22 = g.content;
                    index14 = gContent22.index;
                    ipos12 = gContent22.ipos;
                    var1305 = ipos12;
                    gContent22.ipos = ipos12 + 1;
                    index15 = peProj2.index;
                    index16 = peProj2.index;
                    index14[ipos12] = index16;
                    if (eProj.index < 0) {
                        if (absolute) {
                            var1316 = eProj.x;
                        } else {
                            center15 = this.center;
                            var1316 = eProj.x - this.center.x;
                        }
                        if (absolute) {
                            var1320 = eProj.y;
                        } else {
                            center16 = this.center;
                            var1320 = eProj.y - this.center.y;
                        }
                        gContent23 = g.content;
                        gCol12 = g.col;
                        tmp101 = gContent23.tmp;
                        pos104 = gContent23.pos;
                        var1329 = gContent23.pos + 8;
                        if (tmp101.length < var1329) {
                            var1334 = 0.0;
                            tmp101[var1329 - 1] = var1334;
                        }
                        tmp102 = gContent23.tmp;
                        pos105 = gContent23.pos;
                        gContent23.pos = pos105 + 1;
                        var1346 = var1316;
                        tmp102[pos105] = var1346;
                        tmp103 = gContent23.tmp;
                        pos106 = gContent23.pos;
                        gContent23.pos = pos106 + 1;
                        var1354 = var1320;
                        tmp103[pos106] = var1354;
                        tmp104 = gContent23.tmp;
                        pos107 = gContent23.pos;
                        gContent23.pos = pos107 + 1;
                        tmp104[pos107] = (1 : Single);
                        tmp105 = gContent23.tmp;
                        pos108 = gContent23.pos;
                        gContent23.pos = pos108 + 1;
                        tmp105[pos108] = (1 : Single);
                        tmp106 = gContent23.tmp;
                        pos109 = gContent23.pos;
                        gContent23.pos = pos109 + 1;
                        x17 = gCol12.x;
                        x18 = gCol12.x;
                        tmp106[pos109] = x18;
                        tmp107 = gContent23.tmp;
                        pos110 = gContent23.pos;
                        gContent23.pos = pos110 + 1;
                        y17 = gCol12.y;
                        y18 = gCol12.y;
                        tmp107[pos110] = y18;
                        tmp108 = gContent23.tmp;
                        pos111 = gContent23.pos;
                        gContent23.pos = pos111 + 1;
                        z16 = gCol12.z;
                        z17 = gCol12.z;
                        tmp108[pos111] = z17;
                        tmp109 = gContent23.tmp;
                        pos112 = gContent23.pos;
                        gContent23.pos = pos112 + 1;
                        w16 = gCol12.w;
                        w17 = gCol12.w;
                        tmp109[pos112] = w17;
                        pos113 = gContent23.pos;
                        eProj.index = (gContent23.pos >> 3) - 1;
                    }
                    gContent24 = g.content;
                    index17 = gContent24.index;
                    ipos13 = gContent24.ipos;
                    var1417 = ipos13;
                    gContent24.ipos = ipos13 + 1;
                    index18 = eProj.index;
                    index19 = eProj.index;
                    index17[ipos13] = index19;
                    eProj2 = e.proj;
                    if (pe.index < 0) {
                        if (absolute) {
                            var1429 = pe.x;
                        } else {
                            center17 = this.center;
                            var1429 = pe.x - this.center.x;
                        }
                        if (absolute) {
                            var1433 = pe.y;
                        } else {
                            center18 = this.center;
                            var1433 = pe.y - this.center.y;
                        }
                        gContent25 = g.content;
                        gCol13 = g.col;
                        tmp110 = gContent25.tmp;
                        pos114 = gContent25.pos;
                        var1442 = gContent25.pos + 8;
                        if (tmp110.length < var1442) {
                            var1447 = 0.0;
                            tmp110[var1442 - 1] = var1447;
                        }
                        tmp111 = gContent25.tmp;
                        pos115 = gContent25.pos;
                        gContent25.pos = pos115 + 1;
                        var1459 = var1429;
                        tmp111[pos115] = var1459;
                        tmp112 = gContent25.tmp;
                        pos116 = gContent25.pos;
                        gContent25.pos = pos116 + 1;
                        var1467 = var1433;
                        tmp112[pos116] = var1467;
                        tmp113 = gContent25.tmp;
                        pos117 = gContent25.pos;
                        gContent25.pos = pos117 + 1;
                        tmp113[pos117] = (1 : Single);
                        tmp114 = gContent25.tmp;
                        pos118 = gContent25.pos;
                        gContent25.pos = pos118 + 1;
                        tmp114[pos118] = (1 : Single);
                        tmp115 = gContent25.tmp;
                        pos119 = gContent25.pos;
                        gContent25.pos = pos119 + 1;
                        x19 = gCol13.x;
                        x20 = gCol13.x;
                        tmp115[pos119] = x20;
                        tmp116 = gContent25.tmp;
                        pos120 = gContent25.pos;
                        gContent25.pos = pos120 + 1;
                        y19 = gCol13.y;
                        y20 = gCol13.y;
                        tmp116[pos120] = y20;
                        tmp117 = gContent25.tmp;
                        pos121 = gContent25.pos;
                        gContent25.pos = pos121 + 1;
                        z18 = gCol13.z;
                        z19 = gCol13.z;
                        tmp117[pos121] = z19;
                        tmp118 = gContent25.tmp;
                        pos122 = gContent25.pos;
                        gContent25.pos = pos122 + 1;
                        w18 = gCol13.w;
                        w19 = gCol13.w;
                        tmp118[pos122] = w19;
                        pos123 = gContent25.pos;
                        pe.index = (gContent25.pos >> 3) - 1;
                    }
                    gContent26 = g.content;
                    index20 = gContent26.index;
                    ipos14 = gContent26.ipos;
                    var1530 = ipos14;
                    gContent26.ipos = ipos14 + 1;
                    peIndex5 = pe.index;
                    peIndex6 = pe.index;
                    index20[ipos14] = peIndex6;
                    if (eProj2.index < 0) {
                        if (absolute) {
                            var1541 = eProj2.x;
                        } else {
                            center19 = this.center;
                            var1541 = eProj2.x - this.center.x;
                        }
                        if (absolute) {
                            var1545 = eProj2.y;
                        } else {
                            center20 = this.center;
                            var1545 = eProj2.y - this.center.y;
                        }
                        gContent27 = g.content;
                        gCol14 = g.col;
                        tmp119 = gContent27.tmp;
                        pos124 = gContent27.pos;
                        var1554 = gContent27.pos + 8;
                        if (tmp119.length < var1554) {
                            var1559 = 0.0;
                            tmp119[var1554 - 1] = var1559;
                        }
                        tmp120 = gContent27.tmp;
                        pos125 = gContent27.pos;
                        gContent27.pos = pos125 + 1;
                        var1571 = var1541;
                        tmp120[pos125] = var1571;
                        tmp121 = gContent27.tmp;
                        pos126 = gContent27.pos;
                        gContent27.pos = pos126 + 1;
                        var1579 = var1545;
                        tmp121[pos126] = var1579;
                        tmp122 = gContent27.tmp;
                        pos127 = gContent27.pos;
                        gContent27.pos = pos127 + 1;
                        tmp122[pos127] = (1 : Single);
                        tmp123 = gContent27.tmp;
                        pos128 = gContent27.pos;
                        gContent27.pos = pos128 + 1;
                        tmp123[pos128] = (1 : Single);
                        tmp124 = gContent27.tmp;
                        pos129 = gContent27.pos;
                        gContent27.pos = pos129 + 1;
                        x21 = gCol14.x;
                        x22 = gCol14.x;
                        tmp124[pos129] = x22;
                        tmp125 = gContent27.tmp;
                        pos130 = gContent27.pos;
                        gContent27.pos = pos130 + 1;
                        y21 = gCol14.y;
                        y22 = gCol14.y;
                        tmp125[pos130] = y22;
                        tmp126 = gContent27.tmp;
                        pos131 = gContent27.pos;
                        gContent27.pos = pos131 + 1;
                        z20 = gCol14.z;
                        z21 = gCol14.z;
                        tmp126[pos131] = z21;
                        tmp127 = gContent27.tmp;
                        pos132 = gContent27.pos;
                        gContent27.pos = pos132 + 1;
                        w20 = gCol14.w;
                        w21 = gCol14.w;
                        tmp127[pos132] = w21;
                        pos133 = gContent27.pos;
                        eProj2.index = (gContent27.pos >> 3) - 1;
                    }
                    gContent28 = g.content;
                    index21 = gContent28.index;
                    ipos15 = gContent28.ipos;
                    var1642 = ipos15;
                    gContent28.ipos = ipos15 + 1;
                    index22 = eProj2.index;
                    index23 = eProj2.index;
                    index21[ipos15] = index23;
                    if (e.index < 0) {
                        if (absolute) {
                            var1653 = e.x;
                        } else {
                            center21 = this.center;
                            var1653 = e.x - this.center.x;
                        }
                        if (absolute) {
                            var1657 = e.y;
                        } else {
                            center22 = this.center;
                            var1657 = e.y - this.center.y;
                        }
                        gContent29 = g.content;
                        gCol15 = g.col;
                        tmp128 = gContent29.tmp;
                        pos134 = gContent29.pos;
                        var1666 = gContent29.pos + 8;
                        if (tmp128.length < var1666) {
                            var1671 = 0.0;
                            tmp128[var1666 - 1] = var1671;
                        }
                        tmp129 = gContent29.tmp;
                        pos135 = gContent29.pos;
                        gContent29.pos = pos135 + 1;
                        var1683 = var1653;
                        tmp129[pos135] = var1683;
                        tmp130 = gContent29.tmp;
                        pos136 = gContent29.pos;
                        gContent29.pos = pos136 + 1;
                        var1691 = var1657;
                        tmp130[pos136] = var1691;
                        tmp131 = gContent29.tmp;
                        pos137 = gContent29.pos;
                        gContent29.pos = pos137 + 1;
                        tmp131[pos137] = (1 : Single);
                        tmp132 = gContent29.tmp;
                        pos138 = gContent29.pos;
                        gContent29.pos = pos138 + 1;
                        tmp132[pos138] = (1 : Single);
                        tmp133 = gContent29.tmp;
                        pos139 = gContent29.pos;
                        gContent29.pos = pos139 + 1;
                        x23 = gCol15.x;
                        x24 = gCol15.x;
                        tmp133[pos139] = x24;
                        tmp134 = gContent29.tmp;
                        pos140 = gContent29.pos;
                        gContent29.pos = pos140 + 1;
                        y23 = gCol15.y;
                        y24 = gCol15.y;
                        tmp134[pos140] = y24;
                        tmp135 = gContent29.tmp;
                        pos141 = gContent29.pos;
                        gContent29.pos = pos141 + 1;
                        z22 = gCol15.z;
                        z23 = gCol15.z;
                        tmp135[pos141] = z23;
                        tmp136 = gContent29.tmp;
                        pos142 = gContent29.pos;
                        gContent29.pos = pos142 + 1;
                        w22 = gCol15.w;
                        w23 = gCol15.w;
                        tmp136[pos142] = w23;
                        pos143 = gContent29.pos;
                        e.index = (gContent29.pos >> 3) - 1;
                    }
                    gContent30 = g.content;
                    index24 = gContent30.index;
                    ipos16 = gContent30.ipos;
                    var1754 = ipos16;
                    gContent30.ipos = ipos16 + 1;
                    eIndex3 = e.index;
                    eIndex4 = e.index;
                    index24[ipos16] = eIndex4;
                } else {
                    if (pe.hasProj && !pe.begin) {
                        center23 = this.center;
                        if (center23.index < 0) {
                            if (absolute) {
                                var1768 = center23.x;
                            } else {
                                center24 = this.center;
                                var1768 = center23.x - this.center.x;
                            }
                            if (absolute) {
                                var1772 = center23.y;
                            } else {
                                center25 = this.center;
                                var1772 = center23.y - this.center.y;
                            }
                            gContent31 = g.content;
                            gCol16 = g.col;
                            tmp137 = gContent31.tmp;
                            pos144 = gContent31.pos;
                            var1781 = gContent31.pos + 8;
                            if (tmp137.length < var1781) {
                                var1786 = 0.0;
                                tmp137[var1781 - 1] = var1786;
                            }
                            tmp138 = gContent31.tmp;
                            pos145 = gContent31.pos;
                            gContent31.pos = pos145 + 1;
                            var1798 = var1768;
                            tmp138[pos145] = var1798;
                            tmp139 = gContent31.tmp;
                            pos146 = gContent31.pos;
                            gContent31.pos = pos146 + 1;
                            var1806 = var1772;
                            tmp139[pos146] = var1806;
                            tmp140 = gContent31.tmp;
                            pos147 = gContent31.pos;
                            gContent31.pos = pos147 + 1;
                            tmp140[pos147] = (1 : Single);
                            tmp141 = gContent31.tmp;
                            pos148 = gContent31.pos;
                            gContent31.pos = pos148 + 1;
                            tmp141[pos148] = (1 : Single);
                            tmp142 = gContent31.tmp;
                            pos149 = gContent31.pos;
                            gContent31.pos = pos149 + 1;
                            x25 = gCol16.x;
                            x26 = gCol16.x;
                            tmp142[pos149] = x26;
                            tmp143 = gContent31.tmp;
                            pos150 = gContent31.pos;
                            gContent31.pos = pos150 + 1;
                            y25 = gCol16.y;
                            y26 = gCol16.y;
                            tmp143[pos150] = y26;
                            tmp144 = gContent31.tmp;
                            pos151 = gContent31.pos;
                            gContent31.pos = pos151 + 1;
                            z24 = gCol16.z;
                            z25 = gCol16.z;
                            tmp144[pos151] = z25;
                            tmp145 = gContent31.tmp;
                            pos152 = gContent31.pos;
                            gContent31.pos = pos152 + 1;
                            w24 = gCol16.w;
                            w25 = gCol16.w;
                            tmp145[pos152] = w25;
                            pos153 = gContent31.pos;
                            center23.index = (gContent31.pos >> 3) - 1;
                        }
                        gContent32 = g.content;
                        index25 = gContent32.index;
                        ipos17 = gContent32.ipos;
                        var1869 = ipos17;
                        gContent32.ipos = ipos17 + 1;
                        index26 = center23.index;
                        index27 = center23.index;
                        index25[ipos17] = index27;
                        if (pe.index < 0) {
                            if (absolute) {
                                var1880 = pe.x;
                            } else {
                                center26 = this.center;
                                var1880 = pe.x - this.center.x;
                            }
                            if (absolute) {
                                var1884 = pe.y;
                            } else {
                                center27 = this.center;
                                var1884 = pe.y - this.center.y;
                            }
                            gContent33 = g.content;
                            gCol17 = g.col;
                            tmp146 = gContent33.tmp;
                            pos154 = gContent33.pos;
                            var1893 = gContent33.pos + 8;
                            if (tmp146.length < var1893) {
                                var1898 = 0.0;
                                tmp146[var1893 - 1] = var1898;
                            }
                            tmp147 = gContent33.tmp;
                            pos155 = gContent33.pos;
                            gContent33.pos = pos155 + 1;
                            var1910 = var1880;
                            tmp147[pos155] = var1910;
                            tmp148 = gContent33.tmp;
                            pos156 = gContent33.pos;
                            gContent33.pos = pos156 + 1;
                            var1918 = var1884;
                            tmp148[pos156] = var1918;
                            tmp149 = gContent33.tmp;
                            pos157 = gContent33.pos;
                            gContent33.pos = pos157 + 1;
                            tmp149[pos157] = (1 : Single);
                            tmp150 = gContent33.tmp;
                            pos158 = gContent33.pos;
                            gContent33.pos = pos158 + 1;
                            tmp150[pos158] = (1 : Single);
                            tmp151 = gContent33.tmp;
                            pos159 = gContent33.pos;
                            gContent33.pos = pos159 + 1;
                            x27 = gCol17.x;
                            x28 = gCol17.x;
                            tmp151[pos159] = x28;
                            tmp152 = gContent33.tmp;
                            pos160 = gContent33.pos;
                            gContent33.pos = pos160 + 1;
                            y27 = gCol17.y;
                            y28 = gCol17.y;
                            tmp152[pos160] = y28;
                            tmp153 = gContent33.tmp;
                            pos161 = gContent33.pos;
                            gContent33.pos = pos161 + 1;
                            z26 = gCol17.z;
                            z27 = gCol17.z;
                            tmp153[pos161] = z27;
                            tmp154 = gContent33.tmp;
                            pos162 = gContent33.pos;
                            gContent33.pos = pos162 + 1;
                            w26 = gCol17.w;
                            w27 = gCol17.w;
                            tmp154[pos162] = w27;
                            pos163 = gContent33.pos;
                            pe.index = (gContent33.pos >> 3) - 1;
                        }
                        gContent34 = g.content;
                        index28 = gContent34.index;
                        ipos18 = gContent34.ipos;
                        var1981 = ipos18;
                        gContent34.ipos = ipos18 + 1;
                        peIndex7 = pe.index;
                        peIndex8 = pe.index;
                        index28[ipos18] = peIndex8;
                        if (e.index < 0) {
                            if (absolute) {
                                var1992 = e.x;
                            } else {
                                center28 = this.center;
                                var1992 = e.x - this.center.x;
                            }
                            if (absolute) {
                                var1996 = e.y;
                            } else {
                                center29 = this.center;
                                var1996 = e.y - this.center.y;
                            }
                            gContent35 = g.content;
                            gCol18 = g.col;
                            tmp155 = gContent35.tmp;
                            pos164 = gContent35.pos;
                            var2005 = gContent35.pos + 8;
                            if (tmp155.length < var2005) {
                                var2010 = 0.0;
                                tmp155[var2005 - 1] = var2010;
                            }
                            tmp156 = gContent35.tmp;
                            pos165 = gContent35.pos;
                            gContent35.pos = pos165 + 1;
                            var2022 = var1992;
                            tmp156[pos165] = var2022;
                            tmp157 = gContent35.tmp;
                            pos166 = gContent35.pos;
                            gContent35.pos = pos166 + 1;
                            var2030 = var1996;
                            tmp157[pos166] = var2030;
                            tmp158 = gContent35.tmp;
                            pos167 = gContent35.pos;
                            gContent35.pos = pos167 + 1;
                            tmp158[pos167] = (1 : Single);
                            tmp159 = gContent35.tmp;
                            pos168 = gContent35.pos;
                            gContent35.pos = pos168 + 1;
                            tmp159[pos168] = (1 : Single);
                            tmp160 = gContent35.tmp;
                            pos169 = gContent35.pos;
                            gContent35.pos = pos169 + 1;
                            x29 = gCol18.x;
                            x30 = gCol18.x;
                            tmp160[pos169] = x30;
                            tmp161 = gContent35.tmp;
                            pos170 = gContent35.pos;
                            gContent35.pos = pos170 + 1;
                            y29 = gCol18.y;
                            y30 = gCol18.y;
                            tmp161[pos170] = y30;
                            tmp162 = gContent35.tmp;
                            pos171 = gContent35.pos;
                            gContent35.pos = pos171 + 1;
                            z28 = gCol18.z;
                            z29 = gCol18.z;
                            tmp162[pos171] = z29;
                            tmp163 = gContent35.tmp;
                            pos172 = gContent35.pos;
                            gContent35.pos = pos172 + 1;
                            w28 = gCol18.w;
                            w29 = gCol18.w;
                            tmp163[pos172] = w29;
                            pos173 = gContent35.pos;
                            e.index = (gContent35.pos >> 3) - 1;
                        }
                        gContent36 = g.content;
                        index29 = gContent36.index;
                        ipos19 = gContent36.ipos;
                        var2093 = ipos19;
                        gContent36.ipos = ipos19 + 1;
                        eIndex5 = e.index;
                        eIndex6 = e.index;
                        index29[ipos19] = eIndex6;
                        peProj3 = pe.proj;
                        if (pe.index < 0) {
                            if (absolute) {
                                var2105 = pe.x;
                            } else {
                                center30 = this.center;
                                var2105 = pe.x - this.center.x;
                            }
                            if (absolute) {
                                var2109 = pe.y;
                            } else {
                                center31 = this.center;
                                var2109 = pe.y - this.center.y;
                            }
                            gContent37 = g.content;
                            gCol19 = g.col;
                            tmp164 = gContent37.tmp;
                            pos174 = gContent37.pos;
                            var2118 = gContent37.pos + 8;
                            if (tmp164.length < var2118) {
                                var2123 = 0.0;
                                tmp164[var2118 - 1] = var2123;
                            }
                            tmp165 = gContent37.tmp;
                            pos175 = gContent37.pos;
                            gContent37.pos = pos175 + 1;
                            var2135 = var2105;
                            tmp165[pos175] = var2135;
                            tmp166 = gContent37.tmp;
                            pos176 = gContent37.pos;
                            gContent37.pos = pos176 + 1;
                            var2143 = var2109;
                            tmp166[pos176] = var2143;
                            tmp167 = gContent37.tmp;
                            pos177 = gContent37.pos;
                            gContent37.pos = pos177 + 1;
                            tmp167[pos177] = (1 : Single);
                            tmp168 = gContent37.tmp;
                            pos178 = gContent37.pos;
                            gContent37.pos = pos178 + 1;
                            tmp168[pos178] = (1 : Single);
                            tmp169 = gContent37.tmp;
                            pos179 = gContent37.pos;
                            gContent37.pos = pos179 + 1;
                            x31 = gCol19.x;
                            x32 = gCol19.x;
                            tmp169[pos179] = x32;
                            tmp170 = gContent37.tmp;
                            pos180 = gContent37.pos;
                            gContent37.pos = pos180 + 1;
                            y31 = gCol19.y;
                            y32 = gCol19.y;
                            tmp170[pos180] = y32;
                            tmp171 = gContent37.tmp;
                            pos181 = gContent37.pos;
                            gContent37.pos = pos181 + 1;
                            z30 = gCol19.z;
                            z31 = gCol19.z;
                            tmp171[pos181] = z31;
                            tmp172 = gContent37.tmp;
                            pos182 = gContent37.pos;
                            gContent37.pos = pos182 + 1;
                            w30 = gCol19.w;
                            w31 = gCol19.w;
                            tmp172[pos182] = w31;
                            pos183 = gContent37.pos;
                            pe.index = (gContent37.pos >> 3) - 1;
                        }
                        gContent38 = g.content;
                        index30 = gContent38.index;
                        ipos20 = gContent38.ipos;
                        var2206 = ipos20;
                        gContent38.ipos = ipos20 + 1;
                        peIndex9 = pe.index;
                        peIndex10 = pe.index;
                        index30[ipos20] = peIndex10;
                        if (peProj3.index < 0) {
                            if (absolute) {
                                var2217 = peProj3.x;
                            } else {
                                center32 = this.center;
                                var2217 = peProj3.x - this.center.x;
                            }
                            if (absolute) {
                                var2221 = peProj3.y;
                            } else {
                                center33 = this.center;
                                var2221 = peProj3.y - this.center.y;
                            }
                            gContent39 = g.content;
                            gCol20 = g.col;
                            tmp173 = gContent39.tmp;
                            pos184 = gContent39.pos;
                            var2230 = gContent39.pos + 8;
                            if (tmp173.length < var2230) {
                                var2235 = 0.0;
                                tmp173[var2230 - 1] = var2235;
                            }
                            tmp174 = gContent39.tmp;
                            pos185 = gContent39.pos;
                            gContent39.pos = pos185 + 1;
                            var2247 = var2217;
                            tmp174[pos185] = var2247;
                            tmp175 = gContent39.tmp;
                            pos186 = gContent39.pos;
                            gContent39.pos = pos186 + 1;
                            var2255 = var2221;
                            tmp175[pos186] = var2255;
                            tmp176 = gContent39.tmp;
                            pos187 = gContent39.pos;
                            gContent39.pos = pos187 + 1;
                            tmp176[pos187] = (1 : Single);
                            tmp177 = gContent39.tmp;
                            pos188 = gContent39.pos;
                            gContent39.pos = pos188 + 1;
                            tmp177[pos188] = (1 : Single);
                            tmp178 = gContent39.tmp;
                            pos189 = gContent39.pos;
                            gContent39.pos = pos189 + 1;
                            x33 = gCol20.x;
                            x34 = gCol20.x;
                            tmp178[pos189] = x34;
                            tmp179 = gContent39.tmp;
                            pos190 = gContent39.pos;
                            gContent39.pos = pos190 + 1;
                            y33 = gCol20.y;
                            y34 = gCol20.y;
                            tmp179[pos190] = y34;
                            tmp180 = gContent39.tmp;
                            pos191 = gContent39.pos;
                            gContent39.pos = pos191 + 1;
                            z32 = gCol20.z;
                            z33 = gCol20.z;
                            tmp180[pos191] = z33;
                            tmp181 = gContent39.tmp;
                            pos192 = gContent39.pos;
                            gContent39.pos = pos192 + 1;
                            w32 = gCol20.w;
                            w33 = gCol20.w;
                            tmp181[pos192] = w33;
                            pos193 = gContent39.pos;
                            peProj3.index = (gContent39.pos >> 3) - 1;
                        }
                        gContent40 = g.content;
                        index31 = gContent40.index;
                        ipos21 = gContent40.ipos;
                        var2318 = ipos21;
                        gContent40.ipos = ipos21 + 1;
                        index32 = peProj3.index;
                        index33 = peProj3.index;
                        index31[ipos21] = index33;
                        if (e.index < 0) {
                            if (absolute) {
                                var2329 = e.x;
                            } else {
                                center34 = this.center;
                                var2329 = e.x - this.center.x;
                            }
                            if (absolute) {
                                var2333 = e.y;
                            } else {
                                center35 = this.center;
                                var2333 = e.y - this.center.y;
                            }
                            gContent41 = g.content;
                            gCol21 = g.col;
                            tmp182 = gContent41.tmp;
                            pos194 = gContent41.pos;
                            var2342 = gContent41.pos + 8;
                            if (tmp182.length < var2342) {
                                var2347 = 0.0;
                                tmp182[var2342 - 1] = var2347;
                            }
                            tmp183 = gContent41.tmp;
                            pos195 = gContent41.pos;
                            gContent41.pos = pos195 + 1;
                            var2359 = var2329;
                            tmp183[pos195] = var2359;
                            tmp184 = gContent41.tmp;
                            pos196 = gContent41.pos;
                            gContent41.pos = pos196 + 1;
                            var2367 = var2333;
                            tmp184[pos196] = var2367;
                            tmp185 = gContent41.tmp;
                            pos197 = gContent41.pos;
                            gContent41.pos = pos197 + 1;
                            tmp185[pos197] = (1 : Single);
                            tmp186 = gContent41.tmp;
                            pos198 = gContent41.pos;
                            gContent41.pos = pos198 + 1;
                            tmp186[pos198] = (1 : Single);
                            tmp187 = gContent41.tmp;
                            pos199 = gContent41.pos;
                            gContent41.pos = pos199 + 1;
                            x35 = gCol21.x;
                            x36 = gCol21.x;
                            tmp187[pos199] = x36;
                            tmp188 = gContent41.tmp;
                            pos200 = gContent41.pos;
                            gContent41.pos = pos200 + 1;
                            y35 = gCol21.y;
                            y36 = gCol21.y;
                            tmp188[pos200] = y36;
                            tmp189 = gContent41.tmp;
                            pos201 = gContent41.pos;
                            gContent41.pos = pos201 + 1;
                            z34 = gCol21.z;
                            z35 = gCol21.z;
                            tmp189[pos201] = z35;
                            tmp190 = gContent41.tmp;
                            pos202 = gContent41.pos;
                            gContent41.pos = pos202 + 1;
                            w34 = gCol21.w;
                            w35 = gCol21.w;
                            tmp190[pos202] = w35;
                            pos203 = gContent41.pos;
                            e.index = (gContent41.pos >> 3) - 1;
                        }
                        gContent42 = g.content;
                        index34 = gContent42.index;
                        ipos22 = gContent42.ipos;
                        var2430 = ipos22;
                        gContent42.ipos = ipos22 + 1;
                        eIndex7 = e.index;
                        eIndex8 = e.index;
                        index34[ipos22] = eIndex8;
                    } else {
                        if (e.hasProj && e.begin) {
                            center36 = this.center;
                            if (center36.index < 0) {
                                if (absolute) {
                                    var2444 = center36.x;
                                } else {
                                    center37 = this.center;
                                    var2444 = center36.x - this.center.x;
                                }
                                if (absolute) {
                                    var2448 = center36.y;
                                } else {
                                    center38 = this.center;
                                    var2448 = center36.y - this.center.y;
                                }
                                gContent43 = g.content;
                                gCol22 = g.col;
                                tmp191 = gContent43.tmp;
                                pos204 = gContent43.pos;
                                var2457 = gContent43.pos + 8;
                                if (tmp191.length < var2457) {
                                    var2462 = 0.0;
                                    tmp191[var2457 - 1] = var2462;
                                }
                                tmp192 = gContent43.tmp;
                                pos205 = gContent43.pos;
                                gContent43.pos = pos205 + 1;
                                var2474 = var2444;
                                tmp192[pos205] = var2474;
                                tmp193 = gContent43.tmp;
                                pos206 = gContent43.pos;
                                gContent43.pos = pos206 + 1;
                                var2482 = var2448;
                                tmp193[pos206] = var2482;
                                tmp194 = gContent43.tmp;
                                pos207 = gContent43.pos;
                                gContent43.pos = pos207 + 1;
                                tmp194[pos207] = (1 : Single);
                                tmp195 = gContent43.tmp;
                                pos208 = gContent43.pos;
                                gContent43.pos = pos208 + 1;
                                tmp195[pos208] = (1 : Single);
                                tmp196 = gContent43.tmp;
                                pos209 = gContent43.pos;
                                gContent43.pos = pos209 + 1;
                                x37 = gCol22.x;
                                x38 = gCol22.x;
                                tmp196[pos209] = x38;
                                tmp197 = gContent43.tmp;
                                pos210 = gContent43.pos;
                                gContent43.pos = pos210 + 1;
                                y37 = gCol22.y;
                                y38 = gCol22.y;
                                tmp197[pos210] = y38;
                                tmp198 = gContent43.tmp;
                                pos211 = gContent43.pos;
                                gContent43.pos = pos211 + 1;
                                z36 = gCol22.z;
                                z37 = gCol22.z;
                                tmp198[pos211] = z37;
                                tmp199 = gContent43.tmp;
                                pos212 = gContent43.pos;
                                gContent43.pos = pos212 + 1;
                                w36 = gCol22.w;
                                w37 = gCol22.w;
                                tmp199[pos212] = w37;
                                pos213 = gContent43.pos;
                                center36.index = (gContent43.pos >> 3) - 1;
                            }
                            gContent44 = g.content;
                            index35 = gContent44.index;
                            ipos23 = gContent44.ipos;
                            var2545 = ipos23;
                            gContent44.ipos = ipos23 + 1;
                            index36 = center36.index;
                            index37 = center36.index;
                            index35[ipos23] = index37;
                            if (pe.index < 0) {
                                if (absolute) {
                                    var2556 = pe.x;
                                } else {
                                    center39 = this.center;
                                    var2556 = pe.x - this.center.x;
                                }
                                if (absolute) {
                                    var2560 = pe.y;
                                } else {
                                    center40 = this.center;
                                    var2560 = pe.y - this.center.y;
                                }
                                gContent45 = g.content;
                                gCol23 = g.col;
                                tmp200 = gContent45.tmp;
                                pos214 = gContent45.pos;
                                var2569 = gContent45.pos + 8;
                                if (tmp200.length < var2569) {
                                    var2574 = 0.0;
                                    tmp200[var2569 - 1] = var2574;
                                }
                                tmp201 = gContent45.tmp;
                                pos215 = gContent45.pos;
                                gContent45.pos = pos215 + 1;
                                var2586 = var2556;
                                tmp201[pos215] = var2586;
                                tmp202 = gContent45.tmp;
                                pos216 = gContent45.pos;
                                gContent45.pos = pos216 + 1;
                                var2594 = var2560;
                                tmp202[pos216] = var2594;
                                tmp203 = gContent45.tmp;
                                pos217 = gContent45.pos;
                                gContent45.pos = pos217 + 1;
                                tmp203[pos217] = (1 : Single);
                                tmp204 = gContent45.tmp;
                                pos218 = gContent45.pos;
                                gContent45.pos = pos218 + 1;
                                tmp204[pos218] = (1 : Single);
                                tmp205 = gContent45.tmp;
                                pos219 = gContent45.pos;
                                gContent45.pos = pos219 + 1;
                                x39 = gCol23.x;
                                x40 = gCol23.x;
                                tmp205[pos219] = x40;
                                tmp206 = gContent45.tmp;
                                pos220 = gContent45.pos;
                                gContent45.pos = pos220 + 1;
                                y39 = gCol23.y;
                                y40 = gCol23.y;
                                tmp206[pos220] = y40;
                                tmp207 = gContent45.tmp;
                                pos221 = gContent45.pos;
                                gContent45.pos = pos221 + 1;
                                z38 = gCol23.z;
                                z39 = gCol23.z;
                                tmp207[pos221] = z39;
                                tmp208 = gContent45.tmp;
                                pos222 = gContent45.pos;
                                gContent45.pos = pos222 + 1;
                                w38 = gCol23.w;
                                w39 = gCol23.w;
                                tmp208[pos222] = w39;
                                pos223 = gContent45.pos;
                                pe.index = (gContent45.pos >> 3) - 1;
                            }
                            gContent46 = g.content;
                            index38 = gContent46.index;
                            ipos24 = gContent46.ipos;
                            var2657 = ipos24;
                            gContent46.ipos = ipos24 + 1;
                            peIndex11 = pe.index;
                            peIndex12 = pe.index;
                            index38[ipos24] = peIndex12;
                            if (e.index < 0) {
                                if (absolute) {
                                    var2668 = e.x;
                                } else {
                                    center41 = this.center;
                                    var2668 = e.x - this.center.x;
                                }
                                if (absolute) {
                                    var2672 = e.y;
                                } else {
                                    center42 = this.center;
                                    var2672 = e.y - this.center.y;
                                }
                                gContent47 = g.content;
                                gCol24 = g.col;
                                tmp209 = gContent47.tmp;
                                pos224 = gContent47.pos;
                                var2681 = gContent47.pos + 8;
                                if (tmp209.length < var2681) {
                                    var2686 = 0.0;
                                    tmp209[var2681 - 1] = var2686;
                                }
                                tmp210 = gContent47.tmp;
                                pos225 = gContent47.pos;
                                gContent47.pos = pos225 + 1;
                                var2698 = var2668;
                                tmp210[pos225] = var2698;
                                tmp211 = gContent47.tmp;
                                pos226 = gContent47.pos;
                                gContent47.pos = pos226 + 1;
                                var2706 = var2672;
                                tmp211[pos226] = var2706;
                                tmp212 = gContent47.tmp;
                                pos227 = gContent47.pos;
                                gContent47.pos = pos227 + 1;
                                tmp212[pos227] = (1 : Single);
                                tmp213 = gContent47.tmp;
                                pos228 = gContent47.pos;
                                gContent47.pos = pos228 + 1;
                                tmp213[pos228] = (1 : Single);
                                tmp214 = gContent47.tmp;
                                pos229 = gContent47.pos;
                                gContent47.pos = pos229 + 1;
                                x41 = gCol24.x;
                                x42 = gCol24.x;
                                tmp214[pos229] = x42;
                                tmp215 = gContent47.tmp;
                                pos230 = gContent47.pos;
                                gContent47.pos = pos230 + 1;
                                y41 = gCol24.y;
                                y42 = gCol24.y;
                                tmp215[pos230] = y42;
                                tmp216 = gContent47.tmp;
                                pos231 = gContent47.pos;
                                gContent47.pos = pos231 + 1;
                                z40 = gCol24.z;
                                z41 = gCol24.z;
                                tmp216[pos231] = z41;
                                tmp217 = gContent47.tmp;
                                pos232 = gContent47.pos;
                                gContent47.pos = pos232 + 1;
                                w40 = gCol24.w;
                                w41 = gCol24.w;
                                tmp217[pos232] = w41;
                                pos233 = gContent47.pos;
                                e.index = (gContent47.pos >> 3) - 1;
                            }
                            gContent48 = g.content;
                            index39 = gContent48.index;
                            ipos25 = gContent48.ipos;
                            var2769 = ipos25;
                            gContent48.ipos = ipos25 + 1;
                            eIndex9 = e.index;
                            eIndex10 = e.index;
                            index39[ipos25] = eIndex10;
                            eProj3 = e.proj;
                            if (pe.index < 0) {
                                if (absolute) {
                                    var2781 = pe.x;
                                } else {
                                    center43 = this.center;
                                    var2781 = pe.x - this.center.x;
                                }
                                if (absolute) {
                                    var2785 = pe.y;
                                } else {
                                    center44 = this.center;
                                    var2785 = pe.y - this.center.y;
                                }
                                gContent49 = g.content;
                                gCol25 = g.col;
                                tmp218 = gContent49.tmp;
                                pos234 = gContent49.pos;
                                var2794 = gContent49.pos + 8;
                                if (tmp218.length < var2794) {
                                    var2799 = 0.0;
                                    tmp218[var2794 - 1] = var2799;
                                }
                                tmp219 = gContent49.tmp;
                                pos235 = gContent49.pos;
                                gContent49.pos = pos235 + 1;
                                var2811 = var2781;
                                tmp219[pos235] = var2811;
                                tmp220 = gContent49.tmp;
                                pos236 = gContent49.pos;
                                gContent49.pos = pos236 + 1;
                                var2819 = var2785;
                                tmp220[pos236] = var2819;
                                tmp221 = gContent49.tmp;
                                pos237 = gContent49.pos;
                                gContent49.pos = pos237 + 1;
                                tmp221[pos237] = (1 : Single);
                                tmp222 = gContent49.tmp;
                                pos238 = gContent49.pos;
                                gContent49.pos = pos238 + 1;
                                tmp222[pos238] = (1 : Single);
                                tmp223 = gContent49.tmp;
                                pos239 = gContent49.pos;
                                gContent49.pos = pos239 + 1;
                                x43 = gCol25.x;
                                x44 = gCol25.x;
                                tmp223[pos239] = x44;
                                tmp224 = gContent49.tmp;
                                pos240 = gContent49.pos;
                                gContent49.pos = pos240 + 1;
                                y43 = gCol25.y;
                                y44 = gCol25.y;
                                tmp224[pos240] = y44;
                                tmp225 = gContent49.tmp;
                                pos241 = gContent49.pos;
                                gContent49.pos = pos241 + 1;
                                z42 = gCol25.z;
                                z43 = gCol25.z;
                                tmp225[pos241] = z43;
                                tmp226 = gContent49.tmp;
                                pos242 = gContent49.pos;
                                gContent49.pos = pos242 + 1;
                                w42 = gCol25.w;
                                w43 = gCol25.w;
                                tmp226[pos242] = w43;
                                pos243 = gContent49.pos;
                                pe.index = (gContent49.pos >> 3) - 1;
                            }
                            gContent50 = g.content;
                            index40 = gContent50.index;
                            ipos26 = gContent50.ipos;
                            var2882 = ipos26;
                            gContent50.ipos = ipos26 + 1;
                            peIndex13 = pe.index;
                            peIndex14 = pe.index;
                            index40[ipos26] = peIndex14;
                            if (eProj3.index < 0) {
                                if (absolute) {
                                    var2893 = eProj3.x;
                                } else {
                                    center45 = this.center;
                                    var2893 = eProj3.x - this.center.x;
                                }
                                if (absolute) {
                                    var2897 = eProj3.y;
                                } else {
                                    center46 = this.center;
                                    var2897 = eProj3.y - this.center.y;
                                }
                                gContent51 = g.content;
                                gCol26 = g.col;
                                tmp227 = gContent51.tmp;
                                pos244 = gContent51.pos;
                                var2906 = gContent51.pos + 8;
                                if (tmp227.length < var2906) {
                                    var2911 = 0.0;
                                    tmp227[var2906 - 1] = var2911;
                                }
                                tmp228 = gContent51.tmp;
                                pos245 = gContent51.pos;
                                gContent51.pos = pos245 + 1;
                                var2923 = var2893;
                                tmp228[pos245] = var2923;
                                tmp229 = gContent51.tmp;
                                pos246 = gContent51.pos;
                                gContent51.pos = pos246 + 1;
                                var2931 = var2897;
                                tmp229[pos246] = var2931;
                                tmp230 = gContent51.tmp;
                                pos247 = gContent51.pos;
                                gContent51.pos = pos247 + 1;
                                tmp230[pos247] = (1 : Single);
                                tmp231 = gContent51.tmp;
                                pos248 = gContent51.pos;
                                gContent51.pos = pos248 + 1;
                                tmp231[pos248] = (1 : Single);
                                tmp232 = gContent51.tmp;
                                pos249 = gContent51.pos;
                                gContent51.pos = pos249 + 1;
                                x45 = gCol26.x;
                                x46 = gCol26.x;
                                tmp232[pos249] = x46;
                                tmp233 = gContent51.tmp;
                                pos250 = gContent51.pos;
                                gContent51.pos = pos250 + 1;
                                y45 = gCol26.y;
                                y46 = gCol26.y;
                                tmp233[pos250] = y46;
                                tmp234 = gContent51.tmp;
                                pos251 = gContent51.pos;
                                gContent51.pos = pos251 + 1;
                                z44 = gCol26.z;
                                z45 = gCol26.z;
                                tmp234[pos251] = z45;
                                tmp235 = gContent51.tmp;
                                pos252 = gContent51.pos;
                                gContent51.pos = pos252 + 1;
                                w44 = gCol26.w;
                                w45 = gCol26.w;
                                tmp235[pos252] = w45;
                                pos253 = gContent51.pos;
                                eProj3.index = (gContent51.pos >> 3) - 1;
                            }
                            gContent52 = g.content;
                            index41 = gContent52.index;
                            ipos27 = gContent52.ipos;
                            var2994 = ipos27;
                            gContent52.ipos = ipos27 + 1;
                            index42 = eProj3.index;
                            index43 = eProj3.index;
                            index41[ipos27] = index43;
                            if (e.index < 0) {
                                if (absolute) {
                                    var3005 = e.x;
                                } else {
                                    center47 = this.center;
                                    var3005 = e.x - this.center.x;
                                }
                                if (absolute) {
                                    var3009 = e.y;
                                } else {
                                    center48 = this.center;
                                    var3009 = e.y - this.center.y;
                                }
                                gContent53 = g.content;
                                gCol27 = g.col;
                                tmp236 = gContent53.tmp;
                                pos254 = gContent53.pos;
                                var3018 = gContent53.pos + 8;
                                if (tmp236.length < var3018) {
                                    var3023 = 0.0;
                                    tmp236[var3018 - 1] = var3023;
                                }
                                tmp237 = gContent53.tmp;
                                pos255 = gContent53.pos;
                                gContent53.pos = pos255 + 1;
                                var3035 = var3005;
                                tmp237[pos255] = var3035;
                                tmp238 = gContent53.tmp;
                                pos256 = gContent53.pos;
                                gContent53.pos = pos256 + 1;
                                var3043 = var3009;
                                tmp238[pos256] = var3043;
                                tmp239 = gContent53.tmp;
                                pos257 = gContent53.pos;
                                gContent53.pos = pos257 + 1;
                                tmp239[pos257] = (1 : Single);
                                tmp240 = gContent53.tmp;
                                pos258 = gContent53.pos;
                                gContent53.pos = pos258 + 1;
                                tmp240[pos258] = (1 : Single);
                                tmp241 = gContent53.tmp;
                                pos259 = gContent53.pos;
                                gContent53.pos = pos259 + 1;
                                x47 = gCol27.x;
                                x48 = gCol27.x;
                                tmp241[pos259] = x48;
                                tmp242 = gContent53.tmp;
                                pos260 = gContent53.pos;
                                gContent53.pos = pos260 + 1;
                                y47 = gCol27.y;
                                y48 = gCol27.y;
                                tmp242[pos260] = y48;
                                tmp243 = gContent53.tmp;
                                pos261 = gContent53.pos;
                                gContent53.pos = pos261 + 1;
                                z46 = gCol27.z;
                                z47 = gCol27.z;
                                tmp243[pos261] = z47;
                                tmp244 = gContent53.tmp;
                                pos262 = gContent53.pos;
                                gContent53.pos = pos262 + 1;
                                w46 = gCol27.w;
                                w47 = gCol27.w;
                                tmp244[pos262] = w47;
                                pos263 = gContent53.pos;
                                e.index = (gContent53.pos >> 3) - 1;
                            }
                            gContent54 = g.content;
                            index44 = gContent54.index;
                            ipos28 = gContent54.ipos;
                            var3106 = ipos28;
                            gContent54.ipos = ipos28 + 1;
                            eIndex11 = e.index;
                            eIndex12 = e.index;
                            index44[ipos28] = eIndex12;
                        } else {
                            center49 = this.center;
                            if (center49.index < 0) {
                                if (absolute) {
                                    var3118 = center49.x;
                                } else {
                                    center50 = this.center;
                                    var3118 = center49.x - this.center.x;
                                }
                                if (absolute) {
                                    var3122 = center49.y;
                                } else {
                                    center51 = this.center;
                                    var3122 = center49.y - this.center.y;
                                }
                                gContent55 = g.content;
                                gCol28 = g.col;
                                tmp245 = gContent55.tmp;
                                pos264 = gContent55.pos;
                                var3131 = gContent55.pos + 8;
                                if (tmp245.length < var3131) {
                                    var3136 = 0.0;
                                    tmp245[var3131 - 1] = var3136;
                                }
                                tmp246 = gContent55.tmp;
                                pos265 = gContent55.pos;
                                gContent55.pos = pos265 + 1;
                                var3148 = var3118;
                                tmp246[pos265] = var3148;
                                tmp247 = gContent55.tmp;
                                pos266 = gContent55.pos;
                                gContent55.pos = pos266 + 1;
                                var3156 = var3122;
                                tmp247[pos266] = var3156;
                                tmp248 = gContent55.tmp;
                                pos267 = gContent55.pos;
                                gContent55.pos = pos267 + 1;
                                tmp248[pos267] = (1 : Single);
                                tmp249 = gContent55.tmp;
                                pos268 = gContent55.pos;
                                gContent55.pos = pos268 + 1;
                                tmp249[pos268] = (1 : Single);
                                tmp250 = gContent55.tmp;
                                pos269 = gContent55.pos;
                                gContent55.pos = pos269 + 1;
                                x49 = gCol28.x;
                                x50 = gCol28.x;
                                tmp250[pos269] = x50;
                                tmp251 = gContent55.tmp;
                                pos270 = gContent55.pos;
                                gContent55.pos = pos270 + 1;
                                y49 = gCol28.y;
                                y50 = gCol28.y;
                                tmp251[pos270] = y50;
                                tmp252 = gContent55.tmp;
                                pos271 = gContent55.pos;
                                gContent55.pos = pos271 + 1;
                                z48 = gCol28.z;
                                z49 = gCol28.z;
                                tmp252[pos271] = z49;
                                tmp253 = gContent55.tmp;
                                pos272 = gContent55.pos;
                                gContent55.pos = pos272 + 1;
                                w48 = gCol28.w;
                                w49 = gCol28.w;
                                tmp253[pos272] = w49;
                                pos273 = gContent55.pos;
                                center49.index = (gContent55.pos >> 3) - 1;
                            }
                            gContent56 = g.content;
                            index45 = gContent56.index;
                            ipos29 = gContent56.ipos;
                            var3219 = ipos29;
                            gContent56.ipos = ipos29 + 1;
                            index46 = center49.index;
                            index47 = center49.index;
                            index45[ipos29] = index47;
                            if (pe.index < 0) {
                                if (absolute) {
                                    var3230 = pe.x;
                                } else {
                                    center52 = this.center;
                                    var3230 = pe.x - this.center.x;
                                }
                                if (absolute) {
                                    var3234 = pe.y;
                                } else {
                                    center53 = this.center;
                                    var3234 = pe.y - this.center.y;
                                }
                                gContent57 = g.content;
                                gCol29 = g.col;
                                tmp254 = gContent57.tmp;
                                pos274 = gContent57.pos;
                                var3243 = gContent57.pos + 8;
                                if (tmp254.length < var3243) {
                                    var3248 = 0.0;
                                    tmp254[var3243 - 1] = var3248;
                                }
                                tmp255 = gContent57.tmp;
                                pos275 = gContent57.pos;
                                gContent57.pos = pos275 + 1;
                                var3260 = var3230;
                                tmp255[pos275] = var3260;
                                tmp256 = gContent57.tmp;
                                pos276 = gContent57.pos;
                                gContent57.pos = pos276 + 1;
                                var3268 = var3234;
                                tmp256[pos276] = var3268;
                                tmp257 = gContent57.tmp;
                                pos277 = gContent57.pos;
                                gContent57.pos = pos277 + 1;
                                tmp257[pos277] = (1 : Single);
                                tmp258 = gContent57.tmp;
                                pos278 = gContent57.pos;
                                gContent57.pos = pos278 + 1;
                                tmp258[pos278] = (1 : Single);
                                tmp259 = gContent57.tmp;
                                pos279 = gContent57.pos;
                                gContent57.pos = pos279 + 1;
                                x51 = gCol29.x;
                                x52 = gCol29.x;
                                tmp259[pos279] = x52;
                                tmp260 = gContent57.tmp;
                                pos280 = gContent57.pos;
                                gContent57.pos = pos280 + 1;
                                y51 = gCol29.y;
                                y52 = gCol29.y;
                                tmp260[pos280] = y52;
                                tmp261 = gContent57.tmp;
                                pos281 = gContent57.pos;
                                gContent57.pos = pos281 + 1;
                                z50 = gCol29.z;
                                z51 = gCol29.z;
                                tmp261[pos281] = z51;
                                tmp262 = gContent57.tmp;
                                pos282 = gContent57.pos;
                                gContent57.pos = pos282 + 1;
                                w50 = gCol29.w;
                                w51 = gCol29.w;
                                tmp262[pos282] = w51;
                                pos283 = gContent57.pos;
                                pe.index = (gContent57.pos >> 3) - 1;
                            }
                            gContent58 = g.content;
                            index48 = gContent58.index;
                            ipos30 = gContent58.ipos;
                            var3331 = ipos30;
                            gContent58.ipos = ipos30 + 1;
                            peIndex15 = pe.index;
                            peIndex16 = pe.index;
                            index48[ipos30] = peIndex16;
                            if (e.index < 0) {
                                if (absolute) {
                                    var3342 = e.x;
                                } else {
                                    center54 = this.center;
                                    var3342 = e.x - this.center.x;
                                }
                                if (absolute) {
                                    var3346 = e.y;
                                } else {
                                    center55 = this.center;
                                    var3346 = e.y - this.center.y;
                                }
                                gContent59 = g.content;
                                gCol30 = g.col;
                                tmp263 = gContent59.tmp;
                                pos284 = gContent59.pos;
                                var3355 = gContent59.pos + 8;
                                if (tmp263.length < var3355) {
                                    var3360 = 0.0;
                                    tmp263[var3355 - 1] = var3360;
                                }
                                tmp264 = gContent59.tmp;
                                pos285 = gContent59.pos;
                                gContent59.pos = pos285 + 1;
                                var3372 = var3342;
                                tmp264[pos285] = var3372;
                                tmp265 = gContent59.tmp;
                                pos286 = gContent59.pos;
                                gContent59.pos = pos286 + 1;
                                var3380 = var3346;
                                tmp265[pos286] = var3380;
                                tmp266 = gContent59.tmp;
                                pos287 = gContent59.pos;
                                gContent59.pos = pos287 + 1;
                                tmp266[pos287] = (1 : Single);
                                tmp267 = gContent59.tmp;
                                pos288 = gContent59.pos;
                                gContent59.pos = pos288 + 1;
                                tmp267[pos288] = (1 : Single);
                                tmp268 = gContent59.tmp;
                                pos289 = gContent59.pos;
                                gContent59.pos = pos289 + 1;
                                x53 = gCol30.x;
                                x54 = gCol30.x;
                                tmp268[pos289] = x54;
                                tmp269 = gContent59.tmp;
                                pos290 = gContent59.pos;
                                gContent59.pos = pos290 + 1;
                                y53 = gCol30.y;
                                y54 = gCol30.y;
                                tmp269[pos290] = y54;
                                tmp270 = gContent59.tmp;
                                pos291 = gContent59.pos;
                                gContent59.pos = pos291 + 1;
                                z52 = gCol30.z;
                                z53 = gCol30.z;
                                tmp270[pos291] = z53;
                                tmp271 = gContent59.tmp;
                                pos292 = gContent59.pos;
                                gContent59.pos = pos292 + 1;
                                w52 = gCol30.w;
                                w53 = gCol30.w;
                                tmp271[pos292] = w53;
                                pos293 = gContent59.pos;
                                e.index = (gContent59.pos >> 3) - 1;
                            }
                            gContent60 = g.content;
                            index49 = gContent60.index;
                            ipos31 = gContent60.ipos;
                            var3443 = ipos31;
                            gContent60.ipos = ipos31 + 1;
                            eIndex13 = e.index;
                            eIndex14 = e.index;
                            index49[ipos31] = eIndex14;
                        }
                    }
                }
            }
            pe = e;
            e = e.next;
        }
    }

    public function drawPie(g: LightGraphics, from: Edge, to: Edge, absolute: Bool): Bool {
        var a: Float;
        var tmpPoint23: IPoint;
        var center2: IPoint;
        var centerX: Float;
        var var22: Float;
        var range2: Float;
        var var54: Float;
        var center4: IPoint;
        var centerY: Float;
        var var57: Float;
        var range3: Float;
        var var59: Float;
        var tmpPoint24: IPoint;
        var center5: IPoint;
        var tmpPoint4: IPoint;
        var tmpPoint22: IPoint;
        var var64: Float;
        var center3: IPoint;
        var var67: Float;
        var center6: IPoint;
        var gContent: LightGraphicsContent;
        var gCol: h3d.Vector;
        var tmp2: Array<Single>;
        var pos2: Int;
        var var73: Int;
        var var32: Single;
        var tmp3: Array<Single>;
        var pos3: Int;
        var var87: Single;
        var tmp4: Array<Single>;
        var pos4: Int;
        var var95: Single;
        var tmp5: Array<Single>;
        var pos5: Int;
        var tmp6: Array<Single>;
        var pos6: Int;
        var tmp7: Array<Single>;
        var pos7: Int;
        var x2: Float;
        var x3: Single;
        var tmp8: Array<Single>;
        var pos8: Int;
        var y2: Float;
        var y3: Single;
        var tmp9: Array<Single>;
        var pos9: Int;
        var z2: Float;
        var z3: Single;
        var tmp10: Array<Single>;
        var pos10: Int;
        var w2: Float;
        var w3: Single;
        var pos11: Int;
        var gContent2: LightGraphicsContent;
        var index2: Array<hl.UI16>;
        var ipos2: Int;
        var var157: Int;
        var index4: Int;
        var index3: hl.UI16;
        var var167: Float;
        var center7: IPoint;
        var var171: Float;
        var center8: IPoint;
        var gContent3: LightGraphicsContent;
        var gCol2: h3d.Vector;
        var tmp11: Array<Single>;
        var pos12: Int;
        var var180: Int;
        var var185: Single;
        var tmp12: Array<Single>;
        var pos13: Int;
        var var197: Single;
        var tmp13: Array<Single>;
        var pos14: Int;
        var var205: Single;
        var tmp14: Array<Single>;
        var pos15: Int;
        var tmp15: Array<Single>;
        var pos16: Int;
        var tmp16: Array<Single>;
        var pos17: Int;
        var x4: Float;
        var x5: Single;
        var tmp17: Array<Single>;
        var pos18: Int;
        var y4: Float;
        var y5: Single;
        var tmp18: Array<Single>;
        var pos19: Int;
        var z4: Float;
        var z5: Single;
        var tmp19: Array<Single>;
        var pos20: Int;
        var w4: Float;
        var w5: Single;
        var pos21: Int;
        var gContent4: LightGraphicsContent;
        var index5: Array<hl.UI16>;
        var ipos3: Int;
        var var268: Int;
        var index6: Int;
        var index7: hl.UI16;
        var var279: Float;
        var center9: IPoint;
        var var283: Float;
        var center10: IPoint;
        var gContent5: LightGraphicsContent;
        var gCol3: h3d.Vector;
        var tmp20: Array<Single>;
        var pos22: Int;
        var var292: Int;
        var var297: Single;
        var tmp21: Array<Single>;
        var pos23: Int;
        var var309: Single;
        var tmp22: Array<Single>;
        var pos24: Int;
        var var317: Single;
        var tmp23: Array<Single>;
        var pos25: Int;
        var tmp24: Array<Single>;
        var pos26: Int;
        var tmp25: Array<Single>;
        var pos27: Int;
        var x6: Float;
        var x7: Single;
        var tmp26: Array<Single>;
        var pos28: Int;
        var y6: Float;
        var y7: Single;
        var tmp27: Array<Single>;
        var pos29: Int;
        var z6: Float;
        var z7: Single;
        var tmp28: Array<Single>;
        var pos30: Int;
        var w6: Float;
        var w7: Single;
        var pos31: Int;
        var gContent6: LightGraphicsContent;
        var index8: Array<hl.UI16>;
        var ipos4: Int;
        var var380: Int;
        var index9: Int;
        var index10: hl.UI16;
        var fromProj: Proj;
        var tmpPoint25: IPoint;
        var var394: Float;
        var center11: IPoint;
        var var398: Float;
        var center12: IPoint;
        var gContent7: LightGraphicsContent;
        var gCol4: h3d.Vector;
        var tmp29: Array<Single>;
        var pos32: Int;
        var var407: Int;
        var var412: Single;
        var tmp30: Array<Single>;
        var pos33: Int;
        var var424: Single;
        var tmp31: Array<Single>;
        var pos34: Int;
        var var432: Single;
        var tmp32: Array<Single>;
        var pos35: Int;
        var tmp33: Array<Single>;
        var pos36: Int;
        var tmp34: Array<Single>;
        var pos37: Int;
        var x8: Float;
        var x9: Single;
        var tmp35: Array<Single>;
        var pos38: Int;
        var y8: Float;
        var y9: Single;
        var tmp36: Array<Single>;
        var pos39: Int;
        var z8: Float;
        var z9: Single;
        var tmp37: Array<Single>;
        var pos40: Int;
        var w8: Float;
        var w9: Single;
        var pos41: Int;
        var gContent8: LightGraphicsContent;
        var index11: Array<hl.UI16>;
        var ipos5: Int;
        var var495: Int;
        var fromIndex: Int;
        var fromIndex2: hl.UI16;
        var var506: Float;
        var center13: IPoint;
        var var510: Float;
        var center14: IPoint;
        var gContent9: LightGraphicsContent;
        var gCol5: h3d.Vector;
        var tmp38: Array<Single>;
        var pos42: Int;
        var var519: Int;
        var var524: Single;
        var tmp39: Array<Single>;
        var pos43: Int;
        var var536: Single;
        var tmp40: Array<Single>;
        var pos44: Int;
        var var544: Single;
        var tmp41: Array<Single>;
        var pos45: Int;
        var tmp42: Array<Single>;
        var pos46: Int;
        var tmp43: Array<Single>;
        var pos47: Int;
        var x10: Float;
        var x11: Single;
        var tmp44: Array<Single>;
        var pos48: Int;
        var y10: Float;
        var y11: Single;
        var tmp45: Array<Single>;
        var pos49: Int;
        var z10: Float;
        var z11: Single;
        var tmp46: Array<Single>;
        var pos50: Int;
        var w10: Float;
        var w11: Single;
        var pos51: Int;
        var gContent10: LightGraphicsContent;
        var index12: Array<hl.UI16>;
        var ipos6: Int;
        var var607: Int;
        var index13: Int;
        var index14: hl.UI16;
        var var618: Float;
        var center15: IPoint;
        var var622: Float;
        var center16: IPoint;
        var gContent11: LightGraphicsContent;
        var gCol6: h3d.Vector;
        var tmp47: Array<Single>;
        var pos52: Int;
        var var631: Int;
        var var636: Single;
        var tmp48: Array<Single>;
        var pos53: Int;
        var var648: Single;
        var tmp49: Array<Single>;
        var pos54: Int;
        var var656: Single;
        var tmp50: Array<Single>;
        var pos55: Int;
        var tmp51: Array<Single>;
        var pos56: Int;
        var tmp52: Array<Single>;
        var pos57: Int;
        var x12: Float;
        var x13: Single;
        var tmp53: Array<Single>;
        var pos58: Int;
        var y12: Float;
        var y13: Single;
        var tmp54: Array<Single>;
        var pos59: Int;
        var z12: Float;
        var z13: Single;
        var tmp55: Array<Single>;
        var pos60: Int;
        var w12: Float;
        var w13: Single;
        var pos61: Int;
        var gContent12: LightGraphicsContent;
        var index15: Array<hl.UI16>;
        var ipos7: Int;
        var var719: Int;
        var index16: Int;
        var index17: hl.UI16;
        var tmpPoint5: IPoint;
        var tmpPoint26: IPoint;
        var tmpPoint27: IPoint;
        var tmpPoint6: IPoint;
        var tmpPoint28: IPoint;
        var var740: Float;
        var var744: Float;
        var var758: Single;
        var var852: Float;
        var var856: Float;
        var var870: Single;
        var var964: Float;
        var var968: Float;
        var var982: Single;
        var var1079: Float;
        var var1083: Float;
        var gContent19: LightGraphicsContent;
        var gCol10: h3d.Vector;
        var tmp83: Array<Single>;
        var var1092: Int;
        var var1097: Single;
        var tmp84: Array<Single>;
        var pos86: Int;
        var tmp85: Array<Single>;
        var pos87: Int;
        var tmp86: Array<Single>;
        var pos88: Int;
        var tmp87: Array<Single>;
        var pos89: Int;
        var tmp88: Array<Single>;
        var pos90: Int;
        var tmp89: Array<Single>;
        var pos91: Int;
        var tmp90: Array<Single>;
        var pos92: Int;
        var tmp91: Array<Single>;
        var pos93: Int;
        var var1191: Float;
        var var1195: Float;
        var gContent21: LightGraphicsContent;
        var gCol11: h3d.Vector;
        var tmp92: Array<Single>;
        var var1204: Int;
        var var1209: Single;
        var tmp93: Array<Single>;
        var pos94: Int;
        var tmp94: Array<Single>;
        var pos95: Int;
        var tmp95: Array<Single>;
        var pos96: Int;
        var tmp96: Array<Single>;
        var pos97: Int;
        var tmp97: Array<Single>;
        var pos98: Int;
        var tmp98: Array<Single>;
        var pos99: Int;
        var tmp99: Array<Single>;
        var pos100: Int;
        var tmp100: Array<Single>;
        var pos101: Int;
        var var1303: Float;
        var var1307: Float;
        var gContent23: LightGraphicsContent;
        var gCol12: h3d.Vector;
        var tmp101: Array<Single>;
        var var1316: Int;
        var var1321: Single;
        var tmp102: Array<Single>;
        var pos102: Int;
        var tmp103: Array<Single>;
        var pos103: Int;
        var tmp104: Array<Single>;
        var pos104: Int;
        var tmp105: Array<Single>;
        var pos105: Int;
        var tmp106: Array<Single>;
        var pos106: Int;
        var tmp107: Array<Single>;
        var pos107: Int;
        var tmp108: Array<Single>;
        var pos108: Int;
        var tmp109: Array<Single>;
        var pos109: Int;
        var startAngle: Float = from.angle;
        var endAngle: Float = to.angle;
        if (endAngle < startAngle) {
            startAngle -= Math.PI * 2.0;
        }
        var angleLen: Float = endAngle - startAngle;
        var var12: Int = Math.ceil(this.range * angleLen / 24.0);
        var npoints: Int = (var12 > 2 ? var12 : 2);
        if (npoints <= 2) {
            return false;
        }
        var angle: Float = angleLen / (npoints - 1);
        var tmpPoint3: IPoint = this.tmpPoint;
        tmpPoint3.x = from.x;
        tmpPoint3.y = from.y;
        this.tmpPoint.index = from.index;
        var var49: Int = npoints - 1;
        for (i in 1...var49) {
            a = i * angle + startAngle;
            tmpPoint23 = this.tmpPoint2;
            center2 = this.center;
            centerX = this.center.x;
            var22 = Math.cos(a);
            range2 = this.range;
            var54 = centerX + var22 * this.range;
            center4 = this.center;
            centerY = this.center.y;
            var57 = Math.sin(a);
            range3 = this.range;
            var59 = centerY + var57 * this.range;
            tmpPoint23.x = var54;
            tmpPoint23.y = var59;
            tmpPoint24 = this.tmpPoint2;
            this.tmpPoint2.index = -1;
            center5 = this.center;
            tmpPoint4 = this.tmpPoint;
            tmpPoint22 = this.tmpPoint2;
            if (center5.index < 0) {
                if (absolute) {
                    var64 = center5.x;
                } else {
                    center3 = this.center;
                    var64 = center5.x - this.center.x;
                }
                if (absolute) {
                    var67 = center5.y;
                } else {
                    center6 = this.center;
                    var67 = center5.y - this.center.y;
                }
                gContent = g.content;
                gCol = g.col;
                tmp2 = gContent.tmp;
                pos2 = gContent.pos;
                var73 = gContent.pos + 8;
                if (tmp2.length < var73) {
                    var32 = 0.0;
                    tmp2[var73 - 1] = var32;
                }
                tmp3 = gContent.tmp;
                pos3 = gContent.pos;
                gContent.pos = pos3 + 1;
                var87 = var64;
                tmp3[pos3] = var87;
                tmp4 = gContent.tmp;
                pos4 = gContent.pos;
                gContent.pos = pos4 + 1;
                var95 = var67;
                tmp4[pos4] = var95;
                tmp5 = gContent.tmp;
                pos5 = gContent.pos;
                gContent.pos = pos5 + 1;
                tmp5[pos5] = (1 : Single);
                tmp6 = gContent.tmp;
                pos6 = gContent.pos;
                gContent.pos = pos6 + 1;
                tmp6[pos6] = (1 : Single);
                tmp7 = gContent.tmp;
                pos7 = gContent.pos;
                gContent.pos = pos7 + 1;
                x2 = gCol.x;
                x3 = gCol.x;
                tmp7[pos7] = x3;
                tmp8 = gContent.tmp;
                pos8 = gContent.pos;
                gContent.pos = pos8 + 1;
                y2 = gCol.y;
                y3 = gCol.y;
                tmp8[pos8] = y3;
                tmp9 = gContent.tmp;
                pos9 = gContent.pos;
                gContent.pos = pos9 + 1;
                z2 = gCol.z;
                z3 = gCol.z;
                tmp9[pos9] = z3;
                tmp10 = gContent.tmp;
                pos10 = gContent.pos;
                gContent.pos = pos10 + 1;
                w2 = gCol.w;
                w3 = gCol.w;
                tmp10[pos10] = w3;
                pos11 = gContent.pos;
                center5.index = (gContent.pos >> 3) - 1;
            }
            gContent2 = g.content;
            index2 = gContent2.index;
            ipos2 = gContent2.ipos;
            var157 = ipos2;
            gContent2.ipos = ipos2 + 1;
            index4 = center5.index;
            index3 = center5.index;
            index2[ipos2] = index3;
            if (tmpPoint4.index < 0) {
                if (absolute) {
                    var167 = tmpPoint4.x;
                } else {
                    center7 = this.center;
                    var167 = tmpPoint4.x - this.center.x;
                }
                if (absolute) {
                    var171 = tmpPoint4.y;
                } else {
                    center8 = this.center;
                    var171 = tmpPoint4.y - this.center.y;
                }
                gContent3 = g.content;
                gCol2 = g.col;
                tmp11 = gContent3.tmp;
                pos12 = gContent3.pos;
                var180 = gContent3.pos + 8;
                if (tmp11.length < var180) {
                    var185 = 0.0;
                    tmp11[var180 - 1] = var185;
                }
                tmp12 = gContent3.tmp;
                pos13 = gContent3.pos;
                gContent3.pos = pos13 + 1;
                var197 = var167;
                tmp12[pos13] = var197;
                tmp13 = gContent3.tmp;
                pos14 = gContent3.pos;
                gContent3.pos = pos14 + 1;
                var205 = var171;
                tmp13[pos14] = var205;
                tmp14 = gContent3.tmp;
                pos15 = gContent3.pos;
                gContent3.pos = pos15 + 1;
                tmp14[pos15] = (1 : Single);
                tmp15 = gContent3.tmp;
                pos16 = gContent3.pos;
                gContent3.pos = pos16 + 1;
                tmp15[pos16] = (1 : Single);
                tmp16 = gContent3.tmp;
                pos17 = gContent3.pos;
                gContent3.pos = pos17 + 1;
                x4 = gCol2.x;
                x5 = gCol2.x;
                tmp16[pos17] = x5;
                tmp17 = gContent3.tmp;
                pos18 = gContent3.pos;
                gContent3.pos = pos18 + 1;
                y4 = gCol2.y;
                y5 = gCol2.y;
                tmp17[pos18] = y5;
                tmp18 = gContent3.tmp;
                pos19 = gContent3.pos;
                gContent3.pos = pos19 + 1;
                z4 = gCol2.z;
                z5 = gCol2.z;
                tmp18[pos19] = z5;
                tmp19 = gContent3.tmp;
                pos20 = gContent3.pos;
                gContent3.pos = pos20 + 1;
                w4 = gCol2.w;
                w5 = gCol2.w;
                tmp19[pos20] = w5;
                pos21 = gContent3.pos;
                tmpPoint4.index = (gContent3.pos >> 3) - 1;
            }
            gContent4 = g.content;
            index5 = gContent4.index;
            ipos3 = gContent4.ipos;
            var268 = ipos3;
            gContent4.ipos = ipos3 + 1;
            index6 = tmpPoint4.index;
            index7 = tmpPoint4.index;
            index5[ipos3] = index7;
            if (tmpPoint22.index < 0) {
                if (absolute) {
                    var279 = tmpPoint22.x;
                } else {
                    center9 = this.center;
                    var279 = tmpPoint22.x - this.center.x;
                }
                if (absolute) {
                    var283 = tmpPoint22.y;
                } else {
                    center10 = this.center;
                    var283 = tmpPoint22.y - this.center.y;
                }
                gContent5 = g.content;
                gCol3 = g.col;
                tmp20 = gContent5.tmp;
                pos22 = gContent5.pos;
                var292 = gContent5.pos + 8;
                if (tmp20.length < var292) {
                    var297 = 0.0;
                    tmp20[var292 - 1] = var297;
                }
                tmp21 = gContent5.tmp;
                pos23 = gContent5.pos;
                gContent5.pos = pos23 + 1;
                var309 = var279;
                tmp21[pos23] = var309;
                tmp22 = gContent5.tmp;
                pos24 = gContent5.pos;
                gContent5.pos = pos24 + 1;
                var317 = var283;
                tmp22[pos24] = var317;
                tmp23 = gContent5.tmp;
                pos25 = gContent5.pos;
                gContent5.pos = pos25 + 1;
                tmp23[pos25] = (1 : Single);
                tmp24 = gContent5.tmp;
                pos26 = gContent5.pos;
                gContent5.pos = pos26 + 1;
                tmp24[pos26] = (1 : Single);
                tmp25 = gContent5.tmp;
                pos27 = gContent5.pos;
                gContent5.pos = pos27 + 1;
                x6 = gCol3.x;
                x7 = gCol3.x;
                tmp25[pos27] = x7;
                tmp26 = gContent5.tmp;
                pos28 = gContent5.pos;
                gContent5.pos = pos28 + 1;
                y6 = gCol3.y;
                y7 = gCol3.y;
                tmp26[pos28] = y7;
                tmp27 = gContent5.tmp;
                pos29 = gContent5.pos;
                gContent5.pos = pos29 + 1;
                z6 = gCol3.z;
                z7 = gCol3.z;
                tmp27[pos29] = z7;
                tmp28 = gContent5.tmp;
                pos30 = gContent5.pos;
                gContent5.pos = pos30 + 1;
                w6 = gCol3.w;
                w7 = gCol3.w;
                tmp28[pos30] = w7;
                pos31 = gContent5.pos;
                tmpPoint22.index = (gContent5.pos >> 3) - 1;
            }
            gContent6 = g.content;
            index8 = gContent6.index;
            ipos4 = gContent6.ipos;
            var380 = ipos4;
            gContent6.ipos = ipos4 + 1;
            index9 = tmpPoint22.index;
            index10 = tmpPoint22.index;
            index8[ipos4] = index10;
            if (i == 1 && from.hasProj) {
                fromProj = from.proj;
                tmpPoint25 = this.tmpPoint2;
                if (from.index < 0) {
                    if (absolute) {
                        var394 = from.x;
                    } else {
                        center11 = this.center;
                        var394 = from.x - this.center.x;
                    }
                    if (absolute) {
                        var398 = from.y;
                    } else {
                        center12 = this.center;
                        var398 = from.y - this.center.y;
                    }
                    gContent7 = g.content;
                    gCol4 = g.col;
                    tmp29 = gContent7.tmp;
                    pos32 = gContent7.pos;
                    var407 = gContent7.pos + 8;
                    if (tmp29.length < var407) {
                        var412 = 0.0;
                        tmp29[var407 - 1] = var412;
                    }
                    tmp30 = gContent7.tmp;
                    pos33 = gContent7.pos;
                    gContent7.pos = pos33 + 1;
                    var424 = var394;
                    tmp30[pos33] = var424;
                    tmp31 = gContent7.tmp;
                    pos34 = gContent7.pos;
                    gContent7.pos = pos34 + 1;
                    var432 = var398;
                    tmp31[pos34] = var432;
                    tmp32 = gContent7.tmp;
                    pos35 = gContent7.pos;
                    gContent7.pos = pos35 + 1;
                    tmp32[pos35] = (1 : Single);
                    tmp33 = gContent7.tmp;
                    pos36 = gContent7.pos;
                    gContent7.pos = pos36 + 1;
                    tmp33[pos36] = (1 : Single);
                    tmp34 = gContent7.tmp;
                    pos37 = gContent7.pos;
                    gContent7.pos = pos37 + 1;
                    x8 = gCol4.x;
                    x9 = gCol4.x;
                    tmp34[pos37] = x9;
                    tmp35 = gContent7.tmp;
                    pos38 = gContent7.pos;
                    gContent7.pos = pos38 + 1;
                    y8 = gCol4.y;
                    y9 = gCol4.y;
                    tmp35[pos38] = y9;
                    tmp36 = gContent7.tmp;
                    pos39 = gContent7.pos;
                    gContent7.pos = pos39 + 1;
                    z8 = gCol4.z;
                    z9 = gCol4.z;
                    tmp36[pos39] = z9;
                    tmp37 = gContent7.tmp;
                    pos40 = gContent7.pos;
                    gContent7.pos = pos40 + 1;
                    w8 = gCol4.w;
                    w9 = gCol4.w;
                    tmp37[pos40] = w9;
                    pos41 = gContent7.pos;
                    from.index = (gContent7.pos >> 3) - 1;
                }
                gContent8 = g.content;
                index11 = gContent8.index;
                ipos5 = gContent8.ipos;
                var495 = ipos5;
                gContent8.ipos = ipos5 + 1;
                fromIndex = from.index;
                fromIndex2 = from.index;
                index11[ipos5] = fromIndex2;
                if (fromProj.index < 0) {
                    if (absolute) {
                        var506 = fromProj.x;
                    } else {
                        center13 = this.center;
                        var506 = fromProj.x - this.center.x;
                    }
                    if (absolute) {
                        var510 = fromProj.y;
                    } else {
                        center14 = this.center;
                        var510 = fromProj.y - this.center.y;
                    }
                    gContent9 = g.content;
                    gCol5 = g.col;
                    tmp38 = gContent9.tmp;
                    pos42 = gContent9.pos;
                    var519 = gContent9.pos + 8;
                    if (tmp38.length < var519) {
                        var524 = 0.0;
                        tmp38[var519 - 1] = var524;
                    }
                    tmp39 = gContent9.tmp;
                    pos43 = gContent9.pos;
                    gContent9.pos = pos43 + 1;
                    var536 = var506;
                    tmp39[pos43] = var536;
                    tmp40 = gContent9.tmp;
                    pos44 = gContent9.pos;
                    gContent9.pos = pos44 + 1;
                    var544 = var510;
                    tmp40[pos44] = var544;
                    tmp41 = gContent9.tmp;
                    pos45 = gContent9.pos;
                    gContent9.pos = pos45 + 1;
                    tmp41[pos45] = (1 : Single);
                    tmp42 = gContent9.tmp;
                    pos46 = gContent9.pos;
                    gContent9.pos = pos46 + 1;
                    tmp42[pos46] = (1 : Single);
                    tmp43 = gContent9.tmp;
                    pos47 = gContent9.pos;
                    gContent9.pos = pos47 + 1;
                    x10 = gCol5.x;
                    x11 = gCol5.x;
                    tmp43[pos47] = x11;
                    tmp44 = gContent9.tmp;
                    pos48 = gContent9.pos;
                    gContent9.pos = pos48 + 1;
                    y10 = gCol5.y;
                    y11 = gCol5.y;
                    tmp44[pos48] = y11;
                    tmp45 = gContent9.tmp;
                    pos49 = gContent9.pos;
                    gContent9.pos = pos49 + 1;
                    z10 = gCol5.z;
                    z11 = gCol5.z;
                    tmp45[pos49] = z11;
                    tmp46 = gContent9.tmp;
                    pos50 = gContent9.pos;
                    gContent9.pos = pos50 + 1;
                    w10 = gCol5.w;
                    w11 = gCol5.w;
                    tmp46[pos50] = w11;
                    pos51 = gContent9.pos;
                    fromProj.index = (gContent9.pos >> 3) - 1;
                }
                gContent10 = g.content;
                index12 = gContent10.index;
                ipos6 = gContent10.ipos;
                var607 = ipos6;
                gContent10.ipos = ipos6 + 1;
                index13 = fromProj.index;
                index14 = fromProj.index;
                index12[ipos6] = index14;
                if (tmpPoint25.index < 0) {
                    if (absolute) {
                        var618 = tmpPoint25.x;
                    } else {
                        center15 = this.center;
                        var618 = tmpPoint25.x - this.center.x;
                    }
                    if (absolute) {
                        var622 = tmpPoint25.y;
                    } else {
                        center16 = this.center;
                        var622 = tmpPoint25.y - this.center.y;
                    }
                    gContent11 = g.content;
                    gCol6 = g.col;
                    tmp47 = gContent11.tmp;
                    pos52 = gContent11.pos;
                    var631 = gContent11.pos + 8;
                    if (tmp47.length < var631) {
                        var636 = 0.0;
                        tmp47[var631 - 1] = var636;
                    }
                    tmp48 = gContent11.tmp;
                    pos53 = gContent11.pos;
                    gContent11.pos = pos53 + 1;
                    var648 = var618;
                    tmp48[pos53] = var648;
                    tmp49 = gContent11.tmp;
                    pos54 = gContent11.pos;
                    gContent11.pos = pos54 + 1;
                    var656 = var622;
                    tmp49[pos54] = var656;
                    tmp50 = gContent11.tmp;
                    pos55 = gContent11.pos;
                    gContent11.pos = pos55 + 1;
                    tmp50[pos55] = (1 : Single);
                    tmp51 = gContent11.tmp;
                    pos56 = gContent11.pos;
                    gContent11.pos = pos56 + 1;
                    tmp51[pos56] = (1 : Single);
                    tmp52 = gContent11.tmp;
                    pos57 = gContent11.pos;
                    gContent11.pos = pos57 + 1;
                    x12 = gCol6.x;
                    x13 = gCol6.x;
                    tmp52[pos57] = x13;
                    tmp53 = gContent11.tmp;
                    pos58 = gContent11.pos;
                    gContent11.pos = pos58 + 1;
                    y12 = gCol6.y;
                    y13 = gCol6.y;
                    tmp53[pos58] = y13;
                    tmp54 = gContent11.tmp;
                    pos59 = gContent11.pos;
                    gContent11.pos = pos59 + 1;
                    z12 = gCol6.z;
                    z13 = gCol6.z;
                    tmp54[pos59] = z13;
                    tmp55 = gContent11.tmp;
                    pos60 = gContent11.pos;
                    gContent11.pos = pos60 + 1;
                    w12 = gCol6.w;
                    w13 = gCol6.w;
                    tmp55[pos60] = w13;
                    pos61 = gContent11.pos;
                    tmpPoint25.index = (gContent11.pos >> 3) - 1;
                }
                gContent12 = g.content;
                index15 = gContent12.index;
                ipos7 = gContent12.ipos;
                var719 = ipos7;
                gContent12.ipos = ipos7 + 1;
                index16 = tmpPoint25.index;
                index17 = tmpPoint25.index;
                index15[ipos7] = index17;
            }
            tmpPoint5 = this.tmpPoint;
            tmpPoint26 = this.tmpPoint2;
            tmpPoint5.x = this.tmpPoint2.x;
            tmpPoint27 = this.tmpPoint2;
            tmpPoint5.y = this.tmpPoint2.y;
            tmpPoint6 = this.tmpPoint;
            tmpPoint28 = this.tmpPoint2;
            tmpPoint6.index = this.tmpPoint2.index;
        }
        var center17: IPoint = this.center;
        var tmpPoint7: IPoint = this.tmpPoint;
        if (center17.index < 0) {
            if (absolute) {
                var740 = center17.x;
            } else {
                var740 = center17.x - this.center.x;
            }
            if (absolute) {
                var744 = center17.y;
            } else {
                var744 = center17.y - this.center.y;
            }
            var gContent13: LightGraphicsContent = g.content;
            var gCol7: h3d.Vector = g.col;
            var tmp56: Array<Single> = gContent13.tmp;
            var var753: Int = gContent13.pos + 8;
            if (tmp56.length < var753) {
                var758 = 0.0;
                tmp56[var753 - 1] = var758;
            }
            var tmp57: Array<Single> = gContent13.tmp;
            var pos62: Int = gContent13.pos;
            gContent13.pos = pos62 + 1;
            tmp57[pos62] = var740;
            var tmp58: Array<Single> = gContent13.tmp;
            var pos63: Int = gContent13.pos;
            gContent13.pos = pos63 + 1;
            tmp58[pos63] = var744;
            var tmp59: Array<Single> = gContent13.tmp;
            var pos64: Int = gContent13.pos;
            gContent13.pos = pos64 + 1;
            tmp59[pos64] = (1 : Single);
            var tmp60: Array<Single> = gContent13.tmp;
            var pos65: Int = gContent13.pos;
            gContent13.pos = pos65 + 1;
            tmp60[pos65] = (1 : Single);
            var tmp61: Array<Single> = gContent13.tmp;
            var pos66: Int = gContent13.pos;
            gContent13.pos = pos66 + 1;
            tmp61[pos66] = gCol7.x;
            var tmp62: Array<Single> = gContent13.tmp;
            var pos67: Int = gContent13.pos;
            gContent13.pos = pos67 + 1;
            tmp62[pos67] = gCol7.y;
            var tmp63: Array<Single> = gContent13.tmp;
            var pos68: Int = gContent13.pos;
            gContent13.pos = pos68 + 1;
            tmp63[pos68] = gCol7.z;
            var tmp64: Array<Single> = gContent13.tmp;
            var pos69: Int = gContent13.pos;
            gContent13.pos = pos69 + 1;
            tmp64[pos69] = gCol7.w;
            center17.index = (gContent13.pos >> 3) - 1;
        }
        var gContent14: LightGraphicsContent = g.content;
        var index18: Array<hl.UI16> = gContent14.index;
        var ipos8: Int = gContent14.ipos;
        gContent14.ipos = ipos8 + 1;
        index18[ipos8] = center17.index;
        if (tmpPoint7.index < 0) {
            if (absolute) {
                var852 = tmpPoint7.x;
            } else {
                var852 = tmpPoint7.x - this.center.x;
            }
            if (absolute) {
                var856 = tmpPoint7.y;
            } else {
                var856 = tmpPoint7.y - this.center.y;
            }
            var gContent15: LightGraphicsContent = g.content;
            var gCol8: h3d.Vector = g.col;
            var tmp65: Array<Single> = gContent15.tmp;
            var var865: Int = gContent15.pos + 8;
            if (tmp65.length < var865) {
                var870 = 0.0;
                tmp65[var865 - 1] = var870;
            }
            var tmp66: Array<Single> = gContent15.tmp;
            var pos70: Int = gContent15.pos;
            gContent15.pos = pos70 + 1;
            tmp66[pos70] = var852;
            var tmp67: Array<Single> = gContent15.tmp;
            var pos71: Int = gContent15.pos;
            gContent15.pos = pos71 + 1;
            tmp67[pos71] = var856;
            var tmp68: Array<Single> = gContent15.tmp;
            var pos72: Int = gContent15.pos;
            gContent15.pos = pos72 + 1;
            tmp68[pos72] = (1 : Single);
            var tmp69: Array<Single> = gContent15.tmp;
            var pos73: Int = gContent15.pos;
            gContent15.pos = pos73 + 1;
            tmp69[pos73] = (1 : Single);
            var tmp70: Array<Single> = gContent15.tmp;
            var pos74: Int = gContent15.pos;
            gContent15.pos = pos74 + 1;
            tmp70[pos74] = gCol8.x;
            var tmp71: Array<Single> = gContent15.tmp;
            var pos75: Int = gContent15.pos;
            gContent15.pos = pos75 + 1;
            tmp71[pos75] = gCol8.y;
            var tmp72: Array<Single> = gContent15.tmp;
            var pos76: Int = gContent15.pos;
            gContent15.pos = pos76 + 1;
            tmp72[pos76] = gCol8.z;
            var tmp73: Array<Single> = gContent15.tmp;
            var pos77: Int = gContent15.pos;
            gContent15.pos = pos77 + 1;
            tmp73[pos77] = gCol8.w;
            tmpPoint7.index = (gContent15.pos >> 3) - 1;
        }
        var gContent16: LightGraphicsContent = g.content;
        var index19: Array<hl.UI16> = gContent16.index;
        var ipos9: Int = gContent16.ipos;
        gContent16.ipos = ipos9 + 1;
        index19[ipos9] = tmpPoint7.index;
        if (to.index < 0) {
            if (absolute) {
                var964 = to.x;
            } else {
                var964 = to.x - this.center.x;
            }
            if (absolute) {
                var968 = to.y;
            } else {
                var968 = to.y - this.center.y;
            }
            var gContent17: LightGraphicsContent = g.content;
            var gCol9: h3d.Vector = g.col;
            var tmp74: Array<Single> = gContent17.tmp;
            var var977: Int = gContent17.pos + 8;
            if (tmp74.length < var977) {
                var982 = 0.0;
                tmp74[var977 - 1] = var982;
            }
            var tmp75: Array<Single> = gContent17.tmp;
            var pos78: Int = gContent17.pos;
            gContent17.pos = pos78 + 1;
            tmp75[pos78] = var964;
            var tmp76: Array<Single> = gContent17.tmp;
            var pos79: Int = gContent17.pos;
            gContent17.pos = pos79 + 1;
            tmp76[pos79] = var968;
            var tmp77: Array<Single> = gContent17.tmp;
            var pos80: Int = gContent17.pos;
            gContent17.pos = pos80 + 1;
            tmp77[pos80] = (1 : Single);
            var tmp78: Array<Single> = gContent17.tmp;
            var pos81: Int = gContent17.pos;
            gContent17.pos = pos81 + 1;
            tmp78[pos81] = (1 : Single);
            var tmp79: Array<Single> = gContent17.tmp;
            var pos82: Int = gContent17.pos;
            gContent17.pos = pos82 + 1;
            tmp79[pos82] = gCol9.x;
            var tmp80: Array<Single> = gContent17.tmp;
            var pos83: Int = gContent17.pos;
            gContent17.pos = pos83 + 1;
            tmp80[pos83] = gCol9.y;
            var tmp81: Array<Single> = gContent17.tmp;
            var pos84: Int = gContent17.pos;
            gContent17.pos = pos84 + 1;
            tmp81[pos84] = gCol9.z;
            var tmp82: Array<Single> = gContent17.tmp;
            var pos85: Int = gContent17.pos;
            gContent17.pos = pos85 + 1;
            tmp82[pos85] = gCol9.w;
            to.index = (gContent17.pos >> 3) - 1;
        }
        var gContent18: LightGraphicsContent = g.content;
        var index20: Array<hl.UI16> = gContent18.index;
        var ipos10: Int = gContent18.ipos;
        gContent18.ipos = ipos10 + 1;
        index20[ipos10] = to.index;
        if (to.hasProj) {
            var tmpPoint8: IPoint = this.tmpPoint;
            var toProj: Proj = to.proj;
            if (to.index < 0) {
                if (absolute) {
                    var1079 = to.x;
                } else {
                    var1079 = to.x - this.center.x;
                }
                if (absolute) {
                    var1083 = to.y;
                } else {
                    var1083 = to.y - this.center.y;
                }
                gContent19 = g.content;
                gCol10 = g.col;
                tmp83 = gContent19.tmp;
                var1092 = gContent19.pos + 8;
                if (tmp83.length < var1092) {
                    var1097 = 0.0;
                    tmp83[var1092 - 1] = var1097;
                }
                tmp84 = gContent19.tmp;
                pos86 = gContent19.pos;
                gContent19.pos = pos86 + 1;
                tmp84[pos86] = var1079;
                tmp85 = gContent19.tmp;
                pos87 = gContent19.pos;
                gContent19.pos = pos87 + 1;
                tmp85[pos87] = var1083;
                tmp86 = gContent19.tmp;
                pos88 = gContent19.pos;
                gContent19.pos = pos88 + 1;
                tmp86[pos88] = (1 : Single);
                tmp87 = gContent19.tmp;
                pos89 = gContent19.pos;
                gContent19.pos = pos89 + 1;
                tmp87[pos89] = (1 : Single);
                tmp88 = gContent19.tmp;
                pos90 = gContent19.pos;
                gContent19.pos = pos90 + 1;
                tmp88[pos90] = gCol10.x;
                tmp89 = gContent19.tmp;
                pos91 = gContent19.pos;
                gContent19.pos = pos91 + 1;
                tmp89[pos91] = gCol10.y;
                tmp90 = gContent19.tmp;
                pos92 = gContent19.pos;
                gContent19.pos = pos92 + 1;
                tmp90[pos92] = gCol10.z;
                tmp91 = gContent19.tmp;
                pos93 = gContent19.pos;
                gContent19.pos = pos93 + 1;
                tmp91[pos93] = gCol10.w;
                to.index = (gContent19.pos >> 3) - 1;
            }
            var gContent20: LightGraphicsContent = g.content;
            var index21: Array<hl.UI16> = gContent20.index;
            var ipos11: Int = gContent20.ipos;
            gContent20.ipos = ipos11 + 1;
            index21[ipos11] = to.index;
            if (tmpPoint8.index < 0) {
                if (absolute) {
                    var1191 = tmpPoint8.x;
                } else {
                    var1191 = tmpPoint8.x - this.center.x;
                }
                if (absolute) {
                    var1195 = tmpPoint8.y;
                } else {
                    var1195 = tmpPoint8.y - this.center.y;
                }
                gContent21 = g.content;
                gCol11 = g.col;
                tmp92 = gContent21.tmp;
                var1204 = gContent21.pos + 8;
                if (tmp92.length < var1204) {
                    var1209 = 0.0;
                    tmp92[var1204 - 1] = var1209;
                }
                tmp93 = gContent21.tmp;
                pos94 = gContent21.pos;
                gContent21.pos = pos94 + 1;
                tmp93[pos94] = var1191;
                tmp94 = gContent21.tmp;
                pos95 = gContent21.pos;
                gContent21.pos = pos95 + 1;
                tmp94[pos95] = var1195;
                tmp95 = gContent21.tmp;
                pos96 = gContent21.pos;
                gContent21.pos = pos96 + 1;
                tmp95[pos96] = (1 : Single);
                tmp96 = gContent21.tmp;
                pos97 = gContent21.pos;
                gContent21.pos = pos97 + 1;
                tmp96[pos97] = (1 : Single);
                tmp97 = gContent21.tmp;
                pos98 = gContent21.pos;
                gContent21.pos = pos98 + 1;
                tmp97[pos98] = gCol11.x;
                tmp98 = gContent21.tmp;
                pos99 = gContent21.pos;
                gContent21.pos = pos99 + 1;
                tmp98[pos99] = gCol11.y;
                tmp99 = gContent21.tmp;
                pos100 = gContent21.pos;
                gContent21.pos = pos100 + 1;
                tmp99[pos100] = gCol11.z;
                tmp100 = gContent21.tmp;
                pos101 = gContent21.pos;
                gContent21.pos = pos101 + 1;
                tmp100[pos101] = gCol11.w;
                tmpPoint8.index = (gContent21.pos >> 3) - 1;
            }
            var gContent22: LightGraphicsContent = g.content;
            var index22: Array<hl.UI16> = gContent22.index;
            var ipos12: Int = gContent22.ipos;
            gContent22.ipos = ipos12 + 1;
            index22[ipos12] = tmpPoint8.index;
            if (toProj.index < 0) {
                if (absolute) {
                    var1303 = toProj.x;
                } else {
                    var1303 = toProj.x - this.center.x;
                }
                if (absolute) {
                    var1307 = toProj.y;
                } else {
                    var1307 = toProj.y - this.center.y;
                }
                gContent23 = g.content;
                gCol12 = g.col;
                tmp101 = gContent23.tmp;
                var1316 = gContent23.pos + 8;
                if (tmp101.length < var1316) {
                    var1321 = 0.0;
                    tmp101[var1316 - 1] = var1321;
                }
                tmp102 = gContent23.tmp;
                pos102 = gContent23.pos;
                gContent23.pos = pos102 + 1;
                tmp102[pos102] = var1303;
                tmp103 = gContent23.tmp;
                pos103 = gContent23.pos;
                gContent23.pos = pos103 + 1;
                tmp103[pos103] = var1307;
                tmp104 = gContent23.tmp;
                pos104 = gContent23.pos;
                gContent23.pos = pos104 + 1;
                tmp104[pos104] = (1 : Single);
                tmp105 = gContent23.tmp;
                pos105 = gContent23.pos;
                gContent23.pos = pos105 + 1;
                tmp105[pos105] = (1 : Single);
                tmp106 = gContent23.tmp;
                pos106 = gContent23.pos;
                gContent23.pos = pos106 + 1;
                tmp106[pos106] = gCol12.x;
                tmp107 = gContent23.tmp;
                pos107 = gContent23.pos;
                gContent23.pos = pos107 + 1;
                tmp107[pos107] = gCol12.y;
                tmp108 = gContent23.tmp;
                pos108 = gContent23.pos;
                gContent23.pos = pos108 + 1;
                tmp108[pos108] = gCol12.z;
                tmp109 = gContent23.tmp;
                pos109 = gContent23.pos;
                gContent23.pos = pos109 + 1;
                tmp109[pos109] = gCol12.w;
                toProj.index = (gContent23.pos >> 3) - 1;
            }
            var gContent24: LightGraphicsContent = g.content;
            var index23: Array<hl.UI16> = gContent24.index;
            var ipos13: Int = gContent24.ipos;
            gContent24.ipos = ipos13 + 1;
            index23[ipos13] = toProj.index;
        }
        return true;
    }

    public function sortAndRemoveDuplicateEdges(edges: Edge): Edge {
        var var32: Edge;
        var var33: Edge;
        var var12: Int;
        var var34: Edge;
        var var36: Int;
        var var37: Int;
        var next2: Edge;
        var var38: Int;
        var var42: Edge;
        var next3: Edge;
        var next5: Edge;
        var next4: Edge;
        var other: Edge;
        var angle: Float;
        var min2: Float;
        var max2: Float;
        var var2: Edge = edges;
        var cmp: (Edge, Edge) -> Int = Visibility.compareEdge;
        if (edges == null) {
            edges = null;
        } else {
            var var6: Int = 1;
            while (true) {
                var32 = var2;
                var2 = null;
                var33 = null;
                var12 = 0;
                while (var32 != null) {
                    var12++;
                    var34 = var32;
                    var36 = 0;
                    var37 = 0;
                    while (var37 < var6) {
                        var37++;
                        var36++;
                        next2 = var34.next;
                        var34 = next2;
                        if (next2 == null) {
                            break;
                        }
                    }
                    var38 = var6;
                    while (var36 > 0 || var38 > 0 && var34 != null) {
                        if (var36 == 0) {
                            var42 = var34;
                            next3 = var34.next;
                            var34 = next3;
                            var38--;
                        } else {
                            if (var38 != 0 && var34 != null && cmp(var32, var34) > 0) {
                                var42 = var34;
                                next5 = var34.next;
                                var34 = next5;
                                var38--;
                            } else {
                                var42 = var32;
                                next4 = var32.next;
                                var32 = next4;
                                var36--;
                            }
                        }
                        if (var33 != null) {
                            var33.next = var42;
                        } else {
                            var2 = var42;
                        }
                        var33 = var42;
                    }
                    var32 = var34;
                }
                var33.next = null;
                if (var12 <= 1) {
                    break;
                }
                var6 *= 2;
            }
            edges = var2;
        }
        var e: Edge = edges;
        while (e != null) {
            var amin: Float = Math.POSITIVE_INFINITY;
            var amax: Float = 0.0;
            var eX: Float = e.x;
            var ldx: Float = e.x - this.center.x;
            var eY: Float = e.y;
            var ldy: Float = e.y - this.center.y;
            var next: Edge = e.next;
            e.next = null;
            e.nextWall = null;
            e.hasProj = true;
            e.index = -1;
            var eProj: Proj = e.proj;
            e.proj.index = -1;
            var overlaps: Bool = false;
            while (next != null) {
                if (next.x != e.x || next.y != e.y) {
                    break;
                }
                if (next.wall.e1 == next) {
                    other = next.wall.e2;
                } else {
                    other = next.wall.e1;
                }
                angle = Visibility.getAngleBetween(ldx, ldy, e.x - other.x, e.y - other.y);
                if (angle < amin) {
                    amin = angle;
                    e.nextWall = next.wall;
                }
                if (amax < angle) {
                    amax = angle;
                    e.nextWall = next.wall;
                }
                var var70: Bool = e.begin || next.begin;
                e.begin = var70;
                var nextNext: Edge = next.next;
                next = next.next;
                overlaps = true;
            }
            if (e.onCircle) {
                e.hasProj = false;
            } else {
                if (overlaps) {
                    if (e.wall.e1 == e) {
                        other = e.wall.e2;
                    } else {
                        other = e.wall.e1;
                    }
                    angle = Visibility.getAngleBetween(ldx, ldy, e.x - other.x, e.y - other.y);
                    min2 = Math.min(amin, angle);
                    amin = min2;
                    max2 = Math.max(amax, angle);
                    amax = max2;
                    if (amin < Math.PI && Math.PI < amax) {
                        e.hasProj = false;
                    }
                }
            }
            e.next = next;
            e = next;
        }
        return edges;
    }

    public function projectAndRemoveOccludedEdges(edges: Edge, walls: Wall): Edge {
        var skip: Bool;
        var var21: Bool;
        var inter: h2d.col.Point;
        var var87: Float;
        var center3: IPoint;
        var var119: Float;
        var var122: Float;
        var interDsq: Float;
        var wNext: Wall;
        var onCircle: Bool;
        var interX: Float;
        var centerX: Float;
        var interY: Float;
        var centerY: Float;
        var range2: Float;
        var interX2: Float;
        var centerX2: Float;
        var interY2: Float;
        var centerY2: Float;
        var eProj: Proj;
        var eProj2: Proj;
        var eX: Float;
        var centerX3: Float;
        var eY: Float;
        var centerY3: Float;
        var eProj3: Proj;
        var range3: Float;
        var eProj4: Proj;
        var projX: Float;
        var centerX4: Float;
        var projY: Float;
        var centerY4: Float;
        var rangeSq: Float = this.range * this.range;
        var e: Edge = edges;
        var last: Edge = null;
        edges = null;
        while (e != null) {
            var tmpRay2: h2d.col.Ray = this.tmpRay;
            var center2: IPoint = this.center;
            tmpRay2.x = center2.x;
            tmpRay2.y = center2.y;
            tmpRay2.dx = e.x - tmpRay2.x;
            tmpRay2.dy = e.y - tmpRay2.y;
            skip = false;
            var projFound: Bool = false;
            var closestInterDsq: Float = Math.POSITIVE_INFINITY;
            var eDir: Int = Visibility.getEdgeDir(e);
            var w: Wall = walls;
            while (w != null) {
                if (w == null) {
                    var21 = false;
                } else {
                    var21 = e.wall == w || e.nextWall == w;
                }
                if (var21) {
                    w = w.next;
                } else {
                    var tmpRay3: h2d.col.Ray = this.tmpRay;
                    var tmpPoint2: IPoint = this.tmpPoint;
                    var var11: h2d.col.Point = tmpPoint2;
                    if ((tmpRay3.dx * (w.y - tmpRay3.y) - tmpRay3.dy * (w.x - tmpRay3.x)) * (tmpRay3.dx * (w.y + w.dy - tmpRay3.y) - tmpRay3.dy * (w.x + w.dx - tmpRay3.x)) > 0.0) {
                        inter = null;
                    } else {
                        var87 = (tmpRay3.dx * (w.y - tmpRay3.y) - tmpRay3.dy * (w.x - tmpRay3.x)) / (tmpRay3.dy * w.dx - tmpRay3.dx * w.dy);
                        if (!(var87 < 0.0) && !(1.0 < var87)) {
                            if (tmpPoint2 == null) {
                                var11 = new h2d.col.Point();
                            }
                            var11.x = w.x + var87 * w.dx;
                            var11.y = w.y + var87 * w.dy;
                            inter = var11;
                        } else {
                            inter = null;
                        }
                    }
                    if (inter != null && !((inter.x - this.tmpRay.x) * this.tmpRay.dx < 0.0) && !((inter.y - this.tmpRay.y) * this.tmpRay.dy < 0.0)) {
                        center3 = this.center;
                        var119 = inter.x - center3.x;
                        var122 = inter.y - center3.y;
                        interDsq = var119 * var119 + var122 * var122;
                        if (interDsq < e.distSq) {
                            skip = true;
                            break;
                        }
                        if (e.hasProj) {
                            if (eDir != 0 && Visibility.isSameDir(eDir, Visibility.getDir(inter, w))) {
                                wNext = w.next;
                                w = w.next;
                                continue;
                            }
                            onCircle = false;
                            if (rangeSq < interDsq) {
                                interX = inter.x;
                                centerX = this.center.x;
                                inter.x = interX - centerX;
                                interY = inter.y;
                                centerY = this.center.y;
                                inter.y = interY - centerY;
                                inter.normalize();
                                range2 = this.range;
                                inter.x *= range2;
                                inter.y *= range2;
                                interX2 = inter.x;
                                centerX2 = this.center.x;
                                inter.x = interX2 + centerX2;
                                interY2 = inter.y;
                                centerY2 = this.center.y;
                                inter.y = interY2 + centerY2;
                                interDsq = rangeSq;
                                onCircle = true;
                            }
                            if (interDsq < closestInterDsq) {
                                closestInterDsq = interDsq;
                                eProj = e.proj;
                                eProj.x = inter.x;
                                eProj.y = inter.y;
                                e.proj.wall = (onCircle ? null : w);
                                projFound = true;
                            }
                        }
                        w = w.next;
                    } else {
                        w = w.next;
                    }
                }
            }
            if (skip) {
                e = e.next;
            } else {
                if (e.hasProj && !projFound) {
                    e.proj.wall = null;
                    eProj2 = e.proj;
                    eX = e.x;
                    centerX3 = this.center.x;
                    eProj2.x = eX - centerX3;
                    eY = e.y;
                    centerY3 = this.center.y;
                    eProj2.y = eY - centerY3;
                    e.proj.normalize();
                    eProj3 = e.proj;
                    range3 = this.range;
                    eProj3.x *= range3;
                    eProj3.y *= range3;
                    eProj4 = e.proj;
                    projX = e.proj.x;
                    centerX4 = this.center.x;
                    eProj4.x = projX + centerX4;
                    projY = e.proj.y;
                    centerY4 = this.center.y;
                    eProj4.y = projY + centerY4;
                }
                var next: Edge = e.next;
                e.next = null;
                if (last == null) {
                    edges = e;
                } else {
                    last.next = e;
                }
                last = e;
                e = next;
            }
        }
        return edges;
    }
}

@:native("light._Visibility.IPoint")
class IPoint extends h2d.col.Point {
    public var index: Int;

    public function new(x: Float = 0.0, y: Float = 0.0) {
        super(x, y);
    }
}

@:native("light._Visibility.Proj")
class Proj extends IPoint {
    public var wall: Wall;

    public function new(x: Float = 0.0, y: Float = 0.0) {
        super(x, y);
    }
}

@:native("light._Visibility.Edge")
class Edge extends IPoint {
    public var next: Edge;
    public var wall: Wall;
    public var nextWall: Wall;
    public var angle: Float;
    public var onCircle: Bool;
    public var distSq: Float;
    public var proj: Proj;
    public var hasProj: Bool;
    public var begin: Bool;

    public function new(w: Wall) {
        this.angle = 0.0;
        super();
        this.wall = w;
        this.proj = new Proj();
    }
}

class Wall extends h2d.col.Segment {
    public static var ID: Int = 0;

    public var mask: Int;
    public var id: Int;
    public var e1: Edge;
    public var e2: Edge;
    public var changed: Bool;
    public var deleted: Bool;
    public var next: Wall;

    public function new(p1: h2d.col.Point, p2: h2d.col.Point) {
        super(p1, p2);
        this.e1 = new Edge(this);
        this.e2 = new Edge(this);
        this.id = Wall.ID++;
        this.mask = -1;
        this.changed = true;
    }

    public static function clampInCircle(center: h2d.col.Point, radius: Float, p1: Edge, p2: Edge): Void {
        var t: Float;
        var dx: Float = p2.x - p1.x;
        var dy: Float = p2.y - p1.y;
        var A: Float = dx * dx + dy * dy;
        var B: Float = 2.0 * (dx * (p1.x - center.x) + dy * (p1.y - center.y));
        var C: Float = (p1.x - center.x) * (p1.x - center.x) + (p1.y - center.y) * (p1.y - center.y) - radius * radius;
        var det: Float = B * B - 4.0 * A * C;
        if (A < 1e-07 || det <= 0.0) {
            return;
        }
        var sqrtDet: Float = Math.sqrt(det);
        var rsqr: Float = radius * radius;
        var x: Float = p1.x;
        var y: Float = p1.y;
        p1.onCircle = p2.onCircle = false;
        var var53: Float = p1.x - center.x;
        var var55: Float = p1.y - center.y;
        if (rsqr < var53 * var53 + var55 * var55) {
            t = (-B - sqrtDet) / (2.0 * A);
            p1.x = x + t * dx;
            p1.y = y + t * dy;
            p1.onCircle = true;
        }
        var var68: Float = p2.x - center.x;
        var var71: Float = p2.y - center.y;
        if (rsqr < var68 * var68 + var71 * var71) {
            t = (-B + sqrtDet) / (2.0 * A);
            p2.x = x + t * dx;
            p2.y = y + t * dy;
            p2.onCircle = true;
        }
    }

    public function setValues(x1: Float, y1: Float, x2: Float, y2: Float): Void {
        this.x = x1;
        this.y = y1;
        this.dx = x2 - x1;
        this.dy = y2 - y1;
        this.lenSq = this.dx * this.dx + this.dy * this.dy;
        this.invLenSq = 1.0 / this.lenSq;
        this.changed = true;
    }

    public function updateEdges(center: h2d.col.Point, range: Float): Bool {
        var e12: Edge = this.e1;
        e12.x = this.x;
        e12.y = this.y;
        var e22: Edge = this.e2;
        e22.x = this.x + this.dx;
        e22.y = this.y + this.dy;
        Wall.clampInCircle(center, range, this.e1, this.e2);
        this.e1.angle = Math.atan2(this.e1.y - center.y, this.e1.x - center.x);
        this.e2.angle = Math.atan2(this.e2.y - center.y, this.e2.x - center.x);
        var e13: Edge = this.e1;
        var var48: Float = e13.x - center.x;
        var var51: Float = e13.y - center.y;
        this.e1.distSq = var48 * var48 + var51 * var51;
        var e23: Edge = this.e2;
        var var58: Float = e23.x - center.x;
        var var60: Float = e23.y - center.y;
        this.e2.distSq = var58 * var58 + var60 * var60;
        var dAngle: Float = this.e2.angle - this.e1.angle;
        if (-Math.PI >= dAngle) {
            dAngle += 2.0 * Math.PI;
        }
        if (Math.PI < dAngle) {
            dAngle -= 2.0 * Math.PI;
        }
        this.e1.begin = dAngle > 0.0;
        var e24: Edge = this.e2;
        var e1Begin: Bool = this.e1.begin;
        e24.begin = !e1Begin;
        return this.e1.angle != this.e2.angle;
    }
}
