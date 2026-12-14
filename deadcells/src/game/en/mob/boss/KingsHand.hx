// This file has been completely decompiled.
package en.mob.boss;

import achievements.EAchievement;
import tool.skill.OldSkill;
import level.LevelMap;
import level.LevelTypes.Marker;
import level.Platform;
import libs.RandDeck;
import libs.RandList;
import libs.data.GetText;
import libs.heaps.HParticle;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.HSpriteBE;
import libs.heaps.slib.HSpriteBatch;
import libs.heaps.slib.SpritePivot;
import libs.misc.Lib;
import libs.misc.Tweenie;

enum __ClosureCtx_14922 {
    Ctx(arg0: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }, arg1: tool.skill.OldMobSkill, arg2: en.mob.boss.KingsHand);
}

enum __ClosureCtx_14927 {
    Ctx(arg0: en.mob.boss.KingsHand, arg1: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }, arg2: tool.skill.OldMobSkill);
}

enum __ClosureCtx_14941 {
    Ctx(arg0: en.mob.boss.KingsHand, arg1: tool.FPoint, arg2: Array<Dynamic>, arg3: Array<Dynamic>);
}

enum __ClosureCtx_14947 {
    Ctx(arg0: en.mob.boss.KingsHand, arg1: tool.FPoint, arg2: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }, arg3: tool.skill.OldMobSkill, arg4: Array<Dynamic>);
}

enum __ClosureCtx_14956 {
    Ctx(arg0: tool.Area, arg1: ((Entity) -> Void), arg2: en.mob.boss.KingsHand);
}

enum __ClosureCtx_14963 {
    Ctx(arg0: tool.atk.AttackData, arg1: en.mob.boss.KingsHand);
}

enum __ClosureCtx_14965 {
    Ctx(arg0: GameCinematic, arg1: en.mob.boss.KingsHand);
}

