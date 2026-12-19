// This file has been completely decompiled.
package shader;

class GlowKey extends hxsl.Shader {
    public static var DEFAULT_KEY: Int = -65281;
    public static var MAX_COUNT: Int = 4;
    public static var SRC: String = "oy4:namey14:shader.GlowKeyy4:funsaoy3:retjy9:hxsl.Type:0:0y4:kindjy17:hxsl.FunctionKind:1:0y3:refoR0y8:fragmenty2:idi-375R5jy12:hxsl.VarKind:6:0y4:typejR4:14:1aoR3r3y4:argsahghgy4:exproy1:poy3:mini1173y3:maxi2154y4:filey25:src%2Fshader%2FGlowKey.hxgy1:tr3y1:ejy13:hxsl.TExprDef:4:1aoR14oR15i1178R16i2150R17R18gR19r3R20jR21:13:3oR0y1:iR9i-376R5jR10:4:0R11jR4:1:0goR14oR15i1187R16i1202R17R18gR19jR4:15:2r18jy13:hxsl.SizeDecl:0:1zR20jR21:5:3jy16:haxe.macro.Binop:21:0oR14oR15i1187R16i1191R17R18gR19r18R20jR21:0:1jy10:hxsl.Const:2:1zgoR14oR15i1191R16i1202R17R18gR19r18R20jR21:1:1oR0y11:colorsCountR9i-363R5jR10:2:0R11r18gggoR14oR15i1204R16i2150R17R18gR19r3R20jR21:4:1aoR14oR15i1210R16i1257R17R18gR19r3R20jR21:7:2oR0y5:cdiffR9i-377R5r17R11jR4:5:2i3jy12:hxsl.VecType:1:0goR14oR15i1223R16i1256R17R18gR19r41R20jR21:5:3jR24:3:0oR14oR15i1223R16i1237R17R18gR19jR4:5:2i3r40R20jR21:9:2oR14oR15i1223R16i1233R17R18gR19jR4:5:2i4r40R20jR21:1:1oR0y10:pixelColorR9i-371R5r17R11r50ggajy14:hxsl.Component:0:0jR30:1:0jR30:2:0hgoR14oR15i1240R16i1256R17R18gR19jR4:5:2i3r40R20jR21:9:2oR14oR15i1240R16i1252R17R18gR19jR4:5:2i4r40R20jR21:16:2oR14oR15i1240R16i1249R17R18gR19jR4:15:2r63jR23:0:1i4R20jR21:1:1oR0y9:colorKeysR9i-364R5r31R11r67ggoR14oR15i1250R16i1251R17R18gR19r18R20jR21:1:1r16ggar54r55r56hgggoR14oR15i1262R16i1349R17R18gR19r3R20jR21:7:2oR0y10:glowFactorR9i-378R5r17R11jR4:3:0goR14oR15i1279R16i1348R17R18gR19r81R20jR21:10:3oR14oR15i1279R16i1338R17R18gR19jR4:2:0R20jR21:5:3jR24:7:0oR14oR15i1279R16i1334R17R18gR19r81R20jR21:5:3jR24:1:0oR14oR15i1279R16i1319R17R18gR19r81R20jR21:9:2oR14oR15i1279R16i1317R17R18gR19jR4:5:2i2r40R20jR21:3:1oR14oR15i1280R16i1316R17R18gR19r95R20jR21:5:3jR24:9:0oR14oR15i1280R16i1302R17R18gR19r95R20jR21:8:2oR14oR15i1280R16i1284R17R18gR19jR4:14:1ahR20jR21:2:1jy12:hxsl.TGlobal:38:0gaoR14oR15i1285R16i1301R17R18gR19r81R20jR21:8:2oR14oR15i1285R16i1290R17R18gR19jR4:14:1aoR3r81R12aoR0y1:_R11r41goR0y1:bR11jR4:5:2i3r40ghghR20jR21:2:1jR33:29:0gaoR14oR15i1285R16i1290R17R18gR19r41R20jR21:1:1r39goR14oR15i1295R16i1300R17R18gR19r41R20jR21:1:1r39ghghgoR14oR15i1305R16i1316R17R18gR19jR4:5:2i2r40R20jR21:8:2oR14oR15i1305R16i1309R17R18gR19r104R20jR21:2:1r105gaoR14oR15i1310R16i1315R17R18gR19r81R20jR21:0:1jR25:3:1d0.001ghgggar54hgoR14oR15i1322R16i1334R17R18gR19r81R20jR21:9:2oR14oR15i1322R16i1332R17R18gR19r50R20jR21:1:1r51gajR30:3:0hggoR14oR15i1337R16i1338R17R18gR19r81R20jR21:0:1jR25:3:1zggoR14oR15i1341R16i1343R17R18gR19r81R20jR21:0:1jR25:3:1d1goR14oR15i1346R16i1348R17R18gR19r81R20jR21:0:1jR25:3:1d0gggoR14oR15i1354R16i1383R17R18gR19r81R20jR21:5:3jR24:20:1r90oR14oR15i1354R16i1364R17R18gR19r81R20jR21:1:1r80goR14oR15i1368R16i1383R17R18gR19r81R20jR21:1:1oR0y15:glowColorFactorR9i-370R5r31R11r81gggoR14oR15i1391R16i1411R17R18gR19r3R20jR21:7:2oR0y9:intensityR9i-379R5r17R11r81goR14oR15i1407R16i1410R17R18gR19r81R20jR21:0:1jR25:3:1d1ggoR14oR15i1416R16i1874R17R18gR19r3R20jR21:10:3oR14oR15i1420R16i1428R17R18gR19r86R20jR21:1:1oR0y8:animatedy10:qualifiersajy17:hxsl.VarQualifier:0:1nhR9i-361R5r31R11r86ggoR14oR15i1430R16i1874R17R18gR19r3R20jR21:4:1aoR14oR15i1437R16i1490R17R18gR19r3R20jR21:7:2oR0y2:uvR9i-380R5r17R11jR4:5:2i2r40goR14oR15i1446R16i1489R17R18gR19r203R20jR21:5:3r90oR14oR15i1446R16i1465R17R18gR19jR4:5:2i2r40R20jR21:9:2oR14oR15i1446R16i1462R17R18gR19jR4:5:2i4r40R20jR21:1:1oR0y16:absolutePositionR9i-373R5r17R11r211ggar54r55hgoR14oR15i1468R16i1489R17R18gR19jR4:5:2i2r40R20jR21:9:2oR14oR15i1468R16i1486R17R18gR19jR4:5:2i4r40R20jR21:16:2oR14oR15i1468R16i1483R17R18gR19jR4:15:2r221jR23:0:1i4R20jR21:1:1oR0y15:animationParamsR9i-369R5r31R11r225ggoR14oR15i1484R16i1485R17R18gR19r18R20jR21:1:1r16ggar54r55hgggoR14oR15i1515R16i1567R17R18gR19r203R20jR21:5:3jR24:20:1jR24:0:0oR14oR15i1515R16i1517R17R18gR19r203R20jR21:1:1r202goR14oR15i1521R16i1567R17R18gR19jR4:5:2i2r40R20jR21:5:3r90oR14oR15i1521R16i1544R17R18gR19r245R20jR21:5:3r90oR14oR15i1521R16i1537R17R18gR19r245R20jR21:8:2oR14oR15i1521R16i1525R17R18gR19r104R20jR21:2:1r105gaoR14oR15i1526R16i1531R17R18gR19r81R20jR21:0:1jR25:3:1d-0.25goR14oR15i1533R16i1536R17R18gR19r81R20jR21:0:1jR25:3:1d1ghgoR14oR15i1540R16i1544R17R18gR19r81R20jR21:1:1oR0y4:timeR9i-362R5jR10:0:0R11r81gggoR14oR15i1547R16i1567R17R18gR19r81R20jR21:9:2oR14oR15i1547R16i1565R17R18gR19r221R20jR21:16:2oR14oR15i1547R16i1562R17R18gR19r225R20jR21:1:1r226goR14oR15i1563R16i1564R17R18gR19r18R20jR21:1:1r16ggar56hgggoR14oR15i1593R16i1627R17R18gR19r81R20jR21:5:3jR24:4:0oR14oR15i1593R16i1602R17R18gR19r81R20jR21:1:1r183goR14oR15i1605R16i1627R17R18gR19r81R20jR21:9:2oR14oR15i1605R16i1625R17R18gR19jR4:5:2i4r40R20jR21:8:2oR14oR15i1605R16i1617R17R18gR19jR4:14:1aoR3r294R12aoR0R34R11jR4:10:0goR0R41R11jR4:5:2i2r40ghghR20jR21:2:1jR33:33:0gaoR14oR15i1605R16i1617R17R18gR19r301R20jR21:1:1oR0y12:animationMapR9i-368R5r31R11r301ggoR14oR15i1622R16i1624R17R18gR19r203R20jR21:1:1r202ghgar54hggoR14oR15i1634R16i1668R17R18gR19r81R20jR21:5:3jR24:20:1r90oR14oR15i1634R16i1643R17R18gR19r81R20jR21:1:1r183goR14oR15i1647R16i1668R17R18gR19r81R20jR21:5:3r90oR14oR15i1647R16i1656R17R18gR19r81R20jR21:1:1r183goR14oR15i1659R16i1668R17R18gR19r81R20jR21:1:1r183gggoR14oR15i1791R16i1844R17R18gR19r81R20jR21:5:3r286oR14oR15i1791R16i1800R17R18gR19r81R20jR21:1:1r183goR14oR15i1803R16i1844R17R18gR19r81R20jR21:8:2oR14oR15i1803R16i1806R17R18gR19jR4:14:1aoR3r81R12aoR0y1:xR11r81goR0y1:yR11r81goR0y1:aR11r81ghghR20jR21:2:1jR33:24:0gaoR14oR15i1807R16i1810R17R18gR19r81R20jR21:0:1jR25:3:1d1goR14oR15i1812R16i1821R17R18gR19r81R20jR21:1:1r183goR14oR15i1823R16i1843R17R18gR19r81R20jR21:9:2oR14oR15i1823R16i1841R17R18gR19r221R20jR21:16:2oR14oR15i1823R16i1838R17R18gR19r225R20jR21:1:1r226goR14oR15i1839R16i1840R17R18gR19r18R20jR21:1:1r16ggar152hghgghgngoR14oR15i1881R16i1934R17R18gR19r3R20jR21:7:2oR0y13:realIntensityR9i-381R5r17R11r81goR14oR15i1901R16i1933R17R18gR19r81R20jR21:8:2oR14oR15i1901R16i1909R17R18gR19jR4:14:1aoR3r81R12aoR0y5:valueR11r81ghghR20jR21:2:1jR33:51:0gaoR14oR15i1910R16i1932R17R18gR19r81R20jR21:5:3r90oR14oR15i1910R16i1919R17R18gR19r81R20jR21:1:1r183goR14oR15i1922R16i1932R17R18gR19r81R20jR21:9:2oR14oR15i1922R16i1930R17R18gR19jR4:5:2i4r40R20jR21:16:2oR14oR15i1922R16i1927R17R18gR19jR4:15:2r402jR23:0:1i4R20jR21:1:1oR0y5:powerR9i-367R5r31R11r406ggoR14oR15i1928R16i1929R17R18gR19r18R20jR21:1:1r16ggar54hgghggoR14oR15i1939R16i1990R17R18gR19r81R20jR21:5:3r286oR14oR15i1939R16i1947R17R18gR19r81R20jR21:1:1oR0y8:selfIlluR9i-374R5r17R11r81ggoR14oR15i1950R16i1990R17R18gR19r81R20jR21:8:2oR14oR15i1950R16i1958R17R18gR19jR4:14:1aoR3r81R12aoR0R34R11r81goR0R35R11r81ghghR20jR21:2:1jR33:22:0gaoR14oR15i1950R16i1958R17R18gR19r81R20jR21:1:1r422goR14oR15i1963R16i1989R17R18gR19r81R20jR21:5:3r90oR14oR15i1963R16i1973R17R18gR19r81R20jR21:1:1r80goR14oR15i1976R16i1989R17R18gR19r81R20jR21:1:1r380gghggoR14oR15i1996R16i2064R17R18gR19jR4:5:2i3r40R20jR21:5:3r286oR14oR15i1996R16i2010R17R18gR19r453R20jR21:9:2oR14oR15i1996R16i2006R17R18gR19r50R20jR21:1:1r51gar54r55r56hgoR14oR15i2013R16i2064R17R18gR19r117R20jR21:8:2oR14oR15i2013R16i2016R17R18gR19jR4:14:1aoR3r117R12aoR0R46R11r117goR0R47R11r117goR0R48R11r81ghghR20jR21:2:1r351gaoR14oR15i2017R16i2031R17R18gR19jR4:5:2i3r40R20jR21:9:2oR14oR15i2017R16i2027R17R18gR19r50R20jR21:1:1r51gar54r55r56hgoR14oR15i2033R16i2051R17R18gR19jR4:5:2i3r40R20jR21:9:2oR14oR15i2033R16i2047R17R18gR19jR4:5:2i4r40R20jR21:16:2oR14oR15i2033R16i2044R17R18gR19jR4:15:2r487jR23:0:1i4R20jR21:1:1oR0y11:innerColorsR9i-365R5r31R11r491ggoR14oR15i2045R16i2046R17R18gR19r18R20jR21:1:1r16ggar54r55r56hgoR14oR15i2053R16i2063R17R18gR19r81R20jR21:1:1r80ghggoR14oR15i2070R16i2144R17R18gR19jR4:5:2i3r40R20jR21:5:3r286oR14oR15i2070R16i2079R17R18gR19r507R20jR21:1:1oR0y9:glowColorR9i-372R5r17R11r507ggoR14oR15i2082R16i2144R17R18gR19r117R20jR21:8:2oR14oR15i2082R16i2085R17R18gR19jR4:14:1ar466hR20jR21:2:1r351gaoR14oR15i2086R16i2095R17R18gR19r507R20jR21:1:1r510goR14oR15i2097R16i2131R17R18gR19jR4:5:2i3r40R20jR21:5:3r90oR14oR15i2097R16i2115R17R18gR19r525R20jR21:9:2oR14oR15i2097R16i2111R17R18gR19jR4:5:2i4r40R20jR21:16:2oR14oR15i2097R16i2108R17R18gR19jR4:15:2r530jR23:0:1i4R20jR21:1:1oR0y11:outerColorsR9i-366R5r31R11r534ggoR14oR15i2109R16i2110R17R18gR19r18R20jR21:1:1r16ggar54r55r56hgoR14oR15i2118R16i2131R17R18gR19r81R20jR21:1:1r380ggoR14oR15i2133R16i2143R17R18gR19r81R20jR21:1:1r80ghgghgghgR12ahghy4:varsar193r265r30r68r492r535r407r310r226r178r51r510r212r422r5hg";
    public static var _SHADER: hxsl.SharedShader;

