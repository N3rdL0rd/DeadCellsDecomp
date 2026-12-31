// This file has been completely decompiled.
package libs.heaps;

import libs.heaps.SpriteBatchGroup;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSpriteBatch;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;

class HParticle extends h2d.SpriteBatch.BatchElement {
    public static var DEFAULT_BOUNDS: h2d.col.Bounds = null;

    public var pool: ParticlePool;
    public var poolNode: HParticleNode;
    public var poolIdx: Int;
    public var dx: Float;
    public var dy: Float;
    public var da: Float;
    public var ds: Float;
    public var dsX: Float;
    public var dsY: Float;
    public var dsFrict: Float;
    public var scaleMul: Float;
    public var scaleXMul: Float;
    public var scaleYMul: Float;
    public var dr: Float;
    public var frictX: Float;
    public var frictY: Float;
    public var gx: Float;
    public var gy: Float;
    public var bounceMul: Float;
    public var bounds: h2d.col.Bounds;
    public var groundY: Float;
    public var groupId: String;
    public var fadeOutSpeed: Float;
    public var maxAlpha: Float;
    public var alphaFlicker: Float;
    public var gravityFactor: Float;
    public var rLifeF: Float;
    public var maxLifeF: Float;
    public var delayF: Float;
    public var onStart: (Void -> Void);
    public var onBounce: (Void -> Void);
    public var onUpdate: ((HParticle) -> Void);
    public var onKill: (Void -> Void);
    public var pixel: Bool;
    public var killOnLifeOut: Bool;
    public var killed: Bool;
    public var userData: Dynamic;
    public var fromColor: Int;
    public var toColor: Int;
    public var dColor: Float;
    public var rColor: Float;
    public var data0: Float;
    public var data1: Float;
    public var data2: Float;
    public var data3: Float;
    public var data4: Float;
    public var data5: Float;
    public var data6: Float;
    public var data7: Float;
    public var fps: Int;
    public var batchGroup: SpriteBatchGroup;
    public var animLib: SpriteLib;
    public var animId: String;
    public var animCursor: Float;
    public var animXr: Float;
    public var animYr: Float;
    public var animLoop: Bool;
    public var animStop: Bool;
    public var animSpd: Float;

    public function new(p: ParticlePool, tile: h2d.Tile, fps: Int, x: Float = 0.0, y: Float = 0.0) {
        this.batchGroup = null;
        this.gravityFactor = 1.0;
        super(tile);
        this.fps = fps;
        this.pool = p;
        this.poolNode = new HParticleNode(this);
        this.poolIdx = -1;
        this.reset(null, null, x, y);
        this.initAsKilled();
    }

    public function playAnimAndKill(lib: SpriteLib, k: String, spd: Float = 1.0): Void {
        this.animLib = lib;
        this.animId = k;
        this.animCursor = 0.0;
        this.animLoop = false;
        this.animStop = false;
        this.animSpd = spd;
        var animLib2: SpriteLib = this.animLib;
        var animId2: String = this.animId;
        var currentGroup: LibGroup = (animId2 == null ? animLib2.currentGroup : animLib2.groups.get(animId2));
        var anim: Int = currentGroup.anim[Std.int(this.animCursor)];
        var animLib3: SpriteLib = this.animLib;
        var animId3: String = this.animId;
        var currentGroup2: LibGroup = (animId3 == null ? animLib3.currentGroup : animLib3.groups.get(animId3));
        var frame: FrameData = (currentGroup2 == null ? null : currentGroup2.frames[anim]);
        var tile: h2d.Tile = this.animLib.getTile(this.animId, anim);
        if (this.batchGroup != null && this.t.innerTex != tile.innerTex) {
            var objectFromTile: HSpriteBatch = this.batchGroup.getObjectFromTile(tile);
            if (objectFromTile != null) {
                if (this.batch != null) {
                    super.remove();
                }
                objectFromTile.add(this);
                this.t.setTexture(tile.innerTex);
            }
        }
        this.t.setPosition(tile.x, tile.y);
        this.t.setSize(tile.width, tile.height);
        this.t.dx = -Std.int(frame.realWid * this.animXr + frame.realX);
        this.t.dy = -Std.int(frame.realHei * this.animYr + frame.realY);
    }

    public function playAnimLoop(lib: SpriteLib, k: String, spd: Float = 1.0): Void {
        this.animLib = lib;
        this.animId = k;
        this.animCursor = 0.0;
        this.animLoop = true;
        this.animStop = false;
        this.animSpd = spd;
        var animLib2: SpriteLib = this.animLib;
        var animId2: String = this.animId;
        var currentGroup: LibGroup = (animId2 == null ? animLib2.currentGroup : animLib2.groups.get(animId2));
        var anim: Int = currentGroup.anim[Std.int(this.animCursor)];
        var animLib3: SpriteLib = this.animLib;
        var animId3: String = this.animId;
        var currentGroup2: LibGroup = (animId3 == null ? animLib3.currentGroup : animLib3.groups.get(animId3));
        var frame: FrameData = (currentGroup2 == null ? null : currentGroup2.frames[anim]);
        var tile: h2d.Tile = this.animLib.getTile(this.animId, anim);
        if (this.batchGroup != null && this.t.innerTex != tile.innerTex) {
            var objectFromTile: HSpriteBatch = this.batchGroup.getObjectFromTile(tile);
            if (objectFromTile != null) {
                if (this.batch != null) {
                    super.remove();
                }
                objectFromTile.add(this);
                this.t.setTexture(tile.innerTex);
            }
        }
        this.t.setPosition(tile.x, tile.y);
        this.t.setSize(tile.width, tile.height);
        this.t.dx = -Std.int(frame.realWid * this.animXr + frame.realX);
        this.t.dy = -Std.int(frame.realHei * this.animYr + frame.realY);
    }

    public function playAnimAndStop(lib: SpriteLib, k: String, spd: Float = 1.0): Void {
        this.animLib = lib;
        this.animId = k;
        this.animCursor = 0.0;
        this.animLoop = false;
        this.animStop = true;
        this.animSpd = spd;
        var animLib2: SpriteLib = this.animLib;
        var animId2: String = this.animId;
        var currentGroup: LibGroup = (animId2 == null ? animLib2.currentGroup : animLib2.groups.get(animId2));
        var anim: Int = currentGroup.anim[Std.int(this.animCursor)];
        var animLib3: SpriteLib = this.animLib;
        var animId3: String = this.animId;
        var currentGroup2: LibGroup = (animId3 == null ? animLib3.currentGroup : animLib3.groups.get(animId3));
        var frame: FrameData = (currentGroup2 == null ? null : currentGroup2.frames[anim]);
        var tile: h2d.Tile = this.animLib.getTile(this.animId, anim);
        if (this.batchGroup != null && this.t.innerTex != tile.innerTex) {
            var objectFromTile: HSpriteBatch = this.batchGroup.getObjectFromTile(tile);
            if (objectFromTile != null) {
                if (this.batch != null) {
                    super.remove();
                }
                objectFromTile.add(this);
                this.t.setTexture(tile.innerTex);
            }
        }
        this.t.setPosition(tile.x, tile.y);
        this.t.setSize(tile.width, tile.height);
        this.t.dx = -Std.int(frame.realWid * this.animXr + frame.realX);
        this.t.dy = -Std.int(frame.realHei * this.animYr + frame.realY);
    }

