// This file has been completely decompiled.
package en.inter.npc;

import cine.br.BrArchitectFirstMet;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Room;
import libs.RandDeck;
import ui.sel.BossRushStatueSelector;

class Architect extends en.inter.Npc {
    @:generated public static var __eclids: Array<Int> = [53231, 151, 47977, 38538];

    public var headFlip: Bool = false;

    public function new(lvl: pr.Level, r: Room) {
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
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_architect1.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_architect2.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_architect3.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_architect4.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_architect5.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_architect6.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_architect7.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_architect8.wav", hxd.res.Sound); }) : hxd.res.Sound));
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
        var value: Float;
        if (!this._level.game.hasCinematic() && !this.cd.fastCheck.exists(228589568)) {
            var gameHero: en.Hero = this._level.game.hero;
            var dir: Int;
            if (gameHero == null) {
                dir = this.dir;
            } else {
                dir = ((this.cx + this.xr) * 24.0 > (gameHero.cx + gameHero.xr) * 24.0 ? -1 : 1);
            }
            var flag: Bool;
            if (dir != this.dir) {
                var value2: Float;
                value2 = this._level.game.hero.cx - this.cx;
                value = (value2 < 0.0 ? -value2 : value2);
                flag = value >= 2.0;
            } else {
                flag = false;
            }
            this.setHeadFlip(flag);
        }
        var flag2: Bool;
        if (this.visible) {
            var gameHero2: en.Hero = this._level.game.hero;
            var value3: Float = (gameHero2 == null ? 99999.0 : Math.sqrt((gameHero2 == null ? 99999.0 : {
                var ratio: Float = 0.020833333333333332;
                var value4: Float = this.cx + this.xr - (gameHero2.cx + gameHero2.xr);
                var value5: Float = this.cy + this.yr - ratio * this.hei - (gameHero2.cy + gameHero2.yr - ratio * gameHero2.hei);
                value4 * value4 + value5 * value5;
            })));
            flag2 = value3 <= 10.0;
        } else {
            flag2 = false;
        }
        var flag3: Bool;
        if (flag2) {
            var gameHero3: en.Hero = this._level.game.hero;
            var hasColl: Bool;
            var rtFlag:Bool = false;
            var rtLimit:Null<Int> = null;
            var rtOwner:Entity = this;
            if (Std.is(gameHero3, en.inter.Door) || Std.is(gameHero3, en.active.EtheralDoorSocle)) {
                var levelMap: LevelMap;
                levelMap = (this._level == null ? null : this._level.map);
                var cx2: Int;
                cx2 = gameHero3.cx;
                var cy2: Int;
                cy2 = gameHero3.cy;
                hasColl = levelMap.hasColl(cx2, cy2);
            } else {
                hasColl = false;
            }
            if (hasColl) {
                flag3 = super.sightCheckCase(gameHero3.cx - 1, gameHero3.cy, (null : Null<Int>)) || super.sightCheckCase(gameHero3.cx + 1, gameHero3.cy, (null : Null<Int>));
            } else {
                var n: Int;
                n = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                var n2: Int;
                n2 = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                var n3: Int;
                n3 = Std.int((gameHero3.cx + gameHero3.xr) * 24.0 / 24.0);
                var n4: Int;
                n4 = Std.int(((gameHero3.cy + gameHero3.yr) * 24.0 - gameHero3.hei * 0.5) / 24.0);
                if (rtLimit != null) {
                    var n5: Int;
                    n5 = n;
                    var n6: Int;
                    n6 = n2;
                    var n7: Int;
                    n7 = n3;
                    var n8: Int;
                    n8 = n4;
                    var levelMap2: LevelMap;
                    levelMap2 = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                    var levelMap3: LevelMap;
                    var flag4: Bool;
                    if (!(n >= 0 && n < levelMap2.wid && n2 >= 0 && n2 < levelMap2.hei) || levelMap2.hasColl(n, n2) && levelMap2.collisions[n + n2 * levelMap2.wid] & 4 == 0) {
                        if (rtFlag) {
                            levelMap3 = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                            if (n >= 0 && n < levelMap3.wid && n2 >= 0 && n2 < levelMap3.hei) {
                                if (levelMap3.collisions[n + n2 * levelMap3.wid] & 8 != 0) {
                                    if (levelMap3.hasColl(n, n2 + 1)) {
                                        var rtIndex = n2 - 1;
                                        flag4 = n >= 0 && n < levelMap3.wid && rtIndex >= 0 && rtIndex < levelMap3.hei && levelMap3.collisions[n + (rtIndex) * levelMap3.wid] & 512 != 0;
                                    } else {
                                        flag4 = true;
                                    }
                                } else {
                                    flag4 = false;
                                }
                            } else {
                                flag4 = false;
                            }
                        } else {
                            flag4 = false;
                        }
                    } else {
                        flag4 = true;
                    }
                    var flag5: Bool;
                    if (!flag4) {
                        var levelMap4: LevelMap;
                        levelMap4 = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                        var rtLimit2: Int;
                        rtLimit2 = cast(rtLimit, Int);
                        var n9: Int;
                        n9 = n + n2 * levelMap4.wid;
                        if (n9 >= levelMap4.fastSpots.length) {
                            flag5 = false;
                        } else {
                            var fastSpot: SpotFlags;
                            fastSpot = levelMap4.fastSpots[n9];
                            if (fastSpot != null && (rtLimit2 > 31 ? fastSpot.high : fastSpot.low) & 1 << rtLimit2 != 0) { flag5 = true; } else { flag5 = false; }
                        }
                    } else {
                        flag5 = true;
                    }
                    var flag6: Bool;
                    if (flag5) {
                        var levelMap5: LevelMap;
                        levelMap5 = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                        var levelMap6: LevelMap;
                        var flag7: Bool;
                        if (!(n3 >= 0 && n3 < levelMap5.wid && n4 >= 0 && n4 < levelMap5.hei) || levelMap5.hasColl(n3, n4) && levelMap5.collisions[n3 + n4 * levelMap5.wid] & 4 == 0) {
                            if (rtFlag) {
                                levelMap6 = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                                if (n3 >= 0 && n3 < levelMap6.wid && n4 >= 0 && n4 < levelMap6.hei) {
                                    if (levelMap6.collisions[n3 + n4 * levelMap6.wid] & 8 != 0) {
                                        if (levelMap6.hasColl(n3, n4 + 1)) {
                                            var rtIndex = n4 - 1;
                                            flag7 = n3 >= 0 && n3 < levelMap6.wid && rtIndex >= 0 && rtIndex < levelMap6.hei && levelMap6.collisions[n3 + (rtIndex) * levelMap6.wid] & 512 != 0;
                                        } else {
                                            flag7 = true;
                                        }
                                    } else {
                                        flag7 = false;
                                    }
                                } else {
                                    flag7 = false;
                                }
                            } else {
                                flag7 = false;
                            }
                        } else {
                            flag7 = true;
                        }
                        var flag8: Bool;
                        if (!flag7) {
                            var levelMap7: LevelMap;
                            levelMap7 = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                            var rtLimit3: Int;
                            rtLimit3 = cast(rtLimit, Int);
                            var n10: Int;
                            n10 = n3 + n4 * levelMap7.wid;
                            if (n10 >= levelMap7.fastSpots.length) {
                                flag8 = false;
                            } else {
                                var fastSpot2: SpotFlags;
                                fastSpot2 = levelMap7.fastSpots[n10];
                                if (fastSpot2 != null && (rtLimit3 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << rtLimit3 != 0) { flag8 = true; } else { flag8 = false; }
                            }
                        } else {
                            flag8 = true;
                        }
                        flag6 = !flag8;
                    } else {
                        flag6 = true;
                    }
                    if (flag6) {
                        flag3 = false;
                    } else {
                        var n11: Int;
                        n11 = n4 - n2;
                        var n12: Int;
                        n12 = n3 - n;
                        var n13: Int;
                        n13 = (n11 < 0 ? -n11 : n11);
                        var n14: Int;
                        n14 = (n12 < 0 ? -n12 : n12);
                        var flag9: Bool;
                        flag9 = n13 > n14;
                        if (flag9) {
                            n5 = n2;
                            n6 = n;
                            n7 = n4;
                            n8 = n3;
                        }
                        if (n7 < n5) {
                            var n15: Int;
                            n15 = n5;
                            n5 = n7;
                            n7 = n15;
                            var n16: Int;
                            n16 = n6;
                            n6 = n8;
                            n8 = n16;
                        }
                        var n17: Int;
                        n17 = n7 - n5;
                        var n18: Int;
                        n18 = n8 - n6;
                        var n19: Int;
                        var n20: Int = (n18 < 0 ? -n18 : n18);
                        n19 = Math.floor(n20);
                        var n21: Int;
                        n21 = Math.floor(n17 / 2.0);
                        var n22: Int;
                        n22 = n6;
                        var n23: Int;
                        n23 = (n6 < n8 ? 1 : -1);
                        var flag10: Bool;
                        flag10 = true;
                        if (flag9) {
                            for (i in n5...n7 + 1) {
                                var levelMap8: LevelMap;
                                levelMap8 = (rtOwner._level == null ? null : rtOwner._level.map);
                                var levelMap9: LevelMap;
                                var flag11: Bool;
                                if (!(n22 >= 0 && n22 < levelMap8.wid && i >= 0 && i < levelMap8.hei) || (n22 >= 0 && n22 < levelMap8.wid && i >= 0 && i < levelMap8.hei ? levelMap8.collisions[n22 + i * levelMap8.wid] & 1 != 0 : true) && levelMap8.collisions[n22 + i * levelMap8.wid] & 4 == 0) {
                                    if (rtFlag) {
                                        levelMap9 = (rtOwner._level == null ? null : rtOwner._level.map);
                                        if (n22 >= 0 && n22 < levelMap9.wid && i >= 0 && i < levelMap9.hei) {
                                            if (levelMap9.collisions[n22 + i * levelMap9.wid] & 8 != 0) {
                                                if (levelMap9.hasColl(n22, i + 1)) {
                                                    var rtIndex = i - 1;
                                                    flag11 = n22 >= 0 && n22 < levelMap9.wid && rtIndex >= 0 && rtIndex < levelMap9.hei && levelMap9.collisions[n22 + (rtIndex) * levelMap9.wid] & 512 != 0;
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
                                    var levelMap10: LevelMap;
                                    levelMap10 = (rtOwner._level == null ? null : rtOwner._level.map);
                                    var rtLimit4: Int;
                                    rtLimit4 = cast(rtLimit, Int);
                                    var wid4: Int;
                                    var n24: Int;
                                    n24 = n22 + i * levelMap10.wid;
                                    if (n24 >= levelMap10.fastSpots.length) {
                                        flag12 = false;
                                    } else {
                                        var fastSpot3: SpotFlags;
                                        fastSpot3 = levelMap10.fastSpots[n24];
                                        if (fastSpot3 != null && (rtLimit4 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << rtLimit4 != 0) { flag12 = true; } else { flag12 = false; }
                                    }
                                } else {
                                    flag12 = true;
                                }
                                if (!flag12) {
                                    flag10 = false;
                                    break;
                                }
                                n21 -= n19;
                                if (n21 < 0) {
                                    n22 += n23;
                                    n21 += n17;
                                }
                            }
                        } else {
                            for (i2 in n5...n7 + 1) {
                                var levelMap11: LevelMap;
                                levelMap11 = (rtOwner._level == null ? null : rtOwner._level.map);
                                var levelMap12: LevelMap;
                                var flag13: Bool;
                                if (!(i2 >= 0 && i2 < levelMap11.wid && n22 >= 0 && n22 < levelMap11.hei) || (i2 >= 0 && i2 < levelMap11.wid && n22 >= 0 && n22 < levelMap11.hei ? levelMap11.collisions[i2 + n22 * levelMap11.wid] & 1 != 0 : true) && levelMap11.collisions[i2 + n22 * levelMap11.wid] & 4 == 0) {
                                    if (rtFlag) {
                                        levelMap12 = (rtOwner._level == null ? null : rtOwner._level.map);
                                        if (i2 >= 0 && i2 < levelMap12.wid && n22 >= 0 && n22 < levelMap12.hei) {
                                            if (levelMap12.collisions[i2 + n22 * levelMap12.wid] & 8 != 0) {
                                                if (levelMap12.hasColl(i2, n22 + 1)) {
                                                    var rtIndex = n22 - 1;
                                                    flag13 = i2 >= 0 && i2 < levelMap12.wid && rtIndex >= 0 && rtIndex < levelMap12.hei && levelMap12.collisions[i2 + (rtIndex) * levelMap12.wid] & 512 != 0;
                                                } else {
                                                    flag13 = true;
                                                }
                                            } else {
                                                flag13 = false;
                                            }
                                        } else {
                                            flag13 = false;
                                        }
                                    } else {
                                        flag13 = false;
                                    }
                                } else {
                                    flag13 = true;
                                }
                                var flag14: Bool;
                                if (!flag13) {
                                    var levelMap13: LevelMap;
                                    levelMap13 = (rtOwner._level == null ? null : rtOwner._level.map);
                                    var rtLimit5: Int;
                                    rtLimit5 = cast(rtLimit, Int);
                                    var wid7: Int;
                                    var n25: Int;
                                    n25 = i2 + n22 * levelMap13.wid;
                                    if (n25 >= levelMap13.fastSpots.length) {
                                        flag14 = false;
                                    } else {
                                        var fastSpot4: SpotFlags;
                                        fastSpot4 = levelMap13.fastSpots[n25];
                                        if (fastSpot4 != null && (rtLimit5 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << rtLimit5 != 0) { flag14 = true; } else { flag14 = false; }
                                    }
                                } else {
                                    flag14 = true;
                                }
                                if (!flag14) {
                                    flag10 = false;
                                    break;
                                }
                                n21 -= n19;
                                if (n21 < 0) {
                                    n22 += n23;
                                    n21 += n17;
                                }
                            }
                        }
                        flag3 = flag10;
                    }
                } else {
                    var n26: Int;
                    n26 = n;
                    var n27: Int;
                    n27 = n2;
                    var n28: Int;
                    n28 = n3;
                    var n29: Int;
                    n29 = n4;
                    var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool);
                    isPositionEmptyWithoutOneWay = (rtFlag ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                    if (!(isPositionEmptyWithoutOneWay(n, n2) && isPositionEmptyWithoutOneWay(n3, n4))) {
                        flag3 = false;
                    } else {
                        var n30: Int;
                        n30 = n4 - n2;
                        var n31: Int;
                        n31 = n3 - n;
                        var n32: Int;
                        n32 = (n30 < 0 ? -n30 : n30);
                        var n33: Int;
                        n33 = (n31 < 0 ? -n31 : n31);
                        var flag15: Bool;
                        flag15 = n32 > n33;
                        if (flag15) {
                            n26 = n2;
                            n27 = n;
                            n28 = n4;
                            n29 = n3;
                        }
                        if (n28 < n26) {
                            var n34: Int;
                            n34 = n26;
                            n26 = n28;
                            n28 = n34;
                            var n35: Int;
                            n35 = n27;
                            n27 = n29;
                            n29 = n35;
                        }
                        var n36: Int;
                        n36 = n28 - n26;
                        var n37: Int;
                        n37 = n29 - n27;
                        var n38: Int;
                        var n39: Int = (n37 < 0 ? -n37 : n37);
                        n38 = Math.floor(n39);
                        var n40: Int;
                        n40 = Math.floor(n36 / 2.0);
                        var n41: Int;
                        n41 = n27;
                        var n42: Int;
                        n42 = (n27 < n29 ? 1 : -1);
                        var flag16: Bool;
                        flag16 = true;
                        if (flag15) {
                            for (i3 in n26...n28 + 1) {
                                if (!isPositionEmptyWithoutOneWay(n41, i3)) {
                                    flag16 = false;
                                    break;
                                }
                                n40 -= n38;
                                if (n40 < 0) {
                                    n41 += n42;
                                    n40 += n36;
                                }
                            }
                        } else {
                            for (i4 in n26...n28 + 1) {
                                if (!isPositionEmptyWithoutOneWay(i4, n41)) {
                                    flag16 = false;
                                    break;
                                }
                                n40 -= n38;
                                if (n40 < 0) {
                                    n41 += n42;
                                    n40 += n36;
                                }
                            }
                        }
                        flag3 = flag16;
                    }
                }
            }
        } else {
            flag3 = false;
        }
        var flag17: Bool;
        if (flag3) {
            var gameHero4: en.Hero = this._level.game.hero;
            flag17 = gameHero4._level != null && (gameHero4._level == null ? null : gameHero4._level.map) != null && ((gameHero4._level == null ? null : gameHero4._level.map).hasColl(gameHero4.cx, gameHero4.cy + 1) && gameHero4.yr >= (gameHero4._level == null ? null : gameHero4._level.map).getGroundYr(gameHero4.cx, gameHero4.cy, gameHero4.xr, gameHero4.yr) && gameHero4.dy == 0.0 || !gameHero4.ignoreSlopes && Math.abs(gameHero4.dy) < 0.1 && ({ var slopeMap: LevelMap = (gameHero4._level == null ? null : gameHero4._level.map); var slopeX: Int = gameHero4.cx; var slopeY: Int = gameHero4.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
        } else {
            flag17 = false;
        }
        if (flag17 && !this._level.game.hasCinematic() && !this.cd._hasSetF(1015021568, 99999.0 * this.cd.baseFps, false)) {
            this.checkForCine(this._level.game.hero);
        }
    }

    public function checkForCine(hero: en.Hero): Void {
        var user: User = (this._level == null ? null : this._level.game.user);
        this.progress = cast(user.story.getNpcProgress(NpcId.Architect), Int);
        if (this.progress == 0 && !pr.Game.ME.isBossRush()) {
            new BrArchitectFirstMet(this, hero);
        }
    }

    public function onEndCine(): Void {
        var user: User = (this._level == null ? null : this._level.game.user);
        user.story.incNpcProgress(NpcId.Architect);
        var user2: User = (this._level == null ? null : this._level.game.user);
        this.progress = cast(user2.story.getNpcProgress(NpcId.Architect), Int);
    }

    public function onSelectorClose(): Void {
        var user: User = (this._level == null ? null : this._level.game.user);
        user.story.setBitFlag(tool.HeadCheckHelper.guillainHeadFlagName, 1, true);
        if (tool.HeadCheckHelper.checkGuillainMeetHeads(null)) {
            this._level.game.log.head("Guillain");
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.npc.Architect.__eclids;
    }
}
