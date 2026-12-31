// This file has been completely decompiled.
package level.disp;

import level.JunkMode;
import level.LevelMap;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;
import libs.misc.Lib;
import libs.tilemap.Rectangle;
import light.Scatterer;
import shader.LScatContrib;
import libs.Cooldown;
import libs.Cooldown.CdInst;
import level.BiomeDisp;

class DeathArena extends BiomeDisp {
    public var glowFx: { var inf: Rows.LevelParallaxRow; var parallax: Parallax; var sprites: Array<HSprite>; };
    public var fogFx: { var inf: Rows.LevelParallaxRow; var parallax: Parallax; var sprites: Array<HSprite>; };
    public var ghostFx: { var inf: Rows.LevelParallaxRow; var parallax: Parallax; var sprites: Array<HSprite>; };
    public var phantomFx: { var inf: Rows.LevelParallaxRow; var parallax: Parallax; var sprites: Array<HSprite>; };
    public var spectreLoopFx: { var inf: Rows.LevelParallaxRow; var parallax: Parallax; var sprites: Array<HSprite>; };
    public var spectreFx: { var inf: Rows.LevelParallaxRow; var parallax: Parallax; var sprites: Array<HSprite>; };
    public var parallaxFx: Array<{ var inf: Rows.LevelParallaxRow; var parallax: Parallax; var sprites: Array<HSprite>; }>;
    public var skyAnimation: en.mob.boss.death.DeathArenaSkySpr;

    public function new(p: pr.Level, map: LevelMap) {
        super(p, map, (cast Data.level.byId.get("DeathArena") : Rows.LevelRow2).parallax);
        this.junkMode = JunkMode.OnlyInside;
        this.fxTorch = "fxTorchTurquoise";
        this.fxCauldron = "fxTorchYellow";
        this.fxBrasero = "fxTorchYellow";
        this.parallaxFx = ([] : Array<{ var inf: Rows.LevelParallaxRow; var parallax: Parallax; var sprites: Array<HSprite>; }>);
        this.glowFx = { sprites: ([] : Array<HSprite>), parallax: null, inf: null };
        this.fogFx = { sprites: ([] : Array<HSprite>), parallax: null, inf: null };
        this.ghostFx = { sprites: ([] : Array<HSprite>), parallax: null, inf: null };
        this.phantomFx = { sprites: ([] : Array<HSprite>), parallax: null, inf: null };
        this.spectreLoopFx = { sprites: ([] : Array<HSprite>), parallax: null, inf: null };
        this.spectreFx = { sprites: ([] : Array<HSprite>), parallax: null, inf: null };
        this.parallaxFx.push(this.glowFx);
        this.parallaxFx.push(this.fogFx);
        this.parallaxFx.push(this.ghostFx);
        this.parallaxFx.push(this.phantomFx);
        this.parallaxFx.push(this.spectreLoopFx);
        this.parallaxFx.push(this.spectreFx);
        var tgSmoke: h2d.TileGroup = this.tgSmoke;
        if (tgSmoke != null && tgSmoke.parent != null) {
            tgSmoke.parent.removeChild(tgSmoke);
        }
        this.level.scroller.addChildAt(this.tgSmoke, Const.DP_ROOM_BACK_FX);
        this.level.lAudio.setSpatializationParams(-16.0, 32.0, 36.0, 8.0, 32.0);
    }

