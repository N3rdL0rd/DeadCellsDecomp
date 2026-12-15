// This file has been completely decompiled.
package tool.log;

class LogUtils {

    public static var registeredOutputs: haxe.ds.StringMap<Class<Dynamic>> = new haxe.ds.StringMap();

    public static var outputs: haxe.ds.StringMap<Dynamic>;

    public static var minSeverity: tool.log.Severity;

    public static function init(outputData: { var minSeverity: String; var outputsData: Array<{ var configData: Dynamic; var kind: String; }>; }): Void {
        if (outputData == null) {
            outputData = tool.log.LogUtils.getDefaultConfigData();
        }
        tool.log.LogUtils.registerOutputType(tool.log.BufferedFileOutput);
        tool.log.LogUtils.registerOutputType(tool.log.TraceOutput);
        var minSeverityLiteral: String = "WARNING";
        if (outputData.minSeverity != null && Std.is(outputData.minSeverity, String)) {
            minSeverityLiteral = outputData.minSeverity;
        }
        tool.log.LogUtils.minSeverity = Type.createEnum(tool.log.Severity, minSeverityLiteral, null);
        tool.log.LogUtils.initOutputs(outputData);
    }

    public static function initOutputs(data: { var minSeverity: String; var outputsData: Array<{ var configData: Dynamic; var kind: String; }>; }): Void {
        var type: Class<Dynamic>;
        var output: { function receiveLog(a0: { var date: Date; var pos: haxe.PosInfos; var severity: tool.log.Severity; var text: String; }): Void; };
        tool.log.LogUtils.outputs = new haxe.ds.StringMap<Dynamic>();
        if (data == null || data.outputsData == null) {
            return;
        }
        var dataOutputsData: Array<{ var configData: Dynamic; var kind: String; }> = cast data.outputsData;
        for (outputData in dataOutputsData) {
            if (outputData == null || !tool.log.LogUtils.registeredOutputs.exists(outputData.kind)) {
                continue;
            }
            type = tool.log.LogUtils.registeredOutputs.get(outputData.kind);
            output = Type.createInstance(type, [outputData.configData]);
            tool.log.LogUtils.outputs.set(tool.log.LogUtils.getShortClassName(Type.getClassName(type)), output);
        }
    }

    public static function logTrace(text: String, ?pos: haxe.PosInfos): Void {
        tool.log.LogUtils.log(text, tool.log.Severity.TRACE, pos);
    }

    public static function logDebug(text: String, ?pos: haxe.PosInfos): Void {
        tool.log.LogUtils.log(text, tool.log.Severity.DEBUG, pos);
    }

    public static function logInformation(text: String, ?pos: haxe.PosInfos): Void {
        tool.log.LogUtils.log(text, tool.log.Severity.INFORMATION, pos);
    }

    public static function logWarning(text: String, ?pos: haxe.PosInfos): Void {
        tool.log.LogUtils.log(text, tool.log.Severity.WARNING, pos);
    }

    public static function logError(text: String, ?pos: haxe.PosInfos): Void {
        tool.log.LogUtils.log(text, tool.log.Severity.ERROR, pos);
    }

    public static function logFatal(text: String, ?pos: haxe.PosInfos): Void {
        tool.log.LogUtils.log(text, tool.log.Severity.FATAL, pos);
    }

    public static function log(text: String, severity: tool.log.Severity, ?pos: haxe.PosInfos): Void {
        if (text == null || tool.log.LogUtils.minSeverity == null || Type.enumIndex(severity) < Type.enumIndex(tool.log.LogUtils.minSeverity)) {
            return;
        }
        var logEntry: { var date: Date; var pos: haxe.PosInfos; var severity: tool.log.Severity; var text: String; } = { text: text, severity: severity, date: Date.now(), pos: pos };
        var output: { function hasNext(): Bool; function next(): { function receiveLog(a0: { var date: Date; var pos: haxe.PosInfos; var severity: tool.log.Severity; var text: String; }): Void; }; } = tool.log.LogUtils.outputs.iterator();
        while (output.hasNext()) {
            var output1: { function receiveLog(a0: { var date: Date; var pos: haxe.PosInfos; var severity: tool.log.Severity; var text: String; }): Void; } = output.next();
            output1.receiveLog(logEntry);
        }
    }

    public static function formatOutput(logEntry: { var date: Date; var pos: haxe.PosInfos; var severity: tool.log.Severity; var text: String; }): String {
        var buff: StringBuf = new StringBuf();
        buff.add('[${DateTools.format(logEntry.date, "%H:%M:%S")} ${Std.string(logEntry.severity)}] ');
        if (logEntry.pos != null) {
            buff.add('[${logEntry.pos.fileName}:${logEntry.pos.lineNumber} ${logEntry.pos.className}.${logEntry.pos.methodName}] ');
        } else {
            buff.add("[Could not read position]");
        }
        buff.add(logEntry.text);
        return buff.toString();
    }

    public static function getOutput(outputType: Class<Dynamic>): { function receiveLog(a0: Dynamic): Void; } {
        var output: { function receiveLog(a0: Dynamic): Void; } = cast tool.log.LogUtils.outputs.get(tool.log.LogUtils.getShortClassName(Type.getClassName(outputType)));
        return output;
    }

    public static function registerOutputType(outputType: Class<Dynamic>): Void {
        tool.log.LogUtils.registeredOutputs.set(tool.log.LogUtils.getShortClassName(Type.getClassName(outputType)), outputType);
    }

    public static function getShortClassName(fullClassName: String): String {
        return fullClassName.substring(fullClassName.lastIndexOf(".", null) + 1, fullClassName.length);
    }

    public static function getDefaultConfigData(): { var minSeverity: String; var outputsData: Array<{ var configData: Dynamic; var kind: String; }>; } {
        var var0: { var minSeverity: String; var outputsData: Array<{ var configData: Dynamic; var kind: String; }>; } = cast {};
        var0.minSeverity = "WARNING";
        var var3: hl.NativeArray<{ var configData: Dynamic; var kind: String; }> = new hl.NativeArray<{ var configData: Dynamic; var kind: String; }>(2);
        var3[0] = cast { kind: "BufferedFileOutput", configData: { logDir: "logs/", logPrefix: "dead-cells", bufferSize: 100 } };
        var3[1] = cast { kind: "TraceOutput", configData: { minSeverity: "TRACE" } };
        var0.outputsData = cast hl.types.ArrayObj.alloc(var3);
        return var0;
    }

}
