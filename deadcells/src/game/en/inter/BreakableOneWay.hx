// This file has been completely decompiled.
package en.inter;

import level.LevelMap;
import level.Room;
import ui.HUD;
import libs.heaps.slib.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import shader.NormalMap;

class BreakableOneWay extends en.Interactive {
    public static var __eclids: Array<Int> = [22099, 47977, 38538];

    @:s public var cwid: Int;
    @:s public var chei: Int;
    public var cornerSprite: HSprite;

    public function new(lvl: pr.Level, x: Int, y: Int, w: Int, h: Int, jumpThroughIt: Bool) {
        super(lvl, x, y);
        this.cwid = w;
        this.chei = h;
        super.set_team(this._level.teamHero);
        super.setPosCase(x, y, 0.5, cast 1);
        super.disableAllPhysics();
        this.onScreenPadding = Std.int(Math.max(w, h) * 24.0);
        var n: Int = y + h;
        for (cy in y...n) {
            var n2: Int;
            n2 = x + w;
            for (cx in x...n2) {
                var lvlMap: LevelMap;
                lvlMap = lvl.map;
                var wid2: Int;
                wid2 = lvlMap.wid;
                var cdat: Int;
                cdat = lvlMap.collisions[cx + cy * lvlMap.wid];
                cdat = cdat | 1;
                cdat = cdat | 128;
                cdat = cdat | 2;
                cdat = (jumpThroughIt ? cdat | 8 : cdat & -9);
                cdat = cdat & -5;
                var lvlMap2: LevelMap;
                lvlMap2 = lvl.map;
                var collisions: Array<Int>;
                collisions = cast lvlMap2.collisions;
                var wid3: Int;
                wid3 = lvlMap2.wid;
                collisions[cx + cy * lvlMap2.wid] = cdat;
            }
        }
    }

    public override function isInQuadTree(): Bool {
        return true;
    }

    public override function initGfx(): Void {
        super.initGfx();
        if (this._level.map.id == "Shipwreck") {
            this.chooseSprite(this.cx, this.cy);
            this._level.scroller.addChildAt(this.spr, Const.DP_ROOM_BACK);
            this._level.scroller.under(this.spr);
            this._level.lDisp.applyLayerConf(this.spr, "MainProps");
            var cfg: { @:optional var gradientName: String; @:optional var gradientScale: Null<Float>; @:optional var layer: String; @:optional var lightDepth: Null<Float>; var lightType: Int; } = this._level.lDisp.level.lDisp.getLayerConf("MainProps");
            if (cfg != null && cfg.lightType != 0) {
                var shader: NormalMap;
                shader = new NormalMap(this._level.lDisp.level.norm);
                (cast this.spr.addShader(shader) : NormalMap);
                var shader_Scale__: h3d.Vector;
                shader_Scale__ = shader.scale;
                shader_Scale__.x = (this.spr.scaleX < 0.0 ? -1.0 : 1.0);
                shader_Scale__.y = 1.0;
                shader_Scale__.z = 1.0;
                shader_Scale__.w = 1.0;
            }
            if (this.cornerSprite != null) {
                this._level.scroller.addChildAt(this.cornerSprite, Const.DP_ROOM_BACK);
                this._level.scroller.under(this.cornerSprite);
                this._level.lDisp.applyLayerConf(this.cornerSprite, "MainProps");
                cfg = this._level.lDisp.level.lDisp.getLayerConf("MainProps");
                if (cfg != null && cfg.lightType != 0) {
                    var shader: NormalMap;
                    shader = new NormalMap(this._level.lDisp.level.norm);
                    (cast this.cornerSprite.addShader(shader) : NormalMap);
                    var shader_1Scale__: h3d.Vector;
                    shader_1Scale__ = shader.scale;
                    shader_1Scale__.x = (this.cornerSprite.scaleX < 0.0 ? -1.0 : 1.0);
                    shader_1Scale__.y = 1.0;
                    shader_1Scale__.z = 1.0;
                    shader_1Scale__.w = 1.0;
                }
            }
        }
    }

