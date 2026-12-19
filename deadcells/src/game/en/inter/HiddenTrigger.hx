// This file has been completely decompiled.
package en.inter;

import achievements.EAchievement;
import cine.BankEntrance as Pkg_cine_BankEntrance;
import cine.Cinematic.EnterGiantRoom;
import cine.EnterModifiedGiantRoom;
import cine.EnterRoomBoss;
import cine.EnterRoomDeathBoss;
import cine.EnterRoomGardenerBoss;
import cine.EnterRoomMedusa;
import cine.EnterThroneBossRush;
import cine.EnterThroneRoom;
import cine.EnterThroneRoomAsKing;
import cine.FlyingSwordCine;
import cine.GiantNoise;
import cine.NunchuckPanIntro;
import cine.StartCollectorFightAlt;
import cine.TentacleDLC3Cine;
import cine.coll.MeetCollectorEnd;
import cine.queen.EnterRoomQueenBoss;
import level.LevelMap;
import level.LevelTypes.Marker;
import level.Room;
import cine.dlcp.DiscoverPurpleBridge;
import cine.EnterDualBehemoth;
import cine.EnterLighthouse;
import cine.EnterTimeKeeperRoomFirst;
import cine.GiantEscape;
import cine.GotoClockTower;
import ui.HUD;
import libs.Delayer;
import libs.data.GetText;
import steam.Api;

enum __ClosureCtx_6328 {
    Ctx(arg0: en.Hero, arg1: en.inter.door.BossDoor);
}

class HiddenTrigger extends en.Interactive {
    public static var __eclids: Array<Int> = [60264, 47977, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.HiddenTrigger);

    public var used: Bool;
    public var r: { var h: Float; var w: Float; var x: Float; var y: Float; };
    public var genericEventId: String;
    public var levelId: String;
    public var spotCastleEliteRoom: Marker;

    public function new(lvl: pr.Level, ox: Float, oy: Int, w: Int, h: Int) {
        super(lvl, 0, 0);
        super.setPosPixel((ox + w * 0.5) * 24.0, (oy + h) * 24 - 1);
        this.r = { x: ox * 24.0, y: oy * 24, w: w * 24, h: h * 24 };
        this.hei = h * 24;
        this.radius = w * 0.5 * 24.0;
        this.used = false;
        super.set_team(this._level.teamHero);
        this.detectsWater = false;
        this.spotCastleEliteRoom = null;
        this.colLayer = 16;
        super.disableAllPhysics();
    }

    public override function canBeActivated(by: en.Hero): Bool {
        return false;
    }