    public function setAnimSpeed(spd: Float): HParticle {
        this.animSpd = spd;
        return this;
    }

    public function setAnimDuration(d: Float): HParticle {
        var frame: Int = 0;
        if (this.animLib != null) {
            var animLib: SpriteLib = this.animLib;
            var animId: String = this.animId;
            if (animId == null || frame < 0 || !animLib.groups.exists(animId) || (animLib.groups.get(animId) : LibGroup).frames.length <= 0) {
                throw "Unknown group " + animId;
            }
            var currentGroup: LibGroup = (animId == null ? animLib.currentGroup : animLib.groups.get(animId));
            this.animSpd = currentGroup.frames.length * (1.0 / d / 30.0);
        }
        return this;
    }

    public inline function setScale(v: Float): Void {
        this.scaleY = v;
        this.scaleX = v;
    }

    public function setPosition(x: Float, y: Float): Void {
        this.x = x;
        this.y = y;
    }

    public function reset(sb: h2d.SpriteBatch, tile: h2d.Tile, x: Float = 0.0, y: Float = 0.0, gravityFactor: Float = 1.0): Void {
        if (tile != null) {
            this.t.x = tile.x;
            this.t.y = tile.y;
            this.t.width = tile.width;
            this.t.height = tile.height;
            this.t.dx = tile.dx;
            this.t.dy = tile.dy;
            this.t.innerTex = tile.innerTex;
            this.t.u = tile.u;
            this.t.u2 = tile.u2;
            this.t.v = tile.v;
            this.t.v2 = tile.v2;
        }
        this.x = x;
        this.y = y;
        if (this.batch != sb) {
            if (this.batch != null) {
                super.remove();
            }
            if (sb != null) {
                sb.add(this);
            }
        }
        this.data0 = this.data1 = this.data2 = this.data3 = this.data4 = this.data5 = this.data6 = this.data7 = Math.NaN;
        this.animId = null;
        this.animLib = null;
        this.r = this.g = this.b = 1.0;
        this.visible = true;
        this.rotation = 0.0;
        this.scaleX = this.scaleY = 1.0;
        this.a = 1.0;
        this.scaleMul = 1.0;
        this.scaleXMul = this.scaleYMul = 1.0;
        this.dsFrict = 1.0;
        this.alphaFlicker = 0.0;
        this.fromColor = 0;
        this.dColor = this.rColor = Math.NaN;
        var t2: h2d.Tile = this.t;
        t2.dx = -Std.int(0.5 * t2.width);
        t2.dy = -Std.int(0.5 * t2.height);
        this.animXr = 0.5;
        this.animYr = 0.5;
        this.killed = false;
        if (this.a > 1.0) {
            this.a = 1.0;
        }
        this.maxAlpha = 1.0;
        this.dx = this.dy = this.da = this.dr = this.ds = this.dsX = this.dsY = 0.0;
        this.gx = this.gy = 0.0;
        this.frictX = this.frictY = 1.0;
        this.fadeOutSpeed = 0.1;
        this.bounceMul = 0.85;
        var value: Float = 0.0 * this.fps;
        var value2: Float = (value < 0.0 ? 0.0 : value);
        this.visible = !this.killed && value2 <= 0.0;
        this.delayF = value2;
        this.set_lifeS(1.0);
        this.pixel = false;
        this.bounds = HParticle.DEFAULT_BOUNDS;
        this.killOnLifeOut = false;
        this.groundY = Math.NaN;
        this.groupId = null;
        this.gravityFactor = gravityFactor;
        this.onStart = null;
        this.onKill = null;
        this.onBounce = null;
        this.onUpdate = null;
    }

    public function colorAnimS(from: Int, to: Int, t: Float): Void {
        this.fromColor = from;
        this.toColor = to;
        this.dColor = 1.0 / (t * this.fps);
        this.rColor = 0.0;
    }

    public function rnd(min: Float, max: Float, sign: Bool = false): Float {
        if (sign) {
            return (min + Math.random() * (max - min)) * (Std.random(2) * 2 - 1);
        }
        return min + Math.random() * (max - min);
    }

    public function irnd(min: Int, max: Int, sign: Bool = false): Int {
        if (sign) {
            return (min + Std.random(max - min + 1)) * (Std.random(2) * 2 - 1);
        }
        return min + Std.random(max - min + 1);
    }

    public function set_maxAlpha(v: Float): Float {
        if (v < this.a) {
            this.a = v;
        }
        this.maxAlpha = v;
        return v;
    }

    public function setCenterRatio(xr: Float, yr: Float): Void {
        var t2: h2d.Tile = this.t;
        t2.dx = -Std.int(xr * t2.width);
        t2.dy = -Std.int(yr * t2.height);
        this.animXr = xr;
        this.animYr = yr;
    }

    public function set_frict(v: Float): Float {
        this.frictY = v;
        this.frictX = v;
        return v;
    }

    public inline function get_frict(): Float {
        return (this.frictX + this.frictY) * 0.5;
    }

    public function uncolorize(): Void {
        this.r = this.g = this.b = 1.0;
    }

    public inline function colorize(c: Int, ratio: Float = 1.0): Void {
        var value: Float = cast(16777215, UInt) >>> 16;
        var value2: Float = value + ((cast(c, UInt) >>> 16) - value) * ratio;
        this.r = Std.int((value2 > 0.0 ? value2 + 0.5 : (value2 < 0.0 ? value2 - 0.5 : 0.0))) / 255.0;
        var value3: Float = cast(16777215, UInt) >>> 8 & 255;
        var value4: Float = value3 + ((cast(c, UInt) >>> 8 & 255) - value3) * ratio;
        this.g = Std.int((value4 > 0.0 ? value4 + 0.5 : (value4 < 0.0 ? value4 - 0.5 : 0.0))) / 255.0;
        var value5: Float = cast(16777215, UInt) & 255;
        var value6: Float = value5 + ((cast(c, UInt) & 255) - value5) * ratio;
        this.b = Std.int((value6 > 0.0 ? value6 + 0.5 : (value6 < 0.0 ? value6 - 0.5 : 0.0))) / 255.0;
    }

    public function fade(targetAlpha: Float, fadeInSpd: Float = 1.0, fadeOutSpd: Float = 1.0): Void {
        this.a = 0.0;
        if (targetAlpha < this.a) {
            this.a = targetAlpha;
        }
        this.maxAlpha = targetAlpha;
        this.da = targetAlpha * 0.1 * fadeInSpd;
        this.fadeOutSpeed = targetAlpha * 0.1 * fadeOutSpd;
    }

    public function setFadeS(targetAlpha: Float, fadeInDurationS: Float, fadeOutDurationS: Float): Void {
        this.a = 0.0;
        if (targetAlpha < this.a) {
            this.a = targetAlpha;
        }
        this.maxAlpha = targetAlpha;
        if (fadeInDurationS <= 0.0) {
            this.a = this.maxAlpha;
        } else {
            this.da = targetAlpha / (fadeInDurationS * this.fps);
        }
        if (fadeOutDurationS <= 0.0) {
            this.fadeOutSpeed = 99.0;
        } else {
            this.fadeOutSpeed = targetAlpha / (fadeOutDurationS * this.fps);
        }
    }

