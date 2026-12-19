// This file has been completely decompiled.
import achievements.EAchievement;
import level.GameplayMod;
import libs.data.GetText;
import libs.data.GetText.LocaleString;
import steam.Api;
import steam.UID.UID;
import steam.ugc.Item;
import steam.ugc.Query;
import steam.ugc.Query.Result;

enum __ClosureCtx_5521 {
    Ctx(arg0: GetText, arg1: Array<Dynamic>);
}

class Lang {
    public static var LANG: String = "??";
    public static var FONT_USED: String = "classic";
    public static var FONTS_COMPATIBILITY: Array<{ var chars: String; var fonts: Array<String>; }> = [{chars: "latin", fonts: ["classic", "legacy", "arial", "adys", "avril", "monoUbuntu"]}, {chars: "cyrillic", fonts: ["classic", "arial", "adys"]}, {chars: "schinese", fonts: ["classic"]}, {chars: "korean", fonts: ["classic"]}, {chars: "tchinese", fonts: ["classic"]}, {chars: "japanese", fonts: ["classic"]}, {chars: "langs", fonts: ["classic"]}, {chars: "numbers", fonts: ["hotline", "sts"]}];
    public static var CUSTOM_FONTS: Array<Dynamic> = ["avril", "hotline", "sts", "monoUbuntu"];
    public static var LANGS: Array<{ var chars: String; var codes: Array<String>; var id: String; var isMod: Bool; var mo: String; var name: String; var src: String; }> = [{id: "en", name: "English", src: null, codes: ["en-us", "en-gb", "en"], chars: "latin", mo: null, isMod: false}, {id: "fr", name: "Français", src: null, codes: ["fr-fr", "fr-ca", "fr"], chars: "latin", mo: null, isMod: false}, {id: "de", name: "Deutsch", src: null, codes: ["de-de", "de"], chars: "latin", mo: null, isMod: false}, {id: "es-es", name: "Español", src: null, codes: ["es-es"], chars: "latin", mo: null, isMod: false}, {id: "es", name: "Español (América Latina)", src: null, codes: ["es-la", "es-419", "es"], chars: "latin", mo: null, isMod: false}, {id: "pl", name: "Polski", src: null, codes: ["pl-pl", "pl"], chars: "latin", mo: null, isMod: false}, {id: "it", name: "Italiano", src: null, codes: ["it-it", "it"], chars: "latin", mo: null, isMod: false}, {id: "ru", name: "Русский", src: null, codes: ["ru-ru", "ru"], chars: "cyrillic", mo: null, isMod: false}, {id: "pt", name: "Português", src: null, codes: ["pt-br", "pt-pt", "pt"], chars: "latin", mo: null, isMod: false}, {id: "tr", name: "Türkçe", src: null, codes: ["tr-tr", "tr"], chars: "latin", mo: null, isMod: false}, {id: "zh", name: "简体中文", src: null, codes: ["zh-cn", "zh-hans"], chars: "schinese", mo: null, isMod: false}, {id: "ko", name: "한국어", src: null, codes: ["ko-kr", "ko"], chars: "korean", mo: null, isMod: false}, {id: "zh-tw", name: "繁體中文", src: null, codes: ["zh-tw", "zh-hant", "zh"], chars: "tchinese", mo: null, isMod: false}, {id: "ja", name: "日本語", src: null, codes: ["ja", "jp"], chars: "japanese", mo: null, isMod: false}];
    public static var CHARS: Array<String> = ["latin", "cyrillic", "schinese", "korean", "tchinese", "japanese"];
    public static var t: GetText;
    public static var checkDone: Bool = false;
    public static var initDone: Bool = false;
    public static var waitingInstall: String;
    public static var NBSP: String = " ";

    public static function sprTime(seconds: Float, withMs: Bool = false, long: Bool = false): String {
        var s: Int = Std.int(seconds);
        var timeT: String = "";
        if (Math.floor(s / 3600.0) > 0) {
            timeT += Math.floor(s / 3600.0) + (long ? "h " : ":");
        }
        if (Math.floor(s % 3600 / 60.0) > 0 || Math.floor(s / 3600.0) > 0) {
            var var16: Dynamic = Math.floor(s % 3600 / 60.0);
            var var17: Null<Int> = 2;
            if (var17 == null) {
                var17 = 2;
            }
            var var49: String = Std.string(var16);
            while (true) {
                if (var49.length >= cast(var17, Int)) {
                    break;
                }
                var49 = "0" + var49;
            }
            timeT += var49 + (long ? "m " : ":");
        }
        var var62: Dynamic = Math.floor((s % 3600 : Int) % 60);
        var var64: Null<Int> = 2;
        if (var64 == null) {
            var64 = 2;
        }
        var var67: String = Std.string(var62);
        while (true) {
            if (var67.length >= cast(var64, Int)) {
                break;
            }
            var67 = "0" + var67;
        }
        timeT += var67 + (long ? "s " : ".");
        if (withMs) {
            var var19: Dynamic = Std.int((seconds - s) * 1000.0);
            var var81: Null<Int> = 3;
            if (var81 == null) {
                var81 = 2;
            }
            var var83: String = Std.string(var19);
            while (true) {
                if (var83.length >= cast(var81, Int)) {
                    break;
                }
                var83 = "0" + var83;
            }
            timeT += var83 + (long ? "ms " : "");
        }
        return timeT;
    }

    public static function dTime(seconds: Float): String {
        var s: Int = Std.int(seconds);
        var h: Int = Math.floor(s / 3600.0);
        var m: Int = Math.floor(s % 3600 / 60.0);
        var var27: Float = (s % 3600 : Int) % 60;
        s = Math.floor(var27);
        var ms: Int = Std.int((seconds - Std.int(seconds)) * 1000.0);
        var out: String = "";
        var var10: Null<Int> = 2;
        if (var10 == null) {
            var10 = 2;
        }
        var var12: String = Std.string(m);
        while (true) {
            if (var12.length >= cast(var10, Int)) {
                break;
            }
            var12 = "0" + var12;
        }
        out = out + var12 + ":";
        var var38: Null<Int> = 2;
        if (var38 == null) {
            var38 = 2;
        }
        var var41: String = Std.string(s);
        while (true) {
            if (var41.length >= cast(var38, Int)) {
                break;
            }
            var41 = "0" + var41;
        }
        out = out + var41;
        var var48: Null<Int> = 2;
        if (var48 == null) {
            var48 = 2;
        }
        var var51: String = Std.string(s);
        while (true) {
            if (var51.length >= cast(var48, Int)) {
                break;
            }
            var51 = "0" + var51;
        }
        out = out + var51;
        return out;
    }

    public static function ftime(seconds: Float, long: Null<Bool> = false, withMs: Null<Bool> = false): String {
        var s: Int = Std.int(seconds);
        var h: Int = Math.floor(s / 3600.0);
        var m: Int = Math.floor(s % 3600 / 60.0);
        var var39: Float = (s % 3600 : Int) % 60;
        s = Math.floor(var39);
        var ms: Int = Std.int((seconds - Std.int(seconds)) * 1000.0);
        if (!cast(long, Bool)) {
            if (h == 0 && m == 0) {
                var langT: GetText;
                var var15: Null<Int>;
                if (cast(withMs, Bool)) {
                    langT = Lang.t;
                    var15 = 3;
                    if (var15 == null) {
                        var15 = 2;
                    }
                } else {
                    return GetText.inlineL113(Lang.t, "::s::s", { _s: s });
                }
                var var17: String;
                var17 = Std.string(ms);
                while (true) {
                    if (var17.length >= cast(var15, Int)) {
                        break;
                    }
                    var17 = "0" + var17;
                }
                return GetText.inlineL113(langT, "::s::s ::ms::ms", { _s: s, _ms: var17 });
            }
            if (h == 0) {
                if (cast(withMs, Bool)) {
                    var langT2: GetText;
                    langT2 = Lang.t;
                    var var63: Null<Int>;
                    var63 = 3;
                    if (var63 == null) {
                        var63 = 2;
                    }
                    var var67: String;
                    var67 = Std.string(ms);
                    while (true) {
                        if (var67.length >= cast(var63, Int)) {
                            break;
                        }
                        var67 = "0" + var67;
                    }
                    return GetText.inlineL113(langT2, "::m::m ::s::s ::ms::ms", { _m: m, _s: s, _ms: var67 });
                }
                var langT3: GetText;
                langT3 = Lang.t;
                var var77: String;
                var77 = Std.string(s);
                while (var77.length < 2) {
                    var77 = "0" + var77;
                }
                return GetText.inlineL113(langT3, "::m::m ::s::s", { _m: m, _s: var77 });
            }
            if (cast(withMs, Bool)) {
                var langT4: GetText;
                langT4 = Lang.t;
                var var88: String;
                var88 = Std.string(m);
                while (var88.length < 2) {
                    var88 = "0" + var88;
                }
                var var20: String;
                var20 = Std.string(s);
                while (var20.length < 2) {
                    var20 = "0" + var20;
                }
                var var100: Null<Int>;
                var100 = 3;
                if (var100 == null) {
                    var100 = 2;
                }
                var var26: String;
                var26 = Std.string(ms);
                while (true) {
                    if (var26.length >= cast(var100, Int)) {
                        break;
                    }
                    var26 = "0" + var26;
                }
                return GetText.inlineL113(langT4, "::h::h ::m::m ::s::s ::ms::ms", { _h: h, _m: var88, _s: var20, _ms: var26 });
            }
            var langT5: GetText = Lang.t;
            var var112: String = Std.string(m);
            while (var112.length < 2) {
                var112 = "0" + var112;
            }
            var var119: String = Std.string(s);
            while (var119.length < 2) {
                var119 = "0" + var119;
            }
            return GetText.inlineL113(langT5, "::h::h ::m::m ::s::s", { _h: h, _m: var112, _s: var119 });
        }
        if (h == 0 && m == 0) {
            var langT6: GetText;
            var var132: Null<Int>;
            if (cast(withMs, Bool)) {
                langT6 = Lang.t;
                var132 = 3;
                if (var132 == null) {
                    var132 = 2;
                }
            } else {
                return GetText.inlineL113(Lang.t, "::s:: seconde(s)", { _s: s });
            }
            var var136: String;
            var136 = Std.string(ms);
            while (true) {
                if (var136.length >= cast(var132, Int)) {
                    break;
                }
                var136 = "0" + var136;
            }
            return GetText.inlineL113(langT6, "::s:: seconde(s) ::ms:: milliseconde(s)", { _s: s, _ms: var136 });
        }
        if (h == 0) {
            if (cast(withMs, Bool)) {
                var langT7: GetText;
                langT7 = Lang.t;
                var var154: String;
                var154 = Std.string(s);
                while (var154.length < 2) {
                    var154 = "0" + var154;
                }
                var var161: Null<Int>;
                var161 = 3;
                if (var161 == null) {
                    var161 = 2;
                }
                var var165: String;
                var165 = Std.string(ms);
                while (true) {
                    if (var165.length >= cast(var161, Int)) {
                        break;
                    }
                    var165 = "0" + var165;
                }
                return GetText.inlineL113(langT7, "::m:: minute(s) ::s:: seconde(s) ::ms:: milliseconde(s)", { _m: m, _s: var154, _ms: var165 });
            }
            var langT8: GetText;
            langT8 = Lang.t;
            var var175: String;
            var175 = Std.string(s);
            while (var175.length < 2) {
                var175 = "0" + var175;
            }
            return GetText.inlineL113(langT8, "::m:: minute(s) ::s:: seconde(s)", { _m: m, _s: var175 });
        }
        if (cast(withMs, Bool)) {
            var langT9: GetText;
            langT9 = Lang.t;
            var var187: String;
            var187 = Std.string(m);
            while (var187.length < 2) {
                var187 = "0" + var187;
            }
            var var194: String;
            var194 = Std.string(s);
            while (var194.length < 2) {
                var194 = "0" + var194;
            }
            var var201: Null<Int>;
            var201 = 3;
            if (var201 == null) {
                var201 = 2;
            }
            var var205: String;
            var205 = Std.string(ms);
            while (true) {
                if (var205.length >= cast(var201, Int)) {
                    break;
                }
                var205 = "0" + var205;
            }
            return GetText.inlineL113(langT9, "::h:: heure(s) ::m:: minute(s) ::s:: seconde(s) ::ms:: milliseconde(s)", { _h: h, _m: var187, _s: var194, _ms: var205 });
        }
        var langT10: GetText = Lang.t;
        var var216: String = Std.string(m);
        while (var216.length < 2) {
            var216 = "0" + var216;
        }
        var var223: String = Std.string(s);
        while (var223.length < 2) {
            var223 = "0" + var223;
        }
        return GetText.inlineL113(langT10, "::h:: heure(s) ::m:: minute(s) ::s:: seconde(s)", { _h: h, _m: var216, _s: var223 });
    }

