// This file has been completely decompiled.
package tool;

import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.SpriteLib.LibGroup;

class FxTileCache {
    public var _ATSand: Array<tool.FxTileCache.FxTile>;
    public var _Impact: Array<tool.FxTileCache.FxTile>;
    public var _ashParallaxA: Array<tool.FxTileCache.FxTile>;
    public var _ashParallaxB: Array<tool.FxTileCache.FxTile>;
    public var _laserBeam: Array<tool.FxTileCache.FxTile>;
    public var _ashParallaxC: Array<tool.FxTileCache.FxTile>;
    public var _castleKnightSpinFx: Array<tool.FxTileCache.FxTile>;
    public var _beholderWarnShock: Array<tool.FxTileCache.FxTile>;
    public var _coupDeFoutre: Array<tool.FxTileCache.FxTile>;
    public var _dustLensFG: Array<tool.FxTileCache.FxTile>;
    public var _dust_effect: Array<tool.FxTileCache.FxTile>;
    public var _empty: Array<tool.FxTileCache.FxTile>;
    public var _ennemyGrenadeBolt: Array<tool.FxTileCache.FxTile>;
    public var _ennemyGrenadeBoltBoss: Array<tool.FxTileCache.FxTile>;
    public var _foliageCTParallaxA: Array<tool.FxTileCache.FxTile>;
    public var _foliageCTParallaxB: Array<tool.FxTileCache.FxTile>;
    public var _foliageParallaxA: Array<tool.FxTileCache.FxTile>;
    public var _foliageParallaxB: Array<tool.FxTileCache.FxTile>;
    public var _forbidden: Array<tool.FxTileCache.FxTile>;
    public var _fxArrow: Array<tool.FxTileCache.FxTile>;
    public var _fxBeam: Array<tool.FxTileCache.FxTile>;
    public var _fxBlackDirt: Array<tool.FxTileCache.FxTile>;
    public var _fxBlurrySmoke: Array<tool.FxTileCache.FxTile>;
    public var _fxBubble: Array<tool.FxTileCache.FxTile>;
    public var _fxSurfaceBubble: Array<tool.FxTileCache.FxTile>;
    public var _fxCircleWhite: Array<tool.FxTileCache.FxTile>;
    public var _fxCircle: Array<tool.FxTileCache.FxTile>;
    public var _fxDirt: Array<tool.FxTileCache.FxTile>;
    public var _fxDisk: Array<tool.FxTileCache.FxTile>;
    public var _fxDoor: Array<tool.FxTileCache.FxTile>;
    public var _fxDotLarge: Array<tool.FxTileCache.FxTile>;
    public var _fxDotLarge0: Array<tool.FxTileCache.FxTile>;
    public var _fxDotWhite: Array<tool.FxTileCache.FxTile>;
    public var _fxDotYellow: Array<tool.FxTileCache.FxTile>;
    public var _fxDrip: Array<tool.FxTileCache.FxTile>;
    public var _fxEliteGradient: Array<tool.FxTileCache.FxTile>;
    public var _fxFace: Array<tool.FxTileCache.FxTile>;
    public var _fxFireBall: Array<tool.FxTileCache.FxTile>;
    public var _fxFireDot: Array<tool.FxTileCache.FxTile>;
    public var _fxFireBallBase: Array<tool.FxTileCache.FxTile>;
    public var _fxFireBallCore: Array<tool.FxTileCache.FxTile>;
    public var _fxFireCore: Array<tool.FxTileCache.FxTile>;
    public var _fxFireHalo: Array<tool.FxTileCache.FxTile>;
    public var _fxFireLarge: Array<tool.FxTileCache.FxTile>;
    public var _fxFireRise: Array<tool.FxTileCache.FxTile>;
    public var _fxFireRiseTurquoise: Array<tool.FxTileCache.FxTile>;
    public var _fxFlatWave: Array<tool.FxTileCache.FxTile>;
    public var _fxFlesh: Array<tool.FxTileCache.FxTile>;
    public var _fxFragment: Array<tool.FxTileCache.FxTile>;
    public var _fxGib: Array<tool.FxTileCache.FxTile>;
    public var _fxGibWood: Array<tool.FxTileCache.FxTile>;
    public var _fxGlowWhite: Array<tool.FxTileCache.FxTile>;
    public var _fxHalo: Array<tool.FxTileCache.FxTile>;
    public var _fxLargeHalo: Array<tool.FxTileCache.FxTile>;
    public var _fxHollowFace: Array<tool.FxTileCache.FxTile>;
    public var _fxLargeSmoke: Array<tool.FxTileCache.FxTile>;
    public var _fxLethalFall: Array<tool.FxTileCache.FxTile>;
    public var _fxLightning: Array<tool.FxTileCache.FxTile>;
    public var _fxLightningA: Array<tool.FxTileCache.FxTile>;
    public var _fxLightningB: Array<tool.FxTileCache.FxTile>;
    public var _fxLightningBall: Array<tool.FxTileCache.FxTile>;
    public var _fxLinePhong: Array<tool.FxTileCache.FxTile>;
    public var _fxLineRed: Array<tool.FxTileCache.FxTile>;
    public var _fxLineWhite: Array<tool.FxTileCache.FxTile>;
    public var _fxLineWhiteConst: Array<tool.FxTileCache.FxTile>;
    public var _fxLongLine: Array<tool.FxTileCache.FxTile>;
    public var _fxNova: Array<tool.FxTileCache.FxTile>;
    public var _fxParallaxDust: Array<tool.FxTileCache.FxTile>;
    public var _fxParryLine: Array<tool.FxTileCache.FxTile>;
    public var _fxPixelWhite: Array<tool.FxTileCache.FxTile>;
    public var _fxSideRing: Array<tool.FxTileCache.FxTile>;
    public var _fxSlimeGround: Array<tool.FxTileCache.FxTile>;
    public var _fxSlimeLine: Array<tool.FxTileCache.FxTile>;
    public var _fxSmallStar: Array<tool.FxTileCache.FxTile>;
    public var _fxSmokeWhite: Array<tool.FxTileCache.FxTile>;
    public var _fxSquareWhite: Array<tool.FxTileCache.FxTile>;
    public var _fxStar: Array<tool.FxTileCache.FxTile>;
    public var _fxStrongGlow: Array<tool.FxTileCache.FxTile>;
    public var _fxWarning: Array<tool.FxTileCache.FxTile>;
    public var _fxWarningB: Array<tool.FxTileCache.FxTile>;
    public var _fxWaterHalo: Array<tool.FxTileCache.FxTile>;
    public var _fxWhiteSquare: Array<tool.FxTileCache.FxTile>;
    public var _goldSpark: Array<tool.FxTileCache.FxTile>;
    public var _goldNugget: Array<tool.FxTileCache.FxTile>;
    public var _portalEnterRing: Array<tool.FxTileCache.FxTile>;
    public var _root: Array<tool.FxTileCache.FxTile>;
    public var _shieldBubble: Array<tool.FxTileCache.FxTile>;
    public var _spinnerFx: Array<tool.FxTileCache.FxTile>;
    public var _spinnerFxBlue: Array<tool.FxTileCache.FxTile>;
    public var _teleportLightBeam: Array<tool.FxTileCache.FxTile>;
    public var _teleportLightBeamB: Array<tool.FxTileCache.FxTile>;
    public var _fxNucleusSkin: Array<tool.FxTileCache.FxTile>;
    public var _fxSpikedCircle: Array<tool.FxTileCache.FxTile>;
    public var _fxFireRiseBlue: Array<tool.FxTileCache.FxTile>;
    public var _fxBrutality: Array<tool.FxTileCache.FxTile>;
    public var _fxFinesse: Array<tool.FxTileCache.FxTile>;
    public var _fxSurvival: Array<tool.FxTileCache.FxTile>;
    public var _fxDebugDisc: Array<tool.FxTileCache.FxTile>;
    public var _fxDebugSquare: Array<tool.FxTileCache.FxTile>;
    public var _fxDotRed: Array<tool.FxTileCache.FxTile>;
    public var _ATRockBig: Array<tool.FxTileCache.FxTile>;
    public var _stalactiteSmall: Array<tool.FxTileCache.FxTile>;
    public var _ATRockSmall: Array<tool.FxTileCache.FxTile>;
    public var _fxBigRock: Array<tool.FxTileCache.FxTile>;
    public var _fxBigGoldenRock: Array<tool.FxTileCache.FxTile>;
    public var _fxIceRock: Array<tool.FxTileCache.FxTile>;
    public var _fxSimpleLine: Array<tool.FxTileCache.FxTile>;
    public var _fxLongChargeLine: Array<tool.FxTileCache.FxTile>;
    public var _fxLongFadedLine: Array<tool.FxTileCache.FxTile>;
    public var _fxTornado: Array<tool.FxTileCache.FxTile>;
    public var _fxTornadoSharp: Array<tool.FxTileCache.FxTile>;
    public var _rockPart: Array<tool.FxTileCache.FxTile>;
    public var _fxShieldBubble: Array<tool.FxTileCache.FxTile>;
    public var _snowParallaxA: Array<tool.FxTileCache.FxTile>;
    public var _snowParallaxB: Array<tool.FxTileCache.FxTile>;
    public var _snowParallaxC: Array<tool.FxTileCache.FxTile>;
    public var _roofGodLight: Array<tool.FxTileCache.FxTile>;
    public var _fxWhiteRay: Array<tool.FxTileCache.FxTile>;
    public var _fxWhiteRayHD: Array<tool.FxTileCache.FxTile>;
    public var _fxRune: Array<tool.FxTileCache.FxTile>;
    public var _feather: Array<tool.FxTileCache.FxTile>;
    public var _featherbrown: Array<tool.FxTileCache.FxTile>;
    public var _featherHarpy: Array<tool.FxTileCache.FxTile>;
    public var _whiteLineGrad: Array<tool.FxTileCache.FxTile>;
    public var _fxSpin: Array<tool.FxTileCache.FxTile>;
    public var _fxChain: Array<tool.FxTileCache.FxTile>;
    public var _fxChainLoop: Array<tool.FxTileCache.FxTile>;
    public var _fxSkull: Array<tool.FxTileCache.FxTile>;
    public var _fxCross: Array<tool.FxTileCache.FxTile>;
    public var _fxGiantFist: Array<tool.FxTileCache.FxTile>;
    public var _Swamp_Pollen: Array<tool.FxTileCache.FxTile>;
    public var _SimpleArrow: Array<tool.FxTileCache.FxTile>;
    public var _wallCuveBigBroken_flash: Array<tool.FxTileCache.FxTile>;
    public var _wallCuveSmallBroken_flash: Array<tool.FxTileCache.FxTile>;
    public var _roofCuveBigBroken_flash: Array<tool.FxTileCache.FxTile>;
    public var _fxLineWhiteSharp: Array<tool.FxTileCache.FxTile>;
    public var _fxThrownItem: Array<tool.FxTileCache.FxTile>;
    public var _fxLineMultiWhiteSharp: Array<tool.FxTileCache.FxTile>;
    public var _spiked_thorn: Array<tool.FxTileCache.FxTile>;
    public var _fx_root_large1: Array<tool.FxTileCache.FxTile>;
    public var _fx_root_large2: Array<tool.FxTileCache.FxTile>;
    public var _brume: Array<tool.FxTileCache.FxTile>;
    public var _smogFireLighthouse: Array<tool.FxTileCache.FxTile>;
    public var _root_spike: Array<tool.FxTileCache.FxTile>;
    public var _butterfly: Array<tool.FxTileCache.FxTile>;
    public var _waterDrop: Array<tool.FxTileCache.FxTile>;
    public var _smallSoul: Array<tool.FxTileCache.FxTile>;
    public var _tumulusLeaf0: Array<tool.FxTileCache.FxTile>;
    public var _tumulusLeaf1: Array<tool.FxTileCache.FxTile>;
    public var _tumulusLeaf2: Array<tool.FxTileCache.FxTile>;
    public var _starfuryParticles: Array<tool.FxTileCache.FxTile>;
    public var _fxGenericItem: Array<tool.FxTileCache.FxTile>;
    public var _fxStarfuryStarimpact: Array<tool.FxTileCache.FxTile>;
    public var _particlesSparks0: Array<tool.FxTileCache.FxTile>;
    public var _particlesSparks1: Array<tool.FxTileCache.FxTile>;
    public var _particlesSparks2: Array<tool.FxTileCache.FxTile>;
    public var _particlesSparks3: Array<tool.FxTileCache.FxTile>;
    public var _particlesSparks4: Array<tool.FxTileCache.FxTile>;
    public var _particlesSparks5: Array<tool.FxTileCache.FxTile>;
    public var _particlesSparks6: Array<tool.FxTileCache.FxTile>;
    public var _biblePage: Array<tool.FxTileCache.FxTile>;
    public var _fxBuerFire: Array<tool.FxTileCache.FxTile>;

