package hxd.earcut;

class EarNode {
    public var next: hxd.earcut.Earcut.EarNode;
    public var prev: hxd.earcut.Earcut.EarNode;
    public var nextZ: hxd.earcut.Earcut.EarNode;
    public var prevZ: hxd.earcut.Earcut.EarNode;
    public var allocNext: hxd.earcut.Earcut.EarNode;
    public var x: Float;
    public var y: Float;
    public var i: Int;
    public var z: Int;
    public var steiner: Bool;

    public function new() {
    }
}
