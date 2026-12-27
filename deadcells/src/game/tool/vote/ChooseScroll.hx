// This file has been completely decompiled.
package tool.vote;

import libs.data.GetText;
import libs.data.GetText.LocaleString;
import ui.LogManager;

class ChooseScroll extends tool.Cooldown.TwitchVote {
    public static var __clid: Int = hxbit.Serializer.registerClass(tool.vote.ChooseScroll);

    public var brut: Bool;
    public var tact: Bool;
    public var surv: Bool;

    public function new(brut: Bool, tact: Bool, surv: Bool) {
        super();
        this.brut = brut;
        this.tact = tact;
        this.surv = surv;
        this.showPct = true;
        this.keepOnNextLevel = true;
        super.setDesc(GetText.inlineL113(Lang.t, "Amélioration :", null));
        if (brut) {
            super.addVoteOption("brut", GetText.inlineL113(Lang.t, "Brutalité", null), null);
            super.addAlias("brutality", "brut");
            super.addAlias("b", "brut");
        }
        if (tact) {
            super.addVoteOption("tact", GetText.inlineL113(Lang.t, "Tactique", null), null);
            super.addAlias("tactics", "tact");
            super.addAlias("tactic", "tact");
            super.addAlias("t", "tact");
        }
        if (surv) {
            super.addVoteOption("surv", GetText.inlineL113(Lang.t, "Survie", null), null);
            super.addAlias("survival", "surv");
            super.addAlias("s", "surv");
        }
    }

    public override function onDelayedVoteInit(): Void {
        super.onDelayedVoteInit();
        super.send(GetText.inlineL113(Lang.t, "CHOISISSEZ L'AMÉLIORATION!", null));
        if (this.firstVoter != null) {
            super.send(GetText.inlineL113(Lang.t, "::user:: a voté en premier.", { _user: "@" + this.firstVoter }));
        }
        super.sendChoices();
        super.setExpireS(20.0);
    }

    public override function isSuspended(): Bool {
        for (e in pr.Game.ME.twitchVotes) {
            if (Std.is(e, tool.vote.ChooseScroll)) {
                return e != this;
            }
        }
        return super.isSuspended();
    }

