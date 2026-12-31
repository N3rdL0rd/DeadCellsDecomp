// This file has been completely decompiled.
package level.disp;

import level.LevelMap;
import level.LevelTypes.Marker;
import libs.Cooldown;
import level.BiomeDisp;
import libs.Cooldown.CdInst;
import libs.MLib;
import libs.gx.MathEx;
import libs.heaps.HParticle;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.AnimInstance;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSpriteBE;
import libs.heaps.slib.HSpriteBatch;
import libs.heaps.slib.SpritePivot;
import libs.misc.Color;
import libs.misc.Lib;
import shader.GradientHiLo;
import shader.NormalMap;

class QueenArena extends BiomeDisp {
    public var biome: String;
    public var flameFxBefore: Array<{ var baseScale: Float; var hbe: HSpriteBE; }>;
    public var flameFxBehind: Array<{ var baseScale: Float; var hbe: HSpriteBE; }>;
    public var flameFxUnder: Array<{ var baseScale: Float; var hbe: HSpriteBE; }>;
    public var parallaxFireFront: Parallax;
    public var sbFireFront: HSpriteBatch;
    public var frontInf: Rows.LevelParallaxRow;
    public var fireDarkColor: Int;
    public var fireLightColor: Int;
    public var parallaxComets: Parallax;
    public var sbComets: HSpriteBatch;
    public var cometsInf: Rows.LevelParallaxRow;
    public var parallaxToRotate: Array<{ var p: Parallax; var speed: Float; }>;
    public var paddingBefore: Float;
    public var paddingAfter: Float;

    public function new(p: pr.Level, map: LevelMap, biome: String) {
        this.paddingAfter = 0.1;
        this.paddingBefore = 0.05;
        this.parallaxToRotate = ([] : Array<{ var p: Parallax; var speed: Float; }>);
        this.fireLightColor = 16777164;
        this.fireDarkColor = 60047;
        super(p, map, (cast Data.level.byId.get("QueenArena") : Rows.LevelRow2).parallax);
        this.biome = biome;
        var cd2: Cooldown = this.cd;
        cd2._setCd(260046848, 99999.0 * this.cd.baseFps, false, null);
        Assets.loadAtlas(DynamicLoadAtlas.FxQueen);
    }

    public override function render(): Void {
        this.flameFxBefore = ([] : Array<{ var baseScale: Float; var hbe: HSpriteBE; }>);
        this.flameFxBehind = ([] : Array<{ var baseScale: Float; var hbe: HSpriteBE; }>);
        this.flameFxUnder = ([] : Array<{ var baseScale: Float; var hbe: HSpriteBE; }>);
        super.render();
    }

    public function initParallaxFXSpritebatch(inf: Rows.LevelParallaxRow, fxtile: h2d.Tile): { var p: Parallax; var sb: HSpriteBatch; } {
        var none: h2d.BlendMode;
        var bounds: h2d.col.Bounds = super.getParallaxBounds(inf);
        var p: Parallax = super.createBoundedParallax(Const.DP_BACKGROUND, bounds, inf.scrollX, inf.scrollY);
        var positionBounds: h2d.col.Bounds = (bounds != null ? bounds : this.lmap.bounds);
        var parPosX: Float = (positionBounds.xMax - positionBounds.xMin) * inf.position.levelX + cast(inf.position.offsetX, Int);
        var parPosY: Float = (positionBounds.yMax - positionBounds.yMin) * inf.position.levelY + cast(inf.position.offsetY, Int);
        p.x = parPosX;
        p.y = parPosY;
        var spriteBatch: HSpriteBatch = new HSpriteBatch(fxtile, p);
        spriteBatch.x = 0.0;
        spriteBatch.y = 0.0;
        spriteBatch.hasRotationScale = true;
        var infBlendMode: Int = inf.blendMode;
        switch ((infBlendMode : SwitchCases.BlendModeCase)) {
            case 0:
                none = h2d.BlendMode.None;
            case 1:
                none = h2d.BlendMode.Alpha;
            case 2:
                none = h2d.BlendMode.Add;
            case 3:
                none = h2d.BlendMode.AlphaAdd;
            case 4:
                none = h2d.BlendMode.SoftAdd;
            case 5:
                none = h2d.BlendMode.Multiply;
            case 6:
                none = h2d.BlendMode.Erase;
            case 7:
                none = h2d.BlendMode.Screen;
            case 8:
                none = h2d.BlendMode.Sub;
            case 9:
                none = h2d.BlendMode.Max;
            case 10:
                none = h2d.BlendMode.Min;
        }
        spriteBatch.blendMode = none;
        return { p: p, sb: spriteBatch };
    }

