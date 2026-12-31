// This file has been completely decompiled.
package en.ltrap;

import level.LevelMap;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;
import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;

class UnstableGround extends en.LevelTrap {
    public static var __eclids: Array<Int> = [20588, 41441, 38538];

    @:s public var beforeOpenS: Float;
    @:s public var openedDurationS: Float;
    @:s public var ready: Bool;
    @:s public var width: Int;
    @:s public var unstable: Bool;
    public var sprOffsetY: Float;

    public function new(lvl: pr.Level, cx: Int, cy: Int, cw: Int) {
        super(lvl, cx, cy);
        this.width = cw;
        super.disableAllPhysics();
        super.setPosCase(cx, cy, 0.5, 1.0);
        this.beforeOpenS = 3.0;
        this.openedDurationS = 1.0;
        this.ready = true;
        this.unstable = false;
    }

    public override function initGfx(): Void {
        var __dcNs: Null<Bool> = null;
        var leftEdge: Bool;
        var rightEdge: Bool;
        var tname: String;
        var var34: Null<Float>;
        var var36: Null<Float>;
        var spr2: h2d.Object;
        var spr: HSprite;
        var sprPivot: SpritePivot;
        super.initGfx();
        super.initSprite(Assets.gameElements, "empty", null, null, null, null, null, null);
        var width2: Int = this.width;
        for (i in 0...width2) {
            leftEdge = i == 0;
            rightEdge = i == this.width - 1;
            tname = "unstablePlatformAlt";
            if (leftEdge && rightEdge) {
                tname = tname + "Solo";
            } else {
                if (leftEdge) {
                    tname = tname + "_L";
                } else {
                    if (rightEdge) {
                        tname = tname + "_R";
                    }
                }
            }
            var34 = 0.5;
            var36 = 0.0;
            spr2 = this.spr;
            if (var36 == null) {
                var36 = 0.0;
            }
            if (var34 == null) {
                var34 = 0.0;
            }
            spr = new HSprite(Assets.gameElements, tname, 0, null);
            if (spr2 != null) {
                spr2.addChild(spr);
            }
            sprPivot = spr.pivot;
            sprPivot.centerFactorX = cast(var34, Float);
            sprPivot.centerFactorY = cast(var36, Float);
            sprPivot.usingFactor = true;
            sprPivot.isUndefined = false;
            if (__dcNs != null) {
                spr.smooth = __dcNs;
            }
            spr.x = i * 24;
        }
        this.sprOffsetY = 0.0;
    }

