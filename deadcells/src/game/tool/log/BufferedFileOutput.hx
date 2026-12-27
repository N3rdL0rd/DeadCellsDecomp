// This file has been completely decompiled.
package tool.log;

class BufferedFileOutput implements tool.log.ILogOutput {
    public var BUFFER_SIZE: Int;
    public var logDir: String;
    public var logPrefix: String;
    public var logFile: String;
    public var buffer: tool.RingBuffer;

    public function new(data: { var bufferSize: Int; var logDir: String; var logPrefix: String; }) {
        this.logPrefix = "";
        this.logDir = "logs/";
        this.BUFFER_SIZE = 100;
        this.logDir = data.logDir;
        this.BUFFER_SIZE = data.bufferSize;
        this.logPrefix = data.logPrefix;
        this.buffer = new tool.RingBuffer(this.BUFFER_SIZE);
        this.buffer.onBufferFull = this.onBufferFull;
        this.initLogFile();
    }

    public function initLogFile(): Void {
        var self = this;
        this.logFile = '${this.logPrefix}-${DateTools.format(Date.now(), "%y-%m-%d")}.log';
        try {
            if (!sys.FileSystem.exists(this.logDir)) {
                sys.FileSystem.createDirectory(this.logDir);
            }
            var files: Array<String> = ([] : Array<String>);
            for (fileName in sys.FileSystem.readDirectory(this.logDir)) {
                if (!(self.logPrefix.length != 0 && fileName.substr(0, self.logPrefix.length) != self.logPrefix || fileName.substr(-4, null) != ".log")) {
                    files.push(fileName);
                }
            }
            var formerLogs: Array<String> = files;
            if (formerLogs.length > 9) {
                for (i in 0...formerLogs.length - 9) {
                    sys.FileSystem.deleteFile(this.logDir + formerLogs[i]);
                }
            }
        } catch (var6: Dynamic) {
            tool.TraceUtils.traceWithException(var6, "Could not init log file");
        }
    }

    public function receiveLog(logEntry: { var date: Date; var pos: haxe.PosInfos; var severity: tool.log.Severity; var text: String; }): Void {
        this.buffer.push(cast logEntry);
    }

    public function saveLogs(): Void {
        var next2: Dynamic = null;
        var log1: { var date: Date; var pos: haxe.PosInfos; var severity: tool.log.Severity; var text: String; } = null;
        var logText: String;
        var f: sys.io.FileOutput = null;
        try {
            f = sys.io.File.append(this.logDir + this.logFile);
            var log: tool.RingBuffer = this.buffer;
            while (log.hasNext()) {
                next2 = log.next();
                log1 = next2;
                logText = tool.log.LogUtils.formatOutput(log1);
                f.writeString("" + logText + "\n", null);
                continue;
            }
        } catch (next2:Dynamic) {
            tool.TraceUtils.traceWithException(next2, "Could not write log file" /* pos: tool/log/BufferedFileOutput.hx:65 */);
        }
        if (f != null) {
            f.close();
        }
        this.buffer.reset();
    }

    public function getLogs(): String {
        var var15: String;
        var allLogs: String = "";
        this.saveLogs();
        try {
            var exists2: Bool = sys.FileSystem.exists(this.logDir + this.logFile);
            if (exists2) {
                var15 = sys.io.File.getBytes(this.logDir + this.logFile).toString();
            } else {
                var15 = "";
            }
            allLogs = var15;
        } catch (var3:Dynamic) {
            tool.TraceUtils.traceWithException(var3, "Could not read log file" /* pos: tool/log/BufferedFileOutput.hx:82 */);
        }
        return allLogs;
    }

    public function onBufferFull(): Void {
        this.saveLogs();
    }
}