    public static function getCustomPresetName(id: CGPreset): String {
        switch (id) {
            case SpeedRun:
                return GetText.inlineL113(Lang.t, "Speed Run", null);
            case FullBrut:
                return GetText.inlineL113(Lang.t, "J'aime la Brutalité", null);
            case FullTact:
                return GetText.inlineL113(Lang.t, "J'aime la Tactique", null);
            case FullSurv:
                return GetText.inlineL113(Lang.t, "J'aime la Survie", null);
            case FullCaC:
                return GetText.inlineL113(Lang.t, "Au plus près du danger", null);
            case FullDistance:
                return GetText.inlineL113(Lang.t, "Chasseur prudent", null);
            case GlassNinja:
                return GetText.inlineL113(Lang.t, "Un coup, un mort (la vôtre)", null);
            case Megafection:
                return GetText.inlineL113(Lang.t, "Maladie foudroyante", null);
            case FireAndFlame:
                return GetText.inlineL113(Lang.t, "Tout feu tout flamme !", null);
            case CustomPreset1:
                return GetText.inlineL113(Lang.t, "Présélection personnalisée ::index::", { _index: 1 });
            case CustomPreset2:
                return GetText.inlineL113(Lang.t, "Présélection personnalisée ::index::", { _index: 2 });
            case CustomPreset3:
                return GetText.inlineL113(Lang.t, "Présélection personnalisée ::index::", { _index: 3 });
            case CustomPreset4:
                return GetText.inlineL113(Lang.t, "Présélection personnalisée ::index::", { _index: 4 });
            case CustomPreset5:
                return GetText.inlineL113(Lang.t, "Présélection personnalisée ::index::", { _index: 5 });
            case CustomPreset6:
                return GetText.inlineL113(Lang.t, "Présélection personnalisée ::index::", { _index: 6 });
            case CustomPreset7:
                return GetText.inlineL113(Lang.t, "Présélection personnalisée ::index::", { _index: 7 });
            case CustomPreset8:
                return GetText.inlineL113(Lang.t, "Présélection personnalisée ::index::", { _index: 8 });
            case CustomPreset9:
                return GetText.inlineL113(Lang.t, "Présélection personnalisée ::index::", { _index: 9 });
            case CustomPreset10:
                return GetText.inlineL113(Lang.t, "Présélection personnalisée ::index::", { _index: 10 });
            default:
                return null;
        }
    }

