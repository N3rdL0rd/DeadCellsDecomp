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
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.BreakableGround);

    public var cwid: Int;
    public var chei: Int;
    public var root: h2d.Object<Dynamic>;
    public var blocks: Array<HSprite>;
    public var rune: HSprite;
    public var shakes: haxe.ds.IntMap<Float>;
    public var lightSegment: Wall;
    public var int: Float;

    public function new(lvl: pr.Level, x: Int, y: Int, w: Int, h: Int) {
        var var18: Int;
        var lvlMap: LevelMap;
        var wid2: Int;
        var cdat: Int;
        var lvlMap2: LevelMap;
        var collisions2: Array<Int>;
        var wid3: Int;
        var var54: Int;
        this.int = 0.0;
        super(lvl, x, y);
        this.cwid = w;
        this.chei = h;
        super.set_team(this._level.teamHero);
        super.setPosCase(x, y, 0.0, 0.0);
        super.disableAllPhysics();
        this.onScreenPadding = Std.int(Math.max(w, h) * 24.0);
        var var10: Int = y + h;
        for (cy in y...var10) {
            var18 = x + w;
            for (cx in x...var18) {
                lvlMap = lvl.map;
                wid2 = lvlMap.wid;
                cdat = lvlMap.collisions[cx + cy * lvlMap.wid];
                cdat = cdat | 1 | 128 | 2;
                lvlMap2 = lvl.map;
                collisions2 = lvlMap2.collisions;
                wid3 = lvlMap2.wid;
                collisions2[cx + cy * lvlMap2.wid] = cdat;
            }
        }
        var var51: Int = x + w;
        for (cx1 in x...var51) {
            var54 = y + h + 3;
            for (cy in y + h...var54) {
                lvl.map.addSpot(21, cx1, cy);
            }
        }
    }

    public override function initGfx(): Void {
        var cwid2: Int;
        var upper: Bool;
        var var46: Int;
        var lower: Bool;
        var root3: h2d.Object<Dynamic>;
        var b: HSprite;
        var bPivot: SpritePivot;
        var blocks2: Array<HSprite>;
        var length2: Int;
        var var124: Null<Float>;
        var var56: Null<Float>;
        var e: HSprite;
        var ePivot: SpritePivot;
        var var146: Null<Float>;
        var var148: Null<Float>;
        var e1: HSprite;
        var e1Pivot: SpritePivot;
        super.initGfx();
        this.shakes = new haxe.ds.IntMap<Float>();
        this.root = new h2d.Object<Dynamic>(null);
        var var62: Int = this.cwid * this.chei;
        var var7: Array<HSprite> = ([] : Array<HSprite>);
        if (var62 > 0) {
            var7[var62 - 1] = cast null;
        }
        this.blocks = var7;
        this._level.scroller.addChildAt(this.root, Const.DP_FOREGROUND_BG);
        var var17: Null<Int> = 0;
        var var19: Null<Float> = 0.5;
        var var20: Null<Float> = 0.5;
        if (var20 == null) {
            var20 = 0.0;
        }
        if (var19 == null) {
            var19 = 0.0;
        }
        if (var17 == null) {
            var17 = 0;
        }
        var hSprite: HSprite = new HSprite(Assets.gameElements, "stompRune", var17, null);
        if (null != null) {
            null.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var19, Float);
        pivot2.centerFactorY = cast(var20, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
        this.rune = hSprite;
        this._level.scroller.addChildAt(this.rune, Const.DP_FOREGROUND);
        this.rune.blendMode = h2d.BlendMode.Add;
        var root2: h2d.Object<Dynamic> = this.root;
        root2.posChanged = true;
        root2.x = this.cx * 24;
        root2.posChanged = true;
        root2.y = this.cy * 24;
        this.lightSegment = this._level.scroller.lightVisibility.createDynamicWall();
        var midY: Int = (this.cy + (this.chei >> 1)) * 24;
        this.lightSegment.setValues(this.cx * 24 + 0.1, midY, (this.cx + this.cwid) * 24 - 0.1, midY);
        var chei2: Int = this.chei;
        for (y in 0...chei2) {
            cwid2 = this.cwid;
            for (x in 0...cwid2) {
                upper = y == 0;
                var46 = this.chei;
                var46 = this.chei - 1;
                lower = y == var46;
                root3 = this.root;
                b = new HSprite(this._level.slib, "dirt", 0, null);
                if (root3 != null) {
                    root3.addChild(b);
                }
                bPivot = b.pivot;
                bPivot.centerFactorX = 0.0;
                bPivot.centerFactorY = 0.0;
                bPivot.usingFactor = true;
                bPivot.isUndefined = false;
                if (null != null) {
                    b.smooth = null;
                }
                b.posChanged = true;
                b.x = x * 24;
                b.posChanged = true;
                b.y = y * 24;
                b.blendMode = h2d.BlendMode.None;
                this._level.lDisp.applyLayerConf(b, "MainFrontWalls");
                blocks2 = cast this.blocks;
                var46 = y * this.cwid + x;
                length2 = blocks2.length;
                blocks2[var46] = b;
                if (upper) {
                    var124 = 0.0;
                    var56 = 1.0;
                    if (var56 == null) {
                        var56 = 0.0;
                    }
                    if (var124 == null) {
                        var124 = 0.0;
                    }
                    e = new HSprite(this._level.slib, "ground", 0, null);
                    if (b != null) {
                        b.addChild(e);
                    }
                    ePivot = e.pivot;
                    ePivot.centerFactorX = cast(var124, Float);
                    ePivot.centerFactorY = cast(var56, Float);
                    ePivot.usingFactor = true;
                    ePivot.isUndefined = false;
                    if (null != null) {
                        e.smooth = null;
                    }
                    e.blendMode = h2d.BlendMode.None;
                    this._level.lDisp.applyLayerConf(e, "MainFrontWalls");
                }
                if (lower) {
                    var146 = 0.0;
                    var148 = -1.0;
                    if (var148 == null) {
                        var148 = 0.0;
                    }
                    if (var146 == null) {
                        var146 = 0.0;
                    }
                    e1 = new HSprite(this._level.slib, "ceiling", 0, null);
                    if (b != null) {
                        b.addChild(e1);
                    }
                    e1Pivot = e1.pivot;
                    e1Pivot.centerFactorX = cast(var146, Float);
                    e1Pivot.centerFactorY = cast(var148, Float);
                    e1Pivot.usingFactor = true;
                    e1Pivot.isUndefined = false;
                    if (null != null) {
                        e1.smooth = null;
                    }
                    e1.blendMode = h2d.BlendMode.None;
                    this._level.lDisp.applyLayerConf(e1, "MainFrontWalls");
                }
            }
        }
        var var170: Null<Int> = 0;
        var var172: Null<Float> = 0.5;
        var var174: Null<Float> = 0.5;
        if (var174 == null) {
            var174 = 0.0;
        }
        if (var172 == null) {
            var172 = 0.0;
        }
        if (var170 == null) {
            var170 = 0;
        }
        var hSprite2: HSprite = new HSprite(Assets.common, "wallSecret", var170, null);
        if (null != null) {
            null.addChild(hSprite2);
        }
        var pivot3: SpritePivot = hSprite2.pivot;
        pivot3.centerFactorX = cast(var172, Float);
        pivot3.centerFactorY = cast(var174, Float);
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        if (null != null) {
            hSprite2.smooth = null;
        }
        this.outlineDummy = hSprite2;
        this.outlineDummy.alpha = 0.0;
        var outlineDummy2: HSprite = this.outlineDummy;
        outlineDummy2.posChanged = true;
        outlineDummy2.x = (this.cx + this.cwid * 0.5) * 24.0;
        outlineDummy2.posChanged = true;
        outlineDummy2.y = (this.cy + 0.5) * 24.0;
        this._level.scroller.addChildAt(this.outlineDummy, Const.DP_FOREGROUND);
        this.outlineColor = Main.ME.options.outlineSecretsColor;
        if (Main.ME.options.outlineSecrets) {
            this.enableOutline();
        }
    }

    public override function enableOutline(): Void {
        var var15: h2d.col.IPoint;
        this.disableOutline();
        var outlineDummy2: HSprite = this.outlineDummy;
        if (!outlineDummy2.destroyed && outlineDummy2.lib != null && outlineDummy2.groupName != null && outlineDummy2.frameData != null) {
            var frameData2: FrameData = outlineDummy2.frameData;
            outlineDummy2.rawTile.setPosition(frameData2.x, frameData2.y);
            outlineDummy2.rawTile.setSize(frameData2.wid, frameData2.hei);
            var realX2: Float = frameData2.realX;
            var realY2: Float = frameData2.realY;
            var realWid2: Float = frameData2.realWid;
            var realHei2: Float = frameData2.realHei;
            var15 = new h2d.col.IPoint();
            if (!outlineDummy2.pivot.isUndefined && !outlineDummy2.pivot.usingFactor) {
                var15.x = -Std.int(outlineDummy2.pivot.coordX + realX2);
                var15.y = -Std.int(outlineDummy2.pivot.coordY + realY2);
            } else {
                if (!outlineDummy2.pivot.isUndefined && outlineDummy2.pivot.usingFactor) {
                    var15.x = -Std.int(realWid2 * outlineDummy2.pivot.centerFactorX + realX2);
                    var15.y = -Std.int(realHei2 * outlineDummy2.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = outlineDummy2.rawTile.width;
            var rawTileHeight: Float = outlineDummy2.rawTile.height;
            var15 = new h2d.col.IPoint();
            if (!outlineDummy2.pivot.isUndefined && !outlineDummy2.pivot.usingFactor) {
                var15.x = -Std.int(outlineDummy2.pivot.coordX);
                var15.y = -Std.int(outlineDummy2.pivot.coordY);
            } else {
                if (!outlineDummy2.pivot.isUndefined && outlineDummy2.pivot.usingFactor) {
                    var15.x = -Std.int(rawTileWidth * outlineDummy2.pivot.centerFactorX);
                    var15.y = -Std.int(rawTileHeight * outlineDummy2.pivot.centerFactorY);
                }
            }
        }
        outlineDummy2.rawTile.dx = var15.x;
        outlineDummy2.rawTile.dy = var15.y;
        var curTex: h3d.mat.Texture = outlineDummy2.rawTile.innerTex;
        this.outlineShader = new Outline(curTex, this.outlineColor);
        this.outlineShader.threshold__ = 0.2;
        (cast this.outlineDummy.addShader(this.outlineShader) : Outline);
    }

    public override function disableOutline(): Void {
        if (this.outlineShader != null) {
            this.outlineDummy.removeShader(this.outlineShader);
            this.outlineShader = null;
        }
    }

    public override function minimapTracking(): Void {
        var var7: User;
        var var11: Room;
        var var12: LevelMap;
        var var26: Room;
        var var28: LevelMap;
        super.minimapTracking();
        HUD.ME.minimap.stopTracking(this);
        if (this._level == null) {
            var7 = null;
        } else {
            var7 = this._level.game.user;
        }
        if (var7.itemMeta.hasPermanentItem("BreakableGroundKey")) {
            if (this._level == null) {
                var11 = null;
            } else {
                if (this._level == null) {
                    var12 = null;
                } else {
                    var12 = this._level.map;
                }
                var11 = var12.getRoomAt(this.cx, this.cy);
            }
            if (var11 != null) {
                if (this._level == null) {
                    var26 = null;
                } else {
                    if (this._level == null) {
                        var28 = null;
                    } else {
                        var28 = this._level.map;
                    }
                    var26 = var28.getRoomAt(this.cx, this.cy);
                }
                if (var26.rType == "BreakableGroundGate") {
                    HUD.ME.minimap.track(this, 13421772, "minimapBreakableGround", null, null, null, null, null);
                }
            }
        }
    }

    public override function onDie(): Void {
        var var43: Int;
        var map2: LevelMap;
        var wid2: Int;
        var cdat: Int;
        var cdat1: Int;
        var map3: LevelMap;
        var collisions2: Array<Int>;
        var wid3: Int;
        var divX: Int;
        var divY: Int;
        var e: en.GroundPart;
        var var87: Int;
        super.onDie();
        this.visible = false;
        var nx: Int = 2;
        var ny: Int = 1;
        var var42: Int = this.cy + this.chei;
        for (cy in this.cy...var42) {
            var43 = this.cx + this.cwid;
            for (cx in this.cx...var43) {
                map2 = this._level.map;
                wid2 = map2.wid;
                cdat = map2.collisions[cx + cy * map2.wid];
                cdat1 = cdat & -2 & -129 & -3;
                cdat = cdat1;
                map3 = this._level.map;
                collisions2 = map3.collisions;
                wid3 = map3.wid;
                collisions2[cx + cy * map3.wid] = cdat1;
                divX = (nx - 1 > 1 ? nx - 1 : 1);
                divY = ny - 1;
                if (divY <= 1) {
                    divY = 1;
                }
                for (dy in 0...ny) {
                    for (dx in 0...nx) {
                        e = new en.GroundPart(this._level, cx, cy, null, false, false);
                        e.init();
                        e.xr = 0.25 + 0.5 * dx / divX;
                        e.yr = 0.5 + 0.5 * dy / divX;
                    }
                }
            }
        }
        var var79: Int = this.cx + this.cwid;
        for (cx1 in this.cx...var79) {
            var87 = this.cy + this.chei + 3;
            for (cy in this.cy + this.chei...var87) {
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
        var root2: h2d.Object<Dynamic> = this.root;
        if (root2 != null && root2.parent != null) {
            root2.parent.removeChild(root2);
        }
        var rune2: HSprite = this.rune;
        if (rune2 != null && rune2.parent != null) {
            rune2.parent.removeChild(rune2);
        }
        var outlineDummy2: HSprite = this.outlineDummy;
        if (outlineDummy2 != null && outlineDummy2.parent != null) {
            outlineDummy2.parent.removeChild(outlineDummy2);
        }
        super.disposeGfx();
    }

    public function refuse(): Void {
        var cdInst: tool.Cooldown.CdInst;
        var cd2: tool.Cooldown = this.cd;
        var var21: Float = Math.ffloor(1.5 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(394264576);
        if (get2 == null || var21 >= get2.frames || !false) {
            if (var21 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var21;
                } else {
                    cdInst = new tool.Cooldown.CdInst(394264576, var21);
                    cd2.fastCheck.set(394264576, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        var cwid2: Int = this.cwid;
        for (x in 0...cwid2) {
            this.shakes.set(x, 0.5 + Math.random() * 0.5);
        }
    }

    public override function postUpdate(): Void {
        var var4: User;
        var var16: LevelMap;
        var var63: LevelMap;
        var eCx: Int;
        var var67: Int;
        var eYr: Float;
        var var20: LevelMap;
        var var25: Float;
        var var30: Bool;
        var var90: LevelMap;
        var var92: Int;
        var var93: Int;
        var var34: HSprite;
        var var140: Float;
        var var244: Bool;
        var var249: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var267: Bool;
        var var281: Float;
        var var290: Float;
        var var303: Float;
        var int2: Float;
        var var311: Float;
        var var313: Float;
        var var322: Float;
        var var335: Float;
        var var343: Float;
        var var344: Float;
        var var472: Float;
        var var474: Float;
        var var484: Float;
        var var499: Float;
        var cd3: tool.Cooldown;
        var var509: Float;
        var var513: Bool;
        var var518: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var var538: Bool;
        super.postUpdate();
        if (this._level == null) {
            var4 = null;
        } else {
            var4 = this._level.game.user;
        }
        var hasRune: Bool = var4.itemMeta.hasPermanentItem("BreakableGroundKey");
        var e: en.Hero = null;
        for (e_it in (cast pr.Level.inlineL41(this._level.entitiesByClass, 60929) : Array<en.Hero>)) {
            e = e_it;
            if (e._level != null) {
                if (e._level == null) {
                    var16 = null;
                } else {
                    var16 = e._level.map;
                }
                if (var16 != null) {
                    if (e._level == null) {
                        var63 = null;
                    } else {
                        var63 = e._level.map;
                    }
                    eCx = e.cx;
                    var67 = e.cy + 1;
                    if (eCx < 0 || eCx >= var63.wid || var67 < 0 || var67 >= var63.hei || var63.collisions[eCx + var67 * var63.wid] & 1 != 0) {
                        eYr = e.yr;
                        if (e._level == null) {
                            var20 = null;
                        } else {
                            var20 = e._level.map;
                        }
                        var25 = e.xr;
                        var25 = var20.getGroundYr(e.cx, e.cy, e.xr, e.yr);
                        if (eYr >= var25 && e.dy == 0.0) {
                            var30 = true;
                        } else {
                            if (!e.ignoreSlopes && Math.abs(e.dy) < 0.1) {
                                if (e._level == null) {
                                    var90 = null;
                                } else {
                                    var90 = e._level.map;
                                }
                                var92 = e.cx;
                                var93 = e.cy;
                                var30 = var92 >= 0 && var92 < var90.wid && var93 >= 0 && var93 < var90.hei && var90.collisions[var92 + var93 * var90.wid] & 512 != 0;
                            } else {
                                var30 = false;
                            }
                        }
                    } else {
                        if (!e.ignoreSlopes && Math.abs(e.dy) < 0.1) {
                            if (e._level == null) {
                                var90 = null;
                            } else {
                                var90 = e._level.map;
                            }
                            var92 = e.cx;
                            var93 = e.cy;
                            var30 = var92 >= 0 && var92 < var90.wid && var93 >= 0 && var93 < var90.hei && var90.collisions[var92 + var93 * var90.wid] & 512 != 0;
                        } else {
                            var30 = false;
                        }
                    }
                } else {
                    var30 = false;
                }
            } else {
                var30 = false;
            }
            if (var30 && e.cy == this.cy - 1 && e.cx >= this.cx && e.cx < this.cx + this.cwid && e.dx + e.bdx != 0.0) {
                this.shakes.set(e.cx - this.cx, (hasRune ? 1.0 : 0.4));
            }
        }
        var cwid2: Int = this.cwid;
        for (x in 0...cwid2) {
            if (this.shakes.exists(x)) {
                var34 = this.blocks[x];
                var140 = Math.random() * cast(this.shakes.get(x), Float);
                var34.posChanged = true;
                var34.y = var140;
            }
        }
        var rune2: HSprite = this.rune;
        rune2.posChanged = true;
        rune2.x = (this.cx + this.cwid * 0.5) * 24.0;
        rune2.posChanged = true;
        rune2.y = (this.cy + 0.5) * 24.0;
        if (this.cd.fastCheck.exists(394264576)) {
            var r: Float = this.cd._getRatio(394264576);
            var rune3: HSprite = this.rune;
            var var177: Float = rune3.x + Math.random() * 2.0 * (Std.random(2) * 2 - 1) * r;
            rune3.posChanged = true;
            rune3.x = var177;
            var rune4: HSprite = this.rune;
            var var193: Float = rune4.y + Math.random() * 2.0 * (Std.random(2) * 2 - 1) * r;
            rune4.posChanged = true;
            rune4.y = var193;
            this.rune.alpha = 0.7;
            var runeColor: h3d.Vector = this.rune.color;
            var var199: Null<Float> = 1.0;
            if (var199 == null) {
                var199 = 1.0;
            }
            var var208: Int = Std.int(cast(var199, Float) * 255.0) << 24 | 16711680;
            runeColor.x = (var208 >> 16 & 255) / 255.0;
            runeColor.y = (var208 >> 8 & 255) / 255.0;
            runeColor.z = (var208 & 255) / 255.0;
            runeColor.w = (var208 >>> 24) / 255.0;
        }
        if (!this.cd.fastCheck.exists(394264576)) {
            var cd2: tool.Cooldown = this.cd;
            var var240: Float = 0.1 * this.cd.baseFps;
            if (cd2.fastCheck.exists(396361728)) {
                var244 = true;
            } else {
                var249 = Math.ffloor(var240 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(396361728);
                if (get2 == null || var249 >= get2.frames || !false) {
                    if (var249 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var249;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(396361728, var249);
                            cd2.fastCheck.set(396361728, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var244 = false;
            }
            var267 = !var244;
        } else {
            var267 = false;
        }
        if (var267) {
            var max: Int = 9;
            this.int = 0.0;
            for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 60929) : Array<en.Hero>)) {
                if (e == null) {
                    var281 = 99999.0;
                } else {
                    var290 = this.cx + this.xr - (e.cx + e.xr);
                    var303 = this.cy + this.yr - 0.020833333333333332 * this.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                    var281 = var290 * var290 + var303 * var303;
                }
                if (max * max >= var281) {
                    int2 = this.int;
                    if (e == null) {
                        var311 = 99999.0;
                    } else {
                        if (e == null) {
                            var313 = 99999.0;
                        } else {
                            var322 = this.cx + this.xr - (e.cx + e.xr);
                            var335 = this.cy + this.yr - 0.020833333333333332 * this.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                            var313 = var322 * var322 + var335 * var335;
                        }
                        var311 = Math.sqrt(var313);
                    }
                    var343 = 1.0 - var311 / max;
                    if (var343 < int2) {
                        var344 = int2;
                    } else {
                        var344 = var343;
                    }
                    this.int = var344;
                }
            }
            var var357: Float = this.int * ((hasRune ? 0.6 : 0.25) + 0.1 * Math.cos(pr.Game.ME.ftime * 0.12 * this.int));
            this.rune.alpha = (var357 < 0.0 ? 0.0 : (var357 > 1.0 ? 1.0 : var357));
            var int3: Float = this.int;
            var var367: Float = 16711680 >>> 16;
            var var374: Float = var367 + ((16754176 >>> 16) - var367) * int3;
            var var380: Float = 16711680 >>> 8 & 255;
            var var389: Float = var380 + ((16754176 >>> 8 & 255) - var380) * int3;
            var var393: Float = 16711680 & 255;
            var var400: Float = var393 + ((16754176 & 255) - var393) * int3;
            var var424: Int = Std.int((var374 > 0.0 ? var374 + 0.5 : (var374 < 0.0 ? var374 - 0.5 : 0.0))) << 16 | Std.int((var389 > 0.0 ? var389 + 0.5 : (var389 < 0.0 ? var389 - 0.5 : 0.0))) << 8 | Std.int((var400 > 0.0 ? var400 + 0.5 : (var400 < 0.0 ? var400 - 0.5 : 0.0)));
            var runeColor2: h3d.Vector = this.rune.color;
            var var427: Null<Float> = 1.0;
            if (var427 == null) {
                var427 = 1.0;
            }
            var var436: Int = Std.int(cast(var427, Float) * 255.0) << 24 | var424;
            runeColor2.x = (var436 >> 16 & 255) / 255.0;
            runeColor2.y = (var436 >> 8 & 255) / 255.0;
            runeColor2.z = (var436 & 255) / 255.0;
            runeColor2.w = (var436 >>> 24) / 255.0;
            if (this.outlineShader != null) {
                this.outlineShader.color__.w = this.int;
            }
        }
        if (this._level.game.hero.inventory.hasEquipedAffix("SecretHint")) {
            var gameHero: en.Hero = this._level.game.hero;
            if (gameHero == null) {
                var472 = 99999.0;
            } else {
                if (gameHero == null) {
                    var474 = 99999.0;
                } else {
                    var484 = this.cx + this.xr - (gameHero.cx + gameHero.xr);
                    var499 = this.cy + this.yr - 0.020833333333333332 * this.hei - (gameHero.cy + gameHero.yr - 0.020833333333333332 * gameHero.hei);
                    var474 = var484 * var484 + var499 * var499;
                }
                var472 = Math.sqrt(var474);
            }
            if (var472 <= 4.0) {
                cd3 = this.cd;
                var509 = 2.0 * this.cd.baseFps;
                if (cd3.fastCheck.exists(398458880)) {
                    var513 = true;
                } else {
                    var518 = Math.ffloor(var509 * 1000.0) / 1000.0;
                    get3 = cd3.fastCheck.get(398458880);
                    if (get3 == null || var518 >= get3.frames || !false) {
                        if (var518 <= 0.0 && get3 != null) {
                            if (get3 != null) {
                                cd3.cdList.remove(get3);
                                get3.frames = 0.0;
                                cd3.fastCheck.remove(get3.k);
                            }
                        } else {
                            if (get3 != null) {
                                get3.frames = var518;
                            } else {
                                cdInst2 = new tool.Cooldown.CdInst(398458880, var518);
                                cd3.fastCheck.set(398458880, cdInst2);
                                cd3.cdList.push(cdInst2);
                            }
                        }
                    }
                    var513 = false;
                }
                var538 = !var513;
            } else {
                var538 = false;
            }
            if (var538) {
                this._level.fx.secretHint(this.rune.x, this.rune.y, 16754176, 1.0);
            }
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var cwid2: Int = this.cwid;
        for (x in 0...cwid2) {
            if (this.shakes.exists(x)) {
                this.shakes.set(x, cast(this.shakes.get(x), Float) * 0.97);
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.BreakableGround.__eclids;
    }

    public override function getCLID(): Int {
        return en.inter.BreakableGround.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var cwid2: Int = this.cwid;
        if (cwid2 >= 0 && cwid2 < 128) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = cwid2;
        } else {
            var out3: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                (@:privateAccess out3.__expand(0));
            }
            var b3: hl.Bytes = (@:privateAccess out3.b);
            var pos3: Int = (@:privateAccess out3.pos);
            @:privateAccess out3.pos = pos3 + 1;
            b3[pos3] = 128;
            var out4: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out4.size) < (@:privateAccess out4.pos) + 4) {
                (@:privateAccess out4.__expand(0));
            }
            (@:privateAccess out4.b).setI32((@:privateAccess out4.pos), cwid2);
            @:privateAccess out4.pos += 4;
        }
        var chei2: Int = this.chei;
        if (chei2 >= 0 && chei2 < 128) {
            var out5: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out5.pos) == (@:privateAccess out5.size)) {
                (@:privateAccess out5.__expand(0));
            }
            var b4: hl.Bytes = (@:privateAccess out5.b);
            var pos4: Int = (@:privateAccess out5.pos);
            @:privateAccess out5.pos = pos4 + 1;
            b4[pos4] = chei2;
        } else {
            var out6: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
                (@:privateAccess out6.__expand(0));
            }
            var b5: hl.Bytes = (@:privateAccess out6.b);
            var pos5: Int = (@:privateAccess out6.pos);
            @:privateAccess out6.pos = pos5 + 1;
            b5[pos5] = 128;
            var out7: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out7.size) < (@:privateAccess out7.pos) + 4) {
                (@:privateAccess out7.__expand(0));
            }
            (@:privateAccess out7.b).setI32((@:privateAccess out7.pos), chei2);
            @:privateAccess out7.pos += 4;
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("cwid");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("chei");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.inter.BreakableGround.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.int = 0.0;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var5: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var9: Int = input2.get(inPos2);
        if (var9 == 128) {
            var9 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.cwid = var9;
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos3: Int = __ctx.inPos;
        var var18: Int = inPos3;
        __ctx.inPos = inPos3 + 1;
        var var20: Int = input3.get(inPos3);
        if (var20 == 128) {
            var20 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.chei = var20;
    }
}
