// This file has been completely decompiled.
package tool.log;

import tool.log.LogUtils.LogEntry;

typedef TraceOutputConfig = {
    var minSeverity: String;
}

class TraceOutput implements tool.log.ILogOutput {
    public var minSeverity: tool.log.Severity;

    public function new(data: TraceOutputConfig) {
        var createEnum: Dynamic = Type.createEnum(tool.log.Severity, data.minSeverity, null);
        this.minSeverity = createEnum;
    }

    public function receiveLog(logEntry: LogEntry): Void {
        if (Type.enumIndex(logEntry.severity) < Type.enumIndex(this.minSeverity)) {
            return;
        }
        haxe.Log.trace('${Std.string(logEntry.severity)} : ${logEntry.text}', logEntry.pos);
    }
}
