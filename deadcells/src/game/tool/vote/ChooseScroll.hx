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
        var var24: String;
        var var25: String = "";
        var var23: String = "";
        var var46: h2d.Tile = cast null;
        var c: Int;
        var e: en.inter.ItemDrop;
        var iKind5: tool.InventItemKind;
        super.onExpire();
        var b: Int = super.getVoteCount("brut");
        var t: Int = super.getVoteCount("tact");
        var s: Int = super.getVoteCount("surv");
        var k: String = (t < b && s < b ? "BrutalityUp" : (b < t && s < t ? "TacticUp" : (b < s && t < s ? "SurvivalUp" : (b == t && (s < b || !this.surv) ? "BTUp" : (b == s && (t < b || !this.tact) ? "BSUp" : (t == s && (b < t || !this.brut) ? "TSUp" : "AnyUp"))))));
        var i: tool.InventItem = tool.InventItem.fromItem(k, null);
        var log2: LogManager = pr.Game.ME.log;
        var langT: GetText = Lang.t;
        var iKind: tool.InventItemKind = i.kind;
        switch (iKind) {
            case Weapon(_):
                var onlyName: String = i.getOnlyName(false);
                if (i.hasLevels()) {
                    var24 = (" " : LocaleString).add(i.getNameSuffix());
                } else {
                    var24 = "";
                }
                var25 = (onlyName : LocaleString).add(var24);
                var23 = var25;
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
        var iKind2: tool.InventItemKind = i.kind;
        switch (iKind2) {
            case Weapon(enumParam309):
                var46 = Assets.getItem(enumParam309);
            case Active(enumParam310):
                var46 = Assets.getItem(enumParam310);
            case Talisman(enumParam311):
                var46 = Assets.getItem(enumParam311);
            case BagItem(enumParam312):
                var46 = Assets.getItem(enumParam312);
            case __D_Passive:
                var46 = null;
            case Consumable(enumParam313):
                var46 = Assets.getItem(enumParam313);
            case PreciousLoot(enumParam314):
                var46 = Assets.getItem(enumParam314);
            case Meta(enumParam315):
                var46 = Assets.getItem(enumParam315);
            case Perk(enumParam316):
                var46 = Assets.getItem(enumParam316);
            case Skin(enumParam317):
                var46 = Assets.getItem(enumParam317);
            case Head(enumParam318):
                var46 = Assets.getItem(enumParam318);
            case Aspect(enumParam319):
                var46 = Assets.getItem(enumParam319);
            case BossRushStatueUnlock(enumParam320):
                var46 = Assets.getItem(enumParam320);
        }
        var var207: String = null;
        log2.twitch(var181, null, 11388623, var46);
        var iKind3: tool.InventItemKind = i.kind;
        switch (iKind3) {
            case Weapon(var211):
                var25 = var211;
                var207 = var211;
            case Active(var212):
                var25 = var212;
                var207 = var212;
            case Talisman(var213):
                var25 = var213;
                var207 = var213;
            case BagItem(var214):
                var25 = var214;
                var207 = var214;
            case __D_Passive:
                var207 = null;
            case Consumable(var216):
                var25 = var216;
                var207 = var216;
            case PreciousLoot(var217):
                var25 = var217;
                var207 = var217;
            case Meta(var218):
                var25 = var218;
                var207 = var218;
            case Perk(var219):
                var25 = var219;
                var207 = var219;
            case Skin(var220):
                var25 = var220;
                var207 = var220;
            case Head(var221):
                var25 = var221;
                var207 = var221;
            case Aspect(var222):
                var25 = var222;
                var207 = var222;
            case BossRushStatueUnlock(var223):
                var25 = var223;
                var207 = var223;
        }
        if (var207 == null) {
            var iKind4: tool.InventItemKind = i.kind;
            switch (iKind4) {
                case Weapon(enumParam321):
                    var25 = enumParam321;
                case Active(enumParam322):
                    var25 = enumParam322;
                case Talisman(enumParam323):
                    var25 = enumParam323;
                case BagItem(enumParam324):
                    var25 = enumParam324;
                case __D_Passive:
                    var25 = null;
                case Consumable(enumParam325):
                    var25 = enumParam325;
                case PreciousLoot(enumParam326):
                    var25 = enumParam326;
                case Meta(enumParam327):
                    var25 = enumParam327;
                case Perk(enumParam328):
                    var25 = enumParam328;
                case Skin(enumParam329):
                    var25 = enumParam329;
                case Head(enumParam330):
                    var25 = enumParam330;
                case Aspect(enumParam331):
                    var25 = enumParam331;
                case BossRushStatueUnlock(enumParam332):
                    var25 = enumParam332;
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
                    iKind5 = i.kind;
                    switch (iKind5) {
                        case Weapon(enumParam333):
                            var25 = enumParam333;
                        case Active(enumParam334):
                            var25 = enumParam334;
                        case Talisman(enumParam335):
                            var25 = enumParam335;
                        case BagItem(enumParam336):
                            var25 = enumParam336;
                        case __D_Passive:
                            var25 = null;
                        case Consumable(enumParam337):
                            var25 = enumParam337;
                        case PreciousLoot(enumParam338):
                            var25 = enumParam338;
                        case Meta(enumParam339):
                            var25 = enumParam339;
                        case Perk(enumParam340):
                            var25 = enumParam340;
                        case Skin(enumParam341):
                            var25 = enumParam341;
                        case Head(enumParam342):
                            var25 = enumParam342;
                        case Aspect(enumParam343):
                            var25 = enumParam343;
                        case BossRushStatueUnlock(enumParam344):
                            var25 = enumParam344;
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