    public function fadeIn(alpha: Float, spd: Float): Void {
        this.a = 0.0;
        if (alpha < this.a) {
            this.a = alpha;
        }
        this.maxAlpha = alpha;
        this.da = spd;
    }

    public function toString(): String {
        return 'HPart@${this.x},${this.y} (lifeS=${this.get_remainingLifeS()})';
    }

    public function clone(): HParticle {
        var s: haxe.Serializer = new haxe.Serializer();
        s.useCache = true;
        s.serialize(this);
        return (cast haxe.Unserializer.run(s.toString()) : HParticle);
    }

    public inline function set_delayS(d: Float): Float {
        var value: Float = d * this.fps;
        var value2: Float = (value < 0.0 ? 0.0 : value);
        this.visible = !this.killed && value2 <= 0.0;
        this.delayF = value2;
        return d;
    }

    public inline function get_delayS(): Float {
        return this.delayF / this.fps;
    }

    public function set_delayF(d: Float): Float {
        var delayF: Float = (d < 0.0 ? 0.0 : d);
        this.visible = !this.killed && delayF <= 0.0;
        this.delayF = delayF;
        return delayF;
    }

    public function set_lifeS(v: Float): Float {
        var value: Float = this.fps * v;
        var value2: Float = (value > 0.0 ? value : 0.0);
        this.maxLifeF = value2;
        this.rLifeF = value2;
        return v;
    }

    public function set_lifeF(v: Float): Float {
        var maxLifeF: Float = (v > 0.0 ? v : 0.0);
        this.maxLifeF = maxLifeF;
        this.rLifeF = maxLifeF;
        return v;
    }

    public inline function mulLife(f: Float): Void {
        this.rLifeF *= f;
    }

    public inline function get_remainingLifeS(): Float {
        return this.rLifeF / this.fps;
    }

    public inline function get_curLifeRatio(): Float {
        return 1.0 - this.rLifeF / this.maxLifeF;
    }

    public function initAsKilled(): Void {
        if (this.killed) {
            return;
        }
        this.a = 0.0;
        this.set_lifeS(0.0);
        var value: Float = 0.0 * this.fps;
        var value2: Float = (value < 0.0 ? 0.0 : value);
        this.visible = !this.killed && value2 <= 0.0;
        this.delayF = value2;
        this.killed = true;
        this.visible = false;
    }

    public function kill(): Void {
        if (this.killed) {
            return;
        }
        if (this.onKill != null) {
            var cb: (Void -> Void) = this.onKill;
            this.onKill = null;
            cb();
        }
        this.initAsKilled();
        if (this.pool != null) {
            this.pool.free(this);
        }
    }

    public function dispose(): Void {
        super.remove();
        this.bounds = null;
        this.pool = null;
        this.poolNode = null;
    }

    public function isAlive(): Bool {
        return this.rLifeF > 0.0;
    }

    public inline function getSpeed(): Float {
        return Math.sqrt(this.dx * this.dx + this.dy * this.dy);
    }

    public function sign(): Int {
        return Std.random(2) * 2 - 1;
    }

    public function randFloat(f: Float): Float {
        return Std.random(Std.int(f * 10000.0)) / 10000.0;
    }

    public inline function moveAng(a: Float, spd: Float): Void {
        this.dx = Math.cos(a) * spd;
        this.dy = Math.sin(a) * spd;
    }

    public function moveTo(x: Float, y: Float, spd: Float): Void {
        var a: Float = Math.atan2(y - this.y, x - this.x);
        this.moveAng(a, spd);
    }

    public function moveAwayFrom(x: Float, y: Float, spd: Float): Void {
        var a: Float = Math.atan2(y - this.y, x - this.x);
        this.dx = -Math.cos(a) * spd;
        this.dy = -Math.sin(a) * spd;
    }

    public inline function getMoveAng(): Float {
        return Math.atan2(this.dy, this.dx);
    }

    public function applyAnimFrame(): Void {
        var animLib2: SpriteLib = this.animLib;
        var animId2: String = this.animId;
        var currentGroup: LibGroup = (animId2 == null ? animLib2.currentGroup : animLib2.groups.get(animId2));
        var f: Int = currentGroup.anim[Std.int(this.animCursor)];
        var animLib3: SpriteLib = this.animLib;
        var animId3: String = this.animId;
        var currentGroup2: LibGroup = (animId3 == null ? animLib3.currentGroup : animLib3.groups.get(animId3));
        var fd: FrameData = (currentGroup2 == null ? null : currentGroup2.frames[f]);
        var tile: h2d.Tile = this.animLib.getTile(this.animId, f);
        if (this.batchGroup != null && this.t.innerTex != tile.innerTex) {
            var currentFrameSpriteBatch: HSpriteBatch = this.batchGroup.getObjectFromTile(tile);
            if (currentFrameSpriteBatch != null) {
                if (this.batch != null) {
                    super.remove();
                }
                currentFrameSpriteBatch.add(this);
                this.t.setTexture(tile.innerTex);
            }
        }
        this.t.setPosition(tile.x, tile.y);
        this.t.setSize(tile.width, tile.height);
        this.t.dx = -Std.int(fd.realWid * this.animXr + fd.realX);
        this.t.dy = -Std.int(fd.realHei * this.animYr + fd.realY);
    }

    public function resetAnimCursor(): Void {
        this.animCursor = 0.0;
    }

    public function optimPow(v: Float, p: Float): Float {
        if (p != 1.0 && v != 0.0 && v != 1.0) {
            return Math.pow(v, p);
        }
        return v;
    }