    public static function getAchievementDesc(id: EAchievement): String {
        switch (id) {
            case BIOME_REACHED_COURTYARD:
                return GetText.inlineL113(Lang.t, "Vous avez atteint la Promenade des Condamnés pour la première fois !", null);
            case BIOME_REACHED_PRISONROOF:
                return GetText.inlineL113(Lang.t, "Vous avez atteint les Toits de la Prison pour la première fois !", null);
            case BIOME_REACHED_BRIDGE:
                return GetText.inlineL113(Lang.t, "Vous avez atteint le Pont Noir pour la première fois !", null);
            case BIOME_REACHED_OSSUARY:
                return GetText.inlineL113(Lang.t, "Vous avez atteint le Charnier pour la première fois !", null);
            case BIOME_REACHED_PRISONDEPTH:
                return GetText.inlineL113(Lang.t, "Vous avez atteint les Profondeurs de la Prison pour la première fois !", null);
            case BIOME_REACHED_SEWERS:
                return GetText.inlineL113(Lang.t, "Vous avez atteint les Egouts Toxiques pour la première fois !", null);
            case BIOME_REACHED_SEWERSDEPTH:
                return GetText.inlineL113(Lang.t, "Vous avez atteint l'Ancien Réseau d'Egouts pour la première fois !", null);
            case BIOME_REACHED_STILTVILLAGE:
                return GetText.inlineL113(Lang.t, "Vous avez atteint le Gué des Brumes pour la première fois !", null);
            case BIOME_REACHED_CEMETERY:
                return GetText.inlineL113(Lang.t, "Vous avez atteint le Cimetière du Val pour la première fois !", null);
            case BIOME_REACHED_CRYPT:
                return GetText.inlineL113(Lang.t, "Vous avez atteint le Sépulcre Oublié pour la première fois !", null);
            case BIOME_REACHED_CLOCKTOWER:
                return GetText.inlineL113(Lang.t, "Vous avez atteint la Tour de l'Horloge pour la première fois !", null);
            case BIOME_REACHED_TOPCLOCKTOWER:
                return GetText.inlineL113(Lang.t, "Vous avez atteint la Salle de l'Horloge pour la première fois !", null);
            case BIOME_REACHED_ANCIENTTEMPLE:
                return GetText.inlineL113(Lang.t, "Vous avez atteint le Temple Ancien pour la première fois !", null);
            case BIOME_REACHED_CASTLE:
                return GetText.inlineL113(Lang.t, "Vous avez atteint le Château pour la première fois !", null);
            case BIOME_REACHED_THRONE:
                return GetText.inlineL113(Lang.t, "Vous avez atteint le Trône pour la première fois !", null);
            case EXPLO_GETRUNE_VINE:
                return GetText.inlineL113(Lang.t, "Vous avez absorbé la Rune des Vignes !", null);
            case EXPLO_GETRUNE_SCORING:
                return GetText.inlineL113(Lang.t, "Vous avez absorbé la Rune du Challenger !", null);
            case EXPLO_GETRUNE_TELEPORT:
                return GetText.inlineL113(Lang.t, "Vous avez absorbé la Rune de Téléportation !", null);
            case EXPLO_GETRUNE_BREAKGROUND:
                return GetText.inlineL113(Lang.t, "Vous avez absorbé la Rune du Bélier !", null);
            case EXPLO_GETRUNE_WALLGRAB:
                return GetText.inlineL113(Lang.t, "Vous avez absorbé la Rune de l'Araignée !", null);
            case EXPLO_FIRST_TIMEDDOOR:
                return GetText.inlineL113(Lang.t, "Vous avez ouvert votre première porte minutée !", null);
            case EXPLO_FIRST_RIFTCHALLENGE:
                return GetText.inlineL113(Lang.t, "Vous avez réussi une Faille de Défi !", null);
            case EXPLO_FIRST_SECRETZONE:
                return GetText.inlineL113(Lang.t, "Vous avez trouvé votre première zone secrète !", null);
            case FEAT_KILLWITH_ELEVATOR:
                return GetText.inlineL113(Lang.t, "Tuer un ennemi avec un ascenseur.", null);
            case FEAT_KILLYOURSELF_ELEVATOR:
                return GetText.inlineL113(Lang.t, "Se suicider avec un ascenseur.", null);
            case FEAT_KILLYOURSELF_NOPE:
                return GetText.inlineL113(Lang.t, "Vous avez déjoué la mort !", null);
            case FEAT_DEATH_LOST_100_CELLS:
                return GetText.inlineL113(Lang.t, "Vous êtes mort avec au moins 100 cellules sur vous.", null);
            case FEAT_DIVE_SPIKES:
                return GetText.inlineL113(Lang.t, "Faire une attaque plongeante... et atterrir dans des piques mortelles !", null);
            case FEAT_ENDGAME_STARTWEAPON:
                return GetText.inlineL113(Lang.t, "Vous avez terminé le jeu avec l'épée, l'arc, ou le bouclier de départ.", null);
            case FEAT_SURVIVE_CURSE:
                return GetText.inlineL113(Lang.t, "Être maudit... et y survivre !", null);
            case FEAT_COMPLETE_1_DAILYRUN:
                return GetText.inlineL113(Lang.t, "Vous avez terminé un défi quotidien, bravo !", null);
            case FIGHT_BEAT_100_ELITES:
                return GetText.inlineL113(Lang.t, "Vous avez triomphé de près de 100 monstres élites !", null);
            case FIGHT_BEAT_BEHEMOTH:
                return GetText.inlineL113(Lang.t, "Vous avez battu \"Le Concierge\" !", null);
            case FIGHT_BEAT_BEHOLDER:
                return GetText.inlineL113(Lang.t, "Vous avez battu \"Conjonctivius\" !", null);
            case FIGHT_BEAT_BERSERK:
                return GetText.inlineL113(Lang.t, "Vous avez battu la Gardienne du Temps !", null);
            case FIGHT_BEAT_KINGSHAND:
                return GetText.inlineL113(Lang.t, "Vous avez battu la Main du Roi !", null);
            case FIGHT_BEAT_BEHEMOTH_NODAMAGE:
                return GetText.inlineL113(Lang.t, "Vous avez vaincu \"Le Concierge\" sans prendre le moindre coup !", null);
            case FIGHT_BEAT_BEHOLDER_NODAMAGE:
                return GetText.inlineL113(Lang.t, "Vous avez vaincu \"Conjonctivius\" sans prendre le moindre coup !", null);
            case FIGHT_BEAT_BERSERK_NODAMAGE:
                return GetText.inlineL113(Lang.t, "Vous avez battu la Gardienne du Temps sans prendre le moindre coup !", null);
            case FIGHT_BEAT_KINGSHAND_NODAMAGE:
                return GetText.inlineL113(Lang.t, "Vous avez battu La Main du Roi sans prendre le moindre coup !", null);
            case EQUIP_UNLOCK_10_WEAPONS:
                return GetText.inlineL113(Lang.t, "Vous avez débloqué 10 armes !", null);
            case EQUIP_UNLOCK_10_ACTIVES:
                return GetText.inlineL113(Lang.t, "Vous avez débloqué 10 actifs !", null);
            case EQUIP_ENDGAME_YOLO:
                return GetText.inlineL113(Lang.t, "Vous avez terminé le jeu avec \"l'Ygdar Orus Li Ox\" en votre possession !", null);
            case EQUIP_ENDGAME_CURSEDSWORD:
                return GetText.inlineL113(Lang.t, "Vous avez terminé le jeu avec l'Épée Maudite en votre possession !", null);
            case EXPLO_GETBOSSRUNE_FIRST:
                return GetText.inlineL113(Lang.t, "Vous avez absorbé votre première Cellule Souche de Boss !", null);
            case EXPLO_GETBOSSRUNE_SECOND:
                return GetText.inlineL113(Lang.t, "Vous avez absorbé votre deuxième Cellule Souche de Boss !", null);
            case EXPLO_GETBOSSRUNE_THIRD:
                return GetText.inlineL113(Lang.t, "Vous avez absorbé votre troisième Cellule Souche de Boss !", null);
            case EXPLO_GETBOSSRUNE_FOURTH:
                return GetText.inlineL113(Lang.t, "Vous avez absorbé votre quatrième Cellule Souche de Boss", null);
            case FEAT_ENDGAME_BOSSRUNE_1:
                return GetText.inlineL113(Lang.t, "Vous avez terminé le jeu avec une Cellule Souche de Boss d'inoculée !", null);
            case FEAT_ENDGAME_BOSSRUNE_2:
                return GetText.inlineL113(Lang.t, "Vous avez terminé le jeu avec deux Cellules Souches de Boss d'inoculées !", null);
            case FEAT_ENDGAME_BOSSRUNE_3:
                return GetText.inlineL113(Lang.t, "Vous avez terminé le jeu avec trois Cellules Souches de Boss d'inoculées !", null);
            case FEAT_ENDGAME_BOSSRUNE_4:
                return GetText.inlineL113(Lang.t, "Vous avez terminé le jeu avec quatre Cellules Souches de Boss d'inoculées", null);
            case BIOME_REACHED_BEHOLDERPIT:
                return GetText.inlineL113(Lang.t, "Vous avez atteint la Crypte Nauséabonde pour la première fois !", null);
            case EXPLO_GETBOSSRUNE_FIFTH:
                return GetText.inlineL113(Lang.t, "Vous avez absorbé votre cinquième Cellule Souche de Boss", null);
            case FIGHT_BEAT_GIANT:
                return GetText.inlineL113(Lang.t, "Vous avez battu Gigantus !", null);
            case FIGHT_BEAT_COLLECTOR:
                return GetText.inlineL113(Lang.t, "Vous avez battu le Collector !", null);
            case BIOME_REACHED_CAVERN:
                return GetText.inlineL113(Lang.t, "Vous avez atteint la Caverne pour la première fois !", null);
            case BIOME_REACHED_ASTROLAB:
                return GetText.inlineL113(Lang.t, "Vous avez atteint l'Astrolab pour la première fois !", null);
            case BIOME_REACHED_GIANT:
                return GetText.inlineL113(Lang.t, "Vous avez atteint le Repaire du Gardien pour la première fois !", null);
            case BIOME_REACHED_OBSERVATORY:
                return GetText.inlineL113(Lang.t, "Vous avez atteint l'Observatoire pour la première fois !", null);
            case FEAT_ENDGAME_BOSSRUNE_5:
                return GetText.inlineL113(Lang.t, "Vous avez terminé le jeu avec cinq Cellules Souches de Boss d'inoculées", null);
            case FIGHT_BEAT_GIANT_NODAMAGE:
                return GetText.inlineL113(Lang.t, "Vous avez vaincu Gigantus sans prendre le moindre coup !", null);
            case FIGHT_BEAT_COLLECTOR_NODAMAGE:
                return GetText.inlineL113(Lang.t, "Vous avez vaincu le Collecteur sans prendre le moindre coup !", null);
            case FIGHT_BEAT_MAMATICK:
                return GetText.inlineL113(Lang.t, "Vous avez vaincu Maman Tique !", null);
            case FIGHT_BEAT_MAMATICK_NODAMAGE:
                return GetText.inlineL113(Lang.t, "Vous avez vaincu Maman Tique sans prendre le moindre coup !", null);
            case FEAT_ENDGAME_NOKILL_MUSHROOM_BOI:
                return GetText.inlineL113(Lang.t, "Vous avez terminé le jeu sans sacrifier le Compagnon Champignon une seule fois !", null);
            case FEAT_EXPLODE_MUSHROOM_BOI:
                return GetText.inlineL113(Lang.t, "Sacrifier le Compagnon Champignon.", null);
            case FEAT_SACRIFICE_MUSHROOM_BOI:
                return GetText.inlineL113(Lang.t, "Apaiser la colère de Maman Tique.", null);
            case FEAT_PRISON_NOBREAK_DOOR:
                return GetText.inlineL113(Lang.t, "Terminer le premier niveau sans briser de porte.", null);
            case BIOME_REACHED_GREENHOUSE:
                return GetText.inlineL113(Lang.t, "Vous avez atteint la Serre pour la première fois !", null);
            case BIOME_REACHED_SWAMP:
                return GetText.inlineL113(Lang.t, "Vous avez atteint le Marais des Fugitifs pour la première fois !", null);
            case BIOME_REACHED_SWAMPHEART:
                return GetText.inlineL113(Lang.t, "Vous avez atteint la Tanière pour la première fois !", null);
            case BIOME_REACHED_PRISONCORRUPT:
                return GetText.inlineL113(Lang.t, "Vous avez atteint la Prison Corrompue pour la première fois !", null);
            case BIOME_REACHED_DISTILLERY:
                return GetText.inlineL113(Lang.t, "Vous avez atteint la Distillerie pour la première fois !", null);
            case FEAT_FINISHLEVEL_NOLAUNCHER:
                return GetText.inlineL113(Lang.t, "Vous avez terminé la Distillerie sans utiliser le Lance-Tonneaux !", null);
            case FEAT_KILLWITH_BARREL:
                return GetText.inlineL113(Lang.t, "Vous avez tué un Travailleur Infecté avec son propre tonneau !", null);
            case BIOME_REACHED_GARDENER:
                return GetText.inlineL113(Lang.t, "Vous avez atteint le Jardin Royal pour la première fois !", null);
            case BIOME_REACHED_CLIFF:
                return GetText.inlineL113(Lang.t, "Vous avez atteint la Falaise pour la première fois !", null);
            case BIOME_REACHED_TUMULUS:
                return GetText.inlineL113(Lang.t, "Vous avez atteint le Tumulus pour la première fois !", null);
            case FIGHT_BEAT_GARDENER_NOBOUNCE:
                return GetText.inlineL113(Lang.t, "Vous avez vaincu le Jardinier sans utiliser de champignon !", null);
            case FIGHT_BEAT_GARDENER:
                return GetText.inlineL113(Lang.t, "Vous avez vaincu le Jardinier !", null);
            case FIGHT_BEAT_GARDENER_NODAMAGE:
                return GetText.inlineL113(Lang.t, "Vous avez vaincu le Jardinier sans prendre le moindre coup !", null);
            case FEAT_NECROMANT_REVIVE_3_MOBS:
                return GetText.inlineL113(Lang.t, "Vous avez laissé le Necromant ressusciter 3 ennemis", null);
            case FEAT_FLYINGSWORD_JEALOUSY:
                return GetText.inlineL113(Lang.t, "Sacrifier un pet avec l'épée volante", null);
            case FEAT_LIGHTNING_WATER_KILL:
                return GetText.inlineL113(Lang.t, "Tuer un ennemi par électrocution dans l'eau", null);
            case FEAT_COMBO_SICKLES:
                return GetText.inlineL113(Lang.t, "Vous avez fait un combo avec les serpes", null);
            case FEAT_PENDULO_TRAP_KILL:
                return GetText.inlineL113(Lang.t, "Vous avez tué un ennemi grâce à un piège", null);
            case FEAT_COSTUME_REQUIRED:
                return GetText.inlineL113(Lang.t, "Vous vous êtes bien sapés", null);
            case BIOME_REACHED_SHIPWRECK:
                return GetText.inlineL113(Lang.t, "Reach the Shipwreck for the first time! || Achievement desc", null);
            case BIOME_REACHED_LIGHTHOUSE:
                return GetText.inlineL113(Lang.t, "Reach the Lighthouse for the first time!", null);
            case BIOME_REACHED_QUEENARENA:
                return GetText.inlineL113(Lang.t, "Reach the Crown for the first time!", null);
            case FIGHT_BEAT_QUEEN:
                return GetText.inlineL113(Lang.t, "You beat the Queen!", null);
            case FIGHT_BEAT_QUEEN_NODAMAGE:
                return GetText.inlineL113(Lang.t, "You beat the Queen without taking a single hit!", null);
            case FIGHT_BEAT_QUEEN_FALL:
                return GetText.inlineL113(Lang.t, "Beat the Queen by pushing her into the void", null);
            case FIGHT_BEAT_QUEEN_CARDS:
                return GetText.inlineL113(Lang.t, "Beat the Queen with the Killing Deck", null);
            case FIGHT_BEAT_QUEEN_COSTUME:
                return GetText.inlineL113(Lang.t, "Beat the Queen with a Queen outfit", null);
            case FEAT_STAPHY_EVOLVE:
                return GetText.inlineL113(Lang.t, "Get the Leghugger to evolve", null);
            case FEAT_KILL_PIRATE_CANNON:
                return GetText.inlineL113(Lang.t, "Kill a Pirate Captain with the Scavenged Bombard", null);
            case FEAT_WRECKINGBALL_STRIKE:
                return GetText.inlineL113(Lang.t, "Kill five enemies with a single throw and recall of the Wrecking Ball", null);
            case FEAT_HANDHOOK_SPIKES:
                return GetText.inlineL113(Lang.t, "Throw an enemy into spikes using the Hand Hook", null);
            case FEAT_SHARK_WATER:
                return GetText.inlineL113(Lang.t, "Help the shark get back to the water", null);
            case FEAT_SERVANT_COSTUME:
                return GetText.inlineL113(Lang.t, "Finish the Lighthouse while wearing a Servant outfit", null);
            case FEAT_TWO_PETS:
                return GetText.inlineL113(Lang.t, "Have 2 pets active at the same time", null);
            case FEAT_STAPHY_KILL_STAPHY:
                return GetText.inlineL113(Lang.t, "Get the Leghugger to kill an Armored Shrimp", null);
            case FIGHT_BEAT_AMAZONS:
                return GetText.inlineL113(Lang.t, "You finished the Lighthouse!", null);
            case FIGHT_BEAT_AMAZONS_NODAMAGE:
                return GetText.inlineL113(Lang.t, "You finished the Lighthouse without taking any damage!", null);
            case BIOME_REACHED_BANK:
                return GetText.inlineL113(Lang.t, "U28_ACHIEV_DESC_BIOME_REACHED_BANK", null);
            case FEAT_DEBT:
                return GetText.inlineL113(Lang.t, "U28_ACHIEV_DESC_FEAT_DEBT", null);
            case FIGHT_BEAT_MIMIC:
                return GetText.inlineL113(Lang.t, "U28_ACHIEV_DESC_FIGHT_BEAT_MIMIC", null);
            case BIOME_REACHED_PGARDEN:
                return GetText.inlineL113(Lang.t, "DLCP_ACHIEV_DESC_BIOME_REACHED_PGARDEN", null);
            case BIOME_REACHED_PCASTLE:
                return GetText.inlineL113(Lang.t, "DLCP_ACHIEV_DESC_BIOME_REACHED_PCASTLE", null);
            case BIOME_REACHED_DEATH:
                return GetText.inlineL113(Lang.t, "DLCP_ACHIEV_DESC_BIOME_REACHED_DEATH", null);
            case BIOME_REACHED_DOOKU:
                return GetText.inlineL113(Lang.t, "DLCP_ACHIEV_DESC_BIOME_REACHED_DOOKU", null);
            case FIGHT_BEAT_DEATH:
                return GetText.inlineL113(Lang.t, "DLCP_ACHIEV_DESC_FIGHT_BEAT_DEATH", null);
            case FIGHT_BEAT_DEATH_NODAMAGE:
                return GetText.inlineL113(Lang.t, "DLCP_ACHIEV_DESC_FIGHT_BEAT_DEATH_NODAMAGE", null);
            case FIGHT_BEAT_DOOKU:
                return GetText.inlineL113(Lang.t, "DLCP_ACHIEV_DESC_FIGHT_BEAT_DOOKU", null);
            case FIGHT_BEAT_DOOKU_BEAST:
                return GetText.inlineL113(Lang.t, "DLCP_ACHIEV_DESC_FIGHT_BEAT_DOOKU_BEAST", null);
            case FIGHT_BEAT_DOOKU_NODAMAGE:
                return GetText.inlineL113(Lang.t, "DLCP_ACHIEV_DESC_FIGHT_BEAT_DOOKU_NO_DAMAGE", null);
            case FEAT_CAT_KILL_DEATH:
                return GetText.inlineL113(Lang.t, "DLCP_ACHIEV_DESC_FEAT_CAT_KILL_DEATH", null);
            case FEAT_AXE_KILL_WWOLF:
                return GetText.inlineL113(Lang.t, "DLCP_ACHIEV_DESC_FEAT_AXE_KILL_WWOLF", null);
            case FEAT_VKILLER_KILL_DOOKU:
                return GetText.inlineL113(Lang.t, "DLCP_ACHIEV_DESC_FEAT_VKILLER_KILL_DOOKU", null);
            case FEAT_BIBLE_MULTI_HIT:
                return GetText.inlineL113(Lang.t, "DLCP_ACHIEV_DESC_FEAT_BIBLE_MULTI_HIT", null);
            default:
                return null;
        }
    }

