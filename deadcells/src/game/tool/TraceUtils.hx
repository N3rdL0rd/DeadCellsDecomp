// This file has been completely decompiled.
package tool;

class TraceUtils {
    public static function traceWithException(ex: Dynamic, msg: String, ?pos: haxe.PosInfos): Void {
        var exceptionInfos: { var message: String; var stack: String; } = tool.TraceUtils.extractExceptionInfos(ex);
    }

    public static function logWithException(ex: Dynamic, msg: String, ?pos: haxe.PosInfos): Void {
        var exceptionInfos: { var message: String; var stack: String; } = tool.TraceUtils.extractExceptionInfos(ex);
        tool.log.LogUtils.logFatal(msg, pos);
        tool.log.LogUtils.logFatal('${exceptionInfos.message} \n ${exceptionInfos.stack}', pos);
    }

    public static function extractExceptionInfos(ex: Dynamic): { var message: String; var stack: String; } {
        var ex2: String = null;
        var str: String = haxe.CallStack.toString(haxe.CallStack.exceptionStack());
        try {
            ex2 = Std.string(ex);
        } catch (var3:Dynamic) {
            ex2 = "Unable to read exception";
        }
        return { stack: str, message: ex2 };
    }
}
