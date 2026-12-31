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
                tr0_var361_2 = super.sightCheckCase(gameHero.cx - 1, gameHero.cy, (null : Null<Int>)) || super.sightCheckCase(gameHero.cx + 1, gameHero.cy, (null : Null<Int>));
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
                        tr0_var361_2 = false;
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
                        tr0_var361_2 = tr0_var361;
                    }
                } else {
                    var tr0_var598: Int = tr0_var95;
                    var tr0_var599: Int = tr0_var106;
                    var tr0_var600: Int = tr0_var115;
                    var tr0_var601: Int = tr0_var126;
                    var tr0_var61: ((Int, Int) -> Bool) = (tr0_rtFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                    if (!(tr0_var61(tr0_var95, tr0_var106) && tr0_var61(tr0_var115, tr0_var126))) {
                        tr0_var361_2 = false;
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
                        tr0_var361_2 = tr0_var626;
                    }
                }
            }
        } else {
            tr0_var361_2 = false;
        }
        var flag37: Bool;
        if (tr0_var361_2) {
            var gameHero2: en.Hero = this._level.game.hero;
            var value: Float;
            if (gameHero2 == null) {
                value = 99999.0;
            } else {
                var value2: Float;
                if (gameHero2 == null) {
                    value2 = 99999.0;
                } else {
                    var value3: Float = this.cx + this.xr - (gameHero2.cx + gameHero2.xr);
                    var value4: Float = this.cy + this.yr - 0.020833333333333332 * this.hei - (gameHero2.cy + gameHero2.yr - 0.020833333333333332 * gameHero2.hei);
                    value2 = value3 * value3 + value4 * value4;
                }
                value = Math.sqrt(value2);
            }
            flag37 = value <= 8.0;
        } else {
            flag37 = false;
        }
        var flag38: Bool;
        if (flag37) {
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
            var value5: Float;
            if (gameHero4 == null) {
                value5 = 99999.0;
            } else {
                var value6: Float = this.cx + this.xr - (gameHero4.cx + gameHero4.xr);
                var value7: Float = this.cy + this.yr - 0.020833333333333332 * this.hei - (gameHero4.cy + gameHero4.yr - 0.020833333333333332 * gameHero4.hei);
                value5 = value6 * value6 + value7 * value7;
            }
            flag39 = value5 <= 169.0;
        } else {
            flag39 = false;
        }
        if (flag39) {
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
                tr1_var361_2 = super.sightCheckCase(gameHero5.cx - 1, gameHero5.cy, (null : Null<Int>)) || super.sightCheckCase(gameHero5.cx + 1, gameHero5.cy, (null : Null<Int>));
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
                        tr1_var361_2 = false;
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
                        tr1_var361_2 = tr1_var361;
                    }
                } else {
                    var tr1_var598: Int = tr1_var95;
                    var tr1_var599: Int = tr1_var106;
                    var tr1_var600: Int = tr1_var115;
                    var tr1_var601: Int = tr1_var126;
                    var tr1_var61: ((Int, Int) -> Bool) = (tr1_rtFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                    if (!(tr1_var61(tr1_var95, tr1_var106) && tr1_var61(tr1_var115, tr1_var126))) {
                        tr1_var361_2 = false;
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
