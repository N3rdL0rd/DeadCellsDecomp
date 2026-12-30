// This file has been completely decompiled.
package en.inter.npc;

import cine.MeetBlacksmith;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Room;
import ui.ForgeLegendary;
import ui.LightTip;
import libs.RandDeck;
import libs.data.GetText;
class Blacksmith extends en.inter.Npc {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.npc.Blacksmith);
    public static var __eclids: Array<Int> = [34862, 151, 47977, 38538];

    public var headFlip: Bool;

    public function new(lvl: pr.Level, r: Room) {
        this.headFlip = false;
        super(lvl, NpcId.Blacksmith);
        super.autoPlace(r, "blacksmith", -1);
        this.xr = 0.5;
        this.radius = 36.0;
        this.hei = this.radius * 3.5;
        super.set_targetable(false);
        super.disableAllPhysics();
    }

    public function openUI(): Void {
        var var4: User = (this._level == null ? null : this._level.game.user);
        var4.story.counters.set("sawForge", 1);
        super.closeAllSays();
        new ForgeLegendary();
    }

    public override function initSpeechDeck(): Void {
        this.speechSfxDeck = new RandDeck(null);
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_forge1.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_forge2.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_forge3.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_forge4.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_forge5.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_forge6.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_forge7.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_forge8.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.shuffle();
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        super.onActivate(by, lp);
        if (this.cd.fastCheck.exists(1019215872)) {
            this.openUI();
            return;
        }
        if (this.progress == 0) {
            var cd2: tool.Cooldown = this.cd;
            cd2._setF(1019215872, 99999.0 * this.cd.baseFps, false);
            new MeetBlacksmith(this);
        } else {
            this.openUI();
        }
    }

    public override function initGfx(): Void {
        super.initGfx();
        var isPurple: Bool = this._level.map.infos.dlc == "Purple";
        super.initSprite(Assets.lib.get("atlas/blacksmith.atlas"), (isPurple ? "npcBlacksmithIdlePurple" : "npcBlacksmithIdle"), null, null, null, null, null, null);
        this.spr.get_anim().registerStateAnim((isPurple ? "npcBlacksmithIdleFlipPurple" : "npcBlacksmithIdleFlip"), 1, 0.2, () -> this.headFlip);
        this.spr.get_anim().registerStateAnim((isPurple ? "npcBlacksmithIdlePurple" : "npcBlacksmithIdle"), 0, 0.2, null);
    }

    public override function onFocus(): Void {
        super.onFocus();
        var e: LightTip = super.createLightTip(null);
        e.addActivate(GetText.inlineL113(Lang.t, "Parler", null), null, null);
    }

    public function headLookAt(e: Entity, opposite: Null<Bool> = false): Void {
        var var10: Bool;
        if (this.dir == 1) {
            var gameHero: en.Hero = this._level.game.hero;
            var10 = (gameHero.cx + gameHero.xr) * 24.0 < (this.cx + this.xr) * 24.0;
        } else {
            var gameHero2: en.Hero = this._level.game.hero;
            var10 = (gameHero2.cx + gameHero2.xr) * 24.0 > (this.cx + this.xr) * 24.0;
        }
        this.headFlip = var10;
        if (cast(opposite, Bool)) {
            var headFlip2: Bool = this.headFlip;
            this.headFlip = !headFlip2;
        }
    }

    public override function fixedUpdate(): Void {
        var var16: Bool;
        var var15: LevelMap;
        var cx2: Int;
        var cy2: Int;
        var var105: Bool;
        var var110: Int;
        var var116: Int;
        var var125: Int;
        var var136: Int;
        var var137: Int;
        var var32: Int;
        var var33: Int;
        var var34: Int;
        var var139: LevelMap;
        var var19: LevelMap;
        var var40: Bool;
        var var225: LevelMap;
        var var227: Int;
        var var230: Int;
        var var43: Bool;
        var var44: SpotFlags;
        var var235: Int;
        var var241: LevelMap;
        var var38: LevelMap;
        var var47: Bool;
        var var332: LevelMap;
        var var334: Int;
        var var337: Int;
        var var48: Bool;
        var var342: SpotFlags;
        var var346: Int;
        var var351: Bool;
        var var354: Int;
        var var355: Int;
        var var357: Int;
        var var359: Int;
        var var360: Bool;
        var var361: Int;
        var var362: Int;
        var var363: Int;
        var var364: Int;
        var var366: Int;
        var var370: Int;
        var var52: Int;
        var var53: Int;
        var var371: Bool;
        var var55: Int;
        var var374: LevelMap;
        var wid2: Int;
        var var393: Bool;
        var wid3: Int;
        var var407: LevelMap;
        var var413: Array<Int>;
        var var414: Int;
        var var416: Int;
        var var418: Int;
        var var61: Bool;
        var var461: LevelMap;
        var var463: Int;
        var wid4: Int;
        var var466: Int;
        var var63: Bool;
        var fastSpots2: Array<SpotFlags>;
        var var471: SpotFlags;
        var var475: Int;
        var var481: Int;
        var var487: Int;
        var var490: LevelMap;
        var wid5: Int;
        var var512: Bool;
        var wid6: Int;
        var var526: LevelMap;
        var var532: Array<Int>;
        var var533: Int;
        var var535: Int;
        var var537: Int;
        var var581: Bool;
        var var583: LevelMap;
        var var585: Int;
        var wid7: Int;
        var var588: Int;
        var var591: Bool;
        var fastSpots3: Array<SpotFlags>;
        var var594: SpotFlags;
        var var598: Int;
        var var604: Int;
        var var608: Int;
        var var609: Int;
        var var610: Int;
        var var611: Int;
        var var64: ((Int, Int) -> Bool);
        var var615: Int;
        var var616: Int;
        var var618: Int;
        var var620: Int;
        var var621: Bool;
        var var622: Int;
        var var623: Int;
        var var624: Int;
        var var625: Int;
        var var629: Int;
        var var633: Int;
        var var634: Int;
        var var635: Int;
        var var636: Bool;
        var var639: Int;
        var var641: Bool;
        var var643: Int;
        var var649: Int;
        var var651: Bool;
        var var653: Int;
        var var697: LevelMap;
        var var700: LevelMap;
        var cx3: Int;
        var var705: Int;
        var yr2: Float;
        var var725: LevelMap;
        var var737: LevelMap;
        var var739: Int;
        var var740: Int;
        var var835: Bool;
        var var815: LevelMap;
        var cx4: Int;
        var cy3: Int;
        var var851: Bool;
        var var860: Int;
        var var873: Int;
        var var882: Int;
        var var895: Int;
        var var896: Int;
        var var897: Int;
        var var898: Int;
        var var899: Int;
        var var901: LevelMap;
        var var937: LevelMap;
        var var992: Bool;
        var var994: LevelMap;
        var var996: Int;
        var var999: Int;
        var var1002: Bool;
        var var1005: SpotFlags;
        var var1009: Int;
        var var1015: LevelMap;
        var var1051: LevelMap;
        var var1106: Bool;
        var var1108: LevelMap;
        var var1110: Int;
        var var1113: Int;
        var var70: Bool;
        var var1118: SpotFlags;
        var var1122: Int;
        var var1127: Bool;
        var var1130: Int;
        var var1131: Int;
        var var1133: Int;
        var var1135: Int;
        var var1136: Bool;
        var var1137: Int;
        var var1138: Int;
        var var1139: Int;
        var var1140: Int;
        var var1144: Int;
        var var1148: Int;
        var var1149: Int;
        var var1150: Int;
        var var1151: Bool;
        var var1154: Int;
        var var1157: LevelMap;
        var wid8: Int;
        var var1179: Bool;
        var wid9: Int;
        var var1193: LevelMap;
        var var1199: Array<Int>;
        var var1200: Int;
        var var1202: Int;
        var var1204: Int;
        var var72: Bool;
        var var1249: LevelMap;
        var var1251: Int;
        var wid10: Int;
        var var1254: Int;
        var var73: Bool;
        var fastSpots4: Array<SpotFlags>;
        var var1259: SpotFlags;
        var var1263: Int;
        var var1269: Int;
        var var1275: Int;
        var var1278: LevelMap;
        var wid11: Int;
        var var1300: Bool;
        var wid12: Int;
        var var1314: LevelMap;
        var var1320: Array<Int>;
        var var1321: Int;
        var var1323: Int;
        var var1325: Int;
        var var1369: Bool;
        var var1371: LevelMap;
        var var1373: Int;
        var wid13: Int;
        var var1376: Int;
        var var1379: Bool;
        var fastSpots5: Array<SpotFlags>;
        var var1382: SpotFlags;
        var var1386: Int;
        var var1392: Int;
        var var1396: Int;
        var var1397: Int;
        var var1398: Int;
        var var1399: Int;
        var var1400: ((Int, Int) -> Bool);
        var var1404: Int;
        var var1405: Int;
        var var1407: Int;
        var var1409: Int;
        var var1410: Bool;
        var var1411: Int;
        var var1412: Int;
        var var1413: Int;
        var var1414: Int;
        var var1418: Int;
        var var1422: Int;
        var var1423: Int;
        var var1424: Int;
        var var1425: Bool;
        var var1428: Int;
        var var1430: Bool;
        var var1432: Int;
        var var1438: Int;
        var var1440: Bool;
        var var1442: Int;
        super.fixedUpdate();
        if (!this.cd.fastCheck.exists(1019215872) && this.progress == 0) {
            var gameHero: en.Hero = this._level.game.hero;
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
            var tr0_rtOwner0:Entity = this;
            var tr0_var13: Bool;
            if (Std.is(gameHero, en.inter.Door) || Std.is(gameHero, en.active.EtheralDoorSocle)) {
                if (this._level == null) {
                    tr0_var9 = null;
                } else {
                    tr0_var9 = this._level.map;
                }
                var tr0_eCx: Int = gameHero.cx;
                var tr0_eCy: Int = gameHero.cy;
                tr0_var13 = tr0_var9.hasColl(tr0_eCx, tr0_eCy);
            } else {
                tr0_var13 = false;
            }
            if (tr0_var13) {
                var105 = super.sightCheckCase(gameHero.cx - 1, gameHero.cy, (null : Null<Int>)) || super.sightCheckCase(gameHero.cx + 1, gameHero.cy, (null : Null<Int>));
            } else {
                var tr0_var95: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                var tr0_var106: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                var tr0_var115: Int = Std.int((gameHero.cx + gameHero.xr) * 24.0 / 24.0);
                var tr0_var126: Int = Std.int(((gameHero.cy + gameHero.yr) * 24.0 - gameHero.hei * 0.5) / 24.0);
                if (tr0_rtLimit0 != null) {
                    var tr0_var127: Int = tr0_var95;
                    var tr0_var29: Int = tr0_var106;
                    var tr0_var30: Int = tr0_var115;
                    var tr0_var31: Int = tr0_var126;
                    if ((this : Entity)._level == null) {
                        tr0_var129 = null;
                    } else {
                        tr0_var129 = (this : Entity)._level.map;
                    }
                    var tr0_var37: Bool;
                    if (!(tr0_var95 >= 0 && tr0_var95 < tr0_var129.wid && tr0_var106 >= 0 && tr0_var106 < tr0_var129.hei) || tr0_var129.hasColl(tr0_var95, tr0_var106) && tr0_var129.collisions[tr0_var95 + tr0_var106 * tr0_var129.wid] & 4 == 0) {
                        if (tr0_rtFlag0) {
                            if ((this : Entity)._level == null) {
                                tr0_var16 = null;
                            } else {
                                tr0_var16 = (this : Entity)._level.map;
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
                        if ((this : Entity)._level == null) {
                            tr0_var215 = null;
                        } else {
                            tr0_var215 = (this : Entity)._level.map;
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
                        if ((this : Entity)._level == null) {
                            tr0_var231 = null;
                        } else {
                            tr0_var231 = (this : Entity)._level.map;
                        }
                        var tr0_var44: Bool;
                        if (!(tr0_var115 >= 0 && tr0_var115 < tr0_var231.wid && tr0_var126 >= 0 && tr0_var126 < tr0_var231.hei) || tr0_var231.hasColl(tr0_var115, tr0_var126) && tr0_var231.collisions[tr0_var115 + tr0_var126 * tr0_var231.wid] & 4 == 0) {
                            if (tr0_rtFlag0) {
                                if ((this : Entity)._level == null) {
                                    tr0_var35 = null;
                                } else {
                                    tr0_var35 = (this : Entity)._level.map;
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
                            if ((this : Entity)._level == null) {
                                tr0_var322 = null;
                            } else {
                                tr0_var322 = (this : Entity)._level.map;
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
                        var105 = false;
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
                        var105 = tr0_var361;
                    }
                } else {
                    var tr0_var598: Int = tr0_var95;
                    var tr0_var599: Int = tr0_var106;
                    var tr0_var600: Int = tr0_var115;
                    var tr0_var601: Int = tr0_var126;
                    var tr0_var61: ((Int, Int) -> Bool) = (tr0_rtFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                    if (!(tr0_var61(tr0_var95, tr0_var106) && tr0_var61(tr0_var115, tr0_var126))) {
                        var105 = false;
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
                        var105 = tr0_var626;
                    }
                }
            }
        } else {
            var105 = false;
        }
        var var691: Bool;
        if (var105) {
            var gameHero2: en.Hero = this._level.game.hero;
            var var661: Float;
            if (gameHero2 == null) {
                var661 = 99999.0;
            } else {
                var var27: Float;
                if (gameHero2 == null) {
                    var27 = 99999.0;
                } else {
                    var var672: Float = this.cx + this.xr - (gameHero2.cx + gameHero2.xr);
                    var var685: Float = this.cy + this.yr - 0.020833333333333332 * this.hei - (gameHero2.cy + gameHero2.yr - 0.020833333333333332 * gameHero2.hei);
                    var27 = var672 * var672 + var685 * var685;
                }
                var661 = Math.sqrt(var27);
            }
            var691 = var661 <= 8.0;
        } else {
            var691 = false;
        }
        var var757: Bool;
        if (var691) {
            var gameHero3: en.Hero = this._level.game.hero;
            var757 = gameHero3._level != null && (gameHero3._level == null ? null : gameHero3._level.map) != null && ((gameHero3._level == null ? null : gameHero3._level.map).hasColl(gameHero3.cx, gameHero3.cy + 1) && gameHero3.yr >= (gameHero3._level == null ? null : gameHero3._level.map).getGroundYr(gameHero3.cx, gameHero3.cy, gameHero3.xr, gameHero3.yr) && gameHero3.dy == 0.0 || !gameHero3.ignoreSlopes && Math.abs(gameHero3.dy) < 0.1 && ({ var slopeMap: LevelMap = (gameHero3._level == null ? null : gameHero3._level.map); var slopeX: Int = gameHero3.cx; var slopeY: Int = gameHero3.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
        } else {
            var757 = false;
        }
        if (var757 && this.cy == this._level.game.hero.cy) {
            this.onActivate(this._level.game.hero, false);
        }
        var var803: Bool;
        if (!this._level.game.hasCinematic()) {
            var gameHero4: en.Hero = this._level.game.hero;
            var var774: Float;
            if (gameHero4 == null) {
                var774 = 99999.0;
            } else {
                var var784: Float = this.cx + this.xr - (gameHero4.cx + gameHero4.xr);
                var var798: Float = this.cy + this.yr - 0.020833333333333332 * this.hei - (gameHero4.cy + gameHero4.yr - 0.020833333333333332 * gameHero4.hei);
                var774 = var784 * var784 + var798 * var798;
            }
            var803 = var774 <= 169.0;
        } else {
            var803 = false;
        }
        if (var803) {
            var gameHero5: en.Hero = this._level.game.hero;
            var tr1_var9: level.LevelMap;
            var tr1_var129: level.LevelMap;
            var tr1_var16: level.LevelMap;
            var tr1_var215: level.LevelMap;
            var tr1_var41: level.LevelTypes.SpotFlags;
            var tr1_var231: level.LevelMap;
            var tr1_var35: level.LevelMap;
            var tr1_var322: level.LevelMap;
            var tr1_var332: level.LevelTypes.SpotFlags;
            var tr1_var354: Int;
            var tr1_var364: level.LevelMap;
            var tr1_var397: level.LevelMap;
            var tr1_var451: level.LevelMap;
            var tr1_var461: level.LevelTypes.SpotFlags;
            var tr1_var480: level.LevelMap;
            var tr1_var516: level.LevelMap;
            var tr1_var573: level.LevelMap;
            var tr1_var584: level.LevelTypes.SpotFlags;
            var tr1_var615: Int;
            var tr1_rtFlag0:Bool = false;
            var tr1_rtLimit0:Null<Int> = null;
            var tr1_rtOwner0:Entity = this;
            var tr1_var13: Bool;
            if (Std.is(gameHero5, en.inter.Door) || Std.is(gameHero5, en.active.EtheralDoorSocle)) {
                if (this._level == null) {
                    tr1_var9 = null;
                } else {
                    tr1_var9 = this._level.map;
                }
                var tr1_eCx: Int = gameHero5.cx;
                var tr1_eCy: Int = gameHero5.cy;
                tr1_var13 = tr1_var9.hasColl(tr1_eCx, tr1_eCy);
            } else {
                tr1_var13 = false;
            }
            if (tr1_var13) {
                var851 = super.sightCheckCase(gameHero5.cx - 1, gameHero5.cy, (null : Null<Int>)) || super.sightCheckCase(gameHero5.cx + 1, gameHero5.cy, (null : Null<Int>));
            } else {
                var tr1_var95: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                var tr1_var106: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                var tr1_var115: Int = Std.int((gameHero5.cx + gameHero5.xr) * 24.0 / 24.0);
                var tr1_var126: Int = Std.int(((gameHero5.cy + gameHero5.yr) * 24.0 - gameHero5.hei * 0.5) / 24.0);
                if (tr1_rtLimit0 != null) {
                    var tr1_var127: Int = tr1_var95;
                    var tr1_var29: Int = tr1_var106;
                    var tr1_var30: Int = tr1_var115;
                    var tr1_var31: Int = tr1_var126;
                    if ((this : Entity)._level == null) {
                        tr1_var129 = null;
                    } else {
                        tr1_var129 = (this : Entity)._level.map;
                    }
                    var tr1_var37: Bool;
                    if (!(tr1_var95 >= 0 && tr1_var95 < tr1_var129.wid && tr1_var106 >= 0 && tr1_var106 < tr1_var129.hei) || tr1_var129.hasColl(tr1_var95, tr1_var106) && tr1_var129.collisions[tr1_var95 + tr1_var106 * tr1_var129.wid] & 4 == 0) {
                        if (tr1_rtFlag0) {
                            if ((this : Entity)._level == null) {
                                tr1_var16 = null;
                            } else {
                                tr1_var16 = (this : Entity)._level.map;
                            }
                            if (tr1_var95 >= 0 && tr1_var95 < tr1_var16.wid && tr1_var106 >= 0 && tr1_var106 < tr1_var16.hei) {
                                if (tr1_var16.collisions[tr1_var95 + tr1_var106 * tr1_var16.wid] & 8 != 0) {
                                    if (tr1_var16.hasColl(tr1_var95, tr1_var106 + 1)) {
                                        var tr1_rtIndex = tr1_var106 - 1;
                                        tr1_var37 = tr1_var95 >= 0 && tr1_var95 < tr1_var16.wid && tr1_rtIndex >= 0 && tr1_rtIndex < tr1_var16.hei && tr1_var16.collisions[tr1_var95 + (tr1_rtIndex) * tr1_var16.wid] & 512 != 0;
                                    } else {
                                        tr1_var37 = true;
                                    }
                                } else {
                                    tr1_var37 = false;
                                }
                            } else {
                                tr1_var37 = false;
                            }
                        } else {
                            tr1_var37 = false;
                        }
                    } else {
                        tr1_var37 = true;
                    }
                    var tr1_var40: Bool;
                    if (!tr1_var37) {
                        if ((this : Entity)._level == null) {
                            tr1_var215 = null;
                        } else {
                            tr1_var215 = (this : Entity)._level.map;
                        }
                        var tr1_var217: Int = cast(tr1_rtLimit0, Int);
                        var tr1_var220: Int = tr1_var95 + tr1_var106 * tr1_var215.wid;
                        if (tr1_var220 >= tr1_var215.fastSpots.length) {
                            tr1_var40 = false;
                        } else {
                            tr1_var41 = tr1_var215.fastSpots[tr1_var220];
                            if (tr1_var41 != null && (tr1_var217 > 31 ? tr1_var41.high : tr1_var41.low) & 1 << tr1_var217 != 0) { tr1_var40 = true; } else { tr1_var40 = false; }
                        }
                    } else {
                        tr1_var40 = true;
                    }
                    var tr1_var341: Bool;
                    if (tr1_var40) {
                        if ((this : Entity)._level == null) {
                            tr1_var231 = null;
                        } else {
                            tr1_var231 = (this : Entity)._level.map;
                        }
                        var tr1_var44: Bool;
                        if (!(tr1_var115 >= 0 && tr1_var115 < tr1_var231.wid && tr1_var126 >= 0 && tr1_var126 < tr1_var231.hei) || tr1_var231.hasColl(tr1_var115, tr1_var126) && tr1_var231.collisions[tr1_var115 + tr1_var126 * tr1_var231.wid] & 4 == 0) {
                            if (tr1_rtFlag0) {
                                if ((this : Entity)._level == null) {
                                    tr1_var35 = null;
                                } else {
                                    tr1_var35 = (this : Entity)._level.map;
                                }
                                if (tr1_var115 >= 0 && tr1_var115 < tr1_var35.wid && tr1_var126 >= 0 && tr1_var126 < tr1_var35.hei) {
                                    if (tr1_var35.collisions[tr1_var115 + tr1_var126 * tr1_var35.wid] & 8 != 0) {
                                        if (tr1_var35.hasColl(tr1_var115, tr1_var126 + 1)) {
                                            var tr1_rtIndex = tr1_var126 - 1;
                                            tr1_var44 = tr1_var115 >= 0 && tr1_var115 < tr1_var35.wid && tr1_rtIndex >= 0 && tr1_rtIndex < tr1_var35.hei && tr1_var35.collisions[tr1_var115 + (tr1_rtIndex) * tr1_var35.wid] & 512 != 0;
                                        } else {
                                            tr1_var44 = true;
                                        }
                                    } else {
                                        tr1_var44 = false;
                                    }
                                } else {
                                    tr1_var44 = false;
                                }
                            } else {
                                tr1_var44 = false;
                            }
                        } else {
                            tr1_var44 = true;
                        }
                        var tr1_var45: Bool;
                        if (!tr1_var44) {
                            if ((this : Entity)._level == null) {
                                tr1_var322 = null;
                            } else {
                                tr1_var322 = (this : Entity)._level.map;
                            }
                            var tr1_var324: Int = cast(tr1_rtLimit0, Int);
                            var tr1_var327: Int = tr1_var115 + tr1_var126 * tr1_var322.wid;
                            if (tr1_var327 >= tr1_var322.fastSpots.length) {
                                tr1_var45 = false;
                            } else {
                                tr1_var332 = tr1_var322.fastSpots[tr1_var327];
                                if (tr1_var332 != null && (tr1_var324 > 31 ? tr1_var332.high : tr1_var332.low) & 1 << tr1_var324 != 0) { tr1_var45 = true; } else { tr1_var45 = false; }
                            }
                        } else {
                            tr1_var45 = true;
                        }
                        tr1_var341 = !tr1_var45;
                    } else {
                        tr1_var341 = true;
                    }
                    if (tr1_var341) {
                        var851 = false;
                    } else {
                        var tr1_var344: Int = tr1_var126 - tr1_var106;
                        var tr1_var345: Int = tr1_var115 - tr1_var95;
                        var tr1_var347: Int = (tr1_var344 < 0 ? -tr1_var344 : tr1_var344);
                        var tr1_var349: Int = (tr1_var345 < 0 ? -tr1_var345 : tr1_var345);
                        var tr1_var350: Bool = tr1_var347 > tr1_var349;
                        if (tr1_var350) {
                            tr1_var127 = tr1_var106;
                            tr1_var29 = tr1_var95;
                            tr1_var30 = tr1_var126;
                            tr1_var31 = tr1_var115;
                        }
                        if (tr1_var30 < tr1_var127) {
                            var tr1_var351: Int = tr1_var127;
                            tr1_var127 = tr1_var30;
                            tr1_var30 = tr1_var351;
                            var tr1_var352: Int = tr1_var29;
                            tr1_var29 = tr1_var31;
                            tr1_var31 = tr1_var352;
                        }
                        var tr1_var353: Int = tr1_var30 - tr1_var127;
                        var tr1_var354: Int = tr1_var31 - tr1_var29;
                        var tr1_var356T: Int = (tr1_var354 < 0 ? -tr1_var354 : tr1_var354);
                        var tr1_var356: Int = Math.floor(tr1_var356T);
                        var tr1_var360: Int = Math.floor(tr1_var353 / 2.0);
                        var tr1_var49: Int = tr1_var29;
                        var tr1_var50: Int = (tr1_var29 < tr1_var31 ? 1 : -1);
                        var tr1_var361: Bool = true;
                        if (tr1_var350) {
                            for (tr1_var362 in tr1_var127...(tr1_var30 + 1)) {
                                if (tr1_rtOwner0._level == null) {
                                    tr1_var364 = null;
                                } else {
                                    tr1_var364 = tr1_rtOwner0._level.map;
                                }
                                var tr1_var58: Bool;
                                if (!(tr1_var49 >= 0 && tr1_var49 < tr1_var364.wid && tr1_var362 >= 0 && tr1_var362 < tr1_var364.hei) || (tr1_var49 >= 0 && tr1_var49 < tr1_var364.wid && tr1_var362 >= 0 && tr1_var362 < tr1_var364.hei ? tr1_var364.collisions[tr1_var49 + tr1_var362 * tr1_var364.wid] & 1 != 0 : true) && tr1_var364.collisions[tr1_var49 + tr1_var362 * tr1_var364.wid] & 4 == 0) {
                                    if (tr1_rtFlag0) {
                                        if (tr1_rtOwner0._level == null) {
                                            tr1_var397 = null;
                                        } else {
                                            tr1_var397 = tr1_rtOwner0._level.map;
                                        }
                                        if (tr1_var49 >= 0 && tr1_var49 < tr1_var397.wid && tr1_var362 >= 0 && tr1_var362 < tr1_var397.hei) {
                                            if (tr1_var397.collisions[tr1_var49 + tr1_var362 * tr1_var397.wid] & 8 != 0) {
                                                if (tr1_var397.hasColl(tr1_var49, tr1_var362 + 1)) {
                                                    var tr1_rtIndex = tr1_var362 - 1;
                                                    tr1_var58 = tr1_var49 >= 0 && tr1_var49 < tr1_var397.wid && tr1_rtIndex >= 0 && tr1_rtIndex < tr1_var397.hei && tr1_var397.collisions[tr1_var49 + (tr1_rtIndex) * tr1_var397.wid] & 512 != 0;
                                                } else {
                                                    tr1_var58 = true;
                                                }
                                            } else {
                                                tr1_var58 = false;
                                            }
                                        } else {
                                            tr1_var58 = false;
                                        }
                                    } else {
                                        tr1_var58 = false;
                                    }
                                } else {
                                    tr1_var58 = true;
                                }
                                var tr1_var60: Bool;
                                if (!tr1_var58) {
                                    if (tr1_rtOwner0._level == null) {
                                        tr1_var451 = null;
                                    } else {
                                        tr1_var451 = tr1_rtOwner0._level.map;
                                    }
                                    var tr1_var453: Int = cast(tr1_rtLimit0, Int);
                                    var tr1_var456: Int = tr1_var49 + tr1_var362 * tr1_var451.wid;
                                    if (tr1_var456 >= tr1_var451.fastSpots.length) {
                                        tr1_var60 = false;
                                    } else {
                                        tr1_var461 = tr1_var451.fastSpots[tr1_var456];
                                        if (tr1_var461 != null && (tr1_var453 > 31 ? tr1_var461.high : tr1_var461.low) & 1 << tr1_var453 != 0) { tr1_var60 = true; } else { tr1_var60 = false; }
                                    }
                                } else {
                                    tr1_var60 = true;
                                }
                                if (!tr1_var60) {
                                    tr1_var361 = false;
                                    break;
                                }
                                var tr1_var471: Int = tr1_var360 - tr1_var356;
                                tr1_var360 = tr1_var471;
                                if (tr1_var471 < 0) {
                                    tr1_var49 += tr1_var50;
                                    tr1_var360 += tr1_var353;
                                }
                            }
                        } else {
                            for (tr1_var478 in tr1_var127...(tr1_var30 + 1)) {
                                if (tr1_rtOwner0._level == null) {
                                    tr1_var480 = null;
                                } else {
                                    tr1_var480 = tr1_rtOwner0._level.map;
                                }
                                var tr1_var571: Bool;
                                if (!(tr1_var478 >= 0 && tr1_var478 < tr1_var480.wid && tr1_var49 >= 0 && tr1_var49 < tr1_var480.hei) || (tr1_var478 >= 0 && tr1_var478 < tr1_var480.wid && tr1_var49 >= 0 && tr1_var49 < tr1_var480.hei ? tr1_var480.collisions[tr1_var478 + tr1_var49 * tr1_var480.wid] & 1 != 0 : true) && tr1_var480.collisions[tr1_var478 + tr1_var49 * tr1_var480.wid] & 4 == 0) {
                                    if (tr1_rtFlag0) {
                                        if (tr1_rtOwner0._level == null) {
                                            tr1_var516 = null;
                                        } else {
                                            tr1_var516 = tr1_rtOwner0._level.map;
                                        }
                                        if (tr1_var478 >= 0 && tr1_var478 < tr1_var516.wid && tr1_var49 >= 0 && tr1_var49 < tr1_var516.hei) {
                                            if (tr1_var516.collisions[tr1_var478 + tr1_var49 * tr1_var516.wid] & 8 != 0) {
                                                if (tr1_var516.hasColl(tr1_var478, tr1_var49 + 1)) {
                                                    var tr1_rtIndex = tr1_var49 - 1;
                                                    tr1_var571 = tr1_var478 >= 0 && tr1_var478 < tr1_var516.wid && tr1_rtIndex >= 0 && tr1_rtIndex < tr1_var516.hei && tr1_var516.collisions[tr1_var478 + (tr1_rtIndex) * tr1_var516.wid] & 512 != 0;
                                                } else {
                                                    tr1_var571 = true;
                                                }
                                            } else {
                                                tr1_var571 = false;
                                            }
                                        } else {
                                            tr1_var571 = false;
                                        }
                                    } else {
                                        tr1_var571 = false;
                                    }
                                } else {
                                    tr1_var571 = true;
                                }
                                var tr1_var581: Bool;
                                if (!tr1_var571) {
                                    if (tr1_rtOwner0._level == null) {
                                        tr1_var573 = null;
                                    } else {
                                        tr1_var573 = tr1_rtOwner0._level.map;
                                    }
                                    var tr1_var575: Int = cast(tr1_rtLimit0, Int);
                                    var tr1_var578: Int = tr1_var478 + tr1_var49 * tr1_var573.wid;
                                    if (tr1_var578 >= tr1_var573.fastSpots.length) {
                                        tr1_var581 = false;
                                    } else {
                                        tr1_var584 = tr1_var573.fastSpots[tr1_var578];
                                        if (tr1_var584 != null && (tr1_var575 > 31 ? tr1_var584.high : tr1_var584.low) & 1 << tr1_var575 != 0) { tr1_var581 = true; } else { tr1_var581 = false; }
                                    }
                                } else {
                                    tr1_var581 = true;
                                }
                                if (!tr1_var581) {
                                    tr1_var361 = false;
                                    break;
                                }
                                var tr1_var594: Int = tr1_var360 - tr1_var356;
                                tr1_var360 = tr1_var594;
                                if (tr1_var594 < 0) {
                                    tr1_var49 += tr1_var50;
                                    tr1_var360 += tr1_var353;
                                }
                            }
                        }
                        var851 = tr1_var361;
                    }
                } else {
                    var tr1_var598: Int = tr1_var95;
                    var tr1_var599: Int = tr1_var106;
                    var tr1_var600: Int = tr1_var115;
                    var tr1_var601: Int = tr1_var126;
                    var tr1_var61: ((Int, Int) -> Bool) = (tr1_rtFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                    if (!(tr1_var61(tr1_var95, tr1_var106) && tr1_var61(tr1_var115, tr1_var126))) {
                        var851 = false;
                    } else {
                        var tr1_var605: Int = tr1_var126 - tr1_var106;
                        var tr1_var606: Int = tr1_var115 - tr1_var95;
                        var tr1_var608: Int = (tr1_var605 < 0 ? -tr1_var605 : tr1_var605);
                        var tr1_var610: Int = (tr1_var606 < 0 ? -tr1_var606 : tr1_var606);
                        var tr1_var611: Bool = tr1_var608 > tr1_var610;
                        if (tr1_var611) {
                            tr1_var598 = tr1_var106;
                            tr1_var599 = tr1_var95;
                            tr1_var600 = tr1_var126;
                            tr1_var601 = tr1_var115;
                        }
                        if (tr1_var600 < tr1_var598) {
                            var tr1_var612: Int = tr1_var598;
                            tr1_var598 = tr1_var600;
                            tr1_var600 = tr1_var612;
                            var tr1_var613: Int = tr1_var599;
                            tr1_var599 = tr1_var601;
                            tr1_var601 = tr1_var613;
                        }
                        var tr1_var614: Int = tr1_var600 - tr1_var598;
                        var tr1_var615: Int = tr1_var601 - tr1_var599;
                        var tr1_var619T: Int = (tr1_var615 < 0 ? -tr1_var615 : tr1_var615);
                        var tr1_var619: Int = Math.floor(tr1_var619T);
                        var tr1_var623: Int = Math.floor(tr1_var614 / 2.0);
                        var tr1_var624: Int = tr1_var599;
                        var tr1_var625: Int = (tr1_var599 < tr1_var601 ? 1 : -1);
                        var tr1_var626: Bool = true;
                        if (tr1_var611) {
                            for (tr1_var630 in tr1_var598...(tr1_var600 + 1)) {
                                if (!tr1_var61(tr1_var624, tr1_var630)) {
                                    tr1_var626 = false;
                                    break;
                                }
                                var tr1_var633: Int = tr1_var623 - tr1_var619;
                                tr1_var623 = tr1_var633;
                                if (tr1_var633 < 0) {
                                    tr1_var624 += tr1_var625;
                                    tr1_var623 += tr1_var614;
                                }
                            }
                        } else {
                            for (tr1_var640 in tr1_var598...(tr1_var600 + 1)) {
                                if (!tr1_var61(tr1_var640, tr1_var624)) {
                                    tr1_var626 = false;
                                    break;
                                }
                                var tr1_var643: Int = tr1_var623 - tr1_var619;
                                tr1_var623 = tr1_var643;
                                if (tr1_var643 < 0) {
                                    tr1_var624 += tr1_var625;
                                    tr1_var623 += tr1_var614;
                                }
                            }
                        }
                        var851 = tr1_var626;
                    }
                }
            }
        } else {
            var851 = false;
        }
        if (var851) {
            this.headLookAt(this._level.game.hero, null);
        }
    }

    public override function getCLID(): Int {
        return en.inter.npc.Blacksmith.__clid;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.headFlip = false;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.npc.Blacksmith.__eclids;
    }
}
