// This file has been completely decompiled.
package tool.log;

import tool.GeomTypes.RgbColor;
import tool.log.LogUtils.LogEntry;

typedef DebugHudConfig = {
    var bgColor: RgbColor;
    var severityParameters: Array<SeverityColor>;
}

typedef SeverityColor = {
    var severity: String;
    var textColor: RgbColor;
}

typedef SeverityDisplay = {
    var count: Int;
    var textColor: Int;
}

class DebugHudOutput implements tool.log.ILogOutput {
    public var bgColor: Int;
    public var severityData: haxe.ds.EnumValueMap<Dynamic,Dynamic>;

    public function new(data: DebugHudConfig) {
        var bg = data.bgColor;
        this.bgColor = bg.r << 16 | bg.g << 8 | bg.b;
        this.severityData = new haxe.ds.EnumValueMap<Dynamic,Dynamic>();
        for (param in data.severityParameters) {
            var severity = Type.createEnum(tool.log.Severity, param.severity);
            var color = param.textColor;
            var textColor = color.r << 16 | color.g << 8 | color.b;
            this.severityData.set(severity, { textColor: textColor, count: 0 });
        }
    }

    public function receiveLog(logEntry: LogEntry): Void {
        if (!this.severityData.exists(logEntry.severity)) {
            return;
        }
        var get2: SeverityDisplay = this.severityData.get(logEntry.severity);
        get2.count++;
    }
}
