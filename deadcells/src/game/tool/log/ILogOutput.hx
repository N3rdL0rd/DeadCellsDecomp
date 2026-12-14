// This file has been completely decompiled.
package tool.log;

interface ILogOutput {
    function receiveLog(a0: { var date: Date; var pos: haxe.PosInfos; var severity: tool.log.Severity; var text: String; }): Void;
}
