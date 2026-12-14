// This file has been completely decompiled.
package cine;

import ui.Text;

import achievements.EAchievement;
import cine.Credits.Section as Pkg_cine_Credits_Section;
import cine.EndRunKind;
import libs.Delayer;
import libs.Process;
import libs.RandDeck;
import libs.data.GetText;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import libs.Cooldown;
import libs.Cooldown.CdInst;
import libs.Cooldown.__ClosureCtx_5987;
import libs.Cooldown.__ClosureCtx_5995;
class Section extends h2d.Flow {
    public static var BIG_SPACER_SIZE: Int = 10;
    public static var SMALL_SPACER_SIZE: Int = 3;
    public static var BIG_SPACER_TILE: h2d.Tile;
    public static var SMALL_SPACER_TILE: h2d.Tile;

    public var scrolling: Bool;
    public var lastWasBig: Bool;
    public var lastNameFlow: h2d.Flow;
    public var lastNameFlowAlt: h2d.Flow;
    public var texts: Array<Text>;
    public var nameFlows: Array<h2d.Flow>;
    public var splitFlows: Array<h2d.Flow>;
    public var onDisplayEnd: (Void -> Void);

    public function new(scroll: Bool = false, lastWasBig: Bool = false) {
        this.onDisplayEnd = null;
        this.splitFlows = ([] : Array<h2d.Flow>);
        this.nameFlows = ([] : Array<h2d.Flow>);
        this.texts = ([] : Array<Text>);
        super(null);
        this.scrolling = scroll;
        super.set_isVertical(true);
        super.set_verticalAlign(h2d.FlowAlign.Top);
        super.set_horizontalAlign(h2d.FlowAlign.Middle);
        this.lastWasBig = lastWasBig;
        if (Section.BIG_SPACER_TILE == null) {
            var t: h2d.Tile = h2d.Tile.fromColor(0, 1, 1, null, null);
            Section.BIG_SPACER_TILE = t.clone();
            Section.SMALL_SPACER_TILE = t.clone();
        }
    }

    public function addTitle(str: String): Void {
        this.removeRole();
        var t: Text = new Text(null, true, true, 1.0, null, null);
        this.texts.push(t);
        t.charset = "latin";
        t.set_text(str);
        if (this.children.length > 0) {
            new h2d.Bitmap(Section.BIG_SPACER_TILE, this);
        }
        super.addChild(t);
        this.lastWasBig = true;
        new h2d.Bitmap(Section.BIG_SPACER_TILE, this);
    }

    public function addRole(str: String, big: Bool): Void {
        var mainFlow: h2d.Flow;
        this.removeRole();
        var title: Text = new Text(null, true, false, 1.0, null, null);
        this.texts.push(title);
        title.set_text(str);
        if (big || this.lastWasBig) {
            new h2d.Bitmap(Section.BIG_SPACER_TILE, this);
        }
        if (big) {
            var leftFlow: h2d.Flow = new h2d.Flow(null);
            leftFlow.set_isVertical(true);
            leftFlow.set_horizontalAlign(h2d.FlowAlign.Right);
            leftFlow.set_verticalAlign(h2d.FlowAlign.Top);
            this.nameFlows.push(leftFlow);
            leftFlow.set_minWidth(leftFlow.set_maxWidth(512));
            var rightFlow: h2d.Flow = new h2d.Flow(null);
            rightFlow.set_isVertical(true);
            rightFlow.set_horizontalAlign(h2d.FlowAlign.Left);
            rightFlow.set_verticalAlign(h2d.FlowAlign.Top);
            this.nameFlows.push(rightFlow);
            rightFlow.set_minWidth(rightFlow.set_maxWidth(512));
            mainFlow = new h2d.Flow(null);
            mainFlow.set_isVertical(false);
            mainFlow.set_verticalAlign(h2d.FlowAlign.Top);
            mainFlow.set_horizontalAlign(h2d.FlowAlign.Middle);
            this.splitFlows.push(mainFlow);
            mainFlow.addChild(leftFlow);
            mainFlow.addChild(rightFlow);
            super.addChild(title);
            new h2d.Bitmap(Section.SMALL_SPACER_TILE, this);
            super.addChild(mainFlow);
            this.lastNameFlow = leftFlow;
            this.lastNameFlowAlt = rightFlow;
        } else {
            var titleFlow: h2d.Flow = new h2d.Flow(null);
            titleFlow.set_isVertical(true);
            titleFlow.set_horizontalAlign(h2d.FlowAlign.Right);
            titleFlow.set_verticalAlign(h2d.FlowAlign.Top);
            this.nameFlows.push(titleFlow);
            titleFlow.set_minWidth(titleFlow.set_maxWidth(512));
            var nameFlow: h2d.Flow = new h2d.Flow(null);
            nameFlow.set_isVertical(true);
            nameFlow.set_horizontalAlign(h2d.FlowAlign.Left);
            nameFlow.set_verticalAlign(h2d.FlowAlign.Top);
            this.nameFlows.push(nameFlow);
            nameFlow.set_minWidth(nameFlow.set_maxWidth(512));
            mainFlow = new h2d.Flow(null);
            mainFlow.set_isVertical(false);
            mainFlow.set_verticalAlign(h2d.FlowAlign.Top);
            mainFlow.set_horizontalAlign(h2d.FlowAlign.Middle);
            this.splitFlows.push(mainFlow);
            titleFlow.addChild(title);
            mainFlow.addChild(titleFlow);
            mainFlow.addChild(nameFlow);
            super.addChild(mainFlow);
            this.lastNameFlow = nameFlow;
        }
        this.lastWasBig = big;
    }

    public function removeRole(): Void {
        this.lastNameFlow = null;
        this.lastNameFlowAlt = null;
    }

    public function addName(str: String, validateStr: String): Void {
        var var14: String;
        var t: Text = new Text(null, true, false, 1.0, null, null);
        this.texts.push(t);
        if (str == null) {
            var14 = validateStr;
        } else {
            var14 = str;
        }
        t.set_text(var14);
        var tColor: h3d.Vector = t.color;
        tColor.x = 0.7333333333333333;
        tColor.y = 0.7333333333333333;
        tColor.z = 0.7333333333333333;
        tColor.w = 1.0;
        if (this.lastNameFlow == null) {
            var flow: h2d.Flow = new h2d.Flow(null);
            flow.set_isVertical(true);
            flow.set_horizontalAlign(h2d.FlowAlign.Middle);
            flow.set_verticalAlign(h2d.FlowAlign.Top);
            this.nameFlows.push(flow);
            this.lastNameFlow = flow;
            super.addChild(this.lastNameFlow);
        }
        this.lastNameFlow.addChild(t);
        if (this.lastNameFlowAlt != null) {
            var tmp: h2d.Flow = this.lastNameFlow;
            this.lastNameFlow = this.lastNameFlowAlt;
            this.lastNameFlowAlt = tmp;
        }
    }