    public override function onExpire(): Void {
        super.onExpire();
        var b: Int = super.getVoteCount("brut");
        var t: Int = super.getVoteCount("tact");
        var s: Int = super.getVoteCount("surv");
        var k: String = (t < b && s < b ? "BrutalityUp" : (b < t && s < t ? "TacticUp" : (b < s && t < s ? "SurvivalUp" : (b == t && (s < b || !this.surv) ? "BTUp" : (b == s && (t < b || !this.tact) ? "BSUp" : (t == s && (b < t || !this.brut) ? "TSUp" : "AnyUp"))))));
        var i: tool.InventItem = tool.InventItem.fromItem(k, null);
        var log2: LogManager = pr.Game.ME.log;
        var langT: GetText = Lang.t;
        var var23: String;
        var var24: String;
        var var25: String;
        var iKind: tool.InventItemKind = i.kind;
        switch (iKind) {
            case Weapon(_):
                var onlyName: String = i.getOnlyName(false);
                if (i.hasLevels()) {
                    var24 = (" " : LocaleString).add(i.getNameSuffix());
                } else {
                    var24 = "";
                }
                var23 = (onlyName : LocaleString).add(var24);
            case Active(_):
                var onlyName2: String = i.getOnlyName(false);
                if (i.hasLevels()) {
                    var25 = (" " : LocaleString).add(i.getNameSuffix());
                } else {
                    var25 = "";
                }
                var23 = (onlyName2 : LocaleString).add(var25);
            case Talisman(_):
                var onlyName3: String = i.getOnlyName(false);
                if (i.hasLevels()) {
                    var25 = (" " : LocaleString).add(i.getNameSuffix());
                } else {
                    var25 = "";
                }
                var23 = (onlyName3 : LocaleString).add(var25);
            case BagItem(_):
                var onlyName4: String = i.getOnlyName(false);
                if (i.hasLevels()) {
                    var25 = (" " : LocaleString).add(i.getNameSuffix());
                } else {
                    var25 = "";
                }
                var23 = (onlyName4 : LocaleString).add(var25);
            case __D_Passive:
                var23 = "";
            case Consumable(_):
                var onlyName5: String = i.getOnlyName(false);
                if (i.hasLevels()) {
                    var25 = (" " : LocaleString).add(i.getNameSuffix());
                } else {
                    var25 = "";
                }
                var23 = (onlyName5 : LocaleString).add(var25);
            case PreciousLoot(_):
                var onlyName6: String = i.getOnlyName(false);
                if (i.hasLevels()) {
                    var25 = (" " : LocaleString).add(i.getNameSuffix());
                } else {
                    var25 = "";
                }
                var23 = (onlyName6 : LocaleString).add(var25);
            case Meta(_):
                var onlyName7: String = i.getOnlyName(false);
                if (i.hasLevels()) {
                    var25 = (" " : LocaleString).add(i.getNameSuffix());
                } else {
                    var25 = "";
                }
                var23 = (onlyName7 : LocaleString).add(var25);
            case Perk(_):
                var onlyName8: String = i.getOnlyName(false);
                if (i.hasLevels()) {
                    var25 = (" " : LocaleString).add(i.getNameSuffix());
                } else {
                    var25 = "";
                }
                var23 = (onlyName8 : LocaleString).add(var25);
            case Skin(_):
                var onlyName9: String = i.getOnlyName(false);
                if (i.hasLevels()) {
                    var25 = (" " : LocaleString).add(i.getNameSuffix());
                } else {
                    var25 = "";
                }
                var23 = (onlyName9 : LocaleString).add(var25);
            case Head(_):
                var onlyName10: String = i.getOnlyName(false);
                if (i.hasLevels()) {
                    var25 = (" " : LocaleString).add(i.getNameSuffix());
                } else {
                    var25 = "";
                }
                var23 = (onlyName10 : LocaleString).add(var25);
            case Aspect(_):
                var onlyName11: String = i.getOnlyName(false);
                if (i.hasLevels()) {
                    var25 = (" " : LocaleString).add(i.getNameSuffix());
                } else {
                    var25 = "";
                }
                var23 = (onlyName11 : LocaleString).add(var25);
            case BossRushStatueUnlock(_):
                var onlyName12: String = i.getOnlyName(false);
                if (i.hasLevels()) {
                    var25 = (" " : LocaleString).add(i.getNameSuffix());
                } else {
                    var25 = "";
                }
                var23 = (onlyName12 : LocaleString).add(var25);
        }
        var var173: Int = Std.int(100.0 * super.getVotePct("brut"));
        var var7: Int = Std.int(100.0 * super.getVotePct("tact"));
        var var181: String = GetText.inlineL113(langT, "Vos spectateurs ont choisi : ::item:: (::b::% brutalité, ::t::% tactique et ::s::% survie)", { _item: var23, _b: var173, _t: var7, _s: Std.int(100.0 * super.getVotePct("surv")) });
        log2.twitch(var181, null, 11388623, switch (i.kind) {
            case Weapon(id): Assets.getItem(id);
            case Active(id): Assets.getItem(id);
            case Talisman(id): Assets.getItem(id);
            case BagItem(id): Assets.getItem(id);
            case __D_Passive: null;
            case Consumable(id): Assets.getItem(id);
            case PreciousLoot(id): Assets.getItem(id);
            case Meta(id): Assets.getItem(id);
            case Perk(id): Assets.getItem(id);
            case Skin(id): Assets.getItem(id);
            case Head(id): Assets.getItem(id);
            case Aspect(id): Assets.getItem(id);
            case BossRushStatueUnlock(id): Assets.getItem(id);
        });
        var var207: String;
        var iKind3: tool.InventItemKind = i.kind;
        switch (iKind3) {
            case Weapon(v):
                var25 = v;
                var207 = v;
            case Active(v):
                var25 = v;
                var207 = v;
            case Talisman(v):
                var25 = v;
                var207 = v;
            case BagItem(v):
                var25 = v;
                var207 = v;
            case __D_Passive:
                var207 = null;
            case Consumable(v):
                var25 = v;
                var207 = v;
            case PreciousLoot(v):
                var25 = v;
                var207 = v;
            case Meta(v):
                var25 = v;
                var207 = v;
            case Perk(v):
                var25 = v;
                var207 = v;
            case Skin(v):
                var25 = v;
                var207 = v;
            case Head(v):
                var25 = v;
                var207 = v;
            case Aspect(v):
                var25 = v;
                var207 = v;
            case BossRushStatueUnlock(v):
                var25 = v;
                var207 = v;
        }
        var c: Int;
        var e: en.inter.ItemDrop;
        if (var207 == null) {
            var iKind4: tool.InventItemKind = i.kind;
            switch (iKind4) {
                case Weapon(v):
                    var25 = v;
                case Active(v):
                    var25 = v;
                case Talisman(v):
                    var25 = v;
                case BagItem(v):
                    var25 = v;
                case __D_Passive:
                    var25 = null;
                case Consumable(v):
                    var25 = v;
                case PreciousLoot(v):
                    var25 = v;
                case Meta(v):
                    var25 = v;
                case Perk(v):
                    var25 = v;
                case Skin(v):
                    var25 = v;
                case Head(v):
                    var25 = v;
                case Aspect(v):
                    var25 = v;
                case BossRushStatueUnlock(v):
                    var25 = v;
            }
            if (var25 == null) {
                c = 16757504;
            } else {
                c = switch (var25) {
                    case "BrutalityUp": Main.ME.options.getTierColor("Brutality");
                    case "SurvivalUp": Main.ME.options.getTierColor("Survival");
                    case "TacticUp": Main.ME.options.getTierColor("Tactic");
                    default: 16757504;
                }
            }
            e = new en.inter.ItemDrop(pr.Game.ME.curLevel, pr.Game.ME.hero.cx, pr.Game.ME.hero.cy, i, true, false);
            e.init();
            e.cancelVelocities();
            e.bump(0.0, -0.4, null);
        } else {
            switch (var207) {
                case "BrutalityUp", "SurvivalUp", "TacticUp":
                    pr.Game.ME.hero.applyItemPickEffect(pr.Game.ME.hero, i);
                default:
                    var iKind5: tool.InventItemKind = i.kind;
                    switch (iKind5) {
                        case Weapon(v):
                            var25 = v;
                        case Active(v):
                            var25 = v;
                        case Talisman(v):
                            var25 = v;
                        case BagItem(v):
                            var25 = v;
                        case __D_Passive:
                            var25 = null;
                        case Consumable(v):
                            var25 = v;
                        case PreciousLoot(v):
                            var25 = v;
                        case Meta(v):
                            var25 = v;
                        case Perk(v):
                            var25 = v;
                        case Skin(v):
                            var25 = v;
                        case Head(v):
                            var25 = v;
                        case Aspect(v):
                            var25 = v;
                        case BossRushStatueUnlock(v):
                            var25 = v;
                    }
                    if (var25 == null) {
                        c = 16757504;
                    } else {
                        c = switch (var25) {
                            case "BrutalityUp": Main.ME.options.getTierColor("Brutality");
                            case "SurvivalUp": Main.ME.options.getTierColor("Survival");
                            case "TacticUp": Main.ME.options.getTierColor("Tactic");
                            default: 16757504;
                        }
                    }
                    e = new en.inter.ItemDrop(pr.Game.ME.curLevel, pr.Game.ME.hero.cx, pr.Game.ME.hero.cy, i, true, false);
                    e.init();
                    e.cancelVelocities();
                    e.bump(0.0, -0.4, null);
            }
        }
    }

    public override function getCLID(): Int {
        return tool.vote.ChooseScroll.__clid;
    }
}
