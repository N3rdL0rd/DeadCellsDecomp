// This file has been completely decompiled.
package tool;

class TraceUtils {
    public static function extractExceptionInfos(ex: Dynamic): { var message: String; var stack: String; } {
        var var4: String = null;
        var var1: String = haxe.CallStack.toString(haxe.CallStack.exceptionStack());
        try {
            var4 = Std.string(ex);
        } catch (var3:Dynamic) {
            var4 = "Unable to read exception";
        }
        return { stack: var1, message: var4 };
    }

    public static function logWithException(ex: Dynamic, msg: String, ?pos: haxe.PosInfos): Void {
        var exceptionInfos: { var message: String; var stack: String; } = tool.TraceUtils.extractExceptionInfos(ex);
        tool.log.LogUtils.logFatal(msg, pos);
        tool.log.LogUtils.logFatal('${exceptionInfos.message} \n ${exceptionInfos.stack}', pos);
    }

    public static function traceWithException(ex: Dynamic, msg: String, ?pos: haxe.PosInfos): Void {
        var exceptionInfos: { var message: String; var stack: String; } = tool.TraceUtils.extractExceptionInfos(ex);
    }
}