    public function chooseSprite(cx: Int, cy: Int): Void {
        var flag: Bool;
        var flag2: Bool;
        var flag3: Bool;
        var currentGroup: LibGroup;
        var levelMap: LevelMap = this._level.map;
        var lx: Int = cx - 1;
        var leftFree: Bool = lx >= 0 && lx < levelMap.wid && cy >= 0 && cy < levelMap.hei ? levelMap.collisions[lx + cy * levelMap.wid] & 225 == 1 : true;
        if (leftFree) {
            var levelMap: LevelMap = this._level.map;
            var leftCx: Int = cx - 1;
            if (leftCx >= 0 && leftCx < levelMap.wid && cy >= 0 && cy < levelMap.hei) {
                if (levelMap.collisions[leftCx + cy * levelMap.wid] & 8 != 0) {
                    if (levelMap.hasColl(leftCx, cy + 1)) {
                        flag = ({ var probeY: Int = cy - 1; leftCx >= 0 && leftCx < levelMap.wid && probeY >= 0 && probeY < levelMap.hei && levelMap.collisions[leftCx + probeY * levelMap.wid] & 512 != 0; });
                    } else {
                        flag = true;
                    }
                } else {
                    flag = false;
                }
            } else {
                flag = false;
            }
            var leftCorner: Bool = !flag;
        } else {
            var leftCorner: Bool = false;
        }
        var levelMap2: LevelMap = this._level.map;
        var rightCx: Int = cx + 1;
        var rightFree: Bool = rightCx >= 0 && rightCx < levelMap2.wid && cy >= 0 && cy < levelMap2.hei ? levelMap2.collisions[rightCx + cy * levelMap2.wid] & 225 == 1 : true;
        if (rightFree) {
            var levelMap: LevelMap = this._level.map;
            var rightCx: Int = cx + 1;
            if (rightCx >= 0 && rightCx < levelMap.wid && cy >= 0 && cy < levelMap.hei) {
                if (levelMap.collisions[rightCx + cy * levelMap.wid] & 8 != 0) {
                    if (levelMap.hasColl(rightCx, cy + 1)) {
                        flag2 = ({ var probeY: Int = cy - 1; rightCx >= 0 && rightCx < levelMap.wid && probeY >= 0 && probeY < levelMap.hei && levelMap.collisions[rightCx + probeY * levelMap.wid] & 512 != 0; });
                    } else {
                        flag2 = true;
                    }
                } else {
                    flag2 = false;
                }
            } else {
                flag2 = false;
            }
            var rightCorner: Bool = !flag2;
        } else {
            var rightCorner: Bool = false;
        }
        var isLadder: Bool = this._level.map.collisions[cx + (cy + 1) * this._level.map.wid] & 16 != 0;
        var t: String = "breakableWoodenPlatform";
        if (isLadder) {
            t = "ladderPlatform";
        } else {
            var levelMap: LevelMap = this._level.map;
            var nx: Int = cx - 1;
            if (nx >= 0 && nx < levelMap.wid && cy >= 0 && cy < levelMap.hei) {
                flag3 = levelMap.collisions[nx + cy * levelMap.wid] & 1 != 0;
            } else {
                flag3 = true;
            }
            if (!flag3) {
                t = t + "_left";
            } else {
                var levelMap: LevelMap = this._level.map;
                if (!(levelMap.hasColl(cx + 1, cy))) {
                    t = t + "_right";
                }
            }
        }
        var slib2: SpriteLib = this._level.slib;
        var slib3: SpriteLib = this._level.slib;
        var rnd: ((Int) -> Int) = null;
        var spriteFrame: Int = 0;
        if (t == null || spriteFrame < 0 || !slib3.groups.exists(t) || (slib3.groups.get(t) : LibGroup).frames.length <= spriteFrame) {
            throw "Unknown group " + t;
        }
        if (t == null) {
            currentGroup = slib3.currentGroup;
        } else {
            currentGroup = slib3.groups.get(t);
        }
                var n4: Null<Int> = (rnd == null ? Std.random : rnd)(currentGroup.frames.length);
        var __dcNp: Null<h2d.Object> = null;
        var __dcNs: Null<Bool> = null;
        var centerFactorX: Null<Float> = 0.5;
        var centerFactorY: Null<Float> = 1.0;
        if (centerFactorY == null) {
            centerFactorY = 0.0;
        }
        if (centerFactorX == null) {
            centerFactorX = 0.0;
        }
        if (n4 == null) {
            n4 = 0;
        }
        var hSprite: HSprite = new HSprite(slib2, t, n4);
        if (__dcNp != null) {
            __dcNp.addChild(hSprite);
        }
        var pivot: SpritePivot = hSprite.pivot;
        pivot.centerFactorX = cast(centerFactorX, Float);
        pivot.centerFactorY = cast(centerFactorY, Float);
        pivot.usingFactor = true;
        pivot.isUndefined = false;
        if (__dcNs != null) {
            hSprite.smooth = __dcNs;
        }
        this.spr = hSprite;
        var spr: HSprite = this.spr;
        spr.x = (cx + 0.5) * 24.0;
        spr.y = (cy + 1.0) * 24.0;
    }

