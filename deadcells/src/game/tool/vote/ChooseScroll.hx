// This file has been completely decompiled.
package tool.vote;

import libs.data.GetText;
import libs.data.GetText.LocaleString;
import ui.LogManager;

class ChooseScroll extends tool.Cooldown.TwitchVote {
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
        var log: LogManager = pr.Game.ME.log;
        var langT: GetText = Lang.t;
        var str: String;
        var str2: String;
        var str3: String;
        var iKind: tool.InventItemKind = i.kind;
        switch (iKind) {
            case Weapon(_):
                var onlyName: String = i.getOnlyName(false);
                if (i.hasLevels()) {
                    str2 = (" " : LocaleString).add(i.getNameSuffix());
                } else {
                    str2 = "";
                }
                str = (onlyName : LocaleString).add(str2);
            case Active(_):
                var onlyName2: String = i.getOnlyName(false);
                if (i.hasLevels()) {
                    str3 = (" " : LocaleString).add(i.getNameSuffix());
                } else {
                    str3 = "";
                }
                str = (onlyName2 : LocaleString).add(str3);
            case Talisman(_):
                var onlyName3: String = i.getOnlyName(false);
                if (i.hasLevels()) {
                    str3 = (" " : LocaleString).add(i.getNameSuffix());
                } else {
                    str3 = "";
                }
                str = (onlyName3 : LocaleString).add(str3);
            case BagItem(_):
                var onlyName4: String = i.getOnlyName(false);
                if (i.hasLevels()) {
                    str3 = (" " : LocaleString).add(i.getNameSuffix());
                } else {
                    str3 = "";
                }
                str = (onlyName4 : LocaleString).add(str3);
            case __D_Passive:
                str = "";
            case Consumable(_):
                var onlyName5: String = i.getOnlyName(false);
                if (i.hasLevels()) {
                    str3 = (" " : LocaleString).add(i.getNameSuffix());
                } else {
                    str3 = "";
                }
                str = (onlyName5 : LocaleString).add(str3);
            case PreciousLoot(_):
                var onlyName6: String = i.getOnlyName(false);
                if (i.hasLevels()) {
                    str3 = (" " : LocaleString).add(i.getNameSuffix());
                } else {
                    str3 = "";
                }
                str = (onlyName6 : LocaleString).add(str3);
            case Meta(_):
                var onlyName7: String = i.getOnlyName(false);
                if (i.hasLevels()) {
                    str3 = (" " : LocaleString).add(i.getNameSuffix());
                } else {
                    str3 = "";
                }
                str = (onlyName7 : LocaleString).add(str3);
            case Perk(_):
                var onlyName8: String = i.getOnlyName(false);
                if (i.hasLevels()) {
                    str3 = (" " : LocaleString).add(i.getNameSuffix());
                } else {
                    str3 = "";
                }
                str = (onlyName8 : LocaleString).add(str3);
            case Skin(_):
                var onlyName9: String = i.getOnlyName(false);
                if (i.hasLevels()) {
                    str3 = (" " : LocaleString).add(i.getNameSuffix());
                } else {
                    str3 = "";
                }
                str = (onlyName9 : LocaleString).add(str3);
            case Head(_):
                var onlyName10: String = i.getOnlyName(false);
                if (i.hasLevels()) {
                    str3 = (" " : LocaleString).add(i.getNameSuffix());
                } else {
                    str3 = "";
                }
                str = (onlyName10 : LocaleString).add(str3);
            case Aspect(_):
                var onlyName11: String = i.getOnlyName(false);
                if (i.hasLevels()) {
                    str3 = (" " : LocaleString).add(i.getNameSuffix());
                } else {
                    str3 = "";
                }
                str = (onlyName11 : LocaleString).add(str3);
            case BossRushStatueUnlock(_):
                var onlyName12: String = i.getOnlyName(false);
                if (i.hasLevels()) {
                    str3 = (" " : LocaleString).add(i.getNameSuffix());
                } else {
                    str3 = "";
                }
                str = (onlyName12 : LocaleString).add(str3);
        }
        var n: Int = Std.int(100.0 * super.getVotePct("brut"));
        var n2: Int = Std.int(100.0 * super.getVotePct("tact"));
        var inlineL113: String = GetText.inlineL113(langT, "Vos spectateurs ont choisi : ::item:: (::b::% brutalité, ::t::% tactique et ::s::% survie)", { _item: str, _b: n, _t: n2, _s: Std.int(100.0 * super.getVotePct("surv")) });
        log.twitch(inlineL113, null, 11388623, switch (i.kind) {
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
        var str4: String;
        var iKind3: tool.InventItemKind = i.kind;
        switch (iKind3) {
            case Weapon(v):
                str3 = v;
                str4 = v;
            case Active(v):
                str3 = v;
                str4 = v;
            case Talisman(v):
                str3 = v;
                str4 = v;
            case BagItem(v):
                str3 = v;
                str4 = v;
            case __D_Passive:
                str4 = null;
            case Consumable(v):
                str3 = v;
                str4 = v;
            case PreciousLoot(v):
                str3 = v;
                str4 = v;
            case Meta(v):
                str3 = v;
                str4 = v;
            case Perk(v):
                str3 = v;
                str4 = v;
            case Skin(v):
                str3 = v;
                str4 = v;
            case Head(v):
                str3 = v;
                str4 = v;
            case Aspect(v):
                str3 = v;
                str4 = v;
            case BossRushStatueUnlock(v):
                str3 = v;
                str4 = v;
        }
        var c: Int;
        var e: en.inter.ItemDrop;
        if (str4 == null) {
            var iKind4: tool.InventItemKind = i.kind;
            switch (iKind4) {
                case Weapon(v):
                    str3 = v;
                case Active(v):
                    str3 = v;
                case Talisman(v):
                    str3 = v;
                case BagItem(v):
                    str3 = v;
                case __D_Passive:
                    str3 = null;
                case Consumable(v):
                    str3 = v;
                case PreciousLoot(v):
                    str3 = v;
                case Meta(v):
                    str3 = v;
                case Perk(v):
                    str3 = v;
                case Skin(v):
                    str3 = v;
                case Head(v):
                    str3 = v;
                case Aspect(v):
                    str3 = v;
                case BossRushStatueUnlock(v):
                    str3 = v;
            }
            if (str3 == null) {
                c = 16757504;
            } else {
                c = switch (str3) {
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
            switch (str4) {
                case "BrutalityUp", "SurvivalUp", "TacticUp":
                    pr.Game.ME.hero.applyItemPickEffect(pr.Game.ME.hero, i);
                default:
                    var iKind5: tool.InventItemKind = i.kind;
                    switch (iKind5) {
                        case Weapon(v):
                            str3 = v;
                        case Active(v):
                            str3 = v;
                        case Talisman(v):
                            str3 = v;
                        case BagItem(v):
                            str3 = v;
                        case __D_Passive:
                            str3 = null;
                        case Consumable(v):
                            str3 = v;
                        case PreciousLoot(v):
                            str3 = v;
                        case Meta(v):
                            str3 = v;
                        case Perk(v):
                            str3 = v;
                        case Skin(v):
                            str3 = v;
                        case Head(v):
                            str3 = v;
                        case Aspect(v):
                            str3 = v;
                        case BossRushStatueUnlock(v):
                            str3 = v;
                    }
                    if (str3 == null) {
                        c = 16757504;
                    } else {
                        c = switch (str3) {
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
}