    public override function renderFrontWalls(): Void {
        var i: Int = 0;
        var lmapHei: Int = this.lmap.hei;
        for (cy in 0...lmapHei) {
            var lmapWid: Int;
            lmapWid = this.lmap.wid;
            for (cx in 0...lmapWid) {
                var n: Int;
                n = i;
                i++;
                if (n % 30 == 0) {
                    Boot.tryRender();
                }
                var lmap10: LevelMap;
                lmap10 = this.lmap;
                var flag: Bool;
                var lmap: LevelMap;
                if (cx >= 0 && cx < lmap10.wid && cy >= 0 && cy < lmap10.hei) {
                    if (lmap10.collisions[cx + cy * lmap10.wid] & 32 != 0 && this.lmap.hasMarker("VineLadderUp", cx, this.lmap.getGroundY(cx, cy))) {
                        flag = true;
                    } else {
                        lmap = this.lmap;
                        flag = cx >= 0 && cx < lmap.wid && cy >= 0 && cy < lmap.hei && lmap.collisions[cx + cy * lmap.wid] & 32 != 0 && this.lmap.hasMarker("VineLadderDown", cx, cy - 1);
                    }
                } else {
                    lmap = this.lmap;
                    flag = cx >= 0 && cx < lmap.wid && cy >= 0 && cy < lmap.hei && lmap.collisions[cx + cy * lmap.wid] & 32 != 0 && this.lmap.hasMarker("VineLadderDown", cx, cy - 1);
                }
                if (flag) {
                    super.addTile(this.groupFrontWalls, "vineTopOff", cx, cy, 0.5, cast 0, 0.5, null, null, null, null, null, null, null);
                }
                var lmap11: LevelMap;
                lmap11 = this.lmap;
                if (!(lmap11.hasCollEq(cx, cy, 225, 1))) {
                    continue;
                }
                var lmap12: LevelMap;
                lmap12 = this.lmap;
                if (cx >= 0 && cx < lmap12.wid && cy >= 0 && cy < lmap12.hei) {
                    if (lmap12.collisions[cx + cy * lmap12.wid] & 64 != 0) {
                        continue;
                    }
                }
                var lmap2: LevelMap;
                lmap2 = this.lmap;
                var lc: Bool;
                if (lmap2.hasCollEq(cx - 1, cy, 225, 1)) {
                    var lmap3: LevelMap;
                    lmap3 = this.lmap;
                    var leftCx: Int;
                    leftCx = cx - 1;
                    var flag2: Bool;
                    if (cx - 1 >= 0 && cx - 1 < lmap3.wid && cy >= 0 && cy < lmap3.hei) {
                        if (lmap3.collisions[leftCx + cy * lmap3.wid] & 8 != 0) {
                            if (lmap3.hasColl(leftCx, cy + 1)) {
                                flag2 = leftCx >= 0 && leftCx < lmap3.wid && cy - 1 >= 0 && cy - 1 < lmap3.hei && lmap3.collisions[leftCx + (cy - 1) * lmap3.wid] & 512 != 0;
                            } else {
                                flag2 = true;
                            }
                        } else {
                            flag2 = false;
                        }
                    } else {
                        flag2 = false;
                    }
                    lc = !flag2;
                } else {
                    lc = false;
                }
                var lmap13: LevelMap;
                lmap13 = this.lmap;
                var rc: Bool;
                if (lmap13.hasCollEq(cx + 1, cy, 225, 1)) {
                    var lmap4: LevelMap;
                    lmap4 = this.lmap;
                    var rightCx: Int;
                    rightCx = cx + 1;
                    var flag3: Bool;
                    if (cx + 1 >= 0 && cx + 1 < lmap4.wid && cy >= 0 && cy < lmap4.hei) {
                        if (lmap4.collisions[rightCx + cy * lmap4.wid] & 8 != 0) {
                            if (lmap4.hasColl(rightCx, cy + 1)) {
                                flag3 = rightCx >= 0 && rightCx < lmap4.wid && cy - 1 >= 0 && cy - 1 < lmap4.hei && lmap4.collisions[rightCx + (cy - 1) * lmap4.wid] & 512 != 0;
                            } else {
                                flag3 = true;
                            }
                        } else {
                            flag3 = false;
                        }
                    } else {
                        flag3 = false;
                    }
                    rc = !flag3;
                } else {
                    rc = false;
                }
                var lmap14: LevelMap;
                lmap14 = this.lmap;
                var decoGrid: Int = (cx >= 0 && cx < lmap14.wid && cy >= 0 && cy < lmap14.hei ? lmap14.decoGrid[cx + cy * lmap14.wid] : 0);
                var isLadder: Bool;
                isLadder = decoGrid & 16384 != 0;
                var lmap5: LevelMap;
                lmap5 = this.lmap;
                var flag4: Bool;
                if (cx >= 0 && cx < lmap5.wid && cy >= 0 && cy < lmap5.hei) {
                    if (lmap5.collisions[cx + cy * lmap5.wid] & 8 != 0) {
                        if (lmap5.hasColl(cx, cy + 1)) {
                            flag4 = cx >= 0 && cx < lmap5.wid && cy - 1 >= 0 && cy - 1 < lmap5.hei && lmap5.collisions[cx + (cy - 1) * lmap5.wid] & 512 != 0;
                        } else {
                            flag4 = true;
                        }
                    } else {
                        flag4 = false;
                    }
                } else {
                    flag4 = false;
                }
                if (!flag4 && !isLadder) {
                    var lmap6: LevelMap;
                    lmap6 = this.lmap;
                    var decoGrid2: Int = (cx >= 0 && cx < lmap6.wid && cy >= 0 && cy < lmap6.hei ? lmap6.decoGrid[cx + cy * lmap6.wid] : 0);
                    if (decoGrid2 & 16777216 == 0) {
                        var t: String;
                        t = "dirt";
                        if (!lc || !rc) {
                            t = "stoneWall";
                        }
                        var flag5: Bool;
                        if (this.useStonePlatform) {
                            var lmap7: LevelMap;
                            lmap7 = this.lmap;
                            var decoGrid3: Int = (cx >= 0 && cx < lmap7.wid && cy >= 0 && cy < lmap7.hei ? lmap7.decoGrid[cx + cy * lmap7.wid] : 0);
                            flag5 = decoGrid3 & 1048576 != 0;
                        } else {
                            flag5 = false;
                        }
                        if (flag5) {
                            var lmap15: LevelMap;
                            lmap15 = this.lmap;
                            if (!(lmap15.hasCollEq(cx - 1, cy, 225, 1))) {
                                t = "stonePlatformRight";
                            } else {
                                var lmap8: LevelMap;
                                lmap8 = this.lmap;
                                if (!(lmap8.hasCollEq(cx + 1, cy, 225, 1))) {
                                    t = "stonePlatformLeft";
                                } else {
                                    t = "stonePlatform";
                                }
                            }
                        }
                        super.addTile(this.groupFrontWalls, t, cx, cy, 0.5, cast 0, 0.5, null, null, null, null, null, null, null);
                        var lmap16: LevelMap;
                        lmap16 = this.lmap;
                        var flag6: Bool;
                        if (lmap16.hasCollEq(cx, cy - 1, 225, 1)) {
                            var lmap17: LevelMap;
                            lmap17 = this.lmap;
                            flag6 = cx >= 0 && cx < lmap17.wid && cy - 1 >= 0 && cy - 1 < lmap17.hei && lmap17.collisions[cx + (cy - 1) * lmap17.wid] & 64 != 0;
                        } else {
                            flag6 = true;
                        }
                        if (flag6) {
                            t = "ground";
                            if (!lc) {
                                t = t + "_left";
                            } else {
                                if (!rc) {
                                    t = t + "_right";
                                }
                            }
                            super.addTile(this.groupFrontWalls, t, cx, cy - 1, null, null, null, null, null, null, null, null, null, null);
                        }
                        var lmap18: LevelMap;
                        lmap18 = this.lmap;
                        var flag7: Bool;
                        if (lmap18.hasCollEq(cx, cy + 1, 225, 1)) {
                            var lmap9: LevelMap;
                            lmap9 = this.lmap;
                            flag7 = cx >= 0 && cx < lmap9.wid && cy + 1 >= 0 && cy + 1 < lmap9.hei && lmap9.collisions[cx + (cy + 1) * lmap9.wid] & 64 != 0;
                        } else {
                            flag7 = true;
                        }
                        var flag8: Bool;
                        if (flag7) {
                            if (this.useStonePlatform) {
                                var lmap19: LevelMap;
                                lmap19 = this.lmap;
                                var decoGrid4: Int = (cx >= 0 && cx < lmap19.wid && cy >= 0 && cy < lmap19.hei ? lmap19.decoGrid[cx + cy * lmap19.wid] : 0);
                                flag8 = decoGrid4 & 1048576 == 0;
                            } else {
                                flag8 = true;
                            }
                        } else {
                            flag8 = false;
                        }
                        if (flag8) {
                            super.addTile(this.groupFrontWalls, "ceiling", cx, cy + 1, null, null, null, null, null, null, null, null, null, null);
                        }
                    }
                } else {
                    this.renderOneWay(cx, cy, lc, rc, isLadder);
                }
            }
        }
    }

