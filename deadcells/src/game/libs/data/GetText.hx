// This file has been completely decompiled.
package libs.data;

class GetText {
    public var texts: haxe.ds.StringMap<String>;

    public function new() {
    }

    public static function checkSyntax(texts: haxe.ds.StringMap<String>, refTexts: haxe.ds.StringMap<String>): Array<String> {
        var warnings: Array<String> = ([] : Array<String>);
        var k: { function hasNext(): Bool; function next(): String; } = texts.keys();
        while (k.hasNext()) {
            var k1: String = k.next();
            var t: String = texts.get(k1);
            var tRef: String = refTexts.get(k1);
            if (tRef == null) {
                continue;
            }
            if (t.indexOf("::", null) >= 0 && (t.split("::").length : Int) % 2 == 0) {
                warnings.push('Invalid "::" sequence in "$t" (ref: "$tRef")');
            }
            var odd: Bool = false;
            var strVars: Array<String> = ([] : Array<String>);
            var s: String = null;
            for (s_it in tRef.split("::")) {
                s = s_it;
                var var19: Bool;
                var19 = !odd;
                odd = var19;
                if (!var19) {
                    strVars.push(s);
                }
            }
            odd = false;
            for (s in t.split("::")) {
                var var52: Bool;
                var52 = !odd;
                odd = var52;
                if (!var52 && !strVars.remove(s)) {
                    warnings.push('Invalid variable $s in: "$t" (ref: "$tRef")');
                }
            }
            for (v in strVars) {
                warnings.push('Missing variable $v in: "$t" (ref: "$tRef")');
            }
        }
        return warnings;
    }

    public function untranslated(str: Dynamic): String {
        return Std.string(str);
    }

    public function get(str: String, params: Dynamic): String {
        if (this.texts == null) {
            throw "no data in dictionnary";
        }
        if (str == null) {
            return null;
        }
        var exists2: Bool = this.texts.exists(str);
        if (exists2) {
            var get2: Dynamic = this.texts.get(str);
            str = get2;
        } else {
            var str2: String = StringTools.rtrim(str.split("||")[0]);
            if (this.texts.exists(str2)) {
                str = this.texts.get(str2);
            }
        }
        var var34: String = str.split("||")[0];
        str = StringTools.rtrim(var34);
        var list: Array<String> = str.split("::");
        var n: Int = 0;
        if (params != null) {
            for (k in Reflect.fields(params)) {
                var var44: String;
                if (k.charAt(0) == "_") {
                    var44 = k.substr(1, null);
                } else {
                    var44 = k;
                }
                var var47: String;
                var47 = "::" + var44 + "::";
                var field2: Dynamic;
                field2 = Reflect.field(params, k);
                var var49: String;
                if (field2 == null) {
                    var49 = null;
                } else {
                    var49 = Std.string(field2);
                }
                str = StringTools.replace(str, var47, var49);
            }
        }
        return str;
    }

    public function readMo(data: haxe.io.Bytes): Void {
        var r: libs.data.GetText.MoReader = new libs.data.GetText.MoReader(data);
        this.texts = r.parse();
    }

    public function readNextMo(data: haxe.io.Bytes): Void {
        var r: haxe.ds.StringMap<String> = cast (new libs.data.GetText.MoReader(data)).parse();
        var k: { function hasNext(): Bool; function next(): String; } = this.texts.keys();
        while (k.hasNext()) {
            var k1: String = k.next();
            var v: String = this.texts.get(k1);
            if (r.exists(v)) {
                this.texts.set(k1, r.get(v));
            } else {
                var parts: Array<String> = v.split("||");
                var v2: String = StringTools.rtrim(parts[0]);
                if (r.exists(v2)) {
                    this.texts.set(k1, r.get(v2));
                }
            }
        }
    }

    public function emptyDictionary(): Void {
        this.texts = new haxe.ds.StringMap<String>();
    }

    public static inline function inlineL113(v0: libs.data.GetText, v1: String, v2: Dynamic): String {
        return v0.get(v1, v2);
    }
}

abstract LocaleString(String) from String to String {
    public function add(to: String): String {
        return this + to;
    }
}

class MoReader {
    public static var MAGIC: Int = -1794895138;
    public static var MAGIC2: Int = -569244523;

    public var original_table_offset: Int;
    public var translated_table_offset: Int;
    public var hash_num_entries: Int;
    public var hash_offset: Int;
    public var data: haxe.io.BytesInput;

    public function new(data: haxe.io.Bytes) {
        this.data = new haxe.io.BytesInput(data, null, null);
    }

    public function parse(): haxe.ds.StringMap<String> {
        var d: haxe.io.BytesInput = this.data;
        var header: UInt = d.readInt32();
        if (header != libs.data.GetText.MoReader.MAGIC && header != libs.data.GetText.MoReader.MAGIC2) {
            throw "Bad MO file header : " + Std.string((header : Float));
        }
        var revision: UInt = d.readInt32();
        if ((1 : UInt) < (revision : UInt)) {
            throw "Bad MO file format revision : " + Std.string((revision : Float));
        }
        var num_strings: Int = d.readInt32();
        this.original_table_offset = d.readInt32();
        this.translated_table_offset = d.readInt32();
        this.hash_num_entries = d.readInt32();
        this.hash_offset = d.readInt32();
        var texts: haxe.ds.StringMap<String> = new haxe.ds.StringMap<String>();
        for (i in 0...num_strings) {
            var ori: String;
            ori = this.getOriginalString(i);
            if (ori != null && ori != "") {
                var trs: String;
                trs = this.getTranslatedString(i);
                if (trs != null && trs != "") {
                    texts.set(ori, trs);
                }
            }
        }
        return texts;
    }

    public function getTranslatedString(index: Int): String {
        return this.getString(this.translated_table_offset + 8 * index);
    }

    public function getOriginalString(index: Int): String {
        return this.getString(this.original_table_offset + 8 * index);
    }

    public function getString(offset: Int): String {
        this.data.position = offset;
        var length: Int = this.data.readInt32();
        var pos: Int = this.data.readInt32();
        this.data.position = pos;
        return this.data.readString(length, null);
    }
}
