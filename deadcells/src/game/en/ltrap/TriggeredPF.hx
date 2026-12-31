// This file has been completely decompiled.
package en.ltrap;

import level.LevelMap;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;

class TriggeredPF extends en.LevelTrap {
    public static var __eclids: Array<Int> = [4391, 41441, 38538];

    @:s public var triggerTime: Float;
    @:s public var isOpen: Bool;
    @:s public var leftEdge: Bool;
    @:s public var rightEdge: Bool;
    @:s public var triggerId: String;
    public var sprOffsetY: Float;
    public var tIdle: String;
    public var tDown: String;
    public var tUp: String;

    public function new(h: pr.Level, cx: Int, cy: Int, leftEdge: Bool, rightEdge: Bool, isOpen: Null<Bool> = false) {
        super(h, cx, cy);
        this.isOpen = cast(isOpen, Bool);
        this.leftEdge = leftEdge;
        this.rightEdge = rightEdge;
        this.triggerId = null;
        super.disableAllPhysics();
        super.setPosCase(cx, cy, 0.5, 1.0);
        this.triggerTime = 0.5;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var doColorize: Bool;
        if (this._level.map.biome.id == "PurpleGarden") {
            this.tIdle = "DLCPurple/unstablePlatformSmallPurpleUp";
            this.tDown = "DLCPurple/unstablePlatformSmallPurpleDown";
            this.tUp = "DLCPurple/unstablePlatformSmallPurpleUp";
            doColorize = false;
        } else {
            this.tIdle = "unstablePlatform";
            this.tDown = "unstablePlatformDown";
            this.tUp = "unstablePlatformUp";
            doColorize = true;
        }
        if (this._level.map.biome.id != "Throne" && this._level.map.biome.id != "Giant") {
            super.initSprite(Assets.gameElements, this.tIdle, 0.5, cast 0, Const.DP_ROOM_MAIN, null, null, null);
            if (doColorize) {
                var sprColor: h3d.Vector;
                sprColor = this.spr.color;
                var var45: Null<Float>;
                var45 = 1.0;
                if (var45 == null) {
                    var45 = 1.0;
                }
                var var53: Int;
                var53 = Std.int(cast(var45, Float) * 255.0) << 24 | 14712863;
                sprColor.x = (var53 >> 16 & 255) / 255.0;
                sprColor.y = (var53 >> 8 & 255) / 255.0;
                sprColor.z = (var53 & 255) / 255.0;
                sprColor.w = (var53 >>> 24) / 255.0;
            }
        } else {
            var tname: String = "unstablePlatformAlt";
            if (this.leftEdge && this.rightEdge) {
                tname = tname + "Solo";
            } else {
                if (this.leftEdge) {
                    tname = tname + "_L";
                } else {
                    if (this.rightEdge) {
                        tname = tname + "_R";
                    }
                }
            }
            super.initSprite(Assets.gameElements, tname, 0.5, cast 0, Const.DP_ROOM_MAIN, null, null, null);
        }
        this.sprOffsetY = 0.0;
        if (this.isOpen) {
            this.openGfx();
        }
    }

    public function openGfx(): Void {
        if (this._level.map.biome.id != "Throne" && this._level.map.biome.id != "Giant") {
            this.spr.get_anim().play(this.tDown, null, null);
        } else {
            this.visible = false;
            this._level.fx.breakGround(this.cx, this.cy, 1, 1);
        }
    }

    public function closeGfx(): Void {
        if (this._level.map.biome.id != "Throne" && this._level.map.biome.id != "Giant") {
            this.spr.get_anim().play(this.tUp, null, null).onEnd(function() {
                this.spr.set(null, this.tIdle);
            });
        } else {
            this.sprOffsetY = (6 + Std.random(7)) * (Std.random(2) * 2 - 1);
            var _tween: Tween = this.tw.create_(function(): Dynamic { return this.sprOffsetY; }, function(_setV: Dynamic): Void { this.sprOffsetY = cast(_setV, Float); }, null, 0.0, TType.TElasticEnd, 250.0);
            Tweenie.inlineL357(this.tw, function(): Dynamic { return this.spr.alpha; }, function(_setV: Dynamic): Void { this.spr.alpha = cast(_setV, Float); }, cast 0, 1.0, 200.0);
            this.visible = true;
        }
    }

    public override function init(): Void {
        super.init();
        this.setCollisionState(!this.isOpen);
    }

