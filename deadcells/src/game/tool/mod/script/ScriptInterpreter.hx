// This file has been completely decompiled.
package tool.mod.script;

class ScriptInterpreter extends hscript.Interp {
    public var active: Bool;
    public var entryPoint: String;
    public var parser: hscript.Parser;
    public var contents: haxe.ds.StringMap<String>;

    public function new() {
        super();
        this.parser = new hscript.Parser();
        this.parser.allowTypes = true;
        this.contents = new haxe.ds.StringMap<String>();
        this.active = false;
    }

    public function loadScripts(_path: String): Void {
        if (this.active) {
            return;
        }
        if (!sys.FileSystem.exists(_path)) {
            this.active = false;
        } else {
            var list: Array<String> = sys.FileSystem.readDirectory(_path);
            this.active = list.length > 0;
            for (s in list) {
                if (!sys.FileSystem.isDirectory(s) && s.lastIndexOf(".hx", null) == s.length - 3) {
                    var fileContent: String;
                    fileContent = "";
                    fileContent = sys.io.File.getContent(_path + "/" + s);
                    this.contents.set(s.substr(0, s.length - 3).toLowerCase(), fileContent);
                }
            }
        }
        this.init();
    }

    public function init(): Void {
    }

    public override function resetVariables(): Void {
        super.resetVariables();
    }

    public override function execute(_expr: hscript.Expr): Dynamic {
        this.resetVariables();
        this.exposeTypesAndFunctions();
        var result: Dynamic = super.execute(_expr);
        return result;
    }

    public function exposeTypesAndFunctions(): Void {
        this.variables.set("Array", hl.types.ArrayBase);
        this.variables.set("compare", Reflect.compare);
        this.variables.set("dumpVariables", this.dumpVariables);
    }

    public function dumpVariables(): Void {
        var key: { function hasNext(): Bool; function next(): String; } = this.variables.keys();
        var key1: String;
        while (key.hasNext()) {
            key1 = key.next();
        }
        key = this.locals.keys();
        while (key.hasNext()) {
            key1 = key.next();
        }
    }

    public function executeScriptImpl(_variablesValues: Array<Dynamic>): Bool {
        if (!this.active) {
            return false;
        }
        var functionToCall: Dynamic = this.variables.get(this.entryPoint);
        if (functionToCall == null) {
            return false;
        }
        if (_variablesValues.length > 4) {
            throw "Number of argument not handled : " + _variablesValues.length;
        }
        if (_variablesValues.length == 0) {
            functionToCall();
        } else {
            if (_variablesValues.length == 1) {
                functionToCall(_variablesValues[0]);
            } else {
                if (_variablesValues.length == 2) {
                    functionToCall(_variablesValues[0], _variablesValues[1]);
                } else {
                    if (_variablesValues.length == 3) {
                        functionToCall(_variablesValues[0], _variablesValues[1], _variablesValues[2]);
                    } else {
                        if (_variablesValues.length == 4) {
                            functionToCall(_variablesValues[0], _variablesValues[1], _variablesValues[2], _variablesValues[3]);
                        }
                    }
                }
            }
        }
        return true;
    }

    public override function cnew(_className: String, _args: Array<Dynamic>): Dynamic {
        var classType: Class<Dynamic> = super.resolve(_className);
        var instance: Dynamic = Type.createInstance(classType, cast _args);
        if (instance == null) {
            throw hscript.Expr.Error.EInvalidOp(_className);
        }
        return instance;
    }

    public override function set(_object: Dynamic, _memberName: String, _value: Dynamic): Dynamic {
        if (_memberName != null && _memberName.indexOf("p_", null) == 0) {
            throw hscript.Expr.Error.EInvalidAccess(_memberName);
        }
        var member: Dynamic = super.set(_object, _memberName, _value);
        return member;
    }

    public override function get(_object: Dynamic, _memberName: String): Dynamic {
        if (_memberName != null && _memberName.indexOf("p_", null) == 0) {
            throw hscript.Expr.Error.EInvalidAccess(_memberName);
        }
        var member: Dynamic = super.get(_object, _memberName);
        return member;
    }

    public override function fcall(o: Dynamic, f: String, args: Array<Dynamic>): Dynamic {
        try {
            return super.call(o, this.get(o, f), cast args);
        } catch (var4:Dynamic) {
            var string2: String = Std.string(var4);
            if (string2 == "Invalid function null") {
                throw hscript.Expr.Error.EInvalidAccess(f);
            }
            throw Std.string(var4) + " in " + f;
        }
    }
}
