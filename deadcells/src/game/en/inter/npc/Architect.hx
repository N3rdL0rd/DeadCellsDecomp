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
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_architect1);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_architect2);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_architect3);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_architect4);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_architect5);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_architect6);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_architect7);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_architect8);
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
        var absDx: Float;
        if (!this._level.game.hasCinematic() && !this.cd.has("talking")) {
            var gameHero: en.Hero = this._level.game.hero;
            var dir: Int;
            if (gameHero == null) {
                dir = this.dir;
            } else {
                dir = ((this.cx + this.xr) * 24.0 > (gameHero.cx + gameHero.xr) * 24.0 ? -1 : 1);
            }
            var tooFar: Bool;
            if (dir != this.dir) {
                var dx: Float;
                dx = this._level.game.hero.cx - this.cx;
                absDx = (dx < 0.0 ? -dx : dx);
                tooFar = absDx >= 2.0;
            } else {
                tooFar = false;
            }
            this.setHeadFlip(tooFar);
        }
        var flag2: Bool;
        if (this.visible) {
            var gameHero2: en.Hero = this._level.game.hero;
            var value3: Float = (gameHero2 == null ? 99999.0 : Math.sqrt((gameHero2 == null ? 99999.0 : {
                var ratio: Float = 0.020833333333333332;
                var dx: Float = this.cx + this.xr - (gameHero2.cx + gameHero2.xr);
                var centerY: Float = this.cy + this.yr - ratio * this.hei - (gameHero2.cy + gameHero2.yr - ratio * gameHero2.hei);
                dx * dx + centerY * centerY;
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
                var cx: Int;
                cx = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                var centerCy: Int;
                centerCy = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                var gameHeroCx: Int;
                gameHeroCx = Std.int((gameHero3.cx + gameHero3.xr) * 24.0 / 24.0);
                var gameHeroCenterCy: Int;
                gameHeroCenterCy = Std.int(((gameHero3.cy + gameHero3.yr) * 24.0 - gameHero3.hei * 0.5) / 24.0);
                if (rtLimit != null) {
                    var n5: Int;
                    n5 = cx;
                    var n6: Int;
                    n6 = centerCy;
                    var n7: Int;
                    n7 = gameHeroCx;
                    var n8: Int;
                    n8 = gameHeroCenterCy;
                    var levelMap2: LevelMap;
                    levelMap2 = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                    var levelMap3: LevelMap;
                    var flag4: Bool;
                    if (!(cx >= 0 && cx < levelMap2.wid && centerCy >= 0 && centerCy < levelMap2.hei) || levelMap2.hasColl(cx, centerCy) && levelMap2.collisions[cx + centerCy * levelMap2.wid] & 4 == 0) {
                        if (rtFlag) {
                            levelMap3 = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                            if (cx >= 0 && cx < levelMap3.wid && centerCy >= 0 && centerCy < levelMap3.hei) {
                                if (levelMap3.collisions[cx + centerCy * levelMap3.wid] & 8 != 0) {
                                    if (levelMap3.hasColl(cx, centerCy + 1)) {
                                        var rtIndex = centerCy - 1;
                                        flag4 = cx >= 0 && cx < levelMap3.wid && rtIndex >= 0 && rtIndex < levelMap3.hei && levelMap3.collisions[cx + (rtIndex) * levelMap3.wid] & 512 != 0;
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
                        var cellIdx: Int;
                        cellIdx = cx + centerCy * levelMap4.wid;
                        if (cellIdx >= levelMap4.fastSpots.length) {
                            flag5 = false;
                        } else {
                            var fastSpot: SpotFlags;
                            fastSpot = levelMap4.fastSpots[cellIdx];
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
                        if (!(gameHeroCx >= 0 && gameHeroCx < levelMap5.wid && gameHeroCenterCy >= 0 && gameHeroCenterCy < levelMap5.hei) || levelMap5.hasColl(gameHeroCx, gameHeroCenterCy) && levelMap5.collisions[gameHeroCx + gameHeroCenterCy * levelMap5.wid] & 4 == 0) {
                            if (rtFlag) {
                                levelMap6 = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                                if (gameHeroCx >= 0 && gameHeroCx < levelMap6.wid && gameHeroCenterCy >= 0 && gameHeroCenterCy < levelMap6.hei) {
                                    if (levelMap6.collisions[gameHeroCx + gameHeroCenterCy * levelMap6.wid] & 8 != 0) {
                                        if (levelMap6.hasColl(gameHeroCx, gameHeroCenterCy + 1)) {
                                            var rtIndex = gameHeroCenterCy - 1;
                                            flag7 = gameHeroCx >= 0 && gameHeroCx < levelMap6.wid && rtIndex >= 0 && rtIndex < levelMap6.hei && levelMap6.collisions[gameHeroCx + (rtIndex) * levelMap6.wid] & 512 != 0;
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
                            var cellIdx: Int;
                            cellIdx = gameHeroCx + gameHeroCenterCy * levelMap7.wid;
                            if (cellIdx >= levelMap7.fastSpots.length) {
                                flag8 = false;
                            } else {
                                var fastSpot2: SpotFlags;
                                fastSpot2 = levelMap7.fastSpots[cellIdx];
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
                        var diff: Int;
                        diff = gameHeroCenterCy - centerCy;
                        var diff2: Int;
                        diff2 = gameHeroCx - cx;
                        var absDiff: Int;
                        absDiff = (diff < 0 ? -diff : diff);
                        var absDiff2: Int;
                        absDiff2 = (diff2 < 0 ? -diff2 : diff2);
                        var flag9: Bool;
                        flag9 = absDiff > absDiff2;
                        if (flag9) {
                            n5 = centerCy;
                            n6 = cx;
                            n7 = gameHeroCenterCy;
                            n8 = gameHeroCx;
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
                        var diff3: Int;
                        diff3 = n7 - n5;
                        var diff4: Int;
                        diff4 = n8 - n6;
                        var absDiff4: Int;
                        var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                        absDiff4 = Math.floor(absDiff3);
                        var n21: Int;
                        n21 = Math.floor(diff3 / 2.0);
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
                                    var cellIdx: Int;
                                    cellIdx = n22 + i * levelMap10.wid;
                                    if (cellIdx >= levelMap10.fastSpots.length) {
                                        flag12 = false;
                                    } else {
                                        var fastSpot3: SpotFlags;
                                        fastSpot3 = levelMap10.fastSpots[cellIdx];
                                        if (fastSpot3 != null && (rtLimit4 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << rtLimit4 != 0) { flag12 = true; } else { flag12 = false; }
                                    }
                                } else {
                                    flag12 = true;
                                }
                                if (!flag12) {
                                    flag10 = false;
                                    break;
                                }
                                n21 -= absDiff4;
                                if (n21 < 0) {
                                    n22 += n23;
                                    n21 += diff3;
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
                                    var cellIdx: Int;
                                    cellIdx = i2 + n22 * levelMap13.wid;
                                    if (cellIdx >= levelMap13.fastSpots.length) {
                                        flag14 = false;
                                    } else {
                                        var fastSpot4: SpotFlags;
                                        fastSpot4 = levelMap13.fastSpots[cellIdx];
                                        if (fastSpot4 != null && (rtLimit5 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << rtLimit5 != 0) { flag14 = true; } else { flag14 = false; }
                                    }
                                } else {
                                    flag14 = true;
                                }
                                if (!flag14) {
                                    flag10 = false;
                                    break;
                                }
                                n21 -= absDiff4;
                                if (n21 < 0) {
                                    n22 += n23;
                                    n21 += diff3;
                                }
                            }
                        }
                        flag3 = flag10;
                    }
                } else {
                    var n26: Int;
                    n26 = cx;
                    var n27: Int;
                    n27 = centerCy;
                    var n28: Int;
                    n28 = gameHeroCx;
                    var n29: Int;
                    n29 = gameHeroCenterCy;
                    var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool);
                    isPositionEmptyWithoutOneWay = (rtFlag ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                    if (!(isPositionEmptyWithoutOneWay(cx, centerCy) && isPositionEmptyWithoutOneWay(gameHeroCx, gameHeroCenterCy))) {
                        flag3 = false;
                    } else {
                        var diff: Int;
                        diff = gameHeroCenterCy - centerCy;
                        var diff2: Int;
                        diff2 = gameHeroCx - cx;
                        var absDiff: Int;
                        absDiff = (diff < 0 ? -diff : diff);
                        var absDiff2: Int;
                        absDiff2 = (diff2 < 0 ? -diff2 : diff2);
                        var flag15: Bool;
                        flag15 = absDiff > absDiff2;
                        if (flag15) {
                            n26 = centerCy;
                            n27 = cx;
                            n28 = gameHeroCenterCy;
                            n29 = gameHeroCx;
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
                        var diff3: Int;
                        diff3 = n28 - n26;
                        var diff4: Int;
                        diff4 = n29 - n27;
                        var absDiff4: Int;
                        var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                        absDiff4 = Math.floor(absDiff3);
                        var n40: Int;
                        n40 = Math.floor(diff3 / 2.0);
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
                                n40 -= absDiff4;
                                if (n40 < 0) {
                                    n41 += n42;
                                    n40 += diff3;
                                }
                            }
                        } else {
                            for (i4 in n26...n28 + 1) {
                                if (!isPositionEmptyWithoutOneWay(i4, n41)) {
                                    flag16 = false;
                                    break;
                                }
                                n40 -= absDiff4;
                                if (n40 < 0) {
                                    n41 += n42;
                                    n40 += diff3;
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
        if (flag17 && !this._level.game.hasCinematic() && !this.cd.hasSetS("cineStarted", 99999.0, false)) {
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