    public override function _addFloorStamps(r: Rectangle, first: Bool, last: Bool): Void {
        var setFlags = 16777216;
        for (cy in r.y...r.y + 2) {
            for (cx in r.x - 3...r.x + r.wid + 4) {
                var lmap = this.lmap;
                this.lmap.decoGrid[cx + cy * lmap.wid] = lmap.decoGrid[cx + cy * lmap.wid] | setFlags;
            }
        }
    }

    public override function renderOneWay(cx: Int, cy: Int, leftCorner: Bool, rightCorner: Bool, isLadder: Bool): Void {
    }

    public override function applyScatterConf(s: Scatterer, kind: String): Void {
        s.offsetX = 1500.0;
        s.offsetY = 100.0;
        super.applyScatterConf(s, kind);
    }

    public override function renderParallax(infos: Rows.LevelParallaxRow, parallaxName: String): Void {
        var infosName: String = infos.name;
        switch (infosName) {
            case "DeathArena_fogFX":
                this.addFogFx(infos);
            case "DeathArena_ghostFX":
                this.addGhostFx(infos);
            case "DeathArena_glowFX":
                this.addGlowFx(infos);
            case "DeathArena_phantomFX":
                this.addPhantomFx(infos);
            case "DeathArena_spectreFX":
                this.addSpectreFx(infos);
            case "DeathArena_spectreLoopFX":
                this.addSpectreLoopFx(infos);
            default:
                super.renderParallax(infos, parallaxName);
        }
    }