    public static function getAchievementName(id: EAchievement): String {
        switch (id) {
            case BIOME_REACHED_COURTYARD:
                return GetText.inlineL113(Lang.t, "L'air frais a du bon", null);
            case BIOME_REACHED_PRISONROOF:
                return GetText.inlineL113(Lang.t, "Une vue magnifique", null);
            case BIOME_REACHED_BRIDGE:
                return GetText.inlineL113(Lang.t, "Un moment de répit... ?", null);
            case BIOME_REACHED_OSSUARY:
                return GetText.inlineL113(Lang.t, "Comme une odeur de chair brulée", null);
            case BIOME_REACHED_PRISONDEPTH:
                return GetText.inlineL113(Lang.t, "Des geoliers peu commode...", null);
            case BIOME_REACHED_SEWERS:
                return GetText.inlineL113(Lang.t, "Pas besoin de plombier italien", null);
            case BIOME_REACHED_SEWERSDEPTH:
                return GetText.inlineL113(Lang.t, "Attention aux mycoses...", null);
            case BIOME_REACHED_STILTVILLAGE:
                return GetText.inlineL113(Lang.t, "Il est frais mon poisson !", null);
            case BIOME_REACHED_CEMETERY:
                return GetText.inlineL113(Lang.t, "Vous auriez pu ramener des fleurs...", null);
            case BIOME_REACHED_CRYPT:
                return GetText.inlineL113(Lang.t, "Peur du noir ?", null);
            case BIOME_REACHED_CLOCKTOWER:
                return GetText.inlineL113(Lang.t, "Tic... Tac...", null);
            case BIOME_REACHED_TOPCLOCKTOWER:
                return GetText.inlineL113(Lang.t, "Bataille au sommet", null);
            case BIOME_REACHED_ANCIENTTEMPLE:
                return GetText.inlineL113(Lang.t, "Pas le temps pour l'archéologie", null);
            case BIOME_REACHED_CASTLE:
                return GetText.inlineL113(Lang.t, "Prière de ne pas abîmer le marbre", null);
            case BIOME_REACHED_THRONE:
                return GetText.inlineL113(Lang.t, "Ployer le genou ? JAMAIS !", null);
            case EXPLO_GETRUNE_VINE:
                return GetText.inlineL113(Lang.t, "Fini les chatouillis !", null);
            case EXPLO_GETRUNE_SCORING:
                return GetText.inlineL113(Lang.t, "Fini la procrastination !", null);
            case EXPLO_GETRUNE_TELEPORT:
                return GetText.inlineL113(Lang.t, "Fini le frottage !", null);
            case EXPLO_GETRUNE_BREAKGROUND:
                return GetText.inlineL113(Lang.t, "Fini la délicatesse !", null);
            case EXPLO_GETRUNE_WALLGRAB:
                return GetText.inlineL113(Lang.t, "Fini la pesanteur !", null);
            case EXPLO_FIRST_TIMEDDOOR:
                return GetText.inlineL113(Lang.t, "Rapide !", null);
            case EXPLO_FIRST_RIFTCHALLENGE:
                return GetText.inlineL113(Lang.t, "Ca n'était pas si difficile que ça, si ?", null);
            case EXPLO_FIRST_SECRETZONE:
                return GetText.inlineL113(Lang.t, "Fin limier", null);
            case FEAT_KILLWITH_ELEVATOR:
                return GetText.inlineL113(Lang.t, "Attention à la fermeture des portes...", null);
            case FEAT_KILLYOURSELF_ELEVATOR:
                return GetText.inlineL113(Lang.t, "La mort vient d'en haut", null);
            case FEAT_KILLYOURSELF_NOPE:
                return GetText.inlineL113(Lang.t, "Ah ah, pas cette fois !", null);
            case FEAT_DEATH_LOST_100_CELLS:
                return GetText.inlineL113(Lang.t, "Quel gâchis...", null);
            case FEAT_DIVE_SPIKES:
                return GetText.inlineL113(Lang.t, "On l'a tous fait une fois...", null);
            case FEAT_ENDGAME_STARTWEAPON:
                return GetText.inlineL113(Lang.t, "Bah quoi, elles ne sont pas si mal, ces armes...", null);
            case FEAT_SURVIVE_CURSE:
                return GetText.inlineL113(Lang.t, "Péché absous", null);
            case FEAT_COMPLETE_1_DAILYRUN:
                return GetText.inlineL113(Lang.t, "Toujours plus fort, toujours plus vite.", null);
            case FIGHT_BEAT_100_ELITES:
                return GetText.inlineL113(Lang.t, "Même pas peur !", null);
            case FIGHT_BEAT_BEHEMOTH:
                return GetText.inlineL113(Lang.t, "Fat & Furious", null);
            case FIGHT_BEAT_BEHOLDER:
                return GetText.inlineL113(Lang.t, "T'as pas un truc dans l'oeil ?", null);
            case FIGHT_BEAT_BERSERK:
                return GetText.inlineL113(Lang.t, "Fine lame", null);
            case FIGHT_BEAT_KINGSHAND:
                return GetText.inlineL113(Lang.t, "Le dernier rempart tombe...", null);
            case FIGHT_BEAT_BEHEMOTH_NODAMAGE:
                return GetText.inlineL113(Lang.t, "Vite fait, bien fait", null);
            case FIGHT_BEAT_BEHOLDER_NODAMAGE:
                return GetText.inlineL113(Lang.t, "Avoir le compas dans l'oeil", null);
            case FIGHT_BEAT_BERSERK_NODAMAGE:
                return GetText.inlineL113(Lang.t, "Tel est pris...", null);
            case FIGHT_BEAT_KINGSHAND_NODAMAGE:
                return GetText.inlineL113(Lang.t, "Terminé en un tour de main, ah ah !", null);
            case EQUIP_UNLOCK_10_WEAPONS:
                return GetText.inlineL113(Lang.t, "Slash ! Slash !", null);
            case EQUIP_UNLOCK_10_ACTIVES:
                return GetText.inlineL113(Lang.t, "Bien équipé !", null);
            case EQUIP_ENDGAME_YOLO:
                return GetText.inlineL113(Lang.t, "Jamais tombé au combat", null);
            case EQUIP_ENDGAME_CURSEDSWORD:
                return GetText.inlineL113(Lang.t, "J'aime vivre dangereusement", null);
            case EXPLO_GETBOSSRUNE_FIRST:
                return GetText.inlineL113(Lang.t, "Extraction chirurgicale", null);
            case EXPLO_GETBOSSRUNE_SECOND:
                return GetText.inlineL113(Lang.t, "Extraction d'une main de maître", null);
            case EXPLO_GETBOSSRUNE_THIRD:
                return GetText.inlineL113(Lang.t, "Extraction d'une rare précision", null);
            case EXPLO_GETBOSSRUNE_FOURTH:
                return GetText.inlineL113(Lang.t, "Extraction fine", null);
            case FEAT_ENDGAME_BOSSRUNE_1:
                return GetText.inlineL113(Lang.t, "Les choses sérieuses commencent...", null);
            case FEAT_ENDGAME_BOSSRUNE_2:
                return GetText.inlineL113(Lang.t, "A vaincre sans péril...", null);
            case FEAT_ENDGAME_BOSSRUNE_3:
                return GetText.inlineL113(Lang.t, "Harder Better Faster Stronger", null);
            case FEAT_ENDGAME_BOSSRUNE_4:
                return GetText.inlineL113(Lang.t, "Allez, on s'accroche !", null);
            case BIOME_REACHED_BEHOLDERPIT:
                return GetText.inlineL113(Lang.t, "Même les rats n'y vont plus...", null);
            case EXPLO_GETBOSSRUNE_FIFTH:
                return GetText.inlineL113(Lang.t, "Extraction parfaite", null);
            case FIGHT_BEAT_GIANT:
                return GetText.inlineL113(Lang.t, "Ce n'est pas la taille qui compte", null);
            case FIGHT_BEAT_COLLECTOR:
                return GetText.inlineL113(Lang.t, "Je mets les pieds où je veux...", null);
            case BIOME_REACHED_CAVERN:
                return GetText.inlineL113(Lang.t, "Toi, tu creuses", null);
            case BIOME_REACHED_ASTROLAB:
                return GetText.inlineL113(Lang.t, "Attention à la chute...", null);
            case BIOME_REACHED_GIANT:
                return GetText.inlineL113(Lang.t, "Chaud devant !", null);
            case BIOME_REACHED_OBSERVATORY:
                return GetText.inlineL113(Lang.t, "La tête dans les étoiles", null);
            case FEAT_ENDGAME_BOSSRUNE_5:
                return GetText.inlineL113(Lang.t, "Bravo, tout simplement, bravo.", null);
            case FIGHT_BEAT_GIANT_NODAMAGE:
                return GetText.inlineL113(Lang.t, "C'est l'histoire de David...", null);
            case FIGHT_BEAT_COLLECTOR_NODAMAGE:
                return GetText.inlineL113(Lang.t, "Plus rien à collecter...", null);
            case FIGHT_BEAT_MAMATICK:
                return GetText.inlineL113(Lang.t, "Je t'ai à l'oeil ...", null);
            case FIGHT_BEAT_MAMATICK_NODAMAGE:
                return GetText.inlineL113(Lang.t, "Fini de me pomper l'air!", null);
            case FEAT_ENDGAME_NOKILL_MUSHROOM_BOI:
                return GetText.inlineL113(Lang.t, "C'est qui le plus beau des champignons?", null);
            case FEAT_EXPLODE_MUSHROOM_BOI:
                return GetText.inlineL113(Lang.t, "Une place de choix en enfer", null);
            case FEAT_SACRIFICE_MUSHROOM_BOI:
                return GetText.inlineL113(Lang.t, "Pacte avec le diable", null);
            case FEAT_PRISON_NOBREAK_DOOR:
                return GetText.inlineL113(Lang.t, "Gentleman", null);
            case BIOME_REACHED_GREENHOUSE:
                return GetText.inlineL113(Lang.t, "Va jouer dehors !", null);
            case BIOME_REACHED_SWAMP:
                return GetText.inlineL113(Lang.t, "Il est moche, il est puant, mais c'est leur marais !", null);
            case BIOME_REACHED_SWAMPHEART:
                return GetText.inlineL113(Lang.t, "Dans la vase jusqu'aux genoux ...", null);
            case BIOME_REACHED_PRISONCORRUPT:
                return GetText.inlineL113(Lang.t, "Ne. Touche. A. Rien!", null);
            case BIOME_REACHED_DISTILLERY:
                return GetText.inlineL113(Lang.t, "Santé !", null);
            case FEAT_FINISHLEVEL_NOLAUNCHER:
                return GetText.inlineL113(Lang.t, "Sapeur né", null);
            case FEAT_KILLWITH_BARREL:
                return GetText.inlineL113(Lang.t, "Retour à l'envoyeur", null);
            case BIOME_REACHED_GARDENER:
                return GetText.inlineL113(Lang.t, "Qui est entré dans mon mausolée ?!", null);
            case BIOME_REACHED_CLIFF:
                return GetText.inlineL113(Lang.t, "Attention à la marche", null);
            case BIOME_REACHED_TUMULUS:
                return GetText.inlineL113(Lang.t, "Croa Croa !", null);
            case FIGHT_BEAT_GARDENER_NOBOUNCE:
                return GetText.inlineL113(Lang.t, "Boing non merci !", null);
            case FIGHT_BEAT_GARDENER:
                return GetText.inlineL113(Lang.t, "L'arroseur arrosé", null);
            case FIGHT_BEAT_GARDENER_NODAMAGE:
                return GetText.inlineL113(Lang.t, "La main verte", null);
            case FEAT_NECROMANT_REVIVE_3_MOBS:
                return GetText.inlineL113(Lang.t, "Premiers soins", null);
            case FEAT_FLYINGSWORD_JEALOUSY:
                return GetText.inlineL113(Lang.t, "Moi jaloux ?", null);
            case FEAT_LIGHTNING_WATER_KILL:
                return GetText.inlineL113(Lang.t, "A là CloClo", null);
            case FEAT_COMBO_SICKLES:
                return GetText.inlineL113(Lang.t, "Combo Sickles", null);
            case FEAT_PENDULO_TRAP_KILL:
                return GetText.inlineL113(Lang.t, "Pris au piège", null);
            case FEAT_COSTUME_REQUIRED:
                return GetText.inlineL113(Lang.t, "Nous vous attendions...", null);
            case BIOME_REACHED_SHIPWRECK:
                return GetText.inlineL113(Lang.t, "Iceberg right ahead!", null);
            case BIOME_REACHED_LIGHTHOUSE:
                return GetText.inlineL113(Lang.t, "8th wonder", null);
            case BIOME_REACHED_QUEENARENA:
                return GetText.inlineL113(Lang.t, "A sparkle in the night", null);
            case FIGHT_BEAT_QUEEN:
                return GetText.inlineL113(Lang.t, "Her Majesty", null);
            case FIGHT_BEAT_QUEEN_NODAMAGE:
                return GetText.inlineL113(Lang.t, "Lilibet", null);
            case FIGHT_BEAT_QUEEN_FALL:
                return GetText.inlineL113(Lang.t, "Long live the Queen", null);
            case FIGHT_BEAT_QUEEN_CARDS:
                return GetText.inlineL113(Lang.t, "Full house", null);
            case FIGHT_BEAT_QUEEN_COSTUME:
                return GetText.inlineL113(Lang.t, "On Her Majesty's Secret Service", null);
            case FEAT_STAPHY_EVOLVE:
                return GetText.inlineL113(Lang.t, "Oh how fast they grow!", null);
            case FEAT_KILL_PIRATE_CANNON:
                return GetText.inlineL113(Lang.t, "Black flag", null);
            case FEAT_WRECKINGBALL_STRIKE:
                return GetText.inlineL113(Lang.t, "Spare!", null);
            case FEAT_HANDHOOK_SPIKES:
                return GetText.inlineL113(Lang.t, "Plank walk", null);
            case FEAT_SHARK_WATER:
                return GetText.inlineL113(Lang.t, "Put that thing back where it came from or so help me", null);
            case FEAT_SERVANT_COSTUME:
                return GetText.inlineL113(Lang.t, "Infiltration", null);
            case FEAT_TWO_PETS:
                return GetText.inlineL113(Lang.t, "Herder", null);
            case FEAT_STAPHY_KILL_STAPHY:
                return GetText.inlineL113(Lang.t, "You're not my family", null);
            case FIGHT_BEAT_AMAZONS:
                return GetText.inlineL113(Lang.t, "Firefighter", null);
            case FIGHT_BEAT_AMAZONS_NODAMAGE:
                return GetText.inlineL113(Lang.t, "Unwavering loyalty", null);
            case BIOME_REACHED_BANK:
                return GetText.inlineL113(Lang.t, "U28_ACHIEV_TITLE_BIOME_REACHED_BANK", null);
            case FEAT_DEBT:
                return GetText.inlineL113(Lang.t, "U28_ACHIEV_TITLE_FEAT_DEBT", null);
            case FIGHT_BEAT_MIMIC:
                return GetText.inlineL113(Lang.t, "U28_ACHIEV_TITLE_FIGHT_BEAT_MIMIC", null);
            case BIOME_REACHED_PGARDEN:
                return GetText.inlineL113(Lang.t, "DLCP_ACHIEV_TITLE_BIOME_REACHED_PGARDEN", null);
            case BIOME_REACHED_PCASTLE:
                return GetText.inlineL113(Lang.t, "DLCP_ACHIEV_TITLE_BIOME_REACHED_PCASTLE", null);
            case BIOME_REACHED_DEATH:
                return GetText.inlineL113(Lang.t, "DLCP_ACHIEV_TITLE_BIOME_REACHED_DEATH", null);
            case BIOME_REACHED_DOOKU:
                return GetText.inlineL113(Lang.t, "DLCP_ACHIEV_TITLE_BIOME_REACHED_DOOKU", null);
            case FIGHT_BEAT_DEATH:
                return GetText.inlineL113(Lang.t, "DLCP_ACHIEV_TITLE_FIGHT_BEAT_DEATH", null);
            case FIGHT_BEAT_DEATH_NODAMAGE:
                return GetText.inlineL113(Lang.t, "DLCP_ACHIEV_TITLE_FIGHT_BEAT_DEATH_NODAMAGE", null);
            case FIGHT_BEAT_DOOKU:
                return GetText.inlineL113(Lang.t, "DLCP_ACHIEV_TITLE_FIGHT_BEAT_DOOKU", null);
            case FIGHT_BEAT_DOOKU_BEAST:
                return GetText.inlineL113(Lang.t, "DLCP_ACHIEV_TITLE_FIGHT_BEAT_DOOKU_BEAST", null);
            case FIGHT_BEAT_DOOKU_NODAMAGE:
                return GetText.inlineL113(Lang.t, "DLCP_ACHIEV_TITLE_FIGHT_BEAT_DOOKU_NO_DAMAGE", null);
            case FEAT_CAT_KILL_DEATH:
                return GetText.inlineL113(Lang.t, "DLCP_ACHIEV_TITLE_FEAT_CAT_KILL_DEATH", null);
            case FEAT_AXE_KILL_WWOLF:
                return GetText.inlineL113(Lang.t, "DLCP_ACHIEV_TITLE_FEAT_AXE_KILL_WWOLF", null);
            case FEAT_VKILLER_KILL_DOOKU:
                return GetText.inlineL113(Lang.t, "DLCP_ACHIEV_TITLE_FEAT_VKILLER_KILL_DOOKU", null);
            case FEAT_BIBLE_MULTI_HIT:
                return GetText.inlineL113(Lang.t, "DLCP_ACHIEV_TITLE_FEAT_BIBLE_MULTI_HIT", null);
            default:
                return null;
        }
    }

