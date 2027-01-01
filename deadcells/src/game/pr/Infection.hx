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

    public static function getRulesActivatingAtTier(tier: Int): Array<Data.InfectionRule> {
        var res: Array<Data.InfectionRule> = ([] : Array<Data.InfectionRule>);
        var all = Data.infectionRule.all;
        var idx = 0;
        while (idx < all.length) {
            var rule = all[idx++];
            if (pr.Infection.isInfectionRuleActiveForTier(rule, tier) && !pr.Infection.isInfectionRuleActiveForTier(rule, tier - 1)) {
                res.push(rule);
            }
        }
        return res;
    }

    public static function getRulesActiveAt(tier: Int): Array<Data.InfectionRule> {
        var res: Array<Data.InfectionRule> = ([] : Array<Data.InfectionRule>);
        var all = Data.infectionRule.all;
        var idx = 0;
        while (idx < all.length) {
            var rule = all[idx++];
            if (pr.Infection.isInfectionRuleActiveForTier(rule, tier)) {
                res.push(rule);
            }
        }
        return res;
    }

    public static function isInfectionRuleActiveForTier(rule: Data.InfectionRule, tier: Int): Bool {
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
        var all = Data.infectionRule.all;
        var idx = 0;
        while (idx < all.length) {
            var rule = all[idx++];
            this.rules.set(rule.ruleId.toString(), this.createRuleProcess(rule));
        }
    }

    public function initMobPool(): Void {
        this.mobDeck = new RandDeck(null, Std.int(cast Const.value0("InfectionMaxMobPerLevel")));
        var mobs: Array<Data.Mob> = ([] : Array<Data.Mob>);
        for (item in Data.mob.all.castArray()) {
            if (item.active && !item.genTags.has(Data.Mob_genTags.NoInfectionSpawn)) {
                mobs.push(item);
            }
        }
        var all: Array<Data.Mob> = mobs;
        var shuffled: Array<Data.Mob> = cast ArrayStd.shuffle((cast all : Array<Dynamic>), null);
        for (i in 0...Std.int(cast Const.value0("InfectionMaxMobPerLevel"))) {
            this.mobDeck.push(all[i].id.toString());
        }
    }

    public function loadMobAtlas(): Void {
        for (mobKind in (cast (cast (this.mobDeck.a)) : Array<String>)) {
            Assets.getSprMob(mobKind);
        }
    }

    public function createRuleProcess(rule: Data.InfectionRule): pr.InfectionRule {
        var ruleGroup: Int = rule.group.toInt();
        switch (ruleGroup) {
            case 0:
                return new pr.infection.VariableInfectionRule(this, rule.ruleId.toString(), this.mobsSpeedMultiplier, "speedMultiplierValue");
            case 1:
                return new pr.infection.VariableInfectionRule(this, rule.ruleId.toString(), this.volteDivider, "volteDividerValue");
            case 2:
                return new pr.infection.FasterAggressiveTeleport(this, rule.ruleId.toString(), this.chargeTeleportationValue);
            case 3:
                return new pr.infection.VariableInfectionRule(this, rule.ruleId.toString(), this.heroDamageBonus, "heroDamageBonus");
            case 4:
                return new pr.infection.VariableInfectionRule(this, rule.ruleId.toString(), this.mobsDamageBonus, "mobDamageBonus");
            case 5:
                return new pr.infection.MobBecomesElite(this, rule.ruleId.toString());
            case 6:
                return new pr.infection.MoreMobs(this, rule.ruleId.toString());
            case 7:
                return new pr.infection.VariableInfectionRule(this, rule.ruleId.toString(), this.mobTpWithNeighbourRange, "alertRange");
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
            var all = Data.infectionRule.all;
        var idx = 0;
        while (idx < all.length) {
            var rule = all[idx++];
                ruleProcess = (cast this.rules.get(rule.ruleId.toString()) : pr.InfectionRule);
                if (ruleProcess != null && !this.isInfectionRuleActive(rule.ruleId.toString())) {
                    ruleProcess.deactivate();
                }
            }
            var all = Data.infectionRule.all;
        var idx = 0;
        while (idx < all.length) {
            var rule = all[idx++];
                ruleProcess = (cast this.rules.get(rule.ruleId.toString()) : pr.InfectionRule);
                if (ruleProcess != null && this.isInfectionRuleActive(rule.ruleId.toString())) {
                    ruleProcess.activate();
                }
            }
        }
        this.infectionTier = this.game.data.infectionTier;
    }

    public function isInfectionRuleActive(ruleId: String): Bool {
        var rule = Data.infectionRule.byId.get(ruleId);
        if (rule == null) {
            return false;
        }
        return rule.isActive && pr.Infection.isInfectionRuleActiveForTier(rule, this.game.data.infectionTier);
    }

    public function startGracePeriodFrom(mob: en.Mob, overrideTime: Float = -1.0): Void {
        this.gracePeriodSources.push(mob);
        if (mob.cd != null) {
            var mobCd: tool.Cooldown = mob.cd;
            var overrideTime2: Float = (overrideTime > 0.0 ? overrideTime : cast Const.value0("InfectionGracePeriodEliteAggro"));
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