    public function updatePart(dt: Float): Void {
        var self: HParticle = this;
        var value: Float = self.delayF - dt;
        var value2: Float = (value < 0.0 ? 0.0 : value);
        self.visible = !self.killed && value2 <= 0.0;
        self.delayF = value2;
        if (this.delayF <= 0.0 && !this.killed) {
            if (this.onStart != null) {
                var onStartCb: (Void -> Void) = this.onStart;
                this.onStart = null;
                onStartCb();
            }
            if (this.animId != null) {
                var animLib2: SpriteLib = this.animLib;
                var animId3: String = this.animId;
                var currentGroup: LibGroup;
                if (animId3 == null) {
                    currentGroup = animLib2.currentGroup;
                } else {
                    currentGroup = animLib2.groups.get(animId3);
                }
                var anim: Int = currentGroup.anim[Std.int(this.animCursor)];
                var animLib3: SpriteLib = this.animLib;
                var animId2: String = this.animId;
                var currentGroup2: LibGroup;
                if (animId2 == null) {
                    currentGroup2 = animLib3.currentGroup;
                } else {
                    currentGroup2 = animLib3.groups.get(animId2);
                }
                var frame: FrameData;
                if (currentGroup2 == null) {
                    frame = null;
                } else {
                    frame = currentGroup2.frames[anim];
                }
                var tile: h2d.Tile = this.animLib.getTile(this.animId, anim);
                if (this.batchGroup != null && this.t.innerTex != tile.innerTex) {
                    var objectFromTile: HSpriteBatch = this.batchGroup.getObjectFromTile(tile);
                    if (objectFromTile != null) {
                        if (this.batch != null) {
                            super.remove();
                        }
                        objectFromTile.add(this);
                        this.t.setTexture(tile.innerTex);
                    }
                }
                this.t.setPosition(tile.x, tile.y);
                this.t.setSize(tile.width, tile.height);
                this.t.dx = -Std.int(frame.realWid * this.animXr + frame.realX);
                this.t.dy = -Std.int(frame.realHei * this.animYr + frame.realY);
                var animLib4: SpriteLib = this.animLib;
                var animId4: String = this.animId;
                var value3: Float = (this.animCursor += this.animSpd * dt);
                var currentGroup3: LibGroup;
                if (animId4 == null) {
                    currentGroup3 = animLib4.currentGroup;
                } else {
                    currentGroup3 = animLib4.groups.get(animId4);
                }
                if (value3 >= currentGroup3.anim.length) {
                    if (this.animLoop) {
                        var animLib5: SpriteLib = this.animLib;
                        var animId5: String = this.animId;
                        this.animCursor -= ((animId5 == null ? animLib5.currentGroup : (animLib5.groups.get(animId5) : LibGroup)) : LibGroup).anim.length;
                    } else {
                        if (this.animStop) {
                            this.animId = null;
                            this.animLib = null;
                        } else {
                            this.animId = null;
                            this.animLib = null;
                            this.animCursor = 0.0;
                            this.kill();
                        }
                    }
                }
            }
            if (!this.killed) {
                this.dx += this.gx * dt;
                this.dy += this.gy * dt * this.gravityFactor;
                this.x += this.dx * dt;
                this.y += this.dy * dt;
                if (this.frictX == this.frictY) {
                    var frictX2: Float = this.frictX;
                    var frictDT: Float;
                    if (dt == 1.0 || frictX2 == 0.0 || frictX2 == 1.0) {
                        frictDT = frictX2;
                    } else {
                        frictDT = Math.pow(frictX2, dt);
                    }
                    this.dx *= frictDT;
                    this.dy *= frictDT;
                } else {
                    var frictX3: Float = this.frictX;
                    this.dx *= (dt == 1.0 || frictX3 == 0.0 || frictX3 == 1.0 ? frictX3 : Math.pow(frictX3, dt));
                    var frictY2: Float = this.frictY;
                    this.dy *= (dt == 1.0 || frictY2 == 0.0 || frictY2 == 1.0 ? frictY2 : Math.pow(frictY2, dt));
                }
                if (!Math.isNaN(this.groundY) && this.dy > 0.0 && this.y >= this.groundY) {
                    this.dy = -this.dy * this.bounceMul;
                    this.y = this.groundY - 1.0;
                    if (this.onBounce != null) {
                        this.onBounce();
                    }
                }
                if (!this.killed) {
                    this.rotation += this.dr * dt;
                    this.scaleX += (this.ds + this.dsX) * dt;
                    this.scaleY += (this.ds + this.dsY) * dt;
                    var scaleMul: Float = this.scaleMul;
                    var scaleMulDT: Float;
                    if (dt == 1.0 || scaleMul == 0.0 || scaleMul == 1.0) {
                        scaleMulDT = scaleMul;
                    } else {
                        scaleMulDT = Math.pow(scaleMul, dt);
                    }
                    this.scaleX *= scaleMulDT;
                    var scaleXMul: Float = this.scaleXMul;
                    this.scaleX *= (dt == 1.0 || scaleXMul == 0.0 || scaleXMul == 1.0 ? scaleXMul : Math.pow(scaleXMul, dt));
                    this.scaleY *= scaleMulDT;
                    var scaleYMul: Float = this.scaleYMul;
                    this.scaleY *= (dt == 1.0 || scaleYMul == 0.0 || scaleYMul == 1.0 ? scaleYMul : Math.pow(scaleYMul, dt));
                    var dsFrict2: Float = this.dsFrict;
                    this.ds *= (dt == 1.0 || dsFrict2 == 0.0 || dsFrict2 == 1.0 ? dsFrict2 : Math.pow(dsFrict2, dt));
                    var dsFrict3: Float = this.dsFrict;
                    this.dsX *= (dt == 1.0 || dsFrict3 == 0.0 || dsFrict3 == 1.0 ? dsFrict3 : Math.pow(dsFrict3, dt));
                    var dsFrict4: Float = this.dsFrict;
                    this.dsY *= (dt == 1.0 || dsFrict4 == 0.0 || dsFrict4 == 1.0 ? dsFrict4 : Math.pow(dsFrict4, dt));
                    if (!Math.isNaN(this.rColor)) {
                        var value4: Float = this.rColor + this.dColor * dt;
                        this.rColor = (value4 < 0.0 ? 0.0 : (value4 > 1.0 ? 1.0 : value4));
                        var fromColor: Int = this.fromColor;
                        var toColor: Int = this.toColor;
                        var rColor: Float = this.rColor;
                        var value5: Float = ((fromColor >>> 16) : UInt);
                        var value6: Float = value5 + (((toColor >>> 16) : UInt) - value5) * rColor;
                        var value7: Float = ((fromColor >>> 8 & 255) : UInt);
                        var value8: Float = value7 + (((toColor >>> 8 & 255) : UInt) - value7) * rColor;
                        var value9: Float = ((fromColor & 255) : UInt);
                        var value10: Float = value9 + (((toColor & 255) : UInt) - value9) * rColor;
                        var n: Int = Std.int((value6 > 0.0 ? value6 + 0.5 : (value6 < 0.0 ? value6 - 0.5 : 0.0))) << 16 | Std.int((value8 > 0.0 ? value8 + 0.5 : (value8 < 0.0 ? value8 - 0.5 : 0.0))) << 8 | Std.int((value10 > 0.0 ? value10 + 0.5 : (value10 < 0.0 ? value10 - 0.5 : 0.0)));
                        this.colorize(n);
                    }
                    if (this.rLifeF > 0.0 && this.da != 0.0) {
                        this.a += this.da * dt;
                        if (this.maxAlpha < this.a) {
                            this.da = 0.0;
                            this.a = this.maxAlpha;
                        }
                    }
                    this.rLifeF -= dt;
                    if (this.rLifeF <= 0.0) {
                        this.a -= this.fadeOutSpeed * dt;
                    } else {
                        if (this.alphaFlicker > 0.0) {
                            var flickervar: Float = this.alphaFlicker;
                            var value11: Float = this.a + Math.random() * flickervar * (Std.random(2) * 2 - 1);
                            var maxAlpha: Float = this.maxAlpha;
                            var maxAlpha3: Float;
                            if (value11 < 0.0) {
                                maxAlpha3 = 0.0;
                            } else {
                                if (maxAlpha < value11) {
                                    maxAlpha3 = maxAlpha;
                                } else {
                                    maxAlpha3 = value11;
                                }
                            }
                            this.a = maxAlpha3;
                        }
                    }
                    if (this.rLifeF <= 0.0 && (this.a <= 0.0 || this.killOnLifeOut) || this.bounds != null && (!(this.x >= this.bounds.xMin) || !(this.x < this.bounds.xMax) || !(this.y >= this.bounds.yMin) || !(this.y < this.bounds.yMax))) {
                        this.kill();
                    } else {
                        if (this.onUpdate != null) {
                            this.onUpdate(this);
                        }
                    }
                }
            }
        }
    }