    public static function getGPModeDesc(gpMode: GameplayMod): String {
        switch (gpMode) {
            case ForcedDarkness:
                return GetText.inlineL113(Lang.t, "OBSCURITÉ MORTELLE : le niveau est plongé dans la pénombre.", null);
            case DeathBombs:
                return GetText.inlineL113(Lang.t, "POT DE DÉPART : les ennemis lachent une bombe en mourant.", null);
            case ExplodingDoors:
                return GetText.inlineL113(Lang.t, "PORTES PIÉGÉES : les portes explosent.", null);
            case BloodThirst:
                return GetText.inlineL113(Lang.t, "SOIF DE SANG : tuez des ennemis continuellement ou mourez !", null);
            case FullPoison:
                return GetText.inlineL113(Lang.t, "VENIMEUX : tous ce qui vous blesse vous empoisonne.", null);
            case ChickenLightning:
                return GetText.inlineL113(Lang.t, "POULETHOR : le Poulet attaque les ennemis proches.", null);
            case ExtraFlyingBois:
                return GetText.inlineL113(Lang.t, "HITCHCOCK : il y a des volatiles partout !", null);
            case InvisibleMobs:
                return GetText.inlineL113(Lang.t, "BRUMES : gare aux monstres invisibles !", null);
            case BulletHell:
                return GetText.inlineL113(Lang.t, "TIREURS : essayez de ne pas prendre un tir dans la tête.", null);
            case SpikedMushrooms:
                return GetText.inlineL113(Lang.t, "EMPALEURS : gare aux champignons...", null);
            case SuperJumps:
                return GetText.inlineL113(Lang.t, "SAUTS : vous pouvez sauter plusieurs fois en l'air", null);
            case RandomEquipment:
                return GetText.inlineL113(Lang.t, "ADAPTATION : L'équipement est remplacé par un autre du même type et de la couleur majoritaire à chaque niveau de transition", null);
            default:
                return null;
        }
    }

