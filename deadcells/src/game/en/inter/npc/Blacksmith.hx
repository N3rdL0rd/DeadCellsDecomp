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
        var var4: User;
        if (this._level == null) {
            var4 = null;
        } else {
            var4 = this._level.game.user;
        }
        var4.story.counters.set("sawForge", 1);
        super.closeAllSays();
        new ForgeLegendary();
    }

    public override function initSpeechDeck(): Void {
        this.speechSfxDeck = new RandDeck(null);
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_forge1.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_forge2.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_forge3.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_forge4.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_forge5.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_forge6.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_forge7.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_forge8.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.shuffle();
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        var cdInst: tool.Cooldown.CdInst;
        super.onActivate(by, lp);
        if (this.cd.fastCheck.exists(1019215872)) {
            this.openUI();
            return;
        }
        if (this.progress == 0) {
            var cd2: tool.Cooldown = this.cd;
            var var24: Float = Math.ffloor(99999.0 * this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1019215872);
            if (get2 == null || var24 >= get2.frames || !false) {
                if (var24 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var24;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(1019215872, var24);
                        cd2.fastCheck.set(1019215872, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            new MeetBlacksmith(this);
        } else {
            this.openUI();
        }
    }

    public override function initGfx(): Void {
        super.initGfx();
        var isPurple: Bool = this._level.map.infos.dlc == "Purple";
        super.initSprite(Assets.lib.get("atlas/blacksmith.atlas"), (isPurple ? "npcBlacksmithIdlePurple" : "npcBlacksmithIdle"), null, null, null, null, null, null);
        this.spr.get_anim().registerStateAnim((isPurple ? "npcBlacksmithIdleFlipPurple" : "npcBlacksmithIdleFlip"), 1, 0.2, () -> this.headFlip, true, null);
        this.spr.get_anim().registerStateAnim((isPurple ? "npcBlacksmithIdlePurple" : "npcBlacksmithIdle"), 0, 0.2, null, true, null);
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
        var var27: Float;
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
        var var661: Float;
        var var672: Float;
        var var685: Float;
        var var691: Bool;
        var var697: LevelMap;
        var var700: LevelMap;
        var cx3: Int;
        var var705: Int;
        var yr2: Float;
        var var725: LevelMap;
        var var757: Bool;
        var var737: LevelMap;
        var var739: Int;
        var var740: Int;
        var var774: Float;
        var var784: Float;
        var var798: Float;
        var var803: Bool;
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
            if (!Std.is(gameHero, en.inter.Door) && !Std.is(gameHero, en.active.EtheralDoorSocle)) {
                var16 = false;
            } else {
                if (this._level == null) {
                    var15 = null;
                } else {
                    var15 = this._level.map;
                }
                cx2 = gameHero.cx;
                cy2 = gameHero.cy;
                var16 = cx2 < 0 || cx2 >= var15.wid || cy2 < 0 || cy2 >= var15.hei || var15.collisions[cx2 + cy2 * var15.wid] & 1 != 0;
            }
            if (var16) {
                var105 = super.sightCheckCase(gameHero.cx - 1, gameHero.cy, false, null) || super.sightCheckCase(gameHero.cx + 1, gameHero.cy, false, null);
            } else {
                var110 = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                var27 = ((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0;
                var116 = Std.int(var27);
                var125 = Std.int((gameHero.cx + gameHero.xr) * 24.0 / 24.0);
                var136 = Std.int(((gameHero.cy + gameHero.yr) * 24.0 - gameHero.hei * 0.5) / 24.0);
                if (null != null) {
                    var137 = var110;
                    var32 = var116;
                    var33 = var125;
                    var34 = var136;
                    if (this._level == null) {
                        var139 = null;
                    } else {
                        var139 = this._level.map;
                    }
                    if (var110 >= 0 && var110 < var139.wid && var116 >= 0 && var116 < var139.hei) {
                        if (var110 < 0 || var110 >= var139.wid || var116 < 0 || var116 >= var139.hei || var139.collisions[var110 + var116 * var139.wid] & 1 != 0 && var139.collisions[var110 + var116 * var139.wid] & 4 == 0) {
                            if (false) {
                                if (this._level == null) {
                                    var19 = null;
                                } else {
                                    var19 = this._level.map;
                                }
                                if (var110 >= 0 && var110 < var19.wid && var116 >= 0 && var116 < var19.hei) {
                                    if (var19.collisions[var110 + var116 * var19.wid] & 8 != 0) {
                                        if (var110 < 0 || var110 >= var19.wid || var116 + 1 < 0 || var116 + 1 >= var19.hei || var19.collisions[var110 + (var116 + 1) * var19.wid] & 1 != 0) {
                                            var40 = var110 >= 0 && var110 < var19.wid && var116 - 1 >= 0 && var116 - 1 < var19.hei && var19.collisions[var110 + (var116 - 1) * var19.wid] & 512 != 0;
                                        } else {
                                            var40 = true;
                                        }
                                    } else {
                                        var40 = false;
                                    }
                                } else {
                                    var40 = false;
                                }
                            } else {
                                var40 = false;
                            }
                        } else {
                            var40 = true;
                        }
                    } else {
                        if (false) {
                            if (this._level == null) {
                                var19 = null;
                            } else {
                                var19 = this._level.map;
                            }
                            if (var110 >= 0 && var110 < var19.wid && var116 >= 0 && var116 < var19.hei) {
                                if (var19.collisions[var110 + var116 * var19.wid] & 8 != 0) {
                                    if (var110 < 0 || var110 >= var19.wid || var116 + 1 < 0 || var116 + 1 >= var19.hei || var19.collisions[var110 + (var116 + 1) * var19.wid] & 1 != 0) {
                                        var40 = var110 >= 0 && var110 < var19.wid && var116 - 1 >= 0 && var116 - 1 < var19.hei && var19.collisions[var110 + (var116 - 1) * var19.wid] & 512 != 0;
                                    } else {
                                        var40 = true;
                                    }
                                } else {
                                    var40 = false;
                                }
                            } else {
                                var40 = false;
                            }
                        } else {
                            var40 = false;
                        }
                    }
                    if (!var40) {
                        if (this._level == null) {
                            var225 = null;
                        } else {
                            var225 = this._level.map;
                        }
                        var227 = cast(null, Int);
                        var230 = var110 + var116 * var225.wid;
                        if (var230 >= var225.fastSpots.length) {
                            var43 = false;
                        } else {
                            var44 = var225.fastSpots[var230];
                            if (var44 != null) {
                                if (var227 > 31) {
                                    var235 = var44.high;
                                } else {
                                    var235 = var44.low;
                                }
                                var43 = var235 & 1 << var227 != 0;
                            } else {
                                var43 = false;
                            }
                        }
                    } else {
                        var43 = true;
                    }
                    if (var43) {
                        if (this._level == null) {
                            var241 = null;
                        } else {
                            var241 = this._level.map;
                        }
                        if (var125 >= 0 && var125 < var241.wid && var136 >= 0 && var136 < var241.hei) {
                            if (var125 < 0 || var125 >= var241.wid || var136 < 0 || var136 >= var241.hei || var241.collisions[var125 + var136 * var241.wid] & 1 != 0 && var241.collisions[var125 + var136 * var241.wid] & 4 == 0) {
                                if (false) {
                                    if (this._level == null) {
                                        var38 = null;
                                    } else {
                                        var38 = this._level.map;
                                    }
                                    if (var125 >= 0 && var125 < var38.wid && var136 >= 0 && var136 < var38.hei) {
                                        if (var38.collisions[var125 + var136 * var38.wid] & 8 != 0) {
                                            if (var125 < 0 || var125 >= var38.wid || var136 + 1 < 0 || var136 + 1 >= var38.hei || var38.collisions[var125 + (var136 + 1) * var38.wid] & 1 != 0) {
                                                var47 = var125 >= 0 && var125 < var38.wid && var136 - 1 >= 0 && var136 - 1 < var38.hei && var38.collisions[var125 + (var136 - 1) * var38.wid] & 512 != 0;
                                            } else {
                                                var47 = true;
                                            }
                                        } else {
                                            var47 = false;
                                        }
                                    } else {
                                        var47 = false;
                                    }
                                } else {
                                    var47 = false;
                                }
                            } else {
                                var47 = true;
                            }
                        } else {
                            if (false) {
                                if (this._level == null) {
                                    var38 = null;
                                } else {
                                    var38 = this._level.map;
                                }
                                if (var125 >= 0 && var125 < var38.wid && var136 >= 0 && var136 < var38.hei) {
                                    if (var38.collisions[var125 + var136 * var38.wid] & 8 != 0) {
                                        if (var125 < 0 || var125 >= var38.wid || var136 + 1 < 0 || var136 + 1 >= var38.hei || var38.collisions[var125 + (var136 + 1) * var38.wid] & 1 != 0) {
                                            var47 = var125 >= 0 && var125 < var38.wid && var136 - 1 >= 0 && var136 - 1 < var38.hei && var38.collisions[var125 + (var136 - 1) * var38.wid] & 512 != 0;
                                        } else {
                                            var47 = true;
                                        }
                                    } else {
                                        var47 = false;
                                    }
                                } else {
                                    var47 = false;
                                }
                            } else {
                                var47 = false;
                            }
                        }
                        if (!var47) {
                            if (this._level == null) {
                                var332 = null;
                            } else {
                                var332 = this._level.map;
                            }
                            var334 = cast(null, Int);
                            var337 = var125 + var136 * var332.wid;
                            if (var337 >= var332.fastSpots.length) {
                                var48 = false;
                            } else {
                                var342 = var332.fastSpots[var337];
                                if (var342 != null) {
                                    if (var334 > 31) {
                                        var346 = var342.high;
                                    } else {
                                        var346 = var342.low;
                                    }
                                    var48 = var346 & 1 << var334 != 0;
                                } else {
                                    var48 = false;
                                }
                            }
                        } else {
                            var48 = true;
                        }
                        var351 = !var48;
                    } else {
                        var351 = true;
                    }
                    if (var351) {
                        var105 = false;
                    } else {
                        var354 = var136 - var116;
                        var355 = var125 - var110;
                        var357 = (var354 < 0 ? -var354 : var354);
                        var359 = (var355 < 0 ? -var355 : var355);
                        var360 = var357 > var359;
                        if (var357 > var359) {
                            var137 = var116;
                            var32 = var110;
                            var33 = var136;
                            var34 = var125;
                        }
                        if (var33 < var137) {
                            var361 = var137;
                            var137 = var33;
                            var33 = var361;
                            var362 = var32;
                            var32 = var34;
                            var34 = var362;
                        }
                        var363 = var33 - var137;
                        var364 = var34 - var32;
                        var366 = Math.floor((var34 - var32 < 0 ? -var364 : var364));
                        var370 = Math.floor(var363 / 2.0);
                        var52 = var32;
                        var53 = (var32 < var34 ? 1 : -1);
                        var371 = true;
                        if (var360) {
                            var55 = var33 + 1;
                            for (var372 in var137...var55) {
                                if (this._level == null) {
                                    var374 = null;
                                } else {
                                    var374 = this._level.map;
                                }
                                if (var52 >= 0 && var52 < var374.wid && var372 >= 0 && var372 < var374.hei) {
                                    if (var52 >= 0 && var52 < var374.wid && var372 >= 0 && var372 < var374.hei) {
                                        wid2 = var374.wid;
                                        var393 = var374.collisions[var52 + var372 * var374.wid] & 1 != 0;
                                    } else {
                                        var393 = true;
                                    }
                                    if (var393) {
                                        wid3 = var374.wid;
                                        if (var374.collisions[var52 + var372 * var374.wid] & 4 == 0) {
                                            if (false) {
                                                if (this._level == null) {
                                                    var407 = null;
                                                } else {
                                                    var407 = this._level.map;
                                                }
                                                if (var52 >= 0 && var52 < var407.wid && var372 >= 0 && var372 < var407.hei) {
                                                    var413 = var407.collisions;
                                                    var414 = var407.wid;
                                                    var416 = var52 + var372 * var414;
                                                    var418 = var413[var416];
                                                    if (var418 & 8 != 0) {
                                                        if (var52 < 0 || var52 >= var407.wid || var372 + 1 < 0 || var372 + 1 >= var407.hei || var407.collisions[var52 + (var372 + 1) * var407.wid] & 1 != 0) {
                                                            var61 = var52 >= 0 && var52 < var407.wid && var372 - 1 >= 0 && var372 - 1 < var407.hei && var407.collisions[var52 + (var372 - 1) * var407.wid] & 512 != 0;
                                                        } else {
                                                            var61 = true;
                                                        }
                                                    } else {
                                                        var61 = false;
                                                    }
                                                } else {
                                                    var61 = false;
                                                }
                                            } else {
                                                var61 = false;
                                            }
                                        } else {
                                            var61 = true;
                                        }
                                    } else {
                                        var61 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (this._level == null) {
                                            var407 = null;
                                        } else {
                                            var407 = this._level.map;
                                        }
                                        if (var52 >= 0 && var52 < var407.wid && var372 >= 0 && var372 < var407.hei) {
                                            var413 = var407.collisions;
                                            var414 = var407.wid;
                                            var416 = var52 + var372 * var414;
                                            var418 = var413[var416];
                                            if (var418 & 8 != 0) {
                                                if (var52 < 0 || var52 >= var407.wid || var372 + 1 < 0 || var372 + 1 >= var407.hei || var407.collisions[var52 + (var372 + 1) * var407.wid] & 1 != 0) {
                                                    var61 = var52 >= 0 && var52 < var407.wid && var372 - 1 >= 0 && var372 - 1 < var407.hei && var407.collisions[var52 + (var372 - 1) * var407.wid] & 512 != 0;
                                                } else {
                                                    var61 = true;
                                                }
                                            } else {
                                                var61 = false;
                                            }
                                        } else {
                                            var61 = false;
                                        }
                                    } else {
                                        var61 = false;
                                    }
                                }
                                if (!var61) {
                                    if (this._level == null) {
                                        var461 = null;
                                    } else {
                                        var461 = this._level.map;
                                    }
                                    var463 = cast(null, Int);
                                    wid4 = var461.wid;
                                    var466 = var52 + var372 * var461.wid;
                                    if (var466 >= var461.fastSpots.length) {
                                        var63 = false;
                                    } else {
                                        fastSpots2 = cast var461.fastSpots;
                                        var471 = var461.fastSpots[var466];
                                        if (var471 != null) {
                                            if (var463 > 31) {
                                                var475 = var471.high;
                                            } else {
                                                var475 = var471.low;
                                            }
                                            var63 = var475 & 1 << var463 != 0;
                                        } else {
                                            var63 = false;
                                        }
                                    }
                                } else {
                                    var63 = true;
                                }
                                if (!var63) {
                                    var371 = false;
                                    break;
                                }
                                var481 = var370 - var366;
                                var370 = var481;
                                if (var481 < 0) {
                                    var52 += var53;
                                    var370 += var363;
                                }
                            }
                        } else {
                            var487 = var33 + 1;
                            for (var488 in var137...var487) {
                                if (this._level == null) {
                                    var490 = null;
                                } else {
                                    var490 = this._level.map;
                                }
                                if (var488 >= 0 && var488 < var490.wid && var52 >= 0 && var52 < var490.hei) {
                                    if (var488 >= 0 && var488 < var490.wid && var52 >= 0 && var52 < var490.hei) {
                                        wid5 = var490.wid;
                                        var512 = var490.collisions[var488 + var52 * var490.wid] & 1 != 0;
                                    } else {
                                        var512 = true;
                                    }
                                    if (var512) {
                                        wid6 = var490.wid;
                                        if (var490.collisions[var488 + var52 * var490.wid] & 4 == 0) {
                                            if (false) {
                                                if (this._level == null) {
                                                    var526 = null;
                                                } else {
                                                    var526 = this._level.map;
                                                }
                                                if (var488 >= 0 && var488 < var526.wid && var52 >= 0 && var52 < var526.hei) {
                                                    var532 = var526.collisions;
                                                    var533 = var526.wid;
                                                    var535 = var488 + var52 * var533;
                                                    var537 = var532[var535];
                                                    if (var537 & 8 != 0) {
                                                        if (var488 < 0 || var488 >= var526.wid || var52 + 1 < 0 || var52 + 1 >= var526.hei || var526.collisions[var488 + (var52 + 1) * var526.wid] & 1 != 0) {
                                                            var581 = var488 >= 0 && var488 < var526.wid && var52 - 1 >= 0 && var52 - 1 < var526.hei && var526.collisions[var488 + (var52 - 1) * var526.wid] & 512 != 0;
                                                        } else {
                                                            var581 = true;
                                                        }
                                                    } else {
                                                        var581 = false;
                                                    }
                                                } else {
                                                    var581 = false;
                                                }
                                            } else {
                                                var581 = false;
                                            }
                                        } else {
                                            var581 = true;
                                        }
                                    } else {
                                        var581 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (this._level == null) {
                                            var526 = null;
                                        } else {
                                            var526 = this._level.map;
                                        }
                                        if (var488 >= 0 && var488 < var526.wid && var52 >= 0 && var52 < var526.hei) {
                                            var532 = var526.collisions;
                                            var533 = var526.wid;
                                            var535 = var488 + var52 * var533;
                                            var537 = var532[var535];
                                            if (var537 & 8 != 0) {
                                                if (var488 < 0 || var488 >= var526.wid || var52 + 1 < 0 || var52 + 1 >= var526.hei || var526.collisions[var488 + (var52 + 1) * var526.wid] & 1 != 0) {
                                                    var581 = var488 >= 0 && var488 < var526.wid && var52 - 1 >= 0 && var52 - 1 < var526.hei && var526.collisions[var488 + (var52 - 1) * var526.wid] & 512 != 0;
                                                } else {
                                                    var581 = true;
                                                }
                                            } else {
                                                var581 = false;
                                            }
                                        } else {
                                            var581 = false;
                                        }
                                    } else {
                                        var581 = false;
                                    }
                                }
                                if (!var581) {
                                    if (this._level == null) {
                                        var583 = null;
                                    } else {
                                        var583 = this._level.map;
                                    }
                                    var585 = cast(null, Int);
                                    wid7 = var583.wid;
                                    var588 = var488 + var52 * var583.wid;
                                    if (var588 >= var583.fastSpots.length) {
                                        var591 = false;
                                    } else {
                                        fastSpots3 = cast var583.fastSpots;
                                        var594 = var583.fastSpots[var588];
                                        if (var594 != null) {
                                            if (var585 > 31) {
                                                var598 = var594.high;
                                            } else {
                                                var598 = var594.low;
                                            }
                                            var591 = var598 & 1 << var585 != 0;
                                        } else {
                                            var591 = false;
                                        }
                                    }
                                } else {
                                    var591 = true;
                                }
                                if (!var591) {
                                    var371 = false;
                                    break;
                                }
                                var604 = var370 - var366;
                                var370 = var604;
                                if (var604 < 0) {
                                    var52 += var53;
                                    var370 += var363;
                                }
                            }
                        }
                        var105 = var371;
                    }
                } else {
                    var608 = var110;
                    var609 = var116;
                    var610 = var125;
                    var611 = var136;
                    if (false) {
                        var64 = this.isPositionEmptyWithoutOneWay;
                    } else {
                        var64 = this.isPositionEmpty;
                    }
                    if (var64(var110, var116) && var64(var125, var136)) {
                        var615 = var136 - var116;
                        var616 = var125 - var110;
                        var618 = (var615 < 0 ? -var615 : var615);
                        var620 = (var616 < 0 ? -var616 : var616);
                        var621 = var618 > var620;
                        if (var618 > var620) {
                            var608 = var116;
                            var609 = var110;
                            var610 = var136;
                            var611 = var125;
                        }
                        if (var610 < var608) {
                            var622 = var608;
                            var608 = var610;
                            var610 = var622;
                            var623 = var609;
                            var609 = var611;
                            var611 = var623;
                        }
                        var624 = var610 - var608;
                        var625 = var611 - var609;
                        var629 = Math.floor((var611 - var609 < 0 ? -var625 : var625));
                        var633 = Math.floor(var624 / 2.0);
                        var634 = var609;
                        var635 = (var609 < var611 ? 1 : -1);
                        var636 = true;
                        if (var621) {
                            var639 = var610 + 1;
                            for (var640 in var608...var639) {
                                var641 = var64(var634, var640);
                                if (!var641) {
                                    var636 = false;
                                    break;
                                }
                                var643 = var633 - var629;
                                var633 = var643;
                                if (var643 < 0) {
                                    var634 += var635;
                                    var633 += var624;
                                }
                            }
                        } else {
                            var649 = var610 + 1;
                            for (var650 in var608...var649) {
                                var651 = var64(var650, var634);
                                if (!var651) {
                                    var636 = false;
                                    break;
                                }
                                var653 = var633 - var629;
                                var633 = var653;
                                if (var653 < 0) {
                                    var634 += var635;
                                    var633 += var624;
                                }
                            }
                        }
                        var105 = var636;
                    } else {
                        var105 = false;
                    }
                }
            }
        } else {
            var105 = false;
        }
        if (var105) {
            var gameHero2: en.Hero = this._level.game.hero;
            if (gameHero2 == null) {
                var661 = 99999.0;
            } else {
                if (gameHero2 == null) {
                    var27 = 99999.0;
                } else {
                    var672 = this.cx + this.xr - (gameHero2.cx + gameHero2.xr);
                    var685 = this.cy + this.yr - 0.020833333333333332 * this.hei - (gameHero2.cy + gameHero2.yr - 0.020833333333333332 * gameHero2.hei);
                    var27 = var672 * var672 + var685 * var685;
                }
                var661 = Math.sqrt(var27);
            }
            var691 = var661 <= 8.0;
        } else {
            var691 = false;
        }
        if (var691) {
            var gameHero3: en.Hero = this._level.game.hero;
            if (gameHero3._level != null) {
                if (gameHero3._level == null) {
                    var697 = null;
                } else {
                    var697 = gameHero3._level.map;
                }
                if (var697 != null) {
                    if (gameHero3._level == null) {
                        var700 = null;
                    } else {
                        var700 = gameHero3._level.map;
                    }
                    cx3 = gameHero3.cx;
                    var705 = gameHero3.cy + 1;
                    if (cx3 < 0 || cx3 >= var700.wid || var705 < 0 || var705 >= var700.hei || var700.collisions[cx3 + var705 * var700.wid] & 1 != 0) {
                        yr2 = gameHero3.yr;
                        if (gameHero3._level == null) {
                            var725 = null;
                        } else {
                            var725 = gameHero3._level.map;
                        }
                        var27 = var725.getGroundYr(gameHero3.cx, gameHero3.cy, gameHero3.xr, gameHero3.yr);
                        if (yr2 >= var27 && gameHero3.dy == 0.0) {
                            var757 = true;
                        } else {
                            if (!gameHero3.ignoreSlopes && Math.abs(gameHero3.dy) < 0.1) {
                                if (gameHero3._level == null) {
                                    var737 = null;
                                } else {
                                    var737 = gameHero3._level.map;
                                }
                                var739 = gameHero3.cx;
                                var740 = gameHero3.cy;
                                var757 = var739 >= 0 && var739 < var737.wid && var740 >= 0 && var740 < var737.hei && var737.collisions[var739 + var740 * var737.wid] & 512 != 0;
                            } else {
                                var757 = false;
                            }
                        }
                    } else {
                        if (!gameHero3.ignoreSlopes && Math.abs(gameHero3.dy) < 0.1) {
                            if (gameHero3._level == null) {
                                var737 = null;
                            } else {
                                var737 = gameHero3._level.map;
                            }
                            var739 = gameHero3.cx;
                            var740 = gameHero3.cy;
                            var757 = var739 >= 0 && var739 < var737.wid && var740 >= 0 && var740 < var737.hei && var737.collisions[var739 + var740 * var737.wid] & 512 != 0;
                        } else {
                            var757 = false;
                        }
                    }
                } else {
                    var757 = false;
                }
            } else {
                var757 = false;
            }
        } else {
            var757 = false;
        }
        if (var757 && this.cy == this._level.game.hero.cy) {
            this.onActivate(this._level.game.hero, false);
        }
        if (!this._level.game.hasCinematic()) {
            var gameHero4: en.Hero = this._level.game.hero;
            if (gameHero4 == null) {
                var774 = 99999.0;
            } else {
                var784 = this.cx + this.xr - (gameHero4.cx + gameHero4.xr);
                var798 = this.cy + this.yr - 0.020833333333333332 * this.hei - (gameHero4.cy + gameHero4.yr - 0.020833333333333332 * gameHero4.hei);
                var774 = var784 * var784 + var798 * var798;
            }
            var803 = var774 <= 169.0;
        } else {
            var803 = false;
        }
        if (var803) {
            var gameHero5: en.Hero = this._level.game.hero;
            if (!Std.is(gameHero5, en.inter.Door) && !Std.is(gameHero5, en.active.EtheralDoorSocle)) {
                var835 = false;
            } else {
                if (this._level == null) {
                    var815 = null;
                } else {
                    var815 = this._level.map;
                }
                cx4 = gameHero5.cx;
                cy3 = gameHero5.cy;
                var835 = cx4 < 0 || cx4 >= var815.wid || cy3 < 0 || cy3 >= var815.hei || var815.collisions[cx4 + cy3 * var815.wid] & 1 != 0;
            }
            if (var835) {
                var851 = super.sightCheckCase(gameHero5.cx - 1, gameHero5.cy, false, null) || super.sightCheckCase(gameHero5.cx + 1, gameHero5.cy, false, null);
            } else {
                var860 = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                var873 = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                var882 = Std.int((gameHero5.cx + gameHero5.xr) * 24.0 / 24.0);
                var895 = Std.int(((gameHero5.cy + gameHero5.yr) * 24.0 - gameHero5.hei * 0.5) / 24.0);
                if (null != null) {
                    var896 = var860;
                    var897 = var873;
                    var898 = var882;
                    var899 = var895;
                    if (this._level == null) {
                        var901 = null;
                    } else {
                        var901 = this._level.map;
                    }
                    if (var860 >= 0 && var860 < var901.wid && var873 >= 0 && var873 < var901.hei) {
                        if (var860 < 0 || var860 >= var901.wid || var873 < 0 || var873 >= var901.hei || var901.collisions[var860 + var873 * var901.wid] & 1 != 0 && var901.collisions[var860 + var873 * var901.wid] & 4 == 0) {
                            if (false) {
                                if (this._level == null) {
                                    var937 = null;
                                } else {
                                    var937 = this._level.map;
                                }
                                if (var860 >= 0 && var860 < var937.wid && var873 >= 0 && var873 < var937.hei) {
                                    if (var937.collisions[var860 + var873 * var937.wid] & 8 != 0) {
                                        if (var860 < 0 || var860 >= var937.wid || var873 + 1 < 0 || var873 + 1 >= var937.hei || var937.collisions[var860 + (var873 + 1) * var937.wid] & 1 != 0) {
                                            var992 = var860 >= 0 && var860 < var937.wid && var873 - 1 >= 0 && var873 - 1 < var937.hei && var937.collisions[var860 + (var873 - 1) * var937.wid] & 512 != 0;
                                        } else {
                                            var992 = true;
                                        }
                                    } else {
                                        var992 = false;
                                    }
                                } else {
                                    var992 = false;
                                }
                            } else {
                                var992 = false;
                            }
                        } else {
                            var992 = true;
                        }
                    } else {
                        if (false) {
                            if (this._level == null) {
                                var937 = null;
                            } else {
                                var937 = this._level.map;
                            }
                            if (var860 >= 0 && var860 < var937.wid && var873 >= 0 && var873 < var937.hei) {
                                if (var937.collisions[var860 + var873 * var937.wid] & 8 != 0) {
                                    if (var860 < 0 || var860 >= var937.wid || var873 + 1 < 0 || var873 + 1 >= var937.hei || var937.collisions[var860 + (var873 + 1) * var937.wid] & 1 != 0) {
                                        var992 = var860 >= 0 && var860 < var937.wid && var873 - 1 >= 0 && var873 - 1 < var937.hei && var937.collisions[var860 + (var873 - 1) * var937.wid] & 512 != 0;
                                    } else {
                                        var992 = true;
                                    }
                                } else {
                                    var992 = false;
                                }
                            } else {
                                var992 = false;
                            }
                        } else {
                            var992 = false;
                        }
                    }
                    if (!var992) {
                        if (this._level == null) {
                            var994 = null;
                        } else {
                            var994 = this._level.map;
                        }
                        var996 = cast(null, Int);
                        var999 = var860 + var873 * var994.wid;
                        if (var999 >= var994.fastSpots.length) {
                            var1002 = false;
                        } else {
                            var1005 = var994.fastSpots[var999];
                            if (var1005 != null) {
                                if (var996 > 31) {
                                    var1009 = var1005.high;
                                } else {
                                    var1009 = var1005.low;
                                }
                                var1002 = var1009 & 1 << var996 != 0;
                            } else {
                                var1002 = false;
                            }
                        }
                    } else {
                        var1002 = true;
                    }
                    if (var1002) {
                        if (this._level == null) {
                            var1015 = null;
                        } else {
                            var1015 = this._level.map;
                        }
                        if (var882 >= 0 && var882 < var1015.wid && var895 >= 0 && var895 < var1015.hei) {
                            if (var882 < 0 || var882 >= var1015.wid || var895 < 0 || var895 >= var1015.hei || var1015.collisions[var882 + var895 * var1015.wid] & 1 != 0 && var1015.collisions[var882 + var895 * var1015.wid] & 4 == 0) {
                                if (false) {
                                    if (this._level == null) {
                                        var1051 = null;
                                    } else {
                                        var1051 = this._level.map;
                                    }
                                    if (var882 >= 0 && var882 < var1051.wid && var895 >= 0 && var895 < var1051.hei) {
                                        if (var1051.collisions[var882 + var895 * var1051.wid] & 8 != 0) {
                                            if (var882 < 0 || var882 >= var1051.wid || var895 + 1 < 0 || var895 + 1 >= var1051.hei || var1051.collisions[var882 + (var895 + 1) * var1051.wid] & 1 != 0) {
                                                var1106 = var882 >= 0 && var882 < var1051.wid && var895 - 1 >= 0 && var895 - 1 < var1051.hei && var1051.collisions[var882 + (var895 - 1) * var1051.wid] & 512 != 0;
                                            } else {
                                                var1106 = true;
                                            }
                                        } else {
                                            var1106 = false;
                                        }
                                    } else {
                                        var1106 = false;
                                    }
                                } else {
                                    var1106 = false;
                                }
                            } else {
                                var1106 = true;
                            }
                        } else {
                            if (false) {
                                if (this._level == null) {
                                    var1051 = null;
                                } else {
                                    var1051 = this._level.map;
                                }
                                if (var882 >= 0 && var882 < var1051.wid && var895 >= 0 && var895 < var1051.hei) {
                                    if (var1051.collisions[var882 + var895 * var1051.wid] & 8 != 0) {
                                        if (var882 < 0 || var882 >= var1051.wid || var895 + 1 < 0 || var895 + 1 >= var1051.hei || var1051.collisions[var882 + (var895 + 1) * var1051.wid] & 1 != 0) {
                                            var1106 = var882 >= 0 && var882 < var1051.wid && var895 - 1 >= 0 && var895 - 1 < var1051.hei && var1051.collisions[var882 + (var895 - 1) * var1051.wid] & 512 != 0;
                                        } else {
                                            var1106 = true;
                                        }
                                    } else {
                                        var1106 = false;
                                    }
                                } else {
                                    var1106 = false;
                                }
                            } else {
                                var1106 = false;
                            }
                        }
                        if (!var1106) {
                            if (this._level == null) {
                                var1108 = null;
                            } else {
                                var1108 = this._level.map;
                            }
                            var1110 = cast(null, Int);
                            var1113 = var882 + var895 * var1108.wid;
                            if (var1113 >= var1108.fastSpots.length) {
                                var70 = false;
                            } else {
                                var1118 = var1108.fastSpots[var1113];
                                if (var1118 != null) {
                                    if (var1110 > 31) {
                                        var1122 = var1118.high;
                                    } else {
                                        var1122 = var1118.low;
                                    }
                                    var70 = var1122 & 1 << var1110 != 0;
                                } else {
                                    var70 = false;
                                }
                            }
                        } else {
                            var70 = true;
                        }
                        var1127 = !var70;
                    } else {
                        var1127 = true;
                    }
                    if (var1127) {
                        var851 = false;
                    } else {
                        var1130 = var895 - var873;
                        var1131 = var882 - var860;
                        var1133 = (var1130 < 0 ? -var1130 : var1130);
                        var1135 = (var1131 < 0 ? -var1131 : var1131);
                        var1136 = var1133 > var1135;
                        if (var1133 > var1135) {
                            var896 = var873;
                            var897 = var860;
                            var898 = var895;
                            var899 = var882;
                        }
                        if (var898 < var896) {
                            var1137 = var896;
                            var896 = var898;
                            var898 = var1137;
                            var1138 = var897;
                            var897 = var899;
                            var899 = var1138;
                        }
                        var1139 = var898 - var896;
                        var1140 = var899 - var897;
                        var1144 = Math.floor((var899 - var897 < 0 ? -var1140 : var1140));
                        var1148 = Math.floor(var1139 / 2.0);
                        var1149 = var897;
                        var1150 = (var897 < var899 ? 1 : -1);
                        var1151 = true;
                        if (var1136) {
                            var1154 = var898 + 1;
                            for (var1155 in var896...var1154) {
                                if (this._level == null) {
                                    var1157 = null;
                                } else {
                                    var1157 = this._level.map;
                                }
                                if (var1149 >= 0 && var1149 < var1157.wid && var1155 >= 0 && var1155 < var1157.hei) {
                                    if (var1149 >= 0 && var1149 < var1157.wid && var1155 >= 0 && var1155 < var1157.hei) {
                                        wid8 = var1157.wid;
                                        var1179 = var1157.collisions[var1149 + var1155 * var1157.wid] & 1 != 0;
                                    } else {
                                        var1179 = true;
                                    }
                                    if (var1179) {
                                        wid9 = var1157.wid;
                                        if (var1157.collisions[var1149 + var1155 * var1157.wid] & 4 == 0) {
                                            if (false) {
                                                if (this._level == null) {
                                                    var1193 = null;
                                                } else {
                                                    var1193 = this._level.map;
                                                }
                                                if (var1149 >= 0 && var1149 < var1193.wid && var1155 >= 0 && var1155 < var1193.hei) {
                                                    var1199 = var1193.collisions;
                                                    var1200 = var1193.wid;
                                                    var1202 = var1149 + var1155 * var1200;
                                                    var1204 = var1199[var1202];
                                                    if (var1204 & 8 != 0) {
                                                        if (var1149 < 0 || var1149 >= var1193.wid || var1155 + 1 < 0 || var1155 + 1 >= var1193.hei || var1193.collisions[var1149 + (var1155 + 1) * var1193.wid] & 1 != 0) {
                                                            var72 = var1149 >= 0 && var1149 < var1193.wid && var1155 - 1 >= 0 && var1155 - 1 < var1193.hei && var1193.collisions[var1149 + (var1155 - 1) * var1193.wid] & 512 != 0;
                                                        } else {
                                                            var72 = true;
                                                        }
                                                    } else {
                                                        var72 = false;
                                                    }
                                                } else {
                                                    var72 = false;
                                                }
                                            } else {
                                                var72 = false;
                                            }
                                        } else {
                                            var72 = true;
                                        }
                                    } else {
                                        var72 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (this._level == null) {
                                            var1193 = null;
                                        } else {
                                            var1193 = this._level.map;
                                        }
                                        if (var1149 >= 0 && var1149 < var1193.wid && var1155 >= 0 && var1155 < var1193.hei) {
                                            var1199 = var1193.collisions;
                                            var1200 = var1193.wid;
                                            var1202 = var1149 + var1155 * var1200;
                                            var1204 = var1199[var1202];
                                            if (var1204 & 8 != 0) {
                                                if (var1149 < 0 || var1149 >= var1193.wid || var1155 + 1 < 0 || var1155 + 1 >= var1193.hei || var1193.collisions[var1149 + (var1155 + 1) * var1193.wid] & 1 != 0) {
                                                    var72 = var1149 >= 0 && var1149 < var1193.wid && var1155 - 1 >= 0 && var1155 - 1 < var1193.hei && var1193.collisions[var1149 + (var1155 - 1) * var1193.wid] & 512 != 0;
                                                } else {
                                                    var72 = true;
                                                }
                                            } else {
                                                var72 = false;
                                            }
                                        } else {
                                            var72 = false;
                                        }
                                    } else {
                                        var72 = false;
                                    }
                                }
                                if (!var72) {
                                    if (this._level == null) {
                                        var1249 = null;
                                    } else {
                                        var1249 = this._level.map;
                                    }
                                    var1251 = cast(null, Int);
                                    wid10 = var1249.wid;
                                    var1254 = var1149 + var1155 * var1249.wid;
                                    if (var1254 >= var1249.fastSpots.length) {
                                        var73 = false;
                                    } else {
                                        fastSpots4 = cast var1249.fastSpots;
                                        var1259 = var1249.fastSpots[var1254];
                                        if (var1259 != null) {
                                            if (var1251 > 31) {
                                                var1263 = var1259.high;
                                            } else {
                                                var1263 = var1259.low;
                                            }
                                            var73 = var1263 & 1 << var1251 != 0;
                                        } else {
                                            var73 = false;
                                        }
                                    }
                                } else {
                                    var73 = true;
                                }
                                if (!var73) {
                                    var1151 = false;
                                    break;
                                }
                                var1269 = var1148 - var1144;
                                var1148 = var1269;
                                if (var1269 < 0) {
                                    var1149 += var1150;
                                    var1148 += var1139;
                                }
                            }
                        } else {
                            var1275 = var898 + 1;
                            for (var1276 in var896...var1275) {
                                if (this._level == null) {
                                    var1278 = null;
                                } else {
                                    var1278 = this._level.map;
                                }
                                if (var1276 >= 0 && var1276 < var1278.wid && var1149 >= 0 && var1149 < var1278.hei) {
                                    if (var1276 >= 0 && var1276 < var1278.wid && var1149 >= 0 && var1149 < var1278.hei) {
                                        wid11 = var1278.wid;
                                        var1300 = var1278.collisions[var1276 + var1149 * var1278.wid] & 1 != 0;
                                    } else {
                                        var1300 = true;
                                    }
                                    if (var1300) {
                                        wid12 = var1278.wid;
                                        if (var1278.collisions[var1276 + var1149 * var1278.wid] & 4 == 0) {
                                            if (false) {
                                                if (this._level == null) {
                                                    var1314 = null;
                                                } else {
                                                    var1314 = this._level.map;
                                                }
                                                if (var1276 >= 0 && var1276 < var1314.wid && var1149 >= 0 && var1149 < var1314.hei) {
                                                    var1320 = var1314.collisions;
                                                    var1321 = var1314.wid;
                                                    var1323 = var1276 + var1149 * var1321;
                                                    var1325 = var1320[var1323];
                                                    if (var1325 & 8 != 0) {
                                                        if (var1276 < 0 || var1276 >= var1314.wid || var1149 + 1 < 0 || var1149 + 1 >= var1314.hei || var1314.collisions[var1276 + (var1149 + 1) * var1314.wid] & 1 != 0) {
                                                            var1369 = var1276 >= 0 && var1276 < var1314.wid && var1149 - 1 >= 0 && var1149 - 1 < var1314.hei && var1314.collisions[var1276 + (var1149 - 1) * var1314.wid] & 512 != 0;
                                                        } else {
                                                            var1369 = true;
                                                        }
                                                    } else {
                                                        var1369 = false;
                                                    }
                                                } else {
                                                    var1369 = false;
                                                }
                                            } else {
                                                var1369 = false;
                                            }
                                        } else {
                                            var1369 = true;
                                        }
                                    } else {
                                        var1369 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (this._level == null) {
                                            var1314 = null;
                                        } else {
                                            var1314 = this._level.map;
                                        }
                                        if (var1276 >= 0 && var1276 < var1314.wid && var1149 >= 0 && var1149 < var1314.hei) {
                                            var1320 = var1314.collisions;
                                            var1321 = var1314.wid;
                                            var1323 = var1276 + var1149 * var1321;
                                            var1325 = var1320[var1323];
                                            if (var1325 & 8 != 0) {
                                                if (var1276 < 0 || var1276 >= var1314.wid || var1149 + 1 < 0 || var1149 + 1 >= var1314.hei || var1314.collisions[var1276 + (var1149 + 1) * var1314.wid] & 1 != 0) {
                                                    var1369 = var1276 >= 0 && var1276 < var1314.wid && var1149 - 1 >= 0 && var1149 - 1 < var1314.hei && var1314.collisions[var1276 + (var1149 - 1) * var1314.wid] & 512 != 0;
                                                } else {
                                                    var1369 = true;
                                                }
                                            } else {
                                                var1369 = false;
                                            }
                                        } else {
                                            var1369 = false;
                                        }
                                    } else {
                                        var1369 = false;
                                    }
                                }
                                if (!var1369) {
                                    if (this._level == null) {
                                        var1371 = null;
                                    } else {
                                        var1371 = this._level.map;
                                    }
                                    var1373 = cast(null, Int);
                                    wid13 = var1371.wid;
                                    var1376 = var1276 + var1149 * var1371.wid;
                                    if (var1376 >= var1371.fastSpots.length) {
                                        var1379 = false;
                                    } else {
                                        fastSpots5 = cast var1371.fastSpots;
                                        var1382 = var1371.fastSpots[var1376];
                                        if (var1382 != null) {
                                            if (var1373 > 31) {
                                                var1386 = var1382.high;
                                            } else {
                                                var1386 = var1382.low;
                                            }
                                            var1379 = var1386 & 1 << var1373 != 0;
                                        } else {
                                            var1379 = false;
                                        }
                                    }
                                } else {
                                    var1379 = true;
                                }
                                if (!var1379) {
                                    var1151 = false;
                                    break;
                                }
                                var1392 = var1148 - var1144;
                                var1148 = var1392;
                                if (var1392 < 0) {
                                    var1149 += var1150;
                                    var1148 += var1139;
                                }
                            }
                        }
                        var851 = var1151;
                    }
                } else {
                    var1396 = var860;
                    var1397 = var873;
                    var1398 = var882;
                    var1399 = var895;
                    if (false) {
                        var1400 = this.isPositionEmptyWithoutOneWay;
                    } else {
                        var1400 = this.isPositionEmpty;
                    }
                    if (var1400(var860, var873) && var1400(var882, var895)) {
                        var1404 = var895 - var873;
                        var1405 = var882 - var860;
                        var1407 = (var1404 < 0 ? -var1404 : var1404);
                        var1409 = (var1405 < 0 ? -var1405 : var1405);
                        var1410 = var1407 > var1409;
                        if (var1407 > var1409) {
                            var1396 = var873;
                            var1397 = var860;
                            var1398 = var895;
                            var1399 = var882;
                        }
                        if (var1398 < var1396) {
                            var1411 = var1396;
                            var1396 = var1398;
                            var1398 = var1411;
                            var1412 = var1397;
                            var1397 = var1399;
                            var1399 = var1412;
                        }
                        var1413 = var1398 - var1396;
                        var1414 = var1399 - var1397;
                        var1418 = Math.floor((var1399 - var1397 < 0 ? -var1414 : var1414));
                        var1422 = Math.floor(var1413 / 2.0);
                        var1423 = var1397;
                        var1424 = (var1397 < var1399 ? 1 : -1);
                        var1425 = true;
                        if (var1410) {
                            var1428 = var1398 + 1;
                            for (var1429 in var1396...var1428) {
                                var1430 = var1400(var1423, var1429);
                                if (!var1430) {
                                    var1425 = false;
                                    break;
                                }
                                var1432 = var1422 - var1418;
                                var1422 = var1432;
                                if (var1432 < 0) {
                                    var1423 += var1424;
                                    var1422 += var1413;
                                }
                            }
                        } else {
                            var1438 = var1398 + 1;
                            for (var1439 in var1396...var1438) {
                                var1440 = var1400(var1439, var1423);
                                if (!var1440) {
                                    var1425 = false;
                                    break;
                                }
                                var1442 = var1422 - var1418;
                                var1422 = var1442;
                                if (var1442 < 0) {
                                    var1423 += var1424;
                                    var1422 += var1413;
                                }
                            }
                        }
                        var851 = var1425;
                    } else {
                        var851 = false;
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
