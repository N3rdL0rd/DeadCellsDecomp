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
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_boy1.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_boy2.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_boy3.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_boy4.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_boy5.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_boy6.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_boy7.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_boy8.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.shuffle();
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        super.onActivate(by, lp);
        var var6: User = (this._level == null ? null : this._level.game.user);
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
                var var27: LevelMap = (this._level == null ? null : this._level.map);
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
        if (!this.cd.fastCheck.exists(1019215872) && this.progress == 0) {
            var gameHero: en.Hero = this._level.game.hero;
            var var17: Bool;
            var rtFlag0:Bool = false;
            var rtLimit0:Null<Int> = null;
            var rtOwner0:Entity = this;
            if (Std.is(gameHero, en.inter.Door) || Std.is(gameHero, en.active.EtheralDoorSocle)) {
                var var16: LevelMap = (this._level == null ? null : this._level.map);
                var cx2: Int = gameHero.cx;
                var cy2: Int = gameHero.cy;
                var17 = var16.hasColl(cx2, cy2);
            } else {
                var17 = false;
            }
            if (var17) {
                var105 = super.sightCheckCase(gameHero.cx - 1, gameHero.cy, (null : Null<Int>)) || super.sightCheckCase(gameHero.cx + 1, gameHero.cy, (null : Null<Int>));
            } else {
                var var110: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                var sightY = ((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0;
                var var116: Int = Std.int(sightY);
                var var125: Int = Std.int((gameHero.cx + gameHero.xr) * 24.0 / 24.0);
                var var136: Int = Std.int(((gameHero.cy + gameHero.yr) * 24.0 - gameHero.hei * 0.5) / 24.0);
                if (rtLimit0 != null) {
                    var var137: Int = var110;
                    var var33: Int = var116;
                    var var34: Int = var125;
                    var var35: Int = var136;
                    var var139: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                    var var20: LevelMap;
                    var var41: Bool;
                    if (!(var110 >= 0 && var110 < var139.wid && var116 >= 0 && var116 < var139.hei) || var139.hasColl(var110, var116) && var139.collisions[var110 + var116 * var139.wid] & 4 == 0) {
                        if (rtFlag0) {
                            if ((this : Entity)._level == null) {
                                var20 = null;
                            } else {
                                var20 = (this : Entity)._level.map;
                            }
                            if (var110 >= 0 && var110 < var20.wid && var116 >= 0 && var116 < var20.hei) {
                                if (var20.collisions[var110 + var116 * var20.wid] & 8 != 0) {
                                    if (var20.hasColl(var110, var116 + 1)) {
                                        var rtIndex = var116 - 1;
                                        var41 = var110 >= 0 && var110 < var20.wid && rtIndex >= 0 && rtIndex < var20.hei && var20.collisions[var110 + (rtIndex) * var20.wid] & 512 != 0;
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
                    var var44: Bool;
                    if (!var41) {
                        var var225: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                        var var227: Int = cast(rtLimit0, Int);
                        var var230: Int = var110 + var116 * var225.wid;
                        if (var230 >= var225.fastSpots.length) {
                            var44 = false;
                        } else {
                            var var45: SpotFlags = var225.fastSpots[var230];
                            if (var45 != null && (var227 > 31 ? var45.high : var45.low) & 1 << var227 != 0) { var44 = true; } else { var44 = false; }
                        }
                    } else {
                        var44 = true;
                    }
                    var var351: Bool;
                    if (var44) {
                        var var241: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                        var var39: LevelMap;
                        var var48: Bool;
                        if (!(var125 >= 0 && var125 < var241.wid && var136 >= 0 && var136 < var241.hei) || var241.hasColl(var125, var136) && var241.collisions[var125 + var136 * var241.wid] & 4 == 0) {
                            if (rtFlag0) {
                                if ((this : Entity)._level == null) {
                                    var39 = null;
                                } else {
                                    var39 = (this : Entity)._level.map;
                                }
                                if (var125 >= 0 && var125 < var39.wid && var136 >= 0 && var136 < var39.hei) {
                                    if (var39.collisions[var125 + var136 * var39.wid] & 8 != 0) {
                                        if (var39.hasColl(var125, var136 + 1)) {
                                            var rtIndex = var136 - 1;
                                            var48 = var125 >= 0 && var125 < var39.wid && rtIndex >= 0 && rtIndex < var39.hei && var39.collisions[var125 + (rtIndex) * var39.wid] & 512 != 0;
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
                        var var49: Bool;
                        if (!var48) {
                            var var332: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                            var var334: Int = cast(rtLimit0, Int);
                            var var337: Int = var125 + var136 * var332.wid;
                            if (var337 >= var332.fastSpots.length) {
                                var49 = false;
                            } else {
                                var var342: SpotFlags = var332.fastSpots[var337];
                                if (var342 != null && (var334 > 31 ? var342.high : var342.low) & 1 << var334 != 0) { var49 = true; } else { var49 = false; }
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
                        var var354: Int = var136 - var116;
                        var var355: Int = var125 - var110;
                        var var357: Int = (var354 < 0 ? -var354 : var354);
                        var var359: Int = (var355 < 0 ? -var355 : var355);
                        var var360: Bool = var357 > var359;
                        if (var360) {
                            var137 = var116;
                            var33 = var110;
                            var34 = var136;
                            var35 = var125;
                        }
                        if (var34 < var137) {
                            var var361: Int = var137;
                            var137 = var34;
                            var34 = var361;
                            var var362: Int = var33;
                            var33 = var35;
                            var35 = var362;
                        }
                        var var363: Int = var34 - var137;
                        var var364: Int = var35 - var33;
                        var var366T: Int = (var364 < 0 ? -var364 : var364);
                        var var366: Int = Math.floor(var366T);
                        var var370: Int = Math.floor(var363 / 2.0);
                        var var53: Int = var33;
                        var var54: Int = (var33 < var35 ? 1 : -1);
                        var var371: Bool = true;
                        if (var360) {
                            for (var372 in var137...(var34 + 1)) {
                                var var374: LevelMap = (rtOwner0._level == null ? null : rtOwner0._level.map);
                                var var413: Array<Int>;
                                var var62: Bool;
                                if (!(var53 >= 0 && var53 < var374.wid && var372 >= 0 && var372 < var374.hei) || (var53 >= 0 && var53 < var374.wid && var372 >= 0 && var372 < var374.hei ? var374.collisions[var53 + var372 * var374.wid] & 1 != 0 : true) && var374.collisions[var53 + var372 * var374.wid] & 4 == 0) {
                                    if (rtFlag0) {
                                        var var407: LevelMap = (rtOwner0._level == null ? null : rtOwner0._level.map);
                                        if (var53 >= 0 && var53 < var407.wid && var372 >= 0 && var372 < var407.hei) {
                                            var var418: Int = var407.collisions[var53 + var372 * var407.wid];
                                            if (var418 & 8 != 0) {
                                                if (var407.hasColl(var53, var372 + 1)) {
                                                    var rtIndex = var372 - 1;
                                                    var62 = var53 >= 0 && var53 < var407.wid && rtIndex >= 0 && rtIndex < var407.hei && var407.collisions[var53 + (rtIndex) * var407.wid] & 512 != 0;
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
                                var var64: Bool;
                                if (!var62) {
                                    var var461: LevelMap = (rtOwner0._level == null ? null : rtOwner0._level.map);
                                    var var463: Int = cast(rtLimit0, Int);
                                    var var466: Int = var53 + var372 * var461.wid;
                                    if (var466 >= var461.fastSpots.length) {
                                        var64 = false;
                                    } else {
                                        var fastSpots2: Array<SpotFlags>;
                                        var var471: SpotFlags = var461.fastSpots[var466];
                                        if (var471 != null && (var463 > 31 ? var471.high : var471.low) & 1 << var463 != 0) { var64 = true; } else { var64 = false; }
                                    }
                                } else {
                                    var64 = true;
                                }
                                if (!var64) {
                                    var371 = false;
                                    break;
                                }
                                var370 -= var366;
                                if (var370 < 0) {
                                    var53 += var54;
                                    var370 += var363;
                                }
                            }
                        } else {
                            for (var488 in var137...(var34 + 1)) {
                                var var490: LevelMap = (rtOwner0._level == null ? null : rtOwner0._level.map);
                                var var532: Array<Int>;
                                var var581: Bool;
                                if (!(var488 >= 0 && var488 < var490.wid && var53 >= 0 && var53 < var490.hei) || (var488 >= 0 && var488 < var490.wid && var53 >= 0 && var53 < var490.hei ? var490.collisions[var488 + var53 * var490.wid] & 1 != 0 : true) && var490.collisions[var488 + var53 * var490.wid] & 4 == 0) {
                                    if (rtFlag0) {
                                        var var526: LevelMap = (rtOwner0._level == null ? null : rtOwner0._level.map);
                                        if (var488 >= 0 && var488 < var526.wid && var53 >= 0 && var53 < var526.hei) {
                                            var var537: Int = var526.collisions[var488 + var53 * var526.wid];
                                            if (var537 & 8 != 0) {
                                                if (var526.hasColl(var488, var53 + 1)) {
                                                    var rtIndex = var53 - 1;
                                                    var581 = var488 >= 0 && var488 < var526.wid && rtIndex >= 0 && rtIndex < var526.hei && var526.collisions[var488 + (rtIndex) * var526.wid] & 512 != 0;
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
                                var var591: Bool;
                                if (!var581) {
                                    var var583: LevelMap = (rtOwner0._level == null ? null : rtOwner0._level.map);
                                    var var585: Int = cast(rtLimit0, Int);
                                    var var588: Int = var488 + var53 * var583.wid;
                                    if (var588 >= var583.fastSpots.length) {
                                        var591 = false;
                                    } else {
                                        var fastSpots3: Array<SpotFlags>;
                                        var var594: SpotFlags = var583.fastSpots[var588];
                                        if (var594 != null && (var585 > 31 ? var594.high : var594.low) & 1 << var585 != 0) { var591 = true; } else { var591 = false; }
                                    }
                                } else {
                                    var591 = true;
                                }
                                if (!var591) {
                                    var371 = false;
                                    break;
                                }
                                var370 -= var366;
                                if (var370 < 0) {
                                    var53 += var54;
                                    var370 += var363;
                                }
                            }
                        }
                        var105 = var371;
                    }
                } else {
                    var var608: Int = var110;
                    var var609: Int = var116;
                    var var610: Int = var125;
                    var var611: Int = var136;
                    var var65: ((Int, Int) -> Bool) = (rtFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                    if (!(var65(var110, var116) && var65(var125, var136))) {
                        var105 = false;
                    } else {
                        var var615: Int = var136 - var116;
                        var var616: Int = var125 - var110;
                        var var618: Int = (var615 < 0 ? -var615 : var615);
                        var var620: Int = (var616 < 0 ? -var616 : var616);
                        var var621: Bool = var618 > var620;
                        if (var621) {
                            var608 = var116;
                            var609 = var110;
                            var610 = var136;
                            var611 = var125;
                        }
                        if (var610 < var608) {
                            var var622: Int = var608;
                            var608 = var610;
                            var610 = var622;
                            var var623: Int = var609;
                            var609 = var611;
                            var611 = var623;
                        }
                        var var624: Int = var610 - var608;
                        var var625: Int = var611 - var609;
                        var var629T: Int = (var625 < 0 ? -var625 : var625);
                        var var629: Int = Math.floor(var629T);
                        var var633: Int = Math.floor(var624 / 2.0);
                        var var634: Int = var609;
                        var var635: Int = (var609 < var611 ? 1 : -1);
                        var var636: Bool = true;
                        if (var621) {
                            for (var640 in var608...(var610 + 1)) {
                                var var641: Bool = var65(var634, var640);
                                if (!var641) {
                                    var636 = false;
                                    break;
                                }
                                var633 -= var629;
                                if (var633 < 0) {
                                    var634 += var635;
                                    var633 += var624;
                                }
                            }
                        } else {
                            for (var650 in var608...(var610 + 1)) {
                                var var651: Bool = var65(var650, var634);
                                if (!var651) {
                                    var636 = false;
                                    break;
                                }
                                var633 -= var629;
                                if (var633 < 0) {
                                    var634 += var635;
                                    var633 += var624;
                                }
                            }
                        }
                        var105 = var636;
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
            var var28: Float;
            if (gameHero2 == null) {
                var661 = 99999.0;
            } else {
                if (gameHero2 == null) {
                    var28 = 99999.0;
                } else {
                    var roundtripScale:Float = 0.020833333333333332;
                    var var672: Float = this.cx + this.xr - (gameHero2.cx + gameHero2.xr);
                    var var685: Float = this.cy + this.yr - roundtripScale * this.hei - (gameHero2.cy + gameHero2.yr - roundtripScale * gameHero2.hei);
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
            if (gameHero3._level != null && (gameHero3._level == null ? null : gameHero3._level.map) != null) {
                var groundMap: LevelMap = (gameHero3._level == null ? null : gameHero3._level.map);
                var groundX: Int = gameHero3.cx;
                var groundY: Int = gameHero3.cy + 1;
                if (!(groundMap.hasColl(groundX, groundY) && gameHero3.yr >= (gameHero3._level == null ? null : gameHero3._level.map).getGroundYr(gameHero3.cx, gameHero3.cy, gameHero3.xr, gameHero3.yr) && gameHero3.dy == 0.0)) {
                    if (!gameHero3.ignoreSlopes && Math.abs(gameHero3.dy) < 0.1) {
                        var slopeMap: LevelMap = (gameHero3._level == null ? null : gameHero3._level.map);
                        var slopeX: Int = gameHero3.cx;
                        var slopeY: Int = gameHero3.cy;
                        var757 = slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0;
                    } else {
                        var757 = false;
                    }
                } else {
                    var757 = true;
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
            var roundtripScale:Float = 0.020833333333333332;
            var var781: Float = this.cx + this.xr - (gameHero4.cx + gameHero4.xr);
            var var795: Float = this.cy + this.yr - roundtripScale * this.hei - (gameHero4.cy + gameHero4.yr - roundtripScale * gameHero4.hei);
            var771 = var781 * var781 + var795 * var795;
        }
        var var846: Bool;
        if (var771 <= 169.0) {
            var gameHero5: en.Hero = this._level.game.hero;
            var var830: Bool;
            var rtFlag1:Bool = false;
            var rtLimit1:Null<Int> = null;
            var rtOwner1:Entity = this;
            if (Std.is(gameHero5, en.inter.Door) || Std.is(gameHero5, en.active.EtheralDoorSocle)) {
                var var810: LevelMap = (this._level == null ? null : this._level.map);
                var cx4: Int = gameHero5.cx;
                var cy3: Int = gameHero5.cy;
                var830 = var810.hasColl(cx4, cy3);
            } else {
                var830 = false;
            }
            if (var830) {
                var846 = super.sightCheckCase(gameHero5.cx - 1, gameHero5.cy, (null : Null<Int>)) || super.sightCheckCase(gameHero5.cx + 1, gameHero5.cy, (null : Null<Int>));
            } else {
                var var855: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                var var868: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                var var877: Int = Std.int((gameHero5.cx + gameHero5.xr) * 24.0 / 24.0);
                var var890: Int = Std.int(((gameHero5.cy + gameHero5.yr) * 24.0 - gameHero5.hei * 0.5) / 24.0);
                if (rtLimit1 != null) {
                    var var891: Int = var855;
                    var var892: Int = var868;
                    var var893: Int = var877;
                    var var894: Int = var890;
                    var var896: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                    var var932: LevelMap;
                    var var987: Bool;
                    if (!(var855 >= 0 && var855 < var896.wid && var868 >= 0 && var868 < var896.hei) || var896.hasColl(var855, var868) && var896.collisions[var855 + var868 * var896.wid] & 4 == 0) {
                        if (rtFlag1) {
                            if ((this : Entity)._level == null) {
                                var932 = null;
                            } else {
                                var932 = (this : Entity)._level.map;
                            }
                            if (var855 >= 0 && var855 < var932.wid && var868 >= 0 && var868 < var932.hei) {
                                if (var932.collisions[var855 + var868 * var932.wid] & 8 != 0) {
                                    if (var932.hasColl(var855, var868 + 1)) {
                                        var rtIndex = var868 - 1;
                                        var987 = var855 >= 0 && var855 < var932.wid && rtIndex >= 0 && rtIndex < var932.hei && var932.collisions[var855 + (rtIndex) * var932.wid] & 512 != 0;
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
                    var var997: Bool;
                    if (!var987) {
                        var var989: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                        var var991: Int = cast(rtLimit1, Int);
                        var var994: Int = var855 + var868 * var989.wid;
                        if (var994 >= var989.fastSpots.length) {
                            var997 = false;
                        } else {
                            var var1000: SpotFlags = var989.fastSpots[var994];
                            if (var1000 != null && (var991 > 31 ? var1000.high : var1000.low) & 1 << var991 != 0) { var997 = true; } else { var997 = false; }
                        }
                    } else {
                        var997 = true;
                    }
                    var var1123: Bool;
                    if (var997) {
                        var var1010: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                        var var1046: LevelMap;
                        var var1101: Bool;
                        if (!(var877 >= 0 && var877 < var1010.wid && var890 >= 0 && var890 < var1010.hei) || var1010.hasColl(var877, var890) && var1010.collisions[var877 + var890 * var1010.wid] & 4 == 0) {
                            if (rtFlag1) {
                                if ((this : Entity)._level == null) {
                                    var1046 = null;
                                } else {
                                    var1046 = (this : Entity)._level.map;
                                }
                                if (var877 >= 0 && var877 < var1046.wid && var890 >= 0 && var890 < var1046.hei) {
                                    if (var1046.collisions[var877 + var890 * var1046.wid] & 8 != 0) {
                                        if (var1046.hasColl(var877, var890 + 1)) {
                                            var rtIndex = var890 - 1;
                                            var1101 = var877 >= 0 && var877 < var1046.wid && rtIndex >= 0 && rtIndex < var1046.hei && var1046.collisions[var877 + (rtIndex) * var1046.wid] & 512 != 0;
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
                        var var1111: Bool;
                        if (!var1101) {
                            var var1103: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                            var var1105: Int = cast(rtLimit1, Int);
                            var var1108: Int = var877 + var890 * var1103.wid;
                            if (var1108 >= var1103.fastSpots.length) {
                                var1111 = false;
                            } else {
                                var var1114: SpotFlags = var1103.fastSpots[var1108];
                                if (var1114 != null && (var1105 > 31 ? var1114.high : var1114.low) & 1 << var1105 != 0) { var1111 = true; } else { var1111 = false; }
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
                        var var1126: Int = var890 - var868;
                        var var1127: Int = var877 - var855;
                        var var1129: Int = (var1126 < 0 ? -var1126 : var1126);
                        var var1131: Int = (var1127 < 0 ? -var1127 : var1127);
                        var var1132: Bool = var1129 > var1131;
                        if (var1132) {
                            var891 = var868;
                            var892 = var855;
                            var893 = var890;
                            var894 = var877;
                        }
                        if (var893 < var891) {
                            var var1133: Int = var891;
                            var891 = var893;
                            var893 = var1133;
                            var var1134: Int = var892;
                            var892 = var894;
                            var894 = var1134;
                        }
                        var var1135: Int = var893 - var891;
                        var var1136: Int = var894 - var892;
                        var var1140T: Int = (var1136 < 0 ? -var1136 : var1136);
                        var var1140: Int = Math.floor(var1140T);
                        var var1144: Int = Math.floor(var1135 / 2.0);
                        var var1145: Int = var892;
                        var var1146: Int = (var892 < var894 ? 1 : -1);
                        var var1147: Bool = true;
                        if (var1132) {
                            for (var1151 in var891...(var893 + 1)) {
                                var var1153: LevelMap = (rtOwner1._level == null ? null : rtOwner1._level.map);
                                var var1195: Array<Int>;
                                var var72: Bool;
                                if (!(var1145 >= 0 && var1145 < var1153.wid && var1151 >= 0 && var1151 < var1153.hei) || (var1145 >= 0 && var1145 < var1153.wid && var1151 >= 0 && var1151 < var1153.hei ? var1153.collisions[var1145 + var1151 * var1153.wid] & 1 != 0 : true) && var1153.collisions[var1145 + var1151 * var1153.wid] & 4 == 0) {
                                    if (rtFlag1) {
                                        var var1189: LevelMap = (rtOwner1._level == null ? null : rtOwner1._level.map);
                                        if (var1145 >= 0 && var1145 < var1189.wid && var1151 >= 0 && var1151 < var1189.hei) {
                                            var var1200: Int = var1189.collisions[var1145 + var1151 * var1189.wid];
                                            if (var1200 & 8 != 0) {
                                                if (var1189.hasColl(var1145, var1151 + 1)) {
                                                    var rtIndex = var1151 - 1;
                                                    var72 = var1145 >= 0 && var1145 < var1189.wid && rtIndex >= 0 && rtIndex < var1189.hei && var1189.collisions[var1145 + (rtIndex) * var1189.wid] & 512 != 0;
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
                                var var73: Bool;
                                if (!var72) {
                                    var var1245: LevelMap = (rtOwner1._level == null ? null : rtOwner1._level.map);
                                    var var1247: Int = cast(rtLimit1, Int);
                                    var var1250: Int = var1145 + var1151 * var1245.wid;
                                    if (var1250 >= var1245.fastSpots.length) {
                                        var73 = false;
                                    } else {
                                        var fastSpots4: Array<SpotFlags>;
                                        var var1255: SpotFlags = var1245.fastSpots[var1250];
                                        if (var1255 != null && (var1247 > 31 ? var1255.high : var1255.low) & 1 << var1247 != 0) { var73 = true; } else { var73 = false; }
                                    }
                                } else {
                                    var73 = true;
                                }
                                if (!var73) {
                                    var1147 = false;
                                    break;
                                }
                                var1144 -= var1140;
                                if (var1144 < 0) {
                                    var1145 += var1146;
                                    var1144 += var1135;
                                }
                            }
                        } else {
                            for (var1272 in var891...(var893 + 1)) {
                                var var1274: LevelMap = (rtOwner1._level == null ? null : rtOwner1._level.map);
                                var var1316: Array<Int>;
                                var var1365: Bool;
                                if (!(var1272 >= 0 && var1272 < var1274.wid && var1145 >= 0 && var1145 < var1274.hei) || (var1272 >= 0 && var1272 < var1274.wid && var1145 >= 0 && var1145 < var1274.hei ? var1274.collisions[var1272 + var1145 * var1274.wid] & 1 != 0 : true) && var1274.collisions[var1272 + var1145 * var1274.wid] & 4 == 0) {
                                    if (rtFlag1) {
                                        var var1310: LevelMap = (rtOwner1._level == null ? null : rtOwner1._level.map);
                                        if (var1272 >= 0 && var1272 < var1310.wid && var1145 >= 0 && var1145 < var1310.hei) {
                                            var var1321: Int = var1310.collisions[var1272 + var1145 * var1310.wid];
                                            if (var1321 & 8 != 0) {
                                                if (var1310.hasColl(var1272, var1145 + 1)) {
                                                    var rtIndex = var1145 - 1;
                                                    var1365 = var1272 >= 0 && var1272 < var1310.wid && rtIndex >= 0 && rtIndex < var1310.hei && var1310.collisions[var1272 + (rtIndex) * var1310.wid] & 512 != 0;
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
                                var var1375: Bool;
                                if (!var1365) {
                                    var var1367: LevelMap = (rtOwner1._level == null ? null : rtOwner1._level.map);
                                    var var1369: Int = cast(rtLimit1, Int);
                                    var var1372: Int = var1272 + var1145 * var1367.wid;
                                    if (var1372 >= var1367.fastSpots.length) {
                                        var1375 = false;
                                    } else {
                                        var fastSpots5: Array<SpotFlags>;
                                        var var1378: SpotFlags = var1367.fastSpots[var1372];
                                        if (var1378 != null && (var1369 > 31 ? var1378.high : var1378.low) & 1 << var1369 != 0) { var1375 = true; } else { var1375 = false; }
                                    }
                                } else {
                                    var1375 = true;
                                }
                                if (!var1375) {
                                    var1147 = false;
                                    break;
                                }
                                var1144 -= var1140;
                                if (var1144 < 0) {
                                    var1145 += var1146;
                                    var1144 += var1135;
                                }
                            }
                        }
                        var846 = var1147;
                    }
                } else {
                    var var1392: Int = var855;
                    var var1393: Int = var868;
                    var var1394: Int = var877;
                    var var1395: Int = var890;
                    var var1396: ((Int, Int) -> Bool) = (rtFlag1 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                    if (!(var1396(var855, var868) && var1396(var877, var890))) {
                        var846 = false;
                    } else {
                        var var1400: Int = var890 - var868;
                        var var1401: Int = var877 - var855;
                        var var1403: Int = (var1400 < 0 ? -var1400 : var1400);
                        var var1405: Int = (var1401 < 0 ? -var1401 : var1401);
                        var var1406: Bool = var1403 > var1405;
                        if (var1406) {
                            var1392 = var868;
                            var1393 = var855;
                            var1394 = var890;
                            var1395 = var877;
                        }
                        if (var1394 < var1392) {
                            var var1407: Int = var1392;
                            var1392 = var1394;
                            var1394 = var1407;
                            var var1408: Int = var1393;
                            var1393 = var1395;
                            var1395 = var1408;
                        }
                        var var1409: Int = var1394 - var1392;
                        var var1410: Int = var1395 - var1393;
                        var var1414T: Int = (var1410 < 0 ? -var1410 : var1410);
                        var var1414: Int = Math.floor(var1414T);
                        var var1418: Int = Math.floor(var1409 / 2.0);
                        var var1419: Int = var1393;
                        var var1420: Int = (var1393 < var1395 ? 1 : -1);
                        var var1421: Bool = true;
                        if (var1406) {
                            for (var1425 in var1392...(var1394 + 1)) {
                                var var1426: Bool = var1396(var1419, var1425);
                                if (!var1426) {
                                    var1421 = false;
                                    break;
                                }
                                var1418 -= var1414;
                                if (var1418 < 0) {
                                    var1419 += var1420;
                                    var1418 += var1409;
                                }
                            }
                        } else {
                            for (var1435 in var1392...(var1394 + 1)) {
                                var var1436: Bool = var1396(var1435, var1419);
                                if (!var1436) {
                                    var1421 = false;
                                    break;
                                }
                                var1418 -= var1414;
                                if (var1418 < 0) {
                                    var1419 += var1420;
                                    var1418 += var1409;
                                }
                            }
                        }
                        var846 = var1421;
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
