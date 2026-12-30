// This file has been completely decompiled.
import achievements.EAchievement;
import libs.Process;
import steam.Api;

class User implements hxbit.Serializable {
    public static var __clid: Int = hxbit.Serializer.registerClass(User);

    public var flags: hxbit.EnumFlagsProxy.EnumFlagsData;
    public var userId: Int;
    public var deathMoney: Int;
    public var deathCells: Int;
    public var bossRuneActivated: Int;
    public var tutorial: tool.Tutorial;
    public var counters: haxe.ds.StringMap<Int>;
    public var story: tool.StoryManager;
    public var itemMeta: tool.ItemMetaManager;
    public var userStats: UserStats;
    public var activeMods: Array<haxe.Int64>;
    public var heroSkin: String;
    public var localAchievements: Array<EAchievement>;
    public var game: pr.Game;
    public var mainGame: pr.Game;
    public var mainGameData: tool.GameData;
    public var meta: Array<MetaProgress>;
    public var metaItems: Array<String>;
    public var npcs: haxe.ds.EnumValueMap<Dynamic,Int>;
    public var achievements: Array<Achievement_ID>;
    public var deathItem: String;
    public var heroHeadSkin: String;
    public var userSignals: tool.signals.UserSignals;
    public var consecutiveCompletedRuns: Int;
    public var __uid: Int;