class KingsHand extends en.mob.Boss implements en.interfaces.BossRushEntity {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.boss.KingsHand);
    public static var __eclids: Array<Int> = [50208, 44161, 32068, 38538];

    public var stompStart: Float;
    public var stompLeft: Float;
    public var stompRight: Float;
    public var stompY: Int;
    public var combatPhase: Int;
    public var lastActions: Array<en.mob.boss.KHAction>;
    public var action: en.mob.boss.KHAction;
    public var curActionTimeF: Float;
    public var shieldChargeCpt: Int;
    public var bossRushModifiers: { var chargeChainAttack: Bool; var enabled: Bool; var hasShockers: Bool; var stompChain: Int; var stompChainNumber: Int; var tougherElitePhase: Bool; };
    public var headPoint: tool.FPoint;
    public var playZone: Platform;
    public var scarf: tool.ScarfSegment.ScarfManager;
    public var sbFx: HSpriteBatch;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        var cdInst: tool.Cooldown.CdInst;
        var var108: Int;
        var var29: LevelMap;
        var eCx: Int;
        var eCy: Int;
        var var117: Int;
        var var122: Int;
        var var124: LevelMap;
        var cx2: Int;
        var cy2: Int;
        var var136: Int;
        var var37: User;
        var var151: User;
        var var45: Null<Int>;
        var var196: User;
        var var204: Null<Int>;
        var var209: User;
        this.shieldChargeCpt = 0;
        this.curActionTimeF = 0.0;
        this.combatPhase = 0;
        this.stompY = -1;
        this.stompRight = -1.0;
        this.stompLeft = -1.0;
        this.stompStart = -1.0;
        super(lvl, x, y, "KingsHand", dmgTier, lifeTier);
        this.allowHitOverlapAnims = false;
        this.hei = 79.19999999999999;
        this.radius = 21.6;
        this.setAction(en.mob.boss.KHAction.KH_HeavyCC);
        var var16: Array<en.mob.boss.KHAction> = ([] : Array<en.mob.boss.KHAction>);
        var16[1] = null;
        this.lastActions = var16;
        this.offsetCamY = -96;
        this.lootDropDelay = 1.5;
        super.setAffectResist(15, 0.66);
        super.setAffectResist(23, 0.7);
        super.setAffectResist(46, 0.7);
        super.setAffectResist(133, 1.0);
        super.setAffectResist(8, 1.0);
        var cd2: tool.Cooldown = this.cd;
        var var82: Float = Math.ffloor(99999.0 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(157286400);
        if (get2 == null || var82 >= get2.frames || !false) {
            if (var82 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var82;
                } else {
                    cdInst = new tool.Cooldown.CdInst(157286400, var82);
                    cd2.fastCheck.set(157286400, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 56619) : Array<en.ltrap.UnstablePF>)) {
            if (e._level == null) {
                var108 = -1;
            } else {
                if (e._level == null) {
                    var29 = null;
                } else {
                    var29 = e._level.map;
                }
                eCx = e.cx;
                eCy = e.cy;
                if (eCx >= 0 && eCx < var29.wid && eCy >= 0 && eCy < var29.hei) {
                    var117 = var29.cellToRoom[eCx + eCy * var29.wid];
                } else {
                    var117 = -1;
                }
                var108 = var117;
            }
            if (this._level == null) {
                var122 = -1;
            } else {
                if (this._level == null) {
                    var124 = null;
                } else {
                    var124 = this._level.map;
                }
                cx2 = this.cx;
                cy2 = this.cy;
                if (cx2 >= 0 && cx2 < var124.wid && cy2 >= 0 && cy2 < var124.hei) {
                    var136 = var124.cellToRoom[cx2 + cy2 * var124.wid];
                } else {
                    var136 = -1;
                }
                var122 = var136;
            }
            if (var108 == var122) {
                e.beforeOpenS = 0.55;
                e.openedDurationS = 5.5;
            }
        }
        if (this._level == null) {
            var37 = null;
        } else {
            var37 = this._level.game.user;
        }
        var armoryUnlocked: Bool = var37.itemMeta.hasUnlockedItem("ArmoryUnlock");
        var bossCellGreaterThanOne: Bool = pr.Game.ME.user.br_numActivated() >= 1;
        if (bossCellGreaterThanOne && !armoryUnlocked) {
            super.addToLoot(LootType.Blueprint("ArmoryUnlock"));
        }
        if (this._level == null) {
            var151 = null;
        } else {
            var151 = this._level.game.user;
        }
        var story2: tool.StoryManager = var151.story;
        if (story2.counters.exists("kingKilled")) {
            var45 = story2.counters.get("kingKilled");
        } else {
            var45 = 0;
        }
        if (var45 != 1) {
            var i: tool.InventItem = tool.InventItem.fromItem("KingsSpear", null);
            i.setItemLevel(10);
            i.addAffix("BrutalityUp");
            i.addAffix("TacticUp");
            i.addAffix("SurvivalUp");
            i.addAffix("CantBeSold");
            i.addAffix("QuadDamageFree");
            i.addAffix("IgnoreGlobalShield");
            i.addAffix("BlueprintOnPick");
            i.addAffix("CantPutInBackpack", true);
            super.addToLoot(LootType.InvItem(i));
        }
        if (bossCellGreaterThanOne) {
            this.combatPhase = 1;
            super.initLife(this.maxLife * 0.8, null);
        }
        if (this._level == null) {
            var196 = null;
        } else {
            var196 = this._level.game.user;
        }
        var story3: tool.StoryManager = var196.story;
        if (story3.counters.exists("metHotK")) {
            var204 = story3.counters.get("metHotK");
        } else {
            var204 = 0;
        }
        if (var204 != 1) {
            if (this._level == null) {
                var209 = null;
            } else {
                var209 = this._level.game.user;
            }
            var209.story.counters.set("metHotK", 1);
        }
        this.bossRushModifiers = { enabled: false, hasShockers: false, chargeChainAttack: false, stompChain: 0, stompChainNumber: -1, tougherElitePhase: false };
    }

    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.boss.KingsHand {
        var e: en.mob.boss.KingsHand = new en.mob.boss.KingsHand(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public override function init(): Void {
        super.init();
        this.defeatAchievement = EAchievement.FIGHT_BEAT_KINGSHAND;
        this.defeatFlawlessAchievement = EAchievement.FIGHT_BEAT_KINGSHAND_NODAMAGE;
        if (pr.Game.ME.isBossRush()) {
            pr.Game.ME.bossRush.registerBoss(this);
        }
    }

    public override function initSpeechDeck(): Void {
        this.speechSfxDeck = new RandDeck(null);
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_hotk1.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_hotk2.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_hotk3.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_hotk4.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_hotk5.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_hotk6.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_hotk7.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_hotk8.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.shuffle();
    }

    public override function say(str: String, bgCol: Null<Int>, offsetX: Null<Int>, offsetY: Null<Int>): Void {
        super.say(str, bgCol, offsetX, offsetY);
        this.lastSay.offset(0.0, 35.0);
    }

    public override function canBeGrabbedByHomunculus(): Bool {
        return super.canBeGrabbedByHomunculus() && this.action != en.mob.boss.KHAction.KH_OutOfCombat && this.action != en.mob.boss.KHAction.KH_NextPhase;
    }

    public function setAction(p: en.mob.boss.KHAction): Void {
        if (this.action != null && Type.enumIndex(p) != Type.enumIndex(this.action)) {
            this.curActionTimeF = 0.0;
        }
        this.action = p;
    }

    public function resetAction(): Void {
        this.setAction(en.mob.boss.KHAction.KH_Wait);
    }

    public function inCombat(): Bool {
        if (this.life > 0 && !this.destroyed && !this.cd.fastCheck.exists(157286400)) {
            return !this._level.game.hasCinematic();
        }
        return false;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var fxHandOfTheKing: SpriteLib = Assets.tryGetAtlas(DynamicLoadAtlas.FxHandOfTheKing);
        if (fxHandOfTheKing != null) {
            if (fxHandOfTheKing.pages.length > 1) {
                throw "Cannot access tile when there is multiple pages";
            }
            this.sbFx = new HSpriteBatch(fxHandOfTheKing.pages[0], null);
            this.sbFx.blendMode = h2d.BlendMode.Add;
            this.sbFx.hasRotationScale = true;
            this._level.scroller.addChildAt(this.sbFx, Const.DP_ROOM_MAIN_FX);
        }
        var get2: SpriteLib = Assets.lib.get("atlas/HotK.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/HotK0_n.png", hxd.res.Image) : hxd.res.Image)));
        super.setColorMap("HotK", "default", null);
        this.spr.get_anim().registerStateAnim(super.getOldSkillInfos("parry").chargeAnim, 13, null, () -> this.cd.fastCheck.exists(1843396608), true, null);
        this.spr.get_anim().registerStateAnim("runShield", 12, null, function(): Bool {
        if (this.cd.fastCheck.exists(134217728)) {
            return !this.cd.fastCheck.exists(1845493760);
        }
        return false;
    }, true, null);
        this.spr.get_anim().registerStateAnim("summon", 11, null, function(): Bool {
        var var2: LevelMap;
        var var24: LevelMap;
        var arg0Cx: Int;
        var var26: Int;
        var arg0Yr: Float;
        var var8: LevelMap;
        var groundYr: Float;
        var var18: Bool;
        var var49: LevelMap;
        var var51: Int;
        var var52: Int;
        if (this._level != null) {
            if (this._level == null) {
                var2 = null;
            } else {
                var2 = this._level.map;
            }
            if (var2 != null) {
                if (this._level == null) {
                    var24 = null;
                } else {
                    var24 = this._level.map;
                }
                arg0Cx = this.cx;
                var26 = this.cy + 1;
                if (arg0Cx < 0 || arg0Cx >= var24.wid || var26 < 0 || var26 >= var24.hei || var24.collisions[arg0Cx + var26 * var24.wid] & 1 != 0) {
                    arg0Yr = this.yr;
                    if (this._level == null) {
                        var8 = null;
                    } else {
                        var8 = this._level.map;
                    }
                    groundYr = var8.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (arg0Yr >= groundYr && this.dy == 0.0) {
                        var18 = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var49 = null;
                            } else {
                                var49 = this._level.map;
                            }
                            var51 = this.cx;
                            var52 = this.cy;
                            var18 = var51 >= 0 && var51 < var49.wid && var52 >= 0 && var52 < var49.hei && var49.collisions[var51 + var52 * var49.wid] & 512 != 0;
                        } else {
                            var18 = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var49 = null;
                        } else {
                            var49 = this._level.map;
                        }
                        var51 = this.cx;
                        var52 = this.cy;
                        var18 = var51 >= 0 && var51 < var49.wid && var52 >= 0 && var52 < var49.hei && var49.collisions[var51 + var52 * var49.wid] & 512 != 0;
                    } else {
                        var18 = false;
                    }
                }
            } else {
                var18 = false;
            }
        } else {
            var18 = false;
        }
        return !var18;
    }, true, null);
        this.spr.get_anim().registerStateAnim("stun", 10, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15, true, null);
        this.spr.get_anim().registerStateAnim("land", 8, null, function(): Bool {
        var var2: LevelMap;
        var var26: LevelMap;
        var arg0Cx: Int;
        var var28: Int;
        var arg0Yr: Float;
        var var8: LevelMap;
        var groundYr: Float;
        var var18: Bool;
        var var51: LevelMap;
        var var53: Int;
        var var54: Int;
        if (this._level != null) {
            if (this._level == null) {
                var2 = null;
            } else {
                var2 = this._level.map;
            }
            if (var2 != null) {
                if (this._level == null) {
                    var26 = null;
                } else {
                    var26 = this._level.map;
                }
                arg0Cx = this.cx;
                var28 = this.cy + 1;
                if (arg0Cx < 0 || arg0Cx >= var26.wid || var28 < 0 || var28 >= var26.hei || var26.collisions[arg0Cx + var28 * var26.wid] & 1 != 0) {
                    arg0Yr = this.yr;
                    if (this._level == null) {
                        var8 = null;
                    } else {
                        var8 = this._level.map;
                    }
                    groundYr = var8.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (arg0Yr >= groundYr && this.dy == 0.0) {
                        var18 = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var51 = null;
                            } else {
                                var51 = this._level.map;
                            }
                            var53 = this.cx;
                            var54 = this.cy;
                            var18 = var53 >= 0 && var53 < var51.wid && var54 >= 0 && var54 < var51.hei && var51.collisions[var53 + var54 * var51.wid] & 512 != 0;
                        } else {
                            var18 = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var51 = null;
                        } else {
                            var51 = this._level.map;
                        }
                        var53 = this.cx;
                        var54 = this.cy;
                        var18 = var53 >= 0 && var53 < var51.wid && var54 >= 0 && var54 < var51.hei && var51.collisions[var53 + var54 * var51.wid] & 512 != 0;
                    } else {
                        var18 = false;
                    }
                }
            } else {
                var18 = false;
            }
        } else {
            var18 = false;
        }
        if (var18) {
            return this.cd.fastCheck.exists(65011712);
        }
        return false;
    }, true, null);
        this.spr.get_anim().registerStateAnim("runShieldLoad", 2, null, () -> this.cd.fastCheck.exists(1845493760), true, null);
        this.spr.get_anim().registerStateAnim("walk", 1, null, this.isWalking, true, null);
        this.spr.get_anim().registerStateAnim("idle", 0, null, null, true, null);
        var anim: AnimManager = this.spr.get_anim();
        var var42: Array<String> = ["idle"];
        var var140_src = ["land"];
        for (var140 in var140_src) {
            for (var145 in var42) {
                anim.registerTransition(var140, var145, "rise", 1.0, false, null);
            }
        }
        var anim2: AnimManager = this.spr.get_anim();
        var var168: Array<String> = ["idle", "walk"];
        var var172_src = ["stomp"];
        for (var172 in var172_src) {
            for (var178 in var168) {
                anim2.registerTransition(var172, var178, "stompIdle", 1.0, false, null);
            }
        }
        this.spr.get_anim().registerTransition("stun", "idle", "stunIdle", null, null, null);
        this.spr.get_anim().registerTransition("idle", "throwLoad", "idleThrowLoad", null, null, null);
        this.spr.get_anim().registerTransition("atkA", "idle", "atkAIdle", null, null, null);
        this.spr.get_anim().registerTransition("idle", "atkLoadA", "idleAtkLoadA", null, null, null);
        this.spr.get_anim().registerTransition("atkB", "idle", "atkBIdle", null, null, null);
        this.spr.get_anim().registerTransition("idle", "atkLoadB", "idleAtkLoadB", null, null, null);
        this.spr.get_anim().registerTransition("atkC", "idle", "atkCIdle", null, null, null);
        this.spr.get_anim().registerTransition("idle", "atkLoadC", "idleAtkLoadC", null, null, null);
        this.spr.get_anim().registerTransition("idle", "castBombLoad", "idleCastBombLoad", null, null, null);
        this.spr.get_anim().registerTransition("castBomb", "idle", "castBombIdle", null, null, null);
        this.headPoint = new tool.FPoint(0.0, 0.0);
        this.animationTracks = Assets.getAnimationTracks(hxd.Res.get_loader().loadCache("atlas/HotK_tracks.json", hxd.res.Resource));
        var tmp: SpriteLib = Assets.lib.get("atlas/mago360.atlas");
        tmp = Assets.lib.get("atlas/grenadier.atlas");
        tmp = Assets.lib.get("atlas/axeKnight.atlas");
        tmp = Assets.lib.get("atlas/skeletonArcher.atlas");
        tmp = Assets.lib.get("atlas/zombie.atlas");
        tmp = Assets.lib.get("atlas/spitter.atlas");
        tmp = Assets.lib.get("atlas/unstableWorm.atlas");
        tmp = Assets.lib.get("atlas/comboter.atlas");
        tmp = Assets.lib.get("atlas/spinner.atlas");
        tmp = Assets.lib.get("atlas/lancer.atlas");
        tmp = Assets.lib.get("atlas/grenadierCluster.atlas");
        tmp = Assets.lib.get("atlas/kunai.atlas");
        tmp = Assets.lib.get("atlas/fingerOfTheKing.atlas");
        tmp = Assets.lib.get("atlas/arbiter.atlas");
        tmp = Assets.lib.get("atlas/basher.atlas");
        tmp = Assets.lib.get("atlas/shocker.atlas");
        this.initScarf();
    }

    public function initScarf(): Void {
        var segSpr: HSpriteBE;
        var pivot2: SpritePivot;
        if (this.scarf != null) {
            this.scarf.dispose();
        }
        this.scarf = tool.ScarfSegment.ScarfManager.create(this, "KingsHandBoss");
        for (s in this.scarf.scarfs) {
            for (seg in (cast s.segs : Array<tool.Cooldown.ScarfSegment>)) {
                segSpr = seg.spr;
                pivot2 = segSpr.pivot;
                pivot2.centerFactorX = 0.2;
                pivot2.centerFactorY = 0.5;
                pivot2.usingFactor = true;
                pivot2.isUndefined = false;
                segSpr.updateTile();
            }
        }
    }

    public override function initSkills(): Void {
        super.initSkills();
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("ccCircle1");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        var a: tool.Area = new tool.Area(cast(inf.props.distance, Float) * 24.0, 36.0);
        a.setRelativePos(this, a.widPx * 0.5, 0.0);
        atk.areas.push(a);
        atk.dynOnChargeStart = () -> {
        this.spr.get_anim().play(inf.chargeAnim, null, null).loop(null);
        atk.playChargeSfx(null, null, false, 0.0, null);
        return;
    };
        atk.dynOnAttackAnim = () -> {
        this.spr.get_anim().play(inf.execAnim, null, null);
        atk.playReleaseSfx(null, null, false, 0.0, null);
        return;
    };
        atk.dynOnChargeComplete = (__anon_29581).bind(__ClosureCtx_14922.Ctx(inf, atk, this));
        atk.dynOnTouchEntity = (this_) -> {
        var var9: Int;
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMobAndHit(this, inf.power, null, this_);
        if (this_ == null) {
            var9 = this.dir;
        } else {
            var var20: Float = this.cx + this.xr;
            var9 = ((this_.cx + this_.xr) * 24.0 < var20 * 24.0 ? -1 : 1);
        }
        var propsBump: Float = cast(inf.props.bump, Float);
        var var31: Float = var9 * propsBump;
        var var32: Float = (a.isSuccess() ? 1.0 : 0.6);
        this_.bump(var31 * var32, 0.2, null);
        return;
    };
        var inf1: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("ccCircle2");
        var atk1: tool.skill.OldMobSkill = super.createOldMobSkill(inf1);
        a = new tool.Area(cast(inf1.props.distance, Float) * 24.0, 36.0);
        a.setRelativePos(this, a.widPx * 0.5, 0.0);
        atk1.areas.push(a);
        atk1.dynOnChargeStart = () -> {
        this.spr.get_anim().play(inf1.chargeAnim, null, null).loop(null);
        atk1.playChargeSfx(null, null, false, 0.0, null);
        return;
    };
        atk1.dynOnAttackAnim = () -> {
        this.spr.get_anim().play(inf1.execAnim, null, null);
        atk1.playReleaseSfx(null, null, false, 0.0, null);
        return;
    };
        atk1.dynOnChargeComplete = () -> {
        this.pushScarf(-this.dir * 2);
        this.bump(this.dir * cast(inf1.props.move, Float), 0.0, true);
        if (ui.Console.ME.flags.exists("area") && atk1.chargeArea != null) {
            pr.Game.ME.curLevel.fx.debugArea(atk1.chargeArea, 16711680);
        }
        this.resetAction();
        return;
    };
        atk1.dynOnTouchEntity = (inf) -> {
        var var9: Int;
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMobAndHit(this, inf1.power, null, inf);
        if (inf == null) {
            var9 = this.dir;
        } else {
            var var20: Float = this.cx + this.xr;
            var9 = ((inf.cx + inf.xr) * 24.0 < var20 * 24.0 ? -1 : 1);
        }
        var propsBump: Float = cast(inf1.props.bump, Float);
        var var31: Float = var9 * propsBump;
        var var32: Float = (a.isSuccess() ? 1.0 : 0.6);
        inf.bump(var31 * var32, 0.2, null);
        return;
    };
        var inf2: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("ccHeavy1");
        var atk2: tool.skill.OldMobSkill = super.createOldMobSkill(inf2);
        var area: tool.Area = new tool.Area(cast(inf2.props.distance, Float) * 24.0, cast(inf2.props.height, Float) * 24.0);
        area.setRelativePos(this, area.widPx * 0.5, -area.heiPx * 0.2);
        atk2.areas.push(area);
        atk2.dynOnChargeStart = () -> {
        this.spr.get_anim().play(inf2.chargeAnim, null, null).loop(null);
        atk2.playChargeSfx(null, null, false, 0.0, null);
        this.pushScarf(-this.dir);
        return;
    };
        atk2.dynOnAttackAnim = () -> {
        this._level.fx.playDynamicAtlasAnim(this.sbFx, DynamicLoadAtlas.FxHandOfTheKing, "kingsGuardianFxAtkD", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, false, 90, 1.0, atk2.getCastSpeed());
        this.spr.get_anim().play(inf2.execAnim, null, null);
        atk2.playReleaseSfx(null, null, false, 0.0, null);
        return;
    };
        atk2.dynOnChargeComplete = function() {
        this.resetAction();
        this.pushScarf(-this.dir * 2);
    };
        atk2.dynOnTouchEntity = (inf) -> tool.atk.AttackUtils.createFromMobAndHit(this, inf2.power, null, inf);
        var inf3: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("ccStomp1");
        var atk3: tool.skill.OldMobSkill = super.createOldMobSkill(inf3);
        atk3.addFrontRect(cast(inf3.props.distance, Float), 3.0, null, null, null);
        atk3.dynOnChargeStart = () -> {
        this.spr.get_anim().play(inf3.chargeAnim, null, null).loop(null);
        atk3.playChargeSfx(null, null, false, 0.0, null);
        return;
    };
        atk3.dynOnAttackAnim = () -> {
        this._level.fx.playDynamicAtlasAnim(this.sbFx, DynamicLoadAtlas.FxHandOfTheKing, "kingsGuardianFxAtkC", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, false, 90, 1.0, atk3.getCastSpeed());
        this.spr.get_anim().play(inf3.execAnim, null, null);
        atk3.playReleaseSfx(null, null, false, 0.0, null);
        return;
    };
        atk3.dynOnChargeComplete = function() {
        this.pushScarf(-this.dir);
        var oldSkill: OldSkill = this.getOldSkill("ccStomp2");
        if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
            throw "Not a OldMobSkill: " + "ccStomp2";
        }
        this.queueAttack(Std.downcast(oldSkill, tool.skill.OldMobSkill), false, null);
    };
        atk3.dynOnTouchEntity = (inf) -> tool.atk.AttackUtils.createFromMobAndHit(this, inf3.power, null, inf);
        var inf4: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("ccStomp2");
        var atk4: tool.skill.OldMobSkill = super.createOldMobSkill(inf4);
        atk4.dynOnChargeStart = () -> {
        this.spr.get_anim().play(inf4.chargeAnim, null, null).loop(null);
        atk4.playChargeSfx(null, null, false, 0.0, null);
        this.lookAt(this.aTarget);
        return;
    };
        atk4.dynOnAttackAnim = () -> {
        var var4: Int;
        var var50: Float;
        var var58: Int;
        var pf: Platform;
        var var71: Int;
        var var77: Float;
        var aTarget2: Entity = this.aTarget;
        if (aTarget2 == null) {
            var4 = this.dir;
        } else {
            var var40: Float = this.cx + this.xr;
            var4 = ((aTarget2.cx + aTarget2.xr) * 24.0 < var40 * 24.0 ? -1 : 1);
        }
        if (this.get_pf() == null) {
            var50 = 0.0;
        } else {
            var var55: Float = this.cx + this.xr;
            if (var4 == -1) {
                var58 = this.get_pf().left;
            } else {
                pf = this.get_pf();
                var58 = pf.left + pf.wid - 1 + 1;
            }
            var var66: Float = var55 - var58;
            var50 = (var66 < 0.0 ? -var66 : var66);
        }
        if (var50 > 5.0) {
            var aTarget3: Entity = this.aTarget;
            var var70: en.mob.boss.KingsHand = this;
            if (aTarget3 == null) {
                var71 = this.dir;
            } else {
                var77 = this.cx + this.xr;
                var71 = ((aTarget3.cx + aTarget3.xr) * 24.0 < var77 * 24.0 ? -1 : 1);
            }
            var propsMove: Float = cast(inf4.props.move, Float);
            var70.bump(var71 * propsMove, 0.0, true);
        }
        this.setAffectS(5, inf4.charge * 0.9, 0.0, null);
        this.disableRepellingForS(inf4.charge * 0.9, true);
        var play2: AnimManager = this.spr.get_anim().play(inf4.execAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(inf4.execAnimSpd, Float);
        }
        play2.stopOnLastFrame();
        atk4.playReleaseSfx(null, null, false, 0.0, null);
        return;
    };
        atk4.dynOnChargeComplete = function() {
        var var8: LevelMap;
        this.stompStart = this.cx;
        var arg0Cx: Float = this.cx;
        this.stompLeft = this.stompRight = arg0Cx + 0.5;
        if (this.bossRushModifiers.stompChain > 0 && this.bossRushModifiers.stompChainNumber < 0) {
            this.bossRushModifiers.stompChainNumber = this.bossRushModifiers.stompChain;
        }
        if (this._level == null) {
            var8 = null;
        } else {
            var8 = this._level.map;
        }
        this.stompY = var8.getGroundY(this.cx, this.cy);
        this.pushScarf(-this.dir * 2);
        this.resetAction();
    };
        var inf5: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("ccCharge1");
        var atk5: tool.skill.OldMobSkill = super.createOldMobSkill(inf5);
        atk5.addFrontRect(cast(inf5.props.distance, Float), 2.0, null, null, null);
        atk5.dynOnChargeStart = () -> {
        this.spr.get_anim().play(inf5.chargeAnim, null, null).loop(null);
        atk5.playChargeSfx(null, null, false, 0.0, null);
        this.pushScarf(-this.dir);
        return;
    };
        atk5.dynOnAttackAnim = () -> {
        this._level.fx.playDynamicAtlasAnim(this.sbFx, DynamicLoadAtlas.FxHandOfTheKing, "kingsGuardianFxAtkA", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, false, 90, 1.0, atk5.getCastSpeed());
        this.spr.get_anim().play(inf5.execAnim, null, null);
        atk5.playReleaseSfx(null, null, false, 0.0, null);
        return;
    };
        atk5.dynOnChargeComplete = () -> {
        this.pushScarf(-this.dir * 2);
        this.bump(this.dir * cast(inf5.props.move, Float), 0.0, true);
        var oldSkill: OldSkill = this.getOldSkill("ccCharge2");
        if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
            throw "Not a OldMobSkill: " + "ccCharge2";
        }
        var var17: tool.skill.OldMobSkill = Std.downcast(oldSkill, tool.skill.OldMobSkill);
        this.queueAttack(var17, false, null);
        return;
    };
        atk5.dynOnTouchEntity = (inf) -> {
        var var9: Int;
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMobAndHit(this, inf5.power, null, inf);
        if (inf == null) {
            var9 = this.dir;
        } else {
            var var20: Float = this.cx + this.xr;
            var9 = ((inf.cx + inf.xr) * 24.0 < var20 * 24.0 ? -1 : 1);
        }
        var propsBump: Float = cast(inf5.props.bump, Float);
        var var31: Float = var9 * propsBump;
        var var32: Float = (a.isSuccess() ? 1.0 : 0.6);
        inf.bump(var31 * var32, 0.2, null);
        return;
    };
        var inf6: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("ccCharge2");
        var atk6: tool.skill.OldMobSkill = super.createOldMobSkill(inf6);
        atk6.addFrontRect(cast(inf6.props.distance, Float), 1.5, null, null, null);
        atk6.dynOnChargeStart = () -> {
        this.spr.get_anim().play(inf6.chargeAnim, null, null).loop(null);
        atk6.playChargeSfx(null, null, false, 0.0, null);
        return;
    };
        atk6.dynOnAttackAnim = () -> {
        this._level.fx.playDynamicAtlasAnim(this.sbFx, DynamicLoadAtlas.FxHandOfTheKing, "kingsGuardianFxAtkB", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, false, 90, 1.0, atk6.getCastSpeed());
        this.spr.get_anim().play(inf6.execAnim, null, null);
        atk6.playReleaseSfx(null, null, false, 0.0, null);
        return;
    };
        atk6.dynOnChargeComplete = (__anon_29605).bind(__ClosureCtx_14927.Ctx(this, inf6, atk6));
        atk6.dynOnTouchEntity = (inf) -> {
        var var9: Int;
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMobAndHit(this, inf6.power, null, inf);
        if (inf == null) {
            var9 = this.dir;
        } else {
            var var20: Float = this.cx + this.xr;
            var9 = ((inf.cx + inf.xr) * 24.0 < var20 * 24.0 ? -1 : 1);
        }
        var propsBump: Float = cast(inf6.props.bump, Float);
        var var31: Float = var9 * propsBump;
        var var32: Float = (a.isSuccess() ? 1.0 : 0.6);
        inf.bump(var31 * var32, 0.2, null);
        return;
    };
        var inf7: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("ccCharge3");
        var atk7: tool.skill.OldMobSkill = super.createOldMobSkill(inf7);
        atk7.addFrontRect(cast(inf7.props.distance, Float), 2.0, null, null, null);
        atk7.dynOnChargeStart = () -> {
        this.spr.get_anim().play(inf7.chargeAnim, null, null).loop(null);
        atk7.playChargeSfx(null, null, false, 0.0, null);
        this.lookAt(this.aTarget);
        return;
    };
        atk7.dynOnAttackAnim = () -> {
        this._level.fx.playDynamicAtlasAnim(this.sbFx, DynamicLoadAtlas.FxHandOfTheKing, "kingsGuardianFxAtkC", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, false, 90, 1.0, atk7.getCastSpeed());
        this.spr.get_anim().play(inf7.execAnim, null, null);
        atk7.playReleaseSfx(null, null, false, 0.0, null);
        return;
    };
        atk7.dynOnChargeComplete = () -> {
        this.pushScarf(-this.dir * 2);
        this.bump(this.dir * cast(inf7.props.move, Float), 0.0, true);
        this.resetAction();
        return;
    };
        atk7.dynOnTouchEntity = (inf) -> {
        var var9: Int;
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMobAndHit(this, inf7.power, null, inf);
        if (inf == null) {
            var9 = this.dir;
        } else {
            var var20: Float = this.cx + this.xr;
            var9 = ((inf.cx + inf.xr) * 24.0 < var20 * 24.0 ? -1 : 1);
        }
        var propsBump: Float = cast(inf7.props.bump, Float);
        var var31: Float = var9 * propsBump;
        var var32: Float = (a.isSuccess() ? 1.0 : 0.6);
        inf.bump(var31 * var32, 0.2, null);
        return;
    };
        var inf8: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("globalStomp");
        var atk8: tool.skill.OldMobSkill = super.createOldMobSkill(inf8);
        atk8.dynOnChargeStart = () -> {
        this.spr.get_anim().play(inf8.chargeAnim, null, null).loop(null);
        atk8.playChargeSfx(null, null, false, 0.0, null);
        this.lookAt(this.aTarget);
        this._level.fx.chargeStarFree((this.cx + this.xr) * 24.0 - this.dir * 38, (this.cy + this.yr) * 24.0 - this.hei * 0.5 - 16.0, inf8.charge, 16754176);
        this.setAffectS(5, inf8.charge * 0.9, 0.0, null);
        this.disableRepellingForS(inf8.charge * 0.9, true);
        return;
    };
        atk8.dynOnAttackAnim = () -> {
        this._level.fx.playDynamicAtlasAnim(this.sbFx, DynamicLoadAtlas.FxHandOfTheKing, "kingsGuardianFxStomp", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, false, 1);
        this.spr.get_anim().play(inf8.execAnim, null, null).stopOnLastFrame();
        atk8.playReleaseSfx(null, null, false, 0.0, null);
        this._level.viewport.bumpAng(1.57, cast 4);
        this._level.viewport.shakeS(0.0, 0.5, 1.0);
        return;
    };
        atk8.dynOnCharging = function(r: Float) {
        var var10: Bool;
        var var35: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var51: Bool;
        var cx1: Int;
        var cdInst2: tool.Cooldown.CdInst;
        if (r <= 0.6) {
            var arg0Cd: tool.Cooldown = this.cd;
            var var32: Float = 0.09 * this.cd.baseFps;
            if (arg0Cd.fastCheck.exists(1847590912)) {
                var10 = true;
            } else {
                var35 = Math.ffloor(var32 * 1000.0) / 1000.0;
                get2 = arg0Cd.fastCheck.get(1847590912);
                if (get2 == null || var35 >= get2.frames || !false) {
                    if (var35 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            arg0Cd.cdList.remove(get2);
                            get2.frames = 0.0;
                            arg0Cd.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var35;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(1847590912, var35);
                            arg0Cd.fastCheck.set(1847590912, cdInst);
                            arg0Cd.cdList.push(cdInst);
                        }
                    }
                }
                var10 = false;
            }
            var51 = !var10;
        } else {
            var51 = false;
        }
        if (var51) {
            var arg0PlayZone: Platform = this.playZone;
            var cx: { function hasNext(): Bool; function next(): Int; } = new IntIterator(arg0PlayZone.left, arg0PlayZone.left + arg0PlayZone.wid - 1 + 1);
            while (cx.hasNext()) {
                cx1 = cx.next();
                this._level.fx.khRaiseStonesAt((cx1 + 0.5) * 24.0, (this.playZone.walkY + 1) * 24, 10197186, 5840463);
            }
        }
        if (r <= 0.55 && !this.cd.fastCheck.exists(1849688064)) {
            var var26: Null<Float> = 0.1;
            var var27: Null<Float> = 0.2;
            if (var27 == null) {
                var27 = 0.1;
            }
            if (var26 == null) {
                var26 = 0.35;
            }
            this._level.fx.customMask((r >= 0.4 ? 16762368 : 14688031), cast(var26, Float), 0.04, cast(var27, Float), cast(var27, Float) * 1.5, null);
            var arg0Cd2: tool.Cooldown = this.cd;
            var var105: Float = Math.ffloor((0.15 + Math.random() * 0.1) * this.cd.baseFps * 1000.0) / 1000.0;
            var get3: tool.Cooldown.CdInst = arg0Cd2.fastCheck.get(1849688064);
            if (get3 == null || var105 >= get3.frames || !false) {
                if (var105 <= 0.0 && get3 != null) {
                    if (get3 != null) {
                        arg0Cd2.cdList.remove(get3);
                        get3.frames = 0.0;
                        arg0Cd2.fastCheck.remove(get3.k);
                    }
                } else {
                    if (get3 != null) {
                        get3.frames = var105;
                    } else {
                        cdInst2 = new tool.Cooldown.CdInst(1849688064, var105);
                        arg0Cd2.fastCheck.set(1849688064, cdInst2);
                        arg0Cd2.cdList.push(cdInst2);
                    }
                }
            }
        }
    };
        atk8.dynOnChargeComplete = () -> {
        this.pushScarf(-this.dir * 2);
        this.globalStomp(inf8, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.cx, this.cy);
        this.resetAction();
        return;
    };
        var inf9: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("shieldCharge");
        var atk9: tool.skill.OldMobSkill = super.createOldMobSkill(inf9);
        a = new tool.Area(24 * (cast(inf9.props.range, Int) : Int), cast 72);
        a.setRelativePos(this, a.widPx * 0.5 + cast(inf9.props.distance, Float) * 24.0, 12.0);
        atk9.areas.push(a);
        atk9.dynOnCharging = (_arg) -> this.lookAtDelayed(this.aTarget);
        atk9.dynOnChargeStart = () -> {
        this.pushScarf(-this.dir);
        if (this.delayedVolte != null) {
            this.onDelayedVolteCancel();
            this.delayedVolte = null;
        }
        this.lookAt(this.aTarget);
        this.spr.get_anim().play(inf9.chargeAnim, null, null).loop(null);
        atk9.playChargeSfx(null, null, false, 0.0, null);
        var var43: Int = Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0);
        this.setAffectS(96, 0.2, var43, null);
        return;
    };
        atk9.dynOnCharging = function(r: Float) {
        var var16: Bool;
        var cdInst: tool.Cooldown.CdInst;
        this.setAffectS(96, 0.1, Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0), null);
        var arg0Cd: tool.Cooldown = this.cd;
        var var34: Float = 0.03 * this.cd.baseFps;
        if (arg0Cd.fastCheck.exists(1851785216)) {
            var16 = true;
        } else {
            var var38: Float = Math.ffloor(var34 * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = arg0Cd.fastCheck.get(1851785216);
            if (get2 == null || var38 >= get2.frames || !false) {
                if (var38 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        arg0Cd.cdList.remove(get2);
                        get2.frames = 0.0;
                        arg0Cd.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var38;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(1851785216, var38);
                        arg0Cd.fastCheck.set(1851785216, cdInst);
                        arg0Cd.cdList.push(cdInst);
                    }
                }
            }
            var16 = false;
        }
        if (!var16) {
            this._level.fx.electricCharge((this.cx + this.xr) * 24.0 + this.dir * 24, (this.cy + this.yr) * 24.0 - this.hei * 0.5 + 10.0, 15373589, r);
        }
    };
        atk9.dynOnAttackAnim = () -> {
        this.spr.get_anim().stopWithStateAnims();
        atk9.playReleaseSfx(null, null, false, 0.0, null);
        return;
    };
        atk9.dynOnChargeComplete = function() {
        var cdInst: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var var68: Float;
        this.shieldChargeCpt = (this.combatPhase >= 2 ? 2 : 1);
        var arg0Cd: tool.Cooldown = this.cd;
        var var20: Float = Math.ffloor(3.0 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = arg0Cd.fastCheck.get(134217728);
        if (get2 == null || var20 >= get2.frames || !false) {
            if (var20 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    arg0Cd.cdList.remove(get2);
                    get2.frames = 0.0;
                    arg0Cd.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var20;
                } else {
                    cdInst = new tool.Cooldown.CdInst(134217728, var20);
                    arg0Cd.fastCheck.set(134217728, cdInst);
                    arg0Cd.cdList.push(cdInst);
                }
            }
        }
        var arg0Cd2: tool.Cooldown = this.cd;
        var var43: Float = Math.ffloor(0.9 * this.cd.baseFps * 1000.0) / 1000.0;
        var get3: tool.Cooldown.CdInst = arg0Cd2.fastCheck.get(1853882368);
        if (get3 == null || var43 >= get3.frames || !false) {
            if (var43 <= 0.0 && get3 != null) {
                if (get3 != null) {
                    arg0Cd2.cdList.remove(get3);
                    get3.frames = 0.0;
                    arg0Cd2.fastCheck.remove(get3.k);
                }
            } else {
                if (get3 != null) {
                    get3.frames = var43;
                } else {
                    cdInst2 = new tool.Cooldown.CdInst(1853882368, var43);
                    arg0Cd2.fastCheck.set(1853882368, cdInst2);
                    arg0Cd2.cdList.push(cdInst2);
                }
            }
        }
        var get4: tool.Cooldown.CdInst = this.cd.fastCheck.get(134217728);
        if (get4 == null) {
            var68 = 0.0;
        } else {
            var68 = get4.frames;
        }
        this.lockAiS(var68 / this.cd.baseFps);
        this.removeAllAffects(15);
    };
        var inf10: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("parry");
        var s: OldSkill = super.createOldSkill(inf10.id, null);
        s.setTimers(inf10.charge, inf10.coolDown, null);
        s.dynOnExecute = (inf) -> {
        var cdInst: tool.Cooldown.CdInst;
        if (this.delayedVolte != null) {
            this.onDelayedVolteCancel();
            this.delayedVolte = null;
        }
        this.lockAiS(cast(inf10.props.duration, Float));
        var propsDuration: Null<Float> = inf10.props.duration;
        var var41: Int = Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0);
        this.setAffectS(96, cast(propsDuration, Float), var41, null);
        var cd2: tool.Cooldown = this.cd;
        var var54: Float = Math.ffloor(cast(inf10.props.duration, Float) * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1843396608);
        if (get2 == null || var54 >= get2.frames || !false) {
            if (var54 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var54;
                } else {
                    cdInst = new tool.Cooldown.CdInst(1843396608, var54);
                    cd2.fastCheck.set(1843396608, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        return;
    };
        var tPoint: tool.FPoint = new tool.FPoint(0.0, 0.0);
        var tLocked: Array<Dynamic> = [false];
        var inf11: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("grenade");
        var atk10: tool.skill.OldMobSkill = super.createOldMobSkill(inf11);
        var lastGrenFx: Array<HParticle> = ([] : Array<HParticle>);
        atk10.lockControlsAfterUseS = 0.0;
        atk10.canUse = function(): Bool {
        var var2: LevelMap;
        var var23: LevelMap;
        var arg0Cx: Int;
        var var25: Int;
        var arg0Yr: Float;
        var var8: LevelMap;
        var var48: LevelMap;
        var arg0Cx2: Int;
        var arg0Cy: Int;
        var var59: Int;
        if (this._level != null) {
            if (this._level == null) {
                var2 = null;
            } else {
                var2 = this._level.map;
            }
            if (var2 != null) {
                if (this._level == null) {
                    var23 = null;
                } else {
                    var23 = this._level.map;
                }
                arg0Cx = this.cx;
                var25 = this.cy + 1;
                if (arg0Cx < 0 || arg0Cx >= var23.wid || var25 < 0 || var25 >= var23.hei || var23.collisions[arg0Cx + var25 * var23.wid] & 1 != 0) {
                    arg0Yr = this.yr;
                    if (this._level == null) {
                        var8 = null;
                    } else {
                        var8 = this._level.map;
                    }
                    if (arg0Yr >= var8.getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                        return true;
                    }
                }
                if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                    if (this._level == null) {
                        var48 = null;
                    } else {
                        var48 = this._level.map;
                    }
                } else {
                    return false;
                }
                arg0Cx2 = this.cx;
                arg0Cy = this.cy;
                if (arg0Cx2 >= 0 && arg0Cx2 < var48.wid && arg0Cy >= 0 && arg0Cy < var48.hei) {
                    var59 = var48.collisions[arg0Cx2 + arg0Cy * var48.wid];
                } else {
                    return false;
                }
                return var59 & 512 != 0;
            }
        }
        return false;
    };
        atk10.dynOnChargeStart = () -> {
        this.spr.get_anim().play(inf11.chargeAnim, null, null).loop(null);
        var var8: Array<Dynamic> = tLocked;
        var8[0] = false;
        var aTarget2: Entity = this.aTarget;
        var aTarget3: Entity = this.aTarget;
        tPoint.x = (aTarget2.cx + aTarget2.xr) * 24.0;
        tPoint.y = (aTarget3.cy + aTarget3.yr) * 24.0 - aTarget3.hei * 0.5;
        atk10.playChargeSfx(null, null, false, 0.0, null);
        return;
    };
        atk10.dynOnAttackAnim = () -> {
        var playDynamicAtlasAnim2: HParticle = this._level.fx.playDynamicAtlasAnim(this.sbFx, DynamicLoadAtlas.FxHandOfTheKing, "kingsGuardianFxThrow", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, false, 90, 1.0, atk10.getCastSpeed());
        var var21: Array<HParticle> = lastGrenFx;
        var21[0] = playDynamicAtlasAnim2;
        this.spr.get_anim().play(inf11.execAnim, null, null);
        atk10.playReleaseSfx(null, null, false, 0.0, null);
        return;
    };
        atk10.dynOnCharging = (__anon_29625).bind(__ClosureCtx_14941.Ctx(this, tPoint, tLocked, lastGrenFx), _);
        atk10.dynOnAnnounce = () -> {
        var var1: Array<Dynamic> = tLocked;
        var1[0] = true;
        var var21: Int = ((tPoint.x < (this.cx + this.xr) * 24.0 ? -1 : 1) >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var21) {
            this.onDirChange(var21);
        }
        this.dir = var21;
        return;
    };
        atk10.dynOnExecute = (__anon_29627).bind(__ClosureCtx_14947.Ctx(this, tPoint, inf11, atk10, lastGrenFx), _);
        var inf12: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("castMegaBomb");
        var atk11: tool.skill.OldMobSkill = super.createOldMobSkill(inf12);
        atk11.canUse = () -> !this.bossRushModifiers.hasShockers || (pr.Level.inlineL41(this._level.entitiesByClass, 15555) : Array<Dynamic>).length > 1;
        atk11.dynNeedFacing = () -> false;
        atk11.dynOnChargeStart = () -> {
        var loop2: AnimManager = this.spr.get_anim().play(inf12.chargeAnim, null, null).loop(null);
        if (!loop2.destroyed && loop2.stack.length > 0) {
            loop2.stack[loop2.stack.length - 1].speed = cast(inf12.chargeAnimSpd, Float);
        }
        atk11.playChargeSfx(null, null, false, 0.0, null);
        return;
    };
        atk11.dynOnAttackAnim = () -> this.spr.get_anim().play(inf12.execAnim, null, null);
        atk11.dynOnExecute = (inf) -> {
        var n: Null<Int>;
        var var95: en.mob.boss.KingsHand;
        var playZone2: Platform;
        var var98: Float;
        var var99: en.mob.boss.KingsHand;
        var playZone3: Platform;
        var tx: Float;
        var bossRushModifiers3: { var chargeChainAttack: Bool; var enabled: Bool; var hasShockers: Bool; var stompChain: Int; var stompChainNumber: Int; var tougherElitePhase: Bool; };
        var shoker: en.mob.Shocker;
        var b: en.inter.KingsHandBomb;
        atk11.playReleaseSfx(null, null, false, 0.0, null);
        this._level.viewport.bumpAng(1.57, cast 2);
        var var57: Int = -this.dir;
        var var60: Float = 1.0 + Math.random();
        this.pushScarf(var57 * var60);
        var var17: Array<Marker> = ([] : Array<Marker>);
        for (var25 in this.bossRoom.getMarkersOfType("CustomSpot")) {
            if (var25.customId == "topSpawn") {
                var17.push(var25);
            }
        }
        var var71: Marker = var17[0];
        var71.cx + this.bossRoom.x;
        var var83: Int = var71.cy + this.bossRoom.y;
        hxbit.Serializer.SEQ << 24;
        hxbit.Serializer.UID++;
        var width2: Int = var71.width;
        var height2: Int = var71.height;
        var bossRushModifiers2: { var chargeChainAttack: Bool; var enabled: Bool; var hasShockers: Bool; var stompChain: Int; var stompChainNumber: Int; var tougherElitePhase: Bool; } = this.bossRushModifiers;
        if (bossRushModifiers2.hasShockers) {
            n = (cast(inf12.props.count, Int) : Int) - 1;
        } else {
            n = inf12.props.count;
        }
        for (i in 0...cast(n, Int)) {
            var95 = this;
            playZone2 = var95.playZone;
            var98 = var95.playZone.left + 5;
            var99 = this;
            playZone3 = var99.playZone;
            tx = var98 + (var99.playZone.wid - 10 - 1) * i / (cast(n, Int) - 1) + Std.random(6) * (Std.random(2) * 2 - 1);
            bossRushModifiers3 = this.bossRushModifiers;
            if (bossRushModifiers3.hasShockers) {
                shoker = new en.mob.Shocker(this._level, Std.int(tx), var83, Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0), this.trueLifeTier);
                shoker.init();
                shoker.setAffectS(63, 99999.0, 0.0, null);
                shoker.gravity /= 2.0;
            } else {
                b = new en.inter.KingsHandBomb(this._level, Std.int(tx), var83, inf12);
                b.init();
                b.onBombLand = () -> {
        this._level.fx.landDirt((b.cx + b.xr) * 24.0, (b.cy + b.yr) * 24.0);
        this._level.lAudio.playEventAt(hxd.Res.load(inf12.sfxHit).toSound(), (b.cx + b.xr) * 24.0, (b.cy + b.yr) * 24.0 - b.hei * 0.5, null, null, null);
        return;
        };
                b.onTrigger = () -> {
        var e: tool.Team.TeamIterator;
        var e1: Entity;
        var var62: Float;
        var var70: Float;
        var var82: Float;
        var var88: Float;
        var var96: Float;
        var var22: Bool;
        var var110: Int;
        var var116: Float;
        var r: Float = inf12.radius * 24.0;
        this._level.fx.khBombExplosion((b.cx + b.xr) * 24.0, (b.cy + b.yr) * 24.0 - b.hei * 0.5, r, 14700575);
        if (this._team == null) {
            e = null;
        } else {
            var var56: tool.Team = this._team;
            e = var56.opponentsIterator.reset(var56);
        }
        while (e.hasNext()) {
            e1 = e.next();
            if (e1.canBeHitBy(b)) {
                if (e1 == null) {
                    var62 = 99999.0;
                } else {
                    var70 = (b.cx + b.xr) * 24.0;
                    var82 = (b.cy + b.yr) * 24.0 - b.hei * 0.5;
                    var88 = (e1.cx + e1.xr) * 24.0;
                    var96 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5;
                    var62 = (var70 - var88) * (var70 - var88) + (var82 - var96) * (var82 - var96);
                }
                var22 = var62 <= r * r;
            } else {
                var22 = false;
            }
            if (var22) {
                var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf12.props.power2, null);
                a.addTag(9);
                a.carrier = b;
                tool.atk.AttackUtils.hit(a, e1);
                if (a.isSuccess()) {
                    if (e1 == null) {
                        var110 = b.dir;
                    } else {
                        var116 = b.cx + b.xr;
                        var110 = ((e1.cx + e1.xr) * 24.0 < var116 * 24.0 ? -1 : 1);
                    }
                    e1.bump(var110 * 0.3, -0.2, null);
                }
            }
        }
        this._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/env/explode.wav", hxd.res.Sound) : hxd.res.Sound), (b.cx + b.xr) * 24.0, (b.cy + b.yr) * 24.0 - b.hei * 0.5, null, null, null);
        return;
        };
            }
        }
        this.resetAction();
        return;
    };
        var inf13: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("castElites");
        s = super.createOldSkill(inf13.id, null);
        s.setTimers(inf13.charge, inf13.coolDown, inf13.lockAiAfter);
        s.dynOnChargeStart = () -> {
        this.hasGravity = false;
        this.forceIntoPlayZone(1);
        var var29: Int = -this.dir;
        var var31: Float = 0.7 + Math.random() * 0.30000000000000004;
        this.pushScarf(var29 * var31);
        this.spr.get_anim().play(inf13.chargeAnim, null, null).loop(null);
        var playZone2: Platform = this.playZone;
        var var45: Float = playZone2.left + playZone2.wid * 0.5;
        var var50: Int = ((this.cx < Std.int(var45) ? 1 : -1) >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var50) {
            this.onDirChange(var50);
        }
        this.dir = var50;
        this.setAffectS(5, inf13.charge + 1.0, 0.0, null);
        Audio.ME.playUIEvent(hxd.Res.load(inf13.sfxCharge).toSound(), null);
        return;
    };
        s.dynOnCharging = function(r: Float) {
        var var10: Bool;
        var cdInst: tool.Cooldown.CdInst;
        var var19: LevelMap;
        var var24: Bool;
        var cdInst2: tool.Cooldown.CdInst;
        var arg0Cd: tool.Cooldown = this.cd;
        var var32: Float = 0.06 * this.cd.baseFps;
        if (arg0Cd.fastCheck.exists(1858076672)) {
            var10 = true;
        } else {
            var var35: Float = Math.ffloor(var32 * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = arg0Cd.fastCheck.get(1858076672);
            if (get2 == null || var35 >= get2.frames || !false) {
                if (var35 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        arg0Cd.cdList.remove(get2);
                        get2.frames = 0.0;
                        arg0Cd.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var35;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(1858076672, var35);
                        arg0Cd.fastCheck.set(1858076672, cdInst);
                        arg0Cd.cdList.push(cdInst);
                    }
                }
            }
            var10 = false;
        }
        if (!var10) {
            var fx2: Fx = this._level.fx;
            var var54: Float = this.cx + this.xr;
            if (this._level == null) {
                var19 = null;
            } else {
                var19 = this._level.map;
            }
            fx2.khRaiseStones(this, var54 * 24.0, (var19.getGroundY(this.cx, this.cy) + 1) * 24, 150.0, 10197186);
        }
        this.dy = 0.3 * (this.playZone.walkY - 8.5 - this.cy) / 24.0;
        var arg0Cd2: tool.Cooldown = this.cd;
        var var85: Float = (0.06 + Math.random() * 0.09) * this.cd.baseFps;
        if (arg0Cd2.fastCheck.exists(1860173824)) {
            var24 = true;
        } else {
            var var93: Float = Math.ffloor(var85 * 1000.0) / 1000.0;
            var get3: tool.Cooldown.CdInst = arg0Cd2.fastCheck.get(1860173824);
            if (get3 == null || var93 >= get3.frames || !false) {
                if (var93 <= 0.0 && get3 != null) {
                    if (get3 != null) {
                        arg0Cd2.cdList.remove(get3);
                        get3.frames = 0.0;
                        arg0Cd2.fastCheck.remove(get3.k);
                    }
                } else {
                    if (get3 != null) {
                        get3.frames = var93;
                    } else {
                        cdInst2 = new tool.Cooldown.CdInst(1860173824, var93);
                        arg0Cd2.fastCheck.set(1860173824, cdInst2);
                        arg0Cd2.cdList.push(cdInst2);
                    }
                }
            }
            var24 = false;
        }
        if (!var24) {
            var fx3: Fx = this._level.fx;
            var var25: Null<Float> = 0.05 + Math.random() * 0.05;
            var var26: Null<Float> = 0.1;
            if (var26 == null) {
                var26 = 0.1;
            }
            if (var25 == null) {
                var25 = 0.35;
            }
            fx3.customMask(6858958, cast(var25, Float), 0.04, cast(var26, Float), cast(var26, Float) * 1.5, null);
        }
        this._level.viewport.shakeS(0.3, 0.3, 0.4);
    };
        s.dynOnExecute = (inf) -> {
        var var53: Float;
        var cdInst: tool.Cooldown.CdInst;
        Audio.ME.playUIEvent(hxd.Res.load(inf13.sfxRelease).toSound(), null);
        var var35: Null<Float> = 0.35;
        var var12: Null<Float> = 0.4;
        if (var12 == null) {
            var12 = 0.1;
        }
        if (var35 == null) {
            var35 = 0.35;
        }
        this._level.fx.customMask(6858958, cast(var35, Float), 0.04, cast(var12, Float), cast(var12, Float) * 1.5, null);
        en.loot.Ammo.dropFromEntity(this, null, null);
        this.setTopFloorState(true);
        this.createAllies();
        this.setAction(en.mob.boss.KHAction.KH_OutOfCombat);
        var cd2: tool.Cooldown = this.cd;
        var combatPhase2: Int = this.combatPhase;
        if (combatPhase2 == 1) {
            var53 = cast(inf13.props.duration, Float);
        } else {
            var53 = cast(inf13.props.duration2, Float);
        }
        var var64: Float = Math.ffloor(var53 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1862270976);
        if (get2 == null || var64 >= get2.frames || !false) {
            if (var64 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var64;
                } else {
                    cdInst = new tool.Cooldown.CdInst(1862270976, var64);
                    cd2.fastCheck.set(1862270976, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        return;
    };
    }

    public function globalStomp(inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }, footX: Float, footY: Float, cx: Int, cy: Int): Void {
        var var17: LevelMap;
        var var48: LevelMap;
        var var22: LevelMap;
        var var26: Bool;
        var var89: LevelMap;
        var var107: Bool;
        var var109: LevelMap;
        var var129: Bool;
        var xsLength: Int;
        this._level.fx.khStompCore(footX, footY, 5840463, 16711680);
        this._level.viewport.bumpAng(-1.57, cast 8);
        this._level.viewport.shakeS(0.2, 2.0, 2.5);
        var x: Int = cx;
        if (this._level == null) {
            var17 = null;
        } else {
            var17 = this._level.map;
        }
        var y: Int = var17.getGroundY(cx, cy);
        while (true) {
            if (this._level == null) {
                var48 = null;
            } else {
                var48 = this._level.map;
            }
            if (!(x - 1 < 0 || x - 1 >= var48.wid || y < 0 || y >= var48.hei || var48.collisions[x - 1 + y * var48.wid] & 1 != 0)) {
                if (this._level == null) {
                    var22 = null;
                } else {
                    var22 = this._level.map;
                }
                var var66: Int = x - 1;
                if (var66 >= 0 && var66 < var22.wid && y + 1 >= 0 && y + 1 < var22.hei) {
                    var26 = var22.collisions[var66 + (y + 1) * var22.wid] & 1 != 0;
                } else {
                    var26 = true;
                }
            } else {
                var26 = false;
            }
            if (!var26) {
                break;
            }
            x--;
        }
        var xs: Array<Float> = ([] : Array<Float>);
        while (true) {
            if (this._level == null) {
                var89 = null;
            } else {
                var89 = this._level.map;
            }
            if (x >= 0 && x < var89.wid && y >= 0 && y < var89.hei) {
                var107 = var89.collisions[x + y * var89.wid] & 1 != 0;
            } else {
                var107 = true;
            }
            if (!var107) {
                if (this._level == null) {
                    var109 = null;
                } else {
                    var109 = this._level.map;
                }
                var129 = x < 0 || x >= var109.wid || y + 1 < 0 || y + 1 >= var109.hei || var109.collisions[x + (y + 1) * var109.wid] & 1 != 0;
            } else {
                var129 = false;
            }
            if (!var129) {
                break;
            }
            if (x % 2 == 0) {
                xs.push(x + 0.5);
            }
            x++;
        }
        var propsCount: Null<Int> = inf.props.count;
        for (j in 0...cast(propsCount, Int)) {
            Lib.shuffleArray((cast xs : Array<Dynamic>), Std.random);
            xsLength = xs.length;
            for (i in 0...xsLength) {
                this.delayer.addS(null, () -> this.stompHit(inf, xs[i], y), j * cast(inf.props.duration, Float) * 0.8 + cast(inf.props.duration, Float) * i / (xs.length - 1));
            }
        }
    }

    public function createAllies(): Void {
        var bcActivated: Int = this._level.game.user.br_numActivated();
        var rlist: RandList = new RandList(null, cast null);
        if (this.bossRushModifiers.tougherElitePhase) {
            rlist.add("Lancer", 10);
            rlist.add("ClusterGrenader", 10);
            if (bcActivated >= 1) {
                rlist.add("KunaiMaster", 10);
            }
        } else {
            rlist.add("Mage360", 10);
            rlist.add("Grenader", 10);
            rlist.add("AxeThrower", 1);
        }
        this.createAlly(rlist.draw(null), "topSpawn", true);
        rlist = new RandList(null, cast null);
        if (this.bossRushModifiers.tougherElitePhase) {
            rlist.add("Lancer", 5);
            rlist.add("KingsFinger", 10);
            if (this._level.game.user.br_numActivated() >= 5) {
                rlist.add("Arbiter", 2);
            }
        } else {
            rlist.add("Zombie", 10);
            rlist.add("Scorpio", 10);
            rlist.add("Worm", 5);
        }
        this.createAlly(rlist.draw(null), "topSpawn", null);
        if (this.combatPhase == 0 && !this.bossRushModifiers.tougherElitePhase) {
            rlist = new RandList(null, cast null);
            rlist.add("Zombie", 10);
            rlist.add("Worm", 5);
            this.createAlly(rlist.draw(null), "bottomSpawn", null);
            var rlist1: RandList = new RandList(null, cast null);
            rlist1.add("Zombie", 10);
            rlist1.add("Worm", 5);
            this.createAlly(rlist1.draw(null), "bottomSpawn", null);
            var rlist11: RandList = new RandList(null, cast null);
            rlist11.add("Zombie", 10);
            rlist11.add("Worm", 5);
            this.createAlly(rlist11.draw(null), "bottomSpawn", null);
        } else {
            rlist = new RandList(null, cast null);
            if (this.bossRushModifiers.tougherElitePhase) {
                rlist.add("Lancer", 5);
                rlist.add("KingsFinger", 5);
                rlist.add("CastleKnight", 1);
            } else {
                rlist.add("Zombie", 10);
                rlist.add("Worm", 10);
                rlist.add("Comboter", 2);
                rlist.add("Spinner", 2);
            }
            this.createAlly(rlist.draw(null), "bottomSpawn", true);
            rlist = new RandList(null, cast null);
            if (this.bossRushModifiers.tougherElitePhase) {
                rlist.add("Lancer", 5);
                rlist.add("KingsFinger", 5);
                rlist.add("CastleKnight", 1);
                rlist.add("Comboter", 10);
                if (this._level.game.user.br_numActivated() >= 1) {
                    rlist.add("KunaiMaster", 10);
                }
            } else {
                rlist.add("Archer", 10);
            }
            this.createAlly(rlist.draw(null), "bottomSpawn", null);
        }
    }

    public override function onReload(): Void {
        var var5: Array<Marker>;
        var var31: Marker;
        var var44: Int;
        var var47: Int;
        var width2: Int;
        var height2: Int;
        var var20: LevelMap;
        super.onReload();
        if (this.action == en.mob.boss.KHAction.KH_NextPhase) {
            if (this.playZone == null) {
                var5 = ([] : Array<Marker>);
                for (var14 in this.bossRoom.getMarkersOfType("CustomSpot")) {
                    if (var14.customId == "playZone") {
                        var5.push(var14);
                    }
                }
                var31 = var5[0];
                hxbit.Serializer.SEQ << 24;
                hxbit.Serializer.UID++;
                var44 = var31.cx + this.bossRoom.x;
                var47 = var31.cy + this.bossRoom.y;
                width2 = var31.width;
                height2 = var31.height;
                if (this._level == null) {
                    var20 = null;
                } else {
                    var20 = this._level.map;
                }
                this.playZone = new Platform(var20, var44, var47, width2);
            }
            super.getOldSkill("castElites").prepare(null);
        }
    }

    public override function get_shootX(): Float {
        return (this.cx + this.xr) * 24.0 + this.dir * 24;
    }

    public override function get_shootY(): Float {
        return (this.cy + this.yr) * 24.0 - this.hei * 0.5 - 48.0;
    }

    public override function get_headX(): Float {
        if (this.headPoint == null) {
            return super.get_headX();
        }
        return this.headPoint.x;
    }

    public override function get_headY(): Float {
        if (this.headPoint == null) {
            return super.get_headY();
        }
        return this.headPoint.y;
    }

    public function delayedHit(atk: tool.skill.OldMobSkill, area: tool.Area, onTouch: ((Entity) -> Void), sec: Float): Void {
        this.delayer.addS(null, (__anon_29641).bind(__ClosureCtx_14956.Ctx(area, onTouch, this)), sec);
    }

    public function pushScarf(pow_: Float): Void {
        this.scarf.push(pow_ * 2.0);
    }

    public override function dispose(): Void {
        super.dispose();
        this.scarf.dispose();
        this.scarf = null;
    }

    public function createAlly(k: String, markerId: String, elite: Null<Bool> = false): en.Mob {
        var var96: tool.DecisionHelper.DecisionElement;
        var var109: Int;
        var var39: LevelMap;
        var cx2: Int;
        var cy2: Int;
        var var121: Int;
        var var127: Int;
        var var129: LevelMap;
        var eCx: Int;
        var eCy: Int;
        var var141: Int;
        var var42: Bool;
        var dhElementsCount2: Int;
        var var167: Float;
        var var170: tool.DecisionHelper.DecisionElement;
        var var35: Float;
        var var178: LevelMap;
        var var7: Array<Marker> = ([] : Array<Marker>);
        for (var17 in this.bossRoom.getMarkersOfType("CustomSpot")) {
            if (var17.customId == markerId) {
                var7.push(var17);
            }
        }
        var var57: Marker = var7[0];
        hxbit.Serializer.SEQ << 24;
        hxbit.Serializer.UID++;
        var var70: Int = var57.cx + this.bossRoom.x;
        var var73: Int = var57.cy + this.bossRoom.y;
        var width2: Int = var57.width;
        var height2: Int = var57.height;
        var xs: Array<Int> = ([] : Array<Int>);
        var var80: Int = var70 + width2 - 1 + 1;
        for (cx in var70...var80) {
            xs.push(cx);
        }
        var dh: tool.DecisionHelper = new tool.DecisionHelper((cast xs : Array<Dynamic>));
        var dhElementsCount: Int = dh.elementsCount;
        for (var83 in 0...dhElementsCount) {
            if (!dh.all[var83].out) {
                cast(dh.all[var83].item, Int);
                var96 = dh.all[var83];
                var96.score += Std.random(4);
            }
        }
        for (e in this._team.members) {
            if (e != this) {
                if (this._level == null) {
                    var109 = -1;
                } else {
                    if (this._level == null) {
                        var39 = null;
                    } else {
                        var39 = this._level.map;
                    }
                    cx2 = this.cx;
                    cy2 = this.cy;
                    if (cx2 >= 0 && cx2 < var39.wid && cy2 >= 0 && cy2 < var39.hei) {
                        var121 = var39.cellToRoom[cx2 + cy2 * var39.wid];
                    } else {
                        var121 = -1;
                    }
                    var109 = var121;
                }
                if (e._level == null) {
                    var127 = -1;
                } else {
                    if (e._level == null) {
                        var129 = null;
                    } else {
                        var129 = e._level.map;
                    }
                    eCx = e.cx;
                    eCy = e.cy;
                    if (eCx >= 0 && eCx < var129.wid && eCy >= 0 && eCy < var129.hei) {
                        var141 = var129.cellToRoom[eCx + eCy * var129.wid];
                    } else {
                        var141 = -1;
                    }
                    var127 = var141;
                }
                var42 = var109 == var127;
            } else {
                var42 = false;
            }
            if (var42 && e.cy >= var73 && var73 + height2 - 1 >= e.cy) {
                dhElementsCount2 = dh.elementsCount;
                for (var152 in 0...dhElementsCount2) {
                    if (!dh.all[var152].out) {
                        var167 = (cast(dh.all[var152].item, Int) : Int) - (e.cx : Int);
                        var170 = dh.all[var152];
                        var35 = var170.score;
                        var35 = var170.score + ((var167 < 0.0 ? -var167 : var167) <= 4.0 ? -5.0 : 0.0);
                        var170.score = var35;
                    }
                }
            }
        }
        var x: Null<Int> = dh.getBest();
        var var176: pr.Level = this._level;
        var var177: Int = cast(x, Int);
        if (this._level == null) {
            var178 = null;
        } else {
            var178 = this._level.map;
        }
        var e1: en.Mob = en.Mob.create(k, var176, var177, var73, var178.mobDmgTier);
        e1.setAffectS(35, 99999.0, 0.0, null);
        e1.setAffectS(63, 3.0, 0.0, null);
        e1.setNemesisTarget(this.aTarget);
        var i: Int = 0;
        var countAffect2: Int = super.countAffect(115);
        while (i < countAffect2) {
            i++;
            e1.setAffectS(115, 99999.0, cast 0, null);
        }
        e1.reveal();
        if (cast(elite, Bool)) {
            e1.setElite(true);
            e1.setAffectS(28, 1.0, 0.0, null);
            e1.lockAiS(3.0);
        } else {
            e1.setAffectS(28, 1.0, 0.0, null);
            e1.lockAiS(1.5);
        }
        return e1;
    }

    public override function queueAttack(a: tool.skill.OldMobSkill, requiresTarget: Bool, data: Null<Int>): Void {
        var cdInst: tool.Cooldown.CdInst;
        super.queueAttack(a, requiresTarget, data);
        var cd2: tool.Cooldown = this.cd;
        var var21: Float = Math.ffloor(99.0 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(327155712);
        if (get2 == null || var21 >= get2.frames || !false) {
            if (var21 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var21;
                } else {
                    cdInst = new tool.Cooldown.CdInst(327155712, var21);
                    cd2.fastCheck.set(327155712, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
    }

    public override function applyAttackResult(a: tool.atk.AttackData): Void {
        super.applyAttackResult(a);
        if (a.hitResult == HitResult.Block) {
            this._level.fx.hkBlockedAttack(this, 24.0, 3764934);
        }
    }

    public function forceIntoPlayZone(padding: Null<Int> = 0): Void {
        var cx2: Int = this.cx;
        if (cx2 < this.playZone.left + cast(padding, Int)) {
            this.cx = this.playZone.left + cast(padding, Int);
            this.xr = 0.8;
        }
        var playZone3: Platform = this.playZone;
        if (playZone3.left + playZone3.wid - 1 - cast(padding, Int) < this.cx) {
            var playZone2: Platform = this.playZone;
            this.cx = playZone2.left + playZone2.wid - 1 - cast(padding, Int);
            this.xr = 0.2;
        }
        var cy2: Int = this.cy;
        if (this.playZone.walkY < cy2) {
            this.cy = this.playZone.walkY;
            this.yr = 1.0;
        }
    }

    public override function tryToPreventDeath(a: tool.atk.AttackData, prevLife: Float): Bool {
        var var31: Int;
        super.tryToPreventDeath(a, prevLife);
        this.life = 1;
        this._level.viewport.track(this, null);
        super.setAffectS(5, 99999.0, 0.0, null);
        super.lockAiS(99999.0);
        super.interruptSkills();
        super.cancelVelocities();
        this.secureEnvironment();
        this.forceIntoPlayZone(null);
        var gameHero3: Entity = this._level.game.hero;
        var gameHero4: en.Hero = this._level.game.hero;
        if (gameHero3 == null) {
            var31 = this.dir;
        } else {
            var31 = ((gameHero3.cx + gameHero3.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
        }
        gameHero4.bump(var31 * 0.7, -0.15, null);
        var gc: GameCinematic = new GameCinematic();
        var unlockHeadItems: (Void -> Void) = (__anon_29642).bind(__ClosureCtx_14963.Ctx(a, this));
        en.loot.Ammo.dropFromEntity(this, null, null);
        gc.cm.__beginNewQueue();
        gc.cm.__add(() -> Boot.ME.slowMo(1.5, 0.6, true, null), 0, null);
        gc.cm.__add(() -> this.spr.get_anim().play("lethalHit", null, null).stopOnLastFrame(), 0, null);
        gc.cm.__add(function() {
        var var29: Int;
        var gameHero: en.Hero = this._level.game.hero;
        var fx2: Fx = this._level.fx;
        var var20: Float = (this.cx + this.xr) * 24.0 + this.dir * 3;
        var var28: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        if (gameHero == null) {
            var29 = this.dir;
        } else {
            var29 = ((gameHero.cx + gameHero.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
        }
        fx2.bloodHitFree(var20, var28, -var29);
    }, 0, null);
        gc.cm.__add(function() {
        var var8: Int;
        var fx2: Fx = this._level.fx;
        var headX: Float = this.get_headX();
        var headY: Float = this.get_headY();
        var gameHero: en.Hero = this._level.game.hero;
        if (gameHero == null) {
            var8 = this.dir;
        } else {
            var8 = ((gameHero.cx + gameHero.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
        }
        fx2.bloodHitFree(headX, headY, -var8);
    }, 0, null);
        gc.cm.__add(function() {
        var var2: Null<Float> = 0.35;
        var var4: Null<Float> = 0.6;
        if (var4 == null) {
            var4 = 0.1;
        }
        if (var2 == null) {
            var2 = 0.35;
        }
        this._level.fx.customMask(11865614, cast(var2, Float), 0.04, cast(var4, Float), cast(var4, Float) * 1.5, null);
    }, 0, null);
        gc.cm.__add((__anon_29649).bind(__ClosureCtx_14965.Ctx(gc, this)), 0, null);
        gc.cm.__add(__anon_29651, 2900, null);
        gc.cm.__add(() -> this._level.viewport.bumpAng(-1.57, cast 2), 0, null);
        gc.cm.__add(() -> this._level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/enm/stomp_char2.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null), 0, null);
        gc.cm.__add(() -> this._level.fx.khDeathLand((this.cx + this.xr) * 24.0 + this.dir * 12, (this.cy + this.yr) * 24.0), 0, null);
        gc.cm.__add(() -> this._level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_hand_bigjump.wav", hxd.res.Sound) : hxd.res.Sound), 0.7, null, null), 0, null);
        gc.cm.__add(__anon_29656, 100, null);
        gc.cm.__add(function() {
        var var7: (Void -> Float);
        var var9: ((Float) -> Void);
        var viewport2: Viewport = this._level.viewport;
        var tw2: Tweenie = viewport2.tw;
        var var6: (Void -> Dynamic) = () -> viewport2.zoom;
        if (var6 == null) {
            var7 = null;
        } else {
            var7 = () -> cast(var6(), Float);
        }
        var var8: ((Dynamic) -> Void) = (__anon_29659).bind(viewport2, _);
        var9 = var8;
        tw2.create_(var7, var9, null, 1.4, null, cast 3000).update(viewport2.updateSizes);
    }, 0, null);
        gc.cm.__add(() -> this._level.viewport.bumpAng(-1.57, cast 1), 0, null);
        gc.cm.__add(() -> this._level.fx.khDeathCharge((this.cx + this.xr) * 24.0 + this.dir * 12, (this.cy + this.yr) * 24.0, 3.0), 0, null);
        gc.cm.__add(() -> this._level.viewport.shakeS(0.2, 0.2, 7.0), 0, null);
        gc.cm.__add(__anon_29663, 3000, null);
        gc.cm.__add(() -> this._level.game.hero.spr.get_anim().play("crouch", null, null).stopOnLastFrame(), 0, null);
        gc.cm.__add(() -> this._level.game.delayer.addS(null, () -> this._level.game.hero.spr.get_anim().stopWithStateAnims(), 0.75), 0, null);
        gc.cm.__add(() -> this._level.game.hero.lockControlsS(1.0), 0, null);
        gc.cm.__add(function() {
        var var7: Int;
        var gameHero: Entity = this._level.game.hero;
        var gameHero2: en.Hero = this._level.game.hero;
        if (gameHero == null) {
            var7 = this.dir;
        } else {
            var7 = ((gameHero.cx + gameHero.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
        }
        gameHero2.bump(var7 * 0.7, 0.0, null);
    }, 0, null);
        gc.cm.__add(function() {
        var var7: (Void -> Float);
        var var9: ((Float) -> Void);
        var viewport2: Viewport = this._level.viewport;
        var tw2: Tweenie = viewport2.tw;
        var var6: (Void -> Dynamic) = () -> viewport2.zoom;
        if (var6 == null) {
            var7 = null;
        } else {
            var7 = () -> cast(var6(), Float);
        }
        var var8: ((Dynamic) -> Void) = (__anon_29671).bind(viewport2, _);
        var9 = var8;
        tw2.create_(var7, var9, null, 1.0, null, 60.0).update(viewport2.updateSizes);
    }, 0, null);
        gc.cm.__add(() -> this._level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/cine/king_shield_off.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null), 0, null);
        gc.cm.__add(() -> Boot.ME.slowMo(1.3, 0.6, true, null), 0, null);
        gc.cm.__add(function() {
        var var2: Null<Float> = 0.4;
        var var4: Null<Float> = 0.6;
        if (var4 == null) {
            var4 = 0.1;
        }
        if (var2 == null) {
            var2 = 0.35;
        }
        this._level.fx.customMask(15053824, cast(var2, Float), 0.04, cast(var4, Float), cast(var4, Float) * 1.5, null);
    }, 0, null);
        gc.cm.__add(() -> this._level.fx.khDeathExplosion((this.cx + this.xr) * 24.0 + this.dir * 12, (this.cy + this.yr) * 24.0), 0, null);
        gc.cm.__add(() -> this._level.viewport.shakeS(1.0, 1.0, 2.0), 0, null);
        gc.cm.__add(() -> this._level.viewport.track(this._level.game.hero, null), 0, null);
        gc.cm.__add(() -> this.kill(), 0, null);
        gc.cm.__add(() -> unlockHeadItems(), 0, null);
        gc.cm.__add(() -> gc.destroyed = true, 0, null);
        super.notifyHeroOfDeath();
        return true;
    }

    public function secureEnvironment(): Void {
        var var39: Int;
        var var13: LevelMap;
        var cx2: Int;
        var cy2: Int;
        var var48: Int;
        var var53: Int;
        var var55: LevelMap;
        var eCx: Int;
        var eCy: Int;
        var var67: Int;
        var var83: Int;
        var var85: LevelMap;
        var cx3: Int;
        var cy3: Int;
        var var98: Int;
        var var104: Int;
        var var106: LevelMap;
        var e1Cx: Int;
        var e1Cy: Int;
        var var119: Int;
        var var123: Int;
        var var145: Int;
        var var147: LevelMap;
        var cx4: Int;
        var cy4: Int;
        var var160: Int;
        var var166: Int;
        var var168: LevelMap;
        var e2Cx: Int;
        var e2Cy: Int;
        var var181: Int;
        this.setSideFloorState(true);
        this.setSpikesState(false);
        if (!this._level.game.isTraining()) {
            for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 47407) : Array<en.inter.ForceField>)) {
                if (this._level == null) {
                    var39 = -1;
                } else {
                    if (this._level == null) {
                        var13 = null;
                    } else {
                        var13 = this._level.map;
                    }
                    cx2 = this.cx;
                    cy2 = this.cy;
                    if (cx2 >= 0 && cx2 < var13.wid && cy2 >= 0 && cy2 < var13.hei) {
                        var48 = var13.cellToRoom[cx2 + cy2 * var13.wid];
                    } else {
                        var48 = -1;
                    }
                    var39 = var48;
                }
                if (e._level == null) {
                    var53 = -1;
                } else {
                    if (e._level == null) {
                        var55 = null;
                    } else {
                        var55 = e._level.map;
                    }
                    eCx = e.cx;
                    eCy = e.cy;
                    if (eCx >= 0 && eCx < var55.wid && eCy >= 0 && eCy < var55.hei) {
                        var67 = var55.cellToRoom[eCx + eCy * var55.wid];
                    } else {
                        var67 = -1;
                    }
                    var53 = var67;
                }
                if (var39 == var53) {
                    e.open();
                }
            }
            for (e1 in (cast pr.Level.inlineL41(this._level.entitiesByClass, 30847) : Array<en.inter.door.BossDoor>)) {
                if (this._level == null) {
                    var83 = -1;
                } else {
                    if (this._level == null) {
                        var85 = null;
                    } else {
                        var85 = this._level.map;
                    }
                    cx3 = this.cx;
                    cy3 = this.cy;
                    if (cx3 >= 0 && cx3 < var85.wid && cy3 >= 0 && cy3 < var85.hei) {
                        var98 = var85.cellToRoom[cx3 + cy3 * var85.wid];
                    } else {
                        var98 = -1;
                    }
                    var83 = var98;
                }
                if (e1._level == null) {
                    var104 = -1;
                } else {
                    if (e1._level == null) {
                        var106 = null;
                    } else {
                        var106 = e1._level.map;
                    }
                    e1Cx = e1.cx;
                    e1Cy = e1.cy;
                    if (e1Cx >= 0 && e1Cx < var106.wid && e1Cy >= 0 && e1Cy < var106.hei) {
                        var119 = var106.cellToRoom[e1Cx + e1Cy * var106.wid];
                    } else {
                        var119 = -1;
                    }
                    var104 = var119;
                }
                if (var83 == var104) {
                    if (e1 == null) {
                        var123 = this.dir;
                    } else {
                        var123 = ((e1.cx + e1.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                    }
                    e1.open(var123, null, null);
                }
            }
        }
        for (e2 in (cast pr.Level.inlineL41(this._level.entitiesByClass, 32068) : Array<en.Mob>)) {
            if (this._level == null) {
                var145 = -1;
            } else {
                if (this._level == null) {
                    var147 = null;
                } else {
                    var147 = this._level.map;
                }
                cx4 = this.cx;
                cy4 = this.cy;
                if (cx4 >= 0 && cx4 < var147.wid && cy4 >= 0 && cy4 < var147.hei) {
                    var160 = var147.cellToRoom[cx4 + cy4 * var147.wid];
                } else {
                    var160 = -1;
                }
                var145 = var160;
            }
            if (e2._level == null) {
                var166 = -1;
            } else {
                if (e2._level == null) {
                    var168 = null;
                } else {
                    var168 = e2._level.map;
                }
                e2Cx = e2.cx;
                e2Cy = e2.cy;
                if (e2Cx >= 0 && e2Cx < var168.wid && e2Cy >= 0 && e2Cy < var168.hei) {
                    var181 = var168.cellToRoom[e2Cx + e2Cy * var168.wid];
                } else {
                    var181 = -1;
                }
                var166 = var181;
            }
            if (var145 == var166 && e2 != this) {
                e2.kill();
            }
        }
        for (e3 in (cast pr.Level.inlineL41(this._level.entitiesByClass, 46930) : Array<en.inter.KingsHandBomb>)) {
            e3.kill();
        }
        for (e4 in (cast pr.Level.inlineL41(this._level.entitiesByClass, 44356) : Array<en.gr.EnemyGrenade>)) {
            e4.kill();
        }
        for (e5 in (cast pr.Level.inlineL41(this._level.entitiesByClass, 63924) : Array<en.gr.BossGrenade>)) {
            e5.kill();
        }
        for (e6 in (cast pr.Level.inlineL41(this._level.entitiesByClass, 42100) : Array<en.gr.EnemyGrenadeSub>)) {
            e6.kill();
        }
    }

    public override function onDie(): Void {
        var var27: User;
        var var66: User;
        var spawnX: Int;
        var spawnY: Int;
        var gameHero: en.Hero;
        var var93: pr.Level;
        var var32: Int;
        if (this._level.game.isBossRush()) {
            this._level.game.bossRush.onBossDeath(this);
        }
        super.onDie();
        Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/gpfeedback/jingle_boss_win.wav", hxd.res.Sound) : hxd.res.Sound), null);
        this.secureEnvironment();
        if (!this._level.game.isTraining()) {
            super.giveAchievements();
        }
        this._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_hand_die.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, cast 1, null, null);
        this._level.game.hero.noDamageDuringBossBattle = null;
        if (!this._level.game.get_isInSubMode()) {
            if (this._level == null) {
                var27 = null;
            } else {
                var27 = this._level.game.user;
            }
            var br_numActivated2: Int = var27.br_numActivated();
            if (br_numActivated2 == 4) {
                if (this._level == null) {
                    var66 = null;
                } else {
                    var66 = this._level.game.user;
                }
                if (!var66.itemMeta.hasPermanentItem("BossRune5")) {
                    spawnX = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                    spawnY = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                    gameHero = this._level.game.hero;
                    var93 = this._level;
                    if (gameHero == null) {
                        var32 = this.dir;
                    } else {
                        var32 = ((gameHero.cx + gameHero.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                    }
                    (new en.inter.HotkBossCellNote(var93, spawnX, spawnY, var32)).init();
                }
            }
        }
    }

    public function setTopFloorState(walkable: Bool): Void {
        var var25: Int;
        var var12: LevelMap;
        var cx2: Int;
        var cy2: Int;
        var var34: Int;
        var var39: Int;
        var var41: LevelMap;
        var eCx: Int;
        var eCy: Int;
        var var53: Int;
        for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 4391) : Array<en.ltrap.TriggeredPF>)) {
            if (this._level == null) {
                var25 = -1;
            } else {
                if (this._level == null) {
                    var12 = null;
                } else {
                    var12 = this._level.map;
                }
                cx2 = this.cx;
                cy2 = this.cy;
                if (cx2 >= 0 && cx2 < var12.wid && cy2 >= 0 && cy2 < var12.hei) {
                    var34 = var12.cellToRoom[cx2 + cy2 * var12.wid];
                } else {
                    var34 = -1;
                }
                var25 = var34;
            }
            if (e._level == null) {
                var39 = -1;
            } else {
                if (e._level == null) {
                    var41 = null;
                } else {
                    var41 = e._level.map;
                }
                eCx = e.cx;
                eCy = e.cy;
                if (eCx >= 0 && eCx < var41.wid && eCy >= 0 && eCy < var41.hei) {
                    var53 = var41.cellToRoom[eCx + eCy * var41.wid];
                } else {
                    var53 = -1;
                }
                var39 = var53;
            }
            if (var25 == var39 && e.cy < this.playZone.walkY) {
                if (walkable) {
                    e.close();
                } else {
                    e.open();
                }
            }
        }
    }

    public function setSideFloorState(walkable: Bool): Void {
        var var25: Int;
        var var12: LevelMap;
        var cx2: Int;
        var cy2: Int;
        var var34: Int;
        var var39: Int;
        var var41: LevelMap;
        var eCx: Int;
        var eCy: Int;
        var var53: Int;
        for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 4391) : Array<en.ltrap.TriggeredPF>)) {
            if (this._level == null) {
                var25 = -1;
            } else {
                if (this._level == null) {
                    var12 = null;
                } else {
                    var12 = this._level.map;
                }
                cx2 = this.cx;
                cy2 = this.cy;
                if (cx2 >= 0 && cx2 < var12.wid && cy2 >= 0 && cy2 < var12.hei) {
                    var34 = var12.cellToRoom[cx2 + cy2 * var12.wid];
                } else {
                    var34 = -1;
                }
                var25 = var34;
            }
            if (e._level == null) {
                var39 = -1;
            } else {
                if (e._level == null) {
                    var41 = null;
                } else {
                    var41 = e._level.map;
                }
                eCx = e.cx;
                eCy = e.cy;
                if (eCx >= 0 && eCx < var41.wid && eCy >= 0 && eCy < var41.hei) {
                    var53 = var41.cellToRoom[eCx + eCy * var41.wid];
                } else {
                    var53 = -1;
                }
                var39 = var53;
            }
            if (var25 == var39 && e.cy >= this.playZone.walkY) {
                if (walkable) {
                    e.close();
                } else {
                    e.open();
                }
            }
        }
    }

    public function setSpikesState(out: Bool): Void {
        var var27: Int;
        var var12: LevelMap;
        var cx2: Int;
        var cy2: Int;
        var var36: Int;
        var var41: Int;
        var var43: LevelMap;
        var eCx: Int;
        var eCy: Int;
        var var55: Int;
        for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 38199) : Array<en.ltrap.TriggeredSpikes>)) {
            if (this._level == null) {
                var27 = -1;
            } else {
                if (this._level == null) {
                    var12 = null;
                } else {
                    var12 = this._level.map;
                }
                cx2 = this.cx;
                cy2 = this.cy;
                if (cx2 >= 0 && cx2 < var12.wid && cy2 >= 0 && cy2 < var12.hei) {
                    var36 = var12.cellToRoom[cx2 + cy2 * var12.wid];
                } else {
                    var36 = -1;
                }
                var27 = var36;
            }
            if (e._level == null) {
                var41 = -1;
            } else {
                if (e._level == null) {
                    var43 = null;
                } else {
                    var43 = e._level.map;
                }
                eCx = e.cx;
                eCy = e.cy;
                if (eCx >= 0 && eCx < var43.wid && eCy >= 0 && eCy < var43.hei) {
                    var55 = var43.cellToRoom[eCx + eCy * var43.wid];
                } else {
                    var55 = -1;
                }
                var41 = var55;
            }
            if (var27 == var41 && e.cy >= this.playZone.walkY) {
                if (out) {
                    e.goOut(false);
                } else {
                    e.goIn(false);
                }
            }
        }
    }

    public function grenadeTrack(tPoint: tool.FPoint): Void {
        var var38: Int;
        var aTarget2: Entity = this.aTarget;
        var tx: Float = (aTarget2.cx + aTarget2.xr) * 24.0 + Std.int(this.aTarget.dx * 24.0 * 20.0);
        var var27: Float = tx - (this.cx + this.xr) * 24.0;
        if ((var27 < 0.0 ? -var27 : var27) <= 48.0) {
            var aTarget3: Entity = this.aTarget;
            var var35: Float = this.cx + this.xr;
            if (aTarget3 == null) {
                var38 = this.dir;
            } else {
                var38 = ((aTarget3.cx + aTarget3.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
            }
            tx = var35 * 24.0 + var38 * 24 * 2;
        }
        var tPointX: Float = tPoint.x;
        var var58: Float = (tx - tPoint.x) * 0.4;
        tPoint.x = tPointX + var58;
    }

    public function grenadeExplosion(inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }, g: en.Grenade, feedBack: Float): Void {
        var e: tool.Team.TeamIterator;
        var e1: Entity;
        var var73: Float;
        var var79: Float;
        var var88: Float;
        var var94: Float;
        var var102: Float;
        var var28: Bool;
        var var112: Int;
        var var133: Float;
        var var46: String;
        var var41: Array<Float>;
        var var150: Float;
        var var159: Float;
        var var164: Float;
        var var177: Float;
        var var190: Float;
        var var208: Float;
        var var224: Float;
        var var232: Float;
        var var265: Float;
        var var267: Float;
        var var277: Float;
        var var290: Float;
        var var296: Float;
        var var298: Bool;
        var r: Float = inf.radius * 24.0;
        g._level.fx.deflagration((g.cx + g.xr) * 24.0, (g.cy + g.yr) * 24.0 - g.hei * 0.5, r, 16711680, 6041984);
        g._level.viewport.shakeS(feedBack, feedBack, 0.5 * feedBack);
        if (this._team == null) {
            e = null;
        } else {
            var var68: tool.Team = this._team;
            e = var68.opponentsIterator.reset(var68);
        }
        while (e.hasNext()) {
            e1 = e.next();
            if (e1.canBeHitBy(g)) {
                if (e1 == null) {
                    var73 = 99999.0;
                } else {
                    var79 = (g.cx + g.xr) * 24.0;
                    var88 = (g.cy + g.yr) * 24.0 - g.hei * 0.5;
                    var94 = (e1.cx + e1.xr) * 24.0;
                    var102 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5;
                    var73 = (var79 - var94) * (var79 - var94) + (var88 - var102) * (var88 - var102);
                }
                var28 = var73 <= r * r;
            } else {
                var28 = false;
            }
            if (var28) {
                var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf.power, null);
                a.addTag(9);
                a.carrier = g;
                tool.atk.AttackUtils.hit(a, e1);
                if (a.isSuccess()) {
                    if (e1 == null) {
                        var112 = g.dir;
                    } else {
                        var112 = ((e1.cx + e1.xr) * 24.0 < (g.cx + g.xr) * 24.0 ? -1 : 1);
                    }
                    e1.bump(var112 * 0.3, -0.2, null);
                }
            }
        }
        var infRadius: Float = inf.radius;
        var infPower: Dynamic = inf.power;
        if (infPower == null) {
            var133 = 0.0;
        } else {
            var typeof2: Type.ValueType = Type.typeof(infPower);
            switch (typeof2) {
                case TInt, TFloat:
                    var133 = cast(infPower, Float);
                case TBool:
                    var133 = (cast(infPower, Bool) == true ? 1.0 : 0.0);
                case TClass(var38):
                    if (var38 != hl.types.ArrayBase) {
                        if (var38 != String) {
                            var133 = 0.0;
                        } else {
                            if (infPower == null) {
                                var46 = null;
                            } else {
                                var46 = Std.string(infPower);
                            }
                            var133 = cast(Std.parseInt("0x" + var46.substr(1, 999)), Int);
                        }
                    } else {
                        var41 = infPower;
                        if (var41.length == 1) {
                            if (!false && !Cdb.NO_RANDOM) {
                                var150 = var41[0];
                                if (null == null) {
                                    var159 = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    var164 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var164;
                                    var159 = 0.9 + ((Std.int(var164) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                }
                                var177 = var150 * var159;
                                if (Type.typeof(var41[0]) == Type.ValueType.TInt) {
                                    var190 = Std.int((var177 > 0.0 ? var177 + 0.5 : (var177 < 0.0 ? var177 - 0.5 : 0.0)));
                                } else {
                                    var190 = var177;
                                }
                                var133 = var190;
                            } else {
                                var133 = var41[0];
                            }
                        } else {
                            if (false) {
                                var133 = (var41[0] + var41[1]) * 0.5;
                            } else {
                                if (null == null) {
                                    var208 = var41[0];
                                    var133 = var208 + Math.random() * (var41[1] - var208);
                                } else {
                                    var224 = var41[0];
                                    var232 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var232;
                                    var133 = var224 + ((Std.int(var232) & 1073741823) : Int) % 10007 / 10007.0 * (var41[1] - var224);
                                }
                            }
                        }
                    }
                default:
                    var133 = 0.0;
            }
        }
        if (!(0.0 >= var133) && g._level != null) {
            for (var21 in g._level.listCurrentQuadElements) {
                if (var21 == null) {
                    var265 = 99999.0;
                } else {
                    if (var21 == null) {
                        var267 = 99999.0;
                    } else {
                        var277 = g.cx + g.xr - (var21.cx + var21.xr);
                        var290 = g.cy + g.yr - 0.020833333333333332 * g.hei - (var21.cy + var21.yr - 0.020833333333333332 * var21.hei);
                        var267 = var277 * var277 + var290 * var290;
                    }
                    var265 = Math.sqrt(var267);
                }
                if (var265 < infRadius) {
                    var296 = var133 * g.getIntensityFromDist(var21, infRadius);
                    if (var296 <= 0.0) {
                        continue;
                    }
                    var298 = true;
                    if (g.parent != null) {
                        var298 = Std.is(g.parent, en.Hero);
                    }
                    if (var298) {
                        tool.atk.AttackUtils.createFromHeroAndHit(g.parent, var296, null, var21);
                    } else {
                        tool.atk.AttackUtils.createFromMobAndHit(g.parent, var296, null, var21);
                    }
                }
            }
        }
    }

    public override function behaviourAi(): Void {
        var doorSocle: en.active.EtheralDoorSocle;
        var var14: Bool;
        var var75: Bool;
        var var19: LevelMap;
        var var79: LevelMap;
        var cx2: Int;
        var var83: Int;
        var yr2: Float;
        var var22: LevelMap;
        var groundYr: Float;
        var var32: Bool;
        var var107: LevelMap;
        var var109: Int;
        var var110: Int;
        var var129: Float;
        var var130: Float;
        var var137: Float;
        var var150: Float;
        var var41: Bool;
        var dir2: Int;
        var var168: Int;
        var var182: Float;
        var var184: Float;
        var var194: Float;
        var var209: Float;
        var var51: Bool;
        var eDx: Float;
        var var52: Bool;
        if (this.nemesisTarget != null) {
            if (this.move.canGoto(this.nemesisTarget.cx, this.cy)) {
                super.setAttackTarget(this.nemesisTarget);
                this.move.goto(this.nemesisTarget.cx, this.cy);
            } else {
                if (this.aTarget == null || !this.move.goto(this.aTarget.cx, this.cy)) {
                    doorSocle = super.getNearestEtheralDoor();
                    if (doorSocle != null) {
                        super.setAttackTarget(doorSocle);
                        this.move.goto(doorSocle.cx, this.cy);
                    }
                }
            }
        }
        if (this.aTarget == null) {
            return;
        }
        this.chooseAction();
        if (this.queuedOldSkill == null) {
            this.doActionAi();
        }
        if (super.getOldSkill("parry").isReady()) {
            if (this.queuedOldSkill == null) {
                var14 = false;
            } else {
                var14 = null == null || this.queuedOldSkill.a == null;
            }
            var75 = !var14;
        } else {
            var75 = false;
        }
        if (var75 && this.action != en.mob.boss.KHAction.KH_OutOfCombat) {
            if (this._level != null) {
                if (this._level == null) {
                    var19 = null;
                } else {
                    var19 = this._level.map;
                }
                if (var19 != null) {
                    if (this._level == null) {
                        var79 = null;
                    } else {
                        var79 = this._level.map;
                    }
                    cx2 = this.cx;
                    var83 = this.cy + 1;
                    if (cx2 < 0 || cx2 >= var79.wid || var83 < 0 || var83 >= var79.hei || var79.collisions[cx2 + var83 * var79.wid] & 1 != 0) {
                        yr2 = this.yr;
                        if (this._level == null) {
                            var22 = null;
                        } else {
                            var22 = this._level.map;
                        }
                        groundYr = var22.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                        if (yr2 >= groundYr && this.dy == 0.0) {
                            var32 = true;
                        } else {
                            if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                if (this._level == null) {
                                    var107 = null;
                                } else {
                                    var107 = this._level.map;
                                }
                                var109 = this.cx;
                                var110 = this.cy;
                                var32 = var109 >= 0 && var109 < var107.wid && var110 >= 0 && var110 < var107.hei && var107.collisions[var109 + var110 * var107.wid] & 512 != 0;
                            } else {
                                var32 = false;
                            }
                        }
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var107 = null;
                            } else {
                                var107 = this._level.map;
                            }
                            var109 = this.cx;
                            var110 = this.cy;
                            var32 = var109 >= 0 && var109 < var107.wid && var110 >= 0 && var110 < var107.hei && var107.collisions[var109 + var110 * var107.wid] & 512 != 0;
                        } else {
                            var32 = false;
                        }
                    }
                } else {
                    var32 = false;
                }
            } else {
                var32 = false;
            }
        } else {
            var32 = false;
        }
        if (var32 && !super.aiLocked() && !super.isUnconscious()) {
            var aTarget2: Entity = this.aTarget;
            if (aTarget2 == null) {
                var129 = 99999.0;
            } else {
                if (aTarget2 == null) {
                    var130 = 99999.0;
                } else {
                    var137 = this.cx + this.xr - (aTarget2.cx + aTarget2.xr);
                    var150 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget2.cy + aTarget2.yr - 0.020833333333333332 * aTarget2.hei);
                    var130 = var137 * var137 + var150 * var150;
                }
                var129 = Math.sqrt(var130);
            }
            var41 = var129 >= cast(super.getOldSkillInfos("parry").props.distance, Float);
        } else {
            var41 = false;
        }
        if (var41) {
            for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 1428) : Array<en.Bullet>)) {
                if (e.life > 0 && !e.destroyed && e._team == this._level.teamHero) {
                    dir2 = this.dir;
                    if (e == null) {
                        var168 = this.dir;
                    } else {
                        var168 = ((e.cx + e.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                    }
                    if (dir2 == var168) {
                        if (e == null) {
                            var182 = 99999.0;
                        } else {
                            if (e == null) {
                                var184 = 99999.0;
                            } else {
                                var194 = this.cx + this.xr - (e.cx + e.xr);
                                var209 = this.cy + this.yr - 0.020833333333333332 * this.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                                var184 = var194 * var194 + var209 * var209;
                            }
                            var182 = Math.sqrt(var184);
                        }
                        var51 = var182 <= 3.0;
                    } else {
                        var51 = false;
                    }
                } else {
                    var51 = false;
                }
                if (var51) {
                    eDx = e.dx;
                    var52 = (eDx > 0.0 ? 1 : (eDx < 0.0 ? -1 : 0)) == ((this.cx + this.xr) * 24.0 < (e.cx + e.xr) * 24.0 ? -1 : 1);
                } else {
                    var52 = false;
                }
                if (var52) {
                    super.getOldSkill("parry").prepare(null);
                    break;
                }
            }
        }
    }

    public function chooseAction(force: Bool = false): Void {
        var rlist: RandList;
        var a: en.mob.boss.KHAction;
        if (!force && (this.action != en.mob.boss.KHAction.KH_Wait || this.curActionTimeF / 60.0 <= 1.4)) {
            return;
        }
        var combatPhase2: Int = this.combatPhase;
        switch (combatPhase2) {
            case 0:
                rlist = new RandList(null, cast null);
                rlist.add(en.mob.boss.KHAction.KH_HeavyCC, 50);
                rlist.add(en.mob.boss.KHAction.KH_ChargePush, 50);
                rlist.add(en.mob.boss.KHAction.KH_Grenade, 40);
                var var66: Int = 0;
                var lastActions3: Array<en.mob.boss.KHAction> = cast this.lastActions;
                while (true) {
                    if (var66 >= lastActions3.length) {
                        break;
                    }
                    a = lastActions3[var66];
                    var66++;
                    rlist.setProba(a, 0);
                }
                this.setAction(rlist.draw(null));
            case 1:
                rlist = new RandList(null, cast null);
                rlist.add(en.mob.boss.KHAction.KH_StompCC, 80);
                rlist.add(en.mob.boss.KHAction.KH_MegaBomb, 50);
                rlist.add(en.mob.boss.KHAction.KH_ChargeCC, 80);
                rlist.add(en.mob.boss.KHAction.KH_ChargePush, 50);
                rlist.add(en.mob.boss.KHAction.KH_Grenade, 30);
                var var99: Int = 0;
                var lastActions4: Array<en.mob.boss.KHAction> = cast this.lastActions;
                while (true) {
                    if (var99 >= lastActions4.length) {
                        break;
                    }
                    a = lastActions4[var99];
                    var99++;
                    rlist.setProba(a, 0);
                }
                this.setAction(rlist.draw(null));
            default:
                rlist = new RandList(null, cast null);
                rlist.add(en.mob.boss.KHAction.KH_StompCC, 60);
                rlist.add(en.mob.boss.KHAction.KH_MegaBomb, 90);
                rlist.add(en.mob.boss.KHAction.KH_ChargeCC, 60);
                rlist.add(en.mob.boss.KHAction.KH_ChargePush, 70);
                rlist.add(en.mob.boss.KHAction.KH_Grenade, 40);
                rlist.add(en.mob.boss.KHAction.KH_GlobalStomp, 70);
                var var45: Int = 0;
                var lastActions2: Array<en.mob.boss.KHAction> = cast this.lastActions;
                while (true) {
                    if (var45 >= lastActions2.length) {
                        break;
                    }
                    a = lastActions2[var45];
                    var45++;
                    rlist.setProba(a, 0);
                }
                this.setAction(rlist.draw(null));
        }
        var i: Int = this.lastActions.length - 1;
        while (i > 0) {
            this.lastActions[i] = this.lastActions[i - 1];
            i--;
        }
        this.lastActions[0] = this.action;
    }

    public function doActionAi(): Void {
        var aTarget2: Entity;
        var aTargetCx: Int;
        var var8: Int;
        var moveDestCX: Int;
        var oldSkill: OldSkill;
        var oldSkill2: OldSkill;
        var var96: Float;
        var var23: Bool;
        var playZone4: Platform;
        var var25: Bool;
        var var112: Float;
        var playZone5: Platform;
        var var28: Bool;
        var var130: Int;
        var var132: Int;
        var playZone6: Platform;
        var var140: Int;
        var aTarget3: Entity;
        var aTargetCx2: Int;
        var var155: Int;
        var oldSkill3: OldSkill;
        var oldSkill4: OldSkill;
        var var195: Float;
        var var198: Bool;
        var playZone7: Platform;
        var var207: Bool;
        var var215: Float;
        var playZone8: Platform;
        var var32: Bool;
        var var233: Int;
        var var236: Int;
        var playZone9: Platform;
        var var244: Int;
        var aTarget4: Entity;
        var aTargetCx3: Int;
        var var260: Int;
        var oldSkill5: OldSkill;
        var oldSkill6: OldSkill;
        var var300: Float;
        var var303: Bool;
        var playZone10: Platform;
        var var312: Bool;
        var aTarget5: Entity;
        var aTargetCx4: Int;
        var var323: Int;
        var oldSkill7: OldSkill;
        var oldSkill8: OldSkill;
        var var363: Float;
        var var366: Bool;
        var playZone11: Platform;
        var var375: Bool;
        var var383: Float;
        var playZone12: Platform;
        var var33: Bool;
        var var401: Int;
        var var404: Int;
        var playZone13: Platform;
        var var412: Int;
        var var35: LevelMap;
        var var426: LevelMap;
        var cx2: Int;
        var var431: Int;
        var yr2: Float;
        var var36: LevelMap;
        var groundYr: Float;
        var var476: Bool;
        var var458: LevelMap;
        var var460: Int;
        var var461: Int;
        var var487: Float;
        var var41: Float;
        var aTarget6: Entity;
        var var492: Float;
        var var496: Float;
        var var49: Float;
        var var47: Float;
        var oldSkill9: OldSkill;
        var var529: Float;
        var var539: Int;
        var var541: Int;
        var oldSkill10: OldSkill;
        var playZone14: Platform;
        var var570: Float;
        var playZone2: Platform;
        var var585: Int;
        var var587: Int;
        var oldSkill11: OldSkill;
        var var610: LevelMap;
        var var613: LevelMap;
        var cx3: Int;
        var var618: Int;
        var yr3: Float;
        var var638: LevelMap;
        var var670: Bool;
        var var650: LevelMap;
        var var652: Int;
        var var653: Int;
        var var675: Float;
        var var683: Bool;
        var oldSkill12: OldSkill;
        var playZone15: Platform;
        var var712: Bool;
        var var718: Int;
        var var721: Int;
        var playZone16: Platform;
        var var729: Int;
        var var743: LevelMap;
        var var746: LevelMap;
        var cx4: Int;
        var var751: Int;
        var yr4: Float;
        var var771: LevelMap;
        var var803: Bool;
        var var783: LevelMap;
        var var785: Int;
        var var786: Int;
        var oldSkill13: OldSkill;
        var var814: Bool;
        var oldSkill14: OldSkill;
        var playZone18: Platform;
        var var851: Int;
        var playZone3: Platform;
        var oldSkill15: OldSkill;
        var var881: LevelMap;
        var var884: LevelMap;
        var cx5: Int;
        var var889: Int;
        var yr5: Float;
        var var909: LevelMap;
        var var943: Bool;
        var var923: LevelMap;
        var var925: Int;
        var var926: Int;
        var e: en.Mob;
        var var959: Int;
        var var961: LevelMap;
        var cx6: Int;
        var cy2: Int;
        var wid2: Int;
        var var973: Int;
        var var979: Int;
        var var981: LevelMap;
        var eCx: Int;
        var eCy: Int;
        var wid3: Int;
        var var993: Int;
        var var2: Int = Type.enumIndex(this.action);
        switch (var2) {
            case 0:
                this.move.stop();
                super.lookAtDelayed(this.aTarget);
            case 1:
                if (super.lookAtDelayed(this.aTarget)) {
                    aTarget2 = this.aTarget;
                    aTargetCx = this.aTarget.cx;
                    if (aTarget2 == null) {
                        var8 = this.dir;
                    } else {
                        var8 = ((aTarget2.cx + aTarget2.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                    }
                    moveDestCX = aTargetCx - var8 * 3;
                    oldSkill = super.getOldSkill("ccHeavy1");
                    if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                        throw "Not a OldMobSkill: " + "ccHeavy1";
                    }
                    if (Std.downcast(oldSkill, tool.skill.OldMobSkill).getTouchingAreaFor(this.aTarget) != null) {
                        oldSkill2 = super.getOldSkill("ccHeavy1");
                        if (!Std.is(oldSkill2, tool.skill.OldMobSkill)) {
                            throw "Not a OldMobSkill: " + "ccHeavy1";
                        }
                        Std.downcast(oldSkill2, tool.skill.OldMobSkill).prepareOnOwnerTarget(null, null);
                    } else {
                        if (moveDestCX != this.cx) {
                            var96 = this.aTarget.cx - this.cx;
                            var23 = (var96 < 0.0 ? -var96 : var96) > 2.0;
                        } else {
                            var23 = false;
                        }
                        if (var23 && moveDestCX >= this.playZone.left) {
                            playZone4 = this.playZone;
                            var25 = moveDestCX <= playZone4.left + playZone4.wid - 1;
                        } else {
                            var25 = false;
                        }
                        if (var25) {
                            this.move.goto(moveDestCX, this.cy);
                        } else {
                            var112 = this.aTarget.cy - this.cy;
                            if ((var112 < 0.0 ? -var112 : var112) > 2.0 && this.playZone.left < this.cx) {
                                playZone5 = this.playZone;
                                var28 = this.cx < playZone5.left + playZone5.wid - 1;
                            } else {
                                var28 = false;
                            }
                            if (var28) {
                                if (this.dir > 0) {
                                    var130 = this.playZone.left - this.cx;
                                    var132 = (var130 < 0 ? -var130 : var130);
                                } else {
                                    playZone6 = this.playZone;
                                    var140 = playZone6.left + playZone6.wid - 1 - this.cx;
                                    var132 = (var140 < 0 ? -var140 : var140);
                                }
                                super.shortCautiousJump(-this.dir, (var132 > 7 ? 7 : var132), cast 2);
                            } else {
                                this.chooseAction(true);
                            }
                        }
                    }
                }
            case 2:
                if (super.lookAtDelayed(this.aTarget)) {
                    aTarget3 = this.aTarget;
                    aTargetCx2 = this.aTarget.cx;
                    if (aTarget3 == null) {
                        var155 = this.dir;
                    } else {
                        var155 = ((aTarget3.cx + aTarget3.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                    }
                    moveDestCX = aTargetCx2 - var155 * 3;
                    oldSkill3 = super.getOldSkill("ccCircle1");
                    if (!Std.is(oldSkill3, tool.skill.OldMobSkill)) {
                        throw "Not a OldMobSkill: " + "ccCircle1";
                    }
                    if (Std.downcast(oldSkill3, tool.skill.OldMobSkill).getTouchingAreaFor(this.aTarget) != null) {
                        oldSkill4 = super.getOldSkill("ccCircle1");
                        if (!Std.is(oldSkill4, tool.skill.OldMobSkill)) {
                            throw "Not a OldMobSkill: " + "ccCircle1";
                        }
                        Std.downcast(oldSkill4, tool.skill.OldMobSkill).prepareOnOwnerTarget(null, null);
                    } else {
                        if (moveDestCX != this.cx) {
                            var195 = this.aTarget.cx - this.cx;
                            var198 = (var195 < 0.0 ? -var195 : var195) > 2.0;
                        } else {
                            var198 = false;
                        }
                        if (var198 && moveDestCX >= this.playZone.left) {
                            playZone7 = this.playZone;
                            var207 = moveDestCX <= playZone7.left + playZone7.wid - 1;
                        } else {
                            var207 = false;
                        }
                        if (var207) {
                            this.move.goto(moveDestCX, this.cy);
                        } else {
                            var215 = this.aTarget.cy - this.cy;
                            if ((var215 < 0.0 ? -var215 : var215) > 2.0) {
                                if (this.playZone.left < this.cx) {
                                    playZone8 = this.playZone;
                                    var32 = this.cx < playZone8.left + playZone8.wid - 1;
                                } else {
                                    var32 = false;
                                }
                                if (var32) {
                                    if (this.dir > 0) {
                                        var233 = this.playZone.left - this.cx;
                                        var236 = (var233 < 0 ? -var233 : var233);
                                    } else {
                                        playZone9 = this.playZone;
                                        var244 = playZone9.left + playZone9.wid - 1 - this.cx;
                                        var236 = (var244 < 0 ? -var244 : var244);
                                    }
                                    super.shortCautiousJump(-this.dir, (var236 > 3 ? 3 : var236), cast 2);
                                }
                                this.setAction(en.mob.boss.KHAction.KH_HeavyCC);
                            }
                        }
                    }
                }
            case 3:
                if (super.lookAtDelayed(this.aTarget)) {
                    aTarget4 = this.aTarget;
                    aTargetCx3 = this.aTarget.cx;
                    if (aTarget4 == null) {
                        var260 = this.dir;
                    } else {
                        var260 = ((aTarget4.cx + aTarget4.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                    }
                    moveDestCX = aTargetCx3 - var260 * 3;
                    oldSkill5 = super.getOldSkill("ccStomp1");
                    if (!Std.is(oldSkill5, tool.skill.OldMobSkill)) {
                        throw "Not a OldMobSkill: " + "ccStomp1";
                    }
                    if (Std.downcast(oldSkill5, tool.skill.OldMobSkill).getTouchingAreaFor(this.aTarget) != null) {
                        oldSkill6 = super.getOldSkill("ccStomp1");
                        if (!Std.is(oldSkill6, tool.skill.OldMobSkill)) {
                            throw "Not a OldMobSkill: " + "ccStomp1";
                        }
                        Std.downcast(oldSkill6, tool.skill.OldMobSkill).prepareOnOwnerTarget(null, null);
                    } else {
                        if (moveDestCX != this.cx) {
                            var300 = this.aTarget.cx - this.cx;
                            var303 = (var300 < 0.0 ? -var300 : var300) > 2.0;
                        } else {
                            var303 = false;
                        }
                        if (var303 && moveDestCX >= this.playZone.left) {
                            playZone10 = this.playZone;
                            var312 = moveDestCX <= playZone10.left + playZone10.wid - 1;
                        } else {
                            var312 = false;
                        }
                        if (var312) {
                            this.move.goto(moveDestCX, this.cy);
                        } else {
                            this.chooseAction(true);
                        }
                    }
                }
            case 4:
                if (super.lookAtDelayed(this.aTarget)) {
                    aTarget5 = this.aTarget;
                    aTargetCx4 = this.aTarget.cx;
                    if (aTarget5 == null) {
                        var323 = this.dir;
                    } else {
                        var323 = ((aTarget5.cx + aTarget5.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                    }
                    moveDestCX = aTargetCx4 - var323 * 3;
                    oldSkill7 = super.getOldSkill("ccCharge1");
                    if (!Std.is(oldSkill7, tool.skill.OldMobSkill)) {
                        throw "Not a OldMobSkill: " + "ccCharge1";
                    }
                    if (Std.downcast(oldSkill7, tool.skill.OldMobSkill).getTouchingAreaFor(this.aTarget) != null) {
                        oldSkill8 = super.getOldSkill("ccCharge1");
                        if (!Std.is(oldSkill8, tool.skill.OldMobSkill)) {
                            throw "Not a OldMobSkill: " + "ccCharge1";
                        }
                        Std.downcast(oldSkill8, tool.skill.OldMobSkill).prepareOnOwnerTarget(null, null);
                    } else {
                        if (moveDestCX != this.cx) {
                            var363 = this.aTarget.cx - this.cx;
                            var366 = (var363 < 0.0 ? -var363 : var363) > 2.0;
                        } else {
                            var366 = false;
                        }
                        if (var366 && moveDestCX >= this.playZone.left) {
                            playZone11 = this.playZone;
                            var375 = moveDestCX <= playZone11.left + playZone11.wid - 1;
                        } else {
                            var375 = false;
                        }
                        if (var375) {
                            this.move.goto(moveDestCX, this.cy);
                        } else {
                            var383 = this.aTarget.cy - this.cy;
                            if ((var383 < 0.0 ? -var383 : var383) > 2.0) {
                                if (this.playZone.left < this.cx) {
                                    playZone12 = this.playZone;
                                    var33 = this.cx < playZone12.left + playZone12.wid - 1;
                                } else {
                                    var33 = false;
                                }
                                if (var33) {
                                    if (this.dir > 0) {
                                        var401 = this.playZone.left - this.cx;
                                        var404 = (var401 < 0 ? -var401 : var401);
                                    } else {
                                        playZone13 = this.playZone;
                                        var412 = playZone13.left + playZone13.wid - 1 - this.cx;
                                        var404 = (var412 < 0 ? -var412 : var412);
                                    }
                                    super.shortCautiousJump(-this.dir, (var404 > 3 ? 3 : var404), cast 2);
                                }
                                this.setAction(en.mob.boss.KHAction.KH_HeavyCC);
                            }
                        }
                    }
                }
            case 5:
                if (this._level != null) {
                    if (this._level == null) {
                        var35 = null;
                    } else {
                        var35 = this._level.map;
                    }
                    if (var35 != null) {
                        if (this._level == null) {
                            var426 = null;
                        } else {
                            var426 = this._level.map;
                        }
                        cx2 = this.cx;
                        var431 = this.cy + 1;
                        if (cx2 < 0 || cx2 >= var426.wid || var431 < 0 || var431 >= var426.hei || var426.collisions[cx2 + var431 * var426.wid] & 1 != 0) {
                            yr2 = this.yr;
                            if (this._level == null) {
                                var36 = null;
                            } else {
                                var36 = this._level.map;
                            }
                            groundYr = var36.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                            if (yr2 >= groundYr && this.dy == 0.0) {
                                var476 = true;
                            } else {
                                if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                    if (this._level == null) {
                                        var458 = null;
                                    } else {
                                        var458 = this._level.map;
                                    }
                                    var460 = this.cx;
                                    var461 = this.cy;
                                    var476 = var460 >= 0 && var460 < var458.wid && var461 >= 0 && var461 < var458.hei && var458.collisions[var460 + var461 * var458.wid] & 512 != 0;
                                } else {
                                    var476 = false;
                                }
                            }
                        } else {
                            if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                if (this._level == null) {
                                    var458 = null;
                                } else {
                                    var458 = this._level.map;
                                }
                                var460 = this.cx;
                                var461 = this.cy;
                                var476 = var460 >= 0 && var460 < var458.wid && var461 >= 0 && var461 < var458.hei && var458.collisions[var460 + var461 * var458.wid] & 512 != 0;
                            } else {
                                var476 = false;
                            }
                        }
                    } else {
                        var476 = false;
                    }
                } else {
                    var476 = false;
                }
                if (var476 && !super.hasSkillCharging()) {
                    if (this.affects[15].length <= 0) {
                        var487 = this.aTarget.cy - this.cy;
                        var41 = (var487 < 0.0 ? -var487 : var487);
                        if (var41 >= 3.0) {
                            this.setAction(en.mob.boss.KHAction.KH_HeavyCC);
                        } else {
                            aTarget6 = this.aTarget;
                            if (aTarget6 == null) {
                                var41 = 99999.0;
                            } else {
                                if (aTarget6 == null) {
                                    var492 = 99999.0;
                                } else {
                                    var496 = this.cx + this.xr - (aTarget6.cx + aTarget6.xr);
                                    var49 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget6.cy + aTarget6.yr - 0.020833333333333332 * aTarget6.hei);
                                    var492 = var496 * var496 + var49 * var49;
                                }
                                var41 = Math.sqrt(var492);
                            }
                            var47 = 6.0;
                            if (var41 >= 6.0) {
                                oldSkill9 = super.getOldSkill("shieldCharge");
                                if (!Std.is(oldSkill9, tool.skill.OldMobSkill)) {
                                    throw "Not a OldMobSkill: " + "shieldCharge";
                                }
                                Std.downcast(oldSkill9, tool.skill.OldMobSkill).prepareOnOwnerTarget(null, null);
                            } else {
                                if (this.cx < this.aTarget.cx) {
                                    var529 = this.cx - this.playZone.left;
                                    if ((var529 < 0.0 ? -var529 : var529) >= 4.0) {
                                        if (this.delayedVolte != null) {
                                            super.onDelayedVolteCancel();
                                            this.delayedVolte = null;
                                        }
                                        if (this.onDirChange != null && this.dir != 1) {
                                            this.onDirChange(1);
                                        }
                                        this.dir = 1;
                                        var539 = this.playZone.left - this.cx;
                                        var541 = (var539 < 0 ? -var539 : var539);
                                        super.shortCautiousJump(-this.dir, (var541 > 7 ? 7 : var541), cast 2);
                                    } else {
                                        oldSkill10 = super.getOldSkill("shieldCharge");
                                        if (!Std.is(oldSkill10, tool.skill.OldMobSkill)) {
                                            throw "Not a OldMobSkill: " + "shieldCharge";
                                        }
                                        Std.downcast(oldSkill10, tool.skill.OldMobSkill).prepareOnOwnerTarget(null, null);
                                    }
                                } else {
                                    playZone14 = this.playZone;
                                    var570 = this.cx - (playZone14.left + playZone14.wid - 1);
                                    if ((var570 < 0.0 ? -var570 : var570) >= 4.0) {
                                        if (this.delayedVolte != null) {
                                            super.onDelayedVolteCancel();
                                            this.delayedVolte = null;
                                        }
                                        if (this.onDirChange != null && this.dir != -1) {
                                            this.onDirChange(-1);
                                        }
                                        this.dir = -1;
                                        playZone2 = this.playZone;
                                        var585 = playZone2.left + playZone2.wid - 1 - this.cx;
                                        var587 = (var585 < 0 ? -var585 : var585);
                                        super.shortCautiousJump(-this.dir, (var587 > 7 ? 7 : var587), cast 2);
                                    } else {
                                        oldSkill11 = super.getOldSkill("shieldCharge");
                                        if (!Std.is(oldSkill11, tool.skill.OldMobSkill)) {
                                            throw "Not a OldMobSkill: " + "shieldCharge";
                                        }
                                        Std.downcast(oldSkill11, tool.skill.OldMobSkill).prepareOnOwnerTarget(null, null);
                                    }
                                }
                            }
                        }
                    }
                }
            case 6:
                if (this._level != null) {
                    if (this._level == null) {
                        var610 = null;
                    } else {
                        var610 = this._level.map;
                    }
                    if (var610 != null) {
                        if (this._level == null) {
                            var613 = null;
                        } else {
                            var613 = this._level.map;
                        }
                        cx3 = this.cx;
                        var618 = this.cy + 1;
                        if (cx3 < 0 || cx3 >= var613.wid || var618 < 0 || var618 >= var613.hei || var613.collisions[cx3 + var618 * var613.wid] & 1 != 0) {
                            yr3 = this.yr;
                            if (this._level == null) {
                                var638 = null;
                            } else {
                                var638 = this._level.map;
                            }
                            var41 = var638.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                            if (yr3 >= var41 && this.dy == 0.0) {
                                var670 = true;
                            } else {
                                if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                    if (this._level == null) {
                                        var650 = null;
                                    } else {
                                        var650 = this._level.map;
                                    }
                                    var652 = this.cx;
                                    var653 = this.cy;
                                    var670 = var652 >= 0 && var652 < var650.wid && var653 >= 0 && var653 < var650.hei && var650.collisions[var652 + var653 * var650.wid] & 512 != 0;
                                } else {
                                    var670 = false;
                                }
                            }
                        } else {
                            if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                if (this._level == null) {
                                    var650 = null;
                                } else {
                                    var650 = this._level.map;
                                }
                                var652 = this.cx;
                                var653 = this.cy;
                                var670 = var652 >= 0 && var652 < var650.wid && var653 >= 0 && var653 < var650.hei && var650.collisions[var652 + var653 * var650.wid] & 512 != 0;
                            } else {
                                var670 = false;
                            }
                        }
                    } else {
                        var670 = false;
                    }
                } else {
                    var670 = false;
                }
                if (var670) {
                    var675 = this.aTarget.cx - this.cx;
                    var47 = (var675 < 0.0 ? -var675 : var675);
                    if (!(2.0 < var47)) {
                        var47 = this.aTarget.cy - this.cy;
                        var683 = (var47 < 0.0 ? -var47 : var47) < 3.0;
                    } else {
                        var683 = true;
                    }
                } else {
                    var683 = false;
                }
                if (var683) {
                    oldSkill12 = super.getOldSkill("grenade");
                    if (!Std.is(oldSkill12, tool.skill.OldMobSkill)) {
                        throw "Not a OldMobSkill: " + "grenade";
                    }
                    Std.downcast(oldSkill12, tool.skill.OldMobSkill).prepareOnOwnerTarget(null, (cast(super.getOldSkillInfos("grenade").props.count, Int) : Int) - 1);
                } else {
                    if (this.playZone.left < this.cx) {
                        playZone15 = this.playZone;
                        var712 = this.cx < playZone15.left + playZone15.wid - 1;
                    } else {
                        var712 = false;
                    }
                    if (var712) {
                        if (this.dir > 0) {
                            var718 = this.playZone.left - this.cx;
                            var721 = (var718 < 0 ? -var718 : var718);
                        } else {
                            playZone16 = this.playZone;
                            var729 = playZone16.left + playZone16.wid - 1 - this.cx;
                            var721 = (var729 < 0 ? -var729 : var729);
                        }
                        super.shortCautiousJump(-this.dir, (var721 > 7 ? 7 : var721), cast 2);
                    } else {
                        this.chooseAction(true);
                    }
                }
            case 7:
                if (this._level != null) {
                    if (this._level == null) {
                        var743 = null;
                    } else {
                        var743 = this._level.map;
                    }
                    if (var743 != null) {
                        if (this._level == null) {
                            var746 = null;
                        } else {
                            var746 = this._level.map;
                        }
                        cx4 = this.cx;
                        var751 = this.cy + 1;
                        if (cx4 < 0 || cx4 >= var746.wid || var751 < 0 || var751 >= var746.hei || var746.collisions[cx4 + var751 * var746.wid] & 1 != 0) {
                            yr4 = this.yr;
                            if (this._level == null) {
                                var771 = null;
                            } else {
                                var771 = this._level.map;
                            }
                            var47 = var771.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                            if (yr4 >= var47 && this.dy == 0.0) {
                                var803 = true;
                            } else {
                                if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                    if (this._level == null) {
                                        var783 = null;
                                    } else {
                                        var783 = this._level.map;
                                    }
                                    var785 = this.cx;
                                    var786 = this.cy;
                                    var803 = var785 >= 0 && var785 < var783.wid && var786 >= 0 && var786 < var783.hei && var783.collisions[var785 + var786 * var783.wid] & 512 != 0;
                                } else {
                                    var803 = false;
                                }
                            }
                        } else {
                            if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                if (this._level == null) {
                                    var783 = null;
                                } else {
                                    var783 = this._level.map;
                                }
                                var785 = this.cx;
                                var786 = this.cy;
                                var803 = var785 >= 0 && var785 < var783.wid && var786 >= 0 && var786 < var783.hei && var783.collisions[var785 + var786 * var783.wid] & 512 != 0;
                            } else {
                                var803 = false;
                            }
                        }
                    } else {
                        var803 = false;
                    }
                } else {
                    var803 = false;
                }
                if (var803) {
                    oldSkill13 = super.getOldSkill("castMegaBomb");
                    if (!Std.is(oldSkill13, tool.skill.OldMobSkill)) {
                        throw "Not a OldMobSkill: " + "castMegaBomb";
                    }
                    var814 = Std.downcast(oldSkill13, tool.skill.OldMobSkill).canUse();
                } else {
                    var814 = false;
                }
                if (var814) {
                    oldSkill14 = super.getOldSkill("castMegaBomb");
                    if (!Std.is(oldSkill14, tool.skill.OldMobSkill)) {
                        throw "Not a OldMobSkill: " + "castMegaBomb";
                    }
                    Std.downcast(oldSkill14, tool.skill.OldMobSkill).prepareOnOwnerTarget(null, null);
                } else {
                    this.chooseAction(true);
                }
            case 8:
                var playZone17: Platform = this.playZone;
                var49 = this.cx - Std.int(playZone17.left + playZone17.wid * 0.5);
                if ((var49 < 0.0 ? -var49 : var49) >= 4.0) {
                    playZone18 = this.playZone;
                    var851 = Std.int(playZone18.left + playZone18.wid * 0.5);
                    playZone3 = this.playZone;
                    this.move.goto(var851 + 4 * (this.cx < Std.int(playZone3.left + playZone3.wid * 0.5) ? 1 : -1), this.cy);
                } else {
                    oldSkill15 = super.getOldSkill("globalStomp");
                    if (!Std.is(oldSkill15, tool.skill.OldMobSkill)) {
                        throw "Not a OldMobSkill: " + "globalStomp";
                    }
                    Std.downcast(oldSkill15, tool.skill.OldMobSkill).prepareOnOwnerTarget(null, null);
                }
            case 9:
                if (this._level != null) {
                    if (this._level == null) {
                        var881 = null;
                    } else {
                        var881 = this._level.map;
                    }
                    if (var881 != null) {
                        if (this._level == null) {
                            var884 = null;
                        } else {
                            var884 = this._level.map;
                        }
                        cx5 = this.cx;
                        var889 = this.cy + 1;
                        if (cx5 < 0 || cx5 >= var884.wid || var889 < 0 || var889 >= var884.hei || var884.collisions[cx5 + var889 * var884.wid] & 1 != 0) {
                            yr5 = this.yr;
                            if (this._level == null) {
                                var909 = null;
                            } else {
                                var909 = this._level.map;
                            }
                            var49 = var909.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                            if (yr5 >= var49 && this.dy == 0.0) {
                                var943 = true;
                            } else {
                                if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                    if (this._level == null) {
                                        var923 = null;
                                    } else {
                                        var923 = this._level.map;
                                    }
                                    var925 = this.cx;
                                    var926 = this.cy;
                                    var943 = var925 >= 0 && var925 < var923.wid && var926 >= 0 && var926 < var923.hei && var923.collisions[var925 + var926 * var923.wid] & 512 != 0;
                                } else {
                                    var943 = false;
                                }
                            }
                        } else {
                            if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                if (this._level == null) {
                                    var923 = null;
                                } else {
                                    var923 = this._level.map;
                                }
                                var925 = this.cx;
                                var926 = this.cy;
                                var943 = var925 >= 0 && var925 < var923.wid && var926 >= 0 && var926 < var923.hei && var923.collisions[var925 + var926 * var923.wid] & 512 != 0;
                            } else {
                                var943 = false;
                            }
                        }
                    } else {
                        var943 = false;
                    }
                } else {
                    var943 = false;
                }
                if (var943) {
                    super.getOldSkill("castElites").prepare(null);
                }
            case 10:
                var n: Int = 0;
                var var948: Int = 0;
                var var952: Array<en.Mob> = pr.Level.inlineL41(this._level.entitiesByClass, 32068);
                while (true) {
                    if (var948 >= var952.length) {
                        break;
                    }
                    e = var952[var948];
                    var948++;
                    if (this._level == null) {
                        var959 = -1;
                    } else {
                        if (this._level == null) {
                            var961 = null;
                        } else {
                            var961 = this._level.map;
                        }
                        cx6 = this.cx;
                        cy2 = this.cy;
                        if (cx6 >= 0 && cx6 < var961.wid && cy2 >= 0 && cy2 < var961.hei) {
                            wid2 = var961.wid;
                            var973 = var961.cellToRoom[cx6 + cy2 * var961.wid];
                        } else {
                            var973 = -1;
                        }
                        var959 = var973;
                    }
                    if (e._level == null) {
                        var979 = -1;
                    } else {
                        if (e._level == null) {
                            var981 = null;
                        } else {
                            var981 = e._level.map;
                        }
                        eCx = e.cx;
                        eCy = e.cy;
                        if (eCx >= 0 && eCx < var981.wid && eCy >= 0 && eCy < var981.hei) {
                            wid3 = var981.wid;
                            var993 = var981.cellToRoom[eCx + eCy * var981.wid];
                        } else {
                            var993 = -1;
                        }
                        var979 = var993;
                    }
                    if (var959 == var979 && e.elite && e.life > 0 && !e.destroyed) {
                        n++;
                    }
                }
                if (n == 0 || !this.cd.fastCheck.exists(1862270976)) {
                    this.onElitesDone();
                }
        }
    }

    public override function getAffectResist(a: Null<Int>): Float {
        if (this.life > 0 && !this.destroyed) {
            if (super.isChargingSkill("castElites") && (a == 23 || a == 8 || a == 9 || a == 10 || a == 15)) {
                return 1.0;
            }
            if (a == 15 && this.cd.fastCheck.exists(134217728) && !this.cd.fastCheck.exists(1853882368)) {
                return 1.0;
            }
            return super.getAffectResist(a);
        }
        return 1.0;
    }

    public function stompHit(inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }, scx: Float, scy: Int): Void {
        var e: tool.Team.TeamIterator;
        var e1: Entity;
        var e1Cd: tool.Cooldown;
        var var102: Float;
        var var36: Bool;
        var var108: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var124: Bool;
        var a: tool.atk.AttackData;
        var var131: Int;
        if (inf.props.distance != null) {
            var var7: Float = scx - this.stompStart;
            1.0 - (var7 < 0.0 ? -var7 : var7) / cast(inf.props.distance, Float);
        }
        this._level.fx.khStomp((scx + 0.5) * 24.0, (scy + 1) * 24, 5840463, 16204843, null, null);
        this._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/enm/stomp_char2.wav", hxd.res.Sound) : hxd.res.Sound), scx * 24.0, scy * 24, null, null, null);
        this._level.viewport.shakeS(0.0, 0.3, 1.0);
        if (this._team == null) {
            e = null;
        } else {
            var var74: tool.Team = this._team;
            e = var74.opponentsIterator.reset(var74);
        }
        while (e.hasNext()) {
            e1 = e.next();
            if (e1.life > 0 && !e1.destroyed && e1.canBeHitBy(this) && !(e1.cy + this.yr < scy)) {
                var var94: Float = (e1.cx + e1.xr) * 24.0 - scx * 24.0;
                if ((var94 < 0.0 ? -var94 : var94) <= 48.0) {
                    e1Cd = e1.cd;
                    var102 = cast(inf.props.effectCD, Float) * e1.cd.baseFps;
                    if (e1Cd.fastCheck.exists(1386217472)) {
                        var36 = true;
                    } else {
                        var108 = Math.ffloor(var102 * 1000.0) / 1000.0;
                        get2 = e1Cd.fastCheck.get(1386217472);
                        if (get2 == null || var108 >= get2.frames || !false) {
                            if (var108 <= 0.0 && get2 != null) {
                                if (get2 != null) {
                                    e1Cd.cdList.remove(get2);
                                    get2.frames = 0.0;
                                    e1Cd.fastCheck.remove(get2.k);
                                }
                            } else {
                                if (get2 != null) {
                                    get2.frames = var108;
                                } else {
                                    cdInst = new tool.Cooldown.CdInst(1386217472, var108);
                                    e1Cd.fastCheck.set(1386217472, cdInst);
                                    e1Cd.cdList.push(cdInst);
                                }
                            }
                        }
                        var36 = false;
                    }
                    var124 = !var36;
                } else {
                    var124 = false;
                }
                if (var124) {
                    a = tool.atk.AttackUtils.createFromMob(this, inf.power, null);
                    a.addTag(7);
                    a.addTag(9);
                    tool.atk.AttackUtils.hit(a, e1);
                    if (a.isSuccess()) {
                        if (e1 == null) {
                            var131 = this.dir;
                        } else {
                            var131 = ((e1.cx + e1.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                        }
                        e1.bump(var131 * cast(inf.props.bump, Float), 0.3, null);
                    }
                    if (Std.is(e1, en.Hero)) {
                        (cast e1 : en.Hero).cancelMainSkills(null);
                    }
                }
            }
        }
    }

    public override function onLand(floors: Float): Void {
        super.setAffectS(63, 99999.0, 0.0, null);
        super.onLand(floors);
        if (floors >= 0.2) {
            this._level.viewport.shakeS(0.5, 0.5, 0.5);
            this._level.viewport.bumpAng(1.57, cast 6);
        }
    }

    public override function beforeRender(): Void {
        super.beforeRender();
        var at: Array<Int> = (this.animationTracks.get(this.spr.groupName) : haxe.ds.StringMap<Dynamic>).get("Bip001 Head");
        var var26: Float = this.spr.x - this.spr.frameData.realWid * this.spr.pivot.centerFactorX * this.dir;
        var var30: Int = (at : tool.AnimationTrack.AnimationTrack).x(this.spr.frame) * this.dir;
        this.headPoint.x = var26 + var30;
        var var42: Float = this.spr.y - this.spr.frameData.realHei * this.spr.pivot.centerFactorY;
        var y2: Int = (at : tool.AnimationTrack.AnimationTrack).y(this.spr.frame);
        this.headPoint.y = var42 + y2;
    }

    public override function preUpdate(): Void {
        var var18: LevelMap;
        super.preUpdate();
        if (this.playZone == null) {
            var var3: Array<Marker> = ([] : Array<Marker>);
            for (var12 in this.bossRoom.getMarkersOfType("CustomSpot")) {
                if (var12.customId == "playZone") {
                    var3.push(var12);
                }
            }
            var var29: Marker = var3[0];
            hxbit.Serializer.SEQ << 24;
            hxbit.Serializer.UID++;
            var var42: Int = var29.cx + this.bossRoom.x;
            var var45: Int = var29.cy + this.bossRoom.y;
            var width2: Int = var29.width;
            var height2: Int = var29.height;
            if (this._level == null) {
                var18 = null;
            } else {
                var18 = this._level.map;
            }
            this.playZone = new Platform(var18, var42, var45, width2);
        }
        if (this.aTarget == null) {
            super.setNemesisTarget(this._level.game.hero);
        }
    }

    public override function postUpdate(): Void {
        var var19: Bool;
        var var70: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var88: Bool;
        var var123: Bool;
        var var128: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst3: tool.Cooldown.CdInst;
        var var148: Bool;
        var var162: Bool;
        var var167: Float;
        var get4: tool.Cooldown.CdInst;
        var cdInst4: tool.Cooldown.CdInst;
        var var187: Bool;
        var var200: Float;
        var var205: Bool;
        var var212: Float;
        var var29: Bool;
        var var227: Float;
        var get7: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var get8: tool.Cooldown.CdInst;
        var var253: Float;
        super.postUpdate();
        if (this.spr.groupName == "volteTaunt" || this.spr.groupName == "tauntCrouch") {
            var spr2: HSprite = this.spr;
            spr2.posChanged = true;
            spr2.scaleX *= -1.0;
        }
        this.curActionTimeF += super.get_tmod();
        if (this.action != en.mob.boss.KHAction.KH_OutOfCombat && this.action != en.mob.boss.KHAction.KH_NextPhase) {
            super.set_sprAlpha(this.sprAlpha + (1.0 - this.sprAlpha) * 0.1);
        } else {
            super.set_sprAlpha(this.sprAlpha + (0.4 - this.sprAlpha) * 0.03);
        }
        if (this.affects[96].length > 0) {
            var cd2: tool.Cooldown = this.cd;
            var var64: Float = 0.03 * this.cd.baseFps;
            if (cd2.fastCheck.exists(1874853888)) {
                var19 = true;
            } else {
                var70 = Math.ffloor(var64 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(1874853888);
                if (get2 == null || var70 >= get2.frames || !false) {
                    if (var70 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var70;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(1874853888, var70);
                            cd2.fastCheck.set(1874853888, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var19 = false;
            }
            var88 = !var19;
        } else {
            var88 = false;
        }
        if (var88) {
            if (this.cd.fastCheck.exists(134217728) && !this.cd.fastCheck.exists(1845493760)) {
                this._level.fx.khFrontShieldCharge(this, 67.19999999999999, 16767232, 14104348);
            } else {
                this._level.fx.khFrontShield(this, 24.0, (super.isChargingSkill("shieldCharge") ? 16089098 : 3115216));
            }
        }
        if (this.cd.fastCheck.exists(134217728) && !this.cd.fastCheck.exists(1845493760)) {
            var cd3: tool.Cooldown = this.cd;
            var var119: Float = 0.03 * this.cd.baseFps;
            if (cd3.fastCheck.exists(1876951040)) {
                var123 = true;
            } else {
                var128 = Math.ffloor(var119 * 1000.0) / 1000.0;
                get3 = cd3.fastCheck.get(1876951040);
                if (get3 == null || var128 >= get3.frames || !false) {
                    if (var128 <= 0.0 && get3 != null) {
                        if (get3 != null) {
                            cd3.cdList.remove(get3);
                            get3.frames = 0.0;
                            cd3.fastCheck.remove(get3.k);
                        }
                    } else {
                        if (get3 != null) {
                            get3.frames = var128;
                        } else {
                            cdInst3 = new tool.Cooldown.CdInst(1876951040, var128);
                            cd3.fastCheck.set(1876951040, cdInst3);
                            cd3.cdList.push(cdInst3);
                        }
                    }
                }
                var123 = false;
            }
            var148 = !var123;
        } else {
            var148 = false;
        }
        if (var148) {
            this._level.fx.khSparkTrail(this);
        }
        if (this.action == en.mob.boss.KHAction.KH_OutOfCombat) {
            var cd4: tool.Cooldown = this.cd;
            var var158: Float = 0.03 * this.cd.baseFps;
            if (cd4.fastCheck.exists(1879048192)) {
                var162 = true;
            } else {
                var167 = Math.ffloor(var158 * 1000.0) / 1000.0;
                get4 = cd4.fastCheck.get(1879048192);
                if (get4 == null || var167 >= get4.frames || !false) {
                    if (var167 <= 0.0 && get4 != null) {
                        if (get4 != null) {
                            cd4.cdList.remove(get4);
                            get4.frames = 0.0;
                            cd4.fastCheck.remove(get4.k);
                        }
                    } else {
                        if (get4 != null) {
                            get4.frames = var167;
                        } else {
                            cdInst4 = new tool.Cooldown.CdInst(1879048192, var167);
                            cd4.fastCheck.set(1879048192, cdInst4);
                            cd4.cdList.push(cdInst4);
                        }
                    }
                }
                var162 = false;
            }
            var187 = !var162;
        } else {
            var187 = false;
        }
        if (var187) {
            this._level.fx.khOutOfCombat(this, 5165995, 9069504);
        }
        if (this.action == en.mob.boss.KHAction.KH_OutOfCombat) {
            var get5: tool.Cooldown.CdInst = this.cd.fastCheck.get(1862270976);
            if (get5 == null) {
                var200 = 0.0;
            } else {
                var200 = get5.frames;
            }
            var205 = var200 / this.cd.baseFps <= 7.0;
        } else {
            var205 = false;
        }
        if (var205) {
            var cd5: tool.Cooldown = this.cd;
            var cd6: tool.Cooldown = this.cd;
            var get6: tool.Cooldown.CdInst = this.cd.fastCheck.get(1862270976);
            if (get6 == null) {
                var212 = 0.0;
            } else {
                var212 = get6.frames;
            }
            var var219: Float = (var212 / this.cd.baseFps <= 3.0 ? 0.2 : 1.0) * cd6.baseFps;
            if (cd5.fastCheck.exists(1881145344)) {
                var29 = true;
            } else {
                var227 = Math.ffloor(var219 * 1000.0) / 1000.0;
                get7 = cd5.fastCheck.get(1881145344);
                if (get7 == null || var227 >= get7.frames || !false) {
                    if (var227 <= 0.0 && get7 != null) {
                        if (get7 != null) {
                            cd5.cdList.remove(get7);
                            get7.frames = 0.0;
                            cd5.fastCheck.remove(get7.k);
                        }
                    } else {
                        if (get7 != null) {
                            get7.frames = var227;
                        } else {
                            cdInst2 = new tool.Cooldown.CdInst(1881145344, var227);
                            cd5.fastCheck.set(1881145344, cdInst2);
                            cd5.cdList.push(cdInst2);
                        }
                    }
                }
                var29 = false;
            }
            if (!var29) {
                super.set_sprAlpha(1.0);
                get8 = this.cd.fastCheck.get(1862270976);
                if (get8 == null) {
                    var253 = 0.0;
                } else {
                    var253 = get8.frames;
                }
                super.colorBlink((var253 / this.cd.baseFps <= 3.0 ? 16726272 : 16757504), cast 1, 0.25);
            }
        }
        this.scarf.postUpdate();
    }

    public function onElitesDone(): Void {
        this.combatPhase++;
        var cd2: tool.Cooldown = this.cd;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1862270976);
        if (get2 != null) {
            cd2.cdList.remove(get2);
            get2.frames = 0.0;
            cd2.fastCheck.remove(get2.k);
        }
        this.hasGravity = true;
        this.setAction(en.mob.boss.KHAction.KH_Wait);
        this.setTopFloorState(false);
        this.spr.get_anim().stopWithStateAnims();
        var playCustomSequence2: AnimManager = this.spr.get_anim().playCustomSequence("stomp", 18, 22, null);
        if (!playCustomSequence2.destroyed && playCustomSequence2.stack.length > 0) {
            playCustomSequence2.stack[playCustomSequence2.stack.length - 1].speed = 0.5;
        }
        super.lockAiS(super.getOldSkillInfos("castElites").lockAiAfter);
        var var20: Null<Float> = 0.2;
        var var21: Null<Float> = 0.7;
        if (var21 == null) {
            var21 = 0.1;
        }
        if (var20 == null) {
            var20 = 0.35;
        }
        this._level.fx.customMask(16372998, cast(var20, Float), 0.04, cast(var21, Float), cast(var21, Float) * 1.5, null);
        Audio.ME.playUIEvent(hxd.Res.load(super.getOldSkillInfos("castElites").sfxHit).toSound(), null);
        if (this.combatPhase == 1) {
            var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("ccHeavy1");
            var oldSkill: OldSkill = super.getOldSkill("ccHeavy1");
            if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                throw "Not a OldMobSkill: " + "ccHeavy1";
            }
            Std.downcast(oldSkill, tool.skill.OldMobSkill).setTimers(inf.charge * 0.75, inf.coolDown * 0.75, inf.lockAiAfter * 0.75);
        }
    }

    public function nextPhase(): Void {
        var playZone2: Platform;
        var var1: Array<en.mob.boss.KHAction> = ([] : Array<en.mob.boss.KHAction>);
        var1[2] = null;
        this.lastActions = var1;
        super.cancelVelocities();
        if (this.delayedVolte != null) {
            super.onDelayedVolteCancel();
            this.delayedVolte = null;
        }
        if (this.cx < this.playZone.left) {
            super.setPosCase(this.playZone.left, this.playZone.walkY, null, null);
        } else {
            var playZone3: Platform = this.playZone;
            if (playZone3.left + playZone3.wid - 1 < this.cx) {
                playZone2 = this.playZone;
                super.setPosCase(playZone2.left + playZone2.wid - 1, this.playZone.walkY, null, null);
            }
        }
        this.setAction(en.mob.boss.KHAction.KH_NextPhase);
        this.setSideFloorState(false);
    }

    public override function fixedUpdate(): Void {
        var cd2: tool.Cooldown;
        var var99: Float;
        var var9: Bool;
        var var103: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var117: Bool;
        var combatPhase2: Int;
        var var144: Float;
        var segInfos: { var attachOffX: Float; var attachOffY: Float; @:optional var color: Null<Int>; var cosOffset: Float; var count: Int; @:optional var extraSprLength: Null<Int>; var friction: Float; var gravity: Float; var maxLength: Float; var minLength: Float; var onFront: Bool; @:optional var props: { @:optional var backColor: Null<Int>; @:optional var customAttach: String; @:optional var depthScaleFactor: Null<Float>; @:optional var isCape: Null<Bool>; @:optional var linkTo: Null<Int>; @:optional var lockBehind: Null<Bool>; @:optional var oscilFactor: Null<Float>; @:optional var rotScale: Null<Float>; }; @:optional var sprId: String; var thickness: Float; };
        var var5: Float;
        var var147: Float;
        var var151: pr.Game;
        var var11: Float;
        var var175: Float;
        var segInfos2: { var attachOffX: Float; var attachOffY: Float; @:optional var color: Null<Int>; var cosOffset: Float; var count: Int; @:optional var extraSprLength: Null<Int>; var friction: Float; var gravity: Float; var maxLength: Float; var minLength: Float; var onFront: Bool; @:optional var props: { @:optional var backColor: Null<Int>; @:optional var customAttach: String; @:optional var depthScaleFactor: Null<Float>; @:optional var isCape: Null<Bool>; @:optional var linkTo: Null<Int>; @:optional var lockBehind: Null<Bool>; @:optional var oscilFactor: Null<Float>; @:optional var rotScale: Null<Float>; }; @:optional var sprId: String; var thickness: Float; };
        var var179: Float;
        var var183: pr.Game;
        var var36: LevelMap;
        var var205: LevelMap;
        var cx2: Int;
        var var210: Int;
        var yr2: Float;
        var var37: LevelMap;
        var var254: Bool;
        var var236: LevelMap;
        var var238: Int;
        var var239: Int;
        var playZone2: Platform;
        var var264: Bool;
        var cd4: tool.Cooldown;
        var var268: Float;
        var var46: Bool;
        var var275: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var var295: Bool;
        var playZone3: Platform;
        var var312: LevelMap;
        var var315: LevelMap;
        var cx3: Int;
        var var320: Int;
        var yr3: Float;
        var var340: LevelMap;
        var var374: Bool;
        var var354: LevelMap;
        var var356: Int;
        var var357: Int;
        var playZone4: Platform;
        var var430: Bool;
        var cd5: tool.Cooldown;
        var var407: Float;
        var var59: Bool;
        var var54: Float;
        var get4: tool.Cooldown.CdInst;
        var cdInst3: tool.Cooldown.CdInst;
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
        var var450: LevelMap;
        var stompLeft2: Int;
        var stompY2: Int;
        var var471: Bool;
        var var473: LevelMap;
        var stompLeft3: Int;
        var var479: Int;
        var var496: Bool;
        var var511: LevelMap;
        var stompRight2: Int;
        var stompY3: Int;
        var var532: Bool;
        var var534: LevelMap;
        var stompRight3: Int;
        var var540: Int;
        var var558: Bool;
        var oldSkill: OldSkill;
        var bossRushModifiers2: { var chargeChainAttack: Bool; var enabled: Bool; var hasShockers: Bool; var stompChain: Int; var stompChainNumber: Int; var tougherElitePhase: Bool; };
        var e: tool.Team.TeamIterator;
        var var620: tool.Team;
        var e1: Entity;
        var dir2: Int;
        var var629: Int;
        var cx4: Int;
        var cx5: Float;
        var xr2: Float;
        var var633: Float;
        var e1Cx: Int;
        var e1Cx2: Float;
        var e1Xr: Float;
        var cx6: Int;
        var cx7: Float;
        var xr3: Float;
        var var646: Float;
        var e1Cx3: Int;
        var e1Cx4: Float;
        var e1Xr2: Float;
        var var653: Float;
        var var657: Bool;
        var e1Cd: tool.Cooldown;
        var infProps: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; };
        var propsEffectCD: Float;
        var e1Cd2: tool.Cooldown;
        var var672: Float;
        var fastCheck2: haxe.ds.IntMap<tool.Cooldown.CdInst>;
        var var676: Bool;
        var var680: Float;
        var fastCheck3: haxe.ds.IntMap<tool.Cooldown.CdInst>;
        var get5: tool.Cooldown.CdInst;
        var cdList2: Array<tool.Cooldown.CdInst>;
        var cdInst4: tool.Cooldown.CdInst;
        var fastCheck4: haxe.ds.IntMap<tool.Cooldown.CdInst>;
        var infPower: Dynamic;
        var a: tool.atk.AttackData;
        var infProps2: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; };
        var dir3: Int;
        var dir4: Int;
        var dir5: Int;
        var cd6: tool.Cooldown;
        var cd3: tool.Cooldown;
        var var744: Float;
        var fastCheck5: haxe.ds.IntMap<tool.Cooldown.CdInst>;
        var get6: tool.Cooldown.CdInst;
        var cdList3: Array<tool.Cooldown.CdInst>;
        var cdInst5: tool.Cooldown.CdInst;
        var fastCheck6: haxe.ds.IntMap<tool.Cooldown.CdInst>;
        var dir6: Int;
        var var804: Bool;
        var playZone5: Platform;
        var var810: Int;
        var cd7: tool.Cooldown;
        var var821: Float;
        var get7: tool.Cooldown.CdInst;
        var cdInst6: tool.Cooldown.CdInst;
        var var870: Int;
        var baseActions: RandList;
        var cd8: tool.Cooldown;
        var get8: tool.Cooldown.CdInst;
        var var937: Float;
        var var942: Int;
        var var951: Float;
        var var954: Float;
        var var958: Float;
        var var961: Int;
        var pf: Platform;
        var var969: Float;
        if (this.inCombat()) {
            if (this.life / this.maxLife <= 0.9) {
                cd2 = this.cd;
                var99 = 99999.0 * this.cd.baseFps;
                if (cd2.fastCheck.exists(1883242496)) {
                    var9 = true;
                } else {
                    var103 = Math.ffloor(var99 * 1000.0) / 1000.0;
                    get2 = cd2.fastCheck.get(1883242496);
                    if (get2 == null || var103 >= get2.frames || !false) {
                        if (var103 <= 0.0 && get2 != null) {
                            if (get2 != null) {
                                cd2.cdList.remove(get2);
                                get2.frames = 0.0;
                                cd2.fastCheck.remove(get2.k);
                            }
                        } else {
                            if (get2 != null) {
                                get2.frames = var103;
                            } else {
                                cdInst = new tool.Cooldown.CdInst(1883242496, var103);
                                cd2.fastCheck.set(1883242496, cdInst);
                                cd2.cdList.push(cdInst);
                            }
                        }
                    }
                    var9 = false;
                }
                var117 = !var9;
            } else {
                var117 = false;
            }
            if (var117) {
                this.setSideFloorState(false);
            }
            if (this.action != en.mob.boss.KHAction.KH_OutOfCombat && this.action != en.mob.boss.KHAction.KH_NextPhase && !super.aiLocked() && !super.hasSkillCharging() && !super.isUnconscious()) {
                combatPhase2 = this.combatPhase;
                switch (combatPhase2) {
                    case 0:
                        if (this.life / this.maxLife <= 0.85) {
                            this.nextPhase();
                        }
                    case 1:
                        if (this.life / this.maxLife <= 0.4) {
                            this.nextPhase();
                        }
                }
            }
        }
        super.fixedUpdate();
        if (this._level.game.hasCinematic()) {
            for (s in this.scarf.scarfs) {
                for (seg in (cast s.segs : Array<tool.Cooldown.ScarfSegment>)) {
                    var144 = pr.Game.ME.ftime * 0.02;
                    segInfos = seg.infos;
                    var5 = seg.infos.cosOffset;
                    var5 = seg.infos.cosOffset * 2.3;
                    var147 = Math.cos(var144 + var5);
                    var151 = pr.Game.ME;
                    var11 = var151.ftime;
                    var11 = var151.ftime * 0.02;
                    var11 = Math.cos(var11);
                    seg.push(var147 * 0.25 * (0.6 + 0.4 * var11));
                }
            }
        }
        if (this.inCombat()) {
            if (this.action != en.mob.boss.KHAction.KH_OutOfCombat && this.action != en.mob.boss.KHAction.KH_NextPhase) {
                this.pushScarf(-this.dir * 0.07 * (0.6 + 0.4 * Math.cos(pr.Game.ME.ftime * 0.02)));
            } else {
                for (s in this.scarf.scarfs) {
                    for (seg in (cast s.segs : Array<tool.Cooldown.ScarfSegment>)) {
                        var175 = pr.Game.ME.ftime * 0.02;
                        segInfos2 = seg.infos;
                        var5 = seg.infos.cosOffset;
                        var5 = seg.infos.cosOffset * 2.3;
                        var179 = Math.cos(var175 + var5);
                        var183 = pr.Game.ME;
                        var11 = var183.ftime;
                        var11 = var183.ftime * 0.02;
                        var11 = Math.cos(var11);
                        seg.push(var179 * 0.25 * (0.6 + 0.4 * var11));
                    }
                }
            }
            if (!super.aiLocked() && this.spr.groupName == "stomp") {
                this.spr.get_anim().stopWithStateAnims();
            }
            if (this.action != en.mob.boss.KHAction.KH_NextPhase) {
                if (this._level != null) {
                    if (this._level == null) {
                        var36 = null;
                    } else {
                        var36 = this._level.map;
                    }
                    if (var36 != null) {
                        if (this._level == null) {
                            var205 = null;
                        } else {
                            var205 = this._level.map;
                        }
                        cx2 = this.cx;
                        var210 = this.cy + 1;
                        if (cx2 < 0 || cx2 >= var205.wid || var210 < 0 || var210 >= var205.hei || var205.collisions[cx2 + var210 * var205.wid] & 1 != 0) {
                            yr2 = this.yr;
                            if (this._level == null) {
                                var37 = null;
                            } else {
                                var37 = this._level.map;
                            }
                            var5 = var37.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                            if (yr2 >= var5 && this.dy == 0.0) {
                                var254 = true;
                            } else {
                                if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                    if (this._level == null) {
                                        var236 = null;
                                    } else {
                                        var236 = this._level.map;
                                    }
                                    var238 = this.cx;
                                    var239 = this.cy;
                                    var254 = var238 >= 0 && var238 < var236.wid && var239 >= 0 && var239 < var236.hei && var236.collisions[var238 + var239 * var236.wid] & 512 != 0;
                                } else {
                                    var254 = false;
                                }
                            }
                        } else {
                            if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                if (this._level == null) {
                                    var236 = null;
                                } else {
                                    var236 = this._level.map;
                                }
                                var238 = this.cx;
                                var239 = this.cy;
                                var254 = var238 >= 0 && var238 < var236.wid && var239 >= 0 && var239 < var236.hei && var236.collisions[var238 + var239 * var236.wid] & 512 != 0;
                            } else {
                                var254 = false;
                            }
                        }
                    } else {
                        var254 = false;
                    }
                } else {
                    var254 = false;
                }
            } else {
                var254 = false;
            }
            if (var254) {
                if (this.cx >= this.playZone.left) {
                    playZone2 = this.playZone;
                    var264 = this.cx > playZone2.left + playZone2.wid - 1;
                } else {
                    var264 = true;
                }
            } else {
                var264 = false;
            }
            if (var264) {
                cd4 = this.cd;
                var268 = 0.3 * this.cd.baseFps;
                if (cd4.fastCheck.exists(1885339648)) {
                    var46 = true;
                } else {
                    var275 = Math.ffloor(var268 * 1000.0) / 1000.0;
                    get3 = cd4.fastCheck.get(1885339648);
                    if (get3 == null || var275 >= get3.frames || !false) {
                        if (var275 <= 0.0 && get3 != null) {
                            if (get3 != null) {
                                cd4.cdList.remove(get3);
                                get3.frames = 0.0;
                                cd4.fastCheck.remove(get3.k);
                            }
                        } else {
                            if (get3 != null) {
                                get3.frames = var275;
                            } else {
                                cdInst2 = new tool.Cooldown.CdInst(1885339648, var275);
                                cd4.fastCheck.set(1885339648, cdInst2);
                                cd4.cdList.push(cdInst2);
                            }
                        }
                    }
                    var46 = false;
                }
                var295 = !var46;
            } else {
                var295 = false;
            }
            if (var295) {
                this.setAction(en.mob.boss.KHAction.KH_Wait);
                this.move.stop();
                playZone3 = this.playZone;
                super.bump(0.5 * (this.cx < Std.int(playZone3.left + playZone3.wid * 0.5) ? 1 : -1), -0.85, true);
            }
            if (this._level != null) {
                if (this._level == null) {
                    var312 = null;
                } else {
                    var312 = this._level.map;
                }
                if (var312 != null) {
                    if (this._level == null) {
                        var315 = null;
                    } else {
                        var315 = this._level.map;
                    }
                    cx3 = this.cx;
                    var320 = this.cy + 1;
                    if (cx3 < 0 || cx3 >= var315.wid || var320 < 0 || var320 >= var315.hei || var315.collisions[cx3 + var320 * var315.wid] & 1 != 0) {
                        yr3 = this.yr;
                        if (this._level == null) {
                            var340 = null;
                        } else {
                            var340 = this._level.map;
                        }
                        var11 = var340.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                        if (yr3 >= var11 && this.dy == 0.0) {
                            var374 = true;
                        } else {
                            if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                if (this._level == null) {
                                    var354 = null;
                                } else {
                                    var354 = this._level.map;
                                }
                                var356 = this.cx;
                                var357 = this.cy;
                                var374 = var356 >= 0 && var356 < var354.wid && var357 >= 0 && var357 < var354.hei && var354.collisions[var356 + var357 * var354.wid] & 512 != 0;
                            } else {
                                var374 = false;
                            }
                        }
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var354 = null;
                            } else {
                                var354 = this._level.map;
                            }
                            var356 = this.cx;
                            var357 = this.cy;
                            var374 = var356 >= 0 && var356 < var354.wid && var357 >= 0 && var357 < var354.hei && var354.collisions[var356 + var357 * var354.wid] & 512 != 0;
                        } else {
                            var374 = false;
                        }
                    }
                } else {
                    var374 = false;
                }
            } else {
                var374 = false;
            }
            if (var374 && this.cy < this.playZone.walkY) {
                super.popText(GetText.inlineL113(Lang.t, "Mais que fais-je ici ?!", null), 9353412);
                this.setAction(en.mob.boss.KHAction.KH_Wait);
                this.move.stop();
                playZone4 = this.playZone;
                super.bump(0.3 * (this.cx < Std.int(playZone4.left + playZone4.wid * 0.5) ? 1 : -1), -0.1, true);
            }
            if (this.stompLeft == -1.0 && this.stompRight == -1.0) {
                var430 = false;
            } else {
                cd5 = this.cd;
                var407 = cast(super.getOldSkillInfos("ccStomp2").props.tick, Float) * this.cd.baseFps;
                if (cd5.fastCheck.exists(1384120320)) {
                    var59 = true;
                } else {
                    var54 = Math.ffloor(var407 * 1000.0);
                    var54 /= 1000.0;
                    get4 = cd5.fastCheck.get(1384120320);
                    if (get4 == null || var54 >= get4.frames || !false) {
                        if (var54 <= 0.0 && get4 != null) {
                            if (get4 != null) {
                                cd5.cdList.remove(get4);
                                get4.frames = 0.0;
                                cd5.fastCheck.remove(get4.k);
                            }
                        } else {
                            if (get4 != null) {
                                get4.frames = var54;
                            } else {
                                cdInst3 = new tool.Cooldown.CdInst(1384120320, var54);
                                cd5.fastCheck.set(1384120320, cdInst3);
                                cd5.cdList.push(cdInst3);
                            }
                        }
                    }
                    var59 = false;
                }
                var430 = !var59;
            }
            if (var430) {
                inf = super.getOldSkillInfos("ccStomp2");
                this.stompHit(inf, this.stompLeft, this.stompY);
                this.stompHit(inf, this.stompRight, this.stompY);
                if (this.stompLeft != -1.0) {
                    this.stompLeft -= cast(inf.props.speed, Float);
                    if (!(this.stompStart - cast(inf.props.distance, Float) >= this.stompLeft)) {
                        if (this._level == null) {
                            var450 = null;
                        } else {
                            var450 = this._level.map;
                        }
                        stompLeft2 = Std.int(this.stompLeft);
                        stompY2 = this.stompY;
                        var471 = stompLeft2 < 0 || stompLeft2 >= var450.wid || stompY2 < 0 || stompY2 >= var450.hei || var450.collisions[stompLeft2 + stompY2 * var450.wid] & 1 != 0;
                    } else {
                        var471 = true;
                    }
                    if (!var471) {
                        if (this._level == null) {
                            var473 = null;
                        } else {
                            var473 = this._level.map;
                        }
                        stompLeft3 = Std.int(this.stompLeft);
                        var479 = this.stompY + 1;
                        var496 = !(stompLeft3 < 0 || stompLeft3 >= var473.wid || var479 < 0 || var479 >= var473.hei || var473.collisions[stompLeft3 + var479 * var473.wid] & 1 != 0);
                    } else {
                        var496 = true;
                    }
                    if (var496) {
                        this.stompLeft = -1.0;
                    }
                }
                if (this.stompRight != -1.0) {
                    this.stompRight += cast(inf.props.speed, Float);
                    if (!(this.stompRight >= this.stompStart + cast(inf.props.distance, Float))) {
                        if (this._level == null) {
                            var511 = null;
                        } else {
                            var511 = this._level.map;
                        }
                        stompRight2 = Std.int(this.stompRight);
                        stompY3 = this.stompY;
                        var532 = stompRight2 < 0 || stompRight2 >= var511.wid || stompY3 < 0 || stompY3 >= var511.hei || var511.collisions[stompRight2 + stompY3 * var511.wid] & 1 != 0;
                    } else {
                        var532 = true;
                    }
                    if (!var532) {
                        if (this._level == null) {
                            var534 = null;
                        } else {
                            var534 = this._level.map;
                        }
                        stompRight3 = Std.int(this.stompRight);
                        var540 = this.stompY + 1;
                        var558 = !(stompRight3 < 0 || stompRight3 >= var534.wid || var540 < 0 || var540 >= var534.hei || var534.collisions[stompRight3 + var540 * var534.wid] & 1 != 0);
                    } else {
                        var558 = true;
                    }
                    if (var558) {
                        this.stompRight = -1.0;
                    }
                }
                if (this.stompRight == -1.0 && this.stompLeft == -1.0 && this.bossRushModifiers.stompChain > 0) {
                    if (this.bossRushModifiers.stompChainNumber > 0) {
                        oldSkill = super.getOldSkill("ccStomp2");
                        if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                            throw "Not a OldMobSkill: " + "ccStomp2";
                        }
                        this.queueAttack(Std.downcast(oldSkill, tool.skill.OldMobSkill), false, null);
                    }
                    bossRushModifiers2 = this.bossRushModifiers;
                    bossRushModifiers2.stompChainNumber--;
                }
            }
            if (this.action == en.mob.boss.KHAction.KH_OutOfCombat) {
                super.setAffectS(5, 0.1, 0.0, null);
                super.disableRepellingForS(0.1, true);
            }
            if (this.cd.fastCheck.exists(134217728) && !this.cd.fastCheck.exists(1845493760)) {
                inf = super.getOldSkillInfos("shieldCharge");
                super.removeAllAffects(15);
                if (this.delayedVolte == null) {
                    this.dx += cast(inf.props.speed, Float) * this.dir * super.getMoveSpeedMul();
                }
                super.setAffectS(96, 0.1, Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0), null);
                if (this._team == null) {
                    e = null;
                } else {
                    var620 = this._team;
                    e = var620.opponentsIterator.reset(var620);
                }
                while (e.hasNext()) {
                    e1 = e.next();
                    if (e1.life > 0 && !e1.destroyed && e1.canBeHitBy(this)) {
                        dir2 = this.dir;
                        if (e1 == null) {
                            var629 = this.dir;
                        } else {
                            cx4 = this.cx;
                            cx5 = this.cx;
                            xr2 = this.xr;
                            var633 = cx5 + this.xr;
                            e1Cx = e1.cx;
                            e1Cx2 = e1.cx;
                            e1Xr = e1.xr;
                            var629 = ((e1Cx2 + e1.xr) * 24.0 < var633 * 24.0 ? -1 : 1);
                        }
                        if (dir2 == var629) {
                            cx6 = this.cx;
                            cx7 = this.cx;
                            xr3 = this.xr;
                            var646 = (cx7 + this.xr) * 24.0;
                            e1Cx3 = e1.cx;
                            e1Cx4 = e1.cx;
                            e1Xr2 = e1.xr;
                            var653 = var646 - (e1Cx4 + e1.xr) * 24.0;
                            var657 = (var653 < 0.0 ? -var653 : var653) <= 86.4;
                        } else {
                            var657 = false;
                        }
                    } else {
                        var657 = false;
                    }
                    if (var657 && e1.cy >= this.cy - 2 && this.cy + 1 >= e1.cy) {
                        e1Cd = e1.cd;
                        infProps = inf.props;
                        propsEffectCD = cast(inf.props.effectCD, Float);
                        e1Cd2 = e1.cd;
                        var672 = propsEffectCD * e1.cd.baseFps;
                        fastCheck2 = e1Cd.fastCheck;
                        if (e1Cd.fastCheck.exists(1887436800)) {
                            var676 = true;
                        } else {
                            var680 = Math.ffloor(var672 * 1000.0) / 1000.0;
                            fastCheck3 = e1Cd.fastCheck;
                            get5 = e1Cd.fastCheck.get(1887436800);
                            if (get5 == null || var680 >= get5.frames || !false) {
                                if (var680 <= 0.0 && get5 != null) {
                                    if (get5 != null) {
                                        cdList2 = cast e1Cd.cdList;
                                        e1Cd.cdList.remove(get5);
                                        get5.frames = 0.0;
                                        e1Cd.fastCheck.remove(get5.k);
                                    }
                                } else {
                                    if (get5 != null) {
                                        get5.frames = var680;
                                    } else {
                                        cdInst4 = new tool.Cooldown.CdInst(1887436800, var680);
                                        fastCheck4 = e1Cd.fastCheck;
                                        e1Cd.fastCheck.set(1887436800, cdInst4);
                                        e1Cd.cdList.push(cdInst4);
                                    }
                                }
                            }
                            var676 = false;
                        }
                        if (!var676) {
                            infPower = inf.power;
                            a = tool.atk.AttackUtils.createFromMob(this, inf.power, null);
                            tool.atk.AttackUtils.hit(a, e1);
                            if (a.isSuccess()) {
                                infProps2 = inf.props;
                                e1.setAffectS(8, cast(inf.props.duration, Float), 0.0, null);
                                dir3 = this.dir;
                                e1.bump(this.dir * 1.2, 0.0, null);
                            } else {
                                if (a.hitResult == HitResult.Block) {
                                    if (e1.affects[3].length <= 0) {
                                        dir4 = this.dir;
                                        e1.bump(this.dir * 0.6, 0.3, null);
                                    }
                                    super.cancelVelocities();
                                    dir5 = this.dir;
                                    super.bump(-this.dir * 0.3, 0.0, null);
                                    cd6 = this.cd;
                                    cd3 = this.cd;
                                    var744 = Math.ffloor(0.1 * this.cd.baseFps * 1000.0) / 1000.0;
                                    fastCheck5 = cd6.fastCheck;
                                    get6 = cd6.fastCheck.get(1845493760);
                                    if (get6 != null && var744 < get6.frames && false) {
                                        continue;
                                    }
                                    if (var744 <= 0.0 && get6 != null) {
                                        if (get6 != null) {
                                            cdList3 = cast cd6.cdList;
                                            cd6.cdList.remove(get6);
                                            get6.frames = 0.0;
                                            cd6.fastCheck.remove(get6.k);
                                        }
                                    } else {
                                        if (get6 != null) {
                                            get6.frames = var744;
                                        } else {
                                            cdInst5 = new tool.Cooldown.CdInst(1845493760, var744);
                                            fastCheck6 = cd6.fastCheck;
                                            cd6.fastCheck.set(1845493760, cdInst5);
                                            cd6.cdList.push(cdInst5);
                                        }
                                    }
                                }
                            }
                        } else {
                            if (e1.affects[3].length <= 0) {
                                dir6 = this.dir;
                                e1.bump(this.dir * 0.4, 0.0, null);
                            }
                        }
                    }
                }
                if (this.affects[15].length <= 0) {
                    if (this.dir == -1 && this.playZone.left + 1 >= this.cx) {
                        var804 = true;
                    } else {
                        if (this.dir == 1) {
                            playZone5 = this.playZone;
                            var804 = this.cx >= playZone5.left + playZone5.wid - 1 - 1;
                        } else {
                            var804 = false;
                        }
                    }
                } else {
                    var804 = false;
                }
                if (var804) {
                    this._level.lAudio.playEventOn((cast hxd.Res.get_loader().loadCache("sfx/inter/forge_piston_hit.wav", hxd.res.Sound) : hxd.res.Sound), this, null, null, null);
                    var810 = this.shieldChargeCpt - 1;
                    this.shieldChargeCpt = var810;
                    if (var810 > 0) {
                        cd7 = this.cd;
                        var821 = Math.ffloor(0.3 * this.cd.baseFps * 1000.0) / 1000.0;
                        get7 = cd7.fastCheck.get(1845493760);
                        if (get7 == null || var821 >= get7.frames || !false) {
                            if (var821 <= 0.0 && get7 != null) {
                                if (get7 != null) {
                                    cd7.cdList.remove(get7);
                                    get7.frames = 0.0;
                                    cd7.fastCheck.remove(get7.k);
                                }
                            } else {
                                if (get7 != null) {
                                    get7.frames = var821;
                                } else {
                                    cdInst6 = new tool.Cooldown.CdInst(1845493760, var821);
                                    cd7.fastCheck.set(1845493760, cdInst6);
                                    cd7.cdList.push(cdInst6);
                                }
                            }
                        }
                        this._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_hand_cccharge2.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
                        var870 = (this.dir * -1 >= 0 ? 1 : -1);
                        if (this.onDirChange != null && this.dir != var870) {
                            this.onDirChange(var870);
                        }
                        this.dir = var870;
                        this.dx *= 0.3;
                        this._level.viewport.shakeS(0.5, 0.0, 1.0);
                        this._level.viewport.bumpDir(this.dir, cast 3);
                        this.spr.get_anim().play("rise", null, null);
                    } else {
                        if (this.bossRushModifiers.chargeChainAttack) {
                            baseActions = new RandList(null, (cast [en.mob.boss.KHAction.KH_HeavyCC, en.mob.boss.KHAction.KH_CircularCC, en.mob.boss.KHAction.KH_StompCC, en.mob.boss.KHAction.KH_ChargeCC, en.mob.boss.KHAction.KH_ChargePush] : Array<Dynamic>));
                            this.setAction(baseActions.draw(null));
                        } else {
                            this.resetAction();
                        }
                        super.removeAllAffects(96);
                        cd8 = this.cd;
                        get8 = cd8.fastCheck.get(134217728);
                        if (get8 != null) {
                            cd8.cdList.remove(get8);
                            get8.frames = 0.0;
                            cd8.fastCheck.remove(get8.k);
                        }
                        super.unlockAi();
                        this._level.viewport.shakeS(0.5, 0.0, 1.0);
                        this._level.viewport.bumpDir(this.dir, cast 3);
                        var937 = -this.dir * 0.55;
                        if (this.life > 0 && !this.destroyed) {
                            var942 = (var937 > 0.0 ? 1 : -1);
                            var951 = 0.5 + (this.dx + this.bdx + (var937 < 0.0 ? -var937 : var937)) * 5.0;
                            if (super.get_pf() == null) {
                                var954 = 0.0;
                            } else {
                                var958 = this.cx + this.xr;
                                if (var942 == -1) {
                                    var961 = super.get_pf().left;
                                } else {
                                    pf = super.get_pf();
                                    var961 = pf.left + pf.wid - 1 + 1;
                                }
                                var969 = var958 - var961;
                                var954 = (var969 < 0.0 ? -var969 : var969);
                            }
                            if (var951 < var954) {
                                super.bump(var937, 0.0, true);
                            }
                        }
                        this.dx *= 0.3;
                    }
                }
            }
        }
        this.cameraTrackingDisabled = this.action == en.mob.boss.KHAction.KH_NextPhase || this.action == en.mob.boss.KHAction.KH_OutOfCombat;
    }

    public function applyBossRushModifier(bossRushData: { @:optional var buff: Null<Float>; @:optional var cd: Null<Float>; @:optional var charge: Null<Float>; @:optional var delay: Null<Float>; @:optional var extraAtk: Null<Bool>; @:optional var extraMob0: Null<Bool>; @:optional var extraMob1: Null<Bool>; @:optional var heal: Null<Float>; @:optional var invincibility: Null<Bool>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var mul: Null<Float>; @:optional var speed: Null<Float>; @:optional var teleportExit: Null<Bool>; }): Void {
        this.bossRushModifiers.enabled = true;
        if (bossRushData.extraMob0 != null) {
            this.bossRushModifiers.hasShockers = cast(bossRushData.extraMob0, Bool);
        }
        if (bossRushData.extraAtk != null) {
            this.bossRushModifiers.chargeChainAttack = cast(bossRushData.extraAtk, Bool);
        }
        if (bossRushData.max != null) {
            this.bossRushModifiers.stompChain = Std.int(cast(bossRushData.max, Float));
        }
        if (bossRushData.extraMob1 != null) {
            this.bossRushModifiers.tougherElitePhase = cast(bossRushData.extraMob1, Bool);
        }
        this.combatPhase = 1;
        super.initLife(this.maxLife * tool.bossRush.BossRushMode.getBossLifePrctModifier(), null);
        super.setColorMap("HotK", "bossRushHard", null);
    }

    public override function giveHeads(): Void {
        super.giveHeads();
        if (this._level.game.get_isInSubMode()) {
            return;
        }
    }

    public override function disposeGfx(): Void {
        super.disposeGfx();
        if (this.sbFx != null) {
            var sbFx2: HSpriteBatch = this.sbFx;
            if (sbFx2 != null && sbFx2.parent != null) {
                sbFx2.parent.removeChild(sbFx2);
            }
            this.sbFx = null;
        }
    }

    public override function getCLID(): Int {
        return en.mob.boss.KingsHand.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        var out12: haxe.io.BytesBuffer;
        var b7: hl.Bytes;
        var pos7: Int;
        var out13: haxe.io.BytesBuffer;
        var b8: hl.Bytes;
        var pos8: Int;
        var out14: haxe.io.BytesBuffer;
        var out20: haxe.io.BytesBuffer;
        var b12: hl.Bytes;
        var pos12: Int;
        var out21: haxe.io.BytesBuffer;
        var b13: hl.Bytes;
        var pos13: Int;
        var out22: haxe.io.BytesBuffer;
        var out26: haxe.io.BytesBuffer;
        var b17: hl.Bytes;
        var pos17: Int;
        var out27: haxe.io.BytesBuffer;
        var b18: hl.Bytes;
        var pos18: Int;
        var out28: haxe.io.BytesBuffer;
        var out29: haxe.io.BytesBuffer;
        var b19: hl.Bytes;
        var pos19: Int;
        var out30: haxe.io.BytesBuffer;
        var b20: hl.Bytes;
        var pos20: Int;
        var out31: haxe.io.BytesBuffer;
        super.serialize(__ctx);
        var stompStart2: Float = this.stompStart;
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.size) < (@:privateAccess out2.pos) + 4) {
            (@:privateAccess out2.__expand(0));
        }
        if ((@:privateAccess out2.pos) & 3 == 0) {
            (@:privateAccess out2.b).setF32((@:privateAccess out2.pos), stompStart2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, stompStart2);
            ((@:privateAccess out2.b)).blit((@:privateAccess out2.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out2.pos += 4;
        var stompLeft2: Float = this.stompLeft;
        var out3: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out3.size) < (@:privateAccess out3.pos) + 4) {
            (@:privateAccess out3.__expand(0));
        }
        if ((@:privateAccess out3.pos) & 3 == 0) {
            (@:privateAccess out3.b).setF32((@:privateAccess out3.pos), stompLeft2);
        } else {
            var bytesAlignBuffer2: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer2.setF32(0, stompLeft2);
            ((@:privateAccess out3.b)).blit((@:privateAccess out3.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out3.pos += 4;
        var stompRight2: Float = this.stompRight;
        var out4: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out4.size) < (@:privateAccess out4.pos) + 4) {
            (@:privateAccess out4.__expand(0));
        }
        if ((@:privateAccess out4.pos) & 3 == 0) {
            (@:privateAccess out4.b).setF32((@:privateAccess out4.pos), stompRight2);
        } else {
            var bytesAlignBuffer3: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer3.setF32(0, stompRight2);
            ((@:privateAccess out4.b)).blit((@:privateAccess out4.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out4.pos += 4;
        var stompY2: Int = this.stompY;
        if (stompY2 >= 0 && stompY2 < 128) {
            var out5: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out5.pos) == (@:privateAccess out5.size)) {
                (@:privateAccess out5.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out5.b);
            var pos2: Int = (@:privateAccess out5.pos);
            @:privateAccess out5.pos = pos2 + 1;
            b2[pos2] = stompY2;
        } else {
            var out6: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
                (@:privateAccess out6.__expand(0));
            }
            var b3: hl.Bytes = (@:privateAccess out6.b);
            var pos3: Int = (@:privateAccess out6.pos);
            @:privateAccess out6.pos = pos3 + 1;
            b3[pos3] = 128;
            var out7: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out7.size) < (@:privateAccess out7.pos) + 4) {
                (@:privateAccess out7.__expand(0));
            }
            (@:privateAccess out7.b).setI32((@:privateAccess out7.pos), stompY2);
            @:privateAccess out7.pos += 4;
        }
        var combatPhase2: Int = this.combatPhase;
        if (combatPhase2 >= 0 && combatPhase2 < 128) {
            var out8: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out8.pos) == (@:privateAccess out8.size)) {
                (@:privateAccess out8.__expand(0));
            }
            var b4: hl.Bytes = (@:privateAccess out8.b);
            var pos4: Int = (@:privateAccess out8.pos);
            @:privateAccess out8.pos = pos4 + 1;
            b4[pos4] = combatPhase2;
        } else {
            var out9: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out9.pos) == (@:privateAccess out9.size)) {
                (@:privateAccess out9.__expand(0));
            }
            var b5: hl.Bytes = (@:privateAccess out9.b);
            var pos5: Int = (@:privateAccess out9.pos);
            @:privateAccess out9.pos = pos5 + 1;
            b5[pos5] = 128;
            var out10: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out10.size) < (@:privateAccess out10.pos) + 4) {
                (@:privateAccess out10.__expand(0));
            }
            (@:privateAccess out10.b).setI32((@:privateAccess out10.pos), combatPhase2);
            @:privateAccess out10.pos += 4;
        }
        var lastActions2: Array<en.mob.boss.KHAction> = cast this.lastActions;
        if (lastActions2 == null) {
            var out11: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out11.pos) == (@:privateAccess out11.size)) {
                (@:privateAccess out11.__expand(0));
            }
            var b6: hl.Bytes = (@:privateAccess out11.b);
            var pos6: Int = (@:privateAccess out11.pos);
            @:privateAccess out11.pos = pos6 + 1;
            b6[pos6] = 0;
        } else {
            var var164: Int = lastActions2.length + 1;
            if (var164 >= 0 && var164 < 128) {
                out12 = __ctx.out;
                if ((@:privateAccess out12.pos) == (@:privateAccess out12.size)) {
                    (@:privateAccess out12.__expand(0));
                }
                b7 = (@:privateAccess out12.b);
                pos7 = (@:privateAccess out12.pos);
                @:privateAccess out12.pos = pos7 + 1;
                b7[pos7] = var164;
            } else {
                out13 = __ctx.out;
                if ((@:privateAccess out13.pos) == (@:privateAccess out13.size)) {
                    (@:privateAccess out13.__expand(0));
                }
                b8 = (@:privateAccess out13.b);
                pos8 = (@:privateAccess out13.pos);
                @:privateAccess out13.pos = pos8 + 1;
                b8[pos8] = 128;
                out14 = __ctx.out;
                if ((@:privateAccess out14.size) < (@:privateAccess out14.pos) + 4) {
                    (@:privateAccess out14.__expand(0));
                }
                (@:privateAccess out14.b).setI32((@:privateAccess out14.pos), var164);
                @:privateAccess out14.pos += 4;
            }
            for (var14 in lastActions2) {
                hxbit.enumSer.Macros.En_mob_boss_KHAction.doSerialize(__ctx, var14);
            }
        }
        hxbit.enumSer.Macros.En_mob_boss_KHAction.doSerialize(__ctx, this.action);
        var curActionTimeF2: Float = this.curActionTimeF;
        var out15: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out15.size) < (@:privateAccess out15.pos) + 4) {
            (@:privateAccess out15.__expand(0));
        }
        if ((@:privateAccess out15.pos) & 3 == 0) {
            (@:privateAccess out15.b).setF32((@:privateAccess out15.pos), curActionTimeF2);
        } else {
            var bytesAlignBuffer4: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer4.setF32(0, curActionTimeF2);
            ((@:privateAccess out15.b)).blit((@:privateAccess out15.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out15.pos += 4;
        var shieldChargeCpt2: Int = this.shieldChargeCpt;
        if (shieldChargeCpt2 >= 0 && shieldChargeCpt2 < 128) {
            var out16: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out16.pos) == (@:privateAccess out16.size)) {
                (@:privateAccess out16.__expand(0));
            }
            var b9: hl.Bytes = (@:privateAccess out16.b);
            var pos9: Int = (@:privateAccess out16.pos);
            @:privateAccess out16.pos = pos9 + 1;
            b9[pos9] = shieldChargeCpt2;
        } else {
            var out17: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out17.pos) == (@:privateAccess out17.size)) {
                (@:privateAccess out17.__expand(0));
            }
            var b10: hl.Bytes = (@:privateAccess out17.b);
            var pos10: Int = (@:privateAccess out17.pos);
            @:privateAccess out17.pos = pos10 + 1;
            b10[pos10] = 128;
            var out18: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out18.size) < (@:privateAccess out18.pos) + 4) {
                (@:privateAccess out18.__expand(0));
            }
            (@:privateAccess out18.b).setI32((@:privateAccess out18.pos), shieldChargeCpt2);
            @:privateAccess out18.pos += 4;
        }
        var v: { var chargeChainAttack: Bool; var enabled: Bool; var hasShockers: Bool; var stompChain: Int; var stompChainNumber: Int; var tougherElitePhase: Bool; } = this.bossRushModifiers;
        if (v == null) {
            var out19: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out19.pos) == (@:privateAccess out19.size)) {
                (@:privateAccess out19.__expand(0));
            }
            var b11: hl.Bytes = (@:privateAccess out19.b);
            var pos11: Int = (@:privateAccess out19.pos);
            @:privateAccess out19.pos = pos11 + 1;
            b11[pos11] = 0;
        } else {
            var fbits: Int = 0;
            var var267: Int = fbits + 1;
            if (fbits + 1 >= 0 && fbits + 1 < 128) {
                out20 = __ctx.out;
                if ((@:privateAccess out20.pos) == (@:privateAccess out20.size)) {
                    (@:privateAccess out20.__expand(0));
                }
                b12 = (@:privateAccess out20.b);
                pos12 = (@:privateAccess out20.pos);
                @:privateAccess out20.pos = pos12 + 1;
                b12[pos12] = var267;
            } else {
                out21 = __ctx.out;
                if ((@:privateAccess out21.pos) == (@:privateAccess out21.size)) {
                    (@:privateAccess out21.__expand(0));
                }
                b13 = (@:privateAccess out21.b);
                pos13 = (@:privateAccess out21.pos);
                @:privateAccess out21.pos = pos13 + 1;
                b13[pos13] = 128;
                out22 = __ctx.out;
                if ((@:privateAccess out22.size) < (@:privateAccess out22.pos) + 4) {
                    (@:privateAccess out22.__expand(0));
                }
                (@:privateAccess out22.b).setI32((@:privateAccess out22.pos), var267);
                @:privateAccess out22.pos += 4;
            }
            var var297: Int = (v.chargeChainAttack ? 1 : 0);
            var out23: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out23.pos) == (@:privateAccess out23.size)) {
                (@:privateAccess out23.__expand(0));
            }
            var b14: hl.Bytes = (@:privateAccess out23.b);
            var pos14: Int = (@:privateAccess out23.pos);
            @:privateAccess out23.pos = pos14 + 1;
            b14[pos14] = var297;
            var var307: Int = (v.enabled ? 1 : 0);
            var out24: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out24.pos) == (@:privateAccess out24.size)) {
                (@:privateAccess out24.__expand(0));
            }
            var b15: hl.Bytes = (@:privateAccess out24.b);
            var pos15: Int = (@:privateAccess out24.pos);
            @:privateAccess out24.pos = pos15 + 1;
            b15[pos15] = var307;
            var var317: Int = (v.hasShockers ? 1 : 0);
            var out25: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out25.pos) == (@:privateAccess out25.size)) {
                (@:privateAccess out25.__expand(0));
            }
            var b16: hl.Bytes = (@:privateAccess out25.b);
            var pos16: Int = (@:privateAccess out25.pos);
            @:privateAccess out25.pos = pos16 + 1;
            b16[pos16] = var317;
            var vStompChain: Int = v.stompChain;
            if (vStompChain >= 0 && vStompChain < 128) {
                out26 = __ctx.out;
                if ((@:privateAccess out26.pos) == (@:privateAccess out26.size)) {
                    (@:privateAccess out26.__expand(0));
                }
                b17 = (@:privateAccess out26.b);
                pos17 = (@:privateAccess out26.pos);
                @:privateAccess out26.pos = pos17 + 1;
                b17[pos17] = vStompChain;
            } else {
                out27 = __ctx.out;
                if ((@:privateAccess out27.pos) == (@:privateAccess out27.size)) {
                    (@:privateAccess out27.__expand(0));
                }
                b18 = (@:privateAccess out27.b);
                pos18 = (@:privateAccess out27.pos);
                @:privateAccess out27.pos = pos18 + 1;
                b18[pos18] = 128;
                out28 = __ctx.out;
                if ((@:privateAccess out28.size) < (@:privateAccess out28.pos) + 4) {
                    (@:privateAccess out28.__expand(0));
                }
                (@:privateAccess out28.b).setI32((@:privateAccess out28.pos), vStompChain);
                @:privateAccess out28.pos += 4;
            }
            var vStompChainNumber: Int = v.stompChainNumber;
            if (vStompChainNumber >= 0 && vStompChainNumber < 128) {
                out29 = __ctx.out;
                if ((@:privateAccess out29.pos) == (@:privateAccess out29.size)) {
                    (@:privateAccess out29.__expand(0));
                }
                b19 = (@:privateAccess out29.b);
                pos19 = (@:privateAccess out29.pos);
                @:privateAccess out29.pos = pos19 + 1;
                b19[pos19] = vStompChainNumber;
            } else {
                out30 = __ctx.out;
                if ((@:privateAccess out30.pos) == (@:privateAccess out30.size)) {
                    (@:privateAccess out30.__expand(0));
                }
                b20 = (@:privateAccess out30.b);
                pos20 = (@:privateAccess out30.pos);
                @:privateAccess out30.pos = pos20 + 1;
                b20[pos20] = 128;
                out31 = __ctx.out;
                if ((@:privateAccess out31.size) < (@:privateAccess out31.pos) + 4) {
                    (@:privateAccess out31.__expand(0));
                }
                (@:privateAccess out31.b).setI32((@:privateAccess out31.pos), vStompChainNumber);
                @:privateAccess out31.pos += 4;
            }
            var var389: Int = (v.tougherElitePhase ? 1 : 0);
            var out32: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out32.pos) == (@:privateAccess out32.size)) {
                (@:privateAccess out32.__expand(0));
            }
            var b21: hl.Bytes = (@:privateAccess out32.b);
            var pos21: Int = (@:privateAccess out32.pos);
            @:privateAccess out32.pos = pos21 + 1;
            b21[pos21] = var389;
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("stompStart");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("stompLeft");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("stompRight");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("stompY");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("combatPhase");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("lastActions");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PVector((hxbit.PropTypeDesc.PEnum("en.mob.boss.KHAction") : Dynamic)));
        schema.fieldsNames.push("action");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PEnum("en.mob.boss.KHAction"));
        schema.fieldsNames.push("curActionTimeF");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("shieldChargeCpt");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("bossRushModifiers");
        var schemaFieldsTypes: Array<hxbit.PropTypeDesc> = cast schema.fieldsTypes;
        var var7: hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }> = new hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }>(6);
        var7[0] = cast { name: "chargeChainAttack", opt: false, type: hxbit.PropTypeDesc.PBool };
        var7[1] = cast { name: "enabled", opt: false, type: hxbit.PropTypeDesc.PBool };
        var7[2] = cast { name: "hasShockers", opt: false, type: hxbit.PropTypeDesc.PBool };
        var7[3] = cast { name: "stompChain", opt: false, type: hxbit.PropTypeDesc.PInt };
        var7[4] = cast { name: "stompChainNumber", opt: false, type: hxbit.PropTypeDesc.PInt };
        var7[5] = cast { name: "tougherElitePhase", opt: false, type: hxbit.PropTypeDesc.PBool };
        schemaFieldsTypes.push(hxbit.PropTypeDesc.PObj(cast hl.types.ArrayObj.alloc(var7)));
        schema.isFinal = hxbit.Serializer.isClassFinal(en.mob.boss.KingsHand.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.stompStart = -1.0;
        this.stompLeft = -1.0;
        this.stompRight = -1.0;
        this.stompY = -1;
        this.combatPhase = 0;
        this.curActionTimeF = 0.0;
        this.shieldChargeCpt = 0;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        var var14: Array<en.mob.boss.KHAction>;
        var e0: en.mob.boss.KHAction;
        super.unserialize(__ctx);
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.stompStart = float;
        var float2: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.stompLeft = float2;
        var float3: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.stompRight = float3;
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var45: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var47: Int = input2.get(inPos2);
        if (var47 == 128) {
            var47 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.stompY = var47;
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos3: Int = __ctx.inPos;
        var var56: Int = inPos3;
        __ctx.inPos = inPos3 + 1;
        var var58: Int = input3.get(inPos3);
        if (var58 == 128) {
            var58 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.combatPhase = var58;
        var input4: haxe.io.Bytes = __ctx.input;
        var inPos4: Int = __ctx.inPos;
        var var67: Int = inPos4;
        __ctx.inPos = inPos4 + 1;
        var var69: Int = input4.get(inPos4);
        if (var69 == 128) {
            var69 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var69 == 0) {
            var14 = null;
        } else {
            var var77: Int = var69 - 1;
            var var79: Array<en.mob.boss.KHAction> = ([] : Array<en.mob.boss.KHAction>);
            if (var77 > 0) {
                var79[var77 - 1] = null;
            }
            for (var21 in 0...var77) {
                e0 = hxbit.enumSer.Macros.En_mob_boss_KHAction.doUnserialize(__ctx);
                var79[var21] = e0;
            }
            var14 = var79;
        }
        this.lastActions = var14;
        var __e: en.mob.boss.KHAction = hxbit.enumSer.Macros.En_mob_boss_KHAction.doUnserialize(__ctx);
        this.action = __e;
        var float4: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.curActionTimeF = float4;
        var input5: haxe.io.Bytes = __ctx.input;
        var inPos5: Int = __ctx.inPos;
        var var95: Int = inPos5;
        __ctx.inPos = inPos5 + 1;
        var var97: Int = input5.get(inPos5);
        if (var97 == 128) {
            var97 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.shieldChargeCpt = var97;
        var input6: haxe.io.Bytes = __ctx.input;
        var inPos6: Int = __ctx.inPos;
        var var107: Int = inPos6;
        __ctx.inPos = inPos6 + 1;
        var var109: Int = input6.get(inPos6);
        if (var109 == 128) {
            var109 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var fbits: Int = var109;
        if (var109 == 0) {
            this.bossRushModifiers = null;
        } else {
            fbits--;
            var input7: haxe.io.Bytes = __ctx.input;
            var inPos7: Int = __ctx.inPos;
            __ctx.inPos = inPos7 + 1;
            var chargeChainAttack: Bool = input7.get(inPos7) != 0;
            var input8: haxe.io.Bytes = __ctx.input;
            var inPos8: Int = __ctx.inPos;
            __ctx.inPos = inPos8 + 1;
            var enabled: Bool = input8.get(inPos8) != 0;
            var input9: haxe.io.Bytes = __ctx.input;
            var inPos9: Int = __ctx.inPos;
            __ctx.inPos = inPos9 + 1;
            var hasShockers: Bool = input9.get(inPos9) != 0;
            var input10: haxe.io.Bytes = __ctx.input;
            var inPos10: Int = __ctx.inPos;
            var var138: Int = inPos10;
            __ctx.inPos = inPos10 + 1;
            var stompChain: Int = input10.get(inPos10);
            if (stompChain == 128) {
                stompChain = __ctx.input.getInt32(__ctx.inPos);
                __ctx.inPos += 4;
            }
            var input11: haxe.io.Bytes = __ctx.input;
            var inPos11: Int = __ctx.inPos;
            var var148: Int = inPos11;
            __ctx.inPos = inPos11 + 1;
            var stompChainNumber: Int = input11.get(inPos11);
            if (stompChainNumber == 128) {
                stompChainNumber = __ctx.input.getInt32(__ctx.inPos);
                __ctx.inPos += 4;
            }
            var input12: haxe.io.Bytes = __ctx.input;
            var inPos12: Int = __ctx.inPos;
            __ctx.inPos = inPos12 + 1;
            var tougherElitePhase: Bool = input12.get(inPos12) != 0;
            this.bossRushModifiers = { chargeChainAttack: chargeChainAttack, enabled: enabled, hasShockers: hasShockers, stompChain: stompChain, stompChainNumber: stompChainNumber, tougherElitePhase: tougherElitePhase };
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.boss.KingsHand.__eclids;
    }

    public static function __anon_29581(inf: __ClosureCtx_14922): Void {
        (switch (inf) { case __ClosureCtx_14922.Ctx(_, _, __param): __param; }).pushScarf(-(switch (inf) { case __ClosureCtx_14922.Ctx(_, _, __param): __param; }).dir * 2);
        (switch (inf) { case __ClosureCtx_14922.Ctx(_, _, __param): __param; }).bump((switch (inf) { case __ClosureCtx_14922.Ctx(_, _, __param): __param; }).dir * cast((switch (inf) { case __ClosureCtx_14922.Ctx(__param, _, _): __param; }).props.move, Float), 0.0, true);
        if (ui.Console.ME.flags.exists("area") && (switch (inf) { case __ClosureCtx_14922.Ctx(_, __param, _): __param; }).chargeArea != null) {
            pr.Game.ME.curLevel.fx.debugArea((switch (inf) { case __ClosureCtx_14922.Ctx(_, __param, _): __param; }).chargeArea, 16711680);
        }
        var a: tool.Area = new tool.Area(cast((switch (inf) { case __ClosureCtx_14922.Ctx(__param, _, _): __param; }).props.distance, Float) * 24.0, 36.0);
        a.setRelativePos((switch (inf) { case __ClosureCtx_14922.Ctx(_, _, __param): __param; }), -a.widPx * 0.5, 0.0);
        (switch (inf) { case __ClosureCtx_14922.Ctx(_, _, __param): __param; }).delayedHit((switch (inf) { case __ClosureCtx_14922.Ctx(_, __param, _): __param; }), a, function(atk: Entity) {
        var var19: Int;
        (switch (inf) { case __ClosureCtx_14922.Ctx(_, _, __param): __param; }).pushScarf((switch (inf) { case __ClosureCtx_14922.Ctx(_, _, __param): __param; }).dir);
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMobAndHit((switch (inf) { case __ClosureCtx_14922.Ctx(_, _, __param): __param; }), (switch (inf) { case __ClosureCtx_14922.Ctx(__param, _, _): __param; }).power, null, atk);
        if (atk == null) {
            var19 = (switch (inf) { case __ClosureCtx_14922.Ctx(_, _, __param): __param; }).dir;
        } else {
            var var24: Float = (switch (inf) { case __ClosureCtx_14922.Ctx(_, _, __param): __param; }).cx + (switch (inf) { case __ClosureCtx_14922.Ctx(_, _, __param): __param; }).xr;
            var19 = ((atk.cx + atk.xr) * 24.0 < var24 * 24.0 ? -1 : 1);
        }
        var propsBump: Float = cast((switch (inf) { case __ClosureCtx_14922.Ctx(__param, _, _): __param; }).props.bump, Float);
        var var35: Float = var19 * propsBump;
        var var36: Float = (a.isSuccess() ? 1.0 : 0.6);
        atk.bump(var35 * var36, 0.2, null);
    }, cast((switch (inf) { case __ClosureCtx_14922.Ctx(__param, _, _): __param; }).props.triggerDelay, Float));
        var oldSkill: OldSkill = (switch (inf) { case __ClosureCtx_14922.Ctx(_, _, __param): __param; }).getOldSkill("ccCircle2");
        if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
            throw "Not a OldMobSkill: " + "ccCircle2";
        }
        var var67: tool.skill.OldMobSkill = Std.downcast(oldSkill, tool.skill.OldMobSkill);
        (switch (inf) { case __ClosureCtx_14922.Ctx(_, _, __param): __param; }).queueAttack(var67, false, null);
    }

    public static function __anon_29605(arg0: __ClosureCtx_14927): Void {
        (switch (arg0) { case __ClosureCtx_14927.Ctx(__param, _, _): __param; }).pushScarf(-(switch (arg0) { case __ClosureCtx_14927.Ctx(__param, _, _): __param; }).dir * 2);
        (switch (arg0) { case __ClosureCtx_14927.Ctx(__param, _, _): __param; }).bump((switch (arg0) { case __ClosureCtx_14927.Ctx(__param, _, _): __param; }).dir * cast((switch (arg0) { case __ClosureCtx_14927.Ctx(_, __param, _): __param; }).props.move, Float), 0.0, true);
        var a: tool.Area = new tool.Area(cast((switch (arg0) { case __ClosureCtx_14927.Ctx(_, __param, _): __param; }).props.distance, Float) * 24.0, 36.0);
        a.setRelativePos((switch (arg0) { case __ClosureCtx_14927.Ctx(__param, _, _): __param; }), -a.widPx * 0.5, 0.0);
        (switch (arg0) { case __ClosureCtx_14927.Ctx(__param, _, _): __param; }).delayedHit((switch (arg0) { case __ClosureCtx_14927.Ctx(_, _, __param): __param; }), a, function(inf: Entity) {
        var var19: Int;
        (switch (arg0) { case __ClosureCtx_14927.Ctx(__param, _, _): __param; }).pushScarf((switch (arg0) { case __ClosureCtx_14927.Ctx(__param, _, _): __param; }).dir);
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMobAndHit((switch (arg0) { case __ClosureCtx_14927.Ctx(__param, _, _): __param; }), (switch (arg0) { case __ClosureCtx_14927.Ctx(_, __param, _): __param; }).power, null, inf);
        if (inf == null) {
            var19 = (switch (arg0) { case __ClosureCtx_14927.Ctx(__param, _, _): __param; }).dir;
        } else {
            var var24: Float = (switch (arg0) { case __ClosureCtx_14927.Ctx(__param, _, _): __param; }).cx + (switch (arg0) { case __ClosureCtx_14927.Ctx(__param, _, _): __param; }).xr;
            var19 = ((inf.cx + inf.xr) * 24.0 < var24 * 24.0 ? -1 : 1);
        }
        var propsBump: Float = cast((switch (arg0) { case __ClosureCtx_14927.Ctx(_, __param, _): __param; }).props.bump, Float);
        var var35: Float = var19 * propsBump;
        var var36: Float = (a.isSuccess() ? 1.0 : 0.6);
        inf.bump(var35 * var36, 0.2, null);
    }, cast((switch (arg0) { case __ClosureCtx_14927.Ctx(_, __param, _): __param; }).props.triggerDelay, Float));
        var oldSkill: OldSkill = (switch (arg0) { case __ClosureCtx_14927.Ctx(__param, _, _): __param; }).getOldSkill("ccCharge3");
        if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
            throw "Not a OldMobSkill: " + "ccCharge3";
        }
        var var54: tool.skill.OldMobSkill = Std.downcast(oldSkill, tool.skill.OldMobSkill);
        (switch (arg0) { case __ClosureCtx_14927.Ctx(__param, _, _): __param; }).queueAttack(var54, false, null);
    }

    public static function __anon_29625(arg0: __ClosureCtx_14941, tPoint: Float): Void {
        var var16: Bool;
        var cdInst: tool.Cooldown.CdInst;
        var var6: HParticle = (switch (arg0) { case __ClosureCtx_14941.Ctx(_, _, _, __param): __param; })[0];
        if (var6 != null) {
            (switch (arg0) { case __ClosureCtx_14941.Ctx(_, _, _, __param): __param; })[0].scaleX = (switch (arg0) { case __ClosureCtx_14941.Ctx(__param, _, _, _): __param; }).dir;
        }
        var cd2: tool.Cooldown = (switch (arg0) { case __ClosureCtx_14941.Ctx(__param, _, _, _): __param; }).cd;
        var var35: Float = 0.03 * (switch (arg0) { case __ClosureCtx_14941.Ctx(__param, _, _, _): __param; }).cd.baseFps;
        if (cd2.fastCheck.exists(1855979520)) {
            var16 = true;
        } else {
            var var39: Float = Math.ffloor(var35 * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1855979520);
            if (get2 == null || var39 >= get2.frames || !false) {
                if (var39 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var39;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(1855979520, var39);
                        cd2.fastCheck.set(1855979520, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            var16 = false;
        }
        if (!var16) {
            (switch (arg0) { case __ClosureCtx_14941.Ctx(__param, _, _, _): __param; })._level.fx.khGrenade(((switch (arg0) { case __ClosureCtx_14941.Ctx(__param, _, _, _): __param; }).cx + (switch (arg0) { case __ClosureCtx_14941.Ctx(__param, _, _, _): __param; }).xr) * 24.0 - (switch (arg0) { case __ClosureCtx_14941.Ctx(__param, _, _, _): __param; }).dir * 24 * 3.7, ((switch (arg0) { case __ClosureCtx_14941.Ctx(__param, _, _, _): __param; }).cy + (switch (arg0) { case __ClosureCtx_14941.Ctx(__param, _, _, _): __param; }).yr) * 24.0 - (switch (arg0) { case __ClosureCtx_14941.Ctx(__param, _, _, _): __param; }).hei * 0.5 - 72.0, 14361737, tPoint);
        }
        var var92: Bool = (switch (arg0) { case __ClosureCtx_14941.Ctx(_, _, __param, _): __param; })[0];
        if (!var92) {
            (switch (arg0) { case __ClosureCtx_14941.Ctx(__param, _, _, _): __param; }).grenadeTrack((switch (arg0) { case __ClosureCtx_14941.Ctx(_, __param, _, _): __param; }));
        }
    }

    public static function __anon_29627(arg0: __ClosureCtx_14947, tPoint: Float): Void {
        var cdInst: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var oldSkill: OldSkill;
        var var165: tool.skill.OldMobSkill;
        var var2: Array<Dynamic> = (switch (arg0) { case __ClosureCtx_14947.Ctx(_, _, _, _, __param): __param; });
        var2[0] = null;
        var var50: Int = -(switch (arg0) { case __ClosureCtx_14947.Ctx(__param, _, _, _, _): __param; }).dir;
        var var51: Float = 1.0 + Math.random();
        (switch (arg0) { case __ClosureCtx_14947.Ctx(__param, _, _, _, _): __param; }).pushScarf(var50 * var51);
        var length2: Int = (switch (arg0) { case __ClosureCtx_14947.Ctx(__param, _, _, _, _): __param; }).affects[15].length;
        if (length2 <= 0) {
            (switch (arg0) { case __ClosureCtx_14947.Ctx(__param, _, _, _, _): __param; }).shortCautiousJump((switch (arg0) { case __ClosureCtx_14947.Ctx(__param, _, _, _, _): __param; }).dir, 1.0, null);
        }
        var g: en.gr.BossGrenade = new en.gr.BossGrenade((switch (arg0) { case __ClosureCtx_14947.Ctx(__param, _, _, _, _): __param; }));
        g.init();
        var gCd: tool.Cooldown = g.cd;
        var var72: Float = Math.ffloor(cast((switch (arg0) { case __ClosureCtx_14947.Ctx(_, _, __param, _, _): __param; }).props.triggerDelay, Float) * g.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = gCd.fastCheck.get(369098752);
        if (get2 == null || var72 >= get2.frames || !false) {
            if (var72 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    gCd.cdList.remove(get2);
                    get2.frames = 0.0;
                    gCd.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var72;
                } else {
                    cdInst = new tool.Cooldown.CdInst(369098752, var72);
                    gCd.fastCheck.set(369098752, cdInst);
                    gCd.cdList.push(cdInst);
                }
            }
        }
        var var91: Int = Std.int((switch (arg0) { case __ClosureCtx_14947.Ctx(_, __param, _, _, _): __param; }).x / 24.0);
        var var96: Int = Std.int((switch (arg0) { case __ClosureCtx_14947.Ctx(_, __param, _, _, _): __param; }).y / 24.0);
        g.throwUsingFakePhysics(var91, var96);
        g.onTrigger = () -> (switch (arg0) { case __ClosureCtx_14947.Ctx(__param, _, _, _, _): __param; }).grenadeExplosion((switch (arg0) { case __ClosureCtx_14947.Ctx(_, _, __param, _, _): __param; }), g, 1.0);
        var g1: en.gr.BossGrenade = new en.gr.BossGrenade((switch (arg0) { case __ClosureCtx_14947.Ctx(__param, _, _, _, _): __param; }));
        g1.init();
        var g1Cd: tool.Cooldown = g1.cd;
        var var112: Float = Math.ffloor(cast((switch (arg0) { case __ClosureCtx_14947.Ctx(_, _, __param, _, _): __param; }).props.triggerDelay2, Float) * g1.cd.baseFps * 1000.0) / 1000.0;
        var get3: tool.Cooldown.CdInst = g1Cd.fastCheck.get(369098752);
        if (get3 == null || var112 >= get3.frames || !false) {
            if (var112 <= 0.0 && get3 != null) {
                if (get3 != null) {
                    g1Cd.cdList.remove(get3);
                    get3.frames = 0.0;
                    g1Cd.fastCheck.remove(get3.k);
                }
            } else {
                if (get3 != null) {
                    get3.frames = var112;
                } else {
                    cdInst2 = new tool.Cooldown.CdInst(369098752, var112);
                    g1Cd.fastCheck.set(369098752, cdInst2);
                    g1Cd.cdList.push(cdInst2);
                }
            }
        }
        var var135: Int = Std.int((switch (arg0) { case __ClosureCtx_14947.Ctx(_, __param, _, _, _): __param; }).x / 24.0);
        var var138: Float = 3.0 + Math.random();
        var var143: Int = (Std.int((switch (arg0) { case __ClosureCtx_14947.Ctx(_, __param, _, _, _): __param; }).x / 24.0) < (switch (arg0) { case __ClosureCtx_14947.Ctx(__param, _, _, _, _): __param; }).cx ? 1 : -1);
        var var147: Int = Std.int((switch (arg0) { case __ClosureCtx_14947.Ctx(_, __param, _, _, _): __param; }).y / 24.0);
        var random2: Int = Std.random(3);
        g1.throwUsingFakePhysics(var135 + var138 * var143, var147 - random2);
        g1.onTrigger = () -> (switch (arg0) { case __ClosureCtx_14947.Ctx(__param, _, _, _, _): __param; }).grenadeExplosion((switch (arg0) { case __ClosureCtx_14947.Ctx(_, _, __param, _, _): __param; }), g1, 1.0);
        if ((switch (arg0) { case __ClosureCtx_14947.Ctx(_, _, _, __param, _): __param; }).data != null) {
            var data2: Int = cast((switch (arg0) { case __ClosureCtx_14947.Ctx(_, _, _, __param, _): __param; }).data, Int);
            if (data2 > 0) {
                oldSkill = (switch (arg0) { case __ClosureCtx_14947.Ctx(__param, _, _, _, _): __param; }).getOldSkill("grenade");
                if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "grenade";
                }
                var165 = Std.downcast(oldSkill, tool.skill.OldMobSkill);
                (switch (arg0) { case __ClosureCtx_14947.Ctx(__param, _, _, _, _): __param; }).queueAttack(var165, false, (cast((switch (arg0) { case __ClosureCtx_14947.Ctx(_, _, _, __param, _): __param; }).data, Int) : Int) - 1);
            } else {
                (switch (arg0) { case __ClosureCtx_14947.Ctx(__param, _, _, _, _): __param; }).lockAiS((switch (arg0) { case __ClosureCtx_14947.Ctx(_, _, __param, _, _): __param; }).lockAiAfter);
                (switch (arg0) { case __ClosureCtx_14947.Ctx(__param, _, _, _, _): __param; }).resetAction();
            }
        } else {
            (switch (arg0) { case __ClosureCtx_14947.Ctx(__param, _, _, _, _): __param; }).lockAiS((switch (arg0) { case __ClosureCtx_14947.Ctx(_, _, __param, _, _): __param; }).lockAiAfter);
            (switch (arg0) { case __ClosureCtx_14947.Ctx(__param, _, _, _, _): __param; }).resetAction();
        }
    }

    public static function __anon_29641(area: __ClosureCtx_14956): Void {
        var e: tool.Team.TeamIterator;
        var e1: Entity;
        var var21: Float;
        var relativeTo2: Entity;
        var var86: Float;
        var relativeTo3: Entity;
        var var26: Bool;
        var var123: Float;
        var length2: Int;
        var relativeTo4: Entity;
        var relativeTo5: Entity;
        var var31: Bool;
        var var189: Float;
        var length3: Int;
        var relativeTo6: Entity;
        var relativeTo7: Entity;
        var var47: Bool;
        var var260: Float;
        var relativeTo8: Entity;
        var var292: Float;
        var relativeTo9: Entity;
        var var321: Bool;
        var var325: Float;
        var length4: Int;
        var relativeTo10: Entity;
        var relativeTo11: Entity;
        var var385: Bool;
        var var389: Float;
        var length5: Int;
        var relativeTo12: Entity;
        var relativeTo13: Entity;
        var var20: Float;
        var relativeTo14: Entity;
        var var477: Float;
        var length6: Int;
        var relativeTo15: Entity;
        var relativeTo16: Entity;
        var var525: Float;
        var var535: Float;
        var var567: Float;
        var relativeTo17: Entity;
        var var603: Float;
        var relativeTo18: Entity;
        var var635: Bool;
        var var640: Float;
        var length7: Int;
        var relativeTo19: Entity;
        var relativeTo20: Entity;
        var var702: Bool;
        var var707: Float;
        var length8: Int;
        var relativeTo21: Entity;
        var relativeTo22: Entity;
        if (ui.Console.ME.flags.exists("area")) {
            (switch (area) { case __ClosureCtx_14956.Ctx(_, _, __param): __param; })._level.fx.debugArea((switch (area) { case __ClosureCtx_14956.Ctx(__param, _, _): __param; }), null);
        }
        if ((switch (area) { case __ClosureCtx_14956.Ctx(_, _, __param): __param; })._team == null) {
            e = null;
        } else {
            var var37: tool.Team = (switch (area) { case __ClosureCtx_14956.Ctx(_, _, __param): __param; })._team;
            e = var37.opponentsIterator.reset(var37);
        }
        while (e.hasNext()) {
            e1 = e.next();
            if (e1.life > 0 && !e1.destroyed) {
                var var42: en.mob.boss.KingsHand = (switch (area) { case __ClosureCtx_14956.Ctx(_, _, __param): __param; });
                if (e1.canBeHitBy(var42)) {
                    if (e1.life > 0 && !e1.destroyed) {
                        if (e1.useRectHitbox) {
                            if ((switch (area) { case __ClosureCtx_14956.Ctx(__param, _, _): __param; }).isCircle) {
                                if ((switch (area) { case __ClosureCtx_14956.Ctx(__param, _, _): __param; }).relativeTo == null) {
                                    var21 = (switch (area) { case __ClosureCtx_14956.Ctx(__param, _, _): __param; }).x;
                                } else {
                                    relativeTo2 = (switch (area) { case __ClosureCtx_14956.Ctx(__param, _, _): __param; }).relativeTo;
                                    var21 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + (switch (area) { case __ClosureCtx_14956.Ctx(__param, _, _): __param; }).x * (switch (area) { case __ClosureCtx_14956.Ctx(__param, _, _): __param; }).relativeTo.dir;
                                }
                                if (var21 >= (e1.cx + e1.xr) * 24.0 - e1.radius - (switch (area) { case __ClosureCtx_14956.Ctx(__param, _, _): __param; }).widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                    if ((switch (area) { case __ClosureCtx_14956.Ctx(__param, _, _): __param; }).relativeTo == null) {
                                        var86 = (switch (area) { case __ClosureCtx_14956.Ctx(__param, _, _): __param; }).x;
                                    } else {
                                        relativeTo3 = (switch (area) { case __ClosureCtx_14956.Ctx(__param, _, _): __param; }).relativeTo;
                                        var86 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + (switch (area) { case __ClosureCtx_14956.Ctx(__param, _, _): __param; }).x * (switch (area) { case __ClosureCtx_14956.Ctx(__param, _, _): __param; }).relativeTo.dir;
                                    }
                                    var26 = var86 < (e1.cx + e1.xr) * 24.0 + e1.radius + (switch (area) { case __ClosureCtx_14956.Ctx(__param, _, _): __param; }).widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var26 = false;
                                }
                                if (var26) {
                                    if ((switch (area) { case __ClosureCtx_14956.Ctx(__param, _, _): __param; }).relativeTo == null) {
                                        var123 = (switch (area) { case __ClosureCtx_14956.Ctx(__param, _, _): __param; }).y;
                                    } else {
                                        length2 = (switch (area) { case __ClosureCtx_14956.Ctx(__param, _, _): __param; }).relativeTo.affects[0].length;
                                        if (length2 > 0) {
                                            relativeTo4 = (switch (area) { case __ClosureCtx_14956.Ctx(__param, _, _): __param; }).relativeTo;
                                            var123 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - (switch (area) { case __ClosureCtx_14956.Ctx(__param, _, _): __param; }).relativeTo.hei * 0.5 + (switch (area) { case __ClosureCtx_14956.Ctx(__param, _, _): __param; }).y;
                                        } else {
                                            relativeTo5 = (switch (area) { case __ClosureCtx_14956.Ctx(__param, _, _): __param; }).relativeTo;
                                            var123 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + (switch (area) { case __ClosureCtx_14956.Ctx(__param, _, _): __param; }).y;
                                        }
                                    }
                                    var31 = var123 >= (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 - e1.hei * 0.5 - (switch (area) { case __ClosureCtx_14956.Ctx(__param, _, _): __param; }).widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var31 = false;
                                }
                                if (var31) {
                                    if ((switch (area) { case __ClosureCtx_14956.Ctx(__param, _, _): __param; }).relativeTo == null) {
                                        var189 = (switch (area) { case __ClosureCtx_14956.Ctx(__param, _, _): __param; }).y;
                                    } else {
                                        length3 = (switch (area) { case __ClosureCtx_14956.Ctx(__param, _, _): __param; }).relativeTo.affects[0].length;
                                        if (length3 > 0) {
                                            relativeTo6 = (switch (area) { case __ClosureCtx_14956.Ctx(__param, _, _): __param; }).relativeTo;
                                            var189 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - (switch (area) { case __ClosureCtx_14956.Ctx(__param, _, _): __param; }).relativeTo.hei * 0.5 + (switch (area) { case __ClosureCtx_14956.Ctx(__param, _, _): __param; }).y;
                                        } else {
                                            relativeTo7 = (switch (area) { case __ClosureCtx_14956.Ctx(__param, _, _): __param; }).relativeTo;
                                            var189 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + (switch (area) { case __ClosureCtx_14956.Ctx(__param, _, _): __param; }).y;
                                        }
                                    }
                                    var47 = var189 < (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 + e1.hei * 0.5 + (switch (area) { case __ClosureCtx_14956.Ctx(__param, _, _): __param; }).widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var47 = false;
                                }
                            } else {
                                if ((switch (area) { case __ClosureCtx_14956.Ctx(__param, _, _): __param; }).relativeTo == null) {
                                    var260 = (switch (area) { case __ClosureCtx_14956.Ctx(__param, _, _): __param; }).x;
                                } else {
                                    relativeTo8 = (switch (area) { case __ClosureCtx_14956.Ctx(__param, _, _): __param; }).relativeTo;
                                    var260 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + (switch (area) { case __ClosureCtx_14956.Ctx(__param, _, _): __param; }).x * (switch (area) { case __ClosureCtx_14956.Ctx(__param, _, _): __param; }).relativeTo.dir;
                                }
                                if (var260 >= (e1.cx + e1.xr) * 24.0 - e1.radius - (switch (area) { case __ClosureCtx_14956.Ctx(__param, _, _): __param; }).widPx * 0.5) {
                                    if ((switch (area) { case __ClosureCtx_14956.Ctx(__param, _, _): __param; }).relativeTo == null) {
                                        var292 = (switch (area) { case __ClosureCtx_14956.Ctx(__param, _, _): __param; }).x;
                                    } else {
                                        relativeTo9 = (switch (area) { case __ClosureCtx_14956.Ctx(__param, _, _): __param; }).relativeTo;
                                        var292 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + (switch (area) { case __ClosureCtx_14956.Ctx(__param, _, _): __param; }).x * (switch (area) { case __ClosureCtx_14956.Ctx(__param, _, _): __param; }).relativeTo.dir;
                                    }
                                    var321 = var292 < (e1.cx + e1.xr) * 24.0 + e1.radius + (switch (area) { case __ClosureCtx_14956.Ctx(__param, _, _): __param; }).widPx * 0.5;
                                } else {
                                    var321 = false;
                                }
                                if (var321) {
                                    if ((switch (area) { case __ClosureCtx_14956.Ctx(__param, _, _): __param; }).relativeTo == null) {
                                        var325 = (switch (area) { case __ClosureCtx_14956.Ctx(__param, _, _): __param; }).y;
                                    } else {
                                        length4 = (switch (area) { case __ClosureCtx_14956.Ctx(__param, _, _): __param; }).relativeTo.affects[0].length;
                                        if (length4 > 0) {
                                            relativeTo10 = (switch (area) { case __ClosureCtx_14956.Ctx(__param, _, _): __param; }).relativeTo;
                                            var325 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - (switch (area) { case __ClosureCtx_14956.Ctx(__param, _, _): __param; }).relativeTo.hei * 0.5 + (switch (area) { case __ClosureCtx_14956.Ctx(__param, _, _): __param; }).y;
                                        } else {
                                            relativeTo11 = (switch (area) { case __ClosureCtx_14956.Ctx(__param, _, _): __param; }).relativeTo;
                                            var325 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + (switch (area) { case __ClosureCtx_14956.Ctx(__param, _, _): __param; }).y;
                                        }
                                    }
                                    var385 = var325 >= (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 - e1.hei * 0.5 - (switch (area) { case __ClosureCtx_14956.Ctx(__param, _, _): __param; }).heiPx * 0.5;
                                } else {
                                    var385 = false;
                                }
                                if (var385) {
                                    if ((switch (area) { case __ClosureCtx_14956.Ctx(__param, _, _): __param; }).relativeTo == null) {
                                        var389 = (switch (area) { case __ClosureCtx_14956.Ctx(__param, _, _): __param; }).y;
                                    } else {
                                        length5 = (switch (area) { case __ClosureCtx_14956.Ctx(__param, _, _): __param; }).relativeTo.affects[0].length;
                                        if (length5 > 0) {
                                            relativeTo12 = (switch (area) { case __ClosureCtx_14956.Ctx(__param, _, _): __param; }).relativeTo;
                                            var389 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - (switch (area) { case __ClosureCtx_14956.Ctx(__param, _, _): __param; }).relativeTo.hei * 0.5 + (switch (area) { case __ClosureCtx_14956.Ctx(__param, _, _): __param; }).y;
                                        } else {
                                            relativeTo13 = (switch (area) { case __ClosureCtx_14956.Ctx(__param, _, _): __param; }).relativeTo;
                                            var389 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + (switch (area) { case __ClosureCtx_14956.Ctx(__param, _, _): __param; }).y;
                                        }
                                    }
                                    var47 = var389 < (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 + e1.hei * 0.5 + (switch (area) { case __ClosureCtx_14956.Ctx(__param, _, _): __param; }).heiPx * 0.5;
                                } else {
                                    var47 = false;
                                }
                            }
                        } else {
                            if ((switch (area) { case __ClosureCtx_14956.Ctx(__param, _, _): __param; }).isCircle) {
                                if ((switch (area) { case __ClosureCtx_14956.Ctx(__param, _, _): __param; }).relativeTo == null) {
                                    var20 = (switch (area) { case __ClosureCtx_14956.Ctx(__param, _, _): __param; }).x;
                                } else {
                                    relativeTo14 = (switch (area) { case __ClosureCtx_14956.Ctx(__param, _, _): __param; }).relativeTo;
                                    var20 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + (switch (area) { case __ClosureCtx_14956.Ctx(__param, _, _): __param; }).x * (switch (area) { case __ClosureCtx_14956.Ctx(__param, _, _): __param; }).relativeTo.dir;
                                }
                                if ((switch (area) { case __ClosureCtx_14956.Ctx(__param, _, _): __param; }).relativeTo == null) {
                                    var477 = (switch (area) { case __ClosureCtx_14956.Ctx(__param, _, _): __param; }).y;
                                } else {
                                    length6 = (switch (area) { case __ClosureCtx_14956.Ctx(__param, _, _): __param; }).relativeTo.affects[0].length;
                                    if (length6 > 0) {
                                        relativeTo15 = (switch (area) { case __ClosureCtx_14956.Ctx(__param, _, _): __param; }).relativeTo;
                                        var477 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - (switch (area) { case __ClosureCtx_14956.Ctx(__param, _, _): __param; }).relativeTo.hei * 0.5 + (switch (area) { case __ClosureCtx_14956.Ctx(__param, _, _): __param; }).y;
                                    } else {
                                        relativeTo16 = (switch (area) { case __ClosureCtx_14956.Ctx(__param, _, _): __param; }).relativeTo;
                                        var477 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + (switch (area) { case __ClosureCtx_14956.Ctx(__param, _, _): __param; }).y;
                                    }
                                }
                                var525 = (e1.cx + e1.xr) * 24.0;
                                var535 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5;
                                var47 = (var20 - var525) * (var20 - var525) + (var477 - var535) * (var477 - var535) <= ((switch (area) { case __ClosureCtx_14956.Ctx(__param, _, _): __param; }).widPx / 24.0 * 24.0 * 0.5 + e1.radius) * ((switch (area) { case __ClosureCtx_14956.Ctx(__param, _, _): __param; }).widPx / 24.0 * 24.0 * 0.5 + e1.radius);
                            } else {
                                if ((switch (area) { case __ClosureCtx_14956.Ctx(__param, _, _): __param; }).relativeTo == null) {
                                    var567 = (switch (area) { case __ClosureCtx_14956.Ctx(__param, _, _): __param; }).x;
                                } else {
                                    relativeTo17 = (switch (area) { case __ClosureCtx_14956.Ctx(__param, _, _): __param; }).relativeTo;
                                    var567 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + (switch (area) { case __ClosureCtx_14956.Ctx(__param, _, _): __param; }).x * (switch (area) { case __ClosureCtx_14956.Ctx(__param, _, _): __param; }).relativeTo.dir;
                                }
                                if ((e1.cx + e1.xr) * 24.0 >= var567 - (switch (area) { case __ClosureCtx_14956.Ctx(__param, _, _): __param; }).widPx * 0.5 - e1.radius * 0.75) {
                                    if ((switch (area) { case __ClosureCtx_14956.Ctx(__param, _, _): __param; }).relativeTo == null) {
                                        var603 = (switch (area) { case __ClosureCtx_14956.Ctx(__param, _, _): __param; }).x;
                                    } else {
                                        relativeTo18 = (switch (area) { case __ClosureCtx_14956.Ctx(__param, _, _): __param; }).relativeTo;
                                        var603 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + (switch (area) { case __ClosureCtx_14956.Ctx(__param, _, _): __param; }).x * (switch (area) { case __ClosureCtx_14956.Ctx(__param, _, _): __param; }).relativeTo.dir;
                                    }
                                    var635 = (e1.cx + e1.xr) * 24.0 < var603 + (switch (area) { case __ClosureCtx_14956.Ctx(__param, _, _): __param; }).widPx * 0.5 + e1.radius * 0.75;
                                } else {
                                    var635 = false;
                                }
                                if (var635) {
                                    if ((switch (area) { case __ClosureCtx_14956.Ctx(__param, _, _): __param; }).relativeTo == null) {
                                        var640 = (switch (area) { case __ClosureCtx_14956.Ctx(__param, _, _): __param; }).y;
                                    } else {
                                        length7 = (switch (area) { case __ClosureCtx_14956.Ctx(__param, _, _): __param; }).relativeTo.affects[0].length;
                                        if (length7 > 0) {
                                            relativeTo19 = (switch (area) { case __ClosureCtx_14956.Ctx(__param, _, _): __param; }).relativeTo;
                                            var640 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - (switch (area) { case __ClosureCtx_14956.Ctx(__param, _, _): __param; }).relativeTo.hei * 0.5 + (switch (area) { case __ClosureCtx_14956.Ctx(__param, _, _): __param; }).y;
                                        } else {
                                            relativeTo20 = (switch (area) { case __ClosureCtx_14956.Ctx(__param, _, _): __param; }).relativeTo;
                                            var640 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + (switch (area) { case __ClosureCtx_14956.Ctx(__param, _, _): __param; }).y;
                                        }
                                    }
                                    var702 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 >= var640 - (switch (area) { case __ClosureCtx_14956.Ctx(__param, _, _): __param; }).heiPx * 0.5 - e1.radius * 0.75;
                                } else {
                                    var702 = false;
                                }
                                if (var702) {
                                    if ((switch (area) { case __ClosureCtx_14956.Ctx(__param, _, _): __param; }).relativeTo == null) {
                                        var707 = (switch (area) { case __ClosureCtx_14956.Ctx(__param, _, _): __param; }).y;
                                    } else {
                                        length8 = (switch (area) { case __ClosureCtx_14956.Ctx(__param, _, _): __param; }).relativeTo.affects[0].length;
                                        if (length8 > 0) {
                                            relativeTo21 = (switch (area) { case __ClosureCtx_14956.Ctx(__param, _, _): __param; }).relativeTo;
                                            var707 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - (switch (area) { case __ClosureCtx_14956.Ctx(__param, _, _): __param; }).relativeTo.hei * 0.5 + (switch (area) { case __ClosureCtx_14956.Ctx(__param, _, _): __param; }).y;
                                        } else {
                                            relativeTo22 = (switch (area) { case __ClosureCtx_14956.Ctx(__param, _, _): __param; }).relativeTo;
                                            var707 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + (switch (area) { case __ClosureCtx_14956.Ctx(__param, _, _): __param; }).y;
                                        }
                                    }
                                    var47 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 < var707 + (switch (area) { case __ClosureCtx_14956.Ctx(__param, _, _): __param; }).heiPx * 0.5 + e1.radius * 0.75;
                                } else {
                                    var47 = false;
                                }
                            }
                        }
                    } else {
                        var47 = false;
                    }
                } else {
                    var47 = false;
                }
            } else {
                var47 = false;
            }
            if (var47) {
                (switch (area) { case __ClosureCtx_14956.Ctx(_, __param, _): __param; })(e1);
            }
        }
    }

    public static function __anon_29642(a: __ClosureCtx_14963): Void {
        var var6: User;
        var var26: User;
        var t: Int = 0;
        var bitterHeadItem: String = "Bitter";
        if ((switch (a) { case __ClosureCtx_14963.Ctx(_, __param): __param; })._level == null) {
            var6 = null;
        } else {
            var6 = (switch (a) { case __ClosureCtx_14963.Ctx(_, __param): __param; })._level.game.user;
        }
        var hasUnlockedItem2: Bool = var6.itemMeta.hasUnlockedItem(bitterHeadItem);
        if (!hasUnlockedItem2 && Std.is((switch (a) { case __ClosureCtx_14963.Ctx(__param, _): __param; }).source, en.mob.S_HeroWorm)) {
            if ((switch (a) { case __ClosureCtx_14963.Ctx(_, __param): __param; })._level == null) {
                var26 = null;
            } else {
                var26 = (switch (a) { case __ClosureCtx_14963.Ctx(_, __param): __param; })._level.game.user;
            }
            var26.itemMeta.unlockItem(bitterHeadItem);
            (switch (a) { case __ClosureCtx_14963.Ctx(_, __param): __param; })._level.game.log.head(bitterHeadItem);
            t += 2;
        }
        if (Std.is((switch (a) { case __ClosureCtx_14963.Ctx(__param, _): __param; }).source, en.active.Turret) && tool.HeadCheckHelper.unlockHead("HordesZeroHood")) {
            (switch (a) { case __ClosureCtx_14963.Ctx(_, __param): __param; }).delayer.addS(null, () -> (switch (a) { case __ClosureCtx_14963.Ctx(_, __param): __param; })._level.game.log.head("HordesZeroHood"), t);
        }
    }

    public static function __anon_29649(gc: __ClosureCtx_14965): Void {
        (switch (gc) { case __ClosureCtx_14965.Ctx(__param, _): __param; }).cm.__addParallel(() -> (switch (gc) { case __ClosureCtx_14965.Ctx(_, __param): __param; })._level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/weapon/weapon_stunmace_release3.wav", hxd.res.Sound) : hxd.res.Sound), 0.35, null, null), 1500, null);
    }

    public static function __anon_29651(): Void {
    }

    public static function __anon_29656(): Void {
    }

    public static function __anon_29659(arg0: Viewport, var1: Dynamic): Void {
        arg0.set_zoom(cast(var1, Float));
    }

    public static function __anon_29663(): Void {
    }

    public static function __anon_29671(arg0: Viewport, var1: Dynamic): Void {
        arg0.set_zoom(cast(var1, Float));
    }
}
