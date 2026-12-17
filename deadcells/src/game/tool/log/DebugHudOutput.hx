// This file has been completely decompiled.
package tool.log;

class DebugHudOutput implements tool.log.ILogOutput {
    public var bgColor: Int;
    public var severityData: haxe.ds.EnumValueMap<Dynamic,Dynamic>;

    public function new(data: { var bgColor: { var b: Int; var g: Int; var r: Int; }; var severityParameters: Array<{ var severity: String; var textColor: { var b: Int; var g: Int; var r: Int; }; }>; }) {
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

    public function receiveLog(logEntry: { var date: Date; var pos: haxe.PosInfos; var severity: tool.log.Severity; var text: String; }): Void {
        if (!this.severityData.exists(logEntry.severity)) {
            return;
        }
        var get2: { var count: Int; var textColor: Int; } = this.severityData.get(logEntry.severity);
        get2.count++;
    }
}
