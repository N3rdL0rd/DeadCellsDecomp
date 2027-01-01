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
    @:generated public static var __eclids: Array<Int> = [34862, 151, 47977, 38538];

    public var headFlip: Bool = false;

    public function new(lvl: pr.Level, r: Room) {
        super(lvl, NpcId.Blacksmith);
        super.autoPlace(r, "blacksmith", -1);
        this.xr = 0.5;
        this.radius = 36.0;
        this.hei = this.radius * 3.5;
        super.set_targetable(false);
        super.disableAllPhysics();
    }

    public function openUI(): Void {
        var user: User = (this._level == null ? null : this._level.game.user);
        user.story.counters.set("sawForge", 1);
        super.closeAllSays();
        new ForgeLegendary();
    }

    public override function initSpeechDeck(): Void {
        this.speechSfxDeck = new RandDeck(null);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_forge1);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_forge2);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_forge3);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_forge4);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_forge5);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_forge6);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_forge7);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_forge8);
        this.speechSfxDeck.shuffle();
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        super.onActivate(by, lp);
        if (this.cd.has("talked")) {
            this.openUI();
            return;
        }
        if (this.progress == 0) {
            var cd2: tool.Cooldown = this.cd;
            cd2.setF("talked", 99999.0 * this.cd.baseFps, false);
            new MeetBlacksmith(this);
        } else {
            this.openUI();
        }
    }

    public override function initGfx(): Void {
        super.initGfx();
        var isPurple: Bool = this._level.map.infos.dlcId == Data.DlcKind.Purple;
        super.initSprite(Assets.lib.get("atlas/blacksmith.atlas"), (isPurple ? "npcBlacksmithIdlePurple" : "npcBlacksmithIdle"), null, null, null, null, null, null);
        this.spr.get_anim().registerStateAnim((isPurple ? "npcBlacksmithIdleFlipPurple" : "npcBlacksmithIdleFlip"), 1, 0.2, () -> this.headFlip);
        this.spr.get_anim().registerStateAnim((isPurple ? "npcBlacksmithIdlePurple" : "npcBlacksmithIdle"), 0, 0.2, null);
    }

    public override function onFocus(): Void {
        super.onFocus();
        var e: LightTip = super.createLightTip(null);
        e.addActivate(Lang.t._("Parler"), null, null);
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
        var flag: Bool;
        var levelMap: LevelMap;
        var cx2: Int;
        var cy2: Int;
        var tr0_var361_2: Bool;
        var n: Int;
        var n2: Int;
        var n3: Int;
        var n4: Int;
        var n5: Int;
        var n6: Int;
        var n7: Int;
        var n8: Int;
        var levelMap2: LevelMap;
        var levelMap3: LevelMap;
        var flag2: Bool;
        var levelMap4: LevelMap;
        var n9: Int;
        var n10: Int;
        var flag3: Bool;
        var spotFlags: SpotFlags;
        var n11: Int;
        var levelMap5: LevelMap;
        var levelMap6: LevelMap;
        var flag4: Bool;
        var levelMap7: LevelMap;
        var n12: Int;
        var n13: Int;
        var flag5: Bool;
        var spotFlags2: SpotFlags;
        var n14: Int;
        var flag6: Bool;
        var n15: Int;
        var n16: Int;
        var n17: Int;
        var n18: Int;
        var flag7: Bool;
        var n19: Int;
        var n20: Int;
        var n21: Int;
        var n22: Int;
        var n23: Int;
        var n24: Int;
        var n25: Int;
        var n26: Int;
        var flag8: Bool;
        var n27: Int;
        var levelMap8: LevelMap;
        var wid2: Int;
        var flag9: Bool;
        var wid3: Int;
        var levelMap9: LevelMap;
        var list: Array<Int>;
        var n28: Int;
        var n29: Int;
        var n30: Int;
        var flag10: Bool;
        var levelMap10: LevelMap;
        var n31: Int;
        var wid4: Int;
        var n32: Int;
        var flag11: Bool;
        var fastSpots2: Array<SpotFlags>;
        var spotFlags3: SpotFlags;
        var n33: Int;
        var n34: Int;
        var n35: Int;
        var levelMap11: LevelMap;
        var wid5: Int;
        var flag12: Bool;
        var wid6: Int;
        var levelMap12: LevelMap;
        var list2: Array<Int>;
        var n36: Int;
        var n37: Int;
        var n38: Int;
        var flag13: Bool;
        var levelMap13: LevelMap;
        var n39: Int;
        var wid7: Int;
        var n40: Int;
        var flag14: Bool;
        var fastSpots3: Array<SpotFlags>;
        var spotFlags4: SpotFlags;
        var n41: Int;
        var n42: Int;
        var n43: Int;
        var n44: Int;
        var n45: Int;
        var n46: Int;
        var fn: ((Int, Int) -> Bool);
        var n47: Int;
        var n48: Int;
        var n49: Int;
        var n50: Int;
        var flag15: Bool;
        var n51: Int;
        var n52: Int;
        var n53: Int;
        var n54: Int;
        var n55: Int;
        var n56: Int;
        var n57: Int;
        var n58: Int;
        var flag16: Bool;
        var n59: Int;
        var flag17: Bool;
        var n60: Int;
        var n61: Int;
        var flag18: Bool;
        var n62: Int;
        var levelMap14: LevelMap;
        var levelMap15: LevelMap;
        var cx3: Int;
        var n63: Int;
        var yr2: Float;
        var levelMap16: LevelMap;
        var levelMap17: LevelMap;
        var n64: Int;
        var n65: Int;
        var flag22: Bool;
        var levelMap18: LevelMap;
        var cx4: Int;
        var cy3: Int;
        var tr1_var361_2: Bool;
        var n66: Int;
        var n67: Int;
        var n68: Int;
        var n69: Int;
        var n70: Int;
        var n71: Int;
        var n72: Int;
        var n73: Int;
        var levelMap19: LevelMap;
        var levelMap20: LevelMap;
        var flag23: Bool;
        var levelMap21: LevelMap;
        var n74: Int;
        var n75: Int;
        var flag24: Bool;
        var spotFlags5: SpotFlags;
        var n76: Int;
        var levelMap22: LevelMap;
        var levelMap23: LevelMap;
        var flag25: Bool;
        var levelMap24: LevelMap;
        var n77: Int;
        var n78: Int;
        var flag19: Bool;
        var spotFlags6: SpotFlags;
        var n79: Int;
        var flag26: Bool;
        var n80: Int;
        var n81: Int;
        var n82: Int;
        var n83: Int;
        var flag27: Bool;
        var n84: Int;
        var n85: Int;
        var n86: Int;
        var n87: Int;
        var n88: Int;
        var n89: Int;
        var n90: Int;
        var n91: Int;
        var flag28: Bool;
        var n92: Int;
        var levelMap25: LevelMap;
        var wid8: Int;
        var flag29: Bool;
        var wid9: Int;
        var levelMap26: LevelMap;
        var list3: Array<Int>;
        var n93: Int;
        var n94: Int;
        var n95: Int;
        var flag20: Bool;
        var levelMap27: LevelMap;
        var n96: Int;
        var wid10: Int;
        var n97: Int;
        var flag21: Bool;
        var fastSpots4: Array<SpotFlags>;
        var spotFlags7: SpotFlags;
        var n98: Int;
        var n99: Int;
        var n100: Int;
        var levelMap28: LevelMap;
        var wid11: Int;
        var flag30: Bool;
        var wid12: Int;
        var levelMap29: LevelMap;
        var list4: Array<Int>;
        var n101: Int;
        var n102: Int;
        var n103: Int;
        var flag31: Bool;
        var levelMap30: LevelMap;
        var n104: Int;
        var wid13: Int;
        var n105: Int;
        var flag32: Bool;
        var fastSpots5: Array<SpotFlags>;
        var spotFlags8: SpotFlags;
        var n106: Int;
        var n107: Int;
        var n108: Int;
        var n109: Int;
        var n110: Int;
        var n111: Int;
        var fn2: ((Int, Int) -> Bool);
        var n112: Int;
        var n113: Int;
        var n114: Int;
        var n115: Int;
        var flag33: Bool;
        var n116: Int;
        var n117: Int;
        var n118: Int;
        var n119: Int;
        var n120: Int;
        var n121: Int;
        var n122: Int;
        var n123: Int;
        var flag34: Bool;
        var n124: Int;
        var flag35: Bool;
        var n125: Int;
        var n126: Int;
        var flag36: Bool;
        var n127: Int;
        super.fixedUpdate();
        if (!this.cd.has("talked") && this.progress == 0) {
            var gameHero: en.Hero = this._level.game.hero;
            var levelMap: level.LevelMap;
            var levelMap2: level.LevelMap;
            var levelMap3: level.LevelMap;
            var levelMap4: level.LevelMap;
            var fastSpot: level.LevelTypes.SpotFlags;
            var levelMap5: level.LevelMap;
            var levelMap6: level.LevelMap;
            var levelMap7: level.LevelMap;
            var fastSpot2: level.LevelTypes.SpotFlags;
            var tr0_var354: Int;
            var levelMap8: level.LevelMap;
            var levelMap9: level.LevelMap;
            var levelMap10: level.LevelMap;
            var fastSpot3: level.LevelTypes.SpotFlags;
            var levelMap11: level.LevelMap;
            var levelMap12: level.LevelMap;
            var levelMap13: level.LevelMap;
            var fastSpot4: level.LevelTypes.SpotFlags;
            var tr0_var615: Int;
            var tr0_rtFlag0:Bool = false;
            var tr0_rtLimit0:Null<Int> = null;
            var tr0_rtOwner0:Entity = this;
            var hasColl: Bool;
            if (Std.is(gameHero, en.inter.Door) || Std.is(gameHero, en.active.EtheralDoorSocle)) {
                if (this._level == null) {
                    levelMap = null;
                } else {
                    levelMap = this._level.map;
                }
                var tr0_eCx: Int = gameHero.cx;
                var tr0_eCy: Int = gameHero.cy;
                hasColl = levelMap.hasColl(tr0_eCx, tr0_eCy);
            } else {
                hasColl = false;
            }
            if (hasColl) {
                tr0_var361_2 = super.sightCheckCase(gameHero.cx - 1, gameHero.cy, (null : Null<Int>)) || super.sightCheckCase(gameHero.cx + 1, gameHero.cy, (null : Null<Int>));
            } else {
                var cx: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                var centerCy: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                var gameHeroCx: Int = Std.int((gameHero.cx + gameHero.xr) * 24.0 / 24.0);
                var gameHeroCenterCy: Int = Std.int(((gameHero.cy + gameHero.yr) * 24.0 - gameHero.hei * 0.5) / 24.0);
                if (tr0_rtLimit0 != null) {
                    var tr0_var127: Int = cx;
                    var tr0_var29: Int = centerCy;
                    var tr0_var30: Int = gameHeroCx;
                    var tr0_var31: Int = gameHeroCenterCy;
                    if ((this : Entity)._level == null) {
                        levelMap2 = null;
                    } else {
                        levelMap2 = (this : Entity)._level.map;
                    }
                    var tr0_var37: Bool;
                    if (!(cx >= 0 && cx < levelMap2.wid && centerCy >= 0 && centerCy < levelMap2.hei) || levelMap2.hasColl(cx, centerCy) && levelMap2.collisions[cx + centerCy * levelMap2.wid] & 4 == 0) {
                        if (tr0_rtFlag0) {
                            if ((this : Entity)._level == null) {
                                levelMap3 = null;
                            } else {
                                levelMap3 = (this : Entity)._level.map;
                            }
                            if (cx >= 0 && cx < levelMap3.wid && centerCy >= 0 && centerCy < levelMap3.hei) {
                                if (levelMap3.collisions[cx + centerCy * levelMap3.wid] & 8 != 0) {
                                    if (levelMap3.hasColl(cx, centerCy + 1)) {
                                        var tr0_rtIndex = centerCy - 1;
                                        tr0_var37 = cx >= 0 && cx < levelMap3.wid && tr0_rtIndex >= 0 && tr0_rtIndex < levelMap3.hei && levelMap3.collisions[cx + (tr0_rtIndex) * levelMap3.wid] & 512 != 0;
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
                            levelMap4 = null;
                        } else {
                            levelMap4 = (this : Entity)._level.map;
                        }
                        var tr0_var217: Int = cast(tr0_rtLimit0, Int);
                        var cellIdx: Int = cx + centerCy * levelMap4.wid;
                        if (cellIdx >= levelMap4.fastSpots.length) {
                            tr0_var40 = false;
                        } else {
                            fastSpot = levelMap4.fastSpots[cellIdx];
                            if (fastSpot != null && (tr0_var217 > 31 ? fastSpot.high : fastSpot.low) & 1 << tr0_var217 != 0) { tr0_var40 = true; } else { tr0_var40 = false; }
                        }
                    } else {
                        tr0_var40 = true;
                    }
                    var tr0_var341: Bool;
                    if (tr0_var40) {
                        if ((this : Entity)._level == null) {
                            levelMap5 = null;
                        } else {
                            levelMap5 = (this : Entity)._level.map;
                        }
                        var tr0_var44: Bool;
                        if (!(gameHeroCx >= 0 && gameHeroCx < levelMap5.wid && gameHeroCenterCy >= 0 && gameHeroCenterCy < levelMap5.hei) || levelMap5.hasColl(gameHeroCx, gameHeroCenterCy) && levelMap5.collisions[gameHeroCx + gameHeroCenterCy * levelMap5.wid] & 4 == 0) {
                            if (tr0_rtFlag0) {
                                if ((this : Entity)._level == null) {
                                    levelMap6 = null;
                                } else {
                                    levelMap6 = (this : Entity)._level.map;
                                }
                                if (gameHeroCx >= 0 && gameHeroCx < levelMap6.wid && gameHeroCenterCy >= 0 && gameHeroCenterCy < levelMap6.hei) {
                                    if (levelMap6.collisions[gameHeroCx + gameHeroCenterCy * levelMap6.wid] & 8 != 0) {
                                        if (levelMap6.hasColl(gameHeroCx, gameHeroCenterCy + 1)) {
                                            var tr0_rtIndex = gameHeroCenterCy - 1;
                                            tr0_var44 = gameHeroCx >= 0 && gameHeroCx < levelMap6.wid && tr0_rtIndex >= 0 && tr0_rtIndex < levelMap6.hei && levelMap6.collisions[gameHeroCx + (tr0_rtIndex) * levelMap6.wid] & 512 != 0;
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
                                levelMap7 = null;
                            } else {
                                levelMap7 = (this : Entity)._level.map;
                            }
                            var tr0_var324: Int = cast(tr0_rtLimit0, Int);
                            var cellIdx: Int = gameHeroCx + gameHeroCenterCy * levelMap7.wid;
                            if (cellIdx >= levelMap7.fastSpots.length) {
                                tr0_var45 = false;
                            } else {
                                fastSpot2 = levelMap7.fastSpots[cellIdx];
                                if (fastSpot2 != null && (tr0_var324 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << tr0_var324 != 0) { tr0_var45 = true; } else { tr0_var45 = false; }
                            }
                        } else {
                            tr0_var45 = true;
                        }
                        tr0_var341 = !tr0_var45;
                    } else {
                        tr0_var341 = true;
                    }
                    if (tr0_var341) {
                        tr0_var361_2 = false;
                    } else {
                        var diff: Int = gameHeroCenterCy - centerCy;
                        var diff2: Int = gameHeroCx - cx;
                        var absDiff: Int = (diff < 0 ? -diff : diff);
                        var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
                        var tr0_var350: Bool = absDiff > absDiff2;
                        if (tr0_var350) {
                            tr0_var127 = centerCy;
                            tr0_var29 = cx;
                            tr0_var30 = gameHeroCenterCy;
                            tr0_var31 = gameHeroCx;
                        }
                        if (tr0_var30 < tr0_var127) {
                            var tr0_var351: Int = tr0_var127;
                            tr0_var127 = tr0_var30;
                            tr0_var30 = tr0_var351;
                            var tr0_var352: Int = tr0_var29;
                            tr0_var29 = tr0_var31;
                            tr0_var31 = tr0_var352;
                        }
                        var diff3: Int = tr0_var30 - tr0_var127;
                        var diff4: Int = tr0_var31 - tr0_var29;
                        var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                        var absDiff4: Int = Math.floor(absDiff3);
                        var tr0_var360: Int = Math.floor(diff3 / 2.0);
                        var tr0_var49: Int = tr0_var29;
                        var tr0_var50: Int = (tr0_var29 < tr0_var31 ? 1 : -1);
                        var tr0_var361: Bool = true;
                        if (tr0_var350) {
                            for (i in tr0_var127...(tr0_var30 + 1)) {
                                if (tr0_rtOwner0._level == null) {
                                    levelMap8 = null;
                                } else {
                                    levelMap8 = tr0_rtOwner0._level.map;
                                }
                                var tr0_var58: Bool;
                                if (!(tr0_var49 >= 0 && tr0_var49 < levelMap8.wid && i >= 0 && i < levelMap8.hei) || (tr0_var49 >= 0 && tr0_var49 < levelMap8.wid && i >= 0 && i < levelMap8.hei ? levelMap8.collisions[tr0_var49 + i * levelMap8.wid] & 1 != 0 : true) && levelMap8.collisions[tr0_var49 + i * levelMap8.wid] & 4 == 0) {
                                    if (tr0_rtFlag0) {
                                        if (tr0_rtOwner0._level == null) {
                                            levelMap9 = null;
                                        } else {
                                            levelMap9 = tr0_rtOwner0._level.map;
                                        }
                                        if (tr0_var49 >= 0 && tr0_var49 < levelMap9.wid && i >= 0 && i < levelMap9.hei) {
                                            if (levelMap9.collisions[tr0_var49 + i * levelMap9.wid] & 8 != 0) {
                                                if (levelMap9.hasColl(tr0_var49, i + 1)) {
                                                    var tr0_rtIndex = i - 1;
                                                    tr0_var58 = tr0_var49 >= 0 && tr0_var49 < levelMap9.wid && tr0_rtIndex >= 0 && tr0_rtIndex < levelMap9.hei && levelMap9.collisions[tr0_var49 + (tr0_rtIndex) * levelMap9.wid] & 512 != 0;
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
                                        levelMap10 = null;
                                    } else {
                                        levelMap10 = tr0_rtOwner0._level.map;
                                    }
                                    var tr0_var453: Int = cast(tr0_rtLimit0, Int);
                                    var cellIdx: Int = tr0_var49 + i * levelMap10.wid;
                                    if (cellIdx >= levelMap10.fastSpots.length) {
                                        tr0_var60 = false;
                                    } else {
                                        fastSpot3 = levelMap10.fastSpots[cellIdx];
                                        if (fastSpot3 != null && (tr0_var453 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << tr0_var453 != 0) { tr0_var60 = true; } else { tr0_var60 = false; }
                                    }
                                } else {
                                    tr0_var60 = true;
                                }
                                if (!tr0_var60) {
                                    tr0_var361 = false;
                                    break;
                                }
                                var diff: Int = tr0_var360 - absDiff4;
                                tr0_var360 = diff;
                                if (diff < 0) {
                                    tr0_var49 += tr0_var50;
                                    tr0_var360 += diff3;
                                }
                            }
                        } else {
                            for (i in tr0_var127...(tr0_var30 + 1)) {
                                if (tr0_rtOwner0._level == null) {
                                    levelMap11 = null;
                                } else {
                                    levelMap11 = tr0_rtOwner0._level.map;
                                }
                                var tr0_var571: Bool;
                                if (!(i >= 0 && i < levelMap11.wid && tr0_var49 >= 0 && tr0_var49 < levelMap11.hei) || (i >= 0 && i < levelMap11.wid && tr0_var49 >= 0 && tr0_var49 < levelMap11.hei ? levelMap11.collisions[i + tr0_var49 * levelMap11.wid] & 1 != 0 : true) && levelMap11.collisions[i + tr0_var49 * levelMap11.wid] & 4 == 0) {
                                    if (tr0_rtFlag0) {
                                        if (tr0_rtOwner0._level == null) {
                                            levelMap12 = null;
                                        } else {
                                            levelMap12 = tr0_rtOwner0._level.map;
                                        }
                                        if (i >= 0 && i < levelMap12.wid && tr0_var49 >= 0 && tr0_var49 < levelMap12.hei) {
                                            if (levelMap12.collisions[i + tr0_var49 * levelMap12.wid] & 8 != 0) {
                                                if (levelMap12.hasColl(i, tr0_var49 + 1)) {
                                                    var tr0_rtIndex = tr0_var49 - 1;
                                                    tr0_var571 = i >= 0 && i < levelMap12.wid && tr0_rtIndex >= 0 && tr0_rtIndex < levelMap12.hei && levelMap12.collisions[i + (tr0_rtIndex) * levelMap12.wid] & 512 != 0;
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
                                        levelMap13 = null;
                                    } else {
                                        levelMap13 = tr0_rtOwner0._level.map;
                                    }
                                    var tr0_var575: Int = cast(tr0_rtLimit0, Int);
                                    var cellIdx: Int = i + tr0_var49 * levelMap13.wid;
                                    if (cellIdx >= levelMap13.fastSpots.length) {
                                        tr0_var581 = false;
                                    } else {
                                        fastSpot4 = levelMap13.fastSpots[cellIdx];
                                        if (fastSpot4 != null && (tr0_var575 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << tr0_var575 != 0) { tr0_var581 = true; } else { tr0_var581 = false; }
                                    }
                                } else {
                                    tr0_var581 = true;
                                }
                                if (!tr0_var581) {
                                    tr0_var361 = false;
                                    break;
                                }
                                var diff: Int = tr0_var360 - absDiff4;
                                tr0_var360 = diff;
                                if (diff < 0) {
                                    tr0_var49 += tr0_var50;
                                    tr0_var360 += diff3;
                                }
                            }
                        }
                        tr0_var361_2 = tr0_var361;
                    }
                } else {
                    var tr0_var598: Int = cx;
                    var tr0_var599: Int = centerCy;
                    var tr0_var600: Int = gameHeroCx;
                    var tr0_var601: Int = gameHeroCenterCy;
                    var tr0_var61: ((Int, Int) -> Bool) = (tr0_rtFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                    if (!(tr0_var61(cx, centerCy) && tr0_var61(gameHeroCx, gameHeroCenterCy))) {
                        tr0_var361_2 = false;
                    } else {
                        var diff: Int = gameHeroCenterCy - centerCy;
                        var diff2: Int = gameHeroCx - cx;
                        var absDiff: Int = (diff < 0 ? -diff : diff);
                        var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
                        var tr0_var611: Bool = absDiff > absDiff2;
                        if (tr0_var611) {
                            tr0_var598 = centerCy;
                            tr0_var599 = cx;
                            tr0_var600 = gameHeroCenterCy;
                            tr0_var601 = gameHeroCx;
                        }
                        if (tr0_var600 < tr0_var598) {
                            var tr0_var612: Int = tr0_var598;
                            tr0_var598 = tr0_var600;
                            tr0_var600 = tr0_var612;
                            var tr0_var613: Int = tr0_var599;
                            tr0_var599 = tr0_var601;
                            tr0_var601 = tr0_var613;
                        }
                        var diff3: Int = tr0_var600 - tr0_var598;
                        var diff4: Int = tr0_var601 - tr0_var599;
                        var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                        var absDiff4: Int = Math.floor(absDiff3);
                        var tr0_var623: Int = Math.floor(diff3 / 2.0);
                        var tr0_var624: Int = tr0_var599;
                        var tr0_var625: Int = (tr0_var599 < tr0_var601 ? 1 : -1);
                        var tr0_var626: Bool = true;
                        if (tr0_var611) {
                            for (i in tr0_var598...(tr0_var600 + 1)) {
                                if (!tr0_var61(tr0_var624, i)) {
                                    tr0_var626 = false;
                                    break;
                                }
                                var diff: Int = tr0_var623 - absDiff4;
                                tr0_var623 = diff;
                                if (diff < 0) {
                                    tr0_var624 += tr0_var625;
                                    tr0_var623 += diff3;
                                }
                            }
                        } else {
                            for (i in tr0_var598...(tr0_var600 + 1)) {
                                if (!tr0_var61(i, tr0_var624)) {
                                    tr0_var626 = false;
                                    break;
                                }
                                var diff: Int = tr0_var623 - absDiff4;
                                tr0_var623 = diff;
                                if (diff < 0) {
                                    tr0_var624 += tr0_var625;
                                    tr0_var623 += diff3;
                                }
                            }
                        }
                        tr0_var361_2 = tr0_var626;
                    }
                }
            }
        } else {
            tr0_var361_2 = false;
        }
        var inRange: Bool;
        if (tr0_var361_2) {
            var gameHero2: en.Hero = this._level.game.hero;
            var dist: Float;
            if (gameHero2 == null) {
                dist = 99999.0;
            } else {
                var distSq: Float;
                if (gameHero2 == null) {
                    distSq = 99999.0;
                } else {
                    var dx: Float = this.cx + this.xr - (gameHero2.cx + gameHero2.xr);
                    var centerY: Float = this.cy + this.yr - 0.020833333333333332 * this.hei - (gameHero2.cy + gameHero2.yr - 0.020833333333333332 * gameHero2.hei);
                    distSq = dx * dx + centerY * centerY;
                }
                dist = Math.sqrt(distSq);
            }
            inRange = dist <= 8.0;
        } else {
            inRange = false;
        }
        var flag38: Bool;
        if (inRange) {
            var gameHero3: en.Hero = this._level.game.hero;
            flag38 = gameHero3._level != null && (gameHero3._level == null ? null : gameHero3._level.map) != null && ((gameHero3._level == null ? null : gameHero3._level.map).hasColl(gameHero3.cx, gameHero3.cy + 1) && gameHero3.yr >= (gameHero3._level == null ? null : gameHero3._level.map).getGroundYr(gameHero3.cx, gameHero3.cy, gameHero3.xr, gameHero3.yr) && gameHero3.dy == 0.0 || !gameHero3.ignoreSlopes && Math.abs(gameHero3.dy) < 0.1 && ({ var slopeMap: LevelMap = (gameHero3._level == null ? null : gameHero3._level.map); var slopeX: Int = gameHero3.cx; var slopeY: Int = gameHero3.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
        } else {
            flag38 = false;
        }
        if (flag38 && this.cy == this._level.game.hero.cy) {
            this.onActivate(this._level.game.hero, false);
        }
        var flag39: Bool;
        if (!this._level.game.hasCinematic()) {
            var gameHero4: en.Hero = this._level.game.hero;
            var distSq: Float;
            if (gameHero4 == null) {
                distSq = 99999.0;
            } else {
                var dx: Float = this.cx + this.xr - (gameHero4.cx + gameHero4.xr);
                var centerY: Float = this.cy + this.yr - 0.020833333333333332 * this.hei - (gameHero4.cy + gameHero4.yr - 0.020833333333333332 * gameHero4.hei);
                distSq = dx * dx + centerY * centerY;
            }
            flag39 = distSq <= 169.0;
        } else {
            flag39 = false;
        }
        if (flag39) {
            var gameHero5: en.Hero = this._level.game.hero;
            var levelMap: level.LevelMap;
            var levelMap2: level.LevelMap;
            var levelMap3: level.LevelMap;
            var levelMap4: level.LevelMap;
            var fastSpot: level.LevelTypes.SpotFlags;
            var levelMap5: level.LevelMap;
            var levelMap6: level.LevelMap;
            var levelMap7: level.LevelMap;
            var fastSpot2: level.LevelTypes.SpotFlags;
            var tr1_var354: Int;
            var levelMap8: level.LevelMap;
            var levelMap9: level.LevelMap;
            var levelMap10: level.LevelMap;
            var fastSpot3: level.LevelTypes.SpotFlags;
            var levelMap11: level.LevelMap;
            var levelMap12: level.LevelMap;
            var levelMap13: level.LevelMap;
            var fastSpot4: level.LevelTypes.SpotFlags;
            var tr1_var615: Int;
            var tr1_rtFlag0:Bool = false;
            var tr1_rtLimit0:Null<Int> = null;
            var tr1_rtOwner0:Entity = this;
            var hasColl: Bool;
            if (Std.is(gameHero5, en.inter.Door) || Std.is(gameHero5, en.active.EtheralDoorSocle)) {
                if (this._level == null) {
                    levelMap = null;
                } else {
                    levelMap = this._level.map;
                }
                var tr1_eCx: Int = gameHero5.cx;
                var tr1_eCy: Int = gameHero5.cy;
                hasColl = levelMap.hasColl(tr1_eCx, tr1_eCy);
            } else {
                hasColl = false;
            }
            if (hasColl) {
                tr1_var361_2 = super.sightCheckCase(gameHero5.cx - 1, gameHero5.cy, (null : Null<Int>)) || super.sightCheckCase(gameHero5.cx + 1, gameHero5.cy, (null : Null<Int>));
            } else {
                var cx: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                var centerCy: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                var gameHeroCx: Int = Std.int((gameHero5.cx + gameHero5.xr) * 24.0 / 24.0);
                var gameHeroCenterCy: Int = Std.int(((gameHero5.cy + gameHero5.yr) * 24.0 - gameHero5.hei * 0.5) / 24.0);
                if (tr1_rtLimit0 != null) {
                    var tr1_var127: Int = cx;
                    var tr1_var29: Int = centerCy;
                    var tr1_var30: Int = gameHeroCx;
                    var tr1_var31: Int = gameHeroCenterCy;
                    if ((this : Entity)._level == null) {
                        levelMap2 = null;
                    } else {
                        levelMap2 = (this : Entity)._level.map;
                    }
                    var tr1_var37: Bool;
                    if (!(cx >= 0 && cx < levelMap2.wid && centerCy >= 0 && centerCy < levelMap2.hei) || levelMap2.hasColl(cx, centerCy) && levelMap2.collisions[cx + centerCy * levelMap2.wid] & 4 == 0) {
                        if (tr1_rtFlag0) {
                            if ((this : Entity)._level == null) {
                                levelMap3 = null;
                            } else {
                                levelMap3 = (this : Entity)._level.map;
                            }
                            if (cx >= 0 && cx < levelMap3.wid && centerCy >= 0 && centerCy < levelMap3.hei) {
                                if (levelMap3.collisions[cx + centerCy * levelMap3.wid] & 8 != 0) {
                                    if (levelMap3.hasColl(cx, centerCy + 1)) {
                                        var tr1_rtIndex = centerCy - 1;
                                        tr1_var37 = cx >= 0 && cx < levelMap3.wid && tr1_rtIndex >= 0 && tr1_rtIndex < levelMap3.hei && levelMap3.collisions[cx + (tr1_rtIndex) * levelMap3.wid] & 512 != 0;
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
                            levelMap4 = null;
                        } else {
                            levelMap4 = (this : Entity)._level.map;
                        }
                        var tr1_var217: Int = cast(tr1_rtLimit0, Int);
                        var cellIdx: Int = cx + centerCy * levelMap4.wid;
                        if (cellIdx >= levelMap4.fastSpots.length) {
                            tr1_var40 = false;
                        } else {
                            fastSpot = levelMap4.fastSpots[cellIdx];
                            if (fastSpot != null && (tr1_var217 > 31 ? fastSpot.high : fastSpot.low) & 1 << tr1_var217 != 0) { tr1_var40 = true; } else { tr1_var40 = false; }
                        }
                    } else {
                        tr1_var40 = true;
                    }
                    var tr1_var341: Bool;
                    if (tr1_var40) {
                        if ((this : Entity)._level == null) {
                            levelMap5 = null;
                        } else {
                            levelMap5 = (this : Entity)._level.map;
                        }
                        var tr1_var44: Bool;
                        if (!(gameHeroCx >= 0 && gameHeroCx < levelMap5.wid && gameHeroCenterCy >= 0 && gameHeroCenterCy < levelMap5.hei) || levelMap5.hasColl(gameHeroCx, gameHeroCenterCy) && levelMap5.collisions[gameHeroCx + gameHeroCenterCy * levelMap5.wid] & 4 == 0) {
                            if (tr1_rtFlag0) {
                                if ((this : Entity)._level == null) {
                                    levelMap6 = null;
                                } else {
                                    levelMap6 = (this : Entity)._level.map;
                                }
                                if (gameHeroCx >= 0 && gameHeroCx < levelMap6.wid && gameHeroCenterCy >= 0 && gameHeroCenterCy < levelMap6.hei) {
                                    if (levelMap6.collisions[gameHeroCx + gameHeroCenterCy * levelMap6.wid] & 8 != 0) {
                                        if (levelMap6.hasColl(gameHeroCx, gameHeroCenterCy + 1)) {
                                            var tr1_rtIndex = gameHeroCenterCy - 1;
                                            tr1_var44 = gameHeroCx >= 0 && gameHeroCx < levelMap6.wid && tr1_rtIndex >= 0 && tr1_rtIndex < levelMap6.hei && levelMap6.collisions[gameHeroCx + (tr1_rtIndex) * levelMap6.wid] & 512 != 0;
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
                                levelMap7 = null;
                            } else {
                                levelMap7 = (this : Entity)._level.map;
                            }
                            var tr1_var324: Int = cast(tr1_rtLimit0, Int);
                            var cellIdx: Int = gameHeroCx + gameHeroCenterCy * levelMap7.wid;
                            if (cellIdx >= levelMap7.fastSpots.length) {
                                tr1_var45 = false;
                            } else {
                                fastSpot2 = levelMap7.fastSpots[cellIdx];
                                if (fastSpot2 != null && (tr1_var324 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << tr1_var324 != 0) { tr1_var45 = true; } else { tr1_var45 = false; }
                            }
                        } else {
                            tr1_var45 = true;
                        }
                        tr1_var341 = !tr1_var45;
                    } else {
                        tr1_var341 = true;
                    }
                    if (tr1_var341) {
                        tr1_var361_2 = false;
                    } else {
                        var diff: Int = gameHeroCenterCy - centerCy;
                        var diff2: Int = gameHeroCx - cx;
                        var absDiff: Int = (diff < 0 ? -diff : diff);
                        var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
                        var tr1_var350: Bool = absDiff > absDiff2;
                        if (tr1_var350) {
                            tr1_var127 = centerCy;
                            tr1_var29 = cx;
                            tr1_var30 = gameHeroCenterCy;
                            tr1_var31 = gameHeroCx;
                        }
                        if (tr1_var30 < tr1_var127) {
                            var tr1_var351: Int = tr1_var127;
                            tr1_var127 = tr1_var30;
                            tr1_var30 = tr1_var351;
                            var tr1_var352: Int = tr1_var29;
                            tr1_var29 = tr1_var31;
                            tr1_var31 = tr1_var352;
                        }
                        var diff3: Int = tr1_var30 - tr1_var127;
                        var diff4: Int = tr1_var31 - tr1_var29;
                        var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                        var absDiff4: Int = Math.floor(absDiff3);
                        var tr1_var360: Int = Math.floor(diff3 / 2.0);
                        var tr1_var49: Int = tr1_var29;
                        var tr1_var50: Int = (tr1_var29 < tr1_var31 ? 1 : -1);
                        var tr1_var361: Bool = true;
                        if (tr1_var350) {
                            for (i in tr1_var127...(tr1_var30 + 1)) {
                                if (tr1_rtOwner0._level == null) {
                                    levelMap8 = null;
                                } else {
                                    levelMap8 = tr1_rtOwner0._level.map;
                                }
                                var tr1_var58: Bool;
                                if (!(tr1_var49 >= 0 && tr1_var49 < levelMap8.wid && i >= 0 && i < levelMap8.hei) || (tr1_var49 >= 0 && tr1_var49 < levelMap8.wid && i >= 0 && i < levelMap8.hei ? levelMap8.collisions[tr1_var49 + i * levelMap8.wid] & 1 != 0 : true) && levelMap8.collisions[tr1_var49 + i * levelMap8.wid] & 4 == 0) {
                                    if (tr1_rtFlag0) {
                                        if (tr1_rtOwner0._level == null) {
                                            levelMap9 = null;
                                        } else {
                                            levelMap9 = tr1_rtOwner0._level.map;
                                        }
                                        if (tr1_var49 >= 0 && tr1_var49 < levelMap9.wid && i >= 0 && i < levelMap9.hei) {
                                            if (levelMap9.collisions[tr1_var49 + i * levelMap9.wid] & 8 != 0) {
                                                if (levelMap9.hasColl(tr1_var49, i + 1)) {
                                                    var tr1_rtIndex = i - 1;
                                                    tr1_var58 = tr1_var49 >= 0 && tr1_var49 < levelMap9.wid && tr1_rtIndex >= 0 && tr1_rtIndex < levelMap9.hei && levelMap9.collisions[tr1_var49 + (tr1_rtIndex) * levelMap9.wid] & 512 != 0;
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
                                        levelMap10 = null;
                                    } else {
                                        levelMap10 = tr1_rtOwner0._level.map;
                                    }
                                    var tr1_var453: Int = cast(tr1_rtLimit0, Int);
                                    var cellIdx: Int = tr1_var49 + i * levelMap10.wid;
                                    if (cellIdx >= levelMap10.fastSpots.length) {
                                        tr1_var60 = false;
                                    } else {
                                        fastSpot3 = levelMap10.fastSpots[cellIdx];
                                        if (fastSpot3 != null && (tr1_var453 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << tr1_var453 != 0) { tr1_var60 = true; } else { tr1_var60 = false; }
                                    }
                                } else {
                                    tr1_var60 = true;
                                }
                                if (!tr1_var60) {
                                    tr1_var361 = false;
                                    break;
                                }
                                var diff: Int = tr1_var360 - absDiff4;
                                tr1_var360 = diff;
                                if (diff < 0) {
                                    tr1_var49 += tr1_var50;
                                    tr1_var360 += diff3;
                                }
                            }
                        } else {
                            for (i in tr1_var127...(tr1_var30 + 1)) {
                                if (tr1_rtOwner0._level == null) {
                                    levelMap11 = null;
                                } else {
                                    levelMap11 = tr1_rtOwner0._level.map;
                                }
                                var tr1_var571: Bool;
                                if (!(i >= 0 && i < levelMap11.wid && tr1_var49 >= 0 && tr1_var49 < levelMap11.hei) || (i >= 0 && i < levelMap11.wid && tr1_var49 >= 0 && tr1_var49 < levelMap11.hei ? levelMap11.collisions[i + tr1_var49 * levelMap11.wid] & 1 != 0 : true) && levelMap11.collisions[i + tr1_var49 * levelMap11.wid] & 4 == 0) {
                                    if (tr1_rtFlag0) {
                                        if (tr1_rtOwner0._level == null) {
                                            levelMap12 = null;
                                        } else {
                                            levelMap12 = tr1_rtOwner0._level.map;
                                        }
                                        if (i >= 0 && i < levelMap12.wid && tr1_var49 >= 0 && tr1_var49 < levelMap12.hei) {
                                            if (levelMap12.collisions[i + tr1_var49 * levelMap12.wid] & 8 != 0) {
                                                if (levelMap12.hasColl(i, tr1_var49 + 1)) {
                                                    var tr1_rtIndex = tr1_var49 - 1;
                                                    tr1_var571 = i >= 0 && i < levelMap12.wid && tr1_rtIndex >= 0 && tr1_rtIndex < levelMap12.hei && levelMap12.collisions[i + (tr1_rtIndex) * levelMap12.wid] & 512 != 0;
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
                                        levelMap13 = null;
                                    } else {
                                        levelMap13 = tr1_rtOwner0._level.map;
                                    }
                                    var tr1_var575: Int = cast(tr1_rtLimit0, Int);
                                    var cellIdx: Int = i + tr1_var49 * levelMap13.wid;
                                    if (cellIdx >= levelMap13.fastSpots.length) {
                                        tr1_var581 = false;
                                    } else {
                                        fastSpot4 = levelMap13.fastSpots[cellIdx];
                                        if (fastSpot4 != null && (tr1_var575 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << tr1_var575 != 0) { tr1_var581 = true; } else { tr1_var581 = false; }
                                    }
                                } else {
                                    tr1_var581 = true;
                                }
                                if (!tr1_var581) {
                                    tr1_var361 = false;
                                    break;
                                }
                                var diff: Int = tr1_var360 - absDiff4;
                                tr1_var360 = diff;
                                if (diff < 0) {
                                    tr1_var49 += tr1_var50;
                                    tr1_var360 += diff3;
                                }
                            }
                        }
                        tr1_var361_2 = tr1_var361;
                    }
                } else {
                    var tr1_var598: Int = cx;
                    var tr1_var599: Int = centerCy;
                    var tr1_var600: Int = gameHeroCx;
                    var tr1_var601: Int = gameHeroCenterCy;
                    var tr1_var61: ((Int, Int) -> Bool) = (tr1_rtFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                    if (!(tr1_var61(cx, centerCy) && tr1_var61(gameHeroCx, gameHeroCenterCy))) {
                        tr1_var361_2 = false;
                    } else {
                        var diff: Int = gameHeroCenterCy - centerCy;
                        var diff2: Int = gameHeroCx - cx;
                        var absDiff: Int = (diff < 0 ? -diff : diff);
                        var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
                        var tr1_var611: Bool = absDiff > absDiff2;
                        if (tr1_var611) {
                            tr1_var598 = centerCy;
                            tr1_var599 = cx;
                            tr1_var600 = gameHeroCenterCy;
                            tr1_var601 = gameHeroCx;
                        }
                        if (tr1_var600 < tr1_var598) {
                            var tr1_var612: Int = tr1_var598;
                            tr1_var598 = tr1_var600;
                            tr1_var600 = tr1_var612;
                            var tr1_var613: Int = tr1_var599;
                            tr1_var599 = tr1_var601;
                            tr1_var601 = tr1_var613;
                        }
                        var diff3: Int = tr1_var600 - tr1_var598;
                        var diff4: Int = tr1_var601 - tr1_var599;
                        var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                        var absDiff4: Int = Math.floor(absDiff3);
                        var tr1_var623: Int = Math.floor(diff3 / 2.0);
                        var tr1_var624: Int = tr1_var599;
                        var tr1_var625: Int = (tr1_var599 < tr1_var601 ? 1 : -1);
                        var tr1_var626: Bool = true;
                        if (tr1_var611) {
                            for (i in tr1_var598...(tr1_var600 + 1)) {
                                if (!tr1_var61(tr1_var624, i)) {
                                    tr1_var626 = false;
                                    break;
                                }
                                var diff: Int = tr1_var623 - absDiff4;
                                tr1_var623 = diff;
                                if (diff < 0) {
                                    tr1_var624 += tr1_var625;
                                    tr1_var623 += diff3;
                                }
                            }
                        } else {
                            for (i in tr1_var598...(tr1_var600 + 1)) {
                                if (!tr1_var61(i, tr1_var624)) {
                                    tr1_var626 = false;
                                    break;
                                }
                                var diff: Int = tr1_var623 - absDiff4;
                                tr1_var623 = diff;
                                if (diff < 0) {
                                    tr1_var624 += tr1_var625;
                                    tr1_var623 += diff3;
                                }
                            }
                        }
                        tr1_var361_2 = tr1_var626;
                    }
                }
            }
        } else {
            tr1_var361_2 = false;
        }
        if (tr1_var361_2) {
            this.headLookAt(this._level.game.hero, null);
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.npc.Blacksmith.__eclids;
    }
}
