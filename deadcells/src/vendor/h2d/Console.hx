package h2d;

private enum __ClosureCtx_15714 {
    Ctx(arg0: String, arg1: Array<Dynamic>, arg2: Array<Int>);
}

class Console extends h2d.Object<h2d.TileGroup.ScaleGrid> {
    public static var HIDE_LOG_TIMEOUT: Float = 3.0;

    public var width: Int;
    public var height: Int;
    public var bg: h2d.Bitmap;
    public var tf: h2d.TextInput;
    public var logTxt: h2d.HtmlText;
    public var lastLogTime: Float;
    public var commands: haxe.ds.StringMap<Dynamic>;
    public var aliases: haxe.ds.StringMap<String>;
    public var logDY: Float;
    public var logs: Array<String>;
    public var logIndex: Int;
    public var curCmd: String;
    public var shortKeyChar: Int;

    public function new(font: h2d.Font, parent: h2d.Object<Dynamic>) {
        this.shortKeyChar = 47;
        this.logDY = 0.0;
        super(parent);
        this.height = font.lineHeight + 2;
        this.logTxt = new h2d.HtmlText(font, this);
        var logTxt2: h2d.HtmlText = this.logTxt;
        logTxt2.posChanged = true;
        logTxt2.x = 2.0;
        this.logTxt.dropShadow = { dx: cast 0, dy: cast 1, color: 0, alpha: 0.5 };
        this.logTxt.set_visible(false);
        this.logs = ([] : Array<String>);
        this.logIndex = -1;
        this.bg = new h2d.Bitmap(h2d.Tile.fromColor(0, 1, 1, 0.5, null), this);
        this.bg.set_visible(false);
        this.tf = new h2d.TextInput(font, this.bg);
        this.tf.onKeyDown = this.handleKey;
        this.tf.onFocusLost = (_arg) -> this.hide();
        var tf2: h2d.TextInput = this.tf;
        tf2.posChanged = true;
        tf2.x = 2.0;
        var tf3: h2d.TextInput = this.tf;
        tf3.posChanged = true;
        tf3.y = 1.0;
        this.tf.set_textColor(-1);
        this.commands = new haxe.ds.StringMap<Dynamic>();
        this.aliases = new haxe.ds.StringMap<String>();
        var var69: hl.NativeArray<{ @:optional var name: String; @:optional var opt: Null<Bool>; @:optional var t: h2d.ConsoleArg; }> = new hl.NativeArray<{ @:optional var name: String; @:optional var opt: Null<Bool>; @:optional var t: h2d.ConsoleArg; }>(1);
        var69[0] = cast { name: "command", t: h2d.ConsoleArg.AString, opt: true };
        this.addCommand("help", "Show help", cast hl.types.ArrayObj.alloc(var69), this.showHelp);
        this.addCommand("cls", "Clear console", ([] : Array<{ @:optional var name: String; @:optional var opt: Null<Bool>; @:optional var t: h2d.ConsoleArg; }>), function() {
        this.logs = ([] : Array<String>);
        this.logTxt.set_text("");
    });
        this.addAlias("?", "help");
    }

    public function addCommand(name: String, help: String, args: Array<{ @:optional var name: String; @:optional var opt: Null<Bool>; @:optional var t: h2d.ConsoleArg; }>, callb: Dynamic): Void {
        var var8: String = (help == null ? "" : help);
        this.commands.set(name, { help: var8, args: args, callb: callb });
    }

    public function addAlias(name: String, command: String): Void {
        this.aliases.set(name, command);
    }

    public function runCommand(commandLine: String): Void {
        this.handleCommand(commandLine);
    }

    public override function onAdd(): Void {
        super.onAdd();
        super.getScene().window.addEventTarget(this.onEvent);
    }

    public override function onRemove(): Void {
        super.getScene().window.removeEventTarget(this.onEvent);
        super.onRemove();
    }

    public function onEvent(e: hxd.Event): Void {
        var var3: Int = Type.enumIndex(e.kind);
        switch (var3) {
            case 5:
                if (this.logTxt.visible) {
                    this.logDY -= this.tf.font.lineHeight * e.wheelDelta * 3.0;
                    if (this.logDY < 0.0) {
                        this.logDY = 0.0;
                    }
                    if (this.logTxt.get_textHeight() < this.logDY) {
                        this.logDY = this.logTxt.get_textHeight();
                    }
                    e.propagate = false;
                }
            case 11:
                if (e.charCode == this.shortKeyChar && !this.bg.visible) {
                    this.show();
                }
        }
    }