    public override function minimapTracking(): Void {
        super.minimapTracking();
        HUD.ME.minimap.stopTracking(this);
        var user: User = (this._level == null ? null : this._level.game.user);
        if (user.itemMeta.hasPermanentItem("BreakableGroundKey")) {
            var roomAt: Room;
            if (this._level == null) {
                roomAt = null;
            } else {
                var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                roomAt = levelMap.getRoomAt(this.cx, this.cy);
            }
            if (roomAt != null) {
                var roomAt2: Room;
                if (this._level == null) {
                    roomAt2 = null;
                } else {
                    var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
                    roomAt2 = levelMap2.getRoomAt(this.cx, this.cy);
                }
                if (roomAt2.rType == "BreakableGroundGate") {
                    HUD.ME.minimap.track(this, 13421772, "minimapBreakableGround", null, null, null, null, null);
                }
            }
        }
    }

    public override function onDie(): Void {
        super.onDie();
        this.visible = false;
        var nx: Int = 2;
        var ny: Int = 1;
        var n: Int = this.cy + this.chei;
        for (cy in this.cy...n) {
            var n2: Int;
            n2 = this.cx + this.cwid;
            for (cx in this.cx...n2) {
                var levelMap: LevelMap;
                levelMap = this._level.map;
                var wid2: Int;
                wid2 = levelMap.wid;
                var cdat: Int;
                cdat = levelMap.collisions[cx + cy * levelMap.wid];
                cdat = cdat & -2 & -129 & -3 & -9 | 4;
                var levelMap2: LevelMap;
                levelMap2 = this._level.map;
                var collisions: Array<Int>;
                collisions = cast levelMap2.collisions;
                var wid3: Int;
                wid3 = levelMap2.wid;
                collisions[cx + cy * levelMap2.wid] = cdat;
            }
        }
        var n3: Int = this.cx + this.cwid;
        for (cx in this.cx...n3) {
            var n4: Int;
            n4 = this.cy + this.chei + 3;
            for (cy in this.cy + this.chei...n4) {
                this._level.map.removeSpot(21, cx, cy);
            }
        }
        this._level.fx.breakWoodGround(this.cx, this.cy, this.cwid, this.chei);
        this._level.needReparsePlatforms(null);
        this._level.game.hud.minimap.invalidateMinimap();
    }

    public override function disposeGfx(): Void {
        if (this.cornerSprite != null) {
            var cornerSprite: HSprite = this.cornerSprite;
            if (cornerSprite != null && cornerSprite.parent != null) {
                cornerSprite.parent.removeChild(cornerSprite);
            }
        }
        super.disposeGfx();
    }

    public override function postUpdate(): Void {
        super.postUpdate();
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        if (this.cornerSprite != null) {
            this.cornerSprite.set_visible(!this.isOutOfGame && this.visible);
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.BreakableOneWay.__eclids;
    }
}
