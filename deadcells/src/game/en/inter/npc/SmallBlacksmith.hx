// This file has been completely decompiled.
package en.inter.npc;

import cine.MeetSmallBS;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Room;
import ui.ForgeUnderground;
import ui.LightTip;
import libs.RandDeck;
import libs.data.GetText;
class SmallBlacksmith extends en.inter.Npc {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.npc.SmallBlacksmith);
    public static var __eclids: Array<Int> = [24690, 151, 47977, 38538];

    public var headFlip: Bool;

    public function new(lvl: pr.Level, r: Room) {
        this.headFlip = false;
        super(lvl, NpcId.SmallBlacksmith);
        super.autoPlace(r, "smallBlacksmith", 1);
        this.xr = 0.5;
        this.hei = 48.0;
        this.radius = this.hei * 0.5;
        super.set_targetable(false);
        super.disableAllPhysics();
        this.activationPriority += 1.0;
    }

    public function openUI(hasJustUnlockedGuillainHead: Bool = false): Void {
        super.closeAllSays();
        var forgeUi: ForgeUnderground = new ForgeUnderground();
        if (hasJustUnlockedGuillainHead) {
            forgeUi.onClose = () -> this._level.game.log.head("Guillain");
        }
    }

    public override function initSpeechDeck(): Void {
        this.speechSfxDeck = new RandDeck(null);
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_boy1.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_boy2.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_boy3.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_boy4.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_boy5.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_boy6.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_boy7.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_boy8.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.shuffle();
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        super.onActivate(by, lp);
        var var6: User;
        if (this._level == null) {
            var6 = null;
        } else {
            var6 = this._level.game.user;
        }
        var6.story.setBitFlag(tool.HeadCheckHelper.guillainHeadFlagName, 2, true);
        var hasJustUnlockedGuillainHead: Bool = tool.HeadCheckHelper.checkGuillainMeetHeads(null);
        if (this.cd.fastCheck.exists(1019215872)) {
            this.openUI(hasJustUnlockedGuillainHead);
            return;
        }
        if (this.progress == 0) {
            var cd2: tool.Cooldown = this.cd;
            cd2._setF(1019215872, 99999.0 * this.cd.baseFps, false);
            var var26: Room;
            if (this._level == null) {
                var26 = null;
            } else {
                var var27: LevelMap;
                if (this._level == null) {
                    var27 = null;
                } else {
                    var27 = this._level.map;
                }
                var26 = var27.getRoomAt(this.cx, this.cy);
            }
            if (var26.rType != "Blacksmith") {
                new MeetSmallBS(this);
            }
            if (hasJustUnlockedGuillainHead) {
                this._level.game.log.head("Guillain");
            }
        } else {
            this.openUI();
        }
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.lib.get("atlas/merchantSmall.atlas"), "MerchantSmall2Idle", null, null, null, null, null, null);
        this.spr.get_anim().registerStateAnim("MerchantSmall2IdleFlip", 1, 0.2, () -> this.headFlip);
        this.spr.get_anim().registerStateAnim("MerchantSmall2Idle", 0, 0.2, null);
    }

    public override function onFocus(): Void {
        super.onFocus();
        var e: LightTip = super.createLightTip(null);
        e.addActivate(GetText.inlineL113(Lang.t, "Reforger", null), null, null);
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
        super.fixedUpdate();
        var var105: Bool;
        var var28: Float;
        if (!this.cd.fastCheck.exists(1019215872) && this.progress == 0) {
            var gameHero: en.Hero = this._level.game.hero;
            var var17: Bool;
            if (!Std.is(gameHero, en.inter.Door) && !Std.is(gameHero, en.active.EtheralDoorSocle)) {
                var17 = false;
            } else {
                var var16: LevelMap;
                if (this._level == null) {
                    var16 = null;
                } else {
                    var16 = this._level.map;
                }
                var cx2: Int;
                cx2 = gameHero.cx;
                var cy2: Int;
                cy2 = gameHero.cy;
                var17 = cx2 < 0 || cx2 >= var16.wid || cy2 < 0 || cy2 >= var16.hei || var16.collisions[cx2 + cy2 * var16.wid] & 1 != 0;
            }
            if (var17) {
                var105 = super.sightCheckCase(gameHero.cx - 1, gameHero.cy, false, null) || super.sightCheckCase(gameHero.cx + 1, gameHero.cy, false, null);
            } else {
                var var110: Int;
                var110 = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                var28 = ((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0;
                var var116: Int;
                var116 = Std.int(var28);
                var var125: Int;
                var125 = Std.int((gameHero.cx + gameHero.xr) * 24.0 / 24.0);
                var var136: Int;
                var136 = Std.int(((gameHero.cy + gameHero.yr) * 24.0 - gameHero.hei * 0.5) / 24.0);
                if (null != null) {
                    var var137: Int;
                    var137 = var110;
                    var var33: Int;
                    var33 = var116;
                    var var34: Int;
                    var34 = var125;
                    var var35: Int;
                    var35 = var136;
                    var var139: LevelMap;
                    if (this._level == null) {
                        var139 = null;
                    } else {
                        var139 = this._level.map;
                    }
                    var var20: LevelMap;
                    var var41: Bool;
                    if (var110 >= 0 && var110 < var139.wid && var116 >= 0 && var116 < var139.hei) {
                        if (var110 < 0 || var110 >= var139.wid || var116 < 0 || var116 >= var139.hei || var139.collisions[var110 + var116 * var139.wid] & 1 != 0 && var139.collisions[var110 + var116 * var139.wid] & 4 == 0) {
                            if (false) {
                                if (this._level == null) {
                                    var20 = null;
                                } else {
                                    var20 = this._level.map;
                                }
                                if (var110 >= 0 && var110 < var20.wid && var116 >= 0 && var116 < var20.hei) {
                                    if (var20.collisions[var110 + var116 * var20.wid] & 8 != 0) {
                                        if (var110 < 0 || var110 >= var20.wid || var116 + 1 < 0 || var116 + 1 >= var20.hei || var20.collisions[var110 + (var116 + 1) * var20.wid] & 1 != 0) {
                                            var41 = var110 >= 0 && var110 < var20.wid && var116 - 1 >= 0 && var116 - 1 < var20.hei && var20.collisions[var110 + (var116 - 1) * var20.wid] & 512 != 0;
                                        } else {
                                            var41 = true;
                                        }
                                    } else {
                                        var41 = false;
                                    }
                                } else {
                                    var41 = false;
                                }
                            } else {
                                var41 = false;
                            }
                        } else {
                            var41 = true;
                        }
                    } else {
                        if (false) {
                            if (this._level == null) {
                                var20 = null;
                            } else {
                                var20 = this._level.map;
                            }
                            if (var110 >= 0 && var110 < var20.wid && var116 >= 0 && var116 < var20.hei) {
                                if (var20.collisions[var110 + var116 * var20.wid] & 8 != 0) {
                                    if (var110 < 0 || var110 >= var20.wid || var116 + 1 < 0 || var116 + 1 >= var20.hei || var20.collisions[var110 + (var116 + 1) * var20.wid] & 1 != 0) {
                                        var41 = var110 >= 0 && var110 < var20.wid && var116 - 1 >= 0 && var116 - 1 < var20.hei && var20.collisions[var110 + (var116 - 1) * var20.wid] & 512 != 0;
                                    } else {
                                        var41 = true;
                                    }
                                } else {
                                    var41 = false;
                                }
                            } else {
                                var41 = false;
                            }
                        } else {
                            var41 = false;
                        }
                    }
                    var var44: Bool;
                    if (!var41) {
                        var var225: LevelMap;
                        if (this._level == null) {
                            var225 = null;
                        } else {
                            var225 = this._level.map;
                        }
                        var var227: Int;
                        var227 = cast(null, Int);
                        var var230: Int;
                        var230 = var110 + var116 * var225.wid;
                        if (var230 >= var225.fastSpots.length) {
                            var44 = false;
                        } else {
                            var var45: SpotFlags;
                            var45 = var225.fastSpots[var230];
                            if (var45 != null) {
                                var var235: Int;
                                if (var227 > 31) {
                                    var235 = var45.high;
                                } else {
                                    var235 = var45.low;
                                }
                                var44 = var235 & 1 << var227 != 0;
                            } else {
                                var44 = false;
                            }
                        }
                    } else {
                        var44 = true;
                    }
                    var var351: Bool;
                    if (var44) {
                        var var241: LevelMap;
                        if (this._level == null) {
                            var241 = null;
                        } else {
                            var241 = this._level.map;
                        }
                        var var39: LevelMap;
                        var var48: Bool;
                        if (var125 >= 0 && var125 < var241.wid && var136 >= 0 && var136 < var241.hei) {
                            if (var125 < 0 || var125 >= var241.wid || var136 < 0 || var136 >= var241.hei || var241.collisions[var125 + var136 * var241.wid] & 1 != 0 && var241.collisions[var125 + var136 * var241.wid] & 4 == 0) {
                                if (false) {
                                    if (this._level == null) {
                                        var39 = null;
                                    } else {
                                        var39 = this._level.map;
                                    }
                                    if (var125 >= 0 && var125 < var39.wid && var136 >= 0 && var136 < var39.hei) {
                                        if (var39.collisions[var125 + var136 * var39.wid] & 8 != 0) {
                                            if (var125 < 0 || var125 >= var39.wid || var136 + 1 < 0 || var136 + 1 >= var39.hei || var39.collisions[var125 + (var136 + 1) * var39.wid] & 1 != 0) {
                                                var48 = var125 >= 0 && var125 < var39.wid && var136 - 1 >= 0 && var136 - 1 < var39.hei && var39.collisions[var125 + (var136 - 1) * var39.wid] & 512 != 0;
                                            } else {
                                                var48 = true;
                                            }
                                        } else {
                                            var48 = false;
                                        }
                                    } else {
                                        var48 = false;
                                    }
                                } else {
                                    var48 = false;
                                }
                            } else {
                                var48 = true;
                            }
                        } else {
                            if (false) {
                                if (this._level == null) {
                                    var39 = null;
                                } else {
                                    var39 = this._level.map;
                                }
                                if (var125 >= 0 && var125 < var39.wid && var136 >= 0 && var136 < var39.hei) {
                                    if (var39.collisions[var125 + var136 * var39.wid] & 8 != 0) {
                                        if (var125 < 0 || var125 >= var39.wid || var136 + 1 < 0 || var136 + 1 >= var39.hei || var39.collisions[var125 + (var136 + 1) * var39.wid] & 1 != 0) {
                                            var48 = var125 >= 0 && var125 < var39.wid && var136 - 1 >= 0 && var136 - 1 < var39.hei && var39.collisions[var125 + (var136 - 1) * var39.wid] & 512 != 0;
                                        } else {
                                            var48 = true;
                                        }
                                    } else {
                                        var48 = false;
                                    }
                                } else {
                                    var48 = false;
                                }
                            } else {
                                var48 = false;
                            }
                        }
                        var var49: Bool;
                        if (!var48) {
                            var var332: LevelMap;
                            if (this._level == null) {
                                var332 = null;
                            } else {
                                var332 = this._level.map;
                            }
                            var var334: Int;
                            var334 = cast(null, Int);
                            var var337: Int;
                            var337 = var125 + var136 * var332.wid;
                            if (var337 >= var332.fastSpots.length) {
                                var49 = false;
                            } else {
                                var var342: SpotFlags;
                                var342 = var332.fastSpots[var337];
                                if (var342 != null) {
                                    var var346: Int;
                                    if (var334 > 31) {
                                        var346 = var342.high;
                                    } else {
                                        var346 = var342.low;
                                    }
                                    var49 = var346 & 1 << var334 != 0;
                                } else {
                                    var49 = false;
                                }
                            }
                        } else {
                            var49 = true;
                        }
                        var351 = !var49;
                    } else {
                        var351 = true;
                    }
                    if (var351) {
                        var105 = false;
                    } else {
                        var var354: Int;
                        var354 = var136 - var116;
                        var var355: Int;
                        var355 = var125 - var110;
                        var var357: Int;
                        var357 = (var354 < 0 ? -var354 : var354);
                        var var359: Int;
                        var359 = (var355 < 0 ? -var355 : var355);
                        var var360: Bool;
                        var360 = var357 > var359;
                        if (var357 > var359) {
                            var137 = var116;
                            var33 = var110;
                            var34 = var136;
                            var35 = var125;
                        }
                        if (var34 < var137) {
                            var var361: Int;
                            var361 = var137;
                            var137 = var34;
                            var34 = var361;
                            var var362: Int;
                            var362 = var33;
                            var33 = var35;
                            var35 = var362;
                        }
                        var var363: Int;
                        var363 = var34 - var137;
                        var var364: Int;
                        var364 = var35 - var33;
                        var var366: Int;
                        var366 = Math.floor((var35 - var33 < 0 ? -var364 : var364));
                        var var370: Int;
                        var370 = Math.floor(var363 / 2.0);
                        var var53: Int;
                        var53 = var33;
                        var var54: Int;
                        var54 = (var33 < var35 ? 1 : -1);
                        var var371: Bool;
                        var371 = true;
                        if (var360) {
                            var var56: Int;
                            var56 = var34 + 1;
                            for (var372 in var137...var56) {
                                var var374: LevelMap;
                                if (this._level == null) {
                                    var374 = null;
                                } else {
                                    var374 = this._level.map;
                                }
                                var var407: LevelMap;
                                var var413: Array<Int>;
                                var var414: Int;
                                var var416: Int;
                                var var418: Int;
                                var var62: Bool;
                                if (var53 >= 0 && var53 < var374.wid && var372 >= 0 && var372 < var374.hei) {
                                    var var393: Bool;
                                    if (var53 >= 0 && var53 < var374.wid && var372 >= 0 && var372 < var374.hei) {
                                        var wid2: Int;
                                        wid2 = var374.wid;
                                        var393 = var374.collisions[var53 + var372 * var374.wid] & 1 != 0;
                                    } else {
                                        var393 = true;
                                    }
                                    if (var393) {
                                        var wid3: Int;
                                        wid3 = var374.wid;
                                        if (var374.collisions[var53 + var372 * var374.wid] & 4 == 0) {
                                            if (false) {
                                                if (this._level == null) {
                                                    var407 = null;
                                                } else {
                                                    var407 = this._level.map;
                                                }
                                                if (var53 >= 0 && var53 < var407.wid && var372 >= 0 && var372 < var407.hei) {
                                                    var413 = var407.collisions;
                                                    var414 = var407.wid;
                                                    var416 = var53 + var372 * var414;
                                                    var418 = var413[var416];
                                                    if (var418 & 8 != 0) {
                                                        if (var53 < 0 || var53 >= var407.wid || var372 + 1 < 0 || var372 + 1 >= var407.hei || var407.collisions[var53 + (var372 + 1) * var407.wid] & 1 != 0) {
                                                            var62 = var53 >= 0 && var53 < var407.wid && var372 - 1 >= 0 && var372 - 1 < var407.hei && var407.collisions[var53 + (var372 - 1) * var407.wid] & 512 != 0;
                                                        } else {
                                                            var62 = true;
                                                        }
                                                    } else {
                                                        var62 = false;
                                                    }
                                                } else {
                                                    var62 = false;
                                                }
                                            } else {
                                                var62 = false;
                                            }
                                        } else {
                                            var62 = true;
                                        }
                                    } else {
                                        var62 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (this._level == null) {
                                            var407 = null;
                                        } else {
                                            var407 = this._level.map;
                                        }
                                        if (var53 >= 0 && var53 < var407.wid && var372 >= 0 && var372 < var407.hei) {
                                            var413 = var407.collisions;
                                            var414 = var407.wid;
                                            var416 = var53 + var372 * var414;
                                            var418 = var413[var416];
                                            if (var418 & 8 != 0) {
                                                if (var53 < 0 || var53 >= var407.wid || var372 + 1 < 0 || var372 + 1 >= var407.hei || var407.collisions[var53 + (var372 + 1) * var407.wid] & 1 != 0) {
                                                    var62 = var53 >= 0 && var53 < var407.wid && var372 - 1 >= 0 && var372 - 1 < var407.hei && var407.collisions[var53 + (var372 - 1) * var407.wid] & 512 != 0;
                                                } else {
                                                    var62 = true;
                                                }
                                            } else {
                                                var62 = false;
                                            }
                                        } else {
                                            var62 = false;
                                        }
                                    } else {
                                        var62 = false;
                                    }
                                }
                                var var64: Bool;
                                if (!var62) {
                                    var var461: LevelMap;
                                    if (this._level == null) {
                                        var461 = null;
                                    } else {
                                        var461 = this._level.map;
                                    }
                                    var var463: Int;
                                    var463 = cast(null, Int);
                                    var wid4: Int;
                                    wid4 = var461.wid;
                                    var var466: Int;
                                    var466 = var53 + var372 * var461.wid;
                                    if (var466 >= var461.fastSpots.length) {
                                        var64 = false;
                                    } else {
                                        var fastSpots2: Array<SpotFlags>;
                                        fastSpots2 = cast var461.fastSpots;
                                        var var471: SpotFlags;
                                        var471 = var461.fastSpots[var466];
                                        if (var471 != null) {
                                            var var475: Int;
                                            if (var463 > 31) {
                                                var475 = var471.high;
                                            } else {
                                                var475 = var471.low;
                                            }
                                            var64 = var475 & 1 << var463 != 0;
                                        } else {
                                            var64 = false;
                                        }
                                    }
                                } else {
                                    var64 = true;
                                }
                                if (!var64) {
                                    var371 = false;
                                    break;
                                }
                                var var481: Int;
                                var481 = var370 - var366;
                                var370 = var481;
                                if (var481 < 0) {
                                    var53 += var54;
                                    var370 += var363;
                                }
                            }
                        } else {
                            var var487: Int;
                            var487 = var34 + 1;
                            for (var488 in var137...var487) {
                                var var490: LevelMap;
                                if (this._level == null) {
                                    var490 = null;
                                } else {
                                    var490 = this._level.map;
                                }
                                var var526: LevelMap;
                                var var532: Array<Int>;
                                var var533: Int;
                                var var535: Int;
                                var var537: Int;
                                var var581: Bool;
                                if (var488 >= 0 && var488 < var490.wid && var53 >= 0 && var53 < var490.hei) {
                                    var var512: Bool;
                                    if (var488 >= 0 && var488 < var490.wid && var53 >= 0 && var53 < var490.hei) {
                                        var wid5: Int;
                                        wid5 = var490.wid;
                                        var512 = var490.collisions[var488 + var53 * var490.wid] & 1 != 0;
                                    } else {
                                        var512 = true;
                                    }
                                    if (var512) {
                                        var wid6: Int;
                                        wid6 = var490.wid;
                                        if (var490.collisions[var488 + var53 * var490.wid] & 4 == 0) {
                                            if (false) {
                                                if (this._level == null) {
                                                    var526 = null;
                                                } else {
                                                    var526 = this._level.map;
                                                }
                                                if (var488 >= 0 && var488 < var526.wid && var53 >= 0 && var53 < var526.hei) {
                                                    var532 = var526.collisions;
                                                    var533 = var526.wid;
                                                    var535 = var488 + var53 * var533;
                                                    var537 = var532[var535];
                                                    if (var537 & 8 != 0) {
                                                        if (var488 < 0 || var488 >= var526.wid || var53 + 1 < 0 || var53 + 1 >= var526.hei || var526.collisions[var488 + (var53 + 1) * var526.wid] & 1 != 0) {
                                                            var581 = var488 >= 0 && var488 < var526.wid && var53 - 1 >= 0 && var53 - 1 < var526.hei && var526.collisions[var488 + (var53 - 1) * var526.wid] & 512 != 0;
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
                                        if (var488 >= 0 && var488 < var526.wid && var53 >= 0 && var53 < var526.hei) {
                                            var532 = var526.collisions;
                                            var533 = var526.wid;
                                            var535 = var488 + var53 * var533;
                                            var537 = var532[var535];
                                            if (var537 & 8 != 0) {
                                                if (var488 < 0 || var488 >= var526.wid || var53 + 1 < 0 || var53 + 1 >= var526.hei || var526.collisions[var488 + (var53 + 1) * var526.wid] & 1 != 0) {
                                                    var581 = var488 >= 0 && var488 < var526.wid && var53 - 1 >= 0 && var53 - 1 < var526.hei && var526.collisions[var488 + (var53 - 1) * var526.wid] & 512 != 0;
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
                                var var591: Bool;
                                if (!var581) {
                                    var var583: LevelMap;
                                    if (this._level == null) {
                                        var583 = null;
                                    } else {
                                        var583 = this._level.map;
                                    }
                                    var var585: Int;
                                    var585 = cast(null, Int);
                                    var wid7: Int;
                                    wid7 = var583.wid;
                                    var var588: Int;
                                    var588 = var488 + var53 * var583.wid;
                                    if (var588 >= var583.fastSpots.length) {
                                        var591 = false;
                                    } else {
                                        var fastSpots3: Array<SpotFlags>;
                                        fastSpots3 = cast var583.fastSpots;
                                        var var594: SpotFlags;
                                        var594 = var583.fastSpots[var588];
                                        if (var594 != null) {
                                            var var598: Int;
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
                                var var604: Int;
                                var604 = var370 - var366;
                                var370 = var604;
                                if (var604 < 0) {
                                    var53 += var54;
                                    var370 += var363;
                                }
                            }
                        }
                        var105 = var371;
                    }
                } else {
                    var var608: Int;
                    var608 = var110;
                    var var609: Int;
                    var609 = var116;
                    var var610: Int;
                    var610 = var125;
                    var var611: Int;
                    var611 = var136;
                    var var65: ((Int, Int) -> Bool);
                    if (false) {
                        var65 = this.isPositionEmptyWithoutOneWay;
                    } else {
                        var65 = this.isPositionEmpty;
                    }
                    if (var65(var110, var116) && var65(var125, var136)) {
                        var var615: Int;
                        var615 = var136 - var116;
                        var var616: Int;
                        var616 = var125 - var110;
                        var var618: Int;
                        var618 = (var615 < 0 ? -var615 : var615);
                        var var620: Int;
                        var620 = (var616 < 0 ? -var616 : var616);
                        var var621: Bool;
                        var621 = var618 > var620;
                        if (var618 > var620) {
                            var608 = var116;
                            var609 = var110;
                            var610 = var136;
                            var611 = var125;
                        }
                        if (var610 < var608) {
                            var var622: Int;
                            var622 = var608;
                            var608 = var610;
                            var610 = var622;
                            var var623: Int;
                            var623 = var609;
                            var609 = var611;
                            var611 = var623;
                        }
                        var var624: Int;
                        var624 = var610 - var608;
                        var var625: Int;
                        var625 = var611 - var609;
                        var var629: Int;
                        var629 = Math.floor((var611 - var609 < 0 ? -var625 : var625));
                        var var633: Int;
                        var633 = Math.floor(var624 / 2.0);
                        var var634: Int;
                        var634 = var609;
                        var var635: Int;
                        var635 = (var609 < var611 ? 1 : -1);
                        var var636: Bool;
                        var636 = true;
                        if (var621) {
                            var var639: Int;
                            var639 = var610 + 1;
                            for (var640 in var608...var639) {
                                var var641: Bool;
                                var641 = var65(var634, var640);
                                if (!var641) {
                                    var636 = false;
                                    break;
                                }
                                var var643: Int;
                                var643 = var633 - var629;
                                var633 = var643;
                                if (var643 < 0) {
                                    var634 += var635;
                                    var633 += var624;
                                }
                            }
                        } else {
                            var var649: Int;
                            var649 = var610 + 1;
                            for (var650 in var608...var649) {
                                var var651: Bool;
                                var651 = var65(var650, var634);
                                if (!var651) {
                                    var636 = false;
                                    break;
                                }
                                var var653: Int;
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
        var var691: Bool;
        if (var105) {
            var gameHero2: en.Hero = this._level.game.hero;
            var var661: Float;
            if (gameHero2 == null) {
                var661 = 99999.0;
            } else {
                if (gameHero2 == null) {
                    var28 = 99999.0;
                } else {
                    var var672: Float;
                    var672 = this.cx + this.xr - (gameHero2.cx + gameHero2.xr);
                    var var685: Float;
                    var685 = this.cy + this.yr - 0.020833333333333332 * this.hei - (gameHero2.cy + gameHero2.yr - 0.020833333333333332 * gameHero2.hei);
                    var28 = var672 * var672 + var685 * var685;
                }
                var661 = Math.sqrt(var28);
            }
            var691 = var661 <= 8.0;
        } else {
            var691 = false;
        }
        var var757: Bool;
        if (var691) {
            var gameHero3: en.Hero = this._level.game.hero;
            if (gameHero3._level != null) {
                var var697: LevelMap;
                if (gameHero3._level == null) {
                    var697 = null;
                } else {
                    var697 = gameHero3._level.map;
                }
                if (var697 != null) {
                    var var700: LevelMap;
                    if (gameHero3._level == null) {
                        var700 = null;
                    } else {
                        var700 = gameHero3._level.map;
                    }
                    var cx3: Int;
                    cx3 = gameHero3.cx;
                    var var705: Int;
                    var705 = gameHero3.cy + 1;
                    var var737: LevelMap;
                    var var739: Int;
                    var var740: Int;
                    if (cx3 < 0 || cx3 >= var700.wid || var705 < 0 || var705 >= var700.hei || var700.collisions[cx3 + var705 * var700.wid] & 1 != 0) {
                        var yr2: Float;
                        yr2 = gameHero3.yr;
                        var var725: LevelMap;
                        if (gameHero3._level == null) {
                            var725 = null;
                        } else {
                            var725 = gameHero3._level.map;
                        }
                        var28 = var725.getGroundYr(gameHero3.cx, gameHero3.cy, gameHero3.xr, gameHero3.yr);
                        if (yr2 >= var28 && gameHero3.dy == 0.0) {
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
        var gameHero4: en.Hero = this._level.game.hero;
        var var771: Float;
        if (gameHero4 == null) {
            var771 = 99999.0;
        } else {
            var var781: Float = this.cx + this.xr - (gameHero4.cx + gameHero4.xr);
            var var795: Float = this.cy + this.yr - 0.020833333333333332 * this.hei - (gameHero4.cy + gameHero4.yr - 0.020833333333333332 * gameHero4.hei);
            var771 = var781 * var781 + var795 * var795;
        }
        var var846: Bool;
        if (var771 <= 169.0) {
            var gameHero5: en.Hero = this._level.game.hero;
            var var830: Bool;
            if (!Std.is(gameHero5, en.inter.Door) && !Std.is(gameHero5, en.active.EtheralDoorSocle)) {
                var830 = false;
            } else {
                var var810: LevelMap;
                if (this._level == null) {
                    var810 = null;
                } else {
                    var810 = this._level.map;
                }
                var cx4: Int;
                cx4 = gameHero5.cx;
                var cy3: Int;
                cy3 = gameHero5.cy;
                var830 = cx4 < 0 || cx4 >= var810.wid || cy3 < 0 || cy3 >= var810.hei || var810.collisions[cx4 + cy3 * var810.wid] & 1 != 0;
            }
            if (var830) {
                var846 = super.sightCheckCase(gameHero5.cx - 1, gameHero5.cy, false, null) || super.sightCheckCase(gameHero5.cx + 1, gameHero5.cy, false, null);
            } else {
                var var855: Int;
                var855 = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                var var868: Int;
                var868 = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                var var877: Int;
                var877 = Std.int((gameHero5.cx + gameHero5.xr) * 24.0 / 24.0);
                var var890: Int;
                var890 = Std.int(((gameHero5.cy + gameHero5.yr) * 24.0 - gameHero5.hei * 0.5) / 24.0);
                if (null != null) {
                    var var891: Int;
                    var891 = var855;
                    var var892: Int;
                    var892 = var868;
                    var var893: Int;
                    var893 = var877;
                    var var894: Int;
                    var894 = var890;
                    var var896: LevelMap;
                    if (this._level == null) {
                        var896 = null;
                    } else {
                        var896 = this._level.map;
                    }
                    var var932: LevelMap;
                    var var987: Bool;
                    if (var855 >= 0 && var855 < var896.wid && var868 >= 0 && var868 < var896.hei) {
                        if (var855 < 0 || var855 >= var896.wid || var868 < 0 || var868 >= var896.hei || var896.collisions[var855 + var868 * var896.wid] & 1 != 0 && var896.collisions[var855 + var868 * var896.wid] & 4 == 0) {
                            if (false) {
                                if (this._level == null) {
                                    var932 = null;
                                } else {
                                    var932 = this._level.map;
                                }
                                if (var855 >= 0 && var855 < var932.wid && var868 >= 0 && var868 < var932.hei) {
                                    if (var932.collisions[var855 + var868 * var932.wid] & 8 != 0) {
                                        if (var855 < 0 || var855 >= var932.wid || var868 + 1 < 0 || var868 + 1 >= var932.hei || var932.collisions[var855 + (var868 + 1) * var932.wid] & 1 != 0) {
                                            var987 = var855 >= 0 && var855 < var932.wid && var868 - 1 >= 0 && var868 - 1 < var932.hei && var932.collisions[var855 + (var868 - 1) * var932.wid] & 512 != 0;
                                        } else {
                                            var987 = true;
                                        }
                                    } else {
                                        var987 = false;
                                    }
                                } else {
                                    var987 = false;
                                }
                            } else {
                                var987 = false;
                            }
                        } else {
                            var987 = true;
                        }
                    } else {
                        if (false) {
                            if (this._level == null) {
                                var932 = null;
                            } else {
                                var932 = this._level.map;
                            }
                            if (var855 >= 0 && var855 < var932.wid && var868 >= 0 && var868 < var932.hei) {
                                if (var932.collisions[var855 + var868 * var932.wid] & 8 != 0) {
                                    if (var855 < 0 || var855 >= var932.wid || var868 + 1 < 0 || var868 + 1 >= var932.hei || var932.collisions[var855 + (var868 + 1) * var932.wid] & 1 != 0) {
                                        var987 = var855 >= 0 && var855 < var932.wid && var868 - 1 >= 0 && var868 - 1 < var932.hei && var932.collisions[var855 + (var868 - 1) * var932.wid] & 512 != 0;
                                    } else {
                                        var987 = true;
                                    }
                                } else {
                                    var987 = false;
                                }
                            } else {
                                var987 = false;
                            }
                        } else {
                            var987 = false;
                        }
                    }
                    var var997: Bool;
                    if (!var987) {
                        var var989: LevelMap;
                        if (this._level == null) {
                            var989 = null;
                        } else {
                            var989 = this._level.map;
                        }
                        var var991: Int;
                        var991 = cast(null, Int);
                        var var994: Int;
                        var994 = var855 + var868 * var989.wid;
                        if (var994 >= var989.fastSpots.length) {
                            var997 = false;
                        } else {
                            var var1000: SpotFlags;
                            var1000 = var989.fastSpots[var994];
                            if (var1000 != null) {
                                var var1004: Int;
                                if (var991 > 31) {
                                    var1004 = var1000.high;
                                } else {
                                    var1004 = var1000.low;
                                }
                                var997 = var1004 & 1 << var991 != 0;
                            } else {
                                var997 = false;
                            }
                        }
                    } else {
                        var997 = true;
                    }
                    var var1123: Bool;
                    if (var997) {
                        var var1010: LevelMap;
                        if (this._level == null) {
                            var1010 = null;
                        } else {
                            var1010 = this._level.map;
                        }
                        var var1046: LevelMap;
                        var var1101: Bool;
                        if (var877 >= 0 && var877 < var1010.wid && var890 >= 0 && var890 < var1010.hei) {
                            if (var877 < 0 || var877 >= var1010.wid || var890 < 0 || var890 >= var1010.hei || var1010.collisions[var877 + var890 * var1010.wid] & 1 != 0 && var1010.collisions[var877 + var890 * var1010.wid] & 4 == 0) {
                                if (false) {
                                    if (this._level == null) {
                                        var1046 = null;
                                    } else {
                                        var1046 = this._level.map;
                                    }
                                    if (var877 >= 0 && var877 < var1046.wid && var890 >= 0 && var890 < var1046.hei) {
                                        if (var1046.collisions[var877 + var890 * var1046.wid] & 8 != 0) {
                                            if (var877 < 0 || var877 >= var1046.wid || var890 + 1 < 0 || var890 + 1 >= var1046.hei || var1046.collisions[var877 + (var890 + 1) * var1046.wid] & 1 != 0) {
                                                var1101 = var877 >= 0 && var877 < var1046.wid && var890 - 1 >= 0 && var890 - 1 < var1046.hei && var1046.collisions[var877 + (var890 - 1) * var1046.wid] & 512 != 0;
                                            } else {
                                                var1101 = true;
                                            }
                                        } else {
                                            var1101 = false;
                                        }
                                    } else {
                                        var1101 = false;
                                    }
                                } else {
                                    var1101 = false;
                                }
                            } else {
                                var1101 = true;
                            }
                        } else {
                            if (false) {
                                if (this._level == null) {
                                    var1046 = null;
                                } else {
                                    var1046 = this._level.map;
                                }
                                if (var877 >= 0 && var877 < var1046.wid && var890 >= 0 && var890 < var1046.hei) {
                                    if (var1046.collisions[var877 + var890 * var1046.wid] & 8 != 0) {
                                        if (var877 < 0 || var877 >= var1046.wid || var890 + 1 < 0 || var890 + 1 >= var1046.hei || var1046.collisions[var877 + (var890 + 1) * var1046.wid] & 1 != 0) {
                                            var1101 = var877 >= 0 && var877 < var1046.wid && var890 - 1 >= 0 && var890 - 1 < var1046.hei && var1046.collisions[var877 + (var890 - 1) * var1046.wid] & 512 != 0;
                                        } else {
                                            var1101 = true;
                                        }
                                    } else {
                                        var1101 = false;
                                    }
                                } else {
                                    var1101 = false;
                                }
                            } else {
                                var1101 = false;
                            }
                        }
                        var var1111: Bool;
                        if (!var1101) {
                            var var1103: LevelMap;
                            if (this._level == null) {
                                var1103 = null;
                            } else {
                                var1103 = this._level.map;
                            }
                            var var1105: Int;
                            var1105 = cast(null, Int);
                            var var1108: Int;
                            var1108 = var877 + var890 * var1103.wid;
                            if (var1108 >= var1103.fastSpots.length) {
                                var1111 = false;
                            } else {
                                var var1114: SpotFlags;
                                var1114 = var1103.fastSpots[var1108];
                                if (var1114 != null) {
                                    var var1118: Int;
                                    if (var1105 > 31) {
                                        var1118 = var1114.high;
                                    } else {
                                        var1118 = var1114.low;
                                    }
                                    var1111 = var1118 & 1 << var1105 != 0;
                                } else {
                                    var1111 = false;
                                }
                            }
                        } else {
                            var1111 = true;
                        }
                        var1123 = !var1111;
                    } else {
                        var1123 = true;
                    }
                    if (var1123) {
                        var846 = false;
                    } else {
                        var var1126: Int;
                        var1126 = var890 - var868;
                        var var1127: Int;
                        var1127 = var877 - var855;
                        var var1129: Int;
                        var1129 = (var1126 < 0 ? -var1126 : var1126);
                        var var1131: Int;
                        var1131 = (var1127 < 0 ? -var1127 : var1127);
                        var var1132: Bool;
                        var1132 = var1129 > var1131;
                        if (var1129 > var1131) {
                            var891 = var868;
                            var892 = var855;
                            var893 = var890;
                            var894 = var877;
                        }
                        if (var893 < var891) {
                            var var1133: Int;
                            var1133 = var891;
                            var891 = var893;
                            var893 = var1133;
                            var var1134: Int;
                            var1134 = var892;
                            var892 = var894;
                            var894 = var1134;
                        }
                        var var1135: Int;
                        var1135 = var893 - var891;
                        var var1136: Int;
                        var1136 = var894 - var892;
                        var var1140: Int;
                        var1140 = Math.floor((var894 - var892 < 0 ? -var1136 : var1136));
                        var var1144: Int;
                        var1144 = Math.floor(var1135 / 2.0);
                        var var1145: Int;
                        var1145 = var892;
                        var var1146: Int;
                        var1146 = (var892 < var894 ? 1 : -1);
                        var var1147: Bool;
                        var1147 = true;
                        if (var1132) {
                            var var1150: Int;
                            var1150 = var893 + 1;
                            for (var1151 in var891...var1150) {
                                var var1153: LevelMap;
                                if (this._level == null) {
                                    var1153 = null;
                                } else {
                                    var1153 = this._level.map;
                                }
                                var var1189: LevelMap;
                                var var1195: Array<Int>;
                                var var1196: Int;
                                var var1198: Int;
                                var var1200: Int;
                                var var72: Bool;
                                if (var1145 >= 0 && var1145 < var1153.wid && var1151 >= 0 && var1151 < var1153.hei) {
                                    var var1175: Bool;
                                    if (var1145 >= 0 && var1145 < var1153.wid && var1151 >= 0 && var1151 < var1153.hei) {
                                        var wid8: Int;
                                        wid8 = var1153.wid;
                                        var1175 = var1153.collisions[var1145 + var1151 * var1153.wid] & 1 != 0;
                                    } else {
                                        var1175 = true;
                                    }
                                    if (var1175) {
                                        var wid9: Int;
                                        wid9 = var1153.wid;
                                        if (var1153.collisions[var1145 + var1151 * var1153.wid] & 4 == 0) {
                                            if (false) {
                                                if (this._level == null) {
                                                    var1189 = null;
                                                } else {
                                                    var1189 = this._level.map;
                                                }
                                                if (var1145 >= 0 && var1145 < var1189.wid && var1151 >= 0 && var1151 < var1189.hei) {
                                                    var1195 = var1189.collisions;
                                                    var1196 = var1189.wid;
                                                    var1198 = var1145 + var1151 * var1196;
                                                    var1200 = var1195[var1198];
                                                    if (var1200 & 8 != 0) {
                                                        if (var1145 < 0 || var1145 >= var1189.wid || var1151 + 1 < 0 || var1151 + 1 >= var1189.hei || var1189.collisions[var1145 + (var1151 + 1) * var1189.wid] & 1 != 0) {
                                                            var72 = var1145 >= 0 && var1145 < var1189.wid && var1151 - 1 >= 0 && var1151 - 1 < var1189.hei && var1189.collisions[var1145 + (var1151 - 1) * var1189.wid] & 512 != 0;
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
                                            var1189 = null;
                                        } else {
                                            var1189 = this._level.map;
                                        }
                                        if (var1145 >= 0 && var1145 < var1189.wid && var1151 >= 0 && var1151 < var1189.hei) {
                                            var1195 = var1189.collisions;
                                            var1196 = var1189.wid;
                                            var1198 = var1145 + var1151 * var1196;
                                            var1200 = var1195[var1198];
                                            if (var1200 & 8 != 0) {
                                                if (var1145 < 0 || var1145 >= var1189.wid || var1151 + 1 < 0 || var1151 + 1 >= var1189.hei || var1189.collisions[var1145 + (var1151 + 1) * var1189.wid] & 1 != 0) {
                                                    var72 = var1145 >= 0 && var1145 < var1189.wid && var1151 - 1 >= 0 && var1151 - 1 < var1189.hei && var1189.collisions[var1145 + (var1151 - 1) * var1189.wid] & 512 != 0;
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
                                var var73: Bool;
                                if (!var72) {
                                    var var1245: LevelMap;
                                    if (this._level == null) {
                                        var1245 = null;
                                    } else {
                                        var1245 = this._level.map;
                                    }
                                    var var1247: Int;
                                    var1247 = cast(null, Int);
                                    var wid10: Int;
                                    wid10 = var1245.wid;
                                    var var1250: Int;
                                    var1250 = var1145 + var1151 * var1245.wid;
                                    if (var1250 >= var1245.fastSpots.length) {
                                        var73 = false;
                                    } else {
                                        var fastSpots4: Array<SpotFlags>;
                                        fastSpots4 = cast var1245.fastSpots;
                                        var var1255: SpotFlags;
                                        var1255 = var1245.fastSpots[var1250];
                                        if (var1255 != null) {
                                            var var1259: Int;
                                            if (var1247 > 31) {
                                                var1259 = var1255.high;
                                            } else {
                                                var1259 = var1255.low;
                                            }
                                            var73 = var1259 & 1 << var1247 != 0;
                                        } else {
                                            var73 = false;
                                        }
                                    }
                                } else {
                                    var73 = true;
                                }
                                if (!var73) {
                                    var1147 = false;
                                    break;
                                }
                                var var1265: Int;
                                var1265 = var1144 - var1140;
                                var1144 = var1265;
                                if (var1265 < 0) {
                                    var1145 += var1146;
                                    var1144 += var1135;
                                }
                            }
                        } else {
                            var var1271: Int;
                            var1271 = var893 + 1;
                            for (var1272 in var891...var1271) {
                                var var1274: LevelMap;
                                if (this._level == null) {
                                    var1274 = null;
                                } else {
                                    var1274 = this._level.map;
                                }
                                var var1310: LevelMap;
                                var var1316: Array<Int>;
                                var var1317: Int;
                                var var1319: Int;
                                var var1321: Int;
                                var var1365: Bool;
                                if (var1272 >= 0 && var1272 < var1274.wid && var1145 >= 0 && var1145 < var1274.hei) {
                                    var var1296: Bool;
                                    if (var1272 >= 0 && var1272 < var1274.wid && var1145 >= 0 && var1145 < var1274.hei) {
                                        var wid11: Int;
                                        wid11 = var1274.wid;
                                        var1296 = var1274.collisions[var1272 + var1145 * var1274.wid] & 1 != 0;
                                    } else {
                                        var1296 = true;
                                    }
                                    if (var1296) {
                                        var wid12: Int;
                                        wid12 = var1274.wid;
                                        if (var1274.collisions[var1272 + var1145 * var1274.wid] & 4 == 0) {
                                            if (false) {
                                                if (this._level == null) {
                                                    var1310 = null;
                                                } else {
                                                    var1310 = this._level.map;
                                                }
                                                if (var1272 >= 0 && var1272 < var1310.wid && var1145 >= 0 && var1145 < var1310.hei) {
                                                    var1316 = var1310.collisions;
                                                    var1317 = var1310.wid;
                                                    var1319 = var1272 + var1145 * var1317;
                                                    var1321 = var1316[var1319];
                                                    if (var1321 & 8 != 0) {
                                                        if (var1272 < 0 || var1272 >= var1310.wid || var1145 + 1 < 0 || var1145 + 1 >= var1310.hei || var1310.collisions[var1272 + (var1145 + 1) * var1310.wid] & 1 != 0) {
                                                            var1365 = var1272 >= 0 && var1272 < var1310.wid && var1145 - 1 >= 0 && var1145 - 1 < var1310.hei && var1310.collisions[var1272 + (var1145 - 1) * var1310.wid] & 512 != 0;
                                                        } else {
                                                            var1365 = true;
                                                        }
                                                    } else {
                                                        var1365 = false;
                                                    }
                                                } else {
                                                    var1365 = false;
                                                }
                                            } else {
                                                var1365 = false;
                                            }
                                        } else {
                                            var1365 = true;
                                        }
                                    } else {
                                        var1365 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (this._level == null) {
                                            var1310 = null;
                                        } else {
                                            var1310 = this._level.map;
                                        }
                                        if (var1272 >= 0 && var1272 < var1310.wid && var1145 >= 0 && var1145 < var1310.hei) {
                                            var1316 = var1310.collisions;
                                            var1317 = var1310.wid;
                                            var1319 = var1272 + var1145 * var1317;
                                            var1321 = var1316[var1319];
                                            if (var1321 & 8 != 0) {
                                                if (var1272 < 0 || var1272 >= var1310.wid || var1145 + 1 < 0 || var1145 + 1 >= var1310.hei || var1310.collisions[var1272 + (var1145 + 1) * var1310.wid] & 1 != 0) {
                                                    var1365 = var1272 >= 0 && var1272 < var1310.wid && var1145 - 1 >= 0 && var1145 - 1 < var1310.hei && var1310.collisions[var1272 + (var1145 - 1) * var1310.wid] & 512 != 0;
                                                } else {
                                                    var1365 = true;
                                                }
                                            } else {
                                                var1365 = false;
                                            }
                                        } else {
                                            var1365 = false;
                                        }
                                    } else {
                                        var1365 = false;
                                    }
                                }
                                var var1375: Bool;
                                if (!var1365) {
                                    var var1367: LevelMap;
                                    if (this._level == null) {
                                        var1367 = null;
                                    } else {
                                        var1367 = this._level.map;
                                    }
                                    var var1369: Int;
                                    var1369 = cast(null, Int);
                                    var wid13: Int;
                                    wid13 = var1367.wid;
                                    var var1372: Int;
                                    var1372 = var1272 + var1145 * var1367.wid;
                                    if (var1372 >= var1367.fastSpots.length) {
                                        var1375 = false;
                                    } else {
                                        var fastSpots5: Array<SpotFlags>;
                                        fastSpots5 = cast var1367.fastSpots;
                                        var var1378: SpotFlags;
                                        var1378 = var1367.fastSpots[var1372];
                                        if (var1378 != null) {
                                            var var1382: Int;
                                            if (var1369 > 31) {
                                                var1382 = var1378.high;
                                            } else {
                                                var1382 = var1378.low;
                                            }
                                            var1375 = var1382 & 1 << var1369 != 0;
                                        } else {
                                            var1375 = false;
                                        }
                                    }
                                } else {
                                    var1375 = true;
                                }
                                if (!var1375) {
                                    var1147 = false;
                                    break;
                                }
                                var var1388: Int;
                                var1388 = var1144 - var1140;
                                var1144 = var1388;
                                if (var1388 < 0) {
                                    var1145 += var1146;
                                    var1144 += var1135;
                                }
                            }
                        }
                        var846 = var1147;
                    }
                } else {
                    var var1392: Int;
                    var1392 = var855;
                    var var1393: Int;
                    var1393 = var868;
                    var var1394: Int;
                    var1394 = var877;
                    var var1395: Int;
                    var1395 = var890;
                    var var1396: ((Int, Int) -> Bool);
                    if (false) {
                        var1396 = this.isPositionEmptyWithoutOneWay;
                    } else {
                        var1396 = this.isPositionEmpty;
                    }
                    if (var1396(var855, var868) && var1396(var877, var890)) {
                        var var1400: Int;
                        var1400 = var890 - var868;
                        var var1401: Int;
                        var1401 = var877 - var855;
                        var var1403: Int;
                        var1403 = (var1400 < 0 ? -var1400 : var1400);
                        var var1405: Int;
                        var1405 = (var1401 < 0 ? -var1401 : var1401);
                        var var1406: Bool;
                        var1406 = var1403 > var1405;
                        if (var1403 > var1405) {
                            var1392 = var868;
                            var1393 = var855;
                            var1394 = var890;
                            var1395 = var877;
                        }
                        if (var1394 < var1392) {
                            var var1407: Int;
                            var1407 = var1392;
                            var1392 = var1394;
                            var1394 = var1407;
                            var var1408: Int;
                            var1408 = var1393;
                            var1393 = var1395;
                            var1395 = var1408;
                        }
                        var var1409: Int;
                        var1409 = var1394 - var1392;
                        var var1410: Int;
                        var1410 = var1395 - var1393;
                        var var1414: Int;
                        var1414 = Math.floor((var1395 - var1393 < 0 ? -var1410 : var1410));
                        var var1418: Int;
                        var1418 = Math.floor(var1409 / 2.0);
                        var var1419: Int;
                        var1419 = var1393;
                        var var1420: Int;
                        var1420 = (var1393 < var1395 ? 1 : -1);
                        var var1421: Bool;
                        var1421 = true;
                        if (var1406) {
                            var var1424: Int;
                            var1424 = var1394 + 1;
                            for (var1425 in var1392...var1424) {
                                var var1426: Bool;
                                var1426 = var1396(var1419, var1425);
                                if (!var1426) {
                                    var1421 = false;
                                    break;
                                }
                                var var1428: Int;
                                var1428 = var1418 - var1414;
                                var1418 = var1428;
                                if (var1428 < 0) {
                                    var1419 += var1420;
                                    var1418 += var1409;
                                }
                            }
                        } else {
                            var var1434: Int;
                            var1434 = var1394 + 1;
                            for (var1435 in var1392...var1434) {
                                var var1436: Bool;
                                var1436 = var1396(var1435, var1419);
                                if (!var1436) {
                                    var1421 = false;
                                    break;
                                }
                                var var1438: Int;
                                var1438 = var1418 - var1414;
                                var1418 = var1438;
                                if (var1438 < 0) {
                                    var1419 += var1420;
                                    var1418 += var1409;
                                }
                            }
                        }
                        var846 = var1421;
                    } else {
                        var846 = false;
                    }
                }
            }
        } else {
            var846 = false;
        }
        if (var846) {
            this.headLookAt(this._level.game.hero, null);
        }
    }

    public override function getCLID(): Int {
        return en.inter.npc.SmallBlacksmith.__clid;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.headFlip = false;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.npc.SmallBlacksmith.__eclids;
    }
}
