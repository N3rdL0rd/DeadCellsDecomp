// This file has been completely decompiled.
package en.inter;

import cine.BankEntering;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import ui.HUD;
import ui.LightTip;
import libs.Rand;
import libs.data.GetText;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.HSpriteBE;
import libs.heaps.slib.HSpriteBatch;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.misc.Tweenie;
import shader.NormalMap;
class BankEntrance extends en.Interactive {
    public static var __eclids: Array<Int> = [65189, 47977, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.BankEntrance);

    public var isOpen: Bool;
    public var isFocused: Bool;
    public var rseed: Rand;
    public var rockFront: HSprite;
    public var rockBack: HSprite;
    public var chestOpenTop: HSprite;
    public var rune: HSprite;
    public var runeGlow: HSprite;
    public var godRays: HSpriteBE;
    public var glowT: Float;
    public var isLock: Bool;

    public function new(lvl: pr.Level, x: Int, y: Int) {
        this.isLock = true;
        this.glowT = 0.0;
        this.isOpen = false;
        super(lvl, x, y);
        this.frict = 0.7;
        this.baseWeight = 1000.0;
        this.hei = 64.80000000000001;
        this.activationPriority = 3.0;
    }

    public override function canBeHit(): Bool {
        return false;
    }

    public override function init(): Void {
        super.init();
        this.rseed = new Rand(this._level.map.seed);
    }

    public override function canApplyRepelling(): Bool {
        return false;
    }

