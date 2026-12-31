// This file has been completely decompiled.
package pr;

import libs.Process;
import libs.RandDeck;
import libs.StdUtils.ArrayStd;

class Infection extends Process {
    public var game: pr.Game;
    public var infectionTier: Int;
    public var rules: haxe.Constraints.IMap<String, pr.InfectionRule>;
    public var isLessThanTenPrctMobsLeft: Bool;
    public var gracePeriodSources: Array<en.Mob>;
    public var chargeTeleportationValue: { var isActive: Bool; var value: Float; };
    public var volteDivider: { var isActive: Bool; var value: Float; };
    public var mobsSpeedMultiplier: { var isActive: Bool; var value: Float; };
    public var heroDamageBonus: { var isActive: Bool; var value: Float; };
    public var mobsDamageBonus: { var isActive: Bool; var value: Float; };
    public var mobTpWithNeighbourRange: { var isActive: Bool; var value: Float; };
    public var mobDeck: RandDeck<String>;

    public function new(game: pr.Game) {
        this.game = game;
        super(game);
        this.infectionTier = 0;
        this.isLessThanTenPrctMobsLeft = false;
        this.gracePeriodSources = ([] : Array<en.Mob>);
    }

    public static function getRulesActivatingAtTier(tier: Int): Array<{ @:optional var description: String; var group: Int; @:optional var icon: Rows.ItemRowIcon; var isActive: Bool; @:optional var maxTier: Null<Int>; @:optional var minTier: Null<Int>; @:optional var props: { @:optional var aggroTeleportCharge: Null<Float>; @:optional var alertRange: Null<Int>; @:optional var heroDamageBonus: Null<Float>; @:optional var maxEliteTransformationCD: Null<Float>; @:optional var maxMobSpawningCD: Null<Float>; @:optional var minEliteTransformationCD: Null<Float>; @:optional var minMobSpawningCD: Null<Float>; @:optional var mobDamageBonus: Null<Float>; @:optional var speedMultiplierValue: Null<Float>; @:optional var value: Null<Float>; @:optional var volteDividerValue: Null<Float>; }; @:optional var ruleId: String; @:optional var title: String; }> {
        var res: Array<{ @:optional var description: String; var group: Int; @:optional var icon: Rows.ItemRowIcon; var isActive: Bool; @:optional var maxTier: Null<Int>; @:optional var minTier: Null<Int>; @:optional var props: { @:optional var aggroTeleportCharge: Null<Float>; @:optional var alertRange: Null<Int>; @:optional var heroDamageBonus: Null<Float>; @:optional var maxEliteTransformationCD: Null<Float>; @:optional var maxMobSpawningCD: Null<Float>; @:optional var minEliteTransformationCD: Null<Float>; @:optional var minMobSpawningCD: Null<Float>; @:optional var mobDamageBonus: Null<Float>; @:optional var speedMultiplierValue: Null<Float>; @:optional var value: Null<Float>; @:optional var volteDividerValue: Null<Float>; }; @:optional var ruleId: String; @:optional var title: String; }> = ([] : Array<{ @:optional var description: String; var group: Int; @:optional var icon: Rows.ItemRowIcon; var isActive: Bool; @:optional var maxTier: Null<Int>; @:optional var minTier: Null<Int>; @:optional var props: { @:optional var aggroTeleportCharge: Null<Float>; @:optional var alertRange: Null<Int>; @:optional var heroDamageBonus: Null<Float>; @:optional var maxEliteTransformationCD: Null<Float>; @:optional var maxMobSpawningCD: Null<Float>; @:optional var minEliteTransformationCD: Null<Float>; @:optional var minMobSpawningCD: Null<Float>; @:optional var mobDamageBonus: Null<Float>; @:optional var speedMultiplierValue: Null<Float>; @:optional var value: Null<Float>; @:optional var volteDividerValue: Null<Float>; }; @:optional var ruleId: String; @:optional var title: String; }>);
        var all = (cast (cast (Data.infectionRule.all)) : Array<{ @:optional var description: String; var group: Int; @:optional var icon: Rows.ItemRowIcon; var isActive: Bool; @:optional var maxTier: Null<Int>; @:optional var minTier: Null<Int>; @:optional var props: { @:optional var aggroTeleportCharge: Null<Float>; @:optional var alertRange: Null<Int>; @:optional var heroDamageBonus: Null<Float>; @:optional var maxEliteTransformationCD: Null<Float>; @:optional var maxMobSpawningCD: Null<Float>; @:optional var minEliteTransformationCD: Null<Float>; @:optional var minMobSpawningCD: Null<Float>; @:optional var mobDamageBonus: Null<Float>; @:optional var speedMultiplierValue: Null<Float>; @:optional var value: Null<Float>; @:optional var volteDividerValue: Null<Float>; }; @:optional var ruleId: String; @:optional var title: String; }>);
        var idx = 0;
        while (idx < all.length) {
            var rule = all[idx++];
            if (pr.Infection.isInfectionRuleActiveForTier(rule, tier) && !pr.Infection.isInfectionRuleActiveForTier(rule, tier - 1)) {
                res.push(rule);
            }
        }
        return res;
    }