    public function addHSpace(): Void {
        this.addName("   ", null);
    }

    public function onResize(): Void {
        var var11: Main;
        var pixelScale2: Float;
        var var37: Main;
        var pixelScale3: Float;
        for (t in this.texts) {
            t.onResize();
        }
        var f: h2d.Flow = null;
        for (f_it in this.nameFlows) {
            f = f_it;
            var11 = Main.ME;
            pixelScale2 = var11.pixelScale;
            f.set_verticalSpacing(Std.int(var11.pixelScale));
        }
        for (f in this.splitFlows) {
            var37 = Main.ME;
            pixelScale3 = var37.pixelScale;
            f.set_horizontalSpacing(Std.int(8.0 * var37.pixelScale));
        }
        Section.BIG_SPACER_TILE.scaleToSize(Std.int(Section.BIG_SPACER_SIZE * Main.ME.pixelScale), Std.int(Section.BIG_SPACER_SIZE * Main.ME.pixelScale));
        Section.SMALL_SPACER_TILE.scaleToSize(Std.int(Section.SMALL_SPACER_SIZE * Main.ME.pixelScale), Std.int(Section.SMALL_SPACER_SIZE * Main.ME.pixelScale));
        super.reflow();
    }
}

class Credits extends GameCinematic {
    public static var ROLES: Array<String> = ["Producer", "Executive producer", "Co-producer", "Director", "Line producer", "Second unit director", "Music director", "Line producer", "Production assistant", "Production manager", "Assistant production manager", "Unit manager", "Senior Trainee", "Production coordinator", "First assistant director", "Second assistant director", "Production accountant", "Location manager", "Assistant location manager", "Location scout", "Unit publicist", "Legal counsel", "Script supervisor", "Casting director", "Director of photography", "Camera operator", "First assistant camera", "Second assistant camera", "Digital imaging technician", "Special effects", "Marketing", "Gaffer", "Best employee of the month", "Lighting technician"];
    public static var FIRST_NAMES: Array<String> = ["John", "Mickael", "Jonathan", "Kenny", "Steve", "Donovan", "Thomas", "Russell", "Oliver", "Sebastian", "David", "Douglas", "Brad", "Ken", "Ben", "Brenda", "Kelly", "Barbara", "Julia", "Laura", "Dorothy", "Karen", "Linda", "Meagan", "Deborah", "Marilyn"];
    public static var LAST_NAME_SUFFIXES: Array<Dynamic> = ["son", "land", "king", "hoff"];
    public static var _uniq: Int = 0;
    public static var DP_BACKGROUND: Int = Credits._uniq++;
    public static var DP_CONTENT: Int = Credits._uniq++;
    public static var FADE_TIME: Float = 1.3;
    public static var KEEP_TIME: Float = 3.5;

    public var LAST_NAMES: Array<String>;
    public var bg: h2d.Graphics;
    public var fg: h2d.Graphics;
    public var cont: h2d.Object<Dynamic>;
    public var fadeSections: Array<Pkg_cine_Credits_Section>;
    public var activeSections: Array<Pkg_cine_Credits_Section>;
    public var lastFadeSection: Pkg_cine_Credits_Section;
    public var bullshitCredits: Bool;
    public var waitAndStop: Bool;
    public var roleDeck: RandDeck;
    public var kind: EndRunKind;