    public override function renderParallax(inf: Rows.LevelParallaxRow, parallaxName: String): Void {
        if (inf.name == "QA_fire_front" || inf.name == "QA_fire_back" || inf.name == "QA_fire_under") {
            var fxArray: Array<{ var baseScale: Float; var hbe: HSpriteBE; }> = switch ((inf.name : String)) {
                case "QA_fire_back": this.flameFxBehind;
                case "QA_fire_front": this.flameFxBefore;
                case "QA_fire_under": this.flameFxUnder;
                default: null;
            }
            var fxLevelFire: SpriteLib = Assets.tryGetAtlas(DynamicLoadAtlas.LevelFire);
            if (fxLevelFire.pages.length > 1) {
                throw "Cannot access tile when there is multiple pages";
            }
            var fxParallax: { var p: Parallax; var sb: HSpriteBatch; } = this.initParallaxFXSpritebatch(inf, fxLevelFire.pages[0]);
            var spriteBatch: HSpriteBatch = fxParallax.sb;
            (cast spriteBatch.addShader(new GradientHiLo(this.fireDarkColor, this.fireLightColor, null)) : GradientHiLo);
            var parallax_: Parallax = fxParallax.p;
            if (inf.name == "QA_fire_front") {
                this.parallaxFireFront = parallax_;
                this.frontInf = inf;
                this.sbFireFront = spriteBatch;
            }
            var width: Float = fxLevelFire.getTile(inf.tileName).width * cast(inf.scaling.scaleX, Float) / cast(inf.fill.densityX, Float);
            var parallax_Bounds: h2d.col.Bounds = parallax_.bounds;
            var parallax_Bounds2: h2d.col.Bounds = parallax_.bounds;
            var boundsWidth: Float = (parallax_Bounds.xMax - parallax_Bounds.xMin) * cast(inf.fill.toX, Float) - (parallax_Bounds2.xMax - parallax_Bounds2.xMin) * cast(inf.fill.fromX, Float);
            var value: Float = boundsWidth / width;
            var nbFlames: Int;
            if (value > 0.0) {
                var n: Int;
                n = Std.int(value + 0.5);
                nbFlames = (n < value ? n + 1 : n);
            } else {
                if (value < 0.0) {
                    var n2: Int;
                    n2 = Std.int(value - 0.5);
                    nbFlames = (n2 < value ? n2 + 1 : n2);
                } else {
                    nbFlames = 0;
                }
            }
            for (i in 0...nbFlames) {
                var last: Bool;
                last = i >= nbFlames - 1;
                var infTileName: String;
                infTileName = inf.tileName;
                if (spriteBatch.tile.isDisposed() && fxLevelFire.pages.length == 1) {
                    spriteBatch.tile.setTexture(fxLevelFire.pages[0].innerTex);
                }
                var fx1: HSpriteBE;
                fx1 = new HSpriteBE(spriteBatch, fxLevelFire, infTileName, 0);
                var fx1Pivot: SpritePivot;
                fx1Pivot = fx1.pivot;
                fx1Pivot.centerFactorX = 0.0;
                fx1Pivot.centerFactorY = 0.0;
                fx1Pivot.usingFactor = true;
                fx1Pivot.isUndefined = false;
                fx1.updateTile();
                if (fx1._animManager == null) {
                    fx1._animManager = new AnimManager(fx1);
                    if (fx1.batch != null) {
                        fx1.batch.hasUpdate = true;
                    }
                    if (fx1.onAnimManAlloc != null) {
                        fx1.onAnimManAlloc(fx1._animManager);
                    }
                }
                fx1._animManager.play(infTileName, 99999, null);
                var parallax_Bounds3: h2d.col.Bounds;
                parallax_Bounds3 = parallax_.bounds;
                var posX: Float;
                posX = (parallax_Bounds3.xMax - parallax_Bounds3.xMin) * cast(inf.fill.fromX, Float) + i * width;
                var fx1Pivot2: SpritePivot;
                fx1Pivot2 = fx1.pivot;
                fx1Pivot2.centerFactorX = inf.pivotX;
                fx1Pivot2.centerFactorY = inf.pivotY;
                fx1Pivot2.usingFactor = true;
                fx1Pivot2.isUndefined = false;
                fx1.updateTile();
                fx1.scaleX = cast(inf.scaling.scaleX, Float) * (last ? 1.0 : 0.5 + Math.random());
                fx1.scaleY = cast(inf.scaling.scaleY, Float) * (last ? 1.0 : 0.5 + Math.random());
                fx1.x = posX;
                fx1.y = 0.0;
                if (fx1._animManager == null) {
                    fx1._animManager = new AnimManager(fx1);
                    if (fx1.batch != null) {
                        fx1.batch.hasUpdate = true;
                    }
                    if (fx1.onAnimManAlloc != null) {
                        fx1.onAnimManAlloc(fx1._animManager);
                    }
                }
                var animManager: AnimManager;
                animManager = fx1._animManager;
                var speed: Float;
                speed = 0.4 + Math.random() * 0.19999999999999996;
                if (!animManager.destroyed && animManager.stack.length > 0) {
                    animManager.stack[animManager.stack.length - 1].speed = speed;
                }
                fxArray.push({ hbe: fx1, baseScale: fx1.scaleY });
                fx1.scaleY = 0.0;
                var infTileName2: String;
                infTileName2 = inf.tileName;
                if (spriteBatch.tile.isDisposed() && fxLevelFire.pages.length == 1) {
                    spriteBatch.tile.setTexture(fxLevelFire.pages[0].innerTex);
                }
                var fx2: HSpriteBE;
                fx2 = new HSpriteBE(spriteBatch, fxLevelFire, infTileName2, 0);
                var fx2Pivot: SpritePivot;
                fx2Pivot = fx2.pivot;
                fx2Pivot.centerFactorX = 0.0;
                fx2Pivot.centerFactorY = 0.0;
                fx2Pivot.usingFactor = true;
                fx2Pivot.isUndefined = false;
                fx2.updateTile();
                if (fx2._animManager == null) {
                    fx2._animManager = new AnimManager(fx2);
                    if (fx2.batch != null) {
                        fx2.batch.hasUpdate = true;
                    }
                    if (fx2.onAnimManAlloc != null) {
                        fx2.onAnimManAlloc(fx2._animManager);
                    }
                }
                var animManager2: AnimManager;
                animManager2 = fx2._animManager;
                fx2._animManager.play(infTileName2, 99999, null);
                var fx2Pivot2: SpritePivot;
                fx2Pivot2 = fx2.pivot;
                fx2Pivot2.centerFactorX = inf.pivotX;
                fx2Pivot2.centerFactorY = inf.pivotY;
                fx2Pivot2.usingFactor = true;
                fx2Pivot2.isUndefined = false;
                fx2.updateTile();
                fx2.scaleX = cast(inf.scaling.scaleX, Float) * (last ? 1.0 : 0.5 + Math.random());
                fx2.scaleY = cast(inf.scaling.scaleY, Float) * (last ? 1.0 : 0.5 + Math.random());
                fx2.x = -posX;
                fx2.y = 0.0;
                if (fx2._animManager == null) {
                    fx2._animManager = new AnimManager(fx2);
                    if (fx2.batch != null) {
                        fx2.batch.hasUpdate = true;
                    }
                    if (fx2.onAnimManAlloc != null) {
                        fx2.onAnimManAlloc(fx2._animManager);
                    }
                }
                var animManager3: AnimManager;
                animManager3 = fx2._animManager;
                var speed2: Float;
                speed2 = 0.4 + Math.random() * 0.19999999999999996;
                if (!animManager3.destroyed && animManager3.stack.length > 0) {
                    animManager3.stack[animManager3.stack.length - 1].speed = speed2;
                }
                fxArray.push({ hbe: fx2, baseScale: fx2.scaleY });
                fx2.scaleY = 0.0;
            }
        } else if (inf.name == "QA_comets") {
            var assetsFx: SpriteLib;
            assetsFx = Assets.fx;
            if (assetsFx.pages.length > 1) {
                throw "Cannot access tile when there is multiple pages";
            }
            var tmp: { var p: Parallax; var sb: HSpriteBatch; };
            tmp = this.initParallaxFXSpritebatch(inf, assetsFx.pages[0]);
            this.cometsInf = inf;
            this.parallaxComets = tmp.p;
            this.sbComets = tmp.sb;
        } else {
            super.renderParallax(inf, parallaxName);
        }
    }