    public static function getGroupName(group: Int, plural: Bool = false): String {
        if (plural) {
            switch (group) {
                case 0:
                    return GetText.inlineL113(Lang.t, "Pièges déployables", null);
                case 1:
                    return GetText.inlineL113(Lang.t, "Grenades", null);
                case 2:
                    return GetText.inlineL113(Lang.t, "Alliés", null);
                case 3:
                    return GetText.inlineL113(Lang.t, "Pouvoirs", null);
                case 4:
                    return GetText.inlineL113(Lang.t, "Armes de mêlée", null);
                case 5:
                    return GetText.inlineL113(Lang.t, "Armes à distance", null);
                case 6:
                    return GetText.inlineL113(Lang.t, "Boucliers", null);
                case 7:
                    return GetText.inlineL113(Lang.t, "Pendentifs", null);
                case 8:
                    return GetText.inlineL113(Lang.t, "Divers", null);
                case 9:
                    return GetText.inlineL113(Lang.t, "Améliorations générales", null);
                case 10:
                    return GetText.inlineL113(Lang.t, "Consommables", null);
                case 11:
                    return GetText.inlineL113(Lang.t, "Objets précieux", null);
                case 12:
                    return GetText.inlineL113(Lang.t, "Mutations", null);
                case 13:
                    return GetText.inlineL113(Lang.t, "Tenues", null);
                case 14:
                    return GetText.inlineL113(Lang.t, "Têtes", null);
                case 15:
                    return GetText.inlineL113(Lang.t, "Aspects", null);
                case 16:
                    return GetText.inlineL113(Lang.t, "U31_STATUE_UNLOCK_GROUP_NAME", null);
                default:
                    return null;
            }
        } else {
            switch (group) {
                case 0:
                    return GetText.inlineL113(Lang.t, "Piège déployable", null);
                case 1:
                    return GetText.inlineL113(Lang.t, "Grenade", null);
                case 2:
                    return GetText.inlineL113(Lang.t, "Allié", null);
                case 3:
                    return GetText.inlineL113(Lang.t, "Pouvoir", null);
                case 4:
                    return GetText.inlineL113(Lang.t, "Arme de mêlée", null);
                case 5:
                    return GetText.inlineL113(Lang.t, "Arme à distance", null);
                case 6:
                    return GetText.inlineL113(Lang.t, "Bouclier", null);
                case 7:
                    return GetText.inlineL113(Lang.t, "Pendentif", null);
                case 8:
                    return GetText.inlineL113(Lang.t, "Divers", null);
                case 9:
                    return GetText.inlineL113(Lang.t, "Amélioration générale", null);
                case 10:
                    return GetText.inlineL113(Lang.t, "Consommable", null);
                case 11:
                    return GetText.inlineL113(Lang.t, "Objet précieux", null);
                case 12:
                    return GetText.inlineL113(Lang.t, "Mutation", null);
                case 13:
                    return GetText.inlineL113(Lang.t, "Tenue", null);
                case 14:
                    return GetText.inlineL113(Lang.t, "Tête", null);
                case 15:
                    return GetText.inlineL113(Lang.t, "Aspect", null);
                case 16:
                    return GetText.inlineL113(Lang.t, "U31_STATUE_UNLOCK_GROUP_NAME", null);
                default:
                    return null;
            }
        }
        return null;
    }

    public static function cleanUtf16String(str: String): String {
        var i: Int = 0;
        while (i < str.length) {
            var c: Null<Int>;
            c = str.charCodeAt(i);
            if (cast(c, Int) >= 55296 && cast(c, Int) <= 57343) {
                var substr2: String = str.substr(0, i);
                var var12: String = substr2 + "�";
                var substr3: String = str.substr(i + 2, null);
                str = var12 + substr3;
            }
            i++;
        }
        return str;
    }

    public static function detectStringCharset(str: String): String {
        var strLength: Int = str.length;
        for (i in 0...strLength) {
            var c: Null<Int>;
            c = str.charCodeAt(i);
            var charset: String;
            charset = Lang.detectCharset(cast(c, Int));
            if (charset != null) {
                return charset;
            }
        }
        return "latin";
    }

    public static function detectUnknownStringCharset(str: String): String {
        var unsupported: Bool = false;
        var strLength: Int = str.length;
        for (i in 0...strLength) {
            var c: Null<Int>;
            c = str.charCodeAt(i);
            if (!Assets.font12.hasChar(cast(c, Int))) {
                unsupported = true;
                break;
            }
        }
        if (unsupported) {
            return Lang.getBestCharset(str);
        }
        return Lang.getCurrentCharset();
    }

    public static function getBestCharset(str: String): String {
        var font: { var buttonFont: hxd.res.BitmapFont; var charset: hxd.Charset<h2d.Font.FontChar>; var font12: hxd.res.BitmapFont; var font18: hxd.res.BitmapFont; var font27: hxd.res.BitmapFont; var font8: hxd.res.BitmapFont; var legacyFontCompatible: Bool; var medievalFont100: hxd.res.BitmapFont; var medievalFont18: hxd.res.BitmapFont; var medievalFont27: hxd.res.BitmapFont; var medievalFont48: hxd.res.BitmapFont; var useLegacyFont: Bool; };
        var font122: hxd.res.BitmapFont;
        var c: Null<Int>;
        var length2: Int;
        var var1: Array<h2d.Font> = ([] : Array<h2d.Font>);
        for (var11 in Lang.CHARS) {
            font = Assets.getFont(var11, "classic");
            font122 = font.font12;
            var1.push(font.font12.toFont());
        }
        var fonts: Array<h2d.Font> = var1;
        var var17: Array<Int> = ([] : Array<Int>);
        var var34: Int = 0;
        var var10: Array<String> = cast Lang.CHARS;
        while (var34 < var10.length) {
            if (!((var34 : UInt) >= (var10.length : UInt))) {
                var10[var34];
            }
            var34++;
            var17.push(0);
        }
        var matchCounts: Array<Int> = var17;
        var strLength: Int = str.length;
        for (si in 0...strLength) {
            c = str.charCodeAt(si);
            length2 = Lang.CHARS.length;
            for (i in 0...length2) {
                if (fonts[i].hasChar(cast(c, Int))) {
                    matchCounts[i]++;
                }
            }
        }
        var bestMatch: Int = 0;
        var bestMatchIndex: Int = 0;
        var length3: Int = Lang.CHARS.length;
        for (i1 in 0...length3) {
            if (matchCounts[i1] == str.length) {
                return Lang.CHARS[i1];
            }
            if (bestMatch < matchCounts[i1]) {
                bestMatch = matchCounts[i1];
                bestMatchIndex = i1;
            }
        }
        return Lang.CHARS[bestMatchIndex];
    }

    public static function detectCharset(c: Int): String {
        if (c >= 44032 && c <= 55215) {
            return "korean";
        }
        if (c >= 880 && c <= 1023) {
            return "greek";
        }
        if (c >= 7936 && c <= 8191) {
            return "greek";
        }
        if (c >= 1024 && c <= 1327) {
            return "cyrillic";
        }
        if (c >= 12352 && c <= 12543) {
            return "japanese";
        }
        if (c >= 13312 && c <= 40959) {
            return "schinese";
        }
        return (c >= 3584 && c <= 3711 ? "thai" : null);
    }

