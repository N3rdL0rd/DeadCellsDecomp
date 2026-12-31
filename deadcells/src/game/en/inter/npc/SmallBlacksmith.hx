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
    @:generated public static var __eclids: Array<Int> = [24690, 151, 47977, 38538];

    public var headFlip: Bool = false;

    public function new(lvl: pr.Level, r: Room) {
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
        var user: User = (this._level == null ? null : this._level.game.user);
        user.story.setBitFlag(tool.HeadCheckHelper.guillainHeadFlagName, 2, true);
        var hasJustUnlockedGuillainHead: Bool = tool.HeadCheckHelper.checkGuillainMeetHeads(null);
        if (this.cd.fastCheck.exists(1019215872)) {
            this.openUI(hasJustUnlockedGuillainHead);
            return;
        }
        if (this.progress == 0) {
            var cd2: tool.Cooldown = this.cd;
            cd2._setF(1019215872, 99999.0 * this.cd.baseFps, false);
            var roomAt: Room;
            if (this._level == null) {
                roomAt = null;
            } else {
                var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                roomAt = levelMap.getRoomAt(this.cx, this.cy);
            }
            if (roomAt.rType != "Blacksmith") {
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
        var headFlip3: Bool;
        if (this.dir == 1) {
            var gameHero: en.Hero = this._level.game.hero;
            headFlip3 = (gameHero.cx + gameHero.xr) * 24.0 < (this.cx + this.xr) * 24.0;
        } else {
            var gameHero2: en.Hero = this._level.game.hero;
            headFlip3 = (gameHero2.cx + gameHero2.xr) * 24.0 > (this.cx + this.xr) * 24.0;
        }
        this.headFlip = headFlip3;
        if (cast(opposite, Bool)) {
            var headFlip: Bool = this.headFlip;
            this.headFlip = !headFlip;
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var flag: Bool;
        if (!this.cd.fastCheck.exists(1019215872) && this.progress == 0) {
            var gameHero: en.Hero = this._level.game.hero;
            var hasColl: Bool;
            var rtFlag0:Bool = false;
            var rtLimit0:Null<Int> = null;
            var rtOwner0:Entity = this;
            if (Std.is(gameHero, en.inter.Door) || Std.is(gameHero, en.active.EtheralDoorSocle)) {
                var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                var cx2: Int = gameHero.cx;
                var cy2: Int = gameHero.cy;
                hasColl = levelMap.hasColl(cx2, cy2);
            } else {
                hasColl = false;
            }
            if (hasColl) {
                flag = super.sightCheckCase(gameHero.cx - 1, gameHero.cy, (null : Null<Int>)) || super.sightCheckCase(gameHero.cx + 1, gameHero.cy, (null : Null<Int>));
            } else {
                var n: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                var sightY = ((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0;
                var sightY2: Int = Std.int(sightY);
                var n2: Int = Std.int((gameHero.cx + gameHero.xr) * 24.0 / 24.0);
                var n3: Int = Std.int(((gameHero.cy + gameHero.yr) * 24.0 - gameHero.hei * 0.5) / 24.0);
                if (rtLimit0 != null) {
                    var n4: Int = n;
                    var sightY3: Int = sightY2;
                    var n5: Int = n2;
                    var n6: Int = n3;
                    var levelMap2: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                    var levelMap3: LevelMap;
                    var flag2: Bool;
                    if (!(n >= 0 && n < levelMap2.wid && sightY2 >= 0 && sightY2 < levelMap2.hei) || levelMap2.hasColl(n, sightY2) && levelMap2.collisions[n + sightY2 * levelMap2.wid] & 4 == 0) {
                        if (rtFlag0) {
                            if ((this : Entity)._level == null) {
                                levelMap3 = null;
                            } else {
                                levelMap3 = (this : Entity)._level.map;
                            }
                            if (n >= 0 && n < levelMap3.wid && sightY2 >= 0 && sightY2 < levelMap3.hei) {
                                if (levelMap3.collisions[n + sightY2 * levelMap3.wid] & 8 != 0) {
                                    if (levelMap3.hasColl(n, sightY2 + 1)) {
                                        var rtIndex = sightY2 - 1;
                                        flag2 = n >= 0 && n < levelMap3.wid && rtIndex >= 0 && rtIndex < levelMap3.hei && levelMap3.collisions[n + (rtIndex) * levelMap3.wid] & 512 != 0;
                                    } else {
                                        flag2 = true;
                                    }
                                } else {
                                    flag2 = false;
                                }
                            } else {
                                flag2 = false;
                            }
                        } else {
                            flag2 = false;
                        }
                    } else {
                        flag2 = true;
                    }
                    var flag3: Bool;
                    if (!flag2) {
                        var levelMap4: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                        var rtLimit: Int = cast(rtLimit0, Int);
                        var n7: Int = n + sightY2 * levelMap4.wid;
                        if (n7 >= levelMap4.fastSpots.length) {
                            flag3 = false;
                        } else {
                            var fastSpot: SpotFlags = levelMap4.fastSpots[n7];
                            if (fastSpot != null && (rtLimit > 31 ? fastSpot.high : fastSpot.low) & 1 << rtLimit != 0) { flag3 = true; } else { flag3 = false; }
                        }
                    } else {
                        flag3 = true;
                    }
                    var flag4: Bool;
                    if (flag3) {
                        var levelMap5: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                        var levelMap6: LevelMap;
                        var flag5: Bool;
                        if (!(n2 >= 0 && n2 < levelMap5.wid && n3 >= 0 && n3 < levelMap5.hei) || levelMap5.hasColl(n2, n3) && levelMap5.collisions[n2 + n3 * levelMap5.wid] & 4 == 0) {
                            if (rtFlag0) {
                                if ((this : Entity)._level == null) {
                                    levelMap6 = null;
                                } else {
                                    levelMap6 = (this : Entity)._level.map;
                                }
                                if (n2 >= 0 && n2 < levelMap6.wid && n3 >= 0 && n3 < levelMap6.hei) {
                                    if (levelMap6.collisions[n2 + n3 * levelMap6.wid] & 8 != 0) {
                                        if (levelMap6.hasColl(n2, n3 + 1)) {
                                            var rtIndex = n3 - 1;
                                            flag5 = n2 >= 0 && n2 < levelMap6.wid && rtIndex >= 0 && rtIndex < levelMap6.hei && levelMap6.collisions[n2 + (rtIndex) * levelMap6.wid] & 512 != 0;
                                        } else {
                                            flag5 = true;
                                        }
                                    } else {
                                        flag5 = false;
                                    }
                                } else {
                                    flag5 = false;
                                }
                            } else {
                                flag5 = false;
                            }
                        } else {
                            flag5 = true;
                        }
                        var flag6: Bool;
                        if (!flag5) {
                            var levelMap7: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                            var rtLimit2: Int = cast(rtLimit0, Int);
                            var n8: Int = n2 + n3 * levelMap7.wid;
                            if (n8 >= levelMap7.fastSpots.length) {
                                flag6 = false;
                            } else {
                                var fastSpot2: SpotFlags = levelMap7.fastSpots[n8];
                                if (fastSpot2 != null && (rtLimit2 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << rtLimit2 != 0) { flag6 = true; } else { flag6 = false; }
                            }
                        } else {
                            flag6 = true;
                        }
                        flag4 = !flag6;
                    } else {
                        flag4 = true;
                    }
                    if (flag4) {
                        flag = false;
                    } else {
                        var n9: Int = n3 - sightY2;
                        var n10: Int = n2 - n;
                        var n11: Int = (n9 < 0 ? -n9 : n9);
                        var n12: Int = (n10 < 0 ? -n10 : n10);
                        var flag7: Bool = n11 > n12;
                        if (flag7) {
                            n4 = sightY2;
                            sightY3 = n;
                            n5 = n3;
                            n6 = n2;
                        }
                        if (n5 < n4) {
                            var n13: Int = n4;
                            n4 = n5;
                            n5 = n13;
                            var sightY4: Int = sightY3;
                            sightY3 = n6;
                            n6 = sightY4;
                        }
                        var n14: Int = n5 - n4;
                        var n15: Int = n6 - sightY3;
                        var n16: Int = (n15 < 0 ? -n15 : n15);
                        var n17: Int = Math.floor(n16);
                        var n18: Int = Math.floor(n14 / 2.0);
                        var sightY5: Int = sightY3;
                        var n19: Int = (sightY3 < n6 ? 1 : -1);
                        var flag8: Bool = true;
                        if (flag7) {
                            for (i in n4...(n5 + 1)) {
                                var levelMap8: LevelMap = (rtOwner0._level == null ? null : rtOwner0._level.map);
                                var list: Array<Int>;
                                var flag9: Bool;
                                if (!(sightY5 >= 0 && sightY5 < levelMap8.wid && i >= 0 && i < levelMap8.hei) || (sightY5 >= 0 && sightY5 < levelMap8.wid && i >= 0 && i < levelMap8.hei ? levelMap8.collisions[sightY5 + i * levelMap8.wid] & 1 != 0 : true) && levelMap8.collisions[sightY5 + i * levelMap8.wid] & 4 == 0) {
                                    if (rtFlag0) {
                                        var levelMap9: LevelMap = (rtOwner0._level == null ? null : rtOwner0._level.map);
                                        if (sightY5 >= 0 && sightY5 < levelMap9.wid && i >= 0 && i < levelMap9.hei) {
                                            var collision: Int = levelMap9.collisions[sightY5 + i * levelMap9.wid];
                                            if (collision & 8 != 0) {
                                                if (levelMap9.hasColl(sightY5, i + 1)) {
                                                    var rtIndex = i - 1;
                                                    flag9 = sightY5 >= 0 && sightY5 < levelMap9.wid && rtIndex >= 0 && rtIndex < levelMap9.hei && levelMap9.collisions[sightY5 + (rtIndex) * levelMap9.wid] & 512 != 0;
                                                } else {
                                                    flag9 = true;
                                                }
                                            } else {
                                                flag9 = false;
                                            }
                                        } else {
                                            flag9 = false;
                                        }
                                    } else {
                                        flag9 = false;
                                    }
                                } else {
                                    flag9 = true;
                                }
                                var flag10: Bool;
                                if (!flag9) {
                                    var levelMap10: LevelMap = (rtOwner0._level == null ? null : rtOwner0._level.map);
                                    var rtLimit3: Int = cast(rtLimit0, Int);
                                    var n20: Int = sightY5 + i * levelMap10.wid;
                                    if (n20 >= levelMap10.fastSpots.length) {
                                        flag10 = false;
                                    } else {
                                        var fastSpots2: Array<SpotFlags>;
                                        var fastSpot3: SpotFlags = levelMap10.fastSpots[n20];
                                        if (fastSpot3 != null && (rtLimit3 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << rtLimit3 != 0) { flag10 = true; } else { flag10 = false; }
                                    }
                                } else {
                                    flag10 = true;
                                }
                                if (!flag10) {
                                    flag8 = false;
                                    break;
                                }
                                n18 -= n17;
                                if (n18 < 0) {
                                    sightY5 += n19;
                                    n18 += n14;
                                }
                            }
                        } else {
                            for (i2 in n4...(n5 + 1)) {
                                var levelMap11: LevelMap = (rtOwner0._level == null ? null : rtOwner0._level.map);
                                var list2: Array<Int>;
                                var flag11: Bool;
                                if (!(i2 >= 0 && i2 < levelMap11.wid && sightY5 >= 0 && sightY5 < levelMap11.hei) || (i2 >= 0 && i2 < levelMap11.wid && sightY5 >= 0 && sightY5 < levelMap11.hei ? levelMap11.collisions[i2 + sightY5 * levelMap11.wid] & 1 != 0 : true) && levelMap11.collisions[i2 + sightY5 * levelMap11.wid] & 4 == 0) {
                                    if (rtFlag0) {
                                        var levelMap12: LevelMap = (rtOwner0._level == null ? null : rtOwner0._level.map);
                                        if (i2 >= 0 && i2 < levelMap12.wid && sightY5 >= 0 && sightY5 < levelMap12.hei) {
                                            var collision2: Int = levelMap12.collisions[i2 + sightY5 * levelMap12.wid];
                                            if (collision2 & 8 != 0) {
                                                if (levelMap12.hasColl(i2, sightY5 + 1)) {
                                                    var rtIndex = sightY5 - 1;
                                                    flag11 = i2 >= 0 && i2 < levelMap12.wid && rtIndex >= 0 && rtIndex < levelMap12.hei && levelMap12.collisions[i2 + (rtIndex) * levelMap12.wid] & 512 != 0;
                                                } else {
                                                    flag11 = true;
                                                }
                                            } else {
                                                flag11 = false;
                                            }
                                        } else {
                                            flag11 = false;
                                        }
                                    } else {
                                        flag11 = false;
                                    }
                                } else {
                                    flag11 = true;
                                }
                                var flag12: Bool;
                                if (!flag11) {
                                    var levelMap13: LevelMap = (rtOwner0._level == null ? null : rtOwner0._level.map);
                                    var rtLimit4: Int = cast(rtLimit0, Int);
                                    var n21: Int = i2 + sightY5 * levelMap13.wid;
                                    if (n21 >= levelMap13.fastSpots.length) {
                                        flag12 = false;
                                    } else {
                                        var fastSpots3: Array<SpotFlags>;
                                        var fastSpot4: SpotFlags = levelMap13.fastSpots[n21];
                                        if (fastSpot4 != null && (rtLimit4 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << rtLimit4 != 0) { flag12 = true; } else { flag12 = false; }
                                    }
                                } else {
                                    flag12 = true;
                                }
                                if (!flag12) {
                                    flag8 = false;
                                    break;
                                }
                                n18 -= n17;
                                if (n18 < 0) {
                                    sightY5 += n19;
                                    n18 += n14;
                                }
                            }
                        }
                        flag = flag8;
                    }
                } else {
                    var n22: Int = n;
                    var sightY6: Int = sightY2;
                    var n23: Int = n2;
                    var n24: Int = n3;
                    var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool) = (rtFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                    if (!(isPositionEmptyWithoutOneWay(n, sightY2) && isPositionEmptyWithoutOneWay(n2, n3))) {
                        flag = false;
                    } else {
                        var n25: Int = n3 - sightY2;
                        var n26: Int = n2 - n;
                        var n27: Int = (n25 < 0 ? -n25 : n25);
                        var n28: Int = (n26 < 0 ? -n26 : n26);
                        var flag13: Bool = n27 > n28;
                        if (flag13) {
                            n22 = sightY2;
                            sightY6 = n;
                            n23 = n3;
                            n24 = n2;
                        }
                        if (n23 < n22) {
                            var n29: Int = n22;
                            n22 = n23;
                            n23 = n29;
                            var sightY7: Int = sightY6;
                            sightY6 = n24;
                            n24 = sightY7;
                        }
                        var n30: Int = n23 - n22;
                        var n31: Int = n24 - sightY6;
                        var n32: Int = (n31 < 0 ? -n31 : n31);
                        var n33: Int = Math.floor(n32);
                        var n34: Int = Math.floor(n30 / 2.0);
                        var sightY8: Int = sightY6;
                        var n35: Int = (sightY6 < n24 ? 1 : -1);
                        var flag14: Bool = true;
                        if (flag13) {
                            for (i3 in n22...(n23 + 1)) {
                                var flag15: Bool = isPositionEmptyWithoutOneWay(sightY8, i3);
                                if (!flag15) {
                                    flag14 = false;
                                    break;
                                }
                                n34 -= n33;
                                if (n34 < 0) {
                                    sightY8 += n35;
                                    n34 += n30;
                                }
                            }
                        } else {
                            for (i4 in n22...(n23 + 1)) {
                                var flag16: Bool = isPositionEmptyWithoutOneWay(i4, sightY8);
                                if (!flag16) {
                                    flag14 = false;
                                    break;
                                }
                                n34 -= n33;
                                if (n34 < 0) {
                                    sightY8 += n35;
                                    n34 += n30;
                                }
                            }
                        }
                        flag = flag14;
                    }
                }
            }
        } else {
            flag = false;
        }
        var flag17: Bool;
        if (flag) {
            var gameHero2: en.Hero = this._level.game.hero;
            var value: Float;
            var value2: Float;
            if (gameHero2 == null) {
                value = 99999.0;
            } else {
                if (gameHero2 == null) {
                    value2 = 99999.0;
                } else {
                    var roundtripScale:Float = 0.020833333333333332;
                    var value3: Float = this.cx + this.xr - (gameHero2.cx + gameHero2.xr);
                    var value4: Float = this.cy + this.yr - roundtripScale * this.hei - (gameHero2.cy + gameHero2.yr - roundtripScale * gameHero2.hei);
                    value2 = value3 * value3 + value4 * value4;
                }
                value = Math.sqrt(value2);
            }
            flag17 = value <= 8.0;
        } else {
            flag17 = false;
        }
        var flag18: Bool;
        if (flag17) {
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
                        flag18 = slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0;
                    } else {
                        flag18 = false;
                    }
                } else {
                    flag18 = true;
                }
            } else {
                flag18 = false;
            }
        } else {
            flag18 = false;
        }
        if (flag18 && this.cy == this._level.game.hero.cy) {
            this.onActivate(this._level.game.hero, false);
        }
        var gameHero4: en.Hero = this._level.game.hero;
        var value5: Float;
        if (gameHero4 == null) {
            value5 = 99999.0;
        } else {
            var roundtripScale:Float = 0.020833333333333332;
            var value6: Float = this.cx + this.xr - (gameHero4.cx + gameHero4.xr);
            var value7: Float = this.cy + this.yr - roundtripScale * this.hei - (gameHero4.cy + gameHero4.yr - roundtripScale * gameHero4.hei);
            value5 = value6 * value6 + value7 * value7;
        }
        var flag19: Bool;
        if (value5 <= 169.0) {
            var gameHero5: en.Hero = this._level.game.hero;
            var hasColl2: Bool;
            var rtFlag1:Bool = false;
            var rtLimit1:Null<Int> = null;
            var rtOwner1:Entity = this;
            if (Std.is(gameHero5, en.inter.Door) || Std.is(gameHero5, en.active.EtheralDoorSocle)) {
                var levelMap14: LevelMap = (this._level == null ? null : this._level.map);
                var cx4: Int = gameHero5.cx;
                var cy3: Int = gameHero5.cy;
                hasColl2 = levelMap14.hasColl(cx4, cy3);
            } else {
                hasColl2 = false;
            }
            if (hasColl2) {
                flag19 = super.sightCheckCase(gameHero5.cx - 1, gameHero5.cy, (null : Null<Int>)) || super.sightCheckCase(gameHero5.cx + 1, gameHero5.cy, (null : Null<Int>));
            } else {
                var n36: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                var n37: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                var n38: Int = Std.int((gameHero5.cx + gameHero5.xr) * 24.0 / 24.0);
                var n39: Int = Std.int(((gameHero5.cy + gameHero5.yr) * 24.0 - gameHero5.hei * 0.5) / 24.0);
                if (rtLimit1 != null) {
                    var n40: Int = n36;
                    var n41: Int = n37;
                    var n42: Int = n38;
                    var n43: Int = n39;
                    var levelMap15: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                    var levelMap16: LevelMap;
                    var flag20: Bool;
                    if (!(n36 >= 0 && n36 < levelMap15.wid && n37 >= 0 && n37 < levelMap15.hei) || levelMap15.hasColl(n36, n37) && levelMap15.collisions[n36 + n37 * levelMap15.wid] & 4 == 0) {
                        if (rtFlag1) {
                            if ((this : Entity)._level == null) {
                                levelMap16 = null;
                            } else {
                                levelMap16 = (this : Entity)._level.map;
                            }
                            if (n36 >= 0 && n36 < levelMap16.wid && n37 >= 0 && n37 < levelMap16.hei) {
                                if (levelMap16.collisions[n36 + n37 * levelMap16.wid] & 8 != 0) {
                                    if (levelMap16.hasColl(n36, n37 + 1)) {
                                        var rtIndex = n37 - 1;
                                        flag20 = n36 >= 0 && n36 < levelMap16.wid && rtIndex >= 0 && rtIndex < levelMap16.hei && levelMap16.collisions[n36 + (rtIndex) * levelMap16.wid] & 512 != 0;
                                    } else {
                                        flag20 = true;
                                    }
                                } else {
                                    flag20 = false;
                                }
                            } else {
                                flag20 = false;
                            }
                        } else {
                            flag20 = false;
                        }
                    } else {
                        flag20 = true;
                    }
                    var flag21: Bool;
                    if (!flag20) {
                        var levelMap17: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                        var rtLimit5: Int = cast(rtLimit1, Int);
                        var n44: Int = n36 + n37 * levelMap17.wid;
                        if (n44 >= levelMap17.fastSpots.length) {
                            flag21 = false;
                        } else {
                            var fastSpot5: SpotFlags = levelMap17.fastSpots[n44];
                            if (fastSpot5 != null && (rtLimit5 > 31 ? fastSpot5.high : fastSpot5.low) & 1 << rtLimit5 != 0) { flag21 = true; } else { flag21 = false; }
                        }
                    } else {
                        flag21 = true;
                    }
                    var flag22: Bool;
                    if (flag21) {
                        var levelMap18: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                        var levelMap19: LevelMap;
                        var flag23: Bool;
                        if (!(n38 >= 0 && n38 < levelMap18.wid && n39 >= 0 && n39 < levelMap18.hei) || levelMap18.hasColl(n38, n39) && levelMap18.collisions[n38 + n39 * levelMap18.wid] & 4 == 0) {
                            if (rtFlag1) {
                                if ((this : Entity)._level == null) {
                                    levelMap19 = null;
                                } else {
                                    levelMap19 = (this : Entity)._level.map;
                                }
                                if (n38 >= 0 && n38 < levelMap19.wid && n39 >= 0 && n39 < levelMap19.hei) {
                                    if (levelMap19.collisions[n38 + n39 * levelMap19.wid] & 8 != 0) {
                                        if (levelMap19.hasColl(n38, n39 + 1)) {
                                            var rtIndex = n39 - 1;
                                            flag23 = n38 >= 0 && n38 < levelMap19.wid && rtIndex >= 0 && rtIndex < levelMap19.hei && levelMap19.collisions[n38 + (rtIndex) * levelMap19.wid] & 512 != 0;
                                        } else {
                                            flag23 = true;
                                        }
                                    } else {
                                        flag23 = false;
                                    }
                                } else {
                                    flag23 = false;
                                }
                            } else {
                                flag23 = false;
                            }
                        } else {
                            flag23 = true;
                        }
                        var flag24: Bool;
                        if (!flag23) {
                            var levelMap20: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                            var rtLimit6: Int = cast(rtLimit1, Int);
                            var n45: Int = n38 + n39 * levelMap20.wid;
                            if (n45 >= levelMap20.fastSpots.length) {
                                flag24 = false;
                            } else {
                                var fastSpot6: SpotFlags = levelMap20.fastSpots[n45];
                                if (fastSpot6 != null && (rtLimit6 > 31 ? fastSpot6.high : fastSpot6.low) & 1 << rtLimit6 != 0) { flag24 = true; } else { flag24 = false; }
                            }
                        } else {
                            flag24 = true;
                        }
                        flag22 = !flag24;
                    } else {
                        flag22 = true;
                    }
                    if (flag22) {
                        flag19 = false;
                    } else {
                        var n46: Int = n39 - n37;
                        var n47: Int = n38 - n36;
                        var n48: Int = (n46 < 0 ? -n46 : n46);
                        var n49: Int = (n47 < 0 ? -n47 : n47);
                        var flag25: Bool = n48 > n49;
                        if (flag25) {
                            n40 = n37;
                            n41 = n36;
                            n42 = n39;
                            n43 = n38;
                        }
                        if (n42 < n40) {
                            var n50: Int = n40;
                            n40 = n42;
                            n42 = n50;
                            var n51: Int = n41;
                            n41 = n43;
                            n43 = n51;
                        }
                        var n52: Int = n42 - n40;
                        var n53: Int = n43 - n41;
                        var n54: Int = (n53 < 0 ? -n53 : n53);
                        var n55: Int = Math.floor(n54);
                        var n56: Int = Math.floor(n52 / 2.0);
                        var n57: Int = n41;
                        var n58: Int = (n41 < n43 ? 1 : -1);
                        var flag26: Bool = true;
                        if (flag25) {
                            for (i5 in n40...(n42 + 1)) {
                                var levelMap21: LevelMap = (rtOwner1._level == null ? null : rtOwner1._level.map);
                                var list3: Array<Int>;
                                var flag27: Bool;
                                if (!(n57 >= 0 && n57 < levelMap21.wid && i5 >= 0 && i5 < levelMap21.hei) || (n57 >= 0 && n57 < levelMap21.wid && i5 >= 0 && i5 < levelMap21.hei ? levelMap21.collisions[n57 + i5 * levelMap21.wid] & 1 != 0 : true) && levelMap21.collisions[n57 + i5 * levelMap21.wid] & 4 == 0) {
                                    if (rtFlag1) {
                                        var levelMap22: LevelMap = (rtOwner1._level == null ? null : rtOwner1._level.map);
                                        if (n57 >= 0 && n57 < levelMap22.wid && i5 >= 0 && i5 < levelMap22.hei) {
                                            var collision3: Int = levelMap22.collisions[n57 + i5 * levelMap22.wid];
                                            if (collision3 & 8 != 0) {
                                                if (levelMap22.hasColl(n57, i5 + 1)) {
                                                    var rtIndex = i5 - 1;
                                                    flag27 = n57 >= 0 && n57 < levelMap22.wid && rtIndex >= 0 && rtIndex < levelMap22.hei && levelMap22.collisions[n57 + (rtIndex) * levelMap22.wid] & 512 != 0;
                                                } else {
                                                    flag27 = true;
                                                }
                                            } else {
                                                flag27 = false;
                                            }
                                        } else {
                                            flag27 = false;
                                        }
                                    } else {
                                        flag27 = false;
                                    }
                                } else {
                                    flag27 = true;
                                }
                                var flag28: Bool;
                                if (!flag27) {
                                    var levelMap23: LevelMap = (rtOwner1._level == null ? null : rtOwner1._level.map);
                                    var rtLimit7: Int = cast(rtLimit1, Int);
                                    var n59: Int = n57 + i5 * levelMap23.wid;
                                    if (n59 >= levelMap23.fastSpots.length) {
                                        flag28 = false;
                                    } else {
                                        var fastSpots4: Array<SpotFlags>;
                                        var fastSpot7: SpotFlags = levelMap23.fastSpots[n59];
                                        if (fastSpot7 != null && (rtLimit7 > 31 ? fastSpot7.high : fastSpot7.low) & 1 << rtLimit7 != 0) { flag28 = true; } else { flag28 = false; }
                                    }
                                } else {
                                    flag28 = true;
                                }
                                if (!flag28) {
                                    flag26 = false;
                                    break;
                                }
                                n56 -= n55;
                                if (n56 < 0) {
                                    n57 += n58;
                                    n56 += n52;
                                }
                            }
                        } else {
                            for (i6 in n40...(n42 + 1)) {
                                var levelMap24: LevelMap = (rtOwner1._level == null ? null : rtOwner1._level.map);
                                var list4: Array<Int>;
                                var flag29: Bool;
                                if (!(i6 >= 0 && i6 < levelMap24.wid && n57 >= 0 && n57 < levelMap24.hei) || (i6 >= 0 && i6 < levelMap24.wid && n57 >= 0 && n57 < levelMap24.hei ? levelMap24.collisions[i6 + n57 * levelMap24.wid] & 1 != 0 : true) && levelMap24.collisions[i6 + n57 * levelMap24.wid] & 4 == 0) {
                                    if (rtFlag1) {
                                        var levelMap25: LevelMap = (rtOwner1._level == null ? null : rtOwner1._level.map);
                                        if (i6 >= 0 && i6 < levelMap25.wid && n57 >= 0 && n57 < levelMap25.hei) {
                                            var collision4: Int = levelMap25.collisions[i6 + n57 * levelMap25.wid];
                                            if (collision4 & 8 != 0) {
                                                if (levelMap25.hasColl(i6, n57 + 1)) {
                                                    var rtIndex = n57 - 1;
                                                    flag29 = i6 >= 0 && i6 < levelMap25.wid && rtIndex >= 0 && rtIndex < levelMap25.hei && levelMap25.collisions[i6 + (rtIndex) * levelMap25.wid] & 512 != 0;
                                                } else {
                                                    flag29 = true;
                                                }
                                            } else {
                                                flag29 = false;
                                            }
                                        } else {
                                            flag29 = false;
                                        }
                                    } else {
                                        flag29 = false;
                                    }
                                } else {
                                    flag29 = true;
                                }
                                var flag30: Bool;
                                if (!flag29) {
                                    var levelMap26: LevelMap = (rtOwner1._level == null ? null : rtOwner1._level.map);
                                    var rtLimit8: Int = cast(rtLimit1, Int);
                                    var n60: Int = i6 + n57 * levelMap26.wid;
                                    if (n60 >= levelMap26.fastSpots.length) {
                                        flag30 = false;
                                    } else {
                                        var fastSpots5: Array<SpotFlags>;
                                        var fastSpot8: SpotFlags = levelMap26.fastSpots[n60];
                                        if (fastSpot8 != null && (rtLimit8 > 31 ? fastSpot8.high : fastSpot8.low) & 1 << rtLimit8 != 0) { flag30 = true; } else { flag30 = false; }
                                    }
                                } else {
                                    flag30 = true;
                                }
                                if (!flag30) {
                                    flag26 = false;
                                    break;
                                }
                                n56 -= n55;
                                if (n56 < 0) {
                                    n57 += n58;
                                    n56 += n52;
                                }
                            }
                        }
                        flag19 = flag26;
                    }
                } else {
                    var n61: Int = n36;
                    var n62: Int = n37;
                    var n63: Int = n38;
                    var n64: Int = n39;
                    var isPositionEmptyWithoutOneWay2: ((Int, Int) -> Bool) = (rtFlag1 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                    if (!(isPositionEmptyWithoutOneWay2(n36, n37) && isPositionEmptyWithoutOneWay2(n38, n39))) {
                        flag19 = false;
                    } else {
                        var n65: Int = n39 - n37;
                        var n66: Int = n38 - n36;
                        var n67: Int = (n65 < 0 ? -n65 : n65);
                        var n68: Int = (n66 < 0 ? -n66 : n66);
                        var flag31: Bool = n67 > n68;
                        if (flag31) {
                            n61 = n37;
                            n62 = n36;
                            n63 = n39;
                            n64 = n38;
                        }
                        if (n63 < n61) {
                            var n69: Int = n61;
                            n61 = n63;
                            n63 = n69;
                            var n70: Int = n62;
                            n62 = n64;
                            n64 = n70;
                        }
                        var n71: Int = n63 - n61;
                        var n72: Int = n64 - n62;
                        var n73: Int = (n72 < 0 ? -n72 : n72);
                        var n74: Int = Math.floor(n73);
                        var n75: Int = Math.floor(n71 / 2.0);
                        var n76: Int = n62;
                        var n77: Int = (n62 < n64 ? 1 : -1);
                        var flag32: Bool = true;
                        if (flag31) {
                            for (i7 in n61...(n63 + 1)) {
                                var flag33: Bool = isPositionEmptyWithoutOneWay2(n76, i7);
                                if (!flag33) {
                                    flag32 = false;
                                    break;
                                }
                                n75 -= n74;
                                if (n75 < 0) {
                                    n76 += n77;
                                    n75 += n71;
                                }
                            }
                        } else {
                            for (i8 in n61...(n63 + 1)) {
                                var flag34: Bool = isPositionEmptyWithoutOneWay2(i8, n76);
                                if (!flag34) {
                                    flag32 = false;
                                    break;
                                }
                                n75 -= n74;
                                if (n75 < 0) {
                                    n76 += n77;
                                    n75 += n71;
                                }
                            }
                        }
                        flag19 = flag32;
                    }
                }
            }
        } else {
            flag19 = false;
        }
        if (flag19) {
            this.headLookAt(this._level.game.hero, null);
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.npc.SmallBlacksmith.__eclids;
    }
}