    public override function onAddParallax(inf: Rows.LevelParallaxRow, p: Parallax, pg: ParallaxGroup): Void {
        if (inf.name == "DeathArena_sky") {
            this.glowFx.parallax = p;
            this.fogFx.parallax = p;
            this.ghostFx.parallax = p;
            this.phantomFx.parallax = p;
            this.spectreLoopFx.parallax = p;
            this.spectreFx.parallax = p;
            this.skyAnimation = new en.mob.boss.death.DeathArenaSkySpr(p, inf);
            this.level.scroller.addChildAt(this.skyAnimation.anim, Const.DP_BACKGROUND);
        }
    }

    public function getBlendMode(inf: Rows.LevelParallaxRow): h2d.BlendMode {
        var infBlendMode: Int = inf.blendMode;
        switch (infBlendMode) {
            case 0:
                return h2d.BlendMode.None;
            case 1:
                return h2d.BlendMode.Alpha;
            case 2:
                return h2d.BlendMode.Add;
            case 3:
                return h2d.BlendMode.AlphaAdd;
            case 4:
                return h2d.BlendMode.SoftAdd;
            case 5:
                return h2d.BlendMode.Multiply;
            case 6:
                return h2d.BlendMode.Erase;
            case 7:
                return h2d.BlendMode.Screen;
            case 8:
                return h2d.BlendMode.Sub;
            case 9:
                return h2d.BlendMode.Max;
            case 10:
                return h2d.BlendMode.Min;
            default:
                return null;
        }
    }

    public function addGlowFx(inf: Rows.LevelParallaxRow): Void {
        var glowFxSpr: HSprite = new HSprite(this.level.slib, "fx_glow");
        this.level.scroller.addChildAt(glowFxSpr, Const.DP_BACKGROUND);
        var glowFxSprPivot: SpritePivot = glowFxSpr.pivot;
        glowFxSprPivot.centerFactorX = 0.5;
        glowFxSprPivot.centerFactorY = 0.5;
        glowFxSprPivot.usingFactor = true;
        glowFxSprPivot.isUndefined = false;
        (cast glowFxSpr.addShader(new LScatContrib(0.0)) : LScatContrib);
        var propsAlpha: Null<Float> = inf.props.alpha;
        glowFxSpr.alpha = cast(propsAlpha, Float);
        var loop: AnimManager = glowFxSpr.get_anim().play("fx_glow", null, null).loop(null);
        if (!loop.destroyed && loop.stack.length > 0) {
            loop.stack[loop.stack.length - 1].speed = cast(inf.props.prct, Float);
        }
        glowFxSpr.blendMode = this.getBlendMode(inf);
        this.glowFx.sprites.push(glowFxSpr);
        this.glowFx.inf = inf;
    }