    public var animated__: Bool;
    public var colorsCount__: Int;
    public var colorKeys__: Array<h3d.Vector>;
    public var innerColors__: Array<h3d.Vector>;
    public var outerColors__: Array<h3d.Vector>;
    public var power__: Array<h3d.Vector>;
    public var animationMap__: h3d.mat.Texture;
    public var animationParams__: Array<h3d.Vector>;
    public var glowColorFactor__: Float;

    public function new(glowDatas: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>) {
        this.glowColorFactor__ = 0.0;
        this.animationParams__ = new Array();
        this.power__ = new Array();
        this.outerColors__ = new Array();
        this.innerColors__ = new Array();
        this.colorKeys__ = new Array();
        this.colorsCount__ = 0;
        super();
        this.glowColorFactor__ = 1.0;
        this.setGlowDatas(glowDatas);
        this.priority = 29;
    }

    public function getGlowData(index: Int): { @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; } {
        if (index >= this.colorsCount__) {
            tool.log.LogUtils.logError('Out of bounds index $index for glow shader with colors count ${this.colorsCount__}', cast { fileName: "src/shader/GlowKey.hx", lineNumber: 73, className: "shader.GlowKey", methodName: "getGlowData" });
            return cast { inner: 0 };
        }
        var var15: h3d.Vector = this.colorKeys__[index];
        var w2: Float = var15.w;
        var var21: Float;
        if (w2 < 0.0) {
            var21 = 0.0;
        } else {
            if (w2 > 1.0) {
                var21 = 1.0;
            } else {
                var21 = w2;
            }
        }
        var var110: Int = Std.int(var21 * 255.0 + 0.499) << 24;
        var x2: Float = var15.x;
        var var25: Float;
        if (x2 < 0.0) {
            var25 = 0.0;
        } else {
            if (x2 > 1.0) {
                var25 = 1.0;
            } else {
                var25 = x2;
            }
        }
        var var116: Int = var110 | Std.int(var25 * 255.0 + 0.499) << 16;
        var y2: Float = var15.y;
        var var31: Float;
        if (y2 < 0.0) {
            var31 = 0.0;
        } else {
            if (y2 > 1.0) {
                var31 = 1.0;
            } else {
                var31 = y2;
            }
        }
        var var123: Int = var116 | Std.int(var31 * 255.0 + 0.499) << 8;
        var z2: Float = var15.z;
        var var36: Float;
        if (z2 < 0.0) {
            var36 = 0.0;
        } else {
            if (z2 > 1.0) {
                var36 = 1.0;
            } else {
                var36 = z2;
            }
        }
        var var39: Null<Int> = -16777216 ^ (var123 | Std.int(var36 * 255.0 + 0.499));
        var var18: h3d.Vector = this.innerColors__[index];
        var w3: Float = var18.w;
        var var43: Float;
        if (w3 < 0.0) {
            var43 = 0.0;
        } else {
            if (w3 > 1.0) {
                var43 = 1.0;
            } else {
                var43 = w3;
            }
        }
        var var141: Int = Std.int(var43 * 255.0 + 0.499) << 24;
        var x3: Float = var18.x;
        var var47: Float;
        if (x3 < 0.0) {
            var47 = 0.0;
        } else {
            if (x3 > 1.0) {
                var47 = 1.0;
            } else {
                var47 = x3;
            }
        }
        var var148: Int = var141 | Std.int(var47 * 255.0 + 0.499) << 16;
        var y3: Float = var18.y;
        var var52: Float;
        if (y3 < 0.0) {
            var52 = 0.0;
        } else {
            if (y3 > 1.0) {
                var52 = 1.0;
            } else {
                var52 = y3;
            }
        }
        var var155: Int = var148 | Std.int(var52 * 255.0 + 0.499) << 8;
        var z3: Float = var18.z;
        var var57: Float;
        if (z3 < 0.0) {
            var57 = 0.0;
        } else {
            if (z3 > 1.0) {
                var57 = 1.0;
            } else {
                var57 = z3;
            }
        }
        var var162: Int = -16777216 ^ (var155 | Std.int(var57 * 255.0 + 0.499));
        var var40: h3d.Vector = this.outerColors__[index];
        var w4: Float = var40.w;
        var var63: Float;
        if (w4 < 0.0) {
            var63 = 0.0;
        } else {
            if (w4 > 1.0) {
                var63 = 1.0;
            } else {
                var63 = w4;
            }
        }
        var var173: Int = Std.int(var63 * 255.0 + 0.499) << 24;
        var x4: Float = var40.x;
        var var67: Float;
        if (x4 < 0.0) {
            var67 = 0.0;
        } else {
            if (x4 > 1.0) {
                var67 = 1.0;
            } else {
                var67 = x4;
            }
        }
        var var179: Int = var173 | Std.int(var67 * 255.0 + 0.499) << 16;
        var y4: Float = var40.y;
        var var73: Float;
        if (y4 < 0.0) {
            var73 = 0.0;
        } else {
            if (y4 > 1.0) {
                var73 = 1.0;
            } else {
                var73 = y4;
            }
        }
        var var186: Int = var179 | Std.int(var73 * 255.0 + 0.499) << 8;
        var z4: Float = var40.z;
        var var78: Float;
        if (z4 < 0.0) {
            var78 = 0.0;
        } else {
            if (z4 > 1.0) {
                var78 = 1.0;
            } else {
                var78 = z4;
            }
        }
        var var197: { @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; } = cast { key: var39, inner: var162, outer: -16777216 ^ (var186 | Std.int(var78 * 255.0 + 0.499)), power: this.power__[index].x };
        if (this.animationParams__[index].w > 0.0) {
            var197.animationTextureMask = this.animationMap__;
            var197.animationSpeed = this.animationParams__[index].z;
            var197.animationIntensity = this.animationParams__[index].w;
            var197.animationScale = new h3d.Vector(this.animationParams__[index].x, this.animationParams__[index].y);
        }
        return var197;
    }

