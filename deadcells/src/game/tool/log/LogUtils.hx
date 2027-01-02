// This file has been completely decompiled.
package tool.log;

typedef LogConfig = {
    var minSeverity: String;
    var outputsData: Array<LogOutputConfig>;
}

typedef LogOutputConfig = {
    var configData: Dynamic;
    var kind: String;
}

typedef LogOutput = {
    function receiveLog(logEntry: LogEntry): Void;
}

typedef LogEntry = {
    var date: Date;
    var pos: haxe.PosInfos;
    var severity: tool.log.Severity;
    var text: String;
}

class LogUtils {
    public static var registeredOutputs: haxe.ds.StringMap<Class<Dynamic>> = new haxe.ds.StringMap();
    public static var outputs: haxe.ds.StringMap<Dynamic>;
    public static var minSeverity: tool.log.Severity;

    public static function init(outputData: LogConfig): Void {
        if (outputData == null) {
            outputData = getDefaultConfigData();
        }
        registerOutputType(tool.log.BufferedFileOutput);
        registerOutputType(tool.log.TraceOutput);
        var minSeverityLiteral: String = "WARNING";
        if (outputData.minSeverity != null && Std.is(outputData.minSeverity, String)) {
            minSeverityLiteral = outputData.minSeverity;
        }
        minSeverity = Type.createEnum(tool.log.Severity, minSeverityLiteral, null);
        initOutputs(outputData);
    }

    public static function initOutputs(data: LogConfig): Void {
        outputs = new haxe.ds.StringMap<Dynamic>();
        if (data == null || data.outputsData == null) {
            return;
        }
        var dataOutputsData: Array<LogOutputConfig> = cast data.outputsData;
        for (outputData in dataOutputsData) {
            if (outputData == null || !registeredOutputs.exists(outputData.kind)) {
                continue;
            }
            var type: Class<Dynamic> = registeredOutputs.get(outputData.kind);
            var output: LogOutput = Type.createInstance(type, [outputData.configData]);
            outputs.set(getShortClassName(Type.getClassName(type)), output);
        }
    }

    public static function logTrace(text: String, ?pos: haxe.PosInfos): Void {
        log(text, tool.log.Severity.TRACE, pos);
    }

    public static function logDebug(text: String, ?pos: haxe.PosInfos): Void {
        log(text, tool.log.Severity.DEBUG, pos);
    }

    public static function logInformation(text: String, ?pos: haxe.PosInfos): Void {
        log(text, tool.log.Severity.INFORMATION, pos);
    }

    public static function logWarning(text: String, ?pos: haxe.PosInfos): Void {
        log(text, tool.log.Severity.WARNING, pos);
    }

    public static function logError(text: String, ?pos: haxe.PosInfos): Void {
        log(text, tool.log.Severity.ERROR, pos);
    }

    public static function logFatal(text: String, ?pos: haxe.PosInfos): Void {
        log(text, tool.log.Severity.FATAL, pos);
    }

    public static function log(text: String, severity: tool.log.Severity, ?pos: haxe.PosInfos): Void {
        if (text == null || minSeverity == null || Type.enumIndex(severity) < Type.enumIndex(minSeverity)) {
            return;
        }
        var logEntry: LogEntry = { text: text, severity: severity, date: Date.now(), pos: pos };
        var output: Iterator<LogOutput> = outputs.iterator();
        while (output.hasNext()) {
            var output: LogOutput = output.next();
            output.receiveLog(logEntry);
        }
    }

    public static function formatOutput(logEntry: LogEntry): String {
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

    public static function getOutput(outputType: Class<Dynamic>): Dynamic {
        var output: tool.log.ILogOutput = outputs.get(getShortClassName(Type.getClassName(outputType)));
        return output;
    }

    public static function registerOutputType(outputType: Class<Dynamic>): Void {
        registeredOutputs.set(getShortClassName(Type.getClassName(outputType)), outputType);
    }

    public static function getShortClassName(fullClassName: String): String {
        return fullClassName.substring(fullClassName.lastIndexOf(".", null) + 1, fullClassName.length);
    }

    public static function getDefaultConfigData(): LogConfig {
        return {
            minSeverity: "WARNING",
            outputsData: [
                { kind: "BufferedFileOutput", configData: { logDir: "logs/", logPrefix: "dead-cells", bufferSize: 100 } },
                { kind: "TraceOutput", configData: { minSeverity: "TRACE" } },
            ],
        };
    }
}