    public function addFogFx(inf: Rows.LevelParallaxRow): Void {
        var fogFxSpr1: HSprite = new HSprite(this.level.slib, "fx_fog1");
        this.level.scroller.addChildAt(fogFxSpr1, Const.DP_BACKGROUND);
        var fogFxSpr1Pivot: SpritePivot = fogFxSpr1.pivot;
        fogFxSpr1Pivot.centerFactorX = 0.5;
        fogFxSpr1Pivot.centerFactorY = 0.5;
        fogFxSpr1Pivot.usingFactor = true;
        fogFxSpr1Pivot.isUndefined = false;
        (cast fogFxSpr1.addShader(new LScatContrib(0.0)) : LScatContrib);
        var propsAlpha: Null<Float> = inf.props.alpha;
        fogFxSpr1.alpha = cast(propsAlpha, Float);
        fogFxSpr1.blendMode = this.getBlendMode(inf);
        var fogFxSpr2: HSprite = new HSprite(this.level.slib, "fx_fog2");
        this.level.scroller.addChildAt(fogFxSpr2, Const.DP_BACKGROUND);
        var fogFxSpr2Pivot: SpritePivot = fogFxSpr2.pivot;
        fogFxSpr2Pivot.centerFactorX = 0.5;
        fogFxSpr2Pivot.centerFactorY = 0.5;
        fogFxSpr2Pivot.usingFactor = true;
        fogFxSpr2Pivot.isUndefined = false;
        (cast fogFxSpr2.addShader(new LScatContrib(0.0)) : LScatContrib);
        var propsAlpha2: Null<Float> = inf.props.alpha;
        fogFxSpr2.alpha = cast(propsAlpha2, Float);
        fogFxSpr2.blendMode = this.getBlendMode(inf);
        this.fogFx.sprites.push(fogFxSpr1);
        this.fogFx.sprites.push(fogFxSpr2);
        this.fogFx.inf = inf;
    }

    public function addGhostFx(inf: Rows.LevelParallaxRow): Void {
        var ghostFxSpr: HSprite = new HSprite(this.level.slib, "fx_ghost1");
        this.level.scroller.addChildAt(ghostFxSpr, Const.DP_BACKGROUND);
        var ghostFxSprPivot: SpritePivot = ghostFxSpr.pivot;
        ghostFxSprPivot.centerFactorX = 0.5;
        ghostFxSprPivot.centerFactorY = 0.5;
        ghostFxSprPivot.usingFactor = true;
        ghostFxSprPivot.isUndefined = false;
        (cast ghostFxSpr.addShader(new LScatContrib(0.0)) : LScatContrib);
        var propsAlpha: Null<Float> = inf.props.alpha;
        ghostFxSpr.alpha = cast(propsAlpha, Float);
        var loop: AnimManager = ghostFxSpr.get_anim().play("fx_ghost1", null, null).loop(null);
        if (!loop.destroyed && loop.stack.length > 0) {
            loop.stack[loop.stack.length - 1].speed = cast(inf.props.prct, Float);
        }
        ghostFxSpr.blendMode = this.getBlendMode(inf);
        this.ghostFx.sprites.push(ghostFxSpr);
        this.ghostFx.inf = inf;
    }

    public function addPhantomFx(inf: Rows.LevelParallaxRow): Void {
        var phantomFxSpr: HSprite = new HSprite(this.level.slib, "fx_phantom");
        this.level.scroller.addChildAt(phantomFxSpr, Const.DP_BACKGROUND);
        var phantomFxSprPivot: SpritePivot = phantomFxSpr.pivot;
        phantomFxSprPivot.centerFactorX = 0.5;
        phantomFxSprPivot.centerFactorY = 0.5;
        phantomFxSprPivot.usingFactor = true;
        phantomFxSprPivot.isUndefined = false;
        (cast phantomFxSpr.addShader(new LScatContrib(0.0)) : LScatContrib);
        var propsAlpha: Null<Float> = inf.props.alpha;
        phantomFxSpr.alpha = cast(propsAlpha, Float);
        var loop: AnimManager = phantomFxSpr.get_anim().play("fx_phantom", null, null).loop(null);
        if (!loop.destroyed && loop.stack.length > 0) {
            loop.stack[loop.stack.length - 1].speed = cast(inf.props.prct, Float);
        }
        phantomFxSpr.blendMode = this.getBlendMode(inf);
        this.phantomFx.sprites.push(phantomFxSpr);
        this.phantomFx.inf = inf;
    }

