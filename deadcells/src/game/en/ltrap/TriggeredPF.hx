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
                var value: Null<Float>;
                value = 1.0;
                if (value == null) {
                    value = 1.0;
                }
                var n: Int;
                n = Std.int(cast(value, Float) * 255.0) << 24 | 14712863;
                sprColor.x = (n >> 16 & 255) / 255.0;
                sprColor.y = (n >> 8 & 255) / 255.0;
                sprColor.z = (n & 255) / 255.0;
                sprColor.w = (n >>> 24) / 255.0;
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
        var levelMap: LevelMap = (this._level == null ? null : this._level.map);
        var c: Int = levelMap.collisions[this.cx + this.cy * levelMap.wid];
        c = c | 4;
        c = c | 32;
        c = c | 8;
        c = (closed ? c | 2 : c & -3);
        c = (closed ? c | 1 : c & -2);
        var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
        levelMap2.collisions[this.cx + this.cy * levelMap2.wid] = c;
        if (this.leftEdge || this.rightEdge) {
            if (this.leftEdge) {
                var levelMap3: LevelMap = (this._level == null ? null : this._level.map);
                levelMap3.addSpot(15, this.cx - 1, this.cy);
                if (closed) {
                    var levelMap4: LevelMap = (this._level == null ? null : this._level.map);
                    levelMap4.removeSpot(21, this.cx - 1, this.cy);
                } else {
                    var levelMap5: LevelMap = (this._level == null ? null : this._level.map);
                    levelMap5.addSpot(21, this.cx - 1, this.cy);
                }
            }
            if (this.rightEdge) {
                var levelMap6: LevelMap = (this._level == null ? null : this._level.map);
                levelMap6.addSpot(14, this.cx + 1, this.cy);
                if (closed) {
                    var levelMap7: LevelMap = (this._level == null ? null : this._level.map);
                    levelMap7.removeSpot(21, this.cx + 1, this.cy);
                } else {
                    var levelMap8: LevelMap = (this._level == null ? null : this._level.map);
                    levelMap8.addSpot(21, this.cx + 1, this.cy);
                }
            }
            if (this.leftEdge) {
                var levelMap9: LevelMap = (this._level == null ? null : this._level.map);
                levelMap9.addSpot(15, this.cx - 1, this.cy + 1);
                if (closed) {
                    var levelMap10: LevelMap = (this._level == null ? null : this._level.map);
                    levelMap10.removeSpot(21, this.cx - 1, this.cy + 1);
                } else {
                    var levelMap11: LevelMap = (this._level == null ? null : this._level.map);
                    levelMap11.addSpot(21, this.cx - 1, this.cy + 1);
                }
            }
            if (this.rightEdge) {
                var levelMap12: LevelMap = (this._level == null ? null : this._level.map);
                levelMap12.addSpot(14, this.cx + 1, this.cy + 1);
                if (closed) {
                    var levelMap13: LevelMap = (this._level == null ? null : this._level.map);
                    levelMap13.removeSpot(21, this.cx + 1, this.cy + 1);
                } else {
                    var levelMap14: LevelMap = (this._level == null ? null : this._level.map);
                    levelMap14.addSpot(21, this.cx + 1, this.cy + 1);
                }
            }
            if (this.leftEdge) {
                var levelMap15: LevelMap = (this._level == null ? null : this._level.map);
                levelMap15.addSpot(15, this.cx - 1, this.cy + 2);
                if (closed) {
                    var levelMap16: LevelMap = (this._level == null ? null : this._level.map);
                    levelMap16.removeSpot(21, this.cx - 1, this.cy + 2);
                } else {
                    var levelMap17: LevelMap = (this._level == null ? null : this._level.map);
                    levelMap17.addSpot(21, this.cx - 1, this.cy + 2);
                }
            }
            if (this.rightEdge) {
                var levelMap18: LevelMap = (this._level == null ? null : this._level.map);
                levelMap18.addSpot(14, this.cx + 1, this.cy + 2);
                if (closed) {
                    var levelMap19: LevelMap = (this._level == null ? null : this._level.map);
                    levelMap19.removeSpot(21, this.cx + 1, this.cy + 2);
                } else {
                    var levelMap20: LevelMap = (this._level == null ? null : this._level.map);
                    levelMap20.addSpot(21, this.cx + 1, this.cy + 2);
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
        var n: Null<Int> = -1;
        if (n == null) {
            n = 0;
        }
        this._level.needReparsePlatforms(new tool.CPoint(this.cx, this.cy + cast(n, Int)));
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
        var n: Null<Int> = -1;
        if (n == null) {
            n = 0;
        }
        this._level.needReparsePlatforms(new tool.CPoint(this.cx, this.cy + cast(n, Int)));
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
        var spr: HSprite = this.spr;
        spr.y -= 24.0 + this.sprOffsetY;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.ltrap.TriggeredPF.__eclids;
    }
}
