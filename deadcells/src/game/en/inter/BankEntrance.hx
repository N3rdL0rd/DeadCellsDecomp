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
        var var75: LevelMap;
        var pivot8: SpritePivot;
        var lib3: SpriteLib;
        var groupName2: String;
        var var83: LibGroup;
        var lib2: SpriteLib;
        var groupName3: String;
        var var319: LibGroup;
        var var88: FrameData;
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
        var hSprite: HSprite = new HSprite(Assets.common, "chestBasicRockBack", var3, null);
        if (null != null) {
            null.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var5, Float);
        pivot2.centerFactorY = cast(var6, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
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
        var hSprite2: HSprite = new HSprite(Assets.gameElements, "chestBankOpenTop", var118, null);
        if (null != null) {
            null.addChild(hSprite2);
        }
        var pivot3: SpritePivot = hSprite2.pivot;
        pivot3.centerFactorX = cast(var120, Float);
        pivot3.centerFactorY = cast(var122, Float);
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        if (null != null) {
            hSprite2.smooth = null;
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
        var hSprite3: HSprite = new HSprite(Assets.common, "chestBasicRockFront", var150, null);
        if (null != null) {
            null.addChild(hSprite3);
        }
        var pivot4: SpritePivot = hSprite3.pivot;
        pivot4.centerFactorX = cast(var152, Float);
        pivot4.centerFactorY = cast(var41, Float);
        pivot4.usingFactor = true;
        pivot4.isUndefined = false;
        if (null != null) {
            hSprite3.smooth = null;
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
        var hSprite4: HSprite = new HSprite(Assets.gameElements, "U28Bank/chestBankRune", var211, null);
        if (null != null) {
            null.addChild(hSprite4);
        }
        var pivot5: SpritePivot = hSprite4.pivot;
        pivot5.centerFactorX = cast(var213, Float);
        pivot5.centerFactorY = cast(var48, Float);
        pivot5.usingFactor = true;
        pivot5.isUndefined = false;
        if (null != null) {
            hSprite4.smooth = null;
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
        var hSprite5: HSprite = new HSprite(Assets.gameElements, "U28Bank/chestBankRuneGlow", var233, null);
        if (null != null) {
            null.addChild(hSprite5);
        }
        var pivot6: SpritePivot = hSprite5.pivot;
        pivot6.centerFactorX = cast(var235, Float);
        pivot6.centerFactorY = cast(var54, Float);
        pivot6.usingFactor = true;
        pivot6.isUndefined = false;
        if (null != null) {
            hSprite5.smooth = null;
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
        if (this._level == null) {
            var75 = null;
        } else {
            var75 = this._level.map;
        }
        var var285: Float = var75.getCeilY(this.cx, this.cy, null, null) - 1.5;
        this.godRays.y = var285 * 24.0;
        this.godRays.a = 1.0;
        if (this.isOpen) {
            var spr2: HSprite = this.spr;
            if (null != null) {
                if (null.pages == null || null.pages.length == 0) {
                    throw "sprite sheet has no backing texture, please generate one";
                }
                if (spr2.allocated && spr2.lib != null) {
                    spr2.lib.removeChild(spr2);
                }
                spr2.lib = null;
                if (spr2.allocated) {
                    spr2.lib.addChild(spr2);
                }
                if (spr2.pivot.isUndefined) {
                    pivot8 = spr2.pivot;
                    pivot8.centerFactorX = spr2.lib.defaultCenterX;
                    pivot8.centerFactorY = spr2.lib.defaultCenterY;
                    pivot8.usingFactor = true;
                    pivot8.isUndefined = false;
                }
            }
            if (spr2.groupName != "U28Bank/chestBankOpenBottom") {
                spr2.groupName = "U28Bank/chestBankOpenBottom";
            }
            if (!spr2.destroyed && spr2.lib != null && spr2.groupName != null) {
                lib3 = spr2.lib;
                groupName2 = spr2.groupName;
                if (groupName2 == null) {
                    var83 = lib3.currentGroup;
                } else {
                    var83 = lib3.groups.get(groupName2);
                }
                spr2.group = var83;
                lib2 = spr2.lib;
                groupName3 = spr2.groupName;
                if (groupName3 == null) {
                    var319 = lib2.currentGroup;
                } else {
                    var319 = lib2.groups.get(groupName3);
                }
                if (var319 == null) {
                    var88 = null;
                } else {
                    var88 = var319.frames[0];
                }
                spr2.frameData = var88;
                if (spr2.frameData == null) {
                    throw 'Unknown frame: ${spr2.groupName}(${0})';
                }
                if (spr2.rawTile == null) {
                    spr2.rawTile = spr2.lib.pages[spr2.frameData.page].clone();
                } else {
                    spr2.rawTile.setTexture(spr2.lib.pages[spr2.frameData.page].innerTex);
                }
                if (spr2.lastPage != spr2.frameData.page && spr2.onPageChange != null) {
                    spr2.onPageChange();
                }
                spr2.lastPage = spr2.frameData.page;
                spr2.setFrame(0);
            } else {
                spr2.setEmptyTexture();
            }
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
        var byCd: tool.Cooldown;
        var byCd2: tool.Cooldown;
        var get2: tool.Cooldown.CdInst;
        var var20: Float;
        var var58: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var97: Int;
        var lvl: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<Dynamic>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<Dynamic>; var name: String; var nextLevels: Array<Dynamic>; var parallax: Array<Dynamic>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<Dynamic>; var specificSubBiome: Array<Dynamic>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; };
        var lvlWorldDepth: Int;
        var levelById: haxe.ds.StringMap<Dynamic>;
        var map2: LevelMap;
        var id2: String;
        var get4: Dynamic;
        var var39: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<Dynamic>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<Dynamic>; var name: String; var nextLevels: Array<Dynamic>; var parallax: Array<Dynamic>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<Dynamic>; var specificSubBiome: Array<Dynamic>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; };
        var worldDepth2: Int;
        var var43: User;
        super.onActivate(by, lp);
        if (this.isLock) {
            var var45: String = GetText.inlineL113(Lang.t, "Cette porte s'ouvrira à la fin des votes en cours.", null);
            if (by.life > 0 && !by.destroyed) {
                by.say(var45, null, null, null);
                if (by.lastSay != null) {
                    byCd = by.cd;
                    byCd2 = by.cd;
                    get2 = by.cd.fastCheck.get(226492416);
                    if (get2 == null) {
                        var20 = 0.0;
                    } else {
                        var20 = get2.frames;
                    }
                    var58 = Math.ffloor(var20 / by.cd.baseFps * 0.7 * byCd2.baseFps * 1000.0) / 1000.0;
                    get3 = byCd.fastCheck.get(226492416);
                    if (get3 == null || var58 >= get3.frames || !false) {
                        if (var58 <= 0.0 && get3 != null) {
                            if (get3 != null) {
                                byCd.cdList.remove(get3);
                                get3.frames = 0.0;
                                byCd.fastCheck.remove(get3.k);
                            }
                        } else {
                            if (get3 != null) {
                                get3.frames = var58;
                            } else {
                                cdInst = new tool.Cooldown.CdInst(226492416, var58);
                                byCd.fastCheck.set(226492416, cdInst);
                                byCd.cdList.push(cdInst);
                            }
                        }
                    }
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
                var levelAll: Array<{ var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<Dynamic>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<Dynamic>; var name: String; var nextLevels: Array<Dynamic>; var parallax: Array<Dynamic>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<Dynamic>; var specificSubBiome: Array<Dynamic>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }> = (cast (Data.level.all));
                var var96: Int = 0;
                while (true) {
                    if (var96 >= levelAll.length) {
                        break;
                    }
                    var97 = var96;
                    var96++;
                    lvl = levelAll[var97];
                    lvlWorldDepth = lvl.worldDepth;
                    levelById = Data.level.byId;
                    map2 = this._level.map;
                    id2 = map2.id;
                    get4 = levelById.get(map2.id);
                    var39 = get4;
                    worldDepth2 = var39.worldDepth;
                    if (lvlWorldDepth == var39.worldDepth + 1 && lvl.group == 0) {
                        if (this._level == null) {
                            var43 = null;
                        } else {
                            var43 = this._level.game.user;
                        }
                        if (var43.userStats.hasSeenLevel(lvl.id)) {
                            if (this._level.game.data.bankReplacedLevel != null) {
                                if (this._level.game.data.bankReplacedLevel != null) {
                                    if ((cast Data.level.byId.get(this._level.game.data.bankReplacedLevel) : { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<Dynamic>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<Dynamic>; var name: String; var nextLevels: Array<Dynamic>; var parallax: Array<Dynamic>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<Dynamic>; var specificSubBiome: Array<Dynamic>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }).tripleUps >= lvl.tripleUps) {
                                        if (this._level.game.data.bankReplacedLevel == null || lvl.tripleUps != (cast Data.level.byId.get(this._level.game.data.bankReplacedLevel) : { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<Dynamic>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<Dynamic>; var name: String; var nextLevels: Array<Dynamic>; var parallax: Array<Dynamic>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<Dynamic>; var specificSubBiome: Array<Dynamic>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }).tripleUps) {
                                            continue;
                                        }
                                        if ((cast Data.level.byId.get(this._level.game.data.bankReplacedLevel) : { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<Dynamic>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<Dynamic>; var name: String; var nextLevels: Array<Dynamic>; var parallax: Array<Dynamic>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<Dynamic>; var specificSubBiome: Array<Dynamic>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }).baseLootLevel >= lvl.baseLootLevel) {
                                            continue;
                                        }
                                    }
                                } else {
                                    if (this._level.game.data.bankReplacedLevel == null || lvl.tripleUps != (cast Data.level.byId.get(this._level.game.data.bankReplacedLevel) : { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<Dynamic>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<Dynamic>; var name: String; var nextLevels: Array<Dynamic>; var parallax: Array<Dynamic>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<Dynamic>; var specificSubBiome: Array<Dynamic>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }).tripleUps) {
                                        continue;
                                    }
                                    if ((cast Data.level.byId.get(this._level.game.data.bankReplacedLevel) : { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<Dynamic>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<Dynamic>; var name: String; var nextLevels: Array<Dynamic>; var parallax: Array<Dynamic>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<Dynamic>; var specificSubBiome: Array<Dynamic>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }).baseLootLevel >= lvl.baseLootLevel) {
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
        var var12: Float;
        var var39: Float;
        var var46: Float;
        var var59: Float;
        var var66: Float;
        var var30: Bool;
        var var167: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var239: Bool;
        var var214: Bool;
        var var219: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var godRays2: HSpriteBE;
        var godRaysA: Float;
        super.postUpdate();
        var d: Float = 99999.0;
        for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 60929) : Array<en.Hero>)) {
            if (e == null) {
                var12 = 99999.0;
            } else {
                if (e == null) {
                    var39 = 99999.0;
                } else {
                    var46 = this.cx + this.xr - (e.cx + e.xr);
                    var59 = this.cy + this.yr - 0.020833333333333332 * this.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                    var39 = var46 * var46 + var59 * var59;
                }
                var12 = Math.sqrt(var39);
            }
            if (d < var12 - 1.0) {
                var66 = d;
            } else {
                var66 = var12 - 1.0;
            }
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
            var cd2: tool.Cooldown = this.cd;
            var var159: Float = (0.1 + Math.random() * 0.1) * this.cd.baseFps;
            if (cd2.fastCheck.exists(146800640)) {
                var30 = true;
            } else {
                var167 = Math.ffloor(var159 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(146800640);
                if (get2 == null || var167 >= get2.frames || !false) {
                    if (var167 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var167;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(146800640, var167);
                            cd2.fastCheck.set(146800640, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var30 = false;
            }
            if (!var30) {
                this._level.fx.bigChestShine((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, 80.4, 62.400000000000006);
            }
        }
        if (!this.cd.fastCheck.exists(855638016) && !this.isOpen) {
            var239 = false;
        } else {
            var cd3: tool.Cooldown = this.cd;
            var var210: Float = 0.06 * this.cd.baseFps;
            if (cd3.fastCheck.exists(910163968)) {
                var214 = true;
            } else {
                var219 = Math.ffloor(var210 * 1000.0) / 1000.0;
                get3 = cd3.fastCheck.get(910163968);
                if (get3 == null || var219 >= get3.frames || !false) {
                    if (var219 <= 0.0 && get3 != null) {
                        if (get3 != null) {
                            cd3.cdList.remove(get3);
                            get3.frames = 0.0;
                            cd3.fastCheck.remove(get3.k);
                        }
                    } else {
                        if (get3 != null) {
                            get3.frames = var219;
                        } else {
                            cdInst2 = new tool.Cooldown.CdInst(910163968, var219);
                            cd3.fastCheck.set(910163968, cdInst2);
                            cd3.cdList.push(cdInst2);
                        }
                    }
                }
                var214 = false;
            }
            var239 = !var214;
        }
        if (var239) {
            this._level.fx.chestOpenShine((this.cx + this.xr) * 24.0 - 14.0, (this.cy + this.yr) * 24.0 - 35.0, 64.80000000000001, 5014903);
            this._level.fx.chestOpenShine((this.cx + this.xr) * 24.0 - 14.0, (this.cy + this.yr) * 24.0 - 34.0, 72.0, 16757319);
        }
        if (this.isOpen) {
            this.godRays.a = 0.8 + 0.2 * Math.cos(pr.Game.ME.ftime * 0.03);
        } else {
            if (!this.isOpen && this.godRays.a > 0.0) {
                godRays2 = this.godRays;
                godRays2.a *= 0.99;
                godRaysA = this.godRays.a;
                if (godRaysA <= 0.02) {
                    this.godRays.a = 0.0;
                }
            }
        }
    }

    public override function fixedUpdate(): Void {
        var var12: Bool;
        var cdInst: tool.Cooldown.CdInst;
        var var147: Float;
        var var160: Float;
        var var29: Bool;
        var var36: Bool;
        var var35: LevelMap;
        var cx2: Int;
        var cy2: Int;
        var var198: Bool;
        var var203: Int;
        var var216: Int;
        var var225: Int;
        var var238: Int;
        var var239: Int;
        var var45: Int;
        var var46: Int;
        var var47: Int;
        var var241: LevelMap;
        var var38: LevelMap;
        var var53: Bool;
        var var327: LevelMap;
        var var329: Int;
        var var332: Int;
        var var55: Bool;
        var var56: SpotFlags;
        var var340: Int;
        var var346: LevelMap;
        var var51: LevelMap;
        var var57: Bool;
        var var437: LevelMap;
        var var439: Int;
        var var442: Int;
        var var58: Bool;
        var var447: SpotFlags;
        var var451: Int;
        var var456: Bool;
        var var459: Int;
        var var460: Int;
        var var462: Int;
        var var464: Int;
        var var465: Bool;
        var var466: Int;
        var var467: Int;
        var var468: Int;
        var var469: Int;
        var var471: Int;
        var var475: Int;
        var var62: Int;
        var var63: Int;
        var var476: Bool;
        var var65: Int;
        var var479: LevelMap;
        var wid2: Int;
        var var498: Bool;
        var wid3: Int;
        var var512: LevelMap;
        var var518: Array<Int>;
        var var519: Int;
        var var521: Int;
        var var523: Int;
        var var71: Bool;
        var var566: LevelMap;
        var var568: Int;
        var wid4: Int;
        var var571: Int;
        var var73: Bool;
        var fastSpots2: Array<SpotFlags>;
        var var576: SpotFlags;
        var var580: Int;
        var var586: Int;
        var var592: Int;
        var var595: LevelMap;
        var wid5: Int;
        var var617: Bool;
        var wid6: Int;
        var var631: LevelMap;
        var var637: Array<Int>;
        var var638: Int;
        var var640: Int;
        var var642: Int;
        var var686: Bool;
        var var688: LevelMap;
        var var690: Int;
        var wid7: Int;
        var var693: Int;
        var var696: Bool;
        var fastSpots3: Array<SpotFlags>;
        var var699: SpotFlags;
        var var703: Int;
        var var709: Int;
        var var713: Int;
        var var714: Int;
        var var715: Int;
        var var716: Int;
        var var74: ((Int, Int) -> Bool);
        var var720: Int;
        var var721: Int;
        var var723: Int;
        var var725: Int;
        var var726: Bool;
        var var727: Int;
        var var728: Int;
        var var729: Int;
        var var730: Int;
        var var734: Int;
        var var738: Int;
        var var739: Int;
        var var740: Int;
        var var741: Bool;
        var var744: Int;
        var var746: Bool;
        var var748: Int;
        var var754: Int;
        var var756: Bool;
        var var758: Int;
        var cdInst2: tool.Cooldown.CdInst;
        var var794: Float;
        var var853: Bool;
        var var833: LevelMap;
        var cx3: Int;
        var cy3: Int;
        var var869: Bool;
        var var878: Int;
        var var891: Int;
        var var900: Int;
        var var913: Int;
        var var914: Int;
        var var915: Int;
        var var916: Int;
        var var917: Int;
        var var919: LevelMap;
        var var955: LevelMap;
        var var1010: Bool;
        var var1012: LevelMap;
        var var1014: Int;
        var var1017: Int;
        var var1020: Bool;
        var var1023: SpotFlags;
        var var1027: Int;
        var var1033: LevelMap;
        var var1069: LevelMap;
        var var1124: Bool;
        var var1126: LevelMap;
        var var1128: Int;
        var var1131: Int;
        var var1134: Bool;
        var var1137: SpotFlags;
        var var1141: Int;
        var var1147: Bool;
        var var1150: Int;
        var var1151: Int;
        var var1153: Int;
        var var1155: Int;
        var var1156: Bool;
        var var1157: Int;
        var var1158: Int;
        var var1159: Int;
        var var1160: Int;
        var var1164: Int;
        var var1168: Int;
        var var1169: Int;
        var var1170: Int;
        var var1171: Bool;
        var var1174: Int;
        var var1177: LevelMap;
        var wid8: Int;
        var var1199: Bool;
        var wid9: Int;
        var var1213: LevelMap;
        var var1219: Array<Int>;
        var var1220: Int;
        var var1222: Int;
        var var1224: Int;
        var var1268: Bool;
        var var1270: LevelMap;
        var var1272: Int;
        var wid10: Int;
        var var1275: Int;
        var var89: Bool;
        var fastSpots4: Array<SpotFlags>;
        var var1280: SpotFlags;
        var var1284: Int;
        var var1290: Int;
        var var1296: Int;
        var var1299: LevelMap;
        var wid11: Int;
        var var1321: Bool;
        var wid12: Int;
        var var1335: LevelMap;
        var var1341: Array<Int>;
        var var1342: Int;
        var var1344: Int;
        var var1346: Int;
        var var1390: Bool;
        var var1392: LevelMap;
        var var1394: Int;
        var wid13: Int;
        var var1397: Int;
        var var1400: Bool;
        var fastSpots5: Array<SpotFlags>;
        var var1403: SpotFlags;
        var var1407: Int;
        var var1413: Int;
        var var1417: Int;
        var var1418: Int;
        var var1419: Int;
        var var1420: Int;
        var var1421: ((Int, Int) -> Bool);
        var var1425: Int;
        var var1426: Int;
        var var1428: Int;
        var var1430: Int;
        var var1431: Bool;
        var var1432: Int;
        var var1433: Int;
        var var1434: Int;
        var var1435: Int;
        var var1439: Int;
        var var1443: Int;
        var var1444: Int;
        var var1445: Int;
        var var1446: Bool;
        var var1449: Int;
        var var1451: Bool;
        var var1453: Int;
        var var1459: Int;
        var var1461: Bool;
        var var1463: Int;
        var var94: (Void -> Float);
        var var96: ((Float) -> Void);
        var var1479: Float;
        var var1489: Float;
        var var1503: Float;
        var gameHero6: en.Hero;
        var var1538: Bool;
        var var1518: LevelMap;
        var cx4: Int;
        var cy4: Int;
        var var1554: Bool;
        var var1563: Int;
        var var1576: Int;
        var var1585: Int;
        var var1598: Int;
        var var1599: Int;
        var var1600: Int;
        var var1601: Int;
        var var1602: Int;
        var var1604: LevelMap;
        var var1640: LevelMap;
        var var1695: Bool;
        var var1697: LevelMap;
        var var1699: Int;
        var var1702: Int;
        var var1705: Bool;
        var var1708: SpotFlags;
        var var1712: Int;
        var var1718: LevelMap;
        var var1754: LevelMap;
        var var1809: Bool;
        var var1811: LevelMap;
        var var1813: Int;
        var var1816: Int;
        var var1819: Bool;
        var var1822: SpotFlags;
        var var1826: Int;
        var var1832: Bool;
        var var1835: Int;
        var var1836: Int;
        var var1838: Int;
        var var1840: Int;
        var var1841: Bool;
        var var1842: Int;
        var var1843: Int;
        var var1844: Int;
        var var1845: Int;
        var var1849: Int;
        var var1853: Int;
        var var1854: Int;
        var var1855: Int;
        var var1856: Bool;
        var var1859: Int;
        var var1862: LevelMap;
        var wid14: Int;
        var var1884: Bool;
        var wid15: Int;
        var var1898: LevelMap;
        var var1904: Array<Int>;
        var var1905: Int;
        var var1907: Int;
        var var1909: Int;
        var var1953: Bool;
        var var1955: LevelMap;
        var var1957: Int;
        var wid16: Int;
        var var1960: Int;
        var var103: Bool;
        var fastSpots6: Array<SpotFlags>;
        var var1965: SpotFlags;
        var var1969: Int;
        var var1975: Int;
        var var1981: Int;
        var var1984: LevelMap;
        var wid17: Int;
        var var2006: Bool;
        var wid18: Int;
        var var2020: LevelMap;
        var var2026: Array<Int>;
        var var2027: Int;
        var var2029: Int;
        var var2031: Int;
        var var2075: Bool;
        var var2077: LevelMap;
        var var2079: Int;
        var wid19: Int;
        var var2082: Int;
        var var2085: Bool;
        var fastSpots7: Array<SpotFlags>;
        var var2088: SpotFlags;
        var var2092: Int;
        var var2098: Int;
        var var2102: Int;
        var var2103: Int;
        var var2104: Int;
        var var2105: Int;
        var var2106: ((Int, Int) -> Bool);
        var var2110: Int;
        var var2111: Int;
        var var2113: Int;
        var var2115: Int;
        var var2116: Bool;
        var var2117: Int;
        var var2118: Int;
        var var2119: Int;
        var var2120: Int;
        var var2124: Int;
        var var2128: Int;
        var var2129: Int;
        var var2130: Int;
        var var2131: Bool;
        var var2134: Int;
        var var2136: Bool;
        var var2138: Int;
        var var2144: Int;
        var var2146: Bool;
        var var2148: Int;
        var var2153: Bool;
        var viewport3: Viewport;
        var tw3: Tweenie;
        var var2159: (Void -> Dynamic);
        var var2160: (Void -> Float);
        var var2161: ((Dynamic) -> Void);
        var var2162: ((Float) -> Void);
        if (this.onDirChange != null && this.dir != 1) {
            this.onDirChange(1);
        }
        this.dir = 1;
        super.fixedUpdate();
        var cd2: tool.Cooldown = this.cd;
        var var8: Float = this.cd.baseFps;
        if (cd2.fastCheck.exists(1002438656)) {
            var12 = true;
        } else {
            var var109: Float = Math.ffloor(0.2 * var8 * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1002438656);
            if (get2 == null || var109 >= get2.frames || !false) {
                if (var109 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var109;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(1002438656, var109);
                        cd2.fastCheck.set(1002438656, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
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
        if (!this.cd.fastCheck.exists(914358272)) {
            var gameHero: en.Hero = this._level.game.hero;
            if (gameHero == null) {
                var8 = 99999.0;
            } else {
                var147 = this.cx + this.xr - (gameHero.cx + gameHero.xr);
                var160 = this.cy + this.yr - 0.020833333333333332 * this.hei - (gameHero.cy + gameHero.yr - 0.020833333333333332 * gameHero.hei);
                var8 = var147 * var147 + var160 * var160;
            }
            var29 = var8 <= 169.0;
        } else {
            var29 = false;
        }
        if (var29) {
            var gameHero2: en.Hero = this._level.game.hero;
            if (!Std.is(gameHero2, en.inter.Door) && !Std.is(gameHero2, en.active.EtheralDoorSocle)) {
                var36 = false;
            } else {
                if (this._level == null) {
                    var35 = null;
                } else {
                    var35 = this._level.map;
                }
                cx2 = gameHero2.cx;
                cy2 = gameHero2.cy;
                var36 = cx2 < 0 || cx2 >= var35.wid || cy2 < 0 || cy2 >= var35.hei || var35.collisions[cx2 + cy2 * var35.wid] & 1 != 0;
            }
            if (var36) {
                var198 = super.sightCheckCase(gameHero2.cx - 1, gameHero2.cy, false, null) || super.sightCheckCase(gameHero2.cx + 1, gameHero2.cy, false, null);
            } else {
                var203 = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                var216 = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                var225 = Std.int((gameHero2.cx + gameHero2.xr) * 24.0 / 24.0);
                var238 = Std.int(((gameHero2.cy + gameHero2.yr) * 24.0 - gameHero2.hei * 0.5) / 24.0);
                if (null != null) {
                    var239 = var203;
                    var45 = var216;
                    var46 = var225;
                    var47 = var238;
                    if (this._level == null) {
                        var241 = null;
                    } else {
                        var241 = this._level.map;
                    }
                    if (var203 >= 0 && var203 < var241.wid && var216 >= 0 && var216 < var241.hei) {
                        if (var203 < 0 || var203 >= var241.wid || var216 < 0 || var216 >= var241.hei || var241.collisions[var203 + var216 * var241.wid] & 1 != 0 && var241.collisions[var203 + var216 * var241.wid] & 4 == 0) {
                            if (false) {
                                if (this._level == null) {
                                    var38 = null;
                                } else {
                                    var38 = this._level.map;
                                }
                                if (var203 >= 0 && var203 < var38.wid && var216 >= 0 && var216 < var38.hei) {
                                    if (var38.collisions[var203 + var216 * var38.wid] & 8 != 0) {
                                        if (var203 < 0 || var203 >= var38.wid || var216 + 1 < 0 || var216 + 1 >= var38.hei || var38.collisions[var203 + (var216 + 1) * var38.wid] & 1 != 0) {
                                            var53 = var203 >= 0 && var203 < var38.wid && var216 - 1 >= 0 && var216 - 1 < var38.hei && var38.collisions[var203 + (var216 - 1) * var38.wid] & 512 != 0;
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
                    } else {
                        if (false) {
                            if (this._level == null) {
                                var38 = null;
                            } else {
                                var38 = this._level.map;
                            }
                            if (var203 >= 0 && var203 < var38.wid && var216 >= 0 && var216 < var38.hei) {
                                if (var38.collisions[var203 + var216 * var38.wid] & 8 != 0) {
                                    if (var203 < 0 || var203 >= var38.wid || var216 + 1 < 0 || var216 + 1 >= var38.hei || var38.collisions[var203 + (var216 + 1) * var38.wid] & 1 != 0) {
                                        var53 = var203 >= 0 && var203 < var38.wid && var216 - 1 >= 0 && var216 - 1 < var38.hei && var38.collisions[var203 + (var216 - 1) * var38.wid] & 512 != 0;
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
                    }
                    if (!var53) {
                        if (this._level == null) {
                            var327 = null;
                        } else {
                            var327 = this._level.map;
                        }
                        var329 = cast(null, Int);
                        var332 = var203 + var216 * var327.wid;
                        if (var332 >= var327.fastSpots.length) {
                            var55 = false;
                        } else {
                            var56 = var327.fastSpots[var332];
                            if (var56 != null) {
                                if (var329 > 31) {
                                    var340 = var56.high;
                                } else {
                                    var340 = var56.low;
                                }
                                var55 = var340 & 1 << var329 != 0;
                            } else {
                                var55 = false;
                            }
                        }
                    } else {
                        var55 = true;
                    }
                    if (var55) {
                        if (this._level == null) {
                            var346 = null;
                        } else {
                            var346 = this._level.map;
                        }
                        if (var225 >= 0 && var225 < var346.wid && var238 >= 0 && var238 < var346.hei) {
                            if (var225 < 0 || var225 >= var346.wid || var238 < 0 || var238 >= var346.hei || var346.collisions[var225 + var238 * var346.wid] & 1 != 0 && var346.collisions[var225 + var238 * var346.wid] & 4 == 0) {
                                if (false) {
                                    if (this._level == null) {
                                        var51 = null;
                                    } else {
                                        var51 = this._level.map;
                                    }
                                    if (var225 >= 0 && var225 < var51.wid && var238 >= 0 && var238 < var51.hei) {
                                        if (var51.collisions[var225 + var238 * var51.wid] & 8 != 0) {
                                            if (var225 < 0 || var225 >= var51.wid || var238 + 1 < 0 || var238 + 1 >= var51.hei || var51.collisions[var225 + (var238 + 1) * var51.wid] & 1 != 0) {
                                                var57 = var225 >= 0 && var225 < var51.wid && var238 - 1 >= 0 && var238 - 1 < var51.hei && var51.collisions[var225 + (var238 - 1) * var51.wid] & 512 != 0;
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
                        } else {
                            if (false) {
                                if (this._level == null) {
                                    var51 = null;
                                } else {
                                    var51 = this._level.map;
                                }
                                if (var225 >= 0 && var225 < var51.wid && var238 >= 0 && var238 < var51.hei) {
                                    if (var51.collisions[var225 + var238 * var51.wid] & 8 != 0) {
                                        if (var225 < 0 || var225 >= var51.wid || var238 + 1 < 0 || var238 + 1 >= var51.hei || var51.collisions[var225 + (var238 + 1) * var51.wid] & 1 != 0) {
                                            var57 = var225 >= 0 && var225 < var51.wid && var238 - 1 >= 0 && var238 - 1 < var51.hei && var51.collisions[var225 + (var238 - 1) * var51.wid] & 512 != 0;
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
                        }
                        if (!var57) {
                            if (this._level == null) {
                                var437 = null;
                            } else {
                                var437 = this._level.map;
                            }
                            var439 = cast(null, Int);
                            var442 = var225 + var238 * var437.wid;
                            if (var442 >= var437.fastSpots.length) {
                                var58 = false;
                            } else {
                                var447 = var437.fastSpots[var442];
                                if (var447 != null) {
                                    if (var439 > 31) {
                                        var451 = var447.high;
                                    } else {
                                        var451 = var447.low;
                                    }
                                    var58 = var451 & 1 << var439 != 0;
                                } else {
                                    var58 = false;
                                }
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
                        var459 = var238 - var216;
                        var460 = var225 - var203;
                        var462 = (var459 < 0 ? -var459 : var459);
                        var464 = (var460 < 0 ? -var460 : var460);
                        var465 = var462 > var464;
                        if (var462 > var464) {
                            var239 = var216;
                            var45 = var203;
                            var46 = var238;
                            var47 = var225;
                        }
                        if (var46 < var239) {
                            var466 = var239;
                            var239 = var46;
                            var46 = var466;
                            var467 = var45;
                            var45 = var47;
                            var47 = var467;
                        }
                        var468 = var46 - var239;
                        var469 = var47 - var45;
                        var471 = Math.floor((var47 - var45 < 0 ? -var469 : var469));
                        var475 = Math.floor(var468 / 2.0);
                        var62 = var45;
                        var63 = (var45 < var47 ? 1 : -1);
                        var476 = true;
                        if (var465) {
                            var65 = var46 + 1;
                            for (var477 in var239...var65) {
                                if (this._level == null) {
                                    var479 = null;
                                } else {
                                    var479 = this._level.map;
                                }
                                if (var62 >= 0 && var62 < var479.wid && var477 >= 0 && var477 < var479.hei) {
                                    if (var62 >= 0 && var62 < var479.wid && var477 >= 0 && var477 < var479.hei) {
                                        wid2 = var479.wid;
                                        var498 = var479.collisions[var62 + var477 * var479.wid] & 1 != 0;
                                    } else {
                                        var498 = true;
                                    }
                                    if (var498) {
                                        wid3 = var479.wid;
                                        if (var479.collisions[var62 + var477 * var479.wid] & 4 == 0) {
                                            if (false) {
                                                if (this._level == null) {
                                                    var512 = null;
                                                } else {
                                                    var512 = this._level.map;
                                                }
                                                if (var62 >= 0 && var62 < var512.wid && var477 >= 0 && var477 < var512.hei) {
                                                    var518 = var512.collisions;
                                                    var519 = var512.wid;
                                                    var521 = var62 + var477 * var519;
                                                    var523 = var518[var521];
                                                    if (var523 & 8 != 0) {
                                                        if (var62 < 0 || var62 >= var512.wid || var477 + 1 < 0 || var477 + 1 >= var512.hei || var512.collisions[var62 + (var477 + 1) * var512.wid] & 1 != 0) {
                                                            var71 = var62 >= 0 && var62 < var512.wid && var477 - 1 >= 0 && var477 - 1 < var512.hei && var512.collisions[var62 + (var477 - 1) * var512.wid] & 512 != 0;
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
                                    } else {
                                        var71 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (this._level == null) {
                                            var512 = null;
                                        } else {
                                            var512 = this._level.map;
                                        }
                                        if (var62 >= 0 && var62 < var512.wid && var477 >= 0 && var477 < var512.hei) {
                                            var518 = var512.collisions;
                                            var519 = var512.wid;
                                            var521 = var62 + var477 * var519;
                                            var523 = var518[var521];
                                            if (var523 & 8 != 0) {
                                                if (var62 < 0 || var62 >= var512.wid || var477 + 1 < 0 || var477 + 1 >= var512.hei || var512.collisions[var62 + (var477 + 1) * var512.wid] & 1 != 0) {
                                                    var71 = var62 >= 0 && var62 < var512.wid && var477 - 1 >= 0 && var477 - 1 < var512.hei && var512.collisions[var62 + (var477 - 1) * var512.wid] & 512 != 0;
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
                                }
                                if (!var71) {
                                    if (this._level == null) {
                                        var566 = null;
                                    } else {
                                        var566 = this._level.map;
                                    }
                                    var568 = cast(null, Int);
                                    wid4 = var566.wid;
                                    var571 = var62 + var477 * var566.wid;
                                    if (var571 >= var566.fastSpots.length) {
                                        var73 = false;
                                    } else {
                                        fastSpots2 = cast var566.fastSpots;
                                        var576 = var566.fastSpots[var571];
                                        if (var576 != null) {
                                            if (var568 > 31) {
                                                var580 = var576.high;
                                            } else {
                                                var580 = var576.low;
                                            }
                                            var73 = var580 & 1 << var568 != 0;
                                        } else {
                                            var73 = false;
                                        }
                                    }
                                } else {
                                    var73 = true;
                                }
                                if (!var73) {
                                    var476 = false;
                                    break;
                                }
                                var586 = var475 - var471;
                                var475 = var586;
                                if (var586 < 0) {
                                    var62 += var63;
                                    var475 += var468;
                                }
                            }
                        } else {
                            var592 = var46 + 1;
                            for (var593 in var239...var592) {
                                if (this._level == null) {
                                    var595 = null;
                                } else {
                                    var595 = this._level.map;
                                }
                                if (var593 >= 0 && var593 < var595.wid && var62 >= 0 && var62 < var595.hei) {
                                    if (var593 >= 0 && var593 < var595.wid && var62 >= 0 && var62 < var595.hei) {
                                        wid5 = var595.wid;
                                        var617 = var595.collisions[var593 + var62 * var595.wid] & 1 != 0;
                                    } else {
                                        var617 = true;
                                    }
                                    if (var617) {
                                        wid6 = var595.wid;
                                        if (var595.collisions[var593 + var62 * var595.wid] & 4 == 0) {
                                            if (false) {
                                                if (this._level == null) {
                                                    var631 = null;
                                                } else {
                                                    var631 = this._level.map;
                                                }
                                                if (var593 >= 0 && var593 < var631.wid && var62 >= 0 && var62 < var631.hei) {
                                                    var637 = var631.collisions;
                                                    var638 = var631.wid;
                                                    var640 = var593 + var62 * var638;
                                                    var642 = var637[var640];
                                                    if (var642 & 8 != 0) {
                                                        if (var593 < 0 || var593 >= var631.wid || var62 + 1 < 0 || var62 + 1 >= var631.hei || var631.collisions[var593 + (var62 + 1) * var631.wid] & 1 != 0) {
                                                            var686 = var593 >= 0 && var593 < var631.wid && var62 - 1 >= 0 && var62 - 1 < var631.hei && var631.collisions[var593 + (var62 - 1) * var631.wid] & 512 != 0;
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
                                    } else {
                                        var686 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (this._level == null) {
                                            var631 = null;
                                        } else {
                                            var631 = this._level.map;
                                        }
                                        if (var593 >= 0 && var593 < var631.wid && var62 >= 0 && var62 < var631.hei) {
                                            var637 = var631.collisions;
                                            var638 = var631.wid;
                                            var640 = var593 + var62 * var638;
                                            var642 = var637[var640];
                                            if (var642 & 8 != 0) {
                                                if (var593 < 0 || var593 >= var631.wid || var62 + 1 < 0 || var62 + 1 >= var631.hei || var631.collisions[var593 + (var62 + 1) * var631.wid] & 1 != 0) {
                                                    var686 = var593 >= 0 && var593 < var631.wid && var62 - 1 >= 0 && var62 - 1 < var631.hei && var631.collisions[var593 + (var62 - 1) * var631.wid] & 512 != 0;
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
                                }
                                if (!var686) {
                                    if (this._level == null) {
                                        var688 = null;
                                    } else {
                                        var688 = this._level.map;
                                    }
                                    var690 = cast(null, Int);
                                    wid7 = var688.wid;
                                    var693 = var593 + var62 * var688.wid;
                                    if (var693 >= var688.fastSpots.length) {
                                        var696 = false;
                                    } else {
                                        fastSpots3 = cast var688.fastSpots;
                                        var699 = var688.fastSpots[var693];
                                        if (var699 != null) {
                                            if (var690 > 31) {
                                                var703 = var699.high;
                                            } else {
                                                var703 = var699.low;
                                            }
                                            var696 = var703 & 1 << var690 != 0;
                                        } else {
                                            var696 = false;
                                        }
                                    }
                                } else {
                                    var696 = true;
                                }
                                if (!var696) {
                                    var476 = false;
                                    break;
                                }
                                var709 = var475 - var471;
                                var475 = var709;
                                if (var709 < 0) {
                                    var62 += var63;
                                    var475 += var468;
                                }
                            }
                        }
                        var198 = var476;
                    }
                } else {
                    var713 = var203;
                    var714 = var216;
                    var715 = var225;
                    var716 = var238;
                    if (false) {
                        var74 = this.isPositionEmptyWithoutOneWay;
                    } else {
                        var74 = this.isPositionEmpty;
                    }
                    if (var74(var203, var216) && var74(var225, var238)) {
                        var720 = var238 - var216;
                        var721 = var225 - var203;
                        var723 = (var720 < 0 ? -var720 : var720);
                        var725 = (var721 < 0 ? -var721 : var721);
                        var726 = var723 > var725;
                        if (var723 > var725) {
                            var713 = var216;
                            var714 = var203;
                            var715 = var238;
                            var716 = var225;
                        }
                        if (var715 < var713) {
                            var727 = var713;
                            var713 = var715;
                            var715 = var727;
                            var728 = var714;
                            var714 = var716;
                            var716 = var728;
                        }
                        var729 = var715 - var713;
                        var730 = var716 - var714;
                        var734 = Math.floor((var716 - var714 < 0 ? -var730 : var730));
                        var738 = Math.floor(var729 / 2.0);
                        var739 = var714;
                        var740 = (var714 < var716 ? 1 : -1);
                        var741 = true;
                        if (var726) {
                            var744 = var715 + 1;
                            for (var745 in var713...var744) {
                                var746 = var74(var739, var745);
                                if (!var746) {
                                    var741 = false;
                                    break;
                                }
                                var748 = var738 - var734;
                                var738 = var748;
                                if (var748 < 0) {
                                    var739 += var740;
                                    var738 += var729;
                                }
                            }
                        } else {
                            var754 = var715 + 1;
                            for (var755 in var713...var754) {
                                var756 = var74(var755, var739);
                                if (!var756) {
                                    var741 = false;
                                    break;
                                }
                                var758 = var738 - var734;
                                var738 = var758;
                                if (var758 < 0) {
                                    var739 += var740;
                                    var738 += var729;
                                }
                            }
                        }
                        var198 = var741;
                    } else {
                        var198 = false;
                    }
                }
            }
        } else {
            var198 = false;
        }
        if (var198) {
            var cd3: tool.Cooldown = this.cd;
            var var769: Float = Math.ffloor(99999.0 * this.cd.baseFps * 1000.0) / 1000.0;
            var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(914358272);
            if (get3 == null || var769 >= get3.frames || !false) {
                if (var769 <= 0.0 && get3 != null) {
                    if (get3 != null) {
                        cd3.cdList.remove(get3);
                        get3.frames = 0.0;
                        cd3.fastCheck.remove(get3.k);
                    }
                } else {
                    if (get3 != null) {
                        get3.frames = var769;
                    } else {
                        cdInst2 = new tool.Cooldown.CdInst(914358272, var769);
                        cd3.fastCheck.set(914358272, cdInst2);
                        cd3.cdList.push(cdInst2);
                    }
                }
            }
            Audio.ME.playJingle((cast hxd.Res.get_loader().loadCache("sfx/gpfeedback/prison_chestroom2.wav", hxd.res.Sound) : hxd.res.Sound), cast 2);
        }
        var gameHero3: en.Hero = this._level.game.hero;
        if (gameHero3 == null) {
            var794 = 99999.0;
        } else {
            var var804: Float = this.cx + this.xr - (gameHero3.cx + gameHero3.xr);
            var var818: Float = this.cy + this.yr - 0.020833333333333332 * this.hei - (gameHero3.cy + gameHero3.yr - 0.020833333333333332 * gameHero3.hei);
            var794 = var804 * var804 + var818 * var818;
        }
        if (var794 <= 100.0) {
            var gameHero4: en.Hero = this._level.game.hero;
            if (!Std.is(gameHero4, en.inter.Door) && !Std.is(gameHero4, en.active.EtheralDoorSocle)) {
                var853 = false;
            } else {
                if (this._level == null) {
                    var833 = null;
                } else {
                    var833 = this._level.map;
                }
                cx3 = gameHero4.cx;
                cy3 = gameHero4.cy;
                var853 = cx3 < 0 || cx3 >= var833.wid || cy3 < 0 || cy3 >= var833.hei || var833.collisions[cx3 + cy3 * var833.wid] & 1 != 0;
            }
            if (var853) {
                var869 = super.sightCheckCase(gameHero4.cx - 1, gameHero4.cy, false, null) || super.sightCheckCase(gameHero4.cx + 1, gameHero4.cy, false, null);
            } else {
                var878 = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                var891 = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                var900 = Std.int((gameHero4.cx + gameHero4.xr) * 24.0 / 24.0);
                var913 = Std.int(((gameHero4.cy + gameHero4.yr) * 24.0 - gameHero4.hei * 0.5) / 24.0);
                if (null != null) {
                    var914 = var878;
                    var915 = var891;
                    var916 = var900;
                    var917 = var913;
                    if (this._level == null) {
                        var919 = null;
                    } else {
                        var919 = this._level.map;
                    }
                    if (var878 >= 0 && var878 < var919.wid && var891 >= 0 && var891 < var919.hei) {
                        if (var878 < 0 || var878 >= var919.wid || var891 < 0 || var891 >= var919.hei || var919.collisions[var878 + var891 * var919.wid] & 1 != 0 && var919.collisions[var878 + var891 * var919.wid] & 4 == 0) {
                            if (false) {
                                if (this._level == null) {
                                    var955 = null;
                                } else {
                                    var955 = this._level.map;
                                }
                                if (var878 >= 0 && var878 < var955.wid && var891 >= 0 && var891 < var955.hei) {
                                    if (var955.collisions[var878 + var891 * var955.wid] & 8 != 0) {
                                        if (var878 < 0 || var878 >= var955.wid || var891 + 1 < 0 || var891 + 1 >= var955.hei || var955.collisions[var878 + (var891 + 1) * var955.wid] & 1 != 0) {
                                            var1010 = var878 >= 0 && var878 < var955.wid && var891 - 1 >= 0 && var891 - 1 < var955.hei && var955.collisions[var878 + (var891 - 1) * var955.wid] & 512 != 0;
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
                    } else {
                        if (false) {
                            if (this._level == null) {
                                var955 = null;
                            } else {
                                var955 = this._level.map;
                            }
                            if (var878 >= 0 && var878 < var955.wid && var891 >= 0 && var891 < var955.hei) {
                                if (var955.collisions[var878 + var891 * var955.wid] & 8 != 0) {
                                    if (var878 < 0 || var878 >= var955.wid || var891 + 1 < 0 || var891 + 1 >= var955.hei || var955.collisions[var878 + (var891 + 1) * var955.wid] & 1 != 0) {
                                        var1010 = var878 >= 0 && var878 < var955.wid && var891 - 1 >= 0 && var891 - 1 < var955.hei && var955.collisions[var878 + (var891 - 1) * var955.wid] & 512 != 0;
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
                    }
                    if (!var1010) {
                        if (this._level == null) {
                            var1012 = null;
                        } else {
                            var1012 = this._level.map;
                        }
                        var1014 = cast(null, Int);
                        var1017 = var878 + var891 * var1012.wid;
                        if (var1017 >= var1012.fastSpots.length) {
                            var1020 = false;
                        } else {
                            var1023 = var1012.fastSpots[var1017];
                            if (var1023 != null) {
                                if (var1014 > 31) {
                                    var1027 = var1023.high;
                                } else {
                                    var1027 = var1023.low;
                                }
                                var1020 = var1027 & 1 << var1014 != 0;
                            } else {
                                var1020 = false;
                            }
                        }
                    } else {
                        var1020 = true;
                    }
                    if (var1020) {
                        if (this._level == null) {
                            var1033 = null;
                        } else {
                            var1033 = this._level.map;
                        }
                        if (var900 >= 0 && var900 < var1033.wid && var913 >= 0 && var913 < var1033.hei) {
                            if (var900 < 0 || var900 >= var1033.wid || var913 < 0 || var913 >= var1033.hei || var1033.collisions[var900 + var913 * var1033.wid] & 1 != 0 && var1033.collisions[var900 + var913 * var1033.wid] & 4 == 0) {
                                if (false) {
                                    if (this._level == null) {
                                        var1069 = null;
                                    } else {
                                        var1069 = this._level.map;
                                    }
                                    if (var900 >= 0 && var900 < var1069.wid && var913 >= 0 && var913 < var1069.hei) {
                                        if (var1069.collisions[var900 + var913 * var1069.wid] & 8 != 0) {
                                            if (var900 < 0 || var900 >= var1069.wid || var913 + 1 < 0 || var913 + 1 >= var1069.hei || var1069.collisions[var900 + (var913 + 1) * var1069.wid] & 1 != 0) {
                                                var1124 = var900 >= 0 && var900 < var1069.wid && var913 - 1 >= 0 && var913 - 1 < var1069.hei && var1069.collisions[var900 + (var913 - 1) * var1069.wid] & 512 != 0;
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
                        } else {
                            if (false) {
                                if (this._level == null) {
                                    var1069 = null;
                                } else {
                                    var1069 = this._level.map;
                                }
                                if (var900 >= 0 && var900 < var1069.wid && var913 >= 0 && var913 < var1069.hei) {
                                    if (var1069.collisions[var900 + var913 * var1069.wid] & 8 != 0) {
                                        if (var900 < 0 || var900 >= var1069.wid || var913 + 1 < 0 || var913 + 1 >= var1069.hei || var1069.collisions[var900 + (var913 + 1) * var1069.wid] & 1 != 0) {
                                            var1124 = var900 >= 0 && var900 < var1069.wid && var913 - 1 >= 0 && var913 - 1 < var1069.hei && var1069.collisions[var900 + (var913 - 1) * var1069.wid] & 512 != 0;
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
                        }
                        if (!var1124) {
                            if (this._level == null) {
                                var1126 = null;
                            } else {
                                var1126 = this._level.map;
                            }
                            var1128 = cast(null, Int);
                            var1131 = var900 + var913 * var1126.wid;
                            if (var1131 >= var1126.fastSpots.length) {
                                var1134 = false;
                            } else {
                                var1137 = var1126.fastSpots[var1131];
                                if (var1137 != null) {
                                    if (var1128 > 31) {
                                        var1141 = var1137.high;
                                    } else {
                                        var1141 = var1137.low;
                                    }
                                    var1134 = var1141 & 1 << var1128 != 0;
                                } else {
                                    var1134 = false;
                                }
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
                        var1150 = var913 - var891;
                        var1151 = var900 - var878;
                        var1153 = (var1150 < 0 ? -var1150 : var1150);
                        var1155 = (var1151 < 0 ? -var1151 : var1151);
                        var1156 = var1153 > var1155;
                        if (var1153 > var1155) {
                            var914 = var891;
                            var915 = var878;
                            var916 = var913;
                            var917 = var900;
                        }
                        if (var916 < var914) {
                            var1157 = var914;
                            var914 = var916;
                            var916 = var1157;
                            var1158 = var915;
                            var915 = var917;
                            var917 = var1158;
                        }
                        var1159 = var916 - var914;
                        var1160 = var917 - var915;
                        var1164 = Math.floor((var917 - var915 < 0 ? -var1160 : var1160));
                        var1168 = Math.floor(var1159 / 2.0);
                        var1169 = var915;
                        var1170 = (var915 < var917 ? 1 : -1);
                        var1171 = true;
                        if (var1156) {
                            var1174 = var916 + 1;
                            for (var1175 in var914...var1174) {
                                if (this._level == null) {
                                    var1177 = null;
                                } else {
                                    var1177 = this._level.map;
                                }
                                if (var1169 >= 0 && var1169 < var1177.wid && var1175 >= 0 && var1175 < var1177.hei) {
                                    if (var1169 >= 0 && var1169 < var1177.wid && var1175 >= 0 && var1175 < var1177.hei) {
                                        wid8 = var1177.wid;
                                        var1199 = var1177.collisions[var1169 + var1175 * var1177.wid] & 1 != 0;
                                    } else {
                                        var1199 = true;
                                    }
                                    if (var1199) {
                                        wid9 = var1177.wid;
                                        if (var1177.collisions[var1169 + var1175 * var1177.wid] & 4 == 0) {
                                            if (false) {
                                                if (this._level == null) {
                                                    var1213 = null;
                                                } else {
                                                    var1213 = this._level.map;
                                                }
                                                if (var1169 >= 0 && var1169 < var1213.wid && var1175 >= 0 && var1175 < var1213.hei) {
                                                    var1219 = var1213.collisions;
                                                    var1220 = var1213.wid;
                                                    var1222 = var1169 + var1175 * var1220;
                                                    var1224 = var1219[var1222];
                                                    if (var1224 & 8 != 0) {
                                                        if (var1169 < 0 || var1169 >= var1213.wid || var1175 + 1 < 0 || var1175 + 1 >= var1213.hei || var1213.collisions[var1169 + (var1175 + 1) * var1213.wid] & 1 != 0) {
                                                            var1268 = var1169 >= 0 && var1169 < var1213.wid && var1175 - 1 >= 0 && var1175 - 1 < var1213.hei && var1213.collisions[var1169 + (var1175 - 1) * var1213.wid] & 512 != 0;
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
                                    } else {
                                        var1268 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (this._level == null) {
                                            var1213 = null;
                                        } else {
                                            var1213 = this._level.map;
                                        }
                                        if (var1169 >= 0 && var1169 < var1213.wid && var1175 >= 0 && var1175 < var1213.hei) {
                                            var1219 = var1213.collisions;
                                            var1220 = var1213.wid;
                                            var1222 = var1169 + var1175 * var1220;
                                            var1224 = var1219[var1222];
                                            if (var1224 & 8 != 0) {
                                                if (var1169 < 0 || var1169 >= var1213.wid || var1175 + 1 < 0 || var1175 + 1 >= var1213.hei || var1213.collisions[var1169 + (var1175 + 1) * var1213.wid] & 1 != 0) {
                                                    var1268 = var1169 >= 0 && var1169 < var1213.wid && var1175 - 1 >= 0 && var1175 - 1 < var1213.hei && var1213.collisions[var1169 + (var1175 - 1) * var1213.wid] & 512 != 0;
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
                                }
                                if (!var1268) {
                                    if (this._level == null) {
                                        var1270 = null;
                                    } else {
                                        var1270 = this._level.map;
                                    }
                                    var1272 = cast(null, Int);
                                    wid10 = var1270.wid;
                                    var1275 = var1169 + var1175 * var1270.wid;
                                    if (var1275 >= var1270.fastSpots.length) {
                                        var89 = false;
                                    } else {
                                        fastSpots4 = cast var1270.fastSpots;
                                        var1280 = var1270.fastSpots[var1275];
                                        if (var1280 != null) {
                                            if (var1272 > 31) {
                                                var1284 = var1280.high;
                                            } else {
                                                var1284 = var1280.low;
                                            }
                                            var89 = var1284 & 1 << var1272 != 0;
                                        } else {
                                            var89 = false;
                                        }
                                    }
                                } else {
                                    var89 = true;
                                }
                                if (!var89) {
                                    var1171 = false;
                                    break;
                                }
                                var1290 = var1168 - var1164;
                                var1168 = var1290;
                                if (var1290 < 0) {
                                    var1169 += var1170;
                                    var1168 += var1159;
                                }
                            }
                        } else {
                            var1296 = var916 + 1;
                            for (var1297 in var914...var1296) {
                                if (this._level == null) {
                                    var1299 = null;
                                } else {
                                    var1299 = this._level.map;
                                }
                                if (var1297 >= 0 && var1297 < var1299.wid && var1169 >= 0 && var1169 < var1299.hei) {
                                    if (var1297 >= 0 && var1297 < var1299.wid && var1169 >= 0 && var1169 < var1299.hei) {
                                        wid11 = var1299.wid;
                                        var1321 = var1299.collisions[var1297 + var1169 * var1299.wid] & 1 != 0;
                                    } else {
                                        var1321 = true;
                                    }
                                    if (var1321) {
                                        wid12 = var1299.wid;
                                        if (var1299.collisions[var1297 + var1169 * var1299.wid] & 4 == 0) {
                                            if (false) {
                                                if (this._level == null) {
                                                    var1335 = null;
                                                } else {
                                                    var1335 = this._level.map;
                                                }
                                                if (var1297 >= 0 && var1297 < var1335.wid && var1169 >= 0 && var1169 < var1335.hei) {
                                                    var1341 = var1335.collisions;
                                                    var1342 = var1335.wid;
                                                    var1344 = var1297 + var1169 * var1342;
                                                    var1346 = var1341[var1344];
                                                    if (var1346 & 8 != 0) {
                                                        if (var1297 < 0 || var1297 >= var1335.wid || var1169 + 1 < 0 || var1169 + 1 >= var1335.hei || var1335.collisions[var1297 + (var1169 + 1) * var1335.wid] & 1 != 0) {
                                                            var1390 = var1297 >= 0 && var1297 < var1335.wid && var1169 - 1 >= 0 && var1169 - 1 < var1335.hei && var1335.collisions[var1297 + (var1169 - 1) * var1335.wid] & 512 != 0;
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
                                    } else {
                                        var1390 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (this._level == null) {
                                            var1335 = null;
                                        } else {
                                            var1335 = this._level.map;
                                        }
                                        if (var1297 >= 0 && var1297 < var1335.wid && var1169 >= 0 && var1169 < var1335.hei) {
                                            var1341 = var1335.collisions;
                                            var1342 = var1335.wid;
                                            var1344 = var1297 + var1169 * var1342;
                                            var1346 = var1341[var1344];
                                            if (var1346 & 8 != 0) {
                                                if (var1297 < 0 || var1297 >= var1335.wid || var1169 + 1 < 0 || var1169 + 1 >= var1335.hei || var1335.collisions[var1297 + (var1169 + 1) * var1335.wid] & 1 != 0) {
                                                    var1390 = var1297 >= 0 && var1297 < var1335.wid && var1169 - 1 >= 0 && var1169 - 1 < var1335.hei && var1335.collisions[var1297 + (var1169 - 1) * var1335.wid] & 512 != 0;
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
                                }
                                if (!var1390) {
                                    if (this._level == null) {
                                        var1392 = null;
                                    } else {
                                        var1392 = this._level.map;
                                    }
                                    var1394 = cast(null, Int);
                                    wid13 = var1392.wid;
                                    var1397 = var1297 + var1169 * var1392.wid;
                                    if (var1397 >= var1392.fastSpots.length) {
                                        var1400 = false;
                                    } else {
                                        fastSpots5 = cast var1392.fastSpots;
                                        var1403 = var1392.fastSpots[var1397];
                                        if (var1403 != null) {
                                            if (var1394 > 31) {
                                                var1407 = var1403.high;
                                            } else {
                                                var1407 = var1403.low;
                                            }
                                            var1400 = var1407 & 1 << var1394 != 0;
                                        } else {
                                            var1400 = false;
                                        }
                                    }
                                } else {
                                    var1400 = true;
                                }
                                if (!var1400) {
                                    var1171 = false;
                                    break;
                                }
                                var1413 = var1168 - var1164;
                                var1168 = var1413;
                                if (var1413 < 0) {
                                    var1169 += var1170;
                                    var1168 += var1159;
                                }
                            }
                        }
                        var869 = var1171;
                    }
                } else {
                    var1417 = var878;
                    var1418 = var891;
                    var1419 = var900;
                    var1420 = var913;
                    if (false) {
                        var1421 = this.isPositionEmptyWithoutOneWay;
                    } else {
                        var1421 = this.isPositionEmpty;
                    }
                    if (var1421(var878, var891) && var1421(var900, var913)) {
                        var1425 = var913 - var891;
                        var1426 = var900 - var878;
                        var1428 = (var1425 < 0 ? -var1425 : var1425);
                        var1430 = (var1426 < 0 ? -var1426 : var1426);
                        var1431 = var1428 > var1430;
                        if (var1428 > var1430) {
                            var1417 = var891;
                            var1418 = var878;
                            var1419 = var913;
                            var1420 = var900;
                        }
                        if (var1419 < var1417) {
                            var1432 = var1417;
                            var1417 = var1419;
                            var1419 = var1432;
                            var1433 = var1418;
                            var1418 = var1420;
                            var1420 = var1433;
                        }
                        var1434 = var1419 - var1417;
                        var1435 = var1420 - var1418;
                        var1439 = Math.floor((var1420 - var1418 < 0 ? -var1435 : var1435));
                        var1443 = Math.floor(var1434 / 2.0);
                        var1444 = var1418;
                        var1445 = (var1418 < var1420 ? 1 : -1);
                        var1446 = true;
                        if (var1431) {
                            var1449 = var1419 + 1;
                            for (var1450 in var1417...var1449) {
                                var1451 = var1421(var1444, var1450);
                                if (!var1451) {
                                    var1446 = false;
                                    break;
                                }
                                var1453 = var1443 - var1439;
                                var1443 = var1453;
                                if (var1453 < 0) {
                                    var1444 += var1445;
                                    var1443 += var1434;
                                }
                            }
                        } else {
                            var1459 = var1419 + 1;
                            for (var1460 in var1417...var1459) {
                                var1461 = var1421(var1460, var1444);
                                if (!var1461) {
                                    var1446 = false;
                                    break;
                                }
                                var1463 = var1443 - var1439;
                                var1443 = var1463;
                                if (var1463 < 0) {
                                    var1444 += var1445;
                                    var1443 += var1434;
                                }
                            }
                        }
                        var869 = var1446;
                    } else {
                        var869 = false;
                    }
                }
            }
        } else {
            var869 = false;
        }
        if (var869 && !this.isFocused && !this.isOpen) {
            var viewport2: Viewport = this._level.viewport;
            var tw2: Tweenie = viewport2.tw;
            var var93: (Void -> Dynamic) = () -> viewport2.zoom;
            if (var93 == null) {
                var94 = null;
            } else {
                var94 = () -> cast(var93(), Float);
            }
            var var95: ((Dynamic) -> Void) = (var1) -> viewport2.set_zoom(cast(var1, Float));
            var96 = var95;
            tw2.create_(var94, var96, null, 1.25, null, 500.0).update(viewport2.updateSizes);
            this.isFocused = true;
        } else {
            var gameHero5: en.Hero = this._level.game.hero;
            if (gameHero5 == null) {
                var1479 = 99999.0;
            } else {
                var1489 = this.cx + this.xr - (gameHero5.cx + gameHero5.xr);
                var1503 = this.cy + this.yr - 0.020833333333333332 * this.hei - (gameHero5.cy + gameHero5.yr - 0.020833333333333332 * gameHero5.hei);
                var1479 = var1489 * var1489 + var1503 * var1503;
            }
            if (!(100.0 < var1479)) {
                gameHero6 = this._level.game.hero;
                if (!Std.is(gameHero6, en.inter.Door) && !Std.is(gameHero6, en.active.EtheralDoorSocle)) {
                    var1538 = false;
                } else {
                    if (this._level == null) {
                        var1518 = null;
                    } else {
                        var1518 = this._level.map;
                    }
                    cx4 = gameHero6.cx;
                    cy4 = gameHero6.cy;
                    var1538 = cx4 < 0 || cx4 >= var1518.wid || cy4 < 0 || cy4 >= var1518.hei || var1518.collisions[cx4 + cy4 * var1518.wid] & 1 != 0;
                }
                if (var1538) {
                    var1554 = super.sightCheckCase(gameHero6.cx - 1, gameHero6.cy, false, null) || super.sightCheckCase(gameHero6.cx + 1, gameHero6.cy, false, null);
                } else {
                    var1563 = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                    var1576 = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                    var1585 = Std.int((gameHero6.cx + gameHero6.xr) * 24.0 / 24.0);
                    var1598 = Std.int(((gameHero6.cy + gameHero6.yr) * 24.0 - gameHero6.hei * 0.5) / 24.0);
                    if (null != null) {
                        var1599 = var1563;
                        var1600 = var1576;
                        var1601 = var1585;
                        var1602 = var1598;
                        if (this._level == null) {
                            var1604 = null;
                        } else {
                            var1604 = this._level.map;
                        }
                        if (var1563 >= 0 && var1563 < var1604.wid && var1576 >= 0 && var1576 < var1604.hei) {
                            if (var1563 < 0 || var1563 >= var1604.wid || var1576 < 0 || var1576 >= var1604.hei || var1604.collisions[var1563 + var1576 * var1604.wid] & 1 != 0 && var1604.collisions[var1563 + var1576 * var1604.wid] & 4 == 0) {
                                if (false) {
                                    if (this._level == null) {
                                        var1640 = null;
                                    } else {
                                        var1640 = this._level.map;
                                    }
                                    if (var1563 >= 0 && var1563 < var1640.wid && var1576 >= 0 && var1576 < var1640.hei) {
                                        if (var1640.collisions[var1563 + var1576 * var1640.wid] & 8 != 0) {
                                            if (var1563 < 0 || var1563 >= var1640.wid || var1576 + 1 < 0 || var1576 + 1 >= var1640.hei || var1640.collisions[var1563 + (var1576 + 1) * var1640.wid] & 1 != 0) {
                                                var1695 = var1563 >= 0 && var1563 < var1640.wid && var1576 - 1 >= 0 && var1576 - 1 < var1640.hei && var1640.collisions[var1563 + (var1576 - 1) * var1640.wid] & 512 != 0;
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
                        } else {
                            if (false) {
                                if (this._level == null) {
                                    var1640 = null;
                                } else {
                                    var1640 = this._level.map;
                                }
                                if (var1563 >= 0 && var1563 < var1640.wid && var1576 >= 0 && var1576 < var1640.hei) {
                                    if (var1640.collisions[var1563 + var1576 * var1640.wid] & 8 != 0) {
                                        if (var1563 < 0 || var1563 >= var1640.wid || var1576 + 1 < 0 || var1576 + 1 >= var1640.hei || var1640.collisions[var1563 + (var1576 + 1) * var1640.wid] & 1 != 0) {
                                            var1695 = var1563 >= 0 && var1563 < var1640.wid && var1576 - 1 >= 0 && var1576 - 1 < var1640.hei && var1640.collisions[var1563 + (var1576 - 1) * var1640.wid] & 512 != 0;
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
                        }
                        if (!var1695) {
                            if (this._level == null) {
                                var1697 = null;
                            } else {
                                var1697 = this._level.map;
                            }
                            var1699 = cast(null, Int);
                            var1702 = var1563 + var1576 * var1697.wid;
                            if (var1702 >= var1697.fastSpots.length) {
                                var1705 = false;
                            } else {
                                var1708 = var1697.fastSpots[var1702];
                                if (var1708 != null) {
                                    if (var1699 > 31) {
                                        var1712 = var1708.high;
                                    } else {
                                        var1712 = var1708.low;
                                    }
                                    var1705 = var1712 & 1 << var1699 != 0;
                                } else {
                                    var1705 = false;
                                }
                            }
                        } else {
                            var1705 = true;
                        }
                        if (var1705) {
                            if (this._level == null) {
                                var1718 = null;
                            } else {
                                var1718 = this._level.map;
                            }
                            if (var1585 >= 0 && var1585 < var1718.wid && var1598 >= 0 && var1598 < var1718.hei) {
                                if (var1585 < 0 || var1585 >= var1718.wid || var1598 < 0 || var1598 >= var1718.hei || var1718.collisions[var1585 + var1598 * var1718.wid] & 1 != 0 && var1718.collisions[var1585 + var1598 * var1718.wid] & 4 == 0) {
                                    if (false) {
                                        if (this._level == null) {
                                            var1754 = null;
                                        } else {
                                            var1754 = this._level.map;
                                        }
                                        if (var1585 >= 0 && var1585 < var1754.wid && var1598 >= 0 && var1598 < var1754.hei) {
                                            if (var1754.collisions[var1585 + var1598 * var1754.wid] & 8 != 0) {
                                                if (var1585 < 0 || var1585 >= var1754.wid || var1598 + 1 < 0 || var1598 + 1 >= var1754.hei || var1754.collisions[var1585 + (var1598 + 1) * var1754.wid] & 1 != 0) {
                                                    var1809 = var1585 >= 0 && var1585 < var1754.wid && var1598 - 1 >= 0 && var1598 - 1 < var1754.hei && var1754.collisions[var1585 + (var1598 - 1) * var1754.wid] & 512 != 0;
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
                            } else {
                                if (false) {
                                    if (this._level == null) {
                                        var1754 = null;
                                    } else {
                                        var1754 = this._level.map;
                                    }
                                    if (var1585 >= 0 && var1585 < var1754.wid && var1598 >= 0 && var1598 < var1754.hei) {
                                        if (var1754.collisions[var1585 + var1598 * var1754.wid] & 8 != 0) {
                                            if (var1585 < 0 || var1585 >= var1754.wid || var1598 + 1 < 0 || var1598 + 1 >= var1754.hei || var1754.collisions[var1585 + (var1598 + 1) * var1754.wid] & 1 != 0) {
                                                var1809 = var1585 >= 0 && var1585 < var1754.wid && var1598 - 1 >= 0 && var1598 - 1 < var1754.hei && var1754.collisions[var1585 + (var1598 - 1) * var1754.wid] & 512 != 0;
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
                            }
                            if (!var1809) {
                                if (this._level == null) {
                                    var1811 = null;
                                } else {
                                    var1811 = this._level.map;
                                }
                                var1813 = cast(null, Int);
                                var1816 = var1585 + var1598 * var1811.wid;
                                if (var1816 >= var1811.fastSpots.length) {
                                    var1819 = false;
                                } else {
                                    var1822 = var1811.fastSpots[var1816];
                                    if (var1822 != null) {
                                        if (var1813 > 31) {
                                            var1826 = var1822.high;
                                        } else {
                                            var1826 = var1822.low;
                                        }
                                        var1819 = var1826 & 1 << var1813 != 0;
                                    } else {
                                        var1819 = false;
                                    }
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
                            var1835 = var1598 - var1576;
                            var1836 = var1585 - var1563;
                            var1838 = (var1835 < 0 ? -var1835 : var1835);
                            var1840 = (var1836 < 0 ? -var1836 : var1836);
                            var1841 = var1838 > var1840;
                            if (var1838 > var1840) {
                                var1599 = var1576;
                                var1600 = var1563;
                                var1601 = var1598;
                                var1602 = var1585;
                            }
                            if (var1601 < var1599) {
                                var1842 = var1599;
                                var1599 = var1601;
                                var1601 = var1842;
                                var1843 = var1600;
                                var1600 = var1602;
                                var1602 = var1843;
                            }
                            var1844 = var1601 - var1599;
                            var1845 = var1602 - var1600;
                            var1849 = Math.floor((var1602 - var1600 < 0 ? -var1845 : var1845));
                            var1853 = Math.floor(var1844 / 2.0);
                            var1854 = var1600;
                            var1855 = (var1600 < var1602 ? 1 : -1);
                            var1856 = true;
                            if (var1841) {
                                var1859 = var1601 + 1;
                                for (var1860 in var1599...var1859) {
                                    if (this._level == null) {
                                        var1862 = null;
                                    } else {
                                        var1862 = this._level.map;
                                    }
                                    if (var1854 >= 0 && var1854 < var1862.wid && var1860 >= 0 && var1860 < var1862.hei) {
                                        if (var1854 >= 0 && var1854 < var1862.wid && var1860 >= 0 && var1860 < var1862.hei) {
                                            wid14 = var1862.wid;
                                            var1884 = var1862.collisions[var1854 + var1860 * var1862.wid] & 1 != 0;
                                        } else {
                                            var1884 = true;
                                        }
                                        if (var1884) {
                                            wid15 = var1862.wid;
                                            if (var1862.collisions[var1854 + var1860 * var1862.wid] & 4 == 0) {
                                                if (false) {
                                                    if (this._level == null) {
                                                        var1898 = null;
                                                    } else {
                                                        var1898 = this._level.map;
                                                    }
                                                    if (var1854 >= 0 && var1854 < var1898.wid && var1860 >= 0 && var1860 < var1898.hei) {
                                                        var1904 = var1898.collisions;
                                                        var1905 = var1898.wid;
                                                        var1907 = var1854 + var1860 * var1905;
                                                        var1909 = var1904[var1907];
                                                        if (var1909 & 8 != 0) {
                                                            if (var1854 < 0 || var1854 >= var1898.wid || var1860 + 1 < 0 || var1860 + 1 >= var1898.hei || var1898.collisions[var1854 + (var1860 + 1) * var1898.wid] & 1 != 0) {
                                                                var1953 = var1854 >= 0 && var1854 < var1898.wid && var1860 - 1 >= 0 && var1860 - 1 < var1898.hei && var1898.collisions[var1854 + (var1860 - 1) * var1898.wid] & 512 != 0;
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
                                        } else {
                                            var1953 = true;
                                        }
                                    } else {
                                        if (false) {
                                            if (this._level == null) {
                                                var1898 = null;
                                            } else {
                                                var1898 = this._level.map;
                                            }
                                            if (var1854 >= 0 && var1854 < var1898.wid && var1860 >= 0 && var1860 < var1898.hei) {
                                                var1904 = var1898.collisions;
                                                var1905 = var1898.wid;
                                                var1907 = var1854 + var1860 * var1905;
                                                var1909 = var1904[var1907];
                                                if (var1909 & 8 != 0) {
                                                    if (var1854 < 0 || var1854 >= var1898.wid || var1860 + 1 < 0 || var1860 + 1 >= var1898.hei || var1898.collisions[var1854 + (var1860 + 1) * var1898.wid] & 1 != 0) {
                                                        var1953 = var1854 >= 0 && var1854 < var1898.wid && var1860 - 1 >= 0 && var1860 - 1 < var1898.hei && var1898.collisions[var1854 + (var1860 - 1) * var1898.wid] & 512 != 0;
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
                                    }
                                    if (!var1953) {
                                        if (this._level == null) {
                                            var1955 = null;
                                        } else {
                                            var1955 = this._level.map;
                                        }
                                        var1957 = cast(null, Int);
                                        wid16 = var1955.wid;
                                        var1960 = var1854 + var1860 * var1955.wid;
                                        if (var1960 >= var1955.fastSpots.length) {
                                            var103 = false;
                                        } else {
                                            fastSpots6 = cast var1955.fastSpots;
                                            var1965 = var1955.fastSpots[var1960];
                                            if (var1965 != null) {
                                                if (var1957 > 31) {
                                                    var1969 = var1965.high;
                                                } else {
                                                    var1969 = var1965.low;
                                                }
                                                var103 = var1969 & 1 << var1957 != 0;
                                            } else {
                                                var103 = false;
                                            }
                                        }
                                    } else {
                                        var103 = true;
                                    }
                                    if (!var103) {
                                        var1856 = false;
                                        break;
                                    }
                                    var1975 = var1853 - var1849;
                                    var1853 = var1975;
                                    if (var1975 < 0) {
                                        var1854 += var1855;
                                        var1853 += var1844;
                                    }
                                }
                            } else {
                                var1981 = var1601 + 1;
                                for (var1982 in var1599...var1981) {
                                    if (this._level == null) {
                                        var1984 = null;
                                    } else {
                                        var1984 = this._level.map;
                                    }
                                    if (var1982 >= 0 && var1982 < var1984.wid && var1854 >= 0 && var1854 < var1984.hei) {
                                        if (var1982 >= 0 && var1982 < var1984.wid && var1854 >= 0 && var1854 < var1984.hei) {
                                            wid17 = var1984.wid;
                                            var2006 = var1984.collisions[var1982 + var1854 * var1984.wid] & 1 != 0;
                                        } else {
                                            var2006 = true;
                                        }
                                        if (var2006) {
                                            wid18 = var1984.wid;
                                            if (var1984.collisions[var1982 + var1854 * var1984.wid] & 4 == 0) {
                                                if (false) {
                                                    if (this._level == null) {
                                                        var2020 = null;
                                                    } else {
                                                        var2020 = this._level.map;
                                                    }
                                                    if (var1982 >= 0 && var1982 < var2020.wid && var1854 >= 0 && var1854 < var2020.hei) {
                                                        var2026 = var2020.collisions;
                                                        var2027 = var2020.wid;
                                                        var2029 = var1982 + var1854 * var2027;
                                                        var2031 = var2026[var2029];
                                                        if (var2031 & 8 != 0) {
                                                            if (var1982 < 0 || var1982 >= var2020.wid || var1854 + 1 < 0 || var1854 + 1 >= var2020.hei || var2020.collisions[var1982 + (var1854 + 1) * var2020.wid] & 1 != 0) {
                                                                var2075 = var1982 >= 0 && var1982 < var2020.wid && var1854 - 1 >= 0 && var1854 - 1 < var2020.hei && var2020.collisions[var1982 + (var1854 - 1) * var2020.wid] & 512 != 0;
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
                                        } else {
                                            var2075 = true;
                                        }
                                    } else {
                                        if (false) {
                                            if (this._level == null) {
                                                var2020 = null;
                                            } else {
                                                var2020 = this._level.map;
                                            }
                                            if (var1982 >= 0 && var1982 < var2020.wid && var1854 >= 0 && var1854 < var2020.hei) {
                                                var2026 = var2020.collisions;
                                                var2027 = var2020.wid;
                                                var2029 = var1982 + var1854 * var2027;
                                                var2031 = var2026[var2029];
                                                if (var2031 & 8 != 0) {
                                                    if (var1982 < 0 || var1982 >= var2020.wid || var1854 + 1 < 0 || var1854 + 1 >= var2020.hei || var2020.collisions[var1982 + (var1854 + 1) * var2020.wid] & 1 != 0) {
                                                        var2075 = var1982 >= 0 && var1982 < var2020.wid && var1854 - 1 >= 0 && var1854 - 1 < var2020.hei && var2020.collisions[var1982 + (var1854 - 1) * var2020.wid] & 512 != 0;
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
                                    }
                                    if (!var2075) {
                                        if (this._level == null) {
                                            var2077 = null;
                                        } else {
                                            var2077 = this._level.map;
                                        }
                                        var2079 = cast(null, Int);
                                        wid19 = var2077.wid;
                                        var2082 = var1982 + var1854 * var2077.wid;
                                        if (var2082 >= var2077.fastSpots.length) {
                                            var2085 = false;
                                        } else {
                                            fastSpots7 = cast var2077.fastSpots;
                                            var2088 = var2077.fastSpots[var2082];
                                            if (var2088 != null) {
                                                if (var2079 > 31) {
                                                    var2092 = var2088.high;
                                                } else {
                                                    var2092 = var2088.low;
                                                }
                                                var2085 = var2092 & 1 << var2079 != 0;
                                            } else {
                                                var2085 = false;
                                            }
                                        }
                                    } else {
                                        var2085 = true;
                                    }
                                    if (!var2085) {
                                        var1856 = false;
                                        break;
                                    }
                                    var2098 = var1853 - var1849;
                                    var1853 = var2098;
                                    if (var2098 < 0) {
                                        var1854 += var1855;
                                        var1853 += var1844;
                                    }
                                }
                            }
                            var1554 = var1856;
                        }
                    } else {
                        var2102 = var1563;
                        var2103 = var1576;
                        var2104 = var1585;
                        var2105 = var1598;
                        if (false) {
                            var2106 = this.isPositionEmptyWithoutOneWay;
                        } else {
                            var2106 = this.isPositionEmpty;
                        }
                        if (var2106(var1563, var1576) && var2106(var1585, var1598)) {
                            var2110 = var1598 - var1576;
                            var2111 = var1585 - var1563;
                            var2113 = (var2110 < 0 ? -var2110 : var2110);
                            var2115 = (var2111 < 0 ? -var2111 : var2111);
                            var2116 = var2113 > var2115;
                            if (var2113 > var2115) {
                                var2102 = var1576;
                                var2103 = var1563;
                                var2104 = var1598;
                                var2105 = var1585;
                            }
                            if (var2104 < var2102) {
                                var2117 = var2102;
                                var2102 = var2104;
                                var2104 = var2117;
                                var2118 = var2103;
                                var2103 = var2105;
                                var2105 = var2118;
                            }
                            var2119 = var2104 - var2102;
                            var2120 = var2105 - var2103;
                            var2124 = Math.floor((var2105 - var2103 < 0 ? -var2120 : var2120));
                            var2128 = Math.floor(var2119 / 2.0);
                            var2129 = var2103;
                            var2130 = (var2103 < var2105 ? 1 : -1);
                            var2131 = true;
                            if (var2116) {
                                var2134 = var2104 + 1;
                                for (var2135 in var2102...var2134) {
                                    var2136 = var2106(var2129, var2135);
                                    if (!var2136) {
                                        var2131 = false;
                                        break;
                                    }
                                    var2138 = var2128 - var2124;
                                    var2128 = var2138;
                                    if (var2138 < 0) {
                                        var2129 += var2130;
                                        var2128 += var2119;
                                    }
                                }
                            } else {
                                var2144 = var2104 + 1;
                                for (var2145 in var2102...var2144) {
                                    var2146 = var2106(var2145, var2129);
                                    if (!var2146) {
                                        var2131 = false;
                                        break;
                                    }
                                    var2148 = var2128 - var2124;
                                    var2128 = var2148;
                                    if (var2148 < 0) {
                                        var2129 += var2130;
                                        var2128 += var2119;
                                    }
                                }
                            }
                            var1554 = var2131;
                        } else {
                            var1554 = false;
                        }
                    }
                }
                var2153 = !var1554;
            } else {
                var2153 = true;
            }
            if (var2153 && this.isFocused) {
                viewport3 = this._level.viewport;
                tw3 = viewport3.tw;
                var2159 = () -> viewport3.zoom;
                if (var2159 == null) {
                    var2160 = null;
                } else {
                    var2160 = () -> cast(var2159(), Float);
                }
                var2161 = (var1) -> viewport3.set_zoom(cast(var1, Float));
                var2162 = var2161;
                tw3.create_(var2160, var2162, null, 1.0, null, 500.0).update(viewport3.updateSizes);
                this.isFocused = false;
            }
        }
    }

    public function open(hero: en.Hero): Void {
        var cdInst: tool.Cooldown.CdInst;
        var var31: (Void -> Float);
        var var33: ((Float) -> Void);
        var pivot2: SpritePivot;
        var var45: LibGroup;
        var var134: LibGroup;
        var var50: FrameData;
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
        var var83: Float = Math.ffloor(1.6 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(855638016);
        if (get2 == null || var83 >= get2.frames || !false) {
            if (var83 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var83;
                } else {
                    cdInst = new tool.Cooldown.CdInst(855638016, var83);
                    cd2.fastCheck.set(855638016, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        this.delayer.addS(null, () -> FlashLight.create(this._level, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 49151, 240.0, cast 1, cast 2, null), 0.2);
        var viewport2: Viewport = this._level.viewport;
        var tw2: Tweenie = viewport2.tw;
        var var30: (Void -> Dynamic) = () -> viewport2.zoom;
        if (var30 == null) {
            var31 = null;
        } else {
            var31 = () -> cast(var30(), Float);
        }
        var var32: ((Dynamic) -> Void) = (var1) -> viewport2.set_zoom(cast(var1, Float));
        var33 = var32;
        tw2.create_(var31, var33, null, 1.0, null, 500.0).update(viewport2.updateSizes);
        this.isFocused = false;
        this.chestOpenTop.alpha = 1.0;
        var spr2: HSprite = this.spr;
        if (null != null) {
            if (null.pages == null || null.pages.length == 0) {
                throw "sprite sheet has no backing texture, please generate one";
            }
            if (spr2.allocated && spr2.lib != null) {
                spr2.lib.removeChild(spr2);
            }
            spr2.lib = null;
            if (spr2.allocated) {
                spr2.lib.addChild(spr2);
            }
            if (spr2.pivot.isUndefined) {
                pivot2 = spr2.pivot;
                pivot2.centerFactorX = spr2.lib.defaultCenterX;
                pivot2.centerFactorY = spr2.lib.defaultCenterY;
                pivot2.usingFactor = true;
                pivot2.isUndefined = false;
            }
        }
        if (spr2.groupName != "U28Bank/chestBankOpenBottom") {
            spr2.groupName = "U28Bank/chestBankOpenBottom";
        }
        if (!spr2.destroyed && spr2.lib != null && spr2.groupName != null) {
            var lib3: SpriteLib = spr2.lib;
            var groupName2: String = spr2.groupName;
            if (groupName2 == null) {
                var45 = lib3.currentGroup;
            } else {
                var45 = lib3.groups.get(groupName2);
            }
            spr2.group = var45;
            var lib2: SpriteLib = spr2.lib;
            var groupName3: String = spr2.groupName;
            if (groupName3 == null) {
                var134 = lib2.currentGroup;
            } else {
                var134 = lib2.groups.get(groupName3);
            }
            if (var134 == null) {
                var50 = null;
            } else {
                var50 = var134.frames[0];
            }
            spr2.frameData = var50;
            if (spr2.frameData == null) {
                throw 'Unknown frame: ${spr2.groupName}(${0})';
            }
            if (spr2.rawTile == null) {
                spr2.rawTile = spr2.lib.pages[spr2.frameData.page].clone();
            } else {
                spr2.rawTile.setTexture(spr2.lib.pages[spr2.frameData.page].innerTex);
            }
            if (spr2.lastPage != spr2.frameData.page && spr2.onPageChange != null) {
                spr2.onPageChange();
            }
            spr2.lastPage = spr2.frameData.page;
            spr2.setFrame(0);
        } else {
            spr2.setEmptyTexture();
        }
        this._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/inter/chest_open1.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, null, null, null);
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
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        __ctx.inPos = inPos2 + 1;
        this.isOpen = input2.get(inPos2) != 0;
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos3: Int = __ctx.inPos;
        __ctx.inPos = inPos3 + 1;
        this.isFocused = input3.get(inPos3) != 0;
    }
}