    public function addSpectreFx(inf: Rows.LevelParallaxRow): Void {
        var spectreFxSpr1: HSprite = new HSprite(this.level.slib, "fx_spectre1");
        this.level.scroller.addChildAt(spectreFxSpr1, Const.DP_BACKGROUND);
        var spectreFxSpr1Pivot: SpritePivot = spectreFxSpr1.pivot;
        spectreFxSpr1Pivot.centerFactorX = 0.5;
        spectreFxSpr1Pivot.centerFactorY = 0.5;
        spectreFxSpr1Pivot.usingFactor = true;
        spectreFxSpr1Pivot.isUndefined = false;
        (cast spectreFxSpr1.addShader(new LScatContrib(0.0)) : LScatContrib);
        var propsAlpha: Null<Float> = inf.props.alpha;
        spectreFxSpr1.alpha = cast(propsAlpha, Float);
        spectreFxSpr1.blendMode = this.getBlendMode(inf);
        var spectreFxSpr2: HSprite = new HSprite(this.level.slib, "fx_spectre2");
        this.level.scroller.addChildAt(spectreFxSpr2, Const.DP_BACKGROUND);
        var spectreFxSpr2Pivot: SpritePivot = spectreFxSpr2.pivot;
        spectreFxSpr2Pivot.centerFactorX = 0.5;
        spectreFxSpr2Pivot.centerFactorY = 0.5;
        spectreFxSpr2Pivot.usingFactor = true;
        spectreFxSpr2Pivot.isUndefined = false;
        (cast spectreFxSpr2.addShader(new LScatContrib(0.0)) : LScatContrib);
        var propsAlpha2: Null<Float> = inf.props.alpha;
        spectreFxSpr2.alpha = cast(propsAlpha2, Float);
        spectreFxSpr2.blendMode = this.getBlendMode(inf);
        this.spectreFx.sprites.push(spectreFxSpr1);
        this.spectreFx.sprites.push(spectreFxSpr2);
        this.spectreFx.inf = inf;
    }

    public function addSpectreLoopFx(inf: Rows.LevelParallaxRow): Void {
        var spectreLoopFxSpr: HSprite = new HSprite(this.level.slib, "fx_spectre3");
        this.level.scroller.addChildAt(spectreLoopFxSpr, Const.DP_BACKGROUND);
        var spectreLoopFxSprPivot: SpritePivot = spectreLoopFxSpr.pivot;
        spectreLoopFxSprPivot.centerFactorX = 0.5;
        spectreLoopFxSprPivot.centerFactorY = 0.5;
        spectreLoopFxSprPivot.usingFactor = true;
        spectreLoopFxSprPivot.isUndefined = false;
        (cast spectreLoopFxSpr.addShader(new LScatContrib(0.0)) : LScatContrib);
        var propsAlpha: Null<Float> = inf.props.alpha;
        spectreLoopFxSpr.alpha = cast(propsAlpha, Float);
        var loop: AnimManager = spectreLoopFxSpr.get_anim().play("fx_spectre3", null, null).loop(null);
        if (!loop.destroyed && loop.stack.length > 0) {
            loop.stack[loop.stack.length - 1].speed = cast(inf.props.prct, Float);
        }
        spectreLoopFxSpr.blendMode = this.getBlendMode(inf);
        this.spectreLoopFx.sprites.push(spectreLoopFxSpr);
        this.spectreLoopFx.inf = inf;
    }

