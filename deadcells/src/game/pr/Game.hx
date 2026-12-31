// This file has been completely decompiled.
package pr;

import achievements.EAchievement;
import cine.AfterZDoor;
import level.GameplayMod;
import tool.skill.OldSkill;
import level.LevelGen;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.MobsGen.MobGenInfos;
import level.Room;
import level.RoomTemplate;
import libs.Cooldown;
import libs.Cooldown.CdInst;
import ui.pause.DefaultPause;
import ui.HUD;
import ui.ModalPopUp;
import ui.Pointer;
import ui.pause.RichterPause;
import tool.ScoringMode;
import libs.Process;
import libs.Rand;
import libs.data.GetText;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpritePivot;
import libs.misc.Cinematic;
import libs.misc.Lib;
import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import steam.Api;
import ui.LogManager;
import ui.RewardPopup;
import ui.ScoringInfo;

class Game extends Process implements hxbit.Serializable {
    public static var ME: pr.Game;
    public static var KONAMI_CODE: Array<Int> = [10, 10, 12, 12, 11, 13, 11, 13, 1, 0];
    public static var KEYBOARD_KONAMI_CODE: Array<Int> = [38, 38, 40, 40, 37, 39, 37, 39, 66, 65];

    public var gameSignals: tool.signals.GameSignals;
    public var user: User;
    @:s public var data: tool.GameData;
    @:s public var dmgTracking: haxe.ds.StringMap<Float>;
    @:s public var hero: en.Hero;
    @:s public var curLevel: pr.Level;
    @:s public var subLevels: Array<pr.Level>;
    @:s public var serverStats: { var bossRune: Int; var endKind: String; var forge: Array<Float>; var hasMods: Bool; var history: Array<{ var brut: Int; var cellsEarned: Int; var level: String; var surv: Int; var tact: Int; var time: Int; }>; var isCustom: Bool; var meta: Array<String>; var runNum: Int; };
    @:s public var nextTwitchGameplayMod: GameplayMod;
    @:s public var gameplayMods: Array<GameplayMod>;
    public var outlines: Array<HSprite>;
    public var outlineColor: h3d.Vector;
    public var darkness: Array<h2d.Bitmap>;
    public var _pauseAfterFrames: Int;
    public var controller: tool.Controller.ControllerAccess;
    public var curCine: GameCinematic;
    public var konamiCodeIdx: Int = 0;
    @:s public var endGameLoots: Array<LootType>;
    public var ctrap: h2d.Interactive;
    public var hud: HUD;
    public var log: LogManager;
    public var twitch: tool.TwitchIrc;
    @:s public var twitchVotes: Array<tool.Cooldown.TwitchVote>;
    @:s public var twitchParallelSubscribers: Int = 0;
    public var voteWinMan: ui.VoteWindowManager;
    public var twitchServerSocket: tool.twitch.CustomSocketConnection;
    public var twitchServerInterface: tool.twitch.SocketFunctionMapping;
    public var scoring: ScoringMode;
    public var training: tool.training.TrainingMode;
    public var bossRush: tool.bossRush.BossRushMode;
    @:s public var bonusQuarterScrollLevels: Map<CdbKey, Bool>;
    @:s public var shopTypeChance: Int;
    @:s public var explorationBonusIncentiveLevel: String;
    public var infection: pr.Infection;
    @:s public var cursedChestsSpawnMul: Int = 1;
    @:s public var cursedChestsBonusChance: Float = 0.0;
    @:s public var endGameAchievements: Array<EAchievement>;
    @:s public var shopMimicBiomeDepth: Null<Int>;
    @:s public var spawnMimicInNextLevel: Bool;
    public var endGamePopUps: Array<(Void -> Void)> = ([] : Array<(Void -> Void)>);
    @:s public var nextCursedLevels: Array<String> = ([] : Array<String>);
    @:s public var cursedLevelsCount: Int = 0;
    public var nextLevelOverridenExit: haxe.Constraints.IMap<Dynamic, Dynamic> = new haxe.ds.StringMap<Dynamic>();
    public var keyModdedSave: haxe.ds.StringMap<Dynamic> = new haxe.ds.StringMap<Dynamic>();
    public var lockAssistModeValues: Bool = false;
    public var checkedMods: Bool = false;
    public var wasModalPause: Bool;
    public var recentSlowMos: Int = 0;
    public var lastVoteUpdate: Array<Dynamic> = [];
    public var lastChickenUpdate: String = "";
    public var lastBossUpdate: String = "";

    public function new(u: User, dat: tool.GameData) {
        this.user = u;
        this.user.game = this;
        this.data = dat;
        this.initMods();
        this.dmgTracking = new haxe.ds.StringMap<Float>();
        this.subLevels = ([] : Array<pr.Level>);
        this.gameplayMods = ([] : Array<GameplayMod>);
        this.nextTwitchGameplayMod = null;
        this.hero = en.Hero.create(this, "Beheaded");
        this.endGameLoots = ([] : Array<LootType>);
        this.endGameAchievements = ([] : Array<EAchievement>);
        if (dat.mainLevel != null && (cast Data.level.byId.get(dat.mainLevel) : Rows.LevelRow2) != null && (cast Data.level.byId.get(dat.mainLevel) : Rows.LevelRow2).group == 4) {
            this.scoring = new ScoringMode(this);
        } else {
            if (dat.mainLevel != null && (cast Data.level.byId.get(dat.mainLevel) : Rows.LevelRow2) != null && (cast Data.level.byId.get(dat.mainLevel) : Rows.LevelRow2).id == "TrainingDojo") {
                this.training = new tool.training.TrainingMode(this);
            } else {
                if (dat.mainLevel != null && (cast Data.level.byId.get(dat.mainLevel) : Rows.LevelRow2) != null && (cast Data.level.byId.get(dat.mainLevel) : Rows.LevelRow2).id == "BossRushHUB") {
                    this.bossRush = new tool.bossRush.BossRushMode(this);
                } else {
                    this.user.mainGame = this;
                }
            }
        }
        this.twitchVotes = ([] : Array<tool.Cooldown.TwitchVote>);
        if (this.data.cgData != null) {
            this.gameplayMods = this.data.cgData.getGameplayMods();
        }
        hxd.Window.getInstance().addEventTarget(this.onEvent);
        super(Main.ME);
        this.gameGenData();
    }

    public function isScoring(): Bool {
        return this.scoring != null;
    }

    public function isTraining(): Bool {
        return this.training != null;
    }

    public function isBossRush(): Bool {
        return this.bossRush != null;
    }

    public function get_isInSubMode(): Bool {
        if (!this.isScoring() && !this.isTraining()) {
            return this.isBossRush();
        }
        return true;
    }

    public function checkModsLoading(cm: Cinematic): Void {
        var linesIgnored: Array<String> = (tool.mod.CDBManager.instance != null ? cast tool.mod.CDBManager.instance.linesIgnored : null);
        if (linesIgnored == null || linesIgnored.length == 0) {
            return;
        }
        var mapMod: haxe.ds.StringMap<tool.mod.ModManager.ModState> = new haxe.ds.StringMap<tool.mod.ModManager.ModState>();
        var userActiveMods: Array<haxe.Int64> = this.user.activeMods;
        for (activeMod in userActiveMods) {
            var modState: tool.mod.ModManager.ModState;
            modState = tool.mod.ModManager.instance.findMod(activeMod);
            if (modState == null) {
                continue;
            }
            modState.updateFileList();
            for (fileName in modState.fileList) {
                for (fileIgnored in linesIgnored) {
                    if (StringTools.endsWith(fileName, fileIgnored)) {
                        mapMod.set(fileIgnored, modState);
                    }
                }
            }
        }
        var p: ModalPopUp = new ModalPopUp();
        p.text("Some mod have not been entirely loaded because of DLC security breach. Please ask mod creators to keep the \"DLC\" column untempered.", 16711680, true);
        var text: String = "Security breached on:";
        for (name in linesIgnored) {
            var str: String;
            str = text + "\n - \"" + name;
            text = str;
            if (mapMod.exists(name)) {
                text = text + "\", from mod: \"" + mapMod.get(name).name + "\"";
            }
        }
        var text2: String;
        text2 = Std.string(text);
        p.text(text2, 16724016);
        this.checkedMods = true;
        p.onClose = function() {
        if (cm != null) {
            cm.signal("pop");
        }
    };
    }

