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
        this.spr.get_anim().registerStateAnim("architectIdleFlip", 1, 0.15, () -> this.headFlip);
        this.spr.get_anim().registerStateAnim("architectIdle", 0, 0.15, null);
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
        super.fixedUpdate();
        var var11: Float;
        if (!this._level.game.hasCinematic() && !this.cd.fastCheck.exists(228589568)) {
            var gameHero: en.Hero = this._level.game.hero;
            var var76: Int;
            if (gameHero == null) {
                var76 = this.dir;
            } else {
                var var78: Float;
                var78 = this.cx + this.xr;
                var11 = (gameHero.cx + gameHero.xr) * 24.0;
                var76 = (var11 < var78 * 24.0 ? -1 : 1);
            }
            var var14: Bool;
            if (var76 != this.dir) {
                var var88: Float;
                var88 = this._level.game.hero.cx - this.cx;
                var11 = (var88 < 0.0 ? -var88 : var88);
                var14 = var11 >= 2.0;
            } else {
                var14 = false;
            }
            this.setHeadFlip(var14);
        }
        var var122: Bool;
        if (this.visible) {
            var gameHero2: en.Hero = this._level.game.hero;
            var var95: Float;
            if (gameHero2 == null) {
                var95 = 99999.0;
            } else {
                if (gameHero2 == null) {
                    var11 = 99999.0;
                } else {
                    var var103: Float;
                    var103 = this.cx + this.xr - (gameHero2.cx + gameHero2.xr);
                    var var116: Float;
                    var116 = this.cy + this.yr - 0.020833333333333332 * this.hei - (gameHero2.cy + gameHero2.yr - 0.020833333333333332 * gameHero2.hei);
                    var11 = var103 * var103 + var116 * var116;
                }
                var95 = Math.sqrt(var11);
            }
            var122 = var95 <= 10.0;
        } else {
            var122 = false;
        }
        var var155: Bool;
        if (var122) {
            var gameHero3: en.Hero = this._level.game.hero;
            var var25: Bool;
            if (!Std.is(gameHero3, en.inter.Door) && !Std.is(gameHero3, en.active.EtheralDoorSocle)) {
                var25 = false;
            } else {
                var var24: LevelMap;
                if (this._level == null) {
                    var24 = null;
                } else {
                    var24 = this._level.map;
                }
                var cx2: Int;
                cx2 = gameHero3.cx;
                var cy2: Int;
                cy2 = gameHero3.cy;
                var25 = cx2 < 0 || cx2 >= var24.wid || cy2 < 0 || cy2 >= var24.hei || var24.collisions[cx2 + cy2 * var24.wid] & 1 != 0;
            }
            if (var25) {
                var155 = super.sightCheckCase(gameHero3.cx - 1, gameHero3.cy, false, null) || super.sightCheckCase(gameHero3.cx + 1, gameHero3.cy, false, null);
            } else {
                var var161: Int;
                var161 = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                var var169: Int;
                var169 = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                var var178: Int;
                var178 = Std.int((gameHero3.cx + gameHero3.xr) * 24.0 / 24.0);
                var var191: Int;
                var191 = Std.int(((gameHero3.cy + gameHero3.yr) * 24.0 - gameHero3.hei * 0.5) / 24.0);
                if (null != null) {
                    var var192: Int;
                    var192 = var161;
                    var var35: Int;
                    var35 = var169;
                    var var36: Int;
                    var36 = var178;
                    var var37: Int;
                    var37 = var191;
                    var var194: LevelMap;
                    if (this._level == null) {
                        var194 = null;
                    } else {
                        var194 = this._level.map;
                    }
                    var var28: LevelMap;
                    var var43: Bool;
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
                    var var46: Bool;
                    if (!var43) {
                        var var280: LevelMap;
                        if (this._level == null) {
                            var280 = null;
                        } else {
                            var280 = this._level.map;
                        }
                        var var282: Int;
                        var282 = cast(null, Int);
                        var var285: Int;
                        var285 = var161 + var169 * var280.wid;
                        if (var285 >= var280.fastSpots.length) {
                            var46 = false;
                        } else {
                            var var47: SpotFlags;
                            var47 = var280.fastSpots[var285];
                            if (var47 != null) {
                                var var290: Int;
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
                    var var406: Bool;
                    if (var46) {
                        var var296: LevelMap;
                        if (this._level == null) {
                            var296 = null;
                        } else {
                            var296 = this._level.map;
                        }
                        var var41: LevelMap;
                        var var50: Bool;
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
                        var var51: Bool;
                        if (!var50) {
                            var var387: LevelMap;
                            if (this._level == null) {
                                var387 = null;
                            } else {
                                var387 = this._level.map;
                            }
                            var var389: Int;
                            var389 = cast(null, Int);
                            var var392: Int;
                            var392 = var178 + var191 * var387.wid;
                            if (var392 >= var387.fastSpots.length) {
                                var51 = false;
                            } else {
                                var var397: SpotFlags;
                                var397 = var387.fastSpots[var392];
                                if (var397 != null) {
                                    var var401: Int;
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
                        var var409: Int;
                        var409 = var191 - var169;
                        var var410: Int;
                        var410 = var178 - var161;
                        var var412: Int;
                        var412 = (var409 < 0 ? -var409 : var409);
                        var var414: Int;
                        var414 = (var410 < 0 ? -var410 : var410);
                        var var415: Bool;
                        var415 = var412 > var414;
                        if (var412 > var414) {
                            var192 = var169;
                            var35 = var161;
                            var36 = var191;
                            var37 = var178;
                        }
                        if (var36 < var192) {
                            var var416: Int;
                            var416 = var192;
                            var192 = var36;
                            var36 = var416;
                            var var417: Int;
                            var417 = var35;
                            var35 = var37;
                            var37 = var417;
                        }
                        var var418: Int;
                        var418 = var36 - var192;
                        var var419: Int;
                        var419 = var37 - var35;
                        var var421: Int;
                        var421 = Math.floor((var37 - var35 < 0 ? -var419 : var419));
                        var var425: Int;
                        var425 = Math.floor(var418 / 2.0);
                        var var55: Int;
                        var55 = var35;
                        var var56: Int;
                        var56 = (var35 < var37 ? 1 : -1);
                        var var426: Bool;
                        var426 = true;
                        if (var415) {
                            var var58: Int;
                            var58 = var36 + 1;
                            for (var427 in var192...var58) {
                                var var429: LevelMap;
                                if (this._level == null) {
                                    var429 = null;
                                } else {
                                    var429 = this._level.map;
                                }
                                var var462: LevelMap;
                                var var64: Bool;
                                if (var55 >= 0 && var55 < var429.wid && var427 >= 0 && var427 < var429.hei) {
                                    var var448: Bool;
                                    if (var55 >= 0 && var55 < var429.wid && var427 >= 0 && var427 < var429.hei) {
                                        var wid2: Int;
                                        wid2 = var429.wid;
                                        var448 = var429.collisions[var55 + var427 * var429.wid] & 1 != 0;
                                    } else {
                                        var448 = true;
                                    }
                                    if (var448) {
                                        var wid3: Int;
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
                                var var66: Bool;
                                if (!var64) {
                                    var var516: LevelMap;
                                    if (this._level == null) {
                                        var516 = null;
                                    } else {
                                        var516 = this._level.map;
                                    }
                                    var var518: Int;
                                    var518 = cast(null, Int);
                                    var wid4: Int;
                                    wid4 = var516.wid;
                                    var var521: Int;
                                    var521 = var55 + var427 * var516.wid;
                                    if (var521 >= var516.fastSpots.length) {
                                        var66 = false;
                                    } else {
                                        var var526: SpotFlags;
                                        var526 = var516.fastSpots[var521];
                                        if (var526 != null) {
                                            var var530: Int;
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
                                var var536: Int;
                                var536 = var425 - var421;
                                var425 = var536;
                                if (var536 < 0) {
                                    var55 += var56;
                                    var425 += var418;
                                }
                            }
                        } else {
                            var var542: Int;
                            var542 = var36 + 1;
                            for (var543 in var192...var542) {
                                var var545: LevelMap;
                                if (this._level == null) {
                                    var545 = null;
                                } else {
                                    var545 = this._level.map;
                                }
                                var var581: LevelMap;
                                var var636: Bool;
                                if (var543 >= 0 && var543 < var545.wid && var55 >= 0 && var55 < var545.hei) {
                                    var var567: Bool;
                                    if (var543 >= 0 && var543 < var545.wid && var55 >= 0 && var55 < var545.hei) {
                                        var wid5: Int;
                                        wid5 = var545.wid;
                                        var567 = var545.collisions[var543 + var55 * var545.wid] & 1 != 0;
                                    } else {
                                        var567 = true;
                                    }
                                    if (var567) {
                                        var wid6: Int;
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
                                var var646: Bool;
                                if (!var636) {
                                    var var638: LevelMap;
                                    if (this._level == null) {
                                        var638 = null;
                                    } else {
                                        var638 = this._level.map;
                                    }
                                    var var640: Int;
                                    var640 = cast(null, Int);
                                    var wid7: Int;
                                    wid7 = var638.wid;
                                    var var643: Int;
                                    var643 = var543 + var55 * var638.wid;
                                    if (var643 >= var638.fastSpots.length) {
                                        var646 = false;
                                    } else {
                                        var var649: SpotFlags;
                                        var649 = var638.fastSpots[var643];
                                        if (var649 != null) {
                                            var var653: Int;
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
                                var var659: Int;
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
                    var var663: Int;
                    var663 = var161;
                    var var664: Int;
                    var664 = var169;
                    var var665: Int;
                    var665 = var178;
                    var var666: Int;
                    var666 = var191;
                    var var67: ((Int, Int) -> Bool);
                    if (false) {
                        var67 = this.isPositionEmptyWithoutOneWay;
                    } else {
                        var67 = this.isPositionEmpty;
                    }
                    if (var67(var161, var169) && var67(var178, var191)) {
                        var var670: Int;
                        var670 = var191 - var169;
                        var var671: Int;
                        var671 = var178 - var161;
                        var var673: Int;
                        var673 = (var670 < 0 ? -var670 : var670);
                        var var675: Int;
                        var675 = (var671 < 0 ? -var671 : var671);
                        var var676: Bool;
                        var676 = var673 > var675;
                        if (var673 > var675) {
                            var663 = var169;
                            var664 = var161;
                            var665 = var191;
                            var666 = var178;
                        }
                        if (var665 < var663) {
                            var var677: Int;
                            var677 = var663;
                            var663 = var665;
                            var665 = var677;
                            var var678: Int;
                            var678 = var664;
                            var664 = var666;
                            var666 = var678;
                        }
                        var var679: Int;
                        var679 = var665 - var663;
                        var var680: Int;
                        var680 = var666 - var664;
                        var var684: Int;
                        var684 = Math.floor((var666 - var664 < 0 ? -var680 : var680));
                        var var688: Int;
                        var688 = Math.floor(var679 / 2.0);
                        var var689: Int;
                        var689 = var664;
                        var var690: Int;
                        var690 = (var664 < var666 ? 1 : -1);
                        var var691: Bool;
                        var691 = true;
                        if (var676) {
                            var var694: Int;
                            var694 = var665 + 1;
                            for (var695 in var663...var694) {
                                if (!var67(var689, var695)) {
                                    var691 = false;
                                    break;
                                }
                                var var698: Int;
                                var698 = var688 - var684;
                                var688 = var698;
                                if (var698 < 0) {
                                    var689 += var690;
                                    var688 += var679;
                                }
                            }
                        } else {
                            var var704: Int;
                            var704 = var665 + 1;
                            for (var705 in var663...var704) {
                                if (!var67(var705, var689)) {
                                    var691 = false;
                                    break;
                                }
                                var var708: Int;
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
        var var778: Bool;
        if (var155) {
            var gameHero4: en.Hero = this._level.game.hero;
            if (gameHero4._level != null) {
                var var718: LevelMap;
                if (gameHero4._level == null) {
                    var718 = null;
                } else {
                    var718 = gameHero4._level.map;
                }
                if (var718 != null) {
                    var var721: LevelMap;
                    if (gameHero4._level == null) {
                        var721 = null;
                    } else {
                        var721 = gameHero4._level.map;
                    }
                    var cx3: Int;
                    cx3 = gameHero4.cx;
                    var var726: Int;
                    var726 = gameHero4.cy + 1;
                    var var758: LevelMap;
                    var var760: Int;
                    var var761: Int;
                    if (cx3 < 0 || cx3 >= var721.wid || var726 < 0 || var726 >= var721.hei || var721.collisions[cx3 + var726 * var721.wid] & 1 != 0) {
                        var yr2: Float;
                        yr2 = gameHero4.yr;
                        var var746: LevelMap;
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
        if (var778 && !this._level.game.hasCinematic() && !this.cd._hasSetF(1015021568, 99999.0 * this.cd.baseFps, false)) {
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
        if (this._level == null) {
            var3 = null;
        } else {
            var3 = this._level.game.user;
        }
        var3.story.incNpcProgress(NpcId.Architect);
        var var11: User;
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
