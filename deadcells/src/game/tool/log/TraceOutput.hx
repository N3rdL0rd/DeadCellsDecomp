// This file has been completely decompiled.
package tool.log;

class TraceOutput implements tool.log.ILogOutput {
    public var minSeverity: tool.log.Severity;

    public function new(data: { var minSeverity: String; }) {
        var createEnum2: Dynamic = Type.createEnum(tool.log.Severity, data.minSeverity, null);
        this.minSeverity = createEnum2;
    }

    public function receiveLog(logEntry: { var date: Date; var pos: haxe.PosInfos; var severity: tool.log.Severity; var text: String; }): Void {
        if (Type.enumIndex(logEntry.severity) < Type.enumIndex(this.minSeverity)) {
            return;
        }
        haxe.Log.trace('${Std.string(logEntry.severity)} : ${logEntry.text}', logEntry.pos);
    }
}