    public function trigger(by: Entity): Void {
        if (this._level.game.hasCinematic()) {
            return;
        }
        if (!this.used) {
            var triggerability2: Triggerability;
            var var38: Float;
            var hei3: Float;
            var var36: Float;
            if (this.genericEventId == null) {
                if (Std.is(by, en.Hero)) {
                    this.used = true;
                    var var10: Array<en.Interactive>;
                    var10 = ([] : Array<en.Interactive>);
                    for (var18 in (cast pr.Level.inlineL41(this._level.entitiesByClass, 47977) : Array<en.Interactive>)) {
                        triggerability2 = var18.triggerability;
                        var var20: Triggerability;
                        var20 = Triggerability.Never;
                        var var31: Bool;
                        if (triggerability2 != var20) {
                            var var173: Int;
                            if (var18._level == null) {
                                var173 = -1;
                            } else {
                                var var21: LevelMap;
                                if (var18._level == null) {
                                    var21 = null;
                                } else {
                                    var21 = var18._level.map;
                                }
                                var cx3: Int;
                                cx3 = var18.cx;
                                var cy2: Int;
                                cy2 = var18.cy;
                                var var182: Int;
                                if (cx3 >= 0 && cx3 < var21.wid && cy2 >= 0 && cy2 < var21.hei) {
                                    var wid2: Int;
                                    wid2 = var21.wid;
                                    var182 = var21.cellToRoom[cx3 + cy2 * var21.wid];
                                } else {
                                    var182 = -1;
                                }
                                var173 = var182;
                            }
                            var var187: Int;
                            if (this._level == null) {
                                var187 = -1;
                            } else {
                                var var189: LevelMap;
                                if (this._level == null) {
                                    var189 = null;
                                } else {
                                    var189 = this._level.map;
                                }
                                var cx4: Int;
                                cx4 = this.cx;
                                var cy3: Int;
                                cy3 = this.cy;
                                var var201: Int;
                                if (cx4 >= 0 && cx4 < var189.wid && cy3 >= 0 && cy3 < var189.hei) {
                                    var wid3: Int;
                                    wid3 = var189.wid;
                                    var201 = var189.cellToRoom[cx4 + cy3 * var189.wid];
                                } else {
                                    var201 = -1;
                                }
                                var187 = var201;
                            }
                            var31 = var173 == var187;
                        } else {
                            var31 = false;
                        }
                        if (var31) {
                            var10.push(var18);
                        }
                    }
                    var dh: tool.DecisionHelper;
                    dh = new tool.DecisionHelper((cast var10 : Array<Dynamic>));
                    var dhElementsCount: Int;
                    dhElementsCount = dh.elementsCount;
                    for (var208 in 0...dhElementsCount) {
                        var dhAll: Array<tool.DecisionHelper.DecisionElement>;
                        dhAll = cast dh.all;
                        if (!dh.all[var208].out) {
                            var dhAll2: Array<tool.DecisionHelper.DecisionElement>;
                            dhAll2 = cast dh.all;
                            var var216: tool.DecisionHelper.DecisionElement;
                            var216 = dh.all[var208];
                            var item2: Dynamic;
                            item2 = var216.item;
                            var item3: en.Interactive;
                            item3 = var216.item;
                            var var35: Float;
                            if (item3 == null) {
                                var35 = 99999.0;
                            } else {
                                var cx5: Int;
                                cx5 = this.cx;
                                var cx2: Float;
                                cx2 = this.cx;
                                var38 = this.xr;
                                var var222: Float;
                                var222 = cx2 + var38;
                                var cx6: Int;
                                cx6 = item3.cx;
                                var38 = item3.cx;
                                var xr2: Float;
                                xr2 = item3.xr;
                                var38 += item3.xr;
                                var var224: Float;
                                var224 = var222 - var38;
                                var cy4: Int;
                                cy4 = this.cy;
                                var38 = this.cy;
                                var yr2: Float;
                                yr2 = this.yr;
                                var38 += this.yr;
                                var hei2: Float;
                                hei2 = this.hei;
                                var38 -= 0.020833333333333332 * this.hei;
                                var cy5: Int;
                                cy5 = item3.cy;
                                var cy6: Float;
                                cy6 = item3.cy;
                                var yr3: Float;
                                yr3 = item3.yr;
                                var var231: Float;
                                var231 = cy6 + item3.yr;
                                hei3 = item3.hei;
                                var38 -= var231 - 0.020833333333333332 * item3.hei;
                                var35 = var224 * var224 + var38 * var38;
                            }
                            var dhAll3: Array<tool.DecisionHelper.DecisionElement>;
                            dhAll3 = cast dh.all;
                            var var239: tool.DecisionHelper.DecisionElement;
                            var239 = dh.all[var208];
                            var36 = var239.score;
                            var239.score += -var35;
                        }
                    }
                    var e3: en.Interactive;
                    e3 = dh.getBest();
                    if (e3 != null) {
                        var var245: Int;
                        var245 = Type.enumIndex(e3.triggerability);
                        switch (var245) {
                            case 0:
                            case 1:
                                e3.triggerability = Triggerability.Never;
                                e3.onDistantTrigger(this, by);
                            case 2:
                                e3.onDistantTrigger(this, by);
                        }
                    }
                }
            } else {
                this.used = true;
                var genericEventId2: String;
                genericEventId2 = this.genericEventId;
                if (genericEventId2 != null) {
                    var var45: User;
                    var story2: tool.StoryManager;
                    var var46: Null<Int>;
                    var var545: Bool;
                    var t: Int;
                    var k: String;
                    var hero: en.Hero;
                    var ht: en.inter.HiddenTrigger;
                    var var71: Room;
                    var var72: Room;
                    var var783: User;
                    var hasUnlockedItem2: Bool;
                    var var804: Bool;
                    var var820: Bool;
                    var var842: Bool;
                    var var888: Int;
                    var var893: Array<en.inter.door.BossDoor>;
                    var var957: Room;
                    var stoneDoors: Array<Dynamic>;
                    var swords: Array<Dynamic>;
                    var userStory4: tool.StoryManager;
                    var var1003: Null<Int>;
                    var e1: en.inter.Examinable;
                    var var1066: User;
                    var story6: tool.StoryManager;
                    var var1076: Null<Int>;
                    var var1095: Bool;
                    var var1111: Bool;
                    var userStory5: tool.StoryManager;
                    var var1125: Null<Int>;
                    var var1372: Int;
                    var var1377: Array<en.inter.SwitchBossRune>;
                    var var1382: Int;
                    var var1387: Array<en.inter.npc.AspectMaster>;
                    var enumValueMap: haxe.ds.EnumValueMap<Dynamic,String>;
                    var blueprintsMap: haxe.ds.EnumValueMap<Dynamic,String>;
                    var achievement: { function hasNext(): Bool; function next(): EAchievement; };
                    var var1425: Int;
                    var var1430: Array<en.inter.door.TriggeredDoor>;
                    var worthy: Bool;
                    var var1465: LevelMap;
                    var room: Room;
                    var var1469: Int;
                    var var1474: Array<en.inter.Door>;
                    var var1528: Bool;
                    var var1552: Bool;
                    var var1568: Bool;
                    var var1583: Bool;
                    var var123: en.mob.Boss;
                    var var1625: Room;
                    var var1627: LevelMap;
                    var var1632: Room;
                    var var1634: LevelMap;
                    var var124: Bool;
                    var var1645: Int;
                    var var1650: Array<en.inter.HiddenTrigger>;
                    var var1656: Room;
                    var var1658: LevelMap;
                    var var1663: Room;
                    var var1665: LevelMap;
                    var var1715: Bool;
                    var var1763: Bool;
                    var var1811: Bool;
                    var var1907: Bool;
                    var var1994: Bool;
                    var survival: en.mob.AmazonSurvival;
                    var tactic: en.mob.AmazonTactic;
                    var brutal: en.mob.AmazonBrutal;
                    var shouldPlay: Bool;
                    var bringKey: Bool;
                    var var2251: Bool;
                    var var2266: Bool;
                    var var2276: Bool;
                    var var2296: Int;
                    var var2345: Int;
                    var var2350: Array<en.inter.PressurePlate>;
                    var var2371: Bool;
                    var var2391: Int;
                    var var2436: Bool;
                    var var2451: Bool;
                    switch (genericEventId2) {
                        case "DLCPUnlock":
                            if (this._level == null) {
                                var45 = null;
                            } else {
                                var45 = this._level.game.user;
                            }
                            story2 = var45.story;
                            if (story2.counters.exists("DLCPUnlockCineDone")) {
                                var46 = story2.counters.get("DLCPUnlockCineDone");
                            } else {
                                var46 = 0;
                            }
                            if (var46 != 1) {
                                var545 = tool.DLC.installMaskCacheDirty;
                                if (var545) {
                                    var var546: Int;
                                    var546 = 0;
                                    var var547: Int;
                                    var547 = 1;
                                    var var548: Int;
                                    var548 = 0;
                                    var allEnums2: Array<tool.DLCId>;
                                    allEnums2 = Type.allEnums(tool.DLCId);
                                    while (true) {
                                        if (var548 >= allEnums2.length) {
                                            break;
                                        }
                                        var var52: tool.DLCId;
                                        var52 = allEnums2[var548];
                                        var548++;
                                        var steamId: Int;
                                        steamId = tool.DLC.getSteamId(var52);
                                        var isDlcInstalled2: Bool;
                                        isDlcInstalled2 = Api.isDlcInstalled(steamId);
                                        if (isDlcInstalled2) {
                                            var546 = var546 | var547;
                                        }
                                        var547 = var547 << 1;
                                    }
                                    tool.DLC.installMask = var546;
                                    var545 = false;
                                    tool.DLC.installMaskCacheDirty = false;
                                }
                                var var563: Int;
                                var563 = Type.enumIndex(tool.DLCId.Purple);
                                switch (var563) {
                                    case 0:
                                        var545 = tool.DLC.installMask & 1 != 0;
                                    case 1:
                                        var545 = tool.DLC.installMask & 2 != 0;
                                    case 2:
                                        var545 = tool.DLC.installMask & 4 != 0;
                                    case 3:
                                        var545 = tool.DLC.installMask & 8 != 0;
                                    case 4:
                                        var545 = tool.DLC.installMask & 16 != 0;
                                }
                            } else {
                                var545 = false;
                            }
                            if (var545) {
                                new cine.dlcp.DLCPUnlock(this._level.game.hero);
                            }
                        case "autoValidBP":
                            if (this._level.game.hero.blueprints.length > 0) {
                                t = 0;
                                var var603: Int;
                                var603 = 0;
                                var heroBlueprints: Array<String>;
                                heroBlueprints = cast this._level.game.hero.blueprints;
                                while (true) {
                                    if (var603 >= heroBlueprints.length) {
                                        break;
                                    }
                                    k = heroBlueprints[var603];
                                    var603++;
                                    var var612: pr.Level;
                                    var612 = this._level;
                                    var game2: pr.Game;
                                    game2 = this._level.game;
                                    var user2: User;
                                    user2 = game2.user;
                                    if (game2.user.itemMeta.revealItem(k, true)) {
                                        var delayer2: Delayer;
                                        delayer2 = this.delayer;
                                        var var58: (Void -> Void);
                                        var58 = () -> {
        var var70: Int;
        var var71: Int;
        var var72: Int;
        var var95: Float;
        var var96: Float;
        var var97: Float;
        var fx2: Fx = this._level.fx;
        var gameHero: en.Hero = this._level.game.hero;
        var hei3: Float = gameHero.cx + gameHero.xr;
        var gameHero2: en.Hero = this._level.game.hero;
        var var54: Float = (gameHero2.cy + gameHero2.yr) * 24.0 - gameHero2.hei * 0.5;
        var random2: Float = Math.random();
        var var15: Null<Float> = 0.4 + Math.random() * 0.19999999999999996;
        var var16: Null<Float> = 1.0;
        if (var16 == null) {
            var16 = 1.0;
        }
        if (var15 == null) {
            var15 = 1.0;
        }
        var triggerability2: { var h: Float; var l: Float; var s: Float; } = cast { h: random2, s: var15, l: var16 };
        if (triggerability2.s == 0.0) {
            var var24: Int = Math.round(triggerability2.l * 255.0);
            var70 = var24;
            var71 = var24;
            var72 = var24;
        } else {
            var var75: Float = triggerability2.h * 6.0;
            var var76: Int = Math.floor(var75);
            var var79: Float = triggerability2.l * (1.0 - triggerability2.s);
            var var84: Float = triggerability2.l * (1.0 - triggerability2.s * (var75 - var76));
            var var92: Float = triggerability2.l * (1.0 - triggerability2.s * (1.0 - (var75 - var76)));
            if (var76 != 0 && var76 != 6) {
                switch (var76) {
                    case 1:
                        var95 = var84;
                        var96 = triggerability2.l;
                        var97 = var79;
                    case 2:
                        var95 = var79;
                        var96 = triggerability2.l;
                        var97 = var92;
                    case 3:
                        var95 = var79;
                        var96 = var84;
                        var97 = triggerability2.l;
                    case 4:
                        var95 = var92;
                        var96 = var79;
                        var97 = triggerability2.l;
                    default:
                        var95 = triggerability2.l;
                        var96 = var79;
                        var97 = var84;
                }
            } else {
                var95 = triggerability2.l;
                var96 = var92;
                var97 = var79;
            }
            var72 = Math.round(var95 * 255.0);
            var71 = Math.round(var96 * 255.0);
            var70 = Math.round(var97 * 255.0);
        }
        fx2.firework(hei3 * 24.0, var54, var72 << 16 | var71 << 8 | var70, 5 + Std.random(6));
        var r: String = Cdb.getBlueprintRarity(k);
        this._level.game.log.blueprint(k, r, true, false);
        return;
    };
                                        var var617: Float;
                                        var617 = t;
                                        delayer2.addS(null, var58, var617);
                                        t++;
                                    }
                                }
                                this._level.game.hero.blueprints = ([] : Array<String>);
                            }
                        case "bankElevatorFailsafe":
                            by.cy -= 4;
                            by.cx += 9;
                            this.used = false;
                        case "bank_entrance":
                            if (Std.is(by, en.Hero)) {
                                hero = (cast by : en.Hero);
                                var hasBanker: Bool;
                                hasBanker = (pr.Level.inlineL41(this._level.entitiesByClass, 37380) : Array<Dynamic>)[0] != null;
                                var var659: Bool;
                                if (hero.hasSkin(null, "PrisonerGold")) {
                                    var userStory: tool.StoryManager;
                                    userStory = this._level.game.user.story;
                                    var var655: Null<Int>;
                                    if (userStory.counters.exists("BankFirstTimeGoldenSkin")) {
                                        var655 = userStory.counters.get("BankFirstTimeGoldenSkin");
                                    } else {
                                        var655 = 0;
                                    }
                                    var659 = var655 != 1;
                                } else {
                                    var659 = false;
                                }
                                if (var659 && hasBanker) {
                                    new Pkg_cine_BankEntrance(hero, hasBanker, true);
                                    this._level.game.user.story.counters.set("BankFirstTimeGoldenSkin", 1);
                                    this.used = true;
                                    return;
                                }
                                if (cast(this._level.game.getBiomeVisitCount("Bank"), Int) > 2) {
                                    this.used = true;
                                    return;
                                }
                                new Pkg_cine_BankEntrance(hero, hasBanker);
                            } else {
                                this.used = false;
                            }
                        case "bank_entranceMIChallenge":
                            if (Std.is(by, en.Hero)) {
                                var var681: Int;
                                var681 = 0;
                                var var686: Array<en.inter.HiddenTrigger>;
                                var686 = pr.Level.inlineL41(this._level.entitiesByClass, 60264);
                                while (true) {
                                    if (var681 >= var686.length) {
                                        break;
                                    }
                                    ht = var686[var681];
                                    var681++;
                                    hero = (cast by : en.Hero);
                                    if (ht.genericEventId == this.genericEventId) {
                                        var var693: pr.Level;
                                        var693 = this._level;
                                        var entitiesByClass2: haxe.ds.IntMap<Dynamic>;
                                        entitiesByClass2 = this._level.entitiesByClass;
                                        var var696: Dynamic;
                                        var696 = pr.Level.inlineL41(entitiesByClass2, 37352);
                                        var challengeRoom: en.MIChallengeRoom;
                                        challengeRoom = (var696 : Array<Dynamic>)[0];
                                        ht.used = false;
                                        if (challengeRoom == null) {
                                            var var703: pr.Level;
                                            var703 = this._level;
                                            var var69: pr.Level;
                                            var69 = this._level;
                                            var game3: pr.Game;
                                            game3 = this._level.game;
                                            var hero6: en.Hero;
                                            hero6 = game3.hero;
                                            var mIChallengeRoom: en.MIChallengeRoom;
                                            mIChallengeRoom = new en.MIChallengeRoom(var703, 0, 0, game3.hero);
                                            mIChallengeRoom.init();
                                            mIChallengeRoom.startChallenge();
                                        } else {
                                            if (!challengeRoom.active) {
                                                challengeRoom.startChallenge();
                                            }
                                        }
                                        ht.used = false;
                                    }
                                }
                            } else {
                                this.used = false;
                            }
                        case "castleEliteRoom":
                            if (Std.is(by, en.Hero)) {
                                var var712: Int;
                                var712 = 0;
                                var var717: Array<en.inter.HiddenTrigger>;
                                var717 = pr.Level.inlineL41(this._level.entitiesByClass, 60264);
                                while (true) {
                                    if (var712 >= var717.length) {
                                        break;
                                    }
                                    ht = var717[var712];
                                    var712++;
                                    if (ht.genericEventId == this.genericEventId) {
                                        ht.used = true;
                                    }
                                }
                                var var725: Int;
                                var725 = 0;
                                var var730: Array<en.inter.ForceField>;
                                var730 = pr.Level.inlineL41(this._level.entitiesByClass, 47407);
                                while (true) {
                                    if (var725 >= var730.length) {
                                        break;
                                    }
                                    var ff: en.inter.ForceField;
                                    ff = var730[var725];
                                    var725++;
                                    if (ff._level == null) {
                                        var71 = null;
                                    } else {
                                        var var737: LevelMap;
                                        if (ff._level == null) {
                                            var737 = null;
                                        } else {
                                            var737 = ff._level.map;
                                        }
                                        var71 = var737.getRoomAt(ff.cx, ff.cy);
                                    }
                                    if (this._level == null) {
                                        var72 = null;
                                    } else {
                                        var var743: LevelMap;
                                        if (this._level == null) {
                                            var743 = null;
                                        } else {
                                            var743 = this._level.map;
                                        }
                                        var72 = var743.getRoomAt(this.cx, this.cy);
                                    }
                                    if (var71 == var72) {
                                        ff.close(null);
                                    }
                                }
                                var var747: Int;
                                var747 = 0;
                                var var752: Array<en.inter.MobStatue>;
                                var752 = pr.Level.inlineL41(this._level.entitiesByClass, 52764);
                                while (true) {
                                    if (var747 >= var752.length) {
                                        break;
                                    }
                                    var ms: en.inter.MobStatue;
                                    ms = var752[var747];
                                    var747++;
                                    var var758: Room;
                                    if (ms._level == null) {
                                        var758 = null;
                                    } else {
                                        var var760: LevelMap;
                                        if (ms._level == null) {
                                            var760 = null;
                                        } else {
                                            var760 = ms._level.map;
                                        }
                                        var758 = var760.getRoomAt(ms.cx, ms.cy);
                                    }
                                    var var765: Room;
                                    if (this._level == null) {
                                        var765 = null;
                                    } else {
                                        var var767: LevelMap;
                                        if (this._level == null) {
                                            var767 = null;
                                        } else {
                                            var767 = this._level.map;
                                        }
                                        var765 = var767.getRoomAt(this.cx, this.cy);
                                    }
                                    if (var758 == var765) {
                                        ms.release(function(m: en.Mob) {
        m.eliteWakeUp(by);
        m.eliteAnger(false);
        m.setAffectS(66, 99999.0);
    });
                                    }
                                }
                                var var772: Room;
                                if (this._level == null) {
                                    var772 = null;
                                } else {
                                    var var774: LevelMap;
                                    if (this._level == null) {
                                        var774 = null;
                                    } else {
                                        var774 = this._level.map;
                                    }
                                    var772 = var774.getRoomAt(this.cx, this.cy);
                                }
                                this.spotCastleEliteRoom = var772.getMarker("CustomSpot", "castleEliteRoom");
                            } else {
                                this.used = false;
                            }
                        case "checkGlitchNeeded":
                            if (this._level == null) {
                                var783 = null;
                            } else {
                                var783 = this._level.game.user;
                            }
                            hasUnlockedItem2 = var783.itemMeta.hasUnlockedItem("KingDefault");
                            if (!hasUnlockedItem2) {
                                var var790: User;
                                if (this._level == null) {
                                    var790 = null;
                                } else {
                                    var790 = this._level.game.user;
                                }
                                var story3: tool.StoryManager;
                                story3 = var790.story;
                                var var800: Null<Int>;
                                if (story3.counters.exists("kickedBackByBerserk")) {
                                    var800 = story3.counters.get("kickedBackByBerserk");
                                } else {
                                    var800 = 0;
                                }
                                var804 = var800 != 1;
                            } else {
                                var804 = false;
                            }
                            if (var804) {
                                var var806: User;
                                if (this._level == null) {
                                    var806 = null;
                                } else {
                                    var806 = this._level.game.user;
                                }
                                var story4: tool.StoryManager;
                                story4 = var806.story;
                                var var816: Null<Int>;
                                if (story4.counters.exists("collectorKilled")) {
                                    var816 = story4.counters.get("collectorKilled");
                                } else {
                                    var816 = 0;
                                }
                                var820 = var816 == 1;
                            } else {
                                var820 = false;
                            }
                            if (var820) {
                                new GotoClockTower((cast by : en.Hero));
                            }
                        case "cliffEntranceEnigma":
                            if (this._level.game.hero.hasSkin(null, "Cultist")) {
                                var userStory2: tool.StoryManager;
                                userStory2 = this._level.game.user.story;
                                var var838: Null<Int>;
                                if (userStory2.counters.exists("cliffUnlocked")) {
                                    var838 = userStory2.counters.get("cliffUnlocked");
                                } else {
                                    var838 = 0;
                                }
                                var842 = var838 != 1;
                            } else {
                                var842 = false;
                            }
                            if (var842) {
                                this._level.game.user.story.counters.set("cliffUnlocked", 1);
                                Achievements.setAchievement(EAchievement.FEAT_COSTUME_REQUIRED);
                                var var852: Int;
                                var852 = 0;
                                var var857: Array<en.inter.exit.RockDoorWithCultistStatues>;
                                var857 = pr.Level.inlineL41(this._level.entitiesByClass, 29730);
                                while (true) {
                                    if (var852 >= var857.length) {
                                        break;
                                    }
                                    var e: en.inter.exit.RockDoorWithCultistStatues;
                                    e = var857[var852];
                                    var852++;
                                    e.open();
                                }
                            } else {
                                var var882: Bool;
                                if (this._level.game.hero.hasSkin(null, "Cultist")) {
                                    var userStory3: tool.StoryManager;
                                    userStory3 = this._level.game.user.story;
                                    var var878: Null<Int>;
                                    if (userStory3.counters.exists("cliffUnlocked")) {
                                        var878 = userStory3.counters.get("cliffUnlocked");
                                    } else {
                                        var878 = 0;
                                    }
                                    var882 = var878 == 1;
                                } else {
                                    var882 = false;
                                }
                                if (var882) {
                                    Achievements.setAchievement(EAchievement.FEAT_COSTUME_REQUIRED);
                                } else {
                                    this.used = false;
                                }
                            }
                        case "cursedDoorClose":
                            if (!Std.is(by, en.Hero)) {
                                return;
                            }
                            hero = (cast by : en.Hero);
                            var888 = 0;
                            var893 = pr.Level.inlineL41(this._level.entitiesByClass, 30847);
                            while (true) {
                                if (var888 >= var893.length) {
                                    break;
                                }
                                var door: en.inter.door.BossDoor;
                                door = var893[var888];
                                var888++;
                                var var899: Room;
                                if (door._level == null) {
                                    var899 = null;
                                } else {
                                    var var901: LevelMap;
                                    if (door._level == null) {
                                        var901 = null;
                                    } else {
                                        var901 = door._level.map;
                                    }
                                    var899 = var901.getRoomAt(door.cx, door.cy);
                                }
                                var var906: Room;
                                if (this._level == null) {
                                    var906 = null;
                                } else {
                                    var var908: LevelMap;
                                    if (this._level == null) {
                                        var908 = null;
                                    } else {
                                        var908 = this._level.map;
                                    }
                                    var906 = var908.getRoomAt(this.cx, this.cy);
                                }
                                if (var899 == var906) {
                                    door.closeAndLock(null);
                                    var var914: User;
                                    if (hero._level == null) {
                                        var914 = null;
                                    } else {
                                        var var915: pr.Level;
                                        var915 = hero._level;
                                        var914 = hero._level.game.user;
                                    }
                                    var story5: tool.StoryManager;
                                    story5 = var914.story;
                                    var counters2: haxe.ds.StringMap<Int>;
                                    counters2 = story5.counters;
                                    var exists2: Bool;
                                    exists2 = story5.counters.exists("cursedLevelDoorSurprise");
                                    var var924: Null<Int>;
                                    if (exists2) {
                                        var counters3: haxe.ds.StringMap<Int>;
                                        counters3 = story5.counters;
                                        var924 = story5.counters.get("cursedLevelDoorSurprise");
                                    } else {
                                        var924 = 0;
                                    }
                                    if (var924 != 1) {
                                        var var928: pr.Level;
                                        var928 = this._level;
                                        this._level.delayer.addMs(null, () -> __anon_24061(__ClosureCtx_6328.Ctx(hero, door)), 250.0);
                                    }
                                }
                            }
                        case "doubleJumpTuto":
                            if (Std.is(by, en.Hero)) {
                                this._level.game.hero.mainSkillsManager.startDoubleJumpTutorial();
                            }
                        case "entranceLighthouse":
                            if (Std.is(by, en.Hero)) {
                                new EnterLighthouse((cast by : en.Hero));
                                var var941: Int;
                                var941 = 0;
                                var var946: Array<en.inter.HiddenTrigger>;
                                var946 = pr.Level.inlineL41(this._level.entitiesByClass, 60264);
                                while (true) {
                                    if (var941 >= var946.length) {
                                        break;
                                    }
                                    ht = var946[var941];
                                    var941++;
                                    if (ht.genericEventId == this.genericEventId) {
                                        ht.used = true;
                                    }
                                }
                            } else {
                                this.used = false;
                            }
                        case "fallToNextLevel":
                            cine.LevelTransition.goto(this.levelId);
                        case "firstCastleScreamerMeet":
                            if (this._level == null) {
                                var957 = null;
                            } else {
                                var var959: LevelMap;
                                if (this._level == null) {
                                    var959 = null;
                                } else {
                                    var959 = this._level.map;
                                }
                                var957 = var959.getRoomAt(this.cx, this.cy);
                            }
                            new cine.FirstCastleScreamerMeeting(var957);
                        case "flyingSwordCine":
                            stoneDoors = pr.Level.inlineL41(this._level.entitiesByClass, 40955);
                            swords = pr.Level.inlineL41(this._level.entitiesByClass, 52045);
                            if (stoneDoors.length > 0 && swords.length > 0) {
                                new FlyingSwordCine(this._level.game.hero, this.r.x + this.r.w * 0.5, this.r.y + this.r.h, stoneDoors[0], swords[0]);
                            }
                        case "giantEscape":
                            userStory4 = this._level.game.user.story;
                            if (userStory4.counters.exists("sawGiantEscaped")) {
                                var1003 = userStory4.counters.get("sawGiantEscaped");
                            } else {
                                var1003 = 0;
                            }
                            if (var1003 != 1) {
                                this._level.game.user.story.counters.set("sawGiantEscaped", 1);
                                new GiantEscape(this._level.game.hero);
                            } else {
                                var var1017: Int;
                                var1017 = 0;
                                var var1022: Array<en.inter.Examinable>;
                                var1022 = pr.Level.inlineL41(this._level.entitiesByClass, 6498);
                                while (true) {
                                    if (var1017 >= var1022.length) {
                                        break;
                                    }
                                    e1 = var1022[var1017];
                                    var1017++;
                                    var var1028: Room;
                                    if (e1._level == null) {
                                        var1028 = null;
                                    } else {
                                        var var1030: LevelMap;
                                        if (e1._level == null) {
                                            var1030 = null;
                                        } else {
                                            var1030 = e1._level.map;
                                        }
                                        var1028 = var1030.getRoomAt(e1.cx, e1.cy);
                                    }
                                    var var1035: Room;
                                    if (this._level == null) {
                                        var1035 = null;
                                    } else {
                                        var var1037: LevelMap;
                                        if (this._level == null) {
                                            var1037 = null;
                                        } else {
                                            var1037 = this._level.map;
                                        }
                                        var1035 = var1037.getRoomAt(this.cx, this.cy);
                                    }
                                    if (var1028 != var1035) {
                                        continue;
                                    }
                                    if (e1.customId == "key") {
                                        e1.destroy();
                                    } else {
                                        if (e1.customId == "hole") {
                                            var e1Cd: tool.Cooldown;
                                            e1Cd = e1.cd;
                                            var fastCheck2: haxe.ds.IntMap<Dynamic>;
                                            fastCheck2 = e1Cd.fastCheck;
                                            var get2: Dynamic;
                                            get2 = e1Cd.fastCheck.get(811597824);
                                            var var94: tool.Cooldown.CdInst;
                                            var94 = get2;
                                            if (var94 != null) {
                                                var cdList2: Array<Dynamic>;
                                                cdList2 = e1Cd.cdList;
                                                e1Cd.cdList.remove(var94);
                                                var94.frames = 0.0;
                                                e1Cd.fastCheck.remove(var94.k);
                                            }
                                            var e1Cd2: tool.Cooldown;
                                            e1Cd2 = e1.cd;
                                            var fastCheck3: haxe.ds.IntMap<Dynamic>;
                                            fastCheck3 = e1Cd2.fastCheck;
                                            var get3: Dynamic;
                                            get3 = e1Cd2.fastCheck.get(813694976);
                                            var var1058: tool.Cooldown.CdInst;
                                            var1058 = get3;
                                            if (var1058 != null) {
                                                var cdList3: Array<Dynamic>;
                                                cdList3 = e1Cd2.cdList;
                                                e1Cd2.cdList.remove(var1058);
                                                var1058.frames = 0.0;
                                                e1Cd2.fastCheck.remove(var1058.k);
                                            }
                                        }
                                    }
                                }
                            }
                        case "giantNoise":
                            if (this._level == null) {
                                var1066 = null;
                            } else {
                                var1066 = this._level.game.user;
                            }
                            story6 = var1066.story;
                            if (story6.counters.exists("kingKilled")) {
                                var1076 = story6.counters.get("kingKilled");
                            } else {
                                var1076 = 0;
                            }
                            if (var1076 == 1) {
                                var var1081: User;
                                if (this._level == null) {
                                    var1081 = null;
                                } else {
                                    var1081 = this._level.game.user;
                                }
                                var story7: tool.StoryManager;
                                story7 = var1081.story;
                                var var1091: Null<Int>;
                                if (story7.counters.exists("heardGiantNoise")) {
                                    var1091 = story7.counters.get("heardGiantNoise");
                                } else {
                                    var1091 = 0;
                                }
                                var1095 = var1091 != 1;
                            } else {
                                var1095 = false;
                            }
                            if (var1095) {
                                var var1097: User;
                                if (this._level == null) {
                                    var1097 = null;
                                } else {
                                    var1097 = this._level.game.user;
                                }
                                var story8: tool.StoryManager;
                                story8 = var1097.story;
                                var var1107: Null<Int>;
                                if (story8.counters.exists("cavernDoorOpened")) {
                                    var1107 = story8.counters.get("cavernDoorOpened");
                                } else {
                                    var1107 = 0;
                                }
                                var1111 = var1107 != 1;
                            } else {
                                var1111 = false;
                            }
                            if (var1111) {
                                new GiantNoise(this._level.game.hero);
                            }
                        case "greenhouseReached":
                            userStory5 = this._level.game.user.story;
                            if (userStory5.counters.exists("greenhouseReached")) {
                                var1125 = userStory5.counters.get("greenhouseReached");
                            } else {
                                var1125 = 0;
                            }
                            if (var1125 != 1) {
                                this._level.game.user.story.counters.set("greenhouseReached", 1);
                            }
                        case "hideHUD":
                            if (Std.is(by, en.Hero) && !HUD.ME.isHidden) {
                                HUD.ME.hide(null);
                            }
                            this.used = false;
                        case "instantHideHUD":
                            if (Std.is(by, en.Hero) && !HUD.ME.isHidden) {
                                HUD.ME.hide(true);
                            }
                            this.used = false;
                        case "introduceAmazonBrutal":
                            if (Std.is(by, en.Hero)) {
                                var hero1: en.Hero;
                                hero1 = (cast by : en.Hero);
                                var var1215: Bool;
                                if (hero1._level != null) {
                                    var var1158: LevelMap;
                                    if (hero1._level == null) {
                                        var1158 = null;
                                    } else {
                                        var1158 = hero1._level.map;
                                    }
                                    if (var1158 != null) {
                                        var var1161: LevelMap;
                                        if (hero1._level == null) {
                                            var1161 = null;
                                        } else {
                                            var1161 = hero1._level.map;
                                        }
                                        var hero1Cx: Int;
                                        hero1Cx = hero1.cx;
                                        var var1166: Int;
                                        var1166 = hero1.cy + 1;
                                        var var1195: LevelMap;
                                        var var1197: Int;
                                        var var1198: Int;
                                        if (hero1Cx < 0 || hero1Cx >= var1161.wid || var1166 < 0 || var1166 >= var1161.hei || var1161.collisions[hero1Cx + var1166 * var1161.wid] & 1 != 0) {
                                            var hero1Yr: Float;
                                            hero1Yr = hero1.yr;
                                            var var25: LevelMap;
                                            if (hero1._level == null) {
                                                var25 = null;
                                            } else {
                                                var25 = hero1._level.map;
                                            }
                                            var36 = var25.getGroundYr(hero1.cx, hero1.cy, hero1.xr, hero1.yr);
                                            if (hero1Yr >= var36 && hero1.dy == 0.0) {
                                                var1215 = true;
                                            } else {
                                                if (!hero1.ignoreSlopes && Math.abs(hero1.dy) < 0.1) {
                                                    if (hero1._level == null) {
                                                        var1195 = null;
                                                    } else {
                                                        var1195 = hero1._level.map;
                                                    }
                                                    var1197 = hero1.cx;
                                                    var1198 = hero1.cy;
                                                    var1215 = var1197 >= 0 && var1197 < var1195.wid && var1198 >= 0 && var1198 < var1195.hei && var1195.collisions[var1197 + var1198 * var1195.wid] & 512 != 0;
                                                } else {
                                                    var1215 = false;
                                                }
                                            }
                                        } else {
                                            if (!hero1.ignoreSlopes && Math.abs(hero1.dy) < 0.1) {
                                                if (hero1._level == null) {
                                                    var1195 = null;
                                                } else {
                                                    var1195 = hero1._level.map;
                                                }
                                                var1197 = hero1.cx;
                                                var1198 = hero1.cy;
                                                var1215 = var1197 >= 0 && var1197 < var1195.wid && var1198 >= 0 && var1198 < var1195.hei && var1195.collisions[var1197 + var1198 * var1195.wid] & 512 != 0;
                                            } else {
                                                var1215 = false;
                                            }
                                        }
                                    } else {
                                        var1215 = false;
                                    }
                                } else {
                                    var1215 = false;
                                }
                                var var1227: Bool;
                                if (!var1215 && hero1.collisionMode != CollisionMode.Ladder && hero1.collisionMode != CollisionMode.WallGrab) {
                                    var hero1ActiveSkillsManager: tool.hero.HeroActiveSkillsManager;
                                    hero1ActiveSkillsManager = hero1.activeSkillsManager;
                                    var1227 = hero1ActiveSkillsManager.hero._level != null && hero1ActiveSkillsManager.hero._level.getRunningPowers(pow.Wings, hero1ActiveSkillsManager.hero, null, cast hero1ActiveSkillsManager.__atkRunningPowers).length > 0;
                                } else {
                                    var1227 = true;
                                }
                                if (var1227) {
                                    new cine.IntroduceAmazonBrutal((cast by : en.Hero));
                                    var var1229: Int;
                                    var1229 = 0;
                                    var var1234: Array<en.inter.HiddenTrigger>;
                                    var1234 = pr.Level.inlineL41(this._level.entitiesByClass, 60264);
                                    while (true) {
                                        if (var1229 >= var1234.length) {
                                            break;
                                        }
                                        ht = var1234[var1229];
                                        var1229++;
                                        var var1240: Room;
                                        if (ht._level == null) {
                                            var1240 = null;
                                        } else {
                                            var var1242: LevelMap;
                                            if (ht._level == null) {
                                                var1242 = null;
                                            } else {
                                                var1242 = ht._level.map;
                                            }
                                            var1240 = var1242.getRoomAt(ht.cx, ht.cy);
                                        }
                                        var var1247: Room;
                                        if (this._level == null) {
                                            var1247 = null;
                                        } else {
                                            var var1249: LevelMap;
                                            if (this._level == null) {
                                                var1249 = null;
                                            } else {
                                                var1249 = this._level.map;
                                            }
                                            var1247 = var1249.getRoomAt(this.cx, this.cy);
                                        }
                                        if (var1240 == var1247 && ht.genericEventId == this.genericEventId) {
                                            ht.used = true;
                                        }
                                    }
                                } else {
                                    this.used = false;
                                }
                            } else {
                                this.used = false;
                            }
                        case "introduceAmazonTactic":
                            if (Std.is(by, en.Hero)) {
                                var hero2: en.Hero;
                                hero2 = (cast by : en.Hero);
                                var var1324: Bool;
                                if (hero2._level != null) {
                                    var var1262: LevelMap;
                                    if (hero2._level == null) {
                                        var1262 = null;
                                    } else {
                                        var1262 = hero2._level.map;
                                    }
                                    if (var1262 != null) {
                                        var var1265: LevelMap;
                                        if (hero2._level == null) {
                                            var1265 = null;
                                        } else {
                                            var1265 = hero2._level.map;
                                        }
                                        var hero2Cx: Int;
                                        hero2Cx = hero2.cx;
                                        var var1270: Int;
                                        var1270 = hero2.cy + 1;
                                        var var1304: LevelMap;
                                        var var1306: Int;
                                        var var1307: Int;
                                        if (hero2Cx < 0 || hero2Cx >= var1265.wid || var1270 < 0 || var1270 >= var1265.hei || var1265.collisions[hero2Cx + var1270 * var1265.wid] & 1 != 0) {
                                            var hero2Yr: Float;
                                            hero2Yr = hero2.yr;
                                            var var1290: LevelMap;
                                            if (hero2._level == null) {
                                                var1290 = null;
                                            } else {
                                                var1290 = hero2._level.map;
                                            }
                                            var38 = var1290.getGroundYr(hero2.cx, hero2.cy, hero2.xr, hero2.yr);
                                            if (hero2Yr >= var38 && hero2.dy == 0.0) {
                                                var1324 = true;
                                            } else {
                                                if (!hero2.ignoreSlopes && Math.abs(hero2.dy) < 0.1) {
                                                    if (hero2._level == null) {
                                                        var1304 = null;
                                                    } else {
                                                        var1304 = hero2._level.map;
                                                    }
                                                    var1306 = hero2.cx;
                                                    var1307 = hero2.cy;
                                                    var1324 = var1306 >= 0 && var1306 < var1304.wid && var1307 >= 0 && var1307 < var1304.hei && var1304.collisions[var1306 + var1307 * var1304.wid] & 512 != 0;
                                                } else {
                                                    var1324 = false;
                                                }
                                            }
                                        } else {
                                            if (!hero2.ignoreSlopes && Math.abs(hero2.dy) < 0.1) {
                                                if (hero2._level == null) {
                                                    var1304 = null;
                                                } else {
                                                    var1304 = hero2._level.map;
                                                }
                                                var1306 = hero2.cx;
                                                var1307 = hero2.cy;
                                                var1324 = var1306 >= 0 && var1306 < var1304.wid && var1307 >= 0 && var1307 < var1304.hei && var1304.collisions[var1306 + var1307 * var1304.wid] & 512 != 0;
                                            } else {
                                                var1324 = false;
                                            }
                                        }
                                    } else {
                                        var1324 = false;
                                    }
                                } else {
                                    var1324 = false;
                                }
                                var var1341: Bool;
                                if (!var1324 && hero2.collisionMode != CollisionMode.Ladder && hero2.collisionMode != CollisionMode.WallGrab) {
                                    var hero2ActiveSkillsManager: tool.hero.HeroActiveSkillsManager;
                                    hero2ActiveSkillsManager = hero2.activeSkillsManager;
                                    var1341 = hero2ActiveSkillsManager.hero._level != null && hero2ActiveSkillsManager.hero._level.getRunningPowers(pow.Wings, hero2ActiveSkillsManager.hero, null, cast hero2ActiveSkillsManager.__atkRunningPowers).length > 0;
                                } else {
                                    var1341 = true;
                                }
                                if (var1341) {
                                    new cine.IntroduceAmazonTactic((cast by : en.Hero));
                                    var var1343: Int;
                                    var1343 = 0;
                                    var var1348: Array<en.inter.HiddenTrigger>;
                                    var1348 = pr.Level.inlineL41(this._level.entitiesByClass, 60264);
                                    while (true) {
                                        if (var1343 >= var1348.length) {
                                            break;
                                        }
                                        ht = var1348[var1343];
                                        var1343++;
                                        var var1354: Room;
                                        if (ht._level == null) {
                                            var1354 = null;
                                        } else {
                                            var var1356: LevelMap;
                                            if (ht._level == null) {
                                                var1356 = null;
                                            } else {
                                                var1356 = ht._level.map;
                                            }
                                            var1354 = var1356.getRoomAt(ht.cx, ht.cy);
                                        }
                                        var var1361: Room;
                                        if (this._level == null) {
                                            var1361 = null;
                                        } else {
                                            var var1363: LevelMap;
                                            if (this._level == null) {
                                                var1363 = null;
                                            } else {
                                                var1363 = this._level.map;
                                            }
                                            var1361 = var1363.getRoomAt(this.cx, this.cy);
                                        }
                                        if (var1354 == var1361 && ht.genericEventId == this.genericEventId) {
                                            ht.used = true;
                                        }
                                    }
                                } else {
                                    this.used = false;
                                }
                            } else {
                                this.used = false;
                            }
                        case "lockBossRune":
                            var1372 = 0;
                            var1377 = pr.Level.inlineL41(this._level.entitiesByClass, 11020);
                            while (true) {
                                if (var1372 >= var1377.length) {
                                    break;
                                }
                                var sbr: en.inter.SwitchBossRune;
                                sbr = var1377[var1372];
                                var1372++;
                                sbr.lock();
                            }
                            var1382 = 0;
                            var1387 = pr.Level.inlineL41(this._level.entitiesByClass, 51661);
                            while (true) {
                                if (var1382 >= var1387.length) {
                                    break;
                                }
                                var aspectMaster: en.inter.npc.AspectMaster;
                                aspectMaster = var1387[var1382];
                                var1382++;
                                aspectMaster.lock();
                            }
                            enumValueMap = new haxe.ds.EnumValueMap<Dynamic,String>();
                            enumValueMap.set(EAchievement.FIGHT_BEAT_BEHEMOTH_NODAMAGE, "FlawlessBehemoth");
                            enumValueMap.set(EAchievement.FIGHT_BEAT_BEHOLDER_NODAMAGE, "FlawlessBeholder");
                            enumValueMap.set(EAchievement.FIGHT_BEAT_KINGSHAND_NODAMAGE, "FlawlessHotk");
                            enumValueMap.set(EAchievement.FIGHT_BEAT_BERSERK_NODAMAGE, "FlawlessAssassin");
                            enumValueMap.set(EAchievement.FIGHT_BEAT_GIANT_NODAMAGE, "FlawlessGiant");
                            enumValueMap.set(EAchievement.FIGHT_BEAT_GARDENER_NODAMAGE, "FlawlessGardener");
                            enumValueMap.set(EAchievement.FIGHT_BEAT_MAMATICK_NODAMAGE, "FlawlessTick");
                            blueprintsMap = enumValueMap;
                            achievement = blueprintsMap.keys();
                            while (true) {
                                var achievementHasNext: Bool;
                                achievementHasNext = achievement.hasNext();
                                if (!achievementHasNext) {
                                    break;
                                }
                                var achievement1: EAchievement;
                                achievement1 = achievement.next();
                                if (Achievements.hasAchievement(achievement1)) {
                                    var var1409: User;
                                    if (this._level == null) {
                                        var1409 = null;
                                    } else {
                                        var var1410: pr.Level;
                                        var1410 = this._level;
                                        var1409 = this._level.game.user;
                                    }
                                    if (!var1409.itemMeta.hasRevealedItemOrInCollector(blueprintsMap.get(achievement1))) {
                                        var var1416: pr.Level;
                                        var1416 = this._level;
                                        this._level.game.hero.pickBlueprint(blueprintsMap.get(achievement1));
                                    }
                                }
                            }
                        case "nunchuckPanCine":
                            if (Std.is(by, en.Hero)) {
                                new NunchuckPanIntro((cast by : en.Hero));
                            }
                        case "openTriggeredDoors":
                            var1425 = 0;
                            var1430 = pr.Level.inlineL41(this._level.entitiesByClass, 64804);
                            while (true) {
                                if (var1425 >= var1430.length) {
                                    break;
                                }
                                var door1: en.inter.door.TriggeredDoor;
                                door1 = var1430[var1425];
                                var1425++;
                                var var1436: Room;
                                if (door1._level == null) {
                                    var1436 = null;
                                } else {
                                    var var1438: LevelMap;
                                    if (door1._level == null) {
                                        var1438 = null;
                                    } else {
                                        var1438 = door1._level.map;
                                    }
                                    var1436 = var1438.getRoomAt(door1.cx, door1.cy);
                                }
                                var var1443: Room;
                                if (this._level == null) {
                                    var1443 = null;
                                } else {
                                    var var1445: LevelMap;
                                    if (this._level == null) {
                                        var1445 = null;
                                    } else {
                                        var1445 = this._level.map;
                                    }
                                    var1443 = var1445.getRoomAt(this.cx, this.cy);
                                }
                                if (var1436 != var1443) {
                                    return;
                                }
                                if (door1._closed) {
                                    var door1Triggerability: Triggerability;
                                    door1Triggerability = door1.triggerability;
                                    var var1451: Int;
                                    var1451 = Type.enumIndex(door1.triggerability);
                                    var var1452: Triggerability;
                                    switch (var1451) {
                                        case 0:
                                        case 1:
                                            var1452 = Triggerability.Never;
                                            door1.triggerability = var1452;
                                            door1.onDistantTrigger(this, by);
                                        case 2:
                                            door1.onDistantTrigger(this, by);
                                    }
                                }
                                door1.applyPermanentlyOpen();
                            }
                        case "paxEnd":
                            this._level.game.log.textWithTitle(GetText.inlineL113(Lang.t, "A suivre...", null), GetText.inlineL113(Lang.t, "Félicitations ! Vous avez atteint la fin de cette demo !", null), null, null);
                        case "portableDoorTrigger":
                            worthy = true;
                            if (this._level == null) {
                                var1465 = null;
                            } else {
                                var1465 = this._level.map;
                            }
                            room = var1465.getRoomAt(this.cx, this.cy);
                            var1469 = 0;
                            var1474 = pr.Level.inlineL41(this._level.entitiesByClass, 30924);
                            while (true) {
                                if (var1469 >= var1474.length) {
                                    break;
                                }
                                var door2: en.inter.Door;
                                door2 = var1474[var1469];
                                var1469++;
                                var var1480: LevelMap;
                                if (this._level == null) {
                                    var1480 = null;
                                } else {
                                    var1480 = this._level.map;
                                }
                                var door2Cy: Int;
                                door2Cy = door2.cy;
                                if (var1480.getRoomAt(door2.cx, door2.cy) == room && door2.broken) {
                                    worthy = false;
                                    break;
                                }
                            }
                            if (worthy) {
                                var var1487: Int;
                                var1487 = 0;
                                var var1492: Array<en.inter.Examinable>;
                                var1492 = pr.Level.inlineL41(this._level.entitiesByClass, 6498);
                                while (true) {
                                    if (var1487 >= var1492.length) {
                                        break;
                                    }
                                    e1 = var1492[var1487];
                                    var1487++;
                                    if (e1.customId == "unworthy") {
                                        e1.destroy();
                                    }
                                }
                            } else {
                                var var1499: Int;
                                var1499 = 0;
                                var var1504: Array<en.inter.Examinable>;
                                var1504 = pr.Level.inlineL41(this._level.entitiesByClass, 6498);
                                while (true) {
                                    if (var1499 >= var1504.length) {
                                        break;
                                    }
                                    e1 = var1504[var1499];
                                    var1499++;
                                    if (e1.customId == "worthy") {
                                        e1.destroy();
                                    }
                                }
                            }
                        case "purpleBridge":
                            if (Std.is(by, en.Hero)) {
                                var var1514: User;
                                if (this._level == null) {
                                    var1514 = null;
                                } else {
                                    var1514 = this._level.game.user;
                                }
                                var story9: tool.StoryManager;
                                story9 = var1514.story;
                                var var1524: Null<Int>;
                                if (story9.counters.exists("activatedGardenBridge")) {
                                    var1524 = story9.counters.get("activatedGardenBridge");
                                } else {
                                    var1524 = 0;
                                }
                                var1528 = var1524 != 1;
                            } else {
                                var1528 = false;
                            }
                            if (var1528) {
                                new DiscoverPurpleBridge((cast by : en.Hero), this.r.x + this.r.w);
                            }
                        case "roomBehemoth", "roomBeholder", "roomBerserk":
                            if (this.genericEventId == "roomBerserk") {
                                var var1538: User;
                                if (this._level == null) {
                                    var1538 = null;
                                } else {
                                    var1538 = this._level.game.user;
                                }
                                var story10: tool.StoryManager;
                                story10 = var1538.story;
                                var var1548: Null<Int>;
                                if (story10.counters.exists("kingKilled")) {
                                    var1548 = story10.counters.get("kingKilled");
                                } else {
                                    var1548 = 0;
                                }
                                var1552 = var1548 == 1;
                            } else {
                                var1552 = false;
                            }
                            if (var1552) {
                                var var1554: User;
                                if (this._level == null) {
                                    var1554 = null;
                                } else {
                                    var1554 = this._level.game.user;
                                }
                                var story11: tool.StoryManager;
                                story11 = var1554.story;
                                var var1564: Null<Int>;
                                if (story11.counters.exists("collectorKilled")) {
                                    var1564 = story11.counters.get("collectorKilled");
                                } else {
                                    var1564 = 0;
                                }
                                var1568 = var1564 == 1;
                            } else {
                                var1568 = false;
                            }
                            if (var1568) {
                                var var1570: User;
                                if (this._level == null) {
                                    var1570 = null;
                                } else {
                                    var1570 = this._level.game.user;
                                }
                                var story12: tool.StoryManager;
                                story12 = var1570.story;
                                var var1579: Null<Int>;
                                if (story12.counters.exists("kickedBackByBerserk")) {
                                    var1579 = story12.counters.get("kickedBackByBerserk");
                                } else {
                                    var1579 = 0;
                                }
                                var1583 = var1579 != 1;
                            } else {
                                var1583 = false;
                            }
                            if (var1583) {
                                var var1585: User;
                                if (this._level == null) {
                                    var1585 = null;
                                } else {
                                    var1585 = this._level.game.user;
                                }
                                if (!var1585.itemMeta.hasUnlockedItem("KingDefault")) {
                                    if (Std.is(by, en.Hero)) {
                                        var hero3: en.Hero;
                                        hero3 = (cast by : en.Hero);
                                        new EnterTimeKeeperRoomFirst(hero3);
                                        var var1593: Int;
                                        var1593 = 0;
                                        var var1598: Array<en.inter.HiddenTrigger>;
                                        var1598 = pr.Level.inlineL41(this._level.entitiesByClass, 60264);
                                        while (true) {
                                            if (var1593 >= var1598.length) {
                                                break;
                                            }
                                            ht = var1598[var1593];
                                            var1593++;
                                            var var1604: Room;
                                            if (ht._level == null) {
                                                var1604 = null;
                                            } else {
                                                var var1606: LevelMap;
                                                if (ht._level == null) {
                                                    var1606 = null;
                                                } else {
                                                    var1606 = ht._level.map;
                                                }
                                                var1604 = var1606.getRoomAt(ht.cx, ht.cy);
                                            }
                                            var var1611: Room;
                                            if (this._level == null) {
                                                var1611 = null;
                                            } else {
                                                var var1613: LevelMap;
                                                if (this._level == null) {
                                                    var1613 = null;
                                                } else {
                                                    var1613 = this._level.map;
                                                }
                                                var1611 = var1613.getRoomAt(this.cx, this.cy);
                                            }
                                            if (var1604 == var1611 && ht.genericEventId == this.genericEventId) {
                                                ht.used = true;
                                            }
                                        }
                                    } else {
                                        this.used = false;
                                    }
                                } else {
                                    if (Std.is(by, en.Hero)) {
                                        var123 = this._level.boss;
                                        if (var123._level == null) {
                                            var1625 = null;
                                        } else {
                                            if (var123._level == null) {
                                                var1627 = null;
                                            } else {
                                                var1627 = var123._level.map;
                                            }
                                            var1625 = var1627.getRoomAt(var123.cx, var123.cy);
                                        }
                                        if (this._level == null) {
                                            var1632 = null;
                                        } else {
                                            if (this._level == null) {
                                                var1634 = null;
                                            } else {
                                                var1634 = this._level.map;
                                            }
                                            var1632 = var1634.getRoomAt(this.cx, this.cy);
                                        }
                                        var124 = var1625 == var1632;
                                    } else {
                                        var124 = false;
                                    }
                                    if (var124) {
                                        if (this.genericEventId == "roomBehemoth" && (cast this._level.boss : en.mob.boss.Behemoth).bossRushModifiers.bossRushClone != null) {
                                            new EnterDualBehemoth((cast by : en.Hero));
                                        } else {
                                            new EnterRoomBoss((cast by : en.Hero));
                                        }
                                        var1645 = 0;
                                        var1650 = pr.Level.inlineL41(this._level.entitiesByClass, 60264);
                                        while (true) {
                                            if (var1645 >= var1650.length) {
                                                break;
                                            }
                                            ht = var1650[var1645];
                                            var1645++;
                                            if (ht._level == null) {
                                                var1656 = null;
                                            } else {
                                                if (ht._level == null) {
                                                    var1658 = null;
                                                } else {
                                                    var1658 = ht._level.map;
                                                }
                                                var1656 = var1658.getRoomAt(ht.cx, ht.cy);
                                            }
                                            if (this._level == null) {
                                                var1663 = null;
                                            } else {
                                                if (this._level == null) {
                                                    var1665 = null;
                                                } else {
                                                    var1665 = this._level.map;
                                                }
                                                var1663 = var1665.getRoomAt(this.cx, this.cy);
                                            }
                                            if (var1656 == var1663 && ht.genericEventId == this.genericEventId) {
                                                ht.used = true;
                                            }
                                        }
                                    } else {
                                        this.used = false;
                                    }
                                }
                            } else {
                                if (Std.is(by, en.Hero)) {
                                    var123 = this._level.boss;
                                    if (var123._level == null) {
                                        var1625 = null;
                                    } else {
                                        if (var123._level == null) {
                                            var1627 = null;
                                        } else {
                                            var1627 = var123._level.map;
                                        }
                                        var1625 = var1627.getRoomAt(var123.cx, var123.cy);
                                    }
                                    if (this._level == null) {
                                        var1632 = null;
                                    } else {
                                        if (this._level == null) {
                                            var1634 = null;
                                        } else {
                                            var1634 = this._level.map;
                                        }
                                        var1632 = var1634.getRoomAt(this.cx, this.cy);
                                    }
                                    var124 = var1625 == var1632;
                                } else {
                                    var124 = false;
                                }
                                if (var124) {
                                    if (this.genericEventId == "roomBehemoth" && (cast this._level.boss : en.mob.boss.Behemoth).bossRushModifiers.bossRushClone != null) {
                                        new EnterDualBehemoth((cast by : en.Hero));
                                    } else {
                                        new EnterRoomBoss((cast by : en.Hero));
                                    }
                                    var1645 = 0;
                                    var1650 = pr.Level.inlineL41(this._level.entitiesByClass, 60264);
                                    while (true) {
                                        if (var1645 >= var1650.length) {
                                            break;
                                        }
                                        ht = var1650[var1645];
                                        var1645++;
                                        if (ht._level == null) {
                                            var1656 = null;
                                        } else {
                                            if (ht._level == null) {
                                                var1658 = null;
                                            } else {
                                                var1658 = ht._level.map;
                                            }
                                            var1656 = var1658.getRoomAt(ht.cx, ht.cy);
                                        }
                                        if (this._level == null) {
                                            var1663 = null;
                                        } else {
                                            if (this._level == null) {
                                                var1665 = null;
                                            } else {
                                                var1665 = this._level.map;
                                            }
                                            var1663 = var1665.getRoomAt(this.cx, this.cy);
                                        }
                                        if (var1656 == var1663 && ht.genericEventId == this.genericEventId) {
                                            ht.used = true;
                                        }
                                    }
                                } else {
                                    this.used = false;
                                }
                            }
                        case "roomCollectorBoss":
                            if (Std.is(by, en.Hero)) {
                                var var1676: User;
                                if (this._level == null) {
                                    var1676 = null;
                                } else {
                                    var1676 = this._level.game.user;
                                }
                                var story13: tool.StoryManager;
                                story13 = var1676.story;
                                var var1686: Null<Int>;
                                if (story13.counters.exists("collectorMet")) {
                                    var1686 = story13.counters.get("collectorMet");
                                } else {
                                    var1686 = 0;
                                }
                                if (var1686 == 1) {
                                    new StartCollectorFightAlt((cast by : en.Hero));
                                } else {
                                    new MeetCollectorEnd(null);
                                }
                            } else {
                                this.used = false;
                            }
                        case "roomDeath":
                            if (Std.is(by, en.Hero)) {
                                new EnterRoomDeathBoss((cast by : en.Hero));
                            } else {
                                this.used = false;
                            }
                        case "roomDooku":
                            if (Std.is(by, en.Hero)) {
                                var boss2: en.mob.Boss;
                                boss2 = this._level.boss;
                                var var1702: Room;
                                if (boss2._level == null) {
                                    var1702 = null;
                                } else {
                                    var var1704: LevelMap;
                                    if (boss2._level == null) {
                                        var1704 = null;
                                    } else {
                                        var1704 = boss2._level.map;
                                    }
                                    var1702 = var1704.getRoomAt(boss2.cx, boss2.cy);
                                }
                                var var1709: Room;
                                if (this._level == null) {
                                    var1709 = null;
                                } else {
                                    var var1711: LevelMap;
                                    if (this._level == null) {
                                        var1711 = null;
                                    } else {
                                        var1711 = this._level.map;
                                    }
                                    var1709 = var1711.getRoomAt(this.cx, this.cy);
                                }
                                var1715 = var1702 == var1709;
                            } else {
                                var1715 = false;
                            }
                            if (var1715) {
                                new cine.EnterDookuBossRoom((cast by : en.Hero));
                                var var1717: Int;
                                var1717 = 0;
                                var var1722: Array<en.inter.HiddenTrigger>;
                                var1722 = pr.Level.inlineL41(this._level.entitiesByClass, 60264);
                                while (true) {
                                    if (var1717 >= var1722.length) {
                                        break;
                                    }
                                    ht = var1722[var1717];
                                    var1717++;
                                    var var1728: Room;
                                    if (ht._level == null) {
                                        var1728 = null;
                                    } else {
                                        var var1730: LevelMap;
                                        if (ht._level == null) {
                                            var1730 = null;
                                        } else {
                                            var1730 = ht._level.map;
                                        }
                                        var1728 = var1730.getRoomAt(ht.cx, ht.cy);
                                    }
                                    var var1735: Room;
                                    if (this._level == null) {
                                        var1735 = null;
                                    } else {
                                        var var1737: LevelMap;
                                        if (this._level == null) {
                                            var1737 = null;
                                        } else {
                                            var1737 = this._level.map;
                                        }
                                        var1735 = var1737.getRoomAt(this.cx, this.cy);
                                    }
                                    if (var1728 == var1735 && ht.genericEventId == this.genericEventId) {
                                        ht.used = true;
                                    }
                                }
                            } else {
                                this.used = false;
                            }
                        case "roomGardenerBoss":
                            if (Std.is(by, en.Hero)) {
                                var boss3: en.mob.Boss;
                                boss3 = this._level.boss;
                                var var1750: Room;
                                if (boss3._level == null) {
                                    var1750 = null;
                                } else {
                                    var var1752: LevelMap;
                                    if (boss3._level == null) {
                                        var1752 = null;
                                    } else {
                                        var1752 = boss3._level.map;
                                    }
                                    var1750 = var1752.getRoomAt(boss3.cx, boss3.cy);
                                }
                                var var1757: Room;
                                if (this._level == null) {
                                    var1757 = null;
                                } else {
                                    var var1759: LevelMap;
                                    if (this._level == null) {
                                        var1759 = null;
                                    } else {
                                        var1759 = this._level.map;
                                    }
                                    var1757 = var1759.getRoomAt(this.cx, this.cy);
                                }
                                var1763 = var1750 == var1757;
                            } else {
                                var1763 = false;
                            }
                            if (var1763) {
                                new EnterRoomGardenerBoss((cast by : en.Hero));
                                var var1765: Int;
                                var1765 = 0;
                                var var1770: Array<en.inter.HiddenTrigger>;
                                var1770 = pr.Level.inlineL41(this._level.entitiesByClass, 60264);
                                while (true) {
                                    if (var1765 >= var1770.length) {
                                        break;
                                    }
                                    ht = var1770[var1765];
                                    var1765++;
                                    var var1776: Room;
                                    if (ht._level == null) {
                                        var1776 = null;
                                    } else {
                                        var var1778: LevelMap;
                                        if (ht._level == null) {
                                            var1778 = null;
                                        } else {
                                            var1778 = ht._level.map;
                                        }
                                        var1776 = var1778.getRoomAt(ht.cx, ht.cy);
                                    }
                                    var var1783: Room;
                                    if (this._level == null) {
                                        var1783 = null;
                                    } else {
                                        var var1785: LevelMap;
                                        if (this._level == null) {
                                            var1785 = null;
                                        } else {
                                            var1785 = this._level.map;
                                        }
                                        var1783 = var1785.getRoomAt(this.cx, this.cy);
                                    }
                                    if (var1776 == var1783 && ht.genericEventId == this.genericEventId) {
                                        ht.used = true;
                                    }
                                }
                            } else {
                                this.used = false;
                            }
                        case "roomGiant":
                            if (Std.is(by, en.Hero)) {
                                var boss4: en.mob.Boss;
                                boss4 = this._level.boss;
                                var var1798: Room;
                                if (boss4._level == null) {
                                    var1798 = null;
                                } else {
                                    var var1800: LevelMap;
                                    if (boss4._level == null) {
                                        var1800 = null;
                                    } else {
                                        var1800 = boss4._level.map;
                                    }
                                    var1798 = var1800.getRoomAt(boss4.cx, boss4.cy);
                                }
                                var var1805: Room;
                                if (this._level == null) {
                                    var1805 = null;
                                } else {
                                    var var1807: LevelMap;
                                    if (this._level == null) {
                                        var1807 = null;
                                    } else {
                                        var1807 = this._level.map;
                                    }
                                    var1805 = var1807.getRoomAt(this.cx, this.cy);
                                }
                                var1811 = var1798 == var1805;
                            } else {
                                var1811 = false;
                            }
                            if (var1811) {
                                if (Std.is(this._level.boss, en.mob.boss.Giant) && (cast this._level.boss : en.mob.boss.Giant).bossRushModifiers.enabled) {
                                    new EnterModifiedGiantRoom((cast by : en.Hero));
                                } else {
                                    new EnterGiantRoom((cast by : en.Hero));
                                }
                                var var1820: Int;
                                var1820 = 0;
                                var var1825: Array<en.inter.HiddenTrigger>;
                                var1825 = pr.Level.inlineL41(this._level.entitiesByClass, 60264);
                                while (true) {
                                    if (var1820 >= var1825.length) {
                                        break;
                                    }
                                    ht = var1825[var1820];
                                    var1820++;
                                    var var1831: Room;
                                    if (ht._level == null) {
                                        var1831 = null;
                                    } else {
                                        var var1833: LevelMap;
                                        if (ht._level == null) {
                                            var1833 = null;
                                        } else {
                                            var1833 = ht._level.map;
                                        }
                                        var1831 = var1833.getRoomAt(ht.cx, ht.cy);
                                    }
                                    var var1838: Room;
                                    if (this._level == null) {
                                        var1838 = null;
                                    } else {
                                        var var1840: LevelMap;
                                        if (this._level == null) {
                                            var1840 = null;
                                        } else {
                                            var1840 = this._level.map;
                                        }
                                        var1838 = var1840.getRoomAt(this.cx, this.cy);
                                    }
                                    if (var1831 == var1838 && ht.genericEventId == this.genericEventId) {
                                        ht.used = true;
                                    }
                                }
                            } else {
                                this.used = false;
                            }
                        case "roomKingsHand":
                            if (Std.is(by, en.Hero)) {
                                var hero4: en.Hero;
                                hero4 = (cast by : en.Hero);
                                if (this._level.game.isBossRush()) {
                                    new EnterThroneBossRush(hero4);
                                } else {
                                    if (!hero4.hasSkin("king", null)) {
                                        new EnterThroneRoom(hero4);
                                        var var1856: Int;
                                        var1856 = 0;
                                        var var1861: Array<en.inter.HiddenTrigger>;
                                        var1861 = pr.Level.inlineL41(this._level.entitiesByClass, 60264);
                                        while (true) {
                                            if (var1856 >= var1861.length) {
                                                break;
                                            }
                                            ht = var1861[var1856];
                                            var1856++;
                                            if (ht.genericEventId == this.genericEventId) {
                                                ht.used = true;
                                            }
                                        }
                                    }
                                }
                            } else {
                                this.used = false;
                            }
                        case "roomKingsHandAsKing":
                            if (Std.is(by, en.Hero)) {
                                var hero5: en.Hero;
                                hero5 = (cast by : en.Hero);
                                if (hero5.hasSkin("king", null)) {
                                    new EnterThroneRoomAsKing(hero5);
                                    var var1875: Int;
                                    var1875 = 0;
                                    var var1880: Array<en.inter.HiddenTrigger>;
                                    var1880 = pr.Level.inlineL41(this._level.entitiesByClass, 60264);
                                    while (true) {
                                        if (var1875 >= var1880.length) {
                                            break;
                                        }
                                        ht = var1880[var1875];
                                        var1875++;
                                        if (ht.genericEventId == this.genericEventId) {
                                            ht.used = true;
                                        }
                                    }
                                }
                            } else {
                                this.used = false;
                            }
                        case "roomMamaTick":
                            if (Std.is(by, en.Hero)) {
                                var boss5: en.mob.Boss;
                                boss5 = this._level.boss;
                                var var1894: Room;
                                if (boss5._level == null) {
                                    var1894 = null;
                                } else {
                                    var var1896: LevelMap;
                                    if (boss5._level == null) {
                                        var1896 = null;
                                    } else {
                                        var1896 = boss5._level.map;
                                    }
                                    var1894 = var1896.getRoomAt(boss5.cx, boss5.cy);
                                }
                                var var1901: Room;
                                if (this._level == null) {
                                    var1901 = null;
                                } else {
                                    var var1903: LevelMap;
                                    if (this._level == null) {
                                        var1903 = null;
                                    } else {
                                        var1903 = this._level.map;
                                    }
                                    var1901 = var1903.getRoomAt(this.cx, this.cy);
                                }
                                var1907 = var1894 == var1901;
                            } else {
                                var1907 = false;
                            }
                            if (var1907) {
                                if (cast(this._level.game.user.story.getNpcProgress(NpcId.TickPriest), Int) > 0) {
                                    var mama: en.mob.boss.MamaTick;
                                    mama = (cast this._level.boss : en.mob.boss.MamaTick);
                                    if (!mama.isEmerged) {
                                        mama.publicEmerge();
                                    }
                                } else {
                                    new EnterRoomBoss((cast by : en.Hero));
                                }
                                var var1920: Int;
                                var1920 = 0;
                                var var1925: Array<en.inter.HiddenTrigger>;
                                var1925 = pr.Level.inlineL41(this._level.entitiesByClass, 60264);
                                while (true) {
                                    if (var1920 >= var1925.length) {
                                        break;
                                    }
                                    ht = var1925[var1920];
                                    var1920++;
                                    var var1931: Room;
                                    if (ht._level == null) {
                                        var1931 = null;
                                    } else {
                                        var var1933: LevelMap;
                                        if (ht._level == null) {
                                            var1933 = null;
                                        } else {
                                            var1933 = ht._level.map;
                                        }
                                        var1931 = var1933.getRoomAt(ht.cx, ht.cy);
                                    }
                                    var var1938: Room;
                                    if (this._level == null) {
                                        var1938 = null;
                                    } else {
                                        var var1940: LevelMap;
                                        if (this._level == null) {
                                            var1940 = null;
                                        } else {
                                            var1940 = this._level.map;
                                        }
                                        var1938 = var1940.getRoomAt(this.cx, this.cy);
                                    }
                                    if (var1931 == var1938 && ht.genericEventId == this.genericEventId) {
                                        ht.used = true;
                                    }
                                }
                            } else {
                                this.used = false;
                            }
                        case "roomMedusa":
                            if (Std.is(by, en.Hero)) {
                                var medusa: en.mob.Medusa;
                                medusa = null;
                                var var1950: Int;
                                var1950 = 0;
                                var var1955: Array<en.mob.Medusa>;
                                var1955 = pr.Level.inlineL41(this._level.entitiesByClass, 13726);
                                while (true) {
                                    if (var1950 >= var1955.length) {
                                        break;
                                    }
                                    var e2: en.mob.Medusa;
                                    e2 = var1955[var1950];
                                    var1950++;
                                    var var1961: Room;
                                    if (e2._level == null) {
                                        var1961 = null;
                                    } else {
                                        var var1963: LevelMap;
                                        if (e2._level == null) {
                                            var1963 = null;
                                        } else {
                                            var1963 = e2._level.map;
                                        }
                                        var1961 = var1963.getRoomAt(e2.cx, e2.cy);
                                    }
                                    var var1968: Room;
                                    if (this._level == null) {
                                        var1968 = null;
                                    } else {
                                        var var1970: LevelMap;
                                        if (this._level == null) {
                                            var1970 = null;
                                        } else {
                                            var1970 = this._level.map;
                                        }
                                        var1968 = var1970.getRoomAt(this.cx, this.cy);
                                    }
                                    if (var1961 == var1968) {
                                        medusa = e2;
                                        break;
                                    }
                                }
                                if (medusa != null) {
                                    new EnterRoomMedusa((cast by : en.Hero), medusa);
                                }
                            } else {
                                this.used = false;
                            }
                        case "roomQueen":
                            if (Std.is(by, en.Hero)) {
                                var boss6: en.mob.Boss;
                                boss6 = this._level.boss;
                                var var1981: Room;
                                if (boss6._level == null) {
                                    var1981 = null;
                                } else {
                                    var var1983: LevelMap;
                                    if (boss6._level == null) {
                                        var1983 = null;
                                    } else {
                                        var1983 = boss6._level.map;
                                    }
                                    var1981 = var1983.getRoomAt(boss6.cx, boss6.cy);
                                }
                                var var1988: Room;
                                if (this._level == null) {
                                    var1988 = null;
                                } else {
                                    var var1990: LevelMap;
                                    if (this._level == null) {
                                        var1990 = null;
                                    } else {
                                        var1990 = this._level.map;
                                    }
                                    var1988 = var1990.getRoomAt(this.cx, this.cy);
                                }
                                var1994 = var1981 == var1988;
                            } else {
                                var1994 = false;
                            }
                            if (var1994) {
                                new EnterRoomQueenBoss();
                                var var1995: Int;
                                var1995 = 0;
                                var var2000: Array<en.inter.HiddenTrigger>;
                                var2000 = pr.Level.inlineL41(this._level.entitiesByClass, 60264);
                                while (true) {
                                    if (var1995 >= var2000.length) {
                                        break;
                                    }
                                    ht = var2000[var1995];
                                    var1995++;
                                    var var2006: Room;
                                    if (ht._level == null) {
                                        var2006 = null;
                                    } else {
                                        var var2008: LevelMap;
                                        if (ht._level == null) {
                                            var2008 = null;
                                        } else {
                                            var2008 = ht._level.map;
                                        }
                                        var2006 = var2008.getRoomAt(ht.cx, ht.cy);
                                    }
                                    var var2013: Room;
                                    if (this._level == null) {
                                        var2013 = null;
                                    } else {
                                        var var2015: LevelMap;
                                        if (this._level == null) {
                                            var2015 = null;
                                        } else {
                                            var2015 = this._level.map;
                                        }
                                        var2013 = var2015.getRoomAt(this.cx, this.cy);
                                    }
                                    if (var2006 == var2013 && ht.genericEventId == this.genericEventId) {
                                        ht.used = true;
                                    }
                                }
                                var var2022: Int;
                                var2022 = 0;
                                var var2027: Array<en.inter.npc.TrainingKnightBoss>;
                                var2027 = pr.Level.inlineL41(this._level.entitiesByClass, 63310);
                                while (true) {
                                    if (var2022 >= var2027.length) {
                                        break;
                                    }
                                    var trainingKnight: en.inter.npc.TrainingKnightBoss;
                                    trainingKnight = var2027[var2022];
                                    var2022++;
                                    trainingKnight.destroy();
                                }
                            } else {
                                this.used = false;
                            }
                        case "secret":
                            if (Std.is(by, en.Hero)) {
                                this._level.game.log.text(GetText.inlineL113(Lang.t, "Zone secrète découverte !", null), 16777215, null, 0.6);
                                Achievements.setAchievement(EAchievement.EXPLO_FIRST_SECRETZONE);
                                tool.vote.SecretTip.onSecretFound();
                            }
                        case "showHUD":
                            if (Std.is(by, en.Hero) && HUD.ME.isHidden) {
                                HUD.ME.show(null);
                            }
                            this.used = false;
                        case "startAmazonBrutalBossFight":
                            survival = (pr.Level.inlineL41(this._level.entitiesByClass, 17814) : Array<Dynamic>)[0];
                            tactic = (pr.Level.inlineL41(this._level.entitiesByClass, 52880) : Array<Dynamic>)[0];
                            brutal = (pr.Level.inlineL41(this._level.entitiesByClass, 38651) : Array<Dynamic>)[0];
                            if (Std.is(by, en.Hero) && (survival != null && survival.life > 0 && !survival.destroyed || tactic != null && tactic.life > 0 && !tactic.destroyed || brutal != null && brutal.life > 0 && !brutal.destroyed)) {
                                new cine.StartAmazonBrutalBossFight((cast by : en.Hero));
                                var var2097: Int;
                                var2097 = 0;
                                var var2102: Array<en.inter.HiddenTrigger>;
                                var2102 = pr.Level.inlineL41(this._level.entitiesByClass, 60264);
                                while (true) {
                                    if (var2097 >= var2102.length) {
                                        break;
                                    }
                                    ht = var2102[var2097];
                                    var2097++;
                                    var var2108: Room;
                                    if (ht._level == null) {
                                        var2108 = null;
                                    } else {
                                        var var2110: LevelMap;
                                        if (ht._level == null) {
                                            var2110 = null;
                                        } else {
                                            var2110 = ht._level.map;
                                        }
                                        var2108 = var2110.getRoomAt(ht.cx, ht.cy);
                                    }
                                    var var2115: Room;
                                    if (this._level == null) {
                                        var2115 = null;
                                    } else {
                                        var var2117: LevelMap;
                                        if (this._level == null) {
                                            var2117 = null;
                                        } else {
                                            var2117 = this._level.map;
                                        }
                                        var2115 = var2117.getRoomAt(this.cx, this.cy);
                                    }
                                    if (var2108 == var2115 && ht.genericEventId == this.genericEventId) {
                                        ht.used = true;
                                    }
                                }
                            } else {
                                this.used = false;
                            }
                        case "startAmazonSurvivalBossFight":
                            survival = (pr.Level.inlineL41(this._level.entitiesByClass, 17814) : Array<Dynamic>)[0];
                            if (Std.is(by, en.Hero) && survival != null && survival.life > 0 && !survival.destroyed) {
                                new cine.StartAmazonSurvivalBossFight((cast by : en.Hero));
                                var var2140: Int;
                                var2140 = 0;
                                var var2145: Array<en.inter.HiddenTrigger>;
                                var2145 = pr.Level.inlineL41(this._level.entitiesByClass, 60264);
                                while (true) {
                                    if (var2140 >= var2145.length) {
                                        break;
                                    }
                                    ht = var2145[var2140];
                                    var2140++;
                                    var var2151: Room;
                                    if (ht._level == null) {
                                        var2151 = null;
                                    } else {
                                        var var2153: LevelMap;
                                        if (ht._level == null) {
                                            var2153 = null;
                                        } else {
                                            var2153 = ht._level.map;
                                        }
                                        var2151 = var2153.getRoomAt(ht.cx, ht.cy);
                                    }
                                    var var2158: Room;
                                    if (this._level == null) {
                                        var2158 = null;
                                    } else {
                                        var var2160: LevelMap;
                                        if (this._level == null) {
                                            var2160 = null;
                                        } else {
                                            var2160 = this._level.map;
                                        }
                                        var2158 = var2160.getRoomAt(this.cx, this.cy);
                                    }
                                    if (var2151 == var2158 && ht.genericEventId == this.genericEventId) {
                                        ht.used = true;
                                    }
                                }
                            } else {
                                this.used = false;
                            }
                        case "startAmazonTacticBossFight":
                            survival = (pr.Level.inlineL41(this._level.entitiesByClass, 17814) : Array<Dynamic>)[0];
                            tactic = (pr.Level.inlineL41(this._level.entitiesByClass, 52880) : Array<Dynamic>)[0];
                            if (Std.is(by, en.Hero) && (survival != null && survival.life > 0 && !survival.destroyed || tactic != null && tactic.life > 0 && !tactic.destroyed)) {
                                new cine.StartAmazonTacticBossFight((cast by : en.Hero));
                                var var2195: Int;
                                var2195 = 0;
                                var var2200: Array<en.inter.HiddenTrigger>;
                                var2200 = pr.Level.inlineL41(this._level.entitiesByClass, 60264);
                                while (true) {
                                    if (var2195 >= var2200.length) {
                                        break;
                                    }
                                    ht = var2200[var2195];
                                    var2195++;
                                    var var2206: Room;
                                    if (ht._level == null) {
                                        var2206 = null;
                                    } else {
                                        var var2208: LevelMap;
                                        if (ht._level == null) {
                                            var2208 = null;
                                        } else {
                                            var2208 = ht._level.map;
                                        }
                                        var2206 = var2208.getRoomAt(ht.cx, ht.cy);
                                    }
                                    var var2213: Room;
                                    if (this._level == null) {
                                        var2213 = null;
                                    } else {
                                        var var2215: LevelMap;
                                        if (this._level == null) {
                                            var2215 = null;
                                        } else {
                                            var2215 = this._level.map;
                                        }
                                        var2213 = var2215.getRoomAt(this.cx, this.cy);
                                    }
                                    if (var2206 == var2213 && ht.genericEventId == this.genericEventId) {
                                        ht.used = true;
                                    }
                                }
                            } else {
                                this.used = false;
                            }
                        case "tentacleDLC3Cine":
                            shouldPlay = this._level.game.user.story.getNpcProgress(NpcId.Fisherfish) == 0 && this._level.game.canSpawnEvents();
                            bringKey = false;
                            if (this._level.game.canSpawnEvents()) {
                                var userStory6: tool.StoryManager;
                                userStory6 = this._level.game.user.story;
                                var var2247: Null<Int>;
                                if (userStory6.counters.exists("seenStaphyCine")) {
                                    var2247 = userStory6.counters.get("seenStaphyCine");
                                } else {
                                    var2247 = 0;
                                }
                                var2251 = var2247 == 1;
                            } else {
                                var2251 = false;
                            }
                            if (var2251) {
                                var userStory7: tool.StoryManager;
                                userStory7 = this._level.game.user.story;
                                var var2262: Null<Int>;
                                if (userStory7.counters.exists("hasUnlockedShipwreck")) {
                                    var2262 = userStory7.counters.get("hasUnlockedShipwreck");
                                } else {
                                    var2262 = 0;
                                }
                                var2266 = var2262 != 1;
                            } else {
                                var2266 = false;
                            }
                            if (var2266 && this._level.game.hero.inventory.countItemKind("ShipwreckKey") <= 0) {
                                shouldPlay = true;
                                bringKey = true;
                            }
                            var2276 = tool.DLC.installMaskCacheDirty;
                            if (var2276) {
                                var var2277: Int;
                                var2277 = 0;
                                var var2278: Int;
                                var2278 = 1;
                                var var2279: Int;
                                var2279 = 0;
                                var allEnums3: Array<tool.DLCId>;
                                allEnums3 = Type.allEnums(tool.DLCId);
                                while (true) {
                                    if (var2279 >= allEnums3.length) {
                                        break;
                                    }
                                    var var2285: tool.DLCId;
                                    var2285 = allEnums3[var2279];
                                    var2279++;
                                    var steamId2: Int;
                                    steamId2 = tool.DLC.getSteamId(var2285);
                                    var isDlcInstalled3: Bool;
                                    isDlcInstalled3 = Api.isDlcInstalled(steamId2);
                                    if (isDlcInstalled3) {
                                        var2277 = var2277 | var2278;
                                    }
                                    var2278 = var2278 << 1;
                                }
                                tool.DLC.installMask = var2277;
                                var2276 = false;
                                tool.DLC.installMaskCacheDirty = false;
                            }
                            var2296 = Type.enumIndex(tool.DLCId.TheQueenAndTheSea);
                            switch (var2296) {
                                case 0:
                                    var2276 = tool.DLC.installMask & 1 != 0;
                                case 1:
                                    var2276 = tool.DLC.installMask & 2 != 0;
                                case 2:
                                    var2276 = tool.DLC.installMask & 4 != 0;
                                case 3:
                                    var2276 = tool.DLC.installMask & 8 != 0;
                                case 4:
                                    var2276 = tool.DLC.installMask & 16 != 0;
                            }
                            if (var2276 && shouldPlay) {
                                var tentacle: en.MessengerTtcl;
                                tentacle = new en.MessengerTtcl(this._level, this.cx - 20, this.cy, this.dir);
                                tentacle.init();
                                var notes: Array<en.inter.TentacleNote>;
                                notes = pr.Level.inlineL41(this._level.entitiesByClass, 56485);
                                var note: en.inter.TentacleNote;
                                note = null;
                                if (notes.length > 0) {
                                    note = notes[0];
                                }
                                new TentacleDLC3Cine(this._level.game.hero, tentacle, note, bringKey);
                            }
                        case "triggerPressurePlate":
                            var2345 = 0;
                            var2350 = pr.Level.inlineL41(this._level.entitiesByClass, 35861);
                            while (true) {
                                if (var2345 >= var2350.length) {
                                    break;
                                }
                                var pressurePlate: en.inter.PressurePlate;
                                pressurePlate = var2350[var2345];
                                var2345++;
                                var var2356: Room;
                                if (pressurePlate._level == null) {
                                    var2356 = null;
                                } else {
                                    var var2358: LevelMap;
                                    if (pressurePlate._level == null) {
                                        var2358 = null;
                                    } else {
                                        var2358 = pressurePlate._level.map;
                                    }
                                    var2356 = var2358.getRoomAt(pressurePlate.cx, pressurePlate.cy);
                                }
                                var var2363: Room;
                                if (this._level == null) {
                                    var2363 = null;
                                } else {
                                    var var2365: LevelMap;
                                    if (this._level == null) {
                                        var2365 = null;
                                    } else {
                                        var2365 = this._level.map;
                                    }
                                    var2363 = var2365.getRoomAt(this.cx, this.cy);
                                }
                                if (var2356 != var2363) {
                                    return;
                                }
                                if (pressurePlate.active) {
                                    pressurePlate.trigger(by);
                                }
                            }
                        case "unlockShipwreck":
                            var2371 = tool.DLC.installMaskCacheDirty;
                            if (var2371) {
                                var var2372: Int;
                                var2372 = 0;
                                var var2373: Int;
                                var2373 = 1;
                                var var2374: Int;
                                var2374 = 0;
                                var allEnums4: Array<tool.DLCId>;
                                allEnums4 = Type.allEnums(tool.DLCId);
                                while (true) {
                                    if (var2374 >= allEnums4.length) {
                                        break;
                                    }
                                    var var2380: tool.DLCId;
                                    var2380 = allEnums4[var2374];
                                    var2374++;
                                    var steamId3: Int;
                                    steamId3 = tool.DLC.getSteamId(var2380);
                                    var isDlcInstalled4: Bool;
                                    isDlcInstalled4 = Api.isDlcInstalled(steamId3);
                                    if (isDlcInstalled4) {
                                        var2372 = var2372 | var2373;
                                    }
                                    var2373 = var2373 << 1;
                                }
                                tool.DLC.installMask = var2372;
                                var2371 = false;
                                tool.DLC.installMaskCacheDirty = false;
                            }
                            var2391 = Type.enumIndex(tool.DLCId.TheQueenAndTheSea);
                            switch (var2391) {
                                case 0:
                                    var2371 = tool.DLC.installMask & 1 != 0;
                                case 1:
                                    var2371 = tool.DLC.installMask & 2 != 0;
                                case 2:
                                    var2371 = tool.DLC.installMask & 4 != 0;
                                case 3:
                                    var2371 = tool.DLC.installMask & 8 != 0;
                                case 4:
                                    var2371 = tool.DLC.installMask & 16 != 0;
                            }
                            if (var2371) {
                                var userStory8: tool.StoryManager;
                                userStory8 = this._level.game.user.story;
                                var var2432: Null<Int>;
                                if (userStory8.counters.exists("hasUnlockedShipwreck")) {
                                    var2432 = userStory8.counters.get("hasUnlockedShipwreck");
                                } else {
                                    var2432 = 0;
                                }
                                var2436 = var2432 != 1;
                            } else {
                                var2436 = false;
                            }
                            if (var2436) {
                                var userStory9: tool.StoryManager;
                                userStory9 = this._level.game.user.story;
                                var var2447: Null<Int>;
                                if (userStory9.counters.exists("seenStaphyCine")) {
                                    var2447 = userStory9.counters.get("seenStaphyCine");
                                } else {
                                    var2447 = 0;
                                }
                                var2451 = var2447 == 1;
                            } else {
                                var2451 = false;
                            }
                            if (var2451) {
                                this._level.game.user.story.counters.set("hasUnlockedShipwreck", 1);
                                this._level.game.user.story.counters.set("unlockKeyDoors-ShipwreckKey", 1);
                            }
                    }
                }
            }
        }
    }

