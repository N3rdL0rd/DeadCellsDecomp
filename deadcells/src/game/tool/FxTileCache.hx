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
        var atSand: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("ATSand") || (lib.groups.get("ATSand") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "ATSand";
        }
        var framesLength: Int = (lib.groups.get("ATSand") : LibGroup).frames.length;
        for (j in 0...framesLength) {
            atSand.push(new tool.FxTileCache.FxTile(0, lib.getTile("ATSand", j)));
        }
        this._ATSand = atSand;
        var impact: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("Impact") || (lib.groups.get("Impact") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "Impact";
        }
        var framesLength2: Int = (lib.groups.get("Impact") : LibGroup).frames.length;
        for (j in 0...framesLength2) {
            impact.push(new tool.FxTileCache.FxTile(1, lib.getTile("Impact", j)));
        }
        this._Impact = impact;
        var ashParallaxA: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("ashParallaxA") || (lib.groups.get("ashParallaxA") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "ashParallaxA";
        }
        var framesLength3: Int = (lib.groups.get("ashParallaxA") : LibGroup).frames.length;
        for (j in 0...framesLength3) {
            ashParallaxA.push(new tool.FxTileCache.FxTile(2, lib.getTile("ashParallaxA", j)));
        }
        this._ashParallaxA = ashParallaxA;
        var ashParallaxB: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("ashParallaxB") || (lib.groups.get("ashParallaxB") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "ashParallaxB";
        }
        var framesLength4: Int = (lib.groups.get("ashParallaxB") : LibGroup).frames.length;
        for (j in 0...framesLength4) {
            ashParallaxB.push(new tool.FxTileCache.FxTile(3, lib.getTile("ashParallaxB", j)));
        }
        this._ashParallaxB = ashParallaxB;
        var laserBeam: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("laserBeam") || (lib.groups.get("laserBeam") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "laserBeam";
        }
        var framesLength5: Int = (lib.groups.get("laserBeam") : LibGroup).frames.length;
        for (j in 0...framesLength5) {
            laserBeam.push(new tool.FxTileCache.FxTile(4, lib.getTile("laserBeam", j)));
        }
        this._laserBeam = laserBeam;
        var ashParallaxC: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("ashParallaxC") || (lib.groups.get("ashParallaxC") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "ashParallaxC";
        }
        var framesLength6: Int = (lib.groups.get("ashParallaxC") : LibGroup).frames.length;
        for (j in 0...framesLength6) {
            ashParallaxC.push(new tool.FxTileCache.FxTile(5, lib.getTile("ashParallaxC", j)));
        }
        this._ashParallaxC = ashParallaxC;
        var castleKnightSpinFx: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("castleKnightSpinFx") || (lib.groups.get("castleKnightSpinFx") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "castleKnightSpinFx";
        }
        var framesLength7: Int = (lib.groups.get("castleKnightSpinFx") : LibGroup).frames.length;
        for (j in 0...framesLength7) {
            castleKnightSpinFx.push(new tool.FxTileCache.FxTile(6, lib.getTile("castleKnightSpinFx", j)));
        }
        this._castleKnightSpinFx = castleKnightSpinFx;
        var beholderWarnShock: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("beholderWarnShock") || (lib.groups.get("beholderWarnShock") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "beholderWarnShock";
        }
        var framesLength8: Int = (lib.groups.get("beholderWarnShock") : LibGroup).frames.length;
        for (j in 0...framesLength8) {
            beholderWarnShock.push(new tool.FxTileCache.FxTile(7, lib.getTile("beholderWarnShock", j)));
        }
        this._beholderWarnShock = beholderWarnShock;
        var coupDeFoutre: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("coupDeFoutre") || (lib.groups.get("coupDeFoutre") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "coupDeFoutre";
        }
        var framesLength9: Int = (lib.groups.get("coupDeFoutre") : LibGroup).frames.length;
        for (j in 0...framesLength9) {
            coupDeFoutre.push(new tool.FxTileCache.FxTile(8, lib.getTile("coupDeFoutre", j)));
        }
        this._coupDeFoutre = coupDeFoutre;
        var dustLensFG: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("dustLensFG") || (lib.groups.get("dustLensFG") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "dustLensFG";
        }
        var framesLength10: Int = (lib.groups.get("dustLensFG") : LibGroup).frames.length;
        for (j in 0...framesLength10) {
            dustLensFG.push(new tool.FxTileCache.FxTile(9, lib.getTile("dustLensFG", j)));
        }
        this._dustLensFG = dustLensFG;
        var dust_effect: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("dust_effect") || (lib.groups.get("dust_effect") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "dust_effect";
        }
        var framesLength11: Int = (lib.groups.get("dust_effect") : LibGroup).frames.length;
        for (j in 0...framesLength11) {
            dust_effect.push(new tool.FxTileCache.FxTile(10, lib.getTile("dust_effect", j)));
        }
        this._dust_effect = dust_effect;
        var empty: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("empty") || (lib.groups.get("empty") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "empty";
        }
        var framesLength12: Int = (lib.groups.get("empty") : LibGroup).frames.length;
        for (j in 0...framesLength12) {
            empty.push(new tool.FxTileCache.FxTile(11, lib.getTile("empty", j)));
        }
        this._empty = empty;
        var ennemyGrenadeBolt: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("ennemyGrenadeBolt") || (lib.groups.get("ennemyGrenadeBolt") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "ennemyGrenadeBolt";
        }
        var framesLength13: Int = (lib.groups.get("ennemyGrenadeBolt") : LibGroup).frames.length;
        for (j in 0...framesLength13) {
            ennemyGrenadeBolt.push(new tool.FxTileCache.FxTile(12, lib.getTile("ennemyGrenadeBolt", j)));
        }
        this._ennemyGrenadeBolt = ennemyGrenadeBolt;
        var ennemyGrenadeBoltBoss: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("ennemyGrenadeBoltBoss") || (lib.groups.get("ennemyGrenadeBoltBoss") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "ennemyGrenadeBoltBoss";
        }
        var framesLength14: Int = (lib.groups.get("ennemyGrenadeBoltBoss") : LibGroup).frames.length;
        for (j in 0...framesLength14) {
            ennemyGrenadeBoltBoss.push(new tool.FxTileCache.FxTile(13, lib.getTile("ennemyGrenadeBoltBoss", j)));
        }
        this._ennemyGrenadeBoltBoss = ennemyGrenadeBoltBoss;
        var foliageCTParallaxA: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("foliageCTParallaxA") || (lib.groups.get("foliageCTParallaxA") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "foliageCTParallaxA";
        }
        var framesLength15: Int = (lib.groups.get("foliageCTParallaxA") : LibGroup).frames.length;
        for (j in 0...framesLength15) {
            foliageCTParallaxA.push(new tool.FxTileCache.FxTile(14, lib.getTile("foliageCTParallaxA", j)));
        }
        this._foliageCTParallaxA = foliageCTParallaxA;
        var foliageCTParallaxB: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("foliageCTParallaxB") || (lib.groups.get("foliageCTParallaxB") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "foliageCTParallaxB";
        }
        var framesLength16: Int = (lib.groups.get("foliageCTParallaxB") : LibGroup).frames.length;
        for (j in 0...framesLength16) {
            foliageCTParallaxB.push(new tool.FxTileCache.FxTile(15, lib.getTile("foliageCTParallaxB", j)));
        }
        this._foliageCTParallaxB = foliageCTParallaxB;
        var foliageParallaxA: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("foliageParallaxA") || (lib.groups.get("foliageParallaxA") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "foliageParallaxA";
        }
        var framesLength17: Int = (lib.groups.get("foliageParallaxA") : LibGroup).frames.length;
        for (j in 0...framesLength17) {
            foliageParallaxA.push(new tool.FxTileCache.FxTile(16, lib.getTile("foliageParallaxA", j)));
        }
        this._foliageParallaxA = foliageParallaxA;
        var foliageParallaxB: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("foliageParallaxB") || (lib.groups.get("foliageParallaxB") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "foliageParallaxB";
        }
        var framesLength18: Int = (lib.groups.get("foliageParallaxB") : LibGroup).frames.length;
        for (j in 0...framesLength18) {
            foliageParallaxB.push(new tool.FxTileCache.FxTile(17, lib.getTile("foliageParallaxB", j)));
        }
        this._foliageParallaxB = foliageParallaxB;
        var forbidden: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("forbidden") || (lib.groups.get("forbidden") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "forbidden";
        }
        var framesLength19: Int = (lib.groups.get("forbidden") : LibGroup).frames.length;
        for (j in 0...framesLength19) {
            forbidden.push(new tool.FxTileCache.FxTile(18, lib.getTile("forbidden", j)));
        }
        this._forbidden = forbidden;
        var fxArrow: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxArrow") || (lib.groups.get("fxArrow") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxArrow";
        }
        var framesLength20: Int = (lib.groups.get("fxArrow") : LibGroup).frames.length;
        for (j in 0...framesLength20) {
            fxArrow.push(new tool.FxTileCache.FxTile(19, lib.getTile("fxArrow", j)));
        }
        this._fxArrow = fxArrow;
        var fxBeam: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxBeam") || (lib.groups.get("fxBeam") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxBeam";
        }
        var framesLength21: Int = (lib.groups.get("fxBeam") : LibGroup).frames.length;
        for (j in 0...framesLength21) {
            fxBeam.push(new tool.FxTileCache.FxTile(20, lib.getTile("fxBeam", j)));
        }
        this._fxBeam = fxBeam;
        var fxBlackDirt: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxBlackDirt") || (lib.groups.get("fxBlackDirt") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxBlackDirt";
        }
        var framesLength22: Int = (lib.groups.get("fxBlackDirt") : LibGroup).frames.length;
        for (j in 0...framesLength22) {
            fxBlackDirt.push(new tool.FxTileCache.FxTile(21, lib.getTile("fxBlackDirt", j)));
        }
        this._fxBlackDirt = fxBlackDirt;
        var fxBlurrySmoke: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxBlurrySmoke") || (lib.groups.get("fxBlurrySmoke") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxBlurrySmoke";
        }
        var framesLength23: Int = (lib.groups.get("fxBlurrySmoke") : LibGroup).frames.length;
        for (j in 0...framesLength23) {
            fxBlurrySmoke.push(new tool.FxTileCache.FxTile(22, lib.getTile("fxBlurrySmoke", j)));
        }
        this._fxBlurrySmoke = fxBlurrySmoke;
        var fxBubble: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxBubble") || (lib.groups.get("fxBubble") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxBubble";
        }
        var framesLength24: Int = (lib.groups.get("fxBubble") : LibGroup).frames.length;
        for (j in 0...framesLength24) {
            fxBubble.push(new tool.FxTileCache.FxTile(23, lib.getTile("fxBubble", j)));
        }
        this._fxBubble = fxBubble;
        var fxSurfaceBubble: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxSurfaceBubble") || (lib.groups.get("fxSurfaceBubble") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxSurfaceBubble";
        }
        var framesLength25: Int = (lib.groups.get("fxSurfaceBubble") : LibGroup).frames.length;
        for (j in 0...framesLength25) {
            fxSurfaceBubble.push(new tool.FxTileCache.FxTile(24, lib.getTile("fxSurfaceBubble", j)));
        }
        this._fxSurfaceBubble = fxSurfaceBubble;
        var fxCircleWhite: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxCircleWhite") || (lib.groups.get("fxCircleWhite") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxCircleWhite";
        }
        var framesLength26: Int = (lib.groups.get("fxCircleWhite") : LibGroup).frames.length;
        for (j in 0...framesLength26) {
            fxCircleWhite.push(new tool.FxTileCache.FxTile(25, lib.getTile("fxCircleWhite", j)));
        }
        this._fxCircleWhite = fxCircleWhite;
        var fxCircle: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxCircle") || (lib.groups.get("fxCircle") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxCircle";
        }
        var framesLength27: Int = (lib.groups.get("fxCircle") : LibGroup).frames.length;
        for (j in 0...framesLength27) {
            fxCircle.push(new tool.FxTileCache.FxTile(26, lib.getTile("fxCircle", j)));
        }
        this._fxCircle = fxCircle;
        var fxDirt: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxDirt") || (lib.groups.get("fxDirt") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxDirt";
        }
        var framesLength28: Int = (lib.groups.get("fxDirt") : LibGroup).frames.length;
        for (j in 0...framesLength28) {
            fxDirt.push(new tool.FxTileCache.FxTile(27, lib.getTile("fxDirt", j)));
        }
        this._fxDirt = fxDirt;
        var fxDisk: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxDisk") || (lib.groups.get("fxDisk") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxDisk";
        }
        var framesLength29: Int = (lib.groups.get("fxDisk") : LibGroup).frames.length;
        for (j in 0...framesLength29) {
            fxDisk.push(new tool.FxTileCache.FxTile(28, lib.getTile("fxDisk", j)));
        }
        this._fxDisk = fxDisk;
        var fxDoor: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxDoor") || (lib.groups.get("fxDoor") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxDoor";
        }
        var framesLength30: Int = (lib.groups.get("fxDoor") : LibGroup).frames.length;
        for (j in 0...framesLength30) {
            fxDoor.push(new tool.FxTileCache.FxTile(29, lib.getTile("fxDoor", j)));
        }
        this._fxDoor = fxDoor;
        var fxDotLarge: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxDotLarge") || (lib.groups.get("fxDotLarge") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxDotLarge";
        }
        var framesLength31: Int = (lib.groups.get("fxDotLarge") : LibGroup).frames.length;
        for (j in 0...framesLength31) {
            fxDotLarge.push(new tool.FxTileCache.FxTile(30, lib.getTile("fxDotLarge", j)));
        }
        this._fxDotLarge = fxDotLarge;
        var fxDotLarge2: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxDotLarge0") || (lib.groups.get("fxDotLarge0") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxDotLarge0";
        }
        var framesLength32: Int = (lib.groups.get("fxDotLarge0") : LibGroup).frames.length;
        for (j in 0...framesLength32) {
            fxDotLarge2.push(new tool.FxTileCache.FxTile(31, lib.getTile("fxDotLarge0", j)));
        }
        this._fxDotLarge0 = fxDotLarge2;
        var fxDotWhite: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxDotWhite") || (lib.groups.get("fxDotWhite") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxDotWhite";
        }
        var framesLength33: Int = (lib.groups.get("fxDotWhite") : LibGroup).frames.length;
        for (j in 0...framesLength33) {
            fxDotWhite.push(new tool.FxTileCache.FxTile(32, lib.getTile("fxDotWhite", j)));
        }
        this._fxDotWhite = fxDotWhite;
        var fxDotYellow: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxDotYellow") || (lib.groups.get("fxDotYellow") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxDotYellow";
        }
        var framesLength34: Int = (lib.groups.get("fxDotYellow") : LibGroup).frames.length;
        for (j in 0...framesLength34) {
            fxDotYellow.push(new tool.FxTileCache.FxTile(33, lib.getTile("fxDotYellow", j)));
        }
        this._fxDotYellow = fxDotYellow;
        var fxDrip: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxDrip") || (lib.groups.get("fxDrip") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxDrip";
        }
        var framesLength35: Int = (lib.groups.get("fxDrip") : LibGroup).frames.length;
        for (j in 0...framesLength35) {
            fxDrip.push(new tool.FxTileCache.FxTile(34, lib.getTile("fxDrip", j)));
        }
        this._fxDrip = fxDrip;
        var fxEliteGradient: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxEliteGradient") || (lib.groups.get("fxEliteGradient") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxEliteGradient";
        }
        var framesLength36: Int = (lib.groups.get("fxEliteGradient") : LibGroup).frames.length;
        for (j in 0...framesLength36) {
            fxEliteGradient.push(new tool.FxTileCache.FxTile(35, lib.getTile("fxEliteGradient", j)));
        }
        this._fxEliteGradient = fxEliteGradient;
        var fxFace: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxFace") || (lib.groups.get("fxFace") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxFace";
        }
        var framesLength37: Int = (lib.groups.get("fxFace") : LibGroup).frames.length;
        for (j in 0...framesLength37) {
            fxFace.push(new tool.FxTileCache.FxTile(36, lib.getTile("fxFace", j)));
        }
        this._fxFace = fxFace;
        var fxFireBall: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxFireBall") || (lib.groups.get("fxFireBall") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxFireBall";
        }
        var framesLength38: Int = (lib.groups.get("fxFireBall") : LibGroup).frames.length;
        for (j in 0...framesLength38) {
            fxFireBall.push(new tool.FxTileCache.FxTile(37, lib.getTile("fxFireBall", j)));
        }
        this._fxFireBall = fxFireBall;
        var fxFireDot: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxFireDot") || (lib.groups.get("fxFireDot") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxFireDot";
        }
        var framesLength39: Int = (lib.groups.get("fxFireDot") : LibGroup).frames.length;
        for (j in 0...framesLength39) {
            fxFireDot.push(new tool.FxTileCache.FxTile(38, lib.getTile("fxFireDot", j)));
        }
        this._fxFireDot = fxFireDot;
        var fxFireBallBase: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxFireBallBase") || (lib.groups.get("fxFireBallBase") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxFireBallBase";
        }
        var framesLength40: Int = (lib.groups.get("fxFireBallBase") : LibGroup).frames.length;
        for (j in 0...framesLength40) {
            fxFireBallBase.push(new tool.FxTileCache.FxTile(39, lib.getTile("fxFireBallBase", j)));
        }
        this._fxFireBallBase = fxFireBallBase;
        var fxFireBallCore: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxFireBallCore") || (lib.groups.get("fxFireBallCore") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxFireBallCore";
        }
        var framesLength41: Int = (lib.groups.get("fxFireBallCore") : LibGroup).frames.length;
        for (j in 0...framesLength41) {
            fxFireBallCore.push(new tool.FxTileCache.FxTile(40, lib.getTile("fxFireBallCore", j)));
        }
        this._fxFireBallCore = fxFireBallCore;
        var fxFireCore: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxFireCore") || (lib.groups.get("fxFireCore") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxFireCore";
        }
        var framesLength42: Int = (lib.groups.get("fxFireCore") : LibGroup).frames.length;
        for (j in 0...framesLength42) {
            fxFireCore.push(new tool.FxTileCache.FxTile(41, lib.getTile("fxFireCore", j)));
        }
        this._fxFireCore = fxFireCore;
        var fxFireHalo: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxFireHalo") || (lib.groups.get("fxFireHalo") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxFireHalo";
        }
        var framesLength43: Int = (lib.groups.get("fxFireHalo") : LibGroup).frames.length;
        for (j in 0...framesLength43) {
            fxFireHalo.push(new tool.FxTileCache.FxTile(42, lib.getTile("fxFireHalo", j)));
        }
        this._fxFireHalo = fxFireHalo;
        var fxFireLarge: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxFireLarge") || (lib.groups.get("fxFireLarge") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxFireLarge";
        }
        var framesLength44: Int = (lib.groups.get("fxFireLarge") : LibGroup).frames.length;
        for (j in 0...framesLength44) {
            fxFireLarge.push(new tool.FxTileCache.FxTile(43, lib.getTile("fxFireLarge", j)));
        }
        this._fxFireLarge = fxFireLarge;
        var fxFireRise: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxFireRise") || (lib.groups.get("fxFireRise") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxFireRise";
        }
        var framesLength45: Int = (lib.groups.get("fxFireRise") : LibGroup).frames.length;
        for (j in 0...framesLength45) {
            fxFireRise.push(new tool.FxTileCache.FxTile(44, lib.getTile("fxFireRise", j)));
        }
        this._fxFireRise = fxFireRise;
        var fxFireRiseTurquoise: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxFireRiseTurquoise") || (lib.groups.get("fxFireRiseTurquoise") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxFireRiseTurquoise";
        }
        var framesLength46: Int = (lib.groups.get("fxFireRiseTurquoise") : LibGroup).frames.length;
        for (j in 0...framesLength46) {
            fxFireRiseTurquoise.push(new tool.FxTileCache.FxTile(45, lib.getTile("fxFireRiseTurquoise", j)));
        }
        this._fxFireRiseTurquoise = fxFireRiseTurquoise;
        var fxFlatWave: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxFlatWave") || (lib.groups.get("fxFlatWave") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxFlatWave";
        }
        var framesLength47: Int = (lib.groups.get("fxFlatWave") : LibGroup).frames.length;
        for (j in 0...framesLength47) {
            fxFlatWave.push(new tool.FxTileCache.FxTile(46, lib.getTile("fxFlatWave", j)));
        }
        this._fxFlatWave = fxFlatWave;
        var fxFlesh: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxFlesh") || (lib.groups.get("fxFlesh") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxFlesh";
        }
        var framesLength48: Int = (lib.groups.get("fxFlesh") : LibGroup).frames.length;
        for (j in 0...framesLength48) {
            fxFlesh.push(new tool.FxTileCache.FxTile(47, lib.getTile("fxFlesh", j)));
        }
        this._fxFlesh = fxFlesh;
        var fxFragment: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxFragment") || (lib.groups.get("fxFragment") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxFragment";
        }
        var framesLength49: Int = (lib.groups.get("fxFragment") : LibGroup).frames.length;
        for (j in 0...framesLength49) {
            fxFragment.push(new tool.FxTileCache.FxTile(48, lib.getTile("fxFragment", j)));
        }
        this._fxFragment = fxFragment;
        var fxGib: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxGib") || (lib.groups.get("fxGib") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxGib";
        }
        var framesLength50: Int = (lib.groups.get("fxGib") : LibGroup).frames.length;
        for (j in 0...framesLength50) {
            fxGib.push(new tool.FxTileCache.FxTile(49, lib.getTile("fxGib", j)));
        }
        this._fxGib = fxGib;
        var fxGibWood: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxGibWood") || (lib.groups.get("fxGibWood") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxGibWood";
        }
        var framesLength51: Int = (lib.groups.get("fxGibWood") : LibGroup).frames.length;
        for (j in 0...framesLength51) {
            fxGibWood.push(new tool.FxTileCache.FxTile(50, lib.getTile("fxGibWood", j)));
        }
        this._fxGibWood = fxGibWood;
        var fxGlowWhite: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxGlowWhite") || (lib.groups.get("fxGlowWhite") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxGlowWhite";
        }
        var framesLength52: Int = (lib.groups.get("fxGlowWhite") : LibGroup).frames.length;
        for (j in 0...framesLength52) {
            fxGlowWhite.push(new tool.FxTileCache.FxTile(51, lib.getTile("fxGlowWhite", j)));
        }
        this._fxGlowWhite = fxGlowWhite;
        var fxHalo: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxHalo") || (lib.groups.get("fxHalo") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxHalo";
        }
        var framesLength53: Int = (lib.groups.get("fxHalo") : LibGroup).frames.length;
        for (j in 0...framesLength53) {
            fxHalo.push(new tool.FxTileCache.FxTile(52, lib.getTile("fxHalo", j)));
        }
        this._fxHalo = fxHalo;
        var fxLargeHalo: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxLargeHalo") || (lib.groups.get("fxLargeHalo") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxLargeHalo";
        }
        var framesLength54: Int = (lib.groups.get("fxLargeHalo") : LibGroup).frames.length;
        for (j in 0...framesLength54) {
            fxLargeHalo.push(new tool.FxTileCache.FxTile(53, lib.getTile("fxLargeHalo", j)));
        }
        this._fxLargeHalo = fxLargeHalo;
        var fxHollowFace: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxHollowFace") || (lib.groups.get("fxHollowFace") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxHollowFace";
        }
        var framesLength55: Int = (lib.groups.get("fxHollowFace") : LibGroup).frames.length;
        for (j in 0...framesLength55) {
            fxHollowFace.push(new tool.FxTileCache.FxTile(54, lib.getTile("fxHollowFace", j)));
        }
        this._fxHollowFace = fxHollowFace;
        var fxLargeSmoke: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxLargeSmoke") || (lib.groups.get("fxLargeSmoke") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxLargeSmoke";
        }
        var framesLength56: Int = (lib.groups.get("fxLargeSmoke") : LibGroup).frames.length;
        for (j in 0...framesLength56) {
            fxLargeSmoke.push(new tool.FxTileCache.FxTile(55, lib.getTile("fxLargeSmoke", j)));
        }
        this._fxLargeSmoke = fxLargeSmoke;
        var fxLethalFall: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxLethalFall") || (lib.groups.get("fxLethalFall") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxLethalFall";
        }
        var framesLength57: Int = (lib.groups.get("fxLethalFall") : LibGroup).frames.length;
        for (j in 0...framesLength57) {
            fxLethalFall.push(new tool.FxTileCache.FxTile(56, lib.getTile("fxLethalFall", j)));
        }
        this._fxLethalFall = fxLethalFall;
        var fxLightning: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxLightning") || (lib.groups.get("fxLightning") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxLightning";
        }
        var framesLength58: Int = (lib.groups.get("fxLightning") : LibGroup).frames.length;
        for (j in 0...framesLength58) {
            fxLightning.push(new tool.FxTileCache.FxTile(57, lib.getTile("fxLightning", j)));
        }
        this._fxLightning = fxLightning;
        var fxLightningA: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxLightningA") || (lib.groups.get("fxLightningA") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxLightningA";
        }
        var framesLength59: Int = (lib.groups.get("fxLightningA") : LibGroup).frames.length;
        for (j in 0...framesLength59) {
            fxLightningA.push(new tool.FxTileCache.FxTile(58, lib.getTile("fxLightningA", j)));
        }
        this._fxLightningA = fxLightningA;
        var fxLightningB: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxLightningB") || (lib.groups.get("fxLightningB") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxLightningB";
        }
        var framesLength60: Int = (lib.groups.get("fxLightningB") : LibGroup).frames.length;
        for (j in 0...framesLength60) {
            fxLightningB.push(new tool.FxTileCache.FxTile(59, lib.getTile("fxLightningB", j)));
        }
        this._fxLightningB = fxLightningB;
        var fxLightningBall: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxLightningBall") || (lib.groups.get("fxLightningBall") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxLightningBall";
        }
        var framesLength61: Int = (lib.groups.get("fxLightningBall") : LibGroup).frames.length;
        for (j in 0...framesLength61) {
            fxLightningBall.push(new tool.FxTileCache.FxTile(60, lib.getTile("fxLightningBall", j)));
        }
        this._fxLightningBall = fxLightningBall;
        var fxLinePhong: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxLinePhong") || (lib.groups.get("fxLinePhong") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxLinePhong";
        }
        var framesLength62: Int = (lib.groups.get("fxLinePhong") : LibGroup).frames.length;
        for (j in 0...framesLength62) {
            fxLinePhong.push(new tool.FxTileCache.FxTile(61, lib.getTile("fxLinePhong", j)));
        }
        this._fxLinePhong = fxLinePhong;
        var fxLineRed: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxLineRed") || (lib.groups.get("fxLineRed") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxLineRed";
        }
        var framesLength63: Int = (lib.groups.get("fxLineRed") : LibGroup).frames.length;
        for (j in 0...framesLength63) {
            fxLineRed.push(new tool.FxTileCache.FxTile(62, lib.getTile("fxLineRed", j)));
        }
        this._fxLineRed = fxLineRed;
        var fxLineWhite: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxLineWhite") || (lib.groups.get("fxLineWhite") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxLineWhite";
        }
        var framesLength64: Int = (lib.groups.get("fxLineWhite") : LibGroup).frames.length;
        for (j in 0...framesLength64) {
            fxLineWhite.push(new tool.FxTileCache.FxTile(63, lib.getTile("fxLineWhite", j)));
        }
        this._fxLineWhite = fxLineWhite;
        var fxLineWhiteConst: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxLineWhiteConst") || (lib.groups.get("fxLineWhiteConst") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxLineWhiteConst";
        }
        var framesLength65: Int = (lib.groups.get("fxLineWhiteConst") : LibGroup).frames.length;
        for (j in 0...framesLength65) {
            fxLineWhiteConst.push(new tool.FxTileCache.FxTile(64, lib.getTile("fxLineWhiteConst", j)));
        }
        this._fxLineWhiteConst = fxLineWhiteConst;
        var fxLongLine: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxLongLine") || (lib.groups.get("fxLongLine") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxLongLine";
        }
        var framesLength66: Int = (lib.groups.get("fxLongLine") : LibGroup).frames.length;
        for (j in 0...framesLength66) {
            fxLongLine.push(new tool.FxTileCache.FxTile(65, lib.getTile("fxLongLine", j)));
        }
        this._fxLongLine = fxLongLine;
        var fxNova: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxNova") || (lib.groups.get("fxNova") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxNova";
        }
        var framesLength67: Int = (lib.groups.get("fxNova") : LibGroup).frames.length;
        for (j in 0...framesLength67) {
            fxNova.push(new tool.FxTileCache.FxTile(66, lib.getTile("fxNova", j)));
        }
        this._fxNova = fxNova;
        var fxParallaxDust: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxParallaxDust") || (lib.groups.get("fxParallaxDust") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxParallaxDust";
        }
        var framesLength68: Int = (lib.groups.get("fxParallaxDust") : LibGroup).frames.length;
        for (j in 0...framesLength68) {
            fxParallaxDust.push(new tool.FxTileCache.FxTile(67, lib.getTile("fxParallaxDust", j)));
        }
        this._fxParallaxDust = fxParallaxDust;
        var fxParryLine: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxParryLine") || (lib.groups.get("fxParryLine") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxParryLine";
        }
        var framesLength69: Int = (lib.groups.get("fxParryLine") : LibGroup).frames.length;
        for (j in 0...framesLength69) {
            fxParryLine.push(new tool.FxTileCache.FxTile(68, lib.getTile("fxParryLine", j)));
        }
        this._fxParryLine = fxParryLine;
        var fxPixelWhite: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxPixelWhite") || (lib.groups.get("fxPixelWhite") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxPixelWhite";
        }
        var framesLength70: Int = (lib.groups.get("fxPixelWhite") : LibGroup).frames.length;
        for (j in 0...framesLength70) {
            fxPixelWhite.push(new tool.FxTileCache.FxTile(69, lib.getTile("fxPixelWhite", j)));
        }
        this._fxPixelWhite = fxPixelWhite;
        var fxSideRing: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxSideRing") || (lib.groups.get("fxSideRing") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxSideRing";
        }
        var framesLength71: Int = (lib.groups.get("fxSideRing") : LibGroup).frames.length;
        for (j in 0...framesLength71) {
            fxSideRing.push(new tool.FxTileCache.FxTile(70, lib.getTile("fxSideRing", j)));
        }
        this._fxSideRing = fxSideRing;
        var fxSlimeGround: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxSlimeGround") || (lib.groups.get("fxSlimeGround") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxSlimeGround";
        }
        var framesLength72: Int = (lib.groups.get("fxSlimeGround") : LibGroup).frames.length;
        for (j in 0...framesLength72) {
            fxSlimeGround.push(new tool.FxTileCache.FxTile(71, lib.getTile("fxSlimeGround", j)));
        }
        this._fxSlimeGround = fxSlimeGround;
        var fxSlimeLine: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxSlimeLine") || (lib.groups.get("fxSlimeLine") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxSlimeLine";
        }
        var framesLength73: Int = (lib.groups.get("fxSlimeLine") : LibGroup).frames.length;
        for (j in 0...framesLength73) {
            fxSlimeLine.push(new tool.FxTileCache.FxTile(72, lib.getTile("fxSlimeLine", j)));
        }
        this._fxSlimeLine = fxSlimeLine;
        var fxSmallStar: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxSmallStar") || (lib.groups.get("fxSmallStar") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxSmallStar";
        }
        var framesLength74: Int = (lib.groups.get("fxSmallStar") : LibGroup).frames.length;
        for (j in 0...framesLength74) {
            fxSmallStar.push(new tool.FxTileCache.FxTile(73, lib.getTile("fxSmallStar", j)));
        }
        this._fxSmallStar = fxSmallStar;
        var fxSmokeWhite: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxSmokeWhite") || (lib.groups.get("fxSmokeWhite") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxSmokeWhite";
        }
        var framesLength75: Int = (lib.groups.get("fxSmokeWhite") : LibGroup).frames.length;
        for (j in 0...framesLength75) {
            fxSmokeWhite.push(new tool.FxTileCache.FxTile(74, lib.getTile("fxSmokeWhite", j)));
        }
        this._fxSmokeWhite = fxSmokeWhite;
        var fxSquareWhite: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxSquareWhite") || (lib.groups.get("fxSquareWhite") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxSquareWhite";
        }
        var framesLength76: Int = (lib.groups.get("fxSquareWhite") : LibGroup).frames.length;
        for (j in 0...framesLength76) {
            fxSquareWhite.push(new tool.FxTileCache.FxTile(75, lib.getTile("fxSquareWhite", j)));
        }
        this._fxSquareWhite = fxSquareWhite;
        var fxStar: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxStar") || (lib.groups.get("fxStar") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxStar";
        }
        var framesLength77: Int = (lib.groups.get("fxStar") : LibGroup).frames.length;
        for (j in 0...framesLength77) {
            fxStar.push(new tool.FxTileCache.FxTile(76, lib.getTile("fxStar", j)));
        }
        this._fxStar = fxStar;
        var fxStrongGlow: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxStrongGlow") || (lib.groups.get("fxStrongGlow") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxStrongGlow";
        }
        var framesLength78: Int = (lib.groups.get("fxStrongGlow") : LibGroup).frames.length;
        for (j in 0...framesLength78) {
            fxStrongGlow.push(new tool.FxTileCache.FxTile(77, lib.getTile("fxStrongGlow", j)));
        }
        this._fxStrongGlow = fxStrongGlow;
        var fxWarning: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxWarning") || (lib.groups.get("fxWarning") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxWarning";
        }
        var framesLength79: Int = (lib.groups.get("fxWarning") : LibGroup).frames.length;
        for (j in 0...framesLength79) {
            fxWarning.push(new tool.FxTileCache.FxTile(78, lib.getTile("fxWarning", j)));
        }
        this._fxWarning = fxWarning;
        var fxWarningB: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxWarningB") || (lib.groups.get("fxWarningB") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxWarningB";
        }
        var framesLength80: Int = (lib.groups.get("fxWarningB") : LibGroup).frames.length;
        for (j in 0...framesLength80) {
            fxWarningB.push(new tool.FxTileCache.FxTile(79, lib.getTile("fxWarningB", j)));
        }
        this._fxWarningB = fxWarningB;
        var fxWaterHalo: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxWaterHalo") || (lib.groups.get("fxWaterHalo") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxWaterHalo";
        }
        var framesLength81: Int = (lib.groups.get("fxWaterHalo") : LibGroup).frames.length;
        for (j in 0...framesLength81) {
            fxWaterHalo.push(new tool.FxTileCache.FxTile(80, lib.getTile("fxWaterHalo", j)));
        }
        this._fxWaterHalo = fxWaterHalo;
        var fxWhiteSquare: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxWhiteSquare") || (lib.groups.get("fxWhiteSquare") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxWhiteSquare";
        }
        var framesLength82: Int = (lib.groups.get("fxWhiteSquare") : LibGroup).frames.length;
        for (j in 0...framesLength82) {
            fxWhiteSquare.push(new tool.FxTileCache.FxTile(81, lib.getTile("fxWhiteSquare", j)));
        }
        this._fxWhiteSquare = fxWhiteSquare;
        var goldSpark: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("goldSpark") || (lib.groups.get("goldSpark") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "goldSpark";
        }
        var framesLength83: Int = (lib.groups.get("goldSpark") : LibGroup).frames.length;
        for (j in 0...framesLength83) {
            goldSpark.push(new tool.FxTileCache.FxTile(82, lib.getTile("goldSpark", j)));
        }
        this._goldSpark = goldSpark;
        var goldNugget: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("goldNugget") || (lib.groups.get("goldNugget") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "goldNugget";
        }
        var framesLength84: Int = (lib.groups.get("goldNugget") : LibGroup).frames.length;
        for (j in 0...framesLength84) {
            goldNugget.push(new tool.FxTileCache.FxTile(83, lib.getTile("goldNugget", j)));
        }
        this._goldNugget = goldNugget;
        var portalEnterRing: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("portalEnterRing") || (lib.groups.get("portalEnterRing") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "portalEnterRing";
        }
        var framesLength85: Int = (lib.groups.get("portalEnterRing") : LibGroup).frames.length;
        for (j in 0...framesLength85) {
            portalEnterRing.push(new tool.FxTileCache.FxTile(84, lib.getTile("portalEnterRing", j)));
        }
        this._portalEnterRing = portalEnterRing;
        var root: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("root") || (lib.groups.get("root") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "root";
        }
        var framesLength86: Int = (lib.groups.get("root") : LibGroup).frames.length;
        for (j in 0...framesLength86) {
            root.push(new tool.FxTileCache.FxTile(85, lib.getTile("root", j)));
        }
        this._root = root;
        var shieldBubble: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("shieldBubble") || (lib.groups.get("shieldBubble") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "shieldBubble";
        }
        var framesLength87: Int = (lib.groups.get("shieldBubble") : LibGroup).frames.length;
        for (j in 0...framesLength87) {
            shieldBubble.push(new tool.FxTileCache.FxTile(86, lib.getTile("shieldBubble", j)));
        }
        this._shieldBubble = shieldBubble;
        var spinnerFx: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("spinnerFx") || (lib.groups.get("spinnerFx") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "spinnerFx";
        }
        var framesLength88: Int = (lib.groups.get("spinnerFx") : LibGroup).frames.length;
        for (j in 0...framesLength88) {
            spinnerFx.push(new tool.FxTileCache.FxTile(87, lib.getTile("spinnerFx", j)));
        }
        this._spinnerFx = spinnerFx;
        var spinnerFxBlue: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("spinnerFxBlue") || (lib.groups.get("spinnerFxBlue") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "spinnerFxBlue";
        }
        var framesLength89: Int = (lib.groups.get("spinnerFxBlue") : LibGroup).frames.length;
        for (j in 0...framesLength89) {
            spinnerFxBlue.push(new tool.FxTileCache.FxTile(88, lib.getTile("spinnerFxBlue", j)));
        }
        this._spinnerFxBlue = spinnerFxBlue;
        var teleportLightBeam: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("teleportLightBeam") || (lib.groups.get("teleportLightBeam") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "teleportLightBeam";
        }
        var framesLength90: Int = (lib.groups.get("teleportLightBeam") : LibGroup).frames.length;
        for (j in 0...framesLength90) {
            teleportLightBeam.push(new tool.FxTileCache.FxTile(89, lib.getTile("teleportLightBeam", j)));
        }
        this._teleportLightBeam = teleportLightBeam;
        var teleportLightBeamB: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("teleportLightBeamB") || (lib.groups.get("teleportLightBeamB") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "teleportLightBeamB";
        }
        var framesLength91: Int = (lib.groups.get("teleportLightBeamB") : LibGroup).frames.length;
        for (j in 0...framesLength91) {
            teleportLightBeamB.push(new tool.FxTileCache.FxTile(90, lib.getTile("teleportLightBeamB", j)));
        }
        this._teleportLightBeamB = teleportLightBeamB;
        var fxNucleusSkin: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxNucleusSkin") || (lib.groups.get("fxNucleusSkin") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxNucleusSkin";
        }
        var framesLength92: Int = (lib.groups.get("fxNucleusSkin") : LibGroup).frames.length;
        for (j in 0...framesLength92) {
            fxNucleusSkin.push(new tool.FxTileCache.FxTile(91, lib.getTile("fxNucleusSkin", j)));
        }
        this._fxNucleusSkin = fxNucleusSkin;
        var fxSpikedCircle: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxSpikedCircle") || (lib.groups.get("fxSpikedCircle") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxSpikedCircle";
        }
        var framesLength93: Int = (lib.groups.get("fxSpikedCircle") : LibGroup).frames.length;
        for (j in 0...framesLength93) {
            fxSpikedCircle.push(new tool.FxTileCache.FxTile(92, lib.getTile("fxSpikedCircle", j)));
        }
        this._fxSpikedCircle = fxSpikedCircle;
        var fxFireRiseBlue: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxFireRiseBlue") || (lib.groups.get("fxFireRiseBlue") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxFireRiseBlue";
        }
        var framesLength94: Int = (lib.groups.get("fxFireRiseBlue") : LibGroup).frames.length;
        for (j in 0...framesLength94) {
            fxFireRiseBlue.push(new tool.FxTileCache.FxTile(93, lib.getTile("fxFireRiseBlue", j)));
        }
        this._fxFireRiseBlue = fxFireRiseBlue;
        var fxBrutality: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxBrutality") || (lib.groups.get("fxBrutality") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxBrutality";
        }
        var framesLength95: Int = (lib.groups.get("fxBrutality") : LibGroup).frames.length;
        for (j in 0...framesLength95) {
            fxBrutality.push(new tool.FxTileCache.FxTile(94, lib.getTile("fxBrutality", j)));
        }
        this._fxBrutality = fxBrutality;
        var fxFinesse: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxFinesse") || (lib.groups.get("fxFinesse") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxFinesse";
        }
        var framesLength96: Int = (lib.groups.get("fxFinesse") : LibGroup).frames.length;
        for (j in 0...framesLength96) {
            fxFinesse.push(new tool.FxTileCache.FxTile(95, lib.getTile("fxFinesse", j)));
        }
        this._fxFinesse = fxFinesse;
        var fxSurvival: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxSurvival") || (lib.groups.get("fxSurvival") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxSurvival";
        }
        var framesLength97: Int = (lib.groups.get("fxSurvival") : LibGroup).frames.length;
        for (j in 0...framesLength97) {
            fxSurvival.push(new tool.FxTileCache.FxTile(96, lib.getTile("fxSurvival", j)));
        }
        this._fxSurvival = fxSurvival;
        var fxDebugDisc: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxDebugDisc") || (lib.groups.get("fxDebugDisc") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxDebugDisc";
        }
        var framesLength98: Int = (lib.groups.get("fxDebugDisc") : LibGroup).frames.length;
        for (j in 0...framesLength98) {
            fxDebugDisc.push(new tool.FxTileCache.FxTile(97, lib.getTile("fxDebugDisc", j)));
        }
        this._fxDebugDisc = fxDebugDisc;
        var fxDebugSquare: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxDebugSquare") || (lib.groups.get("fxDebugSquare") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxDebugSquare";
        }
        var framesLength99: Int = (lib.groups.get("fxDebugSquare") : LibGroup).frames.length;
        for (j in 0...framesLength99) {
            fxDebugSquare.push(new tool.FxTileCache.FxTile(98, lib.getTile("fxDebugSquare", j)));
        }
        this._fxDebugSquare = fxDebugSquare;
        var fxDotRed: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxDotRed") || (lib.groups.get("fxDotRed") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxDotRed";
        }
        var framesLength100: Int = (lib.groups.get("fxDotRed") : LibGroup).frames.length;
        for (j in 0...framesLength100) {
            fxDotRed.push(new tool.FxTileCache.FxTile(99, lib.getTile("fxDotRed", j)));
        }
        this._fxDotRed = fxDotRed;
        var atRockBig: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("ATRockBig") || (lib.groups.get("ATRockBig") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "ATRockBig";
        }
        var framesLength101: Int = (lib.groups.get("ATRockBig") : LibGroup).frames.length;
        for (j in 0...framesLength101) {
            atRockBig.push(new tool.FxTileCache.FxTile(100, lib.getTile("ATRockBig", j)));
        }
        this._ATRockBig = atRockBig;
        var stalactiteSmall: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("stalactiteSmall") || (lib.groups.get("stalactiteSmall") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "stalactiteSmall";
        }
        var framesLength102: Int = (lib.groups.get("stalactiteSmall") : LibGroup).frames.length;
        for (j in 0...framesLength102) {
            stalactiteSmall.push(new tool.FxTileCache.FxTile(101, lib.getTile("stalactiteSmall", j)));
        }
        this._stalactiteSmall = stalactiteSmall;
        var atRockSmall: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("ATRockSmall") || (lib.groups.get("ATRockSmall") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "ATRockSmall";
        }
        var framesLength103: Int = (lib.groups.get("ATRockSmall") : LibGroup).frames.length;
        for (j in 0...framesLength103) {
            atRockSmall.push(new tool.FxTileCache.FxTile(102, lib.getTile("ATRockSmall", j)));
        }
        this._ATRockSmall = atRockSmall;
        var fxBigRock: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxBigRock") || (lib.groups.get("fxBigRock") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxBigRock";
        }
        var framesLength104: Int = (lib.groups.get("fxBigRock") : LibGroup).frames.length;
        for (j in 0...framesLength104) {
            fxBigRock.push(new tool.FxTileCache.FxTile(103, lib.getTile("fxBigRock", j)));
        }
        this._fxBigRock = fxBigRock;
        var fxBigGoldenRock: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxBigGoldenRock") || (lib.groups.get("fxBigGoldenRock") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxBigGoldenRock";
        }
        var framesLength105: Int = (lib.groups.get("fxBigGoldenRock") : LibGroup).frames.length;
        for (j in 0...framesLength105) {
            fxBigGoldenRock.push(new tool.FxTileCache.FxTile(104, lib.getTile("fxBigGoldenRock", j)));
        }
        this._fxBigGoldenRock = fxBigGoldenRock;
        var fxIceRock: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxIceRock") || (lib.groups.get("fxIceRock") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxIceRock";
        }
        var framesLength106: Int = (lib.groups.get("fxIceRock") : LibGroup).frames.length;
        for (j in 0...framesLength106) {
            fxIceRock.push(new tool.FxTileCache.FxTile(105, lib.getTile("fxIceRock", j)));
        }
        this._fxIceRock = fxIceRock;
        var fxSimpleLine: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxSimpleLine") || (lib.groups.get("fxSimpleLine") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxSimpleLine";
        }
        var framesLength107: Int = (lib.groups.get("fxSimpleLine") : LibGroup).frames.length;
        for (j in 0...framesLength107) {
            fxSimpleLine.push(new tool.FxTileCache.FxTile(106, lib.getTile("fxSimpleLine", j)));
        }
        this._fxSimpleLine = fxSimpleLine;
        var fxLongChargeLine: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxLongChargeLine") || (lib.groups.get("fxLongChargeLine") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxLongChargeLine";
        }
        var framesLength108: Int = (lib.groups.get("fxLongChargeLine") : LibGroup).frames.length;
        for (j in 0...framesLength108) {
            fxLongChargeLine.push(new tool.FxTileCache.FxTile(107, lib.getTile("fxLongChargeLine", j)));
        }
        this._fxLongChargeLine = fxLongChargeLine;
        var fxLongFadedLine: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxLongFadedLine") || (lib.groups.get("fxLongFadedLine") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxLongFadedLine";
        }
        var framesLength109: Int = (lib.groups.get("fxLongFadedLine") : LibGroup).frames.length;
        for (j in 0...framesLength109) {
            fxLongFadedLine.push(new tool.FxTileCache.FxTile(108, lib.getTile("fxLongFadedLine", j)));
        }
        this._fxLongFadedLine = fxLongFadedLine;
        var fxTornado: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxTornado") || (lib.groups.get("fxTornado") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxTornado";
        }
        var framesLength110: Int = (lib.groups.get("fxTornado") : LibGroup).frames.length;
        for (j in 0...framesLength110) {
            fxTornado.push(new tool.FxTileCache.FxTile(109, lib.getTile("fxTornado", j)));
        }
        this._fxTornado = fxTornado;
        var fxTornadoSharp: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxTornadoSharp") || (lib.groups.get("fxTornadoSharp") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxTornadoSharp";
        }
        var framesLength111: Int = (lib.groups.get("fxTornadoSharp") : LibGroup).frames.length;
        for (j in 0...framesLength111) {
            fxTornadoSharp.push(new tool.FxTileCache.FxTile(110, lib.getTile("fxTornadoSharp", j)));
        }
        this._fxTornadoSharp = fxTornadoSharp;
        var rockPart: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("rockPart") || (lib.groups.get("rockPart") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "rockPart";
        }
        var framesLength112: Int = (lib.groups.get("rockPart") : LibGroup).frames.length;
        for (j in 0...framesLength112) {
            rockPart.push(new tool.FxTileCache.FxTile(111, lib.getTile("rockPart", j)));
        }
        this._rockPart = rockPart;
        var fxShieldBubble: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxShieldBubble") || (lib.groups.get("fxShieldBubble") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxShieldBubble";
        }
        var framesLength113: Int = (lib.groups.get("fxShieldBubble") : LibGroup).frames.length;
        for (j in 0...framesLength113) {
            fxShieldBubble.push(new tool.FxTileCache.FxTile(112, lib.getTile("fxShieldBubble", j)));
        }
        this._fxShieldBubble = fxShieldBubble;
        var snowParallaxA: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("snowParallaxA") || (lib.groups.get("snowParallaxA") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "snowParallaxA";
        }
        var framesLength114: Int = (lib.groups.get("snowParallaxA") : LibGroup).frames.length;
        for (j in 0...framesLength114) {
            snowParallaxA.push(new tool.FxTileCache.FxTile(113, lib.getTile("snowParallaxA", j)));
        }
        this._snowParallaxA = snowParallaxA;
        var snowParallaxB: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("snowParallaxB") || (lib.groups.get("snowParallaxB") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "snowParallaxB";
        }
        var framesLength115: Int = (lib.groups.get("snowParallaxB") : LibGroup).frames.length;
        for (j in 0...framesLength115) {
            snowParallaxB.push(new tool.FxTileCache.FxTile(114, lib.getTile("snowParallaxB", j)));
        }
        this._snowParallaxB = snowParallaxB;
        var snowParallaxC: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("snowParallaxC") || (lib.groups.get("snowParallaxC") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "snowParallaxC";
        }
        var framesLength116: Int = (lib.groups.get("snowParallaxC") : LibGroup).frames.length;
        for (j in 0...framesLength116) {
            snowParallaxC.push(new tool.FxTileCache.FxTile(115, lib.getTile("snowParallaxC", j)));
        }
        this._snowParallaxC = snowParallaxC;
        var roofGodLight: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("roofGodLight") || (lib.groups.get("roofGodLight") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "roofGodLight";
        }
        var framesLength117: Int = (lib.groups.get("roofGodLight") : LibGroup).frames.length;
        for (j in 0...framesLength117) {
            roofGodLight.push(new tool.FxTileCache.FxTile(116, lib.getTile("roofGodLight", j)));
        }
        this._roofGodLight = roofGodLight;
        var fxWhiteRay: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxWhiteRay") || (lib.groups.get("fxWhiteRay") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxWhiteRay";
        }
        var framesLength118: Int = (lib.groups.get("fxWhiteRay") : LibGroup).frames.length;
        for (j in 0...framesLength118) {
            fxWhiteRay.push(new tool.FxTileCache.FxTile(117, lib.getTile("fxWhiteRay", j)));
        }
        this._fxWhiteRay = fxWhiteRay;
        var fxWhiteRayHD: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxWhiteRayHD") || (lib.groups.get("fxWhiteRayHD") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxWhiteRayHD";
        }
        var framesLength119: Int = (lib.groups.get("fxWhiteRayHD") : LibGroup).frames.length;
        for (j in 0...framesLength119) {
            fxWhiteRayHD.push(new tool.FxTileCache.FxTile(118, lib.getTile("fxWhiteRayHD", j)));
        }
        this._fxWhiteRayHD = fxWhiteRayHD;
        var fxRune: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxRune") || (lib.groups.get("fxRune") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxRune";
        }
        var framesLength120: Int = (lib.groups.get("fxRune") : LibGroup).frames.length;
        for (j in 0...framesLength120) {
            fxRune.push(new tool.FxTileCache.FxTile(119, lib.getTile("fxRune", j)));
        }
        this._fxRune = fxRune;
        var feather: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("feather") || (lib.groups.get("feather") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "feather";
        }
        var framesLength121: Int = (lib.groups.get("feather") : LibGroup).frames.length;
        for (j in 0...framesLength121) {
            feather.push(new tool.FxTileCache.FxTile(120, lib.getTile("feather", j)));
        }
        this._feather = feather;
        var featherbrown: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("featherbrown") || (lib.groups.get("featherbrown") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "featherbrown";
        }
        var framesLength122: Int = (lib.groups.get("featherbrown") : LibGroup).frames.length;
        for (j in 0...framesLength122) {
            featherbrown.push(new tool.FxTileCache.FxTile(121, lib.getTile("featherbrown", j)));
        }
        this._featherbrown = featherbrown;
        var featherHarpy: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("featherHarpy") || (lib.groups.get("featherHarpy") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "featherHarpy";
        }
        var framesLength123: Int = (lib.groups.get("featherHarpy") : LibGroup).frames.length;
        for (j in 0...framesLength123) {
            featherHarpy.push(new tool.FxTileCache.FxTile(122, lib.getTile("featherHarpy", j)));
        }
        this._featherHarpy = featherHarpy;
        var whiteLineGrad: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("whiteLineGrad") || (lib.groups.get("whiteLineGrad") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "whiteLineGrad";
        }
        var framesLength124: Int = (lib.groups.get("whiteLineGrad") : LibGroup).frames.length;
        for (j in 0...framesLength124) {
            whiteLineGrad.push(new tool.FxTileCache.FxTile(123, lib.getTile("whiteLineGrad", j)));
        }
        this._whiteLineGrad = whiteLineGrad;
        var fxSpin: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxSpin") || (lib.groups.get("fxSpin") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxSpin";
        }
        var framesLength125: Int = (lib.groups.get("fxSpin") : LibGroup).frames.length;
        for (j in 0...framesLength125) {
            fxSpin.push(new tool.FxTileCache.FxTile(124, lib.getTile("fxSpin", j)));
        }
        this._fxSpin = fxSpin;
        var fxChain: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxChain") || (lib.groups.get("fxChain") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxChain";
        }
        var framesLength126: Int = (lib.groups.get("fxChain") : LibGroup).frames.length;
        for (j in 0...framesLength126) {
            fxChain.push(new tool.FxTileCache.FxTile(125, lib.getTile("fxChain", j)));
        }
        this._fxChain = fxChain;
        var fxChainLoop: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxChainLoop") || (lib.groups.get("fxChainLoop") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxChainLoop";
        }
        var framesLength127: Int = (lib.groups.get("fxChainLoop") : LibGroup).frames.length;
        for (j in 0...framesLength127) {
            fxChainLoop.push(new tool.FxTileCache.FxTile(126, lib.getTile("fxChainLoop", j)));
        }
        this._fxChainLoop = fxChainLoop;
        var fxSkull: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxSkull") || (lib.groups.get("fxSkull") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxSkull";
        }
        var framesLength128: Int = (lib.groups.get("fxSkull") : LibGroup).frames.length;
        for (j in 0...framesLength128) {
            fxSkull.push(new tool.FxTileCache.FxTile(127, lib.getTile("fxSkull", j)));
        }
        this._fxSkull = fxSkull;
        var fxCross: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxCross") || (lib.groups.get("fxCross") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxCross";
        }
        var framesLength129: Int = (lib.groups.get("fxCross") : LibGroup).frames.length;
        for (j in 0...framesLength129) {
            fxCross.push(new tool.FxTileCache.FxTile(128, lib.getTile("fxCross", j)));
        }
        this._fxCross = fxCross;
        var fxGiantFist: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxGiantFist") || (lib.groups.get("fxGiantFist") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxGiantFist";
        }
        var framesLength130: Int = (lib.groups.get("fxGiantFist") : LibGroup).frames.length;
        for (j in 0...framesLength130) {
            fxGiantFist.push(new tool.FxTileCache.FxTile(129, lib.getTile("fxGiantFist", j)));
        }
        this._fxGiantFist = fxGiantFist;
        var swamp_Pollen: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("Swamp_Pollen") || (lib.groups.get("Swamp_Pollen") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "Swamp_Pollen";
        }
        var framesLength131: Int = (lib.groups.get("Swamp_Pollen") : LibGroup).frames.length;
        for (j in 0...framesLength131) {
            swamp_Pollen.push(new tool.FxTileCache.FxTile(130, lib.getTile("Swamp_Pollen", j)));
        }
        this._Swamp_Pollen = swamp_Pollen;
        var simpleArrow: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("SimpleArrow") || (lib.groups.get("SimpleArrow") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "SimpleArrow";
        }
        var framesLength132: Int = (lib.groups.get("SimpleArrow") : LibGroup).frames.length;
        for (j in 0...framesLength132) {
            simpleArrow.push(new tool.FxTileCache.FxTile(131, lib.getTile("SimpleArrow", j)));
        }
        this._SimpleArrow = simpleArrow;
        var wallCuveBigBroken_flash: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("wallCuveBigBroken_flash") || (lib.groups.get("wallCuveBigBroken_flash") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "wallCuveBigBroken_flash";
        }
        var framesLength133: Int = (lib.groups.get("wallCuveBigBroken_flash") : LibGroup).frames.length;
        for (j in 0...framesLength133) {
            wallCuveBigBroken_flash.push(new tool.FxTileCache.FxTile(132, lib.getTile("wallCuveBigBroken_flash", j)));
        }
        this._wallCuveBigBroken_flash = wallCuveBigBroken_flash;
        var wallCuveSmallBroken_flash: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("wallCuveSmallBroken_flash") || (lib.groups.get("wallCuveSmallBroken_flash") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "wallCuveSmallBroken_flash";
        }
        var framesLength134: Int = (lib.groups.get("wallCuveSmallBroken_flash") : LibGroup).frames.length;
        for (j in 0...framesLength134) {
            wallCuveSmallBroken_flash.push(new tool.FxTileCache.FxTile(133, lib.getTile("wallCuveSmallBroken_flash", j)));
        }
        this._wallCuveSmallBroken_flash = wallCuveSmallBroken_flash;
        var roofCuveBigBroken_flash: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("roofCuveBigBroken_flash") || (lib.groups.get("roofCuveBigBroken_flash") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "roofCuveBigBroken_flash";
        }
        var framesLength135: Int = (lib.groups.get("roofCuveBigBroken_flash") : LibGroup).frames.length;
        for (j in 0...framesLength135) {
            roofCuveBigBroken_flash.push(new tool.FxTileCache.FxTile(134, lib.getTile("roofCuveBigBroken_flash", j)));
        }
        this._roofCuveBigBroken_flash = roofCuveBigBroken_flash;
        var fxLineWhiteSharp: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxLineWhiteSharp") || (lib.groups.get("fxLineWhiteSharp") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxLineWhiteSharp";
        }
        var framesLength136: Int = (lib.groups.get("fxLineWhiteSharp") : LibGroup).frames.length;
        for (j in 0...framesLength136) {
            fxLineWhiteSharp.push(new tool.FxTileCache.FxTile(135, lib.getTile("fxLineWhiteSharp", j)));
        }
        this._fxLineWhiteSharp = fxLineWhiteSharp;
        var fxThrownItem: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxThrownItem") || (lib.groups.get("fxThrownItem") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxThrownItem";
        }
        var framesLength137: Int = (lib.groups.get("fxThrownItem") : LibGroup).frames.length;
        for (j in 0...framesLength137) {
            fxThrownItem.push(new tool.FxTileCache.FxTile(136, lib.getTile("fxThrownItem", j)));
        }
        this._fxThrownItem = fxThrownItem;
        var fxLineMultiWhiteSharp: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxLineMultiWhiteSharp") || (lib.groups.get("fxLineMultiWhiteSharp") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxLineMultiWhiteSharp";
        }
        var framesLength138: Int = (lib.groups.get("fxLineMultiWhiteSharp") : LibGroup).frames.length;
        for (j in 0...framesLength138) {
            fxLineMultiWhiteSharp.push(new tool.FxTileCache.FxTile(137, lib.getTile("fxLineMultiWhiteSharp", j)));
        }
        this._fxLineMultiWhiteSharp = fxLineMultiWhiteSharp;
        var spiked_thorn: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("spiked_thorn") || (lib.groups.get("spiked_thorn") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "spiked_thorn";
        }
        var framesLength139: Int = (lib.groups.get("spiked_thorn") : LibGroup).frames.length;
        for (j in 0...framesLength139) {
            spiked_thorn.push(new tool.FxTileCache.FxTile(138, lib.getTile("spiked_thorn", j)));
        }
        this._spiked_thorn = spiked_thorn;
        var fx_root_large: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fx_root_large1") || (lib.groups.get("fx_root_large1") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fx_root_large1";
        }
        var framesLength140: Int = (lib.groups.get("fx_root_large1") : LibGroup).frames.length;
        for (j in 0...framesLength140) {
            fx_root_large.push(new tool.FxTileCache.FxTile(139, lib.getTile("fx_root_large1", j)));
        }
        this._fx_root_large1 = fx_root_large;
        var fx_root_large2: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fx_root_large2") || (lib.groups.get("fx_root_large2") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fx_root_large2";
        }
        var framesLength141: Int = (lib.groups.get("fx_root_large2") : LibGroup).frames.length;
        for (j in 0...framesLength141) {
            fx_root_large2.push(new tool.FxTileCache.FxTile(140, lib.getTile("fx_root_large2", j)));
        }
        this._fx_root_large2 = fx_root_large2;
        var brume: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("brume") || (lib.groups.get("brume") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "brume";
        }
        var framesLength142: Int = (lib.groups.get("brume") : LibGroup).frames.length;
        for (j in 0...framesLength142) {
            brume.push(new tool.FxTileCache.FxTile(141, lib.getTile("brume", j)));
        }
        this._brume = brume;
        var smogFireLighthouse: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("smogFireLighthouse") || (lib.groups.get("smogFireLighthouse") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "smogFireLighthouse";
        }
        var framesLength143: Int = (lib.groups.get("smogFireLighthouse") : LibGroup).frames.length;
        for (j in 0...framesLength143) {
            smogFireLighthouse.push(new tool.FxTileCache.FxTile(142, lib.getTile("smogFireLighthouse", j)));
        }
        this._smogFireLighthouse = smogFireLighthouse;
        var root_spike: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("root_spike") || (lib.groups.get("root_spike") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "root_spike";
        }
        var framesLength144: Int = (lib.groups.get("root_spike") : LibGroup).frames.length;
        for (j in 0...framesLength144) {
            root_spike.push(new tool.FxTileCache.FxTile(143, lib.getTile("root_spike", j)));
        }
        this._root_spike = root_spike;
        var butterfly: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("butterfly") || (lib.groups.get("butterfly") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "butterfly";
        }
        var framesLength145: Int = (lib.groups.get("butterfly") : LibGroup).frames.length;
        for (j in 0...framesLength145) {
            butterfly.push(new tool.FxTileCache.FxTile(144, lib.getTile("butterfly", j)));
        }
        this._butterfly = butterfly;
        var waterDrop: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("waterDrop") || (lib.groups.get("waterDrop") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "waterDrop";
        }
        var framesLength146: Int = (lib.groups.get("waterDrop") : LibGroup).frames.length;
        for (j in 0...framesLength146) {
            waterDrop.push(new tool.FxTileCache.FxTile(145, lib.getTile("waterDrop", j)));
        }
        this._waterDrop = waterDrop;
        var smallSoul: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("smallSoul") || (lib.groups.get("smallSoul") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "smallSoul";
        }
        var framesLength147: Int = (lib.groups.get("smallSoul") : LibGroup).frames.length;
        for (j in 0...framesLength147) {
            smallSoul.push(new tool.FxTileCache.FxTile(146, lib.getTile("smallSoul", j)));
        }
        this._smallSoul = smallSoul;
        var tumulusLeaf: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("tumulusLeaf0") || (lib.groups.get("tumulusLeaf0") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "tumulusLeaf0";
        }
        var framesLength148: Int = (lib.groups.get("tumulusLeaf0") : LibGroup).frames.length;
        for (j in 0...framesLength148) {
            tumulusLeaf.push(new tool.FxTileCache.FxTile(147, lib.getTile("tumulusLeaf0", j)));
        }
        this._tumulusLeaf0 = tumulusLeaf;
        var tumulusLeaf2: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("tumulusLeaf1") || (lib.groups.get("tumulusLeaf1") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "tumulusLeaf1";
        }
        var framesLength149: Int = (lib.groups.get("tumulusLeaf1") : LibGroup).frames.length;
        for (j in 0...framesLength149) {
            tumulusLeaf2.push(new tool.FxTileCache.FxTile(148, lib.getTile("tumulusLeaf1", j)));
        }
        this._tumulusLeaf1 = tumulusLeaf2;
        var tumulusLeaf3: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("tumulusLeaf2") || (lib.groups.get("tumulusLeaf2") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "tumulusLeaf2";
        }
        var framesLength150: Int = (lib.groups.get("tumulusLeaf2") : LibGroup).frames.length;
        for (j in 0...framesLength150) {
            tumulusLeaf3.push(new tool.FxTileCache.FxTile(149, lib.getTile("tumulusLeaf2", j)));
        }
        this._tumulusLeaf2 = tumulusLeaf3;
        var starfuryParticles: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("starfuryParticles") || (lib.groups.get("starfuryParticles") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "starfuryParticles";
        }
        var framesLength151: Int = (lib.groups.get("starfuryParticles") : LibGroup).frames.length;
        for (j in 0...framesLength151) {
            starfuryParticles.push(new tool.FxTileCache.FxTile(150, lib.getTile("starfuryParticles", j)));
        }
        this._starfuryParticles = starfuryParticles;
        var fxGenericItem: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxGenericItem") || (lib.groups.get("fxGenericItem") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxGenericItem";
        }
        var framesLength152: Int = (lib.groups.get("fxGenericItem") : LibGroup).frames.length;
        for (j in 0...framesLength152) {
            fxGenericItem.push(new tool.FxTileCache.FxTile(151, lib.getTile("fxGenericItem", j)));
        }
        this._fxGenericItem = fxGenericItem;
        var fxStarfuryStarimpact: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxStarfuryStarimpact") || (lib.groups.get("fxStarfuryStarimpact") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxStarfuryStarimpact";
        }
        var framesLength153: Int = (lib.groups.get("fxStarfuryStarimpact") : LibGroup).frames.length;
        for (j in 0...framesLength153) {
            fxStarfuryStarimpact.push(new tool.FxTileCache.FxTile(152, lib.getTile("fxStarfuryStarimpact", j)));
        }
        this._fxStarfuryStarimpact = fxStarfuryStarimpact;
        var particlesSparks: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("particlesSparks0") || (lib.groups.get("particlesSparks0") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "particlesSparks0";
        }
        var framesLength154: Int = (lib.groups.get("particlesSparks0") : LibGroup).frames.length;
        for (j in 0...framesLength154) {
            particlesSparks.push(new tool.FxTileCache.FxTile(153, lib.getTile("particlesSparks0", j)));
        }
        this._particlesSparks0 = particlesSparks;
        var particlesSparks2: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("particlesSparks1") || (lib.groups.get("particlesSparks1") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "particlesSparks1";
        }
        var framesLength155: Int = (lib.groups.get("particlesSparks1") : LibGroup).frames.length;
        for (j in 0...framesLength155) {
            particlesSparks2.push(new tool.FxTileCache.FxTile(154, lib.getTile("particlesSparks1", j)));
        }
        this._particlesSparks1 = particlesSparks2;
        var particlesSparks3: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("particlesSparks2") || (lib.groups.get("particlesSparks2") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "particlesSparks2";
        }
        var framesLength156: Int = (lib.groups.get("particlesSparks2") : LibGroup).frames.length;
        for (j in 0...framesLength156) {
            particlesSparks3.push(new tool.FxTileCache.FxTile(155, lib.getTile("particlesSparks2", j)));
        }
        this._particlesSparks2 = particlesSparks3;
        var particlesSparks4: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("particlesSparks3") || (lib.groups.get("particlesSparks3") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "particlesSparks3";
        }
        var framesLength157: Int = (lib.groups.get("particlesSparks3") : LibGroup).frames.length;
        for (j in 0...framesLength157) {
            particlesSparks4.push(new tool.FxTileCache.FxTile(156, lib.getTile("particlesSparks3", j)));
        }
        this._particlesSparks3 = particlesSparks4;
        var particlesSparks5: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("particlesSparks4") || (lib.groups.get("particlesSparks4") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "particlesSparks4";
        }
        var framesLength158: Int = (lib.groups.get("particlesSparks4") : LibGroup).frames.length;
        for (j in 0...framesLength158) {
            particlesSparks5.push(new tool.FxTileCache.FxTile(157, lib.getTile("particlesSparks4", j)));
        }
        this._particlesSparks4 = particlesSparks5;
        var particlesSparks6: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("particlesSparks5") || (lib.groups.get("particlesSparks5") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "particlesSparks5";
        }
        var framesLength159: Int = (lib.groups.get("particlesSparks5") : LibGroup).frames.length;
        for (j in 0...framesLength159) {
            particlesSparks6.push(new tool.FxTileCache.FxTile(158, lib.getTile("particlesSparks5", j)));
        }
        this._particlesSparks5 = particlesSparks6;
        var particlesSparks7: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("particlesSparks6") || (lib.groups.get("particlesSparks6") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "particlesSparks6";
        }
        var framesLength160: Int = (lib.groups.get("particlesSparks6") : LibGroup).frames.length;
        for (j in 0...framesLength160) {
            particlesSparks7.push(new tool.FxTileCache.FxTile(159, lib.getTile("particlesSparks6", j)));
        }
        this._particlesSparks6 = particlesSparks7;
        var biblePage: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("biblePage") || (lib.groups.get("biblePage") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "biblePage";
        }
        var framesLength161: Int = (lib.groups.get("biblePage") : LibGroup).frames.length;
        for (j in 0...framesLength161) {
            biblePage.push(new tool.FxTileCache.FxTile(160, lib.getTile("biblePage", j)));
        }
        this._biblePage = biblePage;
        var fxBuerFire: Array<tool.FxTileCache.FxTile> = ([] : Array<tool.FxTileCache.FxTile>);
        if (0 < 0 || !lib.groups.exists("fxBuerFire") || (lib.groups.get("fxBuerFire") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "fxBuerFire";
        }
        var framesLength162: Int = (lib.groups.get("fxBuerFire") : LibGroup).frames.length;
        for (j in 0...framesLength162) {
            fxBuerFire.push(new tool.FxTileCache.FxTile(161, lib.getTile("fxBuerFire", j)));
        }
        this._fxBuerFire = fxBuerFire;
    }
}

class FxTile {
    public var id: Int;
    public var tile: h2d.Tile;

    public function new(id: Null<Int>, tile: h2d.Tile) {
        var id2: Int = (id == null ? -1 : cast(id, Int));
        this.id = id2;
        this.tile = tile;
    }
}
