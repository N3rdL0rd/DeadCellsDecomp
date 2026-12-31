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
        var centerFactorX: Null<Float>;
        var centerFactorY: Null<Float>;
        var spr2: h2d.Object;
        var spr: HSprite;
        var sprPivot: SpritePivot;
        super.initGfx();
        super.initSprite(Assets.gameElements, "empty", null, null, null, null, null, null);
        var width: Int = this.width;
        for (i in 0...width) {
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
            centerFactorX = 0.5;
            centerFactorY = 0.0;
            spr2 = this.spr;
            if (centerFactorY == null) {
                centerFactorY = 0.0;
            }
            if (centerFactorX == null) {
                centerFactorX = 0.0;
            }
            spr = new HSprite(Assets.gameElements, tname, 0, null);
            if (spr2 != null) {
                spr2.addChild(spr);
            }
            sprPivot = spr.pivot;
            sprPivot.centerFactorX = cast(centerFactorX, Float);
            sprPivot.centerFactorY = cast(centerFactorY, Float);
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
        var width: Int = this.width;
        for (i in 0...width) {
            var cx: Int;
            cx = this.cx + i;
            var levelMap: LevelMap;
            if (this._level == null) {
                levelMap = null;
            } else {
                levelMap = this._level.map;
            }
            var c: Int;
            c = levelMap.collisions[cx + this.cy * levelMap.wid];
            c = c | 4;
            c = c | 32;
            c = c | 8;
            c = (closed ? c | 2 : c & -3);
            c = (closed ? c | 1 : c & -2);
            var levelMap2: LevelMap;
            if (this._level == null) {
                levelMap2 = null;
            } else {
                levelMap2 = this._level.map;
            }
            var collisions: Array<Int>;
            collisions = cast levelMap2.collisions;
            var n: Int;
            n = cx + this.cy * levelMap2.wid;
            collisions[n] = c;
            var leftEdge: Bool;
            leftEdge = i == 0;
            var rightEdge: Bool;
            rightEdge = i == this.width - 1;
            if (!leftEdge && !rightEdge) {
                continue;
            }
            if (leftEdge) {
                var levelMap3: LevelMap;
                if (this._level == null) {
                    levelMap3 = null;
                } else {
                    levelMap3 = this._level.map;
                }
                levelMap3.addSpot(15, cx - 1, this.cy);
                if (closed) {
                    var levelMap4: LevelMap;
                    if (this._level == null) {
                        levelMap4 = null;
                    } else {
                        levelMap4 = this._level.map;
                    }
                    levelMap4.removeSpot(21, cx - 1, this.cy);
                } else {
                    var levelMap5: LevelMap;
                    if (this._level == null) {
                        levelMap5 = null;
                    } else {
                        levelMap5 = this._level.map;
                    }
                    levelMap5.addSpot(21, cx - 1, this.cy);
                }
            }
            if (rightEdge) {
                var levelMap6: LevelMap;
                if (this._level == null) {
                    levelMap6 = null;
                } else {
                    levelMap6 = this._level.map;
                }
                levelMap6.addSpot(14, cx + 1, this.cy);
                if (closed) {
                    var levelMap7: LevelMap;
                    if (this._level == null) {
                        levelMap7 = null;
                    } else {
                        levelMap7 = this._level.map;
                    }
                    levelMap7.removeSpot(21, cx + 1, this.cy);
                } else {
                    var levelMap8: LevelMap;
                    if (this._level == null) {
                        levelMap8 = null;
                    } else {
                        levelMap8 = this._level.map;
                    }
                    levelMap8.addSpot(21, cx + 1, this.cy);
                }
            }
            if (leftEdge) {
                var levelMap9: LevelMap;
                if (this._level == null) {
                    levelMap9 = null;
                } else {
                    levelMap9 = this._level.map;
                }
                levelMap9.addSpot(15, cx - 1, this.cy + 1);
                if (closed) {
                    var levelMap10: LevelMap;
                    if (this._level == null) {
                        levelMap10 = null;
                    } else {
                        levelMap10 = this._level.map;
                    }
                    levelMap10.removeSpot(21, cx - 1, this.cy + 1);
                } else {
                    var levelMap11: LevelMap;
                    if (this._level == null) {
                        levelMap11 = null;
                    } else {
                        levelMap11 = this._level.map;
                    }
                    levelMap11.addSpot(21, cx - 1, this.cy + 1);
                }
            }
            if (rightEdge) {
                var levelMap12: LevelMap;
                if (this._level == null) {
                    levelMap12 = null;
                } else {
                    levelMap12 = this._level.map;
                }
                levelMap12.addSpot(14, cx + 1, this.cy + 1);
                if (closed) {
                    var levelMap13: LevelMap;
                    if (this._level == null) {
                        levelMap13 = null;
                    } else {
                        levelMap13 = this._level.map;
                    }
                    levelMap13.removeSpot(21, cx + 1, this.cy + 1);
                } else {
                    var levelMap14: LevelMap;
                    if (this._level == null) {
                        levelMap14 = null;
                    } else {
                        levelMap14 = this._level.map;
                    }
                    levelMap14.addSpot(21, cx + 1, this.cy + 1);
                }
            }
            if (leftEdge) {
                var levelMap15: LevelMap;
                if (this._level == null) {
                    levelMap15 = null;
                } else {
                    levelMap15 = this._level.map;
                }
                levelMap15.addSpot(15, cx - 1, this.cy + 2);
                if (closed) {
                    var levelMap16: LevelMap;
                    if (this._level == null) {
                        levelMap16 = null;
                    } else {
                        levelMap16 = this._level.map;
                    }
                    levelMap16.removeSpot(21, cx - 1, this.cy + 2);
                } else {
                    var levelMap17: LevelMap;
                    if (this._level == null) {
                        levelMap17 = null;
                    } else {
                        levelMap17 = this._level.map;
                    }
                    levelMap17.addSpot(21, cx - 1, this.cy + 2);
                }
            }
            if (rightEdge) {
                var levelMap18: LevelMap;
                if (this._level == null) {
                    levelMap18 = null;
                } else {
                    levelMap18 = this._level.map;
                }
                levelMap18.addSpot(14, cx + 1, this.cy + 2);
                if (closed) {
                    var levelMap19: LevelMap;
                    if (this._level == null) {
                        levelMap19 = null;
                    } else {
                        levelMap19 = this._level.map;
                    }
                    levelMap19.removeSpot(21, cx + 1, this.cy + 2);
                } else {
                    var levelMap20: LevelMap;
                    if (this._level == null) {
                        levelMap20 = null;
                    } else {
                        levelMap20 = this._level.map;
                    }
                    levelMap20.addSpot(21, cx + 1, this.cy + 2);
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
            var frames: Float = (get2 == null ? 0.0 : get2.frames);
            var q: Float = (beforeOpenS2 - frames / this.cd.baseFps) / this.beforeOpenS;
            var spr3: HSprite = this.spr;
            var y: Float = spr3.y + Std.random(Std.int(q * 3.0) + 1) * (Std.random(2) * 2 - 1);
            spr3.y = y;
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