    public function new(lib: SpriteLib) {
        var var2: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("ATSand") || (lib.groups.get("ATSand") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "ATSand";
        }
        var framesLength: Int = (lib.groups.get("ATSand") : LibGroup).frames.length;
        for (j in 0...framesLength) {
            var2.push(new tool.FxTileCache.FxTile(0, lib.getTile("ATSand", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._ATSand = var2;
        var var362: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("Impact") || (lib.groups.get("Impact") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "Impact";
        }
        var framesLength2: Int = (lib.groups.get("Impact") : LibGroup).frames.length;
        for (j in 0...framesLength2) {
            var362.push(new tool.FxTileCache.FxTile(1, lib.getTile("Impact", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._Impact = var362;
        var var394: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("ashParallaxA") || (lib.groups.get("ashParallaxA") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "ashParallaxA";
        }
        var framesLength3: Int = (lib.groups.get("ashParallaxA") : LibGroup).frames.length;
        for (j in 0...framesLength3) {
            var394.push(new tool.FxTileCache.FxTile(2, lib.getTile("ashParallaxA", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._ashParallaxA = var394;
        var var426: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("ashParallaxB") || (lib.groups.get("ashParallaxB") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "ashParallaxB";
        }
        var framesLength4: Int = (lib.groups.get("ashParallaxB") : LibGroup).frames.length;
        for (j in 0...framesLength4) {
            var426.push(new tool.FxTileCache.FxTile(3, lib.getTile("ashParallaxB", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._ashParallaxB = var426;
        var var458: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("laserBeam") || (lib.groups.get("laserBeam") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "laserBeam";
        }
        var framesLength5: Int = (lib.groups.get("laserBeam") : LibGroup).frames.length;
        for (j in 0...framesLength5) {
            var458.push(new tool.FxTileCache.FxTile(4, lib.getTile("laserBeam", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._laserBeam = var458;
        var var490: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("ashParallaxC") || (lib.groups.get("ashParallaxC") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "ashParallaxC";
        }
        var framesLength6: Int = (lib.groups.get("ashParallaxC") : LibGroup).frames.length;
        for (j in 0...framesLength6) {
            var490.push(new tool.FxTileCache.FxTile(5, lib.getTile("ashParallaxC", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._ashParallaxC = var490;
        var var522: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("castleKnightSpinFx") || (lib.groups.get("castleKnightSpinFx") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "castleKnightSpinFx";
        }
        var framesLength7: Int = (lib.groups.get("castleKnightSpinFx") : LibGroup).frames.length;
        for (j in 0...framesLength7) {
            var522.push(new tool.FxTileCache.FxTile(6, lib.getTile("castleKnightSpinFx", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._castleKnightSpinFx = var522;
        var var554: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("beholderWarnShock") || (lib.groups.get("beholderWarnShock") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "beholderWarnShock";
        }
        var framesLength8: Int = (lib.groups.get("beholderWarnShock") : LibGroup).frames.length;
        for (j in 0...framesLength8) {
            var554.push(new tool.FxTileCache.FxTile(7, lib.getTile("beholderWarnShock", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._beholderWarnShock = var554;
        var var586: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("coupDeFoutre") || (lib.groups.get("coupDeFoutre") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "coupDeFoutre";
        }
        var framesLength9: Int = (lib.groups.get("coupDeFoutre") : LibGroup).frames.length;
        for (j in 0...framesLength9) {
            var586.push(new tool.FxTileCache.FxTile(8, lib.getTile("coupDeFoutre", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._coupDeFoutre = var586;
        var var618: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("dustLensFG") || (lib.groups.get("dustLensFG") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "dustLensFG";
        }
        var framesLength10: Int = (lib.groups.get("dustLensFG") : LibGroup).frames.length;
        for (j in 0...framesLength10) {
            var618.push(new tool.FxTileCache.FxTile(9, lib.getTile("dustLensFG", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._dustLensFG = var618;
        var var650: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("dust_effect") || (lib.groups.get("dust_effect") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "dust_effect";
        }
        var framesLength11: Int = (lib.groups.get("dust_effect") : LibGroup).frames.length;
        for (j in 0...framesLength11) {
            var650.push(new tool.FxTileCache.FxTile(10, lib.getTile("dust_effect", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._dust_effect = var650;
        var var682: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("empty") || (lib.groups.get("empty") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "empty";
        }
        var framesLength12: Int = (lib.groups.get("empty") : LibGroup).frames.length;
        for (j in 0...framesLength12) {
            var682.push(new tool.FxTileCache.FxTile(11, lib.getTile("empty", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._empty = var682;
        var var714: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("ennemyGrenadeBolt") || (lib.groups.get("ennemyGrenadeBolt") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "ennemyGrenadeBolt";
        }
        var framesLength13: Int = (lib.groups.get("ennemyGrenadeBolt") : LibGroup).frames.length;
        for (j in 0...framesLength13) {
            var714.push(new tool.FxTileCache.FxTile(12, lib.getTile("ennemyGrenadeBolt", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._ennemyGrenadeBolt = var714;
        var var746: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("ennemyGrenadeBoltBoss") || (lib.groups.get("ennemyGrenadeBoltBoss") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "ennemyGrenadeBoltBoss";
        }
        var framesLength14: Int = (lib.groups.get("ennemyGrenadeBoltBoss") : LibGroup).frames.length;
        for (j in 0...framesLength14) {
            var746.push(new tool.FxTileCache.FxTile(13, lib.getTile("ennemyGrenadeBoltBoss", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._ennemyGrenadeBoltBoss = var746;
        var var778: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("foliageCTParallaxA") || (lib.groups.get("foliageCTParallaxA") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "foliageCTParallaxA";
        }
        var framesLength15: Int = (lib.groups.get("foliageCTParallaxA") : LibGroup).frames.length;
        for (j in 0...framesLength15) {
            var778.push(new tool.FxTileCache.FxTile(14, lib.getTile("foliageCTParallaxA", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._foliageCTParallaxA = var778;
        var var810: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("foliageCTParallaxB") || (lib.groups.get("foliageCTParallaxB") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "foliageCTParallaxB";
        }
        var framesLength16: Int = (lib.groups.get("foliageCTParallaxB") : LibGroup).frames.length;
        for (j in 0...framesLength16) {
            var810.push(new tool.FxTileCache.FxTile(15, lib.getTile("foliageCTParallaxB", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._foliageCTParallaxB = var810;
        var var842: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("foliageParallaxA") || (lib.groups.get("foliageParallaxA") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "foliageParallaxA";
        }
        var framesLength17: Int = (lib.groups.get("foliageParallaxA") : LibGroup).frames.length;
        for (j in 0...framesLength17) {
            var842.push(new tool.FxTileCache.FxTile(16, lib.getTile("foliageParallaxA", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._foliageParallaxA = var842;
        var var874: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("foliageParallaxB") || (lib.groups.get("foliageParallaxB") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "foliageParallaxB";
        }
        var framesLength18: Int = (lib.groups.get("foliageParallaxB") : LibGroup).frames.length;
        for (j in 0...framesLength18) {
            var874.push(new tool.FxTileCache.FxTile(17, lib.getTile("foliageParallaxB", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._foliageParallaxB = var874;
        var var906: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("forbidden") || (lib.groups.get("forbidden") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "forbidden";
        }
        var framesLength19: Int = (lib.groups.get("forbidden") : LibGroup).frames.length;
        for (j in 0...framesLength19) {
            var906.push(new tool.FxTileCache.FxTile(18, lib.getTile("forbidden", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._forbidden = var906;
        var var938: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxArrow") || (lib.groups.get("fxArrow") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxArrow";
        }
        var framesLength20: Int = (lib.groups.get("fxArrow") : LibGroup).frames.length;
        for (j in 0...framesLength20) {
            var938.push(new tool.FxTileCache.FxTile(19, lib.getTile("fxArrow", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._fxArrow = var938;
        var var970: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxBeam") || (lib.groups.get("fxBeam") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxBeam";
        }
        var framesLength21: Int = (lib.groups.get("fxBeam") : LibGroup).frames.length;
        for (j in 0...framesLength21) {
            var970.push(new tool.FxTileCache.FxTile(20, lib.getTile("fxBeam", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._fxBeam = var970;
        var var1002: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxBlackDirt") || (lib.groups.get("fxBlackDirt") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxBlackDirt";
        }
        var framesLength22: Int = (lib.groups.get("fxBlackDirt") : LibGroup).frames.length;
        for (j in 0...framesLength22) {
            var1002.push(new tool.FxTileCache.FxTile(21, lib.getTile("fxBlackDirt", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._fxBlackDirt = var1002;
        var var1034: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxBlurrySmoke") || (lib.groups.get("fxBlurrySmoke") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxBlurrySmoke";
        }
        var framesLength23: Int = (lib.groups.get("fxBlurrySmoke") : LibGroup).frames.length;
        for (j in 0...framesLength23) {
            var1034.push(new tool.FxTileCache.FxTile(22, lib.getTile("fxBlurrySmoke", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._fxBlurrySmoke = var1034;
        var var1066: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxBubble") || (lib.groups.get("fxBubble") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxBubble";
        }
        var framesLength24: Int = (lib.groups.get("fxBubble") : LibGroup).frames.length;
        for (j in 0...framesLength24) {
            var1066.push(new tool.FxTileCache.FxTile(23, lib.getTile("fxBubble", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._fxBubble = var1066;
        var var1098: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxSurfaceBubble") || (lib.groups.get("fxSurfaceBubble") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxSurfaceBubble";
        }
        var framesLength25: Int = (lib.groups.get("fxSurfaceBubble") : LibGroup).frames.length;
        for (j in 0...framesLength25) {
            var1098.push(new tool.FxTileCache.FxTile(24, lib.getTile("fxSurfaceBubble", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._fxSurfaceBubble = var1098;
        var var1130: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxCircleWhite") || (lib.groups.get("fxCircleWhite") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxCircleWhite";
        }
        var framesLength26: Int = (lib.groups.get("fxCircleWhite") : LibGroup).frames.length;
        for (j in 0...framesLength26) {
            var1130.push(new tool.FxTileCache.FxTile(25, lib.getTile("fxCircleWhite", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._fxCircleWhite = var1130;
        var var1162: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxCircle") || (lib.groups.get("fxCircle") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxCircle";
        }
        var framesLength27: Int = (lib.groups.get("fxCircle") : LibGroup).frames.length;
        for (j in 0...framesLength27) {
            var1162.push(new tool.FxTileCache.FxTile(26, lib.getTile("fxCircle", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._fxCircle = var1162;
        var var1194: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxDirt") || (lib.groups.get("fxDirt") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxDirt";
        }
        var framesLength28: Int = (lib.groups.get("fxDirt") : LibGroup).frames.length;
        for (j in 0...framesLength28) {
            var1194.push(new tool.FxTileCache.FxTile(27, lib.getTile("fxDirt", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._fxDirt = var1194;
        var var1226: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxDisk") || (lib.groups.get("fxDisk") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxDisk";
        }
        var framesLength29: Int = (lib.groups.get("fxDisk") : LibGroup).frames.length;
        for (j in 0...framesLength29) {
            var1226.push(new tool.FxTileCache.FxTile(28, lib.getTile("fxDisk", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._fxDisk = var1226;
        var var1258: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxDoor") || (lib.groups.get("fxDoor") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxDoor";
        }
        var framesLength30: Int = (lib.groups.get("fxDoor") : LibGroup).frames.length;
        for (j in 0...framesLength30) {
            var1258.push(new tool.FxTileCache.FxTile(29, lib.getTile("fxDoor", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._fxDoor = var1258;
        var var1290: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxDotLarge") || (lib.groups.get("fxDotLarge") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxDotLarge";
        }
        var framesLength31: Int = (lib.groups.get("fxDotLarge") : LibGroup).frames.length;
        for (j in 0...framesLength31) {
            var1290.push(new tool.FxTileCache.FxTile(30, lib.getTile("fxDotLarge", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._fxDotLarge = var1290;
        var var1322: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxDotLarge0") || (lib.groups.get("fxDotLarge0") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxDotLarge0";
        }
        var framesLength32: Int = (lib.groups.get("fxDotLarge0") : LibGroup).frames.length;
        for (j in 0...framesLength32) {
            var1322.push(new tool.FxTileCache.FxTile(31, lib.getTile("fxDotLarge0", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._fxDotLarge0 = var1322;
        var var1354: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxDotWhite") || (lib.groups.get("fxDotWhite") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxDotWhite";
        }
        var framesLength33: Int = (lib.groups.get("fxDotWhite") : LibGroup).frames.length;
        for (j in 0...framesLength33) {
            var1354.push(new tool.FxTileCache.FxTile(32, lib.getTile("fxDotWhite", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._fxDotWhite = var1354;
        var var1386: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxDotYellow") || (lib.groups.get("fxDotYellow") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxDotYellow";
        }
        var framesLength34: Int = (lib.groups.get("fxDotYellow") : LibGroup).frames.length;
        for (j in 0...framesLength34) {
            var1386.push(new tool.FxTileCache.FxTile(33, lib.getTile("fxDotYellow", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._fxDotYellow = var1386;
        var var1418: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxDrip") || (lib.groups.get("fxDrip") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxDrip";
        }
        var framesLength35: Int = (lib.groups.get("fxDrip") : LibGroup).frames.length;
        for (j in 0...framesLength35) {
            var1418.push(new tool.FxTileCache.FxTile(34, lib.getTile("fxDrip", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._fxDrip = var1418;
        var var1450: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxEliteGradient") || (lib.groups.get("fxEliteGradient") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxEliteGradient";
        }
        var framesLength36: Int = (lib.groups.get("fxEliteGradient") : LibGroup).frames.length;
        for (j in 0...framesLength36) {
            var1450.push(new tool.FxTileCache.FxTile(35, lib.getTile("fxEliteGradient", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._fxEliteGradient = var1450;
        var var1482: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxFace") || (lib.groups.get("fxFace") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxFace";
        }
        var framesLength37: Int = (lib.groups.get("fxFace") : LibGroup).frames.length;
        for (j in 0...framesLength37) {
            var1482.push(new tool.FxTileCache.FxTile(36, lib.getTile("fxFace", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._fxFace = var1482;
        var var1514: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxFireBall") || (lib.groups.get("fxFireBall") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxFireBall";
        }
        var framesLength38: Int = (lib.groups.get("fxFireBall") : LibGroup).frames.length;
        for (j in 0...framesLength38) {
            var1514.push(new tool.FxTileCache.FxTile(37, lib.getTile("fxFireBall", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._fxFireBall = var1514;
        var var1546: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxFireDot") || (lib.groups.get("fxFireDot") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxFireDot";
        }
        var framesLength39: Int = (lib.groups.get("fxFireDot") : LibGroup).frames.length;
        for (j in 0...framesLength39) {
            var1546.push(new tool.FxTileCache.FxTile(38, lib.getTile("fxFireDot", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._fxFireDot = var1546;
        var var1578: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxFireBallBase") || (lib.groups.get("fxFireBallBase") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxFireBallBase";
        }
        var framesLength40: Int = (lib.groups.get("fxFireBallBase") : LibGroup).frames.length;
        for (j in 0...framesLength40) {
            var1578.push(new tool.FxTileCache.FxTile(39, lib.getTile("fxFireBallBase", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._fxFireBallBase = var1578;
        var var1610: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxFireBallCore") || (lib.groups.get("fxFireBallCore") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxFireBallCore";
        }
        var framesLength41: Int = (lib.groups.get("fxFireBallCore") : LibGroup).frames.length;
        for (j in 0...framesLength41) {
            var1610.push(new tool.FxTileCache.FxTile(40, lib.getTile("fxFireBallCore", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._fxFireBallCore = var1610;
        var var1642: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxFireCore") || (lib.groups.get("fxFireCore") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxFireCore";
        }
        var framesLength42: Int = (lib.groups.get("fxFireCore") : LibGroup).frames.length;
        for (j in 0...framesLength42) {
            var1642.push(new tool.FxTileCache.FxTile(41, lib.getTile("fxFireCore", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._fxFireCore = var1642;
        var var1674: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxFireHalo") || (lib.groups.get("fxFireHalo") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxFireHalo";
        }
        var framesLength43: Int = (lib.groups.get("fxFireHalo") : LibGroup).frames.length;
        for (j in 0...framesLength43) {
            var1674.push(new tool.FxTileCache.FxTile(42, lib.getTile("fxFireHalo", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._fxFireHalo = var1674;
        var var1706: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxFireLarge") || (lib.groups.get("fxFireLarge") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxFireLarge";
        }
        var framesLength44: Int = (lib.groups.get("fxFireLarge") : LibGroup).frames.length;
        for (j in 0...framesLength44) {
            var1706.push(new tool.FxTileCache.FxTile(43, lib.getTile("fxFireLarge", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._fxFireLarge = var1706;
        var var1738: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxFireRise") || (lib.groups.get("fxFireRise") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxFireRise";
        }
        var framesLength45: Int = (lib.groups.get("fxFireRise") : LibGroup).frames.length;
        for (j in 0...framesLength45) {
            var1738.push(new tool.FxTileCache.FxTile(44, lib.getTile("fxFireRise", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._fxFireRise = var1738;
        var var1770: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxFireRiseTurquoise") || (lib.groups.get("fxFireRiseTurquoise") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxFireRiseTurquoise";
        }
        var framesLength46: Int = (lib.groups.get("fxFireRiseTurquoise") : LibGroup).frames.length;
        for (j in 0...framesLength46) {
            var1770.push(new tool.FxTileCache.FxTile(45, lib.getTile("fxFireRiseTurquoise", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._fxFireRiseTurquoise = var1770;
        var var1802: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxFlatWave") || (lib.groups.get("fxFlatWave") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxFlatWave";
        }
        var framesLength47: Int = (lib.groups.get("fxFlatWave") : LibGroup).frames.length;
        for (j in 0...framesLength47) {
            var1802.push(new tool.FxTileCache.FxTile(46, lib.getTile("fxFlatWave", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._fxFlatWave = var1802;
        var var1834: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxFlesh") || (lib.groups.get("fxFlesh") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxFlesh";
        }
        var framesLength48: Int = (lib.groups.get("fxFlesh") : LibGroup).frames.length;
        for (j in 0...framesLength48) {
            var1834.push(new tool.FxTileCache.FxTile(47, lib.getTile("fxFlesh", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._fxFlesh = var1834;
        var var1866: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxFragment") || (lib.groups.get("fxFragment") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxFragment";
        }
        var framesLength49: Int = (lib.groups.get("fxFragment") : LibGroup).frames.length;
        for (j in 0...framesLength49) {
            var1866.push(new tool.FxTileCache.FxTile(48, lib.getTile("fxFragment", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._fxFragment = var1866;
        var var1898: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxGib") || (lib.groups.get("fxGib") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxGib";
        }
        var framesLength50: Int = (lib.groups.get("fxGib") : LibGroup).frames.length;
        for (j in 0...framesLength50) {
            var1898.push(new tool.FxTileCache.FxTile(49, lib.getTile("fxGib", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._fxGib = var1898;
        var var1930: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxGibWood") || (lib.groups.get("fxGibWood") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxGibWood";
        }
        var framesLength51: Int = (lib.groups.get("fxGibWood") : LibGroup).frames.length;
        for (j in 0...framesLength51) {
            var1930.push(new tool.FxTileCache.FxTile(50, lib.getTile("fxGibWood", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._fxGibWood = var1930;
        var var1962: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxGlowWhite") || (lib.groups.get("fxGlowWhite") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxGlowWhite";
        }
        var framesLength52: Int = (lib.groups.get("fxGlowWhite") : LibGroup).frames.length;
        for (j in 0...framesLength52) {
            var1962.push(new tool.FxTileCache.FxTile(51, lib.getTile("fxGlowWhite", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._fxGlowWhite = var1962;
        var var1994: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxHalo") || (lib.groups.get("fxHalo") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxHalo";
        }
        var framesLength53: Int = (lib.groups.get("fxHalo") : LibGroup).frames.length;
        for (j in 0...framesLength53) {
            var1994.push(new tool.FxTileCache.FxTile(52, lib.getTile("fxHalo", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._fxHalo = var1994;
        var var2026: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxLargeHalo") || (lib.groups.get("fxLargeHalo") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxLargeHalo";
        }
        var framesLength54: Int = (lib.groups.get("fxLargeHalo") : LibGroup).frames.length;
        for (j in 0...framesLength54) {
            var2026.push(new tool.FxTileCache.FxTile(53, lib.getTile("fxLargeHalo", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._fxLargeHalo = var2026;
        var var2058: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxHollowFace") || (lib.groups.get("fxHollowFace") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxHollowFace";
        }
        var framesLength55: Int = (lib.groups.get("fxHollowFace") : LibGroup).frames.length;
        for (j in 0...framesLength55) {
            var2058.push(new tool.FxTileCache.FxTile(54, lib.getTile("fxHollowFace", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._fxHollowFace = var2058;
        var var2090: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxLargeSmoke") || (lib.groups.get("fxLargeSmoke") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxLargeSmoke";
        }
        var framesLength56: Int = (lib.groups.get("fxLargeSmoke") : LibGroup).frames.length;
        for (j in 0...framesLength56) {
            var2090.push(new tool.FxTileCache.FxTile(55, lib.getTile("fxLargeSmoke", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._fxLargeSmoke = var2090;
        var var2122: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxLethalFall") || (lib.groups.get("fxLethalFall") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxLethalFall";
        }
        var framesLength57: Int = (lib.groups.get("fxLethalFall") : LibGroup).frames.length;
        for (j in 0...framesLength57) {
            var2122.push(new tool.FxTileCache.FxTile(56, lib.getTile("fxLethalFall", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._fxLethalFall = var2122;
        var var2154: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxLightning") || (lib.groups.get("fxLightning") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxLightning";
        }
        var framesLength58: Int = (lib.groups.get("fxLightning") : LibGroup).frames.length;
        for (j in 0...framesLength58) {
            var2154.push(new tool.FxTileCache.FxTile(57, lib.getTile("fxLightning", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._fxLightning = var2154;
        var var2186: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxLightningA") || (lib.groups.get("fxLightningA") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxLightningA";
        }
        var framesLength59: Int = (lib.groups.get("fxLightningA") : LibGroup).frames.length;
        for (j in 0...framesLength59) {
            var2186.push(new tool.FxTileCache.FxTile(58, lib.getTile("fxLightningA", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._fxLightningA = var2186;
        var var2218: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxLightningB") || (lib.groups.get("fxLightningB") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxLightningB";
        }
        var framesLength60: Int = (lib.groups.get("fxLightningB") : LibGroup).frames.length;
        for (j in 0...framesLength60) {
            var2218.push(new tool.FxTileCache.FxTile(59, lib.getTile("fxLightningB", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._fxLightningB = var2218;
        var var2250: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxLightningBall") || (lib.groups.get("fxLightningBall") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxLightningBall";
        }
        var framesLength61: Int = (lib.groups.get("fxLightningBall") : LibGroup).frames.length;
        for (j in 0...framesLength61) {
            var2250.push(new tool.FxTileCache.FxTile(60, lib.getTile("fxLightningBall", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._fxLightningBall = var2250;
        var var2282: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxLinePhong") || (lib.groups.get("fxLinePhong") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxLinePhong";
        }
        var framesLength62: Int = (lib.groups.get("fxLinePhong") : LibGroup).frames.length;
        for (j in 0...framesLength62) {
            var2282.push(new tool.FxTileCache.FxTile(61, lib.getTile("fxLinePhong", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._fxLinePhong = var2282;
        var var2314: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxLineRed") || (lib.groups.get("fxLineRed") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxLineRed";
        }
        var framesLength63: Int = (lib.groups.get("fxLineRed") : LibGroup).frames.length;
        for (j in 0...framesLength63) {
            var2314.push(new tool.FxTileCache.FxTile(62, lib.getTile("fxLineRed", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._fxLineRed = var2314;
        var var2346: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxLineWhite") || (lib.groups.get("fxLineWhite") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxLineWhite";
        }
        var framesLength64: Int = (lib.groups.get("fxLineWhite") : LibGroup).frames.length;
        for (j in 0...framesLength64) {
            var2346.push(new tool.FxTileCache.FxTile(63, lib.getTile("fxLineWhite", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._fxLineWhite = var2346;
        var var2378: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxLineWhiteConst") || (lib.groups.get("fxLineWhiteConst") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxLineWhiteConst";
        }
        var framesLength65: Int = (lib.groups.get("fxLineWhiteConst") : LibGroup).frames.length;
        for (j in 0...framesLength65) {
            var2378.push(new tool.FxTileCache.FxTile(64, lib.getTile("fxLineWhiteConst", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._fxLineWhiteConst = var2378;
        var var2410: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxLongLine") || (lib.groups.get("fxLongLine") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxLongLine";
        }
        var framesLength66: Int = (lib.groups.get("fxLongLine") : LibGroup).frames.length;
        for (j in 0...framesLength66) {
            var2410.push(new tool.FxTileCache.FxTile(65, lib.getTile("fxLongLine", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._fxLongLine = var2410;
        var var2442: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxNova") || (lib.groups.get("fxNova") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxNova";
        }
        var framesLength67: Int = (lib.groups.get("fxNova") : LibGroup).frames.length;
        for (j in 0...framesLength67) {
            var2442.push(new tool.FxTileCache.FxTile(66, lib.getTile("fxNova", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._fxNova = var2442;
        var var2474: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxParallaxDust") || (lib.groups.get("fxParallaxDust") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxParallaxDust";
        }
        var framesLength68: Int = (lib.groups.get("fxParallaxDust") : LibGroup).frames.length;
        for (j in 0...framesLength68) {
            var2474.push(new tool.FxTileCache.FxTile(67, lib.getTile("fxParallaxDust", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._fxParallaxDust = var2474;
        var var2506: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxParryLine") || (lib.groups.get("fxParryLine") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxParryLine";
        }
        var framesLength69: Int = (lib.groups.get("fxParryLine") : LibGroup).frames.length;
        for (j in 0...framesLength69) {
            var2506.push(new tool.FxTileCache.FxTile(68, lib.getTile("fxParryLine", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._fxParryLine = var2506;
        var var2538: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxPixelWhite") || (lib.groups.get("fxPixelWhite") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxPixelWhite";
        }
        var framesLength70: Int = (lib.groups.get("fxPixelWhite") : LibGroup).frames.length;
        for (j in 0...framesLength70) {
            var2538.push(new tool.FxTileCache.FxTile(69, lib.getTile("fxPixelWhite", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._fxPixelWhite = var2538;
        var var2570: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxSideRing") || (lib.groups.get("fxSideRing") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxSideRing";
        }
        var framesLength71: Int = (lib.groups.get("fxSideRing") : LibGroup).frames.length;
        for (j in 0...framesLength71) {
            var2570.push(new tool.FxTileCache.FxTile(70, lib.getTile("fxSideRing", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._fxSideRing = var2570;
        var var2602: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxSlimeGround") || (lib.groups.get("fxSlimeGround") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxSlimeGround";
        }
        var framesLength72: Int = (lib.groups.get("fxSlimeGround") : LibGroup).frames.length;
        for (j in 0...framesLength72) {
            var2602.push(new tool.FxTileCache.FxTile(71, lib.getTile("fxSlimeGround", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._fxSlimeGround = var2602;
        var var2634: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxSlimeLine") || (lib.groups.get("fxSlimeLine") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxSlimeLine";
        }
        var framesLength73: Int = (lib.groups.get("fxSlimeLine") : LibGroup).frames.length;
        for (j in 0...framesLength73) {
            var2634.push(new tool.FxTileCache.FxTile(72, lib.getTile("fxSlimeLine", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._fxSlimeLine = var2634;
        var var2666: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxSmallStar") || (lib.groups.get("fxSmallStar") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxSmallStar";
        }
        var framesLength74: Int = (lib.groups.get("fxSmallStar") : LibGroup).frames.length;
        for (j in 0...framesLength74) {
            var2666.push(new tool.FxTileCache.FxTile(73, lib.getTile("fxSmallStar", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._fxSmallStar = var2666;
        var var2698: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxSmokeWhite") || (lib.groups.get("fxSmokeWhite") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxSmokeWhite";
        }
        var framesLength75: Int = (lib.groups.get("fxSmokeWhite") : LibGroup).frames.length;
        for (j in 0...framesLength75) {
            var2698.push(new tool.FxTileCache.FxTile(74, lib.getTile("fxSmokeWhite", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._fxSmokeWhite = var2698;
        var var2730: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxSquareWhite") || (lib.groups.get("fxSquareWhite") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxSquareWhite";
        }
        var framesLength76: Int = (lib.groups.get("fxSquareWhite") : LibGroup).frames.length;
        for (j in 0...framesLength76) {
            var2730.push(new tool.FxTileCache.FxTile(75, lib.getTile("fxSquareWhite", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._fxSquareWhite = var2730;
        var var2762: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxStar") || (lib.groups.get("fxStar") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxStar";
        }
        var framesLength77: Int = (lib.groups.get("fxStar") : LibGroup).frames.length;
        for (j in 0...framesLength77) {
            var2762.push(new tool.FxTileCache.FxTile(76, lib.getTile("fxStar", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._fxStar = var2762;
        var var2794: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxStrongGlow") || (lib.groups.get("fxStrongGlow") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxStrongGlow";
        }
        var framesLength78: Int = (lib.groups.get("fxStrongGlow") : LibGroup).frames.length;
        for (j in 0...framesLength78) {
            var2794.push(new tool.FxTileCache.FxTile(77, lib.getTile("fxStrongGlow", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._fxStrongGlow = var2794;
        var var2826: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxWarning") || (lib.groups.get("fxWarning") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxWarning";
        }
        var framesLength79: Int = (lib.groups.get("fxWarning") : LibGroup).frames.length;
        for (j in 0...framesLength79) {
            var2826.push(new tool.FxTileCache.FxTile(78, lib.getTile("fxWarning", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._fxWarning = var2826;
        var var2858: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxWarningB") || (lib.groups.get("fxWarningB") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxWarningB";
        }
        var framesLength80: Int = (lib.groups.get("fxWarningB") : LibGroup).frames.length;
        for (j in 0...framesLength80) {
            var2858.push(new tool.FxTileCache.FxTile(79, lib.getTile("fxWarningB", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._fxWarningB = var2858;
        var var2890: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxWaterHalo") || (lib.groups.get("fxWaterHalo") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxWaterHalo";
        }
        var framesLength81: Int = (lib.groups.get("fxWaterHalo") : LibGroup).frames.length;
        for (j in 0...framesLength81) {
            var2890.push(new tool.FxTileCache.FxTile(80, lib.getTile("fxWaterHalo", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._fxWaterHalo = var2890;
        var var2922: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxWhiteSquare") || (lib.groups.get("fxWhiteSquare") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxWhiteSquare";
        }
        var framesLength82: Int = (lib.groups.get("fxWhiteSquare") : LibGroup).frames.length;
        for (j in 0...framesLength82) {
            var2922.push(new tool.FxTileCache.FxTile(81, lib.getTile("fxWhiteSquare", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._fxWhiteSquare = var2922;
        var var2954: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("goldSpark") || (lib.groups.get("goldSpark") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "goldSpark";
        }
        var framesLength83: Int = (lib.groups.get("goldSpark") : LibGroup).frames.length;
        for (j in 0...framesLength83) {
            var2954.push(new tool.FxTileCache.FxTile(82, lib.getTile("goldSpark", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._goldSpark = var2954;
        var var2986: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("goldNugget") || (lib.groups.get("goldNugget") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "goldNugget";
        }
        var framesLength84: Int = (lib.groups.get("goldNugget") : LibGroup).frames.length;
        for (j in 0...framesLength84) {
            var2986.push(new tool.FxTileCache.FxTile(83, lib.getTile("goldNugget", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._goldNugget = var2986;
        var var3018: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("portalEnterRing") || (lib.groups.get("portalEnterRing") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "portalEnterRing";
        }
        var framesLength85: Int = (lib.groups.get("portalEnterRing") : LibGroup).frames.length;
        for (j in 0...framesLength85) {
            var3018.push(new tool.FxTileCache.FxTile(84, lib.getTile("portalEnterRing", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._portalEnterRing = var3018;
        var var3050: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("root") || (lib.groups.get("root") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "root";
        }
        var framesLength86: Int = (lib.groups.get("root") : LibGroup).frames.length;
        for (j in 0...framesLength86) {
            var3050.push(new tool.FxTileCache.FxTile(85, lib.getTile("root", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._root = var3050;
        var var3082: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("shieldBubble") || (lib.groups.get("shieldBubble") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "shieldBubble";
        }
        var framesLength87: Int = (lib.groups.get("shieldBubble") : LibGroup).frames.length;
        for (j in 0...framesLength87) {
            var3082.push(new tool.FxTileCache.FxTile(86, lib.getTile("shieldBubble", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._shieldBubble = var3082;
        var var3114: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("spinnerFx") || (lib.groups.get("spinnerFx") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "spinnerFx";
        }
        var framesLength88: Int = (lib.groups.get("spinnerFx") : LibGroup).frames.length;
        for (j in 0...framesLength88) {
            var3114.push(new tool.FxTileCache.FxTile(87, lib.getTile("spinnerFx", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._spinnerFx = var3114;
        var var3146: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("spinnerFxBlue") || (lib.groups.get("spinnerFxBlue") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "spinnerFxBlue";
        }
        var framesLength89: Int = (lib.groups.get("spinnerFxBlue") : LibGroup).frames.length;
        for (j in 0...framesLength89) {
            var3146.push(new tool.FxTileCache.FxTile(88, lib.getTile("spinnerFxBlue", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._spinnerFxBlue = var3146;
        var var3178: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("teleportLightBeam") || (lib.groups.get("teleportLightBeam") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "teleportLightBeam";
        }
        var framesLength90: Int = (lib.groups.get("teleportLightBeam") : LibGroup).frames.length;
        for (j in 0...framesLength90) {
            var3178.push(new tool.FxTileCache.FxTile(89, lib.getTile("teleportLightBeam", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._teleportLightBeam = var3178;
        var var3210: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("teleportLightBeamB") || (lib.groups.get("teleportLightBeamB") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "teleportLightBeamB";
        }
        var framesLength91: Int = (lib.groups.get("teleportLightBeamB") : LibGroup).frames.length;
        for (j in 0...framesLength91) {
            var3210.push(new tool.FxTileCache.FxTile(90, lib.getTile("teleportLightBeamB", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._teleportLightBeamB = var3210;
        var var3242: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxNucleusSkin") || (lib.groups.get("fxNucleusSkin") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxNucleusSkin";
        }
        var framesLength92: Int = (lib.groups.get("fxNucleusSkin") : LibGroup).frames.length;
        for (j in 0...framesLength92) {
            var3242.push(new tool.FxTileCache.FxTile(91, lib.getTile("fxNucleusSkin", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._fxNucleusSkin = var3242;
        var var3274: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxSpikedCircle") || (lib.groups.get("fxSpikedCircle") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxSpikedCircle";
        }
        var framesLength93: Int = (lib.groups.get("fxSpikedCircle") : LibGroup).frames.length;
        for (j in 0...framesLength93) {
            var3274.push(new tool.FxTileCache.FxTile(92, lib.getTile("fxSpikedCircle", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._fxSpikedCircle = var3274;
        var var3306: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxFireRiseBlue") || (lib.groups.get("fxFireRiseBlue") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxFireRiseBlue";
        }
        var framesLength94: Int = (lib.groups.get("fxFireRiseBlue") : LibGroup).frames.length;
        for (j in 0...framesLength94) {
            var3306.push(new tool.FxTileCache.FxTile(93, lib.getTile("fxFireRiseBlue", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._fxFireRiseBlue = var3306;
        var var3338: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxBrutality") || (lib.groups.get("fxBrutality") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxBrutality";
        }
        var framesLength95: Int = (lib.groups.get("fxBrutality") : LibGroup).frames.length;
        for (j in 0...framesLength95) {
            var3338.push(new tool.FxTileCache.FxTile(94, lib.getTile("fxBrutality", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._fxBrutality = var3338;
        var var3370: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxFinesse") || (lib.groups.get("fxFinesse") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxFinesse";
        }
        var framesLength96: Int = (lib.groups.get("fxFinesse") : LibGroup).frames.length;
        for (j in 0...framesLength96) {
            var3370.push(new tool.FxTileCache.FxTile(95, lib.getTile("fxFinesse", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._fxFinesse = var3370;
        var var3402: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxSurvival") || (lib.groups.get("fxSurvival") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxSurvival";
        }
        var framesLength97: Int = (lib.groups.get("fxSurvival") : LibGroup).frames.length;
        for (j in 0...framesLength97) {
            var3402.push(new tool.FxTileCache.FxTile(96, lib.getTile("fxSurvival", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._fxSurvival = var3402;
        var var3434: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxDebugDisc") || (lib.groups.get("fxDebugDisc") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxDebugDisc";
        }
        var framesLength98: Int = (lib.groups.get("fxDebugDisc") : LibGroup).frames.length;
        for (j in 0...framesLength98) {
            var3434.push(new tool.FxTileCache.FxTile(97, lib.getTile("fxDebugDisc", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._fxDebugDisc = var3434;
        var var3466: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxDebugSquare") || (lib.groups.get("fxDebugSquare") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxDebugSquare";
        }
        var framesLength99: Int = (lib.groups.get("fxDebugSquare") : LibGroup).frames.length;
        for (j in 0...framesLength99) {
            var3466.push(new tool.FxTileCache.FxTile(98, lib.getTile("fxDebugSquare", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._fxDebugSquare = var3466;
        var var3498: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxDotRed") || (lib.groups.get("fxDotRed") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxDotRed";
        }
        var framesLength100: Int = (lib.groups.get("fxDotRed") : LibGroup).frames.length;
        for (j in 0...framesLength100) {
            var3498.push(new tool.FxTileCache.FxTile(99, lib.getTile("fxDotRed", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._fxDotRed = var3498;
        var var3530: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("ATRockBig") || (lib.groups.get("ATRockBig") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "ATRockBig";
        }
        var framesLength101: Int = (lib.groups.get("ATRockBig") : LibGroup).frames.length;
        for (j in 0...framesLength101) {
            var3530.push(new tool.FxTileCache.FxTile(100, lib.getTile("ATRockBig", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._ATRockBig = var3530;
        var var3562: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("stalactiteSmall") || (lib.groups.get("stalactiteSmall") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "stalactiteSmall";
        }
        var framesLength102: Int = (lib.groups.get("stalactiteSmall") : LibGroup).frames.length;
        for (j in 0...framesLength102) {
            var3562.push(new tool.FxTileCache.FxTile(101, lib.getTile("stalactiteSmall", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._stalactiteSmall = var3562;
        var var3594: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("ATRockSmall") || (lib.groups.get("ATRockSmall") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "ATRockSmall";
        }
        var framesLength103: Int = (lib.groups.get("ATRockSmall") : LibGroup).frames.length;
        for (j in 0...framesLength103) {
            var3594.push(new tool.FxTileCache.FxTile(102, lib.getTile("ATRockSmall", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._ATRockSmall = var3594;
        var var3626: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxBigRock") || (lib.groups.get("fxBigRock") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxBigRock";
        }
        var framesLength104: Int = (lib.groups.get("fxBigRock") : LibGroup).frames.length;
        for (j in 0...framesLength104) {
            var3626.push(new tool.FxTileCache.FxTile(103, lib.getTile("fxBigRock", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._fxBigRock = var3626;
        var var3658: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxBigGoldenRock") || (lib.groups.get("fxBigGoldenRock") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxBigGoldenRock";
        }
        var framesLength105: Int = (lib.groups.get("fxBigGoldenRock") : LibGroup).frames.length;
        for (j in 0...framesLength105) {
            var3658.push(new tool.FxTileCache.FxTile(104, lib.getTile("fxBigGoldenRock", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._fxBigGoldenRock = var3658;
        var var3690: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxIceRock") || (lib.groups.get("fxIceRock") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxIceRock";
        }
        var framesLength106: Int = (lib.groups.get("fxIceRock") : LibGroup).frames.length;
        for (j in 0...framesLength106) {
            var3690.push(new tool.FxTileCache.FxTile(105, lib.getTile("fxIceRock", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._fxIceRock = var3690;
        var var3722: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxSimpleLine") || (lib.groups.get("fxSimpleLine") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxSimpleLine";
        }
        var framesLength107: Int = (lib.groups.get("fxSimpleLine") : LibGroup).frames.length;
        for (j in 0...framesLength107) {
            var3722.push(new tool.FxTileCache.FxTile(106, lib.getTile("fxSimpleLine", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._fxSimpleLine = var3722;
        var var3754: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxLongChargeLine") || (lib.groups.get("fxLongChargeLine") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxLongChargeLine";
        }
        var framesLength108: Int = (lib.groups.get("fxLongChargeLine") : LibGroup).frames.length;
        for (j in 0...framesLength108) {
            var3754.push(new tool.FxTileCache.FxTile(107, lib.getTile("fxLongChargeLine", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._fxLongChargeLine = var3754;
        var var3786: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxLongFadedLine") || (lib.groups.get("fxLongFadedLine") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxLongFadedLine";
        }
        var framesLength109: Int = (lib.groups.get("fxLongFadedLine") : LibGroup).frames.length;
        for (j in 0...framesLength109) {
            var3786.push(new tool.FxTileCache.FxTile(108, lib.getTile("fxLongFadedLine", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._fxLongFadedLine = var3786;
        var var3818: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxTornado") || (lib.groups.get("fxTornado") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxTornado";
        }
        var framesLength110: Int = (lib.groups.get("fxTornado") : LibGroup).frames.length;
        for (j in 0...framesLength110) {
            var3818.push(new tool.FxTileCache.FxTile(109, lib.getTile("fxTornado", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._fxTornado = var3818;
        var var3850: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxTornadoSharp") || (lib.groups.get("fxTornadoSharp") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxTornadoSharp";
        }
        var framesLength111: Int = (lib.groups.get("fxTornadoSharp") : LibGroup).frames.length;
        for (j in 0...framesLength111) {
            var3850.push(new tool.FxTileCache.FxTile(110, lib.getTile("fxTornadoSharp", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._fxTornadoSharp = var3850;
        var var3882: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("rockPart") || (lib.groups.get("rockPart") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "rockPart";
        }
        var framesLength112: Int = (lib.groups.get("rockPart") : LibGroup).frames.length;
        for (j in 0...framesLength112) {
            var3882.push(new tool.FxTileCache.FxTile(111, lib.getTile("rockPart", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._rockPart = var3882;
        var var3914: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxShieldBubble") || (lib.groups.get("fxShieldBubble") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxShieldBubble";
        }
        var framesLength113: Int = (lib.groups.get("fxShieldBubble") : LibGroup).frames.length;
        for (j in 0...framesLength113) {
            var3914.push(new tool.FxTileCache.FxTile(112, lib.getTile("fxShieldBubble", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._fxShieldBubble = var3914;
        var var3946: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("snowParallaxA") || (lib.groups.get("snowParallaxA") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "snowParallaxA";
        }
        var framesLength114: Int = (lib.groups.get("snowParallaxA") : LibGroup).frames.length;
        for (j in 0...framesLength114) {
            var3946.push(new tool.FxTileCache.FxTile(113, lib.getTile("snowParallaxA", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._snowParallaxA = var3946;
        var var3978: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("snowParallaxB") || (lib.groups.get("snowParallaxB") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "snowParallaxB";
        }
        var framesLength115: Int = (lib.groups.get("snowParallaxB") : LibGroup).frames.length;
        for (j in 0...framesLength115) {
            var3978.push(new tool.FxTileCache.FxTile(114, lib.getTile("snowParallaxB", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._snowParallaxB = var3978;
        var var4010: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("snowParallaxC") || (lib.groups.get("snowParallaxC") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "snowParallaxC";
        }
        var framesLength116: Int = (lib.groups.get("snowParallaxC") : LibGroup).frames.length;
        for (j in 0...framesLength116) {
            var4010.push(new tool.FxTileCache.FxTile(115, lib.getTile("snowParallaxC", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._snowParallaxC = var4010;
        var var4042: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("roofGodLight") || (lib.groups.get("roofGodLight") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "roofGodLight";
        }
        var framesLength117: Int = (lib.groups.get("roofGodLight") : LibGroup).frames.length;
        for (j in 0...framesLength117) {
            var4042.push(new tool.FxTileCache.FxTile(116, lib.getTile("roofGodLight", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._roofGodLight = var4042;
        var var4074: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxWhiteRay") || (lib.groups.get("fxWhiteRay") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxWhiteRay";
        }
        var framesLength118: Int = (lib.groups.get("fxWhiteRay") : LibGroup).frames.length;
        for (j in 0...framesLength118) {
            var4074.push(new tool.FxTileCache.FxTile(117, lib.getTile("fxWhiteRay", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._fxWhiteRay = var4074;
        var var4106: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxWhiteRayHD") || (lib.groups.get("fxWhiteRayHD") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxWhiteRayHD";
        }
        var framesLength119: Int = (lib.groups.get("fxWhiteRayHD") : LibGroup).frames.length;
        for (j in 0...framesLength119) {
            var4106.push(new tool.FxTileCache.FxTile(118, lib.getTile("fxWhiteRayHD", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._fxWhiteRayHD = var4106;
        var var4138: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxRune") || (lib.groups.get("fxRune") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxRune";
        }
        var framesLength120: Int = (lib.groups.get("fxRune") : LibGroup).frames.length;
        for (j in 0...framesLength120) {
            var4138.push(new tool.FxTileCache.FxTile(119, lib.getTile("fxRune", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._fxRune = var4138;
        var var4170: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("feather") || (lib.groups.get("feather") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "feather";
        }
        var framesLength121: Int = (lib.groups.get("feather") : LibGroup).frames.length;
        for (j in 0...framesLength121) {
            var4170.push(new tool.FxTileCache.FxTile(120, lib.getTile("feather", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._feather = var4170;
        var var4202: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("featherbrown") || (lib.groups.get("featherbrown") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "featherbrown";
        }
        var framesLength122: Int = (lib.groups.get("featherbrown") : LibGroup).frames.length;
        for (j in 0...framesLength122) {
            var4202.push(new tool.FxTileCache.FxTile(121, lib.getTile("featherbrown", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._featherbrown = var4202;
        var var4234: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("featherHarpy") || (lib.groups.get("featherHarpy") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "featherHarpy";
        }
        var framesLength123: Int = (lib.groups.get("featherHarpy") : LibGroup).frames.length;
        for (j in 0...framesLength123) {
            var4234.push(new tool.FxTileCache.FxTile(122, lib.getTile("featherHarpy", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._featherHarpy = var4234;
        var var4266: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("whiteLineGrad") || (lib.groups.get("whiteLineGrad") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "whiteLineGrad";
        }
        var framesLength124: Int = (lib.groups.get("whiteLineGrad") : LibGroup).frames.length;
        for (j in 0...framesLength124) {
            var4266.push(new tool.FxTileCache.FxTile(123, lib.getTile("whiteLineGrad", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._whiteLineGrad = var4266;
        var var4298: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxSpin") || (lib.groups.get("fxSpin") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxSpin";
        }
        var framesLength125: Int = (lib.groups.get("fxSpin") : LibGroup).frames.length;
        for (j in 0...framesLength125) {
            var4298.push(new tool.FxTileCache.FxTile(124, lib.getTile("fxSpin", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._fxSpin = var4298;
        var var4330: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxChain") || (lib.groups.get("fxChain") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxChain";
        }
        var framesLength126: Int = (lib.groups.get("fxChain") : LibGroup).frames.length;
        for (j in 0...framesLength126) {
            var4330.push(new tool.FxTileCache.FxTile(125, lib.getTile("fxChain", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._fxChain = var4330;
        var var4362: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxChainLoop") || (lib.groups.get("fxChainLoop") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxChainLoop";
        }
        var framesLength127: Int = (lib.groups.get("fxChainLoop") : LibGroup).frames.length;
        for (j in 0...framesLength127) {
            var4362.push(new tool.FxTileCache.FxTile(126, lib.getTile("fxChainLoop", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._fxChainLoop = var4362;
        var var4394: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxSkull") || (lib.groups.get("fxSkull") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxSkull";
        }
        var framesLength128: Int = (lib.groups.get("fxSkull") : LibGroup).frames.length;
        for (j in 0...framesLength128) {
            var4394.push(new tool.FxTileCache.FxTile(127, lib.getTile("fxSkull", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._fxSkull = var4394;
        var var4426: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxCross") || (lib.groups.get("fxCross") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxCross";
        }
        var framesLength129: Int = (lib.groups.get("fxCross") : LibGroup).frames.length;
        for (j in 0...framesLength129) {
            var4426.push(new tool.FxTileCache.FxTile(128, lib.getTile("fxCross", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._fxCross = var4426;
        var var4458: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxGiantFist") || (lib.groups.get("fxGiantFist") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxGiantFist";
        }
        var framesLength130: Int = (lib.groups.get("fxGiantFist") : LibGroup).frames.length;
        for (j in 0...framesLength130) {
            var4458.push(new tool.FxTileCache.FxTile(129, lib.getTile("fxGiantFist", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._fxGiantFist = var4458;
        var var4490: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("Swamp_Pollen") || (lib.groups.get("Swamp_Pollen") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "Swamp_Pollen";
        }
        var framesLength131: Int = (lib.groups.get("Swamp_Pollen") : LibGroup).frames.length;
        for (j in 0...framesLength131) {
            var4490.push(new tool.FxTileCache.FxTile(130, lib.getTile("Swamp_Pollen", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._Swamp_Pollen = var4490;
        var var4522: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("SimpleArrow") || (lib.groups.get("SimpleArrow") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "SimpleArrow";
        }
        var framesLength132: Int = (lib.groups.get("SimpleArrow") : LibGroup).frames.length;
        for (j in 0...framesLength132) {
            var4522.push(new tool.FxTileCache.FxTile(131, lib.getTile("SimpleArrow", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._SimpleArrow = var4522;
        var var4554: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("wallCuveBigBroken_flash") || (lib.groups.get("wallCuveBigBroken_flash") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "wallCuveBigBroken_flash";
        }
        var framesLength133: Int = (lib.groups.get("wallCuveBigBroken_flash") : LibGroup).frames.length;
        for (j in 0...framesLength133) {
            var4554.push(new tool.FxTileCache.FxTile(132, lib.getTile("wallCuveBigBroken_flash", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._wallCuveBigBroken_flash = var4554;
        var var4586: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("wallCuveSmallBroken_flash") || (lib.groups.get("wallCuveSmallBroken_flash") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "wallCuveSmallBroken_flash";
        }
        var framesLength134: Int = (lib.groups.get("wallCuveSmallBroken_flash") : LibGroup).frames.length;
        for (j in 0...framesLength134) {
            var4586.push(new tool.FxTileCache.FxTile(133, lib.getTile("wallCuveSmallBroken_flash", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._wallCuveSmallBroken_flash = var4586;
        var var4618: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("roofCuveBigBroken_flash") || (lib.groups.get("roofCuveBigBroken_flash") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "roofCuveBigBroken_flash";
        }
        var framesLength135: Int = (lib.groups.get("roofCuveBigBroken_flash") : LibGroup).frames.length;
        for (j in 0...framesLength135) {
            var4618.push(new tool.FxTileCache.FxTile(134, lib.getTile("roofCuveBigBroken_flash", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._roofCuveBigBroken_flash = var4618;
        var var4650: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxLineWhiteSharp") || (lib.groups.get("fxLineWhiteSharp") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxLineWhiteSharp";
        }
        var framesLength136: Int = (lib.groups.get("fxLineWhiteSharp") : LibGroup).frames.length;
        for (j in 0...framesLength136) {
            var4650.push(new tool.FxTileCache.FxTile(135, lib.getTile("fxLineWhiteSharp", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._fxLineWhiteSharp = var4650;
        var var4682: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxThrownItem") || (lib.groups.get("fxThrownItem") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxThrownItem";
        }
        var framesLength137: Int = (lib.groups.get("fxThrownItem") : LibGroup).frames.length;
        for (j in 0...framesLength137) {
            var4682.push(new tool.FxTileCache.FxTile(136, lib.getTile("fxThrownItem", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._fxThrownItem = var4682;
        var var4714: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxLineMultiWhiteSharp") || (lib.groups.get("fxLineMultiWhiteSharp") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxLineMultiWhiteSharp";
        }
        var framesLength138: Int = (lib.groups.get("fxLineMultiWhiteSharp") : LibGroup).frames.length;
        for (j in 0...framesLength138) {
            var4714.push(new tool.FxTileCache.FxTile(137, lib.getTile("fxLineMultiWhiteSharp", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._fxLineMultiWhiteSharp = var4714;
        var var4746: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("spiked_thorn") || (lib.groups.get("spiked_thorn") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "spiked_thorn";
        }
        var framesLength139: Int = (lib.groups.get("spiked_thorn") : LibGroup).frames.length;
        for (j in 0...framesLength139) {
            var4746.push(new tool.FxTileCache.FxTile(138, lib.getTile("spiked_thorn", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._spiked_thorn = var4746;
        var var4778: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fx_root_large1") || (lib.groups.get("fx_root_large1") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fx_root_large1";
        }
        var framesLength140: Int = (lib.groups.get("fx_root_large1") : LibGroup).frames.length;
        for (j in 0...framesLength140) {
            var4778.push(new tool.FxTileCache.FxTile(139, lib.getTile("fx_root_large1", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._fx_root_large1 = var4778;
        var var4810: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fx_root_large2") || (lib.groups.get("fx_root_large2") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fx_root_large2";
        }
        var framesLength141: Int = (lib.groups.get("fx_root_large2") : LibGroup).frames.length;
        for (j in 0...framesLength141) {
            var4810.push(new tool.FxTileCache.FxTile(140, lib.getTile("fx_root_large2", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._fx_root_large2 = var4810;
        var var4842: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("brume") || (lib.groups.get("brume") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "brume";
        }
        var framesLength142: Int = (lib.groups.get("brume") : LibGroup).frames.length;
        for (j in 0...framesLength142) {
            var4842.push(new tool.FxTileCache.FxTile(141, lib.getTile("brume", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._brume = var4842;
        var var4874: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("smogFireLighthouse") || (lib.groups.get("smogFireLighthouse") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "smogFireLighthouse";
        }
        var framesLength143: Int = (lib.groups.get("smogFireLighthouse") : LibGroup).frames.length;
        for (j in 0...framesLength143) {
            var4874.push(new tool.FxTileCache.FxTile(142, lib.getTile("smogFireLighthouse", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._smogFireLighthouse = var4874;
        var var4906: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("root_spike") || (lib.groups.get("root_spike") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "root_spike";
        }
        var framesLength144: Int = (lib.groups.get("root_spike") : LibGroup).frames.length;
        for (j in 0...framesLength144) {
            var4906.push(new tool.FxTileCache.FxTile(143, lib.getTile("root_spike", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._root_spike = var4906;
        var var4938: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("butterfly") || (lib.groups.get("butterfly") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "butterfly";
        }
        var framesLength145: Int = (lib.groups.get("butterfly") : LibGroup).frames.length;
        for (j in 0...framesLength145) {
            var4938.push(new tool.FxTileCache.FxTile(144, lib.getTile("butterfly", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._butterfly = var4938;
        var var4970: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("waterDrop") || (lib.groups.get("waterDrop") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "waterDrop";
        }
        var framesLength146: Int = (lib.groups.get("waterDrop") : LibGroup).frames.length;
        for (j in 0...framesLength146) {
            var4970.push(new tool.FxTileCache.FxTile(145, lib.getTile("waterDrop", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._waterDrop = var4970;
        var var5002: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("smallSoul") || (lib.groups.get("smallSoul") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "smallSoul";
        }
        var framesLength147: Int = (lib.groups.get("smallSoul") : LibGroup).frames.length;
        for (j in 0...framesLength147) {
            var5002.push(new tool.FxTileCache.FxTile(146, lib.getTile("smallSoul", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._smallSoul = var5002;
        var var5034: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("tumulusLeaf0") || (lib.groups.get("tumulusLeaf0") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "tumulusLeaf0";
        }
        var framesLength148: Int = (lib.groups.get("tumulusLeaf0") : LibGroup).frames.length;
        for (j in 0...framesLength148) {
            var5034.push(new tool.FxTileCache.FxTile(147, lib.getTile("tumulusLeaf0", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._tumulusLeaf0 = var5034;
        var var5066: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("tumulusLeaf1") || (lib.groups.get("tumulusLeaf1") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "tumulusLeaf1";
        }
        var framesLength149: Int = (lib.groups.get("tumulusLeaf1") : LibGroup).frames.length;
        for (j in 0...framesLength149) {
            var5066.push(new tool.FxTileCache.FxTile(148, lib.getTile("tumulusLeaf1", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._tumulusLeaf1 = var5066;
        var var5098: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("tumulusLeaf2") || (lib.groups.get("tumulusLeaf2") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "tumulusLeaf2";
        }
        var framesLength150: Int = (lib.groups.get("tumulusLeaf2") : LibGroup).frames.length;
        for (j in 0...framesLength150) {
            var5098.push(new tool.FxTileCache.FxTile(149, lib.getTile("tumulusLeaf2", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._tumulusLeaf2 = var5098;
        var var5130: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("starfuryParticles") || (lib.groups.get("starfuryParticles") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "starfuryParticles";
        }
        var framesLength151: Int = (lib.groups.get("starfuryParticles") : LibGroup).frames.length;
        for (j in 0...framesLength151) {
            var5130.push(new tool.FxTileCache.FxTile(150, lib.getTile("starfuryParticles", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._starfuryParticles = var5130;
        var var5162: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxGenericItem") || (lib.groups.get("fxGenericItem") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxGenericItem";
        }
        var framesLength152: Int = (lib.groups.get("fxGenericItem") : LibGroup).frames.length;
        for (j in 0...framesLength152) {
            var5162.push(new tool.FxTileCache.FxTile(151, lib.getTile("fxGenericItem", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._fxGenericItem = var5162;
        var var5194: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxStarfuryStarimpact") || (lib.groups.get("fxStarfuryStarimpact") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxStarfuryStarimpact";
        }
        var framesLength153: Int = (lib.groups.get("fxStarfuryStarimpact") : LibGroup).frames.length;
        for (j in 0...framesLength153) {
            var5194.push(new tool.FxTileCache.FxTile(152, lib.getTile("fxStarfuryStarimpact", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._fxStarfuryStarimpact = var5194;
        var var5226: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("particlesSparks0") || (lib.groups.get("particlesSparks0") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "particlesSparks0";
        }
        var framesLength154: Int = (lib.groups.get("particlesSparks0") : LibGroup).frames.length;
        for (j in 0...framesLength154) {
            var5226.push(new tool.FxTileCache.FxTile(153, lib.getTile("particlesSparks0", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._particlesSparks0 = var5226;
        var var5258: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("particlesSparks1") || (lib.groups.get("particlesSparks1") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "particlesSparks1";
        }
        var framesLength155: Int = (lib.groups.get("particlesSparks1") : LibGroup).frames.length;
        for (j in 0...framesLength155) {
            var5258.push(new tool.FxTileCache.FxTile(154, lib.getTile("particlesSparks1", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._particlesSparks1 = var5258;
        var var5290: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("particlesSparks2") || (lib.groups.get("particlesSparks2") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "particlesSparks2";
        }
        var framesLength156: Int = (lib.groups.get("particlesSparks2") : LibGroup).frames.length;
        for (j in 0...framesLength156) {
            var5290.push(new tool.FxTileCache.FxTile(155, lib.getTile("particlesSparks2", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._particlesSparks2 = var5290;
        var var5322: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("particlesSparks3") || (lib.groups.get("particlesSparks3") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "particlesSparks3";
        }
        var framesLength157: Int = (lib.groups.get("particlesSparks3") : LibGroup).frames.length;
        for (j in 0...framesLength157) {
            var5322.push(new tool.FxTileCache.FxTile(156, lib.getTile("particlesSparks3", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._particlesSparks3 = var5322;
        var var5354: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("particlesSparks4") || (lib.groups.get("particlesSparks4") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "particlesSparks4";
        }
        var framesLength158: Int = (lib.groups.get("particlesSparks4") : LibGroup).frames.length;
        for (j in 0...framesLength158) {
            var5354.push(new tool.FxTileCache.FxTile(157, lib.getTile("particlesSparks4", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._particlesSparks4 = var5354;
        var var5386: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("particlesSparks5") || (lib.groups.get("particlesSparks5") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "particlesSparks5";
        }
        var framesLength159: Int = (lib.groups.get("particlesSparks5") : LibGroup).frames.length;
        for (j in 0...framesLength159) {
            var5386.push(new tool.FxTileCache.FxTile(158, lib.getTile("particlesSparks5", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._particlesSparks5 = var5386;
        var var5418: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("particlesSparks6") || (lib.groups.get("particlesSparks6") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "particlesSparks6";
        }
        var framesLength160: Int = (lib.groups.get("particlesSparks6") : LibGroup).frames.length;
        for (j in 0...framesLength160) {
            var5418.push(new tool.FxTileCache.FxTile(159, lib.getTile("particlesSparks6", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._particlesSparks6 = var5418;
        var var5450: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("biblePage") || (lib.groups.get("biblePage") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "biblePage";
        }
        var framesLength161: Int = (lib.groups.get("biblePage") : LibGroup).frames.length;
        for (j in 0...framesLength161) {
            var5450.push(new tool.FxTileCache.FxTile(160, lib.getTile("biblePage", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._biblePage = var5450;
        var var5482: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxBuerFire") || (lib.groups.get("fxBuerFire") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxBuerFire";
        }
        var framesLength162: Int = (lib.groups.get("fxBuerFire") : LibGroup).frames.length;
        for (j in 0...framesLength162) {
            var5482.push(new tool.FxTileCache.FxTile(161, lib.getTile("fxBuerFire", j, (null : libs.heaps.slib.TileFlipMode))));
        }
        this._fxBuerFire = var5482;
    }
}

class FxTile {
    public var id: Int;
    public var tile: h2d.Tile;

    public function new(id: Null<Int>, tile: h2d.Tile) {
        var var3: Int;
        if (id == null) {
            var3 = -1;
        } else {
            var3 = cast(id, Int);
        }
        this.id = var3;
        this.tile = tile;
    }
}