    public function setCollisionState(closed: Bool): Void {
        var var2: LevelMap = (this._level == null ? null : this._level.map);
        var c: Int = var2.collisions[this.cx + this.cy * var2.wid];
        c = c | 4;
        c = c | 32;
        c = c | 8;
        c = (closed ? c | 2 : c & -3);
        c = (closed ? c | 1 : c & -2);
        var var6: LevelMap = (this._level == null ? null : this._level.map);
        var6.collisions[this.cx + this.cy * var6.wid] = c;
        if (this.leftEdge || this.rightEdge) {
            if (this.leftEdge) {
                var var43: LevelMap = (this._level == null ? null : this._level.map);
                var43.addSpot(15, this.cx - 1, this.cy);
                if (closed) {
                    var var51: LevelMap = (this._level == null ? null : this._level.map);
                    var51.removeSpot(21, this.cx - 1, this.cy);
                } else {
                    var var59: LevelMap = (this._level == null ? null : this._level.map);
                    var59.addSpot(21, this.cx - 1, this.cy);
                }
            }
            if (this.rightEdge) {
                var var70: LevelMap = (this._level == null ? null : this._level.map);
                var70.addSpot(14, this.cx + 1, this.cy);
                if (closed) {
                    var var80: LevelMap = (this._level == null ? null : this._level.map);
                    var80.removeSpot(21, this.cx + 1, this.cy);
                } else {
                    var var88: LevelMap = (this._level == null ? null : this._level.map);
                    var88.addSpot(21, this.cx + 1, this.cy);
                }
            }
            if (this.leftEdge) {
                var var99: LevelMap = (this._level == null ? null : this._level.map);
                var99.addSpot(15, this.cx - 1, this.cy + 1);
                if (closed) {
                    var var111: LevelMap = (this._level == null ? null : this._level.map);
                    var111.removeSpot(21, this.cx - 1, this.cy + 1);
                } else {
                    var var120: LevelMap = (this._level == null ? null : this._level.map);
                    var120.addSpot(21, this.cx - 1, this.cy + 1);
                }
            }
            if (this.rightEdge) {
                var var133: LevelMap = (this._level == null ? null : this._level.map);
                var133.addSpot(14, this.cx + 1, this.cy + 1);
                if (closed) {
                    var var145: LevelMap = (this._level == null ? null : this._level.map);
                    var145.removeSpot(21, this.cx + 1, this.cy + 1);
                } else {
                    var var155: LevelMap = (this._level == null ? null : this._level.map);
                    var155.addSpot(21, this.cx + 1, this.cy + 1);
                }
            }
            if (this.leftEdge) {
                var var168: LevelMap = (this._level == null ? null : this._level.map);
                var168.addSpot(15, this.cx - 1, this.cy + 2);
                if (closed) {
                    var var180: LevelMap = (this._level == null ? null : this._level.map);
                    var180.removeSpot(21, this.cx - 1, this.cy + 2);
                } else {
                    var var190: LevelMap = (this._level == null ? null : this._level.map);
                    var190.addSpot(21, this.cx - 1, this.cy + 2);
                }
            }
            if (this.rightEdge) {
                var var203: LevelMap = (this._level == null ? null : this._level.map);
                var203.addSpot(14, this.cx + 1, this.cy + 2);
                if (closed) {
                    var var215: LevelMap = (this._level == null ? null : this._level.map);
                    var215.removeSpot(21, this.cx + 1, this.cy + 2);
                } else {
                    var var225: LevelMap = (this._level == null ? null : this._level.map);
                    var225.addSpot(21, this.cx + 1, this.cy + 2);
                }
            }
        }
    }

    public function open(): Void {
        if (this.isOpen) {
            return;
        }
        this.isOpen = true;
        this.openGfx();
        this.setCollisionState(false);
        var var4: Null<Int> = -1;
        if (var4 == null) {
            var4 = 0;
        }
        this._level.needReparsePlatforms(new tool.CPoint(this.cx, this.cy + cast(var4, Int)));
        if (this._level.map.biome.id != "Throne" && this._level.map.biome.id != "Giant") {
            var la: level.LevelAudio = this._level.lAudio;
            var loader: hxd.res.Loader = hxd.Res.get_loader();
            la.playEventAt((cast loader.loadCache("sfx/hero/step_trap.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 0.3, null, null);
        } else {
            var la2: level.LevelAudio = this._level.lAudio;
            var loader2: hxd.res.Loader = hxd.Res.get_loader();
            la2.playEventAt((cast loader2.loadCache("sfx/inter/crystal_trap_open.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 0.7, null, null);
        }
    }

    public function close(): Void {
        if (!this.isOpen) {
            return;
        }
        this.isOpen = false;
        this.closeGfx();
        this.setCollisionState(true);
        var var4: Null<Int> = -1;
        if (var4 == null) {
            var4 = 0;
        }
        this._level.needReparsePlatforms(new tool.CPoint(this.cx, this.cy + cast(var4, Int)));
    }

    public function toggle(): Bool {
        if (this.isOpen) {
            this.close();
        } else {
            this.open();
        }
        return this.isOpen;
    }

    public function setState(wantOpen: Bool): Void {
        if (wantOpen && !this.isOpen) {
            this.open();
        } else {
            if (!wantOpen && this.isOpen) {
                this.close();
            }
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var spr2: HSprite = this.spr;
        spr2.y -= 24.0 + this.sprOffsetY;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.ltrap.TriggeredPF.__eclids;
    }
}
