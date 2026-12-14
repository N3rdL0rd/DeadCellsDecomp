package hxd;

class Charset<T> {
    public static var inst: hxd.Charset<h2d.Font.FontChar>;

    public var map: haxe.ds.IntMap<Int>;

    public function new() {
        this.map = new haxe.ds.IntMap<Int>();
        for (i in 0...94) {
            this.map.set(65281 + i, 33 + i);
        }
        for (i in 192...199) {
            this.map.set(i, 65);
        }
        for (i in 224...231) {
            this.map.set(i, 97);
        }
        for (i in 200...204) {
            this.map.set(i, 69);
        }
        for (i in 232...236) {
            this.map.set(i, 101);
        }
        for (i in 204...208) {
            this.map.set(i, 73);
        }
        for (i in 236...240) {
            this.map.set(i, 105);
        }
        for (i in 210...215) {
            this.map.set(i, 79);
        }
        for (i in 242...247) {
            this.map.set(i, 111);
        }
        for (i in 217...221) {
            this.map.set(i, 85);
        }
        for (i in 249...253) {
            this.map.set(i, 117);
        }
        this.map.set(199, 67);
        this.map.set(231, 67);
        this.map.set(208, 68);
        this.map.set(222, 100);
        this.map.set(209, 78);
        this.map.set(241, 110);
        this.map.set(221, 89);
        this.map.set(253, 121);
        this.map.set(255, 121);
        this.map.set(8364, 69);
        this.map.set(12288, 32);
        this.map.set(160, 32);
        this.map.set(171, 34);
        this.map.set(187, 34);
        this.map.set(8220, 34);
        this.map.set(8221, 34);
        this.map.set(8216, 39);
        this.map.set(8217, 39);
        this.map.set(180, 39);
        this.map.set(8216, 39);
        this.map.set(8249, 60);
        this.map.set(8250, 62);
        this.map.set(8211, 45);
    }

    public static function getDefault(): hxd.Charset<h2d.Font.FontChar> {
        if (hxd.Charset.inst == null) {
            hxd.Charset.inst = new hxd.Charset<h2d.Font.FontChar>();
        }
        return hxd.Charset.inst;
    }

    public function resolveChar(code: Int, glyphs: haxe.ds.IntMap<h2d.Font.FontChar>): T {
        var c: Null<Int> = code;
        while (c != null) {
            var g: Dynamic = glyphs.get(cast(c, Int));
            if (g != null) {
                return g;
            }
            var var9: Int = cast(c, Int);
            c = this.map.get(var9);
        }
        return null;
    }

    public function isCJK(code: Int): Bool {
        if (code >= 19968 && code <= 40959) {
            return true;
        }
        return code >= 12352 && code <= 12543;
    }

    public function isSpace(code: Int): Bool {
        return code == 32 || code == 12288;
    }

    public function isBreakChar(prevCode: Int, code: Int): Bool {
        if (!this.isSpace(code)) {
            return this.isCJK(code);
        }
        return true;
    }
}

class CJKCharset extends hxd.Charset<h2d.Font.FontChar> {
    public var noBreakBefore: haxe.ds.IntMap<Dynamic>;
    public var noBreakAfter: haxe.ds.IntMap<Dynamic>;
    public var isBreak: haxe.ds.IntMap<Dynamic>;

    public function new(sNBBefore: String, sNBAfter: String, allowBreak: String) {
        super();
        this.noBreakBefore = new haxe.ds.IntMap<Dynamic>();
        var sNBBeforeLength: Int = sNBBefore.length;
        for (i in 0...sNBBeforeLength) {
            this.noBreakBefore.set(cast(sNBBefore.charCodeAt(i), Int), true);
        }
        this.noBreakAfter = new haxe.ds.IntMap<Dynamic>();
        var sNBAfterLength: Int = sNBAfter.length;
        for (i in 0...sNBAfterLength) {
            this.noBreakAfter.set(cast(sNBAfter.charCodeAt(i), Int), true);
        }
        this.isBreak = new haxe.ds.IntMap<Dynamic>();
        var allowBreakLength: Int = allowBreak.length;
        for (i in 0...allowBreakLength) {
            this.isBreak.set(cast(allowBreak.charCodeAt(i), Int), true);
        }
    }

    public override function isBreakChar(prevCode: Int, code: Int): Bool {
        if (this.noBreakAfter.exists(prevCode)) {
            return false;
        }
        if (this.noBreakBefore.exists(code)) {
            return false;
        }
        if (this.isBreak.exists(code)) {
            return true;
        }
        if (!super.isCJK(code) && super.isCJK(prevCode)) {
            return true;
        }
        return super.isBreakChar(prevCode, code);
    }
}

class JapaneseCharset extends hxd.Charset.CJKCharset {
    public function new() {
        super("!%),.:;?]}¢°’”‰′″℃、。々〉》」』】〕ぁぃぅぇぉっゃゅょゎ゛゜ゝゞァィゥェォッャュョヮヵヶ・ーヽヾ！％），．：；？］｝｡｣､･ｧｨｩｪｫｬｭｮｯｰﾞﾟ￠…", "$([\\{£¥‘“〈《「『【〔＄（［｛｢￡￥", "([‘“〈《「『【〔（［｛｢");
    }
}

class KoreanCharset extends hxd.Charset.CJKCharset {
    public function new() {
        super("!%),.:;?]}¢°’”′″℃〉》」』】〕！％），．：；？］｝￠〆…", "$([\\{£¥‘“〈《「『【〔＄（［｛￡￥￦", "([{‘“〈《「『【〔（［｛");
    }
}

class TraditionalChineseCharset extends hxd.Charset.CJKCharset {
    public function new() {
        super("!),.:;?]}¢·–—’”•‥…‧′╴、。〉》」』】〕〞︰︱︳︴︶︸︺︼︾﹀﹂﹄﹏﹐﹑﹒﹔﹕﹖﹗﹚﹜﹞！），．：；？］｜｝､〆…", "([{£¥‘“‵〈《「『【〔〝︵︷︹︻︽︿﹁﹃﹙﹛﹝（｛", "([{〈《「『【〔〝﹙﹛﹝（｛");
    }
}

class SimplifiedChineseCharset extends hxd.Charset.CJKCharset {
    public function new() {
        super("!%),.:;>?]}¢¨°·ˇˉ―‖’”…‰′″›℃∶、。〃〉》」』】〕〗〞︶︺︾﹀﹄﹚﹜﹞！＂％＇），．：；？］｀｜｝～￠〆…", "$([{£¥·‘“〈《「『【〔〖〝﹙﹛﹝＄（［｛￡￥", "([{‘“〈《「『【〔〖〝﹙﹛﹝（［｛");
    }
}