    public static function getRulesActiveAt(tier: Int): Array<{ @:optional var description: String; var group: Int; @:optional var icon: Rows.ItemRowIcon; var isActive: Bool; @:optional var maxTier: Null<Int>; @:optional var minTier: Null<Int>; @:optional var props: { @:optional var aggroTeleportCharge: Null<Float>; @:optional var alertRange: Null<Int>; @:optional var heroDamageBonus: Null<Float>; @:optional var maxEliteTransformationCD: Null<Float>; @:optional var maxMobSpawningCD: Null<Float>; @:optional var minEliteTransformationCD: Null<Float>; @:optional var minMobSpawningCD: Null<Float>; @:optional var mobDamageBonus: Null<Float>; @:optional var speedMultiplierValue: Null<Float>; @:optional var value: Null<Float>; @:optional var volteDividerValue: Null<Float>; }; @:optional var ruleId: String; @:optional var title: String; }> {
        var res: Array<{ @:optional var description: String; var group: Int; @:optional var icon: Rows.ItemRowIcon; var isActive: Bool; @:optional var maxTier: Null<Int>; @:optional var minTier: Null<Int>; @:optional var props: { @:optional var aggroTeleportCharge: Null<Float>; @:optional var alertRange: Null<Int>; @:optional var heroDamageBonus: Null<Float>; @:optional var maxEliteTransformationCD: Null<Float>; @:optional var maxMobSpawningCD: Null<Float>; @:optional var minEliteTransformationCD: Null<Float>; @:optional var minMobSpawningCD: Null<Float>; @:optional var mobDamageBonus: Null<Float>; @:optional var speedMultiplierValue: Null<Float>; @:optional var value: Null<Float>; @:optional var volteDividerValue: Null<Float>; }; @:optional var ruleId: String; @:optional var title: String; }> = ([] : Array<{ @:optional var description: String; var group: Int; @:optional var icon: Rows.ItemRowIcon; var isActive: Bool; @:optional var maxTier: Null<Int>; @:optional var minTier: Null<Int>; @:optional var props: { @:optional var aggroTeleportCharge: Null<Float>; @:optional var alertRange: Null<Int>; @:optional var heroDamageBonus: Null<Float>; @:optional var maxEliteTransformationCD: Null<Float>; @:optional var maxMobSpawningCD: Null<Float>; @:optional var minEliteTransformationCD: Null<Float>; @:optional var minMobSpawningCD: Null<Float>; @:optional var mobDamageBonus: Null<Float>; @:optional var speedMultiplierValue: Null<Float>; @:optional var value: Null<Float>; @:optional var volteDividerValue: Null<Float>; }; @:optional var ruleId: String; @:optional var title: String; }>);
        var all = (cast (cast (Data.infectionRule.all)) : Array<{ @:optional var description: String; var group: Int; @:optional var icon: Rows.ItemRowIcon; var isActive: Bool; @:optional var maxTier: Null<Int>; @:optional var minTier: Null<Int>; @:optional var props: { @:optional var aggroTeleportCharge: Null<Float>; @:optional var alertRange: Null<Int>; @:optional var heroDamageBonus: Null<Float>; @:optional var maxEliteTransformationCD: Null<Float>; @:optional var maxMobSpawningCD: Null<Float>; @:optional var minEliteTransformationCD: Null<Float>; @:optional var minMobSpawningCD: Null<Float>; @:optional var mobDamageBonus: Null<Float>; @:optional var speedMultiplierValue: Null<Float>; @:optional var value: Null<Float>; @:optional var volteDividerValue: Null<Float>; }; @:optional var ruleId: String; @:optional var title: String; }>);
        var idx = 0;
        while (idx < all.length) {
            var rule = all[idx++];
            if (pr.Infection.isInfectionRuleActiveForTier(rule, tier)) {
                res.push(rule);
            }
        }
        return res;
    }