    public function showHelp(command: String): Void {
        var all: Array<String>;
        var get2: Dynamic;
        var c: { var args: Array<Dynamic>; var callb: Dynamic; var help: String; };
        var str: String;
        var a: { function hasNext(): Bool; function next(): String; };
        var a1: String;
        var astr: String;
        var a2T: h2d.ConsoleArg;
        var var80: String;
        var var82: String;
        var var70: String;
        var var75: String;
        var var68: String;
        if (command == null) {
            all = Lambda.array(cast { iterator: () -> this.commands.keys() });
            all.sort(Reflect.compare);
            all.remove("help");
            all.push("help");
        } else {
            var exists2: Bool = this.aliases.exists(command);
            if (exists2) {
                get2 = this.aliases.get(command);
                command = get2;
            }
            if (!this.commands.exists(command)) {
                throw "Command not found \"" + command + "\"";
            }
            all = [command];
        }
        for (cmdName in all) {
            c = this.commands.get(cmdName);
            str = "/" + cmdName;
            a = this.aliases.keys();
            while (a.hasNext()) {
                a1 = a.next();
                if (this.aliases.get(a1) == cmdName) {
                    str = str + "|" + a1;
                }
            }
            for (a2 in c.args) {
                astr = a2.name;
                a2T = a2.t;
                switch (a2T) {
                    case AInt, AFloat:
                    case AString:
                        if (cast(a2.opt, Bool)) {
                            var80 = "[" + astr + "]";
                        } else {
                            var80 = astr;
                        }
                        var82 = str + " " + var80;
                        str = var82;
                        continue;
                    case ABool:
                        var70 = astr + "=0|1";
                        astr = var70;
                        if (cast(a2.opt, Bool)) {
                            var80 = "[" + astr + "]";
                        } else {
                            var80 = astr;
                        }
                        var82 = str + " " + var80;
                        str = var82;
                        continue;
                    case AEnum(values):
                        var75 = astr + "=" + values.join("|");
                        astr = var75;
                        if (cast(a2.opt, Bool)) {
                            var80 = "[" + astr + "]";
                        } else {
                            var80 = astr;
                        }
                        var82 = str + " " + var80;
                        str = var82;
                        continue;
                    default:
                        if (cast(a2.opt, Bool)) {
                            var80 = "[" + astr + "]";
                        } else {
                            var80 = astr;
                        }
                        var82 = str + " " + var80;
                        str = var82;
                        continue;
                }
                var68 = astr + ":" + Type.enumConstructor(a2.t).substr(1, null);
                astr = var68;
                if (cast(a2.opt, Bool)) {
                    var80 = "[" + astr + "]";
                } else {
                    var80 = astr;
                }
                str = str + " " + var80;
            }
            if (c.help != "") {
                str = str + " : " + c.help;
            }
            this.log(str, null);
        }
    }

    public function isActive(): Bool {
        return this.bg.visible;
    }

    public function hide(): Void {
        this.bg.set_visible(false);
        this.tf.set_text("");
        this.tf.cursorIndex = -1;
    }

    public function show(): Void {
        this.bg.set_visible(true);
        this.tf.focus();
        this.tf.cursorIndex = this.tf.text.length;
        this.logIndex = -1;
    }

    public function handleKey(e: hxd.Event): Void {
        var tf2: h2d.TextInput;
        var var53: String;
        if (!this.bg.visible) {
            return;
        }
        var eKeyCode: Int = e.keyCode;
        switch (eKeyCode) {
            case 13, 108:
                var cmd: String = this.tf.text;
                this.tf.set_text("");
                this.handleCommand(cmd);
                if (!this.logTxt.visible) {
                    this.bg.set_visible(false);
                }
                e.cancel = true;
                return;
            case 27:
                this.hide();
                return;
            case 38:
                if (this.logs.length == 0 || this.logIndex == 0) {
                    return;
                }
                if (this.logIndex == -1) {
                    this.curCmd = this.tf.text;
                    this.logIndex = this.logs.length - 1;
                } else {
                    this.logIndex--;
                }
                this.tf.set_text(this.logs[this.logIndex]);
                this.tf.cursorIndex = this.tf.text.length;
                return;
            case 40:
                if (this.tf.text == this.curCmd) {
                    return;
                }
                if (this.logIndex == this.logs.length - 1) {
                    tf2 = this.tf;
                    if (this.curCmd == null) {
                        var53 = "";
                    } else {
                        var53 = this.curCmd;
                    }
                    tf2.set_text(var53);
                    this.tf.cursorIndex = this.tf.text.length;
                    this.logIndex = -1;
                    return;
                }
                this.logIndex++;
                this.tf.set_text(this.logs[this.logIndex]);
                this.tf.cursorIndex = this.tf.text.length;
                return;
            default:
                return;
        }
    }