    public static function getItemUpgradeSuffix(up: Int, legend: Bool): String {
        var s: String = Lang.getRawItemUpgradeSuffix(up, legend);
        var var3: Dynamic;
        if (legend) {
            var3 = "-" + s;
        } else {
            var3 = switch (up) {
                case 0, 1, 2: s;
                case 3: "-" + s;
                default: "-" + s;
            }
        }
        return Std.string(var3);
    }

    public static function getRawItemUpgradeSuffix(up: Int, legend: Bool): String {
        if (legend) {
            return "L";
        }
        var var3: String = switch (up) {
            case 0: "";
            case 1: "+";
            case 2: "++";
            case 3: "S";
            default: "??";
        }
        return Std.string(var3);
    }

    public static function roman(v: Int): String {
        var var1: String = switch (v) {
            case 1: "I";
            case 2: "II";
            case 3: "III";
            case 4: "IV";
            case 5: "V";
            case 6: "VI";
            case 7: "VII";
            case 8: "VIII";
            case 9: "IX";
            case 10: "X";
            case 11: "XI";
            case 12: "XII";
            case 13: "XIII";
            case 14: "XIV";
            case 15: "XV";
            default: Std.string(v);
        }
        return Std.string(var1);
    }

    public static function getTierName(k: String): String {
        if (k == null) {
            return "???";
        }
        switch (k) {
            case "Brutality":
                return GetText.inlineL113(Lang.t, "Brutalité", null);
            case "Survival":
                return GetText.inlineL113(Lang.t, "Survie", null);
            case "Tactic":
                return GetText.inlineL113(Lang.t, "Tactique", null);
            default:
                return null;
        }
    }

    public static function getTexts(lg: String): GetText {
        var t: GetText = new GetText();
        var __get: Array<((String) -> Void)> = [null];
        var var27: ((String) -> Void) = (__lam0: String) -> __anon_8338(__ClosureCtx_5521.Ctx(t, __get), __lam0);
        __get[0] = var27;
        var get2: Dynamic;
        try {
            __get[0](lg);
        } catch (var10:Dynamic) {
            if (t.texts == null) {
                t.emptyDictionary();
            }
            if (lg != null && lg != "_debug") {
                try {
                    tool.ErrorHandler.reportError('Failed to load lang "$lg": ${Std.string(var10)}', false);
                } catch (get2:Dynamic) {
                }
            }
        }
        if (lg.substr(0, 2) == "zh") {
            var k: { function hasNext(): Bool; function next(): String; } = t.texts.keys();
            while (k.hasNext()) {
                var k1: String;
                k1 = k.next();
                get2 = t.texts.get(k1);
                var str: String;
                str = get2;
                var str2: String;
                str2 = (new EReg("(?:^|[^:\n]?)\\*(.+?[^:])\\*", "g")).map(str, (r) -> r.matched(1));
                t.texts.set(k1, str2);
            }
        }
        return t;
    }

    public static function set(l: String, forceReload: Bool = false): Void {
        var fontUsed: String;
        if (Main.ME != null) {
            fontUsed = Main.ME.options.font;
        } else {
            fontUsed = "classic";
        }
        var id: String = Lang.getId(l);
        if (id == null) {
            id = "en";
        }
        if (Lang.LANG == id && Lang.FONT_USED == fontUsed && !forceReload) {
            return;
        }
        Lang.LANG = id;
        var lang: { var chars: String; var codes: Array<String>; var id: String; var isMod: Bool; var mo: String; var name: String; var src: String; } = Lang.get(Lang.LANG);
        if (Lang.isFontCompatible(lang.chars, fontUsed)) {
            Lang.FONT_USED = fontUsed;
        } else {
            Lang.FONT_USED = "classic";
        }
        if (h3d.Engine.CURRENT != null) {
            Assets.initFont(lang.chars, Lang.FONT_USED);
        }
        tool.log.LogUtils.logInformation('Init font with lang id ${lang.id}, chars ${lang.chars} and font ${Lang.FONT_USED}', cast { fileName: "src/Lang.hx", lineNumber: 474, className: "Lang", methodName: "set" });
        Lang.t = Lang.getTexts(Lang.LANG);
    }

    public static function getCompatibleFonts(charset: String): Array<String> {
        for (compat in Lang.FONTS_COMPATIBILITY) {
            if (compat.chars == charset) {
                return compat.fonts;
            }
        }
        return ["classic"];
    }

    public static function isFontCompatible(charset: String, font: String): Bool {
        for (compat in Lang.FONTS_COMPATIBILITY) {
            if (compat.chars == charset) {
                var var5: Int;
                var5 = -1;
                var var17: Int;
                var17 = -1;
                for (var19 in compat.fonts) {
                    var17++;
                    if (var19 == font) {
                        var5 = var17;
                        break;
                    }
                }
                return var5 >= 0;
            }
        }
        return false;
    }

    public static function getCurrentCharset(): String {
        return Lang.get(Lang.LANG).chars;
    }

    public static function getDifficultyName(diff: Int): String {
        return Lang.t.get(((cast Data.difficulty.all) : Array<Module.DifficultyInfo>)[diff].name, null);
    }

    public static function getCurrent(): { var chars: String; var codes: Array<String>; var id: String; var isMod: Bool; var mo: String; var name: String; var src: String; } {
        return Lang.get(Lang.LANG);
    }

    public static function get(id: String): { var chars: String; var codes: Array<String>; var id: String; var isMod: Bool; var mo: String; var name: String; var src: String; } {
        for (lg in Lang.LANGS) {
            if (lg.id == id) {
                return lg;
            }
        }
        return null;
    }

    public static function getId(l: String, level_: Int = 0): String {
        var lg: { var chars: String; var codes: Array<String>; var id: String; var isMod: Bool; var mo: String; var name: String; var src: String; } = null;
        var varArr4_1280 = Lang.LANGS;
        var varI4_1280: Int = 0;
        while (true) {
            if (varI4_1280 >= varArr4_1280.length) break;
            var lg_it = varArr4_1280[varI4_1280++];
            lg = lg_it;
            if (lg.id == l) {
                return lg.id;
            }
        }
        if (level_ >= 2) {
            return null;
        }
        var lg: { var chars: String; var codes: Array<String>; var id: String; var isMod: Bool; var mo: String; var name: String; var src: String; } = null;
        for (lg_it in Lang.LANGS) {
            lg = lg_it;
            for (c in lg.codes) {
                if (c.toLowerCase() == l.toLowerCase()) {
                    return lg.id;
                }
            }
        }
        if (level_ >= 1) {
            return null;
        }
        for (lg in Lang.LANGS) {
            for (c in lg.codes) {
                if (c.substr(0, 2).toLowerCase() == l.substr(0, 2).toLowerCase()) {
                    return lg.id;
                }
            }
        }
        return null;
    }

    public static function setDefault(): Void {
        var def: String = "en";
        var defaults: Array<String> = Lang.listDefaults();
        defaults.push("_debug");
        var l: String = null;
        var id: String;
        for (l_it in defaults) {
            l = l_it;
            id = Lang.getId(l, 0);
            if (id != null) {
                def = id;
            }
        }
        var l: String = null;
        for (l_it in defaults) {
            l = l_it;
            id = Lang.getId(l, 1);
            if (id != null) {
                def = id;
            }
        }
        for (l in defaults) {
            id = Lang.getId(l, 2);
            if (id != null) {
                def = id;
            }
        }
        Lang.set(def);
    }