    public override function postUpdate(): Void {
        var self = this;
        super.postUpdate();
        this.skyAnimation.update(this.tmod / 60.0);
        var rnd: ((Float, Float, ?Bool) -> Float) = Lib.rnd;
        for (pfx in this.parallaxFx) {
            var parallax_: Parallax;
            parallax_ = pfx.parallax;
            var parallax_Bounds: h2d.col.Bounds;
            parallax_Bounds = parallax_.bounds;
            var value: Float;
            value = parallax_.x / (parallax_Bounds.xMax - parallax_Bounds.xMin);
            var value2: Float;
            value2 = value * parallax_.vwid;
            var value3: Float;
            value3 = value2 + parallax_.view.x;
            var x0: Float;
            x0 = value3 - parallax_.vwid * 0.5;
            var x1: Float;
            x1 = parallax_.x;
            var parallax_Bounds2: h2d.col.Bounds;
            parallax_Bounds2 = parallax_.bounds;
            var value4: Float;
            value4 = parallax_.y / (parallax_Bounds2.yMax - parallax_Bounds2.yMin);
            var value5: Float;
            value5 = value4 * parallax_.vhei;
            var value6: Float;
            value6 = value5 + parallax_.view.y;
            var y0: Float;
            y0 = value6 - parallax_.vhei * 0.5;
            var y1: Float;
            y1 = parallax_.y;
            var posX: Int;
            posX = Math.round((x1 - x0) * parallax_.scrollX + x0);
            var posY: Int;
            posY = Math.round((y1 - y0) * parallax_.scrollY + y0);
            for (spr in (cast pfx.sprites : Array<HSprite>)) {
                spr.posChanged = true;
                var infPosition: Rows.LevelParallaxRowPosition;
                infPosition = pfx.inf.position;
                @:bypassAccessor spr.x = posX + cast(infPosition.offsetX, Int);
                spr.posChanged = true;
                var infPosition2: Rows.LevelParallaxRowPosition;
                infPosition2 = pfx.inf.position;
                @:bypassAccessor spr.y = posY + cast(infPosition2.offsetY, Int);
            }
        }
        var cd2: Cooldown = this.cd;
        var cdA: Cooldown = this.cd;
        var value7: Float = rnd(4.0, 6.0) * cdA.baseFps;
        var flag: Bool;
        if (cd2.has("fogFx")) {
            flag = true;
        } else {
            cd2.setF("fogFx", value7, true, null);
            flag = false;
        }
        if (!flag) {
            var fogFxSpr1: HSprite = this.fogFx.sprites[0];
            fogFxSpr1.set_visible(true);
            var play3: AnimManager = fogFxSpr1.get_anim().play("fx_fog1", null, null);
            if (!play3.destroyed && play3.stack.length > 0) {
                play3.stack[play3.stack.length - 1].speed = cast(this.fogFx.inf.props.prct, Float);
            }
            var visible: (Void -> Bool) = () -> fogFxSpr1.set_visible(false);
            var visible2: (Void -> Void);
            visible2 = visible;
            play3.onEnd(visible2);
            var cd3: Cooldown = this.cd;
            var cdB: Cooldown = this.cd;
            var value8: Float = rnd(0.0, 1.5) * cdB.baseFps;
            cd3.setF("fogFx2", value8, true, function(): AnimManager {
        var yMin: (Void -> Void);
        var fogFxSpr2: HSprite = self.fogFx.sprites[1];
        fogFxSpr2.set_visible(true);
        var play2: AnimManager = fogFxSpr2.get_anim().play("fx_fog2", null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(self.fogFx.inf.props.prct, Float);
        }
        var visible3: (Void -> Bool) = () -> fogFxSpr2.set_visible(false);
        yMin = visible3;
        return play2.onEnd(yMin);
            });
        }
        var cd5: Cooldown = this.cd;
        var cdC: Cooldown = this.cd;
        var value9: Float = rnd(1.0, 1.5) * cdC.baseFps;
        var flag2: Bool;
        if (cd5.has("spectreFx")) {
            flag2 = true;
        } else {
            cd5.setF("spectreFx", value9, true, null);
            flag2 = false;
        }
        if (!flag2) {
            var spectreFxSpr1: HSprite = this.spectreFx.sprites[0];
            spectreFxSpr1.set_visible(true);
            var play5: AnimManager = spectreFxSpr1.get_anim().play("fx_spectre1", null, null);
            if (!play5.destroyed && play5.stack.length > 0) {
                play5.stack[play5.stack.length - 1].speed = cast(this.spectreFx.inf.props.prct, Float);
            }
            var visible4: (Void -> Bool) = () -> spectreFxSpr1.set_visible(false);
            var visible5: (Void -> Void);
            visible5 = visible4;
            play5.onEnd(visible5);
            var cd4: Cooldown = this.cd;
            var cdD: Cooldown = this.cd;
            var value10: Float = rnd(0.0, 0.5) * cdD.baseFps;
            cd4.setF("spectreFx2", value10, true, function(): AnimManager {
        var yMin: (Void -> Void);
        var spectreFxSpr2: HSprite = self.spectreFx.sprites[1];
        spectreFxSpr2.set_visible(true);
        var play2: AnimManager = spectreFxSpr2.get_anim().play("fx_spectre2", null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(self.spectreFx.inf.props.prct, Float);
        }
        var visible3: (Void -> Bool) = () -> spectreFxSpr2.set_visible(false);
        yMin = visible3;
        return play2.onEnd(yMin);
            });
        }
    }

    public override function onDispose(): Void {
        super.onDispose();
        Assets.disposeAtlas(DynamicLoadAtlas.FxDeath);
    }
}