    public static function isInfectionRuleActiveForTier(rule: { @:optional var description: String; var group: Int; @:optional var icon: Rows.ItemRowIcon; var isActive: Bool; @:optional var maxTier: Null<Int>; @:optional var minTier: Null<Int>; @:optional var props: { @:optional var aggroTeleportCharge: Null<Float>; @:optional var alertRange: Null<Int>; @:optional var heroDamageBonus: Null<Float>; @:optional var maxEliteTransformationCD: Null<Float>; @:optional var maxMobSpawningCD: Null<Float>; @:optional var minEliteTransformationCD: Null<Float>; @:optional var minMobSpawningCD: Null<Float>; @:optional var mobDamageBonus: Null<Float>; @:optional var speedMultiplierValue: Null<Float>; @:optional var value: Null<Float>; @:optional var volteDividerValue: Null<Float>; }; @:optional var ruleId: String; @:optional var title: String; }, tier: Int): Bool {
        if (rule.minTier != null && rule.maxTier != null) {
            return tier >= cast(rule.minTier, Int) && tier <= cast(rule.maxTier, Int);
        }
        if (rule.minTier != null) {
            return tier >= cast(rule.minTier, Int);
        }
        return rule.maxTier != null && tier <= cast(rule.maxTier, Int);
    }

    public function get_isInGracePeriod(): Bool {
        return this.gracePeriodSources.length > 0;
    }

    public override function init(): Void {
        super.init();
        this.mobsSpeedMultiplier = { isActive: false, value: 1.0 };
        this.volteDivider = { isActive: false, value: 1.0 };
        this.chargeTeleportationValue = { isActive: false, value: -1.0 };
        this.heroDamageBonus = { isActive: false, value: 0.0 };
        this.mobsDamageBonus = { isActive: false, value: 0.0 };
        this.mobTpWithNeighbourRange = { isActive: false, value: 0.0 };
        this.initRuleProcess();
        this.initMobPool();
    }

    public function resetIsLessThanTenPrctMobsLeft(): Void {
        this.isLessThanTenPrctMobsLeft = false;
    }

    public function initRuleProcess(): Void {
        this.rules = new haxe.ds.StringMap<pr.InfectionRule>();
        var all = (cast (cast (Data.infectionRule.all)) : Array<{ @:optional var description: String; var group: Int; @:optional var icon: Rows.ItemRowIcon; var isActive: Bool; @:optional var maxTier: Null<Int>; @:optional var minTier: Null<Int>; @:optional var props: { @:optional var aggroTeleportCharge: Null<Float>; @:optional var alertRange: Null<Int>; @:optional var heroDamageBonus: Null<Float>; @:optional var maxEliteTransformationCD: Null<Float>; @:optional var maxMobSpawningCD: Null<Float>; @:optional var minEliteTransformationCD: Null<Float>; @:optional var minMobSpawningCD: Null<Float>; @:optional var mobDamageBonus: Null<Float>; @:optional var speedMultiplierValue: Null<Float>; @:optional var value: Null<Float>; @:optional var volteDividerValue: Null<Float>; }; @:optional var ruleId: String; @:optional var title: String; }>);
        var idx = 0;
        while (idx < all.length) {
            var rule = all[idx++];
            this.rules.set(rule.ruleId, this.createRuleProcess(rule));
        }
    }