    public override function onAddParallax(inf: Rows.LevelParallaxRow, p: Parallax, pg: ParallaxGroup): Void {
        if (inf.props.rotation != null && p != null) {
            this.parallaxToRotate.push({ p: p, speed: inf.props.rotation });
        } else {
            if (inf.name == "QA_rempart1") {
                var nrmTex: h3d.mat.Texture;
                nrmTex = ImageExtender.toNormalMap((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/queenArena_n.png", hxd.res.Image); }) : hxd.res.Image));
                var nrmShader: NormalMap;
                nrmShader = new NormalMap(nrmTex);
                (cast pg.addShader(nrmShader) : NormalMap);
            } else {
                if (inf.name == "QA_rempart_windows") {
                    for (customDeco in this.customDecos) {
                        this.level.scroller.over(customDeco.sprite);
                    }
                }
            }
        }
    }

    public override function addLoreDeco(m: Marker, casePosX: Int, casePosY: Int, pivotX: Null<Float> = 0.0, pivotY: Null<Float> = 0.0, setFlags: Null<Int>, abortFlags: Null<Int>, onBounds: ((Int, Int, Int, Int, Float, Float, Float, Float) -> Void), _templateFlip: Null<Bool> = false, dir: Null<Int> = 1, ratio: Float = 0.5, reload: Bool = false): Void {
        super.addLoreDeco(m, casePosX, casePosY, pivotX, pivotY, setFlags, abortFlags, onBounds, _templateFlip, dir, ratio);
    }

    public override function renderFrontCorners(): Void {
    }

    public override function renderWaterPools(): Void {
    }

    public override function addCliffLights(): Void {
    }

    public function invLerp(a: Float, b: Float, value: Float, clamp: Bool = false): Float {
        var val: Float = (value - a) / (b - a);
        if (clamp) {
            if (val < 0.0) {
                return 0.0;
            }
            return (val > 1.0 ? 1.0 : val);
        }
        return val;
    }

    public override function updateBiomeFx(): Void {
        var wrap: ((Float, Float, Float) -> Float);
        var sqrt: ((Float) -> Float);
        var sin: ((Float) -> Float);
        var signMod: ((Float, Float) -> Float);
        var sign: ((Float) -> Int);
        var round: ((Float) -> Int);
        var rnd: ((Float, Float, ?Bool) -> Float);
        var randRange: ((Float, Float, (Void -> Float)) -> Float);
        var rand: ((Null<Int>, (Void -> Float)) -> Int);
        var rad: ((Float) -> Float);
        var mod: ((Float, Float) -> Float);
        var min: ((Float, Float) -> Float);
        var max: ((Float, Float) -> Float);
        var lerpColor: ((Int, Int, Float) -> Int);
        var lerp: ((Float, Float, Float) -> Float);
        var isNaN: ((Float) -> Bool);
        var isEven: ((Int) -> Bool);
        var irnd: ((Int, Int, ?Bool) -> Int);
        var int: ((Int) -> Int);
        var imin: ((Int, Int) -> Int);
        var floor: ((Float) -> Int);
        var distGx: ((Float, Float, Float, Float) -> Float);
        var distBetween: ((Float, Float, Float, Float) -> Float);
        var dist: ((Float, Float) -> Float);
        var deg: ((Float) -> Float);
        var cos: ((Float) -> Float);
        var clamp: ((Float, Float, Float) -> Float);
        var ceil: ((Float) -> Int);
        var brightnessInt: ((Int, Float) -> Int);
        var atan2: ((Float, Float) -> Float);
        var abs: ((Float) -> Float);

        var t: tool.FxTileCache.FxTile;
        super.updateBiomeFx();
        var cd2: Cooldown = this.cd;
        var value: Float = 0.2 * this.cd.baseFps;
        var exists: Bool;
        if (cd2.fastCheck.exists(415236096)) {
            exists = true;
        } else {
            cd2._setCd(415236096, value, false, null);
            exists = false;
        }
        var PIHALF: Float;
        var PI2: Float;
        var PI: Float;
        var GRID: Int;
        var fx: Fx;

        var p: HParticle;
        var i1: Int;
        var x: Float;
        var y: Float;
        if (!exists && this.sbFireFront != null) {
            wrap = MLib.fwrap;
            sqrt = Math.sqrt;
            sin = Math.sin;
            signMod = MLib.hMod;
            sign = MLib.sign;
            round = MLib.round;
            var rnd = Lib.rnd;
            randRange = MLib.frandRange;
            rand = MLib.rand;
            rad = MLib.toRad;
            var rpPower = Math.pow;
            mod = MLib.sMod;
            min = MLib.fmin;
            max = MLib.fmax;
            lerpColor = Color.interpolateInt;
            lerp = MLib.lerp;
            isNaN = Math.isNaN;
            isEven = MLib.isEven;
            irnd = Lib.irnd;
            int = (v) -> v;
            imin = MLib.min;
            floor = MLib.floor;
            distGx = MathEx.dist;
            distBetween = Lib.distance;
            dist = MLib.dist2Sq;
            deg = MLib.toDeg;
            cos = Math.cos;
            var levelFx: Fx = this.level.fx;
            var assetsFxDisplace: SpriteLib = Assets.fxDisplace;
            if (assetsFxDisplace.pages.length > 1) {
                throw "Cannot access tile when there is multiple pages";
            }
            var fxDisplaceTile: h2d.Tile = assetsFxDisplace.pages[0];
            var rpsbFireFront: HSpriteBatch = this.sbComets;
            var rpfrontInf: Rows.LevelParallaxRow = this.frontInf;
            var rpparallaxFireFront: Parallax = this.parallaxFireFront;
            var levelViewport: Viewport = this.level.viewport;
            clamp = MLib.fclamp;
            ceil = MLib.ceil;
            brightnessInt = Color.brightnessInt;
            atan2 = Math.atan2;
            abs = MLib.fabs;
            PIHALF = 1.5707963267948966;
            PI2 = 6.283185307179586;
            PI = 3.141592653589793;
            GRID = 24;
            fx = levelFx;
            var sbFireFront = rpsbFireFront;
            var frontInf = rpfrontInf;
            var parallaxFireFront = rpparallaxFireFront;
            var viewport: Viewport = levelViewport;
            var rpWidth = 23;
            for (cx in -rpWidth...rpWidth) {
                var x1: Int = cx * 24;
                var y1: Int = 0;
                var rx: Float = parallaxFireFront.x + x1;
                var ry: Float = parallaxFireFront.y + y1;
                var rpMargin = 100;
                var rpX = rx - viewport.x;
                var flag: Bool;
                if ((rpX < 0.0 ? -rpX : rpX) <= (viewport.wid >> 1) + rpMargin) {
                    var rpY = ry - viewport.y;
                    flag = (rpY < 0.0 ? -rpY : rpY) <= (viewport.hei >> 1) + rpMargin;
                } else {
                    flag = false;
                }
                if (!flag) {
                    continue;
                }
                var n = 3;
                var flag2: Bool;
                for (i in 0...n) {
                    var p = fx.allocExternal(sbFireFront, fx.getTile("fxDotLarge"), x1 + rnd(0.0, 15.0, true), y1 - rnd(30.0, 35.0), (null : { var __alloc: Int; }));
                    var frontInfColor: Int = cast(frontInf.color, Int);
                    {
                        var rtChannelWeight: Float = 1.0;
                        var value2: Float = (((16777215 : UInt) >>> 16) : UInt);
                        var value3: Float = ((frontInfColor >>> 16) : UInt);
                        var value4: Float = value2 + (value3 - value2) * rtChannelWeight;
                        p.r = Std.int((value4 > 0.0 ? value4 + 0.5 : (value4 < 0.0 ? value4 - 0.5 : 0.0))) / 255.0;
                        var value5: Float = (((16777215 : UInt) >>> 8 & 255) : UInt);
                        var value6: Float = ((frontInfColor >>> 8 & 255) : UInt);
                        var value7: Float = value5 + (value6 - value5) * rtChannelWeight;
                        p.g = Std.int((value7 > 0.0 ? value7 + 0.5 : (value7 < 0.0 ? value7 - 0.5 : 0.0))) / 255.0;
                        var value8: Float = (((16777215 : UInt) & 255) : UInt);
                        var value9: Float = ((frontInfColor & 255) : UInt);
                        var value10: Float = value8 + (value9 - value8) * rtChannelWeight;
                        p.b = Std.int((value10 > 0.0 ? value10 + 0.5 : (value10 < 0.0 ? value10 - 0.5 : 0.0))) / 255.0;
                    }
                    p.setFadeS(rnd(0.7, 1.0), 0.0, 1.0);
                    p.dx = rnd(0.0, 0.5, true);
                    p.dy = -rnd(0.5, 2.0);
                    p.gx = rnd(0.0, 0.02);
                    p.alphaFlicker = 0.6;
                    p.frictX = 0.97;
                    p.frictY = 0.999;
                    var rpDelay = rnd(0.0, 0.05) + 0.2 * i / n;
                    var rpF = rpDelay * p.fps;
                    var rpTime = (rpF < 0.0 ? 0.0 : rpF);
                    p.visible = !p.killed && rpTime <= 0.0;
                    p.delayF = rpTime;
                    p.set_lifeS(rnd(0.2, 0.6));
                }
                var n = 2;
                i1 = 0;
                while (i1 < n) {
                    i1++;
                    t = fx.getDisplaceTile("dispFire");
                    var fxBgDisplaceSb: HSpriteBatch = fx.bgDisplaceSb;

                    var p = fx.allocExternal(fxBgDisplaceSb, t, rx + rnd(0.0, 4.0, true), ry - rnd(50.0, 75.0), (null : { var __alloc: Int; }));
                    p.setFadeS(rnd(0.07, 0.09), 0.5, 0.5);
                    p.rotation = rnd(0.0, 6.28);
                    var rnd2 = rnd(0.02, 0.03, true);
                    p.dr = rnd2;
                    p.setScale(rnd(0.3, 0.45));
                    p.scaleMul = 0.985;
                    p.dx = rnd(0.1, 0.3);
                    p.dy = -rnd(0.4, 1.1);
                    p.set_lifeS(rnd(1.0, 1.1));
                }
            }
        }
        exists = this.cd.fastCheck.exists(419430400);
        if (!exists) {
            {
                wrap = MLib.fwrap;
                sqrt = Math.sqrt;
                sin = Math.sin;
                signMod = MLib.hMod;
                sign = MLib.sign;
                round = MLib.round;
                var rnd = Lib.rnd;
                randRange = MLib.frandRange;
                rand = MLib.rand;
                rad = MLib.toRad;
                var rpPower2 = Math.pow;
                mod = MLib.sMod;
                min = MLib.fmin;
                max = MLib.fmax;
                lerpColor = Color.interpolateInt;
                lerp = MLib.lerp;
                isNaN = Math.isNaN;
                isEven = MLib.isEven;
                irnd = Lib.irnd;
                int = (v) -> v;
                imin = MLib.min;
                floor = MLib.floor;
                distGx = MathEx.dist;
                distBetween = Lib.distance;
                dist = MLib.dist2Sq;
                deg = MLib.toDeg;
                cos = Math.cos;
                var levelFx2: Fx = this.level.fx;
                var assetsFx: SpriteLib = Assets.fx;
                var rpsb: HSpriteBatch = this.sbComets;
                var rpinf: Rows.LevelParallaxRow = this.cometsInf;
                var parallax_: Parallax = this.parallaxComets;
                clamp = MLib.fclamp;
                ceil = MLib.ceil;
                brightnessInt = Color.brightnessInt;
                atan2 = Math.atan2;
                abs = MLib.fabs;
                PIHALF = 1.5707963267948966;
                PI2 = 6.283185307179586;
                PI = 3.141592653589793;
                GRID = 24;
                fx = levelFx2;
                var fxCommon: SpriteLib = assetsFx;
                var sb = rpsb;
                var inf = rpinf;
                var width = 300;
                var height: Int = 150;
                var n = irnd(1, 3);
                for (i1 in 0...n) {
                    var x = rnd(0.0, width * 0.5, true);
                    var y = rnd(0.0, height);
                    var id: String = inf.tileName;
                    var p = fx.allocExternal(sb, fx.getTile(id, inf.pivotX, inf.pivotY), x, y, (null : { var __alloc: Int; }));

                    p.scaleX = p.scaleY = rnd(0.5, 1.0);
                    p.a = rnd(0.4, 0.7);
                    p.playAnimAndKill(fxCommon, id, rnd(0.5, 1.5));
                    var value11: Float = i1 * rnd(0.5, 0.5);

                    var value12: Float = value11 * p.fps;
                    var value13: Float = (value12 < 0.0 ? 0.0 : value12);
                    p.visible = !p.killed && value13 <= 0.0;
                    p.delayF = value13;
                }
            }
            var cd4: Cooldown = this.cd;
            var cd3: Cooldown = this.cd;
            var dyn: Float = cast(this.cometsInf.props.range[0], Float);
            var dyn2: Float = cast(this.cometsInf.props.range[1], Float);
            cd4._setCd(419430400, (dyn + Math.random() * (dyn2 - dyn)) * cd3.baseFps, false, null);
        }
    }

    public override function update(): Void {
        super.update();
        var n: Int = this.flameFxBefore.length - 1;
        for (i in 1...n) {
            var value: Float;
            value = this.flameFxBefore[i].baseScale + (0.01 + Math.random() * 0.01) * (Std.random(2) * 2 - 1);
            this.flameFxBefore[i].baseScale = (value < 0.5 ? 0.5 : (value > 1.5 ? 1.5 : value));
        }
        var n2: Int = this.flameFxBehind.length - 1;
        for (i in 1...n2) {
            var value2: Float;
            value2 = this.flameFxBehind[i].baseScale + (0.01 + Math.random() * 0.01) * (Std.random(2) * 2 - 1);
            this.flameFxBehind[i].baseScale = (value2 < 0.5 ? 0.5 : (value2 > 1.5 ? 1.5 : value2));
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        for (toRotate in this.parallaxToRotate) {
            var toRotateP: Parallax;
            toRotateP = toRotate.p;
            toRotateP.posChanged = true;
            var rotation: Float;
            rotation = toRotateP.rotation;
            @:bypassAccessor toRotateP.rotation += this.tmod * toRotate.speed;
        }
        var ratioLightUp: Float;
        if (this.cd.fastCheck.exists(260046848)) {
            if (this.cd.fastCheck.exists(423624704)) {
                ratioLightUp = Cooldown.inlineL215(1.0, this.cd, 423624704);
            } else {
                ratioLightUp = 1.0 + this.paddingAfter;
            }
        } else {
            ratioLightUp = -1.0;
        }
        var flameFxBeforeLength: Int = this.flameFxBefore.length;
        var ratioFx: Float;
        var ratioFlame: Float;
        var fx: HSpriteBE;
        var scale: Float;
        for (i in 0...flameFxBeforeLength) {
            ratioFx = i / this.flameFxBefore.length;
            ratioFlame = this.invLerp(0.0, 0.5, ratioLightUp);
            fx = this.flameFxBefore[i].hbe;
            scale = 0.0;
            if (ratioFlame >= ratioFx) {
                scale = 2.0 - this.invLerp(ratioFx, ratioFx + this.paddingAfter, ratioFlame, true);
            } else {
                scale = 2.0 * this.invLerp(ratioFx - this.paddingBefore, ratioFx, ratioFlame, true);
            }
            @:bypassAccessor fx.scaleY = this.flameFxBefore[i].baseScale * scale;
        }
        var flameFxBehindLength: Int = this.flameFxBehind.length;
        for (i in 0...flameFxBehindLength) {
            ratioFx = 1.0 - i / this.flameFxBehind.length;
            ratioFlame = this.invLerp(0.5, 1.0, ratioLightUp);
            fx = this.flameFxBehind[i].hbe;
            scale = 0.0;
            if (ratioFlame >= ratioFx) {
                scale = 2.0 - this.invLerp(ratioFx, ratioFx + this.paddingAfter, ratioFlame, true);
            } else {
                scale = 2.0 * this.invLerp(ratioFx - this.paddingBefore, ratioFx, ratioFlame, true);
            }
            @:bypassAccessor fx.scaleY = this.flameFxBehind[i].baseScale * scale;
        }
        var flameFxUnderLength: Int = this.flameFxUnder.length;
        for (i in 0...flameFxUnderLength) {
            ratioFx = i / this.flameFxUnder.length;
            ratioFlame = this.invLerp(0.0, 0.5, ratioLightUp);
            fx = this.flameFxUnder[i].hbe;
            scale = 0.0;
            if (ratioFlame >= ratioFx) {
                scale = 2.0 - this.invLerp(ratioFx, ratioFx + this.paddingAfter, ratioFlame, true);
            } else {
                scale = 2.0 * this.invLerp(ratioFx - this.paddingBefore, ratioFx, ratioFlame, true);
            }
            @:bypassAccessor fx.scaleY = this.flameFxUnder[i].baseScale * scale;
        }
    }

    public override function onDispose(): Void {
        super.onDispose();
        Assets.disposeAtlas(DynamicLoadAtlas.FxQueen);
    }
}