    public override function initGfx(): Void {
        var __dcNp: Null<h2d.Object<Dynamic>> = null;
        var __dcNs: Null<Bool> = null;
        super.initGfx();
        var var3: Null<Int> = 0;
        var var5: Null<Float> = 0.5;
        var var6: Null<Float> = cast 1;
        if (var6 == null) {
            var6 = 0.0;
        }
        if (var5 == null) {
            var5 = 0.0;
        }
        if (var3 == null) {
            var3 = 0;
        }
        var hSprite: HSprite = new HSprite(Assets.common, "chestBasicRockBack", var3);
        if (__dcNp != null) {
            __dcNp.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var5, Float);
        pivot2.centerFactorY = cast(var6, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (__dcNs != null) {
            hSprite.smooth = __dcNs;
        }
        this.rockBack = hSprite;
        this._level.scroller.addChildAt(this.rockBack, Const.DP_ROOM_BACK);
        this.rockBack.blendMode = h2d.BlendMode.None;
        this._level.lDisp.applyLayerConf(this.rockBack, "MainBackWalls");
        (cast this.rockBack.addShader(new NormalMap(this.rockBack.lib.getNormalMapFromSprite(this.rockBack))) : NormalMap);
        super.initSprite(Assets.gameElements, "U28Bank/chestBankClosed", 0.5, cast 1, Const.DP_ROOM_BACK, null, null, null);
        this.spr.blendMode = h2d.BlendMode.None;
        var var118: Null<Int> = 0;
        var var120: Null<Float> = 0.5;
        var var122: Null<Float> = cast 1;
        if (var122 == null) {
            var122 = 0.0;
        }
        if (var120 == null) {
            var120 = 0.0;
        }
        if (var118 == null) {
            var118 = 0;
        }
        var hSprite2: HSprite = new HSprite(Assets.gameElements, "chestBankOpenTop", var118);
        if (__dcNp != null) {
            __dcNp.addChild(hSprite2);
        }
        var pivot3: SpritePivot = hSprite2.pivot;
        pivot3.centerFactorX = cast(var120, Float);
        pivot3.centerFactorY = cast(var122, Float);
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        if (__dcNs != null) {
            hSprite2.smooth = __dcNs;
        }
        this.chestOpenTop = hSprite2;
        this._level.scroller.addChildAt(this.chestOpenTop, Const.DP_ROOM_BACK);
        var chestOpenTop2: HSprite = this.chestOpenTop;
        chestOpenTop2.posChanged = true;
        chestOpenTop2.x = (this.cx + 1) * 24;
        chestOpenTop2.posChanged = true;
        chestOpenTop2.y = (this.cy + 1) * 24;
        this.chestOpenTop.alpha = 0.0;
        var var150: Null<Int> = 0;
        var var152: Null<Float> = 0.5;
        var var41: Null<Float> = cast 1;
        if (var41 == null) {
            var41 = 0.0;
        }
        if (var152 == null) {
            var152 = 0.0;
        }
        if (var150 == null) {
            var150 = 0;
        }
        var hSprite3: HSprite = new HSprite(Assets.common, "chestBasicRockFront", var150);
        if (__dcNp != null) {
            __dcNp.addChild(hSprite3);
        }
        var pivot4: SpritePivot = hSprite3.pivot;
        pivot4.centerFactorX = cast(var152, Float);
        pivot4.centerFactorY = cast(var41, Float);
        pivot4.usingFactor = true;
        pivot4.isUndefined = false;
        if (__dcNs != null) {
            hSprite3.smooth = __dcNs;
        }
        this.rockFront = hSprite3;
        this._level.scroller.addChildAt(this.rockFront, Const.DP_ROOM_BACK);
        this.rockFront.blendMode = h2d.BlendMode.None;
        this._level.lDisp.applyLayerConf(this.rockFront, "MainProps");
        (cast this.rockFront.addShader(new NormalMap(this.rockFront.lib.getNormalMapFromSprite(this.rockFront))) : NormalMap);
        var rockBack2: HSprite = this.rockBack;
        rockBack2.posChanged = true;
        rockBack2.x = (this.cx + this.xr) * 24.0;
        rockBack2.posChanged = true;
        rockBack2.y = (this.cy + this.yr) * 24.0;
        var rockFront2: HSprite = this.rockFront;
        rockFront2.posChanged = true;
        rockFront2.x = (this.cx + this.xr) * 24.0;
        rockFront2.posChanged = true;
        rockFront2.y = (this.cy + this.yr) * 24.0;
        var var211: Null<Int> = 0;
        var var213: Null<Float> = 0.715;
        var var48: Null<Float> = 0.6;
        if (var48 == null) {
            var48 = 0.0;
        }
        if (var213 == null) {
            var213 = 0.0;
        }
        if (var211 == null) {
            var211 = 0;
        }
        var hSprite4: HSprite = new HSprite(Assets.gameElements, "U28Bank/chestBankRune", var211);
        if (__dcNp != null) {
            __dcNp.addChild(hSprite4);
        }
        var pivot5: SpritePivot = hSprite4.pivot;
        pivot5.centerFactorX = cast(var213, Float);
        pivot5.centerFactorY = cast(var48, Float);
        pivot5.usingFactor = true;
        pivot5.isUndefined = false;
        if (__dcNs != null) {
            hSprite4.smooth = __dcNs;
        }
        this.rune = hSprite4;
        this._level.scroller.addChildAt(this.rune, Const.DP_ROOM_BACK);
        var var233: Null<Int> = 0;
        var var235: Null<Float> = 0.71;
        var var54: Null<Float> = 0.6;
        if (var54 == null) {
            var54 = 0.0;
        }
        if (var235 == null) {
            var235 = 0.0;
        }
        if (var233 == null) {
            var233 = 0;
        }
        var hSprite5: HSprite = new HSprite(Assets.gameElements, "U28Bank/chestBankRuneGlow", var233);
        if (__dcNp != null) {
            __dcNp.addChild(hSprite5);
        }
        var pivot6: SpritePivot = hSprite5.pivot;
        pivot6.centerFactorX = cast(var235, Float);
        pivot6.centerFactorY = cast(var54, Float);
        pivot6.usingFactor = true;
        pivot6.isUndefined = false;
        if (__dcNs != null) {
            hSprite5.smooth = __dcNs;
        }
        this.runeGlow = hSprite5;
        this.runeGlow.blendMode = h2d.BlendMode.Add;
        this._level.scroller.addChildAt(this.runeGlow, Const.DP_ROOM_BACK);
        var assetsFx: SpriteLib = Assets.fx;
        var fxMidAddSb: HSpriteBatch = this._level.fx.midAddSb;
        var var259: Null<Int> = 0;
        var var261: Null<Float> = 0.5;
        var var63: Null<Float> = cast 0;
        if (var63 == null) {
            var63 = 0.0;
        }
        if (var261 == null) {
            var261 = 0.0;
        }
        if (var259 == null) {
            var259 = 0;
        }
        if (fxMidAddSb.tile.isDisposed() && assetsFx.pages.length == 1) {
            fxMidAddSb.tile.setTexture(assetsFx.pages[0].innerTex);
        }
        var hSpriteBE: HSpriteBE = new HSpriteBE(fxMidAddSb, assetsFx, "treasureGodRay", var259);
        var pivot7: SpritePivot = hSpriteBE.pivot;
        pivot7.centerFactorX = cast(var261, Float);
        pivot7.centerFactorY = cast(var63, Float);
        pivot7.usingFactor = true;
        pivot7.isUndefined = false;
        hSpriteBE.updateTile();
        this.godRays = hSpriteBE;
        this.godRays.x = super.get_headX();
        var var75: LevelMap = (this._level == null ? null : this._level.map);
        var var285: Float = var75.getCeilY(this.cx, this.cy, null, null) - 1.5;
        this.godRays.y = var285 * 24.0;
        this.godRays.a = 1.0;
        if (this.isOpen) {
            var spr2: HSprite = this.spr;
                        spr2.set(null, "U28Bank/chestBankOpenBottom");
        }
    }

    public override function minimapTracking(): Void {
        super.minimapTracking();
        HUD.ME.minimap.track(this, 16774943, (this.isOpen ? "minimapGoldChestOpen" : "minimapGoldChest"), null, null, null, GetText.inlineL113(Lang.t, "The Bank", null), null);
    }

    public override function onFocus(): Void {
        super.onFocus();
        var e: LightTip = super.createLightTip(null);
        e.distance = 24.0;
        e.addActivate(GetText.inlineL113(Lang.t, "Go to the Bank", null), null, null);
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        super.onActivate(by, lp);
        if (this.isLock) {
            var var45: String = GetText.inlineL113(Lang.t, "Cette porte s'ouvrira à la fin des votes en cours.", null);
            if (by.life > 0 && !by.destroyed) {
                by.say(var45, null, null, null);
                if (by.lastSay != null) {
                    var byCd: tool.Cooldown;
                    byCd = by.cd;
                    var byCd2: tool.Cooldown;
                    byCd2 = by.cd;
                    var get2: tool.Cooldown.CdInst;
                    get2 = by.cd.fastCheck.get(226492416);
                    var var20: Float;
                    if (get2 == null) {
                        var20 = 0.0;
                    } else {
                        var20 = get2.frames;
                    }
                    byCd._setF(226492416, var20 / by.cd.baseFps * 0.7 * byCd2.baseFps, false);
                    by.lastSay.hideBg();
                    by.lastSay.tf.set_textColor(16777215);
                }
            }
            return;
        }
        this._level.game.data.bankEntranceLevel = this._level.map.id;
        var dataBankEntranceLevel: String = this._level.game.data.bankEntranceLevel;
        switch (dataBankEntranceLevel) {
            case "T_PrisonCorrupt":
                this._level.game.data.bankReplacedLevel = "PrisonCorrupt";
            case "T_PrisonDepths":
                this._level.game.data.bankReplacedLevel = "PrisonDepths";
            default:
                var levelAll: Array<{ var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }> = (cast (Data.level.all));
                var var96: Int = 0;
                while (true) {
                    if (var96 >= levelAll.length) {
                        break;
                    }
                    var var97: Int;
                    var97 = var96;
                    var96++;
                    var lvl: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; };
                    lvl = levelAll[var97];
                    var lvlWorldDepth: Int;
                    lvlWorldDepth = lvl.worldDepth;
                    var levelById: haxe.ds.StringMap<Dynamic>;
                    levelById = Data.level.byId;
                    var map2: LevelMap;
                    map2 = this._level.map;
                    var id2: String;
                    id2 = map2.id;
                    var get4: Dynamic;
                    get4 = levelById.get(map2.id);
                    var var39: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; };
                    var39 = get4;
                    var worldDepth2: Int;
                    worldDepth2 = var39.worldDepth;
                    if (lvlWorldDepth == var39.worldDepth + 1 && lvl.group == 0) {
                        var var43: User;
                        if (this._level == null) {
                            var43 = null;
                        } else {
                            var43 = this._level.game.user;
                        }
                        if (var43.userStats.hasSeenLevel(lvl.id)) {
                            if (this._level.game.data.bankReplacedLevel != null) {
                                if (this._level.game.data.bankReplacedLevel != null) {
                                    if ((cast Data.level.byId.get(this._level.game.data.bankReplacedLevel) : { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }).tripleUps >= lvl.tripleUps) {
                                        if (this._level.game.data.bankReplacedLevel == null || lvl.tripleUps != (cast Data.level.byId.get(this._level.game.data.bankReplacedLevel) : { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }).tripleUps) {
                                            continue;
                                        }
                                        if ((cast Data.level.byId.get(this._level.game.data.bankReplacedLevel) : { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }).baseLootLevel >= lvl.baseLootLevel) {
                                            continue;
                                        }
                                    }
                                } else {
                                    if (this._level.game.data.bankReplacedLevel == null || lvl.tripleUps != (cast Data.level.byId.get(this._level.game.data.bankReplacedLevel) : { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }).tripleUps) {
                                        continue;
                                    }
                                    if ((cast Data.level.byId.get(this._level.game.data.bankReplacedLevel) : { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }).baseLootLevel >= lvl.baseLootLevel) {
                                        continue;
                                    }
                                }
                            }
                            this._level.game.data.bankReplacedLevel = lvl.id;
                        }
                    }
                }
        }
        if (this._level.game.data.bankReplacedLevel == null) {
            throw "bank tryed to spawn without nextLevels";
        }
        this._level.redrawWorldMap();
        new BankEntering(by, this, this.isOpen);
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var d: Float = 99999.0;
        for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 60929) : Array<en.Hero>)) {
            var var12: Float;
            if (e == null) {
                var12 = 99999.0;
            } else {
                var var39: Float;
                if (e == null) {
                    var39 = 99999.0;
                } else {
                    var k: Float = 0.020833333333333332;
                    var dx: Float = this.cx + this.xr - (e.cx + e.xr);
                    var dy: Float = this.cy + this.yr - k * this.hei - (e.cy + e.yr - k * e.hei);
                    var39 = dx * dx + dy * dy;
                }
                var12 = Math.sqrt(var39);
            }
            var var66: Float = (d < var12 - 1.0 ? d : var12 - 1.0);
            d = var66;
        }
        var var70: Float = 1.0 - d / 9.0;
        var int: Float = (var70 < 0.0 ? 0.0 : (var70 > 1.0 ? 1.0 : var70));
        var rune2: HSprite = this.rune;
        rune2.posChanged = true;
        rune2.x = (this.cx + this.xr) * 24.0 - this.dir * 8;
        rune2.posChanged = true;
        rune2.y = (this.cy + this.yr) * 24.0 - 52.0;
        var runeGlow2: HSprite = this.runeGlow;
        runeGlow2.posChanged = true;
        runeGlow2.x = this.rune.x;
        runeGlow2.posChanged = true;
        runeGlow2.y = this.rune.y;
        this.glowT += super.get_tmod() * 0.3 * (0.4 + 0.6 * int);
        var var114: Float = 0.7 + 0.3 * Math.cos(this.glowT);
        this.runeGlow.alpha = (0.3 + 0.7 * int) * var114;
        this.rune.alpha = 0.6 + 0.4 * int;
        this.rune.set_visible(this.runeGlow.set_visible(!this.isOpen));
        if (!this.isOpen) {
            this._level.fx.bigChestDust((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this._level.map.getCeilY(this.cx, this.cy, null, null) * 24, 16762368);
            var cd1: tool.Cooldown = this.cd;
            if (!cd1._hasSetF(146800640, (0.1 + Math.random() * 0.1) * cd1.baseFps, false)) {
                this._level.fx.bigChestShine((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, 80.4, 62.400000000000006);
            }
        }
        var var239: Bool = (this.cd.fastCheck.exists(855638016) || this.isOpen) && !this.cd._hasSetF(910163968, 0.06 * this.cd.baseFps, false);
        if (var239) {
            this._level.fx.chestOpenShine((this.cx + this.xr) * 24.0 - 14.0, (this.cy + this.yr) * 24.0 - 35.0, 64.80000000000001, 5014903);
            this._level.fx.chestOpenShine((this.cx + this.xr) * 24.0 - 14.0, (this.cy + this.yr) * 24.0 - 34.0, 72.0, 16757319);
        }
        if (this.isOpen) {
            var g: libs.heaps.slib.HSpriteBE = this.godRays;
            g.a = 0.8 + 0.2 * Math.cos(pr.Game.ME.ftime * 0.03);
        } else {
            if (!this.isOpen && this.godRays.a > 0.0) {
                var godRays2: HSpriteBE;
                godRays2 = this.godRays;
                godRays2.a *= 0.99;
                var godRaysA: Float;
                godRaysA = this.godRays.a;
                if (godRaysA <= 0.02) {
                    this.godRays.a = 0.0;
                }
            }
        }
    }

    public override function fixedUpdate(): Void {
        {
            var rtDirection = 1;
            if (this.onDirChange != null && this.dir != rtDirection) {
                this.onDirChange(rtDirection);
            }
            this.dir = rtDirection;
        }
        super.fixedUpdate();
        var cd2: tool.Cooldown = this.cd;
        var cooldownFrames: Float = 0.2 * this.cd.baseFps;
        var var12: Bool;
        if (cd2.fastCheck.exists(1002438656)) {
            var12 = true;
        } else {
            cd2._setF(1002438656, cooldownFrames, false);
            var12 = false;
        }
        if (!var12) {
            this.isLock = false;
            for (v in this._level.game.twitchVotes) {
                if (!v.isSuspended() && v.locksTwitchDoor) {
                    this.isLock = true;
                    break;
                }
            }
        }
        var var29: Bool;
        if (!this.cd.fastCheck.exists(914358272)) {
            var gameHero: en.Hero = this._level.game.hero;
            var var8: Float;
            if (gameHero == null) {
                var8 = 99999.0;
            } else {
                var roundtripScale:Float = 0.020833333333333332;
                var var147: Float = this.cx + this.xr - (gameHero.cx + gameHero.xr);
                var var160: Float = this.cy + this.yr - roundtripScale * this.hei - (gameHero.cy + gameHero.yr - roundtripScale * gameHero.hei);
                var8 = var147 * var147 + var160 * var160;
            }
            var29 = var8 <= 169.0;
        } else {
            var29 = false;
        }
        var var198: Bool;
        if (var29) {
            var gameHero2: en.Hero = this._level.game.hero;
            var var36: Bool;
            var rtFlag0:Bool = false;
            var rtLimit0:Null<Int> = null;
            var rtOwner0:Entity = this;
            if (Std.is(gameHero2, en.inter.Door) || Std.is(gameHero2, en.active.EtheralDoorSocle)) {
                var var35: LevelMap = (this._level == null ? null : this._level.map);
                var cx2: Int = gameHero2.cx;
                var cy2: Int = gameHero2.cy;
                var36 = var35.hasColl(cx2, cy2);
            } else {
                var36 = false;
            }
            if (var36) {
                var198 = super.sightCheckCase(gameHero2.cx - 1, gameHero2.cy, (null : Null<Int>)) || super.sightCheckCase(gameHero2.cx + 1, gameHero2.cy, (null : Null<Int>));
            } else {
                var var203: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                var var216: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                var var225: Int = Std.int((gameHero2.cx + gameHero2.xr) * 24.0 / 24.0);
                var var238: Int = Std.int(((gameHero2.cy + gameHero2.yr) * 24.0 - gameHero2.hei * 0.5) / 24.0);
                if (rtLimit0 != null) {
                    var var239: Int = var203;
                    var var45: Int = var216;
                    var var46: Int = var225;
                    var var47: Int = var238;
                    var var241: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                    var var38: LevelMap;
                    var var53: Bool;
                    if (!(var203 >= 0 && var203 < var241.wid && var216 >= 0 && var216 < var241.hei) || var241.hasColl(var203, var216) && var241.collisions[var203 + var216 * var241.wid] & 4 == 0) {
                        if (rtFlag0) {
                            if ((this : Entity)._level == null) {
                                var38 = null;
                            } else {
                                var38 = (this : Entity)._level.map;
                            }
                            if (var203 >= 0 && var203 < var38.wid && var216 >= 0 && var216 < var38.hei) {
                                if (var38.collisions[var203 + var216 * var38.wid] & 8 != 0) {
                                    if (var38.hasColl(var203, var216 + 1)) {
                                        var rtIndex = var216 - 1;
                                        var53 = var203 >= 0 && var203 < var38.wid && rtIndex >= 0 && rtIndex < var38.hei && var38.collisions[var203 + (rtIndex) * var38.wid] & 512 != 0;
                                    } else {
                                        var53 = true;
                                    }
                                } else {
                                    var53 = false;
                                }
                            } else {
                                var53 = false;
                            }
                        } else {
                            var53 = false;
                        }
                    } else {
                        var53 = true;
                    }
                    var var55: Bool;
                    if (!var53) {
                        var var327: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                        var var329: Int = cast(rtLimit0, Int);
                        var var332: Int = var203 + var216 * var327.wid;
                        if (var332 >= var327.fastSpots.length) {
                            var55 = false;
                        } else {
                            var var56: SpotFlags = var327.fastSpots[var332];
                            if (var56 != null && (var329 > 31 ? var56.high : var56.low) & 1 << var329 != 0) { var55 = true; } else { var55 = false; }
                        }
                    } else {
                        var55 = true;
                    }
                    var var456: Bool;
                    if (var55) {
                        var var346: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                        var var51: LevelMap;
                        var var57: Bool;
                        if (!(var225 >= 0 && var225 < var346.wid && var238 >= 0 && var238 < var346.hei) || var346.hasColl(var225, var238) && var346.collisions[var225 + var238 * var346.wid] & 4 == 0) {
                            if (rtFlag0) {
                                if ((this : Entity)._level == null) {
                                    var51 = null;
                                } else {
                                    var51 = (this : Entity)._level.map;
                                }
                                if (var225 >= 0 && var225 < var51.wid && var238 >= 0 && var238 < var51.hei) {
                                    if (var51.collisions[var225 + var238 * var51.wid] & 8 != 0) {
                                        if (var51.hasColl(var225, var238 + 1)) {
                                            var rtIndex = var238 - 1;
                                            var57 = var225 >= 0 && var225 < var51.wid && rtIndex >= 0 && rtIndex < var51.hei && var51.collisions[var225 + (rtIndex) * var51.wid] & 512 != 0;
                                        } else {
                                            var57 = true;
                                        }
                                    } else {
                                        var57 = false;
                                    }
                                } else {
                                    var57 = false;
                                }
                            } else {
                                var57 = false;
                            }
                        } else {
                            var57 = true;
                        }
                        var var58: Bool;
                        if (!var57) {
                            var var437: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                            var var439: Int = cast(rtLimit0, Int);
                            var var442: Int = var225 + var238 * var437.wid;
                            if (var442 >= var437.fastSpots.length) {
                                var58 = false;
                            } else {
                                var var447: SpotFlags = var437.fastSpots[var442];
                                if (var447 != null && (var439 > 31 ? var447.high : var447.low) & 1 << var439 != 0) { var58 = true; } else { var58 = false; }
                            }
                        } else {
                            var58 = true;
                        }
                        var456 = !var58;
                    } else {
                        var456 = true;
                    }
                    if (var456) {
                        var198 = false;
                    } else {
                        var var459: Int = var238 - var216;
                        var var460: Int = var225 - var203;
                        var var462: Int = (var459 < 0 ? -var459 : var459);
                        var var464: Int = (var460 < 0 ? -var460 : var460);
                        var var465: Bool = var462 > var464;
                        if (var465) {
                            var239 = var216;
                            var45 = var203;
                            var46 = var238;
                            var47 = var225;
                        }
                        if (var46 < var239) {
                            var var466: Int = var239;
                            var239 = var46;
                            var46 = var466;
                            var var467: Int = var45;
                            var45 = var47;
                            var47 = var467;
                        }
                        var var468: Int = var46 - var239;
                        var var469: Int = var47 - var45;
                        var var471T: Int = (var469 < 0 ? -var469 : var469);
                        var var471: Int = Math.floor(var471T);
                        var var475: Int = Math.floor(var468 / 2.0);
                        var var62: Int = var45;
                        var var63: Int = (var45 < var47 ? 1 : -1);
                        var var476: Bool = true;
                        if (var465) {
                            for (var477 in var239...(var46 + 1)) {
                                var var479: LevelMap = (rtOwner0._level == null ? null : rtOwner0._level.map);
                                var var518: Array<Int>;
                                var var71: Bool;
                                if (!(var62 >= 0 && var62 < var479.wid && var477 >= 0 && var477 < var479.hei) || (var62 >= 0 && var62 < var479.wid && var477 >= 0 && var477 < var479.hei ? var479.collisions[var62 + var477 * var479.wid] & 1 != 0 : true) && var479.collisions[var62 + var477 * var479.wid] & 4 == 0) {
                                    if (rtFlag0) {
                                        var var512: LevelMap = (rtOwner0._level == null ? null : rtOwner0._level.map);
                                        if (var62 >= 0 && var62 < var512.wid && var477 >= 0 && var477 < var512.hei) {
                                            var var523: Int = var512.collisions[var62 + var477 * var512.wid];
                                            if (var523 & 8 != 0) {
                                                if (var512.hasColl(var62, var477 + 1)) {
                                                    var rtIndex = var477 - 1;
                                                    var71 = var62 >= 0 && var62 < var512.wid && rtIndex >= 0 && rtIndex < var512.hei && var512.collisions[var62 + (rtIndex) * var512.wid] & 512 != 0;
                                                } else {
                                                    var71 = true;
                                                }
                                            } else {
                                                var71 = false;
                                            }
                                        } else {
                                            var71 = false;
                                        }
                                    } else {
                                        var71 = false;
                                    }
                                } else {
                                    var71 = true;
                                }
                                var var73: Bool;
                                if (!var71) {
                                    var var566: LevelMap = (rtOwner0._level == null ? null : rtOwner0._level.map);
                                    var var568: Int = cast(rtLimit0, Int);
                                    var var571: Int = var62 + var477 * var566.wid;
                                    if (var571 >= var566.fastSpots.length) {
                                        var73 = false;
                                    } else {
                                        var fastSpots2: Array<SpotFlags>;
                                        var var576: SpotFlags = var566.fastSpots[var571];
                                        if (var576 != null && (var568 > 31 ? var576.high : var576.low) & 1 << var568 != 0) { var73 = true; } else { var73 = false; }
                                    }
                                } else {
                                    var73 = true;
                                }
                                if (!var73) {
                                    var476 = false;
                                    break;
                                }
                                var475 -= var471;
                                if (var475 < 0) {
                                    var62 += var63;
                                    var475 += var468;
                                }
                            }
                        } else {
                            for (var593 in var239...(var46 + 1)) {
                                var var595: LevelMap = (rtOwner0._level == null ? null : rtOwner0._level.map);
                                var var637: Array<Int>;
                                var var686: Bool;
                                if (!(var593 >= 0 && var593 < var595.wid && var62 >= 0 && var62 < var595.hei) || (var593 >= 0 && var593 < var595.wid && var62 >= 0 && var62 < var595.hei ? var595.collisions[var593 + var62 * var595.wid] & 1 != 0 : true) && var595.collisions[var593 + var62 * var595.wid] & 4 == 0) {
                                    if (rtFlag0) {
                                        var var631: LevelMap = (rtOwner0._level == null ? null : rtOwner0._level.map);
                                        if (var593 >= 0 && var593 < var631.wid && var62 >= 0 && var62 < var631.hei) {
                                            var var642: Int = var631.collisions[var593 + var62 * var631.wid];
                                            if (var642 & 8 != 0) {
                                                if (var631.hasColl(var593, var62 + 1)) {
                                                    var rtIndex = var62 - 1;
                                                    var686 = var593 >= 0 && var593 < var631.wid && rtIndex >= 0 && rtIndex < var631.hei && var631.collisions[var593 + (rtIndex) * var631.wid] & 512 != 0;
                                                } else {
                                                    var686 = true;
                                                }
                                            } else {
                                                var686 = false;
                                            }
                                        } else {
                                            var686 = false;
                                        }
                                    } else {
                                        var686 = false;
                                    }
                                } else {
                                    var686 = true;
                                }
                                var var696: Bool;
                                if (!var686) {
                                    var var688: LevelMap = (rtOwner0._level == null ? null : rtOwner0._level.map);
                                    var var690: Int = cast(rtLimit0, Int);
                                    var var693: Int = var593 + var62 * var688.wid;
                                    if (var693 >= var688.fastSpots.length) {
                                        var696 = false;
                                    } else {
                                        var fastSpots3: Array<SpotFlags>;
                                        var var699: SpotFlags = var688.fastSpots[var693];
                                        if (var699 != null && (var690 > 31 ? var699.high : var699.low) & 1 << var690 != 0) { var696 = true; } else { var696 = false; }
                                    }
                                } else {
                                    var696 = true;
                                }
                                if (!var696) {
                                    var476 = false;
                                    break;
                                }
                                var475 -= var471;
                                if (var475 < 0) {
                                    var62 += var63;
                                    var475 += var468;
                                }
                            }
                        }
                        var198 = var476;
                    }
                } else {
                    var var713: Int = var203;
                    var var714: Int = var216;
                    var var715: Int = var225;
                    var var716: Int = var238;
                    var var74: ((Int, Int) -> Bool) = (rtFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                    if (!(var74(var203, var216) && var74(var225, var238))) {
                        var198 = false;
                    } else {
                        var var720: Int = var238 - var216;
                        var var721: Int = var225 - var203;
                        var var723: Int = (var720 < 0 ? -var720 : var720);
                        var var725: Int = (var721 < 0 ? -var721 : var721);
                        var var726: Bool = var723 > var725;
                        if (var726) {
                            var713 = var216;
                            var714 = var203;
                            var715 = var238;
                            var716 = var225;
                        }
                        if (var715 < var713) {
                            var var727: Int = var713;
                            var713 = var715;
                            var715 = var727;
                            var var728: Int = var714;
                            var714 = var716;
                            var716 = var728;
                        }
                        var var729: Int = var715 - var713;
                        var var730: Int = var716 - var714;
                        var var734T: Int = (var730 < 0 ? -var730 : var730);
                        var var734: Int = Math.floor(var734T);
                        var var738: Int = Math.floor(var729 / 2.0);
                        var var739: Int = var714;
                        var var740: Int = (var714 < var716 ? 1 : -1);
                        var var741: Bool = true;
                        if (var726) {
                            for (var745 in var713...(var715 + 1)) {
                                var var746: Bool = var74(var739, var745);
                                if (!var746) {
                                    var741 = false;
                                    break;
                                }
                                var738 -= var734;
                                if (var738 < 0) {
                                    var739 += var740;
                                    var738 += var729;
                                }
                            }
                        } else {
                            for (var755 in var713...(var715 + 1)) {
                                var var756: Bool = var74(var755, var739);
                                if (!var756) {
                                    var741 = false;
                                    break;
                                }
                                var738 -= var734;
                                if (var738 < 0) {
                                    var739 += var740;
                                    var738 += var729;
                                }
                            }
                        }
                        var198 = var741;
                    }
                }
            }
        } else {
            var198 = false;
        }
        if (var198) {
            var cd3: tool.Cooldown = this.cd;
            cd3._setF(914358272, 99999.0 * this.cd.baseFps, false);
            var audioRecv = Audio.ME;
            var loader: hxd.res.Loader = hxd.Res.get_loader();
            audioRecv.playJingle((cast loader.loadCache("sfx/gpfeedback/prison_chestroom2.wav", hxd.res.Sound) : hxd.res.Sound), cast 2);
        }
        var gameHero3: en.Hero = this._level.game.hero;
        var var794: Float;
        if (gameHero3 == null) {
            var794 = 99999.0;
        } else {
            var roundtripScale:Float = 0.020833333333333332;
            var var804: Float = this.cx + this.xr - (gameHero3.cx + gameHero3.xr);
            var var818: Float = this.cy + this.yr - roundtripScale * this.hei - (gameHero3.cy + gameHero3.yr - roundtripScale * gameHero3.hei);
            var794 = var804 * var804 + var818 * var818;
        }
        var var869: Bool;
        if (var794 <= 100.0) {
            var gameHero4: en.Hero = this._level.game.hero;
            var var853: Bool;
            var rtFlag1:Bool = false;
            var rtLimit1:Null<Int> = null;
            var rtOwner1:Entity = this;
            if (Std.is(gameHero4, en.inter.Door) || Std.is(gameHero4, en.active.EtheralDoorSocle)) {
                var var833: LevelMap = (this._level == null ? null : this._level.map);
                var cx3: Int = gameHero4.cx;
                var cy3: Int = gameHero4.cy;
                var853 = var833.hasColl(cx3, cy3);
            } else {
                var853 = false;
            }
            if (var853) {
                var869 = super.sightCheckCase(gameHero4.cx - 1, gameHero4.cy, (null : Null<Int>)) || super.sightCheckCase(gameHero4.cx + 1, gameHero4.cy, (null : Null<Int>));
            } else {
                var var878: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                var var891: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                var var900: Int = Std.int((gameHero4.cx + gameHero4.xr) * 24.0 / 24.0);
                var var913: Int = Std.int(((gameHero4.cy + gameHero4.yr) * 24.0 - gameHero4.hei * 0.5) / 24.0);
                if (rtLimit1 != null) {
                    var var914: Int = var878;
                    var var915: Int = var891;
                    var var916: Int = var900;
                    var var917: Int = var913;
                    var var919: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                    var var955: LevelMap;
                    var var1010: Bool;
                    if (!(var878 >= 0 && var878 < var919.wid && var891 >= 0 && var891 < var919.hei) || var919.hasColl(var878, var891) && var919.collisions[var878 + var891 * var919.wid] & 4 == 0) {
                        if (rtFlag1) {
                            if ((this : Entity)._level == null) {
                                var955 = null;
                            } else {
                                var955 = (this : Entity)._level.map;
                            }
                            if (var878 >= 0 && var878 < var955.wid && var891 >= 0 && var891 < var955.hei) {
                                if (var955.collisions[var878 + var891 * var955.wid] & 8 != 0) {
                                    if (var955.hasColl(var878, var891 + 1)) {
                                        var rtIndex = var891 - 1;
                                        var1010 = var878 >= 0 && var878 < var955.wid && rtIndex >= 0 && rtIndex < var955.hei && var955.collisions[var878 + (rtIndex) * var955.wid] & 512 != 0;
                                    } else {
                                        var1010 = true;
                                    }
                                } else {
                                    var1010 = false;
                                }
                            } else {
                                var1010 = false;
                            }
                        } else {
                            var1010 = false;
                        }
                    } else {
                        var1010 = true;
                    }
                    var var1020: Bool;
                    if (!var1010) {
                        var var1012: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                        var var1014: Int = cast(rtLimit1, Int);
                        var var1017: Int = var878 + var891 * var1012.wid;
                        if (var1017 >= var1012.fastSpots.length) {
                            var1020 = false;
                        } else {
                            var var1023: SpotFlags = var1012.fastSpots[var1017];
                            if (var1023 != null && (var1014 > 31 ? var1023.high : var1023.low) & 1 << var1014 != 0) { var1020 = true; } else { var1020 = false; }
                        }
                    } else {
                        var1020 = true;
                    }
                    var var1147: Bool;
                    if (var1020) {
                        var var1033: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                        var var1069: LevelMap;
                        var var1124: Bool;
                        if (!(var900 >= 0 && var900 < var1033.wid && var913 >= 0 && var913 < var1033.hei) || var1033.hasColl(var900, var913) && var1033.collisions[var900 + var913 * var1033.wid] & 4 == 0) {
                            if (rtFlag1) {
                                if ((this : Entity)._level == null) {
                                    var1069 = null;
                                } else {
                                    var1069 = (this : Entity)._level.map;
                                }
                                if (var900 >= 0 && var900 < var1069.wid && var913 >= 0 && var913 < var1069.hei) {
                                    if (var1069.collisions[var900 + var913 * var1069.wid] & 8 != 0) {
                                        if (var1069.hasColl(var900, var913 + 1)) {
                                            var rtIndex = var913 - 1;
                                            var1124 = var900 >= 0 && var900 < var1069.wid && rtIndex >= 0 && rtIndex < var1069.hei && var1069.collisions[var900 + (rtIndex) * var1069.wid] & 512 != 0;
                                        } else {
                                            var1124 = true;
                                        }
                                    } else {
                                        var1124 = false;
                                    }
                                } else {
                                    var1124 = false;
                                }
                            } else {
                                var1124 = false;
                            }
                        } else {
                            var1124 = true;
                        }
                        var var1134: Bool;
                        if (!var1124) {
                            var var1126: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                            var var1128: Int = cast(rtLimit1, Int);
                            var var1131: Int = var900 + var913 * var1126.wid;
                            if (var1131 >= var1126.fastSpots.length) {
                                var1134 = false;
                            } else {
                                var var1137: SpotFlags = var1126.fastSpots[var1131];
                                if (var1137 != null && (var1128 > 31 ? var1137.high : var1137.low) & 1 << var1128 != 0) { var1134 = true; } else { var1134 = false; }
                            }
                        } else {
                            var1134 = true;
                        }
                        var1147 = !var1134;
                    } else {
                        var1147 = true;
                    }
                    if (var1147) {
                        var869 = false;
                    } else {
                        var var1150: Int = var913 - var891;
                        var var1151: Int = var900 - var878;
                        var var1153: Int = (var1150 < 0 ? -var1150 : var1150);
                        var var1155: Int = (var1151 < 0 ? -var1151 : var1151);
                        var var1156: Bool = var1153 > var1155;
                        if (var1156) {
                            var914 = var891;
                            var915 = var878;
                            var916 = var913;
                            var917 = var900;
                        }
                        if (var916 < var914) {
                            var var1157: Int = var914;
                            var914 = var916;
                            var916 = var1157;
                            var var1158: Int = var915;
                            var915 = var917;
                            var917 = var1158;
                        }
                        var var1159: Int = var916 - var914;
                        var var1160: Int = var917 - var915;
                        var var1164T: Int = (var1160 < 0 ? -var1160 : var1160);
                        var var1164: Int = Math.floor(var1164T);
                        var var1168: Int = Math.floor(var1159 / 2.0);
                        var var1169: Int = var915;
                        var var1170: Int = (var915 < var917 ? 1 : -1);
                        var var1171: Bool = true;
                        if (var1156) {
                            for (var1175 in var914...(var916 + 1)) {
                                var var1177: LevelMap = (rtOwner1._level == null ? null : rtOwner1._level.map);
                                var var1219: Array<Int>;
                                var var1268: Bool;
                                if (!(var1169 >= 0 && var1169 < var1177.wid && var1175 >= 0 && var1175 < var1177.hei) || (var1169 >= 0 && var1169 < var1177.wid && var1175 >= 0 && var1175 < var1177.hei ? var1177.collisions[var1169 + var1175 * var1177.wid] & 1 != 0 : true) && var1177.collisions[var1169 + var1175 * var1177.wid] & 4 == 0) {
                                    if (rtFlag1) {
                                        var var1213: LevelMap = (rtOwner1._level == null ? null : rtOwner1._level.map);
                                        if (var1169 >= 0 && var1169 < var1213.wid && var1175 >= 0 && var1175 < var1213.hei) {
                                            var var1224: Int = var1213.collisions[var1169 + var1175 * var1213.wid];
                                            if (var1224 & 8 != 0) {
                                                if (var1213.hasColl(var1169, var1175 + 1)) {
                                                    var rtIndex = var1175 - 1;
                                                    var1268 = var1169 >= 0 && var1169 < var1213.wid && rtIndex >= 0 && rtIndex < var1213.hei && var1213.collisions[var1169 + (rtIndex) * var1213.wid] & 512 != 0;
                                                } else {
                                                    var1268 = true;
                                                }
                                            } else {
                                                var1268 = false;
                                            }
                                        } else {
                                            var1268 = false;
                                        }
                                    } else {
                                        var1268 = false;
                                    }
                                } else {
                                    var1268 = true;
                                }
                                var var89: Bool;
                                if (!var1268) {
                                    var var1270: LevelMap = (rtOwner1._level == null ? null : rtOwner1._level.map);
                                    var var1272: Int = cast(rtLimit1, Int);
                                    var var1275: Int = var1169 + var1175 * var1270.wid;
                                    if (var1275 >= var1270.fastSpots.length) {
                                        var89 = false;
                                    } else {
                                        var fastSpots4: Array<SpotFlags>;
                                        var var1280: SpotFlags = var1270.fastSpots[var1275];
                                        if (var1280 != null && (var1272 > 31 ? var1280.high : var1280.low) & 1 << var1272 != 0) { var89 = true; } else { var89 = false; }
                                    }
                                } else {
                                    var89 = true;
                                }
                                if (!var89) {
                                    var1171 = false;
                                    break;
                                }
                                var1168 -= var1164;
                                if (var1168 < 0) {
                                    var1169 += var1170;
                                    var1168 += var1159;
                                }
                            }
                        } else {
                            for (var1297 in var914...(var916 + 1)) {
                                var var1299: LevelMap = (rtOwner1._level == null ? null : rtOwner1._level.map);
                                var var1341: Array<Int>;
                                var var1390: Bool;
                                if (!(var1297 >= 0 && var1297 < var1299.wid && var1169 >= 0 && var1169 < var1299.hei) || (var1297 >= 0 && var1297 < var1299.wid && var1169 >= 0 && var1169 < var1299.hei ? var1299.collisions[var1297 + var1169 * var1299.wid] & 1 != 0 : true) && var1299.collisions[var1297 + var1169 * var1299.wid] & 4 == 0) {
                                    if (rtFlag1) {
                                        var var1335: LevelMap = (rtOwner1._level == null ? null : rtOwner1._level.map);
                                        if (var1297 >= 0 && var1297 < var1335.wid && var1169 >= 0 && var1169 < var1335.hei) {
                                            var var1346: Int = var1335.collisions[var1297 + var1169 * var1335.wid];
                                            if (var1346 & 8 != 0) {
                                                if (var1335.hasColl(var1297, var1169 + 1)) {
                                                    var rtIndex = var1169 - 1;
                                                    var1390 = var1297 >= 0 && var1297 < var1335.wid && rtIndex >= 0 && rtIndex < var1335.hei && var1335.collisions[var1297 + (rtIndex) * var1335.wid] & 512 != 0;
                                                } else {
                                                    var1390 = true;
                                                }
                                            } else {
                                                var1390 = false;
                                            }
                                        } else {
                                            var1390 = false;
                                        }
                                    } else {
                                        var1390 = false;
                                    }
                                } else {
                                    var1390 = true;
                                }
                                var var1400: Bool;
                                if (!var1390) {
                                    var var1392: LevelMap = (rtOwner1._level == null ? null : rtOwner1._level.map);
                                    var var1394: Int = cast(rtLimit1, Int);
                                    var var1397: Int = var1297 + var1169 * var1392.wid;
                                    if (var1397 >= var1392.fastSpots.length) {
                                        var1400 = false;
                                    } else {
                                        var fastSpots5: Array<SpotFlags>;
                                        var var1403: SpotFlags = var1392.fastSpots[var1397];
                                        if (var1403 != null && (var1394 > 31 ? var1403.high : var1403.low) & 1 << var1394 != 0) { var1400 = true; } else { var1400 = false; }
                                    }
                                } else {
                                    var1400 = true;
                                }
                                if (!var1400) {
                                    var1171 = false;
                                    break;
                                }
                                var1168 -= var1164;
                                if (var1168 < 0) {
                                    var1169 += var1170;
                                    var1168 += var1159;
                                }
                            }
                        }
                        var869 = var1171;
                    }
                } else {
                    var var1417: Int = var878;
                    var var1418: Int = var891;
                    var var1419: Int = var900;
                    var var1420: Int = var913;
                    var var1421: ((Int, Int) -> Bool) = (rtFlag1 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                    if (!(var1421(var878, var891) && var1421(var900, var913))) {
                        var869 = false;
                    } else {
                        var var1425: Int = var913 - var891;
                        var var1426: Int = var900 - var878;
                        var var1428: Int = (var1425 < 0 ? -var1425 : var1425);
                        var var1430: Int = (var1426 < 0 ? -var1426 : var1426);
                        var var1431: Bool = var1428 > var1430;
                        if (var1431) {
                            var1417 = var891;
                            var1418 = var878;
                            var1419 = var913;
                            var1420 = var900;
                        }
                        if (var1419 < var1417) {
                            var var1432: Int = var1417;
                            var1417 = var1419;
                            var1419 = var1432;
                            var var1433: Int = var1418;
                            var1418 = var1420;
                            var1420 = var1433;
                        }
                        var var1434: Int = var1419 - var1417;
                        var var1435: Int = var1420 - var1418;
                        var var1439T: Int = (var1435 < 0 ? -var1435 : var1435);
                        var var1439: Int = Math.floor(var1439T);
                        var var1443: Int = Math.floor(var1434 / 2.0);
                        var var1444: Int = var1418;
                        var var1445: Int = (var1418 < var1420 ? 1 : -1);
                        var var1446: Bool = true;
                        if (var1431) {
                            for (var1450 in var1417...(var1419 + 1)) {
                                var var1451: Bool = var1421(var1444, var1450);
                                if (!var1451) {
                                    var1446 = false;
                                    break;
                                }
                                var1443 -= var1439;
                                if (var1443 < 0) {
                                    var1444 += var1445;
                                    var1443 += var1434;
                                }
                            }
                        } else {
                            for (var1460 in var1417...(var1419 + 1)) {
                                var var1461: Bool = var1421(var1460, var1444);
                                if (!var1461) {
                                    var1446 = false;
                                    break;
                                }
                                var1443 -= var1439;
                                if (var1443 < 0) {
                                    var1444 += var1445;
                                    var1443 += var1434;
                                }
                            }
                        }
                        var869 = var1446;
                    }
                }
            }
        } else {
            var869 = false;
        }
        if (var869 && !this.isFocused && !this.isOpen) {
            var viewport2: Viewport = this._level.viewport;
            var tw2: Tweenie = viewport2.tw;
            tw2.create_(function(): Dynamic { return viewport2.zoom; }, function(var1: Dynamic): Void { viewport2.set_zoom(cast(var1, Float)); }, null, 1.25, null, 500.0).update(viewport2.updateSizes);
            this.isFocused = true;
        } else {
            var gameHero5: en.Hero = this._level.game.hero;
            var var1479: Float;
            if (gameHero5 == null) {
                var1479 = 99999.0;
            } else {
                var roundtripScale:Float = 0.020833333333333332;
                var var1489: Float = this.cx + this.xr - (gameHero5.cx + gameHero5.xr);
                var var1503: Float = this.cy + this.yr - roundtripScale * this.hei - (gameHero5.cy + gameHero5.yr - roundtripScale * gameHero5.hei);
                var1479 = var1489 * var1489 + var1503 * var1503;
            }
            var var2153: Bool;
            if (!(100.0 < var1479)) {
                var gameHero6: en.Hero = this._level.game.hero;
                var var1538: Bool;
                var rtFlag2:Bool = false;
                var rtLimit2:Null<Int> = null;
                var rtOwner2:Entity = this;
                if (Std.is(gameHero6, en.inter.Door) || Std.is(gameHero6, en.active.EtheralDoorSocle)) {
                    var var1518: LevelMap = (this._level == null ? null : this._level.map);
                    var cx4: Int = gameHero6.cx;
                    var cy4: Int = gameHero6.cy;
                    var1538 = var1518.hasColl(cx4, cy4);
                } else {
                    var1538 = false;
                }
                var var1554: Bool;
                if (var1538) {
                    var1554 = super.sightCheckCase(gameHero6.cx - 1, gameHero6.cy, (null : Null<Int>)) || super.sightCheckCase(gameHero6.cx + 1, gameHero6.cy, (null : Null<Int>));
                } else {
                    var var1563: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                    var var1576: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                    var var1585: Int = Std.int((gameHero6.cx + gameHero6.xr) * 24.0 / 24.0);
                    var var1598: Int = Std.int(((gameHero6.cy + gameHero6.yr) * 24.0 - gameHero6.hei * 0.5) / 24.0);
                    if (rtLimit2 != null) {
                        var var1599: Int = var1563;
                        var var1600: Int = var1576;
                        var var1601: Int = var1585;
                        var var1602: Int = var1598;
                        var var1604: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                        var var1640: LevelMap;
                        var var1695: Bool;
                        if (!(var1563 >= 0 && var1563 < var1604.wid && var1576 >= 0 && var1576 < var1604.hei) || var1604.hasColl(var1563, var1576) && var1604.collisions[var1563 + var1576 * var1604.wid] & 4 == 0) {
                            if (rtFlag2) {
                                if ((this : Entity)._level == null) {
                                    var1640 = null;
                                } else {
                                    var1640 = (this : Entity)._level.map;
                                }
                                if (var1563 >= 0 && var1563 < var1640.wid && var1576 >= 0 && var1576 < var1640.hei) {
                                    if (var1640.collisions[var1563 + var1576 * var1640.wid] & 8 != 0) {
                                        if (var1640.hasColl(var1563, var1576 + 1)) {
                                            var rtIndex = var1576 - 1;
                                            var1695 = var1563 >= 0 && var1563 < var1640.wid && rtIndex >= 0 && rtIndex < var1640.hei && var1640.collisions[var1563 + (rtIndex) * var1640.wid] & 512 != 0;
                                        } else {
                                            var1695 = true;
                                        }
                                    } else {
                                        var1695 = false;
                                    }
                                } else {
                                    var1695 = false;
                                }
                            } else {
                                var1695 = false;
                            }
                        } else {
                            var1695 = true;
                        }
                        var var1705: Bool;
                        if (!var1695) {
                            var var1697: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                            var var1699: Int = cast(rtLimit2, Int);
                            var var1702: Int = var1563 + var1576 * var1697.wid;
                            if (var1702 >= var1697.fastSpots.length) {
                                var1705 = false;
                            } else {
                                var var1708: SpotFlags = var1697.fastSpots[var1702];
                                if (var1708 != null && (var1699 > 31 ? var1708.high : var1708.low) & 1 << var1699 != 0) { var1705 = true; } else { var1705 = false; }
                            }
                        } else {
                            var1705 = true;
                        }
                        var var1832: Bool;
                        if (var1705) {
                            var var1718: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                            var var1754: LevelMap;
                            var var1809: Bool;
                            if (!(var1585 >= 0 && var1585 < var1718.wid && var1598 >= 0 && var1598 < var1718.hei) || var1718.hasColl(var1585, var1598) && var1718.collisions[var1585 + var1598 * var1718.wid] & 4 == 0) {
                                if (rtFlag2) {
                                    if ((this : Entity)._level == null) {
                                        var1754 = null;
                                    } else {
                                        var1754 = (this : Entity)._level.map;
                                    }
                                    if (var1585 >= 0 && var1585 < var1754.wid && var1598 >= 0 && var1598 < var1754.hei) {
                                        if (var1754.collisions[var1585 + var1598 * var1754.wid] & 8 != 0) {
                                            if (var1754.hasColl(var1585, var1598 + 1)) {
                                                var rtIndex = var1598 - 1;
                                                var1809 = var1585 >= 0 && var1585 < var1754.wid && rtIndex >= 0 && rtIndex < var1754.hei && var1754.collisions[var1585 + (rtIndex) * var1754.wid] & 512 != 0;
                                            } else {
                                                var1809 = true;
                                            }
                                        } else {
                                            var1809 = false;
                                        }
                                    } else {
                                        var1809 = false;
                                    }
                                } else {
                                    var1809 = false;
                                }
                            } else {
                                var1809 = true;
                            }
                            var var1819: Bool;
                            if (!var1809) {
                                var var1811: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                                var var1813: Int = cast(rtLimit2, Int);
                                var var1816: Int = var1585 + var1598 * var1811.wid;
                                if (var1816 >= var1811.fastSpots.length) {
                                    var1819 = false;
                                } else {
                                    var var1822: SpotFlags = var1811.fastSpots[var1816];
                                    if (var1822 != null && (var1813 > 31 ? var1822.high : var1822.low) & 1 << var1813 != 0) { var1819 = true; } else { var1819 = false; }
                                }
                            } else {
                                var1819 = true;
                            }
                            var1832 = !var1819;
                        } else {
                            var1832 = true;
                        }
                        if (var1832) {
                            var1554 = false;
                        } else {
                            var var1835: Int = var1598 - var1576;
                            var var1836: Int = var1585 - var1563;
                            var var1838: Int = (var1835 < 0 ? -var1835 : var1835);
                            var var1840: Int = (var1836 < 0 ? -var1836 : var1836);
                            var var1841: Bool = var1838 > var1840;
                            if (var1841) {
                                var1599 = var1576;
                                var1600 = var1563;
                                var1601 = var1598;
                                var1602 = var1585;
                            }
                            if (var1601 < var1599) {
                                var var1842: Int = var1599;
                                var1599 = var1601;
                                var1601 = var1842;
                                var var1843: Int = var1600;
                                var1600 = var1602;
                                var1602 = var1843;
                            }
                            var var1844: Int = var1601 - var1599;
                            var var1845: Int = var1602 - var1600;
                            var var1849T: Int = (var1845 < 0 ? -var1845 : var1845);
                            var var1849: Int = Math.floor(var1849T);
                            var var1853: Int = Math.floor(var1844 / 2.0);
                            var var1854: Int = var1600;
                            var var1855: Int = (var1600 < var1602 ? 1 : -1);
                            var var1856: Bool = true;
                            if (var1841) {
                                for (var1860 in var1599...(var1601 + 1)) {
                                    var var1862: LevelMap = (rtOwner2._level == null ? null : rtOwner2._level.map);
                                    var var1904: Array<Int>;
                                    var var1953: Bool;
                                    if (!(var1854 >= 0 && var1854 < var1862.wid && var1860 >= 0 && var1860 < var1862.hei) || (var1854 >= 0 && var1854 < var1862.wid && var1860 >= 0 && var1860 < var1862.hei ? var1862.collisions[var1854 + var1860 * var1862.wid] & 1 != 0 : true) && var1862.collisions[var1854 + var1860 * var1862.wid] & 4 == 0) {
                                        if (rtFlag2) {
                                            var var1898: LevelMap = (rtOwner2._level == null ? null : rtOwner2._level.map);
                                            if (var1854 >= 0 && var1854 < var1898.wid && var1860 >= 0 && var1860 < var1898.hei) {
                                                var var1909: Int = var1898.collisions[var1854 + var1860 * var1898.wid];
                                                if (var1909 & 8 != 0) {
                                                    if (var1898.hasColl(var1854, var1860 + 1)) {
                                                        var rtIndex = var1860 - 1;
                                                        var1953 = var1854 >= 0 && var1854 < var1898.wid && rtIndex >= 0 && rtIndex < var1898.hei && var1898.collisions[var1854 + (rtIndex) * var1898.wid] & 512 != 0;
                                                    } else {
                                                        var1953 = true;
                                                    }
                                                } else {
                                                    var1953 = false;
                                                }
                                            } else {
                                                var1953 = false;
                                            }
                                        } else {
                                            var1953 = false;
                                        }
                                    } else {
                                        var1953 = true;
                                    }
                                    var var103: Bool;
                                    if (!var1953) {
                                        var var1955: LevelMap = (rtOwner2._level == null ? null : rtOwner2._level.map);
                                        var var1957: Int = cast(rtLimit2, Int);
                                        var var1960: Int = var1854 + var1860 * var1955.wid;
                                        if (var1960 >= var1955.fastSpots.length) {
                                            var103 = false;
                                        } else {
                                            var fastSpots6: Array<SpotFlags>;
                                            var var1965: SpotFlags = var1955.fastSpots[var1960];
                                            if (var1965 != null && (var1957 > 31 ? var1965.high : var1965.low) & 1 << var1957 != 0) { var103 = true; } else { var103 = false; }
                                        }
                                    } else {
                                        var103 = true;
                                    }
                                    if (!var103) {
                                        var1856 = false;
                                        break;
                                    }
                                    var1853 -= var1849;
                                    if (var1853 < 0) {
                                        var1854 += var1855;
                                        var1853 += var1844;
                                    }
                                }
                            } else {
                                for (var1982 in var1599...(var1601 + 1)) {
                                    var var1984: LevelMap = (rtOwner2._level == null ? null : rtOwner2._level.map);
                                    var var2026: Array<Int>;
                                    var var2075: Bool;
                                    if (!(var1982 >= 0 && var1982 < var1984.wid && var1854 >= 0 && var1854 < var1984.hei) || (var1982 >= 0 && var1982 < var1984.wid && var1854 >= 0 && var1854 < var1984.hei ? var1984.collisions[var1982 + var1854 * var1984.wid] & 1 != 0 : true) && var1984.collisions[var1982 + var1854 * var1984.wid] & 4 == 0) {
                                        if (rtFlag2) {
                                            var var2020: LevelMap = (rtOwner2._level == null ? null : rtOwner2._level.map);
                                            if (var1982 >= 0 && var1982 < var2020.wid && var1854 >= 0 && var1854 < var2020.hei) {
                                                var var2031: Int = var2020.collisions[var1982 + var1854 * var2020.wid];
                                                if (var2031 & 8 != 0) {
                                                    if (var2020.hasColl(var1982, var1854 + 1)) {
                                                        var rtIndex = var1854 - 1;
                                                        var2075 = var1982 >= 0 && var1982 < var2020.wid && rtIndex >= 0 && rtIndex < var2020.hei && var2020.collisions[var1982 + (rtIndex) * var2020.wid] & 512 != 0;
                                                    } else {
                                                        var2075 = true;
                                                    }
                                                } else {
                                                    var2075 = false;
                                                }
                                            } else {
                                                var2075 = false;
                                            }
                                        } else {
                                            var2075 = false;
                                        }
                                    } else {
                                        var2075 = true;
                                    }
                                    var var2085: Bool;
                                    if (!var2075) {
                                        var var2077: LevelMap = (rtOwner2._level == null ? null : rtOwner2._level.map);
                                        var var2079: Int = cast(rtLimit2, Int);
                                        var var2082: Int = var1982 + var1854 * var2077.wid;
                                        if (var2082 >= var2077.fastSpots.length) {
                                            var2085 = false;
                                        } else {
                                            var fastSpots7: Array<SpotFlags>;
                                            var var2088: SpotFlags = var2077.fastSpots[var2082];
                                            if (var2088 != null && (var2079 > 31 ? var2088.high : var2088.low) & 1 << var2079 != 0) { var2085 = true; } else { var2085 = false; }
                                        }
                                    } else {
                                        var2085 = true;
                                    }
                                    if (!var2085) {
                                        var1856 = false;
                                        break;
                                    }
                                    var1853 -= var1849;
                                    if (var1853 < 0) {
                                        var1854 += var1855;
                                        var1853 += var1844;
                                    }
                                }
                            }
                            var1554 = var1856;
                        }
                    } else {
                        var var2102: Int = var1563;
                        var var2103: Int = var1576;
                        var var2104: Int = var1585;
                        var var2105: Int = var1598;
                        var var2106: ((Int, Int) -> Bool) = (rtFlag2 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                        if (!(var2106(var1563, var1576) && var2106(var1585, var1598))) {
                            var1554 = false;
                        } else {
                            var var2110: Int = var1598 - var1576;
                            var var2111: Int = var1585 - var1563;
                            var var2113: Int = (var2110 < 0 ? -var2110 : var2110);
                            var var2115: Int = (var2111 < 0 ? -var2111 : var2111);
                            var var2116: Bool = var2113 > var2115;
                            if (var2116) {
                                var2102 = var1576;
                                var2103 = var1563;
                                var2104 = var1598;
                                var2105 = var1585;
                            }
                            if (var2104 < var2102) {
                                var var2117: Int = var2102;
                                var2102 = var2104;
                                var2104 = var2117;
                                var var2118: Int = var2103;
                                var2103 = var2105;
                                var2105 = var2118;
                            }
                            var var2119: Int = var2104 - var2102;
                            var var2120: Int = var2105 - var2103;
                            var var2124T: Int = (var2120 < 0 ? -var2120 : var2120);
                            var var2124: Int = Math.floor(var2124T);
                            var var2128: Int = Math.floor(var2119 / 2.0);
                            var var2129: Int = var2103;
                            var var2130: Int = (var2103 < var2105 ? 1 : -1);
                            var var2131: Bool = true;
                            if (var2116) {
                                for (var2135 in var2102...(var2104 + 1)) {
                                    var var2136: Bool = var2106(var2129, var2135);
                                    if (!var2136) {
                                        var2131 = false;
                                        break;
                                    }
                                    var2128 -= var2124;
                                    if (var2128 < 0) {
                                        var2129 += var2130;
                                        var2128 += var2119;
                                    }
                                }
                            } else {
                                for (var2145 in var2102...(var2104 + 1)) {
                                    var var2146: Bool = var2106(var2145, var2129);
                                    if (!var2146) {
                                        var2131 = false;
                                        break;
                                    }
                                    var2128 -= var2124;
                                    if (var2128 < 0) {
                                        var2129 += var2130;
                                        var2128 += var2119;
                                    }
                                }
                            }
                            var1554 = var2131;
                        }
                    }
                }
                var2153 = !var1554;
            } else {
                var2153 = true;
            }
            if (var2153 && this.isFocused) {
                var viewport3: Viewport = this._level.viewport;
                var tw3: Tweenie = viewport3.tw;
                tw3.create_(function(): Dynamic { return viewport3.zoom; }, function(var1: Dynamic): Void { viewport3.set_zoom(cast(var1, Float)); }, null, 1.0, null, 500.0).update(viewport3.updateSizes);
                this.isFocused = false;
            }
        }
    }

    public function open(hero: en.Hero): Void {
        if (this.isOpen) {
            return;
        }
        this.isOpen = true;
        var popDir: Int = -1;
        this.dx = -popDir * 0.25;
        this.dy = -0.1;
        var var9: Null<Float> = 0.3;
        var var10: Null<Float> = 0.6;
        if (var10 == null) {
            var10 = 0.1;
        }
        if (var9 == null) {
            var9 = 0.35;
        }
        this._level.fx.customMask(8936388, cast(var9, Float), 0.04, cast(var10, Float), cast(var10, Float) * 1.5, null);
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(855638016, 1.6 * this.cd.baseFps, false);
        this.delayer.addS(null, function() {
            FlashLight.create(this._level, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 49151, 240.0, cast 1, cast 2, null);
        }, 0.2);
        var viewport2: Viewport = this._level.viewport;
        var tw2: Tweenie = viewport2.tw;
        tw2.create_(function(): Dynamic { return viewport2.zoom; }, function(var1: Dynamic): Void { viewport2.set_zoom(cast(var1, Float)); }, null, 1.0, null, 500.0).update(viewport2.updateSizes);
        this.isFocused = false;
        this.chestOpenTop.alpha = 1.0;
        var spr2: HSprite = this.spr;
        spr2.set(null, "U28Bank/chestBankOpenBottom");
        var audioRecv = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        audioRecv.playEventAt((cast loader.loadCache("sfx/inter/chest_open1.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, null, null, null);
        this.minimapTracking();
    }

    public override function setDepth(layer: Int): Void {
        super.setDepth(layer);
        this._level.scroller.addChildAt(this.rockFront, layer);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.BankEntrance.__eclids;
    }

    public override function getCLID(): Int {
        return en.inter.BankEntrance.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var var3: Int = (this.isOpen ? 1 : 0);
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
            (@:privateAccess out2.__expand(0));
        }
        var b2: hl.Bytes = (@:privateAccess out2.b);
        var pos2: Int = (@:privateAccess out2.pos);
        @:privateAccess out2.pos = pos2 + 1;
        b2[pos2] = var3;
        var var14: Int = (this.isFocused ? 1 : 0);
        var out3: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
            (@:privateAccess out3.__expand(0));
        }
        var b3: hl.Bytes = (@:privateAccess out3.b);
        var pos3: Int = (@:privateAccess out3.pos);
        @:privateAccess out3.pos = pos3 + 1;
        b3[pos3] = var14;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("isOpen");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("isFocused");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.inter.BankEntrance.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.isOpen = false;
        this.glowT = 0.0;
        this.isLock = true;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        this.isOpen = __ctx.input.get(__ctx.inPos++) != 0;
        this.isFocused = __ctx.input.get(__ctx.inPos++) != 0;
    }
}
