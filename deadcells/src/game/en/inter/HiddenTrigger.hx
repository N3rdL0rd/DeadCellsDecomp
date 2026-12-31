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

    @:s public var used: Bool;
    @:s public var r: { var h: Float; var w: Float; var x: Float; var y: Float; };
    @:s public var genericEventId: String;
    @:s public var levelId: String;
    @:s public var spotCastleEliteRoom: Marker;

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
        var host=this;
        if (this._level.game.hasCinematic()) {
            return;
        }
        if (!this.used) {
            var triggerability: Triggerability;
            var value: Float;
            var hei: Float;
            var value2: Float;
            if (this.genericEventId == null) {
                if (Std.is(by, en.Hero)) {
                    this.used = true;
                    var interactives: Array<en.Interactive> = ([] : Array<en.Interactive>);
                    for (item2 in (cast pr.Level.inlineL41(this._level.entitiesByClass, 47977) : Array<en.Interactive>)) {
                        triggerability = item2.triggerability;
                        var never2: Triggerability = Triggerability.Never;
                        var flag: Bool;
                        if (triggerability != never2) {
                            var n: Int;
                            if (item2._level == null) {
                                n = -1;
                            } else {
                                var levelMap: LevelMap = (item2._level == null ? null : item2._level.map);
                                var cx3: Int = item2.cx;
                                var cy2: Int = item2.cy;
                                var cellToRoom: Int;
                                if (cx3 >= 0 && cx3 < levelMap.wid && cy2 >= 0 && cy2 < levelMap.hei) {
                                    cellToRoom = levelMap.cellToRoom[cx3 + cy2 * levelMap.wid];
                                } else {
                                    cellToRoom = -1;
                                }
                                n = cellToRoom;
                            }
                            var n2: Int;
                            if (host._level == null) {
                                n2 = -1;
                            } else {
                                var levelMap2: LevelMap = (host._level == null ? null : host._level.map);
                                var cx4: Int = host.cx;
                                var cy3: Int = host.cy;
                                var cellToRoom2: Int;
                                if (cx4 >= 0 && cx4 < levelMap2.wid && cy3 >= 0 && cy3 < levelMap2.hei) {
                                    cellToRoom2 = levelMap2.cellToRoom[cx4 + cy3 * levelMap2.wid];
                                } else {
                                    cellToRoom2 = -1;
                                }
                                n2 = cellToRoom2;
                            }
                            flag = n == n2;
                        } else {
                            flag = false;
                        }
                        if (flag) {
                            interactives.push(item2);
                        }
                    }
                    var dh=new tool.DecisionHelper<en.Interactive>(interactives);
                    for (i in 0...dh.elementsCount) {
                        if (!dh.all[i].out) {
                            var all: tool.DecisionHelper.DecisionElement<en.Interactive> = dh.all[i];
                            var item: en.Interactive = all.item;
                            var value3: Float;
                            if (item == null) {
                                value3 = 99999.0;
                            } else {
                                var hs=0.020833333333333332;var offX=(host.cx+host.xr)-(item.cx+item.xr);var offY=(host.cy+host.yr-hs*host.hei)-(item.cy+item.yr-hs*item.hei);value3=offX*offX+offY*offY;
                            }
                            var all2: tool.DecisionHelper.DecisionElement<en.Interactive> = dh.all[i];
                            all2.score += -value3;
                        }
                    }
                    var e3: en.Interactive = dh.getBest();
                    if (e3 != null) {
                        switch(e3.triggerability){
                            case Never:
                            case Once:
                                e3.triggerability = Triggerability.Never;
                                e3.onDistantTrigger(this, by);
                            case Always:
                                e3.onDistantTrigger(this, by);
                        }
                    }
                }
            } else {
                this.used = true;
                var genericEventId: String = this.genericEventId;
                if (genericEventId != null) {
                    var t: Int;
                    var k: String;
                    var hero: en.Hero;
                    var ht: en.inter.HiddenTrigger;
                    var roomAt: Room;
                    var roomAt2: Room;
                    var e1: en.inter.Examinable;
                    var achievement: { function hasNext(): Bool; function next(): EAchievement; };
                    var survival: en.mob.AmazonSurvival;
                    var tactic: en.mob.AmazonTactic;
                    switch (genericEventId) {
                        case "DLCPUnlock":
                            var user: User;
                            if (this._level == null) {
                                user = null;
                            } else {
                                user = this._level.game.user;
                            }
                            var story2: tool.StoryManager = user.story;
                            var counter: Null<Int>;
                            if (story2.counters.exists("DLCPUnlockCineDone")) {
                                counter = story2.counters.get("DLCPUnlockCineDone");
                            } else {
                                counter = 0;
                            }
                            var installMaskCacheDirty: Bool;
                            if (counter != 1) {
                                installMaskCacheDirty = tool.DLC.installMaskCacheDirty;
                                if (installMaskCacheDirty) {
                                    var installMask: Int = 0;
                                    var n3: Int = 1;
                                    var n4: Int = 0;
                                    var allEnums2: Array<tool.DLCId> = Type.allEnums(tool.DLCId);
                                    while (n4 < allEnums2.length) {
                                        var allEnum: tool.DLCId = allEnums2[n4];
                                        n4++;
                                        var steamId: Int = tool.DLC.getSteamId(allEnum);
                                        var isDlcInstalled2: Bool = Api.isDlcInstalled(steamId);
                                        if (isDlcInstalled2) {
                                            installMask = installMask | n3;
                                        }
                                        n3 = n3 << 1;
                                    }
                                    tool.DLC.installMask = installMask;
                                    installMaskCacheDirty = false;
                                    tool.DLC.installMaskCacheDirty = false;
                                }
                                var dlcId=tool.DLCId.Purple;switch(dlcId){
                                    case RiseOfTheGiant:
                                        installMaskCacheDirty = tool.DLC.installMask & 1 != 0;
                                    case BadSeed:
                                        installMaskCacheDirty = tool.DLC.installMask & 2 != 0;
                                    case FatalFalls:
                                        installMaskCacheDirty = tool.DLC.installMask & 4 != 0;
                                    case TheQueenAndTheSea:
                                        installMaskCacheDirty = tool.DLC.installMask & 8 != 0;
                                    case Purple:
                                        installMaskCacheDirty = tool.DLC.installMask & 16 != 0;
                                }
                            } else {
                                installMaskCacheDirty = false;
                            }
                            if (installMaskCacheDirty) {
                                new cine.dlcp.DLCPUnlock(this._level.game.hero);
                            }
                        case "autoValidBP":
                            if (this._level.game.hero.blueprints.length > 0) {
                                t = 0;
                                var n5: Int = 0;
                                var heroBlueprints: Array<String> = cast this._level.game.hero.blueprints;
                                while (n5 < heroBlueprints.length) {
                                    var k = heroBlueprints[n5];
                                    n5++;
                                    if (this._level.game.user.itemMeta.revealItem(k, true)) {
                                        this.delayer.addS(null,()->{
                                            var fx2: Fx = this._level.fx;
                                            var gameHero: en.Hero = this._level.game.hero;
                                            var hei: Float = (gameHero.cx+gameHero.xr)*24.0;
                                            var gameHero2: en.Hero = this._level.game.hero;
                                            var value4: Float = (gameHero2.cy + gameHero2.yr) * 24.0 - gameHero2.hei * 0.5;
                                            var random: Float = Math.random();
                                            var value5: Null<Float> = 0.4 + Math.random() * 0.19999999999999996;
                                            var value6: Null<Float> = 1.0;
                                            if (value6 == null) {
                                                value6 = 1.0;
                                            }
                                            if (value5 == null) {
                                                value5 = 1.0;
                                            }
                                            var triggerability: { var h: Float; var l: Float; var s: Float; } = cast { h: random, s: value5, l: value6 };
                                            var roomAt2=0;var roomAt=0;var value7=0;var l2=0.;var l3=0.;var l4=0.;
                                            if (triggerability.s == 0.0) {
                                                var n6: Int = Math.round(triggerability.l * 255.0);
                                                value7 = n6;
                                                roomAt = n6;
                                                roomAt2 = n6;
                                            } else {
                                                var value8: Float = triggerability.h * 6.0;
                                                var value9: Int = Math.floor(value8);
                                                var value10: Float = triggerability.l * (1.0 - triggerability.s);
                                                var value11: Float = triggerability.l * (1.0 - triggerability.s * (value8 - value9));
                                                var value12: Float = triggerability.l * (1.0 - triggerability.s * (1.0 - (value8 - value9)));
                                                if(value9==0||value9==6){l2=triggerability.l;l3=value12;l4=value10; }
                                                else if(value9==1){
                                                    l2 = value11;
                                                    l3 = triggerability.l;
                                                    l4 = value10;
                                                }else if(value9==2){
                                                    l2 = value10;
                                                    l3 = triggerability.l;
                                                    l4 = value12;
                                                }else if(value9==3){
                                                    l2 = value10;
                                                    l3 = value11;
                                                    l4 = triggerability.l;
                                                }else if(value9==4){
                                                    l2 = value12;
                                                    l3 = value10;
                                                    l4 = triggerability.l;
                                                }else{
                                                    l2 = triggerability.l;
                                                    l3 = value10;
                                                    l4 = value11;
                                                }
                                                roomAt2 = Math.round(l2 * 255.0);
                                                roomAt = Math.round(l3 * 255.0);
                                                value7 = Math.round(l4 * 255.0);
                                            }
                                            fx2.firework(hei, value4, roomAt2 << 16 | roomAt << 8 | value7, 5 + Std.random(6));
                                            var r: String = Cdb.getBlueprintRarity(k);
                                            this._level.game.log.blueprint(k, r, true, false);
                                            return;
                                        },t);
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
                                var hasBanker: Bool = (pr.Level.inlineL41(this._level.entitiesByClass, 37380) : Array<en.inter.npc.Banker>)[0] != null;
                                var flag2: Bool;
                                if (hero.hasSkin(null, "PrisonerGold")) {
                                    var userStory: tool.StoryManager = this._level.game.user.story;
                                    var counter2: Null<Int> = (userStory.counters.exists("BankFirstTimeGoldenSkin") ? userStory.counters.get("BankFirstTimeGoldenSkin") : 0);
                                    flag2 = counter2 != 1;
                                } else {
                                    flag2 = false;
                                }
                                if (flag2 && hasBanker) {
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
                                var n7: Int = 0;
                                var inlineL41: Array<en.inter.HiddenTrigger> = pr.Level.inlineL41(this._level.entitiesByClass, 60264);
                                while (n7 < inlineL41.length) {
                                    ht = inlineL41[n7];
                                    n7++;
                                    hero = (cast by : en.Hero);
                                    if (ht.genericEventId == this.genericEventId) {
                                        var entitiesByClass: haxe.ds.IntMap<Dynamic> = this._level.entitiesByClass;
                                        var inlineL41_2: Dynamic = pr.Level.inlineL41(entitiesByClass, 37352);
                                        var challengeRoom: en.MIChallengeRoom = (inlineL41_2 : Array<en.MIChallengeRoom>)[0];
                                        ht.used = false;
                                        if (challengeRoom == null) {
                                            var mIChallengeRoom=new en.MIChallengeRoom(this._level,0,0,this._level.game.hero);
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
                                var n8: Int = 0;
                                var inlineL41_3: Array<en.inter.HiddenTrigger> = pr.Level.inlineL41(this._level.entitiesByClass, 60264);
                                while (n8 < inlineL41_3.length) {
                                    ht = inlineL41_3[n8];
                                    n8++;
                                    if (ht.genericEventId == this.genericEventId) {
                                        ht.used = true;
                                    }
                                }
                                var n9: Int = 0;
                                var inlineL41_4: Array<en.inter.ForceField> = pr.Level.inlineL41(this._level.entitiesByClass, 47407);
                                while (n9 < inlineL41_4.length) {
                                    var ff: en.inter.ForceField = inlineL41_4[n9];
                                    n9++;
                                    if (ff._level == null) {
                                        roomAt = null;
                                    } else {
                                        var levelMap3: LevelMap = (ff._level == null ? null : ff._level.map);
                                        roomAt = levelMap3.getRoomAt(ff.cx, ff.cy);
                                    }
                                    if (this._level == null) {
                                        roomAt2 = null;
                                    } else {
                                        var levelMap4: LevelMap = (this._level == null ? null : this._level.map);
                                        roomAt2 = levelMap4.getRoomAt(this.cx, this.cy);
                                    }
                                    if (roomAt == roomAt2) {
                                        ff.close(null);
                                    }
                                }
                                var n10: Int = 0;
                                var inlineL41_5: Array<en.inter.MobStatue> = pr.Level.inlineL41(this._level.entitiesByClass, 52764);
                                while (n10 < inlineL41_5.length) {
                                    var ms: en.inter.MobStatue = inlineL41_5[n10];
                                    n10++;
                                    var roomAt3: Room;
                                    if (ms._level == null) {
                                        roomAt3 = null;
                                    } else {
                                        var levelMap5: LevelMap = (ms._level == null ? null : ms._level.map);
                                        roomAt3 = levelMap5.getRoomAt(ms.cx, ms.cy);
                                    }
                                    var roomAt4: Room;
                                    if (this._level == null) {
                                        roomAt4 = null;
                                    } else {
                                        var levelMap6: LevelMap = (this._level == null ? null : this._level.map);
                                        roomAt4 = levelMap6.getRoomAt(this.cx, this.cy);
                                    }
                                    if (roomAt3 == roomAt4) {
                                        ms.release(function(m: en.Mob) {
                                            m.eliteWakeUp(by);
                                            m.eliteAnger(false);
                                            m.setAffectS(66, 99999.0);
                                        });
                                    }
                                }
                                var roomAt5: Room;
                                if (this._level == null) {
                                    roomAt5 = null;
                                } else {
                                    var levelMap7: LevelMap = (this._level == null ? null : this._level.map);
                                    roomAt5 = levelMap7.getRoomAt(this.cx, this.cy);
                                }
                                this.spotCastleEliteRoom = roomAt5.getMarker("CustomSpot", "castleEliteRoom");
                            } else {
                                this.used = false;
                            }
                        case "checkGlitchNeeded":
                            var user3: User;
                            if (this._level == null) {
                                user3 = null;
                            } else {
                                user3 = this._level.game.user;
                            }
                            var hasUnlockedItem: Bool = user3.itemMeta.hasUnlockedItem("KingDefault");
                            var flag3: Bool;
                            if (!hasUnlockedItem) {
                                var user4: User = (this._level == null ? null : this._level.game.user);
                                var story3: tool.StoryManager = user4.story;
                                var counter3: Null<Int> = (story3.counters.exists("kickedBackByBerserk") ? story3.counters.get("kickedBackByBerserk") : 0);
                                flag3 = counter3 != 1;
                            } else {
                                flag3 = false;
                            }
                            var flag4: Bool;
                            if (flag3) {
                                var user5: User = (this._level == null ? null : this._level.game.user);
                                var story4: tool.StoryManager = user5.story;
                                var counter4: Null<Int> = (story4.counters.exists("collectorKilled") ? story4.counters.get("collectorKilled") : 0);
                                flag4 = counter4 == 1;
                            } else {
                                flag4 = false;
                            }
                            if (flag4) {
                                new GotoClockTower((cast by : en.Hero));
                            }
                        case "cliffEntranceEnigma":
                            var flag5: Bool;
                            if (this._level.game.hero.hasSkin(null, "Cultist")) {
                                var userStory2: tool.StoryManager = this._level.game.user.story;
                                var counter5: Null<Int> = (userStory2.counters.exists("cliffUnlocked") ? userStory2.counters.get("cliffUnlocked") : 0);
                                flag5 = counter5 != 1;
                            } else {
                                flag5 = false;
                            }
                            if (flag5) {
                                this._level.game.user.story.counters.set("cliffUnlocked", 1);
                                Achievements.setAchievement(EAchievement.FEAT_COSTUME_REQUIRED);
                                var n11: Int = 0;
                                var inlineL41_6: Array<en.inter.exit.RockDoorWithCultistStatues> = pr.Level.inlineL41(this._level.entitiesByClass, 29730);
                                while (n11 < inlineL41_6.length) {
                                    var e: en.inter.exit.RockDoorWithCultistStatues = inlineL41_6[n11];
                                    n11++;
                                    e.open();
                                }
                            } else {
                                var flag6: Bool;
                                if (this._level.game.hero.hasSkin(null, "Cultist")) {
                                    var userStory3: tool.StoryManager = this._level.game.user.story;
                                    var counter6: Null<Int> = (userStory3.counters.exists("cliffUnlocked") ? userStory3.counters.get("cliffUnlocked") : 0);
                                    flag6 = counter6 == 1;
                                } else {
                                    flag6 = false;
                                }
                                if (flag6) {
                                    Achievements.setAchievement(EAchievement.FEAT_COSTUME_REQUIRED);
                                } else {
                                    this.used = false;
                                }
                            }
                        case "cursedDoorClose":
                            if (!Std.is(by, en.Hero)) {
                                return;
                            }
                            var hero = (cast by : en.Hero);
                            var n12: Int = 0;
                            var inlineL41_7: Array<en.inter.door.BossDoor> = pr.Level.inlineL41(this._level.entitiesByClass, 30847);
                            while (n12 < inlineL41_7.length) {
                                var door: en.inter.door.BossDoor = inlineL41_7[n12];
                                n12++;
                                var roomAt6: Room;
                                if (door._level == null) {
                                    roomAt6 = null;
                                } else {
                                    var levelMap8: LevelMap = (door._level == null ? null : door._level.map);
                                    roomAt6 = levelMap8.getRoomAt(door.cx, door.cy);
                                }
                                var roomAt7: Room;
                                if (this._level == null) {
                                    roomAt7 = null;
                                } else {
                                    var levelMap9: LevelMap = (this._level == null ? null : this._level.map);
                                    roomAt7 = levelMap9.getRoomAt(this.cx, this.cy);
                                }
                                if (roomAt6 == roomAt7) {
                                    door.closeAndLock(null);
                                    var user6: User;
                                    if (hero._level == null) {
                                        user6 = null;
                                    } else {
                                        var level2: pr.Level = hero._level;
                                        user6 = hero._level.game.user;
                                    }
                                    var story5: tool.StoryManager = user6.story;
                                    var counters2: haxe.ds.StringMap<Int> = story5.counters;
                                    var exists: Bool = story5.counters.exists("cursedLevelDoorSurprise");
                                    var counter7: Null<Int>;
                                    if (exists) {
                                        var counters3: haxe.ds.StringMap<Int> = story5.counters;
                                        counter7 = story5.counters.get("cursedLevelDoorSurprise");
                                    } else {
                                        counter7 = 0;
                                    }
                                    if (counter7 != 1) {
                                        var level3: pr.Level = this._level;
                                        this._level.delayer.addMs(null, () -> {        var gc: GameCinematic = new GameCinematic();
                                            gc.cm.__beginNewQueue();
                                            gc.cm.__add(() -> hero._level.fx.attackAnnounce(hero), 0, null);
                                            gc.cm.__add(() -> hero.lookAt(door), 0, null);
                                            gc.cm.__add(() -> hero.bumpAwayFrom(door, 1.2, null), 0, null);
                                            gc.cm.__add(function() {}, 1500, null);
                                            gc.cm.__add(function() { hero.spr.get_anim().play("what", null, null).stopOnLastFrame(); }, 0, null);
                                            gc.cm.__add(function() {}, 1000, null);
                                            gc.cm.__add(() -> hero.spr.get_anim().stopWithStateAnims(), 0, null);
                                            gc.cm.__add(function() {}, 300, null);
                                            gc.cm.__add(function() {
                                                var user2: User = (hero._level == null ? null : hero._level.game.user);
                                                user2.story.counters.set("cursedLevelDoorSurprise", 1);
                                            }, 0, null);
                                            gc.cm.__add(function() { gc.destroyed = true; }, 0, null);}, 250.0);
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
                                var n13: Int = 0;
                                var inlineL41_8: Array<en.inter.HiddenTrigger> = pr.Level.inlineL41(this._level.entitiesByClass, 60264);
                                while (n13 < inlineL41_8.length) {
                                    ht = inlineL41_8[n13];
                                    n13++;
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
                            new cine.FirstCastleScreamerMeeting(this._level==null?null:(this._level==null?null:this._level.map).getRoomAt(this.cx,this.cy));
                        case "flyingSwordCine":
                            var stoneDoors: Array<en.FlyingSwordDoor> = pr.Level.inlineL41(this._level.entitiesByClass, 40955);
                            var swords: Array<en.SpeakingFlyingSword> = pr.Level.inlineL41(this._level.entitiesByClass, 52045);
                            if (stoneDoors.length > 0 && swords.length > 0) {
                                new FlyingSwordCine(this._level.game.hero, this.r.x + this.r.w * 0.5, this.r.y + this.r.h, stoneDoors[0], swords[0]);
                            }
                        case "giantEscape":
                            var userStory4: tool.StoryManager = this._level.game.user.story;
                            var counter8: Null<Int>;
                            if (userStory4.counters.exists("sawGiantEscaped")) {
                                counter8 = userStory4.counters.get("sawGiantEscaped");
                            } else {
                                counter8 = 0;
                            }
                            if (counter8 != 1) {
                                this._level.game.user.story.counters.set("sawGiantEscaped", 1);
                                new GiantEscape(this._level.game.hero);
                            } else {
                                var n14: Int = 0;
                                var inlineL41_9: Array<en.inter.Examinable> = pr.Level.inlineL41(this._level.entitiesByClass, 6498);
                                while (n14 < inlineL41_9.length) {
                                    e1 = inlineL41_9[n14];
                                    n14++;
                                    var roomAt8: Room;
                                    if (e1._level == null) {
                                        roomAt8 = null;
                                    } else {
                                        var levelMap10: LevelMap = (e1._level == null ? null : e1._level.map);
                                        roomAt8 = levelMap10.getRoomAt(e1.cx, e1.cy);
                                    }
                                    var roomAt9: Room;
                                    if (this._level == null) {
                                        roomAt9 = null;
                                    } else {
                                        var levelMap11: LevelMap = (this._level == null ? null : this._level.map);
                                        roomAt9 = levelMap11.getRoomAt(this.cx, this.cy);
                                    }
                                    if (roomAt8 != roomAt9) {
                                        continue;
                                    }
                                    if (e1.customId == "key") {
                                        e1.destroy();
                                    } else {
                                        if (e1.customId == "hole") {
                                            var e1Cd: tool.Cooldown = e1.cd;
                                            var get2: Dynamic = e1Cd.fastCheck.get(811597824);
                                            var get4: tool.Cooldown.ToolCdInst = get2;
                                            if (get4 != null) {
                                                e1Cd.cdList.remove(get4);
                                                get4.frames = 0.0;
                                                e1Cd.fastCheck.remove(get4.k);
                                            }
                                            var e1Cd2: tool.Cooldown = e1.cd;
                                            var get3: Dynamic = e1Cd2.fastCheck.get(813694976);
                                            var get5: tool.Cooldown.ToolCdInst = get3;
                                            if (get5 != null) {
                                                e1Cd2.cdList.remove(get5);
                                                get5.frames = 0.0;
                                                e1Cd2.fastCheck.remove(get5.k);
                                            }
                                        }
                                    }
                                }
                            }
                        case "giantNoise":
                            var user7: User;
                            if (this._level == null) {
                                user7 = null;
                            } else {
                                user7 = this._level.game.user;
                            }
                            var story6: tool.StoryManager = user7.story;
                            var counter9: Null<Int>;
                            if (story6.counters.exists("kingKilled")) {
                                counter9 = story6.counters.get("kingKilled");
                            } else {
                                counter9 = 0;
                            }
                            var flag7: Bool;
                            if (counter9 == 1) {
                                var user8: User = (this._level == null ? null : this._level.game.user);
                                var story7: tool.StoryManager = user8.story;
                                var counter10: Null<Int> = (story7.counters.exists("heardGiantNoise") ? story7.counters.get("heardGiantNoise") : 0);
                                flag7 = counter10 != 1;
                            } else {
                                flag7 = false;
                            }
                            var flag8: Bool;
                            if (flag7) {
                                var user9: User = (this._level == null ? null : this._level.game.user);
                                var story8: tool.StoryManager = user9.story;
                                var counter11: Null<Int> = (story8.counters.exists("cavernDoorOpened") ? story8.counters.get("cavernDoorOpened") : 0);
                                flag8 = counter11 != 1;
                            } else {
                                flag8 = false;
                            }
                            if (flag8) {
                                new GiantNoise(this._level.game.hero);
                            }
                        case "greenhouseReached":
                            var userStory5: tool.StoryManager = this._level.game.user.story;
                            var counter12: Null<Int>;
                            if (userStory5.counters.exists("greenhouseReached")) {
                                counter12 = userStory5.counters.get("greenhouseReached");
                            } else {
                                counter12 = 0;
                            }
                            if (counter12 != 1) {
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
                                var hero1: en.Hero = (cast by : en.Hero);
                                var value13=hero1._level != null && (hero1._level == null ? null : hero1._level.map) != null && ((hero1._level == null ? null : hero1._level.map).hasColl(hero1.cx, hero1.cy + 1) && hero1.yr >= (hero1._level == null ? null : hero1._level.map).getGroundYr(hero1.cx, hero1.cy, hero1.xr, hero1.yr) && hero1.dy == 0.0 || !hero1.ignoreSlopes && Math.abs(hero1.dy) < 0.1 && ({ var slopeMap: LevelMap = (hero1._level == null ? null : hero1._level.map); var slopeX: Int = hero1.cx; var slopeY: Int = hero1.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
                                var flag9: Bool;
                                if (!value13 && hero1.collisionMode != CollisionMode.Ladder && hero1.collisionMode != CollisionMode.WallGrab) {
                                    var hero1ActiveSkillsManager: tool.hero.HeroActiveSkillsManager = hero1.activeSkillsManager;
                                    flag9 = hero1ActiveSkillsManager.hero._level != null && hero1ActiveSkillsManager.hero._level.getRunningPowers(pow.Wings, hero1ActiveSkillsManager.hero, null, cast hero1ActiveSkillsManager.__atkRunningPowers).length > 0;
                                } else {
                                    flag9 = true;
                                }
                                if (flag9) {
                                    new cine.IntroduceAmazonBrutal((cast by : en.Hero));
                                    var n15: Int = 0;
                                    var inlineL41_10: Array<en.inter.HiddenTrigger> = pr.Level.inlineL41(this._level.entitiesByClass, 60264);
                                    while (n15 < inlineL41_10.length) {
                                        ht = inlineL41_10[n15];
                                        n15++;
                                        var roomAt10: Room;
                                        if (ht._level == null) {
                                            roomAt10 = null;
                                        } else {
                                            var levelMap12: LevelMap = (ht._level == null ? null : ht._level.map);
                                            roomAt10 = levelMap12.getRoomAt(ht.cx, ht.cy);
                                        }
                                        var roomAt11: Room;
                                        if (this._level == null) {
                                            roomAt11 = null;
                                        } else {
                                            var levelMap13: LevelMap = (this._level == null ? null : this._level.map);
                                            roomAt11 = levelMap13.getRoomAt(this.cx, this.cy);
                                        }
                                        if (roomAt10 == roomAt11 && ht.genericEventId == this.genericEventId) {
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
                                var hero2: en.Hero = (cast by : en.Hero);
                                var value14=hero2._level != null && (hero2._level == null ? null : hero2._level.map) != null && ((hero2._level == null ? null : hero2._level.map).hasColl(hero2.cx, hero2.cy + 1) && hero2.yr >= (hero2._level == null ? null : hero2._level.map).getGroundYr(hero2.cx, hero2.cy, hero2.xr, hero2.yr) && hero2.dy == 0.0 || !hero2.ignoreSlopes && Math.abs(hero2.dy) < 0.1 && ({ var slopeMap: LevelMap = (hero2._level == null ? null : hero2._level.map); var slopeX: Int = hero2.cx; var slopeY: Int = hero2.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
                                var flag11: Bool;
                                if (!value14 && hero2.collisionMode != CollisionMode.Ladder && hero2.collisionMode != CollisionMode.WallGrab) {
                                    var hero2ActiveSkillsManager: tool.hero.HeroActiveSkillsManager = hero2.activeSkillsManager;
                                    flag11 = hero2ActiveSkillsManager.hero._level != null && hero2ActiveSkillsManager.hero._level.getRunningPowers(pow.Wings, hero2ActiveSkillsManager.hero, null, cast hero2ActiveSkillsManager.__atkRunningPowers).length > 0;
                                } else {
                                    flag11 = true;
                                }
                                if (flag11) {
                                    new cine.IntroduceAmazonTactic((cast by : en.Hero));
                                    var n16: Int = 0;
                                    var inlineL41_11: Array<en.inter.HiddenTrigger> = pr.Level.inlineL41(this._level.entitiesByClass, 60264);
                                    while (n16 < inlineL41_11.length) {
                                        ht = inlineL41_11[n16];
                                        n16++;
                                        var roomAt12: Room;
                                        if (ht._level == null) {
                                            roomAt12 = null;
                                        } else {
                                            var levelMap14: LevelMap = (ht._level == null ? null : ht._level.map);
                                            roomAt12 = levelMap14.getRoomAt(ht.cx, ht.cy);
                                        }
                                        var roomAt13: Room;
                                        if (this._level == null) {
                                            roomAt13 = null;
                                        } else {
                                            var levelMap15: LevelMap = (this._level == null ? null : this._level.map);
                                            roomAt13 = levelMap15.getRoomAt(this.cx, this.cy);
                                        }
                                        if (roomAt12 == roomAt13 && ht.genericEventId == this.genericEventId) {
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
                            var n17: Int = 0;
                            var inlineL41_12: Array<en.inter.SwitchBossRune> = pr.Level.inlineL41(this._level.entitiesByClass, 11020);
                            while (n17 < inlineL41_12.length) {
                                var sbr: en.inter.SwitchBossRune = inlineL41_12[n17];
                                n17++;
                                sbr.lock();
                            }
                            var n18: Int = 0;
                            var inlineL41_13: Array<en.inter.npc.AspectMaster> = pr.Level.inlineL41(this._level.entitiesByClass, 51661);
                            while (n18 < inlineL41_13.length) {
                                var aspectMaster: en.inter.npc.AspectMaster = inlineL41_13[n18];
                                n18++;
                                aspectMaster.lock();
                            }
                            var enumValueMap: haxe.ds.EnumValueMap<Dynamic,String> = new haxe.ds.EnumValueMap<Dynamic,String>();
                            enumValueMap.set(EAchievement.FIGHT_BEAT_BEHEMOTH_NODAMAGE, "FlawlessBehemoth");
                            enumValueMap.set(EAchievement.FIGHT_BEAT_BEHOLDER_NODAMAGE, "FlawlessBeholder");
                            enumValueMap.set(EAchievement.FIGHT_BEAT_KINGSHAND_NODAMAGE, "FlawlessHotk");
                            enumValueMap.set(EAchievement.FIGHT_BEAT_BERSERK_NODAMAGE, "FlawlessAssassin");
                            enumValueMap.set(EAchievement.FIGHT_BEAT_GIANT_NODAMAGE, "FlawlessGiant");
                            enumValueMap.set(EAchievement.FIGHT_BEAT_GARDENER_NODAMAGE, "FlawlessGardener");
                            enumValueMap.set(EAchievement.FIGHT_BEAT_MAMATICK_NODAMAGE, "FlawlessTick");
                            var blueprintsMap: haxe.ds.EnumValueMap<Dynamic,String> = enumValueMap;
                            achievement = blueprintsMap.keys();
                            while (true) {
                                var achievementHasNext: Bool = achievement.hasNext();
                                if (!achievementHasNext) {
                                    break;
                                }
                                var achievement1: EAchievement = achievement.next();
                                if (Achievements.hasAchievement(achievement1)) {
                                    var user10: User;
                                    if (this._level == null) {
                                        user10 = null;
                                    } else {
                                        var level4: pr.Level = this._level;
                                        user10 = this._level.game.user;
                                    }
                                    if (!user10.itemMeta.hasRevealedItemOrInCollector(blueprintsMap.get(achievement1))) {
                                        var level5: pr.Level = this._level;
                                        this._level.game.hero.pickBlueprint(blueprintsMap.get(achievement1));
                                    }
                                }
                            }
                        case "nunchuckPanCine":
                            if (Std.is(by, en.Hero)) {
                                new NunchuckPanIntro((cast by : en.Hero));
                            }
                        case "openTriggeredDoors":
                            var n19: Int = 0;
                            var inlineL41_14: Array<en.inter.door.TriggeredDoor> = pr.Level.inlineL41(this._level.entitiesByClass, 64804);
                            while (n19 < inlineL41_14.length) {
                                var door1: en.inter.door.TriggeredDoor = inlineL41_14[n19];
                                n19++;
                                var roomAt14: Room;
                                if (door1._level == null) {
                                    roomAt14 = null;
                                } else {
                                    var levelMap16: LevelMap = (door1._level == null ? null : door1._level.map);
                                    roomAt14 = levelMap16.getRoomAt(door1.cx, door1.cy);
                                }
                                var roomAt15: Room;
                                if (this._level == null) {
                                    roomAt15 = null;
                                } else {
                                    var levelMap17: LevelMap = (this._level == null ? null : this._level.map);
                                    roomAt15 = levelMap17.getRoomAt(this.cx, this.cy);
                                }
                                if (roomAt14 != roomAt15) {
                                    return;
                                }
                                if (door1._closed) {
                                    switch(door1.triggerability){
                                        case Never:
                                        case Once:
                                            var never3: Triggerability = Triggerability.Never;
                                            door1.triggerability = never3;
                                            door1.onDistantTrigger(this, by);
                                        case Always:
                                            door1.onDistantTrigger(this, by);
                                    }
                                }
                                door1.applyPermanentlyOpen();
                            }
                        case "paxEnd":
                            this._level.game.log.textWithTitle(GetText.inlineL113(Lang.t, "A suivre...", null), GetText.inlineL113(Lang.t, "Félicitations ! Vous avez atteint la fin de cette demo !", null), null, null);
                        case "portableDoorTrigger":
                            var worthy: Bool = true;
                            var levelMap18: LevelMap;
                            if (this._level == null) {
                                levelMap18 = null;
                            } else {
                                levelMap18 = this._level.map;
                            }
                            var room: Room = levelMap18.getRoomAt(this.cx, this.cy);
                            var n20: Int = 0;
                            var inlineL41_15: Array<en.inter.Door> = pr.Level.inlineL41(this._level.entitiesByClass, 30924);
                            while (n20 < inlineL41_15.length) {
                                var door2: en.inter.Door = inlineL41_15[n20];
                                n20++;
                                var levelMap19: LevelMap = (this._level == null ? null : this._level.map);
                                if (levelMap19.getRoomAt(door2.cx, door2.cy) == room && door2.broken) {
                                    worthy = false;
                                    break;
                                }
                            }
                            if (worthy) {
                                var n21: Int = 0;
                                var inlineL41_16: Array<en.inter.Examinable> = pr.Level.inlineL41(this._level.entitiesByClass, 6498);
                                while (n21 < inlineL41_16.length) {
                                    e1 = inlineL41_16[n21];
                                    n21++;
                                    if (e1.customId == "unworthy") {
                                        e1.destroy();
                                    }
                                }
                            } else {
                                var n22: Int = 0;
                                var inlineL41_17: Array<en.inter.Examinable> = pr.Level.inlineL41(this._level.entitiesByClass, 6498);
                                while (n22 < inlineL41_17.length) {
                                    e1 = inlineL41_17[n22];
                                    n22++;
                                    if (e1.customId == "worthy") {
                                        e1.destroy();
                                    }
                                }
                            }
                        case "purpleBridge":
                            var flag12: Bool;
                            if (Std.is(by, en.Hero)) {
                                var user11: User = (this._level == null ? null : this._level.game.user);
                                var story9: tool.StoryManager = user11.story;
                                var counter13: Null<Int> = (story9.counters.exists("activatedGardenBridge") ? story9.counters.get("activatedGardenBridge") : 0);
                                flag12 = counter13 != 1;
                            } else {
                                flag12 = false;
                            }
                            if (flag12) {
                                new DiscoverPurpleBridge((cast by : en.Hero), this.r.x + this.r.w);
                            }
                        case "roomBehemoth", "roomBeholder", "roomBerserk":
                            var flag13: Bool;
                            if (this.genericEventId == "roomBerserk") {
                                var user12: User = (this._level == null ? null : this._level.game.user);
                                var story10: tool.StoryManager = user12.story;
                                var counter14: Null<Int> = (story10.counters.exists("kingKilled") ? story10.counters.get("kingKilled") : 0);
                                flag13 = counter14 == 1;
                            } else {
                                flag13 = false;
                            }
                            var flag14: Bool;
                            if (flag13) {
                                var user13: User = (this._level == null ? null : this._level.game.user);
                                var story11: tool.StoryManager = user13.story;
                                var counter15: Null<Int> = (story11.counters.exists("collectorKilled") ? story11.counters.get("collectorKilled") : 0);
                                flag14 = counter15 == 1;
                            } else {
                                flag14 = false;
                            }
                            var flag15: Bool;
                            if (flag14) {
                                var user14: User = (this._level == null ? null : this._level.game.user);
                                var story12: tool.StoryManager = user14.story;
                                var counter16: Null<Int> = (story12.counters.exists("kickedBackByBerserk") ? story12.counters.get("kickedBackByBerserk") : 0);
                                flag15 = counter16 != 1;
                            } else {
                                flag15 = false;
                            }
                            var boss: en.mob.Boss;
                            var roomAt16: Room;
                            var levelMap20: LevelMap;
                            var roomAt17: Room;
                            var levelMap21: LevelMap;
                            var flag10: Bool;
                            var n23: Int;
                            var inlineL41_18: Array<en.inter.HiddenTrigger>;
                            var roomAt18: Room;
                            var levelMap22: LevelMap;
                            var roomAt19: Room;
                            var levelMap23: LevelMap;
                            if(flag15 && !(this._level == null ? null : this._level.game.user).itemMeta.hasUnlockedItem("KingDefault")){
                                if (Std.is(by, en.Hero)) {
                                    var hero3: en.Hero = (cast by : en.Hero);
                                    new EnterTimeKeeperRoomFirst(hero3);
                                    var n24: Int = 0;
                                    var inlineL41_19: Array<en.inter.HiddenTrigger> = pr.Level.inlineL41(this._level.entitiesByClass, 60264);
                                    while (n24 < inlineL41_19.length) {
                                        ht = inlineL41_19[n24];
                                        n24++;
                                        var roomAt20: Room;
                                        if (ht._level == null) {
                                            roomAt20 = null;
                                        } else {
                                            var levelMap24: LevelMap = (ht._level == null ? null : ht._level.map);
                                            roomAt20 = levelMap24.getRoomAt(ht.cx, ht.cy);
                                        }
                                        var roomAt21: Room;
                                        if (this._level == null) {
                                            roomAt21 = null;
                                        } else {
                                            var levelMap25: LevelMap = (this._level == null ? null : this._level.map);
                                            roomAt21 = levelMap25.getRoomAt(this.cx, this.cy);
                                        }
                                        if (roomAt20 == roomAt21 && ht.genericEventId == this.genericEventId) {
                                            ht.used = true;
                                        }
                                    }
                                } else {
                                    this.used = false;
                                }
                            } else {
                                if (Std.is(by, en.Hero)) {
                                    boss = this._level.boss;
                                    if (boss._level == null) {
                                        roomAt16 = null;
                                    } else {
                                        if (boss._level == null) {
                                            levelMap20 = null;
                                        } else {
                                            levelMap20 = boss._level.map;
                                        }
                                        roomAt16 = levelMap20.getRoomAt(boss.cx, boss.cy);
                                    }
                                    if (this._level == null) {
                                        roomAt17 = null;
                                    } else {
                                        if (this._level == null) {
                                            levelMap21 = null;
                                        } else {
                                            levelMap21 = this._level.map;
                                        }
                                        roomAt17 = levelMap21.getRoomAt(this.cx, this.cy);
                                    }
                                    flag10 = roomAt16 == roomAt17;
                                } else {
                                    flag10 = false;
                                }
                                if (flag10) {
                                    if (this.genericEventId == "roomBehemoth" && (cast this._level.boss : en.mob.boss.Behemoth).bossRushModifiers.bossRushClone != null) {
                                        new EnterDualBehemoth((cast by : en.Hero));
                                    } else {
                                        new EnterRoomBoss((cast by : en.Hero));
                                    }
                                    n23 = 0;
                                    inlineL41_18 = pr.Level.inlineL41(this._level.entitiesByClass, 60264);
                                    while (n23 < inlineL41_18.length) {
                                        ht = inlineL41_18[n23];
                                        n23++;
                                        if (ht._level == null) {
                                            roomAt18 = null;
                                        } else {
                                            if (ht._level == null) {
                                                levelMap22 = null;
                                            } else {
                                                levelMap22 = ht._level.map;
                                            }
                                            roomAt18 = levelMap22.getRoomAt(ht.cx, ht.cy);
                                        }
                                        if (this._level == null) {
                                            roomAt19 = null;
                                        } else {
                                            if (this._level == null) {
                                                levelMap23 = null;
                                            } else {
                                                levelMap23 = this._level.map;
                                            }
                                            roomAt19 = levelMap23.getRoomAt(this.cx, this.cy);
                                        }
                                        if (roomAt18 == roomAt19 && ht.genericEventId == this.genericEventId) {
                                            ht.used = true;
                                        }
                                    }
                                } else {
                                    this.used = false;
                                }
                            }
                        case "roomCollectorBoss":
                            if (Std.is(by, en.Hero)) {
                                var user15: User = (this._level == null ? null : this._level.game.user);
                                var story13: tool.StoryManager = user15.story;
                                var counter17: Null<Int> = (story13.counters.exists("collectorMet") ? story13.counters.get("collectorMet") : 0);
                                if (counter17 == 1) {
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
                            var flag16: Bool;
                            if (Std.is(by, en.Hero)) {
                                var boss2: en.mob.Boss = this._level.boss;
                                var roomAt22: Room;
                                if (boss2._level == null) {
                                    roomAt22 = null;
                                } else {
                                    var levelMap26: LevelMap = (boss2._level == null ? null : boss2._level.map);
                                    roomAt22 = levelMap26.getRoomAt(boss2.cx, boss2.cy);
                                }
                                var roomAt23: Room;
                                if (this._level == null) {
                                    roomAt23 = null;
                                } else {
                                    var levelMap27: LevelMap = (this._level == null ? null : this._level.map);
                                    roomAt23 = levelMap27.getRoomAt(this.cx, this.cy);
                                }
                                flag16 = roomAt22 == roomAt23;
                            } else {
                                flag16 = false;
                            }
                            if (flag16) {
                                new cine.EnterDookuBossRoom((cast by : en.Hero));
                                var n25: Int = 0;
                                var inlineL41_20: Array<en.inter.HiddenTrigger> = pr.Level.inlineL41(this._level.entitiesByClass, 60264);
                                while (n25 < inlineL41_20.length) {
                                    ht = inlineL41_20[n25];
                                    n25++;
                                    var roomAt24: Room;
                                    if (ht._level == null) {
                                        roomAt24 = null;
                                    } else {
                                        var levelMap28: LevelMap = (ht._level == null ? null : ht._level.map);
                                        roomAt24 = levelMap28.getRoomAt(ht.cx, ht.cy);
                                    }
                                    var roomAt25: Room;
                                    if (this._level == null) {
                                        roomAt25 = null;
                                    } else {
                                        var levelMap29: LevelMap = (this._level == null ? null : this._level.map);
                                        roomAt25 = levelMap29.getRoomAt(this.cx, this.cy);
                                    }
                                    if (roomAt24 == roomAt25 && ht.genericEventId == this.genericEventId) {
                                        ht.used = true;
                                    }
                                }
                            } else {
                                this.used = false;
                            }
                        case "roomGardenerBoss":
                            var flag17: Bool;
                            if (Std.is(by, en.Hero)) {
                                var boss3: en.mob.Boss = this._level.boss;
                                var roomAt26: Room;
                                if (boss3._level == null) {
                                    roomAt26 = null;
                                } else {
                                    var levelMap30: LevelMap = (boss3._level == null ? null : boss3._level.map);
                                    roomAt26 = levelMap30.getRoomAt(boss3.cx, boss3.cy);
                                }
                                var roomAt27: Room;
                                if (this._level == null) {
                                    roomAt27 = null;
                                } else {
                                    var levelMap31: LevelMap = (this._level == null ? null : this._level.map);
                                    roomAt27 = levelMap31.getRoomAt(this.cx, this.cy);
                                }
                                flag17 = roomAt26 == roomAt27;
                            } else {
                                flag17 = false;
                            }
                            if (flag17) {
                                new EnterRoomGardenerBoss((cast by : en.Hero));
                                var n26: Int = 0;
                                var inlineL41_21: Array<en.inter.HiddenTrigger> = pr.Level.inlineL41(this._level.entitiesByClass, 60264);
                                while (n26 < inlineL41_21.length) {
                                    ht = inlineL41_21[n26];
                                    n26++;
                                    var roomAt28: Room;
                                    if (ht._level == null) {
                                        roomAt28 = null;
                                    } else {
                                        var levelMap32: LevelMap = (ht._level == null ? null : ht._level.map);
                                        roomAt28 = levelMap32.getRoomAt(ht.cx, ht.cy);
                                    }
                                    var roomAt29: Room;
                                    if (this._level == null) {
                                        roomAt29 = null;
                                    } else {
                                        var levelMap33: LevelMap = (this._level == null ? null : this._level.map);
                                        roomAt29 = levelMap33.getRoomAt(this.cx, this.cy);
                                    }
                                    if (roomAt28 == roomAt29 && ht.genericEventId == this.genericEventId) {
                                        ht.used = true;
                                    }
                                }
                            } else {
                                this.used = false;
                            }
                        case "roomGiant":
                            var flag18: Bool;
                            if (Std.is(by, en.Hero)) {
                                var boss4: en.mob.Boss = this._level.boss;
                                var roomAt30: Room;
                                if (boss4._level == null) {
                                    roomAt30 = null;
                                } else {
                                    var levelMap34: LevelMap = (boss4._level == null ? null : boss4._level.map);
                                    roomAt30 = levelMap34.getRoomAt(boss4.cx, boss4.cy);
                                }
                                var roomAt31: Room;
                                if (this._level == null) {
                                    roomAt31 = null;
                                } else {
                                    var levelMap35: LevelMap = (this._level == null ? null : this._level.map);
                                    roomAt31 = levelMap35.getRoomAt(this.cx, this.cy);
                                }
                                flag18 = roomAt30 == roomAt31;
                            } else {
                                flag18 = false;
                            }
                            if (flag18) {
                                if (Std.is(this._level.boss, en.mob.boss.Giant) && (cast this._level.boss : en.mob.boss.Giant).bossRushModifiers.enabled) {
                                    new EnterModifiedGiantRoom((cast by : en.Hero));
                                } else {
                                    new EnterGiantRoom((cast by : en.Hero));
                                }
                                var n27: Int = 0;
                                var inlineL41_22: Array<en.inter.HiddenTrigger> = pr.Level.inlineL41(this._level.entitiesByClass, 60264);
                                while (n27 < inlineL41_22.length) {
                                    ht = inlineL41_22[n27];
                                    n27++;
                                    var roomAt32: Room;
                                    if (ht._level == null) {
                                        roomAt32 = null;
                                    } else {
                                        var levelMap36: LevelMap = (ht._level == null ? null : ht._level.map);
                                        roomAt32 = levelMap36.getRoomAt(ht.cx, ht.cy);
                                    }
                                    var roomAt33: Room;
                                    if (this._level == null) {
                                        roomAt33 = null;
                                    } else {
                                        var levelMap37: LevelMap = (this._level == null ? null : this._level.map);
                                        roomAt33 = levelMap37.getRoomAt(this.cx, this.cy);
                                    }
                                    if (roomAt32 == roomAt33 && ht.genericEventId == this.genericEventId) {
                                        ht.used = true;
                                    }
                                }
                            } else {
                                this.used = false;
                            }
                        case "roomKingsHand":
                            if (Std.is(by, en.Hero)) {
                                var hero4: en.Hero = (cast by : en.Hero);
                                if (this._level.game.isBossRush()) {
                                    new EnterThroneBossRush(hero4);
                                } else {
                                    if (!hero4.hasSkin("king", null)) {
                                        new EnterThroneRoom(hero4);
                                        var n28: Int = 0;
                                        var inlineL41_23: Array<en.inter.HiddenTrigger> = pr.Level.inlineL41(this._level.entitiesByClass, 60264);
                                        while (n28 < inlineL41_23.length) {
                                            ht = inlineL41_23[n28];
                                            n28++;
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
                                var hero5: en.Hero = (cast by : en.Hero);
                                if (hero5.hasSkin("king", null)) {
                                    new EnterThroneRoomAsKing(hero5);
                                    var n29: Int = 0;
                                    var inlineL41_24: Array<en.inter.HiddenTrigger> = pr.Level.inlineL41(this._level.entitiesByClass, 60264);
                                    while (n29 < inlineL41_24.length) {
                                        ht = inlineL41_24[n29];
                                        n29++;
                                        if (ht.genericEventId == this.genericEventId) {
                                            ht.used = true;
                                        }
                                    }
                                }
                            } else {
                                this.used = false;
                            }
                        case "roomMamaTick":
                            var flag19: Bool;
                            if (Std.is(by, en.Hero)) {
                                var boss5: en.mob.Boss = this._level.boss;
                                var roomAt34: Room;
                                if (boss5._level == null) {
                                    roomAt34 = null;
                                } else {
                                    var levelMap38: LevelMap = (boss5._level == null ? null : boss5._level.map);
                                    roomAt34 = levelMap38.getRoomAt(boss5.cx, boss5.cy);
                                }
                                var roomAt35: Room;
                                if (this._level == null) {
                                    roomAt35 = null;
                                } else {
                                    var levelMap39: LevelMap = (this._level == null ? null : this._level.map);
                                    roomAt35 = levelMap39.getRoomAt(this.cx, this.cy);
                                }
                                flag19 = roomAt34 == roomAt35;
                            } else {
                                flag19 = false;
                            }
                            if (flag19) {
                                if (cast(this._level.game.user.story.getNpcProgress(NpcId.TickPriest), Int) > 0) {
                                    var mama: en.mob.boss.MamaTick = (cast this._level.boss : en.mob.boss.MamaTick);
                                    if (!mama.isEmerged) {
                                        mama.publicEmerge();
                                    }
                                } else {
                                    new EnterRoomBoss((cast by : en.Hero));
                                }
                                var n30: Int = 0;
                                var inlineL41_25: Array<en.inter.HiddenTrigger> = pr.Level.inlineL41(this._level.entitiesByClass, 60264);
                                while (n30 < inlineL41_25.length) {
                                    ht = inlineL41_25[n30];
                                    n30++;
                                    var roomAt36: Room;
                                    if (ht._level == null) {
                                        roomAt36 = null;
                                    } else {
                                        var levelMap40: LevelMap = (ht._level == null ? null : ht._level.map);
                                        roomAt36 = levelMap40.getRoomAt(ht.cx, ht.cy);
                                    }
                                    var roomAt37: Room;
                                    if (this._level == null) {
                                        roomAt37 = null;
                                    } else {
                                        var levelMap41: LevelMap = (this._level == null ? null : this._level.map);
                                        roomAt37 = levelMap41.getRoomAt(this.cx, this.cy);
                                    }
                                    if (roomAt36 == roomAt37 && ht.genericEventId == this.genericEventId) {
                                        ht.used = true;
                                    }
                                }
                            } else {
                                this.used = false;
                            }
                        case "roomMedusa":
                            if (Std.is(by, en.Hero)) {
                                var medusa: en.mob.Medusa = null;
                                var n31: Int = 0;
                                var inlineL41_26: Array<en.mob.Medusa> = pr.Level.inlineL41(this._level.entitiesByClass, 13726);
                                while (n31 < inlineL41_26.length) {
                                    var e2: en.mob.Medusa = inlineL41_26[n31];
                                    n31++;
                                    var roomAt38: Room;
                                    if (e2._level == null) {
                                        roomAt38 = null;
                                    } else {
                                        var levelMap42: LevelMap = (e2._level == null ? null : e2._level.map);
                                        roomAt38 = levelMap42.getRoomAt(e2.cx, e2.cy);
                                    }
                                    var roomAt39: Room;
                                    if (this._level == null) {
                                        roomAt39 = null;
                                    } else {
                                        var levelMap43: LevelMap = (this._level == null ? null : this._level.map);
                                        roomAt39 = levelMap43.getRoomAt(this.cx, this.cy);
                                    }
                                    if (roomAt38 == roomAt39) {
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
                            var flag20: Bool;
                            if (Std.is(by, en.Hero)) {
                                var boss6: en.mob.Boss = this._level.boss;
                                var roomAt40: Room;
                                if (boss6._level == null) {
                                    roomAt40 = null;
                                } else {
                                    var levelMap44: LevelMap = (boss6._level == null ? null : boss6._level.map);
                                    roomAt40 = levelMap44.getRoomAt(boss6.cx, boss6.cy);
                                }
                                var roomAt41: Room;
                                if (this._level == null) {
                                    roomAt41 = null;
                                } else {
                                    var levelMap45: LevelMap = (this._level == null ? null : this._level.map);
                                    roomAt41 = levelMap45.getRoomAt(this.cx, this.cy);
                                }
                                flag20 = roomAt40 == roomAt41;
                            } else {
                                flag20 = false;
                            }
                            if (flag20) {
                                new EnterRoomQueenBoss();
                                var n32: Int = 0;
                                var inlineL41_27: Array<en.inter.HiddenTrigger> = pr.Level.inlineL41(this._level.entitiesByClass, 60264);
                                while (n32 < inlineL41_27.length) {
                                    ht = inlineL41_27[n32];
                                    n32++;
                                    var roomAt42: Room;
                                    if (ht._level == null) {
                                        roomAt42 = null;
                                    } else {
                                        var levelMap46: LevelMap = (ht._level == null ? null : ht._level.map);
                                        roomAt42 = levelMap46.getRoomAt(ht.cx, ht.cy);
                                    }
                                    var roomAt43: Room;
                                    if (this._level == null) {
                                        roomAt43 = null;
                                    } else {
                                        var levelMap47: LevelMap = (this._level == null ? null : this._level.map);
                                        roomAt43 = levelMap47.getRoomAt(this.cx, this.cy);
                                    }
                                    if (roomAt42 == roomAt43 && ht.genericEventId == this.genericEventId) {
                                        ht.used = true;
                                    }
                                }
                                var n33: Int = 0;
                                var inlineL41_28: Array<en.inter.npc.TrainingKnightBoss> = pr.Level.inlineL41(this._level.entitiesByClass, 63310);
                                while (n33 < inlineL41_28.length) {
                                    var trainingKnight: en.inter.npc.TrainingKnightBoss = inlineL41_28[n33];
                                    n33++;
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
                            survival = (pr.Level.inlineL41(this._level.entitiesByClass, 17814) : Array<en.mob.AmazonSurvival>)[0];
                            tactic = (pr.Level.inlineL41(this._level.entitiesByClass, 52880) : Array<en.mob.AmazonTactic>)[0];
                            var brutal: en.mob.AmazonBrutal = (pr.Level.inlineL41(this._level.entitiesByClass, 38651) : Array<en.mob.AmazonBrutal>)[0];
                            if (Std.is(by, en.Hero) && (survival != null && survival.life > 0 && !survival.destroyed || tactic != null && tactic.life > 0 && !tactic.destroyed || brutal != null && brutal.life > 0 && !brutal.destroyed)) {
                                new cine.StartAmazonBrutalBossFight((cast by : en.Hero));
                                var n34: Int = 0;
                                var inlineL41_29: Array<en.inter.HiddenTrigger> = pr.Level.inlineL41(this._level.entitiesByClass, 60264);
                                while (n34 < inlineL41_29.length) {
                                    ht = inlineL41_29[n34];
                                    n34++;
                                    var roomAt44: Room;
                                    if (ht._level == null) {
                                        roomAt44 = null;
                                    } else {
                                        var levelMap48: LevelMap = (ht._level == null ? null : ht._level.map);
                                        roomAt44 = levelMap48.getRoomAt(ht.cx, ht.cy);
                                    }
                                    var roomAt45: Room;
                                    if (this._level == null) {
                                        roomAt45 = null;
                                    } else {
                                        var levelMap49: LevelMap = (this._level == null ? null : this._level.map);
                                        roomAt45 = levelMap49.getRoomAt(this.cx, this.cy);
                                    }
                                    if (roomAt44 == roomAt45 && ht.genericEventId == this.genericEventId) {
                                        ht.used = true;
                                    }
                                }
                            } else {
                                this.used = false;
                            }
                        case "startAmazonSurvivalBossFight":
                            survival = (pr.Level.inlineL41(this._level.entitiesByClass, 17814) : Array<en.mob.AmazonSurvival>)[0];
                            if (Std.is(by, en.Hero) && survival != null && survival.life > 0 && !survival.destroyed) {
                                new cine.StartAmazonSurvivalBossFight((cast by : en.Hero));
                                var n35: Int = 0;
                                var inlineL41_30: Array<en.inter.HiddenTrigger> = pr.Level.inlineL41(this._level.entitiesByClass, 60264);
                                while (n35 < inlineL41_30.length) {
                                    ht = inlineL41_30[n35];
                                    n35++;
                                    var roomAt46: Room;
                                    if (ht._level == null) {
                                        roomAt46 = null;
                                    } else {
                                        var levelMap50: LevelMap = (ht._level == null ? null : ht._level.map);
                                        roomAt46 = levelMap50.getRoomAt(ht.cx, ht.cy);
                                    }
                                    var roomAt47: Room;
                                    if (this._level == null) {
                                        roomAt47 = null;
                                    } else {
                                        var levelMap51: LevelMap = (this._level == null ? null : this._level.map);
                                        roomAt47 = levelMap51.getRoomAt(this.cx, this.cy);
                                    }
                                    if (roomAt46 == roomAt47 && ht.genericEventId == this.genericEventId) {
                                        ht.used = true;
                                    }
                                }
                            } else {
                                this.used = false;
                            }
                        case "startAmazonTacticBossFight":
                            survival = (pr.Level.inlineL41(this._level.entitiesByClass, 17814) : Array<en.mob.AmazonSurvival>)[0];
                            tactic = (pr.Level.inlineL41(this._level.entitiesByClass, 52880) : Array<en.mob.AmazonTactic>)[0];
                            if (Std.is(by, en.Hero) && (survival != null && survival.life > 0 && !survival.destroyed || tactic != null && tactic.life > 0 && !tactic.destroyed)) {
                                new cine.StartAmazonTacticBossFight((cast by : en.Hero));
                                var n36: Int = 0;
                                var inlineL41_31: Array<en.inter.HiddenTrigger> = pr.Level.inlineL41(this._level.entitiesByClass, 60264);
                                while (n36 < inlineL41_31.length) {
                                    ht = inlineL41_31[n36];
                                    n36++;
                                    var roomAt48: Room;
                                    if (ht._level == null) {
                                        roomAt48 = null;
                                    } else {
                                        var levelMap52: LevelMap = (ht._level == null ? null : ht._level.map);
                                        roomAt48 = levelMap52.getRoomAt(ht.cx, ht.cy);
                                    }
                                    var roomAt49: Room;
                                    if (this._level == null) {
                                        roomAt49 = null;
                                    } else {
                                        var levelMap53: LevelMap = (this._level == null ? null : this._level.map);
                                        roomAt49 = levelMap53.getRoomAt(this.cx, this.cy);
                                    }
                                    if (roomAt48 == roomAt49 && ht.genericEventId == this.genericEventId) {
                                        ht.used = true;
                                    }
                                }
                            } else {
                                this.used = false;
                            }
                        case "tentacleDLC3Cine":
                            var shouldPlay: Bool = this._level.game.user.story.getNpcProgress(NpcId.Fisherfish) == 0 && this._level.game.canSpawnEvents();
                            var bringKey: Bool = false;
                            var flag21: Bool;
                            if (this._level.game.canSpawnEvents()) {
                                var userStory6: tool.StoryManager = this._level.game.user.story;
                                var counter18: Null<Int> = (userStory6.counters.exists("seenStaphyCine") ? userStory6.counters.get("seenStaphyCine") : 0);
                                flag21 = counter18 == 1;
                            } else {
                                flag21 = false;
                            }
                            var flag22: Bool;
                            if (flag21) {
                                var userStory7: tool.StoryManager = this._level.game.user.story;
                                var counter19: Null<Int> = (userStory7.counters.exists("hasUnlockedShipwreck") ? userStory7.counters.get("hasUnlockedShipwreck") : 0);
                                flag22 = counter19 != 1;
                            } else {
                                flag22 = false;
                            }
                            if (flag22 && this._level.game.hero.inventory.countItemKind("ShipwreckKey") <= 0) {
                                shouldPlay = true;
                                bringKey = true;
                            }
                            var installMaskCacheDirty2: Bool = tool.DLC.installMaskCacheDirty;
                            if (installMaskCacheDirty2) {
                                var installMask2: Int = 0;
                                var n37: Int = 1;
                                var n38: Int = 0;
                                var allEnums3: Array<tool.DLCId> = Type.allEnums(tool.DLCId);
                                while (n38 < allEnums3.length) {
                                    var allEnum2: tool.DLCId = allEnums3[n38];
                                    n38++;
                                    var steamId2: Int = tool.DLC.getSteamId(allEnum2);
                                    var isDlcInstalled3: Bool = Api.isDlcInstalled(steamId2);
                                    if (isDlcInstalled3) {
                                        installMask2 = installMask2 | n37;
                                    }
                                    n37 = n37 << 1;
                                }
                                tool.DLC.installMask = installMask2;
                                installMaskCacheDirty2 = false;
                                tool.DLC.installMaskCacheDirty = false;
                            }
                            var dlcId=tool.DLCId.TheQueenAndTheSea;switch(dlcId){
                                case RiseOfTheGiant:
                                    installMaskCacheDirty2 = tool.DLC.installMask & 1 != 0;
                                case BadSeed:
                                    installMaskCacheDirty2 = tool.DLC.installMask & 2 != 0;
                                case FatalFalls:
                                    installMaskCacheDirty2 = tool.DLC.installMask & 4 != 0;
                                case TheQueenAndTheSea:
                                    installMaskCacheDirty2 = tool.DLC.installMask & 8 != 0;
                                case Purple:
                                    installMaskCacheDirty2 = tool.DLC.installMask & 16 != 0;
                            }
                            if (installMaskCacheDirty2 && shouldPlay) {
                                var tentacle: en.MessengerTtcl = new en.MessengerTtcl(this._level, this.cx - 20, this.cy, this.dir);
                                tentacle.init();
                                var notes: Array<en.inter.TentacleNote> = pr.Level.inlineL41(this._level.entitiesByClass, 56485);
                                var note: en.inter.TentacleNote = null;
                                if (notes.length > 0) {
                                    note = notes[0];
                                }
                                new TentacleDLC3Cine(this._level.game.hero, tentacle, note, bringKey);
                            }
                        case "triggerPressurePlate":
                            var n39: Int = 0;
                            var inlineL41_32: Array<en.inter.PressurePlate> = pr.Level.inlineL41(this._level.entitiesByClass, 35861);
                            while (n39 < inlineL41_32.length) {
                                var pressurePlate: en.inter.PressurePlate = inlineL41_32[n39];
                                n39++;
                                var roomAt50: Room;
                                if (pressurePlate._level == null) {
                                    roomAt50 = null;
                                } else {
                                    var levelMap54: LevelMap = (pressurePlate._level == null ? null : pressurePlate._level.map);
                                    roomAt50 = levelMap54.getRoomAt(pressurePlate.cx, pressurePlate.cy);
                                }
                                var roomAt51: Room;
                                if (this._level == null) {
                                    roomAt51 = null;
                                } else {
                                    var levelMap55: LevelMap = (this._level == null ? null : this._level.map);
                                    roomAt51 = levelMap55.getRoomAt(this.cx, this.cy);
                                }
                                if (roomAt50 != roomAt51) {
                                    return;
                                }
                                if (pressurePlate.active) {
                                    pressurePlate.trigger(by);
                                }
                            }
                        case "unlockShipwreck":
                            var installMaskCacheDirty3: Bool = tool.DLC.installMaskCacheDirty;
                            if (installMaskCacheDirty3) {
                                var installMask3: Int = 0;
                                var n40: Int = 1;
                                var n41: Int = 0;
                                var allEnums4: Array<tool.DLCId> = Type.allEnums(tool.DLCId);
                                while (n41 < allEnums4.length) {
                                    var allEnum3: tool.DLCId = allEnums4[n41];
                                    n41++;
                                    var steamId3: Int = tool.DLC.getSteamId(allEnum3);
                                    var isDlcInstalled4: Bool = Api.isDlcInstalled(steamId3);
                                    if (isDlcInstalled4) {
                                        installMask3 = installMask3 | n40;
                                    }
                                    n40 = n40 << 1;
                                }
                                tool.DLC.installMask = installMask3;
                                installMaskCacheDirty3 = false;
                                tool.DLC.installMaskCacheDirty = false;
                            }
                            var dlcId=tool.DLCId.TheQueenAndTheSea;switch(dlcId){
                                case RiseOfTheGiant:
                                    installMaskCacheDirty3 = tool.DLC.installMask & 1 != 0;
                                case BadSeed:
                                    installMaskCacheDirty3 = tool.DLC.installMask & 2 != 0;
                                case FatalFalls:
                                    installMaskCacheDirty3 = tool.DLC.installMask & 4 != 0;
                                case TheQueenAndTheSea:
                                    installMaskCacheDirty3 = tool.DLC.installMask & 8 != 0;
                                case Purple:
                                    installMaskCacheDirty3 = tool.DLC.installMask & 16 != 0;
                            }
                            var flag23: Bool;
                            if (installMaskCacheDirty3) {
                                var userStory8: tool.StoryManager = this._level.game.user.story;
                                var counter20: Null<Int> = (userStory8.counters.exists("hasUnlockedShipwreck") ? userStory8.counters.get("hasUnlockedShipwreck") : 0);
                                flag23 = counter20 != 1;
                            } else {
                                flag23 = false;
                            }
                            var flag24: Bool;
                            if (flag23) {
                                var userStory9: tool.StoryManager = this._level.game.user.story;
                                var counter21: Null<Int> = (userStory9.counters.exists("seenStaphyCine") ? userStory9.counters.get("seenStaphyCine") : 0);
                                flag24 = counter21 == 1;
                            } else {
                                flag24 = false;
                            }
                            if (flag24) {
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
            var roomAt: Room;
            if (ms._level == null) {
                roomAt = null;
            } else {
                var levelMap: LevelMap = (ms._level == null ? null : ms._level.map);
                roomAt = levelMap.getRoomAt(ms.cx, ms.cy);
            }
            var roomAt2: Room;
            if (this._level == null) {
                roomAt2 = null;
            } else {
                var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
                roomAt2 = levelMap2.getRoomAt(this.cx, this.cy);
            }
            if (roomAt == roomAt2) {
                return;
            }
        }
        for (m in (cast pr.Level.inlineL41(this._level.entitiesByClass, 32068) : Array<en.Mob>)) {
            var flag: Bool;
            if (m._team == this._level.teamMob && m.life > 0 && !m.destroyed) {
                var spotCastleEliteRoom: Marker;
                spotCastleEliteRoom = this.spotCastleEliteRoom;
                var roomAt3: Room;
                if (this._level == null) {
                    roomAt3 = null;
                } else {
                    var levelMap3: LevelMap = (this._level == null ? null : this._level.map);
                    roomAt3 = levelMap3.getRoomAt(this.cx, this.cy);
                }
                var mCx: Int;
                mCx = m.cx;
                var mCy: Int;
                mCy = m.cy;
                flag = mCx >= roomAt3.x + spotCastleEliteRoom.cx && mCx < roomAt3.x + spotCastleEliteRoom.cx + spotCastleEliteRoom.width && mCy >= roomAt3.y + spotCastleEliteRoom.cy && mCy < roomAt3.y + spotCastleEliteRoom.cy + spotCastleEliteRoom.height;
            } else {
                flag = false;
            }
            if (flag) {
                return;
            }
        }
        for (ff in (cast pr.Level.inlineL41(this._level.entitiesByClass, 47407) : Array<en.inter.ForceField>)) {
            var roomAt4: Room;
            if (ff._level == null) {
                roomAt4 = null;
            } else {
                var levelMap4: LevelMap = (ff._level == null ? null : ff._level.map);
                roomAt4 = levelMap4.getRoomAt(ff.cx, ff.cy);
            }
            var roomAt5: Room;
            if (this._level == null) {
                roomAt5 = null;
            } else {
                var levelMap5: LevelMap = (this._level == null ? null : this._level.map);
                roomAt5 = levelMap5.getRoomAt(this.cx, this.cy);
            }
            if (roomAt4 == roomAt5) {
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
}