    public function castleEliteForceFieldCheck(): Void {
        for (ms in (cast pr.Level.inlineL41(this._level.entitiesByClass, 52764) : Array<en.inter.MobStatue>)) {
            var var11: Room;
            if (ms._level == null) {
                var11 = null;
            } else {
                var var12: LevelMap;
                if (ms._level == null) {
                    var12 = null;
                } else {
                    var12 = ms._level.map;
                }
                var11 = var12.getRoomAt(ms.cx, ms.cy);
            }
            var var13: Room;
            if (this._level == null) {
                var13 = null;
            } else {
                var var32: LevelMap;
                if (this._level == null) {
                    var32 = null;
                } else {
                    var32 = this._level.map;
                }
                var13 = var32.getRoomAt(this.cx, this.cy);
            }
            if (var11 == var13) {
                return;
            }
        }
        for (m in (cast pr.Level.inlineL41(this._level.entitiesByClass, 32068) : Array<en.Mob>)) {
            var var19: Bool;
            if (m._team == this._level.teamMob && m.life > 0 && !m.destroyed) {
                var spotCastleEliteRoom2: Marker;
                spotCastleEliteRoom2 = this.spotCastleEliteRoom;
                var var50: Room;
                if (this._level == null) {
                    var50 = null;
                } else {
                    var var52: LevelMap;
                    if (this._level == null) {
                        var52 = null;
                    } else {
                        var52 = this._level.map;
                    }
                    var50 = var52.getRoomAt(this.cx, this.cy);
                }
                var mCx: Int;
                mCx = m.cx;
                var mCy: Int;
                mCy = m.cy;
                var19 = mCx >= var50.x + spotCastleEliteRoom2.cx && mCx < var50.x + spotCastleEliteRoom2.cx + spotCastleEliteRoom2.width && mCy >= var50.y + spotCastleEliteRoom2.cy && mCy < var50.y + spotCastleEliteRoom2.cy + spotCastleEliteRoom2.height;
            } else {
                var19 = false;
            }
            if (var19) {
                return;
            }
        }
        for (ff in (cast pr.Level.inlineL41(this._level.entitiesByClass, 47407) : Array<en.inter.ForceField>)) {
            var var83: Room;
            if (ff._level == null) {
                var83 = null;
            } else {
                var var85: LevelMap;
                if (ff._level == null) {
                    var85 = null;
                } else {
                    var85 = ff._level.map;
                }
                var83 = var85.getRoomAt(ff.cx, ff.cy);
            }
            var var90: Room;
            if (this._level == null) {
                var90 = null;
            } else {
                var var92: LevelMap;
                if (this._level == null) {
                    var92 = null;
                } else {
                    var92 = this._level.map;
                }
                var90 = var92.getRoomAt(this.cx, this.cy);
            }
            if (var83 == var90) {
                ff.open();
            }
        }
        this.spotCastleEliteRoom = null;
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var defaultCheck: Bool = true;
        if (this.genericEventId != null && this.genericEventId == "bankElevatorFailsafe") {
            for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 21201) : Array<en.inter.ItemDrop>)) {
                if ((e.cx + e.xr) * 24.0 >= this.r.x && (e.cx + e.xr) * 24.0 < this.r.x + this.r.w && (e.cy + e.yr) * 24.0 - e.hei * 0.5 >= this.r.y && this.r.y + this.r.h >= (e.cy + e.yr) * 24.0 - e.hei * 0.5) {
                    this.trigger(e);
                }
            }
            defaultCheck = false;
        }
        if (defaultCheck) {
            for (e1 in this._team.members) {
                if ((e1.cx + e1.xr) * 24.0 >= this.r.x && (e1.cx + e1.xr) * 24.0 < this.r.x + this.r.w && (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 >= this.r.y && this.r.y + this.r.h >= (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5) {
                    this.trigger(e1);
                }
            }
            for (e2 in (cast pr.Level.inlineL41(this._level.entitiesByClass, 17969) : Array<en.Homunculus>)) {
                if ((e2.cx + e2.xr) * 24.0 >= this.r.x && (e2.cx + e2.xr) * 24.0 < this.r.x + this.r.w && (e2.cy + e2.yr) * 24.0 - e2.hei * 0.5 >= this.r.y && this.r.y + this.r.h >= (e2.cy + e2.yr) * 24.0 - e2.hei * 0.5) {
                    this.trigger(e2);
                }
            }
        }
        if (this.spotCastleEliteRoom != null) {
            this.castleEliteForceFieldCheck();
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.HiddenTrigger.__eclids;
    }

    public override function getCLID(): Int {
        return en.inter.HiddenTrigger.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var var3: Int = (this.used ? 1 : 0);
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
            (@:privateAccess out2.__expand(0));
        }
        var b2: hl.Bytes = (@:privateAccess out2.b);
        var pos2: Int = (@:privateAccess out2.pos);
        @:privateAccess out2.pos = pos2 + 1;
        b2[pos2] = var3;
        var v: { var h: Float; var w: Float; var x: Float; var y: Float; } = this.r;
        if (v == null) {
            var out3: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                (@:privateAccess out3.__expand(0));
            }
            var b3: hl.Bytes = (@:privateAccess out3.b);
            var pos3: Int = (@:privateAccess out3.pos);
            @:privateAccess out3.pos = pos3 + 1;
            b3[pos3] = 0;
        } else {
            var fbits: Int = 0;
            var var35: Int = fbits + 1;
            if (fbits + 1 >= 0 && fbits + 1 < 128) {
                var out4: haxe.io.BytesBuffer;
                out4 = __ctx.out;
                if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
                    (@:privateAccess out4.__expand(0));
                }
                var b4: hl.Bytes;
                b4 = (@:privateAccess out4.b);
                var pos4: Int;
                pos4 = (@:privateAccess out4.pos);
                @:privateAccess out4.pos = pos4 + 1;
                b4[pos4] = var35;
            } else {
                var out5: haxe.io.BytesBuffer;
                out5 = __ctx.out;
                if ((@:privateAccess out5.pos) == (@:privateAccess out5.size)) {
                    (@:privateAccess out5.__expand(0));
                }
                var b5: hl.Bytes;
                b5 = (@:privateAccess out5.b);
                var pos5: Int;
                pos5 = (@:privateAccess out5.pos);
                @:privateAccess out5.pos = pos5 + 1;
                b5[pos5] = 128;
                var out6: haxe.io.BytesBuffer;
                out6 = __ctx.out;
                if ((@:privateAccess out6.size) < (@:privateAccess out6.pos) + 4) {
                    (@:privateAccess out6.__expand(0));
                }
                (@:privateAccess out6.b).setI32((@:privateAccess out6.pos), var35);
                @:privateAccess out6.pos += 4;
            }
            var vH: Float = v.h;
            var out7: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out7.size) < (@:privateAccess out7.pos) + 4) {
                (@:privateAccess out7.__expand(0));
            }
            if ((@:privateAccess out7.pos) & 3 == 0) {
                (@:privateAccess out7.b).setF32((@:privateAccess out7.pos), vH);
            } else {
                var bytesAlignBuffer: hl.Bytes;
                bytesAlignBuffer = (@:privateAccess haxe.io.Bytes.alignBuffer);
                bytesAlignBuffer.setF32(0, vH);
                ((@:privateAccess out7.b)).blit((@:privateAccess out7.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
            }
            @:privateAccess out7.pos += 4;
            var vW: Float = v.w;
            var out8: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out8.size) < (@:privateAccess out8.pos) + 4) {
                (@:privateAccess out8.__expand(0));
            }
            if ((@:privateAccess out8.pos) & 3 == 0) {
                (@:privateAccess out8.b).setF32((@:privateAccess out8.pos), vW);
            } else {
                var bytesAlignBuffer2: hl.Bytes;
                bytesAlignBuffer2 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                bytesAlignBuffer2.setF32(0, vW);
                ((@:privateAccess out8.b)).blit((@:privateAccess out8.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
            }
            @:privateAccess out8.pos += 4;
            var vX: Float = v.x;
            var out9: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out9.size) < (@:privateAccess out9.pos) + 4) {
                (@:privateAccess out9.__expand(0));
            }
            if ((@:privateAccess out9.pos) & 3 == 0) {
                (@:privateAccess out9.b).setF32((@:privateAccess out9.pos), vX);
            } else {
                var bytesAlignBuffer3: hl.Bytes;
                bytesAlignBuffer3 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                bytesAlignBuffer3.setF32(0, vX);
                ((@:privateAccess out9.b)).blit((@:privateAccess out9.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
            }
            @:privateAccess out9.pos += 4;
            var vY: Float = v.y;
            var out10: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out10.size) < (@:privateAccess out10.pos) + 4) {
                (@:privateAccess out10.__expand(0));
            }
            if ((@:privateAccess out10.pos) & 3 == 0) {
                (@:privateAccess out10.b).setF32((@:privateAccess out10.pos), vY);
            } else {
                var bytesAlignBuffer4: hl.Bytes;
                bytesAlignBuffer4 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                bytesAlignBuffer4.setF32(0, vY);
                ((@:privateAccess out10.b)).blit((@:privateAccess out10.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
            }
            @:privateAccess out10.pos += 4;
        }
        var genericEventId2: String = this.genericEventId;
        if (genericEventId2 == null) {
            var out11: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out11.pos) == (@:privateAccess out11.size)) {
                (@:privateAccess out11.__expand(0));
            }
            var b6: hl.Bytes = (@:privateAccess out11.b);
            var pos6: Int = (@:privateAccess out11.pos);
            @:privateAccess out11.pos = pos6 + 1;
            b6[pos6] = 0;
        } else {
            var ofString2: haxe.io.Bytes = haxe.io.Bytes.ofString(genericEventId2, null);
            var var179: Int = ofString2.length + 1;
            if (var179 >= 0 && var179 < 128) {
                var out12: haxe.io.BytesBuffer;
                out12 = __ctx.out;
                if ((@:privateAccess out12.pos) == (@:privateAccess out12.size)) {
                    (@:privateAccess out12.__expand(0));
                }
                var b7: hl.Bytes;
                b7 = (@:privateAccess out12.b);
                var pos7: Int;
                pos7 = (@:privateAccess out12.pos);
                @:privateAccess out12.pos = pos7 + 1;
                b7[pos7] = var179;
            } else {
                var out13: haxe.io.BytesBuffer;
                out13 = __ctx.out;
                if ((@:privateAccess out13.pos) == (@:privateAccess out13.size)) {
                    (@:privateAccess out13.__expand(0));
                }
                var b8: hl.Bytes;
                b8 = (@:privateAccess out13.b);
                var pos8: Int;
                pos8 = (@:privateAccess out13.pos);
                @:privateAccess out13.pos = pos8 + 1;
                b8[pos8] = 128;
                var out14: haxe.io.BytesBuffer;
                out14 = __ctx.out;
                if ((@:privateAccess out14.size) < (@:privateAccess out14.pos) + 4) {
                    (@:privateAccess out14.__expand(0));
                }
                (@:privateAccess out14.b).setI32((@:privateAccess out14.pos), var179);
                @:privateAccess out14.pos += 4;
            }
            (@:privateAccess __ctx.out.__add((@:privateAccess ofString2.b), 0, ofString2.length));
        }
        var levelId2: String = this.levelId;
        if (levelId2 == null) {
            var out15: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out15.pos) == (@:privateAccess out15.size)) {
                (@:privateAccess out15.__expand(0));
            }
            var b9: hl.Bytes = (@:privateAccess out15.b);
            var pos9: Int = (@:privateAccess out15.pos);
            @:privateAccess out15.pos = pos9 + 1;
            b9[pos9] = 0;
        } else {
            var ofString3: haxe.io.Bytes = haxe.io.Bytes.ofString(levelId2, null);
            var var228: Int = ofString3.length + 1;
            if (var228 >= 0 && var228 < 128) {
                var out16: haxe.io.BytesBuffer;
                out16 = __ctx.out;
                if ((@:privateAccess out16.pos) == (@:privateAccess out16.size)) {
                    (@:privateAccess out16.__expand(0));
                }
                var b10: hl.Bytes;
                b10 = (@:privateAccess out16.b);
                var pos10: Int;
                pos10 = (@:privateAccess out16.pos);
                @:privateAccess out16.pos = pos10 + 1;
                b10[pos10] = var228;
            } else {
                var out17: haxe.io.BytesBuffer;
                out17 = __ctx.out;
                if ((@:privateAccess out17.pos) == (@:privateAccess out17.size)) {
                    (@:privateAccess out17.__expand(0));
                }
                var b11: hl.Bytes;
                b11 = (@:privateAccess out17.b);
                var pos11: Int;
                pos11 = (@:privateAccess out17.pos);
                @:privateAccess out17.pos = pos11 + 1;
                b11[pos11] = 128;
                var out18: haxe.io.BytesBuffer;
                out18 = __ctx.out;
                if ((@:privateAccess out18.size) < (@:privateAccess out18.pos) + 4) {
                    (@:privateAccess out18.__expand(0));
                }
                (@:privateAccess out18.b).setI32((@:privateAccess out18.pos), var228);
                @:privateAccess out18.pos += 4;
            }
            (@:privateAccess __ctx.out.__add((@:privateAccess ofString3.b), 0, ofString3.length));
        }
        __ctx.addKnownRef(this.spotCastleEliteRoom);
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("used");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("r");
        var schemaFieldsTypes: Array<hxbit.PropTypeDesc> = cast schema.fieldsTypes;
        var var7: hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }> = new hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }>(4);
        var7[0] = cast { name: "h", opt: false, type: hxbit.PropTypeDesc.PFloat };
        var7[1] = cast { name: "w", opt: false, type: hxbit.PropTypeDesc.PFloat };
        var7[2] = cast { name: "x", opt: false, type: hxbit.PropTypeDesc.PFloat };
        var7[3] = cast { name: "y", opt: false, type: hxbit.PropTypeDesc.PFloat };
        schemaFieldsTypes.push(hxbit.PropTypeDesc.PObj(cast hl.types.ArrayObj.alloc(var7)));
        schema.fieldsNames.push("genericEventId");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PString);
        schema.fieldsNames.push("levelId");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PString);
        schema.fieldsNames.push("spotCastleEliteRoom");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("level.Marker"));
        schema.isFinal = hxbit.Serializer.isClassFinal(en.inter.HiddenTrigger.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        this.used = __ctx.input.get(__ctx.inPos++) != 0;
        var var30: Int = __ctx.input.get(__ctx.inPos++);
        if (var30 == 128) {
            var30 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var fbits: Int = var30;
        if (var30 == 0) {
            this.r = null;
        } else {
            fbits--;
            var h: Float = __ctx.input.getFloat(__ctx.inPos);
            __ctx.inPos += 4;
            var w: Float = __ctx.input.getFloat(__ctx.inPos);
            __ctx.inPos += 4;
            var x: Float = __ctx.input.getFloat(__ctx.inPos);
            __ctx.inPos += 4;
            var y: Float = __ctx.input.getFloat(__ctx.inPos);
            __ctx.inPos += 4;
            this.r = { h: h, w: w, x: x, y: y };
        }
        var var62: Int = __ctx.input.get(__ctx.inPos++);
        if (var62 == 128) {
            var62 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var var14: String;
        if (var62 == 0) {
            var14 = null;
        } else {
            var14 = __ctx.input.getString(__ctx.inPos, var62 - 1, null);
            __ctx.inPos += var62 - 1;
        }
        this.genericEventId = var14;
        var var81: Int = __ctx.input.get(__ctx.inPos++);
        if (var81 == 128) {
            var81 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var v0: String;
        if (var81 == 0) {
            v0 = null;
        } else {
            v0 = __ctx.input.getString(__ctx.inPos, var81 - 1, null);
            __ctx.inPos += var81 - 1;
        }
        this.levelId = v0;
        this.spotCastleEliteRoom = (cast __ctx.getRef(Marker, Marker.__clid) : Marker);
    }

    public static function __anon_24061(hero: __ClosureCtx_6328): Void {
        var gc: GameCinematic = new GameCinematic();
        gc.cm.__beginNewQueue();
        gc.cm.__add(() -> (switch (hero) { case __ClosureCtx_6328.Ctx(__param, _): __param; })._level.fx.attackAnnounce((switch (hero) { case __ClosureCtx_6328.Ctx(__param, _): __param; })), 0, null);
        gc.cm.__add(() -> (switch (hero) { case __ClosureCtx_6328.Ctx(__param, _): __param; }).lookAt((switch (hero) { case __ClosureCtx_6328.Ctx(_, __param): __param; })), 0, null);
        gc.cm.__add(() -> (switch (hero) { case __ClosureCtx_6328.Ctx(__param, _): __param; }).bumpAwayFrom((switch (hero) { case __ClosureCtx_6328.Ctx(_, __param): __param; }), 1.2, null), 0, null);
        gc.cm.__add(function() {}, 1500, null);
        gc.cm.__add(function() { (switch (hero) { case __ClosureCtx_6328.Ctx(__param, _): __param; }).spr.get_anim().play("what", null, null).stopOnLastFrame(); }, 0, null);
        gc.cm.__add(function() {}, 1000, null);
        gc.cm.__add(() -> (switch (hero) { case __ClosureCtx_6328.Ctx(__param, _): __param; }).spr.get_anim().stopWithStateAnims(), 0, null);
        gc.cm.__add(function() {}, 300, null);
        gc.cm.__add(function() {
        var var4: User;
        if ((switch (hero) { case __ClosureCtx_6328.Ctx(__param, _): __param; })._level == null) {
            var4 = null;
        } else {
            var4 = (switch (hero) { case __ClosureCtx_6328.Ctx(__param, _): __param; })._level.game.user;
        }
        var4.story.counters.set("cursedLevelDoorSurprise", 1);
    }, 0, null);
        gc.cm.__add(function() { gc.destroyed = true; }, 0, null);
    }

    public static function __anon_24065(): Void {
    }

    public static function __anon_24067(): Void {
    }

    public static function __anon_24069(): Void {
    }
}
