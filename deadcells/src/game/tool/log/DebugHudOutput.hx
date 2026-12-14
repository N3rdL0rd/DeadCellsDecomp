// This file has been completely decompiled.
package tool.log;

class DebugHudOutput implements tool.log.ILogOutput {
    public var bgColor: Int;
    public var severityData: haxe.ds.EnumValueMap<Dynamic,Dynamic>;

    public function new(data: { var bgColor: { var b: Int; var g: Int; var r: Int; }; var severityParameters: Array<Dynamic>; }) {
        var severity: tool.log.Severity;
        var paramTextColor: { var b: Int; var g: Int; var r: Int; };
        var r2: Int;
        var var31: Int;
        var g2: Int;
        var var34: Int;
        var b2: Int;
        var textColor: Int;
        var dataBgColor: { var b: Int; var g: Int; var r: Int; } = data.bgColor;
        this.bgColor = dataBgColor.r << 16 | dataBgColor.g << 8 | dataBgColor.b;
        this.severityData = new haxe.ds.EnumValueMap<Dynamic,Dynamic>();
        for (param in data.severityParameters) {
            severity = Type.createEnum(tool.log.Severity, param.severity, null);
            paramTextColor = param.textColor;
            r2 = paramTextColor.r;
            var31 = paramTextColor.r << 16;
            g2 = paramTextColor.g;
            var34 = var31 | paramTextColor.g << 8;
            b2 = paramTextColor.b;
            textColor = var34 | paramTextColor.b;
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
