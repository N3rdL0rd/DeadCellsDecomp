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

class Lang {
    public static var LANG: String = "??";
    public static var FONT_USED: String = "classic";
    public static var FONTS_COMPATIBILITY: Array<{ var chars: String; var fonts: Array<String>; }> = [{chars: "latin", fonts: ["classic", "legacy", "arial", "adys", "avril", "monoUbuntu"]}, {chars: "cyrillic", fonts: ["classic", "arial", "adys"]}, {chars: "schinese", fonts: ["classic"]}, {chars: "korean", fonts: ["classic"]}, {chars: "tchinese", fonts: ["classic"]}, {chars: "japanese", fonts: ["classic"]}, {chars: "langs", fonts: ["classic"]}, {chars: "numbers", fonts: ["hotline", "sts"]}];
    public static var CUSTOM_FONTS: Array<String> = ["avril", "hotline", "sts", "monoUbuntu"];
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
            var obj: Dynamic = Math.floor(s % 3600 / 60.0);
            var n: Null<Int> = 2;
            if (n == null) {
                n = 2;
            }
            var obj2: String = Std.string(obj);
            while (true) {
                if (obj2.length >= cast(n, Int)) {
                    break;
                }
                obj2 = "0" + obj2;
            }
            timeT += obj2 + (long ? "m " : ":");
        }
        var obj3: Dynamic = Math.floor((s % 3600 : Int) % 60);
        var n2: Null<Int> = 2;
        if (n2 == null) {
            n2 = 2;
        }
        var obj4: String = Std.string(obj3);
        while (true) {
            if (obj4.length >= cast(n2, Int)) {
                break;
            }
            obj4 = "0" + obj4;
        }
        timeT += obj4 + (long ? "s " : ".");
        if (withMs) {
            var obj5: Dynamic = Std.int((seconds - s) * 1000.0);
            var n3: Null<Int> = 3;
            if (n3 == null) {
                n3 = 2;
            }
            var obj6: String = Std.string(obj5);
            while (true) {
                if (obj6.length >= cast(n3, Int)) {
                    break;
                }
                obj6 = "0" + obj6;
            }
            timeT += obj6 + (long ? "ms " : "");
        }
        return timeT;
    }

    public static function dTime(seconds: Float): String {
        var s: Int = Std.int(seconds);
        var h: Int = Math.floor(s / 3600.0);
        var m: Int = Math.floor(s % 3600 / 60.0);
        var value: Float = (s % 3600 : Int) % 60;
        s = Math.floor(value);
        var ms: Int = Std.int((seconds - Std.int(seconds)) * 1000.0);
        var out: String = "";
        var n: Null<Int> = 2;
        if (n == null) {
            n = 2;
        }
        var str: String = Std.string(m);
        while (true) {
            if (str.length >= cast(n, Int)) {
                break;
            }
            str = "0" + str;
        }
        out = out + str + ":";
        var n2: Null<Int> = 2;
        if (n2 == null) {
            n2 = 2;
        }
        var str2: String = Std.string(s);
        while (true) {
            if (str2.length >= cast(n2, Int)) {
                break;
            }
            str2 = "0" + str2;
        }
        out = out + str2;
        var n3: Null<Int> = 2;
        if (n3 == null) {
            n3 = 2;
        }
        var str3: String = Std.string(s);
        while (true) {
            if (str3.length >= cast(n3, Int)) {
                break;
            }
            str3 = "0" + str3;
        }
        out = out + str3;
        return out;
    }

    public static function ftime(seconds: Float, long: Null<Bool> = false, withMs: Null<Bool> = false): String {
        var s: Int = Std.int(seconds);
        var h: Int = Math.floor(s / 3600.0);
        var m: Int = Math.floor(s % 3600 / 60.0);
        var value: Float = (s % 3600 : Int) % 60;
        s = Math.floor(value);
        var ms: Int = Std.int((seconds - Std.int(seconds)) * 1000.0);
        if (!cast(long, Bool)) {
            if (h == 0 && m == 0) {
                var langT: GetText;
                var n: Null<Int>;
                if (cast(withMs, Bool)) {
                    langT = Lang.t;
                    n = 3;
                    if (n == null) {
                        n = 2;
                    }
                } else {
                    return Lang.t._("::s::s",{ s: s });
                }
                var ms2: String;
                ms2 = Std.string(ms);
                while (true) {
                    if (ms2.length >= cast(n, Int)) {
                        break;
                    }
                    ms2 = "0" + ms2;
                }
                return langT._("::s::s ::ms::ms",{ s: s, ms: ms2 });
            }
            if (h == 0) {
                if (cast(withMs, Bool)) {
                    var langT2: GetText;
                    langT2 = Lang.t;
                    var n2: Null<Int>;
                    n2 = 3;
                    if (n2 == null) {
                        n2 = 2;
                    }
                    var ms3: String;
                    ms3 = Std.string(ms);
                    while (true) {
                        if (ms3.length >= cast(n2, Int)) {
                            break;
                        }
                        ms3 = "0" + ms3;
                    }
                    return langT2._("::m::m ::s::s ::ms::ms",{ m: m, s: s, ms: ms3 });
                }
                var langT3: GetText;
                langT3 = Lang.t;
                var str: String;
                str = Std.string(s);
                while (str.length < 2) {
                    str = "0" + str;
                }
                return langT3._("::m::m ::s::s",{ m: m, s: str });
            }
            if (cast(withMs, Bool)) {
                var langT4: GetText;
                langT4 = Lang.t;
                var str2: String;
                str2 = Std.string(m);
                while (str2.length < 2) {
                    str2 = "0" + str2;
                }
                var str3: String;
                str3 = Std.string(s);
                while (str3.length < 2) {
                    str3 = "0" + str3;
                }
                var n3: Null<Int>;
                n3 = 3;
                if (n3 == null) {
                    n3 = 2;
                }
                var ms4: String;
                ms4 = Std.string(ms);
                while (true) {
                    if (ms4.length >= cast(n3, Int)) {
                        break;
                    }
                    ms4 = "0" + ms4;
                }
                return langT4._("::h::h ::m::m ::s::s ::ms::ms",{ h: h, m: str2, s: str3, ms: ms4 });
            }
            var langT5: GetText = Lang.t;
            var str4: String = Std.string(m);
            while (str4.length < 2) {
                str4 = "0" + str4;
            }
            var str5: String = Std.string(s);
            while (str5.length < 2) {
                str5 = "0" + str5;
            }
            return langT5._("::h::h ::m::m ::s::s",{ h: h, m: str4, s: str5 });
        }
        if (h == 0 && m == 0) {
            var langT6: GetText;
            var n4: Null<Int>;
            if (cast(withMs, Bool)) {
                langT6 = Lang.t;
                n4 = 3;
                if (n4 == null) {
                    n4 = 2;
                }
            } else {
                return Lang.t._("::s:: seconde(s)",{ s: s });
            }
            var ms5: String;
            ms5 = Std.string(ms);
            while (true) {
                if (ms5.length >= cast(n4, Int)) {
                    break;
                }
                ms5 = "0" + ms5;
            }
            return langT6._("::s:: seconde(s) ::ms:: milliseconde(s)",{ s: s, ms: ms5 });
        }
        if (h == 0) {
            if (cast(withMs, Bool)) {
                var langT7: GetText;
                langT7 = Lang.t;
                var str6: String;
                str6 = Std.string(s);
                while (str6.length < 2) {
                    str6 = "0" + str6;
                }
                var n5: Null<Int>;
                n5 = 3;
                if (n5 == null) {
                    n5 = 2;
                }
                var ms6: String;
                ms6 = Std.string(ms);
                while (true) {
                    if (ms6.length >= cast(n5, Int)) {
                        break;
                    }
                    ms6 = "0" + ms6;
                }
                return langT7._("::m:: minute(s) ::s:: seconde(s) ::ms:: milliseconde(s)",{ m: m, s: str6, ms: ms6 });
            }
            var langT8: GetText;
            langT8 = Lang.t;
            var str7: String;
            str7 = Std.string(s);
            while (str7.length < 2) {
                str7 = "0" + str7;
            }
            return langT8._("::m:: minute(s) ::s:: seconde(s)",{ m: m, s: str7 });
        }
        if (cast(withMs, Bool)) {
            var langT9: GetText;
            langT9 = Lang.t;
            var str8: String;
            str8 = Std.string(m);
            while (str8.length < 2) {
                str8 = "0" + str8;
            }
            var str9: String;
            str9 = Std.string(s);
            while (str9.length < 2) {
                str9 = "0" + str9;
            }
            var n6: Null<Int>;
            n6 = 3;
            if (n6 == null) {
                n6 = 2;
            }
            var ms7: String;
            ms7 = Std.string(ms);
            while (true) {
                if (ms7.length >= cast(n6, Int)) {
                    break;
                }
                ms7 = "0" + ms7;
            }
            return langT9._("::h:: heure(s) ::m:: minute(s) ::s:: seconde(s) ::ms:: milliseconde(s)",{ h: h, m: str8, s: str9, ms: ms7 });
        }
        var langT10: GetText = Lang.t;
        var str10: String = Std.string(m);
        while (str10.length < 2) {
            str10 = "0" + str10;
        }
        var str11: String = Std.string(s);
        while (str11.length < 2) {
            str11 = "0" + str11;
        }
        return langT10._("::h:: heure(s) ::m:: minute(s) ::s:: seconde(s)",{ h: h, m: str10, s: str11 });
    }

    public static function getCustomPresetName(id: CGPreset): String {
        switch (id) {
            case SpeedRun:
                return Lang.t._("Speed Run");
            case FullBrut:
                return Lang.t._("J'aime la Brutalité");
            case FullTact:
                return Lang.t._("J'aime la Tactique");
            case FullSurv:
                return Lang.t._("J'aime la Survie");
            case FullCaC:
                return Lang.t._("Au plus près du danger");
            case FullDistance:
                return Lang.t._("Chasseur prudent");
            case GlassNinja:
                return Lang.t._("Un coup, un mort (la vôtre)");
            case Megafection:
                return Lang.t._("Maladie foudroyante");
            case FireAndFlame:
                return Lang.t._("Tout feu tout flamme !");
            case CustomPreset1:
                return Lang.t._("Présélection personnalisée ::index::",{ index: 1 });
            case CustomPreset2:
                return Lang.t._("Présélection personnalisée ::index::",{ index: 2 });
            case CustomPreset3:
                return Lang.t._("Présélection personnalisée ::index::",{ index: 3 });
            case CustomPreset4:
                return Lang.t._("Présélection personnalisée ::index::",{ index: 4 });
            case CustomPreset5:
                return Lang.t._("Présélection personnalisée ::index::",{ index: 5 });
            case CustomPreset6:
                return Lang.t._("Présélection personnalisée ::index::",{ index: 6 });
            case CustomPreset7:
                return Lang.t._("Présélection personnalisée ::index::",{ index: 7 });
            case CustomPreset8:
                return Lang.t._("Présélection personnalisée ::index::",{ index: 8 });
            case CustomPreset9:
                return Lang.t._("Présélection personnalisée ::index::",{ index: 9 });
            case CustomPreset10:
                return Lang.t._("Présélection personnalisée ::index::",{ index: 10 });
            default:
                return null;
        }
    }

    public static function getAchievementDesc(id: EAchievement): String {
        switch (id) {
            case BIOME_REACHED_COURTYARD:
                return Lang.t._("Vous avez atteint la Promenade des Condamnés pour la première fois !");
            case BIOME_REACHED_PRISONROOF:
                return Lang.t._("Vous avez atteint les Toits de la Prison pour la première fois !");
            case BIOME_REACHED_BRIDGE:
                return Lang.t._("Vous avez atteint le Pont Noir pour la première fois !");
            case BIOME_REACHED_OSSUARY:
                return Lang.t._("Vous avez atteint le Charnier pour la première fois !");
            case BIOME_REACHED_PRISONDEPTH:
                return Lang.t._("Vous avez atteint les Profondeurs de la Prison pour la première fois !");
            case BIOME_REACHED_SEWERS:
                return Lang.t._("Vous avez atteint les Egouts Toxiques pour la première fois !");
            case BIOME_REACHED_SEWERSDEPTH:
                return Lang.t._("Vous avez atteint l'Ancien Réseau d'Egouts pour la première fois !");
            case BIOME_REACHED_STILTVILLAGE:
                return Lang.t._("Vous avez atteint le Gué des Brumes pour la première fois !");
            case BIOME_REACHED_CEMETERY:
                return Lang.t._("Vous avez atteint le Cimetière du Val pour la première fois !");
            case BIOME_REACHED_CRYPT:
                return Lang.t._("Vous avez atteint le Sépulcre Oublié pour la première fois !");
            case BIOME_REACHED_CLOCKTOWER:
                return Lang.t._("Vous avez atteint la Tour de l'Horloge pour la première fois !");
            case BIOME_REACHED_TOPCLOCKTOWER:
                return Lang.t._("Vous avez atteint la Salle de l'Horloge pour la première fois !");
            case BIOME_REACHED_ANCIENTTEMPLE:
                return Lang.t._("Vous avez atteint le Temple Ancien pour la première fois !");
            case BIOME_REACHED_CASTLE:
                return Lang.t._("Vous avez atteint le Château pour la première fois !");
            case BIOME_REACHED_THRONE:
                return Lang.t._("Vous avez atteint le Trône pour la première fois !");
            case EXPLO_GETRUNE_VINE:
                return Lang.t._("Vous avez absorbé la Rune des Vignes !");
            case EXPLO_GETRUNE_SCORING:
                return Lang.t._("Vous avez absorbé la Rune du Challenger !");
            case EXPLO_GETRUNE_TELEPORT:
                return Lang.t._("Vous avez absorbé la Rune de Téléportation !");
            case EXPLO_GETRUNE_BREAKGROUND:
                return Lang.t._("Vous avez absorbé la Rune du Bélier !");
            case EXPLO_GETRUNE_WALLGRAB:
                return Lang.t._("Vous avez absorbé la Rune de l'Araignée !");
            case EXPLO_FIRST_TIMEDDOOR:
                return Lang.t._("Vous avez ouvert votre première porte minutée !");
            case EXPLO_FIRST_RIFTCHALLENGE:
                return Lang.t._("Vous avez réussi une Faille de Défi !");
            case EXPLO_FIRST_SECRETZONE:
                return Lang.t._("Vous avez trouvé votre première zone secrète !");
            case FEAT_KILLWITH_ELEVATOR:
                return Lang.t._("Tuer un ennemi avec un ascenseur.");
            case FEAT_KILLYOURSELF_ELEVATOR:
                return Lang.t._("Se suicider avec un ascenseur.");
            case FEAT_KILLYOURSELF_NOPE:
                return Lang.t._("Vous avez déjoué la mort !");
            case FEAT_DEATH_LOST_100_CELLS:
                return Lang.t._("Vous êtes mort avec au moins 100 cellules sur vous.");
            case FEAT_DIVE_SPIKES:
                return Lang.t._("Faire une attaque plongeante... et atterrir dans des piques mortelles !");
            case FEAT_ENDGAME_STARTWEAPON:
                return Lang.t._("Vous avez terminé le jeu avec l'épée, l'arc, ou le bouclier de départ.");
            case FEAT_SURVIVE_CURSE:
                return Lang.t._("Être maudit... et y survivre !");
            case FEAT_COMPLETE_1_DAILYRUN:
                return Lang.t._("Vous avez terminé un défi quotidien, bravo !");
            case FIGHT_BEAT_100_ELITES:
                return Lang.t._("Vous avez triomphé de près de 100 monstres élites !");
            case FIGHT_BEAT_BEHEMOTH:
                return Lang.t._("Vous avez battu \"Le Concierge\" !");
            case FIGHT_BEAT_BEHOLDER:
                return Lang.t._("Vous avez battu \"Conjonctivius\" !");
            case FIGHT_BEAT_BERSERK:
                return Lang.t._("Vous avez battu la Gardienne du Temps !");
            case FIGHT_BEAT_KINGSHAND:
                return Lang.t._("Vous avez battu la Main du Roi !");
            case FIGHT_BEAT_BEHEMOTH_NODAMAGE:
                return Lang.t._("Vous avez vaincu \"Le Concierge\" sans prendre le moindre coup !");
            case FIGHT_BEAT_BEHOLDER_NODAMAGE:
                return Lang.t._("Vous avez vaincu \"Conjonctivius\" sans prendre le moindre coup !");
            case FIGHT_BEAT_BERSERK_NODAMAGE:
                return Lang.t._("Vous avez battu la Gardienne du Temps sans prendre le moindre coup !");
            case FIGHT_BEAT_KINGSHAND_NODAMAGE:
                return Lang.t._("Vous avez battu La Main du Roi sans prendre le moindre coup !");
            case EQUIP_UNLOCK_10_WEAPONS:
                return Lang.t._("Vous avez débloqué 10 armes !");
            case EQUIP_UNLOCK_10_ACTIVES:
                return Lang.t._("Vous avez débloqué 10 actifs !");
            case EQUIP_ENDGAME_YOLO:
                return Lang.t._("Vous avez terminé le jeu avec \"l'Ygdar Orus Li Ox\" en votre possession !");
            case EQUIP_ENDGAME_CURSEDSWORD:
                return Lang.t._("Vous avez terminé le jeu avec l'Épée Maudite en votre possession !");
            case EXPLO_GETBOSSRUNE_FIRST:
                return Lang.t._("Vous avez absorbé votre première Cellule Souche de Boss !");
            case EXPLO_GETBOSSRUNE_SECOND:
                return Lang.t._("Vous avez absorbé votre deuxième Cellule Souche de Boss !");
            case EXPLO_GETBOSSRUNE_THIRD:
                return Lang.t._("Vous avez absorbé votre troisième Cellule Souche de Boss !");
            case EXPLO_GETBOSSRUNE_FOURTH:
                return Lang.t._("Vous avez absorbé votre quatrième Cellule Souche de Boss");
            case FEAT_ENDGAME_BOSSRUNE_1:
                return Lang.t._("Vous avez terminé le jeu avec une Cellule Souche de Boss d'inoculée !");
            case FEAT_ENDGAME_BOSSRUNE_2:
                return Lang.t._("Vous avez terminé le jeu avec deux Cellules Souches de Boss d'inoculées !");
            case FEAT_ENDGAME_BOSSRUNE_3:
                return Lang.t._("Vous avez terminé le jeu avec trois Cellules Souches de Boss d'inoculées !");
            case FEAT_ENDGAME_BOSSRUNE_4:
                return Lang.t._("Vous avez terminé le jeu avec quatre Cellules Souches de Boss d'inoculées");
            case BIOME_REACHED_BEHOLDERPIT:
                return Lang.t._("Vous avez atteint la Crypte Nauséabonde pour la première fois !");
            case EXPLO_GETBOSSRUNE_FIFTH:
                return Lang.t._("Vous avez absorbé votre cinquième Cellule Souche de Boss");
            case FIGHT_BEAT_GIANT:
                return Lang.t._("Vous avez battu Gigantus !");
            case FIGHT_BEAT_COLLECTOR:
                return Lang.t._("Vous avez battu le Collector !");
            case BIOME_REACHED_CAVERN:
                return Lang.t._("Vous avez atteint la Caverne pour la première fois !");
            case BIOME_REACHED_ASTROLAB:
                return Lang.t._("Vous avez atteint l'Astrolab pour la première fois !");
            case BIOME_REACHED_GIANT:
                return Lang.t._("Vous avez atteint le Repaire du Gardien pour la première fois !");
            case BIOME_REACHED_OBSERVATORY:
                return Lang.t._("Vous avez atteint l'Observatoire pour la première fois !");
            case FEAT_ENDGAME_BOSSRUNE_5:
                return Lang.t._("Vous avez terminé le jeu avec cinq Cellules Souches de Boss d'inoculées");
            case FIGHT_BEAT_GIANT_NODAMAGE:
                return Lang.t._("Vous avez vaincu Gigantus sans prendre le moindre coup !");
            case FIGHT_BEAT_COLLECTOR_NODAMAGE:
                return Lang.t._("Vous avez vaincu le Collecteur sans prendre le moindre coup !");
            case FIGHT_BEAT_MAMATICK:
                return Lang.t._("Vous avez vaincu Maman Tique !");
            case FIGHT_BEAT_MAMATICK_NODAMAGE:
                return Lang.t._("Vous avez vaincu Maman Tique sans prendre le moindre coup !");
            case FEAT_ENDGAME_NOKILL_MUSHROOM_BOI:
                return Lang.t._("Vous avez terminé le jeu sans sacrifier le Compagnon Champignon une seule fois !");
            case FEAT_EXPLODE_MUSHROOM_BOI:
                return Lang.t._("Sacrifier le Compagnon Champignon.");
            case FEAT_SACRIFICE_MUSHROOM_BOI:
                return Lang.t._("Apaiser la colère de Maman Tique.");
            case FEAT_PRISON_NOBREAK_DOOR:
                return Lang.t._("Terminer le premier niveau sans briser de porte.");
            case BIOME_REACHED_GREENHOUSE:
                return Lang.t._("Vous avez atteint la Serre pour la première fois !");
            case BIOME_REACHED_SWAMP:
                return Lang.t._("Vous avez atteint le Marais des Fugitifs pour la première fois !");
            case BIOME_REACHED_SWAMPHEART:
                return Lang.t._("Vous avez atteint la Tanière pour la première fois !");
            case BIOME_REACHED_PRISONCORRUPT:
                return Lang.t._("Vous avez atteint la Prison Corrompue pour la première fois !");
            case BIOME_REACHED_DISTILLERY:
                return Lang.t._("Vous avez atteint la Distillerie pour la première fois !");
            case FEAT_FINISHLEVEL_NOLAUNCHER:
                return Lang.t._("Vous avez terminé la Distillerie sans utiliser le Lance-Tonneaux !");
            case FEAT_KILLWITH_BARREL:
                return Lang.t._("Vous avez tué un Travailleur Infecté avec son propre tonneau !");
            case BIOME_REACHED_GARDENER:
                return Lang.t._("Vous avez atteint le Jardin Royal pour la première fois !");
            case BIOME_REACHED_CLIFF:
                return Lang.t._("Vous avez atteint la Falaise pour la première fois !");
            case BIOME_REACHED_TUMULUS:
                return Lang.t._("Vous avez atteint le Tumulus pour la première fois !");
            case FIGHT_BEAT_GARDENER_NOBOUNCE:
                return Lang.t._("Vous avez vaincu le Jardinier sans utiliser de champignon !");
            case FIGHT_BEAT_GARDENER:
                return Lang.t._("Vous avez vaincu le Jardinier !");
            case FIGHT_BEAT_GARDENER_NODAMAGE:
                return Lang.t._("Vous avez vaincu le Jardinier sans prendre le moindre coup !");
            case FEAT_NECROMANT_REVIVE_3_MOBS:
                return Lang.t._("Vous avez laissé le Necromant ressusciter 3 ennemis");
            case FEAT_FLYINGSWORD_JEALOUSY:
                return Lang.t._("Sacrifier un pet avec l'épée volante");
            case FEAT_LIGHTNING_WATER_KILL:
                return Lang.t._("Tuer un ennemi par électrocution dans l'eau");
            case FEAT_COMBO_SICKLES:
                return Lang.t._("Vous avez fait un combo avec les serpes");
            case FEAT_PENDULO_TRAP_KILL:
                return Lang.t._("Vous avez tué un ennemi grâce à un piège");
            case FEAT_COSTUME_REQUIRED:
                return Lang.t._("Vous vous êtes bien sapés");
            case BIOME_REACHED_SHIPWRECK:
                return Lang.t._("Reach the Shipwreck for the first time! || Achievement desc");
            case BIOME_REACHED_LIGHTHOUSE:
                return Lang.t._("Reach the Lighthouse for the first time!");
            case BIOME_REACHED_QUEENARENA:
                return Lang.t._("Reach the Crown for the first time!");
            case FIGHT_BEAT_QUEEN:
                return Lang.t._("You beat the Queen!");
            case FIGHT_BEAT_QUEEN_NODAMAGE:
                return Lang.t._("You beat the Queen without taking a single hit!");
            case FIGHT_BEAT_QUEEN_FALL:
                return Lang.t._("Beat the Queen by pushing her into the void");
            case FIGHT_BEAT_QUEEN_CARDS:
                return Lang.t._("Beat the Queen with the Killing Deck");
            case FIGHT_BEAT_QUEEN_COSTUME:
                return Lang.t._("Beat the Queen with a Queen outfit");
            case FEAT_STAPHY_EVOLVE:
                return Lang.t._("Get the Leghugger to evolve");
            case FEAT_KILL_PIRATE_CANNON:
                return Lang.t._("Kill a Pirate Captain with the Scavenged Bombard");
            case FEAT_WRECKINGBALL_STRIKE:
                return Lang.t._("Kill five enemies with a single throw and recall of the Wrecking Ball");
            case FEAT_HANDHOOK_SPIKES:
                return Lang.t._("Throw an enemy into spikes using the Hand Hook");
            case FEAT_SHARK_WATER:
                return Lang.t._("Help the shark get back to the water");
            case FEAT_SERVANT_COSTUME:
                return Lang.t._("Finish the Lighthouse while wearing a Servant outfit");
            case FEAT_TWO_PETS:
                return Lang.t._("Have 2 pets active at the same time");
            case FEAT_STAPHY_KILL_STAPHY:
                return Lang.t._("Get the Leghugger to kill an Armored Shrimp");
            case FIGHT_BEAT_AMAZONS:
                return Lang.t._("You finished the Lighthouse!");
            case FIGHT_BEAT_AMAZONS_NODAMAGE:
                return Lang.t._("You finished the Lighthouse without taking any damage!");
            case BIOME_REACHED_BANK:
                return Lang.t._("U28_ACHIEV_DESC_BIOME_REACHED_BANK");
            case FEAT_DEBT:
                return Lang.t._("U28_ACHIEV_DESC_FEAT_DEBT");
            case FIGHT_BEAT_MIMIC:
                return Lang.t._("U28_ACHIEV_DESC_FIGHT_BEAT_MIMIC");
            case BIOME_REACHED_PGARDEN:
                return Lang.t._("DLCP_ACHIEV_DESC_BIOME_REACHED_PGARDEN");
            case BIOME_REACHED_PCASTLE:
                return Lang.t._("DLCP_ACHIEV_DESC_BIOME_REACHED_PCASTLE");
            case BIOME_REACHED_DEATH:
                return Lang.t._("DLCP_ACHIEV_DESC_BIOME_REACHED_DEATH");
            case BIOME_REACHED_DOOKU:
                return Lang.t._("DLCP_ACHIEV_DESC_BIOME_REACHED_DOOKU");
            case FIGHT_BEAT_DEATH:
                return Lang.t._("DLCP_ACHIEV_DESC_FIGHT_BEAT_DEATH");
            case FIGHT_BEAT_DEATH_NODAMAGE:
                return Lang.t._("DLCP_ACHIEV_DESC_FIGHT_BEAT_DEATH_NODAMAGE");
            case FIGHT_BEAT_DOOKU:
                return Lang.t._("DLCP_ACHIEV_DESC_FIGHT_BEAT_DOOKU");
            case FIGHT_BEAT_DOOKU_BEAST:
                return Lang.t._("DLCP_ACHIEV_DESC_FIGHT_BEAT_DOOKU_BEAST");
            case FIGHT_BEAT_DOOKU_NODAMAGE:
                return Lang.t._("DLCP_ACHIEV_DESC_FIGHT_BEAT_DOOKU_NO_DAMAGE");
            case FEAT_CAT_KILL_DEATH:
                return Lang.t._("DLCP_ACHIEV_DESC_FEAT_CAT_KILL_DEATH");
            case FEAT_AXE_KILL_WWOLF:
                return Lang.t._("DLCP_ACHIEV_DESC_FEAT_AXE_KILL_WWOLF");
            case FEAT_VKILLER_KILL_DOOKU:
                return Lang.t._("DLCP_ACHIEV_DESC_FEAT_VKILLER_KILL_DOOKU");
            case FEAT_BIBLE_MULTI_HIT:
                return Lang.t._("DLCP_ACHIEV_DESC_FEAT_BIBLE_MULTI_HIT");
            default:
                return null;
        }
    }

    public static function getAchievementName(id: EAchievement): String {
        switch (id) {
            case BIOME_REACHED_COURTYARD:
                return Lang.t._("L'air frais a du bon");
            case BIOME_REACHED_PRISONROOF:
                return Lang.t._("Une vue magnifique");
            case BIOME_REACHED_BRIDGE:
                return Lang.t._("Un moment de répit... ?");
            case BIOME_REACHED_OSSUARY:
                return Lang.t._("Comme une odeur de chair brulée");
            case BIOME_REACHED_PRISONDEPTH:
                return Lang.t._("Des geoliers peu commode...");
            case BIOME_REACHED_SEWERS:
                return Lang.t._("Pas besoin de plombier italien");
            case BIOME_REACHED_SEWERSDEPTH:
                return Lang.t._("Attention aux mycoses...");
            case BIOME_REACHED_STILTVILLAGE:
                return Lang.t._("Il est frais mon poisson !");
            case BIOME_REACHED_CEMETERY:
                return Lang.t._("Vous auriez pu ramener des fleurs...");
            case BIOME_REACHED_CRYPT:
                return Lang.t._("Peur du noir ?");
            case BIOME_REACHED_CLOCKTOWER:
                return Lang.t._("Tic... Tac...");
            case BIOME_REACHED_TOPCLOCKTOWER:
                return Lang.t._("Bataille au sommet");
            case BIOME_REACHED_ANCIENTTEMPLE:
                return Lang.t._("Pas le temps pour l'archéologie");
            case BIOME_REACHED_CASTLE:
                return Lang.t._("Prière de ne pas abîmer le marbre");
            case BIOME_REACHED_THRONE:
                return Lang.t._("Ployer le genou ? JAMAIS !");
            case EXPLO_GETRUNE_VINE:
                return Lang.t._("Fini les chatouillis !");
            case EXPLO_GETRUNE_SCORING:
                return Lang.t._("Fini la procrastination !");
            case EXPLO_GETRUNE_TELEPORT:
                return Lang.t._("Fini le frottage !");
            case EXPLO_GETRUNE_BREAKGROUND:
                return Lang.t._("Fini la délicatesse !");
            case EXPLO_GETRUNE_WALLGRAB:
                return Lang.t._("Fini la pesanteur !");
            case EXPLO_FIRST_TIMEDDOOR:
                return Lang.t._("Rapide !");
            case EXPLO_FIRST_RIFTCHALLENGE:
                return Lang.t._("Ca n'était pas si difficile que ça, si ?");
            case EXPLO_FIRST_SECRETZONE:
                return Lang.t._("Fin limier");
            case FEAT_KILLWITH_ELEVATOR:
                return Lang.t._("Attention à la fermeture des portes...");
            case FEAT_KILLYOURSELF_ELEVATOR:
                return Lang.t._("La mort vient d'en haut");
            case FEAT_KILLYOURSELF_NOPE:
                return Lang.t._("Ah ah, pas cette fois !");
            case FEAT_DEATH_LOST_100_CELLS:
                return Lang.t._("Quel gâchis...");
            case FEAT_DIVE_SPIKES:
                return Lang.t._("On l'a tous fait une fois...");
            case FEAT_ENDGAME_STARTWEAPON:
                return Lang.t._("Bah quoi, elles ne sont pas si mal, ces armes...");
            case FEAT_SURVIVE_CURSE:
                return Lang.t._("Péché absous");
            case FEAT_COMPLETE_1_DAILYRUN:
                return Lang.t._("Toujours plus fort, toujours plus vite.");
            case FIGHT_BEAT_100_ELITES:
                return Lang.t._("Même pas peur !");
            case FIGHT_BEAT_BEHEMOTH:
                return Lang.t._("Fat & Furious");
            case FIGHT_BEAT_BEHOLDER:
                return Lang.t._("T'as pas un truc dans l'oeil ?");
            case FIGHT_BEAT_BERSERK:
                return Lang.t._("Fine lame");
            case FIGHT_BEAT_KINGSHAND:
                return Lang.t._("Le dernier rempart tombe...");
            case FIGHT_BEAT_BEHEMOTH_NODAMAGE:
                return Lang.t._("Vite fait, bien fait");
            case FIGHT_BEAT_BEHOLDER_NODAMAGE:
                return Lang.t._("Avoir le compas dans l'oeil");
            case FIGHT_BEAT_BERSERK_NODAMAGE:
                return Lang.t._("Tel est pris...");
            case FIGHT_BEAT_KINGSHAND_NODAMAGE:
                return Lang.t._("Terminé en un tour de main, ah ah !");
            case EQUIP_UNLOCK_10_WEAPONS:
                return Lang.t._("Slash ! Slash !");
            case EQUIP_UNLOCK_10_ACTIVES:
                return Lang.t._("Bien équipé !");
            case EQUIP_ENDGAME_YOLO:
                return Lang.t._("Jamais tombé au combat");
            case EQUIP_ENDGAME_CURSEDSWORD:
                return Lang.t._("J'aime vivre dangereusement");
            case EXPLO_GETBOSSRUNE_FIRST:
                return Lang.t._("Extraction chirurgicale");
            case EXPLO_GETBOSSRUNE_SECOND:
                return Lang.t._("Extraction d'une main de maître");
            case EXPLO_GETBOSSRUNE_THIRD:
                return Lang.t._("Extraction d'une rare précision");
            case EXPLO_GETBOSSRUNE_FOURTH:
                return Lang.t._("Extraction fine");
            case FEAT_ENDGAME_BOSSRUNE_1:
                return Lang.t._("Les choses sérieuses commencent...");
            case FEAT_ENDGAME_BOSSRUNE_2:
                return Lang.t._("A vaincre sans péril...");
            case FEAT_ENDGAME_BOSSRUNE_3:
                return Lang.t._("Harder Better Faster Stronger");
            case FEAT_ENDGAME_BOSSRUNE_4:
                return Lang.t._("Allez, on s'accroche !");
            case BIOME_REACHED_BEHOLDERPIT:
                return Lang.t._("Même les rats n'y vont plus...");
            case EXPLO_GETBOSSRUNE_FIFTH:
                return Lang.t._("Extraction parfaite");
            case FIGHT_BEAT_GIANT:
                return Lang.t._("Ce n'est pas la taille qui compte");
            case FIGHT_BEAT_COLLECTOR:
                return Lang.t._("Je mets les pieds où je veux...");
            case BIOME_REACHED_CAVERN:
                return Lang.t._("Toi, tu creuses");
            case BIOME_REACHED_ASTROLAB:
                return Lang.t._("Attention à la chute...");
            case BIOME_REACHED_GIANT:
                return Lang.t._("Chaud devant !");
            case BIOME_REACHED_OBSERVATORY:
                return Lang.t._("La tête dans les étoiles");
            case FEAT_ENDGAME_BOSSRUNE_5:
                return Lang.t._("Bravo, tout simplement, bravo.");
            case FIGHT_BEAT_GIANT_NODAMAGE:
                return Lang.t._("C'est l'histoire de David...");
            case FIGHT_BEAT_COLLECTOR_NODAMAGE:
                return Lang.t._("Plus rien à collecter...");
            case FIGHT_BEAT_MAMATICK:
                return Lang.t._("Je t'ai à l'oeil ...");
            case FIGHT_BEAT_MAMATICK_NODAMAGE:
                return Lang.t._("Fini de me pomper l'air!");
            case FEAT_ENDGAME_NOKILL_MUSHROOM_BOI:
                return Lang.t._("C'est qui le plus beau des champignons?");
            case FEAT_EXPLODE_MUSHROOM_BOI:
                return Lang.t._("Une place de choix en enfer");
            case FEAT_SACRIFICE_MUSHROOM_BOI:
                return Lang.t._("Pacte avec le diable");
            case FEAT_PRISON_NOBREAK_DOOR:
                return Lang.t._("Gentleman");
            case BIOME_REACHED_GREENHOUSE:
                return Lang.t._("Va jouer dehors !");
            case BIOME_REACHED_SWAMP:
                return Lang.t._("Il est moche, il est puant, mais c'est leur marais !");
            case BIOME_REACHED_SWAMPHEART:
                return Lang.t._("Dans la vase jusqu'aux genoux ...");
            case BIOME_REACHED_PRISONCORRUPT:
                return Lang.t._("Ne. Touche. A. Rien!");
            case BIOME_REACHED_DISTILLERY:
                return Lang.t._("Santé !");
            case FEAT_FINISHLEVEL_NOLAUNCHER:
                return Lang.t._("Sapeur né");
            case FEAT_KILLWITH_BARREL:
                return Lang.t._("Retour à l'envoyeur");
            case BIOME_REACHED_GARDENER:
                return Lang.t._("Qui est entré dans mon mausolée ?!");
            case BIOME_REACHED_CLIFF:
                return Lang.t._("Attention à la marche");
            case BIOME_REACHED_TUMULUS:
                return Lang.t._("Croa Croa !");
            case FIGHT_BEAT_GARDENER_NOBOUNCE:
                return Lang.t._("Boing non merci !");
            case FIGHT_BEAT_GARDENER:
                return Lang.t._("L'arroseur arrosé");
            case FIGHT_BEAT_GARDENER_NODAMAGE:
                return Lang.t._("La main verte");
            case FEAT_NECROMANT_REVIVE_3_MOBS:
                return Lang.t._("Premiers soins");
            case FEAT_FLYINGSWORD_JEALOUSY:
                return Lang.t._("Moi jaloux ?");
            case FEAT_LIGHTNING_WATER_KILL:
                return Lang.t._("A là CloClo");
            case FEAT_COMBO_SICKLES:
                return Lang.t._("Combo Sickles");
            case FEAT_PENDULO_TRAP_KILL:
                return Lang.t._("Pris au piège");
            case FEAT_COSTUME_REQUIRED:
                return Lang.t._("Nous vous attendions...");
            case BIOME_REACHED_SHIPWRECK:
                return Lang.t._("Iceberg right ahead!");
            case BIOME_REACHED_LIGHTHOUSE:
                return Lang.t._("8th wonder");
            case BIOME_REACHED_QUEENARENA:
                return Lang.t._("A sparkle in the night");
            case FIGHT_BEAT_QUEEN:
                return Lang.t._("Her Majesty");
            case FIGHT_BEAT_QUEEN_NODAMAGE:
                return Lang.t._("Lilibet");
            case FIGHT_BEAT_QUEEN_FALL:
                return Lang.t._("Long live the Queen");
            case FIGHT_BEAT_QUEEN_CARDS:
                return Lang.t._("Full house");
            case FIGHT_BEAT_QUEEN_COSTUME:
                return Lang.t._("On Her Majesty's Secret Service");
            case FEAT_STAPHY_EVOLVE:
                return Lang.t._("Oh how fast they grow!");
            case FEAT_KILL_PIRATE_CANNON:
                return Lang.t._("Black flag");
            case FEAT_WRECKINGBALL_STRIKE:
                return Lang.t._("Spare!");
            case FEAT_HANDHOOK_SPIKES:
                return Lang.t._("Plank walk");
            case FEAT_SHARK_WATER:
                return Lang.t._("Put that thing back where it came from or so help me");
            case FEAT_SERVANT_COSTUME:
                return Lang.t._("Infiltration");
            case FEAT_TWO_PETS:
                return Lang.t._("Herder");
            case FEAT_STAPHY_KILL_STAPHY:
                return Lang.t._("You're not my family");
            case FIGHT_BEAT_AMAZONS:
                return Lang.t._("Firefighter");
            case FIGHT_BEAT_AMAZONS_NODAMAGE:
                return Lang.t._("Unwavering loyalty");
            case BIOME_REACHED_BANK:
                return Lang.t._("U28_ACHIEV_TITLE_BIOME_REACHED_BANK");
            case FEAT_DEBT:
                return Lang.t._("U28_ACHIEV_TITLE_FEAT_DEBT");
            case FIGHT_BEAT_MIMIC:
                return Lang.t._("U28_ACHIEV_TITLE_FIGHT_BEAT_MIMIC");
            case BIOME_REACHED_PGARDEN:
                return Lang.t._("DLCP_ACHIEV_TITLE_BIOME_REACHED_PGARDEN");
            case BIOME_REACHED_PCASTLE:
                return Lang.t._("DLCP_ACHIEV_TITLE_BIOME_REACHED_PCASTLE");
            case BIOME_REACHED_DEATH:
                return Lang.t._("DLCP_ACHIEV_TITLE_BIOME_REACHED_DEATH");
            case BIOME_REACHED_DOOKU:
                return Lang.t._("DLCP_ACHIEV_TITLE_BIOME_REACHED_DOOKU");
            case FIGHT_BEAT_DEATH:
                return Lang.t._("DLCP_ACHIEV_TITLE_FIGHT_BEAT_DEATH");
            case FIGHT_BEAT_DEATH_NODAMAGE:
                return Lang.t._("DLCP_ACHIEV_TITLE_FIGHT_BEAT_DEATH_NODAMAGE");
            case FIGHT_BEAT_DOOKU:
                return Lang.t._("DLCP_ACHIEV_TITLE_FIGHT_BEAT_DOOKU");
            case FIGHT_BEAT_DOOKU_BEAST:
                return Lang.t._("DLCP_ACHIEV_TITLE_FIGHT_BEAT_DOOKU_BEAST");
            case FIGHT_BEAT_DOOKU_NODAMAGE:
                return Lang.t._("DLCP_ACHIEV_TITLE_FIGHT_BEAT_DOOKU_NO_DAMAGE");
            case FEAT_CAT_KILL_DEATH:
                return Lang.t._("DLCP_ACHIEV_TITLE_FEAT_CAT_KILL_DEATH");
            case FEAT_AXE_KILL_WWOLF:
                return Lang.t._("DLCP_ACHIEV_TITLE_FEAT_AXE_KILL_WWOLF");
            case FEAT_VKILLER_KILL_DOOKU:
                return Lang.t._("DLCP_ACHIEV_TITLE_FEAT_VKILLER_KILL_DOOKU");
            case FEAT_BIBLE_MULTI_HIT:
                return Lang.t._("DLCP_ACHIEV_TITLE_FEAT_BIBLE_MULTI_HIT");
            default:
                return null;
        }
    }

    public static function getGPModeDesc(gpMode: GameplayMod): String {
        switch (gpMode) {
            case ForcedDarkness:
                return Lang.t._("OBSCURITÉ MORTELLE : le niveau est plongé dans la pénombre.");
            case DeathBombs:
                return Lang.t._("POT DE DÉPART : les ennemis lachent une bombe en mourant.");
            case ExplodingDoors:
                return Lang.t._("PORTES PIÉGÉES : les portes explosent.");
            case BloodThirst:
                return Lang.t._("SOIF DE SANG : tuez des ennemis continuellement ou mourez !");
            case FullPoison:
                return Lang.t._("VENIMEUX : tous ce qui vous blesse vous empoisonne.");
            case ChickenLightning:
                return Lang.t._("POULETHOR : le Poulet attaque les ennemis proches.");
            case ExtraFlyingBois:
                return Lang.t._("HITCHCOCK : il y a des volatiles partout !");
            case InvisibleMobs:
                return Lang.t._("BRUMES : gare aux monstres invisibles !");
            case BulletHell:
                return Lang.t._("TIREURS : essayez de ne pas prendre un tir dans la tête.");
            case SpikedMushrooms:
                return Lang.t._("EMPALEURS : gare aux champignons...");
            case SuperJumps:
                return Lang.t._("SAUTS : vous pouvez sauter plusieurs fois en l'air");
            case RandomEquipment:
                return Lang.t._("ADAPTATION : L'équipement est remplacé par un autre du même type et de la couleur majoritaire à chaque niveau de transition");
            default:
                return null;
        }
    }

    public static function getGroupName(group: Int, plural: Bool = false): String {
        if (plural) {
            switch (group) {
                case 0:
                    return Lang.t._("Pièges déployables");
                case 1:
                    return Lang.t._("Grenades");
                case 2:
                    return Lang.t._("Alliés");
                case 3:
                    return Lang.t._("Pouvoirs");
                case 4:
                    return Lang.t._("Armes de mêlée");
                case 5:
                    return Lang.t._("Armes à distance");
                case 6:
                    return Lang.t._("Boucliers");
                case 7:
                    return Lang.t._("Pendentifs");
                case 8:
                    return Lang.t._("Divers");
                case 9:
                    return Lang.t._("Améliorations générales");
                case 10:
                    return Lang.t._("Consommables");
                case 11:
                    return Lang.t._("Objets précieux");
                case 12:
                    return Lang.t._("Mutations");
                case 13:
                    return Lang.t._("Tenues");
                case 14:
                    return Lang.t._("Têtes");
                case 15:
                    return Lang.t._("Aspects");
                case 16:
                    return Lang.t._("U31_STATUE_UNLOCK_GROUP_NAME");
                default:
                    return null;
            }
        } else {
            switch (group) {
                case 0:
                    return Lang.t._("Piège déployable");
                case 1:
                    return Lang.t._("Grenade");
                case 2:
                    return Lang.t._("Allié");
                case 3:
                    return Lang.t._("Pouvoir");
                case 4:
                    return Lang.t._("Arme de mêlée");
                case 5:
                    return Lang.t._("Arme à distance");
                case 6:
                    return Lang.t._("Bouclier");
                case 7:
                    return Lang.t._("Pendentif");
                case 8:
                    return Lang.t._("Divers");
                case 9:
                    return Lang.t._("Amélioration générale");
                case 10:
                    return Lang.t._("Consommable");
                case 11:
                    return Lang.t._("Objet précieux");
                case 12:
                    return Lang.t._("Mutation");
                case 13:
                    return Lang.t._("Tenue");
                case 14:
                    return Lang.t._("Tête");
                case 15:
                    return Lang.t._("Aspect");
                case 16:
                    return Lang.t._("U31_STATUE_UNLOCK_GROUP_NAME");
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
                var str2: String = substr2 + "�";
                var substr3: String = str.substr(i + 2, null);
                str = str2 + substr3;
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
        var fonts: Array<h2d.Font> = [for (chars in Lang.CHARS) Assets.getFont(chars, "classic").font12.toFont()];
        var matchCounts: Array<Int> = [for (i in Lang.CHARS) 0];
        for (si in 0...str.length) {
            var c: Null<Int> = str.charCodeAt(si);
            for (i in 0...Lang.CHARS.length) {
                if (fonts[i].hasChar(cast(c, Int))) {
                    matchCounts[i]++;
                }
            }
        }
        var bestMatch: Int = 0;
        var bestMatchIndex: Int = 0;
        for (i in 0...Lang.CHARS.length) {
            if (matchCounts[i] == str.length) {
                return Lang.CHARS[i];
            }
            if (bestMatch < matchCounts[i]) {
                bestMatch = matchCounts[i];
                bestMatchIndex = i;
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
        var obj: Dynamic;
        if (legend) {
            obj = "-" + s;
        } else {
            obj = switch (up) {
                case 0, 1, 2: s;
                case 3: "-" + s;
                default: "-" + s;
            }
        }
        return Std.string(obj);
    }

    public static function getRawItemUpgradeSuffix(up: Int, legend: Bool): String {
        if (legend) {
            return "L";
        }
        var str: String = switch (up) {
            case 0: "";
            case 1: "+";
            case 2: "++";
            case 3: "S";
            default: "??";
        }
        return Std.string(str);
    }

    public static function roman(v: Int): String {
        var str: String = switch (v) {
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
        return Std.string(str);
    }

    public static function getTierName(k: String): String {
        if (k == null) {
            return "???";
        }
        switch (k) {
            case "Brutality":
                return Lang.t._("Brutalité");
            case "Survival":
                return Lang.t._("Survie");
            case "Tactic":
                return Lang.t._("Tactique");
            default:
                return null;
        }
    }

    public static function getTexts(lg: String): GetText {
        var t: GetText = new GetText();
        var __get: ((String) -> Void) = null;
        __get = (function(l: String): Void {
            var inf: { var chars: String; var codes: Array<String>; var id: String; var isMod: Bool; var mo: String; var name: String; var src: String; } = Lang.get(l);
            var data: haxe.io.Bytes;
            if (inf.mo == null) {
                data = hxd.Res.load("lang/main." + l + ".mo").entry.getBytes();
            } else {
                data = sys.io.File.getBytes(inf.mo);
            }
            if (inf != null && inf.src != null) {
                __get(inf.src);
                if (data != null) {
                    t.readNextMo(data);
                }
            } else {
                if (data != null) {
                    t.readMo(data);
                }
            }
        });
        try {
            __get(lg);
        } catch (var10:Dynamic) {
            if (t.texts == null) {
                t.emptyDictionary();
            }
            if (lg != null && lg != "_debug") {
                try {
                    tool.ErrorHandler.reportError('Failed to load lang "$lg": ${Std.string(var10)}', false);
                } catch (e2:Dynamic) {
                }
            }
        }
        if (lg.substr(0, 2) == "zh") {
            var k: { function hasNext(): Bool; function next(): String; } = t.texts.keys();
            while (k.hasNext()) {
                var k2: String;
                k2 = k.next();
                var str: String;
                str = t.texts.get(k2);
                var str2: String;
                str2 = (new EReg("(?:^|[^:\n]?)\\*(.+?[^:])\\*", "g")).map(str, (r) -> r.matched(1));
                t.texts.set(k2, str2);
            }
        }
        return t;
    }

    public static function set(l: String, forceReload: Bool = false): Void {
        var fontUsed: String = (Main.ME != null ? Main.ME.options.font : "classic");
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
                var n: Int;
                n = -1;
                var n2: Int;
                n2 = -1;
                for (font2 in compat.fonts) {
                    n2++;
                    if (font2 == font) {
                        n = n2;
                        break;
                    }
                }
                return n >= 0;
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

    public static function getId(l: String, level: Int = 0): String {
        for (lg in Lang.LANGS) {
            if (lg.id == l) {
                return lg.id;
            }
        }
        if (level >= 2) {
            return null;
        }
        for (lg in Lang.LANGS) {
            for (c in lg.codes) {
                if (c.toLowerCase() == l.toLowerCase()) {
                    return lg.id;
                }
            }
        }
        if (level >= 1) {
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
        for (l2 in defaults) {
            l = l2;
            id = Lang.getId(l, 0);
            if (id != null) {
                def = id;
            }
        }
        var l: String = null;
        for (l2 in defaults) {
            l = l2;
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
            var b: haxe.io.Bytes = sys.io.File.getBytes(path + "/settings.json");
            if (b.length > 3 && b.get(0) == 239 && b.get(1) == 187 && b.get(2) == 191) {
                b = b.sub(3, (b.length - 3));
            }
            var settings: { var lang: { var chars: String; var code: String; var src: String; }; var name: Dynamic; } = (@:privateAccess (@:privateAccess new haxe.format.JsonParser(b.toString())).doParse());
            var langId: String;
            if (id == "_debug") {
                langId = id;
            } else {
                langId = settings.lang.code + ":" + id;
            }
            var langName: String = Std.string(settings.name);
            if (langId == "_debug") {
                langName = langName + " (debug)";
            }
            for (lg in Lang.LANGS) {
                if (lg.id == langId) {
                    Lang.LANGS.remove(lg);
                    break;
                }
            }
            Lang.LANGS.push({ id: langId, name: langName, src: settings.lang.src, codes: [settings.lang.code], chars: settings.lang.chars, mo: path + "/main.mo", isMod: true });
            if (Lang.LANG == langId) {
                Lang.set(Lang.LANG, true);
            }
            return langId;
        } catch (e: Dynamic) {}
        return null;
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
        var defaults = Lang.listDefaults();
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
        for (i in 0...q2.resultsReturned) {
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
        Lang.sanitize();
        Lang.check();
        if (!Lang.initDone) {
            Lang.initDone = true;
            Item.init(Lang.onItemDownloaded, (it) -> Lang.onItemInstalled(it, 0));
        }
        var mods: Array<Item> = #if deadcells_no_mods null #else Item.listSubscribed() #end;
        if (mods != null) {
            for (mod in mods) {
                var inf: { var path: String; var size: Dynamic; var timestamp: Dynamic; } = mod.getInstallInfo();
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
            var arg: String = args.shift();
            if (arg == "--workshop-test" && args.length > 0 #if deadcells_no_mods && false #end) {
                tool.mod.ModManager.instance.deactivateAllMods(true);
                var p: String = args.shift();
                Sys.println("[Workshop] Try to load mod content at: " + p);
                try {
                    var dat: { var buildInfos: { var date: String; var id: String; }; var category: String; var lang: { var chars: String; var code: String; var src: String; }; var name: String; var previewImage: { var file: String; var sha1: String; var size: Int; }; var visibility: String; var warnings: Array<DynElem>; } = tool.WorkshopManager.Mod.parsePath(p);
                    if (dat != null && dat.warnings != null) {
                        var i: Int = 0;
                        var datWarnings: Array<String> = cast dat.warnings;
                        while (i < datWarnings.length) {
                            var w: String = datWarnings[i];
                            i++;
                            Sys.println("[Workshop] Warning: " + w);
                        }
                    }
                    if (dat.category == "language") {
                        Lang.readModPath(p, "_debug");
                    }
                } catch (e:Dynamic) {
                    Sys.println("[Workshop] Error: " + Std.string(e));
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
        var langs: Array<{ var chars: String; var codes: Array<String>; var id: String; var isMod: Bool; var mo: String; var name: String; var src: String; }> = cast Lang.LANGS;
        var fn: ((Dynamic, Dynamic) -> Int) = function(a: { var chars: String; var codes: Array<String>; var id: String; var isMod: Bool; var mo: String; var name: String; var src: String; }, b: { var chars: String; var codes: Array<String>; var id: String; var isMod: Bool; var mo: String; var name: String; var src: String; }): Int {
            var toLowerCase: String = a.id.toLowerCase();
            if (b.id.toLowerCase() < toLowerCase) {
                return 1;
            }
            return (a.id.toLowerCase() == b.id.toLowerCase() ? 0 : -1);
        };
        langs.sort(fn);
    }

    public static function getFontName(font: String): String {
        switch (font) {
            case "adys":
                return (Lang.t._("U29_FONT_ADYS") : LocaleString).add(" {adysLogo@img}");
            case "arial":
                return "Arial";
            case "classic":
                return Lang.t._("U29_FONT_CLASSIC");
            case "legacy":
                return Lang.t._("U29_FONT_LEGACY");
            default:
                tool.log.LogUtils.logError("Undefined font " + font, cast { fileName: "src/Lang.hx", lineNumber: 66, className: "Lang", methodName: "getFontName" });
                return "Undefined font";
        }
    }
}