    public function getGlowDatas(): Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> {
        var glowDatas: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = ([] : Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>);
        var colorsCount__2: Int = this.colorsCount__;
        for (i in 0...colorsCount__2) {
            var var11: h3d.Vector;
            var11 = this.colorKeys__[i];
            var w2: Float;
            w2 = var11.w;
            var var17: Float;
            if (w2 < 0.0) {
                var17 = 0.0;
            } else {
                if (w2 > 1.0) {
                    var17 = 1.0;
                } else {
                    var17 = w2;
                }
            }
            var var8: Int;
            var8 = Std.int(var17 * 255.0 + 0.499);
            var x2: Float;
            x2 = var11.x;
            var var21: Float;
            if (x2 < 0.0) {
                var21 = 0.0;
            } else {
                if (x2 > 1.0) {
                    var21 = 1.0;
                } else {
                    var21 = x2;
                }
            }
            var var100: Int;
            var100 = var8 << 24 | Std.int(var21 * 255.0 + 0.499) << 16;
            var y2: Float;
            y2 = var11.y;
            var var27: Float;
            if (y2 < 0.0) {
                var27 = 0.0;
            } else {
                if (y2 > 1.0) {
                    var27 = 1.0;
                } else {
                    var27 = y2;
                }
            }
            var var105: Int;
            var105 = Std.int(var27 * 255.0 + 0.499);
            var z2: Float;
            z2 = var11.z;
            var var32: Float;
            if (z2 < 0.0) {
                var32 = 0.0;
            } else {
                if (z2 > 1.0) {
                    var32 = 1.0;
                } else {
                    var32 = z2;
                }
            }
            var var35: Null<Int>;
            var35 = -16777216 ^ (var100 | var105 << 8 | Std.int(var32 * 255.0 + 0.499));
            var var14: h3d.Vector;
            var14 = this.innerColors__[i];
            var w3: Float;
            w3 = var14.w;
            var var39: Float;
            if (w3 < 0.0) {
                var39 = 0.0;
            } else {
                if (w3 > 1.0) {
                    var39 = 1.0;
                } else {
                    var39 = w3;
                }
            }
            var var123: Int;
            var123 = Std.int(var39 * 255.0 + 0.499);
            var x3: Float;
            x3 = var14.x;
            var var43: Float;
            if (x3 < 0.0) {
                var43 = 0.0;
            } else {
                if (x3 > 1.0) {
                    var43 = 1.0;
                } else {
                    var43 = x3;
                }
            }
            var var132: Int;
            var132 = var123 << 24 | Std.int(var43 * 255.0 + 0.499) << 16;
            var y3: Float;
            y3 = var14.y;
            var var48: Float;
            if (y3 < 0.0) {
                var48 = 0.0;
            } else {
                if (y3 > 1.0) {
                    var48 = 1.0;
                } else {
                    var48 = y3;
                }
            }
            var var139: Int;
            var139 = var132 | Std.int(var48 * 255.0 + 0.499) << 8;
            var z3: Float;
            z3 = var14.z;
            var var53: Float;
            if (z3 < 0.0) {
                var53 = 0.0;
            } else {
                if (z3 > 1.0) {
                    var53 = 1.0;
                } else {
                    var53 = z3;
                }
            }
            var var146: Int;
            var146 = -16777216 ^ (var139 | Std.int(var53 * 255.0 + 0.499));
            var var36: h3d.Vector;
            var36 = this.outerColors__[i];
            var w4: Float;
            w4 = var36.w;
            var var59: Float;
            if (w4 < 0.0) {
                var59 = 0.0;
            } else {
                if (w4 > 1.0) {
                    var59 = 1.0;
                } else {
                    var59 = w4;
                }
            }
            var var155: Int;
            var155 = Std.int(var59 * 255.0 + 0.499);
            var x4: Float;
            x4 = var36.x;
            var var63: Float;
            if (x4 < 0.0) {
                var63 = 0.0;
            } else {
                if (x4 > 1.0) {
                    var63 = 1.0;
                } else {
                    var63 = x4;
                }
            }
            var var163: Int;
            var163 = var155 << 24 | Std.int(var63 * 255.0 + 0.499) << 16;
            var y4: Float;
            y4 = var36.y;
            var var69: Float;
            if (y4 < 0.0) {
                var69 = 0.0;
            } else {
                if (y4 > 1.0) {
                    var69 = 1.0;
                } else {
                    var69 = y4;
                }
            }
            var var168: Int;
            var168 = Std.int(var69 * 255.0 + 0.499);
            var z4: Float;
            z4 = var36.z;
            var var74: Float;
            if (z4 < 0.0) {
                var74 = 0.0;
            } else {
                if (z4 > 1.0) {
                    var74 = 1.0;
                } else {
                    var74 = z4;
                }
            }
            var var80: { @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; };
            var80 = cast { key: var35, inner: var146, outer: -16777216 ^ (var163 | var168 << 8 | Std.int(var74 * 255.0 + 0.499)), power: this.power__[i].x };
            if (this.animationParams__[i].w > 0.0) {
                var80.animationTextureMask = this.animationMap__;
                var80.animationSpeed = this.animationParams__[i].z;
                var80.animationIntensity = this.animationParams__[i].w;
                var80.animationScale = new h3d.Vector(this.animationParams__[i].x, this.animationParams__[i].y);
            }
            glowDatas.push(var80);
        }
        return glowDatas;
    }