    public function handleCommand(command: String): Void {
        var var127: Int;
        var charAt4: String;
        var var174: Int;
        var charAt6: String;
        var var2: String = StringTools.trim(command);
        command = var2;
        var charCodeAt2: Null<Int> = command.charCodeAt(0);
        if (charCodeAt2 == 47) {
            var2 = var2.substr(1, null);
            command = var2;
        }
        if (var2 == "") {
            this.hide();
            return;
        }
        this.logs.push(var2);
        this.logIndex = -1;
        var errorColor: Int = 12582912;
        var args: Array<String> = ([] : Array<String>);
        var c: Array<String> = [""];
        var i: Array<Int> = [0];
        var readString: ((String) -> String) = (__anon_30507).bind(__ClosureCtx_15714.Ctx(command, c, i), _);
        var last: String = "";
        while (i[0] < command.length) {
            var charAt2: String = command.charAt(i[0]);
            c[0] = charAt2;
            var var21: String = c[0];
            switch (var21) {
                case "\t", " ":
                    var charAt3: String = command.charAt(i[0]);
                    c[0] = charAt3;
                    while (true) {
                        if (c[0] != " " && c[0] != "\t") {
                            break;
                        }
                        var127 = i[0] + 1;
                        i[0] = var127;
                        charAt4 = command.charAt(var127);
                        c[0] = charAt4;
                    }
                    i[0]--;
                    args.push(last);
                    last = "";
                    i[0]++;
                case "\"", "'":
                    var string: String = readString(c[0]);
                    if (string == null) {
                        this.log("Bad formated string", errorColor);
                        return;
                    }
                    args.push(string);
                    last = "";
                    var charAt5: String = command.charAt(i[0]);
                    c[0] = charAt5;
                    while (true) {
                        if (c[0] != " " && c[0] != "\t") {
                            break;
                        }
                        var174 = i[0] + 1;
                        i[0] = var174;
                        charAt6 = command.charAt(var174);
                        c[0] = charAt6;
                    }
                    i[0]--;
                    i[0]++;
                default:
                    var var101: String = last + c[0];
                    last = var101;
                    i[0]++;
            }
        }
    }

    public function log(text: String, color: Null<Int>): Void {
        if (color == null) {
            color = this.tf.textColor;
        }
        var oldH: Int = this.logTxt.get_textHeight();
        this.logTxt.set_text(this.logTxt.text + "<font color=\"#" + StringTools.hex(cast(color, Int) & 16777215, 6) + "\">" + StringTools.htmlEscape(text, null) + "</font><br/>");
        if (this.logDY != 0.0) {
            this.logDY += this.logTxt.get_textHeight() - oldH;
        }
        this.logTxt.alpha = 1.0;
        this.logTxt.set_visible(true);
        this.lastLogTime = Sys.time();
    }

    public override function sync(ctx: h2d.RenderContext): Void {
        var scene: h2d.Scene = ctx.scene;
        if (scene != null) {
            this.posChanged = true;
            this.x = 0.0;
            this.posChanged = true;
            this.y = scene.height - this.height;
            this.width = scene.width;
            this.tf.set_maxWidth((this.width : Float));
            this.bg.tile.scaleToSize(this.width, this.height);
        }
        var log: h2d.HtmlText = this.logTxt;
        if (log.visible) {
            var var32: Float = this.bg.y - log.get_textHeight() + this.logDY;
            log.posChanged = true;
            log.y = var32;
            var dt: Float = Sys.time() - this.lastLogTime;
            if (h2d.Console.HIDE_LOG_TIMEOUT < dt && !this.bg.visible) {
                log.alpha -= ctx.elapsedTime * 4.0;
                if (log.alpha <= 0.0) {
                    log.set_visible(false);
                }
            }
        }
        super.sync(ctx);
    }

    public static function __anon_30507(command: __ClosureCtx_15714, c: String): String {
        var var19: String;
        var var20: Array<Int>;
        var var21: Int;
        var var11: String;
        var string: String = "";
        while (true) {
            var var15: Int = (switch (command) { case __ClosureCtx_15714.Ctx(_, _, __param): __param; })[0];
            if (var15 < (switch (command) { case __ClosureCtx_15714.Ctx(__param, _, _): __param; }).length) {
                var19 = (switch (command) { case __ClosureCtx_15714.Ctx(__param, _, _): __param; });
                var20 = (switch (command) { case __ClosureCtx_15714.Ctx(_, _, __param): __param; });
                var21 = 0;
            } else {
                return null;
            }
            var var26: Int = var20[var21] + 1;
            var20[var21] = var26;
            var charAt2: String = var19.charAt(var26);
            var var10: Array<Dynamic> = (switch (command) { case __ClosureCtx_15714.Ctx(_, __param, _): __param; });
            var10[0] = charAt2;
            var11 = (switch (command) { case __ClosureCtx_15714.Ctx(_, __param, _): __param; })[0];
            if (var11 == c) {
                var var34: Array<Int> = (switch (command) { case __ClosureCtx_15714.Ctx(_, _, __param): __param; });
                var34[0]++;
                return string;
            }
            string = string + (switch (command) { case __ClosureCtx_15714.Ctx(_, __param, _): __param; })[0];
        }
    }
}
