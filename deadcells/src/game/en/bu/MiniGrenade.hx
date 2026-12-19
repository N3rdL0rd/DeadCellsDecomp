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
    public static var __clid: Int = hxbit.Serializer.registerClass(MiniGrenade);

    public var r: Float;
    public var weaponItem: tool.InventItem;
    public var maxBounces: Int;
    public var curBounces: Int;

    public function new(from: Entity, atk: tool.atk.AttackData, i: tool.InventItem, throwStrength: Null<Float> = 1.0, angDelta: Null<Float> = 0.3) {
        this.curBounces = 0;
        this.maxBounces = 0;
        this.r = 0.0;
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
        var spr2: HSprite = this.spr;
        var assetsGameElements: SpriteLib = Assets.gameElements;
        var lib2: SpriteLib = spr2.lib;
        if (0 < 0 || !lib2.groups.exists("miniGrenade") || (lib2.groups.get("miniGrenade") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "miniGrenade";
        }
        var var54: Int = (Std.random == null ? Std.random : Std.random)((lib2.groups.get("miniGrenade") : LibGroup).frames.length);
        if (assetsGameElements != null) {
            if (assetsGameElements.pages == null || assetsGameElements.pages.length == 0) {
                throw "sprite sheet has no backing texture, please generate one";
            }
            if (spr2.allocated && spr2.lib != null) {
                spr2.lib.removeChild(spr2);
            }
            spr2.lib = assetsGameElements;
            if (spr2.allocated) {
                spr2.lib.addChild(spr2);
            }
            if (spr2.pivot.isUndefined) {
                var pivot2: SpritePivot;
                pivot2 = spr2.pivot;
                pivot2.centerFactorX = spr2.lib.defaultCenterX;
                pivot2.centerFactorY = spr2.lib.defaultCenterY;
                pivot2.usingFactor = true;
                pivot2.isUndefined = false;
            }
        }
        if (spr2.groupName != "miniGrenade") {
            spr2.groupName = "miniGrenade";
        }
        if (!spr2.destroyed && spr2.lib != null && spr2.groupName != null) {
            var lib4: SpriteLib = spr2.lib;
            var groupName2: String = spr2.groupName;
            var var79: LibGroup;
            if (groupName2 == null) {
                var79 = lib4.currentGroup;
            } else {
                var79 = lib4.groups.get(groupName2);
            }
            spr2.group = var79;
            var lib3: SpriteLib = spr2.lib;
            var groupName3: String = spr2.groupName;
            var var83: LibGroup;
            if (groupName3 == null) {
                var83 = lib3.currentGroup;
            } else {
                var83 = lib3.groups.get(groupName3);
            }
            var var26: FrameData;
            if (var83 == null) {
                var26 = null;
            } else {
                var26 = var83.frames[var54];
            }
            spr2.frameData = var26;
            if (spr2.frameData == null) {
                throw 'Unknown frame: ${spr2.groupName}($var54)';
            }
            if (spr2.rawTile == null) {
                spr2.rawTile = spr2.lib.pages[spr2.frameData.page].clone();
            } else {
                spr2.rawTile.setTexture(spr2.lib.pages[spr2.frameData.page].innerTex);
            }
            if (spr2.lastPage != spr2.frameData.page && spr2.onPageChange != null) {
                spr2.onPageChange();
            }
            spr2.lastPage = spr2.frameData.page;
            spr2.setFrame(var54);
        } else {
            spr2.setEmptyTexture();
        }
        this.tail = en.BulletTail.Line(3318733, 1.0, cast 2);
        var var125: Null<Float> = cast 2;
        if (var125 == null) {
            var125 = 1.0;
        }
        super.removeAllLights(true);
        super.createLight(3836613, 1.2 * cast(var125, Float), 5.0 * (0.9 + Math.random() * 0.20000000000000007), 0.35);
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
        var var2: Int;
        if (this.dx > 0.0) {
            var2 = 1;
        } else {
            if (this.dx < 0.0) {
                var2 = -1;
            } else {
                var2 = this.dir;
            }
        }
        var var12: Int = (var2 >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var12) {
            this.onDirChange(var12);
        }
        this.dir = var12;
        this.r += (this.dx + this.bdx) * 0.8 * super.get_tmod();
        var spr2: HSprite = this.spr;
        spr2.posChanged = true;
        spr2.rotation = this.r;
        var spr3: HSprite = this.spr;
        spr3.posChanged = true;
        spr3.scaleX = this.dir;
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var var19: Bool;
        if (this.dy == 0.0) {
            if (this._level != null) {
                var var5: LevelMap;
                if (this._level == null) {
                    var5 = null;
                } else {
                    var5 = this._level.map;
                }
                if (var5 != null) {
                    var var25: LevelMap;
                    if (this._level == null) {
                        var25 = null;
                    } else {
                        var25 = this._level.map;
                    }
                    var cx2: Int;
                    cx2 = this.cx;
                    var var27: Int;
                    var27 = this.cy + 1;
                    var var51: LevelMap;
                    var var53: Int;
                    var var54: Int;
                    if (cx2 < 0 || cx2 >= var25.wid || var27 < 0 || var27 >= var25.hei || var25.collisions[cx2 + var27 * var25.wid] & 1 != 0) {
                        var yr2: Float;
                        yr2 = this.yr;
                        var var11: LevelMap;
                        if (this._level == null) {
                            var11 = null;
                        } else {
                            var11 = this._level.map;
                        }
                        var groundYr: Float;
                        groundYr = var11.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                        if (yr2 >= groundYr && this.dy == 0.0) {
                            var19 = true;
                        } else {
                            if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                if (this._level == null) {
                                    var51 = null;
                                } else {
                                    var51 = this._level.map;
                                }
                                var53 = this.cx;
                                var54 = this.cy;
                                var19 = var53 >= 0 && var53 < var51.wid && var54 >= 0 && var54 < var51.hei && var51.collisions[var53 + var54 * var51.wid] & 512 != 0;
                            } else {
                                var19 = false;
                            }
                        }
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var51 = null;
                            } else {
                                var51 = this._level.map;
                            }
                            var53 = this.cx;
                            var54 = this.cy;
                            var19 = var53 >= 0 && var53 < var51.wid && var54 >= 0 && var54 < var51.hei && var51.collisions[var53 + var54 * var51.wid] & 512 != 0;
                        } else {
                            var19 = false;
                        }
                    }
                } else {
                    var19 = false;
                }
            } else {
                var19 = false;
            }
        } else {
            var19 = false;
        }
        if (var19) {
            this.onReachSomething();
            super.destroy();
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return MiniGrenade.__eclids;
    }

    public override function getCLID(): Int {
        return MiniGrenade.__clid;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.r = 0.0;
        this.maxBounces = 0;
        this.curBounces = 0;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
    }

    public override dynamic function onBlock(byEnt: Bool): Void {
        this.onExplode();
    }

    public dynamic function onExplode(): Void {
    }
}
