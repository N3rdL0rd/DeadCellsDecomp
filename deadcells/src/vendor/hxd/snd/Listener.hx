package hxd.snd;

class Listener {
    public var position: h3d.Vector;
    public var direction: h3d.Vector;
    public var velocity: h3d.Vector;
    public var up: h3d.Vector;

    public function new() {
        this.position = new h3d.Vector();
        this.velocity = new h3d.Vector();
        this.direction = new h3d.Vector(cast 1, cast 0, cast 0);
        this.up = new h3d.Vector(cast 0, cast 0, cast 1);
    }
}