    public function setGlowData(index: Int, glowData: { @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }): Void {
        this.applyGlowData(index, glowData);
    }

    public function setGlowDatas(glowDatas: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>): Void {
        if (glowDatas == null) {
            this.colorsCount__ = 0;
            return;
        }
        if (glowDatas.length > GlowKey.MAX_COUNT) {
            tool.log.LogUtils.logError("Trying to set too many colors data. Keeping only the " + GlowKey.MAX_COUNT + " first.", cast { fileName: "src/shader/GlowKey.hx", lineNumber: 101, className: "shader.GlowKey", methodName: "setGlowDatas" });
            var slice2: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = glowDatas.slice(0, GlowKey.MAX_COUNT);
            glowDatas = slice2;
        }
        this.colorsCount__ = glowDatas.length;
        this.constModified = true;
        this.animated__ = false;
        for (i in 0...this.colorsCount__) {
            var glowData: { @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; };
            glowData = glowDatas[i];
            this.applyGlowData(i, glowData);
        }
    }

    public function applyGlowData(i: Int, glowData: { @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }): Void {
        var var4: Bool = glowData.key == null;
        if (var4) {
            glowData.key = GlowKey.DEFAULT_KEY;
        }
        var var52: Bool = glowData.outer == null;
        if (var52) {
            glowData.outer = glowData.inner;
        }
        if (glowData.power == null) {
            glowData.power = 1.0;
        }
        if (glowData.animationTextureMask != null) {
            glowData.animationTextureMask.set_wrap(h3d.mat.Wrap.Repeat);
            if (glowData.animationScale == null) {
                glowData.animationScale = new h3d.Vector(3.0 / glowData.animationTextureMask.width, 3.0 / glowData.animationTextureMask.height);
            }
        }
        if (glowData.animationSpeed == null) {
            glowData.animationSpeed = 0.15;
        }
        if (glowData.animationIntensity == null) {
            glowData.animationIntensity = 1.0;
        }
        var glowDataKey: Int = cast(glowData.key, Int);
        glowData.key = -16777216 | glowDataKey;
        var glowDataInner: Int = glowData.inner;
        glowData.inner = -16777216 | glowDataInner;
        var glowDataOuter: Int = cast(glowData.outer, Int);
        glowData.outer = -16777216 | glowDataOuter;
        var glowDataKey2: Int = cast(glowData.key, Int);
        var colorKeys__2: Array<h3d.Vector> = cast this.colorKeys__;
        var vector: h3d.Vector = new h3d.Vector((glowDataKey2 >> 16 & 255) * 0.00392156862745098, (glowDataKey2 >> 8 & 255) * 0.00392156862745098, (glowDataKey2 & 255) * 0.00392156862745098, (glowDataKey2 >>> 24) * 0.00392156862745098);
        colorKeys__2[i] = vector;
        var glowDataInner2: Int = glowData.inner;
        var innerColors__2: Array<h3d.Vector> = cast this.innerColors__;
        var vector2: h3d.Vector = new h3d.Vector((glowDataInner2 >> 16 & 255) * 0.00392156862745098, (glowDataInner2 >> 8 & 255) * 0.00392156862745098, (glowDataInner2 & 255) * 0.00392156862745098, (glowDataInner2 >>> 24) * 0.00392156862745098);
        innerColors__2[i] = vector2;
        var glowDataOuter2: Int = cast(glowData.outer, Int);
        var outerColors__2: Array<h3d.Vector> = cast this.outerColors__;
        var vector3: h3d.Vector = new h3d.Vector((glowDataOuter2 >> 16 & 255) * 0.00392156862745098, (glowDataOuter2 >> 8 & 255) * 0.00392156862745098, (glowDataOuter2 & 255) * 0.00392156862745098, (glowDataOuter2 >>> 24) * 0.00392156862745098);
        outerColors__2[i] = vector3;
        var power__2: Array<h3d.Vector> = cast this.power__;
        var vector4: h3d.Vector = new h3d.Vector(glowData.power);
        power__2[i] = vector4;
        var animationParams__2: Array<h3d.Vector> = cast this.animationParams__;
        var vector5: h3d.Vector = new h3d.Vector(cast 0, cast 0, cast 0, cast 0);
        animationParams__2[i] = vector5;
        if (glowData != null && glowData.animationTextureMask != null) {
            this.constModified = true;
            this.animated__ = true;
            this.animationMap__ = glowData.animationTextureMask;
            this.animationParams__[i].z = cast(glowData.animationSpeed, Float);
            this.animationParams__[i].w = cast(glowData.animationIntensity, Float);
            this.animationParams__[i].x = glowData.animationScale.x;
            this.animationParams__[i].y = glowData.animationScale.y;
        }
    }