    public function initMobPool(): Void {
        this.mobDeck = new RandDeck(null, Std.int(cast 15));
        var mobs: Array<Rows.MobRow> = ([] : Array<Rows.MobRow>);
        for (item in (cast (cast (Data.mob.all)) : Array<Rows.MobRow>)) {
            if (item.active && item.genTags & 1 << (9 : Int) == 0) {
                mobs.push(item);
            }
        }
        var all: Array<Rows.MobRow> = mobs;
        var shuffled: Array<Rows.MobRow> = cast ArrayStd.shuffle((cast all : Array<Dynamic>), null);
        for (i in 0...Std.int(cast 15)) {
            this.mobDeck.push(all[i].id);
        }
    }

    public function loadMobAtlas(): Void {
        for (mobKind in (cast (cast (this.mobDeck.a)) : Array<String>)) {
            Assets.getSprMob(mobKind);
        }
    }

    public function createRuleProcess(rule: { @:optional var description: String; var group: Int; @:optional var icon: Rows.ItemRowIcon; var isActive: Bool; @:optional var maxTier: Null<Int>; @:optional var minTier: Null<Int>; @:optional var props: { @:optional var aggroTeleportCharge: Null<Float>; @:optional var alertRange: Null<Int>; @:optional var heroDamageBonus: Null<Float>; @:optional var maxEliteTransformationCD: Null<Float>; @:optional var maxMobSpawningCD: Null<Float>; @:optional var minEliteTransformationCD: Null<Float>; @:optional var minMobSpawningCD: Null<Float>; @:optional var mobDamageBonus: Null<Float>; @:optional var speedMultiplierValue: Null<Float>; @:optional var value: Null<Float>; @:optional var volteDividerValue: Null<Float>; }; @:optional var ruleId: String; @:optional var title: String; }): pr.InfectionRule {
        var ruleGroup: Int = rule.group;
        switch (ruleGroup) {
            case 0:
                return new pr.infection.VariableInfectionRule(this, rule.ruleId, this.mobsSpeedMultiplier, "speedMultiplierValue");
            case 1:
                return new pr.infection.VariableInfectionRule(this, rule.ruleId, this.volteDivider, "volteDividerValue");
            case 2:
                return new pr.infection.FasterAggressiveTeleport(this, rule.ruleId, this.chargeTeleportationValue);
            case 3:
                return new pr.infection.VariableInfectionRule(this, rule.ruleId, this.heroDamageBonus, "heroDamageBonus");
            case 4:
                return new pr.infection.VariableInfectionRule(this, rule.ruleId, this.mobsDamageBonus, "mobDamageBonus");
            case 5:
                return new pr.infection.MobBecomesElite(this, rule.ruleId);
            case 6:
                return new pr.infection.MoreMobs(this, rule.ruleId);
            case 7:
                return new pr.infection.VariableInfectionRule(this, rule.ruleId, this.mobTpWithNeighbourRange, "alertRange");
            default:
                return null;
        }
    }

    public override function update(): Void {
        super.update();
        this.updateGracePeriod();
        this.updateInfectionRules();
    }

    public function updateGracePeriod(): Void {
        for (mob in this.gracePeriodSources) {
            if (mob.life > 0 && !mob.destroyed && mob.cd != null && mob.cd.has("infectionGracePeriod")) {
                continue;
            }
            this.cancelGracePeriodFrom(mob);
        }
    }