    public function new() {
        var var24: Int = hxbit.Serializer.SEQ << 24;
        this.__uid = var24 | (++hxbit.Serializer.UID);
        this.userId = Std.random(99999);
        this.tutorial = new tool.Tutorial();
        this.deathMoney = 0;
        this.deathCells = 0;
        this.deathItem = null;
        this.story = new tool.StoryManager();
        this.itemMeta = new tool.ItemMetaManager(this);
        {
            var var33: String = cast "PrisonerDefault";
            if (var33 == null) {
                var33 = "PrisonerDefault";
            }
            try {
                var var10: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; } = (cast Data.item.byId.get(var33));
                if (var10 == null) {
                    var33 = "PrisonerDefault";
                }
            } catch (var10:Dynamic) {
                var33 = "PrisonerDefault";
            }
            var group2: Int = (cast Data.item.byId.get(var33) : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }).group;
            if (group2 != 13) {
                throw var33 + " is not a Skin ID !";
            }
            this.heroSkin = var33;
        }
        this.flags = new hxbit.EnumFlagsProxy.EnumFlagsData(0);
        this.userStats = new UserStats();
        this.consecutiveCompletedRuns = 0;
        this.localAchievements = ([] : Array<EAchievement>);
        this.bossRuneActivated = 0;
        {
            var var47: String = cast null;
            if (var47 == null) {
                var47 = "BaseFlame";
            }
            try {
                var var10: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; } = (cast Data.item.byId.get(var47));
                if (var10 == null) {
                    var47 = "BaseFlame";
                }
            } catch (var10:Dynamic) {
                var47 = "BaseFlame";
            }
            var group3: Int = (cast Data.item.byId.get(var47) : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }).group;
            if (group3 != 14) {
                throw var47 + " is not a Skin ID !";
            }
            this.heroHeadSkin = var47;
        }
        this.itemMeta.revealAllBaseItems();
        this.init();
    }

    public function getHeroSkinInfos(): { var colorMap: String; var consoleCmdId: String; var glowData: Array<DynElem>; var group: Int; var head: Bool; var incompatibleHeads: Array<{ var head: String; }>; var item: String; var model: String; var onlyDefaultHead: Bool; var scarfBlendMode: Int; var scarfs: Array<DynElem>; } {
        var varArr0_92 = (cast (cast (Data.skin.all)) : Array<{ var colorMap: String; var consoleCmdId: String; var glowData: Array<DynElem>; var group: Int; var head: Bool; var incompatibleHeads: Array<{ var head: String; }>; var item: String; var model: String; var onlyDefaultHead: Bool; var scarfBlendMode: Int; var scarfs: Array<DynElem>; }>);
        var varI0_92: Int = 0;
        while (true) {
            if (varI0_92 >= varArr0_92.length) break;
            var s = varArr0_92[varI0_92++];
            if (s.group == 1 && s.item == this.heroSkin) {
                return s;
            }
        }
        throw "There is no Playable Characters skin data for " + this.heroSkin;
    }

    public function getHeroHeadSkinInfos(): { var atlas: String; var glowData: Array<DynElem>; var item: String; var particleEffects: Array<{ var blendMode: Int; var fxFlags: Int; var movingCount: Int; var particleConf: String; var staticCount: Int; var tickRate: Float; }>; var properties: Array<{ var alwaysShow: Bool; var anims: Array<DynElem>; var baseSpr: String; @:optional var colorDark: Null<Int>; @:optional var colorLight: Null<Int>; var offsetX: Int; var offsetY: Int; var part: Int; var scale: Float; var showBack: Bool; }>; } {
        var varArr1_101 = (cast (cast (Data.customHead.all)) : Array<{ var atlas: String; var glowData: Array<DynElem>; var item: String; var particleEffects: Array<{ var blendMode: Int; var fxFlags: Int; var movingCount: Int; var particleConf: String; var staticCount: Int; var tickRate: Float; }>; var properties: Array<{ var alwaysShow: Bool; var anims: Array<DynElem>; var baseSpr: String; @:optional var colorDark: Null<Int>; @:optional var colorLight: Null<Int>; var offsetX: Int; var offsetY: Int; var part: Int; var scale: Float; var showBack: Bool; }>; }>);
        var varI1_101: Int = 0;
        while (true) {
            if (varI1_101 >= varArr1_101.length) break;
            var head = varArr1_101[varI1_101++];
            if (head.item == this.heroHeadSkin) {
                return head;
            }
        }
        throw "There is no head data for " + this.heroHeadSkin;
    }

    public function init(): Void {
        this.userSignals = new tool.signals.UserSignals();
        if (this.achievements != null && this.achievements.length > 0) {
            for (item in this.achievements) {
                this.localAchievements.push(Type.createEnum(EAchievement, Type.enumConstructor(item), null));
            }
        }
        var uniqueLocalAchievement: Array<EAchievement> = ([] : Array<EAchievement>);
        for (achievement in this.localAchievements) {
            if (uniqueLocalAchievement.indexOf(achievement, null) == -1) {
                uniqueLocalAchievement.push(achievement);
            }
        }
        var localAchievementsLength: Int = this.localAchievements.length;
        if (localAchievementsLength != uniqueLocalAchievement.length) {
            this.localAchievements = uniqueLocalAchievement.copy();
        }
        if (this.userStats != null && this.userStats.bossRushData == null) {
            this.userStats.bossRushData = new tool.bossRush.BossRushData();
        }
        if (this.userStats != null) {
            this.userStats.init();
        }
    }

    public function toString(): String {
        return 'User death=${this.deathMoney}g|${this.deathCells}c\n';
    }

    public function pickDeathMoney(): Int {
        var v: Int = this.deathMoney;
        this.deathMoney = 0;
        return v;
    }

    public function pickDeathCells(): Int {
        var v: Int = this.deathCells;
        this.deathCells = 0;
        return v;
    }

    public function pickDeathItem(): String {
        var v: String = this.deathItem;
        this.deathItem = null;
        return v;
    }

    public function getDailyRewards(): Array<String> {
        var out: Array<String> = ([] : Array<String>);
        var copy2: Array<{ var item: String; var step: Int; }> = (cast Data.dailyReward.all : Array<{ var item: String; var step: Int; }>).copy();
        var var12: ({ var item: String; var step: Int; }, { var item: String; var step: Int; }) -> Int = (a, b) -> a.step - b.step;
        copy2.sort(var12);
        for (dr in copy2) {
            if (this.itemMeta.hasUnlockedItem(dr.item) || this.userStats.dailyRunWon + 1 < dr.step) {
                continue;
            }
            out.push(dr.item);
        }
        return out;
    }

    public function getNextStepDailyReward(): Null<Int> {
        var copy2: Array<{ var item: String; var step: Int; }> = (cast Data.dailyReward.all : Array<{ var item: String; var step: Int; }>).copy();
        var var9: ((Dynamic, Dynamic) -> Int) = (var0: { var item: String; var step: Int; }, var1: { var item: String; var step: Int; }) -> var0.step - var1.step;
        copy2.sort(var9);
        for (dr in copy2) {
            if (this.itemMeta.hasRevealedItem(dr.item)) {
                continue;
            }
            return dr.step;
        }
        return null;
    }

    public function howManyDaysBeforeDailyRun(): Null<Int> {
        var step: Null<Int> = this.getNextStepDailyReward();
        if (step == null) {
            return null;
        }
        return cast(step, Int) - this.userStats.dailyRunWon;
    }

    public function canPlayCustomGame(): Bool {
        return this.itemMeta.hasPermanentItem("CustomKey");
    }

    public function br_enableOne(): Void {
        this.bossRuneActivated++;
        var bossRuneActivated2: Int = this.bossRuneActivated;
        if (bossRuneActivated2 >= ((cast Data.difficulty.all) : Array<Module.DifficultyInfo>).length) {
            this.bossRuneActivated = ((cast Data.difficulty.all) : Array<Module.DifficultyInfo>).length - 1;
        }
    }

    public function br_disableOne(): Void {
        this.bossRuneActivated--;
        if (this.bossRuneActivated < 0) {
            this.bossRuneActivated = 0;
        }
    }

    public function br_setActivated(v: Int): Void {
        this.bossRuneActivated = v;
        if (this.bossRuneActivated < 0) {
            this.bossRuneActivated = 0;
        }
        var bossRuneActivated2: Int = this.bossRuneActivated;
        if (bossRuneActivated2 >= ((cast Data.difficulty.all) : Array<Module.DifficultyInfo>).length) {
            this.bossRuneActivated = ((cast Data.difficulty.all) : Array<Module.DifficultyInfo>).length - 1;
        }
    }

    public function br_hasAny(): Bool {
        for (i in this.itemMeta.permanentItems) {
            if (Cdb.itemHasTag(Data.item.byId.get(i), Cdb.BOSS_RUNE)) {
                return true;
            }
        }
        return false;
    }

    public function br_hasAnyActivated(): Bool {
        return this.br_numActivated() > 0;
    }

    public function br_numGot(): Int {
        var out: Int = 0;
        for (i in this.itemMeta.permanentItems) {
            if (Cdb.itemHasTag(Data.item.byId.get(i), Cdb.BOSS_RUNE)) {
                out++;
            }
        }
        return out;
    }

    public function br_numActivated(): Int {
        if (this.game != null && this.game.data.cgData != null && this.game.data.cgData.numBossCells >= 0) {
            return this.game.data.cgData.numBossCells;
        }
        if (this.game != null && this.game.isScoring()) {
            return 0;
        }
        return this.bossRuneActivated;
    }

    public function br_getDifficulty(): Int {
        return ((cast Data.difficulty.all) : Array<Module.DifficultyInfo>)[this.br_numActivated()].difficultyLevel;
    }

    public function br_getDifficultyData(): { var aggressiveMobs: Bool; var approxUpMobTierRatio: Float; var bossExtraLife: Float; var carriedInfection: Bool; var cellDropMultiplier: Int; var difficultyLevel: Int; var eliteExtraLife: Float; var exitsLocked: Bool; var extraElitesPerLevel: Int; var extraLootLevel: Int; var extraMobDensity: Float; @:optional var forgeCaps: Dynamic; var fountainLockLevel: Int; var goldRatio: Float; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; @:optional var levelSettings: Array<{ @:optional var extraAtkTiers: Null<Int>; @:optional var extraLifeTier: Null<Int>; var level: String; var mobAtkTier: Int; @:optional var mobLifeTier: Null<Int>; }>; var levelsWithCursedMobsCap: Int; var maxUpLevelForStartItems: Int; @:optional var minAmuletLevel: Null<Int>; @:optional var name: String; } {
        return (cast (Data.difficulty.all))[this.br_numActivated()];
    }

    public function br_getGoldRatio(): Float {
        return ((cast Data.difficulty.all) : Array<Module.DifficultyInfo>)[this.br_numActivated()].goldRatio;
    }

    public function br_getBossExtraLife(): Float {
        return ((cast Data.difficulty.all) : Array<Module.DifficultyInfo>)[this.br_numActivated()].bossExtraLife;
    }

    public function br_getEliteExtraLife(): Float {
        return ((cast Data.difficulty.all) : Array<Module.DifficultyInfo>)[this.br_numActivated()].eliteExtraLife;
    }

    public function br_getMaxUpLevelForStartItems(): Int {
        return ((cast Data.difficulty.all) : Array<Module.DifficultyInfo>)[this.br_numActivated()].maxUpLevelForStartItems;
    }

    public function br_getExtraElites(): Int {
        return ((cast Data.difficulty.all) : Array<Module.DifficultyInfo>)[this.br_numActivated()].extraElitesPerLevel;
    }

    public function br_exitsLocked(): Bool {
        return ((cast Data.difficulty.all) : Array<Module.DifficultyInfo>)[this.br_numActivated()].exitsLocked && (cast 0) != 0.0;
    }

    public function br_getForgeCappedRatio(upLevel: Int): Float {
        var a: Array<Float> = ((cast Data.difficulty.all) : Array<Module.DifficultyInfo>)[this.br_numActivated()].forgeCaps;
        if (upLevel - 1 >= a.length) {
            return 0.0;
        }
        return a[upLevel - 1];
    }

    public function br_hasInfection(): Bool {
        if (this.game != null && this.game.hero != null && Std.is(this.game.hero, en.hero.Richter)) {
            return false;
        }
        var shouldHaveInfection: Bool = ((cast Data.difficulty.all) : Array<Module.DifficultyInfo>)[this.br_numActivated()].carriedInfection;
        if (this.game != null && this.game.data.cgData != null) {
            if (!shouldHaveInfection) {
                return this.game.data.cgData.hasInfectionForEasyDifficulties;
            }
            return this.game.data.cgData.hasInfection;
        }
        return shouldHaveInfection;
    }

    public function br_getExtraMobDensity(): Float {
        return ((cast Data.difficulty.all) : Array<Module.DifficultyInfo>)[this.br_numActivated()].extraMobDensity;
    }

    public function br_getExtraLootLevel(): Int {
        return ((cast Data.difficulty.all) : Array<Module.DifficultyInfo>)[this.br_numActivated()].extraLootLevel;
    }

    public function br_getCellMultiplier(): Int {
        return ((cast Data.difficulty.all) : Array<Module.DifficultyInfo>)[this.br_numActivated()].cellDropMultiplier;
    }

    public function br_getMaxLevelsWithCursedMobs(): Int {
        return ((cast Data.difficulty.all) : Array<Module.DifficultyInfo>)[this.br_numActivated()].levelsWithCursedMobsCap;
    }

    public function br_hasAggressiveMobs(): Bool {
        return ((cast Data.difficulty.all) : Array<Module.DifficultyInfo>)[this.br_numActivated()].aggressiveMobs;
    }

    public function br_healFountainLockLevel(): Int {
        if (this.game != null && this.game.data.cgData != null && this.game.data.cgData.unlockFountain) {
            return 0;
        }
        return ((cast Data.difficulty.all) : Array<Module.DifficultyInfo>)[this.br_numActivated()].fountainLockLevel;
    }

    public function br_hasDifficultyBonus(): Bool {
        return this.br_numActivated() >= 3;
    }

    public function br_minAmuletLevel(): Null<Int> {
        return ((cast Data.difficulty.all) : Array<Module.DifficultyInfo>)[this.br_numActivated()].minAmuletLevel;
    }

    public function getPokebombBlueprintFor(k: String, invBlueprints: Array<String>): String {
        var user = this;
        var inInvMap: haxe.Constraints.IMap<Dynamic, Dynamic> = new haxe.ds.StringMap<Dynamic>();
        for (k2 in invBlueprints) {
            inInvMap.set(k2, true);
        }
        var inf: { var active: Bool; @:optional var blueprints: Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>; var canBeElite: Bool; @:optional var colorSwaps: Array<DynElem>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<DynElem>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<{ var tag: String; }>; @:optional var name: String; @:optional var newSkill: Array<{ var area: Array<{ var direction: String; var offsetCase: { var x: Float; var y: Float; }; var shape: String; var size: { var x: Float; var y: Float; }; var triggerParams: { var customId: String; var delay: Float; @:optional var noAttack: Null<Bool>; @:optional var noAutoHit: Null<Bool>; @:optional var noDamage: Null<Bool>; @:optional var noTrigger: Null<Bool>; }; }>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<{ var effects: { var bump: { var x: Float; var y: Float; }; var cautiousBump: { var x: Float; var y: Float; }; @:optional var stun: Null<Float>; }; var target: String; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var fx: Array<{ var allocMode: String; var color: { @:optional var alpha: Null<Float>; @:optional var innerColor: Null<Int>; @:optional var outerColor: Null<Int>; }; var id: String; var playParams: { @:optional var loopDur: Null<Float>; @:optional var loopWhileTrigger: Null<Bool>; @:optional var speed: Null<Float>; }; var transform: { var offset: { var x: Float; var y: Float; }; var scale: { var x: Float; var y: Float; }; }; var trigger: String; var triggerParams: { var customId: String; var minMaxRatio: { var x: Float; var y: Float; }; var startFrame: Int; }; }>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<{ var collision: { @:optional var ignoreWalls: Null<Bool>; var pierce: Int; }; var movement: { @:optional var ang: Null<Float>; var rangeCase: Float; var spawnOffsetPixel: { var x: Float; var y: Float; }; var speed: Float; }; var spawnRepeat: { var angOffset: Float; var count: Int; @:optional var tick: Null<Float>; }; var sprite: String; var tail: { @:optional var color: Null<Int>; @:optional var lineAlpha: Null<Float>; @:optional var lineThickness: Null<Float>; var type: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; var type: String; }>; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var sfx: Array<{ var file: String; var sfxParams: { var fadeInOutDur: { var x: Float; var y: Float; }; @:optional var holdWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; @:optional var pitch: Null<Float>; @:optional var spatialized: Null<Bool>; @:optional var volume: Null<Float>; }; var sfxProps: { var alt: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var triggerFlags: Int; }>; @:optional var particles: Array<DynElem>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<{ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; var execAnim: String; @:optional var execAnimSpd: Null<Float>; var fxId: String; var hitFrame: Int; var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; var power: Dynamic; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; var sfxCharge: String; var sfxHit: String; var sfxRelease: String; }>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; } = Data.mob.byId.get(k);
        var all: Array<{ var item: String; var minDifficulty: Int; var rarity: String; }> = ([] : Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>);
        for (b in inf.blueprints) {
            if (!user.itemMeta.hasUnlockedItem(b.item) && !user.itemMeta.hasRevealedItemOrInCollector(b.item) && !inInvMap.exists(b.item) && user.br_getDifficulty() >= b.minDifficulty && !tool.DLC.itemIsPressHidden(b.item)) {
                all.push(b);
            }
        }
        if (all.length == 0) {
            return null;
        }
        all.sort((a: { var item: String; var minDifficulty: Int; var rarity: String; }, b: { var item: String; var minDifficulty: Int; var rarity: String; }) -> -Reflect.compare((a : Data.Mob_blueprints).rarity.chance, (b : Data.Mob_blueprints).rarity.chance));
        return all[0].item;
    }

    public function listLootableMonstersOnDifficulty(diff: Int, invBlueprints: Array<String>): Array<String> {
        var out: Array<String> = ([] : Array<String>);
        var inInvMap: haxe.Constraints.IMap<Dynamic, Dynamic> = new haxe.ds.StringMap<Dynamic>();
        for (k in invBlueprints) {
            inInvMap.set(k, true);
        }
        var all = (cast (cast (Data.mob.all)) : Array<{ var active: Bool; @:optional var blueprints: Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>; var canBeElite: Bool; @:optional var colorSwaps: Array<DynElem>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<DynElem>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<{ var tag: String; }>; @:optional var name: String; @:optional var newSkill: Array<{ var area: Array<{ var direction: String; var offsetCase: { var x: Float; var y: Float; }; var shape: String; var size: { var x: Float; var y: Float; }; var triggerParams: { var customId: String; var delay: Float; @:optional var noAttack: Null<Bool>; @:optional var noAutoHit: Null<Bool>; @:optional var noDamage: Null<Bool>; @:optional var noTrigger: Null<Bool>; }; }>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<{ var effects: { var bump: { var x: Float; var y: Float; }; var cautiousBump: { var x: Float; var y: Float; }; @:optional var stun: Null<Float>; }; var target: String; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var fx: Array<{ var allocMode: String; var color: { @:optional var alpha: Null<Float>; @:optional var innerColor: Null<Int>; @:optional var outerColor: Null<Int>; }; var id: String; var playParams: { @:optional var loopDur: Null<Float>; @:optional var loopWhileTrigger: Null<Bool>; @:optional var speed: Null<Float>; }; var transform: { var offset: { var x: Float; var y: Float; }; var scale: { var x: Float; var y: Float; }; }; var trigger: String; var triggerParams: { var customId: String; var minMaxRatio: { var x: Float; var y: Float; }; var startFrame: Int; }; }>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<{ var collision: { @:optional var ignoreWalls: Null<Bool>; var pierce: Int; }; var movement: { @:optional var ang: Null<Float>; var rangeCase: Float; var spawnOffsetPixel: { var x: Float; var y: Float; }; var speed: Float; }; var spawnRepeat: { var angOffset: Float; var count: Int; @:optional var tick: Null<Float>; }; var sprite: String; var tail: { @:optional var color: Null<Int>; @:optional var lineAlpha: Null<Float>; @:optional var lineThickness: Null<Float>; var type: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; var type: String; }>; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var sfx: Array<{ var file: String; var sfxParams: { var fadeInOutDur: { var x: Float; var y: Float; }; @:optional var holdWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; @:optional var pitch: Null<Float>; @:optional var spatialized: Null<Bool>; var volume: Null<Float>; }; var sfxProps: { var alt: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var triggerFlags: Int; }>; @:optional var particles: Array<DynElem>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<{ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; var execAnim: String; @:optional var execAnimSpd: Null<Float>; var fxId: String; var hitFrame: Int; var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; var power: Dynamic; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; var sfxCharge: String; var sfxHit: String; var sfxRelease: String; }>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; }>);
        var i = 0;
        while (i < all.length) {
            var m = all[i++];
            var var46: Bool;
            if (m.blueprints.length > 0 && m.active && this.userStats.hasSeenMob(m.id)) {
                var mDlc: String;
                mDlc = m.dlc;
                if (mDlc != null) {
                    var enumFromCdbId: tool.DLCId;
                    enumFromCdbId = tool.DLC.getEnumFromCdbId(mDlc);
                    var46 = tool.DLC.installMaskCacheDirty;
                    if (var46) {
                        var var47: Int;
                        var47 = 0;
                        var var48: Int;
                        var48 = 1;
                        for (var28 in Type.allEnums(tool.DLCId)) {
                            if (Api.isDlcInstalled(tool.DLC.getSteamId(var28))) {
                                var47 = var47 | var48;
                            }
                            var48 = var48 << 1;
                        }
                        tool.DLC.installMask = var47;
                        var46 = false;
                        tool.DLC.installMaskCacheDirty = false;
                    }
                    switch (enumFromCdbId) {
                        case RiseOfTheGiant:
                            var46 = tool.DLC.installMask & 1 != 0;
                        case BadSeed:
                            var46 = tool.DLC.installMask & 2 != 0;
                        case FatalFalls:
                            var46 = tool.DLC.installMask & 4 != 0;
                        case TheQueenAndTheSea:
                            var46 = tool.DLC.installMask & 8 != 0;
                        case Purple:
                            var46 = tool.DLC.installMask & 16 != 0;
                    }
                } else {
                    var46 = true;
                }
            } else {
                var46 = false;
            }
            if (var46) {
                var bps = (cast m.blueprints : Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>);
                var j = 0;
                while (j < bps.length) {
                    var b = bps[j++];
                    if (!this.itemMeta.hasUnlockedItem(b.item) && !this.itemMeta.hasRevealedItemOrInCollector(b.item) && !inInvMap.exists(b.item) && b.minDifficulty <= this.br_numActivated() && !tool.DLC.itemIsPressHidden(b.item)) {
                        out.push(m.id);
                    }
                }
            }
        }
        return out;
    }

    public function countUnlockedSkin(): Int {
        var var1: Array<{ var colorMap: String; var consoleCmdId: String; var glowData: Array<DynElem>; var group: Int; var head: Bool; var incompatibleHeads: Array<{ var head: String; }>; var item: String; var model: String; var onlyDefaultHead: Bool; var scarfBlendMode: Int; var scarfs: Array<DynElem>; }> = ([] : Array<{ var colorMap: String; var consoleCmdId: String; var glowData: Array<DynElem>; var group: Int; var head: Bool; var incompatibleHeads: Array<{ var head: String; }>; var item: String; var model: String; var onlyDefaultHead: Bool; var scarfBlendMode: Int; var scarfs: Array<DynElem>; }>);
        for (var11 in (cast (cast (Data.skin.all)) : Array<{ var colorMap: String; var consoleCmdId: String; var glowData: Array<DynElem>; var group: Int; var head: Bool; var incompatibleHeads: Array<{ var head: String; }>; var item: String; var model: String; var onlyDefaultHead: Bool; var scarfBlendMode: Int; var scarfs: Array<DynElem>; }>)) {
            if (var11.group == 1 && !ItemTools.hasTag((cast ((cast var11 : Data.Skin).item)), "NotRealItem")) {
                var1.push(var11);
            }
        }
        var availableSkins: Array<{ var colorMap: String; var consoleCmdId: String; var glowData: Array<DynElem>; var group: Int; var head: Bool; var incompatibleHeads: Array<{ var head: String; }>; var item: String; var model: String; var onlyDefaultHead: Bool; var scarfBlendMode: Int; var scarfs: Array<DynElem>; }> = var1;
        var count: Int = 0;
        for (s in availableSkins) {
            if (this.itemMeta.hasUnlockedItem(s.item)) {
                count++;
            }
        }
        return count;
    }

    public function newGame(seed: Int, lvl: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }, isTwitch: Bool, isCustom: Bool, mode: LaunchMode): Void {
        var var61: String = 'New game with seed : $seed in level ${lvl.id}, twitch : ${Std.string(isTwitch)}, custom mode : ';
        var var13: Dynamic = isCustom;
        var var63: String = var61 + Std.string(var13);
        var var65: String = var63 + ", mode : ";
        var var67: String = var65 + Std.string(mode);
        var var14 = {fileName: "src/User.hx", lineNumber: 510, className: "User", methodName: "newGame"};
        tool.log.LogUtils.logInformation(var67, var14);
        if (this.activeMods == null) {
            this.activeMods = ([] : Array<haxe.Int64>);
        }
        while (this.activeMods.pop() != null) {
        }
        tool.mod.ModManager.instance.retrieveActivatedModsIDs(cast this.activeMods);
        switch (mode) {
            case NewScoringGame:
                var userStats2: UserStats = this.userStats;
                userStats2.scoringRuns++;
            default:
                var var24: Bool;
                switch (mode) {
                    case NewTrainingGame(_):
                        var24 = true;
                    default:
                        var24 = false;
                }
                var var82: Bool;
                if (!var24) {
                    var var79: Bool;
                    switch (mode) {
                        case NewBossRushGame(_, _, _, _):
                            var79 = true;
                        default:
                            var79 = false;
                    }
                    var82 = !var79;
                } else {
                    var82 = false;
                }
                if (var82) {
                    var userStats3: UserStats = this.userStats;
                    userStats3.set_runs(userStats3.runs + 1);
                }
        }
        if (this.heroSkin == "KingDefault" && !this.itemMeta.hasUnlockedItem("KingDefault")) {
            var var90: String = "PrisonerDefault";
            if (var90 == null) {
                var90 = "PrisonerDefault";
            }
            try {
                var ctlSkin:{ var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; } = Data.item.byId.get(var90);
                if (ctlSkin == null) {
                    var90 = "PrisonerDefault";
                }
            } catch (var13:Dynamic) {
                var90 = "PrisonerDefault";
            }
            var var8: Int = (cast Data.item.byId.get(var90) : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }).group;
            if (var8 != 13) {
                throw var90 + " is not a Skin ID !";
            }
            this.heroSkin = var90;
        }
        var gdata: tool.GameData = new tool.GameData(this, seed, lvl, isTwitch, isCustom);
        var var107: Bool;
        if (!mode.match(LaunchMode.NewScoringGame)) {
            var var104: Bool;
            switch (mode) {
                case NewTrainingGame(_):
                    var104 = true;
                default:
                    var104 = false;
            }
            var107 = !var104;
        } else {
            var107 = false;
        }
        var var118: Bool;
        if (var107) {
            var var115: Bool;
            switch (mode) {
                case NewBossRushGame(_, _, _, _):
                    var115 = true;
                default:
                    var115 = false;
            }
            var118 = !var115;
        } else {
            var118 = false;
        }
        if (var118) {
            if (this.mainGame != null && this.mainGame.serverStats != null) {
                this.mainGame.updateServerStatsHistory();
                this.mainGame.serverStats.endKind = "Abandon";
                tool.ServerApi.sendStats(this, this.mainGame.serverStats);
            }
            var d: Null<Int> = null;
            if (this.mainGame != null) {
                if (this.mainGame.data.money > 0) {
                    d = this.mainGame.data.money;
                }
            } else {
                if (this.mainGameData != null && this.mainGameData.money > 0) {
                    d = this.mainGameData.money;
                }
            }
            if (d != null) {
                if (gdata.isCustom && gdata.cgData.numSaveMoney >= 0) {
                    var var8: Int = this.itemMeta.getDeathMoneyRetrieval(gdata.cgData.numSaveMoney);
                    var var43: Int = cast(d, Int);
                    var var44: Int;
                    if (var8 < var43) {
                        var44 = var8;
                    } else {
                        var44 = var43;
                    }
                    this.deathMoney = var44;
                } else {
                    var deathMoneyRetrieval: Int = this.itemMeta.getDeathMoneyRetrieval();
                    var var145: Int = cast(d, Int);
                    var var146: Int;
                    if (deathMoneyRetrieval < var145) {
                        var146 = deathMoneyRetrieval;
                    } else {
                        var146 = var145;
                    }
                    this.deathMoney = var146;
                }
            }
        }
        this.story.onNewGame(seed);
        var game: pr.Game = new pr.Game(this, gdata);
        switch (mode) {
            case NewBossRushGame(_, length, difficulty, customRoute):
                game.bossRush.init(length, difficulty, cast customRoute);
            default:
        }
        if (this.userStats != null && this.userStats.speedrunData != null) {
            var var157: Bool;
            if (!mode.match(LaunchMode.NewScoringGame)) {
                switch (mode) {
                    case NewTrainingGame(_):
                        var157 = true;
                    default:
                        var157 = false;
                }
            } else {
                var157 = true;
            }
            var var166: Bool;
            if (!var157) {
                switch (mode) {
                    case NewBossRushGame(_, _, _, _):
                        var166 = true;
                    default:
                        var166 = false;
                }
            } else {
                var166 = true;
            }
            this.userStats.speedrunData.newGame(var166);
        }
        game.transitionToLevel();
    }

    public function endMainGame(): Void {
        if (this.mainGame == null) {
            this.mainGameData = null;
            return;
        }
        if (this.mainGame.data.money > 0) {
            if (this.mainGame.data.isCustom && this.mainGame.data.cgData != null && this.mainGame.data.cgData.numSaveMoney >= 0) {
                var retrieval: Int = this.itemMeta.getDeathMoneyRetrieval(this.mainGame.data.cgData.numSaveMoney);
                var m1: Int = this.mainGame.data.money;
                this.deathMoney = (retrieval < m1 ? retrieval : m1);
            } else {
                var retrieval2: Int = this.itemMeta.getDeathMoneyRetrieval();
                var m2: Int = this.mainGame.data.money;
                this.deathMoney = (retrieval2 < m2 ? retrieval2 : m2);
            }
        }
        if (this.userStats != null && this.userStats.speedrunData != null) {
            this.userStats.speedrunData.newGame();
        }
        this.mainGame = null;
        this.mainGameData = null;
    }

    public function prepareSave(): Bool {
        if (this.mainGame != null && this.mainGame == this.game && !this.mainGame.prepareSave()) {
            return false;
        }
        if (!this.tutorial.prepareSave()) {
            return false;
        }
        var hash: String = Cdb.getCdbHashAtRuntime();
        if (!this.userStats.invalidCdb && hash != "eab97bde2ab12e22be5c09c8ee7a91d7edd15eb01a800ce345973f62bac582ba") {
            this.userStats.invalidCdb = true;
        }
        return true;
    }

    public function onReload(): Void {
    this.init();
    if (this.meta != null) {
        for (e in this.meta) {
            if (Math.isNaN(e.metaLevel)) {
                e.metaLevel = 0;
            }
            if (e.done && e.metaLevel == 0) {
                e.metaLevel = 1;
            }
            if (e.metaLevel >= 1) {
                e.unlocked = true;
            }
            if (e.unlocked && e.metaLevel < 1) {
                e.metaLevel = 1;
            }
            if (!e.unlocked && e.n > 0 && e.investedCells == 0) {
                var eN: Int = e.n;
                var var56: Int;
                if (!e.unlocked) {
                    var56 = (cast Data.item.byId.get(e.itemId) : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }).cellCost;
                } else {
                    var56 = 999;
                }
                var var57: Int = var56 - 1;
                var var58: Int;
                if (var57 < eN) {
                    var58 = var57;
                } else {
                    var58 = eN;
                }
                e.investedCells = var58;
                e.n = 0;
            }
        }
    }
    if (this.heroSkin == null) {
        var var61: String = "PrisonerDefault";
        if (var61 == null) {
            var61 = "PrisonerDefault";
        }
        try {
            if ((cast Data.item.byId.get(var61) : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }) == null) {
                var61 = "PrisonerDefault";
            }
        } catch (var7: Dynamic) {
            var61 = "PrisonerDefault";
        }
        var group2: Int = (cast Data.item.byId.get(var61) : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }).group;
        if (group2 != 13) {
            throw var61 + " is not a Skin ID !";
        }
        this.heroSkin = var61;
    }
    if (this.story == null) {
        this.story = new tool.StoryManager();
        var k: { function hasNext(): Bool; function next(): String; } = this.counters.keys();
        while (k.hasNext()) {
            var k3: String = k.next();
            this.story.counters.set(k3, cast(this.counters.get(k3), Int));
        }
        var k1: { function hasNext(): Bool; function next(): NpcId; } = this.npcs.keys();
        while (k1.hasNext()) {
            var k2: NpcId = k1.next();
            this.story.npcProgresses.set(k2, cast(this.npcs.get(k2), Int));
        }
    }
    this.story.onReload();
    if (this.itemMeta == null) {
        this.itemMeta = new tool.ItemMetaManager(this);
        this.itemMeta.onReload();
        this.itemMeta.importOldUser(this);
    } else {
        if (this.itemMeta._user == null) {
            this.itemMeta._user = this;
        }
        this.itemMeta.onReload();
    }
    if (this.bossRuneActivated >= ((cast Data.difficulty.all) : Array<Module.DifficultyInfo>).length) {
        this.bossRuneActivated = ((cast Data.difficulty.all) : Array<Module.DifficultyInfo>).length - 1;
    }
    if (this.userStats == null) {
        this.userStats = new UserStats();
    }
    if (this.mainGameData != null) {
        this.mainGameData.onReload();
    }
    this.itemMeta.revealAllBaseItems();
    this.itemMeta.cleanDuplicatedItemProgress();
    this.tutorial.onReload();
}

    public function hasMainGame(): Bool {
        return this.mainGame != null || this.mainGameData != null;
    }

    public function activateMainGame(): Void {
        var game: pr.Game;
        if (this.game != null) {
            throw "game is not disposed";
        }
        if (this.mainGame != null) {
            this.game = this.mainGame;
            Process.ROOTS.push(this.game);
            this.game.onReload();
        } else {
            if (this.mainGameData != null) {
                var gd: tool.GameData;
                gd = this.mainGameData;
                gd.sUser = null;
                game = new pr.Game(this, gd);
                game.transitionToLevel();
            } else {
                throw "No data available";
            }
        }
    }

    public function global_incNpcProgress(npcId: NpcId): Void {
        this.story.incNpcProgress(npcId);
        if (this.game != this.mainGame && this.mainGameData != null && this.mainGameData.sUser != null) {
            this.mainGameData.sUser.story.incNpcProgress(npcId);
        }
    }

    public function getCLID(): Int {
        return User.__clid;
    }

    public function serialize(__ctx: hxbit.Serializer): Void {
        var flagsValue = this.flags.value;
        if (flagsValue >= 0 && flagsValue < 128) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            @:privateAccess {
                out2.b[out2.pos++] = flagsValue;
            }
        } else {
            var out3: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                (@:privateAccess out3.__expand(0));
            }
            @:privateAccess {
                out3.b[out3.pos++] = 128;
            }
            var out4: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out4.size) < (@:privateAccess out4.pos) + 4) {
                (@:privateAccess out4.__expand(0));
            }
            (@:privateAccess out4.b).setI32((@:privateAccess out4.pos), flagsValue);
            @:privateAccess out4.pos += 4;
        }
        var userId2 = this.userId;
        if (userId2 >= 0 && userId2 < 128) {
            var out5: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out5.pos) == (@:privateAccess out5.size)) {
                (@:privateAccess out5.__expand(0));
            }
            @:privateAccess {
                out5.b[out5.pos++] = userId2;
            }
        } else {
            var out6: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
                (@:privateAccess out6.__expand(0));
            }
            @:privateAccess {
                out6.b[out6.pos++] = 128;
            }
            var out7: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out7.size) < (@:privateAccess out7.pos) + 4) {
                (@:privateAccess out7.__expand(0));
            }
            (@:privateAccess out7.b).setI32((@:privateAccess out7.pos), userId2);
            @:privateAccess out7.pos += 4;
        }
        var deathMoney2 = this.deathMoney;
        if (deathMoney2 >= 0 && deathMoney2 < 128) {
            var out8: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out8.pos) == (@:privateAccess out8.size)) {
                (@:privateAccess out8.__expand(0));
            }
            @:privateAccess {
                out8.b[out8.pos++] = deathMoney2;
            }
        } else {
            var out9: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out9.pos) == (@:privateAccess out9.size)) {
                (@:privateAccess out9.__expand(0));
            }
            @:privateAccess {
                out9.b[out9.pos++] = 128;
            }
            var out10: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out10.size) < (@:privateAccess out10.pos) + 4) {
                (@:privateAccess out10.__expand(0));
            }
            (@:privateAccess out10.b).setI32((@:privateAccess out10.pos), deathMoney2);
            @:privateAccess out10.pos += 4;
        }
        var deathCells2 = this.deathCells;
        if (deathCells2 >= 0 && deathCells2 < 128) {
            var out11: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out11.pos) == (@:privateAccess out11.size)) {
                (@:privateAccess out11.__expand(0));
            }
            @:privateAccess {
                out11.b[out11.pos++] = deathCells2;
            }
        } else {
            var out12: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out12.pos) == (@:privateAccess out12.size)) {
                (@:privateAccess out12.__expand(0));
            }
            @:privateAccess {
                out12.b[out12.pos++] = 128;
            }
            var out13: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out13.size) < (@:privateAccess out13.pos) + 4) {
                (@:privateAccess out13.__expand(0));
            }
            (@:privateAccess out13.b).setI32((@:privateAccess out13.pos), deathCells2);
            @:privateAccess out13.pos += 4;
        }
        var bossRuneActivated2 = this.bossRuneActivated;
        if (bossRuneActivated2 >= 0 && bossRuneActivated2 < 128) {
            var out14: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out14.pos) == (@:privateAccess out14.size)) {
                (@:privateAccess out14.__expand(0));
            }
            @:privateAccess {
                out14.b[out14.pos++] = bossRuneActivated2;
            }
        } else {
            var out15: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out15.pos) == (@:privateAccess out15.size)) {
                (@:privateAccess out15.__expand(0));
            }
            @:privateAccess {
                out15.b[out15.pos++] = 128;
            }
            var out16: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out16.size) < (@:privateAccess out16.pos) + 4) {
                (@:privateAccess out16.__expand(0));
            }
            (@:privateAccess out16.b).setI32((@:privateAccess out16.pos), bossRuneActivated2);
            @:privateAccess out16.pos += 4;
        }
        __ctx.addKnownRef(this.tutorial);
        var counters2: haxe.ds.StringMap<Int> = this.counters;
        if (counters2 == null) {
            var out17: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out17.pos) == (@:privateAccess out17.size)) {
                (@:privateAccess out17.__expand(0));
            }
            @:privateAccess {
                out17.b[out17.pos++] = 0;
            }
        } else {
            var var13: Array<String> = ([] : Array<String>);
            var keys2: { function hasNext(): Bool; function next(): String; } = counters2.keys();
            while (keys2.hasNext()) {
                var nextKey: String = keys2.next();
                var13.push(nextKey);
            }
            var var198: Int = var13.length + 1;
            if (var198 >= 0 && var198 < 128) {
                var out18: haxe.io.BytesBuffer = __ctx.out;
                if ((@:privateAccess out18.pos) == (@:privateAccess out18.size)) {
                    (@:privateAccess out18.__expand(0));
                }
                @:privateAccess {
                    out18.b[out18.pos++] = var198;
                }
            } else {
                var out19: haxe.io.BytesBuffer = __ctx.out;
                if ((@:privateAccess out19.pos) == (@:privateAccess out19.size)) {
                    (@:privateAccess out19.__expand(0));
                }
                @:privateAccess {
                    out19.b[out19.pos++] = 128;
                }
                var out20: haxe.io.BytesBuffer = __ctx.out;
                if ((@:privateAccess out20.size) < (@:privateAccess out20.pos) + 4) {
                    (@:privateAccess out20.__expand(0));
                }
                (@:privateAccess out20.b).setI32((@:privateAccess out20.pos), var198);
                @:privateAccess out20.pos += 4;
            }
            for (var232 in var13) {
                if (var232 == null) {
                    var out21: haxe.io.BytesBuffer = __ctx.out;
                    if ((@:privateAccess out21.pos) == (@:privateAccess out21.size)) {
                        (@:privateAccess out21.__expand(0));
                    }
                    @:privateAccess {
                        out21.b[out21.pos++] = 0;
                    }
                } else {
                    var ofString2: haxe.io.Bytes = haxe.io.Bytes.ofString(var232, null);
                    var var245: Int = ofString2.length + 1;
                    if (var245 >= 0 && var245 < 128) {
                        var out22: haxe.io.BytesBuffer = __ctx.out;
                        if ((@:privateAccess out22.pos) == (@:privateAccess out22.size)) {
                            (@:privateAccess out22.__expand(0));
                        }
                        @:privateAccess {
                            out22.b[out22.pos++] = var245;
                        }
                    } else {
                        var out23: haxe.io.BytesBuffer = __ctx.out;
                        if ((@:privateAccess out23.pos) == (@:privateAccess out23.size)) {
                            (@:privateAccess out23.__expand(0));
                        }
                        @:privateAccess {
                            out23.b[out23.pos++] = 128;
                        }
                        var out24: haxe.io.BytesBuffer = __ctx.out;
                        if ((@:privateAccess out24.size) < (@:privateAccess out24.pos) + 4) {
                            (@:privateAccess out24.__expand(0));
                        }
                        (@:privateAccess out24.b).setI32((@:privateAccess out24.pos), var245);
                        @:privateAccess out24.pos += 4;
                    }
                    (@:privateAccess __ctx.out.__add((@:privateAccess ofString2.b), 0, ofString2.length));
                }
                var get2: Int = cast(counters2.get(var232), Int);
                if (get2 >= 0 && get2 < 128) {
                    var out25: haxe.io.BytesBuffer = __ctx.out;
                    if ((@:privateAccess out25.pos) == (@:privateAccess out25.size)) {
                        (@:privateAccess out25.__expand(0));
                    }
                    @:privateAccess {
                        out25.b[out25.pos++] = get2;
                    }
                } else {
                    var out26: haxe.io.BytesBuffer = __ctx.out;
                    if ((@:privateAccess out26.pos) == (@:privateAccess out26.size)) {
                        (@:privateAccess out26.__expand(0));
                    }
                    @:privateAccess {
                        out26.b[out26.pos++] = 128;
                    }
                    var out27: haxe.io.BytesBuffer = __ctx.out;
                    if ((@:privateAccess out27.size) < (@:privateAccess out27.pos) + 4) {
                        (@:privateAccess out27.__expand(0));
                    }
                    (@:privateAccess out27.b).setI32((@:privateAccess out27.pos), get2);
                    @:privateAccess out27.pos += 4;
                }
            }
        }
        __ctx.addKnownRef(this.story);
        __ctx.addKnownRef(this.itemMeta);
        __ctx.addKnownRef(this.userStats);
        var activeMods2: Array<haxe.Int64> = cast this.activeMods;
        if (activeMods2 == null) {
            var out28: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out28.pos) == (@:privateAccess out28.size)) {
                (@:privateAccess out28.__expand(0));
            }
            @:privateAccess {
                out28.b[out28.pos++] = 0;
            }
        } else {
            var var326: Int = activeMods2.length + 1;
            if (var326 >= 0 && var326 < 128) {
                var out29: haxe.io.BytesBuffer = __ctx.out;
                if ((@:privateAccess out29.pos) == (@:privateAccess out29.size)) {
                    (@:privateAccess out29.__expand(0));
                }
                @:privateAccess {
                    out29.b[out29.pos++] = var326;
                }
            } else {
                var out30: haxe.io.BytesBuffer = __ctx.out;
                if ((@:privateAccess out30.pos) == (@:privateAccess out30.size)) {
                    (@:privateAccess out30.__expand(0));
                }
                @:privateAccess {
                    out30.b[out30.pos++] = 128;
                }
                var out31: haxe.io.BytesBuffer = __ctx.out;
                if ((@:privateAccess out31.size) < (@:privateAccess out31.pos) + 4) {
                    (@:privateAccess out31.__expand(0));
                }
                (@:privateAccess out31.b).setI32((@:privateAccess out31.pos), var326);
                @:privateAccess out31.pos += 4;
            }
            for (var28 in activeMods2) {
                var out32: haxe.io.BytesBuffer = __ctx.out;
                if ((@:privateAccess out32.size) < (@:privateAccess out32.pos) + 8) {
                    (@:privateAccess out32.__expand(0));
                }
                (@:privateAccess out32.b).setI32((@:privateAccess out32.pos), var28.low);
                (@:privateAccess out32.b).setI32((@:privateAccess out32.pos) + 4, var28.high);
                @:privateAccess out32.pos += 8;
            }
        }
        var heroSkin2: String = this.heroSkin;
        if (heroSkin2 == null) {
            var out33: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out33.pos) == (@:privateAccess out33.size)) {
                (@:privateAccess out33.__expand(0));
            }
            @:privateAccess {
                out33.b[out33.pos++] = 0;
            }
        } else {
            var ofString3: haxe.io.Bytes = haxe.io.Bytes.ofString(heroSkin2, null);
            var var393: Int = ofString3.length + 1;
            if (var393 >= 0 && var393 < 128) {
                var out34: haxe.io.BytesBuffer = __ctx.out;
                if ((@:privateAccess out34.pos) == (@:privateAccess out34.size)) {
                    (@:privateAccess out34.__expand(0));
                }
                @:privateAccess {
                    out34.b[out34.pos++] = var393;
                }
            } else {
                var out35: haxe.io.BytesBuffer = __ctx.out;
                if ((@:privateAccess out35.pos) == (@:privateAccess out35.size)) {
                    (@:privateAccess out35.__expand(0));
                }
                @:privateAccess {
                    out35.b[out35.pos++] = 128;
                }
                var out36: haxe.io.BytesBuffer = __ctx.out;
                if ((@:privateAccess out36.size) < (@:privateAccess out36.pos) + 4) {
                    (@:privateAccess out36.__expand(0));
                }
                (@:privateAccess out36.b).setI32((@:privateAccess out36.pos), var393);
                @:privateAccess out36.pos += 4;
            }
            (@:privateAccess __ctx.out.__add((@:privateAccess ofString3.b), 0, ofString3.length));
        }
        var localAchievements2: Array<EAchievement> = cast this.localAchievements;
        if (localAchievements2 == null) {
            var out37: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out37.pos) == (@:privateAccess out37.size)) {
                (@:privateAccess out37.__expand(0));
            }
            @:privateAccess {
                out37.b[out37.pos++] = 0;
            }
        } else {
            var var440: Int = localAchievements2.length + 1;
            if (var440 >= 0 && var440 < 128) {
                var out38: haxe.io.BytesBuffer = __ctx.out;
                if ((@:privateAccess out38.pos) == (@:privateAccess out38.size)) {
                    (@:privateAccess out38.__expand(0));
                }
                @:privateAccess {
                    out38.b[out38.pos++] = var440;
                }
            } else {
                var out39: haxe.io.BytesBuffer = __ctx.out;
                if ((@:privateAccess out39.pos) == (@:privateAccess out39.size)) {
                    (@:privateAccess out39.__expand(0));
                }
                @:privateAccess {
                    out39.b[out39.pos++] = 128;
                }
                var out40: haxe.io.BytesBuffer = __ctx.out;
                if ((@:privateAccess out40.size) < (@:privateAccess out40.pos) + 4) {
                    (@:privateAccess out40.__expand(0));
                }
                (@:privateAccess out40.b).setI32((@:privateAccess out40.pos), var440);
                @:privateAccess out40.pos += 4;
            }
            for (var29 in localAchievements2) {
                hxbit.enumSer.Macros.Achievements_EAchievement.doSerialize(__ctx, var29);
            }
        }
        var meta2: Array<MetaProgress> = cast this.meta;
        if (meta2 == null) {
            var out41: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out41.pos) == (@:privateAccess out41.size)) {
                (@:privateAccess out41.__expand(0));
            }
            @:privateAccess {
                out41.b[out41.pos++] = 0;
            }
        } else {
            var var488: Int = meta2.length + 1;
            if (var488 >= 0 && var488 < 128) {
                var out42: haxe.io.BytesBuffer = __ctx.out;
                if ((@:privateAccess out42.pos) == (@:privateAccess out42.size)) {
                    (@:privateAccess out42.__expand(0));
                }
                @:privateAccess {
                    out42.b[out42.pos++] = var488;
                }
            } else {
                var out43: haxe.io.BytesBuffer = __ctx.out;
                if ((@:privateAccess out43.pos) == (@:privateAccess out43.size)) {
                    (@:privateAccess out43.__expand(0));
                }
                @:privateAccess {
                    out43.b[out43.pos++] = 128;
                }
                var out44: haxe.io.BytesBuffer = __ctx.out;
                if ((@:privateAccess out44.size) < (@:privateAccess out44.pos) + 4) {
                    (@:privateAccess out44.__expand(0));
                }
                (@:privateAccess out44.b).setI32((@:privateAccess out44.pos), var488);
                @:privateAccess out44.pos += 4;
            }
            for (var30 in meta2) {
                __ctx.addKnownRef(var30);
            }
        }
        var metaItems2: Array<String> = cast this.metaItems;
        if (metaItems2 == null) {
            var out45: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out45.pos) == (@:privateAccess out45.size)) {
                (@:privateAccess out45.__expand(0));
            }
            @:privateAccess {
                out45.b[out45.pos++] = 0;
            }
        } else {
            var var537: Int = metaItems2.length + 1;
            if (var537 >= 0 && var537 < 128) {
                var out46: haxe.io.BytesBuffer = __ctx.out;
                if ((@:privateAccess out46.pos) == (@:privateAccess out46.size)) {
                    (@:privateAccess out46.__expand(0));
                }
                @:privateAccess {
                    out46.b[out46.pos++] = var537;
                }
            } else {
                var out47: haxe.io.BytesBuffer = __ctx.out;
                if ((@:privateAccess out47.pos) == (@:privateAccess out47.size)) {
                    (@:privateAccess out47.__expand(0));
                }
                @:privateAccess {
                    out47.b[out47.pos++] = 128;
                }
                var out48: haxe.io.BytesBuffer = __ctx.out;
                if ((@:privateAccess out48.size) < (@:privateAccess out48.pos) + 4) {
                    (@:privateAccess out48.__expand(0));
                }
                (@:privateAccess out48.b).setI32((@:privateAccess out48.pos), var537);
                @:privateAccess out48.pos += 4;
            }
            for (var571 in metaItems2) {
                if (var571 == null) {
                    var out49: haxe.io.BytesBuffer = __ctx.out;
                    if ((@:privateAccess out49.pos) == (@:privateAccess out49.size)) {
                        (@:privateAccess out49.__expand(0));
                    }
                    @:privateAccess {
                        out49.b[out49.pos++] = 0;
                    }
                } else {
                    var ofString4: haxe.io.Bytes = haxe.io.Bytes.ofString(var571, null);
                    var var587: Int = ofString4.length + 1;
                    if (var587 >= 0 && var587 < 128) {
                        var out50: haxe.io.BytesBuffer = __ctx.out;
                        if ((@:privateAccess out50.pos) == (@:privateAccess out50.size)) {
                            (@:privateAccess out50.__expand(0));
                        }
                        @:privateAccess {
                            out50.b[out50.pos++] = var587;
                        }
                    } else {
                        var out51: haxe.io.BytesBuffer = __ctx.out;
                        if ((@:privateAccess out51.pos) == (@:privateAccess out51.size)) {
                            (@:privateAccess out51.__expand(0));
                        }
                        @:privateAccess {
                            out51.b[out51.pos++] = 128;
                        }
                        var out52: haxe.io.BytesBuffer = __ctx.out;
                        if ((@:privateAccess out52.size) < (@:privateAccess out52.pos) + 4) {
                            (@:privateAccess out52.__expand(0));
                        }
                        (@:privateAccess out52.b).setI32((@:privateAccess out52.pos), var587);
                        @:privateAccess out52.pos += 4;
                    }
                    (@:privateAccess __ctx.out.__add((@:privateAccess ofString4.b), 0, ofString4.length));
                }
            }
        }
        var npcs2: haxe.ds.EnumValueMap<Dynamic,Int> = this.npcs;
        if (npcs2 == null) {
            var out53: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out53.pos) == (@:privateAccess out53.size)) {
                (@:privateAccess out53.__expand(0));
            }
            @:privateAccess {
                out53.b[out53.pos++] = 0;
            }
        } else {
            var var634: Array<NpcId> = ([] : Array<NpcId>);
            var keys3: { function hasNext(): Bool; function next(): NpcId; } = npcs2.keys();
            while (keys3.hasNext()) {
                var nextKey: NpcId = keys3.next();
                var634.push(nextKey);
            }
            var var640: Int = var634.length + 1;
            if (var640 >= 0 && var640 < 128) {
                var out54: haxe.io.BytesBuffer = __ctx.out;
                if ((@:privateAccess out54.pos) == (@:privateAccess out54.size)) {
                    (@:privateAccess out54.__expand(0));
                }
                @:privateAccess {
                    out54.b[out54.pos++] = var640;
                }
            } else {
                var out55: haxe.io.BytesBuffer = __ctx.out;
                if ((@:privateAccess out55.pos) == (@:privateAccess out55.size)) {
                    (@:privateAccess out55.__expand(0));
                }
                @:privateAccess {
                    out55.b[out55.pos++] = 128;
                }
                var out56: haxe.io.BytesBuffer = __ctx.out;
                if ((@:privateAccess out56.size) < (@:privateAccess out56.pos) + 4) {
                    (@:privateAccess out56.__expand(0));
                }
                (@:privateAccess out56.b).setI32((@:privateAccess out56.pos), var640);
                @:privateAccess out56.pos += 4;
            }
            for (var674 in var634) {
                hxbit.enumSer.Macros.NpcId.doSerialize(__ctx, var674);
                var get3: Int = cast(npcs2.get(var674), Int);
                if (get3 >= 0 && get3 < 128) {
                    var out57: haxe.io.BytesBuffer = __ctx.out;
                    if ((@:privateAccess out57.pos) == (@:privateAccess out57.size)) {
                        (@:privateAccess out57.__expand(0));
                    }
                    @:privateAccess {
                        out57.b[out57.pos++] = get3;
                    }
                } else {
                    var out58: haxe.io.BytesBuffer = __ctx.out;
                    if ((@:privateAccess out58.pos) == (@:privateAccess out58.size)) {
                        (@:privateAccess out58.__expand(0));
                    }
                    @:privateAccess {
                        out58.b[out58.pos++] = 128;
                    }
                    var out59: haxe.io.BytesBuffer = __ctx.out;
                    if ((@:privateAccess out59.size) < (@:privateAccess out59.pos) + 4) {
                        (@:privateAccess out59.__expand(0));
                    }
                    (@:privateAccess out59.b).setI32((@:privateAccess out59.pos), get3);
                    @:privateAccess out59.pos += 4;
                }
            }
        }
        var achievements2: Array<Achievement_ID> = cast this.achievements;
        if (achievements2 == null) {
            var out60: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out60.pos) == (@:privateAccess out60.size)) {
                (@:privateAccess out60.__expand(0));
            }
            @:privateAccess {
                out60.b[out60.pos++] = 0;
            }
        } else {
            var var722: Int = achievements2.length + 1;
            if (var722 >= 0 && var722 < 128) {
                var out61: haxe.io.BytesBuffer = __ctx.out;
                if ((@:privateAccess out61.pos) == (@:privateAccess out61.size)) {
                    (@:privateAccess out61.__expand(0));
                }
                @:privateAccess {
                    out61.b[out61.pos++] = var722;
                }
            } else {
                var out62: haxe.io.BytesBuffer = __ctx.out;
                if ((@:privateAccess out62.pos) == (@:privateAccess out62.size)) {
                    (@:privateAccess out62.__expand(0));
                }
                @:privateAccess {
                    out62.b[out62.pos++] = 128;
                }
                var out63: haxe.io.BytesBuffer = __ctx.out;
                if ((@:privateAccess out63.size) < (@:privateAccess out63.pos) + 4) {
                    (@:privateAccess out63.__expand(0));
                }
                (@:privateAccess out63.b).setI32((@:privateAccess out63.pos), var722);
                @:privateAccess out63.pos += 4;
            }
            for (var35 in achievements2) {
                hxbit.enumSer.Macros.Achievement_ID.doSerialize(__ctx, var35);
            }
        }
        var deathItem2: String = this.deathItem;
        if (deathItem2 == null) {
            var out64: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out64.pos) == (@:privateAccess out64.size)) {
                (@:privateAccess out64.__expand(0));
            }
            @:privateAccess {
                out64.b[out64.pos++] = 0;
            }
        } else {
            var ofString5: haxe.io.Bytes = haxe.io.Bytes.ofString(deathItem2, null);
            var var772: Int = ofString5.length + 1;
            if (var772 >= 0 && var772 < 128) {
                var out65: haxe.io.BytesBuffer = __ctx.out;
                if ((@:privateAccess out65.pos) == (@:privateAccess out65.size)) {
                    (@:privateAccess out65.__expand(0));
                }
                @:privateAccess {
                    out65.b[out65.pos++] = var772;
                }
            } else {
                var out66: haxe.io.BytesBuffer = __ctx.out;
                if ((@:privateAccess out66.pos) == (@:privateAccess out66.size)) {
                    (@:privateAccess out66.__expand(0));
                }
                @:privateAccess {
                    out66.b[out66.pos++] = 128;
                }
                var out67: haxe.io.BytesBuffer = __ctx.out;
                if ((@:privateAccess out67.size) < (@:privateAccess out67.pos) + 4) {
                    (@:privateAccess out67.__expand(0));
                }
                (@:privateAccess out67.b).setI32((@:privateAccess out67.pos), var772);
                @:privateAccess out67.pos += 4;
            }
            (@:privateAccess __ctx.out.__add((@:privateAccess ofString5.b), 0, ofString5.length));
        }
        var heroHeadSkin2: String = this.heroHeadSkin;
        if (heroHeadSkin2 == null) {
            var out68: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out68.pos) == (@:privateAccess out68.size)) {
                (@:privateAccess out68.__expand(0));
            }
            @:privateAccess {
                out68.b[out68.pos++] = 0;
            }
        } else {
            var ofString6: haxe.io.Bytes = haxe.io.Bytes.ofString(heroHeadSkin2, null);
            var var821: Int = ofString6.length + 1;
            if (var821 >= 0 && var821 < 128) {
                var out69: haxe.io.BytesBuffer = __ctx.out;
                if ((@:privateAccess out69.pos) == (@:privateAccess out69.size)) {
                    (@:privateAccess out69.__expand(0));
                }
                @:privateAccess {
                    out69.b[out69.pos++] = var821;
                }
            } else {
                var out70: haxe.io.BytesBuffer = __ctx.out;
                if ((@:privateAccess out70.pos) == (@:privateAccess out70.size)) {
                    (@:privateAccess out70.__expand(0));
                }
                @:privateAccess {
                    out70.b[out70.pos++] = 128;
                }
                var out71: haxe.io.BytesBuffer = __ctx.out;
                if ((@:privateAccess out71.size) < (@:privateAccess out71.pos) + 4) {
                    (@:privateAccess out71.__expand(0));
                }
                (@:privateAccess out71.b).setI32((@:privateAccess out71.pos), var821);
                @:privateAccess out71.pos += 4;
            }
            (@:privateAccess __ctx.out.__add((@:privateAccess ofString6.b), 0, ofString6.length));
        }
        var consecutiveCompletedRuns2: Int = this.consecutiveCompletedRuns;
        if (consecutiveCompletedRuns2 >= 0 && consecutiveCompletedRuns2 < 128) {
            var out72: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out72.pos) == (@:privateAccess out72.size)) {
                (@:privateAccess out72.__expand(0));
            }
            @:privateAccess {
                out72.b[out72.pos++] = consecutiveCompletedRuns2;
            }
        } else {
            var out73: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out73.pos) == (@:privateAccess out73.size)) {
                (@:privateAccess out73.__expand(0));
            }
            @:privateAccess {
                out73.b[out73.pos++] = 128;
            }
            var out74: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out74.size) < (@:privateAccess out74.pos) + 4) {
                (@:privateAccess out74.__expand(0));
            }
            (@:privateAccess out74.b).setI32((@:privateAccess out74.pos), consecutiveCompletedRuns2);
            @:privateAccess out74.pos += 4;
        }
    }

    public function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = new hxbit.Schema();
        schema.fieldsNames.push("flags");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFlags((hxbit.PropTypeDesc.PEnum("UserFlag") : Dynamic)));
        schema.fieldsNames.push("userId");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("deathMoney");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("deathCells");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("bossRuneActivated");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("tutorial");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("tool.Tutorial"));
        schema.fieldsNames.push("counters");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PMap((hxbit.PropTypeDesc.PString : Dynamic), (hxbit.PropTypeDesc.PInt : Dynamic)));
        schema.fieldsNames.push("story");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("tool.StoryManager"));
        schema.fieldsNames.push("itemMeta");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("tool.ItemMetaManager"));
        schema.fieldsNames.push("userStats");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("UserStats"));
        schema.fieldsNames.push("activeMods");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PInt64 : Dynamic)));
        schema.fieldsNames.push("heroSkin");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PString);
        schema.fieldsNames.push("localAchievements");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PEnum("achievements.EAchievement") : Dynamic)));
        schema.fieldsNames.push("meta");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PSerializable("MetaProgress") : Dynamic)));
        schema.fieldsNames.push("metaItems");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PString : Dynamic)));
        schema.fieldsNames.push("npcs");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PMap((hxbit.PropTypeDesc.PEnum("NpcId") : Dynamic), (hxbit.PropTypeDesc.PInt : Dynamic)));
        schema.fieldsNames.push("achievements");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PEnum("Achievement_ID") : Dynamic)));
        schema.fieldsNames.push("deathItem");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PString);
        schema.fieldsNames.push("heroHeadSkin");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PString);
        schema.fieldsNames.push("consecutiveCompletedRuns");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.isFinal = hxbit.Serializer.isClassFinal(User.__clid);
        return schema;
    }

    public function unserializeInit(): Void {
    }

    public function unserialize(__ctx: hxbit.Serializer): Void {
        inline function getInt(): Int {
            var v: Int = __ctx.input.get(__ctx.inPos++);
            if (v == 128) {
                v = __ctx.input.getInt32(__ctx.inPos);
                __ctx.inPos += 4;
            }
            return v;
        }
        {
            var v: Int = getInt();
            this.flags = new hxbit.EnumFlagsProxy.EnumFlagsData(v);
        }
        {
            var var68: Int = getInt();
            this.userId = var68;
        }
        {
            var var79: Int = getInt();
            this.deathMoney = var79;
        }
        {
            var var90: Int = getInt();
            this.deathCells = var90;
        }
        {
            var var101: Int = getInt();
            this.bossRuneActivated = var101;
        }
        {
            this.tutorial = (cast __ctx.getRef(tool.Tutorial, tool.Tutorial.__clid) : tool.Tutorial);
        }
        {
            var var20: haxe.ds.StringMap<Int>;
            var k01: String;
            var var113: Int = getInt();
            var var120: Int = var113;
            if (var113 == 0) {
                var20 = null;
            } else {
                var20 = new haxe.ds.StringMap<Int>();
                while (true) {
                    var120--;
                    if (var120 <= 0) {
                        break;
                    }
                    var var126: Int = getInt();
                    if (var126 == 0) {
                        k01 = null;
                    } else {
                        var126--;
                        k01 = __ctx.input.getString(__ctx.inPos, var126, null);
                        __ctx.inPos += var126;
                    }
                    var v01001: Int = getInt();
                    var20.set(k01, v01001);
                }
            }
            this.counters = var20;
        }
        {
            this.story = (cast __ctx.getRef(tool.StoryManager, tool.StoryManager.__clid) : tool.StoryManager);
        }
        {
            this.itemMeta = (cast __ctx.getRef(tool.ItemMetaManager, tool.ItemMetaManager.__clid) : tool.ItemMetaManager);
        }
        {
            var var13: Dynamic = __ctx.getRef(UserStats, UserStats.__clid);
            this.userStats = var13;
        }
        {
            var var39: Array<haxe.Int64>;
            var var156: Int = getInt();
            if (var156 == 0) {
                var39 = null;
            } else {
                var39 = ([] : Array<haxe.Int64>);
                var var169: Int = var156 - 1;
                for (var170 in 0...var169) {
                    var e0: Dynamic = __ctx.input.getInt64(__ctx.inPos);
                    __ctx.inPos += 8;
                    var39[var170] = e0;
                }
            }
            this.activeMods = var39;
        }
        {
            var v0: String;
            var var182: Int = getInt();
            if (var182 == 0) {
                v0 = null;
            } else {
                var182--;
                v0 = __ctx.input.getString(__ctx.inPos, var182, null);
                __ctx.inPos += var182;
            }
            {
                var var25: String = v0;
                if (v0 == null) {
                    var25 = "PrisonerDefault";
                }
                try {
                    var row: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; } = (cast Data.item.byId.get(var25));
                    if (row == null) {
                        var25 = "PrisonerDefault";
                    }
                } catch (var13:Dynamic) {
                    var25 = "PrisonerDefault";
                }
                var group2: Int = (cast Data.item.byId.get(var25) : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }).group;
                if (group2 != 13) {
                    throw var25 + " is not a Skin ID !";
                }
                this.heroSkin = var25;
            }
        }
        {
            var var221: Array<EAchievement>;
            var var211: Int = getInt();
            if (var211 == 0) {
                var221 = null;
            } else {
                var221 = ([] : Array<EAchievement>);
                var var227: Int = var211 - 1;
                for (var228 in 0...var227) {
                    var e01: EAchievement = hxbit.enumSer.Macros.Achievements_EAchievement.doUnserialize(__ctx);
                    var221[var228] = e01;
                }
            }
            this.localAchievements = var221;
        }
        {
            var var245: Array<MetaProgress>;
            var var235: Int = getInt();
            if (var235 == 0) {
                var245 = null;
            } else {
                var245 = ([] : Array<MetaProgress>);
                var var251: Int = var235 - 1;
                for (var252 in 0...var251) {
                    var e02: MetaProgress = (cast __ctx.getRef(MetaProgress, MetaProgress.__clid) : MetaProgress);
                    var245[var252] = e02;
                }
            }
            this.meta = var245;
        }
        {
            var var270: Array<String>;
            var e04: String;
            var var260: Int = getInt();
            if (var260 == 0) {
                var270 = null;
            } else {
                var270 = ([] : Array<String>);
                var var276: Int = var260 - 1;
                for (var277 in 0...var276) {
                    var var282: Int = getInt();
                    if (var282 == 0) {
                        e04 = null;
                    } else {
                        var282--;
                        e04 = __ctx.input.getString(__ctx.inPos, var282, null);
                        __ctx.inPos += var282;
                    }
                    var270[var277] = e04;
                }
            }
            this.metaItems = var270;
        }
        {
            var var53: haxe.ds.EnumValueMap<Dynamic,Int>;
            var var302: Int = getInt();
            var var310: Int = var302;
            if (var302 == 0) {
                var53 = null;
            } else {
                var53 = new haxe.ds.EnumValueMap<Dynamic,Int>();
                while (true) {
                    var310--;
                    if (var310 <= 0) {
                        break;
                    }
                    var k0: NpcId = hxbit.enumSer.Macros.NpcId.doUnserialize(__ctx);
                    var v01: Int = getInt();
                    var53.set(k0, v01);
                }
            }
            this.npcs = var53;
        }
        {
            var var339: Array<Achievement_ID>;
            var var329: Int = getInt();
            if (var329 == 0) {
                var339 = null;
            } else {
                var339 = ([] : Array<Achievement_ID>);
                var var345: Int = var329 - 1;
                for (var346 in 0...var345) {
                    var e03: Achievement_ID = hxbit.enumSer.Macros.Achievement_ID.doUnserialize(__ctx);
                    var339[var346] = e03;
                }
            }
            this.achievements = var339;
        }
        {
            var v0: String;
            var var353: Int = getInt();
            if (var353 == 0) {
                v0 = null;
            } else {
                var353--;
                v0 = __ctx.input.getString(__ctx.inPos, var353, null);
                __ctx.inPos += var353;
            }
            this.deathItem = v0;
        }
        {
            var v0: String;
            var var373: Int = getInt();
            if (var373 == 0) {
                v0 = null;
            } else {
                var373--;
                v0 = __ctx.input.getString(__ctx.inPos, var373, null);
                __ctx.inPos += var373;
            }
            {
                var var389: String = v0;
                if (v0 == null) {
                    var389 = "BaseFlame";
                }
                try {
                    var row: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; } = (cast Data.item.byId.get(var389));
                    if (row == null) {
                        var389 = "BaseFlame";
                    }
                } catch (var13:Dynamic) {
                    var389 = "BaseFlame";
                }
                var group3: Int = (cast Data.item.byId.get(var389) : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }).group;
                if (group3 != 14) {
                    throw var389 + " is not a Skin ID !";
                }
                this.heroHeadSkin = var389;
            }
        }
        {
            var var410: Int = getInt();
            this.consecutiveCompletedRuns = var410;
        }
    }

    public function __string(): hl.Bytes {
        return (@:privateAccess this.toString().bytes);
    }
}

