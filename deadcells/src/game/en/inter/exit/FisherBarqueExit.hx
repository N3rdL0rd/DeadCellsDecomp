// This file has been completely decompiled.
package en.inter.exit;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import ui.Confirmation;
import libs.RandDeck;
import libs.data.GetText;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSpriteBatch;
import light.TopFx;
import steam.Api;
class FisherBarqueExit extends en.inter.Exit {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.exit.FisherBarqueExit);
    public static var __eclids: Array<Int> = [60899, 52268, 47977, 38538];

    public var greetDistance: Int;
    public var isMoving: Bool;
    public var baseY: Float;
    public var yBounce: Float;
    public var sbWaterFx: HSpriteBatch;

    public function new(lvl: pr.Level, x: Int, y: Int, destLevel: String) {
        this.isMoving = false;
        super(lvl, x, y, destLevel, null, null);
        this.greetDistance = 7;
        this.hei = 96.0;
        this.radius = 48.0;
        this.onScreenPadding = 480;
    }

    public function get_frontX(): Float {
        return (this.cx + this.xr) * 24.0 + this.dir * 103;
    }

    public function get_frontY(): Float {
        return (this.cy + this.yr) * 24.0 + this.yBounce + 50.0;
    }

    public function get_backX(): Float {
        return (this.cx + this.xr) * 24.0 - this.dir * 206;
    }

    public function get_backY(): Float {
        return this.get_frontY();
    }

    public override function initSpeechDeck(): Void {
        this.speechSfxDeck = new RandDeck(null);
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_fisherman1.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_fisherman2.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_fisherman3.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_fisherman4.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_fisherman5.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_fisherman6.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_fisherman7.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_fisherman8.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.shuffle();
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.lib.get("atlas/fisherman.atlas"), "fishermanBoat/fishermanBoatIdle", 0.5, 0.8074, Const.DP_FOREGROUND, null, null, null);
        this.spr.get_anim().registerStateAnim("fishermanBoat/fishermanBoatIdle", 0, 0.2, null);
        this.spr.get_anim().registerStateAnim("fishermanBoat/fishermanBoatTalk", 1, 0.2, () -> this.cd.fastCheck.exists(226492416));
        this.baseY = (this.cy + this.yr) * 24.0;
        super.set_easeSpritePos(true);
        this.isAlwaysUpdated = true;
        var s: TopFx = new TopFx(null);
        this._level.scroller.addChildAt(s, Const.DP_ROOM_MAIN_FX);
        var assetsFx: SpriteLib = Assets.fx;
        if (assetsFx.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.sbWaterFx = new HSpriteBatch(assetsFx.pages[0], s);
        this.sbWaterFx.hasRotationScale = true;
    }

    public override function startExitCinematic(hero: en.Hero): Void {
        var game: pr.Game = pr.Game.ME;
        var var75: Bool;
        if (game != null) {
            var var6: tool.DLCId = tool.DLCId.TheQueenAndTheSea;
            tool.DLC.installMaskCacheDirty = true;
            var var37: Bool = tool.DLC.installMaskCacheDirty;
            if (var37) {
                var var9: Int;
                var9 = 0;
                var var10: Int;
                var10 = 1;
                for (var17 in Type.allEnums(tool.DLCId)) {
                    if (Api.isDlcInstalled(tool.DLC.getSteamId(var17))) {
                        var9 = var9 | var10;
                    }
                    var10 = var10 << 1;
                }
                tool.DLC.installMask = var9;
                var37 = false;
                tool.DLC.installMaskCacheDirty = false;
            }
            switch (var6) {
                case RiseOfTheGiant:
                    var37 = tool.DLC.installMask & 1 != 0;
                case BadSeed:
                    var37 = tool.DLC.installMask & 2 != 0;
                case FatalFalls:
                    var37 = tool.DLC.installMask & 4 != 0;
                case TheQueenAndTheSea:
                    var37 = tool.DLC.installMask & 8 != 0;
                case Purple:
                    var37 = tool.DLC.installMask & 16 != 0;
            }
            if (var37) {
                var75 = true;
            } else {
                var get2: String;
                get2 = Lang.t.get("Nécessite le DLC ::dlcName::", { _dlcName: tool.DLC.getDLCName(var6) });
                var get3: String;
                get3 = Lang.t.get("Aller sur la boutique || PC terminology for Shop", null);
                var var5: pr.Game;
                var5 = pr.Game.ME;
                if (var5 != null && tool.DLC.canShowStore()) {
                    var5.modalPause();
                    new Confirmation(null, get2, () -> {
        var5.resume();
        tool.DLC.showStore(var6);
        return;
    }, () -> var5.resume(), get3, Lang.t.get("Annuler", null), null);
                } else {
                    super.popError(get2, null);
                }
                var75 = false;
            }
        } else {
            var75 = false;
        }
        if (var75) {
            this.trulyStartExitCinematic(hero);
        }
    }

    public function trulyStartExitCinematic(hero: en.Hero): Void {
        var play2: AnimManager = this.spr.get_anim().play("fishermanBoat/fishermanBoatprep", null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = 0.2;
        }
        play2.play("fishermanBoat/fishermanBoatGoIdle", 99999, true);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = 0.2;
        }
        new cine.ExitLevelBarque(this._level.game, hero, this, this.destLevel);
    }

    public function onGreet(h: en.Hero): Void {
        if (cast(this._level.game.user.story.getNpcProgress(NpcId.Fisherfish), Int) < 3) {
            var gc: GameCinematic = new GameCinematic();
            gc.cm.__beginNewQueue();
            gc.cm.__add(() -> h.lookAt(this), 0, null);
            gc.cm.__add(() -> this._level.viewport.track(this, null), 0, null);
            gc.cm.__add(function() {}, 400, null);
            gc.cm.__add(() -> gc.heroWalkUntil(h, (this.cx + this.xr) * 24.0 + this.dir * 24 * 1.5, -this.dir, 2.0, null), 0, null);
            gc.cm.__add(function() {}, 0, "");
            gc.cm.__add(() -> h.lookAt(this), 0, null);
            gc.cm.__add(function() {}, 100, null);
            gc.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "So you came! || Fisherman second encounter, first time", null), null, null, null), 0, null);
            gc.cm.__add(function() {}, 0, "");
            gc.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "We'll set sail as soon as you're ready.", null), null, null, null), 0, null);
            gc.cm.__add(function() {}, 0, "");
            gc.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "Be advised that what's lurking in the Shipwreck is really... unsavory, even by my standards.", null), null, null, null), 0, null);
            gc.cm.__add(function() {}, 0, "");
            gc.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "But I'm sure you didn't come that far to get cold feet, did you?", null), null, null, null), 0, null);
            gc.cm.__add(function() {}, 0, "");
            gc.cm.__add(() -> h.spr.get_anim().stopWithStateAnims(), 0, null);
            gc.cm.__add(() -> this.closeSay(), 0, null);
            gc.cm.__add(() -> this._level.viewport.track(h, null), 0, null);
            gc.cm.__add(function() {
        var arg0Cd: tool.Cooldown = this.cd;
        arg0Cd._unsetK(899678208);
    }, 0, null);
            gc.cm.__add(function() { gc.destroyed = true; }, 0, null);
            var var103: User = this._level == null ? null : this._level.game.user;
            var103.story.incNpcProgress(NpcId.Fisherfish);
        } else {
            super.say(GetText.inlineL113(Lang.t, "Ready to go? || Fisherman asking hero before going to Shipwreck", null), null, null, null);
        }
    }

    public function canGreet(h: en.Hero): Bool {
        return true;
    }

    public override function getDestName(): String {
        if (this.destLevel == null) {
            return null;
        }
        var var3: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<Dynamic>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<Dynamic>; var name: String; var nextLevels: Array<Dynamic>; var parallax: Array<Dynamic>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<Dynamic>; var specificSubBiome: Array<Dynamic>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; };
        if (this.destLevel == null) {
            var3 = null;
        } else {
            var get2: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<Dynamic>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<Dynamic>; var name: String; var nextLevels: Array<Dynamic>; var parallax: Array<Dynamic>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<Dynamic>; var specificSubBiome: Array<Dynamic>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; } = Data.level.byId.get(this.destLevel);
            var var19: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<Dynamic>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<Dynamic>; var name: String; var nextLevels: Array<Dynamic>; var parallax: Array<Dynamic>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<Dynamic>; var specificSubBiome: Array<Dynamic>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; };
            if ((get2 : Data.Level).transitionTo != null) {
                var19 = (get2 : Data.Level).transitionTo;
            } else {
                var19 = get2;
            }
            var3 = var19;
        }
        if (var3.id == "ModedLevel" && this.destName != null) {
            return Lang.t.untranslated(this.destName);
        }
        var langT2: GetText = Lang.t;
        var langT: GetText = Lang.t;
        var var29: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<Dynamic>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<Dynamic>; var name: String; var nextLevels: Array<Dynamic>; var parallax: Array<Dynamic>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<Dynamic>; var specificSubBiome: Array<Dynamic>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; };
        if (this.destLevel == null) {
            var29 = null;
        } else {
            var get3: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<Dynamic>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<Dynamic>; var name: String; var nextLevels: Array<Dynamic>; var parallax: Array<Dynamic>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<Dynamic>; var specificSubBiome: Array<Dynamic>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; } = Data.level.byId.get(this.destLevel);
            var var36: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<Dynamic>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<Dynamic>; var name: String; var nextLevels: Array<Dynamic>; var parallax: Array<Dynamic>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<Dynamic>; var specificSubBiome: Array<Dynamic>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; };
            if ((get3 : Data.Level).transitionTo != null) {
                var36 = (get3 : Data.Level).transitionTo;
            } else {
                var36 = get3;
            }
            var29 = var36;
        }
        return GetText.inlineL113(langT2, "Sail to ::destName::", { _destName: langT.get(var29.name, null) });
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var fx2: Fx = this._level.fx;
        var sbWaterFx2: HSpriteBatch = this.sbWaterFx;
        var backX: Float = this.get_backX();
        var frontX: Float = this.get_frontX();
        fx2.waterWaveSurface(sbWaterFx2, backX + Math.random() * (frontX - backX), this.get_frontY(), 0.0, 16777215);
        this._level.fx.waterPoolSurface((this.cx + this.xr) * 24.0, this.get_frontY());
        if (!this.isMoving) {
            this.yBounce = 3.0 * Math.cos(pr.Game.ME.ftime * 0.04);
            super.setPosPixel(this.spr.x, this.baseY - this.yBounce);
        } else {
            var fx4: Fx = this._level.fx;
            var frontX2: Float = this.get_frontX();
            var frontY: Float = this.get_frontY();
            var dx2: Float = this.dx;
            fx4.fisherboatWaves(frontX2, frontY, (dx2 < 0.0 ? -dx2 : dx2) * 4.0, this.dir);
            var fx3: Fx = this._level.fx;
            var backX2: Float = this.get_backX();
            var backY: Float = this.get_backY();
            var dx3: Float = this.dx;
            fx3.fisherboatWaves(backX2, backY, (dx3 < 0.0 ? -dx3 : dx3) * 1.5, this.dir);
        }
        var var27: Bool;
        if (!this._level.game.hasCinematic()) {
            var gameHero: en.Hero = this._level.game.hero;
            var var121: Float;
            if (gameHero == null) {
                var121 = 99999.0;
            } else {
                var var123: Float;
                if (gameHero == null) {
                    var123 = 99999.0;
                } else {
                    var var133: Float;
                    var133 = this.cx + this.xr - (gameHero.cx + gameHero.xr);
                    var var147: Float;
                    var147 = this.cy + this.yr - 0.020833333333333332 * this.hei - (gameHero.cy + gameHero.yr - 0.020833333333333332 * gameHero.hei);
                    var123 = var133 * var133 + var147 * var147;
                }
                var121 = Math.sqrt(var123);
            }
            var27 = var121 <= this.greetDistance;
        } else {
            var27 = false;
        }
        var var186: Bool;
        if (var27) {
            var gameHero2: en.Hero = this._level.game.hero;
            var var33: Bool;
            if (!Std.is(gameHero2, en.inter.Door) && !Std.is(gameHero2, en.active.EtheralDoorSocle)) {
                var33 = false;
            } else {
                var var31: LevelMap;
                if (this._level == null) {
                    var31 = null;
                } else {
                    var31 = this._level.map;
                }
                var cx2: Int;
                cx2 = gameHero2.cx;
                var cy2: Int;
                cy2 = gameHero2.cy;
                var33 = cx2 < 0 || cx2 >= var31.wid || cy2 < 0 || cy2 >= var31.hei || var31.collisions[cx2 + cy2 * var31.wid] & 1 != 0;
            }
            if (var33) {
                var186 = super.sightCheckCase(gameHero2.cx - 1, gameHero2.cy, false, null) || super.sightCheckCase(gameHero2.cx + 1, gameHero2.cy, false, null);
            } else {
                var var195: Int;
                var195 = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                var var208: Int;
                var208 = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                var var217: Int;
                var217 = Std.int((gameHero2.cx + gameHero2.xr) * 24.0 / 24.0);
                var var230: Int;
                var230 = Std.int(((gameHero2.cy + gameHero2.yr) * 24.0 - gameHero2.hei * 0.5) / 24.0);
                if (null != null) {
                    var var231: Int;
                    var231 = var195;
                    var var43: Int;
                    var43 = var208;
                    var var44: Int;
                    var44 = var217;
                    var var45: Int;
                    var45 = var230;
                    var var233: LevelMap;
                    if (this._level == null) {
                        var233 = null;
                    } else {
                        var233 = this._level.map;
                    }
                    var var36: LevelMap;
                    var var51: Bool;
                    if (var195 >= 0 && var195 < var233.wid && var208 >= 0 && var208 < var233.hei) {
                        if (var195 < 0 || var195 >= var233.wid || var208 < 0 || var208 >= var233.hei || var233.collisions[var195 + var208 * var233.wid] & 1 != 0 && var233.collisions[var195 + var208 * var233.wid] & 4 == 0) {
                            if (false) {
                                if (this._level == null) {
                                    var36 = null;
                                } else {
                                    var36 = this._level.map;
                                }
                                if (var195 >= 0 && var195 < var36.wid && var208 >= 0 && var208 < var36.hei) {
                                    if (var36.collisions[var195 + var208 * var36.wid] & 8 != 0) {
                                        if (var195 < 0 || var195 >= var36.wid || var208 + 1 < 0 || var208 + 1 >= var36.hei || var36.collisions[var195 + (var208 + 1) * var36.wid] & 1 != 0) {
                                            var51 = var195 >= 0 && var195 < var36.wid && var208 - 1 >= 0 && var208 - 1 < var36.hei && var36.collisions[var195 + (var208 - 1) * var36.wid] & 512 != 0;
                                        } else {
                                            var51 = true;
                                        }
                                    } else {
                                        var51 = false;
                                    }
                                } else {
                                    var51 = false;
                                }
                            } else {
                                var51 = false;
                            }
                        } else {
                            var51 = true;
                        }
                    } else {
                        if (false) {
                            if (this._level == null) {
                                var36 = null;
                            } else {
                                var36 = this._level.map;
                            }
                            if (var195 >= 0 && var195 < var36.wid && var208 >= 0 && var208 < var36.hei) {
                                if (var36.collisions[var195 + var208 * var36.wid] & 8 != 0) {
                                    if (var195 < 0 || var195 >= var36.wid || var208 + 1 < 0 || var208 + 1 >= var36.hei || var36.collisions[var195 + (var208 + 1) * var36.wid] & 1 != 0) {
                                        var51 = var195 >= 0 && var195 < var36.wid && var208 - 1 >= 0 && var208 - 1 < var36.hei && var36.collisions[var195 + (var208 - 1) * var36.wid] & 512 != 0;
                                    } else {
                                        var51 = true;
                                    }
                                } else {
                                    var51 = false;
                                }
                            } else {
                                var51 = false;
                            }
                        } else {
                            var51 = false;
                        }
                    }
                    var var54: Bool;
                    if (!var51) {
                        var var319: LevelMap;
                        if (this._level == null) {
                            var319 = null;
                        } else {
                            var319 = this._level.map;
                        }
                        var var321: Int;
                        var321 = cast(null, Int);
                        var var324: Int;
                        var324 = var195 + var208 * var319.wid;
                        if (var324 >= var319.fastSpots.length) {
                            var54 = false;
                        } else {
                            var var55: SpotFlags;
                            var55 = var319.fastSpots[var324];
                            if (var55 != null) {
                                var var329: Int;
                                if (var321 > 31) {
                                    var329 = var55.high;
                                } else {
                                    var329 = var55.low;
                                }
                                var54 = var329 & 1 << var321 != 0;
                            } else {
                                var54 = false;
                            }
                        }
                    } else {
                        var54 = true;
                    }
                    var var445: Bool;
                    if (var54) {
                        var var335: LevelMap;
                        if (this._level == null) {
                            var335 = null;
                        } else {
                            var335 = this._level.map;
                        }
                        var var49: LevelMap;
                        var var58: Bool;
                        if (var217 >= 0 && var217 < var335.wid && var230 >= 0 && var230 < var335.hei) {
                            if (var217 < 0 || var217 >= var335.wid || var230 < 0 || var230 >= var335.hei || var335.collisions[var217 + var230 * var335.wid] & 1 != 0 && var335.collisions[var217 + var230 * var335.wid] & 4 == 0) {
                                if (false) {
                                    if (this._level == null) {
                                        var49 = null;
                                    } else {
                                        var49 = this._level.map;
                                    }
                                    if (var217 >= 0 && var217 < var49.wid && var230 >= 0 && var230 < var49.hei) {
                                        if (var49.collisions[var217 + var230 * var49.wid] & 8 != 0) {
                                            if (var217 < 0 || var217 >= var49.wid || var230 + 1 < 0 || var230 + 1 >= var49.hei || var49.collisions[var217 + (var230 + 1) * var49.wid] & 1 != 0) {
                                                var58 = var217 >= 0 && var217 < var49.wid && var230 - 1 >= 0 && var230 - 1 < var49.hei && var49.collisions[var217 + (var230 - 1) * var49.wid] & 512 != 0;
                                            } else {
                                                var58 = true;
                                            }
                                        } else {
                                            var58 = false;
                                        }
                                    } else {
                                        var58 = false;
                                    }
                                } else {
                                    var58 = false;
                                }
                            } else {
                                var58 = true;
                            }
                        } else {
                            if (false) {
                                if (this._level == null) {
                                    var49 = null;
                                } else {
                                    var49 = this._level.map;
                                }
                                if (var217 >= 0 && var217 < var49.wid && var230 >= 0 && var230 < var49.hei) {
                                    if (var49.collisions[var217 + var230 * var49.wid] & 8 != 0) {
                                        if (var217 < 0 || var217 >= var49.wid || var230 + 1 < 0 || var230 + 1 >= var49.hei || var49.collisions[var217 + (var230 + 1) * var49.wid] & 1 != 0) {
                                            var58 = var217 >= 0 && var217 < var49.wid && var230 - 1 >= 0 && var230 - 1 < var49.hei && var49.collisions[var217 + (var230 - 1) * var49.wid] & 512 != 0;
                                        } else {
                                            var58 = true;
                                        }
                                    } else {
                                        var58 = false;
                                    }
                                } else {
                                    var58 = false;
                                }
                            } else {
                                var58 = false;
                            }
                        }
                        var var59: Bool;
                        if (!var58) {
                            var var426: LevelMap;
                            if (this._level == null) {
                                var426 = null;
                            } else {
                                var426 = this._level.map;
                            }
                            var var428: Int;
                            var428 = cast(null, Int);
                            var var431: Int;
                            var431 = var217 + var230 * var426.wid;
                            if (var431 >= var426.fastSpots.length) {
                                var59 = false;
                            } else {
                                var var436: SpotFlags;
                                var436 = var426.fastSpots[var431];
                                if (var436 != null) {
                                    var var440: Int;
                                    if (var428 > 31) {
                                        var440 = var436.high;
                                    } else {
                                        var440 = var436.low;
                                    }
                                    var59 = var440 & 1 << var428 != 0;
                                } else {
                                    var59 = false;
                                }
                            }
                        } else {
                            var59 = true;
                        }
                        var445 = !var59;
                    } else {
                        var445 = true;
                    }
                    if (var445) {
                        var186 = false;
                    } else {
                        var var448: Int;
                        var448 = var230 - var208;
                        var var449: Int;
                        var449 = var217 - var195;
                        var var451: Int;
                        var451 = (var448 < 0 ? -var448 : var448);
                        var var453: Int;
                        var453 = (var449 < 0 ? -var449 : var449);
                        var var454: Bool;
                        var454 = var451 > var453;
                        if (var451 > var453) {
                            var231 = var208;
                            var43 = var195;
                            var44 = var230;
                            var45 = var217;
                        }
                        if (var44 < var231) {
                            var var455: Int;
                            var455 = var231;
                            var231 = var44;
                            var44 = var455;
                            var var456: Int;
                            var456 = var43;
                            var43 = var45;
                            var45 = var456;
                        }
                        var var457: Int;
                        var457 = var44 - var231;
                        var var458: Int;
                        var458 = var45 - var43;
                        var var460: Int;
                        var460 = Math.floor((var45 - var43 < 0 ? -var458 : var458));
                        var var464: Int;
                        var464 = Math.floor(var457 / 2.0);
                        var var63: Int;
                        var63 = var43;
                        var var64: Int;
                        var64 = (var43 < var45 ? 1 : -1);
                        var var465: Bool;
                        var465 = true;
                        if (var454) {
                            var var66: Int;
                            var66 = var44 + 1;
                            for (var466 in var231...var66) {
                                var var468: LevelMap;
                                if (this._level == null) {
                                    var468 = null;
                                } else {
                                    var468 = this._level.map;
                                }
                                var var501: LevelMap;
                                var var72: Bool;
                                if (var63 >= 0 && var63 < var468.wid && var466 >= 0 && var466 < var468.hei) {
                                    var var487: Bool;
                                    if (var63 >= 0 && var63 < var468.wid && var466 >= 0 && var466 < var468.hei) {
                                        var wid2: Int;
                                        wid2 = var468.wid;
                                        var487 = var468.collisions[var63 + var466 * var468.wid] & 1 != 0;
                                    } else {
                                        var487 = true;
                                    }
                                    if (var487) {
                                        var wid3: Int;
                                        wid3 = var468.wid;
                                        if (var468.collisions[var63 + var466 * var468.wid] & 4 == 0) {
                                            if (false) {
                                                if (this._level == null) {
                                                    var501 = null;
                                                } else {
                                                    var501 = this._level.map;
                                                }
                                                if (var63 >= 0 && var63 < var501.wid && var466 >= 0 && var466 < var501.hei) {
                                                    if (var501.collisions[var63 + var466 * var501.wid] & 8 != 0) {
                                                        if (var63 < 0 || var63 >= var501.wid || var466 + 1 < 0 || var466 + 1 >= var501.hei || var501.collisions[var63 + (var466 + 1) * var501.wid] & 1 != 0) {
                                                            var72 = var63 >= 0 && var63 < var501.wid && var466 - 1 >= 0 && var466 - 1 < var501.hei && var501.collisions[var63 + (var466 - 1) * var501.wid] & 512 != 0;
                                                        } else {
                                                            var72 = true;
                                                        }
                                                    } else {
                                                        var72 = false;
                                                    }
                                                } else {
                                                    var72 = false;
                                                }
                                            } else {
                                                var72 = false;
                                            }
                                        } else {
                                            var72 = true;
                                        }
                                    } else {
                                        var72 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (this._level == null) {
                                            var501 = null;
                                        } else {
                                            var501 = this._level.map;
                                        }
                                        if (var63 >= 0 && var63 < var501.wid && var466 >= 0 && var466 < var501.hei) {
                                            if (var501.collisions[var63 + var466 * var501.wid] & 8 != 0) {
                                                if (var63 < 0 || var63 >= var501.wid || var466 + 1 < 0 || var466 + 1 >= var501.hei || var501.collisions[var63 + (var466 + 1) * var501.wid] & 1 != 0) {
                                                    var72 = var63 >= 0 && var63 < var501.wid && var466 - 1 >= 0 && var466 - 1 < var501.hei && var501.collisions[var63 + (var466 - 1) * var501.wid] & 512 != 0;
                                                } else {
                                                    var72 = true;
                                                }
                                            } else {
                                                var72 = false;
                                            }
                                        } else {
                                            var72 = false;
                                        }
                                    } else {
                                        var72 = false;
                                    }
                                }
                                var var74: Bool;
                                if (!var72) {
                                    var var555: LevelMap;
                                    if (this._level == null) {
                                        var555 = null;
                                    } else {
                                        var555 = this._level.map;
                                    }
                                    var var557: Int;
                                    var557 = cast(null, Int);
                                    var wid4: Int;
                                    wid4 = var555.wid;
                                    var var560: Int;
                                    var560 = var63 + var466 * var555.wid;
                                    if (var560 >= var555.fastSpots.length) {
                                        var74 = false;
                                    } else {
                                        var var565: SpotFlags;
                                        var565 = var555.fastSpots[var560];
                                        if (var565 != null) {
                                            var var569: Int;
                                            if (var557 > 31) {
                                                var569 = var565.high;
                                            } else {
                                                var569 = var565.low;
                                            }
                                            var74 = var569 & 1 << var557 != 0;
                                        } else {
                                            var74 = false;
                                        }
                                    }
                                } else {
                                    var74 = true;
                                }
                                if (!var74) {
                                    var465 = false;
                                    break;
                                }
                                var var575: Int;
                                var575 = var464 - var460;
                                var464 = var575;
                                if (var575 < 0) {
                                    var63 += var64;
                                    var464 += var457;
                                }
                            }
                        } else {
                            var var581: Int;
                            var581 = var44 + 1;
                            for (var582 in var231...var581) {
                                var var584: LevelMap;
                                if (this._level == null) {
                                    var584 = null;
                                } else {
                                    var584 = this._level.map;
                                }
                                var var620: LevelMap;
                                var var675: Bool;
                                if (var582 >= 0 && var582 < var584.wid && var63 >= 0 && var63 < var584.hei) {
                                    var var606: Bool;
                                    if (var582 >= 0 && var582 < var584.wid && var63 >= 0 && var63 < var584.hei) {
                                        var wid5: Int;
                                        wid5 = var584.wid;
                                        var606 = var584.collisions[var582 + var63 * var584.wid] & 1 != 0;
                                    } else {
                                        var606 = true;
                                    }
                                    if (var606) {
                                        var wid6: Int;
                                        wid6 = var584.wid;
                                        if (var584.collisions[var582 + var63 * var584.wid] & 4 == 0) {
                                            if (false) {
                                                if (this._level == null) {
                                                    var620 = null;
                                                } else {
                                                    var620 = this._level.map;
                                                }
                                                if (var582 >= 0 && var582 < var620.wid && var63 >= 0 && var63 < var620.hei) {
                                                    if (var620.collisions[var582 + var63 * var620.wid] & 8 != 0) {
                                                        if (var582 < 0 || var582 >= var620.wid || var63 + 1 < 0 || var63 + 1 >= var620.hei || var620.collisions[var582 + (var63 + 1) * var620.wid] & 1 != 0) {
                                                            var675 = var582 >= 0 && var582 < var620.wid && var63 - 1 >= 0 && var63 - 1 < var620.hei && var620.collisions[var582 + (var63 - 1) * var620.wid] & 512 != 0;
                                                        } else {
                                                            var675 = true;
                                                        }
                                                    } else {
                                                        var675 = false;
                                                    }
                                                } else {
                                                    var675 = false;
                                                }
                                            } else {
                                                var675 = false;
                                            }
                                        } else {
                                            var675 = true;
                                        }
                                    } else {
                                        var675 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (this._level == null) {
                                            var620 = null;
                                        } else {
                                            var620 = this._level.map;
                                        }
                                        if (var582 >= 0 && var582 < var620.wid && var63 >= 0 && var63 < var620.hei) {
                                            if (var620.collisions[var582 + var63 * var620.wid] & 8 != 0) {
                                                if (var582 < 0 || var582 >= var620.wid || var63 + 1 < 0 || var63 + 1 >= var620.hei || var620.collisions[var582 + (var63 + 1) * var620.wid] & 1 != 0) {
                                                    var675 = var582 >= 0 && var582 < var620.wid && var63 - 1 >= 0 && var63 - 1 < var620.hei && var620.collisions[var582 + (var63 - 1) * var620.wid] & 512 != 0;
                                                } else {
                                                    var675 = true;
                                                }
                                            } else {
                                                var675 = false;
                                            }
                                        } else {
                                            var675 = false;
                                        }
                                    } else {
                                        var675 = false;
                                    }
                                }
                                var var685: Bool;
                                if (!var675) {
                                    var var677: LevelMap;
                                    if (this._level == null) {
                                        var677 = null;
                                    } else {
                                        var677 = this._level.map;
                                    }
                                    var var679: Int;
                                    var679 = cast(null, Int);
                                    var wid7: Int;
                                    wid7 = var677.wid;
                                    var var682: Int;
                                    var682 = var582 + var63 * var677.wid;
                                    if (var682 >= var677.fastSpots.length) {
                                        var685 = false;
                                    } else {
                                        var var688: SpotFlags;
                                        var688 = var677.fastSpots[var682];
                                        if (var688 != null) {
                                            var var692: Int;
                                            if (var679 > 31) {
                                                var692 = var688.high;
                                            } else {
                                                var692 = var688.low;
                                            }
                                            var685 = var692 & 1 << var679 != 0;
                                        } else {
                                            var685 = false;
                                        }
                                    }
                                } else {
                                    var685 = true;
                                }
                                if (!var685) {
                                    var465 = false;
                                    break;
                                }
                                var var698: Int;
                                var698 = var464 - var460;
                                var464 = var698;
                                if (var698 < 0) {
                                    var63 += var64;
                                    var464 += var457;
                                }
                            }
                        }
                        var186 = var465;
                    }
                } else {
                    var var702: Int;
                    var702 = var195;
                    var var703: Int;
                    var703 = var208;
                    var var704: Int;
                    var704 = var217;
                    var var705: Int;
                    var705 = var230;
                    var var75: ((Int, Int) -> Bool);
                    if (false) {
                        var75 = this.isPositionEmptyWithoutOneWay;
                    } else {
                        var75 = this.isPositionEmpty;
                    }
                    if (var75(var195, var208) && var75(var217, var230)) {
                        var var709: Int;
                        var709 = var230 - var208;
                        var var710: Int;
                        var710 = var217 - var195;
                        var var712: Int;
                        var712 = (var709 < 0 ? -var709 : var709);
                        var var714: Int;
                        var714 = (var710 < 0 ? -var710 : var710);
                        var var715: Bool;
                        var715 = var712 > var714;
                        if (var712 > var714) {
                            var702 = var208;
                            var703 = var195;
                            var704 = var230;
                            var705 = var217;
                        }
                        if (var704 < var702) {
                            var var716: Int;
                            var716 = var702;
                            var702 = var704;
                            var704 = var716;
                            var var717: Int;
                            var717 = var703;
                            var703 = var705;
                            var705 = var717;
                        }
                        var var718: Int;
                        var718 = var704 - var702;
                        var var719: Int;
                        var719 = var705 - var703;
                        var var723: Int;
                        var723 = Math.floor((var705 - var703 < 0 ? -var719 : var719));
                        var var727: Int;
                        var727 = Math.floor(var718 / 2.0);
                        var var728: Int;
                        var728 = var703;
                        var var729: Int;
                        var729 = (var703 < var705 ? 1 : -1);
                        var var730: Bool;
                        var730 = true;
                        if (var715) {
                            var var733: Int;
                            var733 = var704 + 1;
                            for (var734 in var702...var733) {
                                if (!var75(var728, var734)) {
                                    var730 = false;
                                    break;
                                }
                                var var737: Int;
                                var737 = var727 - var723;
                                var727 = var737;
                                if (var737 < 0) {
                                    var728 += var729;
                                    var727 += var718;
                                }
                            }
                        } else {
                            var var743: Int;
                            var743 = var704 + 1;
                            for (var744 in var702...var743) {
                                if (!var75(var744, var728)) {
                                    var730 = false;
                                    break;
                                }
                                var var747: Int;
                                var747 = var727 - var723;
                                var727 = var747;
                                if (var747 < 0) {
                                    var728 += var729;
                                    var727 += var718;
                                }
                            }
                        }
                        var186 = var730;
                    } else {
                        var186 = false;
                    }
                }
            }
        } else {
            var186 = false;
        }
        if (var186 && this.canGreet(this._level.game.hero) && !this.cd._hasSetF(520093696, 99999.0 * this.cd.baseFps, false)) {
            this.onGreet(this._level.game.hero);
        }
    }

    public override function getCLID(): Int {
        return en.inter.exit.FisherBarqueExit.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var greetDistance2: Int = this.greetDistance;
        if (greetDistance2 >= 0 && greetDistance2 < 128) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = greetDistance2;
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
            (@:privateAccess out4.b).setI32((@:privateAccess out4.pos), greetDistance2);
            @:privateAccess out4.pos += 4;
        }
        var baseY2: Float = this.baseY;
        var out5: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out5.size) < (@:privateAccess out5.pos) + 4) {
            (@:privateAccess out5.__expand(0));
        }
        if ((@:privateAccess out5.pos) & 3 == 0) {
            (@:privateAccess out5.b).setF32((@:privateAccess out5.pos), baseY2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, baseY2);
            ((@:privateAccess out5.b)).blit((@:privateAccess out5.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out5.pos += 4;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("greetDistance");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("baseY");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.inter.exit.FisherBarqueExit.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.isMoving = false;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var var9: Int = __ctx.input.get(__ctx.inPos++);
        if (var9 == 128) {
            var9 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.greetDistance = var9;
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.baseY = float;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.exit.FisherBarqueExit.__eclids;
    }

    public static function __anon_25218(): Void {
    }

    public static function __anon_25220(): Void {
    }

    public static function __anon_25222(): Void {
    }

    public static function __anon_25224(): Void {
    }

    public static function __anon_25226(): Void {
    }

    public static function __anon_25228(): Void {
    }

    public static function __anon_25230(): Void {
    }
}