    public function setBatchGroup(spriteBatchGroup: SpriteBatchGroup): Void {
        this.batchGroup = spriteBatchGroup;
    }

    public function __string(): hl.Bytes {
        return (@:privateAccess this.toString().bytes);
    }
}

@:native("libs.heaps._HParticle.HParticleNode")
class HParticleNode {
    public var p: HParticle;
    public var prev: HParticleNode;
    public var next: HParticleNode;

    public function new(p: HParticle) {
        this.next = null;
        this.prev = null;
        this.p = p;
    }

    public function unlink(): Void {
        this.prev.next = this.next;
        this.next.prev = this.prev;
        this.prev = null;
        this.next = null;
    }

    public function insertBefore(newNext: HParticleNode): Void {
        var newPrev: HParticleNode = newNext.prev;
        newNext.prev = this;
        newPrev.next = this;
        this.prev = newPrev;
        this.next = newNext;
    }
}

@:native("libs.heaps._HParticle.HParticleList")
class HParticleList {
    public var head: HParticleNode;
    public var tail: HParticleNode;

    public function new() {
        this.head = new HParticleNode(null);
        this.tail = new HParticleNode(null);
        this.head.next = this.tail;
        this.tail.prev = this.head;
    }

    public function first(): HParticleNode {
        return this.head.next;
    }

    public function last(): HParticleNode {
        return this.tail.prev;
    }

    public function isEmpty(): Bool {
        return this.head.next == this.tail;
    }
}

class ParticlePool {
    public var size: Int;
    public var nalloc: Int;
    public var busyList_DontKillEarly: HParticleList;
    public var busyList_Killable: HParticleList;
    public var freeList: HParticleList;
    public var excessAllocs: Int;
    public var oldAllocId: Null<Int>;
    public var particleLimiterPass: Int;
    public var particleLimiterBlock: Int;
    public var particleLimiterCount: Int;

    public function new(tile: h2d.Tile, count: Int, fps: Int) {
        this.particleLimiterCount = 0;
        this.size = count;
        this.nalloc = 0;
        this.busyList_DontKillEarly = new HParticleList();
        this.busyList_Killable = new HParticleList();
        this.freeList = new HParticleList();
        var size: Int = this.size;
        for (i in 0...size) {
            var p: HParticle;
            p = new HParticle(this, tile.clone(), fps);
            var pPoolNode: HParticleNode;
            pPoolNode = p.poolNode;
            p.poolNode.insertBefore(this.freeList.tail);
            p.poolIdx = i;
        }
        this.excessAllocs = 0;
    }

    public function alloc(sb: h2d.SpriteBatch, fxTile: tool.FxTileCache.FxTile, x: Float, y: Float, bDontKillEarly: Bool = false, pos: { var __alloc: Int; }, emptyTile: tool.FxTileCache.FxTile, ignoreParticleLimit: Bool = false, gravityFactor: Float = 1.0): HParticle {
        var node: HParticleNode;
        var t: h2d.Tile = fxTile.tile;
        this.particleLimiterPass = Main.ME.options.particleLimiterPass;
        this.particleLimiterBlock = Main.ME.options.particleLimiterBlock;
        if (this.particleLimiterBlock > 0 && emptyTile != null && fxTile.id >= 0 && !ignoreParticleLimit) {
            if (this.particleLimiterPass <= 0) {
                t = emptyTile.tile;
            } else {
                this.particleLimiterCount++;
                if (this.oldAllocId != null && this.oldAllocId == fxTile.id) {
                    if (this.particleLimiterPass < this.particleLimiterCount) {
                        t = emptyTile.tile;
                    }
                    if (this.particleLimiterCount >= this.particleLimiterPass + this.particleLimiterBlock) {
                        this.oldAllocId = null;
                    }
                } else {
                    this.oldAllocId = fxTile.id;
                    this.particleLimiterCount = 0;
                }
            }
        }
        if (this.nalloc < this.size) {
            node = this.freeList.last();
            this.nalloc++;
        } else {
            if (this.busyList_Killable.isEmpty()) {
                node = this.busyList_DontKillEarly.first();
            } else {
                node = this.busyList_Killable.first();
            }
            if (node.p.onKill != null) {
                node.p.onKill();
            }
            this.excessAllocs++;
        }
        node.unlink();
        if (bDontKillEarly) {
            node.insertBefore(this.busyList_DontKillEarly.tail);
        } else {
            node.insertBefore(this.busyList_Killable.tail);
        }
        node.p.reset(sb, t, x, y, gravityFactor);
        return node.p;
    }

    public function free(p: HParticle): Void {
        if (this.size <= 0) {
            return;
        }
        var node: HParticleNode = p.poolNode;
        node.unlink();
        node.insertBefore(this.freeList.tail);
        this.nalloc--;
    }

    public inline function getAllocateds(): Int {
        return this.nalloc;
    }

    public function killAll(): Void {
        var l: HParticleList = this.busyList_DontKillEarly;
        var p: HParticle;
        while (!l.isEmpty()) {
            p = l.first().p;
            if (p.onKill != null) {
                p.onKill();
            }
            p.reset(null, null);
            p.visible = false;
            this.free(p);
        }
        l = this.busyList_Killable;
        while (!l.isEmpty()) {
            p = l.first().p;
            if (p.onKill != null) {
                p.onKill();
            }
            p.reset(null, null);
            p.visible = false;
            this.free(p);
        }
    }

    public function dispose(): Void {
        var disposeList: ((HParticleList) -> Void) = function(L: HParticleList) {
        while (!L.isEmpty()) {
            var node: HParticleNode = L.first();
            node.p.dispose();
            node.unlink();
            this.size--;
        }
    };
        disposeList(this.busyList_DontKillEarly);
        disposeList(this.busyList_Killable);
        disposeList(this.freeList);
        this.nalloc = 0;
    }

