// This file has been completely decompiled.
package en.ltrap;

import level.LevelMap;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;
import libs.misc.Tweenie.TType;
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
        var tname: String;
        var tname2: Null<Float>;
        var centerFactorY: Null<Float>;
        var spr2: h2d.Object;
        var spr: HSprite;
        var sprPivot: SpritePivot;
        super.initGfx();
        super.initSprite(Assets.gameElements, "empty", null, null, null, null, null, null);
        var width: Int = this.width;
        for (i in 0...width) {
            var leftEdge: Bool = i == 0;
            var rightEdge: Bool = i == this.width - 1;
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
            spr = Assets.gameElements.h_get(tname, 0.5, 0.0, __dcNs, this.spr);
            spr.x = i * 24;
        }
        this.sprOffsetY = 0.0;
    }

    public function openGfx(): Void {
        this._level.fx.breakGround(this.cx, this.cy, this.width, 1);
        this.visible = false;
        var la: level.LevelAudio = this._level.lAudio;
        la.playEventAt(hxd.Res.sfx.inter.crystal_trap_open, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
    }

    public function closeGfx(): Void {
        this.sprOffsetY = (8 + Std.random(17)) * (Std.random(2) * 2 - 1);
        this.tw.createMs(this.sprOffsetY, 0.0, TType.TElasticEnd, 300.0);
        this.tw.createMs(this.spr.alpha, 0>1.0, 200.0);
        this.visible = true;
        var la: level.LevelAudio = this._level.lAudio;
        la.playEventAt(hxd.Res.sfx.inter.crystal_trap_close, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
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
            var levelMap: LevelMap = this.getLevelMap();
            var c: Int = levelMap.collisions[cx + this.cy * levelMap.wid];
            c = c | 4;
            c = c | 32;
            c = c | 8;
            c = (closed ? c | 2 : c & -3);
            c = (closed ? c | 1 : c & -2);
            var levelMap2: LevelMap = this.getLevelMap();
            var collisions: Array<Int>;
            collisions = cast levelMap2.collisions;
            var cellIdx: Int = cx + this.cy * levelMap2.wid;
            collisions[cellIdx] = c;
            var leftEdge: Bool = i == 0;
            var rightEdge: Bool = i == this.width - 1;
            if (!leftEdge && !rightEdge) {
                continue;
            }
            if (leftEdge) {
                var levelMap3: LevelMap = this.getLevelMap();
                levelMap3.addSpot(15, cx - 1, this.cy);
                if (closed) {
                    var levelMap4: LevelMap = this.getLevelMap();
                    levelMap4.removeSpot(21, cx - 1, this.cy);
                } else {
                    var levelMap5: LevelMap = this.getLevelMap();
                    levelMap5.addSpot(21, cx - 1, this.cy);
                }
            }
            if (rightEdge) {
                var levelMap6: LevelMap = this.getLevelMap();
                levelMap6.addSpot(14, cx + 1, this.cy);
                if (closed) {
                    var levelMap7: LevelMap = this.getLevelMap();
                    levelMap7.removeSpot(21, cx + 1, this.cy);
                } else {
                    var levelMap8: LevelMap = this.getLevelMap();
                    levelMap8.addSpot(21, cx + 1, this.cy);
                }
            }
            if (leftEdge) {
                var levelMap9: LevelMap = this.getLevelMap();
                levelMap9.addSpot(15, cx - 1, this.cy + 1);
                if (closed) {
                    var levelMap10: LevelMap = this.getLevelMap();
                    levelMap10.removeSpot(21, cx - 1, this.cy + 1);
                } else {
                    var levelMap11: LevelMap = this.getLevelMap();
                    levelMap11.addSpot(21, cx - 1, this.cy + 1);
                }
            }
            if (rightEdge) {
                var levelMap12: LevelMap = this.getLevelMap();
                levelMap12.addSpot(14, cx + 1, this.cy + 1);
                if (closed) {
                    var levelMap13: LevelMap = this.getLevelMap();
                    levelMap13.removeSpot(21, cx + 1, this.cy + 1);
                } else {
                    var levelMap14: LevelMap = this.getLevelMap();
                    levelMap14.addSpot(21, cx + 1, this.cy + 1);
                }
            }
            if (leftEdge) {
                var levelMap15: LevelMap = this.getLevelMap();
                levelMap15.addSpot(15, cx - 1, this.cy + 2);
                if (closed) {
                    var levelMap16: LevelMap = this.getLevelMap();
                    levelMap16.removeSpot(21, cx - 1, this.cy + 2);
                } else {
                    var levelMap17: LevelMap = this.getLevelMap();
                    levelMap17.addSpot(21, cx - 1, this.cy + 2);
                }
            }
            if (rightEdge) {
                var levelMap18: LevelMap = this.getLevelMap();
                levelMap18.addSpot(14, cx + 1, this.cy + 2);
                if (closed) {
                    var levelMap19: LevelMap = this.getLevelMap();
                    levelMap19.removeSpot(21, cx + 1, this.cy + 2);
                } else {
                    var levelMap20: LevelMap = this.getLevelMap();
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
            cd2.setF("pfClose", this.openedDurationS * this.cd.baseFps, false);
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
        cd2.setF("pfOpen", this.beforeOpenS * this.cd.baseFps, false);
    }

    public function close(): Void {
        if (this.ready) {
            return;
        }
        var cd2: tool.Cooldown = this.cd;
        cd2.unset("pfOpen");
        this.closeGfx();
        this.setCollisionState(true);
        this.ready = true;
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var spr2: HSprite = this.spr;
        spr2.y -= 24.0 + this.sprOffsetY;
        if (this.cd.has("pfOpen")) {
            var beforeOpenS2: Float = this.beforeOpenS;
            var frames: Float = this.cd.getF("pfOpen");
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