    public function gameGenData(): Void {
        var flag: Bool;
        if (!this.get_isInSubMode()) {
            var data: tool.GameData = this.data;
            var gameFlag: Null<Int> = (data.gameFlags.exists("shopMimicSpawned") ? data.gameFlags.get("shopMimicSpawned") : 0);
            flag = gameFlag == 0;
        } else {
            flag = false;
        }
        if (flag) {
            this.spawnMimicInNextLevel = false;
            var info: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: Rows.ItemRowIcon; @:optional var value0: Dynamic; @:optional var value1: Dynamic; } = (Data.truelle == null ? null : Data.truelle.byId.get("UsableShopMimicBiomeDepth"));
            var usableBiomeDepth: Array<Float> = (info == null ? null : info.value0);
            this.shopMimicBiomeDepth = Std.int(usableBiomeDepth[Std.random(usableBiomeDepth.length)]);
        }
    }

    public function transitionToLevel(): Void {
        cine.LevelTransition.goto(this.data.mainLevel);
    }

    public function initMods(): Void {
        if (this.user.activeMods == null) {
            this.user.activeMods = ([] : Array<haxe.Int64>);
        }
        tool.mod.ModManager.instance.onSaveLoaded(cast this.user.activeMods);
    }

    public function hasGameplayMod(m: GameplayMod): Bool {
        for (e in this.gameplayMods) {
            if (e == m) {
                return true;
            }
        }
        return false;
    }

    public function onReload(): Void {
        this.initMods();
        this.init();
        var s: pr.Level = null;
        for (s_it in this.subLevels) {
            s = s_it;
            s.initReload();
        }
        var s: pr.Level = null;
        for (s_it in this.subLevels) {
            s = s_it;
            s.preDeserialize();
        }
        this.data.onReload();
        tool.atk.AttackData.initPool(200);
        var s: pr.Level = null;
        for (s_it in this.subLevels) {
            s = s_it;
            s.onReload();
        }
        if (this.hero._level == null) {
            this.hero.onReload();
        }
        for (e in this.twitchVotes) {
            e.onReload();
        }
        this.curLevel.resume();
        for (s in this.subLevels) {
            s.postDeserialize();
        }
        Main.ME.fadeOut();
        Process.resizeAll();
    }

    public function prepareSave(): Bool {
        if (this.hasCinematic()) {
            return false;
        }
        if (this.destroyed) {
            return false;
        }
        for (lvl in this.subLevels) {
            if (!lvl.prepareSave()) {
                return false;
            }
        }
        if (this.hero._level != null || this.hero.prepareSave()) {
            return true;
        }
        return false;
    }

    public override function init(): Void {
        super.init();
        Main.ME.initGlobalGameUI();
        pr.Game.ME = this;
        this.gameSignals = new tool.signals.GameSignals();
        super.createRootInLayers(Main.ME.root, Const.ROOT_DP_MAIN);
        this.ctrap = new h2d.Interactive(1.0, 1.0, null, null);
        this.root.addChildAt(this.ctrap, Const.ROOT_DP_MAX);
        this.ctrap.set_cursor(null);
        this.ctrap.propagateEvents = true;
        var e: HSprite;
        this.ctrap.onMove = function(e: hxd.Event) {
        if (this.curLevel != null) {
            this.curLevel.onMouseMove(e);
        }
    };
        this.ctrap.onPush = function(e: hxd.Event) {
        if (this.curLevel != null) {
            this.curLevel.onMouseDown(e);
        }
    };
        this.ctrap.onRelease = function(e: hxd.Event) {
        if (this.curLevel != null) {
            this.curLevel.onMouseUp(e);
        }
    };
        this.ctrap.enableRightButton = true;
        Native.n34076_set_relative_mouse_mode(Main.ME.options.captureMouse);
        this.controller = Boot.ME.controller.createAccess("game", null);
        if (this.data.cgData != null) {
            this.controller.setUseCustomBindings(this.data.cgData.useCustomBindings);
        } else {
            this.controller.setUseCustomBindings(false);
        }
        var controller: tool.Controller.ControllerAccess = this.controller;
        var onActPressed: ((Null<Int>, Bool) -> Void) = this.onActPressed;
        var onActPressed3: ((Int, Bool) -> Void);
        onActPressed3 = onActPressed;
        controller.onActPressed = onActPressed3;
        this.log = new LogManager(Main.ME);
        this.hud = new HUD(this);
        this.voteWinMan = new ui.VoteWindowManager(this);
        if (this.hero._level == null) {
            HUD.ME.hide(true);
        }
        var outlines: Array<HSprite> = ([] : Array<HSprite>);
        outlines[3] = cast null;
        this.outlines = outlines;
        var outlinesLength: Int = this.outlines.length;
        for (i in 0...outlinesLength) {
            e = new HSprite(Assets.gameElements, "screenOutline", 0, null);
            if (null != null) {
                null.addChild(e);
            }
            var ePivot: SpritePivot;
            ePivot = e.pivot;
            ePivot.centerFactorX = 0.0;
            ePivot.centerFactorY = 0.0;
            ePivot.usingFactor = true;
            ePivot.isUndefined = false;
            if (null != null) {
                e.smooth = null;
            }
            var ePivot2: SpritePivot;
            ePivot2 = e.pivot;
            ePivot2.centerFactorX = 0.5;
            ePivot2.centerFactorY = 0.5;
            ePivot2.usingFactor = true;
            ePivot2.isUndefined = false;
            this.root.addChildAt(e, Const.ROOT_DP_MAX);
            var scaleX: Float;
            switch (i) {
                case 0:
                case 1:
                    e.posChanged = true;
                    scaleX = e.scaleX;
                    @:bypassAccessor e.scaleX *= -1.0;
                    e.posChanged = true;
                    scaleX = e.scaleY;
                    @:bypassAccessor e.scaleY *= -1.0;
                case 2:
                    e.posChanged = true;
                    scaleX = e.scaleX;
                    @:bypassAccessor e.scaleX *= -1.0;
                case 3:
                    e.posChanged = true;
                    scaleX = e.scaleY;
                    @:bypassAccessor e.scaleY *= -1.0;
            }
            e.alpha = 0.0;
            this.outlines[i] = e;
        }
        this.outlineColor = new h3d.Vector(cast 1, cast 1, cast 1, cast 1);
        var n: Null<Int> = 0;
        if (n == null) {
            n = 16711680;
        }
        if (ui.Console.ME.flags.exists("noVignette")) {
            var outlineColor2: h3d.Vector = this.outlineColor;
            var value: Null<Float> = cast 0;
            if (value == null) {
                value = 1.0;
            }
            var n2: Int = Std.int(cast(value, Float) * 255.0) << 24 | 0;
            @:bypassAccessor outlineColor2.x = (n2 >> 16 & 255) / 255.0;
            @:bypassAccessor outlineColor2.y = (n2 >> 8 & 255) / 255.0;
            outlineColor2.z = (n2 & 255) / 255.0;
            outlineColor2.w = (n2 >>> 24) / 255.0;
        } else {
            var outlineColor3: h3d.Vector = this.outlineColor;
            var value2: Null<Float> = cast 0;
            if (value2 == null) {
                value2 = 1.0;
            }
            var n3: Int = Std.int(cast(value2, Float) * 255.0) << 24 | cast(n, Int);
            @:bypassAccessor outlineColor3.x = (n3 >> 16 & 255) / 255.0;
            @:bypassAccessor outlineColor3.y = (n3 >> 8 & 255) / 255.0;
            outlineColor3.z = (n3 & 255) / 255.0;
            outlineColor3.w = (n3 >>> 24) / 255.0;
        }
        var t: h2d.Tile = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("darknessScreenEffect.png", hxd.res.Image); }) : hxd.res.Image).toTile();
        t.dx = -Std.int(0.5 * t.width);
        t.dy = -Std.int(0.5 * t.height);
        var darkness: Array<h2d.Bitmap> = ([] : Array<h2d.Bitmap>);
        darkness[4] = cast null;
        this.darkness = darkness;
        var darknessLength: Int = this.darkness.length;
        for (i in 0...darknessLength) {
            var e1: h2d.Bitmap;
            e1 = new h2d.Bitmap(t, null);
            this.root.addChildAt(e1, Const.ROOT_DP_MAX);
            switch (i) {
                case 0:
                case 1:
                    e1.posChanged = true;
                    @:bypassAccessor e1.scaleX *= -1.0;
                    e1.posChanged = true;
                    @:bypassAccessor e1.scaleY *= -1.0;
                case 2:
                    e1.posChanged = true;
                    @:bypassAccessor e1.scaleX *= -1.0;
                case 3:
                    e1.posChanged = true;
                    @:bypassAccessor e1.scaleY *= -1.0;
            }
            var rotation: Float;
            rotation = Math.random() * 6.28;
            e1.posChanged = true;
            @:bypassAccessor e1.rotation = rotation;
            e1.alpha = 0.6;
            e1.set_visible(false);
            this.darkness[i] = e1;
        }
        this.infection = new pr.Infection(this);
        if (this.data._twitchMode) {
            this.initTwitchConnection();
        }
        this.user.userStats.checkAchievements();
        this.user.userStats.cleanBiomesStats();
        this.user.story.cleanStoryData();
    }

    public function initTwitchConnection(): Void {
        this.twitch = new tool.TwitchIrc();
        this.twitch.onJoin = this.onTwitchJoin;
        this.twitch.onMessage = this.data.twitchNewVoteSystem ? this.refuseChatMessage : this.onTwitchMessage;
        this.twitch.onSubscribe = this.onTwitchSubscribe;
        if (this.data.twitchNewVoteSystem) {
            this.connectToTwitchExtension("twitch.dead-cells.com");
        }
    }

    public function connectToTwitchExtension(address: String): Void {
        if (this.twitchServerSocket != null && !this.twitchServerSocket.destroyed) {
            this.twitchServerSocket.destroy();
        }
        this.twitchServerSocket = new tool.twitch.CustomSocketConnection(address, null);
        if (this.twitchServerInterface != null) {
            this.twitchServerInterface.changeSocket(this.twitchServerSocket);
        } else {
            this.initExtensionBindings();
        }
    }

    public function initExtensionBindings(): Void {
        if (this.twitchServerInterface != null) {
            this.twitchServerInterface.unbindAll();
        }
        this.twitchServerInterface = new tool.twitch.SocketFunctionMapping(this.twitchServerSocket);
        this.twitchServerInterface.bind("connectionSuccessful", (_arg) -> this.updateTwitchData(true));
        this.twitchServerInterface.bind("legacyMessage", function(d: String) {
        try {
            var message: tool.TwitchMessage = tool.twitch.TwitchTools.stringToTwitchMessage(d);
            this.twitch.recentMessages.set(message.user, Sys.time());
            this.onTwitchMessage(message);
        } catch (var2:Dynamic) {
        }
    });
        this.twitchServerInterface.bind("bossAction", function(d: String) {
        try {
            var message: { var text: String; var user: String; } = tool.twitch.TwitchTools.stringToNamedMessage(d);
            if (message.user == this.data.twitchBossUser) {
                this.triggerBossAction(message.text);
            }
        } catch (var2:Dynamic) {
        }
    });
        this.twitchServerInterface.bind("chickenMessage", function(d: String): Void {
        try {
            var message = tool.twitch.TwitchTools.stringToNamedMessage(d);
            var chicken = en.tpet.CaptainChicken.getCurrent();
            if (chicken != null && {
                var messageUser = message.user;
                var current = en.tpet.CaptainChicken.getCurrent();
                current != null && current.userNick == messageUser;
            }) {
                var text = Std.string(message.text);
                chicken.say(text, null, null, null);
            }
        } catch (var1:Dynamic) {
        }
        });
    }

    public function disconnectTwitchExtension(): Void {
        if (this.twitchServerSocket != null && !this.twitchServerSocket.destroyed) {
            this.twitchServerSocket.sendMessage("disconnect", "");
            this.twitchServerSocket.destroy();
        }
        if (this.twitchServerInterface != null) {
            this.twitchServerInterface.unbindAll();
        }
    }

    public function sendTwitchExtensionMessage(type: String, data: String): Void {
        if (this.twitchServerSocket != null) {
            this.twitchServerSocket.sendMessage(type, data);
        }
    }

    public function onTwitchJoin(chan: String): Void {
    }

    public function refuseChatMessage(m: tool.TwitchMessage): Void {
        var isCommand: Bool;
        if (m.cmdId == null) {
            var twitchVotes: Array<tool.Cooldown.TwitchVote> = ([] : Array<tool.Cooldown.TwitchVote>);
            for (twitchVote in this.twitchVotes) {
                if (twitchVote.isValidVote(m)) {
                    twitchVotes.push(twitchVote);
                }
            }
            isCommand = twitchVotes.length > 0;
        } else {
            isCommand = true;
        }
        var flag: Bool;
        if (isCommand) {
            var heroCd: tool.Cooldown = this.hero.cd;
            var value: Float = 30.0 * this.hero.cd.baseFps;
            var flag2: Bool;
            if (heroCd.fastCheck.exists(817889280)) {
                flag2 = true;
            } else {
                var value2: Float;
                heroCd._setF(817889280, value, false);
                flag2 = false;
            }
            flag = !flag2;
        } else {
            flag = false;
        }
        if (flag) {
            var twitch: tool.TwitchIrc = this.twitch;
            var inlineL113: String = GetText.inlineL113(Lang.t, "Le support du chat a été désactivé par le streamer. Veuillez utiliser l'extension Twitch pour voter.", null);
            var mainChannel: String = (twitch.mainChannel == null ? "__main" : twitch.mainChannel);
            twitch.sendMessage(mainChannel, inlineL113);
        }
    }

    public function onTwitchMessage(m: tool.TwitchMessage): Void {
        for (e in this.twitchVotes) {
            if (!e.isSuspended()) {
                e.onTwitchMessage(m);
            }
        }
        if (m.cmdId != null) {
            var mCmdId: String = m.cmdId;
        } else {
            var flag: Bool;
            if (this.data.twitchChicken) {
                var mUser: String;
                mUser = m.user;
                var current: en.tpet.CaptainChicken;
                current = en.tpet.CaptainChicken.getCurrent();
                flag = current != null && current.userNick == mUser;
            } else {
                flag = false;
            }
            if (flag) {
                var chicken: en.tpet.CaptainChicken;
                chicken = en.tpet.CaptainChicken.getCurrent();
                if (Main.ME.options.twitchChickenSpeak && (m.firstWordIs(this.twitch.playerUser) || m.firstWordIs("@" + this.twitch.playerUser) || m.firstWordIs(this.twitch.playerDisplayName) || m.firstWordIs("@" + this.twitch.playerDisplayName))) {
                    var input = Std.string(m.rawWithoutFirstWord());
                    chicken.say(input, null, null, null);
                }
                var healSkill: tool.mainSkills.Heal;
                healSkill = (cast this.hero.mainSkillsManager.getEnabledMainSkill(tool.mainSkills.Heal) : tool.mainSkills.Heal);
                var flag2: Bool;
                if (!m.firstWordIs("heal") && !m.firstWordIs("potion") && !m.firstWordIs("life") || healSkill == null || !healSkill.canUse()) {
                    flag2 = false;
                } else {
                    if (!Main.ME.options.twitchFreeChicken) {
                        var mainSkill: tool.mainSkills.HealCaptainChicken;
                        mainSkill = (cast this.hero.mainSkillsManager.getMainSkill(tool.mainSkills.HealCaptainChicken) : tool.mainSkills.HealCaptainChicken);
                        flag2 = mainSkill != null && mainSkill.healCalls > 0;
                    } else {
                        flag2 = true;
                    }
                }
                if (flag2) {
                    this.log.twitch(GetText.inlineL113(Lang.t, "Votre Poulet ::user:: a choisi de vous soigner !", { _user: chicken.displayName }), null, 2875772, Assets.getItem("Flask1"));
                    var heroCd: tool.Cooldown;
                    heroCd = this.hero.cd;
                    var value: Float;
                    heroCd._setF(819986432, 10.0 * this.hero.cd.baseFps, false);
                }
                var mainSkill3: tool.mainSkills.HealCaptainChicken;
                mainSkill3 = (cast this.hero.mainSkillsManager.getMainSkill(tool.mainSkills.HealCaptainChicken) : tool.mainSkills.HealCaptainChicken);
                if (mainSkill3 != null && mainSkill3.healCalls > 0 && m.firstWordIs("noheal")) {
                    this.log.twitch(GetText.inlineL113(Lang.t, "Votre Poulet ::user:: a refusé de vous soigner !", { _user: chicken.displayName }), null, 15741212, Assets.getItem("Flask1"));
                    var mainSkill2: tool.mainSkills.HealCaptainChicken;
                    mainSkill2 = (cast this.hero.mainSkillsManager.getMainSkill(tool.mainSkills.HealCaptainChicken) : tool.mainSkills.HealCaptainChicken);
                    if (mainSkill2 != null) {
                        mainSkill2.healCalls = 0;
                    }
                }
                if (m.firstWordIs("resign")) {
                    var twitch: tool.TwitchIrc;
                    twitch = this.twitch;
                    var inlineL113: String;
                    inlineL113 = GetText.inlineL113(Lang.t, "::user:: a quitté le rôle de Poulet. Merci d'avoir prévenu :)", { _user: chicken.displayName });
                    var mainChannel: String = (twitch.mainChannel == null ? "__main" : twitch.mainChannel);
                    twitch.sendMessage(mainChannel, inlineL113);
                    this.log.twitch(GetText.inlineL113(Lang.t, "::user:: a choisi de ne plus être Poulet, un nouveau vote a été lancé.", { _user: chicken.displayName }), null, 16711680, Assets.getItem("Flask1"));
                    this.banCurrentChicken();
                }
            }
            var n: Null<Int> = 0;
            var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = this.curLevel.map.infos.flagsProps;
            var flag3: Bool;
            if (null != null) {
                flag3 = infosFlagsProps.genFlags & 1 << cast(null, Int) != 0;
            } else {
                if (null != null) {
                    flag3 = infosFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
                } else {
                    if (null != null) {
                        flag3 = infosFlagsProps.gameplayFlags & 1 << cast(null, Int) != 0;
                    } else {
                        if (n != null) {
                            flag3 = infosFlagsProps.metaFlags & 1 << cast(n, Int) != 0;
                        } else {
                            flag3 = null == null || infosFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                        }
                    }
                }
            }
            if (flag3 && m.user == this.data.twitchBossUser) {
                this.triggerBossAction(m.getFirstWord());
            }
        }
    }

    public function triggerBossAction(keyword: String): Void {
        var flag2: Bool;
        if (this.cd.fastCheck.exists(251658240)) {
            var langT: GetText = Lang.t;
            var dataTwitchBossDisplayName: String = this.data.twitchBossDisplayName;
            var getCdObject: CdInst = this.cd._getCdObject(251658240);
            var value: Float = (((getCdObject == null ? 0.0 : getCdObject.frames)) : Float) / this.cd.baseFps + 1.0;
            var n2:Int = if(value>0.0){
                var value2 = Std.int(value + 0.5);
                value2<value ? value2+1 : value2;
            } else {
                if (value < 0.0) {
                    var value2 = Std.int(value - 0.5);
                    value2<value ? value2+1 : value2;
                } else {
                    0;
                }
            };
            var errorMessage: String = GetText.inlineL113(langT, "::user:: Attendez ::t:: sec avant de lancer une nouvelle attaque de boss", { _user: dataTwitchBossDisplayName, _t: n2 });
            if (this.data.twitchNewVoteSystem) {
                this.sendTwitchExtensionMessage("bossError", errorMessage);
            } else {
                var cd2: Cooldown;
                cd2 = this.cd;
                var value3: Float;
                value3 = 5.0 * this.cd.baseFps;
                if (cd2.fastCheck.exists(255852544)) {
                    flag2 = true;
                } else {
                    var value4: Float;
                    cd2._setCd(255852544, value3, false, null);
                    flag2 = false;
                }
                if (!flag2) {
                    var twitch: tool.TwitchIrc;
                    twitch = this.twitch;
                    var mainChannel: String = (twitch.mainChannel == null ? "__main" : twitch.mainChannel);
                    twitch.sendMessage(mainChannel, errorMessage);
                }
            }
        } else {
            var boss: en.mob.Boss = (pr.Level.inlineL41(this.curLevel.entitiesByClass, 44161) : Array<en.mob.Boss>)[0];
            var hero: en.Hero;
            var flag: Bool;
            if (boss != null && boss.life > 0 && !boss.destroyed && this.hero != null) {
                hero = this.hero;
                flag = hero.life > 0 && !hero.destroyed;
            } else {
                flag = false;
            }
            if (flag) {
                var keywordIsValid: Bool;
                keywordIsValid = true;
                var i: Int;
                var curLevelMap: LevelMap;
                var e: en.Mob;
                var n: Int;
                var wid: Float;
                var info: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: Rows.ItemRowIcon; @:optional var value0: Dynamic; @:optional var value1: Dynamic; };
                var mobDmgTier: Int;
                var a: tool.atk.AttackData;
                switch (keyword) {
                    case "bombs":
                        for (_ in 0...10) {
                            var r: Int;
                            r = 3;
                            var g: en.gr.TwitchEnemyGrenade;
                            g = new en.gr.TwitchEnemyGrenade(boss);
                            g.init();
                            var dx=(0.2 + Math.random() * 0.49999999999999994) * (Std.random(2) * 2 - 1);var dy=0.3+Math.random()*0.39999999999999997;g.throwFree(dx,-dy);
                            var value5: Float;
                            value5 = 3.0 + Math.random() * 0.5;
                            var gCd: tool.Cooldown;
                            gCd = g.cd;
                            var frames = Math.ffloor(value5 * g.cd.baseFps * 1000.0) / 1000.0; var value6 = (cast gCd.fastCheck:haxe.ds.IntMap<tool.Cooldown.ToolCdInst>).get(369098752);
                            var cdInst: tool.Cooldown.ToolCdInst;
                            if (value6 != null && frames < value6.frames && false) {
                            } else {
                                if (frames <= 0.0 && value6 != null) {
                                    if (value6 != null) {
                                        gCd.cdList.remove(value6);
                                        value6.frames = 0.0;
                                        gCd.fastCheck.remove(value6.k);
                                    }
                                } else {
                                    if (value6 != null) {
                                        value6.frames = frames;
                                    } else {
                                        cdInst = new tool.Cooldown.ToolCdInst(369098752, frames);
                                        gCd.fastCheck.set(369098752, cdInst);
                                        gCd.cdList.push(cdInst);
                                    }
                                }
                            }
                            var warnCircle: (Void -> Void);
                            warnCircle = () -> this.curLevel.fx.warnCircle((g.cx + g.xr) * 24.0, (g.cy + g.yr) * 24.0 - g.hei * 0.5, r * 24, 0.5, 16711680);
                            g.onAboutToExplode = warnCircle;
                            g.onTrigger = () -> {
                                var e: tool.Team.TeamIterator;
                                var value9:Float;
                                var value10: Float;
                                var flag2: Bool;
                                var tr0_var361_2:Bool;var flag3:Bool;var value11:Float;var value12:Float;var intensityFromDist:Float;var value13:Float;var is2:Bool;
                                var parent2: Entity;
                                this.curLevel.fx.deflagration((g.cx + g.xr) * 24.0, (g.cy + g.yr) * 24.0 - g.hei * 0.5, r * 24, 16711680, 2154421);
                                if (boss._team == null) {
                                    e = null;
                                } else {
                                    var team: tool.Team = boss._team;
                                    e = team.opponentsIterator.reset(team);
                                }
                                while (e.hasNext()) {
                                    var e1: Entity = e.next();
                                    if (e1.canBeHitBy(g)) {
                                        if (e1 == null) {
                                            value9 = 99999.0;
                                        } else {
                                            var gx=(g.cx+g.xr)*24.0;
                                            var gy=(g.cy+g.yr)*24.0-g.hei*0.5;
                                            var ex=(e1.cx+e1.xr)*24.0;
                                            var ey=(e1.cy+e1.yr)*24.0-e1.hei*0.5;
                                            value9=Math.sqrt((gx-ex)*(gx-ex)+(gy-ey)*(gy-ey));
                                        }
                                        flag2 = value9 <= e1.radius + r * 24;
                                    } else {
                                        flag2 = false;
                                    }
                                    if (flag2) {
                                        var tr0_var9: level.LevelMap;
                                        var tr0_var129: level.LevelMap;
                                        var tr0_var16: level.LevelMap;
                                        var tr0_var215: level.LevelMap;
                                        var tr0_var41: level.LevelTypes.SpotFlags;
                                        var tr0_var231: level.LevelMap;
                                        var tr0_var35: level.LevelMap;
                                        var tr0_var322: level.LevelMap;
                                        var tr0_var332: level.LevelTypes.SpotFlags;
                                        var tr0_var354: Int;
                                        var tr0_var364: level.LevelMap;
                                        var tr0_var397: level.LevelMap;
                                        var tr0_var451: level.LevelMap;
                                        var tr0_var461: level.LevelTypes.SpotFlags;
                                        var tr0_var480: level.LevelMap;
                                        var tr0_var516: level.LevelMap;
                                        var tr0_var573: level.LevelMap;
                                        var tr0_var584: level.LevelTypes.SpotFlags;
                                        var tr0_var615: Int;
                                        var tr0_rtFlag0:Bool = false;
                                        var tr0_rtLimit0:Null<Int> = null;
                                        var tr0_rtOwner0:Entity = g;
                                        var tr0_var13: Bool;
                                        if (Std.is(e1, en.inter.Door) || Std.is(e1, en.active.EtheralDoorSocle)) {
                                            if (g._level == null) {
                                                tr0_var9 = null;
                                            } else {
                                                tr0_var9 = g._level.map;
                                            }
                                            var tr0_eCx: Int = e1.cx;
                                            var tr0_eCy: Int = e1.cy;
                                            tr0_var13 = tr0_var9.hasColl(tr0_eCx, tr0_eCy);
                                        } else {
                                            tr0_var13 = false;
                                        }
                                        if (tr0_var13) {
                                            tr0_var361_2 = g.sightCheckCase(e1.cx - 1, e1.cy, (null : Null<Int>)) || g.sightCheckCase(e1.cx + 1, e1.cy, (null : Null<Int>));
                                        } else {
                                            var tr0_var95: Int = Std.int((g.cx + g.xr) * 24.0 / 24.0);
                                            var tr0_var106: Int = Std.int(((g.cy + g.yr) * 24.0 - g.hei * 0.5) / 24.0);
                                            var tr0_var115: Int = Std.int((e1.cx + e1.xr) * 24.0 / 24.0);
                                            var tr0_var126: Int = Std.int(((e1.cy + e1.yr) * 24.0 - e1.hei * 0.5) / 24.0);
                                            if (tr0_rtLimit0 != null) {
                                                var tr0_var127: Int = tr0_var95;
                                                var tr0_var29: Int = tr0_var106;
                                                var tr0_var30: Int = tr0_var115;
                                                var tr0_var31: Int = tr0_var126;
                                                if (tr0_rtOwner0._level == null) {
                                                    tr0_var129 = null;
                                                } else {
                                                    tr0_var129 = tr0_rtOwner0._level.map;
                                                }
                                                var tr0_var37: Bool;
                                                if (!(tr0_var95 >= 0 && tr0_var95 < tr0_var129.wid && tr0_var106 >= 0 && tr0_var106 < tr0_var129.hei) || tr0_var129.hasColl(tr0_var95, tr0_var106) && tr0_var129.collisions[tr0_var95 + tr0_var106 * tr0_var129.wid] & 4 == 0) {
                                                    if (tr0_rtFlag0) {
                                                        if (tr0_rtOwner0._level == null) {
                                                            tr0_var16 = null;
                                                        } else {
                                                            tr0_var16 = tr0_rtOwner0._level.map;
                                                        }
                                                        if (tr0_var95 >= 0 && tr0_var95 < tr0_var16.wid && tr0_var106 >= 0 && tr0_var106 < tr0_var16.hei) {
                                                            if (tr0_var16.collisions[tr0_var95 + tr0_var106 * tr0_var16.wid] & 8 != 0) {
                                                                if (tr0_var16.hasColl(tr0_var95, tr0_var106 + 1)) {
                                                                    var tr0_rtIndex = tr0_var106 - 1;
                                                                    tr0_var37 = tr0_var95 >= 0 && tr0_var95 < tr0_var16.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var16.hei && tr0_var16.collisions[tr0_var95 + (tr0_rtIndex) * tr0_var16.wid] & 512 != 0;
                                                                } else {
                                                                    tr0_var37 = true;
                                                                }
                                                            } else {
                                                                tr0_var37 = false;
                                                            }
                                                        } else {
                                                            tr0_var37 = false;
                                                        }
                                                    } else {
                                                        tr0_var37 = false;
                                                    }
                                                } else {
                                                    tr0_var37 = true;
                                                }
                                                var tr0_var40: Bool;
                                                if (!tr0_var37) {
                                                    if (tr0_rtOwner0._level == null) {
                                                        tr0_var215 = null;
                                                    } else {
                                                        tr0_var215 = tr0_rtOwner0._level.map;
                                                    }
                                                    var tr0_var217: Int = cast(tr0_rtLimit0, Int);
                                                    var tr0_var220: Int = tr0_var95 + tr0_var106 * tr0_var215.wid;
                                                    if (tr0_var220 >= tr0_var215.fastSpots.length) {
                                                        tr0_var40 = false;
                                                    } else {
                                                        tr0_var41 = tr0_var215.fastSpots[tr0_var220];
                                                        if (tr0_var41 != null && (tr0_var217 > 31 ? tr0_var41.high : tr0_var41.low) & 1 << tr0_var217 != 0) { tr0_var40 = true; } else { tr0_var40 = false; }
                                                    }
                                                } else {
                                                    tr0_var40 = true;
                                                }
                                                var tr0_var341: Bool;
                                                if (tr0_var40) {
                                                    if (tr0_rtOwner0._level == null) {
                                                        tr0_var231 = null;
                                                    } else {
                                                        tr0_var231 = tr0_rtOwner0._level.map;
                                                    }
                                                    var tr0_var44: Bool;
                                                    if (!(tr0_var115 >= 0 && tr0_var115 < tr0_var231.wid && tr0_var126 >= 0 && tr0_var126 < tr0_var231.hei) || tr0_var231.hasColl(tr0_var115, tr0_var126) && tr0_var231.collisions[tr0_var115 + tr0_var126 * tr0_var231.wid] & 4 == 0) {
                                                        if (tr0_rtFlag0) {
                                                            if (tr0_rtOwner0._level == null) {
                                                                tr0_var35 = null;
                                                            } else {
                                                                tr0_var35 = tr0_rtOwner0._level.map;
                                                            }
                                                            if (tr0_var115 >= 0 && tr0_var115 < tr0_var35.wid && tr0_var126 >= 0 && tr0_var126 < tr0_var35.hei) {
                                                                if (tr0_var35.collisions[tr0_var115 + tr0_var126 * tr0_var35.wid] & 8 != 0) {
                                                                    if (tr0_var35.hasColl(tr0_var115, tr0_var126 + 1)) {
                                                                        var tr0_rtIndex = tr0_var126 - 1;
                                                                        tr0_var44 = tr0_var115 >= 0 && tr0_var115 < tr0_var35.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var35.hei && tr0_var35.collisions[tr0_var115 + (tr0_rtIndex) * tr0_var35.wid] & 512 != 0;
                                                                    } else {
                                                                        tr0_var44 = true;
                                                                    }
                                                                } else {
                                                                    tr0_var44 = false;
                                                                }
                                                            } else {
                                                                tr0_var44 = false;
                                                            }
                                                        } else {
                                                            tr0_var44 = false;
                                                        }
                                                    } else {
                                                        tr0_var44 = true;
                                                    }
                                                    var tr0_var45: Bool;
                                                    if (!tr0_var44) {
                                                        if (tr0_rtOwner0._level == null) {
                                                            tr0_var322 = null;
                                                        } else {
                                                            tr0_var322 = tr0_rtOwner0._level.map;
                                                        }
                                                        var tr0_var324: Int = cast(tr0_rtLimit0, Int);
                                                        var tr0_var327: Int = tr0_var115 + tr0_var126 * tr0_var322.wid;
                                                        if (tr0_var327 >= tr0_var322.fastSpots.length) {
                                                            tr0_var45 = false;
                                                        } else {
                                                            tr0_var332 = tr0_var322.fastSpots[tr0_var327];
                                                            if (tr0_var332 != null && (tr0_var324 > 31 ? tr0_var332.high : tr0_var332.low) & 1 << tr0_var324 != 0) { tr0_var45 = true; } else { tr0_var45 = false; }
                                                        }
                                                    } else {
                                                        tr0_var45 = true;
                                                    }
                                                    tr0_var341 = !tr0_var45;
                                                } else {
                                                    tr0_var341 = true;
                                                }
                                                if (tr0_var341) {
                                                    tr0_var361_2 = false;
                                                } else {
                                                    var tr0_var344: Int = tr0_var126 - tr0_var106;
                                                    var tr0_var345: Int = tr0_var115 - tr0_var95;
                                                    var tr0_var347: Int = (tr0_var344 < 0 ? -tr0_var344 : tr0_var344);
                                                    var tr0_var349: Int = (tr0_var345 < 0 ? -tr0_var345 : tr0_var345);
                                                    var tr0_var350: Bool = tr0_var347 > tr0_var349;
                                                    if (tr0_var350) {
                                                        tr0_var127 = tr0_var106;
                                                        tr0_var29 = tr0_var95;
                                                        tr0_var30 = tr0_var126;
                                                        tr0_var31 = tr0_var115;
                                                    }
                                                    if (tr0_var30 < tr0_var127) {
                                                        var tr0_var351: Int = tr0_var127;
                                                        tr0_var127 = tr0_var30;
                                                        tr0_var30 = tr0_var351;
                                                        var tr0_var352: Int = tr0_var29;
                                                        tr0_var29 = tr0_var31;
                                                        tr0_var31 = tr0_var352;
                                                    }
                                                    var tr0_var353: Int = tr0_var30 - tr0_var127;
                                                    var tr0_var354: Int = tr0_var31 - tr0_var29;
                                                    var tr0_var356T: Int = (tr0_var354 < 0 ? -tr0_var354 : tr0_var354);
                                                    var tr0_var356: Int = Math.floor(tr0_var356T);
                                                    var tr0_var360: Int = Math.floor(tr0_var353 / 2.0);
                                                    var tr0_var49: Int = tr0_var29;
                                                    var tr0_var50: Int = (tr0_var29 < tr0_var31 ? 1 : -1);
                                                    var tr0_var361: Bool = true;
                                                    if (tr0_var350) {
                                                        for (tr0_var362 in tr0_var127...(tr0_var30 + 1)) {
                                                            if (tr0_rtOwner0._level == null) {
                                                                tr0_var364 = null;
                                                            } else {
                                                                tr0_var364 = tr0_rtOwner0._level.map;
                                                            }
                                                            var tr0_var58: Bool;
                                                            if (!(tr0_var49 >= 0 && tr0_var49 < tr0_var364.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var364.hei) || (tr0_var49 >= 0 && tr0_var49 < tr0_var364.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var364.hei ? tr0_var364.collisions[tr0_var49 + tr0_var362 * tr0_var364.wid] & 1 != 0 : true) && tr0_var364.collisions[tr0_var49 + tr0_var362 * tr0_var364.wid] & 4 == 0) {
                                                                if (tr0_rtFlag0) {
                                                                    if (tr0_rtOwner0._level == null) {
                                                                        tr0_var397 = null;
                                                                    } else {
                                                                        tr0_var397 = tr0_rtOwner0._level.map;
                                                                    }
                                                                    if (tr0_var49 >= 0 && tr0_var49 < tr0_var397.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var397.hei) {
                                                                        if (tr0_var397.collisions[tr0_var49 + tr0_var362 * tr0_var397.wid] & 8 != 0) {
                                                                            if (tr0_var397.hasColl(tr0_var49, tr0_var362 + 1)) {
                                                                                var tr0_rtIndex = tr0_var362 - 1;
                                                                                tr0_var58 = tr0_var49 >= 0 && tr0_var49 < tr0_var397.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var397.hei && tr0_var397.collisions[tr0_var49 + (tr0_rtIndex) * tr0_var397.wid] & 512 != 0;
                                                                            } else {
                                                                                tr0_var58 = true;
                                                                            }
                                                                        } else {
                                                                            tr0_var58 = false;
                                                                        }
                                                                    } else {
                                                                        tr0_var58 = false;
                                                                    }
                                                                } else {
                                                                    tr0_var58 = false;
                                                                }
                                                            } else {
                                                                tr0_var58 = true;
                                                            }
                                                            var tr0_var60: Bool;
                                                            if (!tr0_var58) {
                                                                if (tr0_rtOwner0._level == null) {
                                                                    tr0_var451 = null;
                                                                } else {
                                                                    tr0_var451 = tr0_rtOwner0._level.map;
                                                                }
                                                                var tr0_var453: Int = cast(tr0_rtLimit0, Int);
                                                                var tr0_var456: Int = tr0_var49 + tr0_var362 * tr0_var451.wid;
                                                                if (tr0_var456 >= tr0_var451.fastSpots.length) {
                                                                    tr0_var60 = false;
                                                                } else {
                                                                    tr0_var461 = tr0_var451.fastSpots[tr0_var456];
                                                                    if (tr0_var461 != null && (tr0_var453 > 31 ? tr0_var461.high : tr0_var461.low) & 1 << tr0_var453 != 0) { tr0_var60 = true; } else { tr0_var60 = false; }
                                                                }
                                                            } else {
                                                                tr0_var60 = true;
                                                            }
                                                            if (!tr0_var60) {
                                                                tr0_var361 = false;
                                                                break;
                                                            }
                                                            var tr0_var471: Int = tr0_var360 - tr0_var356;
                                                            tr0_var360 = tr0_var471;
                                                            if (tr0_var471 < 0) {
                                                                tr0_var49 += tr0_var50;
                                                                tr0_var360 += tr0_var353;
                                                            }
                                                        }
                                                    } else {
                                                        for (tr0_var478 in tr0_var127...(tr0_var30 + 1)) {
                                                            if (tr0_rtOwner0._level == null) {
                                                                tr0_var480 = null;
                                                            } else {
                                                                tr0_var480 = tr0_rtOwner0._level.map;
                                                            }
                                                            var tr0_var571: Bool;
                                                            if (!(tr0_var478 >= 0 && tr0_var478 < tr0_var480.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var480.hei) || (tr0_var478 >= 0 && tr0_var478 < tr0_var480.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var480.hei ? tr0_var480.collisions[tr0_var478 + tr0_var49 * tr0_var480.wid] & 1 != 0 : true) && tr0_var480.collisions[tr0_var478 + tr0_var49 * tr0_var480.wid] & 4 == 0) {
                                                                if (tr0_rtFlag0) {
                                                                    if (tr0_rtOwner0._level == null) {
                                                                        tr0_var516 = null;
                                                                    } else {
                                                                        tr0_var516 = tr0_rtOwner0._level.map;
                                                                    }
                                                                    if (tr0_var478 >= 0 && tr0_var478 < tr0_var516.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var516.hei) {
                                                                        if (tr0_var516.collisions[tr0_var478 + tr0_var49 * tr0_var516.wid] & 8 != 0) {
                                                                            if (tr0_var516.hasColl(tr0_var478, tr0_var49 + 1)) {
                                                                                var tr0_rtIndex = tr0_var49 - 1;
                                                                                tr0_var571 = tr0_var478 >= 0 && tr0_var478 < tr0_var516.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var516.hei && tr0_var516.collisions[tr0_var478 + (tr0_rtIndex) * tr0_var516.wid] & 512 != 0;
                                                                            } else {
                                                                                tr0_var571 = true;
                                                                            }
                                                                        } else {
                                                                            tr0_var571 = false;
                                                                        }
                                                                    } else {
                                                                        tr0_var571 = false;
                                                                    }
                                                                } else {
                                                                    tr0_var571 = false;
                                                                }
                                                            } else {
                                                                tr0_var571 = true;
                                                            }
                                                            var tr0_var581: Bool;
                                                            if (!tr0_var571) {
                                                                if (tr0_rtOwner0._level == null) {
                                                                    tr0_var573 = null;
                                                                } else {
                                                                    tr0_var573 = tr0_rtOwner0._level.map;
                                                                }
                                                                var tr0_var575: Int = cast(tr0_rtLimit0, Int);
                                                                var tr0_var578: Int = tr0_var478 + tr0_var49 * tr0_var573.wid;
                                                                if (tr0_var578 >= tr0_var573.fastSpots.length) {
                                                                    tr0_var581 = false;
                                                                } else {
                                                                    tr0_var584 = tr0_var573.fastSpots[tr0_var578];
                                                                    if (tr0_var584 != null && (tr0_var575 > 31 ? tr0_var584.high : tr0_var584.low) & 1 << tr0_var575 != 0) { tr0_var581 = true; } else { tr0_var581 = false; }
                                                                }
                                                            } else {
                                                                tr0_var581 = true;
                                                            }
                                                            if (!tr0_var581) {
                                                                tr0_var361 = false;
                                                                break;
                                                            }
                                                            var tr0_var594: Int = tr0_var360 - tr0_var356;
                                                            tr0_var360 = tr0_var594;
                                                            if (tr0_var594 < 0) {
                                                                tr0_var49 += tr0_var50;
                                                                tr0_var360 += tr0_var353;
                                                            }
                                                        }
                                                    }
                                                    tr0_var361_2 = tr0_var361;
                                                }
                                            } else {
                                                var tr0_var598: Int = tr0_var95;
                                                var tr0_var599: Int = tr0_var106;
                                                var tr0_var600: Int = tr0_var115;
                                                var tr0_var601: Int = tr0_var126;
                                                var tr0_var61: ((Int, Int) -> Bool) = (tr0_rtFlag0 ? g.isPositionEmptyWithoutOneWay : g.isPositionEmpty);
                                                if (!(tr0_var61(tr0_var95, tr0_var106) && tr0_var61(tr0_var115, tr0_var126))) {
                                                    tr0_var361_2 = false;
                                                } else {
                                                    var tr0_var605: Int = tr0_var126 - tr0_var106;
                                                    var tr0_var606: Int = tr0_var115 - tr0_var95;
                                                    var tr0_var608: Int = (tr0_var605 < 0 ? -tr0_var605 : tr0_var605);
                                                    var tr0_var610: Int = (tr0_var606 < 0 ? -tr0_var606 : tr0_var606);
                                                    var tr0_var611: Bool = tr0_var608 > tr0_var610;
                                                    if (tr0_var611) {
                                                        tr0_var598 = tr0_var106;
                                                        tr0_var599 = tr0_var95;
                                                        tr0_var600 = tr0_var126;
                                                        tr0_var601 = tr0_var115;
                                                    }
                                                    if (tr0_var600 < tr0_var598) {
                                                        var tr0_var612: Int = tr0_var598;
                                                        tr0_var598 = tr0_var600;
                                                        tr0_var600 = tr0_var612;
                                                        var tr0_var613: Int = tr0_var599;
                                                        tr0_var599 = tr0_var601;
                                                        tr0_var601 = tr0_var613;
                                                    }
                                                    var tr0_var614: Int = tr0_var600 - tr0_var598;
                                                    var tr0_var615: Int = tr0_var601 - tr0_var599;
                                                    var tr0_var619T: Int = (tr0_var615 < 0 ? -tr0_var615 : tr0_var615);
                                                    var tr0_var619: Int = Math.floor(tr0_var619T);
                                                    var tr0_var623: Int = Math.floor(tr0_var614 / 2.0);
                                                    var tr0_var624: Int = tr0_var599;
                                                    var tr0_var625: Int = (tr0_var599 < tr0_var601 ? 1 : -1);
                                                    var tr0_var626: Bool = true;
                                                    if (tr0_var611) {
                                                        for (tr0_var630 in tr0_var598...(tr0_var600 + 1)) {
                                                            if (!tr0_var61(tr0_var624, tr0_var630)) {
                                                                tr0_var626 = false;
                                                                break;
                                                            }
                                                            var tr0_var633: Int = tr0_var623 - tr0_var619;
                                                            tr0_var623 = tr0_var633;
                                                            if (tr0_var633 < 0) {
                                                                tr0_var624 += tr0_var625;
                                                                tr0_var623 += tr0_var614;
                                                            }
                                                        }
                                                    } else {
                                                        for (tr0_var640 in tr0_var598...(tr0_var600 + 1)) {
                                                            if (!tr0_var61(tr0_var640, tr0_var624)) {
                                                                tr0_var626 = false;
                                                                break;
                                                            }
                                                            var tr0_var643: Int = tr0_var623 - tr0_var619;
                                                            tr0_var623 = tr0_var643;
                                                            if (tr0_var643 < 0) {
                                                                tr0_var624 += tr0_var625;
                                                                tr0_var623 += tr0_var614;
                                                            }
                                                        }
                                                    }
                                                    tr0_var361_2 = tr0_var626;
                                                }
                                            }
                                        }
                                    } else {
                                        tr0_var361_2 = false;
                                    }
                                    if (tr0_var361_2) {
                                        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(boss, 8, null);
                                        tool.atk.AttackUtils.hit(a, e1);
                                        if (a.isSuccess()) {
                                            e1.bump(0.0, -0.2, null);
                                        }
                                    }
                                }
                                if (g._level != null) {
                                    var gen:Null<Int> = null; var loot:Null<Int>=null;        var n3: Null<Int> = 5;var meta:Null<Int>=null;var visual:Null<Int>=null;
                                    var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = g._level.map.infos.flagsProps;
                                    if (gen != null) {
                                        flag3 = infosFlagsProps.genFlags & 1 << cast(gen, Int) != 0;
                                    } else {
                                        if (loot != null) {
                                            flag3 = infosFlagsProps.lootFlags & 1 << cast(loot, Int) != 0;
                                        } else {
                                            if (n3 != null) {
                                                flag3 = infosFlagsProps.gameplayFlags & 1 << cast(n3, Int) != 0;
                                            } else {
                                                if (meta != null) {
                                                    flag3 = infosFlagsProps.metaFlags & 1 << cast(meta, Int) != 0;
                                                } else {
                                                    if(visual!=null) flag3=infosFlagsProps.visualFlags & 1 << cast(visual,Int) != 0; else flag3=true;
                                                }
                                            }
                                        }
                                    }
                                    if (flag3) {
                                        for (listCurrentQuadElement in g._level.listCurrentQuadElements) {
                                            if (listCurrentQuadElement == null) {
                                                value11 = 99999.0;
                                            } else {
                                                if (listCurrentQuadElement == null) {
                                                    value12 = 99999.0;
                                                } else {
                                                    var h=0.020833333333333332;var dx=g.cx+g.xr-(listCurrentQuadElement.cx+listCurrentQuadElement.xr);
                                                    var dy=g.cy+g.yr-h*g.hei-(listCurrentQuadElement.cy+listCurrentQuadElement.yr-h*listCurrentQuadElement.hei);value12=dx*dx+dy*dy;
                                                }
                                                value11 = Math.sqrt(value12);
                                            }
                                            if (value11 < r) {
                                                var value13 = 8.0 * g.getIntensityFromDist(listCurrentQuadElement,r);
                                                if(value13 <= 0.0){
                                                    continue;
                                                }
                                                var is2=true;
                                                if (g.parent != null) {
                                                    var parent:Entity=g.parent;is2=Std.is(parent,en.Hero);
                                                }
                                                if (is2) {
                                                    tool.atk.AttackUtils.createFromHeroAndHit(g.parent, value13, null, listCurrentQuadElement);
                                                } else {
                                                    tool.atk.AttackUtils.createFromMobAndHit(g.parent, value13, null, listCurrentQuadElement);
                                                }
                                            }
                                        }
                                    }
                                }
                                return;
                            };
                        }
                    case "flies":
                        for(_ in 0...8){
                            e = en.Mob.create("Fly", this.curLevel, boss.cx, boss.cy, this.curLevel.map.mobDmgTier);
                            e.bump((0.3 + Math.random() * 0.5) * (Std.random(2) * 2 - 1), -(0.3 + Math.random() * 0.2), null);
                            e.setAffectS(63, 3.0);
                            e.setAffectS(8, 0.7 + Math.random() * 0.8);
                            e.setNemesisTarget(this.hero);
                        }
                    case "rain":
                        var n = Std.int(cast 25);
                        var wid = 24.0 * (cast 20);
                        for (i in 0...n) {
                            if (Data.truelle == null) {
                                info = null;
                            } else {
                                info = Data.truelle.byId.get("TwitchBossRainDmg");
                            }
                            a = tool.atk.AttackUtils.createFromMob(null, ((info==null ? null : info.value0):Array<Float>), this.curLevel.map.mobDmgTier);
                            var ang: Float;
                            ang = 1.37;
                            var b: en.bu.MagicBall;
                            b = new en.bu.MagicBall(boss, a, ang, 0.15 + Math.random() * 0.15, 8408543);
                            b.init();
                            b.initOrigin((boss.cx + boss.xr) * 24.0 - 120.0 - wid * 0.5 + i / (n - 1) * wid + Math.random() * 12.0 * (Std.random(2) * 2 - 1), (boss.cy + boss.yr) * 24.0 - boss.hei * 0.5 - 360.0);
                            b.ignoreWalls = true;
                            b.maxDist = (cast 11) * 4.0 * 24.0;
                            var value7: Float;
                            var amount:Float=cast 3;value7=Math.random()*amount;
                            b.bulletDelayF = (value7 <= 0.0 ? 0.0 : 60.0 * value7);
                        }
                    case "zombies":
                        for(_ in 0...8){
                            e = en.Mob.create("Zombie", this.curLevel, boss.cx, boss.cy, this.curLevel.map.mobDmgTier);
                            e.bump((0.3 + Math.random() * 0.5) * (Std.random(2) * 2 - 1), -(0.3 + Math.random() * 0.2), null);
                            e.setAffectS(63, 3.0);
                            e.setAffectS(8, 0.7 + Math.random() * 0.8);
                            e.setNemesisTarget(this.hero);
                        }
                    default:
                        keywordIsValid = false;
                }
                if (keywordIsValid) {
                    var cd3: Cooldown;
                    cd3 = this.cd;
                    var value8: Float;
                    cd3._setCd(251658240, (cast 20) * this.cd.baseFps, false, null);
                }
                if (this.cd.fastCheck.exists(251658240)) {
                    var getCdObject2: CdInst;
                    getCdObject2 = this.cd._getCdObject(251658240);
                    if (getCdObject2 == null) {
                        throw 'cannot bind onComplete(${251658240}): cooldown ${251658240} isn\'t running';
                    }
                    getCdObject2.cb = function() {
                        var mainChannel2: String;
                        if (this.data.twitchNewVoteSystem) {
                            this.sendTwitchExtensionMessage("bossSkills", haxe.format.JsonPrinter.print({ options: tool.vote.BecomeBoss.ALL_COMMANDS }, null, null));
                        } else {
                            var arg0Twitch: tool.TwitchIrc = this.twitch;
                            var inlineL113: String = GetText.inlineL113(Lang.t, "::user:: Attaques de boss disponibles : ::cmds::", { _user: this.data.twitchBossDisplayName, _cmds: "\"" + tool.vote.BecomeBoss.ALL_COMMANDS.join("\", \"") + "\"" });
                            if (arg0Twitch.mainChannel == null) {
                                mainChannel2 = "__main";
                            } else {
                                mainChannel2 = arg0Twitch.mainChannel;
                            }
                            arg0Twitch.sendMessage(mainChannel2, inlineL113);
                        }
                    };
                }
            }
        }
    }

    public function onTwitchSubscribe(msgId: String, subscriber: String, giftSentBy: String): Void {
        var log: LogManager = this.log;
        var inlineL113: String = GetText.inlineL113(Lang.t, "Nouvel abonné : ::user::", { _user: "@" + subscriber });
        var get2: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: Rows.ItemRowIcon; @:optional var value0: Dynamic; @:optional var value1: Dynamic; } = Data.truelle.byId.get("NewSubscriber");
        log.twitch(inlineL113, null, 9203936, Assets.truelleIcons.sub(get2.tile.x * get2.tile.size, get2.tile.y * get2.tile.size, get2.tile.size, get2.tile.size));
        if (this.hero.cd.fastCheck.exists(824180736)) {
            this.twitchParallelSubscribers++;
        } else {
            this.twitchParallelSubscribers--;
        }
        var twitchParallelSubscribers: Int = this.twitchParallelSubscribers;
        var n: Int = Std.int(cast 6);
        var twitchParallelSubscribers3: Int;
        if (twitchParallelSubscribers < 0) {
            twitchParallelSubscribers3 = 0;
        } else {
            if (n < twitchParallelSubscribers) {
                twitchParallelSubscribers3 = n;
            } else {
                twitchParallelSubscribers3 = twitchParallelSubscribers;
            }
        }
        this.twitchParallelSubscribers = twitchParallelSubscribers3;
        var min: Float = cast 5;
        var max: Float = cast 30;
        var heroCd: tool.Cooldown = this.hero.cd;
        heroCd._setF(826277888, (max - (max - min) * this.twitchParallelSubscribers / Std.int(cast 6)) * this.hero.cd.baseFps, false);
        var heroCd2: tool.Cooldown = this.hero.cd;
        var heroCd3: tool.Cooldown = this.hero.cd;
        var get4: tool.Cooldown.ToolCdInst = this.hero.cd.fastCheck.get(826277888);
        var frames: Float = (get4 == null ? 0.0 : get4.frames);
        heroCd2._setF(824180736, (frames / this.hero.cd.baseFps + 10.0) * heroCd3.baseFps, false);
    }

    public function launchChickenVote(): Void {
        for (e in (cast pr.Level.inlineL41(this.curLevel.entitiesByClass, 26113) : Array<en.tpet.CaptainChicken>)) {
            if (e.life > 0 && !e.destroyed) {
                e.depop();
            }
        }
        new tool.vote.BecomeChicken();
    }

    public function banCurrentChicken(): Void {
        var current: en.tpet.CaptainChicken = en.tpet.CaptainChicken.getCurrent();
        var user: String = (current == null ? null : current.userNick);
        var current2: en.tpet.CaptainChicken = en.tpet.CaptainChicken.getCurrent();
        var userNick: String = (current2 == null ? null : current2.userNick);
        if (userNick == null) {
            return;
        }
        this.data.twitchBans.set(user, true);
        var mainSkill: tool.mainSkills.HealCaptainChicken = (cast this.hero.mainSkillsManager.getMainSkill(tool.mainSkills.HealCaptainChicken) : tool.mainSkills.HealCaptainChicken);
        if (mainSkill != null) {
            mainSkill.healCalls = 0;
        }
        this.launchChickenVote();
    }

    public function killTwitchVotes(c: Class<Dynamic>): Void {
        for (v in this.twitchVotes) {
            if (c != null && !Std.is(v, c)) {
                continue;
            }
            v.destroy();
        }
    }

    public function getUniqId(): Int {
        return this.data.uniq++;
    }

    public function unlockVortexBadSeedHead(): Void {
        var badSeedHeadItem: String = "VortexBadSeed";
        if (this.user.itemMeta.hasUnlockedItem(badSeedHeadItem)) {
            return;
        }
        this.user.itemMeta.unlockItem(badSeedHeadItem);
        this.delayer.addS(null, () -> this.log.head(badSeedHeadItem), 2.0);
    }

    public function genSecretLevel(refLevel: pr.Level, item: tool.InventItem): LevelMap {
        var lvlDat: Rows.LevelRow2 = Data.level.byId.get("Challenge");
        var lgen: LevelGen = new LevelGen(Boot.tryRender);
        var lvlSeed: Int = this.data.gameSeed + this.getUniqId();
        var maps: Array<LevelMap> = lgen.generate(this.user, lvlSeed, lvlDat);
        for (map in maps) {
            map.mobDmgTier = refLevel.map.mobDmgTier;
            map.lootLevel = refLevel.map.lootLevel;
        }
        var levels: Array<pr.Level> = ([] : Array<pr.Level>);
        for (map in maps) {
            var lvl: pr.Level;
            lvl = new pr.Level(this, map, refLevel, true, (null : cine.LevelTransition));
            var tc: en.inter.TreasureChest;
            tc = (pr.Level.inlineL41(lvl.entitiesByClass, 5789) : Array<en.inter.TreasureChest>)[0];
            tc.addContent(item);
            var i: Int;
            i = 0;
            var n: Int;
            n = Std.int(cast 8);
            var n2: Int;
            n2 = n * lvl.map.lootLevel;
            while (i < n2) {
                i++;
                tc.addContent(tool.InventItem.fromItem("Cell", null));
            }
            if ((cast 1) != 0.0) {
                tc.addContent(tool.InventItem.fromItem((this.data._twitchMode && this.data.twitchCommunityScroll ? "TwitchAnyUp" : "AnyUp"), null));
            }
            if (!this.user.itemMeta.hasRevealedItem("P_Caltrops")) {
                tc.addBlueprint("P_Caltrops");
            }
            lvl.finalizeCreation();
            levels.push(lvl);
        }
        return levels[0].map;
    }

    public function hasRevealedAllFriendsSkin(): Bool {
        if (!this.user.itemMeta.hasRevealedItem("Blasphemous") && !this.hero.hasBlueprint("Blasphemous") || !this.user.itemMeta.hasRevealedItem("HyperLightDrifter") && !this.hero.hasBlueprint("HyperLightDrifter") || !this.user.itemMeta.hasRevealedItem("HollowKnight") && !this.hero.hasBlueprint("HollowKnight") || !this.user.itemMeta.hasRevealedItem("Guacamelee") && !this.hero.hasBlueprint("Guacamelee") || !this.user.itemMeta.hasRevealedItem("CurseofTheDeadGods") && !this.hero.hasBlueprint("CurseofTheDeadGods") || !this.user.itemMeta.hasRevealedItem("Skul") && !this.hero.hasBlueprint("Skul") || !this.user.itemMeta.hasRevealedItem("ShovelKnight") && !this.hero.hasBlueprint("ShovelKnight") || !this.user.itemMeta.hasRevealedItem("HotlineMiamiChicken") && !this.hero.hasBlueprint("HotlineMiamiChicken") || !this.user.itemMeta.hasRevealedItem("KatanaZero") && !this.hero.hasBlueprint("KatanaZero") || !this.user.itemMeta.hasRevealedItem("RiskOfRain") && !this.hero.hasBlueprint("RiskOfRain") || !this.user.itemMeta.hasRevealedItem("Terraria") && !this.hero.hasBlueprint("Terraria") || !this.user.itemMeta.hasRevealedItem("SlayTheSpire") && !this.hero.hasBlueprint("SlayTheSpire")) {
            return false;
        }
        return true;
    }

    public function canSpawnEvents(): Bool {
        if (this.user.userStats.runs >= Std.int(cast 6)) {
            return !this.get_isInSubMode();
        }
        return false;
    }

    public function isCompatibleHead(headId: String): Bool {
        var heroSkin: Rows.SkinRow = this.user.getHeroSkinInfos();
        if (heroSkin == null) {
            return false;
        }
        if (heroSkin.onlyDefaultHead && headId != "BaseFlame") {
            return false;
        }
        var heroSkinIncompatibleHeads: Array<{ var head: String; }> = heroSkin.incompatibleHeads;
        var heroSkinIncompatibleHeadsIndex: Int = 0;
        while (heroSkinIncompatibleHeadsIndex < heroSkinIncompatibleHeads.length) {
            var item = heroSkinIncompatibleHeads[heroSkinIncompatibleHeadsIndex++];
            if (item.head == headId) {
                return false;
            }
        }
        return heroSkin.head;
    }

    public function loadMainLevel(cine_: cine.LevelTransition, id: String, activate: Bool = false, forcedSeed: Null<Int>): Void {
        var self=this;
        var itemData: Rows.ItemRow2;
        var refreshWeapon2: ((Int, tool.InventItem, tool.InventItem) -> Void);
        var itemData2: Rows.ItemRow2;
        var fn: ((Float) -> Void);
        tool.log.LogUtils.logInformation("Loading level " + id, cast { fileName: "src/pr/Game.hx", lineNumber: 805, className: "pr.Game", methodName: "loadMainLevel" });
        var levelRow: Dynamic = Data.level.byId.get(id);
        var levelInfos: Rows.LevelRow2 = levelRow;
        var isInRichterMode: Bool = Std.is(this.hero, en.hero.Richter) || id == "RichterCastle";
        if (!this.get_isInSubMode()) {
            if (id == "PrisonStart") {
                this.serverStats = { runNum:this.user.userStats.runs,isCustom:this.data.cgData!=null,hasMods:this.user.activeMods!=null&&this.user.activeMods.length>0,bossRune:this.user.br_numActivated(),endKind:null,meta:(cast this.user.itemMeta.getAllMetaUnlocked()),forge:[for(i in 1...this.user.itemMeta.f_getMaxUpgradeLevel()+1)this.user.itemMeta.f_getRawInvestedRatio(i)],history:[]};
            }
            if (this.data.cgData != null && this.data.cgData.randomSkin && (id == "PrisonStart" || this.data.cgData.randomSkinEveryLevel && levelInfos.group == 0)) {
                var availableSkins: Array<String> = this.user.itemMeta.listSkinAvailable();
                var availableSkins1:Array<String>=[];var skinIndex=0;var skinList=(cast availableSkins:Array<String>);while(skinIndex<skinList.length){var el=skinList[skinIndex];skinIndex++;if(self.data.cgData.skinsLocked.indexOf(el,null)==-1)availableSkins1.push(el);}
                if(availableSkins1.length>0){
                    var skinMax=availableSkins1.length-1;var newSkin=availableSkins1[Std.random(skinMax+1)];
                    if (!this.hero.initDone) {
                        var user3: User = this.user;
                        var newSkin2: String = newSkin;
                        if (newSkin == null) {
                            newSkin2 = "PrisonerDefault";
                        }
                        try {
                            var itemCheck:Data.Item=Data.item.byId.get(newSkin2);if(itemCheck==null){
                                newSkin2 = "PrisonerDefault";
                            }
                        } catch (levelRow:Dynamic) {
                            newSkin2 = "PrisonerDefault";
                        }
                        if ((cast Data.item.byId.get(newSkin2) : Rows.ItemRow2).group != 13) {
                            throw newSkin2 + " is not a Skin ID !";
                        }
                        @:privateAccess @:bypassAccessor user3.heroSkin=newSkin2;
                    } else {
                        this.hero.applySkin(newSkin);
                    }
                }
            } else {
                if (levelInfos.group == 0 && this.user.getHeroSkinInfos().consoleCmdId == "hotlineMiami") {
                    var user4: User = this.user;
                    var value = ([] : Array<Rows.SkinRow>);
                    for (item in (cast (cast (Data.skin.all)) : Array<Rows.SkinRow>)) {
                        if (item.consoleCmdId == "hotlineMiami" && item.item != self.user.getHeroSkinInfos().item) {
                            value.push(item);
                        }
                    }
                    var item2: String = value[Std.random(2)].item;
                    if (item2 == null) {
                        item2 = "PrisonerDefault";
                    }
                    try {
                        var itemCheck:Data.Item=Data.item.byId.get(item2);if(itemCheck==null){
                            item2 = "PrisonerDefault";
                        }
                    } catch (levelRow:Dynamic) {
                        item2 = "PrisonerDefault";
                    }
                    if ((cast Data.item.byId.get(item2) : Rows.ItemRow2).group != 13) {
                        throw item2 + " is not a Skin ID !";
                    }
                    @:bypassAccessor user4.heroSkin = item2;
                }
            }
            if (this.data.cgData != null && this.data.cgData.randomHead && (id == "PrisonStart" || this.data.cgData.randomHeadEveryLevel && levelInfos.group == 0)) {
                var availableHeads=[for(el in this.user.itemMeta.listHeadsAvailable())if(self.data.cgData.headsLocked.indexOf(el,null)==-1 && self.isCompatibleHead(el))el];
                if (availableHeads.length > 0) {
                    var user5: User = this.user;
                    var headMax=availableHeads.length-1;var availableHead=availableHeads[Std.random(headMax+1)];
                    if (availableHead == null) {
                        availableHead = "BaseFlame";
                    }
                    try {
                        var itemCheck:Data.Item=Data.item.byId.get(availableHead);if(itemCheck==null){
                            availableHead = "BaseFlame";
                        }
                    } catch (levelRow:Dynamic) {
                        availableHead = "BaseFlame";
                    }
                    if ((cast Data.item.byId.get(availableHead) : Rows.ItemRow2).group != 14) {
                        throw availableHead + " is not a Skin ID !";
                    }
                    @:bypassAccessor user5.heroHeadSkin = availableHead;
                }
            }
            if (this.serverStats != null) {
                this.updateServerStatsHistory();
                this.serverStats.history.push({ level: id, brut: -1, surv: -1, tact: -1, cellsEarned: 0, time: -1 });
            }
        }
        if (this.hero != null) {
            this.hero.clean();
        }
        Assets.lib.resetUsed();
        if (!isInRichterMode) {
            this.data.sync(this, id);
            if (!this.get_isInSubMode()) {
                tool.Save.syncGameData(this.user, this.data, this);
            }
        }
        Boot.tryRender();
        if (id == "RichterCastle") {
            if (!Std.is(this.hero, en.hero.Richter)) {
                this.hero = en.Hero.create(this, "Richter");
            }
            if (this.curLevel != null) {
                for (power in this.curLevel.powers) {
                    if (!power.destroyed) {
                        power.destroyed = true;
                        if (!power.owner.destroyed && power.owner._level != null) {
                            power.onEnd();
                        }
                    }
                    power.onDispose();
                }
                var curLevelPowers: Array<Power> = cast this.curLevel.powers;
                curLevelPowers.splice(0, curLevelPowers.length);
            }
        } else {
            if (Std.is(this.hero, en.hero.Richter)) {
                this.hero = en.Hero.create(this, "Beheaded");
            }
        }
        var cache: haxe.ds.StringMap<Dynamic> = hxd.res.Loader.currentInstance.cache;
        var r: { function hasNext(): Bool; function next(): Dynamic; } = cache.iterator();
        while (r.hasNext()) {
            levelRow = r.next();
            var r1: hxd.res.Resource = levelRow;
            var res=Std.downcast(r1,hxd.res.Resource);
            if(res==null)continue;
            if(res.entry.get_path().substr(0,5)=="music" && Assets.PRELOAD_SUB_MUSICS.indexOf(res.entry.get_path(),null)<0)cache.remove(res.entry.get_path());
        }
        this.user.story.onLoadMainLevel(this, id);
        tool.atk.AttackData.initPool(200);
        if (this.hero != null) {
            this.hero.activeSkillsManager.clearSavedItemCooldowns();
            this.hero.cleanDOT();
            if(levelInfos.group==1||levelInfos.id=="BossRushHUB"||this.isBossRush()){            this.user.deathCells = 0;
                this.hero.restoreDepletedItems();
                if (this.curLevel != null && this.curLevel.map.id == "Distillery" && this.hero.cd.fastCheck.exists(775946240)) {
                    Achievements.setAchievement(EAchievement.FEAT_FINISHLEVEL_NOLAUNCHER);
                }
                if (!this.get_isInSubMode() && this.curLevel != null && this.curLevel.map.id != "PrisonStart") {
                    var data: tool.GameData = this.data;
                    var gameFlag: Null<Int>;
                    if (data.gameFlags.exists("FlawlessBiome")) {
                        gameFlag = data.gameFlags.get("FlawlessBiome");
                    } else {
                        gameFlag = 0;
                    }
                    if (cast(gameFlag, Int) > 0) {
                        this.unlockVortexBadSeedHead();
                    }
                }
                if (this.curLevel != null && this.curLevel.map.id == "Greenhouse" && (this.hero.inventory.hasItem("SpawnFriendlyHardy") || this.hero.inventory.hasItem("ExplodeFriendlyHardy")) && !this.hero.cd.fastCheck.exists(778043392) && tool.HeadCheckHelper.unlockHead("MushroomBoi")) {
                    this.delayer.addS(null, () -> self.log.head("MushroomBoi"), 2.0);
                }}else{            this.data.killCount = 0;
                this.data.maxKillCount = 0;
                if (!this.get_isInSubMode() && id != "PrisonStart") {
                    this.data.gameFlags.set("FlawlessBiome", 1);
                }
                var me: HUD = HUD.ME;
                me.killCount.setIcon(Assets.fx.getTile("iconPerfect"));
                me.killCount.setValue(0, false);
                me.killCount.onResize();}
        }
        var powers: Array<Power> = null;
        if (this.curLevel != null) {
            this.data.saveLevelGameTime(this.curLevel.map.id);
            if (Main.ME.options.speedrunMode && !activate) {
                this.user.userStats.speedrunData.onLevelSaveGameTime(this.curLevel.map.id);
            }
            powers = cast this.curLevel.powers;
        }
        if (Main.ME.options.speedrunMode) {
            HUD.ME.initSpeedrunPanel();
        }
        for (e in this.twitchVotes) {
            e.initGfx();
        }
        for(lvl in this.subLevels){
            if (lvl.root != null) {
                var lvlRoot: h2d.Layers = lvl.root;
                if (lvlRoot != null && lvlRoot.parent != null) {
                    lvlRoot.parent.removeChild(lvlRoot);
                }
            }
            lvl.disposeImmediately();
        }
        this.subLevels = ([] : Array<pr.Level>);
        this.curLevel = null;
        var lInfos: Rows.LevelRow2 = null;
        tool.mod.script.ScriptManager.get_instance().loadLevel(id);
        lInfos = tool.mod.script.ScriptManager.get_instance().getCustomLevelInfo(levelInfos);
        var gameplayMods3: Array<GameplayMod>;
        if (this.data.cgData != null && !isInRichterMode) {
            gameplayMods3 = this.data.cgData.getGameplayMods();
        } else {
            gameplayMods3 = ([] : Array<GameplayMod>);
        }
        this.gameplayMods = gameplayMods3;
        if (this.data._twitchMode && this.nextTwitchGameplayMod != null) {
            var gameplayMods: Array<GameplayMod> = cast this.gameplayMods;
            this.gameplayMods = gameplayMods.concat([this.nextTwitchGameplayMod]);
        }
        if (id == "PrisonStart" && !this.isScoring() && this.user.br_getDifficulty() >= 3) {
            var levels: Array<Rows.LevelRow2> = ([] : Array<Rows.LevelRow2>);
            for (item3 in (cast (cast (Data.level.all)) : Array<Rows.LevelRow2>)) {
                if(item3.group==0 && !{var gen:Null<Int>=16;var loot:Null<Int>=null;var gameplay:Null<Int>=null;var meta:Null<Int>=null;var visual:Null<Int>=null;
                    var fp=item3.flagsProps;
                    if(gen!=null)fp.genFlags & 1 << cast(gen,Int)!=0 else if(loot!=null)fp.lootFlags & 1 << cast(loot,Int)!=0 else if(gameplay!=null)fp.gameplayFlags & 1 << cast(gameplay,Int)!=0 else if(meta!=null)fp.metaFlags & 1 << cast(meta,Int)!=0 else if(visual!=null)fp.visualFlags & 1 << cast(visual,Int)!=0 else true;}){
                    levels.push(item3);
                }
            }
            var validLevels: Array<Rows.LevelRow2> = levels;
            var scrollCount: Int = Std.random(4);
            var stringMap: haxe.Constraints.IMap<Dynamic, Dynamic> = new haxe.ds.StringMap<Dynamic>();
            var allLevels=(cast (cast (Data.level.all)) : Array<Rows.LevelRow2>);var idx=0;while(idx<allLevels.length){var l=allLevels[idx++];
                stringMap.set(l.id, false);
            }
            this.bonusQuarterScrollLevels = cast stringMap;
            for(_ in 0...scrollCount){
                var validLevelsLength: Int = validLevels.length;
                var random: Int = Std.random(validLevelsLength - 1 + 1);
                var l = validLevels[random];
                validLevels.remove(l);
                this.bonusQuarterScrollLevels.set(l.id, true);
            }
        }
        var hasExplorationBonusIncentive: Bool = false;
        var isCursedLevel: Bool = false;
        this.cursedChestsBonusChance = 0.0;
        if (!this.get_isInSubMode()) {
            if (id == this.data.currentIncentivizedLevel) {
                hasExplorationBonusIncentive = true;
            }
            this.chooseNextIncentiveLevel(lInfos);
            if (this.nextCursedLevels.indexOf(id, null) != -1 || ui.Console.ME.flags.exists("allCursedLevels")) {
                this.data.currentCursedLevel = id;
                this.cursedLevelsCount++;
                this.cursedChestsBonusChance = 0.1;
            }
            if (this.data.currentCursedLevel == id) {
                isCursedLevel = true;
            }
            this.chooseNextCursedLevels(lInfos);
        }
        if (id == "PrisonStart" && !this.isScoring()) {
            this.shopTypeChance = 0;
        }
        if (this.spawnMimicInNextLevel) {
            tool.log.LogUtils.logWarning("Failed to spawn random shop mimic in last level. Current Level = " + id, cast { fileName: "src/pr/Game.hx", lineNumber: 1048, className: "pr.Game", methodName: "loadMainLevel" });
        }
        if(tool.utils.GameUtils.haveVisitedBiome("Bank")||Main.ME.options.assistMode.lockMimicSpawn){        this.shopMimicBiomeDepth = null;
            this.spawnMimicInNextLevel = false;
            this.data.gameFlags.set("shopMimicSpawned", 1);}else         if (this.shopMimicBiomeDepth != null && lInfos.worldDepth >= cast(this.shopMimicBiomeDepth, Int) && !this.get_isInSubMode() && this.user.userStats.hasSeenMob("ShopMimic") && this.user.br_getDifficulty() > 0) {
            this.shopMimicBiomeDepth = null;
            this.spawnMimicInNextLevel = true;
            this.data.gameFlags.set("shopMimicSpawned", 1);
        }
        var lgen: LevelGen = new LevelGen(Boot.tryRender);
        var forcedSeed2: Int = this.data.gameSeed + this.getUniqId();
        if(forcedSeed!=null)forcedSeed2=cast(forcedSeed,Int);
        var maps: Array<LevelMap> = lgen.generate(this.user, forcedSeed2, lInfos);
        var extras: Array<MobGenInfos> = ([] : Array<MobGenInfos>);
        var bonusTotalMobCount: Int = 0;
        var m: MobGenInfos;
        if (this.hasGameplayMod(GameplayMod.ExtraFlyingBois)) {
            m = new MobGenInfos("BatKamikaze", cast 3);
            extras.push(m);
            m = new MobGenInfos("Fly", cast 5);
            m.setPack(2, 3);
            extras.push(m);
        }
        var m1: MobGenInfos;
        if (this.hasGameplayMod(GameplayMod.InvisibleMobs)) {
            m1 = new MobGenInfos("Fogger", cast 6);
            extras.push(m1);
        }
        if (this.hasGameplayMod(GameplayMod.SpikedMushrooms)) {
            m1 = new MobGenInfos("Spiker", cast 3);
            extras.push(m1);
        }
        if (this.hasGameplayMod(GameplayMod.BulletHell)) {
            m1 = new MobGenInfos("Mage360", cast 6);
            m1.setPack(2, null);
            extras.push(m1);
        }
        if (isCursedLevel) {
            var mobs: Array<Rows.MobRow> = ([] : Array<Rows.MobRow>);
            for (item4 in (cast (cast (Data.mob.all)) : Array<Rows.MobRow>)) {
                if (MobTools.hasTag(item4, "Cursed")) {
                    mobs.push(item4);
                }
            }
            var cursedMobs: Array<Rows.MobRow> = mobs;
            var rseed: Rand = new Rand(this.data.gameSeed + lInfos.worldDepth);
            var count: Int = Std.int(cast 9);
            var maxVariation: Int = Std.int(cast 2);
            var seed: Float = (rseed.seed * 16807.0) % 2147483647.0;
            rseed.seed = seed;
            count += ((Std.int(seed) & 1073741823) : Int) % ((maxVariation + 1) : Int);
            for(_ in 0...count){
                var chosenMob: Rows.MobRow=rseed.arrayPick((cast cursedMobs : Array<Dynamic>));
                var addedToExistingExtra: Bool = false;
                for (extra in extras) {
                    if (extra.mobId == chosenMob.id) {
                        var extraMaxSpawn: Null<Int> = extra.maxSpawn;
                        extra.setMaxSpawn(cast(extraMaxSpawn, Int) + 1);
                        addedToExistingExtra = true;
                    }
                }
                if (addedToExistingExtra) {
                    continue;
                }
                m=new MobGenInfos(chosenMob.id);
                m.setMaxSpawn(1);
                extras.push(m);
            }
            bonusTotalMobCount += count;
        }
        lgen.genMobs(this.user, maps, extras, bonusTotalMobCount);
        Boot.tryRender();
        var isSecret: Bool = false;
        for (i in 0...maps.length) {
            new pr.Level(this, maps[i], null, isSecret, i > 0, cine_);
            Boot.tryRender();
        }
        if (isCursedLevel) {
            var lootBonus: Int = Std.int(cast 1);
            for (map in maps) {
                map.lootLevel += lootBonus;
            }
            for (level_ in this.subLevels) {
                level_.isCursed = true;
            }
        }
        var user6: User = this.user;
        var levels2: Array<pr.Level> = ([] : Array<pr.Level>);
        for (subLevel in this.subLevels) {
            if (!subLevel.isSecret) {
                levels2.push(subLevel);
            }
        }
        var value2=[for(el in (cast levels2:Array<pr.Level>))el.map];
        var lootGen: level.LootGen = new level.LootGen(user6, value2, maps[0].seed, this.data.tierDistribution, this.hero, hasExplorationBonusIncentive);
        Boot.tryRender();
        for (lvl in this.subLevels) {
            lvl.finalizeCreation();
            Boot.tryRender();
        }
        if (id == "PrisonStart" && this.isScoring()) {
            this.hero.awake = false;
        }
        this.activateSubLevel(maps[0], null, false);
        if (powers != null && this.curLevel != null) {
            this.curLevel.powers = powers;
        }
        Boot.tryRender();
        if (this.isBossRush()) {
            this.bossRush.onLevelActivated();
        }
        if (this.gameplayMods.length > 0) {
            for (i in 0...this.gameplayMods.length) {
                if(this.gameplayMods[i]==this.nextTwitchGameplayMod||id=="PrisonStart"){
                    this.delayer.addS(null, function(): Void {
                        var log: LogManager = self.log;
                        var gPModeDesc: String = Lang.getGPModeDesc(self.gameplayMods[i]);
                        var gameplayMod: GameplayMod = self.gameplayMods[i];
                        var inlineL113: String = (gameplayMod == self.nextTwitchGameplayMod ? GetText.inlineL113(Lang.t, "Modification votée par vos spectateurs", null) : null);
                        var get2: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: Rows.ItemRowIcon; @:optional var value0: Dynamic; @:optional var value1: Dynamic; } = Data.truelle.byId.get("TwitchGameplayMod");
                        log.twitch(gPModeDesc, inlineL113, 8507318, Assets.truelleIcons.sub(get2.tile.x * get2.tile.size, get2.tile.y * get2.tile.size, get2.tile.size, get2.tile.size));
                    }, 1.5 + 2 * i);}
            }
        }
        var achievementDelayTime: Float = 1.0;
        if (lInfos.dlc == "Purple" && lInfos.group != 1) {
            achievementDelayTime = 3.5;
        }
        var byId: haxe.ds.StringMap<Dynamic>;
        if (!this.isBossRush()) {
            this.delayer.addS(null, function(): Void {
                var group: Int;
                var byId: haxe.ds.StringMap<Dynamic>;
                if (lInfos.name != null) {
                    var nameLength: Int = lInfos.name.length;
                    if (nameLength > 0 && !isSecret) {
                        group = lInfos.group;
                        if (group == 0) {
                            var lastid: String = null;
                            if (id != "PrisonStart") {
                                var mainPath = ([] : Array<{ var id: String; var t: Float; }>);
                                for (item5 in self.data.gameTimePerLevel) {
                                    var dataLevel: cdb.Types.IndexId<Dynamic, Dynamic> = Data.level;
                                    if ((cast dataLevel.byId.get(item5.id) : Rows.LevelRow2).group == 0) {
                                        mainPath.push(item5);
                                    }
                                }
                                var id2: String;
                                if (mainPath.length > 0) {
                                    id2 = mainPath[mainPath.length - 1].id;
                                } else {
                                    id2 = null;
                                }
                                lastid = id2;
                            }
                            self.user.userStats.reachBiome(id, lastid);
                        } else {
                            self.user.userStats.reachBiome(id, null);
                        }
                        if (self.isScoring()) {
                            self.log.textWithTitle(GetText.inlineL113(Lang.t, "Défi Quotidien", null), Lang.t.get(lInfos.name, null), null, null);
                            var audioTmp1 = Audio.ME;
                            var loaderTmp1 = hxd.Res.get_loader();
                            audioTmp1.playUIEvent((cast loaderTmp1.loadCache("sfx/gpfeedback/gong.wav", hxd.res.Sound) : hxd.res.Sound), null);
                        }
                        if (hasExplorationBonusIncentive) {
                            self.log.textWithTitle(GetText.inlineL113(Lang.t, "Incentivized biomes || Incentive popup on enter level", null), GetText.inlineL113(Lang.t, "Mobs will drop more cells and gold here.", null), null, null);
                            var audioTmp2 = Audio.ME;
                            var loaderTmp2 = hxd.Res.get_loader();
                            audioTmp2.playUIEvent((cast loaderTmp2.loadCache("sfx/gpfeedback/gong.wav", hxd.res.Sound) : hxd.res.Sound), null);
                        }
                    }
                }
            }, achievementDelayTime);
        }
        if (lInfos.id == "PrisonStart" && !this.isScoring()) {
            var userStory3: tool.StoryManager = this.user.story;
            if (userStory3.counters.exists("newGame")) {
                userStory3.counters.set("newGame", cast(userStory3.counters.get("newGame"), Int) + 1);
            } else {
                userStory3.counters.set("newGame", 1);
            }
            var userStory4: tool.StoryManager = this.user.story;
            var counter: Null<Int>;
            if (userStory4.counters.exists("BankUnlockPopUp")) {
                counter = userStory4.counters.get("BankUnlockPopUp");
            } else {
                counter = 0;
            }
            if (counter != 1 && (cast(this.getBiomeVisitCount("Throne"), Int) > 0 || cast(this.getBiomeVisitCount("QueenArena"), Int) > 0)) {
                this.endGamePopUps.push(function() {
                    new RewardPopup(Data.item.byId.get("BankUnlock"), () -> self.checkForNextPopUp(), true);
                    self.user.story.counters.set("BankUnlockPopUp", 1);
                });
            }
            var userStory: tool.StoryManager = this.user.story;
            var counter2: Null<Int>;
            if (userStory.counters.exists("BRUnlockPopUp")) {
                counter2 = userStory.counters.get("BRUnlockPopUp");
            } else {
                counter2 = 0;
            }
            if (counter2 != 1 && (cast(this.getBiomeVisitCount("Throne"), Int) > 0 || cast(this.getBiomeVisitCount("QueenArena"), Int) > 0)) {
                this.endGamePopUps.push(function() {
                    var p: RewardPopup = new RewardPopup(Data.item.byId.get("BossRushUnlock"), () -> self.checkForNextPopUp(), true);
                    self.user.story.counters.set("BRUnlockPopUp", 1);
                });
            }
            var userStory2: tool.StoryManager = this.user.story;
            var counter3: Null<Int>;
            if (userStory2.counters.exists("1BCPopUp")) {
                counter3 = userStory2.counters.get("1BCPopUp");
            } else {
                counter3 = 0;
            }
            if (counter3 == 1) {
                this.endGamePopUps.push(function() {
                    var p: ModalPopUp = new ModalPopUp(false, null);
                    p.onClose = () -> self.checkForNextPopUp();
                    p.text(GetText.inlineL113(Lang.t, "U30_FIRST_BC_UNLOCKED_POPUP", null), null, true);
                });
            }
            if (this.endGamePopUps.length > 0) {
                this.endGamePopUps[0]();
            }
        }
        if (this.isScoring()) {
            this.scoring.initScore();
        }
        if (this.infection != null && this.user.br_hasInfection()) {
            this.infection.loadMobAtlas();
        }
        Assets.lib.flushCache();
        Boot.tryRender();
        if(this.data._twitchMode){
            this.data.twitchBossUser = null;
            this.data.twitchBossDisplayName = null;
            if (Main.ME.cd.fastCheck.exists(243269632)) {
                var cd2: Cooldown = Main.ME.cd;
                for (item6 in cd2.cdList) {
                    if (item6.k == 243269632) {
                        cd2.cdList.remove(item6);
                        item6.frames = 0.0;
                        item6.cb = null;
                        cd2.fastCheck.remove(item6.k);
                        break;
                    }
                }
                if (Main.ME.options.twitchCommentary) {
                    new tool.vote.DeathTaunt(GetText.inlineL113(Lang.t, "Notre héros est mort(e) !", null));
                }
            }
            for (v in this.twitchVotes) {
                if (!v.keepOnNextLevel) {
                    v.destroy();
                }
            }
            if (this.curLevel.map.infos.group == 1) {
                if (this.data.twitchLevelsMods && Std.int(cast 3) > 0) {
                    var flag:Bool;                if (this.curLevel.map.infos.transitionTo != null) {
                        flag=!{var gen:Null<Int>=null;var loot:Null<Int>=null;var gameplay:Null<Int>=null;var meta:Null<Int>=0;var visual:Null<Int>=null;
                            var fp=(this.curLevel.map.infos:Data.Level).transitionTo.flagsProps;
                            if(gen!=null)fp.genFlags & 1 << cast(gen,Int)!=0 else if(loot!=null)fp.lootFlags & 1 << cast(loot,Int)!=0 else if(gameplay!=null)fp.gameplayFlags & 1 << cast(gameplay,Int)!=0 else if(meta!=null)fp.metaFlags & 1 << cast(meta,Int)!=0 else if(visual!=null)fp.visualFlags & 1 << cast(visual,Int)!=0 else true;};
                    } else {
                        flag = true;
                    }
                    if (flag) {
                        new tool.vote.ChooseNextGameplay();
                    }
                }
                if (this.data.twitchTalismanAffix && Std.int(cast 0) > 0 && this.curLevel.map.id != "PrisonDepths") {
                    new tool.vote.ChooseTalismanAffix(this.curLevel.map.infos.worldDepth%2==0?tool.vote.VoteAffixType.Affix:tool.vote.VoteAffixType.Tier);
                }
            } else {
                if(this.data.twitchChicken){
                    this.launchChickenVote();
                }
                new tool.vote.SecretTip();
                if({var gen:Null<Int>=null;var loot:Null<Int>=null;var gameplay:Null<Int>=null;var meta:Null<Int>=0;var visual:Null<Int>=null;
                    var fp=this.curLevel.map.infos.flagsProps;
                    if(gen!=null)fp.genFlags & 1 << cast(gen,Int)!=0 else if(loot!=null)fp.lootFlags & 1 << cast(loot,Int)!=0 else if(gameplay!=null)fp.gameplayFlags & 1 << cast(gameplay,Int)!=0 else if(meta!=null)fp.metaFlags & 1 << cast(meta,Int)!=0 else if(visual!=null)fp.visualFlags & 1 << cast(visual,Int)!=0 else true;}){
                    if (this.data.twitchBoss) {
                        new tool.vote.BecomeBoss();
                    }
                    if (Main.ME.options.twitchCommentary) {
                        new tool.vote.Encourage(GetText.inlineL113(Lang.t, "Boss droit devant", null));
                    }
                }
            }
            if (tool.vote.NextLevel.countExits(this.curLevel) > 1 && Main.ME.options.twitchLevelSuggestion) {
                new tool.vote.NextLevel();
            }
        }
        RoomTemplate.ALL = null;
        Data.room = null;
        if (this.hasGameplayMod(GameplayMod.BloodThirst)) {
            for (e1 in (cast pr.Level.inlineL41(this.curLevel.entitiesByClass, 60929) : Array<en.Hero>)) {
                var e1Cd2: tool.Cooldown = e1.cd;
                var e1Cd: tool.Cooldown = e1Cd2;
                var frames: Float = ((Math.ffloor(10.0 * e1.cd.baseFps * 1000.0)) : Float) / 1000.0;
                var fastCheck2:tool.Cooldown.ToolCdInst=e1Cd2.fastCheck.get(673185792);if(!(fastCheck2!=null && frames<fastCheck2.frames)){
                    if (frames <= 0.0 && fastCheck2 != null) {
                        if (fastCheck2 != null) {
                            e1Cd2.cdList.remove(fastCheck2);
                            fastCheck2.frames = 0.0;
                            e1Cd2.fastCheck.remove(fastCheck2.k);
                        }
                    } else {
                        if (fastCheck2 != null) {
                            fastCheck2.frames = frames;
                        } else {
                            var cdInst: tool.Cooldown.ToolCdInst = new tool.Cooldown.ToolCdInst(673185792, frames);
                            var fastCheck: haxe.ds.IntMap<Dynamic> = e1Cd2.fastCheck;
                            fastCheck.set(673185792, cdInst);
                            e1Cd2.cdList.push(cdInst);
                        }
                    }}
            }
        }
        if (this.hero != null && this.hero.awake && this.curLevel != null && levelInfos.group == 1 && this.hasGameplayMod(GameplayMod.RandomEquipment)) {
            var mainTier: String = this.hero.inventory.getMainTier(false);
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
            var newIiKind: tool.InventItemKind;
            var refreshWeapon: ((Int, tool.InventItem) -> tool.InventItem) = function(lg: Int, mainTier_p: tool.InventItem): tool.InventItem {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                var newIiKind: tool.InventItemKind;
                var enumParam:String;
                var inlineL113: Rows.ItemRow2;
                if (mainTier_p != null) {
                    var newIi = lootGen.getNewRandItemInGroup(mainTier_p, mainTier);
                    if (newIi != null) {
                        self.hero.dropAndUpdateItem(mainTier_p);
                        self.hero.inventory.add(newIi);
                        newIi.posID = lg;
                        if (newIi._itemData == null) {
                            dataItem = Data.item;
                            newIiKind = newIi.kind;
                            switch (newIiKind) {
                                case Weapon(enumParam62):
                                    enumParam = enumParam62;
                                case Active(enumParam63):
                                    enumParam = enumParam63;
                                case Talisman(enumParam64):
                                    enumParam = enumParam64;
                                case BagItem(enumParam65):
                                    enumParam = enumParam65;
                                case __D_Passive:
                                    enumParam = null;
                                case Consumable(enumParam66):
                                    enumParam = enumParam66;
                                case PreciousLoot(enumParam67):
                                    enumParam = enumParam67;
                                case Meta(enumParam68):
                                    enumParam = enumParam68;
                                case Perk(enumParam69):
                                    enumParam = enumParam69;
                                case Skin(enumParam70):
                                    enumParam = enumParam70;
                                case Head(enumParam71):
                                    enumParam = enumParam71;
                                case Aspect(enumParam72):
                                    enumParam = enumParam72;
                                case BossRushStatueUnlock(enumParam73):
                                    enumParam = enumParam73;
                            }
                            newIi._itemData = dataItem.byId.get(enumParam);
                        }
                        inlineL113 = (cast newIi._itemData);
                        if ((inlineL113.group == 4 || inlineL113.group == 5 || inlineL113.group == 6) && (newIi.hasTag("DualWeaponBase") || newIi.hasTag("DualWeaponOffhand"))) {
                            var otherPosId: Int = (lg == 0 ? 1 : 0);
                            var otherIi: tool.InventItem = self.hero.inventory.getEquippedWeaponOn(otherPosId);
                            if (otherIi != null) {
                                self.hero.dropAndUpdateItem(otherIi);
                            }
                            self.hero.inventory.add(newIi.get_pairedItem());
                            newIi.get_pairedItem().posID = otherPosId;
                        }
                    }
                    return newIi;}else return null;
            };
            var enumParam2:String;        for (i1 in 0...this.hero.inventory.nbWeapons) {
                var newIi=refreshWeapon(i1,this.hero.inventory.getEquippedWeaponOn(i1));
                var flag:Bool;
                if (newIi != null) {
                    if (newIi._itemData == null) {
                        dataItem = Data.item;
                        newIiKind = newIi.kind;
                        switch (newIiKind) {
                            case Weapon(enumParam1287):
                                enumParam2 = enumParam1287;
                            case Active(enumParam1288):
                                enumParam2 = enumParam1288;
                            case Talisman(enumParam1289):
                                enumParam2 = enumParam1289;
                            case BagItem(enumParam1290):
                                enumParam2 = enumParam1290;
                            case __D_Passive:
                                enumParam2 = null;
                            case Consumable(enumParam1291):
                                enumParam2 = enumParam1291;
                            case PreciousLoot(enumParam1292):
                                enumParam2 = enumParam1292;
                            case Meta(enumParam1293):
                                enumParam2 = enumParam1293;
                            case Perk(enumParam1294):
                                enumParam2 = enumParam1294;
                            case Skin(enumParam1295):
                                enumParam2 = enumParam1295;
                            case Head(enumParam1296):
                                enumParam2 = enumParam1296;
                            case Aspect(enumParam1297):
                                enumParam2 = enumParam1297;
                            case BossRushStatueUnlock(enumParam1298):
                                enumParam2 = enumParam1298;
                        }
                        byId = dataItem.byId;
                        newIi._itemData = byId.get(enumParam2);
                    }
                    itemData = (cast newIi._itemData);
                    flag = (itemData.group == 4 || itemData.group == 5 || itemData.group == 6) && (newIi.hasTag("DualWeaponBase") || newIi.hasTag("DualWeaponOffhand"));
                } else {
                    flag = false;
                }
                if(flag){
                    break;
                }
            }
            for (i1 in 0...this.hero.inventory.nbActives) {
                refreshWeapon(i1, this.hero.inventory.getActiveOn(i1));
            }
            this.hero.onEquipedItemsChange(true, true);
        }
        if (this.hero != null && this.hero.awake && this.curLevel != null && levelInfos.group == 1 && this.data.cgData != null && this.data.cgData.getPreset() == CGPreset.GlassNinja) {
            var mainTier1: String = this.hero.inventory.getMainTier(false);
            var refreshWeapon1: ((Int, tool.InventItem) -> Void) = (lg, mainTier) -> {
                if (mainTier != null) {
                    var newIi: tool.InventItem = lootGen.updateGlassNinjaItem(mainTier, mainTier1);
                    if (newIi != null) {
                        self.hero.dropAndUpdateItem(mainTier);
                        self.hero.inventory.add(newIi);
                        newIi.posID = lg;
                    }
                }
                return;
            };
            for (i2 in 0...this.hero.inventory.nbWeapons) {
                refreshWeapon1(i2, this.hero.inventory.getEquippedWeaponOn(i2));
            }
            for (i2 in 0...this.hero.inventory.nbActives) {
                refreshWeapon1(i2, this.hero.inventory.getActiveOn(i2));
            }
            this.hero.onEquipedItemsChange(true, true);
        }
        if (this.hero != null && !this.hero.awake) {
            var enumParam3:String;
            if (lInfos.id == "PrisonStart" && this.data.cgData != null && this.data.cgData.hasCustomStartEquipment()) {
                refreshWeapon2 = function(posId: Int, ii: tool.InventItem, newIi: tool.InventItem) {
                    if (newIi != null) {
                        if (ii != null) {
                            self.hero.inventory.remove(ii);
                        }
                        self.hero.inventory.add(newIi);
                        newIi.posID = posId;
                    }
                };
                var dualWeaponChosen: Bool = false;
                if (this.data.cgData.forcedLeftWeapon != null) {
                    var leftItem: tool.InventItem = lootGen.customStartEquipment(this.data.cgData.forcedLeftWeapon.id, this.data.cgData.forcedLeftWeapon.forgeLevel, null);
                    refreshWeapon2(0, this.hero.inventory.getEquippedWeaponOn(0), leftItem);
                    if (leftItem._itemData == null) {
                        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                        var leftItemKind: tool.InventItemKind = leftItem.kind;
                        switch (leftItemKind) {
                            case Weapon(enumParam1299):
                                enumParam3 = enumParam1299;
                            case Active(enumParam1300):
                                enumParam3 = enumParam1300;
                            case Talisman(enumParam1301):
                                enumParam3 = enumParam1301;
                            case BagItem(enumParam1302):
                                enumParam3 = enumParam1302;
                            case __D_Passive:
                                enumParam3 = null;
                            case Consumable(enumParam1303):
                                enumParam3 = enumParam1303;
                            case PreciousLoot(enumParam1304):
                                enumParam3 = enumParam1304;
                            case Meta(enumParam1305):
                                enumParam3 = enumParam1305;
                            case Perk(enumParam1306):
                                enumParam3 = enumParam1306;
                            case Skin(enumParam1307):
                                enumParam3 = enumParam1307;
                            case Head(enumParam1308):
                                enumParam3 = enumParam1308;
                            case Aspect(enumParam1309):
                                enumParam3 = enumParam1309;
                            case BossRushStatueUnlock(enumParam1310):
                                enumParam3 = enumParam1310;
                        }
                        leftItem._itemData = dataItem2.byId.get(enumParam3);
                    }
                    itemData2 = (cast leftItem._itemData);
                    if ((itemData2.group == 4 || itemData2.group == 5 || itemData2.group == 6) && (leftItem.hasTag("DualWeaponBase") || leftItem.hasTag("DualWeaponOffhand")) && leftItem.get_pairedItem() != null) {
                        refreshWeapon2(1, this.hero.inventory.getEquippedWeaponOn(1), leftItem.get_pairedItem());
                        dualWeaponChosen = true;
                    }
                }
                if (this.data.cgData.forcedRightWeapon != null && !dualWeaponChosen) {
                    var rightItem: tool.InventItem = lootGen.customStartEquipment(this.data.cgData.forcedRightWeapon.id, this.data.cgData.forcedRightWeapon.forgeLevel, null);
                    refreshWeapon2(1, this.hero.inventory.getEquippedWeaponOn(1), rightItem);
                }
                if (this.data.cgData.forcedRightSkill != null) {
                    var rightSkill: tool.InventItem = lootGen.customStartEquipment(this.data.cgData.forcedRightSkill.id, this.data.cgData.forcedRightSkill.forgeLevel, null);
                    refreshWeapon2(0, this.hero.inventory.getActiveOn(0), rightSkill);
                }
                if (this.data.cgData.forcedLeftSkill != null) {
                    var leftSkill: tool.InventItem = lootGen.customStartEquipment(this.data.cgData.forcedLeftSkill.id, this.data.cgData.forcedLeftSkill.forgeLevel, null);
                    refreshWeapon2(1, this.hero.inventory.getActiveOn(1), leftSkill);
                }
            }
        }
        var flag2: Bool;
        if (!this.isScoring()) {
            var userStory5: tool.StoryManager = this.user.story;
            var counter4: Null<Int>;
            if (userStory5.counters.exists("kickedBackByBerserk")) {
                counter4 = userStory5.counters.get("kickedBackByBerserk");
            } else {
                counter4 = 0;
            }
            flag2 = counter4 == 1;
        } else {
            flag2 = false;
        }
        if (flag2) {
            var tw2: Tweenie = this.tw;
            var _tween: Tween = tw2.create_(function(): Dynamic { return self.curLevel.scroller.glitchAmount; }, function(_setV: Dynamic): Void { self.curLevel.scroller.glitchAmount = cast(_setV, Float); }, cast 0, 1.0, TType.TLoop, 1500.0);
        }
        if (this.hero != null) {
            if (this.hero.hasSkin(null, "KatanaZero")) {
                var cd3: Cooldown = this.cd;
                cd3._setCd(247463936, 0.65 * this.cd.baseFps, false, null);
                var getCdObject: CdInst = this.cd._getCdObject(247463936);
                if (getCdObject == null) {
                    throw 'cannot bind onComplete(${247463936}): cooldown ${247463936} isn\'t running';
                }
                getCdObject.cb=function(): Tween {
                    var arg0Tw: Tweenie = self.tw;
                    var _tween: Tween = arg0Tw.create_(function(): Dynamic { return self.curLevel.scroller.vhsHShift; }, function(_setV: Dynamic): Void { self.curLevel.scroller.vhsHShift = cast(_setV, Float); }, 0.8, 0.0, null, 350.0);
                    return _tween;
                };
            }
            this.hero.activeSkillsManager.resetPetItems();
        }
        if (this.user.br_hasInfection()) {
            this.infection.resetIsLessThanTenPrctMobsLeft();
        }
        if (Main.ME.options.assistMode.continueEnabled) {
            Main.ME.writeSave();
        }
    }

    public function chooseNextIncentiveLevel(lInfos: Rows.LevelRow2): Void {
        if (lInfos.group != 0) {
            return;
        }
        var nextLevels: Array<String> = ([] : Array<String>);
        if (lInfos.nextLevels != null) {
            for (levelTransition in lInfos.nextLevels) {
                if ((cast levelTransition : Data.Level_nextLevels).level.nextLevels == null) {
                    continue;
                }
                for (l in ({
                var list: Array<{ var gates: Int; var level: String; }> = ([] : Array<{ var gates: Int; var level: String; }>);
                for (nextLevel in (cast levelTransition : Data.Level_nextLevels).level.nextLevels) {
                    var aG: Null<Int> = 16;
                    var aL: Null<Int> = null;
                    var aP: Null<Int> = null;
                    var aM: Null<Int> = null;
                    var aV: Null<Int> = null;
                    var flagsProps2: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = (cast nextLevel : Data.Level_nextLevels).level.flagsProps;
                    var flag: Bool;
                    if (aG != null) {
                        flag = flagsProps2.genFlags & 1 << cast(aG, Int) != 0;
                    } else if (aL != null) {
                        flag = flagsProps2.lootFlags & 1 << cast(aL, Int) != 0;
                    } else if (aP != null) {
                        flag = flagsProps2.gameplayFlags & 1 << cast(aP, Int) != 0;
                    } else if (aM != null) {
                        flag = flagsProps2.metaFlags & 1 << cast(aM, Int) != 0;
                    } else {
                        flag = aV == null || flagsProps2.visualFlags & 1 << cast(aV, Int) != 0;
                    }
                    var flag2: Bool;
                    if (!flag) {
                    var bG: Null<Int> = null;
                    var bL: Null<Int> = null;
                    var bP: Null<Int> = null;
                    var bM: Null<Int> = 0;
                    var bV: Null<Int> = null;
                    var flagsProps3: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = (cast nextLevel : Data.Level_nextLevels).level.flagsProps;
                    var flag3: Bool;
                    if (bG != null) {
                        flag3 = flagsProps3.genFlags & 1 << cast(bG, Int) != 0;
                    } else if (bL != null) {
                        flag3 = flagsProps3.lootFlags & 1 << cast(bL, Int) != 0;
                    } else if (bP != null) {
                        flag3 = flagsProps3.gameplayFlags & 1 << cast(bP, Int) != 0;
                    } else if (bM != null) {
                        flag3 = flagsProps3.metaFlags & 1 << cast(bM, Int) != 0;
                    } else {
                        flag3 = bV == null || flagsProps3.visualFlags & 1 << cast(bV, Int) != 0;
                    }
                        flag2 = !flag3;
                    } else {
                        flag2 = false;
                    }
                    if (flag2) {
                        list.push(nextLevel);
                    }
                }
                list;
                } : Array<{ var gates: Int; var level: String; }>)) {
                    nextLevels.push(l.level);
                }
            }
        }
        if (nextLevels.length <= 1) {
            return;
        }
        var dh: tool.DecisionHelper<String> = new tool.DecisionHelper<String>((cast nextLevels : Array<String>));
        var maxReached: Int = 0;
        var maxDelta: Float = 0.0;
        for (lvl in nextLevels) {
            var userUserStats: UserStats = this.user.userStats;
            var delta: Float = Math.abs((cast userUserStats.incentivizedBiomesStats : haxe.Constraints.IMap<String, Float>).get(lvl) - 0.5);
            if (maxDelta < delta) {
                maxDelta = delta;
            }
            if (maxReached < this.user.userStats.getReachedBiomeCount(lvl)) {
                maxReached = this.user.userStats.getReachedBiomeCount(lvl);
            }
        }
        if (maxReached > 10 && maxDelta > 0.15) {
            dh.score(function(element1) return 1.0 - (cast this.user.userStats.incentivizedBiomesStats : haxe.Constraints.IMap<String, Float>).get(element1));
            var rseed: Rand = new Rand(this.data.gameSeed + lInfos.worldDepth);
            dh.score(function(element2) {
                element2;
                var seed: Float = (rseed.seed * 16807.0) % 2147483647.0;
                rseed.seed = seed;
                return ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 * 0.1;
            });
            var chosen: String = dh.getBest();
            this.data.currentIncentivizedLevel = (chosen == null ? null : chosen);
        }
    }

    public function chooseNextCursedLevels(lInfos: Rows.LevelRow2): Void {
        var globalMaxCursedLevelsCount: Int = this.user.br_getMaxLevelsWithCursedMobs();
        if (globalMaxCursedLevelsCount > 0 && this.cursedLevelsCount < globalMaxCursedLevelsCount) {
            if (lInfos.nextLevels == null) {
                this.nextCursedLevels = ([] : Array<String>);
                return;
            }
            if (lInfos.nextLevels.length <= 1) {
                if (lInfos.group != 1) {
                    this.nextCursedLevels = ([] : Array<String>);
                }
                return;
            }
            this.nextCursedLevels = ([] : Array<String>);
            var nextPossibleLevels: Array<String> = ([] : Array<String>);
            var nextLevelsList: Array<Data.Level_nextLevels> = cast lInfos.nextLevels;
            for (nextLevel in nextLevelsList) {
                var nextLevelData: Rows.LevelRow2;
                nextLevelData = cast nextLevel.level;
                if (!this.areGatesUnlocked(nextLevel)) {
                    continue;
                }
                if (nextLevelData.group == 1 && nextLevelData.nextLevels.length == 1) {
                    var levelAfterTransition: Data.Level_nextLevels = cast nextLevelData.nextLevels[0];
                    if (levelAfterTransition == null) {
                        continue;
                    }
                    nextLevelData = cast levelAfterTransition.level;
                }
                var n: Null<Int>;
                n = 16;
                var nextLevelDataFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; };
                nextLevelDataFlagsProps = nextLevelData.flagsProps;
                var flag: Bool;
                if (n != null) {
                    flag = nextLevelDataFlagsProps.genFlags & 1 << cast(n, Int) != 0;
                } else {
                    var omitted7993: Null<Int> = null;
                    if (omitted7993 != null) {
                        flag = nextLevelDataFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
                    } else {
                        var omitted8219: Null<Int> = null;
                        if (omitted8219 != null) {
                            flag = nextLevelDataFlagsProps.gameplayFlags & 1 << cast(null, Int) != 0;
                        } else {
                            var omitted8465: Entity = null;
                            if (omitted8465 != null) {
                                flag = nextLevelDataFlagsProps.metaFlags & 1 << cast(null, Int) != 0;
                            } else {
                                var omitted8720: Null<Int> = null;
                                flag = omitted8720 == null || nextLevelDataFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                            }
                        }
                    }
                }
                var flag2: Bool;
                if (!flag) {
                    var n2: Null<Int>;
                    n2 = 0;
                    var nextLevelDataFlagsProps2: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; };
                    nextLevelDataFlagsProps2 = nextLevelData.flagsProps;
                    if (null != null) {
                        flag2 = nextLevelDataFlagsProps2.genFlags & 1 << cast(null, Int) != 0;
                    } else {
                        if (null != null) {
                            flag2 = nextLevelDataFlagsProps2.lootFlags & 1 << cast(null, Int) != 0;
                        } else {
                            if (null != null) {
                                flag2 = nextLevelDataFlagsProps2.gameplayFlags & 1 << cast(null, Int) != 0;
                            } else {
                                if (n2 != null) {
                                    flag2 = nextLevelDataFlagsProps2.metaFlags & 1 << cast(n2, Int) != 0;
                                } else {
                                    flag2 = null == null || nextLevelDataFlagsProps2.visualFlags & 1 << cast(null, Int) != 0;
                                }
                            }
                        }
                    }
                } else {
                    flag2 = true;
                }
                var flag3: Bool;
                if (!flag2) {
                    var n3: Null<Int>;
                    n3 = 17;
                    var nextLevelDataFlagsProps3: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; };
                    nextLevelDataFlagsProps3 = nextLevelData.flagsProps;
                    if (n3 != null) {
                        flag3 = nextLevelDataFlagsProps3.genFlags & 1 << cast(n3, Int) != 0;
                    } else {
                        if (null != null) {
                            flag3 = nextLevelDataFlagsProps3.lootFlags & 1 << cast(null, Int) != 0;
                        } else {
                            if (null != null) {
                                flag3 = nextLevelDataFlagsProps3.gameplayFlags & 1 << cast(null, Int) != 0;
                            } else {
                                if (null != null) {
                                    flag3 = nextLevelDataFlagsProps3.metaFlags & 1 << cast(null, Int) != 0;
                                } else {
                                    flag3 = null == null || nextLevelDataFlagsProps3.visualFlags & 1 << cast(null, Int) != 0;
                                }
                            }
                        }
                    }
                } else {
                    flag3 = true;
                }
                if (flag3 || !this.user.userStats.hasSeenLevel(nextLevelData.id)) {
                    continue;
                }
                nextPossibleLevels.push(nextLevelData.id);
            }
            if (nextPossibleLevels.length <= 1) {
                return;
            }
            var rseed: Rand = new Rand(this.data.gameSeed + lInfos.worldDepth);
            var chanceToCurse: Float = 0.25;
            var localMaxCursedLevelsCount: Int = nextPossibleLevels.length - 1;
            Lib.shuffleArray((cast nextPossibleLevels : Array<Dynamic>), rseed.random);
            for (nextPossibleLevel in nextPossibleLevels) {
                var seed: Float;
                seed = (rseed.seed * 16807.0) % 2147483647.0;
                rseed.seed = seed;
                var pct: Float;
                pct = ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0;
                if (chanceToCurse >= pct && nextPossibleLevel != this.data.currentIncentivizedLevel) {
                    this.nextCursedLevels.push(nextPossibleLevel);
                }
                if (this.nextCursedLevels.length >= localMaxCursedLevelsCount) {
                    break;
                }
            }
            return;
        }
    }

    public function areGatesUnlocked(nextLevel: { var gates: Int; var level: String; }): Bool {
        var gates: Int = nextLevel.gates;
        var unlocked: Bool = true;
        if (gates & 1 << 0 != 0) {
            unlocked = unlocked && this.user.itemMeta.hasPermanentItem("LadderKey");
        }
        if (gates & 1 << 1 != 0) {
            unlocked = unlocked && this.user.itemMeta.hasPermanentItem("TeleportKey");
        }
        if (gates & 1 << 2 != 0) {
            unlocked = unlocked && this.user.itemMeta.hasPermanentItem("BreakableGroundKey");
        }
        if (gates & 1 << 3 != 0) {
            unlocked = unlocked && this.user.itemMeta.hasPermanentItem("WallJumpKey");
        }
        if (gates & 1 << 4 != 0) {
            unlocked = unlocked && this.user.br_numActivated() >= 1;
        }
        if (gates & 1 << 5 != 0) {
            unlocked = unlocked && this.user.br_numActivated() >= 2;
        }
        if (gates & 1 << 6 != 0) {
            unlocked = unlocked && this.user.br_numActivated() >= 3;
        }
        if (gates & 1 << 7 != 0) {
            unlocked = unlocked && this.user.br_numActivated() >= 4;
        }
        if (gates & 1 << 8 != 0) {
            unlocked = unlocked && this.user.br_numActivated() >= 5;
        }
        if (gates & 1 << 9 != 0) {
            unlocked = unlocked && cast(this.user.story.getNpcProgress(NpcId.AlucardNpc), Int) >= 2;
        }
        if (gates & 1 << 10 != 0) {
            if (unlocked) {
                var userStory: tool.StoryManager;
                userStory = this.user.story;
                var counter: Null<Int> = (userStory.counters.exists("killedDookuBeast") ? userStory.counters.get("killedDookuBeast") : 0);
                unlocked = counter == 1;
            } else {
                unlocked = false;
            }
        }
        return unlocked;
    }

    public function checkForNextPopUp(): Void {
        this.endGamePopUps.shift();
        if (this.endGamePopUps.length > 0) {
            this.endGamePopUps[0]();
        } else {
            this.resume();
        }
    }

    public function saveHeroPetStates(): Array<{ var buffed: Float; var item: tool.InventItem; var oldCd: Float; var skill: OldSkill; }> {
        var item: tool.InventItem;
        var skill: OldSkill;
        var buffed: Float;
        var oldCd: Float;
        var savedStates: Array<{ var buffed: Float; var item: tool.InventItem; var oldCd: Float; var skill: OldSkill; }> = ([] : Array<{ var buffed: Float; var item: tool.InventItem; var oldCd: Float; var skill: OldSkill; }>);
        if (this.hero._level == null) {
            return savedStates;
        }
        var levelPets: Array<Entity> = ([] : Array<Entity>);
        var allPets: Array<en.Pet> = pr.Level.inlineL41(this.hero._level.entitiesByClass, 48197);
        var allMobPets: Array<en.pet.PetMob> = pr.Level.inlineL41(this.hero._level.entitiesByClass, 35936);
        for (pet in allPets) {
            levelPets.push(pet);
        }
        for (pet1 in allMobPets) {
            levelPets.push(pet1);
        }
        for (pet2 in levelPets) {
            if (Std.is(pet2, en.Pet)) {
                item = (cast pet2 : en.Pet).item;
            } else {
                if (Std.is(pet2, en.pet.PetMob)) {
                    item = (cast pet2 : en.pet.PetMob).item;
                } else {
                    item = null;
                }
            }
            if (item == null) {
                continue;
            }
            var filteredItems: Array<tool.InventItem>;
            filteredItems = ([] : Array<tool.InventItem>);
            for (item2 in this.hero.inventory.items) {
                if (item.permanentId == item2.permanentId) {
                    filteredItems.push(item2);
                }
            }
            if (filteredItems.length != 1) {
                continue;
            }
            item = filteredItems[0];
            skill = this.hero.activeSkillsManager.getOldSkill(item);
            if (skill == null) {
                continue;
            }
            var get2: tool.Cooldown.ToolCdInst;
            get2 = pet2.cd.fastCheck.get(230686720);
            var frames: Float = (get2 == null ? 0.0 : get2.frames);
            buffed = frames / pet2.cd.baseFps;
            oldCd = skill.framesToSec(skill.coolDownF);
            savedStates.push({ skill: skill, item: item, buffed: buffed, oldCd: oldCd });
            if (Std.is(pet2, en.Pet)) {
                (cast pet2 : en.Pet).depop();
            }
            if (Std.is(pet2, en.pet.PetMob)) {
                (cast pet2 : en.pet.PetMob).depop();
            }
        }
        return savedStates;
    }

    public function resetPetSavedState(savedStates: Array<{ var buffed: Float; var item: tool.InventItem; var oldCd: Float; var skill: OldSkill; }>): Void {
        for (savedState in savedStates) {
            savedState.skill.resetCoolDown();
            savedState.skill.prepare(null);
            if (savedState.buffed > 0.0) {
                var pet: en.Pet;
                pet = en.Pet.find(this.hero, savedState.item);
                if (pet == null) {
                    var petMob: en.pet.PetMob;
                    petMob = en.pet.PetMob.find(this.hero, savedState.item);
                    petMob.buff();
                    var petMobCd: tool.Cooldown;
                    petMobCd = petMob.cd;
                    var value: Float;
                    petMobCd._setF(230686720, savedState.buffed * petMob.cd.baseFps, false);
                } else {
                    pet.buff(null);
                    var petCd: tool.Cooldown;
                    petCd = pet.cd;
                    var value2: Float;
                    petCd._setF(230686720, savedState.buffed * pet.cd.baseFps, false);
                }
            }
            this.hero.startCooldownForItem(savedState.item, savedState.oldCd);
        }
    }

    public function activateSubLevel(map: LevelMap, linkId: Null<Int>, shouldSave: Bool = true, outAnim: Bool = true): Void {
        var lvl: pr.Level = null;
        for (l in this.subLevels) {
            if (l.map == map) {
                lvl = l;
                break;
            }
        }
        if (lvl == null) {
            throw "SubLevel not found";
        }
        this.log.clearAll();
        for (item2 in Pointer.ALL) {
            item2.destroyed = true;
        }
        var oldHeroLevel: pr.Level = this.hero._level;
        var petStatesSaved: Array<{ var buffed: Float; var item: tool.InventItem; var oldCd: Float; var skill: OldSkill; }> = this.saveHeroPetStates();
        this.hero.clean();
        this.controller.manualLock = false;
        if (this.curLevel != null) {
            this.curLevel.hide();
            this.curLevel = null;
        }
        this.curLevel = lvl;
        this.curLevel.resume();
        if (!this.hero.destroyed && (this.hero.awake || this.curLevel.map.id != "PrisonStart" || this.get_isInSubMode())) {
            var heroX: Int = this.curLevel.lastHeroCX;
            var heroY: Int = this.curLevel.lastHeroCY;
            if (linkId != null) {
                for (d in (cast pr.Level.inlineL41(this.curLevel.entitiesByClass, 3929) : Array<en.inter.ZDoor>)) {
                    if (d.linkId == linkId) {
                        heroX = d.cx;
                        heroY = d.cy;
                        break;
                    }
                }
            }
            this.initHero(this.curLevel, heroX, heroY, null, false, oldHeroLevel);
            if (oldHeroLevel != null) {
                for (p in oldHeroLevel.powers) {
                    if (p.owner == this.hero) {
                        p.onHeroLevelChanged(oldHeroLevel);
                    }
                }
            }
        }
        if (this.hero._level == this.curLevel) {
            HUD.ME.show(true);
        }
        if (this.curLevel.map.infos.group == 1) {
            this.hero.revealBlueprints();
        } else {
            this.hero.removeRevealedBlueprints();
        }
        this.resetPetSavedState(petStatesSaved);
        this.hero.updatePokemonableIcons();
        Process.resizeAll();
        if (shouldSave && Main.ME.options.debug == null && !this.get_isInSubMode()) {
            Main.ME.writeSave();
        }
        if (linkId != null && outAnim) {
            new AfterZDoor(this.hero);
        }
    }

    public function hasCinematic(): Bool {
        return this.curCine != null && !this.curCine.destroyed || ModalPopUp.ME != null;
    }

    public function initHero(lvl: pr.Level, cx: Int, cy: Int, from: en.UsableBody, fromDeadBody: Bool, oldLevel: pr.Level): en.Hero {
        if (this.hero._level != null) {
            throw "Hero is still registered on another level";
        }
        if (!this.hero.awake) {
            this.hero.wakeup(lvl, cx, cy);
        } else {
            this.hero.set_level(lvl);
            this.hero.set_team(lvl.teamHero);
            this.hero.initGfx();
            this.hero.setPosCase(cx, cy, null, null);
            this.hero.lastStablePt = new tool.CPoint(cx, cy);
            this.hero.cancelVelocities();
            this.hero.cancelMainSkills(null);
            this.hero.visible = true;
            for (e in this.hero.entitiesLinked) {
                if (e != null && !e.destroyed) {
                    e.set_level(lvl);
                    e.initGfx();
                    e.setPosCase(cx, cy, null, null);
                }
            }
            this.hero.entitiesLinked = ([] : Array<Entity>);
        }
        this.hero.minimapTracking();
        this.hero.set_sprAlpha(1.0);
        this.hero.refillAllAmmo();
        this.hero.onLevelChanged(oldLevel);
        if (from != null) {
            var hero: en.Hero = this.hero;
            var dir: Int = (from.dir >= 0 ? 1 : -1);
            if (hero.onDirChange != null && hero.dir != dir) {
                hero.onDirChange(dir);
            }
            @:bypassAccessor hero.dir = dir;
            this.hero.xr = from.xr;
            this.hero.yr = from.yr;
        }
        if (!fromDeadBody) {
            this.hero._level.viewport.track(this.hero, true);
        }
        return this.hero;
    }

    public function onEvent(e: hxd.Event): Void {
        if (Type.enumIndex(e.kind) == 8) {
            this.onInputPressed(e.keyCode);
        }
    }

    public function onInputPressed(key: Int): Void {
        var keyboardKonamiCode: Int = pr.Game.KEYBOARD_KONAMI_CODE[this.konamiCodeIdx];
        if (keyboardKonamiCode == key) {
            this.konamiCodeIdx++;
            if (this.konamiCodeIdx > pr.Game.KONAMI_CODE.length - 1) {
                this.konamiCode();
                this.konamiCodeIdx = 0;
            }
        } else {
            this.konamiCodeIdx = 0;
        }
    }

    public function onActPressed(act: Null<Int>, isKey: Bool): Void {
        if (!isKey) {
            var konamiCode: Null<Int> = pr.Game.KONAMI_CODE[this.konamiCodeIdx];
            if (konamiCode == act) {
                this.konamiCodeIdx++;
                if (this.konamiCodeIdx > pr.Game.KONAMI_CODE.length - 1) {
                    this.konamiCode();
                    this.konamiCodeIdx = 0;
                }
            } else {
                this.konamiCodeIdx = 0;
            }
        }
    }

    public function konamiCode(): Void {
        var gameFlag: Null<Int>;
        var flag: Bool;
        var installMaskCacheDirty: Bool = tool.DLC.installMaskCacheDirty;
        if (installMaskCacheDirty) {
            var installMask: Int = 0;
            var n: Int = 1;
            for (allEnum in Type.allEnums(tool.DLCId)) {
                if (Api.isDlcInstalled(tool.DLC.getSteamId(allEnum))) {
                    installMask = installMask | n;
                }
                n = n << 1;
            }
            tool.DLC.installMask = installMask;
            installMaskCacheDirty = false;
            tool.DLC.installMaskCacheDirty = false;
        }
        var purple: tool.DLCId = tool.DLCId.Purple;
        switch (purple) {
            case RiseOfTheGiant:
                installMaskCacheDirty = tool.DLC.installMask & 1 != 0;
            case BadSeed:
                installMaskCacheDirty = tool.DLC.installMask & 2 != 0;
            case FatalFalls:
                installMaskCacheDirty = tool.DLC.installMask & 4 != 0;
            case TheQueenAndTheSea:
                installMaskCacheDirty = tool.DLC.installMask & 8 != 0;
            case Purple:
                installMaskCacheDirty = tool.DLC.installMask & 16 != 0;
        }
        if (installMaskCacheDirty) {
            var data: tool.GameData = this.data;
            if (data.gameFlags.exists("konamiCode")) {
                gameFlag = data.gameFlags.get("konamiCode");
            } else {
                gameFlag = 0;
            }
            flag = gameFlag == 0;
        } else {
            flag = false;
        }
        if (flag && this.hero != null && this.curLevel != null && this.curLevel.fx != null) {
            this.data.gameFlags.set("konamiCode", 1);
            var ww: en.inter.ItemDrop = tool.utils.ItemUtils.dropAndUnlockItem(pr.Game.ME, "WiggleWhip", this.hero.cx, this.hero.cy - 1);
            ww.item.overridedMoneyValue = 1;
            var value: Null<Float> = 0.5;
            var value2: Null<Float> = 0.5;
            if (value2 == null) {
                value2 = 0.1;
            }
            if (value == null) {
                value = 0.35;
            }
            this.curLevel.fx.customMask(3972804, cast(value, Float), 0.04, cast(value2, Float), cast(value2, Float) * 1.5, null);
        }
    }

    public override function pause(): Void {
        super.pause();
        SpriteLib.TMOD = 0.0;
    }

    public function modalPause(audioEffect: Bool = true): Void {
        this.pause();
        this.blur();
        Native.n34076_set_relative_mouse_mode(false);
        if (audioEffect) {
            Audio.ME.fadeModalEffect(1.0);
        }
        this.wasModalPause = true;
        this.voteWinMan.pause();
    }

    public override function resume(): Void {
        super.resume();
        this._pauseAfterFrames = 0;
        if (this.wasModalPause) {
            Native.n34076_set_relative_mouse_mode(Main.ME.options.captureMouse);
            if (this.data.cgData != null) {
                this.controller.setUseCustomBindings(this.data.cgData.useCustomBindings);
            } else {
                this.controller.setUseCustomBindings(false);
            }
            if (this.curLevel != null) {
                this.curLevel.unblur();
            }
            Audio.ME.fadeModalEffect(0.0);
            this.wasModalPause = false;
            this.voteWinMan.resume();
        }
    }

    public function blur(): Void {
        if (this.curLevel != null) {
            this.curLevel.blur();
        }
    }

    public function trackDmg(source: String = "unknown", dmg: Float): Void {
        if (!this.dmgTracking.exists(source)) {
            this.dmgTracking.set(source, dmg);
        } else {
            this.dmgTracking.set(source, cast(this.dmgTracking.get(source), Float) + dmg);
        }
    }

    public function pauseGameIfAvailable(): Void {
        if (this.hero == null || this.hero.controlsLocked() || this.paused) {
            return;
        }
        if (Std.is(this.hero, en.hero.Richter)) {
            new RichterPause();
        } else {
            new DefaultPause();
        }
    }

    public function onSteamOverlay(active: Bool): Void {
        if (!active) {
            return;
        }
        this.pauseGameIfAvailable();
    }

    public override function onDispose(): Void {
        super.onDispose();
        hxd.Window.getInstance().removeEventTarget(this.onEvent);
        this.controller.onActPressed = function(act: Int, isKey: Bool): Void {
        };
        Native.n34076_set_relative_mouse_mode(false);
        while (this.twitchVotes.length > 0) {
            this.twitchVotes[0].dispose();
        }
        if (this.twitch != null) {
            this.twitch.destroy();
        }
        this.disconnectTwitchExtension();
        this.log.clearAll();
        var flag: Null<Bool> = true;
        if (flag == null) {
            flag = false;
        }
        if (ScoringInfo.ME != null) {
            ScoringInfo.ME.kill(flag);
        }
        if (ModalPopUp.ME != null) {
            ModalPopUp.ME.destroyed = true;
        }
        this.hud.destroyed = true;
        if (this.hud.minimap != null) {
            this.hud.minimap.destroyed = true;
        }
        this.controller.dispose();
        this.hud = null;
        this.log.destroyed = true;
        this.log = null;
        if (pr.Game.ME == this) {
            pr.Game.ME = null;
        }
    }

    public override function onResize(): Void {
        super.onResize();
        var ctrap:h2d.Interactive = this.ctrap;
        var w:Int = (Process.CUSTOM_STAGE_WIDTH > 0 ? Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        ctrap.scaleX = w;
        ctrap = this.ctrap;
        var h:Int = (Process.CUSTOM_STAGE_HEIGHT > 0 ? Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        ctrap.scaleY = h;
        for (e in this.outlines) {
            var ew:Int = (Process.CUSTOM_STAGE_WIDTH > 0 ? Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
            var eh:Int = (Process.CUSTOM_STAGE_HEIGHT > 0 ? Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
            e.x = ew * 0.5;
            e.y = eh * 0.5;
            var sx:Float = e.scaleX;
            var sw:Int = (Process.CUSTOM_STAGE_WIDTH > 0 ? Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
            var offset:h2d.col.IPoint;
            if (!e.destroyed && e.lib != null && e.groupName != null && e.frameData != null) {
                var fd:FrameData = e.frameData;
                e.rawTile.setPosition(fd.x, fd.y);
                e.rawTile.setSize(fd.wid, fd.hei);
                var realX:Float = fd.realX;
                var realY:Float = fd.realY;
                var realWid:Float = fd.realWid;
                var realHei:Float = fd.realHei;
                offset = new h2d.col.IPoint();
                var pivot:libs.heaps.slib.SpritePivot = e.pivot;
                if (!pivot.isUndefined && !pivot.usingFactor) {
                    offset.x = -Std.int(e.pivot.coordX + realX);
                    offset.y = -Std.int(e.pivot.coordY + realY);
                } else {
                    var pivot2:libs.heaps.slib.SpritePivot = e.pivot;
                    if (!pivot2.isUndefined && pivot2.usingFactor) {
                        offset.x = -Std.int(realWid * e.pivot.centerFactorX + realX);
                        offset.y = -Std.int(realHei * e.pivot.centerFactorY + realY);
                    }
                }
            } else {
                var rw:Float = e.rawTile.width;
                var rh:Float = e.rawTile.height;
                offset = new h2d.col.IPoint();
                var pivot3:libs.heaps.slib.SpritePivot = e.pivot;
                if (!pivot3.isUndefined && !pivot3.usingFactor) {
                    offset.x = -Std.int(e.pivot.coordX);
                    offset.y = -Std.int(e.pivot.coordY);
                } else {
                    var pivot4:libs.heaps.slib.SpritePivot = e.pivot;
                    if (!pivot4.isUndefined && pivot4.usingFactor) {
                        offset.x = -Std.int(rw * e.pivot.centerFactorX);
                        offset.y = -Std.int(rh * e.pivot.centerFactorY);
                    }
                }
            }
            e.rawTile.dx = offset.x;
            e.rawTile.dy = offset.y;
            e.scaleX = (sx > 0.0 ? 1 : (sx < 0.0 ? -1 : 0)) * sw / e.rawTile.width;
            var sy:Float = e.scaleY;
            var sh:Int = (Process.CUSTOM_STAGE_HEIGHT > 0 ? Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
            if (!e.destroyed && e.lib != null && e.groupName != null && e.frameData != null) {
                var fd2:FrameData = e.frameData;
                e.rawTile.setPosition(fd2.x, fd2.y);
                e.rawTile.setSize(fd2.wid, fd2.hei);
                var realX2:Float = fd2.realX;
                var realY2:Float = fd2.realY;
                var realWid2:Float = fd2.realWid;
                var realHei2:Float = fd2.realHei;
                offset = new h2d.col.IPoint();
                var pivot5:libs.heaps.slib.SpritePivot = e.pivot;
                if (!pivot5.isUndefined && !pivot5.usingFactor) {
                    offset.x = -Std.int(e.pivot.coordX + realX2);
                    offset.y = -Std.int(e.pivot.coordY + realY2);
                } else {
                    var pivot6:libs.heaps.slib.SpritePivot = e.pivot;
                    if (!pivot6.isUndefined && pivot6.usingFactor) {
                        offset.x = -Std.int(realWid2 * e.pivot.centerFactorX + realX2);
                        offset.y = -Std.int(realHei2 * e.pivot.centerFactorY + realY2);
                    }
                }
            } else {
                var rw2:Float = e.rawTile.width;
                var rh2:Float = e.rawTile.height;
                offset = new h2d.col.IPoint();
                var pivot7:libs.heaps.slib.SpritePivot = e.pivot;
                if (!pivot7.isUndefined && !pivot7.usingFactor) {
                    offset.x = -Std.int(e.pivot.coordX);
                    offset.y = -Std.int(e.pivot.coordY);
                } else {
                    var pivot8:libs.heaps.slib.SpritePivot = e.pivot;
                    if (!pivot8.isUndefined && pivot8.usingFactor) {
                        offset.x = -Std.int(rw2 * e.pivot.centerFactorX);
                        offset.y = -Std.int(rh2 * e.pivot.centerFactorY);
                    }
                }
            }
            e.rawTile.dx = offset.x;
            e.rawTile.dy = offset.y;
            e.scaleY = (sy > 0.0 ? 1 : (sy < 0.0 ? -1 : 0)) * sh / e.rawTile.height;
        }
        for (e in this.twitchVotes) {
            if (!e.isSuspended()) {
                e.onResize();
            }
        }
    }

    public function onApplyOptions(): Void {
        this.curLevel.onApplyOptions();
    }

    public function addScore(from: Entity, v: Int): Void {
        if (v > 0 && this.isScoring()) {
            this.scoring.addScore(v);
            from._level.fx.popScore(from, v, this.hero.countAffect(103));
            return;
        }
    }

    public function getBiomeVisitCount(id: String): Null<Int> {
        var flag: Bool;
        if (this.user != null && this.user.userStats != null && this.user.userStats.biomes != null) {
            var biomeStats: Array<BiomeStat> = ([] : Array<BiomeStat>);
            for (biome in this.user.userStats.biomes) {
                var dataLevel: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataLevel = Data.level;
                var byId2: haxe.ds.StringMap<Dynamic>;
                byId2 = dataLevel.byId;
                var get2: Rows.LevelRow2;
                get2 = dataLevel.byId.get(biome.id);
                if (get2 != null && get2.id == id) {
                    biomeStats.push(biome);
                }
            }
            flag = biomeStats.length > 0;
        } else {
            flag = false;
        }
        var biomeStats2: Array<BiomeStat>;
        var userStatsBiomes: Array<BiomeStat>;
        if (flag) {
            biomeStats2 = ([] : Array<BiomeStat>);
            userStatsBiomes = cast this.user.userStats.biomes;
        } else {
            return null;
        }
        for (userStatsBiome in userStatsBiomes) {
            var dataLevel2: cdb.Types.IndexId<Dynamic, Dynamic>;
            dataLevel2 = Data.level;
            var byId3: haxe.ds.StringMap<Dynamic>;
            byId3 = dataLevel2.byId;
            var get3: Rows.LevelRow2;
            get3 = dataLevel2.byId.get(userStatsBiome.id);
            if (get3 != null && get3.id == id) {
                biomeStats2.push(userStatsBiome);
            }
        }
        return biomeStats2[0].reached;
    }

    public function isGameTimeRunning(): Bool {
        if (this.hasCinematic() || this.curLevel == null) {
            return false;
        }
        if (this.data.stopGameTime) {
            return false;
        }
        if (this.curLevel.map.infos.group != 1 && !this.curLevel.isSecret && !this.paused) {
            if (this.isScoring()) {
                if ((this.scoring.started && !this.scoring.isSuccess) == false) {
                    return false;
                }
            } else {
                if (this.isTraining()) {
                    return false;
                }
                var flag: Bool;
                if (this.hero != null) {
                    var hero2: en.Hero;
                    hero2 = this.hero;
                    var roomAt: level.Room;
                    if (hero2._level == null) {
                        roomAt = null;
                    } else {
                        var levelMap: level.LevelMap;
                        if (hero2._level == null) {
                            levelMap = null;
                        } else {
                            levelMap = hero2._level.map;
                        }
                        roomAt = levelMap.getRoomAt(hero2.cx, hero2.cy);
                    }
                    flag = roomAt != null;
                } else {
                    flag = false;
                }
                var flag2: Bool;
                if (flag) {
                    var hero3: en.Hero;
                    hero3 = this.hero;
                    var roomAt2: level.Room;
                    if (hero3._level == null) {
                        roomAt2 = null;
                    } else {
                        var levelMap2: level.LevelMap;
                        if (hero3._level == null) {
                            levelMap2 = null;
                        } else {
                            levelMap2 = hero3._level.map;
                        }
                        roomAt2 = levelMap2.getRoomAt(hero3.cx, hero3.cy);
                    }
                    flag2 = roomAt2.genData != null;
                } else {
                    flag2 = false;
                }
                var flag3: Bool;
                if (flag2) {
                    var hero4: en.Hero;
                    hero4 = this.hero;
                    var roomAt3: level.Room;
                    if (hero4._level == null) {
                        roomAt3 = null;
                    } else {
                        var levelMap3: level.LevelMap;
                        if (hero4._level == null) {
                            levelMap3 = null;
                        } else {
                            levelMap3 = hero4._level.map;
                        }
                        roomAt3 = levelMap3.getRoomAt(hero4.cx, hero4.cy);
                    }
                    flag3 = roomAt3.genData.forcePauseTimer != null;
                } else {
                    flag3 = false;
                }
                var flag4: Bool;
                if (flag3) {
                    var hero5: en.Hero;
                    hero5 = this.hero;
                    var roomAt4: level.Room;
                    if (hero5._level == null) {
                        roomAt4 = null;
                    } else {
                        var levelMap4: level.LevelMap;
                        if (hero5._level == null) {
                            levelMap4 = null;
                        } else {
                            levelMap4 = hero5._level.map;
                        }
                        roomAt4 = levelMap4.getRoomAt(hero5.cx, hero5.cy);
                    }
                    flag4 = roomAt4.genData.forcePauseTimer == true;
                } else {
                    flag4 = false;
                }
                if (flag4) {
                    if (this.data.cgData != null && this.data.cgData.timerPermanent >= 1 || Main.ME.options.timerPermanent >= 1) {
                        return true;
                    }
                    return false;
                }
            }
            var flag5: Bool;
            if (this.hero != null) {
                var hero6: en.Hero;
                hero6 = this.hero;
                var roomAt5: level.Room;
                if (hero6._level == null) {
                    roomAt5 = null;
                } else {
                    var levelMap5: level.LevelMap;
                    if (hero6._level == null) {
                        levelMap5 = null;
                    } else {
                        levelMap5 = hero6._level.map;
                    }
                    roomAt5 = levelMap5.getRoomAt(hero6.cx, hero6.cy);
                }
                flag5 = roomAt5 != null;
            } else {
                flag5 = false;
            }
            var roomAt6: level.Room;
            if (flag5) {
                var hero7: en.Hero;
                hero7 = this.hero;
                if (hero7._level == null) {
                    roomAt6 = null;
                } else {
                    var levelMap6: level.LevelMap;
                    if (hero7._level == null) {
                        levelMap6 = null;
                    } else {
                        levelMap6 = hero7._level.map;
                    }
                    roomAt6 = levelMap6.getRoomAt(hero7.cx, hero7.cy);
                }
            } else {
                return true;
            }
            var rType: String = roomAt6.rType;
            switch (rType) {
                case "CursedTreasure", "FlaskRoom", "Lore", "MultiTreasure", "Shop", "ShopMimic", "SpecialPauseGameTime", "Treasure", "TubeEntrance":
                    if (this.data.cgData != null && this.data.cgData.timerPermanent >= 2 || Main.ME.options.timerPermanent >= 2) {
                        return true;
                    }
                    return false;
                default:
                    return true;
            }
        } else {
            if (this.data.cgData != null && this.data.cgData.timerPermanent >= 2 || Main.ME.options.timerPermanent >= 2) {
                return true;
            }
            return false;
        }
    }

    public function decreasingSlowMo(durationS: Float, spd: Float): Void {
        var value: Float = 1.0 - this.recentSlowMos / 4.0;
        Boot.ME.slowMo(durationS * (value < 0.0 ? 0.0 : (value > 1.0 ? 1.0 : value)), spd, false, false);
        var cd2: Cooldown = this.cd;
        cd2._setCd(88080384, 3.0 * this.cd.baseFps, false, null);
        if (this.recentSlowMos < 4) {
            this.recentSlowMos++;
        }
    }

    public function compareArray<T>(a: Array<T>, b: Array<T>): Bool {
        return haxe.format.JsonPrinter.print(a, null, null) != haxe.format.JsonPrinter.print(b, null, null);
    }

    public function updateTwitchData(forced: Bool = false): Void {
        if (this.twitchServerSocket == null || !this.twitchServerSocket.connected) {
            return;
        }
        var payload: Array<{ var destroyed: Bool; var id: Int; var oncePerUser: Bool; var suspended: Bool; var title: String; var votes: Array<DynElem>; }> = ([] : Array<{ var destroyed: Bool; var id: Int; var oncePerUser: Bool; var suspended: Bool; var title: String; var votes: Array<DynElem>; }>);
        var twitchVotes: Array<tool.Cooldown.TwitchVote> = cast this.twitchVotes;
        for (e in twitchVotes) {
            payload.push(cast e.makeJsonObject());
        }
        if (forced || this.compareArray((cast payload : Array<Dynamic>), this.lastVoteUpdate)) {
            this.lastVoteUpdate = payload;
            this.twitchServerSocket.sendMessage("voteUpdate", haxe.format.JsonPrinter.print(payload, null, null));
        }
        var chicken: en.tpet.CaptainChicken = en.tpet.CaptainChicken.getCurrent();
        var banned: Bool = chicken == null || cast(this.data.twitchBans.get(chicken.userNick), Bool);
        var newChickenUsername: String = (chicken != null && !chicken.destroyed && !banned ? chicken.userNick : "");
        if (forced || this.lastChickenUpdate != newChickenUsername) {
            this.lastChickenUpdate = newChickenUsername;
            this.twitchServerSocket.sendMessage("chickenUpdate", haxe.format.JsonPrinter.print({ id: this.lastChickenUpdate }, null, null));
        }
        var boss: en.mob.Boss = (pr.Level.inlineL41(this.curLevel.entitiesByClass, 44161) : Array<en.mob.Boss>)[0];
        var flag: Bool;
        if (boss != null && boss.life > 0 && !boss.destroyed && this.hero != null) {
            var hero: en.Hero = this.hero;
            flag = hero.life > 0 && !hero.destroyed;
        } else {
            flag = false;
        }
        var thereIsBoss: Bool;
        if (flag) {
            var n: Null<Int> = 0;
            var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = this.curLevel.map.infos.flagsProps;
            if (null != null) {
                thereIsBoss = infosFlagsProps.genFlags & 1 << cast(null, Int) != 0;
            } else {
                if (null != null) {
                    thereIsBoss = infosFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
                } else {
                    if (null != null) {
                        thereIsBoss = infosFlagsProps.gameplayFlags & 1 << cast(null, Int) != 0;
                    } else {
                        if (n != null) {
                            thereIsBoss = infosFlagsProps.metaFlags & 1 << cast(n, Int) != 0;
                        } else {
                            thereIsBoss = null == null || infosFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                        }
                    }
                }
            }
        } else {
            thereIsBoss = false;
        }
        var newBossName: String = (thereIsBoss ? this.data.twitchBossUser : "");
        if (forced || this.lastBossUpdate != newBossName) {
            this.lastBossUpdate = newBossName;
            this.twitchServerSocket.sendMessage("bossUpdate", haxe.format.JsonPrinter.print({ id: this.lastBossUpdate }, null, null));
        }
    }

    public override function update(): Void {
        super.update();
        if (!this.checkedMods) {
            this.checkModsLoading(null);
        }
        if (this.twitch != null) {
            this.twitch.sync();
            var e: tool.Cooldown.TwitchVote;
            for (e_it in this.twitchVotes) {
                e = e_it;
                if (!e.isSuspended()) {
                    e.preUpdate(this.tmod);
                }
            }
            for (e in this.twitchVotes) {
                if (e.isSuspended()) {
                    e.suspendedUpdate();
                } else {
                    e.update();
                }
            }
        }
        this.updateTwitchData();
        if (this.twitchServerSocket != null) {
            this.twitchServerSocket.preUpdate(this.tmod);
            if (this.twitchServerSocket.connected || this.twitchServerSocket.connecting) {
                this.twitchServerSocket.update();
            } else {
                this.twitchServerSocket.reconnect();
            }
        }
        if (this.isScoring()) {
            this.scoring.update();
        }
        if (this.recentSlowMos > 0 && !this.cd.fastCheck.exists(88080384)) {
            this.recentSlowMos--;
            this.cd._setCd(88080384, 0.7 * this.cd.baseFps, false, null);
        }
        var controller2: tool.Controller.ControllerAccess = this.controller;
        if (!(!controller2.isInputLocked() && controller2.parent.keyIsDown(17)) && ({ var access: tool.Controller.ControllerAccess = this.controller; !access.isInputLocked() && access.parent.keyIsPressed(112); })) {
            var me: ui.Console = ui.Console.ME;
            if (me.flags.exists("recording")) {
                me.flags.remove("recording");
            } else {
                me.flags.set("recording", true);
            }
            var me2: ui.Console = ui.Console.ME;
            var hideConsole: String = ui.Console.HIDE_CONSOLE;
            if (me2.flags.exists(hideConsole)) {
                me2.flags.remove(hideConsole);
            } else {
                me2.flags.set(hideConsole, true);
            }
            var me3: ui.Console = ui.Console.ME;
            var hideDebug: String = ui.Console.HIDE_DEBUG;
            if (me3.flags.exists(hideDebug)) {
                me3.flags.remove(hideDebug);
            } else {
                me3.flags.set(hideDebug, true);
            }
            ui.Console.ME.updateUIVisibility();
        }
        var controller4: tool.Controller.ControllerAccess = this.controller;
        if (!controller4.isInputLocked() && controller4.parent.keyIsPressed(114)) {
            var me4: ui.Console;
            me4 = ui.Console.ME;
            var hideUi: String;
            hideUi = ui.Console.HIDE_UI;
            if (me4.flags.exists(hideUi)) {
                me4.flags.remove(hideUi);
            } else {
                me4.flags.set(hideUi, true);
            }
            ui.Console.ME.updateUIVisibility();
        }
        var homunculusEnts: Array<en.Homunculus> = pr.Level.inlineL41(this.curLevel.entitiesByClass, 17969);
        var flag: Bool;
        if (this.hero != null && this.hero.awake) {
            if (this.hero.controlsLocked(true)) {
                if (homunculusEnts.length > 0) {
                    var homunculusEnt: en.Homunculus;
                    homunculusEnt = homunculusEnts[0];
                    var flag2: Bool;
                    if (!homunculusEnt.cd.fastCheck.exists(1166016512)) {
                        var controller3: tool.Controller.ControllerAccess;
                        controller3 = homunculusEnt.controller;
                        flag2 = controller3.manualLock || controller3.parent.isLocked || controller3.parent.exclusiveId != null && controller3.parent.exclusiveId != controller3.id || Sys.time() < controller3.parent.suspendTimer;
                    } else {
                        flag2 = true;
                    }
                    flag = !(flag2 || homunculusEnt.forCinematic || homunculusEnt._level.game.hasCinematic() || homunculusEnt.cd.fastCheck.exists(255852544) || homunculusEnt.cd.fastCheck.exists(801112064));
                } else {
                    flag = false;
                }
            } else {
                flag = true;
            }
        } else {
            flag = false;
        }
        if (flag && this.controller.isPressed(8)) {
            if (Std.is(this.hero, en.hero.Richter)) {
                new RichterPause();
            } else {
                new DefaultPause();
            }
        }
        var flag3: Bool;
        if (this.hero != null) {
            if (this.hero.controlsLocked(true)) {
                if (homunculusEnts.length > 0) {
                    var homunculusEnt2: en.Homunculus;
                    homunculusEnt2 = homunculusEnts[0];
                    var flag4: Bool;
                    if (!homunculusEnt2.cd.fastCheck.exists(1166016512)) {
                        var controller6: tool.Controller.ControllerAccess;
                        controller6 = homunculusEnt2.controller;
                        flag4 = controller6.manualLock || controller6.parent.isLocked || controller6.parent.exclusiveId != null && controller6.parent.exclusiveId != controller6.id || Sys.time() < controller6.parent.suspendTimer;
                    } else {
                        flag4 = true;
                    }
                    flag3 = !(flag4 || homunculusEnt2.forCinematic || homunculusEnt2._level.game.hasCinematic() || homunculusEnt2.cd.fastCheck.exists(255852544) || homunculusEnt2.cd.fastCheck.exists(801112064));
                } else {
                    flag3 = false;
                }
            } else {
                flag3 = true;
            }
        } else {
            flag3 = false;
        }
        var isPressed: Bool;
        if (flag3) {
            var controller7: tool.Controller.ControllerAccess = this.controller;
            isPressed = controller7.isPressed(9);
        } else {
            isPressed = false;
        }
        if (isPressed && !this.hero.lockMap) {
            this.hud.fullscreenMap(true, false);
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        SpriteLib.TMOD = this.tmod;
        var i: Int = 0;
        for (e in this.outlines) {
            var outlineColorW: Float;
            outlineColorW = this.outlineColor.w;
            var ta: Float = outlineColorW * (0.5 + 0.5 * Math.cos(this.ftime * 0.08 + 6.28 * i / this.outlines.length));
            var eColor: h3d.Vector;
            eColor = e.color;
            eColor.x = this.outlineColor.x;
            eColor.y = this.outlineColor.y;
            eColor.z = this.outlineColor.z;
            eColor.w = 1.0;
            var eAlpha: Float;
            eAlpha = e.alpha;
            var value: Float;
            value = ta - e.alpha;
            e.alpha = eAlpha + value * 0.15;
            var eScaleX: Float;
            eScaleX = e.scaleX;
            var customStageWidth: Int = (Process.CUSTOM_STAGE_WIDTH > 0 ? Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
            var iPoint: h2d.col.IPoint;
            if (!e.destroyed && e.lib != null && e.groupName != null && e.frameData != null) {
                var eFrameData: FrameData;
                eFrameData = e.frameData;
                e.rawTile.setPosition(eFrameData.x, eFrameData.y);
                e.rawTile.setSize(eFrameData.wid, eFrameData.hei);
                var realX2: Float;
                realX2 = eFrameData.realX;
                var realY2: Float;
                realY2 = eFrameData.realY;
                var realWid2: Float;
                realWid2 = eFrameData.realWid;
                var realHei2: Float;
                realHei2 = eFrameData.realHei;
                iPoint = new h2d.col.IPoint();
                var rpPivot = e.pivot;
                if (!rpPivot.isUndefined && !rpPivot.usingFactor) {
                    iPoint.x = -Std.int(e.pivot.coordX + realX2);
                    iPoint.y = -Std.int(e.pivot.coordY + realY2);
                } else {
                    var rpPivot2 = e.pivot;
                    if (!rpPivot2.isUndefined && rpPivot2.usingFactor) {
                        iPoint.x = -Std.int(realWid2 * e.pivot.centerFactorX + realX2);
                        iPoint.y = -Std.int(realHei2 * e.pivot.centerFactorY + realY2);
                    }
                }
            } else {
                var rawTileWidth: Float;
                rawTileWidth = e.rawTile.width;
                var rawTileHeight: Float;
                rawTileHeight = e.rawTile.height;
                iPoint = new h2d.col.IPoint();
                var rpPivot3 = e.pivot;
                if (!rpPivot3.isUndefined && !rpPivot3.usingFactor) {
                    iPoint.x = -Std.int(e.pivot.coordX);
                    iPoint.y = -Std.int(e.pivot.coordY);
                } else {
                    var rpPivot4 = e.pivot;
                    if (!rpPivot4.isUndefined && rpPivot4.usingFactor) {
                        iPoint.x = -Std.int(rawTileWidth * e.pivot.centerFactorX);
                        iPoint.y = -Std.int(rawTileHeight * e.pivot.centerFactorY);
                    }
                }
            }
            e.rawTile.dx = iPoint.x;
            e.rawTile.dy = iPoint.y;
            var sx: Float;
            sx = (eScaleX > 0.0 ? 1 : (eScaleX < 0.0 ? -1 : 0)) * customStageWidth / e.rawTile.width;
            var eScaleY: Float;
            eScaleY = e.scaleY;
            var customStageHeight: Int = (Process.CUSTOM_STAGE_HEIGHT > 0 ? Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
            var iPoint2: h2d.col.IPoint;
            if (!e.destroyed && e.lib != null && e.groupName != null && e.frameData != null) {
                var eFrameData2: FrameData;
                eFrameData2 = e.frameData;
                e.rawTile.setPosition(eFrameData2.x, eFrameData2.y);
                e.rawTile.setSize(eFrameData2.wid, eFrameData2.hei);
                var realX3: Float;
                realX3 = eFrameData2.realX;
                var realY3: Float;
                realY3 = eFrameData2.realY;
                var realWid3: Float;
                realWid3 = eFrameData2.realWid;
                var realHei3: Float;
                realHei3 = eFrameData2.realHei;
                iPoint2 = new h2d.col.IPoint();
                var rpPivot5 = e.pivot;
                if (!rpPivot5.isUndefined && !rpPivot5.usingFactor) {
                    iPoint2.x = -Std.int(e.pivot.coordX + realX3);
                    iPoint2.y = -Std.int(e.pivot.coordY + realY3);
                } else {
                    var rpPivot6 = e.pivot;
                    if (!rpPivot6.isUndefined && rpPivot6.usingFactor) {
                        iPoint2.x = -Std.int(realWid3 * e.pivot.centerFactorX + realX3);
                        iPoint2.y = -Std.int(realHei3 * e.pivot.centerFactorY + realY3);
                    }
                }
            } else {
                var rawTileWidth2: Float;
                rawTileWidth2 = e.rawTile.width;
                var rawTileHeight2: Float;
                rawTileHeight2 = e.rawTile.height;
                iPoint2 = new h2d.col.IPoint();
                var rpPivot7 = e.pivot;
                if (!rpPivot7.isUndefined && !rpPivot7.usingFactor) {
                    iPoint2.x = -Std.int(e.pivot.coordX);
                    iPoint2.y = -Std.int(e.pivot.coordY);
                } else {
                    var rpPivot8 = e.pivot;
                    if (!rpPivot8.isUndefined && rpPivot8.usingFactor) {
                        iPoint2.x = -Std.int(rawTileWidth2 * e.pivot.centerFactorX);
                        iPoint2.y = -Std.int(rawTileHeight2 * e.pivot.centerFactorY);
                    }
                }
            }
            e.rawTile.dx = iPoint2.x;
            e.rawTile.dy = iPoint2.y;
            var sy: Float;
            sy = (eScaleY > 0.0 ? 1 : (eScaleY < 0.0 ? -1 : 0)) * customStageHeight / e.rawTile.height;
            var scaleX: Float = sx * (1.03 + 0.03 * Math.cos(this.ftime * 0.021));
            e.scaleX = scaleX;
            var scaleY: Float = sy * (1.03 + 0.03 * Math.cos(this.ftime * 0.03));
            e.scaleY = scaleY;
            i++;
        }
        var flag: Bool;
        if (this.curLevel != null) {
            var curLevelMap: LevelMap = this.curLevel.map;
            var rpGen: Null<Int> = null;
            var rpLoot: Null<Int> = null;
            var n: Null<Int> = 3;
            var rpMeta: Null<Int> = null;
            var rpVisual: Null<Int> = null;
            var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = curLevelMap.infos.flagsProps;
            if (rpGen != null) {
                flag = infosFlagsProps.genFlags & 1 << cast(rpGen, Int) != 0;
            } else {
                if (rpLoot != null) {
                    flag = infosFlagsProps.lootFlags & 1 << cast(rpLoot, Int) != 0;
                } else {
                    if (n != null) {
                        flag = infosFlagsProps.gameplayFlags & 1 << cast(n, Int) != 0;
                    } else {
                        if (rpMeta != null) {
                            flag = infosFlagsProps.metaFlags & 1 << cast(rpMeta, Int) != 0;
                        } else {
                            if (rpVisual != null) {
                                flag = infosFlagsProps.visualFlags & 1 << cast(rpVisual, Int) != 0;
                            } else {
                                flag = true;
                            }
                        }
                    }
                }
            }
            flag = flag || pr.Game.ME != null && pr.Game.ME.hasGameplayMod(GameplayMod.ForcedDarkness) && curLevelMap.infos.group != 3 && curLevelMap.infos.group != 1;
        } else {
            flag = false;
        }
        if (flag) {
            var i = 0;
            var hero2: en.Hero = this.hero;
            var value2: Float = hero2.darknessCounter / hero2.get_darknessCounterMax();
            var r: Float = (value2 < 0.0 ? 0.0 : (value2 > 1.0 ? 1.0 : value2));
            for (e1 in this.darkness) {
                e1.set_visible(true);
                var customStageWidth2: Int = (Process.CUSTOM_STAGE_WIDTH > 0 ? Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
                e1.x = customStageWidth2 * 0.5;
                var customStageHeight2: Int = (Process.CUSTOM_STAGE_HEIGHT > 0 ? Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
                e1.y = customStageHeight2 * 0.5;
                var customStageWidth3: Int = (Process.CUSTOM_STAGE_WIDTH > 0 ? Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
                var customStageWidth4: Float;
                customStageWidth4 = customStageWidth3;
                var customStageHeight3: Int = (Process.CUSTOM_STAGE_HEIGHT > 0 ? Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
                var customStageHeight4: Float;
                customStageHeight4 = customStageHeight3;
                var value3: Float = 1.3 * (customStageHeight4 < customStageWidth4 ? customStageWidth4 : customStageHeight4) / e1.tile.width + (1.0 - r) * 0.5;
                var scaleX2: Float = value3 * (1.03 + 0.03 * Math.cos(this.ftime * 0.021));
                e1.scaleX = scaleX2;
                var scaleY2: Float = value3 * (1.03 + 0.03 * Math.cos(this.ftime * 0.03));
                e1.scaleY = scaleY2;
                e1.rotation = e1.rotation + (i + 1) * 0.0002 * (i % 2 == 0 ? -1 : 1);
                var value4: Float;
                value4 = (r - 0.5) * 2.0;
                e1.alpha = (value4 < 0.0 ? 0.0 : (value4 > 1.0 ? 1.0 : value4));
                i++;
            }
        } else {
            for (e1 in this.darkness) {
                e1.set_visible(false);
            }
        }
        if (this.hero != null && this.hero.spr != null) {
            var listener: hxd.snd.Listener = hxd.snd.Manager.get().listener;
            var listenerDirection: h3d.Vector = listener.direction;
            listenerDirection.x = 0.0;
            listenerDirection.y = 0.0;
            listenerDirection.z = -1.0;
            listenerDirection.w = 1.0;
            var listenerUp: h3d.Vector = listener.up;
            listenerUp.x = 0.0;
            listenerUp.y = -1.0;
            listenerUp.z = 0.0;
            listenerUp.w = 1.0;
            var listenerPosition: h3d.Vector = listener.position;
            var hero4: en.Hero = this.hero;
            var hero3: en.Hero = this.hero;
            listenerPosition.x = (hero4.spr != null ? hero4.spr.x : (hero4.cx + hero4.xr) * 24.0) / 24.0;
            var value5: Float = (hero3.spr != null ? hero3.spr.y : (hero3.cy + hero3.yr) * 24.0);
            listenerPosition.y = (value5 - this.hero.hei) / 24.0;
            listenerPosition.z = 16.0;
            listenerPosition.w = 1.0;
        }
        for (e2 in this.twitchVotes) {
            if (!e2.isSuspended()) {
                e2.postUpdate();
            }
        }
        var i = 0;
        while (i < this.twitchVotes.length) {
            var twitchVote: tool.Cooldown.TwitchVote;
            twitchVote = this.twitchVotes[i];
            if (twitchVote.destroyed) {
                this.twitchVotes[i].dispose();
            } else {
                i++;
            }
        }
        if (this._pauseAfterFrames > 0) {
            if (--this._pauseAfterFrames == 0) {
                this.pause();
            }
        }
    }

    public function updateServerStatsHistory(): Void {
        if (this.serverStats != null && this.serverStats.history.length > 0) {
            var prev: { var brut: Int; var cellsEarned: Int; var level: String; var surv: Int; var tact: Int; var time: Int; } = this.serverStats.history[this.serverStats.history.length - 1];
            prev.brut = this.hero.brutalityTier;
            prev.surv = this.hero.survivalTier;
            prev.tact = this.hero.tacticTier;
            prev.time = Math.round(this.data.gameTimeS);
        }
    }

    public function incrStatsEarnedCells(v: Int): Void {
        if (this.serverStats != null && this.serverStats.history.length > 0) {
            var history: { var brut: Int; var cellsEarned: Int; var level: String; var surv: Int; var tact: Int; var time: Int; } = this.serverStats.history[this.serverStats.history.length - 1];
            history.cellsEarned += v;
        }
    }
}
