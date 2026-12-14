// This file has been completely decompiled.
package en.mob.boss.mamaTick;

import libs.heaps.slib.AnimManager.SpriteLib;

class TickEye {
    public var x: Float;
    public var y: Float;
    public var tick: en.mob.boss.MamaTick;
    public var eyeSize: Int;
    public var irisSize: Int;
    public var sprBack: h2d.SpriteBatch.BatchElement;
    public var sprIris: h2d.SpriteBatch.BatchElement;
    public var maxIrisOffset: Float;
    public var irisMargin: Int;
    public var target: Entity;
    public var crazyFactor: Float;
    public var maxDist: Float;
    public var backColors: h3d.Vector;
    public var irisColors: h3d.Vector;

    public function new(tick: en.mob.boss.MamaTick, spriteBatch: h2d.SpriteBatch, slib: SpriteLib, eyeSize: Int, irisSize: Int, x: Float, y: Float) {
        this.maxDist = 240.0;
        this.crazyFactor = 0.3;
        this.target = null;
        this.irisMargin = 2;
        this.tick = tick;
        this.x = x;
        this.y = y;
        this.eyeSize = eyeSize;
        this.irisSize = irisSize;
        this.sprBack = spriteBatch.alloc(slib.getTile("mamaTick_Eye", eyeSize, 0.5, 0.5, null));
        this.sprIris = spriteBatch.alloc(slib.getTile("mamaTick_Cornea", irisSize, 0.5, 0.5, null));
        this.x += this.sprBack.t.width / 2.0;
        this.y += this.sprBack.t.height / 2.0;
        this.maxIrisOffset = this.sprBack.t.width / 2.0 - this.sprIris.t.width / 4.0 - this.irisMargin;
        this.sprBack.x = this.x;
        this.sprBack.y = this.y;
        this.sprIris.x = this.sprBack.x;
        this.sprIris.y = this.sprBack.y;
        this.backColors = new h3d.Vector(this.sprBack.r, this.sprBack.g, this.sprBack.b);
        this.irisColors = new h3d.Vector(this.sprIris.r, this.sprIris.g, this.sprIris.b);
    }

    public function getCrazyOffset(): Float {
        return Math.random() * this.crazyFactor - this.crazyFactor / 2.0;
    }

    public function postUpdate(topX: Float, topY: Float): Void {
        this.sprBack.x = this.x;
        this.sprBack.y = this.y;
        this.sprIris.x = this.sprBack.x;
        this.sprIris.y = this.sprBack.y;
        this.sprBack.rotation = 0.0;
        this.sprIris.rotation = 0.0;
        if (this.target != null) {
            var worldX: Float = topX + this.x * this.tick.dir;
            var worldY: Float = topY + this.y;
            var target7: Entity = this.target;
            var target2: Entity = this.target;
            var target3: Entity = this.target;
            var target4: Entity = this.target;
            var dist: Float = Math.sqrt(((target7.cx + target7.xr) * 24.0 - worldX) * ((target2.cx + target2.xr) * 24.0 - worldX) + ((target3.cy + target3.yr) * 24.0 - target3.hei * 0.5 - worldY) * ((target4.cy + target4.yr) * 24.0 - target4.hei * 0.5 - worldY));
            var target5: Entity = this.target;
            var target6: Entity = this.target;
            var angle: Float = Math.atan2((target5.cx + target5.xr) * 24.0 - worldX, (target6.cy + target6.yr) * 24.0 - target6.hei * 0.5 - worldY);
            var ratio: Float = 0.5 + Math.min(dist, this.maxDist) / this.maxDist * 0.5;
            var rotation: Float = -this.tick.dir * angle + Math.PI / 2.0;
            this.sprBack.rotation = rotation;
            this.sprIris.rotation = rotation;
            var var115: Float = (1.0 - ratio) * (0.5 + this.getCrazyOffset());
            this.sprIris.scaleX = 0.5 + var115;
            var sprBackX: Float = this.sprBack.x;
            var var124: Float = Math.cos(rotation) * ratio * (this.maxIrisOffset + this.getCrazyOffset());
            this.sprIris.x = sprBackX + var124;
            var sprBackY: Float = this.sprBack.y;
            var var132: Float = Math.sin(rotation) * ratio * (this.maxIrisOffset + this.getCrazyOffset());
            this.sprIris.y = sprBackY + var132;
        } else {
            var sprBackX2: Float = this.sprBack.x;
            var var139: Float = this.getCrazyOffset() * this.maxIrisOffset;
            this.sprIris.x = sprBackX2 + var139;
            var sprBackY2: Float = this.sprBack.y;
            var var146: Float = this.getCrazyOffset() * this.maxIrisOffset;
            this.sprIris.y = sprBackY2 + var146;
        }
    }
}
