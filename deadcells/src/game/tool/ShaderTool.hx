// This file has been completely decompiled.
package tool;

import shader.Base2d;
import shader.ShaderCacheErrorManager;

class ShaderTool {
    public static function getErrorDataFromRuntimeShader(r: hxsl.RuntimeShader): { var missingCombinationLiteral: String; var shaderLinker: String; var timestamp: Float; } {
        var shaderInstancesData: Array<{ var bits: Int; var shader: hxsl.SharedShader; }> = ([] : Array<{ var bits: Int; var shader: hxsl.SharedShader; }>);
        for (instance in r.spec.instances) {
            shaderInstancesData.push({ bits: instance.bits, shader: instance.shader });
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
        for (shader2 in shaders) {
            shaderInstancesData.push({ bits: shader2.constBits, shader: shader2.shader });
        }
        return tool.ShaderTool.getShaderCacheErrorData(shaderInstancesData);
    }

    public static function createBase2dShader(): Base2d {
        var base2dShader: Base2d = new Base2d();
        base2dShader.flipY = (h3d.Engine.CURRENT.driver.hasFeature(h3d.impl.Driver.Feature.BottomLeftCoords) ? 1.0 : 0.0);
        base2dShader.setPriority(100);
        base2dShader.zValue__ = 0.0;
        return base2dShader;
    }

    public static function createFallbackShaderList(shaderLinker: hxsl.Shader): hxsl.ShaderList {
        var baseShader: Base2d = tool.ShaderTool.createBase2dShader();
        baseShader.isRelative = true;
        baseShader.updateConstants(null);
        var baseShaderList: hxsl.ShaderList = new hxsl.ShaderList(baseShader, null);
        return new hxsl.ShaderList(shaderLinker, baseShaderList);
    }

    public static function getShaderCacheErrorData(shaderInstances: Array<{ var bits: Int; var shader: hxsl.SharedShader; }>): { var missingCombinationLiteral: String; var shaderLinker: String; var timestamp: Float; } {
        var missingCombinationStringBuf: StringBuf = new StringBuf();
        var shaderLinker: String = "" + ShaderCacheErrorManager.SHADER_LINKER_SYMBOL + "_undefined";
        var shaderInstance: { var bits: Int; var shader: hxsl.SharedShader; } = null;
        var bitsArray2: Array<Int> = ([] : Array<Int>);
        bitsArray2[29] = cast(null, Int);
        var bitsArray: Array<Int> = bitsArray2;
        var currentShaderConst: hxsl.SharedShader.ShaderConst;
        var shaderInstancesLength: Int = shaderInstances.length;
        for (i in 0...shaderInstancesLength) {
            var shaderInstance2: { var bits: Int; var shader: hxsl.SharedShader; };
            shaderInstance2 = shaderInstances[i];
            shaderInstance = shaderInstance2;
            var shaderInstanceShader: hxsl.SharedShader;
            shaderInstanceShader = shaderInstance.shader;
            var shaderData: hxsl.Ast.ShaderData;
            shaderData = shaderInstance.shader.data;
            var name: String;
            name = shaderData.name;
            if (shaderData.name.indexOf(ShaderCacheErrorManager.SHADER_LINKER_SYMBOL, null) != -1) {
                shaderLinker = shaderInstance2.shader.data.name;
            } else {
                for (i in 0...30) {
                    bitsArray[i] = shaderInstance.bits >> i & 1;
                }
                missingCombinationStringBuf.add("" + shaderInstance.shader.data.name);
                if (shaderInstance.shader.consts != null) {
                    missingCombinationStringBuf.add("(");
                    currentShaderConst = shaderInstance.shader.consts;
                    while (currentShaderConst != null) {
                        var currentShaderConstV: hxsl.Ast.TVar;
                        currentShaderConstV = currentShaderConst.v;
                        missingCombinationStringBuf.add("" + currentShaderConst.v.name + "=" + tool.ShaderTool.getShaderValueLiteral(bitsArray, currentShaderConst));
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
        var enumIndex: Int = Type.enumIndex(shaderConst.v.type);
        switch (enumIndex) {
            case 1:
                var paramValue: Int = 0;
                var shaderConstBits: Int = shaderConst.bits;
                for (i in shaderConst.pos...shaderConstBits) {
                    var n: Int;
                    n = Std.int(Math.pow(2.0, i));
                    paramValue += bitsArray[i] * n;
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
