// This file has been completely decompiled.
package en.inter.npc;

import cine.br.BrArchitectFirstMet;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Room;
import libs.RandDeck;
import ui.sel.BossRushStatueSelector;
class Architect extends en.inter.Npc {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.npc.Architect);
    public static var __eclids: Array<Int> = [53231, 151, 47977, 38538];

    public var headFlip: Bool;

    public function new(lvl: pr.Level, r: Room) {
        this.headFlip = false;
        super(lvl, NpcId.Architect);
        super.autoPlace(r, "architect", 1);
    }

    public function setHeadFlip(v: Bool): Void {
        this.headFlip = v;
    }

    public override function init(): Void {
        this.visible = this._level.game.user.itemMeta.hasUnlockedItem("BossRushStatue");
        super.init();
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.lib.get("atlas/architect.atlas"), "architectIdle", null, null, null, null, null, null);
        this.spr.get_anim().registerStateAnim("architectIdleFlip", 1, 0.15, () -> this.headFlip, true, null);
        this.spr.get_anim().registerStateAnim("architectIdle", 0, 0.15, null, true, null);
    }

    public override function initSpeechDeck(): Void {
        this.speechSfxDeck = new RandDeck(null);
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_architect1.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_architect2.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_architect3.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_architect4.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_architect5.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_architect6.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_architect7.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_architect8.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.shuffle();
    }

    public override function canBeActivated(by: en.Hero): Bool {
        return this._level.game.user.itemMeta.hasUnlockedItem("BossRushStatue");
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        super.onActivate(by, lp);
        new BossRushStatueSelector(this);
    }

    public override function fixedUpdate(): Void {
        var var76: Int;
        var var78: Float;
        var var11: Float;
        var var88: Float;
        var var14: Bool;
        var var95: Float;
        var var103: Float;
        var var116: Float;
        var var122: Bool;
        var var25: Bool;
        var var24: LevelMap;
        var cx2: Int;
        var cy2: Int;
        var var155: Bool;
        var var161: Int;
        var var169: Int;
        var var178: Int;
        var var191: Int;
        var var192: Int;
        var var35: Int;
        var var36: Int;
        var var37: Int;
        var var194: LevelMap;
        var var28: LevelMap;
        var var43: Bool;
        var var280: LevelMap;
        var var282: Int;
        var var285: Int;
        var var46: Bool;
        var var47: SpotFlags;
        var var290: Int;
        var var296: LevelMap;
        var var41: LevelMap;
        var var50: Bool;
        var var387: LevelMap;
        var var389: Int;
        var var392: Int;
        var var51: Bool;
        var var397: SpotFlags;
        var var401: Int;
        var var406: Bool;
        var var409: Int;
        var var410: Int;
        var var412: Int;
        var var414: Int;
        var var415: Bool;
        var var416: Int;
        var var417: Int;
        var var418: Int;
        var var419: Int;
        var var421: Int;
        var var425: Int;
        var var55: Int;
        var var56: Int;
        var var426: Bool;
        var var58: Int;
        var var429: LevelMap;
        var wid2: Int;
        var var448: Bool;
        var wid3: Int;
        var var462: LevelMap;
        var var64: Bool;
        var var516: LevelMap;
        var var518: Int;
        var wid4: Int;
        var var521: Int;
        var var66: Bool;
        var var526: SpotFlags;
        var var530: Int;
        var var536: Int;
        var var542: Int;
        var var545: LevelMap;
        var wid5: Int;
        var var567: Bool;
        var wid6: Int;
        var var581: LevelMap;
        var var636: Bool;
        var var638: LevelMap;
        var var640: Int;
        var wid7: Int;
        var var643: Int;
        var var646: Bool;
        var var649: SpotFlags;
        var var653: Int;
        var var659: Int;
        var var663: Int;
        var var664: Int;
        var var665: Int;
        var var666: Int;
        var var67: ((Int, Int) -> Bool);
        var var670: Int;
        var var671: Int;
        var var673: Int;
        var var675: Int;
        var var676: Bool;
        var var677: Int;
        var var678: Int;
        var var679: Int;
        var var680: Int;
        var var684: Int;
        var var688: Int;
        var var689: Int;
        var var690: Int;
        var var691: Bool;
        var var694: Int;
        var var698: Int;
        var var704: Int;
        var var708: Int;
        var var718: LevelMap;
        var var721: LevelMap;
        var cx3: Int;
        var var726: Int;
        var yr2: Float;
        var var746: LevelMap;
        var var778: Bool;
        var var758: LevelMap;
        var var760: Int;
        var var761: Int;
        var var789: Bool;
        var var794: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var813: Bool;
        super.fixedUpdate();
        if (!this._level.game.hasCinematic() && !this.cd.fastCheck.exists(228589568)) {
            var gameHero: en.Hero = this._level.game.hero;
            if (gameHero == null) {
                var76 = this.dir;
            } else {
                var78 = this.cx + this.xr;
                var11 = (gameHero.cx + gameHero.xr) * 24.0;
                var76 = (var11 < var78 * 24.0 ? -1 : 1);
            }
            if (var76 != this.dir) {
                var88 = this._level.game.hero.cx - this.cx;
                var11 = (var88 < 0.0 ? -var88 : var88);
                var14 = var11 >= 2.0;
            } else {
                var14 = false;
            }
            this.setHeadFlip(var14);
        }
        if (this.visible) {
            var gameHero2: en.Hero = this._level.game.hero;
            if (gameHero2 == null) {
                var95 = 99999.0;
            } else {
                if (gameHero2 == null) {
                    var11 = 99999.0;
                } else {
                    var103 = this.cx + this.xr - (gameHero2.cx + gameHero2.xr);
                    var116 = this.cy + this.yr - 0.020833333333333332 * this.hei - (gameHero2.cy + gameHero2.yr - 0.020833333333333332 * gameHero2.hei);
                    var11 = var103 * var103 + var116 * var116;
                }
                var95 = Math.sqrt(var11);
            }
            var122 = var95 <= 10.0;
        } else {
            var122 = false;
        }
        if (var122) {
            var gameHero3: en.Hero = this._level.game.hero;
            if (!Std.is(gameHero3, en.inter.Door) && !Std.is(gameHero3, en.active.EtheralDoorSocle)) {
                var25 = false;
            } else {
                if (this._level == null) {
                    var24 = null;
                } else {
                    var24 = this._level.map;
                }
                cx2 = gameHero3.cx;
                cy2 = gameHero3.cy;
                var25 = cx2 < 0 || cx2 >= var24.wid || cy2 < 0 || cy2 >= var24.hei || var24.collisions[cx2 + cy2 * var24.wid] & 1 != 0;
            }
            if (var25) {
                var155 = super.sightCheckCase(gameHero3.cx - 1, gameHero3.cy, false, null) || super.sightCheckCase(gameHero3.cx + 1, gameHero3.cy, false, null);
            } else {
                var161 = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                var169 = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                var178 = Std.int((gameHero3.cx + gameHero3.xr) * 24.0 / 24.0);
                var191 = Std.int(((gameHero3.cy + gameHero3.yr) * 24.0 - gameHero3.hei * 0.5) / 24.0);
                if (null != null) {
                    var192 = var161;
                    var35 = var169;
                    var36 = var178;
                    var37 = var191;
                    if (this._level == null) {
                        var194 = null;
                    } else {
                        var194 = this._level.map;
                    }
                    if (var161 >= 0 && var161 < var194.wid && var169 >= 0 && var169 < var194.hei) {
                        if (var161 < 0 || var161 >= var194.wid || var169 < 0 || var169 >= var194.hei || var194.collisions[var161 + var169 * var194.wid] & 1 != 0 && var194.collisions[var161 + var169 * var194.wid] & 4 == 0) {
                            if (false) {
                                if (this._level == null) {
                                    var28 = null;
                                } else {
                                    var28 = this._level.map;
                                }
                                if (var161 >= 0 && var161 < var28.wid && var169 >= 0 && var169 < var28.hei) {
                                    if (var28.collisions[var161 + var169 * var28.wid] & 8 != 0) {
                                        if (var161 < 0 || var161 >= var28.wid || var169 + 1 < 0 || var169 + 1 >= var28.hei || var28.collisions[var161 + (var169 + 1) * var28.wid] & 1 != 0) {
                                            var43 = var161 >= 0 && var161 < var28.wid && var169 - 1 >= 0 && var169 - 1 < var28.hei && var28.collisions[var161 + (var169 - 1) * var28.wid] & 512 != 0;
                                        } else {
                                            var43 = true;
                                        }
                                    } else {
                                        var43 = false;
                                    }
                                } else {
                                    var43 = false;
                                }
                            } else {
                                var43 = false;
                            }
                        } else {
                            var43 = true;
                        }
                    } else {
                        if (false) {
                            if (this._level == null) {
                                var28 = null;
                            } else {
                                var28 = this._level.map;
                            }
                            if (var161 >= 0 && var161 < var28.wid && var169 >= 0 && var169 < var28.hei) {
                                if (var28.collisions[var161 + var169 * var28.wid] & 8 != 0) {
                                    if (var161 < 0 || var161 >= var28.wid || var169 + 1 < 0 || var169 + 1 >= var28.hei || var28.collisions[var161 + (var169 + 1) * var28.wid] & 1 != 0) {
                                        var43 = var161 >= 0 && var161 < var28.wid && var169 - 1 >= 0 && var169 - 1 < var28.hei && var28.collisions[var161 + (var169 - 1) * var28.wid] & 512 != 0;
                                    } else {
                                        var43 = true;
                                    }
                                } else {
                                    var43 = false;
                                }
                            } else {
                                var43 = false;
                            }
                        } else {
                            var43 = false;
                        }
                    }
                    if (!var43) {
                        if (this._level == null) {
                            var280 = null;
                        } else {
                            var280 = this._level.map;
                        }
                        var282 = cast(null, Int);
                        var285 = var161 + var169 * var280.wid;
                        if (var285 >= var280.fastSpots.length) {
                            var46 = false;
                        } else {
                            var47 = var280.fastSpots[var285];
                            if (var47 != null) {
                                if (var282 > 31) {
                                    var290 = var47.high;
                                } else {
                                    var290 = var47.low;
                                }
                                var46 = var290 & 1 << var282 != 0;
                            } else {
                                var46 = false;
                            }
                        }
                    } else {
                        var46 = true;
                    }
                    if (var46) {
                        if (this._level == null) {
                            var296 = null;
                        } else {
                            var296 = this._level.map;
                        }
                        if (var178 >= 0 && var178 < var296.wid && var191 >= 0 && var191 < var296.hei) {
                            if (var178 < 0 || var178 >= var296.wid || var191 < 0 || var191 >= var296.hei || var296.collisions[var178 + var191 * var296.wid] & 1 != 0 && var296.collisions[var178 + var191 * var296.wid] & 4 == 0) {
                                if (false) {
                                    if (this._level == null) {
                                        var41 = null;
                                    } else {
                                        var41 = this._level.map;
                                    }
                                    if (var178 >= 0 && var178 < var41.wid && var191 >= 0 && var191 < var41.hei) {
                                        if (var41.collisions[var178 + var191 * var41.wid] & 8 != 0) {
                                            if (var178 < 0 || var178 >= var41.wid || var191 + 1 < 0 || var191 + 1 >= var41.hei || var41.collisions[var178 + (var191 + 1) * var41.wid] & 1 != 0) {
                                                var50 = var178 >= 0 && var178 < var41.wid && var191 - 1 >= 0 && var191 - 1 < var41.hei && var41.collisions[var178 + (var191 - 1) * var41.wid] & 512 != 0;
                                            } else {
                                                var50 = true;
                                            }
                                        } else {
                                            var50 = false;
                                        }
                                    } else {
                                        var50 = false;
                                    }
                                } else {
                                    var50 = false;
                                }
                            } else {
                                var50 = true;
                            }
                        } else {
                            if (false) {
                                if (this._level == null) {
                                    var41 = null;
                                } else {
                                    var41 = this._level.map;
                                }
                                if (var178 >= 0 && var178 < var41.wid && var191 >= 0 && var191 < var41.hei) {
                                    if (var41.collisions[var178 + var191 * var41.wid] & 8 != 0) {
                                        if (var178 < 0 || var178 >= var41.wid || var191 + 1 < 0 || var191 + 1 >= var41.hei || var41.collisions[var178 + (var191 + 1) * var41.wid] & 1 != 0) {
                                            var50 = var178 >= 0 && var178 < var41.wid && var191 - 1 >= 0 && var191 - 1 < var41.hei && var41.collisions[var178 + (var191 - 1) * var41.wid] & 512 != 0;
                                        } else {
                                            var50 = true;
                                        }
                                    } else {
                                        var50 = false;
                                    }
                                } else {
                                    var50 = false;
                                }
                            } else {
                                var50 = false;
                            }
                        }
                        if (!var50) {
                            if (this._level == null) {
                                var387 = null;
                            } else {
                                var387 = this._level.map;
                            }
                            var389 = cast(null, Int);
                            var392 = var178 + var191 * var387.wid;
                            if (var392 >= var387.fastSpots.length) {
                                var51 = false;
                            } else {
                                var397 = var387.fastSpots[var392];
                                if (var397 != null) {
                                    if (var389 > 31) {
                                        var401 = var397.high;
                                    } else {
                                        var401 = var397.low;
                                    }
                                    var51 = var401 & 1 << var389 != 0;
                                } else {
                                    var51 = false;
                                }
                            }
                        } else {
                            var51 = true;
                        }
                        var406 = !var51;
                    } else {
                        var406 = true;
                    }
                    if (var406) {
                        var155 = false;
                    } else {
                        var409 = var191 - var169;
                        var410 = var178 - var161;
                        var412 = (var409 < 0 ? -var409 : var409);
                        var414 = (var410 < 0 ? -var410 : var410);
                        var415 = var412 > var414;
                        if (var412 > var414) {
                            var192 = var169;
                            var35 = var161;
                            var36 = var191;
                            var37 = var178;
                        }
                        if (var36 < var192) {
                            var416 = var192;
                            var192 = var36;
                            var36 = var416;
                            var417 = var35;
                            var35 = var37;
                            var37 = var417;
                        }
                        var418 = var36 - var192;
                        var419 = var37 - var35;
                        var421 = Math.floor((var37 - var35 < 0 ? -var419 : var419));
                        var425 = Math.floor(var418 / 2.0);
                        var55 = var35;
                        var56 = (var35 < var37 ? 1 : -1);
                        var426 = true;
                        if (var415) {
                            var58 = var36 + 1;
                            for (var427 in var192...var58) {
                                if (this._level == null) {
                                    var429 = null;
                                } else {
                                    var429 = this._level.map;
                                }
                                if (var55 >= 0 && var55 < var429.wid && var427 >= 0 && var427 < var429.hei) {
                                    if (var55 >= 0 && var55 < var429.wid && var427 >= 0 && var427 < var429.hei) {
                                        wid2 = var429.wid;
                                        var448 = var429.collisions[var55 + var427 * var429.wid] & 1 != 0;
                                    } else {
                                        var448 = true;
                                    }
                                    if (var448) {
                                        wid3 = var429.wid;
                                        if (var429.collisions[var55 + var427 * var429.wid] & 4 == 0) {
                                            if (false) {
                                                if (this._level == null) {
                                                    var462 = null;
                                                } else {
                                                    var462 = this._level.map;
                                                }
                                                if (var55 >= 0 && var55 < var462.wid && var427 >= 0 && var427 < var462.hei) {
                                                    if (var462.collisions[var55 + var427 * var462.wid] & 8 != 0) {
                                                        if (var55 < 0 || var55 >= var462.wid || var427 + 1 < 0 || var427 + 1 >= var462.hei || var462.collisions[var55 + (var427 + 1) * var462.wid] & 1 != 0) {
                                                            var64 = var55 >= 0 && var55 < var462.wid && var427 - 1 >= 0 && var427 - 1 < var462.hei && var462.collisions[var55 + (var427 - 1) * var462.wid] & 512 != 0;
                                                        } else {
                                                            var64 = true;
                                                        }
                                                    } else {
                                                        var64 = false;
                                                    }
                                                } else {
                                                    var64 = false;
                                                }
                                            } else {
                                                var64 = false;
                                            }
                                        } else {
                                            var64 = true;
                                        }
                                    } else {
                                        var64 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (this._level == null) {
                                            var462 = null;
                                        } else {
                                            var462 = this._level.map;
                                        }
                                        if (var55 >= 0 && var55 < var462.wid && var427 >= 0 && var427 < var462.hei) {
                                            if (var462.collisions[var55 + var427 * var462.wid] & 8 != 0) {
                                                if (var55 < 0 || var55 >= var462.wid || var427 + 1 < 0 || var427 + 1 >= var462.hei || var462.collisions[var55 + (var427 + 1) * var462.wid] & 1 != 0) {
                                                    var64 = var55 >= 0 && var55 < var462.wid && var427 - 1 >= 0 && var427 - 1 < var462.hei && var462.collisions[var55 + (var427 - 1) * var462.wid] & 512 != 0;
                                                } else {
                                                    var64 = true;
                                                }
                                            } else {
                                                var64 = false;
                                            }
                                        } else {
                                            var64 = false;
                                        }
                                    } else {
                                        var64 = false;
                                    }
                                }
                                if (!var64) {
                                    if (this._level == null) {
                                        var516 = null;
                                    } else {
                                        var516 = this._level.map;
                                    }
                                    var518 = cast(null, Int);
                                    wid4 = var516.wid;
                                    var521 = var55 + var427 * var516.wid;
                                    if (var521 >= var516.fastSpots.length) {
                                        var66 = false;
                                    } else {
                                        var526 = var516.fastSpots[var521];
                                        if (var526 != null) {
                                            if (var518 > 31) {
                                                var530 = var526.high;
                                            } else {
                                                var530 = var526.low;
                                            }
                                            var66 = var530 & 1 << var518 != 0;
                                        } else {
                                            var66 = false;
                                        }
                                    }
                                } else {
                                    var66 = true;
                                }
                                if (!var66) {
                                    var426 = false;
                                    break;
                                }
                                var536 = var425 - var421;
                                var425 = var536;
                                if (var536 < 0) {
                                    var55 += var56;
                                    var425 += var418;
                                }
                            }
                        } else {
                            var542 = var36 + 1;
                            for (var543 in var192...var542) {
                                if (this._level == null) {
                                    var545 = null;
                                } else {
                                    var545 = this._level.map;
                                }
                                if (var543 >= 0 && var543 < var545.wid && var55 >= 0 && var55 < var545.hei) {
                                    if (var543 >= 0 && var543 < var545.wid && var55 >= 0 && var55 < var545.hei) {
                                        wid5 = var545.wid;
                                        var567 = var545.collisions[var543 + var55 * var545.wid] & 1 != 0;
                                    } else {
                                        var567 = true;
                                    }
                                    if (var567) {
                                        wid6 = var545.wid;
                                        if (var545.collisions[var543 + var55 * var545.wid] & 4 == 0) {
                                            if (false) {
                                                if (this._level == null) {
                                                    var581 = null;
                                                } else {
                                                    var581 = this._level.map;
                                                }
                                                if (var543 >= 0 && var543 < var581.wid && var55 >= 0 && var55 < var581.hei) {
                                                    if (var581.collisions[var543 + var55 * var581.wid] & 8 != 0) {
                                                        if (var543 < 0 || var543 >= var581.wid || var55 + 1 < 0 || var55 + 1 >= var581.hei || var581.collisions[var543 + (var55 + 1) * var581.wid] & 1 != 0) {
                                                            var636 = var543 >= 0 && var543 < var581.wid && var55 - 1 >= 0 && var55 - 1 < var581.hei && var581.collisions[var543 + (var55 - 1) * var581.wid] & 512 != 0;
                                                        } else {
                                                            var636 = true;
                                                        }
                                                    } else {
                                                        var636 = false;
                                                    }
                                                } else {
                                                    var636 = false;
                                                }
                                            } else {
                                                var636 = false;
                                            }
                                        } else {
                                            var636 = true;
                                        }
                                    } else {
                                        var636 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (this._level == null) {
                                            var581 = null;
                                        } else {
                                            var581 = this._level.map;
                                        }
                                        if (var543 >= 0 && var543 < var581.wid && var55 >= 0 && var55 < var581.hei) {
                                            if (var581.collisions[var543 + var55 * var581.wid] & 8 != 0) {
                                                if (var543 < 0 || var543 >= var581.wid || var55 + 1 < 0 || var55 + 1 >= var581.hei || var581.collisions[var543 + (var55 + 1) * var581.wid] & 1 != 0) {
                                                    var636 = var543 >= 0 && var543 < var581.wid && var55 - 1 >= 0 && var55 - 1 < var581.hei && var581.collisions[var543 + (var55 - 1) * var581.wid] & 512 != 0;
                                                } else {
                                                    var636 = true;
                                                }
                                            } else {
                                                var636 = false;
                                            }
                                        } else {
                                            var636 = false;
                                        }
                                    } else {
                                        var636 = false;
                                    }
                                }
                                if (!var636) {
                                    if (this._level == null) {
                                        var638 = null;
                                    } else {
                                        var638 = this._level.map;
                                    }
                                    var640 = cast(null, Int);
                                    wid7 = var638.wid;
                                    var643 = var543 + var55 * var638.wid;
                                    if (var643 >= var638.fastSpots.length) {
                                        var646 = false;
                                    } else {
                                        var649 = var638.fastSpots[var643];
                                        if (var649 != null) {
                                            if (var640 > 31) {
                                                var653 = var649.high;
                                            } else {
                                                var653 = var649.low;
                                            }
                                            var646 = var653 & 1 << var640 != 0;
                                        } else {
                                            var646 = false;
                                        }
                                    }
                                } else {
                                    var646 = true;
                                }
                                if (!var646) {
                                    var426 = false;
                                    break;
                                }
                                var659 = var425 - var421;
                                var425 = var659;
                                if (var659 < 0) {
                                    var55 += var56;
                                    var425 += var418;
                                }
                            }
                        }
                        var155 = var426;
                    }
                } else {
                    var663 = var161;
                    var664 = var169;
                    var665 = var178;
                    var666 = var191;
                    if (false) {
                        var67 = this.isPositionEmptyWithoutOneWay;
                    } else {
                        var67 = this.isPositionEmpty;
                    }
                    if (var67(var161, var169) && var67(var178, var191)) {
                        var670 = var191 - var169;
                        var671 = var178 - var161;
                        var673 = (var670 < 0 ? -var670 : var670);
                        var675 = (var671 < 0 ? -var671 : var671);
                        var676 = var673 > var675;
                        if (var673 > var675) {
                            var663 = var169;
                            var664 = var161;
                            var665 = var191;
                            var666 = var178;
                        }
                        if (var665 < var663) {
                            var677 = var663;
                            var663 = var665;
                            var665 = var677;
                            var678 = var664;
                            var664 = var666;
                            var666 = var678;
                        }
                        var679 = var665 - var663;
                        var680 = var666 - var664;
                        var684 = Math.floor((var666 - var664 < 0 ? -var680 : var680));
                        var688 = Math.floor(var679 / 2.0);
                        var689 = var664;
                        var690 = (var664 < var666 ? 1 : -1);
                        var691 = true;
                        if (var676) {
                            var694 = var665 + 1;
                            for (var695 in var663...var694) {
                                if (!var67(var689, var695)) {
                                    var691 = false;
                                    break;
                                }
                                var698 = var688 - var684;
                                var688 = var698;
                                if (var698 < 0) {
                                    var689 += var690;
                                    var688 += var679;
                                }
                            }
                        } else {
                            var704 = var665 + 1;
                            for (var705 in var663...var704) {
                                if (!var67(var705, var689)) {
                                    var691 = false;
                                    break;
                                }
                                var708 = var688 - var684;
                                var688 = var708;
                                if (var708 < 0) {
                                    var689 += var690;
                                    var688 += var679;
                                }
                            }
                        }
                        var155 = var691;
                    } else {
                        var155 = false;
                    }
                }
            }
        } else {
            var155 = false;
        }
        if (var155) {
            var gameHero4: en.Hero = this._level.game.hero;
            if (gameHero4._level != null) {
                if (gameHero4._level == null) {
                    var718 = null;
                } else {
                    var718 = gameHero4._level.map;
                }
                if (var718 != null) {
                    if (gameHero4._level == null) {
                        var721 = null;
                    } else {
                        var721 = gameHero4._level.map;
                    }
                    cx3 = gameHero4.cx;
                    var726 = gameHero4.cy + 1;
                    if (cx3 < 0 || cx3 >= var721.wid || var726 < 0 || var726 >= var721.hei || var721.collisions[cx3 + var726 * var721.wid] & 1 != 0) {
                        yr2 = gameHero4.yr;
                        if (gameHero4._level == null) {
                            var746 = null;
                        } else {
                            var746 = gameHero4._level.map;
                        }
                        var11 = var746.getGroundYr(gameHero4.cx, gameHero4.cy, gameHero4.xr, gameHero4.yr);
                        if (yr2 >= var11 && gameHero4.dy == 0.0) {
                            var778 = true;
                        } else {
                            if (!gameHero4.ignoreSlopes && Math.abs(gameHero4.dy) < 0.1) {
                                if (gameHero4._level == null) {
                                    var758 = null;
                                } else {
                                    var758 = gameHero4._level.map;
                                }
                                var760 = gameHero4.cx;
                                var761 = gameHero4.cy;
                                var778 = var760 >= 0 && var760 < var758.wid && var761 >= 0 && var761 < var758.hei && var758.collisions[var760 + var761 * var758.wid] & 512 != 0;
                            } else {
                                var778 = false;
                            }
                        }
                    } else {
                        if (!gameHero4.ignoreSlopes && Math.abs(gameHero4.dy) < 0.1) {
                            if (gameHero4._level == null) {
                                var758 = null;
                            } else {
                                var758 = gameHero4._level.map;
                            }
                            var760 = gameHero4.cx;
                            var761 = gameHero4.cy;
                            var778 = var760 >= 0 && var760 < var758.wid && var761 >= 0 && var761 < var758.hei && var758.collisions[var760 + var761 * var758.wid] & 512 != 0;
                        } else {
                            var778 = false;
                        }
                    }
                } else {
                    var778 = false;
                }
            } else {
                var778 = false;
            }
        } else {
            var778 = false;
        }
        if (var778 && !this._level.game.hasCinematic()) {
            var cd2: tool.Cooldown = this.cd;
            var var785: Float = 99999.0 * this.cd.baseFps;
            if (cd2.fastCheck.exists(1015021568)) {
                var789 = true;
            } else {
                var794 = Math.ffloor(var785 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(1015021568);
                if (get2 == null || var794 >= get2.frames || !false) {
                    if (var794 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var794;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(1015021568, var794);
                            cd2.fastCheck.set(1015021568, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var789 = false;
            }
            var813 = !var789;
        } else {
            var813 = false;
        }
        if (var813) {
            this.checkForCine(this._level.game.hero);
        }
    }

    public function checkForCine(hero: en.Hero): Void {
        var var4: User;
        if (this._level == null) {
            var4 = null;
        } else {
            var4 = this._level.game.user;
        }
        this.progress = cast(var4.story.getNpcProgress(NpcId.Architect), Int);
        if (this.progress == 0 && !pr.Game.ME.isBossRush()) {
            new BrArchitectFirstMet(this, hero);
        }
    }

    public function onEndCine(): Void {
        var var3: User;
        var var11: User;
        if (this._level == null) {
            var3 = null;
        } else {
            var3 = this._level.game.user;
        }
        var3.story.incNpcProgress(NpcId.Architect);
        if (this._level == null) {
            var11 = null;
        } else {
            var11 = this._level.game.user;
        }
        this.progress = cast(var11.story.getNpcProgress(NpcId.Architect), Int);
    }

    public function onSelectorClose(): Void {
        var var3: User;
        if (this._level == null) {
            var3 = null;
        } else {
            var3 = this._level.game.user;
        }
        var3.story.setBitFlag(tool.HeadCheckHelper.guillainHeadFlagName, 1, true);
        if (tool.HeadCheckHelper.checkGuillainMeetHeads(null)) {
            this._level.game.log.head("Guillain");
        }
    }

    public override function getCLID(): Int {
        return en.inter.npc.Architect.__clid;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.headFlip = false;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.npc.Architect.__eclids;
    }
}
