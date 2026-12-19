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
        var var10: LibGroup;
        if (animId2 == null) {
            var10 = animLib2.currentGroup;
        } else {
            var10 = animLib2.groups.get(animId2);
        }
        var var46: Int = var10.anim[Std.int(this.animCursor)];
        var animLib3: SpriteLib = this.animLib;
        var animId3: String = this.animId;
        var var16: LibGroup;
        if (animId3 == null) {
            var16 = animLib3.currentGroup;
        } else {
            var16 = animLib3.groups.get(animId3);
        }
        var var23: FrameData;
        if (var16 == null) {
            var23 = null;
        } else {
            var23 = var16.frames[var46];
        }
        var tile: h2d.Tile = this.animLib.getTile(this.animId, var46, (null : libs.heaps.slib.TileFlipMode));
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
        this.t.dx = -Std.int(var23.realWid * this.animXr + var23.realX);
        this.t.dy = -Std.int(var23.realHei * this.animYr + var23.realY);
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
        var var10: LibGroup;
        if (animId2 == null) {
            var10 = animLib2.currentGroup;
        } else {
            var10 = animLib2.groups.get(animId2);
        }
        var var46: Int = var10.anim[Std.int(this.animCursor)];
        var animLib3: SpriteLib = this.animLib;
        var animId3: String = this.animId;
        var var16: LibGroup;
        if (animId3 == null) {
            var16 = animLib3.currentGroup;
        } else {
            var16 = animLib3.groups.get(animId3);
        }
        var var23: FrameData;
        if (var16 == null) {
            var23 = null;
        } else {
            var23 = var16.frames[var46];
        }
        var tile: h2d.Tile = this.animLib.getTile(this.animId, var46, (null : libs.heaps.slib.TileFlipMode));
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
        this.t.dx = -Std.int(var23.realWid * this.animXr + var23.realX);
        this.t.dy = -Std.int(var23.realHei * this.animYr + var23.realY);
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
        var var10: LibGroup;
        if (animId2 == null) {
            var10 = animLib2.currentGroup;
        } else {
            var10 = animLib2.groups.get(animId2);
        }
        var var46: Int = var10.anim[Std.int(this.animCursor)];
        var animLib3: SpriteLib = this.animLib;
        var animId3: String = this.animId;
        var var16: LibGroup;
        if (animId3 == null) {
            var16 = animLib3.currentGroup;
        } else {
            var16 = animLib3.groups.get(animId3);
        }
        var var23: FrameData;
        if (var16 == null) {
            var23 = null;
        } else {
            var23 = var16.frames[var46];
        }
        var tile: h2d.Tile = this.animLib.getTile(this.animId, var46, (null : libs.heaps.slib.TileFlipMode));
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
        this.t.dx = -Std.int(var23.realWid * this.animXr + var23.realX);
        this.t.dy = -Std.int(var23.realHei * this.animYr + var23.realY);
    }

    public function setAnimSpeed(spd: Float): HParticle {
        this.animSpd = spd;
        return this;
    }

    public function setAnimDuration(d: Float): HParticle {
        var frame: Int = 0;
        if (this.animLib != null) {
            var animLib2: SpriteLib = this.animLib;
            var animId2: String = this.animId;
            if (animId2 == null || frame < 0 || !animLib2.groups.exists(animId2) || (animLib2.groups.get(animId2) : LibGroup).frames.length <= 0) {
                throw "Unknown group " + animId2;
            }
            var var19: LibGroup;
            if (animId2 == null) {
                var19 = animLib2.currentGroup;
            } else {
                var19 = animLib2.groups.get(animId2);
            }
            this.animSpd = var19.frames.length * (1.0 / d / 30.0);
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
        var var84: Float = 0.0 * this.fps;
        var var86: Float = (var84 < 0.0 ? 0.0 : var84);
        this.visible = !this.killed && var86 <= 0.0;
        this.delayF = var86;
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

    public function colorize(c: Int, ratio: Float = 1.0): Void {
        var var6: Float = (16777215 >>> 16 : UInt);
        var var8: Float = var6 + ((c >>> 16 : UInt) - var6) * ratio;
        this.r = Std.int((var8 > 0.0 ? var8 + 0.5 : (var8 < 0.0 ? var8 - 0.5 : 0.0))) / 255.0;
        var var33: Float = (16777215 >>> 8 & 255 : UInt);
        var var40: Float = var33 + ((c >>> 8 & 255 : UInt) - var33) * ratio;
        this.g = Std.int((var40 > 0.0 ? var40 + 0.5 : (var40 < 0.0 ? var40 - 0.5 : 0.0))) / 255.0;
        var var52: Float = (16777215 & 255 : UInt);
        var var57: Float = var52 + ((c & 255 : UInt) - var52) * ratio;
        this.b = Std.int((var57 > 0.0 ? var57 + 0.5 : (var57 < 0.0 ? var57 - 0.5 : 0.0))) / 255.0;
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

    public function set_delayS(d: Float): Float {
        var var2: Float = d * this.fps;
        var var8: Float = (var2 < 0.0 ? 0.0 : var2);
        this.visible = !this.killed && var8 <= 0.0;
        this.delayF = var8;
        return d;
    }

    public inline function get_delayS(): Float {
        return this.delayF / this.fps;
    }

    public function set_delayF(d: Float): Float {
        var var21: Float = (d < 0.0 ? 0.0 : d);
        this.visible = !this.killed && var21 <= 0.0;
        this.delayF = var21;
        return var21;
    }

    public function set_lifeS(v: Float): Float {
        var var6: Float = this.fps * v;
        var var4: Float = (var6 > 0.0 ? var6 : 0.0);
        this.maxLifeF = var4;
        this.rLifeF = var4;
        return v;
    }

    public function set_lifeF(v: Float): Float {
        var var2: Float = (v > 0.0 ? v : 0.0);
        this.maxLifeF = var2;
        this.rLifeF = var2;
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
        var var10: Float = 0.0 * this.fps;
        var var12: Float = (var10 < 0.0 ? 0.0 : var10);
        this.visible = !this.killed && var12 <= 0.0;
        this.delayF = var12;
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
        var var4: LibGroup;
        if (animId2 == null) {
            var4 = animLib2.currentGroup;
        } else {
            var4 = animLib2.groups.get(animId2);
        }
        var f: Int = var4.anim[Std.int(this.animCursor)];
        var animLib3: SpriteLib = this.animLib;
        var animId3: String = this.animId;
        var var11: LibGroup;
        if (animId3 == null) {
            var11 = animLib3.currentGroup;
        } else {
            var11 = animLib3.groups.get(animId3);
        }
        var fd: FrameData;
        if (var11 == null) {
            fd = null;
        } else {
            fd = var11.frames[f];
        }
        var tile: h2d.Tile = this.animLib.getTile(this.animId, f, (null : libs.heaps.slib.TileFlipMode));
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
        var var67: Float = this.delayF - dt;
        var var68: Float = (var67 < 0.0 ? 0.0 : var67);
        this.visible = !this.killed && var68 <= 0.0;
        this.delayF = var68;
        if (this.delayF <= 0.0 && !this.killed) {
            if (this.onStart != null) {
                var cb: (Void -> Void);
                cb = this.onStart;
                this.onStart = null;
                cb();
            }
            if (this.animId != null) {
                var animLib2: SpriteLib;
                animLib2 = this.animLib;
                var animId3: String;
                animId3 = this.animId;
                var var11: LibGroup;
                if (animId3 == null) {
                    var11 = animLib2.currentGroup;
                } else {
                    var11 = animLib2.groups.get(animId3);
                }
                var var75: Int;
                var75 = var11.anim[Std.int(this.animCursor)];
                var animLib3: SpriteLib;
                animLib3 = this.animLib;
                var animId2: String;
                animId2 = this.animId;
                var var17: LibGroup;
                if (animId2 == null) {
                    var17 = animLib3.currentGroup;
                } else {
                    var17 = animLib3.groups.get(animId2);
                }
                var var23: FrameData;
                if (var17 == null) {
                    var23 = null;
                } else {
                    var23 = var17.frames[var75];
                }
                var tile: h2d.Tile;
                tile = this.animLib.getTile(this.animId, var75, (null : libs.heaps.slib.TileFlipMode));
                if (this.batchGroup != null && this.t.innerTex != tile.innerTex) {
                    var objectFromTile: HSpriteBatch;
                    objectFromTile = this.batchGroup.getObjectFromTile(tile);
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
                this.t.dx = -Std.int(var23.realWid * this.animXr + var23.realX);
                this.t.dy = -Std.int(var23.realHei * this.animYr + var23.realY);
                var animLib4: SpriteLib;
                animLib4 = this.animLib;
                var animId4: String;
                animId4 = this.animId;
                var var109: Float;
                var109 = this.animCursor + this.animSpd * dt;
                this.animCursor = var109;
                var var110: LibGroup;
                if (animId4 == null) {
                    var110 = animLib4.currentGroup;
                } else {
                    var110 = animLib4.groups.get(animId4);
                }
                var animLength: Float;
                animLength = var110.anim.length;
                if (var109 >= animLength) {
                    if (this.animLoop) {
                        var animLib5: SpriteLib;
                        animLib5 = this.animLib;
                        var animId5: String;
                        animId5 = this.animId;
                        var animCursor2: Float;
                        animCursor2 = this.animCursor;
                        var var120: LibGroup;
                        if (animId5 == null) {
                            var120 = animLib5.currentGroup;
                        } else {
                            var120 = animLib5.groups.get(animId5);
                        }
                        this.animCursor = animCursor2 - var120.anim.length;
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
                    var frictX2: Float;
                    frictX2 = this.frictX;
                    var frictDT: Float;
                    if (dt != 1.0 && frictX2 != 0.0 && frictX2 != 1.0) {
                        frictDT = Math.pow(frictX2, dt);
                    } else {
                        frictDT = frictX2;
                    }
                    this.dx *= frictDT;
                    this.dy *= frictDT;
                } else {
                    var frictX3: Float;
                    frictX3 = this.frictX;
                    var dx2: Float;
                    dx2 = this.dx;
                    var var167: Float;
                    if (dt != 1.0 && frictX3 != 0.0 && frictX3 != 1.0) {
                        var167 = Math.pow(frictX3, dt);
                    } else {
                        var167 = frictX3;
                    }
                    this.dx = dx2 * var167;
                    var frictY2: Float;
                    frictY2 = this.frictY;
                    var dy2: Float;
                    dy2 = this.dy;
                    var var173: Float;
                    if (dt != 1.0 && frictY2 != 0.0 && frictY2 != 1.0) {
                        var173 = Math.pow(frictY2, dt);
                    } else {
                        var173 = frictY2;
                    }
                    this.dy = dy2 * var173;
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
                    var scaleMul2: Float;
                    scaleMul2 = this.scaleMul;
                    var scaleMulDT: Float;
                    if (dt != 1.0 && scaleMul2 != 0.0 && scaleMul2 != 1.0) {
                        scaleMulDT = Math.pow(scaleMul2, dt);
                    } else {
                        scaleMulDT = scaleMul2;
                    }
                    this.scaleX *= scaleMulDT;
                    var scaleXMul2: Float;
                    scaleXMul2 = this.scaleXMul;
                    var scaleX2: Float;
                    scaleX2 = this.scaleX;
                    var var217: Float;
                    if (dt != 1.0 && scaleXMul2 != 0.0 && scaleXMul2 != 1.0) {
                        var217 = Math.pow(scaleXMul2, dt);
                    } else {
                        var217 = scaleXMul2;
                    }
                    this.scaleX = scaleX2 * var217;
                    this.scaleY *= scaleMulDT;
                    var scaleYMul2: Float;
                    scaleYMul2 = this.scaleYMul;
                    var scaleY2: Float;
                    scaleY2 = this.scaleY;
                    var var225: Float;
                    if (dt != 1.0 && scaleYMul2 != 0.0 && scaleYMul2 != 1.0) {
                        var225 = Math.pow(scaleYMul2, dt);
                    } else {
                        var225 = scaleYMul2;
                    }
                    this.scaleY = scaleY2 * var225;
                    var dsFrict2: Float;
                    dsFrict2 = this.dsFrict;
                    var ds2: Float;
                    ds2 = this.ds;
                    var var231: Float;
                    if (dt != 1.0 && dsFrict2 != 0.0 && dsFrict2 != 1.0) {
                        var231 = Math.pow(dsFrict2, dt);
                    } else {
                        var231 = dsFrict2;
                    }
                    this.ds = ds2 * var231;
                    var dsFrict3: Float;
                    dsFrict3 = this.dsFrict;
                    var dsX2: Float;
                    dsX2 = this.dsX;
                    var var237: Float;
                    if (dt != 1.0 && dsFrict3 != 0.0 && dsFrict3 != 1.0) {
                        var237 = Math.pow(dsFrict3, dt);
                    } else {
                        var237 = dsFrict3;
                    }
                    this.dsX = dsX2 * var237;
                    var dsFrict4: Float;
                    dsFrict4 = this.dsFrict;
                    var dsY2: Float;
                    dsY2 = this.dsY;
                    var var243: Float;
                    if (dt != 1.0 && dsFrict4 != 0.0 && dsFrict4 != 1.0) {
                        var243 = Math.pow(dsFrict4, dt);
                    } else {
                        var243 = dsFrict4;
                    }
                    this.dsY = dsY2 * var243;
                    var var246: Bool;
                    var246 = Math.isNaN(this.rColor);
                    if (!var246) {
                        var var250: Float;
                        var250 = this.rColor + this.dColor * dt;
                        this.rColor = (var250 < 0.0 ? 0.0 : (var250 > 1.0 ? 1.0 : var250));
                        var fromColor2: Int;
                        fromColor2 = this.fromColor;
                        var toColor2: Int;
                        toColor2 = this.toColor;
                        var rColor2: Float;
                        rColor2 = this.rColor;
                        var var259: Float;
                        var259 = fromColor2 >>> 16;
                        var var50: Float;
                        var50 = var259 + ((toColor2 >>> 16) - var259) * rColor2;
                        var var268: Float;
                        var268 = fromColor2 >>> 8 & 255;
                        var var52: Float;
                        var52 = var268 + ((toColor2 >>> 8 & 255) - var268) * rColor2;
                        var var277: Float;
                        var277 = fromColor2 & 255;
                        var var54: Float;
                        var54 = var277 + ((toColor2 & 255) - var277) * rColor2;
                        var var303: Int;
                        var303 = Std.int((var50 > 0.0 ? var50 + 0.5 : (var50 < 0.0 ? var50 - 0.5 : 0.0))) << 16 | Std.int((var52 > 0.0 ? var52 + 0.5 : (var52 < 0.0 ? var52 - 0.5 : 0.0))) << 8 | Std.int((var54 > 0.0 ? var54 + 0.5 : (var54 < 0.0 ? var54 - 0.5 : 0.0)));
                        var var308: Float;
                        var308 = 16777215 >>> 16;
                        var var58: Float;
                        var58 = var308 + ((var303 >>> 16) - var308) * 1.0;
                        this.r = Std.int((var58 > 0.0 ? var58 + 0.5 : (var58 < 0.0 ? var58 - 0.5 : 0.0))) / 255.0;
                        var var326: Float;
                        var326 = 16777215 >>> 8 & 255;
                        var var333: Float;
                        var333 = var326 + ((var303 >>> 8 & 255) - var326) * 1.0;
                        this.g = Std.int((var333 > 0.0 ? var333 + 0.5 : (var333 < 0.0 ? var333 - 0.5 : 0.0))) / 255.0;
                        var var345: Float;
                        var345 = 16777215 & 255;
                        var var350: Float;
                        var350 = var345 + ((var303 & 255) - var345) * 1.0;
                        this.b = Std.int((var350 > 0.0 ? var350 + 0.5 : (var350 < 0.0 ? var350 - 0.5 : 0.0))) / 255.0;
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
                            var var393: Float;
                            var393 = this.a + Math.random() * this.alphaFlicker * (Std.random(2) * 2 - 1);
                            var maxAlpha2: Float;
                            maxAlpha2 = this.maxAlpha;
                            var var396: Float;
                            if (var393 < 0.0) {
                                var396 = 0.0;
                            } else {
                                if (maxAlpha2 < var393) {
                                    var396 = maxAlpha2;
                                } else {
                                    var396 = var393;
                                }
                            }
                            this.a = var396;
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
        var size2: Int = this.size;
        for (i in 0...size2) {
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
        var node: HParticleNode = null;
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
        var pOnStart: (Void -> Void);
        var pAnimLib: SpriteLib;
        var pAnimId2: String;
        var var17: LibGroup;
        var var83: Int;
        var pAnimLib2: SpriteLib;
        var pAnimId: String;
        var var23: LibGroup;
        var var29: FrameData;
        var tile: h2d.Tile;
        var objectFromTile: HSpriteBatch;
        var pAnimLib3: SpriteLib;
        var pAnimId3: String;
        var var112: Float;
        var var113: LibGroup;
        var animLength: Float;
        var pAnimLib4: SpriteLib;
        var pAnimId4: String;
        var pAnimCursor: Float;
        var var123: LibGroup;
        var pFrictX: Float;
        var var161: Float;
        var pFrictX2: Float;
        var pDx: Float;
        var var171: Float;
        var pFrictY: Float;
        var pDy: Float;
        var var177: Float;
        var pScaleMul: Float;
        var var215: Float;
        var pScaleXMul: Float;
        var pScaleX: Float;
        var var222: Float;
        var pScaleYMul: Float;
        var pScaleY: Float;
        var var230: Float;
        var pDsFrict: Float;
        var pDs: Float;
        var var236: Float;
        var pDsFrict2: Float;
        var pDsX: Float;
        var var242: Float;
        var pDsFrict3: Float;
        var pDsY: Float;
        var var248: Float;
        var var251: Bool;
        var var255: Float;
        var pFromColor: Int;
        var pToColor: Int;
        var pRColor: Float;
        var var263: Float;
        var var56: Float;
        var var272: Float;
        var var58: Float;
        var var281: Float;
        var var60: Float;
        var var307: Int;
        var var312: Float;
        var var64: Float;
        var var330: Float;
        var var337: Float;
        var var349: Float;
        var var354: Float;
        var var395: Float;
        var pMaxAlpha: Float;
        var var398: Float;
        var pOnStart2: (Void -> Void);
        var pAnimLib5: SpriteLib;
        var pAnimId5: String;
        var var435: LibGroup;
        var var441: Int;
        var pAnimLib6: SpriteLib;
        var pAnimId6: String;
        var var445: LibGroup;
        var var448: FrameData;
        var tile2: h2d.Tile;
        var objectFromTile2: HSpriteBatch;
        var pAnimLib7: SpriteLib;
        var pAnimId7: String;
        var var502: Float;
        var var503: LibGroup;
        var animLength2: Float;
        var pAnimLib8: SpriteLib;
        var pAnimId8: String;
        var pAnimCursor2: Float;
        var var513: LibGroup;
        var pFrictX3: Float;
        var var551: Float;
        var pFrictX4: Float;
        var pDx2: Float;
        var var561: Float;
        var pFrictY2: Float;
        var pDy2: Float;
        var var568: Float;
        var pScaleMul2: Float;
        var var606: Float;
        var pScaleXMul2: Float;
        var pScaleX2: Float;
        var var614: Float;
        var pScaleYMul2: Float;
        var pScaleY2: Float;
        var var623: Float;
        var pDsFrict4: Float;
        var pDs2: Float;
        var var630: Float;
        var pDsFrict5: Float;
        var pDsX2: Float;
        var var637: Float;
        var pDsFrict6: Float;
        var pDsY2: Float;
        var var644: Float;
        var var647: Bool;
        var var651: Float;
        var pFromColor2: Int;
        var pToColor2: Int;
        var pRColor2: Float;
        var var660: Float;
        var var666: Float;
        var var671: Float;
        var var679: Float;
        var var682: Float;
        var var688: Float;
        var var711: Int;
        var var716: Float;
        var var722: Float;
        var var737: Float;
        var var745: Float;
        var var758: Float;
        var var764: Float;
        var var808: Float;
        var pMaxAlpha2: Float;
        var var811: Float;
        var l: HParticleList = this.busyList_DontKillEarly;
        var node: HParticleNode = l.first();
        while (node != l.tail) {
            next = node.next;
            p = node.p;
            var var74: Float = p.delayF - dt;
            var var75: Float = (var74 < 0.0 ? 0.0 : var74);
            p.visible = !p.killed && var75 <= 0.0;
            p.delayF = var75;
            if (p.delayF <= 0.0 && !p.killed) {
                if (p.onStart != null) {
                    pOnStart = p.onStart;
                    p.onStart = null;
                    pOnStart();
                }
                if (p.animId != null) {
                    pAnimLib = p.animLib;
                    pAnimId2 = p.animId;
                    if (pAnimId2 == null) {
                        var17 = pAnimLib.currentGroup;
                    } else {
                        var17 = pAnimLib.groups.get(pAnimId2);
                    }
                    var83 = var17.anim[Std.int(p.animCursor)];
                    pAnimLib2 = p.animLib;
                    pAnimId = p.animId;
                    if (pAnimId == null) {
                        var23 = pAnimLib2.currentGroup;
                    } else {
                        var23 = pAnimLib2.groups.get(pAnimId);
                    }
                    if (var23 == null) {
                        var29 = null;
                    } else {
                        var29 = var23.frames[var83];
                    }
                    tile = p.animLib.getTile(p.animId, var83, (null : libs.heaps.slib.TileFlipMode));
                    if (p.batchGroup != null && p.t.innerTex != tile.innerTex) {
                        objectFromTile = p.batchGroup.getObjectFromTile(tile);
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
                    p.t.dx = -Std.int(var29.realWid * p.animXr + var29.realX);
                    p.t.dy = -Std.int(var29.realHei * p.animYr + var29.realY);
                    pAnimLib3 = p.animLib;
                    pAnimId3 = p.animId;
                    var112 = p.animCursor + p.animSpd * dt;
                    p.animCursor = var112;
                    if (pAnimId3 == null) {
                        var113 = pAnimLib3.currentGroup;
                    } else {
                        var113 = pAnimLib3.groups.get(pAnimId3);
                    }
                    animLength = var113.anim.length;
                    if (var112 >= animLength) {
                        if (p.animLoop) {
                            pAnimLib4 = p.animLib;
                            pAnimId4 = p.animId;
                            pAnimCursor = p.animCursor;
                            if (pAnimId4 == null) {
                                var123 = pAnimLib4.currentGroup;
                            } else {
                                var123 = pAnimLib4.groups.get(pAnimId4);
                            }
                            p.animCursor = pAnimCursor - var123.anim.length;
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
                        pFrictX = p.frictX;
                        if (dt != 1.0 && pFrictX != 0.0 && pFrictX != 1.0) {
                            var161 = Math.pow(pFrictX, dt);
                        } else {
                            var161 = pFrictX;
                        }
                        p.dx *= var161;
                        p.dy *= var161;
                    } else {
                        pFrictX2 = p.frictX;
                        pDx = p.dx;
                        if (dt != 1.0 && pFrictX2 != 0.0 && pFrictX2 != 1.0) {
                            var171 = Math.pow(pFrictX2, dt);
                        } else {
                            var171 = pFrictX2;
                        }
                        p.dx = pDx * var171;
                        pFrictY = p.frictY;
                        pDy = p.dy;
                        if (dt != 1.0 && pFrictY != 0.0 && pFrictY != 1.0) {
                            var177 = Math.pow(pFrictY, dt);
                        } else {
                            var177 = pFrictY;
                        }
                        p.dy = pDy * var177;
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
                        pScaleMul = p.scaleMul;
                        if (dt != 1.0 && pScaleMul != 0.0 && pScaleMul != 1.0) {
                            var215 = Math.pow(pScaleMul, dt);
                        } else {
                            var215 = pScaleMul;
                        }
                        p.scaleX *= var215;
                        pScaleXMul = p.scaleXMul;
                        pScaleX = p.scaleX;
                        if (dt != 1.0 && pScaleXMul != 0.0 && pScaleXMul != 1.0) {
                            var222 = Math.pow(pScaleXMul, dt);
                        } else {
                            var222 = pScaleXMul;
                        }
                        p.scaleX = pScaleX * var222;
                        p.scaleY *= var215;
                        pScaleYMul = p.scaleYMul;
                        pScaleY = p.scaleY;
                        if (dt != 1.0 && pScaleYMul != 0.0 && pScaleYMul != 1.0) {
                            var230 = Math.pow(pScaleYMul, dt);
                        } else {
                            var230 = pScaleYMul;
                        }
                        p.scaleY = pScaleY * var230;
                        pDsFrict = p.dsFrict;
                        pDs = p.ds;
                        if (dt != 1.0 && pDsFrict != 0.0 && pDsFrict != 1.0) {
                            var236 = Math.pow(pDsFrict, dt);
                        } else {
                            var236 = pDsFrict;
                        }
                        p.ds = pDs * var236;
                        pDsFrict2 = p.dsFrict;
                        pDsX = p.dsX;
                        if (dt != 1.0 && pDsFrict2 != 0.0 && pDsFrict2 != 1.0) {
                            var242 = Math.pow(pDsFrict2, dt);
                        } else {
                            var242 = pDsFrict2;
                        }
                        p.dsX = pDsX * var242;
                        pDsFrict3 = p.dsFrict;
                        pDsY = p.dsY;
                        if (dt != 1.0 && pDsFrict3 != 0.0 && pDsFrict3 != 1.0) {
                            var248 = Math.pow(pDsFrict3, dt);
                        } else {
                            var248 = pDsFrict3;
                        }
                        p.dsY = pDsY * var248;
                        var251 = Math.isNaN(p.rColor);
                        if (!var251) {
                            var255 = p.rColor + p.dColor * dt;
                            p.rColor = (var255 < 0.0 ? 0.0 : (var255 > 1.0 ? 1.0 : var255));
                            pFromColor = p.fromColor;
                            pToColor = p.toColor;
                            pRColor = p.rColor;
                            var263 = pFromColor >>> 16;
                            var56 = var263 + ((pToColor >>> 16) - var263) * pRColor;
                            var272 = pFromColor >>> 8 & 255;
                            var58 = var272 + ((pToColor >>> 8 & 255) - var272) * pRColor;
                            var281 = pFromColor & 255;
                            var60 = var281 + ((pToColor & 255) - var281) * pRColor;
                            var307 = Std.int((var56 > 0.0 ? var56 + 0.5 : (var56 < 0.0 ? var56 - 0.5 : 0.0))) << 16 | Std.int((var58 > 0.0 ? var58 + 0.5 : (var58 < 0.0 ? var58 - 0.5 : 0.0))) << 8 | Std.int((var60 > 0.0 ? var60 + 0.5 : (var60 < 0.0 ? var60 - 0.5 : 0.0)));
                            var312 = 16777215 >>> 16;
                            var64 = var312 + ((var307 >>> 16) - var312) * 1.0;
                            p.r = Std.int((var64 > 0.0 ? var64 + 0.5 : (var64 < 0.0 ? var64 - 0.5 : 0.0))) / 255.0;
                            var330 = 16777215 >>> 8 & 255;
                            var337 = var330 + ((var307 >>> 8 & 255) - var330) * 1.0;
                            p.g = Std.int((var337 > 0.0 ? var337 + 0.5 : (var337 < 0.0 ? var337 - 0.5 : 0.0))) / 255.0;
                            var349 = 16777215 & 255;
                            var354 = var349 + ((var307 & 255) - var349) * 1.0;
                            p.b = Std.int((var354 > 0.0 ? var354 + 0.5 : (var354 < 0.0 ? var354 - 0.5 : 0.0))) / 255.0;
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
                                var395 = p.a + Math.random() * p.alphaFlicker * (Std.random(2) * 2 - 1);
                                pMaxAlpha = p.maxAlpha;
                                if (var395 < 0.0) {
                                    var398 = 0.0;
                                } else {
                                    if (pMaxAlpha < var395) {
                                        var398 = pMaxAlpha;
                                    } else {
                                        var398 = var395;
                                    }
                                }
                                p.a = var398;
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
            var var420: Float = p.delayF - dt;
            var var422: Float = (var420 < 0.0 ? 0.0 : var420);
            p.visible = !p.killed && var422 <= 0.0;
            p.delayF = var422;
            if (p.delayF <= 0.0 && !p.killed) {
                if (p.onStart != null) {
                    pOnStart2 = p.onStart;
                    p.onStart = null;
                    pOnStart2();
                }
                if (p.animId != null) {
                    pAnimLib5 = p.animLib;
                    pAnimId5 = p.animId;
                    if (pAnimId5 == null) {
                        var435 = pAnimLib5.currentGroup;
                    } else {
                        var435 = pAnimLib5.groups.get(pAnimId5);
                    }
                    var441 = var435.anim[Std.int(p.animCursor)];
                    pAnimLib6 = p.animLib;
                    pAnimId6 = p.animId;
                    if (pAnimId6 == null) {
                        var445 = pAnimLib6.currentGroup;
                    } else {
                        var445 = pAnimLib6.groups.get(pAnimId6);
                    }
                    if (var445 == null) {
                        var448 = null;
                    } else {
                        var448 = var445.frames[var441];
                    }
                    tile2 = p.animLib.getTile(p.animId, var441, (null : libs.heaps.slib.TileFlipMode));
                    if (p.batchGroup != null && p.t.innerTex != tile2.innerTex) {
                        objectFromTile2 = p.batchGroup.getObjectFromTile(tile2);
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
                    p.t.dx = -Std.int(var448.realWid * p.animXr + var448.realX);
                    p.t.dy = -Std.int(var448.realHei * p.animYr + var448.realY);
                    pAnimLib7 = p.animLib;
                    pAnimId7 = p.animId;
                    var502 = p.animCursor + p.animSpd * dt;
                    p.animCursor = var502;
                    if (pAnimId7 == null) {
                        var503 = pAnimLib7.currentGroup;
                    } else {
                        var503 = pAnimLib7.groups.get(pAnimId7);
                    }
                    animLength2 = var503.anim.length;
                    if (var502 >= animLength2) {
                        if (p.animLoop) {
                            pAnimLib8 = p.animLib;
                            pAnimId8 = p.animId;
                            pAnimCursor2 = p.animCursor;
                            if (pAnimId8 == null) {
                                var513 = pAnimLib8.currentGroup;
                            } else {
                                var513 = pAnimLib8.groups.get(pAnimId8);
                            }
                            p.animCursor = pAnimCursor2 - var513.anim.length;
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
                        pFrictX3 = p.frictX;
                        if (dt != 1.0 && pFrictX3 != 0.0 && pFrictX3 != 1.0) {
                            var551 = Math.pow(pFrictX3, dt);
                        } else {
                            var551 = pFrictX3;
                        }
                        p.dx *= var551;
                        p.dy *= var551;
                    } else {
                        pFrictX4 = p.frictX;
                        pDx2 = p.dx;
                        if (dt != 1.0 && pFrictX4 != 0.0 && pFrictX4 != 1.0) {
                            var561 = Math.pow(pFrictX4, dt);
                        } else {
                            var561 = pFrictX4;
                        }
                        p.dx = pDx2 * var561;
                        pFrictY2 = p.frictY;
                        pDy2 = p.dy;
                        if (dt != 1.0 && pFrictY2 != 0.0 && pFrictY2 != 1.0) {
                            var568 = Math.pow(pFrictY2, dt);
                        } else {
                            var568 = pFrictY2;
                        }
                        p.dy = pDy2 * var568;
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
                        pScaleMul2 = p.scaleMul;
                        if (dt != 1.0 && pScaleMul2 != 0.0 && pScaleMul2 != 1.0) {
                            var606 = Math.pow(pScaleMul2, dt);
                        } else {
                            var606 = pScaleMul2;
                        }
                        p.scaleX *= var606;
                        pScaleXMul2 = p.scaleXMul;
                        pScaleX2 = p.scaleX;
                        if (dt != 1.0 && pScaleXMul2 != 0.0 && pScaleXMul2 != 1.0) {
                            var614 = Math.pow(pScaleXMul2, dt);
                        } else {
                            var614 = pScaleXMul2;
                        }
                        p.scaleX = pScaleX2 * var614;
                        p.scaleY *= var606;
                        pScaleYMul2 = p.scaleYMul;
                        pScaleY2 = p.scaleY;
                        if (dt != 1.0 && pScaleYMul2 != 0.0 && pScaleYMul2 != 1.0) {
                            var623 = Math.pow(pScaleYMul2, dt);
                        } else {
                            var623 = pScaleYMul2;
                        }
                        p.scaleY = pScaleY2 * var623;
                        pDsFrict4 = p.dsFrict;
                        pDs2 = p.ds;
                        if (dt != 1.0 && pDsFrict4 != 0.0 && pDsFrict4 != 1.0) {
                            var630 = Math.pow(pDsFrict4, dt);
                        } else {
                            var630 = pDsFrict4;
                        }
                        p.ds = pDs2 * var630;
                        pDsFrict5 = p.dsFrict;
                        pDsX2 = p.dsX;
                        if (dt != 1.0 && pDsFrict5 != 0.0 && pDsFrict5 != 1.0) {
                            var637 = Math.pow(pDsFrict5, dt);
                        } else {
                            var637 = pDsFrict5;
                        }
                        p.dsX = pDsX2 * var637;
                        pDsFrict6 = p.dsFrict;
                        pDsY2 = p.dsY;
                        if (dt != 1.0 && pDsFrict6 != 0.0 && pDsFrict6 != 1.0) {
                            var644 = Math.pow(pDsFrict6, dt);
                        } else {
                            var644 = pDsFrict6;
                        }
                        p.dsY = pDsY2 * var644;
                        var647 = Math.isNaN(p.rColor);
                        if (!var647) {
                            var651 = p.rColor + p.dColor * dt;
                            p.rColor = (var651 < 0.0 ? 0.0 : (var651 > 1.0 ? 1.0 : var651));
                            pFromColor2 = p.fromColor;
                            pToColor2 = p.toColor;
                            pRColor2 = p.rColor;
                            var660 = pFromColor2 >>> 16;
                            var666 = var660 + ((pToColor2 >>> 16) - var660) * pRColor2;
                            var671 = pFromColor2 >>> 8 & 255;
                            var679 = var671 + ((pToColor2 >>> 8 & 255) - var671) * pRColor2;
                            var682 = pFromColor2 & 255;
                            var688 = var682 + ((pToColor2 & 255) - var682) * pRColor2;
                            var711 = Std.int((var666 > 0.0 ? var666 + 0.5 : (var666 < 0.0 ? var666 - 0.5 : 0.0))) << 16 | Std.int((var679 > 0.0 ? var679 + 0.5 : (var679 < 0.0 ? var679 - 0.5 : 0.0))) << 8 | Std.int((var688 > 0.0 ? var688 + 0.5 : (var688 < 0.0 ? var688 - 0.5 : 0.0)));
                            var716 = 16777215 >>> 16;
                            var722 = var716 + ((var711 >>> 16) - var716) * 1.0;
                            p.r = Std.int((var722 > 0.0 ? var722 + 0.5 : (var722 < 0.0 ? var722 - 0.5 : 0.0))) / 255.0;
                            var737 = 16777215 >>> 8 & 255;
                            var745 = var737 + ((var711 >>> 8 & 255) - var737) * 1.0;
                            p.g = Std.int((var745 > 0.0 ? var745 + 0.5 : (var745 < 0.0 ? var745 - 0.5 : 0.0))) / 255.0;
                            var758 = 16777215 & 255;
                            var764 = var758 + ((var711 & 255) - var758) * 1.0;
                            p.b = Std.int((var764 > 0.0 ? var764 + 0.5 : (var764 < 0.0 ? var764 - 0.5 : 0.0))) / 255.0;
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
                                var808 = p.a + Math.random() * p.alphaFlicker * (Std.random(2) * 2 - 1);
                                pMaxAlpha2 = p.maxAlpha;
                                if (var808 < 0.0) {
                                    var811 = 0.0;
                                } else {
                                    if (pMaxAlpha2 < var808) {
                                        var811 = pMaxAlpha2;
                                    } else {
                                        var811 = var808;
                                    }
                                }
                                p.a = var811;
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