    public function update(dt: Float, updateCb: ((HParticle) -> Void)): Void {
        var next: HParticleNode;
        var p: HParticle;
        var currentGroup: LibGroup;
        var currentGroup2: LibGroup;
        var frame: FrameData;
        var currentGroup3: LibGroup;
        var currentGroup4: LibGroup;
        var pFrictX5: Float;
        var pFrictX2_2: Float;
        var pFrictY3: Float;
        var pScaleMul3: Float;
        var pScaleXMul3: Float;
        var pScaleYMul3: Float;
        var pDsFrict7: Float;
        var pDsFrict8: Float;
        var pDsFrict9: Float;
        var pMaxAlpha3: Float;
        var currentGroup5: LibGroup;
        var currentGroup6: LibGroup;
        var frame2: FrameData;
        var currentGroup7: LibGroup;
        var currentGroup8: LibGroup;
        var pFrictX3_2: Float;
        var pFrictX4_2: Float;
        var pFrictY2_2: Float;
        var pScaleMul4: Float;
        var pScaleXMul4: Float;
        var pScaleYMul4: Float;
        var pDsFrict10: Float;
        var pDsFrict11: Float;
        var pDsFrict12: Float;
        var pMaxAlpha4: Float;
        var l: HParticleList = this.busyList_DontKillEarly;
        var node: HParticleNode = l.first();
        while (node != l.tail) {
            next = node.next;
            p = node.p;
            var value3: Float = p.delayF - dt;
            var value4: Float = (value3 < 0.0 ? 0.0 : value3);
            p.visible = !p.killed && value4 <= 0.0;
            p.delayF = value4;
            if (p.delayF <= 0.0 && !p.killed) {
                if (p.onStart != null) {
                    var pOnStart: (Void -> Void) = p.onStart;
                    p.onStart = null;
                    pOnStart();
                }
                if (p.animId != null) {
                    var pAnimLib: SpriteLib = p.animLib;
                    var pAnimId2: String = p.animId;
                    if (pAnimId2 == null) {
                        currentGroup = pAnimLib.currentGroup;
                    } else {
                        currentGroup = pAnimLib.groups.get(pAnimId2);
                    }
                    var anim: Int = currentGroup.anim[Std.int(p.animCursor)];
                    var pAnimLib2: SpriteLib = p.animLib;
                    var pAnimId: String = p.animId;
                    if (pAnimId == null) {
                        currentGroup2 = pAnimLib2.currentGroup;
                    } else {
                        currentGroup2 = pAnimLib2.groups.get(pAnimId);
                    }
                    if (currentGroup2 == null) {
                        frame = null;
                    } else {
                        frame = currentGroup2.frames[anim];
                    }
                    var tile: h2d.Tile = p.animLib.getTile(p.animId, anim);
                    if (p.batchGroup != null && p.t.innerTex != tile.innerTex) {
                        var objectFromTile: HSpriteBatch = p.batchGroup.getObjectFromTile(tile);
                        if (objectFromTile != null) {
                            if (p.batch != null) {
                                p.remove();
                            }
                            objectFromTile.add(p);
                            p.t.setTexture(tile.innerTex);
                        }
                    }
                    p.t.setPosition(tile.x, tile.y);
                    p.t.setSize(tile.width, tile.height);
                    p.t.dx = -Std.int(frame.realWid * p.animXr + frame.realX);
                    p.t.dy = -Std.int(frame.realHei * p.animYr + frame.realY);
                    var pAnimLib3: SpriteLib = p.animLib;
                    var pAnimId3: String = p.animId;
                    var animCursor: Float = p.animCursor + p.animSpd * dt;
                    p.animCursor = animCursor;
                    if (pAnimId3 == null) {
                        currentGroup3 = pAnimLib3.currentGroup;
                    } else {
                        currentGroup3 = pAnimLib3.groups.get(pAnimId3);
                    }
                    var animLength: Float = currentGroup3.anim.length;
                    if (animCursor >= animLength) {
                        if (p.animLoop) {
                            var pAnimLib4: SpriteLib = p.animLib;
                            var pAnimId4: String = p.animId;
                            var pAnimCursor: Float = p.animCursor;
                            if (pAnimId4 == null) {
                                currentGroup4 = pAnimLib4.currentGroup;
                            } else {
                                currentGroup4 = pAnimLib4.groups.get(pAnimId4);
                            }
                            p.animCursor = pAnimCursor - currentGroup4.anim.length;
                        } else {
                            if (p.animStop) {
                                p.animId = null;
                                p.animLib = null;
                            } else {
                                p.animId = null;
                                p.animLib = null;
                                p.animCursor = 0.0;
                                p.kill();
                            }
                        }
                    }
                }
                if (!p.killed) {
                    p.dx += p.gx * dt;
                    p.dy += p.gy * dt * p.gravityFactor;
                    p.x += p.dx * dt;
                    p.y += p.dy * dt;
                    if (p.frictX == p.frictY) {
                        var pFrictX: Float = p.frictX;
                        if (dt != 1.0 && pFrictX != 0.0 && pFrictX != 1.0) {
                            pFrictX5 = Math.pow(pFrictX, dt);
                        } else {
                            pFrictX5 = pFrictX;
                        }
                        p.dx *= pFrictX5;
                        p.dy *= pFrictX5;
                    } else {
                        var pFrictX2: Float = p.frictX;
                        var pDx: Float = p.dx;
                        if (dt != 1.0 && pFrictX2 != 0.0 && pFrictX2 != 1.0) {
                            pFrictX2_2 = Math.pow(pFrictX2, dt);
                        } else {
                            pFrictX2_2 = pFrictX2;
                        }
                        p.dx = pDx * pFrictX2_2;
                        var pFrictY: Float = p.frictY;
                        var pDy: Float = p.dy;
                        if (dt != 1.0 && pFrictY != 0.0 && pFrictY != 1.0) {
                            pFrictY3 = Math.pow(pFrictY, dt);
                        } else {
                            pFrictY3 = pFrictY;
                        }
                        p.dy = pDy * pFrictY3;
                    }
                    if (!Math.isNaN(p.groundY) && p.dy > 0.0 && p.y >= p.groundY) {
                        p.dy = -p.dy * p.bounceMul;
                        p.y = p.groundY - 1.0;
                        if (p.onBounce != null) {
                            p.onBounce();
                        }
                    }
                    if (!p.killed) {
                        p.rotation += p.dr * dt;
                        p.scaleX += (p.ds + p.dsX) * dt;
                        p.scaleY += (p.ds + p.dsY) * dt;
                        var pScaleMul: Float = p.scaleMul;
                        if (dt != 1.0 && pScaleMul != 0.0 && pScaleMul != 1.0) {
                            pScaleMul3 = Math.pow(pScaleMul, dt);
                        } else {
                            pScaleMul3 = pScaleMul;
                        }
                        p.scaleX *= pScaleMul3;
                        var pScaleXMul: Float = p.scaleXMul;
                        var pScaleX: Float = p.scaleX;
                        if (dt != 1.0 && pScaleXMul != 0.0 && pScaleXMul != 1.0) {
                            pScaleXMul3 = Math.pow(pScaleXMul, dt);
                        } else {
                            pScaleXMul3 = pScaleXMul;
                        }
                        p.scaleX = pScaleX * pScaleXMul3;
                        p.scaleY *= pScaleMul3;
                        var pScaleYMul: Float = p.scaleYMul;
                        var pScaleY: Float = p.scaleY;
                        if (dt != 1.0 && pScaleYMul != 0.0 && pScaleYMul != 1.0) {
                            pScaleYMul3 = Math.pow(pScaleYMul, dt);
                        } else {
                            pScaleYMul3 = pScaleYMul;
                        }
                        p.scaleY = pScaleY * pScaleYMul3;
                        var pDsFrict: Float = p.dsFrict;
                        var pDs: Float = p.ds;
                        if (dt != 1.0 && pDsFrict != 0.0 && pDsFrict != 1.0) {
                            pDsFrict7 = Math.pow(pDsFrict, dt);
                        } else {
                            pDsFrict7 = pDsFrict;
                        }
                        p.ds = pDs * pDsFrict7;
                        var pDsFrict2: Float = p.dsFrict;
                        var pDsX: Float = p.dsX;
                        if (dt != 1.0 && pDsFrict2 != 0.0 && pDsFrict2 != 1.0) {
                            pDsFrict8 = Math.pow(pDsFrict2, dt);
                        } else {
                            pDsFrict8 = pDsFrict2;
                        }
                        p.dsX = pDsX * pDsFrict8;
                        var pDsFrict3: Float = p.dsFrict;
                        var pDsY: Float = p.dsY;
                        if (dt != 1.0 && pDsFrict3 != 0.0 && pDsFrict3 != 1.0) {
                            pDsFrict9 = Math.pow(pDsFrict3, dt);
                        } else {
                            pDsFrict9 = pDsFrict3;
                        }
                        p.dsY = pDsY * pDsFrict9;
                        var isNaN: Bool = Math.isNaN(p.rColor);
                        if (!isNaN) {
                            var value5: Float = p.rColor + p.dColor * dt;
                            p.rColor = (value5 < 0.0 ? 0.0 : (value5 > 1.0 ? 1.0 : value5));
                            var pFromColor: Int = p.fromColor;
                            var pToColor: Int = p.toColor;
                            var pRColor: Float = p.rColor;
                            var value6: Float = ((pFromColor >>> 16) : UInt);
                            var value: Float = value6 + (((pToColor >>> 16) : UInt) - value6) * pRColor;
                            var value7: Float = ((pFromColor >>> 8 & 255) : UInt);
                            var value8: Float = value7 + (((pToColor >>> 8 & 255) : UInt) - value7) * pRColor;
                            var value9: Float = ((pFromColor & 255) : UInt);
                            var value2: Float = value9 + (((pToColor & 255) : UInt) - value9) * pRColor;
                            var n: Int = Std.int((value > 0.0 ? value + 0.5 : (value < 0.0 ? value - 0.5 : 0.0))) << 16 | Std.int((value8 > 0.0 ? value8 + 0.5 : (value8 < 0.0 ? value8 - 0.5 : 0.0))) << 8 | Std.int((value2 > 0.0 ? value2 + 0.5 : (value2 < 0.0 ? value2 - 0.5 : 0.0)));
                            p.colorize(n);
                        }
                        if (p.rLifeF > 0.0 && p.da != 0.0) {
                            p.a += p.da * dt;
                            if (p.maxAlpha < p.a) {
                                p.da = 0.0;
                                p.a = p.maxAlpha;
                            }
                        }
                        p.rLifeF -= dt;
                        if (p.rLifeF <= 0.0) {
                            p.a -= p.fadeOutSpeed * dt;
                        } else {
                            if (p.alphaFlicker > 0.0) {
                                var flickervar395: Float = p.alphaFlicker;
                                var value10: Float = p.a + Math.random() * flickervar395 * (Std.random(2) * 2 - 1);
                                var pMaxAlpha: Float = p.maxAlpha;
                                if (value10 < 0.0) {
                                    pMaxAlpha3 = 0.0;
                                } else {
                                    if (pMaxAlpha < value10) {
                                        pMaxAlpha3 = pMaxAlpha;
                                    } else {
                                        pMaxAlpha3 = value10;
                                    }
                                }
                                p.a = pMaxAlpha3;
                            }
                        }
                        if (p.rLifeF <= 0.0 && (p.a <= 0.0 || p.killOnLifeOut) || p.bounds != null && (!(p.x >= p.bounds.xMin) || !(p.x < p.bounds.xMax) || !(p.y >= p.bounds.yMin) || !(p.y < p.bounds.yMax))) {
                            p.kill();
                        } else {
                            if (p.onUpdate != null) {
                                p.onUpdate(p);
                            }
                        }
                    }
                }
            }
            if (!p.killed && updateCb != null) {
                updateCb(p);
            }
            node = next;
        }
        l = this.busyList_Killable;
        node = l.first();
        while (node != l.tail) {
            next = node.next;
            p = node.p;
            var value11: Float = p.delayF - dt;
            var value12: Float = (value11 < 0.0 ? 0.0 : value11);
            p.visible = !p.killed && value12 <= 0.0;
            p.delayF = value12;
            if (p.delayF <= 0.0 && !p.killed) {
                if (p.onStart != null) {
                    var pOnStart2: (Void -> Void) = p.onStart;
                    p.onStart = null;
                    pOnStart2();
                }
                if (p.animId != null) {
                    var pAnimLib5: SpriteLib = p.animLib;
                    var pAnimId5: String = p.animId;
                    if (pAnimId5 == null) {
                        currentGroup5 = pAnimLib5.currentGroup;
                    } else {
                        currentGroup5 = pAnimLib5.groups.get(pAnimId5);
                    }
                    var anim2: Int = currentGroup5.anim[Std.int(p.animCursor)];
                    var pAnimLib6: SpriteLib = p.animLib;
                    var pAnimId6: String = p.animId;
                    if (pAnimId6 == null) {
                        currentGroup6 = pAnimLib6.currentGroup;
                    } else {
                        currentGroup6 = pAnimLib6.groups.get(pAnimId6);
                    }
                    if (currentGroup6 == null) {
                        frame2 = null;
                    } else {
                        frame2 = currentGroup6.frames[anim2];
                    }
                    var tile2: h2d.Tile = p.animLib.getTile(p.animId, anim2);
                    if (p.batchGroup != null && p.t.innerTex != tile2.innerTex) {
                        var objectFromTile2: HSpriteBatch = p.batchGroup.getObjectFromTile(tile2);
                        if (objectFromTile2 != null) {
                            if (p.batch != null) {
                                p.remove();
                            }
                            objectFromTile2.add(p);
                            p.t.setTexture(tile2.innerTex);
                        }
                    }
                    p.t.setPosition(tile2.x, tile2.y);
                    p.t.setSize(tile2.width, tile2.height);
                    p.t.dx = -Std.int(frame2.realWid * p.animXr + frame2.realX);
                    p.t.dy = -Std.int(frame2.realHei * p.animYr + frame2.realY);
                    var pAnimLib7: SpriteLib = p.animLib;
                    var pAnimId7: String = p.animId;
                    var animCursor2: Float = p.animCursor + p.animSpd * dt;
                    p.animCursor = animCursor2;
                    if (pAnimId7 == null) {
                        currentGroup7 = pAnimLib7.currentGroup;
                    } else {
                        currentGroup7 = pAnimLib7.groups.get(pAnimId7);
                    }
                    var animLength2: Float = currentGroup7.anim.length;
                    if (animCursor2 >= animLength2) {
                        if (p.animLoop) {
                            var pAnimLib8: SpriteLib = p.animLib;
                            var pAnimId8: String = p.animId;
                            var pAnimCursor2: Float = p.animCursor;
                            if (pAnimId8 == null) {
                                currentGroup8 = pAnimLib8.currentGroup;
                            } else {
                                currentGroup8 = pAnimLib8.groups.get(pAnimId8);
                            }
                            p.animCursor = pAnimCursor2 - currentGroup8.anim.length;
                        } else {
                            if (p.animStop) {
                                p.animId = null;
                                p.animLib = null;
                            } else {
                                p.animId = null;
                                p.animLib = null;
                                p.animCursor = 0.0;
                                p.kill();
                            }
                        }
                    }
                }
                if (!p.killed) {
                    p.dx += p.gx * dt;
                    p.dy += p.gy * dt * p.gravityFactor;
                    p.x += p.dx * dt;
                    p.y += p.dy * dt;
                    if (p.frictX == p.frictY) {
                        var pFrictX3: Float = p.frictX;
                        if (dt != 1.0 && pFrictX3 != 0.0 && pFrictX3 != 1.0) {
                            pFrictX3_2 = Math.pow(pFrictX3, dt);
                        } else {
                            pFrictX3_2 = pFrictX3;
                        }
                        p.dx *= pFrictX3_2;
                        p.dy *= pFrictX3_2;
                    } else {
                        var pFrictX4: Float = p.frictX;
                        var pDx2: Float = p.dx;
                        if (dt != 1.0 && pFrictX4 != 0.0 && pFrictX4 != 1.0) {
                            pFrictX4_2 = Math.pow(pFrictX4, dt);
                        } else {
                            pFrictX4_2 = pFrictX4;
                        }
                        p.dx = pDx2 * pFrictX4_2;
                        var pFrictY2: Float = p.frictY;
                        var pDy2: Float = p.dy;
                        if (dt != 1.0 && pFrictY2 != 0.0 && pFrictY2 != 1.0) {
                            pFrictY2_2 = Math.pow(pFrictY2, dt);
                        } else {
                            pFrictY2_2 = pFrictY2;
                        }
                        p.dy = pDy2 * pFrictY2_2;
                    }
                    if (!Math.isNaN(p.groundY) && p.dy > 0.0 && p.y >= p.groundY) {
                        p.dy = -p.dy * p.bounceMul;
                        p.y = p.groundY - 1.0;
                        if (p.onBounce != null) {
                            p.onBounce();
                        }
                    }
                    if (!p.killed) {
                        p.rotation += p.dr * dt;
                        p.scaleX += (p.ds + p.dsX) * dt;
                        p.scaleY += (p.ds + p.dsY) * dt;
                        var pScaleMul2: Float = p.scaleMul;
                        if (dt != 1.0 && pScaleMul2 != 0.0 && pScaleMul2 != 1.0) {
                            pScaleMul4 = Math.pow(pScaleMul2, dt);
                        } else {
                            pScaleMul4 = pScaleMul2;
                        }
                        p.scaleX *= pScaleMul4;
                        var pScaleXMul2: Float = p.scaleXMul;
                        var pScaleX2: Float = p.scaleX;
                        if (dt != 1.0 && pScaleXMul2 != 0.0 && pScaleXMul2 != 1.0) {
                            pScaleXMul4 = Math.pow(pScaleXMul2, dt);
                        } else {
                            pScaleXMul4 = pScaleXMul2;
                        }
                        p.scaleX = pScaleX2 * pScaleXMul4;
                        p.scaleY *= pScaleMul4;
                        var pScaleYMul2: Float = p.scaleYMul;
                        var pScaleY2: Float = p.scaleY;
                        if (dt != 1.0 && pScaleYMul2 != 0.0 && pScaleYMul2 != 1.0) {
                            pScaleYMul4 = Math.pow(pScaleYMul2, dt);
                        } else {
                            pScaleYMul4 = pScaleYMul2;
                        }
                        p.scaleY = pScaleY2 * pScaleYMul4;
                        var pDsFrict4: Float = p.dsFrict;
                        var pDs2: Float = p.ds;
                        if (dt != 1.0 && pDsFrict4 != 0.0 && pDsFrict4 != 1.0) {
                            pDsFrict10 = Math.pow(pDsFrict4, dt);
                        } else {
                            pDsFrict10 = pDsFrict4;
                        }
                        p.ds = pDs2 * pDsFrict10;
                        var pDsFrict5: Float = p.dsFrict;
                        var pDsX2: Float = p.dsX;
                        if (dt != 1.0 && pDsFrict5 != 0.0 && pDsFrict5 != 1.0) {
                            pDsFrict11 = Math.pow(pDsFrict5, dt);
                        } else {
                            pDsFrict11 = pDsFrict5;
                        }
                        p.dsX = pDsX2 * pDsFrict11;
                        var pDsFrict6: Float = p.dsFrict;
                        var pDsY2: Float = p.dsY;
                        if (dt != 1.0 && pDsFrict6 != 0.0 && pDsFrict6 != 1.0) {
                            pDsFrict12 = Math.pow(pDsFrict6, dt);
                        } else {
                            pDsFrict12 = pDsFrict6;
                        }
                        p.dsY = pDsY2 * pDsFrict12;
                        var isNaN2: Bool = Math.isNaN(p.rColor);
                        if (!isNaN2) {
                            var value13: Float = p.rColor + p.dColor * dt;
                            p.rColor = (value13 < 0.0 ? 0.0 : (value13 > 1.0 ? 1.0 : value13));
                            var pFromColor2: Int = p.fromColor;
                            var pToColor2: Int = p.toColor;
                            var pRColor2: Float = p.rColor;
                            var value14: Float = ((pFromColor2 >>> 16) : UInt);
                            var value15: Float = value14 + (((pToColor2 >>> 16) : UInt) - value14) * pRColor2;
                            var value16: Float = ((pFromColor2 >>> 8 & 255) : UInt);
                            var value17: Float = value16 + (((pToColor2 >>> 8 & 255) : UInt) - value16) * pRColor2;
                            var value18: Float = ((pFromColor2 & 255) : UInt);
                            var value19: Float = value18 + (((pToColor2 & 255) : UInt) - value18) * pRColor2;
                            var n2: Int = Std.int((value15 > 0.0 ? value15 + 0.5 : (value15 < 0.0 ? value15 - 0.5 : 0.0))) << 16 | Std.int((value17 > 0.0 ? value17 + 0.5 : (value17 < 0.0 ? value17 - 0.5 : 0.0))) << 8 | Std.int((value19 > 0.0 ? value19 + 0.5 : (value19 < 0.0 ? value19 - 0.5 : 0.0)));
                            p.colorize(n2);
                        }
                        if (p.rLifeF > 0.0 && p.da != 0.0) {
                            p.a += p.da * dt;
                            if (p.maxAlpha < p.a) {
                                p.da = 0.0;
                                p.a = p.maxAlpha;
                            }
                        }
                        p.rLifeF -= dt;
                        if (p.rLifeF <= 0.0) {
                            p.a -= p.fadeOutSpeed * dt;
                        } else {
                            if (p.alphaFlicker > 0.0) {
                                var flickervar808: Float = p.alphaFlicker;
                                var value20: Float = p.a + Math.random() * flickervar808 * (Std.random(2) * 2 - 1);
                                var pMaxAlpha2: Float = p.maxAlpha;
                                if (value20 < 0.0) {
                                    pMaxAlpha4 = 0.0;
                                } else {
                                    if (pMaxAlpha2 < value20) {
                                        pMaxAlpha4 = pMaxAlpha2;
                                    } else {
                                        pMaxAlpha4 = value20;
                                    }
                                }
                                p.a = pMaxAlpha4;
                            }
                        }
                        if (p.rLifeF <= 0.0 && (p.a <= 0.0 || p.killOnLifeOut) || p.bounds != null && (!(p.x >= p.bounds.xMin) || !(p.x < p.bounds.xMax) || !(p.y >= p.bounds.yMin) || !(p.y < p.bounds.yMax))) {
                            p.kill();
                        } else {
                            if (p.onUpdate != null) {
                                p.onUpdate(p);
                            }
                        }
                    }
                }
            }
            if (!p.killed && updateCb != null) {
                updateCb(p);
            }
            node = next;
        }
        this.excessAllocs = 0;
    }
}