    public function updateInfectionRules(): Void {
        var ruleProcess: pr.InfectionRule;
        if (this.infectionTier != this.game.data.infectionTier) {
            var all = (cast (cast (Data.infectionRule.all)) : Array<{ @:optional var description: String; var group: Int; @:optional var icon: Rows.ItemRowIcon; var isActive: Bool; @:optional var maxTier: Null<Int>; @:optional var minTier: Null<Int>; @:optional var props: { @:optional var aggroTeleportCharge: Null<Float>; @:optional var alertRange: Null<Int>; @:optional var heroDamageBonus: Null<Float>; @:optional var maxEliteTransformationCD: Null<Float>; @:optional var maxMobSpawningCD: Null<Float>; @:optional var minEliteTransformationCD: Null<Float>; @:optional var minMobSpawningCD: Null<Float>; @:optional var mobDamageBonus: Null<Float>; @:optional var speedMultiplierValue: Null<Float>; @:optional var value: Null<Float>; @:optional var volteDividerValue: Null<Float>; }; @:optional var ruleId: String; @:optional var title: String; }>);
        var idx = 0;
        while (idx < all.length) {
            var rule = all[idx++];
                ruleProcess = (cast this.rules.get(rule.ruleId) : pr.InfectionRule);
                if (ruleProcess != null && !this.isInfectionRuleActive(rule.ruleId)) {
                    ruleProcess.deactivate();
                }
            }
            var all = (cast (cast (Data.infectionRule.all)) : Array<{ @:optional var description: String; var group: Int; @:optional var icon: Rows.ItemRowIcon; var isActive: Bool; @:optional var maxTier: Null<Int>; @:optional var minTier: Null<Int>; @:optional var props: { @:optional var aggroTeleportCharge: Null<Float>; @:optional var alertRange: Null<Int>; @:optional var heroDamageBonus: Null<Float>; @:optional var maxEliteTransformationCD: Null<Float>; @:optional var maxMobSpawningCD: Null<Float>; @:optional var minEliteTransformationCD: Null<Float>; @:optional var minMobSpawningCD: Null<Float>; @:optional var mobDamageBonus: Null<Float>; @:optional var speedMultiplierValue: Null<Float>; @:optional var value: Null<Float>; @:optional var volteDividerValue: Null<Float>; }; @:optional var ruleId: String; @:optional var title: String; }>);
        var idx = 0;
        while (idx < all.length) {
            var rule = all[idx++];
                ruleProcess = (cast this.rules.get(rule.ruleId) : pr.InfectionRule);
                if (ruleProcess != null && this.isInfectionRuleActive(rule.ruleId)) {
                    ruleProcess.activate();
                }
            }
        }
        this.infectionTier = this.game.data.infectionTier;
    }

    public function isInfectionRuleActive(ruleId: String): Bool {
        var rule: { @:optional var description: String; var group: Int; @:optional var icon: Rows.ItemRowIcon; var isActive: Bool; @:optional var maxTier: Null<Int>; @:optional var minTier: Null<Int>; @:optional var props: { @:optional var aggroTeleportCharge: Null<Float>; @:optional var alertRange: Null<Int>; @:optional var heroDamageBonus: Null<Float>; @:optional var maxEliteTransformationCD: Null<Float>; @:optional var maxMobSpawningCD: Null<Float>; @:optional var minEliteTransformationCD: Null<Float>; @:optional var minMobSpawningCD: Null<Float>; @:optional var mobDamageBonus: Null<Float>; @:optional var speedMultiplierValue: Null<Float>; @:optional var value: Null<Float>; @:optional var volteDividerValue: Null<Float>; }; @:optional var ruleId: String; @:optional var title: String; } = Data.infectionRule.byId.get(ruleId);
        if (rule == null) {
            return false;
        }
        return rule.isActive && pr.Infection.isInfectionRuleActiveForTier(rule, this.game.data.infectionTier);
    }

    public function startGracePeriodFrom(mob: en.Mob, overrideTime: Float = -1.0): Void {
        this.gracePeriodSources.push(mob);
        if (mob.cd != null) {
            var mobCd: tool.Cooldown = mob.cd;
            var overrideTime2: Float = (overrideTime > 0.0 ? overrideTime : cast 15);
            mobCd.setF("infectionGracePeriod", overrideTime2 * mob.cd.baseFps, false);
        }
    }

    public function cancelGracePeriodFrom(mob: en.Mob): Void {
        this.gracePeriodSources.remove(mob);
        if (mob.cd != null) {
            var mobCd: tool.Cooldown = mob.cd;
            mobCd.unset("infectionGracePeriod");
        }
    }
}
