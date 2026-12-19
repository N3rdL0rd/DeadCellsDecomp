class T42 {
    static function main() { }
    public function f():Void {
        var arr:Array<OldSkill> = null;
        var rl = new Lib(null, arr);
    }
}
class OldSkill {}
class Lib {
    public function new(x:Dynamic, y:Array<Dynamic>) {}
}
