// This file has been completely decompiled.
package tool;

import shader.Base2d;
import shader.ShaderCacheErrorManager;

class ShaderTool {
    public static function getErrorDataFromRuntimeShader(r: hxsl.RuntimeShader): { var missingCombinationLiteral: String; var shaderLinker: String; var timestamp: Float; } {
        var shaderInstancesData: Array<{ var bits: Int; var shader: hxsl.SharedShader; }> = ([] : Array<{ var bits: Int; var shader: hxsl.SharedShader; }>);
        for (var9 in r.spec.instances) {
            shaderInstancesData.push({ bits: var9.bits, shader: var9.shader });
        }
        return tool.ShaderTool.getShaderCacheErrorData(shaderInstancesData);
    }

    public static function getErrorDataFromShaderList(shaderList: hxsl.ShaderList): { var missingCombinationLiteral: String; var shaderLinker: String; var timestamp: Float; } {
        var shaders: Array<hxsl.Shader> = ([] : Array<hxsl.Shader>);
        while (shaderList != null) {
            var shaderListS: hxsl.Shader = shaderList.s;
            shaders.push(shaderList.s);
            shaderList = shaderList.next;
        }
        var shaderInstancesData: Array<{ var bits: Int; var shader: hxsl.SharedShader; }> = ([] : Array<{ var bits: Int; var shader: hxsl.SharedShader; }>);
        for (var21 in shaders) {
            shaderInstancesData.push({ bits: var21.constBits, shader: var21.shader });
        }
        return tool.ShaderTool.getShaderCacheErrorData(shaderInstancesData);
    }

    public static function createBase2dShader(): Base2d {
        var base2dShader: Base2d = new Base2d();
        base2dShader.flipY__ = (h3d.Engine.CURRENT.driver.hasFeature(h3d.impl.Feature.BottomLeftCoords) ? 1.0 : 0.0);
        base2dShader.setPriority(100);
        base2dShader.zValue__ = 0.0;
        return base2dShader;
    }

    public static function createFallbackShaderList(shaderLinker: hxsl.Shader): hxsl.ShaderList {
        var baseShader: Base2d = tool.ShaderTool.createBase2dShader();
        baseShader.constModified = true;
        baseShader.isRelative__ = true;
        baseShader.updateConstants(null);
        var baseShaderList: hxsl.ShaderList = new hxsl.ShaderList(baseShader, null);
        return new hxsl.ShaderList(shaderLinker, baseShaderList);
    }

    public static function getShaderCacheErrorData(shaderInstances: Array<{ var bits: Int; var shader: hxsl.SharedShader; }>): { var missingCombinationLiteral: String; var shaderLinker: String; var timestamp: Float; } {
        var missingCombinationStringBuf: StringBuf = new StringBuf();
        var shaderLinker: String = "" + ShaderCacheErrorManager.SHADER_LINKER_SYMBOL + "_undefined";
        var shaderInstance: { var bits: Int; var shader: hxsl.SharedShader; } = null;
        var var7: Array<Int> = ([] : Array<Int>);
        var7[29] = cast(null, Int);
        var bitsArray: Array<Int> = var7;
        var currentShaderConst: hxsl.SharedShader.ShaderConst = null;
        var shaderInstancesLength: Int = shaderInstances.length;
        for (i in 0...shaderInstancesLength) {
            var var17: { var bits: Int; var shader: hxsl.SharedShader; };
            var17 = shaderInstances[i];
            shaderInstance = var17;
            var shaderInstanceShader: hxsl.SharedShader;
            shaderInstanceShader = shaderInstance.shader;
            var shaderData: { var funs: Array<{ var args: Array<CrashlinkStructs.Rec179>; var expr: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }; var kind: hxsl.FunctionKind; var ref: CrashlinkStructs.Rec179; var ret: hxsl.Type; }>; var name: String; var vars: Array<CrashlinkStructs.Rec179>; };
            shaderData = shaderInstance.shader.data;
            var name2: String;
            name2 = shaderData.name;
            if (shaderData.name.indexOf(ShaderCacheErrorManager.SHADER_LINKER_SYMBOL, null) != -1) {
                shaderLinker = var17.shader.data.name;
            } else {
                for (i1 in 0...30) {
                    bitsArray[i1] = shaderInstance.bits >> i1 & 1;
                }
                missingCombinationStringBuf.add("" + shaderInstance.shader.data.name);
                if (shaderInstance.shader.consts != null) {
                    missingCombinationStringBuf.add("(");
                    currentShaderConst = shaderInstance.shader.consts;
                    while (currentShaderConst != null) {
                        var currentShaderConstV: CrashlinkStructs.Rec179;
                        currentShaderConstV = currentShaderConst.v;
                        var var68: String;
                        var68 = "" + currentShaderConst.v.name + "=";
                        var shaderValueLiteral: String;
                        shaderValueLiteral = tool.ShaderTool.getShaderValueLiteral(bitsArray, currentShaderConst);
                        missingCombinationStringBuf.add(var68 + shaderValueLiteral);
                        var currentShaderConstNext: hxsl.SharedShader.ShaderConst;
                        currentShaderConstNext = currentShaderConst.next;
                        currentShaderConst = currentShaderConst.next;
                        if (currentShaderConst != null) {
                            missingCombinationStringBuf.add(",");
                        }
                    }
                    missingCombinationStringBuf.add(")");
                } else {
                    missingCombinationStringBuf.add("()");
                }
                if (i < shaderInstances.length - 1) {
                    missingCombinationStringBuf.add(" + ");
                }
            }
        }
        return { shaderLinker: shaderLinker, missingCombinationLiteral: missingCombinationStringBuf.toString(), timestamp: Date.now().getTime() };
    }

    public static function getShaderValueLiteral(bitsArray: Array<Int>, shaderConst: hxsl.SharedShader.ShaderConst): String {
        var paramValueLiteral: String = "undefined";
        var var4: Int = Type.enumIndex(shaderConst.v.type);
        switch (var4) {
            case 1:
                var paramValue: Int = 0;
                var shaderConstBits: Int = shaderConst.bits;
                for (i in shaderConst.pos...shaderConstBits) {
                    var var15: Int;
                    var15 = Std.int(Math.pow(2.0, i));
                    paramValue += bitsArray[i] * var15;
                }
                paramValueLiteral = Std.string(paramValue);
            case 2:
                paramValueLiteral = (bitsArray[shaderConst.pos] == 1 ? "true" : "false");
            default:
                tool.log.LogUtils.logError("Unsupported type " + Std.string(shaderConst.v.type) + " for shader const param deserialization", cast { fileName: "src/tool/ShaderTool.hx", lineNumber: 145, className: "tool.ShaderTool", methodName: "getShaderValueLiteral" });
        }
        return paramValueLiteral;
    }
}
