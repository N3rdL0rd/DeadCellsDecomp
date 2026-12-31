// This file has been completely decompiled.
package en.inter;

import level.LevelMap;
import level.Room;
import ui.HUD;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpritePivot;
import light.Visibility.Wall;
import shader.Outline;

class BreakableGround extends en.Interactive {
    public static var __eclids: Array<Int> = [32866, 47977, 38538];

    @:s public var cwid: Int;
    @:s public var chei: Int;
    public var root: h2d.Object;
    public var blocks: Array<HSprite>;
    public var rune: HSprite;
    public var shakes: haxe.ds.IntMap<Float>;
    public var lightSegment: Wall;
    public var int: Float = 0.0;

    public function new(lvl: pr.Level, x: Int, y: Int, w: Int, h: Int) {
        super(lvl, x, y);
        this.cwid = w;
        this.chei = h;
        super.set_team(this._level.teamHero);
        super.setPosCase(x, y, 0.0, 0.0);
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
                cdat = cdat | 1 | 128 | 2;
                var lvlMap2: LevelMap;
                lvlMap2 = lvl.map;
                var collisions: Array<Int>;
                collisions = cast lvlMap2.collisions;
                var wid3: Int;
                wid3 = lvlMap2.wid;
                collisions[cx + cy * lvlMap2.wid] = cdat;
            }
        }
        var n3: Int = x + w;
        for (cx1 in x...n3) {
            var n4: Int;
            n4 = y + h + 3;
            for (cy in y + h...n4) {
                lvl.map.addSpot(21, cx1, cy);
            }
        }
    }

    public override function initGfx(): Void {
        super.initGfx();
        this.shakes = new haxe.ds.IntMap<Float>();
        this.root = new h2d.Object(null);
        var n: Int = this.cwid * this.chei;
        var blocks: Array<HSprite> = ([] : Array<HSprite>);
        if (n > 0) {
            blocks[n - 1] = cast null;
        }
        this.blocks = blocks;
        this._level.scroller.addChildAt(this.root, Const.DP_FOREGROUND_BG);
        var n2: Null<Int> = 0;
        var centerFactorX: Null<Float> = 0.5;
        var centerFactorY: Null<Float> = 0.5;
        var smooth1: Null<Bool> = null;
        var parent1: h2d.Object = null;
        if (centerFactorY == null) {
            centerFactorY = 0.0;
        }
        if (centerFactorX == null) {
            centerFactorX = 0.0;
        }
        if (n2 == null) {
            n2 = 0;
        }
        var hSprite: HSprite = new HSprite(Assets.gameElements, "stompRune", n2, null);
        if (parent1 != null) {
            parent1.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(centerFactorX, Float);
        pivot2.centerFactorY = cast(centerFactorY, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (smooth1 != null) {
            hSprite.smooth = smooth1;
        }
        this.rune = hSprite;
        this._level.scroller.addChildAt(this.rune, Const.DP_FOREGROUND);
        this.rune.blendMode = h2d.BlendMode.Add;
        var root2: h2d.Object = this.root;
        root2.x = this.cx * 24;
        root2.y = this.cy * 24;
        this.lightSegment = this._level.scroller.lightVisibility.createDynamicWall();
        var midY: Int = (this.cy + (this.chei >> 1)) * 24;
        this.lightSegment.setValues(this.cx * 24 + 0.1, midY, (this.cx + this.cwid) * 24 - 0.1, midY);
        for (y in 0...this.chei) {
            for (x in 0...this.cwid) {
                var upper: Bool = y == 0;
                var lower: Bool = y == this.chei - 1;
                var smoothB: Null<Bool> = null;
                var root3: h2d.Object = this.root;
                var b: HSprite = new HSprite(this._level.slib, "dirt", 0, null);
                if (root3 != null) {
                    root3.addChild(b);
                }
                var bPivot: SpritePivot = b.pivot;
                bPivot.centerFactorX = 0.0;
                bPivot.centerFactorY = 0.0;
                bPivot.usingFactor = true;
                bPivot.isUndefined = false;
                if (smoothB != null) {
                    b.smooth = smoothB;
                }
                b.x = x * 24;
                b.y = y * 24;
                b.blendMode = h2d.BlendMode.None;
                this._level.lDisp.applyLayerConf(b, "MainFrontWalls");
                this.blocks[y * this.cwid + x] = b;
                if (upper) {
                    var centerFactorX2: Null<Float> = 0.0;
                    var centerFactorY2: Null<Float> = 1.0;
                    var smoothE: Null<Bool> = null;
                    if (centerFactorY2 == null) {
                        centerFactorY2 = 0.0;
                    }
                    if (centerFactorX2 == null) {
                        centerFactorX2 = 0.0;
                    }
                    var e: HSprite = new HSprite(this._level.slib, "ground", 0, null);
                    if (b != null) {
                        b.addChild(e);
                    }
                    var ePivot: SpritePivot = e.pivot;
                    ePivot.centerFactorX = cast(centerFactorX2, Float);
                    ePivot.centerFactorY = cast(centerFactorY2, Float);
                    ePivot.usingFactor = true;
                    ePivot.isUndefined = false;
                    if (smoothE != null) {
                        e.smooth = smoothE;
                    }
                    e.blendMode = h2d.BlendMode.None;
                    this._level.lDisp.applyLayerConf(e, "MainFrontWalls");
                }
                if (lower) {
                    var centerFactorX3: Null<Float> = 0.0;
                    var centerFactorY3: Null<Float> = -1.0;
                    var smoothE1: Null<Bool> = null;
                    if (centerFactorY3 == null) {
                        centerFactorY3 = 0.0;
                    }
                    if (centerFactorX3 == null) {
                        centerFactorX3 = 0.0;
                    }
                    var e1: HSprite = new HSprite(this._level.slib, "ceiling", 0, null);
                    if (b != null) {
                        b.addChild(e1);
                    }
                    var e1Pivot: SpritePivot = e1.pivot;
                    e1Pivot.centerFactorX = cast(centerFactorX3, Float);
                    e1Pivot.centerFactorY = cast(centerFactorY3, Float);
                    e1Pivot.usingFactor = true;
                    e1Pivot.isUndefined = false;
                    if (smoothE1 != null) {
                        e1.smooth = smoothE1;
                    }
                    e1.blendMode = h2d.BlendMode.None;
                    this._level.lDisp.applyLayerConf(e1, "MainFrontWalls");
                }
            }
        }
        var n3: Null<Int> = 0;
        var centerFactorX4: Null<Float> = 0.5;
        var centerFactorY4: Null<Float> = 0.5;
        var smooth2: Null<Bool> = null;
        var parent2: h2d.Object = null;
        if (centerFactorY4 == null) {
            centerFactorY4 = 0.0;
        }
        if (centerFactorX4 == null) {
            centerFactorX4 = 0.0;
        }
        if (n3 == null) {
            n3 = 0;
        }
        var hSprite2: HSprite = new HSprite(Assets.common, "wallSecret", n3, null);
        if (parent2 != null) {
            parent2.addChild(hSprite2);
        }
        var pivot3: SpritePivot = hSprite2.pivot;
        pivot3.centerFactorX = cast(centerFactorX4, Float);
        pivot3.centerFactorY = cast(centerFactorY4, Float);
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        if (smooth2 != null) {
            hSprite2.smooth = smooth2;
        }
        this.outlineDummy = hSprite2;
        this.outlineDummy.alpha = 0.0;
        var outlineDummy: HSprite = this.outlineDummy;
        outlineDummy.x = (this.cx + this.cwid * 0.5) * 24.0;
        outlineDummy.y = (this.cy + 0.5) * 24.0;
        this._level.scroller.addChildAt(this.outlineDummy, Const.DP_FOREGROUND);
        this.outlineColor = Main.ME.options.outlineSecretsColor;
        if (Main.ME.options.outlineSecrets) {
            this.enableOutline();
        }
    }

    public override function enableOutline(): Void {
        this.disableOutline();
        var outlineDummy: HSprite = this.outlineDummy;
        var iPoint: h2d.col.IPoint;
        if (!outlineDummy.destroyed && outlineDummy.lib != null && outlineDummy.groupName != null && outlineDummy.frameData != null) {
            var frameData: FrameData = outlineDummy.frameData;
            outlineDummy.rawTile.setPosition(frameData.x, frameData.y);
            outlineDummy.rawTile.setSize(frameData.wid, frameData.hei);
            var realX2: Float = frameData.realX;
            var realY2: Float = frameData.realY;
            var realWid: Float = frameData.realWid;
            var realHei: Float = frameData.realHei;
            iPoint = new h2d.col.IPoint();
            var pv: libs.heaps.slib.SpritePivot = outlineDummy.pivot;
            if (!pv.isUndefined && !pv.usingFactor) {
                iPoint.x = -Std.int(outlineDummy.pivot.coordX + realX2);
                iPoint.y = -Std.int(outlineDummy.pivot.coordY + realY2);
            } else {
                var pv2: libs.heaps.slib.SpritePivot = outlineDummy.pivot;
                if (!pv2.isUndefined && pv2.usingFactor) {
                    iPoint.x = -Std.int(realWid * outlineDummy.pivot.centerFactorX + realX2);
                    iPoint.y = -Std.int(realHei * outlineDummy.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = outlineDummy.rawTile.width;
            var rawTileHeight: Float = outlineDummy.rawTile.height;
            iPoint = new h2d.col.IPoint();
            var pv3: libs.heaps.slib.SpritePivot = outlineDummy.pivot;
            if (!pv3.isUndefined && !pv3.usingFactor) {
                iPoint.x = -Std.int(outlineDummy.pivot.coordX);
                iPoint.y = -Std.int(outlineDummy.pivot.coordY);
            } else {
                var pv4: libs.heaps.slib.SpritePivot = outlineDummy.pivot;
                if (!pv4.isUndefined && pv4.usingFactor) {
                    iPoint.x = -Std.int(rawTileWidth * outlineDummy.pivot.centerFactorX);
                    iPoint.y = -Std.int(rawTileHeight * outlineDummy.pivot.centerFactorY);
                }
            }
        }
        outlineDummy.rawTile.dx = iPoint.x;
        outlineDummy.rawTile.dy = iPoint.y;
        var curTex: h3d.mat.Texture = outlineDummy.rawTile.innerTex;
        this.outlineShader = new Outline(curTex, this.outlineColor);
        this.outlineShader.threshold = 0.2;
        (cast this.outlineDummy.addShader(this.outlineShader) : Outline);
    }

    public override function disableOutline(): Void {
        if (this.outlineShader != null) {
            this.outlineDummy.removeShader(this.outlineShader);
            this.outlineShader = null;
        }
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
                var map2: LevelMap;
                map2 = this._level.map;
                var wid2: Int;
                wid2 = map2.wid;
                var cdat: Int;
                cdat = map2.collisions[cx + cy * map2.wid];
                var cdat1: Int;
                cdat1 = cdat & -2 & -129 & -3;
                cdat = cdat1;
                var map3: LevelMap;
                map3 = this._level.map;
                var collisions: Array<Int>;
                collisions = cast map3.collisions;
                var wid3: Int;
                wid3 = map3.wid;
                collisions[cx + cy * map3.wid] = cdat1;
                var divX: Int;
                divX = (nx - 1 > 1 ? nx - 1 : 1);
                var divY: Int;
                divY = ny - 1;
                if (divY <= 1) {
                    divY = 1;
                }
                for (dy in 0...ny) {
                    for (dx in 0...nx) {
                        var e: en.GroundPart;
                        e = new en.GroundPart(this._level, cx, cy, null, false, false);
                        e.init();
                        e.xr = 0.25 + 0.5 * dx / divX;
                        e.yr = 0.5 + 0.5 * dy / divX;
                    }
                }
            }
        }
        var n3: Int = this.cx + this.cwid;
        for (cx1 in this.cx...n3) {
            var n4: Int;
            n4 = this.cy + this.chei + 3;
            for (cy in this.cy + this.chei...n4) {
                this._level.map.removeSpot(21, cx1, cy);
            }
        }
        this._level.fx.breakGround(this.cx, this.cy, this.cwid, this.chei);
        this._level.needReparsePlatforms(null);
        this._level.scroller.lightVisibility.releaseDynamicWall(this.lightSegment);
        this._level.game.hud.minimap.invalidateMinimap();
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        this.root.set_visible(!this.isOutOfGame && this.visible);
    }

    public override function disposeGfx(): Void {
        var root: h2d.Object = this.root;
        if (root != null && root.parent != null) {
            root.parent.removeChild(root);
        }
        var rune: HSprite = this.rune;
        if (rune != null && rune.parent != null) {
            rune.parent.removeChild(rune);
        }
        var outlineDummy: HSprite = this.outlineDummy;
        if (outlineDummy != null && outlineDummy.parent != null) {
            outlineDummy.parent.removeChild(outlineDummy);
        }
        super.disposeGfx();
    }

    public function refuse(): Void {
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(394264576, 1.5 * this.cd.baseFps, false);
        var cwid: Int = this.cwid;
        for (x in 0...cwid) {
            this.shakes.set(x, 0.5 + Math.random() * 0.5);
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var user: User;
        if (this._level == null) {
            user = null;
        } else {
            user = this._level.game.user;
        }
        var hasRune: Bool = user.itemMeta.hasPermanentItem("BreakableGroundKey");
        var e: en.Hero;
        for (e_it in (cast pr.Level.inlineL41(this._level.entitiesByClass, 60929) : Array<en.Hero>)) {
            e = e_it;
            var flag: Bool;
            if (e._level != null) {
                var levelMap: LevelMap;
                if (e._level == null) {
                    levelMap = null;
                } else {
                    levelMap = e._level.map;
                }
                if (levelMap != null) {
                    var levelMap2: LevelMap;
                    if (e._level == null) {
                        levelMap2 = null;
                    } else {
                        levelMap2 = e._level.map;
                    }
                    var eCx: Int;
                    eCx = e.cx;
                    var n: Int;
                    n = e.cy + 1;
                    var levelMap3: LevelMap;
                    var cx: Int;
                    var cy: Int;
                    if ((eCx >= 0 && eCx < levelMap2.wid && n >= 0 && n < levelMap2.hei ? levelMap2.collisions[eCx + n * levelMap2.wid] & 1 != 0 : true) && e.yr >= (e._level == null ? null : e._level.map).getGroundYr(e.cx, e.cy, e.xr, e.yr) && e.dy == 0.0) {
                        flag = true;
                    } else {
                        if (!e.ignoreSlopes && Math.abs(e.dy) < 0.1) {
                            if (e._level == null) {
                                levelMap3 = null;
                            } else {
                                levelMap3 = e._level.map;
                            }
                            cx = e.cx;
                            cy = e.cy;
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
            if (flag && e.cy == this.cy - 1 && e.cx >= this.cx && e.cx < this.cx + this.cwid && e.dx + e.bdx != 0.0) {
                this.shakes.set(e.cx - this.cx, (hasRune ? 1.0 : 0.4));
            }
        }
        var cwid: Int = this.cwid;
        for (x in 0...cwid) {
            if (this.shakes.exists(x)) {
                var block: HSprite;
                block = this.blocks[x];
                var y: Float;
                y = Math.random() * cast(this.shakes.get(x), Float);
                block.y = y;
            }
        }
        var rune2: HSprite = this.rune;
        rune2.x = (this.cx + this.cwid * 0.5) * 24.0;
        rune2.y = (this.cy + 0.5) * 24.0;
        if (this.cd.fastCheck.exists(394264576)) {
            var r: Float = this.cd._getRatio(394264576);
            var rune3: HSprite = this.rune;
            var x2: Float = rune3.x + Math.random() * 2.0 * (Std.random(2) * 2 - 1) * r;
            rune3.x = x2;
            var rune4: HSprite = this.rune;
            var y2: Float = rune4.y + Math.random() * 2.0 * (Std.random(2) * 2 - 1) * r;
            rune4.y = y2;
            this.rune.alpha = 0.7;
            var runeColor: h3d.Vector = this.rune.color;
            var value: Null<Float> = 1.0;
            if (value == null) {
                value = 1.0;
            }
            var n2: Int = Std.int(cast(value, Float) * 255.0) << 24 | 16711680;
            runeColor.x = (n2 >> 16 & 255) / 255.0;
            runeColor.y = (n2 >> 8 & 255) / 255.0;
            runeColor.z = (n2 & 255) / 255.0;
            runeColor.w = (n2 >>> 24) / 255.0;
        }
        if (!this.cd.fastCheck.exists(394264576) && !this.cd._hasSetF(396361728, 0.1 * this.cd.baseFps, false)) {
            var max: Int = 9;
            this.int = 0.0;
            for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 60929) : Array<en.Hero>)) {
                var value2: Float;
                if (e == null) {
                    value2 = 99999.0;
                } else {
                    var roundtripScale:Float = 0.020833333333333332;
                    var value3: Float;
                    value3 = this.cx + this.xr - (e.cx + e.xr);
                    var value4: Float;
                    value4 = this.cy + this.yr - roundtripScale * this.hei - (e.cy + e.yr - roundtripScale * e.hei);
                    value2 = value3 * value3 + value4 * value4;
                }
                if (max * max >= value2) {
                    var int2: Float;
                    int2 = this.int;
                    var value5: Float;
                    if (e == null) {
                        value5 = 99999.0;
                    } else {
                        var value6: Float;
                        if (e == null) {
                            value6 = 99999.0;
                        } else {
                            var roundtripScale:Float = 0.020833333333333332;
                            var value7: Float;
                            value7 = this.cx + this.xr - (e.cx + e.xr);
                            var value8: Float;
                            value8 = this.cy + this.yr - roundtripScale * this.hei - (e.cy + e.yr - roundtripScale * e.hei);
                            value6 = value7 * value7 + value8 * value8;
                        }
                        value5 = Math.sqrt(value6);
                    }
                    var value9: Float;
                    value9 = 1.0 - value5 / max;
                    var int: Float;
                    if (value9 < int2) {
                        int = int2;
                    } else {
                        int = value9;
                    }
                    this.int = int;
                }
            }
            var value10: Float = this.int * ((hasRune ? 0.6 : 0.25) + 0.1 * Math.cos(pr.Game.ME.ftime * 0.12 * this.int));
            this.rune.alpha = (value10 < 0.0 ? 0.0 : (value10 > 1.0 ? 1.0 : value10));
            var int3: Float = this.int;
            var value11: Float = 16711680 >>> 16;
            var value12: Float = value11 + ((16754176 >>> 16) - value11) * int3;
            var value13: Float = 16711680 >>> 8 & 255;
            var value14: Float = value13 + ((16754176 >>> 8 & 255) - value13) * int3;
            var value15: Float = 16711680 & 255;
            var value16: Float = value15 + ((16754176 & 255) - value15) * int3;
            var n3: Int = Std.int((value12 > 0.0 ? value12 + 0.5 : (value12 < 0.0 ? value12 - 0.5 : 0.0))) << 16 | Std.int((value14 > 0.0 ? value14 + 0.5 : (value14 < 0.0 ? value14 - 0.5 : 0.0))) << 8 | Std.int((value16 > 0.0 ? value16 + 0.5 : (value16 < 0.0 ? value16 - 0.5 : 0.0)));
            var runeColor2: h3d.Vector = this.rune.color;
            var value17: Null<Float> = 1.0;
            if (value17 == null) {
                value17 = 1.0;
            }
            var n4: Int = Std.int(cast(value17, Float) * 255.0) << 24 | n3;
            runeColor2.x = (n4 >> 16 & 255) / 255.0;
            runeColor2.y = (n4 >> 8 & 255) / 255.0;
            runeColor2.z = (n4 & 255) / 255.0;
            runeColor2.w = (n4 >>> 24) / 255.0;
            if (this.outlineShader != null) {
                this.outlineShader.color.w = this.int;
            }
        }
        if (this._level.game.hero.inventory.hasEquipedAffix("SecretHint")) {
            var gameHero: en.Hero = this._level.game.hero;
            var value18: Float;
            if (gameHero == null) {
                value18 = 99999.0;
            } else {
                var value19: Float;
                if (gameHero == null) {
                    value19 = 99999.0;
                } else {
                    var roundtripScale:Float = 0.020833333333333332;
                    var value20: Float;
                    value20 = this.cx + this.xr - (gameHero.cx + gameHero.xr);
                    var value21: Float;
                    value21 = this.cy + this.yr - roundtripScale * this.hei - (gameHero.cy + gameHero.yr - roundtripScale * gameHero.hei);
                    value19 = value20 * value20 + value21 * value21;
                }
                value18 = Math.sqrt(value19);
            }
            if (value18 <= 4.0 && !this.cd._hasSetF(398458880, 2.0 * this.cd.baseFps, false)) {
                this._level.fx.secretHint(this.rune.x, this.rune.y, 16754176, 1.0);
            }
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var cwid: Int = this.cwid;
        for (x in 0...cwid) {
            if (this.shakes.exists(x)) {
                this.shakes.set(x, cast(this.shakes.get(x), Float) * 0.97);
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.BreakableGround.__eclids;
    }
}