    public static function listDefaults(): Array<String> {
        var arr: Array<String> = ([] : Array<String>);
        var l: String = hxd.System.getRawLocale();
        if (l != null) {
            arr.push(l.toLowerCase());
        }
        l = Api.getCurrentGameLanguage();
        if (l == "french") {
            arr.push("fr");
        } else {
            if (l == "english") {
                arr.push("en");
            } else {
                if (l == "schinese") {
                    arr.push("zh-cn");
                } else {
                    if (l == "tchinese") {
                        arr.push("zh-tw");
                    } else {
                        if (l == "brazilian") {
                            arr.push("pt-br");
                        } else {
                            if (l == "bulgarian") {
                                arr.push("bg");
                            } else {
                                if (l == "czech") {
                                    arr.push("cs");
                                } else {
                                    if (l == "danish") {
                                        arr.push("da");
                                    } else {
                                        if (l == "dutch") {
                                            arr.push("nl");
                                        } else {
                                            if (l == "finnish") {
                                                arr.push("fi");
                                            } else {
                                                if (l == "german") {
                                                    arr.push("de");
                                                } else {
                                                    if (l == "greek") {
                                                        arr.push("el");
                                                    } else {
                                                        if (l == "hungarian") {
                                                            arr.push("hu");
                                                        } else {
                                                            if (l == "italian") {
                                                                arr.push("it");
                                                            } else {
                                                                if (l == "japanese") {
                                                                    arr.push("ja");
                                                                } else {
                                                                    if (l == "koreana") {
                                                                        arr.push("ko");
                                                                    } else {
                                                                        if (l == "norwegian") {
                                                                            arr.push("no");
                                                                        } else {
                                                                            if (l == "polish") {
                                                                                arr.push("pl");
                                                                            } else {
                                                                                if (l == "portuguese") {
                                                                                    arr.push("pt-pt");
                                                                                } else {
                                                                                    if (l == "romanian") {
                                                                                        arr.push("ro");
                                                                                    } else {
                                                                                        if (l == "russian") {
                                                                                            arr.push("ru");
                                                                                        } else {
                                                                                            if (l == "spanish") {
                                                                                                arr.push("es");
                                                                                            } else {
                                                                                                if (l == "swedish") {
                                                                                                    arr.push("sv");
                                                                                                } else {
                                                                                                    if (l == "thai") {
                                                                                                        arr.push("th");
                                                                                                    } else {
                                                                                                        if (l == "turkish") {
                                                                                                            arr.push("tr");
                                                                                                        } else {
                                                                                                            if (l == "ukrainian") {
                                                                                                                arr.push("uk");
                                                                                                            }
                                                                                                        }
                                                                                                    }
                                                                                                }
                                                                                            }
                                                                                        }
                                                                                    }
                                                                                }
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                            }
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        return arr;
    }

    public static function readModPath(path: String, id: String): String {
        var b: haxe.io.Bytes = cast null;
        var var46: Int = 0;
        var var5: Dynamic = null;
        var settings: { var lang: { var chars: String; var code: String; var src: String; }; var name: Dynamic; } = null;
        var langId: String = null;
        var langName: String = null;
        var var53: Int = 0;
        var var17: Array<{ var chars: String; var codes: Array<String>; var id: String; var isMod: Bool; var mo: String; var name: String; var src: String; }> = null;
        var lg: { var chars: String; var codes: Array<String>; var id: String; var isMod: Bool; var mo: String; var name: String; var src: String; } = null;
        if (path == null || !sys.FileSystem.exists(path)) {
            return null;
        }
        if (!sys.FileSystem.exists(path + "/settings.json")) {
            return null;
        }
        if (!tool.WorkshopManager.LangMod.isLangModValid(path)) {
            return null;
        }
        if (!sys.FileSystem.exists(path + "/main.mo")) {
            return null;
        }
        try {
            b = sys.io.File.getBytes(path + "/settings.json");
            if (b.length > 3 && b.get(0) == 239 && b.get(1) == 187 && b.get(2) == 191) {
                var46 = b.length - 3;
                b = b.sub(3, var46);
            }
            var5 = (@:privateAccess (@:privateAccess new haxe.format.JsonParser(b.toString())).doParse());
            settings = var5;
            if (id == "_debug") {
                langId = id;
            } else {
                langId = settings.lang.code + ":" + id;
            }
            var5 = settings.name;
            langName = Std.string(var5);
            if (langId == "_debug") {
                langName = langName + " (debug)";
            }
            var53 = 0;
            var17 = cast Lang.LANGS;
            while (true) {
                if (var53 >= var17.length) {
                    break;
                }
                lg = var17[var53];
                var53++;
                if (lg.id == langId) {
                    Lang.LANGS.remove(lg);
                    break;
                }
            }
            Lang.LANGS.push(cast { id: langId, name: langName, src: settings.lang.src, codes: [settings.lang.code], chars: settings.lang.chars, mo: path + "/main.mo", isMod: true });
            if (Lang.LANG == langId) {
                Lang.set(Lang.LANG, true);
            }
            return langId;
        } catch (var5:Dynamic) {
            return null;
        }
    }

    public static function tryAutoInstallMod(): Void {
        var q: Query = Query.details([Item.fromInt(951073558)]);
        if (q == null) {
            return;
        }
        q.set_returnChildren(true);
        q.send(function(b: Bool) {
        if (!b) {
            q.close();
            return;
        }
        var collection: Result = q.getResult(0);
        q.close();
        var q2: Query = Query.details(cast collection.children);
        if (q2 == null) {
            return;
        }
        q2.set_returnKeyValueTags(true);
        q2.send(function(b: Bool) {
        var obj: Result;
        var score: Int;
        if (!b) {
            q2.close();
            return;
        }
        var defaults: Array<Dynamic> = Lang.listDefaults();
        var getScore: ((String) -> Int) = function(l: String): Int {
        var d: String;
        var s: Int = -1;
        if (l == null) {
            return s;
        }
        var defaultsLength: Int = defaults.length;
        for (i in 0...defaultsLength) {
            d = defaults[i];
            if (d == l) {
                s = defaults.length + i;
            } else {
                if (d.substr(0, 2) == l.substr(0, 2) && s < i) {
                    s = i;
                }
            }
        }
        return s;
        };
        var best: Item = null;
        var bestScore: Int = -1;
        var q2ResultsReturned: Int = q2.resultsReturned;
        for (i in 0...q2ResultsReturned) {
            obj = q2.getResult(i);
            if (obj.result == 9) {
                continue;
            }
            score = getScore(obj.getKeyValueTag("lang"));
            if (bestScore < score) {
                best = new Item(obj.id);
                bestScore = score;
            }
        }
        q2.close();
        if (best != null) {
            var bestId: String = (cast (haxe.Int64.toStr((best.id : UID).getInt64())) : String);
            var state: Int = best.getState();
            if (state & 1 == 0) {
                Lang.waitingInstall = bestId;
                best.subscribe(function(uid: hl.Bytes, err: Bool) {
        if (!err) {
            best.download(true);
        }
        });
            } else {
                if (state & 4 == 0) {
                    Lang.waitingInstall = bestId;
                    best.download(true);
                } else {
                    Lang.autoConfig(best);
                }
            }
        } else {
            Lang.stopAutoInstall(null);
        }
        });
    });
    }

    public static function onItemDownloaded(item: Item): Void {
    }

    public static function stopAutoInstall(lang: String): Void {
        if (Main.ME != null && Main.ME.options != null) {
            if (lang != null) {
                Main.ME.options.lang = lang;
            }
            Main.ME.options.ignoreModAutoInstall = true;
            Main.ME.options.save();
        }
    }

    public static function autoConfig(item: Item): Void {
        var id: String = (cast (haxe.Int64.toStr((item.id : UID).getInt64())) : String);
        var inf: { var path: String; var size: Dynamic; var timestamp: Dynamic; } = item.getInstallInfo();
        if (inf == null) {
            return;
        }
        var lgId: String = Lang.readModPath(inf.path, id);
        if (lgId != null) {
            Lang.set(lgId);
            Lang.stopAutoInstall(lgId);
        }
    }

    public static function onItemInstalled(item: Item, retry: Int = 0): Void {
        var inf: { var path: String; var size: Dynamic; var timestamp: Dynamic; } = item.getInstallInfo();
        if (inf == null) {
            if (retry < 5) {
                haxe.Timer.delay(() -> Lang.onItemInstalled(item, retry + 1), 4000);
            }
            return;
        }
        var id: String = (cast (haxe.Int64.toStr((item.id : UID).getInt64())) : String);
        if (id == Lang.waitingInstall) {
            Lang.autoConfig(item);
            Lang.waitingInstall = null;
        } else {
            Lang.readModPath(inf.path, id);
        }
    }

    public static function init(): Void {
        var inf: { var path: String; var size: Dynamic; var timestamp: Dynamic; };
        var arg: String;
        var dat: { var buildInfos: { var date: String; var id: String; }; var category: String; var lang: { var chars: String; var code: String; var src: String; }; var name: String; var previewImage: { var file: String; var sha1: String; var size: Int; }; var visibility: String; var warnings: Array<Dynamic>; } = null;
        var var44: Int = 0;
        var datWarnings: Array<String> = null;
        var w: String = null;
        Lang.sanitize();
        Lang.check();
        if (!Lang.initDone) {
            Lang.initDone = true;
            Item.init(Lang.onItemDownloaded, (it) -> Lang.onItemInstalled(it, 0));
        }
        var mods: Array<Item> = Item.listSubscribed();
        if (mods != null) {
            for (mod in mods) {
                inf = mod.getInstallInfo();
                if (inf == null) {
                    mod.download(true);
                } else {
                    if (mod.getState() & 8 != 0) {
                        mod.download(true);
                    }
                    Lang.readModPath(inf.path, (cast (haxe.Int64.toStr((mod.id : UID).getInt64())) : String));
                }
            }
        }
        var args: Array<String> = Sys.args();
        while (args.length > 0) {
            arg = args.shift();
            if (arg == "--workshop-test" && args.length > 0) {
                tool.mod.ModManager.instance.deactivateAllMods(true);
                var shift2: Dynamic = args.shift();
                var p: String = shift2;
                Sys.println("[Workshop] Try to load mod content at: " + p);
                try {
                    dat = tool.WorkshopManager.Mod.parsePath(p);
                    if (dat != null && dat.warnings != null) {
                        var44 = 0;
                        datWarnings = cast dat.warnings;
                        while (true) {
                            if (var44 >= datWarnings.length) {
                                break;
                            }
                            w = datWarnings[var44];
                            var44++;
                            Sys.println("[Workshop] Warning: " + w);
                            continue;
                        }
                    }
                    if (dat.category == "language") {
                        Lang.readModPath(p, "_debug");
                    }
                    continue;
                } catch (shift2:Dynamic) {
                    Sys.println("[Workshop] Error: " + Std.string(shift2));
                    continue;
                }
            }
        }
    }

    public static function check(): Void {
        if (Lang.checkDone) {
            return;
        }
        Lang.checkDone = true;
    }

    public static function sanitize(): Void {
        var var1: Array<{ var chars: String; var codes: Array<String>; var id: String; var isMod: Bool; var mo: String; var name: String; var src: String; }> = cast Lang.LANGS;
        var var4: ((Dynamic, Dynamic) -> Int);
        if (__anon_8314 == null) {
            var4 = null;
        } else {
            var4 = __anon_8314;
        }
        var1.sort(var4);
    }

    public static function getFontName(font: String): String {
        switch (font) {
            case "adys":
                return (GetText.inlineL113(Lang.t, "U29_FONT_ADYS", null) : LocaleString).add(" {adysLogo@img}");
            case "arial":
                return "Arial";
            case "classic":
                return GetText.inlineL113(Lang.t, "U29_FONT_CLASSIC", null);
            case "legacy":
                return GetText.inlineL113(Lang.t, "U29_FONT_LEGACY", null);
            default:
                tool.log.LogUtils.logError("Undefined font " + font, cast { fileName: "src/Lang.hx", lineNumber: 66, className: "Lang", methodName: "getFontName" });
                return "Undefined font";
        }
    }

    public static function __anon_8314(a: { var chars: String; var codes: Array<String>; var id: String; var isMod: Bool; var mo: String; var name: String; var src: String; }, b: { var chars: String; var codes: Array<String>; var id: String; var isMod: Bool; var mo: String; var name: String; var src: String; }): Int {
        var toLowerCase2: String = a.id.toLowerCase();
        if (b.id.toLowerCase() < toLowerCase2) {
            return 1;
        }
        return (a.id.toLowerCase() == b.id.toLowerCase() ? 0 : -1);
    }

    public static function __anon_8338(t: __ClosureCtx_5521, __get: String): Void {
        var inf: { var chars: String; var codes: Array<String>; var id: String; var isMod: Bool; var mo: String; var name: String; var src: String; } = Lang.get(__get);
        var data: haxe.io.Bytes = null;
        if (inf.mo == null) {
            data = hxd.Res.load("lang/main." + __get + ".mo").entry.getBytes();
        } else {
            data = sys.io.File.getBytes(inf.mo);
        }
        if (inf != null && inf.src != null) {
            (switch (t) { case __ClosureCtx_5521.Ctx(_, __param): __param; })[0](inf.src);
            if (data != null) {
                (switch (t) { case __ClosureCtx_5521.Ctx(__param, _): __param; }).readNextMo(data);
            }
        } else {
            if (data != null) {
                (switch (t) { case __ClosureCtx_5521.Ctx(__param, _): __param; }).readMo(data);
            }
        }
    }
}