    public function hasColorData(glowData: { @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }): Bool {
        var var3: Bool = glowData.key == null;
        if (var3) {
            glowData.key = GlowKey.DEFAULT_KEY;
        }
        var var71: Bool = glowData.outer == null;
        if (var71) {
            glowData.outer = glowData.inner;
        }
        if (glowData.power == null) {
            glowData.power = 1.0;
        }
        if (glowData.animationTextureMask != null) {
            glowData.animationTextureMask.set_wrap(h3d.mat.Wrap.Repeat);
            if (glowData.animationScale == null) {
                glowData.animationScale = new h3d.Vector(3.0 / glowData.animationTextureMask.width, 3.0 / glowData.animationTextureMask.height);
            }
        }
        if (glowData.animationSpeed == null) {
            glowData.animationSpeed = 0.15;
        }
        if (glowData.animationIntensity == null) {
            glowData.animationIntensity = 1.0;
        }
        var glowDataKey: Int = cast(glowData.key, Int);
        glowData.key = -16777216 | glowDataKey;
        var glowDataInner: Int = glowData.inner;
        glowData.inner = -16777216 | glowDataInner;
        var glowDataOuter: Int = cast(glowData.outer, Int);
        glowData.outer = -16777216 | glowDataOuter;
        var colorsCount__2: Int = this.colorsCount__;
        for (i in 0...colorsCount__2) {
            var var102: h3d.Vector;
            var102 = this.colorKeys__[i];
            var w2: Float;
            w2 = var102.w;
            var var29: Float;
            if (w2 < 0.0) {
                var29 = 0.0;
            } else {
                if (w2 > 1.0) {
                    var29 = 1.0;
                } else {
                    var29 = w2;
                }
            }
            var var21: Int;
            var21 = Std.int(var29 * 255.0 + 0.499);
            var x2: Float;
            x2 = var102.x;
            var var33: Float;
            if (x2 < 0.0) {
                var33 = 0.0;
            } else {
                if (x2 > 1.0) {
                    var33 = 1.0;
                } else {
                    var33 = x2;
                }
            }
            var var35: Int;
            var35 = Std.int(var33 * 255.0 + 0.499);
            var y2: Float;
            y2 = var102.y;
            var var39: Float;
            if (y2 < 0.0) {
                var39 = 0.0;
            } else {
                if (y2 > 1.0) {
                    var39 = 1.0;
                } else {
                    var39 = y2;
                }
            }
            var var119: Int;
            var119 = Std.int(var39 * 255.0 + 0.499);
            var z2: Float;
            z2 = var102.z;
            var var44: Float;
            if (z2 < 0.0) {
                var44 = 0.0;
            } else {
                if (z2 > 1.0) {
                    var44 = 1.0;
                } else {
                    var44 = z2;
                }
            }
            var var130: Bool;
            var130 = var21 << 24 | var35 << 16 | var119 << 8 | Std.int(var44 * 255.0 + 0.499) == glowData.key;
            var var65: Bool;
            if (var130) {
                var var26: h3d.Vector;
                var26 = this.innerColors__[i];
                var w3: Float;
                w3 = var26.w;
                var var48: Float;
                if (w3 < 0.0) {
                    var48 = 0.0;
                } else {
                    if (w3 > 1.0) {
                        var48 = 1.0;
                    } else {
                        var48 = w3;
                    }
                }
                var var141: Int;
                var141 = Std.int(var48 * 255.0 + 0.499) << 24;
                var x3: Float;
                x3 = var26.x;
                var var52: Float;
                if (x3 < 0.0) {
                    var52 = 0.0;
                } else {
                    if (x3 > 1.0) {
                        var52 = 1.0;
                    } else {
                        var52 = x3;
                    }
                }
                var var147: Int;
                var147 = var141 | Std.int(var52 * 255.0 + 0.499) << 16;
                var y3: Float;
                y3 = var26.y;
                var var58: Float;
                if (y3 < 0.0) {
                    var58 = 0.0;
                } else {
                    if (y3 > 1.0) {
                        var58 = 1.0;
                    } else {
                        var58 = y3;
                    }
                }
                var var154: Int;
                var154 = var147 | Std.int(var58 * 255.0 + 0.499) << 8;
                var z3: Float;
                z3 = var26.z;
                var var63: Float;
                if (z3 < 0.0) {
                    var63 = 0.0;
                } else {
                    if (z3 > 1.0) {
                        var63 = 1.0;
                    } else {
                        var63 = z3;
                    }
                }
                var65 = var154 | Std.int(var63 * 255.0 + 0.499) == glowData.inner;
            } else {
                var65 = false;
            }
            var var66: Bool;
            if (var65) {
                var var164: h3d.Vector;
                var164 = this.outerColors__[i];
                var w4: Float;
                w4 = var164.w;
                var var170: Float;
                if (w4 < 0.0) {
                    var170 = 0.0;
                } else {
                    if (w4 > 1.0) {
                        var170 = 1.0;
                    } else {
                        var170 = w4;
                    }
                }
                var var177: Int;
                var177 = Std.int(var170 * 255.0 + 0.499) << 24;
                var x4: Float;
                x4 = var164.x;
                var var181: Float;
                if (x4 < 0.0) {
                    var181 = 0.0;
                } else {
                    if (x4 > 1.0) {
                        var181 = 1.0;
                    } else {
                        var181 = x4;
                    }
                }
                var var189: Int;
                var189 = var177 | Std.int(var181 * 255.0 + 0.499) << 16;
                var y4: Float;
                y4 = var164.y;
                var var193: Float;
                if (y4 < 0.0) {
                    var193 = 0.0;
                } else {
                    if (y4 > 1.0) {
                        var193 = 1.0;
                    } else {
                        var193 = y4;
                    }
                }
                var var201: Int;
                var201 = var189 | Std.int(var193 * 255.0 + 0.499) << 8;
                var z4: Float;
                z4 = var164.z;
                var var205: Float;
                if (z4 < 0.0) {
                    var205 = 0.0;
                } else {
                    if (z4 > 1.0) {
                        var205 = 1.0;
                    } else {
                        var205 = z4;
                    }
                }
                var66 = var201 | Std.int(var205 * 255.0 + 0.499) == glowData.outer;
            } else {
                var66 = false;
            }
            if (var66) {
                if (this.power__[i].x == glowData.power) {
                    return true;
                }
            }
        }
        return false;
    }

    public override function updateConstants(globals: hxsl.Globals): Void {
        this.constBits = 0;
        if (this.animated__) {
            this.constBits = this.constBits | 1;
        }
        super.updateConstantsFinal(globals);
    }

    public override function getParamValue(index: Int): Dynamic {
        switch (index) {
            case 0:
                return this.animated__;
            case 1:
                return this.colorsCount__;
            case 2:
                return this.colorKeys__;
            case 3:
                return this.innerColors__;
            case 4:
                return this.outerColors__;
            case 5:
                return this.power__;
            case 6:
                return this.animationMap__;
            case 7:
                return this.animationParams__;
            case 8:
                return this.glowColorFactor__;
            default:
                return null;
        }
    }

    public override function getParamFloatValue(index: Int): Float {
        if (index == 8) {
            return this.glowColorFactor__;
        }
        return 0.0;
    }
}
