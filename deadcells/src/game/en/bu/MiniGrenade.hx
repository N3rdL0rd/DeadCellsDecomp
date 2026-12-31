// This file has been completely decompiled.
package en.bu;

import level.LevelMap;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import level.LevelAudio.Event;

class MiniGrenade extends en.Bullet {
    public static var __eclids: Array<Int> = [31131, 1428, 38538];

    public var r: Float = 0.0;
    public var weaponItem: tool.InventItem;
    public var maxBounces: Int = 0;
    public var curBounces: Int = 0;

    public function new(from: Entity, atk: tool.atk.AttackData, i: tool.InventItem, throwStrength: Null<Float> = 1.0, angDelta: Null<Float> = 0.3) {
        var ang: Float = (from.dir == 1 ? 0.0 : -3.14) - cast(angDelta, Float) * from.dir;
        this.weaponItem = i;
        super(from, atk, ang, 0.8 * cast(throwStrength, Float), null);
        this.radius = 14.399999999999999;
        this.maxDist = (cast 11) * 24.0;
        this.hasGravity = true;
        this.gravity = (cast 0.065 : Float) * 0.85;
        this.endGravity = this.gravity * 1.3;
    }

    public override function init(): Void {
        super.init();
        var la: level.LevelAudio = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        var loop: Event = la.playEventOn((cast loader.loadCache("sfx/weapon/weapon_throwtorch_loop.wav", hxd.res.Sound) : hxd.res.Sound), this, null, null, null);
        var fadeOutTime: Null<Float> = null;
        loop.holdWhile(this.isAlive, true, fadeOutTime, null);
    }

    public override function initGfx(): Void {
        super.initGfx();
        var spr: HSprite = this.spr;
        var assetsGameElements: SpriteLib = Assets.gameElements;
        var random = Std.random;
        var lib: SpriteLib = spr.lib;
        var i: Int = 0;
        if (i < 0 || !lib.groups.exists("miniGrenade") || !(i < (lib.groups.get("miniGrenade") : LibGroup).frames.length)) {
            throw "Unknown group " + "miniGrenade";
        }
        var n: Int = (random == null ? Std.random : random)((lib.groups.get("miniGrenade") : LibGroup).frames.length);
        spr.set(assetsGameElements, "miniGrenade", n);
        this.tail = en.BulletTail.Line(3318733, 1.0, cast 2);
        var value: Null<Float> = cast 2;
        if (value == null) {
            value = 1.0;
        }
        super.removeAllLights(true);
        super.createLight(3836613, 1.2 * cast(value, Float), 5.0 * (0.9 + Math.random() * 0.20000000000000007), 0.35);
    }

    public override function blockOnCollision(): Void {
        if (this.curBounces < this.maxBounces) {
            this.curBounces++;
            this.cy--;
            this.dy *= -1.0;
        } else {
            super.blockOnCollision();
        }
    }

    public override function onReachSomething(): Void {
        super.onReachSomething();
        this.onExplode();
    }

    public override function dispose(): Void {
        super.dispose();
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var dir: Int;
        if (this.dx > 0.0) {
            dir = 1;
        } else {
            if (this.dx < 0.0) {
                dir = -1;
            } else {
                dir = this.dir;
            }
        }
        var dir2: Int = (dir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != dir2) {
            this.onDirChange(dir2);
        }
        @:bypassAccessor this.dir = dir2;
        this.r += (this.dx + this.bdx) * 0.8 * super.get_tmod();
        var spr2: HSprite = this.spr;
        spr2.rotation = this.r;
        var spr3: HSprite = this.spr;
        spr3.scaleX = this.dir;
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var flag: Bool;
        if (this.dy == 0.0) {
            if (this._level != null) {
                var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                if (levelMap != null) {
                    var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
                    var cx2: Int;
                    cx2 = this.cx;
                    var n: Int;
                    n = this.cy + 1;
                    var levelMap3: LevelMap;
                    var cx: Int;
                    var cy: Int;
                    if ((cx2 >= 0 && cx2 < levelMap2.wid && n >= 0 && n < levelMap2.hei ? levelMap2.collisions[cx2 + n * levelMap2.wid] & 1 != 0 : true) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                        flag = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                levelMap3 = null;
                            } else {
                                levelMap3 = this._level.map;
                            }
                            cx = this.cx;
                            cy = this.cy;
                            flag = cx >= 0 && cx < levelMap3.wid && cy >= 0 && cy < levelMap3.hei && levelMap3.collisions[cx + cy * levelMap3.wid] & 512 != 0;
                        } else {
                            flag = false;
                        }
                    }
                } else {
                    flag = false;
                }
            } else {
                flag = false;
            }
        } else {
            flag = false;
        }
        if (flag) {
            this.onReachSomething();
            super.destroy();
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return MiniGrenade.__eclids;
    }

    public override dynamic function onBlock(byEnt: Bool): Void {
        this.onExplode();
    }

    public dynamic function onExplode(): Void {
    }
}