    public function openGfx(): Void {
        this._level.fx.breakGround(this.cx, this.cy, this.width, 1);
        this.visible = false;
        var la: level.LevelAudio = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        la.playEventAt((cast loader.loadCache("sfx/inter/crystal_trap_open.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
    }

    public function closeGfx(): Void {
        this.sprOffsetY = (8 + Std.random(17)) * (Std.random(2) * 2 - 1);
        var tw2: Tweenie = this.tw;
        var _tween: Tween = tw2.create_(function(): Dynamic { return this.sprOffsetY; }, function(_setV: Dynamic): Void { this.sprOffsetY = cast(_setV, Float); }, null, 0.0, TType.TElasticEnd, 300.0);
        var tw3: Tweenie = this.tw;
        _tween = Tweenie.inlineL357(tw3, function(): Dynamic { return this.spr.alpha; }, function(_setV: Dynamic): Void { this.spr.alpha = cast(_setV, Float); }, cast 0, 1.0, 200.0);
        this.visible = true;
        var la: level.LevelAudio = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        la.playEventAt((cast loader.loadCache("sfx/inter/crystal_trap_close.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
    }

    public override function init(): Void {
        super.init();
        this.setCollisionState(true);
    }

    public function setCollisionState(closed: Bool): Void {
        var width2: Int = this.width;
        for (i in 0...width2) {
            var cx: Int;
            cx = this.cx + i;
            var var8: LevelMap;
            if (this._level == null) {
                var8 = null;
            } else {
                var8 = this._level.map;
            }
            var c: Int;
            c = var8.collisions[cx + this.cy * var8.wid];
            c = c | 4;
            c = c | 32;
            c = c | 8;
            c = (closed ? c | 2 : c & -3);
            c = (closed ? c | 1 : c & -2);
            var var11: LevelMap;
            if (this._level == null) {
                var11 = null;
            } else {
                var11 = this._level.map;
            }
            var collisions2: Array<Int>;
            collisions2 = cast var11.collisions;
            var var38: Int;
            var38 = cx + this.cy * var11.wid;
            collisions2[var38] = c;
            var leftEdge: Bool;
            leftEdge = i == 0;
            var rightEdge: Bool;
            rightEdge = i == this.width - 1;
            if (!leftEdge && !rightEdge) {
                continue;
            }
            if (leftEdge) {
                var var48: LevelMap;
                if (this._level == null) {
                    var48 = null;
                } else {
                    var48 = this._level.map;
                }
                var48.addSpot(15, cx - 1, this.cy);
                if (closed) {
                    var var55: LevelMap;
                    if (this._level == null) {
                        var55 = null;
                    } else {
                        var55 = this._level.map;
                    }
                    var55.removeSpot(21, cx - 1, this.cy);
                } else {
                    var var62: LevelMap;
                    if (this._level == null) {
                        var62 = null;
                    } else {
                        var62 = this._level.map;
                    }
                    var62.addSpot(21, cx - 1, this.cy);
                }
            }
            if (rightEdge) {
                var var71: LevelMap;
                if (this._level == null) {
                    var71 = null;
                } else {
                    var71 = this._level.map;
                }
                var71.addSpot(14, cx + 1, this.cy);
                if (closed) {
                    var var80: LevelMap;
                    if (this._level == null) {
                        var80 = null;
                    } else {
                        var80 = this._level.map;
                    }
                    var80.removeSpot(21, cx + 1, this.cy);
                } else {
                    var var87: LevelMap;
                    if (this._level == null) {
                        var87 = null;
                    } else {
                        var87 = this._level.map;
                    }
                    var87.addSpot(21, cx + 1, this.cy);
                }
            }
            if (leftEdge) {
                var var96: LevelMap;
                if (this._level == null) {
                    var96 = null;
                } else {
                    var96 = this._level.map;
                }
                var96.addSpot(15, cx - 1, this.cy + 1);
                if (closed) {
                    var var107: LevelMap;
                    if (this._level == null) {
                        var107 = null;
                    } else {
                        var107 = this._level.map;
                    }
                    var107.removeSpot(21, cx - 1, this.cy + 1);
                } else {
                    var var115: LevelMap;
                    if (this._level == null) {
                        var115 = null;
                    } else {
                        var115 = this._level.map;
                    }
                    var115.addSpot(21, cx - 1, this.cy + 1);
                }
            }
            if (rightEdge) {
                var var126: LevelMap;
                if (this._level == null) {
                    var126 = null;
                } else {
                    var126 = this._level.map;
                }
                var126.addSpot(14, cx + 1, this.cy + 1);
                if (closed) {
                    var var137: LevelMap;
                    if (this._level == null) {
                        var137 = null;
                    } else {
                        var137 = this._level.map;
                    }
                    var137.removeSpot(21, cx + 1, this.cy + 1);
                } else {
                    var var146: LevelMap;
                    if (this._level == null) {
                        var146 = null;
                    } else {
                        var146 = this._level.map;
                    }
                    var146.addSpot(21, cx + 1, this.cy + 1);
                }
            }
            if (leftEdge) {
                var var157: LevelMap;
                if (this._level == null) {
                    var157 = null;
                } else {
                    var157 = this._level.map;
                }
                var157.addSpot(15, cx - 1, this.cy + 2);
                if (closed) {
                    var var168: LevelMap;
                    if (this._level == null) {
                        var168 = null;
                    } else {
                        var168 = this._level.map;
                    }
                    var168.removeSpot(21, cx - 1, this.cy + 2);
                } else {
                    var var177: LevelMap;
                    if (this._level == null) {
                        var177 = null;
                    } else {
                        var177 = this._level.map;
                    }
                    var177.addSpot(21, cx - 1, this.cy + 2);
                }
            }
            if (rightEdge) {
                var var188: LevelMap;
                if (this._level == null) {
                    var188 = null;
                } else {
                    var188 = this._level.map;
                }
                var188.addSpot(14, cx + 1, this.cy + 2);
                if (closed) {
                    var var199: LevelMap;
                    if (this._level == null) {
                        var199 = null;
                    } else {
                        var199 = this._level.map;
                    }
                    var199.removeSpot(21, cx + 1, this.cy + 2);
                } else {
                    var var208: LevelMap;
                    if (this._level == null) {
                        var208 = null;
                    } else {
                        var208 = this._level.map;
                    }
                    var208.addSpot(21, cx + 1, this.cy + 2);
                }
            }
        }
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        super.onCooldownEnd(k, subIndex);
        if (k == "pfOpen") {
            this.openGfx();
            this.setCollisionState(false);
            var cd2: tool.Cooldown = this.cd;
            cd2._setF(933232640, this.openedDurationS * this.cd.baseFps, false);
        }
        if (k == "pfClose") {
            this.close();
        }
    }

    public function open(): Void {
        if (!this.ready) {
            return;
        }
        this.ready = false;
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(935329792, this.beforeOpenS * this.cd.baseFps, false);
    }

    public function close(): Void {
        if (this.ready) {
            return;
        }
        var cd2: tool.Cooldown = this.cd;
        cd2._unsetK(935329792);
        this.closeGfx();
        this.setCollisionState(true);
        this.ready = true;
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var spr2: HSprite = this.spr;
        spr2.y -= 24.0 + this.sprOffsetY;
        if (this.cd.fastCheck.exists(935329792)) {
            var beforeOpenS2: Float = this.beforeOpenS;
            var get2: tool.Cooldown.ToolCdInst = this.cd.fastCheck.get(935329792);
            var var24: Float = (get2 == null ? 0.0 : get2.frames);
            var q: Float = (beforeOpenS2 - var24 / this.cd.baseFps) / this.beforeOpenS;
            var spr3: HSprite = this.spr;
            var var41: Float = spr3.y + Std.random(Std.int(q * 3.0) + 1) * (Std.random(2) * 2 - 1);
            spr3.y = var41;
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.ready && this.unstable && pr.Game.ME.hero.cx >= this.cx && pr.Game.ME.hero.cx < this.cx + this.width && pr.Game.ME.hero.yr >= 0.6) {
            this.open();
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.ltrap.UnstableGround.__eclids;
    }
}