    public function new(kind: EndRunKind) {
        var v: Int;
        var i1001: String;
        var ii: tool.InventItem;
        var hero2: en.Hero;
        var var31: String = "";
        var delayer2: Delayer;
        var var173: (Void -> Void);
        var var174: Float;
        var i: tool.InventItem;
        var var180: String;
        var var181: String;
        var var182: haxe.PosInfos;
        var iKind3: tool.InventItemKind;
        var var37: Bool;
        var delayer3: Delayer;
        var var207: (Void -> Void);
        var var208: Float;
        var var286: (Void -> Void);
        var var327: CdInst;
        this.LAST_NAMES = ["Johnson", "Miller", "Ottinger", "Reeves", "Crow", "Fay", "Ray", "Hills", "Johan%", "Wester%", "Hassel%", "Steven%", "Burn%"];
        super();
        this.kind = kind;
        var t: Int = 0;
        if (pr.Game.ME.data.trapHitCount == 0) {
            if (!pr.Game.ME.user.itemMeta.hasRevealedItem("CurseofTheDeadGods") && !pr.Game.ME.hero.hasBlueprint("CurseofTheDeadGods")) {
                this.delayer.addS(null, () -> pr.Game.ME.log.blueprint("CurseofTheDeadGods", "Enigma", true, false), t);
                t += 2;
            }
            pr.Game.ME.user.itemMeta.unlockItem("CurseofTheDeadGods");
        }
        var customHeadItem: String = "BlackHole";
        if (!pr.Game.ME.data.gameFlags.exists("NotFlawlessRun") && tool.HeadCheckHelper.unlockHead(customHeadItem)) {
            this.delayer.addS(null, () -> pr.Game.ME.log.head(customHeadItem), t);
            t += 2;
        }
        var customHeadItem1: String = "StaphyHead";
        if ((pr.Game.ME.hero.inventory.hasItem("SpawnLilStaphy") || pr.Game.ME.hero.inventory.hasItem("LilStaphyStab")) && tool.HeadCheckHelper.unlockHead("StaphyHead")) {
            this.delayer.addS(null, (__anon_10336).bind(customHeadItem1), t);
            t += 2;
        }
        customHeadItem1 = "GlitchyHeadRed";
        var hero3: en.Hero = pr.Game.ME.hero;
        if ((hero3.affects[32].length > 0 || hero3.hasWeaponEquipped("EvilSword") || hero3.hasWeaponEquippedInBackpack("EvilSword")) && tool.HeadCheckHelper.unlockHead(customHeadItem1)) {
            this.delayer.addS(null, (__anon_10337).bind(customHeadItem1), t);
            t += 2;
        }
        for (l in pr.Game.ME.endGameLoots) {
            switch ((l : LootType)) {
                case MoneyGold(enumParam354):
                    v = enumParam354;
                case MoneyGem(enumParam355):
                    v = enumParam355;
                case GenericCell, GenericCellBonus, LeechDrop:
                case Blueprint(enumParam356):
                    i1001 = enumParam356;
                    ii = tool.InventItem.fromItem(enumParam356, null);
                    hero2 = pr.Game.ME.hero;
                    var31 = i1001;
                    if (!hero2.pickBlueprint(i1001)) {
                        continue;
                    }
                    var31 = "InstantBlueprint";
                    if (!ii.hasTag("InstantBlueprint")) {
                        var31 = "";
                        tool.log.LogUtils.logError("" + i1001 + " must have InstantBlueprint tag to be given at the end of the game!", cast { fileName: "src/cine/Credits.hx", lineNumber: 324, className: "cine.Credits", methodName: "new" });
                    } else {
                        delayer2 = this.delayer;
                        var31 = null;
                        var173 = (__anon_10338).bind(i1001);
                        var174 = t;
                        delayer2.addS(null, var173, var174);
                        t += 2;
                    }
                case InvItem(enumParam357):
                    i = enumParam357;
                    if (!enumParam357.hasTag("InstantBlueprint")) {
                        var31 = Std.string(enumParam357);
                        var180 = "" + var31;
                        var181 = var180 + " must have BlueprintOnPick tag to be given at the end of the game!";
                        var182 = cast {};
                        var182.fileName = "src/cine/Credits.hx";
                        var182.lineNumber = 335;
                        var182.className = "cine.Credits";
                        var31 = "new";
                        var182.methodName = "new";
                        tool.log.LogUtils.logError(var181, var182);
                    } else {
                        if (enumParam357.hasAffix("BlueprintOnPick")) {
                            iKind3 = i.kind;
                            switch (iKind3) {
                                case Weapon(enumParam360):
                                    var31 = enumParam360;
                                case Active(enumParam361):
                                    var31 = enumParam361;
                                case Talisman(enumParam362):
                                    var31 = enumParam362;
                                case BagItem(enumParam363):
                                    var31 = enumParam363;
                                case __D_Passive:
                                    var31 = null;
                                case Consumable(enumParam364):
                                    var31 = enumParam364;
                                case PreciousLoot(enumParam365):
                                    var31 = enumParam365;
                                case Meta(enumParam366):
                                    var31 = enumParam366;
                                case Perk(enumParam367):
                                    var31 = enumParam367;
                                case Skin(enumParam368):
                                    var31 = enumParam368;
                                case Head(enumParam369):
                                    var31 = enumParam369;
                                case Aspect(enumParam370):
                                    var31 = enumParam370;
                                case BossRushStatueUnlock(enumParam371):
                                    var31 = enumParam371;
                            }
                            var37 = pr.Game.ME.user.itemMeta.unlockItem(var31);
                        } else {
                            var37 = false;
                        }
                        if (!var37) {
                            continue;
                        }
                        delayer3 = this.delayer;
                        var207 = function() {
        var var6: String = "";
        var var8: String = "";
        var iKind: tool.InventItemKind = i.kind;
        switch (iKind) {
            case Weapon(enumParam41):
                var6 = enumParam41;
            case Active(enumParam42):
                var6 = enumParam42;
            case Talisman(enumParam43):
                var6 = enumParam43;
            case BagItem(enumParam44):
                var6 = enumParam44;
            case __D_Passive:
                var6 = null;
            case Consumable(enumParam45):
                var6 = enumParam45;
            case PreciousLoot(enumParam46):
                var6 = enumParam46;
            case Meta(enumParam47):
                var6 = enumParam47;
            case Perk(enumParam48):
                var6 = enumParam48;
            case Skin(enumParam49):
                var6 = enumParam49;
            case Head(enumParam50):
                var6 = enumParam50;
            case Aspect(enumParam51):
                var6 = enumParam51;
            case BossRushStatueUnlock(enumParam52):
                var6 = enumParam52;
        }
        var r: String = Cdb.getBlueprintRarity(var6);
        var iKind2: tool.InventItemKind = i.kind;
        switch (iKind2) {
            case Weapon(enumParam53):
                var8 = enumParam53;
            case Active(enumParam54):
                var8 = enumParam54;
            case Talisman(enumParam55):
                var8 = enumParam55;
            case BagItem(enumParam56):
                var8 = enumParam56;
            case __D_Passive:
                var8 = null;
            case Consumable(enumParam57):
                var8 = enumParam57;
            case PreciousLoot(enumParam58):
                var8 = enumParam58;
            case Meta(enumParam59):
                var8 = enumParam59;
            case Perk(enumParam60):
                var8 = enumParam60;
            case Skin(enumParam61):
                var8 = enumParam61;
            case Head(enumParam62):
                var8 = enumParam62;
            case Aspect(enumParam63):
                var8 = enumParam63;
            case BossRushStatueUnlock(enumParam64):
                var8 = enumParam64;
        }
        pr.Game.ME.log.blueprint(var8, r, true, false);
    };
                        var208 = t;
                        delayer3.addS(null, var207, var208);
                        t += 2;
                    }
                case Ammo(i1, sprId):
                case HealDrop(prct):
                case MoneyGoldCombo(enumParam358):
                    v = enumParam358;
                case MoneyGemCombo(enumParam359):
                    v = enumParam359;
                case Heart(big):
            }
        }
        pr.Game.ME.endGameLoots = ([] : Array<LootType>);
        this.delayer.addS(null, this.giveAchievements, t);
        var userUserStats: UserStats = pr.Game.ME.user.userStats;
        userUserStats.set_runsCompleted(userUserStats.runsCompleted + 1);
        var user2: User = pr.Game.ME.user;
        user2.consecutiveCompletedRuns++;
        pr.Game.ME.user.deathCells = pr.Game.ME.hero.cells;
        customHeadItem1 = "VortexAndSea";
        var userConsecutiveCompletedRuns: Int = pr.Game.ME.user.consecutiveCompletedRuns;
        var propsCount: Int = cast((cast Data.item.byId.get(customHeadItem1) : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; }).props.count, Int);
        if (userConsecutiveCompletedRuns >= propsCount && !pr.Game.ME.user.itemMeta.hasUnlockedItem(customHeadItem1)) {
            this.delayer.addS(null, () -> pr.Game.ME.log.head(customHeadItem1), t);
            t += 2;
            pr.Game.ME.user.itemMeta.unlockItem(customHeadItem1);
        }
        if (pr.Game.ME.serverStats != null) {
            pr.Game.ME.updateServerStatsHistory();
            pr.Game.ME.serverStats.endKind = Std.string(kind);
        }
        tool.ServerApi.sendStats(pr.Game.ME.user, pr.Game.ME.serverStats);
        super.disableBars();
        this.root = new h2d.Layers(null);
        pr.Game.ME.root.addChildAt(this.root, Const.ROOT_DP_MENU);
        this.bg = new h2d.Graphics(null);
        this.root.addChildAt(this.bg, Credits.DP_BACKGROUND);
        this.cont = new h2d.Object<Dynamic>(null);
        this.root.addChildAt(this.cont, Credits.DP_CONTENT);
        this.fg = new h2d.Graphics(null);
        this.fg.set_visible(false);
        Main.ME.root.addChildAt(this.fg, Const.ROOT_DP_MAX);
        this.createSections();
        var delayer4: Delayer = this.delayer;
        var nextFadeSection2: (Void -> Bool) = this.nextFadeSection;
        var286 = nextFadeSection2;
        delayer4.addS(null, var286, Credits.FADE_TIME);
        this.onSkip = this.stop;
        this.onResize();
        var isBaseAvrilVersion: Bool = kind == EndRunKind.DookuKilled && Main.ME.options.get_musicKind() != "Avril";
        var musicName: String = (isBaseAvrilVersion ? "Purple_Credits" : "credits");
        var music: hxd.snd.Channel = Audio.ME.playMusic(tool.MusicManager.get(musicName, null), null);
        music.loop = isBaseAvrilVersion;
        music.onEnd = () -> this.waitAndStop = true;
        this.roleDeck = new RandDeck(null);
        for (r in Credits.ROLES) {
            this.roleDeck.push(r);
        }
        this.roleDeck.shuffle();
        var cd2: Cooldown = pr.Game.ME.cd;
        var var313: Float = Math.ffloor(99999.0 * pr.Game.ME.cd.baseFps * 1000.0) / 1000.0;
        var var69: CdInst = cd2._getCdObject(583008256);
        if (var69 == null || var313 >= var69.frames || !false) {
            if (var313 <= 0.0) {
                if (var69 != null) {
                    cd2.cdList.remove(var69);
                    var69.frames = 0.0;
                    var69.cb = null;
                    cd2.fastCheck.remove(var69.k);
                }
            } else {
                cd2.fastCheck.set(583008256, true);
                if (var69 != null) {
                    var69.frames = var313;
                } else {
                    cd2.cdList.push(new CdInst(583008256, var313));
                }
            }
            if (null != null) {
                if (var313 <= 0.0) {
                    (null : () -> Dynamic)();
                } else {
                    var327 = cd2._getCdObject(583008256);
                    if (var327 == null) {
                        throw 'cannot bind onComplete(${583008256}): cooldown ${583008256} isn\'t running';
                    }
                    var327.cb = null;
                }
            }
        }
        this.onDisposeCb = () -> this.checkForSpeedrun(__anon_10345);
    }

    public function createSections(): Void {
        this.activeSections = ([] : Array<Pkg_cine_Credits_Section>);
        this.fadeSections = ([] : Array<Pkg_cine_Credits_Section>);
        this.createKatanaZeroEasterEgg(this.fadeSections);
        this.createMotionTwinSections(this.fadeSections);
        this.createMusic(this.fadeSections);
        this.createEE(this.fadeSections);
        this.createSpecialThanks(this.fadeSections);
        this.createLocalization(this.fadeSections);
        this.createKonami(this.fadeSections);
        this.createLegalMentions(this.fadeSections);
        if (this.kind == EndRunKind.DookuKilled) {
            this.createPurpleBullshit(this.fadeSections);
        }
    }

    public function createKatanaZeroEasterEgg(fadeSections: Array<Pkg_cine_Credits_Section>): Void {
        if (pr.Game.ME.hero != null && pr.Game.ME.hero.hasSkin(null, "KatanaZero")) {
            var s: Pkg_cine_Credits_Section = new Pkg_cine_Credits_Section();
            s.addName(null, GetText.inlineL113(Lang.t, "U32_KATANA_YES_SHOULD_WORK", null));
            fadeSections.push(s);
            return;
        }
    }

    public function createMotionTwinSections(fadeSections: Array<Pkg_cine_Credits_Section>): Void {
        this.createMT_Title(fadeSections);
        this.createMT_Artists(fadeSections);
        this.createMT_Progs(fadeSections);
    }

    public function createMT_Title(fadeSections: Array<Pkg_cine_Credits_Section>): Void {
        var s: Pkg_cine_Credits_Section = new Pkg_cine_Credits_Section();
        s.addName("A game by", null);
        s.addTitle("Motion Twin");
        fadeSections.push(s);
    }

    public function createMT_Artists(fadeSections: Array<Pkg_cine_Credits_Section>): Void {
        var s: Pkg_cine_Credits_Section = new Pkg_cine_Credits_Section();
        s.addTitle("Artists");
        s.addName("Gwenaël \"Gwenichou\" Massé", null);
        s.addName("Noémie \"Grouny\" Szmrzsik-Cohard", null);
        s.addName("Thomas \"Carduus\" Vasseur", null);
        fadeSections.push(s);
    }

    public function createMT_Progs(fadeSections: Array<Pkg_cine_Credits_Section>): Void {
        var s: Pkg_cine_Credits_Section = new Pkg_cine_Credits_Section();
        s.addTitle("Programmers");
        s.addName("Sébastien \"deepnight\" Bénard", null);
        s.addName("Mathieu \"Looping\" Capdegelle", null);
        s.addName("Pascal \"Skool\" Péridont", null);
        s.addName("Mathieu \"Tipyx\" Pistol", null);
        s.addName("Christophe \"Quittouff\" Rautou", null);
        fadeSections.push(s);
    }

    public function createMusic(fadeSections: Array<Pkg_cine_Credits_Section>): Void {
        var s: Pkg_cine_Credits_Section = new Pkg_cine_Credits_Section();
        s.addTitle("Music and Sound Effects");
        s.addName("Yoann \"Valmont\" Laulan", null);
        s.addName("Thomas \"RaisetheDead\" Chastagnol", null);
        fadeSections.push(s);
    }

    public function createPagedSections<T>(fadeSections: Array<Pkg_cine_Credits_Section>, allEntries: Array<T>, createSectionFunc: ((Array<Dynamic>, Array<Dynamic>) -> Void), targetEntriesPerPageNumber: Int): Void {
        var nbEntries: Int;
        var nbPages: Int = Math.ceil(allEntries.length * (1.0 / targetEntriesPerPageNumber));
        var nbEntriesPerPage: Int = Math.ceil(allEntries.length / nbPages);
        var i: Int = 0;
        while (i < nbPages) {
            i++;
            if (allEntries.length < nbEntriesPerPage) {
                nbEntries = allEntries.length;
            } else {
                nbEntries = nbEntriesPerPage;
            }
            if (nbEntries == 0) {
                break;
            }
            var entries: Array<String> = cast allEntries.splice(0, nbEntries);
            createSectionFunc(fadeSections, entries);
        }
    }

    public function createEESection(fadeSections: Array<Pkg_cine_Credits_Section>, names: Array<String>): Void {
        var s: Pkg_cine_Credits_Section = new Pkg_cine_Credits_Section();
        s.addName("And also by", null);
        s.addTitle("Evil Empire");
        for (name in names) {
            s.addName(name, null);
        }
        fadeSections.push(s);
    }

    public function createEE(fadeSections: Array<Pkg_cine_Credits_Section>): Void {
        var var10: ((Array<Dynamic>, Array<Dynamic>) -> Void);
        var allNames: Array<String> = ["Valentin \"Valeze\" Betrancourt --- Gameplay Programmer", "Joan \"Noja\" Blachère --- Creative Director", "Maxime \"Mante\" Bonin --- Artist", "Marcus \"Solecenso\" Bourguet --- Level Designer", "Sébastien \"Kelda\" Butor --- Gameplay Programmer", "Kévin \"MrTitoo\" Cadars --- Artist", "Marine \"CatLady\" Cario --- Associate Producer", "Alexandre \"RedFox\" Chamoy --- Producer", "Damien \"clerg0\" Clergeaud --- Gameplay Programmer", "Suzanne \"Niwuka\" Dang --- Artist", "Arthur \"Tapmol\" Décamp --- Game Designer", "Marc \"Teddy Beer\" Descourtis --- Engine Programmer", "Guillaume \"Bibu\" Dor --- Tools Programmer", "Yoann \"TurboPleutre\" D’Orlandi --- Artist", "Sophie \"Dabbing Unicorn\" Dosiere --- HR Manager", "Bérenger \"Monsieur Mit\" Dupré --- Brand Manager", "Dylan \"Zeug\" Eurlings --- Artist", "Steve \"Buzzard\" Filby --- CEO", "Adrien \"MadEwink\" Floriant --- Gameplay Programmer", "Sébastien \"Gatlink\" Gatty --- Gameplay Programmer", "Matt \"matt_ee\" Houghton --- Marketing", "Corentin \"Amae\" Jacolot --- QA", "Iliyas \"poppij\" Jorio --- Tools Programmer", "Jérémie \"Early Melon\" Klemke --- Gameplay Programmer", "Uriel \"Fog Ryû\" Lacroix --- Artist", "Benjamin \"indie_Ben\" Laulan --- COO", "Théophile \"LapinLambda\" Lecroart --- Artist", "Steve \"Annecy\" Lejeune --- Video Marketing Specialist", "Léandre \"Youkool\" Le Polles--Potin --- Gameplay Programmer", "Autumn \"Bugsy\" Mackey --- QA & Release Manager", "Dyn \"Midnight\" Mordache --- Artist", "Aurélien \"Nucreum\" Nicoleau --- Game Designer", "Madeline \"VoLo\" Panak --- Assistant QA", "Nolwenn \"BAFRATOR\" Petereau --- Artist", "Thomas \"Kiroukou\" Pfeiffer --- CTO", "Orso \"Orsopidou\" Philipponnat --- Gameplay Programmer", "Guillaume \"Oriik\" Quiniou --- Tools Programmer", "Aurore \"Goupil\" Solé --- Artist", "Maxime \"Maxime Taisant\" Taisant --- Gameplay Programmer", "Dylan \"DxW\" Walker --- Artist", "Xin \"XYZ\" Yang --- Junior Marketing Specialist"];
        var var8: Array<String> = allNames;
        var createEESection2: ((Array<Dynamic>, Array<Dynamic>) -> Void) = cast this.createEESection;
        if (createEESection2 == null) {
            var10 = null;
        } else {
            var10 = (var1, var2) -> createEESection2(cast var1, (cast (var2)));
        }
        this.createPagedSections(fadeSections, var8, var10, 18);
        this.addEECustomHead(fadeSections[fadeSections.length - 1]);
    }

    public function addEECustomHead(lastEESection: Pkg_cine_Credits_Section): Void {
        if (pr.Game.ME == null) {
            return;
        }
        var user: User = pr.Game.ME.user;
        if (user != null && !user.itemMeta.hasUnlockedItem("EvilEmpire")) {
            lastEESection.onDisplayEnd = (__anon_10347).bind(__ClosureCtx_5987.Ctx(user, "EvilEmpire"));
            return;
        }
    }

    public function createSpecialThanks(fadeSections: Array<Pkg_cine_Credits_Section>): Void {
        var s: Pkg_cine_Credits_Section = new Pkg_cine_Credits_Section();
        s.addTitle("Special Thanks");
        s.addName("Jérémy Vitry", null);
        s.addName("Alexis Rives", null);
        s.addName("Derek Lieu", null);
        s.addName("Bastien Sanchez", null);
        s.addName("David Fjalarsson", null);
        s.addName("Maëva Da Silva", null);
        fadeSections.push(s);
    }

    public function createLocalization(fadeSections: Array<Pkg_cine_Credits_Section>): Void {
        var s: Pkg_cine_Credits_Section = new Pkg_cine_Credits_Section();
        s.addTitle("Localization");
        s.addName("French and English versions by", null);
        s.addName("Evil Empire", null);
        s.addHSpace();
        s.addName("Italian, Deutch, Spanish, Brazilian, Russian and Turkish versions by", null);
        s.addName("Keywords Studios France", null);
        s.addHSpace();
        s.addName("Japanese version by", null);
        s.addName("Kakehashi Games", null);
        s.addHSpace();
        s.addName("Traditional Chinese and Korean versions by", null);
        s.addName("H2 Interactive", null);
        s.addHSpace();
        s.addName("Simplified Chinese version by", null);
        s.addName("Sound of Mystery", null);
        fadeSections.push(s);
    }

    public function createLegalMentionSection(fadeSections: Array<Pkg_cine_Credits_Section>, mentions: Array<{ var characterName: String; var companyName: String; var gameName: String; }>): Void {
        var s: Pkg_cine_Credits_Section = new Pkg_cine_Credits_Section();
        var lastLine: String = "and trade and service marks are the property of";
        for (mention in mentions) {
            s.addName('${mention.gameName} and the ${mention.characterName} character are the copyrighted property of', null);
            s.addName("and are used under license from " + mention.companyName + " and all related art,", null);
            if (StringTools.endsWith(mention.companyName, ".")) {
                s.addName('$lastLine ${mention.companyName}', null);
            } else {
                s.addName('$lastLine ${mention.companyName}.', null);
            }
            s.addHSpace();
        }
        fadeSections.push(s);
    }

    public function createLegalMentions(fadeSections: Array<Pkg_cine_Credits_Section>): Void {
        var var11: ((Array<Dynamic>, Array<Dynamic>) -> Void);
        var var3: hl.NativeArray<{ var characterName: String; var companyName: String; var gameName: String; }> = new hl.NativeArray<{ var characterName: String; var companyName: String; var gameName: String; }>(13);
        var3[0] = cast { gameName: "Hyper Light Drifter", characterName: "Drifter", companyName: "Heart Machine Inc." };
        var3[1] = cast { gameName: "Hollow Knight", characterName: "Knight", companyName: "Team Cherry Inc." };
        var3[2] = cast { gameName: "Blasphemous", characterName: "Penitent One", companyName: "The Game Kitchen Inc." };
        var3[3] = cast { gameName: "Guacamelee!", characterName: "Juan Aguacate", companyName: "Drinkbox Studios Inc." };
        var3[4] = cast { gameName: "Skul: The Hero Slayer", characterName: "Skul", companyName: "SouthPAW Games Inc." };
        var3[5] = cast { gameName: "Curse of the Dead Gods", characterName: "Explorator", companyName: "Focus Home Interactive Inc." };
        var3[6] = cast { gameName: "Soul Knight", characterName: "Knight", companyName: "ChillyRoom Inc." };
        var3[7] = cast { gameName: "Terraria", characterName: "Terraria", companyName: "Re-Logic" };
        var3[8] = cast { gameName: "Katana ZERO", characterName: "Subject Zero", companyName: "Askiisoft" };
        var3[9] = cast { gameName: "Shovel Knight", characterName: "Shovel Knight", companyName: "Yacht Club Games" };
        var3[10] = cast { gameName: "Hotline Miami", characterName: "Jacket", companyName: "Dennaton Games" };
        var3[11] = cast { gameName: "Risk of Rain", characterName: "Commando", companyName: "Hopoo Games" };
        var3[12] = cast { gameName: "Slay the Spire", characterName: "Ironclad", companyName: "Mega Crit Games" };
        var allMentions: Array<{ var characterName: String; var companyName: String; var gameName: String; }> = cast hl.types.ArrayObj.alloc(var3);
        var var9: Array<{ var characterName: String; var companyName: String; var gameName: String; }> = allMentions;
        var createLegalMentionSection2: ((Array<Dynamic>, Array<Dynamic>) -> Void) = cast this.createLegalMentionSection;
        if (createLegalMentionSection2 == null) {
            var11 = null;
        } else {
            var11 = (var1, var2) -> createLegalMentionSection2(cast var1, (cast (var2)));
        }
        this.createPagedSections(fadeSections, var9, var11, 5);
    }

    public function createPurpleBullshit(fadeSections: Array<Pkg_cine_Credits_Section>): Void {
        var s: Pkg_cine_Credits_Section = new Pkg_cine_Credits_Section();
        s.addTitle("Cast");
        fadeSections.push(s);
        s = new Pkg_cine_Credits_Section();
        s.addTitle("DRACULA");
        s.addName("CHRISTOPHER BEE", null);
        fadeSections.push(s);
        s = new Pkg_cine_Credits_Section();
        s.addTitle("DEATH");
        s.addName("BELO LUGOSI", null);
        fadeSections.push(s);
        s = new Pkg_cine_Credits_Section();
        s.addTitle("MEDUSA");
        s.addName("BARBER SHERRY", null);
        fadeSections.push(s);
        s = new Pkg_cine_Credits_Section();
        s.addTitle("VAMPIRE BAT");
        s.addName("MIX SCHRECKS", null);
        fadeSections.push(s);
        s = new Pkg_cine_Credits_Section();
        s.addTitle("FISH MAN");
        s.addName("GREEN STRANGER", null);
        s.addTitle("ARMOR");
        s.addName("CAFEBAR READ", null);
        fadeSections.push(s);
        s = new Pkg_cine_Credits_Section();
        s.addTitle("SKELETON");
        s.addName("ANDRE MORAL", null);
        s.addTitle("ZOMBIE");
        s.addName("JONE CANDIES", null);
        fadeSections.push(s);
    }

    public function createKonami(fadeSections: Array<Pkg_cine_Credits_Section>): Void {
        var konamiSection: Pkg_cine_Credits_Section = new Pkg_cine_Credits_Section();
        konamiSection.addTitle("Return to Castlevania");
        konamiSection.addName("©2023 Konami Digital Entertainment", null);
        konamiSection.addHSpace();
        konamiSection.addTitle("KONAMI Staff");
        konamiSection.addName("Konami Digital Entertainment Co., Ltd.", null);
        konamiSection.addHSpace();
        konamiSection.addName("Kyo Takashimizu", null);
        konamiSection.addName("Tsutomu Taniguchi", null);
        konamiSection.addName("Katsuya Shimazaki", null);
        konamiSection.addName("Nicolas Julliand", null);
        konamiSection.addName("Wataru Nakashima", null);
        konamiSection.addName("Yoshimasa Hagiwara", null);
        konamiSection.addName("Yukiko Hokao", null);
        konamiSection.addHSpace();
        konamiSection.addName("Konami Digital Entertainment B.V.", null);
        konamiSection.addHSpace();
        konamiSection.addName("Céline Combelles", null);
        fadeSections.push(konamiSection);
    }

    public function stop(): Void {
        var var9: (Void -> Float);
        var var11: ((Float) -> Void);
        this.fg.set_visible(true);
        var tw2: Tweenie = Main.ME.tw;
        var var8: (Void -> Dynamic) = () -> this.fg.alpha;
        if (var8 == null) {
            var9 = null;
        } else {
            var9 = () -> cast(var8(), Float);
        }
        var var10: ((Dynamic) -> Void) = (_setV) -> this.fg.alpha = cast(_setV, Float);
        var11 = var10;
        var _tween: Tween = Tweenie.inlineL357(tw2, var9, var11, cast 1, 0.0, Credits.FADE_TIME * 1000.0);
        _tween.end(this.fg.remove);
        Audio.ME.stopMusic(Credits.FADE_TIME);
        this.giveAchievements();
        this.destroyed = true;
    }

    public function giveAchievements(): Void {
        for (achievement in pr.Game.ME.endGameAchievements) {
            Achievements.setAchievement(achievement);
        }
        pr.Game.ME.endGameAchievements = ([] : Array<EAchievement>);
        pr.Game.ME.user.userStats.checkEndGameAchievements(pr.Game.ME.hero);
    }

    public function nextFadeSection(): Bool {
        var var12: (Void -> Float);
        var var14: ((Float) -> Void);
        if (this.lastFadeSection != null) {
            var lastFadeSection2: Pkg_cine_Credits_Section = this.lastFadeSection;
            if (lastFadeSection2 != null && lastFadeSection2.parent != null) {
                lastFadeSection2.parent.removeChild(lastFadeSection2);
            }
            this.activeSections.remove(this.lastFadeSection);
            if (this.lastFadeSection.onDisplayEnd != null) {
                this.lastFadeSection.onDisplayEnd();
            }
        }
        var s: Pkg_cine_Credits_Section = this.fadeSections.shift();
        if (s == null) {
            return false;
        }
        this.cont.addChild(s);
        this.activeSections.push(s);
        var tw2: Tweenie = this.tw;
        var var11: (Void -> Dynamic) = () -> s.alpha;
        if (var11 == null) {
            var12 = null;
        } else {
            var12 = () -> cast(var11(), Float);
        }
        var var13: ((Dynamic) -> Void) = (_setV) -> s.alpha = cast(_setV, Float);
        var14 = var13;
        var _tween: Tween = Tweenie.inlineL357(tw2, var12, var14, cast 0, 1.0, Credits.FADE_TIME * 1000.0);
        this.delayer.addS(null, (__anon_10352).bind(__ClosureCtx_5995.Ctx(s, this)), Credits.FADE_TIME + Credits.KEEP_TIME);
        this.lastFadeSection = s;
        this.onResize();
        return true;
    }

    public function startBullshitSections(): Void {
        var var14: Int;
        this.bullshitCredits = true;
        var s: Pkg_cine_Credits_Section = this.createRandomSection(true, false);
        if (Process.CUSTOM_STAGE_HEIGHT > 0) {
            var14 = Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var14 = hxd.Window.getInstance().get_height();
        }
        s.posChanged = true;
        s.y = var14;
        this.activeSections.push(s);
        this.cont.addChild(s);
        this.onResize();
    }

    public override function update(): Void {
        var s: Pkg_cine_Credits_Section;
        var var45: Int;
        var lastWasBig: Bool;
        super.update();
        if (this.waitAndStop && this.activeSections.length == 0) {
            this.stop();
            return;
        }
        if (this.bullshitCredits) {
            var step: Float = this.tmod;
            var gc: Array<Pkg_cine_Credits_Section> = ([] : Array<Pkg_cine_Credits_Section>);
            var lastY: Float = 0.0;
            var s: Pkg_cine_Credits_Section = null;
            for (s_it in this.activeSections) {
                s = s_it;
                s.posChanged = true;
                s.y -= step;
                lastY = s.y + s.get_outerHeight();
                if (lastY < 0.0) {
                    gc.push(s);
                }
            }
            var s: Pkg_cine_Credits_Section = null;
            for (s_it in gc) {
                s = s_it;
                this.activeSections.remove(s);
                if (s != null && s.parent != null) {
                    s.parent.removeChild(s);
                }
            }
            if (!this.waitAndStop) {
                while (true) {
                    if (Process.CUSTOM_STAGE_HEIGHT > 0) {
                        var45 = Process.CUSTOM_STAGE_HEIGHT;
                    } else {
                        var45 = hxd.Window.getInstance().get_height();
                    }
                    if (!(lastY < var45)) {
                        break;
                    }
                    lastWasBig = false;
                    if (this.activeSections.length > 0) {
                        lastWasBig = this.activeSections[this.activeSections.length - 1].lastWasBig;
                    }
                    s = this.createRandomSection(false, lastWasBig);
                    s.posChanged = true;
                    s.y = lastY;
                    lastY = s.y + s.get_outerHeight();
                    this.cont.addChild(s);
                    this.activeSections.push(s);
                    this.onResize();
                }
            }
        }
    }

    public override function onResize(): Void {
        var var41: Int;
        var var48: Int;
        var var59: Int;
        var var65: Float;
        var var71: Int;
        var var77: Float;
        if (this.bg != null) {
            this.bg.clear();
            this.bg.beginFill(0);
            var bg2: h2d.Graphics = this.bg;
            var var8: Int = Process.CUSTOM_STAGE_WIDTH;
            if (var8 > 0) {
                var8 = Process.CUSTOM_STAGE_WIDTH;
            } else {
                var8 = hxd.Window.getInstance().get_width();
            }
            var var12: Float = var8;
            var8 = Process.CUSTOM_STAGE_HEIGHT;
            if (var8 > 0) {
                var8 = Process.CUSTOM_STAGE_HEIGHT;
            } else {
                var8 = hxd.Window.getInstance().get_height();
            }
            bg2.drawRect(0.0, 0.0, var12, var8);
            this.bg.endFill();
        }
        if (this.fg != null) {
            this.fg.clear();
            this.fg.beginFill(0);
            var fg2: h2d.Graphics = this.fg;
            if (Process.CUSTOM_STAGE_WIDTH > 0) {
                var41 = Process.CUSTOM_STAGE_WIDTH;
            } else {
                var41 = hxd.Window.getInstance().get_width();
            }
            var var43: Float = var41;
            if (Process.CUSTOM_STAGE_HEIGHT > 0) {
                var48 = Process.CUSTOM_STAGE_HEIGHT;
            } else {
                var48 = hxd.Window.getInstance().get_height();
            }
            fg2.drawRect(0.0, 0.0, var43, var48);
            this.fg.endFill();
        }
        if (this.activeSections != null) {
            for (s in this.activeSections) {
                s.onResize();
                if (Process.CUSTOM_STAGE_WIDTH > 0) {
                    var59 = Process.CUSTOM_STAGE_WIDTH;
                } else {
                    var59 = hxd.Window.getInstance().get_width();
                }
                var65 = var59 - s.get_outerWidth() >> 1;
                s.posChanged = true;
                s.x = var65;
                if (!s.scrolling) {
                    if (Process.CUSTOM_STAGE_HEIGHT > 0) {
                        var71 = Process.CUSTOM_STAGE_HEIGHT;
                    } else {
                        var71 = hxd.Window.getInstance().get_height();
                    }
                    var77 = var71 - s.get_outerHeight() >> 1;
                    s.posChanged = true;
                    s.y = var77;
                }
            }
        }
    }

    public function createRandomName(): String {
        var first: String = Credits.FIRST_NAMES[Std.random(Credits.FIRST_NAMES.length)];
        var last: String = this.LAST_NAMES[Std.random(this.LAST_NAMES.length)];
        last = StringTools.replace(last, "%", Credits.LAST_NAME_SUFFIXES[Std.random(Credits.LAST_NAME_SUFFIXES.length)]);
        var full: String = first + " " + last;
        if (Std.random(100) < 10) {
            full = full + " Jr";
        }
        return full;
    }

    public function createRandomSection(first: Bool, lastWasBig: Bool): Pkg_cine_Credits_Section {
        var nnames: Int;
        var s: Pkg_cine_Credits_Section = new Pkg_cine_Credits_Section(true, lastWasBig);
        if (first) {
            s.addTitle("Cast");
        }
        var big: Bool = Std.random(100) < 25;
        if (big) {
            nnames = 4 + Std.random(6);
        } else {
            nnames = 1 + Std.random(2);
        }
        s.addRole(this.roleDeck.pop(), nnames > 3);
        var j: Int = 0;
        while (j < nnames) {
            j++;
            s.addName(this.createRandomName(), null);
        }
        big = Std.random(100) < 25;
        if (big) {
            nnames = 4 + Std.random(6);
        } else {
            nnames = 1 + Std.random(2);
        }
        s.addRole(this.roleDeck.pop(), nnames > 3);
        j = 0;
        while (j < nnames) {
            j++;
            s.addName(this.createRandomName(), null);
        }
        big = Std.random(100) < 25;
        if (big) {
            nnames = 4 + Std.random(6);
        } else {
            nnames = 1 + Std.random(2);
        }
        s.addRole(this.roleDeck.pop(), nnames > 3);
        j = 0;
        while (j < nnames) {
            j++;
            s.addName(this.createRandomName(), null);
        }
        big = Std.random(100) < 25;
        if (big) {
            nnames = 4 + Std.random(6);
        } else {
            nnames = 1 + Std.random(2);
        }
        s.addRole(this.roleDeck.pop(), nnames > 3);
        j = 0;
        while (j < nnames) {
            j++;
            s.addName(this.createRandomName(), null);
        }
        return s;
    }

    public static function __anon_10336(customHeadItem: String): Void {
        pr.Game.ME.log.head(customHeadItem);
    }

    public static function __anon_10337(customHeadItem: String): Void {
        pr.Game.ME.log.head(customHeadItem);
    }

    public static function __anon_10338(i: String): Void {
        var r: String = Cdb.getBlueprintRarity(i);
        pr.Game.ME.log.blueprint(i, r, true, false);
    }

    public static function __anon_10345(): Void {
        pr.Game.ME.user.endMainGame();
        Main.ME.writeSave();
        Main.ME.launchGame(LaunchMode.NewGame(pr.Game.ME.data.cgData != null, pr.Game.ME.data._twitchMode), true, 0.2);
    }

    public static function __anon_10347(user: __ClosureCtx_5987): Void {
        (switch (user) { case __ClosureCtx_5987.Ctx(__param, _): __param; }).itemMeta.unlockItem((switch (user) { case __ClosureCtx_5987.Ctx(_, __param): __param; }));
        pr.Game.ME.log.head((switch (user) { case __ClosureCtx_5987.Ctx(_, __param): __param; }));
    }

    public static function __anon_10352(s: __ClosureCtx_5995): Void {
        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw2: Tweenie = (switch (s) { case __ClosureCtx_5995.Ctx(_, __param): __param; }).tw;
        var var4: (Void -> Dynamic) = () -> (switch (s) { case __ClosureCtx_5995.Ctx(__param, _): __param; }).alpha;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = (this_) -> (switch (s) { case __ClosureCtx_5995.Ctx(__param, _): __param; }).alpha = cast(this_, Float);
        var7 = var6;
        var _tween: Tween = Tweenie.inlineL357(tw2, var5, var7, cast 1, 0.0, Credits.FADE_TIME * 1000.0);
        _tween.end(function() {
        if (!(switch (s) { case __ClosureCtx_5995.Ctx(_, __param): __param; }).nextFadeSection()) {
            var kind2: EndRunKind = (switch (s) { case __ClosureCtx_5995.Ctx(_, __param): __param; }).kind;
            if (kind2 != EndRunKind.DookuKilled) {
                (switch (s) { case __ClosureCtx_5995.Ctx(_, __param): __param; }).startBullshitSections();
            }
        }
        var kind3: EndRunKind = (switch (s) { case __ClosureCtx_5995.Ctx(_, __param): __param; }).kind;
        if (kind3 == EndRunKind.DookuKilled) {
            (switch (s) { case __ClosureCtx_5995.Ctx(_, __param): __param; }).waitAndStop = true;
        }
    });
    }
}