class MetaProgress implements hxbit.Serializable {
    public static var __clid: Int = hxbit.Serializer.registerClass(MetaProgress);

    public var itemId: String;
    public var investedCells: Int;
    public var isNew: Bool;
    public var unlocked: Bool;
    public var upgradeLevel: Null<Int>;
    public var n: Int;
    public var done: Bool;
    public var metaLevel: Int;
    public var __uid: Int;

    public function new(i: String) {
        var var8: Int = hxbit.Serializer.SEQ << 24;
        this.__uid = var8 | (++hxbit.Serializer.UID);
        this.itemId = i;
        this.n = 0;
        this.investedCells = 0;
        this.metaLevel = 0;
        this.upgradeLevel = 0;
        this.unlocked = false;
        this.isNew = false;
    }

    public function getCLID(): Int {
        return MetaProgress.__clid;
    }

    public function serialize(__ctx: hxbit.Serializer): Void {
        var itemId2: String = this.itemId;
        if (itemId2 == null) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = 0;
        } else {
            var ofString2: haxe.io.Bytes = haxe.io.Bytes.ofString(itemId2, null);
            var var20: Int = ofString2.length + 1;
            if (var20 >= 0 && var20 < 128) {
                var out3: haxe.io.BytesBuffer;
                out3 = __ctx.out;
                if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                    (@:privateAccess out3.__expand(0));
                }
                var b3: hl.Bytes;
                b3 = (@:privateAccess out3.b);
                var pos3: Int;
                pos3 = (@:privateAccess out3.pos);
                @:privateAccess out3.pos = pos3 + 1;
                b3[pos3] = var20;
            } else {
                var out4: haxe.io.BytesBuffer;
                out4 = __ctx.out;
                if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
                    (@:privateAccess out4.__expand(0));
                }
                var b4: hl.Bytes;
                b4 = (@:privateAccess out4.b);
                var pos4: Int;
                pos4 = (@:privateAccess out4.pos);
                @:privateAccess out4.pos = pos4 + 1;
                b4[pos4] = 128;
                var out5: haxe.io.BytesBuffer;
                out5 = __ctx.out;
                if ((@:privateAccess out5.size) < (@:privateAccess out5.pos) + 4) {
                    (@:privateAccess out5.__expand(0));
                }
                (@:privateAccess out5.b).setI32((@:privateAccess out5.pos), var20);
                @:privateAccess out5.pos += 4;
            }
            (@:privateAccess __ctx.out.__add((@:privateAccess ofString2.b), 0, ofString2.length));
        }
        var investedCells2: Int = this.investedCells;
        if (investedCells2 >= 0 && investedCells2 < 128) {
            var out6: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
                (@:privateAccess out6.__expand(0));
            }
            var b5: hl.Bytes = (@:privateAccess out6.b);
            var pos5: Int = (@:privateAccess out6.pos);
            @:privateAccess out6.pos = pos5 + 1;
            b5[pos5] = investedCells2;
        } else {
            var out7: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out7.pos) == (@:privateAccess out7.size)) {
                (@:privateAccess out7.__expand(0));
            }
            var b6: hl.Bytes = (@:privateAccess out7.b);
            var pos6: Int = (@:privateAccess out7.pos);
            @:privateAccess out7.pos = pos6 + 1;
            b6[pos6] = 128;
            var out8: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out8.size) < (@:privateAccess out8.pos) + 4) {
                (@:privateAccess out8.__expand(0));
            }
            (@:privateAccess out8.b).setI32((@:privateAccess out8.pos), investedCells2);
            @:privateAccess out8.pos += 4;
        }
        var var85: Int = (this.isNew ? 1 : 0);
        var out9: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out9.pos) == (@:privateAccess out9.size)) {
            (@:privateAccess out9.__expand(0));
        }
        var b7: hl.Bytes = (@:privateAccess out9.b);
        var pos7: Int = (@:privateAccess out9.pos);
        @:privateAccess out9.pos = pos7 + 1;
        b7[pos7] = var85;
        var var95: Int = (this.unlocked ? 1 : 0);
        var out10: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out10.pos) == (@:privateAccess out10.size)) {
            (@:privateAccess out10.__expand(0));
        }
        var b8: hl.Bytes = (@:privateAccess out10.b);
        var pos8: Int = (@:privateAccess out10.pos);
        @:privateAccess out10.pos = pos8 + 1;
        b8[pos8] = var95;
        if (this.upgradeLevel == null) {
            var out11: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out11.pos) == (@:privateAccess out11.size)) {
                (@:privateAccess out11.__expand(0));
            }
            var b9: hl.Bytes = (@:privateAccess out11.b);
            var pos9: Int = (@:privateAccess out11.pos);
            @:privateAccess out11.pos = pos9 + 1;
            b9[pos9] = 0;
        } else {
            var out12: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out12.pos) == (@:privateAccess out12.size)) {
                (@:privateAccess out12.__expand(0));
            }
            var b10: hl.Bytes = (@:privateAccess out12.b);
            var pos10: Int = (@:privateAccess out12.pos);
            @:privateAccess out12.pos = pos10 + 1;
            b10[pos10] = 1;
            var upgradeLevel2: Int = cast(this.upgradeLevel, Int);
            if (upgradeLevel2 >= 0 && upgradeLevel2 < 128) {
                var out13: haxe.io.BytesBuffer;
                out13 = __ctx.out;
                if ((@:privateAccess out13.pos) == (@:privateAccess out13.size)) {
                    (@:privateAccess out13.__expand(0));
                }
                var b11: hl.Bytes;
                b11 = (@:privateAccess out13.b);
                var pos11: Int;
                pos11 = (@:privateAccess out13.pos);
                @:privateAccess out13.pos = pos11 + 1;
                b11[pos11] = upgradeLevel2;
            } else {
                var out14: haxe.io.BytesBuffer;
                out14 = __ctx.out;
                if ((@:privateAccess out14.pos) == (@:privateAccess out14.size)) {
                    (@:privateAccess out14.__expand(0));
                }
                var b12: hl.Bytes;
                b12 = (@:privateAccess out14.b);
                var pos12: Int;
                pos12 = (@:privateAccess out14.pos);
                @:privateAccess out14.pos = pos12 + 1;
                b12[pos12] = 128;
                var out15: haxe.io.BytesBuffer;
                out15 = __ctx.out;
                if ((@:privateAccess out15.size) < (@:privateAccess out15.pos) + 4) {
                    (@:privateAccess out15.__expand(0));
                }
                (@:privateAccess out15.b).setI32((@:privateAccess out15.pos), upgradeLevel2);
                @:privateAccess out15.pos += 4;
            }
        }
        var n2: Int = this.n;
        if (n2 >= 0 && n2 < 128) {
            var out16: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out16.pos) == (@:privateAccess out16.size)) {
                (@:privateAccess out16.__expand(0));
            }
            var b13: hl.Bytes = (@:privateAccess out16.b);
            var pos13: Int = (@:privateAccess out16.pos);
            @:privateAccess out16.pos = pos13 + 1;
            b13[pos13] = n2;
        } else {
            var out17: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out17.pos) == (@:privateAccess out17.size)) {
                (@:privateAccess out17.__expand(0));
            }
            var b14: hl.Bytes = (@:privateAccess out17.b);
            var pos14: Int = (@:privateAccess out17.pos);
            @:privateAccess out17.pos = pos14 + 1;
            b14[pos14] = 128;
            var out18: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out18.size) < (@:privateAccess out18.pos) + 4) {
                (@:privateAccess out18.__expand(0));
            }
            (@:privateAccess out18.b).setI32((@:privateAccess out18.pos), n2);
            @:privateAccess out18.pos += 4;
        }
        var var186: Int = (this.done ? 1 : 0);
        var out19: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out19.pos) == (@:privateAccess out19.size)) {
            (@:privateAccess out19.__expand(0));
        }
        var b15: hl.Bytes = (@:privateAccess out19.b);
        var pos15: Int = (@:privateAccess out19.pos);
        @:privateAccess out19.pos = pos15 + 1;
        b15[pos15] = var186;
        var metaLevel2: Int = this.metaLevel;
        if (metaLevel2 >= 0 && metaLevel2 < 128) {
            var out20: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out20.pos) == (@:privateAccess out20.size)) {
                (@:privateAccess out20.__expand(0));
            }
            var b16: hl.Bytes = (@:privateAccess out20.b);
            var pos16: Int = (@:privateAccess out20.pos);
            @:privateAccess out20.pos = pos16 + 1;
            b16[pos16] = metaLevel2;
        } else {
            var out21: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out21.pos) == (@:privateAccess out21.size)) {
                (@:privateAccess out21.__expand(0));
            }
            var b17: hl.Bytes = (@:privateAccess out21.b);
            var pos17: Int = (@:privateAccess out21.pos);
            @:privateAccess out21.pos = pos17 + 1;
            b17[pos17] = 128;
            var out22: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out22.size) < (@:privateAccess out22.pos) + 4) {
                (@:privateAccess out22.__expand(0));
            }
            (@:privateAccess out22.b).setI32((@:privateAccess out22.pos), metaLevel2);
            @:privateAccess out22.pos += 4;
        }
    }

    public function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = new hxbit.Schema();
        schema.fieldsNames.push("itemId");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PString);
        schema.fieldsNames.push("investedCells");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("isNew");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("unlocked");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("upgradeLevel");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PInt : Dynamic)));
        schema.fieldsNames.push("n");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("done");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("metaLevel");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.isFinal = hxbit.Serializer.isClassFinal(MetaProgress.__clid);
        return schema;
    }

    public function unserializeInit(): Void {
    }

    public function unserialize(__ctx: hxbit.Serializer): Void {
        var input2: haxe.io.Bytes = __ctx.input;
        var var14: Int = input2.get(__ctx.inPos++);
        if (var14 == 128) {
            var14 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var v0: String;
        if (var14 == 0) {
            v0 = null;
        } else {
            v0 = __ctx.input.getString(__ctx.inPos, var14 - 1, null);
            __ctx.inPos += var14 - 1;
        }
        this.itemId = v0;
        var input3: haxe.io.Bytes = __ctx.input;
        var var31: Int = input3.get(__ctx.inPos++);
        if (var31 == 128) {
            var31 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.investedCells = var31;
        var input4: haxe.io.Bytes = __ctx.input;
        this.isNew = input4.get(__ctx.inPos++) != 0;
        var input5: haxe.io.Bytes = __ctx.input;
        this.unlocked = input5.get(__ctx.inPos++) != 0;
        var input6: haxe.io.Bytes = __ctx.input;
        var get2: Int = input6.get(__ctx.inPos++);
        if (get2 == 0) {
            this.upgradeLevel = null;
        } else {
            var input7: haxe.io.Bytes = __ctx.input;
            var var62: Int = input7.get(__ctx.inPos++);
            if (var62 == 128) {
                var62 = __ctx.input.getInt32(__ctx.inPos);
                __ctx.inPos += 4;
            }
            this.upgradeLevel = var62;
        }
        var input8: haxe.io.Bytes = __ctx.input;
        var var75: Int = input8.get(__ctx.inPos++);
        if (var75 == 128) {
            var75 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.n = var75;
        var input9: haxe.io.Bytes = __ctx.input;
        this.done = input9.get(__ctx.inPos++) != 0;
        var input10: haxe.io.Bytes = __ctx.input;
        var var94: Int = input10.get(__ctx.inPos++);
        if (var94 == 128) {
            var94 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.metaLevel = var94;
    }
}
